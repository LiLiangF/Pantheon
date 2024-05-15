use alloc::{
    slice,
    string::String,
    sync::{Arc, Weak},
    vec::{self, Vec},
};
use core::{borrow::Borrow, cell::SyncUnsafeCell, fmt::Debug, task::Waker};

use config::{MMAP_BASE, PAGE_SIZE, USER_HEAP_SIZE, USER_STACK_SIZE};
use file::file::File;
use kmem::{
    address::{VirtAddr, VirtPageNum},
    mmap::MmapManager,
};
use kpath::AbsolutePath;
use ksync::mutex::{KernelLockAction, SpinMutex};
use log::{debug, info, warn};
use nix::{AuxEntry, CloneFlags, MmapFlags, MmapProts, SigMask, AT_EXECFN, AT_NULL, AT_RANDOM};
use riscv::asm::sfence_vma_all;
use task::{
    id::IdAllocator,
    pid::{id_alloc, TaskId},
    thread_status::TaskStatusAtomic,
};
use trap::ctx::TrapContext;

use super::thread::tid::{TidAddress, TidHandle};
use crate::{
    fs::{
        fat32::Fat32File,
        stdio::{Stdin, Stdout},
    },
    ipc::signal::{SigHandlerManager, SignalContext, SignalQueue},
    kmm::memory_set::{self, LoadedELF, MemorySet},
    task::{
        manager::{TaskManager, TASK_MANAGER},
        processor::{get_current_processor, take_current_task, SumGuard},
        thread::{exit::terminate_all_tasks_except_process, spawn_utask},
    },
};

pub const FD_LIMIT: usize = 128;
#[derive(Copy, Clone, PartialEq, Eq, Debug)]
pub enum TaskStatus {
    Ready,   // 准备运行
    Running, // 正在运行
    Zombie,  // 僵尸态
}

pub struct Task {
    /// 标识符
    pub task_id: TaskId,

    pub process: Option<Weak<Task>>,

    pub signals: SpinMutex<SignalQueue>,

    pub tcb: Arc<SpinMutex<TaskControlBlock>>,

    pub inner: SyncUnsafeCell<TaskInner>,
}

pub struct TaskInner {
    pub trap_context: TrapContext,

    pub waker: Option<Waker>,

    pub signal_context: Option<SignalContext>, // sigmask and usercontext

    pub user_stack_bottom: usize,

    pub clear_child_tid: usize,

    pub set_child_tid: usize,
}

impl Task {
    ///
    pub fn get_taskid(&self) -> usize {
        self.task_id.0
    }

    pub fn is_zombie(&self) -> bool {
        self.tcb.lock().is_zombie()
    }

    pub fn set_zombie(&self) {
        self.tcb.lock().task_status = TaskStatus::Zombie;
    }

    /// We can get whatever we want in the tcb by providing a map
    pub fn tcb_map<T>(&self, f: impl FnOnce(&mut TaskControlBlock) -> T) -> T {
        f(&mut self.tcb.lock())
    }
    /// Terminate this task
    pub fn terminate(&self) {
        self.set_zombie();
    }

    pub fn trap_context_mut(&self) -> &mut TrapContext {
        unsafe { &mut (*self.inner.get()).trap_context }
    }

    pub fn trap_context(&self) -> &TrapContext {
        unsafe { &(*self.inner.get()).trap_context }
    }

    pub fn waker(&self, waker: Waker) {
        unsafe { (*self.inner.get()).waker = Some(waker) };
    }

    // /// Get the ref of trap context
    // pub fn trap_context_ref(&self) -> &TrapContext {
    //     unsafe { &(*self.inner.get()).trap_context }
    // }

    /// Set the signal context for the current task
    pub fn set_signal_context(&self, signal_context: SignalContext) {
        unsafe {
            (*self.inner.get()).signal_context = Some(signal_context);
        }
    }
}

impl Debug for Task {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        f.debug_struct("Task")
            .field("task_id", &self.task_id.0)
            .finish()
    }
}

impl Drop for Task {
    fn drop(&mut self) {}
}

pub struct TaskControlBlock {
    pub task_status: TaskStatus,

    pub parent: Option<Weak<Task>>,

    pub children: Vec<Arc<Task>>,

    pub exit_code: i8,

    pub memory_set: MemorySet,

    pub user_stack_bottom: usize,

    pub mmap_manager: MmapManager,

    pub tasks: Vec<Weak<Task>>,

    pub fd_table: Vec<Option<Arc<dyn File>>>,

    pub sig_handler: Arc<SpinMutex<SigHandlerManager>>,

    // pub signals: SignalQueue,
    pub current_path: AbsolutePath,
}

impl TaskControlBlock {
    /// 获取用户地址空间的 token (符合 satp CSR
    /// 格式要求的多级页表的根节点所在的物理页号)
    pub fn get_user_token(&self) -> usize {
        self.memory_set.token()
    }

    fn status(&self) -> TaskStatus {
        self.task_status
    }

    pub fn is_zombie(&self) -> bool {
        self.status() == TaskStatus::Zombie
    }
    ///
    pub fn set_zombie(&mut self) {
        self.task_status = TaskStatus::Zombie;
    }
    ///
    // pub fn alloc_tid(&mut self) -> TidHandle {
    //     TidHandle(self.tid_allocator.alloc())
    // }
    /// 查找空闲文件描述符下标
    ///
    /// 从文件描述符表中 **由低到高**
    /// 查找空位，返回向量下标，没有空位则在最后插入一个空位
    pub fn alloc_fd(&mut self) -> usize {
        if let Some(fd) = (0..self.fd_table.len()).find(|fd| self.fd_table[*fd].is_none()) {
            fd
        } else {
            if self.fd_table.len() == FD_LIMIT {
                return FD_LIMIT;
            }
            self.fd_table.push(None);
            self.fd_table.len() - 1
        }
    }

    pub fn get_work_path(&self) -> AbsolutePath {
        self.current_path.clone()
    }
    /// 查找进程号为pid的子进程是否已经退出。当pid为-1时，
    /// 任意子进程退出都将返回子进程的pid号。
    pub fn check_child(&self, pid: isize) -> Option<usize> {
        let res = self
            .children
            .iter()
            .enumerate()
            .find(|(_, child)| {
                child.tcb.lock().is_zombie() && (child.get_taskid() == pid as usize || pid == -1)
            })
            .map(|(index, _)| index);
        res
    }
}

impl Task {
    ///
    pub fn lock(&self) -> kernel_sync::spin::SpinMutexGuard<TaskControlBlock, KernelLockAction> {
        self.tcb.lock()
    }

    /// 通过 elf 数据新建一个任务控制块，
    /// 目前仅用于内核中手动创建唯一一个初始进程 initproc
    pub fn new(initproc: Arc<Fat32File>) {
        // 解析传入的 ELF 格式数据构造应用的地址空间 memory_set 并获得其他信息
        let LoadedELF {
            memory_set,
            elf_entry: entry_point,
            user_stack_top: user_sp,
            auxs,
        } = MemorySet::load_elf(initproc.clone());
        initproc.delete();
        let taskid = id_alloc();
        let task = Arc::new(Self {
            task_id: taskid,
            process: None,
            signals: SpinMutex::new(SignalQueue::new()),
            tcb: Arc::new(SpinMutex::new(TaskControlBlock {
                task_status: TaskStatus::Ready,
                memory_set,
                parent: None,
                children: Vec::new(),
                exit_code: 0,
                fd_table: vec![
                    // 0 -> stdin
                    Some(Arc::new(Stdin)),
                    // 1 -> stdout
                    Some(Arc::new(Stdout)),
                    // 2 -> stderr
                    Some(Arc::new(Stdout)),
                ], //
                tasks: Vec::new(),
                sig_handler: Arc::new(SpinMutex::new(SigHandlerManager::new())),
                user_stack_bottom: user_sp - USER_STACK_SIZE,
                current_path: AbsolutePath::from_str("/"), // cwd
                mmap_manager: MmapManager::new(
                    VirtAddr::from(MMAP_BASE),
                    VirtAddr::from(MMAP_BASE),
                ),
            })),
            inner: SyncUnsafeCell::new(TaskInner {
                trap_context: {
                    let trap_cx = TrapContext::app_init_context(entry_point, user_sp);
                    trap_cx
                },
                waker: None,
                signal_context: None,
                user_stack_bottom: user_sp - USER_STACK_SIZE,
                clear_child_tid: 0,
                set_child_tid: 0,
            }),
        });
        // let trap_cx = TrapContext::app_init_context(entry_point, user_sp);
        // let thread = Arc::new(Thread::new(
        //     task.clone(),
        //     trap_cx,
        //     user_sp - USER_STACK_SIZE,
        // ));
        task.lock().tasks.push(Arc::downgrade(&task));
        debug!("create a new task, pid {}", task.get_taskid());
        TASK_MANAGER.add(&task);
        spawn_utask(task);
    }

    pub fn init_ustack(
        &self,
        user_sp: usize,
        args: Vec<String>,
        envs: Vec<String>,
        auxs: &mut Vec<AuxEntry>,
    ) -> (usize, usize, usize, usize) {
        let mut user_sp = user_sp;

        // argv is a vector of each arg's addr
        let mut argv = vec![0; args.len()];
        // envp is a vector of each env's addr
        let mut envp = vec![0; envs.len()];

        // Copy each env to the newly allocated stack
        for i in 0..envs.len() {
            // Here we leave one byte to store a '\0' as a terminator
            user_sp -= envs[i].len() + 1;
            // UserCheck::new().check_writable_slice(user_sp as *mut u8, envs[i].len() +
            // 1)?;
            let p = user_sp as *mut u8;
            unsafe {
                envp[i] = user_sp;
                p.copy_from(envs[i].as_ptr(), envs[i].len());
                *((p as usize + envs[i].len()) as *mut u8) = 0;
            }
        }
        user_sp -= user_sp % core::mem::size_of::<usize>();

        // Copy each arg to the newly allocated stack
        for i in 0..args.len() {
            user_sp -= args[i].len() + 1;
            // UserCheck::new().check_writable_slice(user_sp as *mut u8, args[i].len() +
            // 1)?;
            let p = user_sp as *mut u8;
            unsafe {
                argv[i] = user_sp;
                p.copy_from(args[i].as_ptr(), args[i].len());
                *((p as usize + args[i].len()) as *mut u8) = 0;
            }
        }
        user_sp -= user_sp % core::mem::size_of::<usize>();

        // Copy `platform`
        let platform = "RISC-V64";
        user_sp -= platform.len() + 1;
        user_sp -= user_sp % core::mem::size_of::<usize>();
        let p = user_sp as *mut u8;
        unsafe {
            p.copy_from(platform.as_ptr(), platform.len());
            *((p as usize + platform.len()) as *mut u8) = 0;
        }

        // Copy 16 random bytes(here is 0)
        user_sp -= 16;
        auxs.push(AuxEntry(AT_RANDOM, user_sp as usize));
        // Padding
        user_sp -= user_sp % 16;

        auxs.push(AuxEntry(AT_EXECFN, argv[0] as usize)); // file name
        auxs.push(AuxEntry(AT_NULL, 0 as usize)); // end

        // Construct auxv
        debug!("auxv len {}", auxs.len());
        let len = auxs.len() * core::mem::size_of::<AuxEntry>();
        user_sp -= len;
        // UserCheck::new().check_writable_slice(user_sp as *mut u8, len)?;
        let auxv_base = user_sp;
        for i in 0..auxs.len() {
            unsafe {
                // *((user_sp + i * core::mem::size_of::<AuxEntry>()) as *mut AuxEntry) =
                // auxs[i];
                *((user_sp + i * core::mem::size_of::<AuxEntry>()) as *mut usize) = auxs[i].0;
                *((user_sp + i * core::mem::size_of::<AuxEntry>() + core::mem::size_of::<usize>())
                    as *mut usize) = auxs[i].1;
            }
        }
        // Construct envp
        let len = (envs.len() + 1) * core::mem::size_of::<usize>();
        user_sp -= len;
        // UserCheck::new().check_writable_slice(user_sp as *mut u8, len)?;
        let envp_base = user_sp;
        for i in 0..envs.len() {
            unsafe {
                *((envp_base + i * core::mem::size_of::<usize>()) as *mut usize) = envp[i];
            }
        }
        unsafe {
            *((envp_base + envs.len() * core::mem::size_of::<usize>()) as *mut usize) = 0;
        }
        // Construct argv
        let len = (args.len() + 1) * core::mem::size_of::<usize>();
        user_sp -= len;
        // UserCheck::new().check_writable_slice(user_sp as *mut u8, len)?;
        let argv_base = user_sp;
        for i in 0..args.len() {
            unsafe {
                *((argv_base + i * core::mem::size_of::<usize>()) as *mut usize) = argv[i];
            }
        }
        unsafe {
            *((argv_base + args.len() * core::mem::size_of::<usize>()) as *mut usize) = 0;
        }
        // We save the argc just below the argv_base.
        // Note that this is required by POSIX
        user_sp -= core::mem::size_of::<usize>();
        // UserCheck::new().check_writable_slice(user_sp as *mut u8,
        // core::mem::size_of::<usize>())?;
        unsafe {
            *(user_sp as *mut usize) = args.len();
        }
        let argc = args.len();
        (argc, argv_base, envp_base, auxv_base)
    }

    /// 用来实现 exec 系统调用，即当前进程加载并执行另一个 ELF 格式可执行文件
    pub fn exec(&self, elf_file: Arc<Fat32File>, args: Vec<String>, envs: Vec<String>) {
        // 从 ELF 文件生成一个全新的地址空间并直接替换
        let LoadedELF {
            memory_set,
            user_stack_top: user_sp,
            elf_entry: entry_point,
            mut auxs,
        } = MemorySet::load_elf(elf_file);
        terminate_all_tasks_except_process();
        memory_set.activate();

        let mut tcb = self.tcb.lock();
        tcb.memory_set = memory_set;
        tcb.user_stack_bottom = user_sp - USER_STACK_SIZE;
        drop(tcb);

        // let mut fd_table = self.tcb.lock().fd_table;
        // fd_table
        //     .iter_mut()
        //     .find(|fd| fd.is_some() && !fd.as_ref().unwrap().available())
        //     .take();

        let (argc, argv_base, envp_base, auxv_base) =
            self.init_ustack(user_sp, args, envs, &mut auxs);
        debug!("entry {:#x}, sp {:#x}", entry_point, user_sp);
        // Initialize trap_cx
        self.trap_context_mut().change_user_context(
            entry_point,
            user_sp,
            argc,
            argv_base,
            envp_base,
            auxv_base,
        );
        debug!(
            "a0(argc) {:#x}, a1(argv) {:#x}, a2(envp) {:#x} a3(auxv) {:#x}",
            argc, argv_base, envp_base, auxv_base
        );
    }

    /// 用来实现 fork 系统调用，即当前进程 fork 出来一个与之几乎相同的子进程
    pub fn process_fork(self: &Arc<Task>, stack: Option<usize>, flags: CloneFlags) -> Arc<Task> {
        let mut parent_tcb = self.lock();
        // copy mmap_area
        let mmap_area = parent_tcb.mmap_manager.clone();

        let mut trap_context = *self.trap_context_mut();
        let memory_set;
        // 拷贝用户地址空间
        memory_set = MemorySet::from_copy_on_write(&mut parent_tcb.memory_set);
        parent_tcb.memory_set.activate();
        let taskid = id_alloc();
        info!(
            "[fork]: child process pid {}, parent process pid {}",
            taskid.0, self.task_id.0
        );
        if let Some(stack) = stack {
            trap_context.set_a0(stack);
        }

        // copy fd table
        let mut new_fd_table = Vec::new();
        for fd in parent_tcb.fd_table.iter() {
            if let Some(file) = fd {
                new_fd_table.push(Some(file.clone()));
            } else {
                new_fd_table.push(None);
            }
        }
        let (clear_child_tid, set_child_tid) = if flags.contains(CloneFlags::CHILD_CLEARTID) {
            (0, 0)
        } else {
            (0, 0)
        };
        let child_task = Arc::new(Self {
            task_id: taskid,
            process: None,
            signals: SpinMutex::new(SignalQueue::new()),
            tcb: Arc::new(SpinMutex::new(TaskControlBlock {
                user_stack_bottom: parent_tcb.user_stack_bottom,
                task_status: TaskStatus::Ready,
                memory_set,
                tasks: Vec::new(),
                parent: Some(Arc::downgrade(self)),
                children: Vec::new(),
                exit_code: 0,
                sig_handler: Arc::new(SpinMutex::new(SigHandlerManager::new())),
                fd_table: new_fd_table,
                current_path: parent_tcb.current_path.clone(),
                mmap_manager: mmap_area,
            })),
            inner: SyncUnsafeCell::new(TaskInner {
                trap_context,
                waker: None,
                signal_context: None,
                user_stack_bottom: parent_tcb.user_stack_bottom,
                clear_child_tid,
                set_child_tid,
            }),
        });
        // 把新生成的进程加入到子进程向量中

        child_task
            .tcb
            .lock()
            .tasks
            .push(Arc::downgrade(&child_task.clone()));
        parent_tcb.children.push(child_task.clone());
        // child_task.trap_context_mut().set_a0(0);
        info!("fork: child cwd {}", parent_tcb.current_path.to_string());
        child_task
    }

    pub fn thread_fork(self: &Arc<Task>, stack: Option<usize>, flags: CloneFlags) -> Arc<Task> {
        let mut parent_tcb = self.lock();
        // copy mmap_area
        let mmap_area = parent_tcb.mmap_manager.clone();

        let mut trap_context = *self.trap_context_mut();

        // // 拷贝用户地址空间
        // let memory_set = if flags.contains(CloneFlags::VM) {
        //     parent_tcb.memory_set
        // } else {
        //     let mm = MemorySet::from_copy_on_write(&mut parent_tcb.memory_set);
        //     parent_tcb.memory_set.activate();
        //     mm
        // };
        let taskid = id_alloc();
        info!(
            "[fork]: child process pid {}, parent process pid {}",
            taskid.0, self.task_id.0
        );
        if let Some(stack) = stack {
            trap_context.set_a0(stack);
        }

        // copy fd table
        let mut new_fd_table = Vec::new();
        for fd in parent_tcb.fd_table.iter() {
            if let Some(file) = fd {
                new_fd_table.push(Some(file.clone()));
            } else {
                new_fd_table.push(None);
            }
        }
        let (clear_child_tid, set_child_tid) = if flags.contains(CloneFlags::CHILD_CLEARTID) {
            (0, 0)
        } else {
            (0, 0)
        };
        let child_task = Arc::new(Self {
            task_id: taskid,
            process: Some(Arc::downgrade(self)),
            signals: SpinMutex::new(SignalQueue::new()),
            tcb: self.tcb.clone(),
            inner: SyncUnsafeCell::new(TaskInner {
                trap_context,
                waker: None,
                signal_context: None,
                user_stack_bottom: parent_tcb.user_stack_bottom,
                clear_child_tid,
                set_child_tid,
            }),
        });

        let child_clone = child_task.clone();
        // 把新生成的进程加入到子进程向量中
        // parent_tcb.children.push(child_clone);

        child_task
            .tcb
            .lock()
            .tasks
            .push(Arc::downgrade(&child_clone));
        // child_task.trap_context_mut().set_a0(0);
        debug!("fork: child cwd {}", parent_tcb.current_path.to_string());
        child_task
    }

    /// Attempt to load a page on demand.
    /// - va: Virtual address of the page fault
    ///
    /// Used for:
    /// - User mode: handler page fault
    /// - Kernel mode: translate_bytes_buffer
    pub fn check_lazy(&self, va: VirtAddr) -> isize {
        let memory_set = &mut self.lock().memory_set;

        let mmap_start = memory_set.mmap_manager.mmap_start;
        let mmap_end = memory_set.mmap_manager.mmap_top;
        let heap_start = VirtAddr::from(memory_set.brk_start);
        let heap_end = VirtAddr::from(memory_set.brk_start + USER_HEAP_SIZE);
        let stack_start = VirtAddr::from(memory_set.user_stack_start);
        let stack_end = VirtAddr::from(memory_set.user_stack_end);
        // fork
        let vpn: VirtPageNum = va.floor();
        let pte = memory_set.translate(vpn);
        if pte.is_some() && pte.unwrap().is_cow() {
            let former_ppn = pte.unwrap().ppn();
            info!("[check_lazy] cow alloc");
            return memory_set.cow_alloc(vpn, former_ppn);
        } else {
            if let Some(pte1) = pte {
                if pte1.is_valid() {
                    info!("[check_lazy] pte is valid");
                    return -4;
                }
            }
        }
        // lazy map / lazy alloc heap / lazy alloc stack
        if va >= stack_start && va < stack_end {
            info!("[check_lazy] lazy_alloc_stack");
            memory_set.lazy_alloc_stack(va.floor())
        } else if va >= heap_start && va <= heap_end {
            info!("[check_lazy] lazy_alloc_heap");
            memory_set.lazy_alloc_heap(va.floor())
        } else if va >= mmap_start && va < mmap_end {
            info!("[check_lazy] lazy_alloc_mmap");
            memory_set.lazy_mmap(vpn);
            0
        } else {
            warn!("[check_lazy] {:x?}", va);
            warn!("[check_lazy] mmap_start: 0x{:x}", mmap_start.0);
            warn!("[check_lazy] mmap_end: 0x{:x}", mmap_end.0);
            warn!("[check_lazy] heap_start: 0x{:x}", heap_start.0);
            warn!("[check_lazy] heap_end: 0x{:x}", heap_end.0);
            -2
        }
    }

    pub fn mmap(
        &self,
        addr: usize,
        length: usize,
        prot: MmapProts,
        flags: MmapFlags,
        fd: isize,
        offset: usize,
    ) -> usize {
        if addr % PAGE_SIZE != 0 {
            panic!("mmap: addr not aligned");
        }

        let mut tcb = self.lock();
        let fd_table = tcb.fd_table.clone();
        // let token = tcb.get_user_token();

        let mut start_va = VirtAddr::from(0);
        // let mut end_va = VirtAddr::from(0);
        // "prot<<1" 右移一位以符合 MapPermission 的权限定义
        // "1<<4" 增加 MapPermission::U 权限
        // let map_flags = (((prot.bits() & 0b111) << 1) + (1 << 4)) as u16;

        if addr == 0 {
            start_va = tcb.mmap_manager.get_mmap_top();
            // end_va = VirtAddr::from(start_va.0 + length);
        }

        let file = if flags.contains(MmapFlags::MAP_ANONYMOUS) {
            None
        } else {
            fd_table[fd as usize].clone()
        };

        tcb.memory_set
            .mmap_manager
            .push(start_va, length, prot, flags, offset, file);
        start_va.0
    }

    pub fn munmap(&self, addr: usize, length: usize) -> isize {
        let mut tcb = self.lock();

        let mmap_start_va = VirtAddr(addr);
        let mmap_end_va = VirtAddr(addr + length);
        let mmap_start_vpn: VirtPageNum = mmap_start_va.floor();
        let mmap_end_vpn: VirtPageNum = mmap_end_va.ceil();

        // 可能会有 mmap 后没有访问直接 munmap 的情况，需要检查是否访问过 mmap 的区域(即
        // 是否引发了 lazy_mmap)，防止 unmap 页表中不存在的页表项引发 panic
        // if tcb.memory_set.is_lazy_mapped(mmap_start_vpn)
        //     && tcb.memory_set.is_lazy_mapped(mmap_end_vpn)
        // {
        //     tcb.memory_set.remove_area(mmap_start_va, mmap_end_va);
        // }
        tcb.mmap_manager.remove(mmap_start_va, length);
        0
    }

    pub fn grow_proc(&mut self, grow_size: isize) -> usize {
        if grow_size > 0 {
            let growed_addr: usize = self.tcb.lock().memory_set.brk + grow_size as usize;
            let limit = self.tcb.lock().memory_set.brk_start + USER_HEAP_SIZE;
            if growed_addr > limit {
                panic!(
                    "process doesn't have enough memsize to grow! limit:0x{:x}, heap_pt:0x{:x}, growed_addr:0x{:x}, pid:{}",
                    limit,
                    self.tcb.lock().memory_set.brk,
                    growed_addr,
                    self.task_id.0
                );
            }
            self.tcb.lock().memory_set.brk = growed_addr;
        } else {
            let shrinked_addr: usize = self.tcb.lock().memory_set.brk + grow_size as usize;
            if shrinked_addr < self.tcb.lock().memory_set.brk_start {
                panic!("Memory shrinked to the lowest boundary!")
            }
            self.tcb.lock().memory_set.brk = shrinked_addr;
        }
        return self.tcb.lock().memory_set.brk;
    }
}
