use alloc::{
    string::String,
    sync::{Arc, Weak},
    vec,
    vec::Vec,
};
use core::fmt::Debug;

use config::{PAGE_SIZE, USER_HEAP_SIZE, USER_STACK_SIZE};
use file::file::File;
use kmem::{
    address::{PhysPageNum, VirtAddr, VirtPageNum},
    memory_set::{LoadedELF, MemorySet, MMAP_BASE},
    mmap::MmapManager,
    page_table::PageTableEntry,
};
use kpath::AbsolutePath;
use ksync::mutex::{KernelLockAction, SpinMutex};
use log::{debug, info, warn};
use nix::{AuxEntry, MmapFlags, MmapProts, SigInfo, AT_EXECFN, AT_NULL, AT_RANDOM};
use task::{
    id::IdAllocator,
    pid::{pid_alloc, PidHandle},
};
use trap::ctx::TrapContext;

use super::thread::{tid::TidHandle, Thread};
use crate::{
    fs::{
        fat32::Fat32File,
        stdio::{Stdin, Stdout},
    },
    signal::{SigHandlerManager, SignalQueue},
    task::{
        processor::{get_current_processor, take_current_task, take_current_thread, SumGuard},
        thread::{exit::terminate_all_threads_except_main, spawn_thread},
    },
};

pub const FD_LIMIT: usize = 128;
#[derive(Copy, Clone, PartialEq, Eq)]
pub enum TaskStatus {
    Ready,   // 准备运行
    Running, // 正在运行
    Zombie,  // 僵尸态
}

pub struct TaskControlBlock {
    /// 进程标识符
    pub pid: PidHandle,

    pub inner: SpinMutex<TaskControlBlockInner>,
}

impl TaskControlBlock {
    ///
    pub fn get_pid(&self) -> usize {
        self.pid.0
    }

    /// We can get whatever we want in the inner by providing a handler
    pub fn inner_handler<T>(&self, f: impl FnOnce(&mut TaskControlBlockInner) -> T) -> T {
        f(&mut self.inner.lock())
    }

    /// Main thread's trap context
    pub fn trap_context_main(&self) -> &mut TrapContext {
        let inner = self.inner.lock();
        assert!(inner.thread.len() > 0);
        unsafe { (*inner.thread[0].as_ptr()).trap_context_mut() }
    }
}

impl Debug for TaskControlBlock {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        f.debug_struct("TaskControlBlock")
            .field("pid", &self.pid.0)
            .finish()
    }
}

pub struct TaskControlBlockInner {
    pub task_status: TaskStatus,

    /// 任务上下文
    // pub task_cx: TaskContext,
    pub parent: Option<Weak<TaskControlBlock>>,

    pub children: Vec<Arc<TaskControlBlock>>,

    pub exit_code: i8,

    pub memory_set: MemorySet,

    pub user_stack_bottom: usize,

    pub mmap_manager: MmapManager,

    pub thread: Vec<Weak<Thread>>,

    pub tid_allocator: IdAllocator,

    pub fd_table: Vec<Option<Arc<dyn File>>>,

    pub sig_handler: Arc<SpinMutex<SigHandlerManager>>,

    pub signals: SignalQueue,

    pub current_path: AbsolutePath,
}

impl TaskControlBlockInner {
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
    pub fn alloc_tid(&mut self) -> TidHandle {
        TidHandle(self.tid_allocator.alloc())
    }
    ///
    // pub fn dealloc_tid(&mut self, tid: usize) {
    //     self.tid_allocator.dealloc(tid);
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

    pub fn send_signal(&mut self, sinfo: SigInfo) {
        self.signals.sig_queue.push_back(sinfo);
    }

    pub fn get_work_path(&self) -> AbsolutePath {
        self.current_path.clone()
    }

    pub fn enquire_pte_via_vpn(&self, vpn: VirtPageNum) -> Option<PageTableEntry> {
        self.memory_set.translate(vpn)
    }

    pub fn cow_alloc(&mut self, vpn: VirtPageNum, former_ppn: PhysPageNum) -> isize {
        self.memory_set.cow_alloc(vpn, former_ppn)
    }

    pub fn lazy_alloc_heap(&mut self, vpn: VirtPageNum) -> isize {
        self.memory_set.lazy_alloc_heap(vpn)
    }
    /// 查找进程号为pid的子进程是否已经退出。当pid为-1时，
    /// 任意子进程退出都将返回子进程的pid号。
    pub fn check_child(&self, pid: isize) -> Option<usize> {
        let res = self
            .children
            .iter()
            .enumerate()
            .find(|(_, child)| {
                child.inner.lock().is_zombie() && (child.get_pid() == pid as usize || pid == -1)
            })
            .map(|(index, _)| index);
        res
    }
}

impl TaskControlBlock {
    ///
    pub fn lock(
        &self,
    ) -> kernel_sync::spin::SpinMutexGuard<TaskControlBlockInner, KernelLockAction> {
        self.inner.lock()
    }

    /// 通过 elf 数据新建一个任务控制块，
    /// 目前仅用于内核中手动创建唯一一个初始进程 initproc
    pub fn new(initproc: Arc<Fat32File>) -> Arc<Self> {
        // 解析传入的 ELF 格式数据构造应用的地址空间 memory_set 并获得其他信息
        let LoadedELF {
            memory_set,
            elf_entry: entry_point,
            user_stack_top: user_sp,
            auxs,
        } = MemorySet::load_elf(initproc.clone());
        initproc.delete();
        let pid_handle: PidHandle = pid_alloc();
        let task_control_block = Arc::new(Self {
            pid: pid_handle,
            inner: SpinMutex::new(TaskControlBlockInner {
                task_status: TaskStatus::Ready,
                memory_set,           //
                parent: None,         //
                children: Vec::new(), //
                exit_code: 0,         //
                fd_table: vec![
                    // 0 -> stdin
                    Some(Arc::new(Stdin)),
                    // 1 -> stdout
                    Some(Arc::new(Stdout)),
                    // 2 -> stderr
                    Some(Arc::new(Stdout)),
                ], //
                thread: Vec::new(),
                sig_handler: Arc::new(SpinMutex::new(SigHandlerManager::new())),
                tid_allocator: IdAllocator::new(),
                user_stack_bottom: user_sp - USER_STACK_SIZE,
                signals: SignalQueue::new(),               // pending-sigs
                current_path: AbsolutePath::from_str("/"), // cwd
                mmap_manager: MmapManager::new(
                    VirtAddr::from(MMAP_BASE),
                    VirtAddr::from(MMAP_BASE),
                ),
            }),
        });
        let trap_cx = TrapContext::app_init_context(entry_point, user_sp);
        let thread = Arc::new(Thread::new(
            task_control_block.clone(),
            trap_cx,
            user_sp - USER_STACK_SIZE,
        ));
        task_control_block
            .inner
            .lock()
            .thread
            .push(Arc::downgrade(&thread));
        spawn_thread(thread);
        // TASK_MANAGER.lock().insert(task_control_block.get_pid(), task_control_block);
        debug!("create a new task, pid {}", task_control_block.get_pid());
        task_control_block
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
        let main_thread_ptr: *const Thread = self.inner_handler(|proc| {
            memory_set.activate();
            // Change hart local context's pagetable (quite important!!!)
            let p = get_current_processor();
            p.change_page_table(memory_set.page_table.clone());
            proc.thread[0].as_ptr()
        });
        terminate_all_threads_except_main();
        let main_thread = unsafe { &*main_thread_ptr };

        // TODO: not sure whether we should dealloc ustack here?
        let mut inner = self.inner.lock();
        inner.memory_set = memory_set;
        inner.user_stack_bottom = user_sp - USER_STACK_SIZE;
        drop(inner);

        let main_thread_inner = unsafe { &mut *main_thread.inner.get() };
        main_thread_inner.user_stack_bottom = user_sp - USER_STACK_SIZE;

        let mut user_sp = user_sp;
        let _sum_guard = SumGuard::new();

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

        // Initialize trap_cx
        let mut trap_cx = TrapContext::app_init_context(entry_point, user_sp);
        debug!("entry {:#x}, sp {:#x}", entry_point, user_sp);
        let argc = unsafe { *(user_sp as *const usize) };
        debug!("argc {}", argc);

        // a0 -> argc, a1 -> argv, a2 -> envp
        trap_cx.x[10] = args.len();
        trap_cx.x[11] = argv_base;
        trap_cx.x[12] = envp_base;
        trap_cx.x[13] = auxv_base;
        debug!(
            "a0(argc) {:#x}, a1(argv) {:#x}, a2(envp) {:#x} a3(auxv) {:#x}",
            args.len(),
            argv_base,
            envp_base,
            auxv_base
        );

        main_thread_inner.trap_context = trap_cx;
    }

    /// 用来实现 fork 系统调用，即当前进程 fork 出来一个与之几乎相同的子进程
    pub fn fork(self: &Arc<TaskControlBlock>, stack: Option<usize>) -> Arc<TaskControlBlock> {
        let mut parent_inner = self.lock();
        // copy mmap_area
        let mmap_area = parent_inner.mmap_manager.clone();
        // 拷贝用户地址空间
        let memory_set = MemorySet::from_copy_on_write(&mut parent_inner.memory_set); // use 4 pages
        parent_inner.memory_set.activate();
        // 分配一个 PID
        let pid_handle = pid_alloc();
        info!(
            "[fork]: child process pid {}, parent process pid {}",
            pid_handle.0, self.pid.0
        );
        // copy fd table
        let mut new_fd_table = Vec::new();
        for fd in parent_inner.fd_table.iter() {
            if let Some(file) = fd {
                new_fd_table.push(Some(file.clone()));
            } else {
                new_fd_table.push(None);
            }
        }
        let child_task = Arc::new(Self {
            pid: pid_handle,
            inner: SpinMutex::new(TaskControlBlockInner {
                user_stack_bottom: parent_inner.user_stack_bottom,
                tid_allocator: IdAllocator::new(),
                task_status: TaskStatus::Ready,
                memory_set,
                thread: Vec::new(),
                parent: Some(Arc::downgrade(self)),
                children: Vec::new(),
                exit_code: 0,
                sig_handler: Arc::new(SpinMutex::new(SigHandlerManager::new())),
                fd_table: new_fd_table,
                signals: SignalQueue::new(),
                current_path: parent_inner.current_path.clone(),
                mmap_manager: mmap_area,
            }),
        });
        debug!("fork: child cwd {}", parent_inner.current_path.to_string());
        // 把新生成的进程加入到子进程向量中
        parent_inner.children.push(child_task.clone());
        let main_thread = Arc::new(take_current_thread().from_current(child_task.clone(), stack));
        let child_clone = child_task.clone();
        child_clone
            .inner
            .lock()
            .thread
            .push(Arc::downgrade(&main_thread));
        main_thread.trap_context_mut().x[10] = 0;
        spawn_thread(main_thread);
        child_task
    }

    pub fn create_thread(self: &Arc<Self>, stack: usize) -> usize {
        self.clone_thread(stack)
    }

    fn clone_thread(self: &Arc<Self>, stack: usize) -> usize {
        // Note that the user mode code will put the `func` and `arg` in
        // 0(stack) and 8(stack)
        let _sum_guard = SumGuard::new();
        let entry_point = unsafe { *(stack as *const usize) };
        let arg = unsafe {
            let arg_addr = stack + 8;
            *(arg_addr as *const usize)
        };

        let mut trap_context = TrapContext::app_init_context(entry_point, stack);
        debug!("entry {:#x}, sp {:#x}", entry_point, stack);
        trap_context.x[10] = arg as usize;

        let user_stack_bottom = self.inner_handler(|proc| proc.user_stack_bottom);
        let new_thread = Arc::new(Thread::new(self.clone(), trap_context, user_stack_bottom));
        // attach the new thread to process
        take_current_task()
            .inner
            .lock()
            .thread
            .push(Arc::downgrade(&new_thread));
        let tid = new_thread.tid.0;
        spawn_thread(new_thread);
        tid
    }

    /// 尝试用时加载缺页，目前只支持mmap缺页
    ///
    /// - 参数：
    ///     - `va`：缺页中的虚拟地址
    ///     - `is_load`：加载(1)/写入(0)
    /// - 返回值：
    ///     - `0`：成功加载缺页
    ///     - `-1`：加载缺页失败
    // pub fn check_lazy(&self, va: VirtAddr, is_load: bool) -> isize {
    //     let inner = self.lock();
    //     let mmap_start = inner.mmap_manager.mmap_start;
    //     let mmap_end = inner.mmap_manager.mmap_top;
    //     let heap_start = VirtAddr::from(inner.memory_set.brk_start);
    //     let heap_end = VirtAddr::from(inner.memory_set.brk_start + USER_HEAP_SIZE);
    //     drop(inner);

    //     let vpn: VirtPageNum = va.floor();
    //     let pte = self.lock().enquire_pte_via_vpn(vpn);
    //     if pte.is_some() && pte.unwrap().is_cow() {
    //         let former_ppn = pte.unwrap().ppn();
    //         return self.lock().cow_alloc(vpn, former_ppn);
    //     } else {
    //         if let Some(pte1) = pte {
    //             if pte1.is_valid() {
    //                 return -4;
    //             }
    //         }
    //     }
    //     if va >= heap_start && va <= heap_end {
    //         self.lock().lazy_alloc_heap(va.floor())
    //     } else if va >= mmap_start && va < mmap_end {
    //         self.lazy_mmap(va, is_load)
    //     } else {
    //         println!("[check_lazy] {:?}", va);
    //         println!("[check_lazy] mmap_start: 0x{:x}", mmap_start.0);
    //         println!("[check_lazy] mmap_end: 0x{:x}", mmap_end.0);
    //         println!("[check_lazy] heap_start: 0x{:x}", heap_start.0);
    //         println!("[check_lazy] heap_end: 0x{:x}", heap_end.0);
    //         println!("[check_lazy] current vma layout:");

    //         -2
    //     }
    // }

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
            return memory_set.cow_alloc(vpn, former_ppn);
        } else {
            if let Some(pte1) = pte {
                if pte1.is_valid() {
                    return -4;
                }
            }
        }
        // lazy map / lazy alloc heap / lazy alloc stack
        if va >= stack_start && va < stack_end {
            memory_set.lazy_alloc_stack(va.floor())
        } else if va >= heap_start && va <= heap_end {
            memory_set.lazy_alloc_heap(va.floor())
        } else if va >= mmap_start && va < mmap_end {
            memory_set.lazy_mmap(vpn);
            0
        } else {
            // warn!("[check_lazy] {:x?}", va);
            // warn!("[check_lazy] mmap_start: 0x{:x}", mmap_start.0);
            // warn!("[check_lazy] mmap_end: 0x{:x}", mmap_end.0);
            // warn!("[check_lazy] heap_start: 0x{:x}", heap_start.0);
            // warn!("[check_lazy] heap_end: 0x{:x}", heap_end.0);
            -2
        }
    }

    /// 用时加载mmap缺页
    ///
    /// - 参数：
    ///     - `stval`：缺页中的虚拟地址
    ///     - `is_load`：加载(1)/写入(0)
    /// - 返回值：
    ///     - `0`
    ///     - `-1`
    // pub fn lazy_mmap(&self, va: VirtAddr, is_load: bool) -> isize {
    //     let mut inner = self.lock();
    //     let fd_table = inner.fd_table.clone();
    //     let token = inner.get_user_token();
    //     let lazy_result = inner.memory_set.lazy_mmap(va.into());

    //     if lazy_result == 0 && is_load {
    //         inner.mmap_manager.lazy_map_page(va, fd_table, token);
    //     }
    //     return lazy_result;
    // }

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

        let mut inner = self.lock();
        let fd_table = inner.fd_table.clone();
        let token = inner.get_user_token();

        let mut start_va = VirtAddr::from(0);
        let mut end_va = VirtAddr::from(0);
        // "prot<<1" 右移一位以符合 MapPermission 的权限定义
        // "1<<4" 增加 MapPermission::U 权限
        let map_flags = (((prot.bits() & 0b111) << 1) + (1 << 4)) as u16;

        if addr == 0 {
            start_va = inner.mmap_manager.get_mmap_top();
            end_va = VirtAddr::from(start_va.0 + length);
        }

        // inner.memory_set.insert_mmap_area(
        //     start_va,
        //     end_va,
        //     MapPermission::from_bits(map_flags).unwrap(),
        // );
        let file = if flags.contains(MmapFlags::MAP_ANONYMOUS) {
            None
        } else {
            fd_table[fd as usize].clone()
        };

        inner
            .memory_set
            .mmap_manager
            .push(start_va, length, prot, flags, offset, file);
        start_va.0
    }

    pub fn munmap(&self, addr: usize, length: usize) -> isize {
        let mut inner = self.lock();

        let mmap_start_va = VirtAddr(addr);
        let mmap_end_va = VirtAddr(addr + length);
        let mmap_start_vpn: VirtPageNum = mmap_start_va.floor();
        let mmap_end_vpn: VirtPageNum = mmap_end_va.ceil();

        // 可能会有 mmap 后没有访问直接 munmap 的情况，需要检查是否访问过 mmap 的区域(即
        // 是否引发了 lazy_mmap)，防止 unmap 页表中不存在的页表项引发 panic
        // if inner.memory_set.is_lazy_mapped(mmap_start_vpn)
        //     && inner.memory_set.is_lazy_mapped(mmap_end_vpn)
        // {
        //     inner.memory_set.remove_area(mmap_start_va, mmap_end_va);
        // }
        inner.mmap_manager.remove(mmap_start_va, length);
        0
    }

    pub fn grow_proc(&self, grow_size: isize) -> usize {
        if grow_size > 0 {
            let growed_addr: usize = self.inner.lock().memory_set.brk + grow_size as usize;
            let limit = self.inner.lock().memory_set.brk_start + USER_HEAP_SIZE;
            if growed_addr > limit {
                panic!(
                    "process doesn't have enough memsize to grow! limit:0x{:x}, heap_pt:0x{:x}, growed_addr:0x{:x}, pid:{}",
                    limit,
                    self.inner.lock().memory_set.brk,
                    growed_addr,
                    self.pid.0
                );
            }
            self.inner.lock().memory_set.brk = growed_addr;
        } else {
            let shrinked_addr: usize = self.inner.lock().memory_set.brk + grow_size as usize;
            if shrinked_addr < self.inner.lock().memory_set.brk_start {
                panic!("Memory shrinked to the lowest boundary!")
            }
            self.inner.lock().memory_set.brk = shrinked_addr;
        }
        return self.inner.lock().memory_set.brk;
    }
}
