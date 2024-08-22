use alloc::{
    collections::BTreeMap,
    slice,
    string::String,
    sync::{Arc, Weak},
    vec::{self, Vec},
};
use core::{
    cell::SyncUnsafeCell,
    fmt::Debug,
    mem::take,
    ptr::null,
    sync::atomic::{AtomicI32, AtomicU8, AtomicUsize, Ordering},
    task::Waker,
};

use config::{FD_LIMIT, INIT_PROCESS, PAGE_SIZE, USER_HEAP_SIZE, USER_STACK_SIZE};
use kmem::address::{VirtAddr, VirtPageNum};
use kpath::AbsolutePath;
use ksync::mutex::{KernelLockAction, SpinMutex};
use log::{debug, info, trace, warn};
use nix::{
    info, AuxEntry, CloneFlags, CpuMask, IntervalTimer, KSigAction, MmapFlags, MmapProts,
    RobustList, SigAction, SigInfo, SigMask, SignalStack, UContext, AT_EXECFN, AT_NULL, AT_RANDOM,
    MAX_SIGNUM,
};
use rand_core::le;
use riscv::{asm::sfence_vma_all, register::scause::Scause};
use task::tid::{tid_alloc, TaskId};
use trap::ctx::TrapContext;
use utils::async_utils::block_on;
use vfs::File;

use super::thread_group::ThreadGroup;
use crate::{
    fs::{
        fdtable::{FdTable, RLimit},
        stdio::{Stdin, Stdout},
    },
    ipc::signal::{PendingSigs, SigActions, SignalContext},
    kmm::{
        check_mut_slice,
        memory_set::{self, LoadedELF, MemorySet},
    },
    knet::{port_manager::port_manager_recycle_port_table, PORT_MANAGER},
    syscall::futex::FutexQueue,
    task::{
        manager::{TaskManager, PROCESS_GROUP_MANAGER, TASK_MANAGER},
        processor::take_current_task,
        schedule::spawn_utask,
        time::TimeInfo,
    },
};

#[derive(Copy, Clone, PartialEq, Eq, Debug)]
pub enum TaskStatus {
    Ready,   // 准备运行
    Running, // 正在运行
    Zombie,  // 僵尸态
}

pub struct Task {
    pub task_id: TaskId,
    pub task_status: SpinMutex<TaskStatus>,

    pub tgid: AtomicUsize,
    pub pgid: AtomicUsize,

    pub memory_set: Arc<SpinMutex<MemorySet>>,
    pub fd_table: Arc<SpinMutex<FdTable>>,
    pub thread_group: Arc<SpinMutex<ThreadGroup>>,
    pub futex_queue: Arc<SpinMutex<FutexQueue>>,
    pub pcb: Arc<SpinMutex<ProcessInfo>>,

    pub threadinfo: SyncUnsafeCell<ThreadInfo>,
    pub exit_signal: AtomicU8,
    // signal
    pub pending_signals: Arc<SpinMutex<PendingSigs>>,
    pub sigactions: Arc<SpinMutex<SigActions>>,
    pub sig_struct: SyncUnsafeCell<SignalStruct>,

    // irq
    pub interrupt_count: SpinMutex<BTreeMap<usize, usize>>,
    // exit
    pub exitcode: AtomicI32,
}

pub struct ProcessInfo {
    pub trap_cause: Option<Scause>,

    pub parent: Option<Weak<Task>>,

    pub children: Vec<Arc<Task>>,

    pub current_path: AbsolutePath,

    pub interval_timer: Option<IntervalTimer>,

    // futex
    // pub futex_queue: FutexQueue,
    pub robust_list: RobustList,

    // process resource
    pub rlimit_nofile: RLimit,
    // #[cfg(not(feature = "multicore"))]
    // pub pselect_times: u8,
}

pub struct ThreadInfo {
    pub trap_context: TrapContext,

    pub waker: Option<Waker>,

    pub cpu_mask: CpuMask,

    pub timeinfo: TimeInfo,

    pub clear_child_tid: Option<usize>,

    pub set_child_tid: Option<usize>,
}

pub struct SignalStruct {
    pub sigmask: SigMask, // 用于表明被阻塞的信号，任务不处理这些信号

    // pub sigactions: SigActions,
    pub sigucontext_ptr: AtomicUsize,

    pub sigstack: Option<SignalStack>,
}

impl SignalStruct {
    pub fn new() -> Self {
        Self {
            sigmask: SigMask::empty(),
            // sigactions: SigActions::new(),
            sigucontext_ptr: AtomicUsize::new(0),
            sigstack: None,
        }
    }
}

impl Task {
    pub fn token(&self) -> usize {
        self.memory_set.lock().token()
    }

    pub fn get_taskid(&self) -> usize {
        self.task_id.0
    }

    // pub fn get_tgid(self: &Arc<Self>) -> usize {
    //     self.get_leader().get_taskid()
    // }

    pub fn get_pgid(&self) -> usize {
        self.pgid.load(Ordering::SeqCst)
    }

    pub fn set_pgid(&self, pid: usize) {
        self.pgid.store(pid, Ordering::SeqCst);
    }

    pub fn tgid(&self) -> usize {
        self.tgid.load(Ordering::SeqCst)
    }

    // pub fn clear_child_tid(&self) -> Option<usize> {
    //     unsafe { (*self.threadinfo.get()).clear_child_tid }
    // }

    // pub fn set_tgid(&self, pid: TaskId) {
    //     self.tgid.store(pid.0, Ordering::SeqCst);
    // }

    // pub fn get_leader(self: &Arc<Self>) -> Arc<Task> {
    //     let task = &self.pcb().thread_group.group_leader;
    //     if task.is_none() {
    //         self.clone()
    //     } else {
    //         task.as_ref().unwrap().upgrade().unwrap()
    //     }
    // }

    pub fn is_group_leader(&self) -> bool {
        // self.lock().thread_group.is_group_leader()
        self.get_taskid() == self.tgid()
    }

    pub fn is_zombie(&self) -> bool {
        *self.task_status.lock() == TaskStatus::Zombie
    }

    pub fn set_zombie(&self) {
        *self.task_status.lock() = TaskStatus::Zombie;
    }

    pub fn set_exitcode(&self, exitcode: i32) {
        self.exitcode.store(exitcode, Ordering::SeqCst);
    }

    pub fn exitcode(&self) -> i32 {
        self.exitcode.load(Ordering::SeqCst)
    }

    pub fn set_exitsignal(&self, exitsignal: u8) {
        self.exit_signal.store(exitsignal, Ordering::SeqCst);
    }

    pub fn exitsignal(&self) -> u8 {
        self.exit_signal.load(Ordering::SeqCst)
    }

    pub fn pcb_map<T>(&self, f: impl FnOnce(&mut ProcessInfo) -> T) -> T {
        f(&mut self.pcb.lock())
    }

    pub fn thread_group_map<T>(&self, f: impl FnOnce(&mut ThreadGroup) -> T) -> T {
        f(&mut self.thread_group.lock())
    }

    pub fn futex_map<T>(&self, f: impl FnOnce(&mut FutexQueue) -> T) -> T {
        f(&mut self.futex_queue.lock())
    }

    /// Terminate this task
    pub fn terminate(&self) {
        self.set_zombie();
    }

    pub fn trap_context(&self) -> &TrapContext {
        unsafe { &(*self.threadinfo.get()).trap_context }
    }

    pub fn trap_context_mut(&self) -> &mut TrapContext {
        unsafe { &mut (*self.threadinfo.get()).trap_context }
    }

    // pub fn sig_context(&self) -> &Option<UContext> {
    //     unsafe { &(*self.sig_struct.get()).sigcontext }
    // }

    // pub fn sig_context_mut(&self) -> &mut Option<UContext> {
    //     unsafe { &mut (*self.sig_struct.get()).sigcontext }
    // }

    pub fn timeinfo(&self) -> &TimeInfo {
        unsafe { &(*self.threadinfo.get()).timeinfo }
    }

    pub fn timeinfo_mut(&self) -> &mut TimeInfo {
        unsafe { &mut (*self.threadinfo.get()).timeinfo }
    }

    pub fn sig_mask(&self) -> &SigMask {
        unsafe { &(*self.sig_struct.get()).sigmask }
    }

    pub fn sig_mask_mut(&self) -> &mut SigMask {
        unsafe { &mut (*self.sig_struct.get()).sigmask }
    }

    pub fn set_sig_mask(&self, sigmask: SigMask) {
        unsafe { (*self.sig_struct.get()).sigmask = sigmask }
    }

    pub fn set_sig_stack(&self, sigstack: SignalStack) {
        unsafe { (*self.sig_struct.get()).sigstack = Some(sigstack) }
    }

    // pub fn sig_actions(&self) -> &SigActions {
    //     unsafe { &(*self.sig_struct.get()).sigactions }
    // }

    // pub fn sig_actions_mut(&self) -> &mut SigActions {
    //     unsafe { &mut (*self.sig_struct.get()).sigactions }
    // }

    pub fn cpu_mask_mut(&self) -> &mut CpuMask {
        unsafe { &mut (*self.threadinfo.get()).cpu_mask }
    }

    pub fn cpu_mask(&self) -> &CpuMask {
        unsafe { &(*self.threadinfo.get()).cpu_mask }
    }

    pub fn sig_stack_mut(&self) -> &mut Option<SignalStack> {
        unsafe { &mut (*self.sig_struct.get()).sigstack }
    }

    pub fn sig_stack(&self) -> &Option<SignalStack> {
        unsafe { &(*self.sig_struct.get()).sigstack }
    }

    pub fn clear_child_tid(&self) -> Option<usize> {
        unsafe { (*self.threadinfo.get()).clear_child_tid }
    }

    pub fn set_tid_address(&self, tidptr: usize) {
        unsafe { (*self.threadinfo.get()).set_child_tid = Some(tidptr) };
    }

    pub fn set_clear_tid_address(&self, tidptr: usize) {
        unsafe { (*self.threadinfo.get()).clear_child_tid = Some(tidptr) };
    }

    pub fn waker(&self, waker: Waker) {
        unsafe { (*self.threadinfo.get()).waker = Some(waker) };
    }

    pub fn get_waker(&self) -> &Option<Waker> {
        unsafe { &(*self.threadinfo.get()).waker }
    }

    pub fn wake(&self) {
        debug_assert!(!(self.is_zombie()));
        let waker = self.get_waker();
        waker.as_ref().unwrap().wake_by_ref();
    }

    /// Set the signal context for the current task
    // pub fn set_signal_context(&self, signal_context: UContext) {
    //     unsafe {
    //         (*self.sig_struct.get()).sigucontext_ptr = Some(signal_context);
    //     }
    // }

    pub fn sig_ucontext_ptr(&self) -> usize {
        unsafe {
            (*self.sig_struct.get())
                .sigucontext_ptr
                .load(Ordering::Relaxed)
        }
    }

    pub fn set_sig_ucontext_ptr(&self, ptr: usize) {
        unsafe {
            (*self.sig_struct.get())
                .sigucontext_ptr
                .store(ptr, Ordering::Relaxed);
        }
    }

    ///
    pub fn proc_recv_siginfo(&self, siginfo: SigInfo) {
        // let mut sig_delivered = false;
        info!(
            "proc {:?} recv signal:{:?}",
            self.get_taskid(),
            siginfo.si_signo
        );
        self.thread_group_map(|tgroup| {
            for (_, task) in tgroup.tasks.iter() {
                if let Some(task) = task.upgrade() {
                    // if task.sig_mask().if_contains(siginfo.si_signo) {
                    //     continue;
                    // };
                    task.thread_recv_siginfo(siginfo);
                }
            }
        });
    }

    /// todo:: Add signal waker
    pub fn thread_recv_siginfo(&self, siginfo: SigInfo) {
        info!(
            "thread {:?} recv signal:{:?}",
            self.get_taskid(),
            siginfo.si_signo
        );
        self.pending_signals.lock().push_with_check(siginfo);
        if self
            .pending_signals
            .lock()
            .should_wake
            .if_contains(siginfo.si_signo as u32)
        {
            self.wake()
        };
    }

    #[allow(unused)]
    /// Set sigaction for all threads in  process
    pub fn set_sigaction(&self, signum: usize, new_sigaction: KSigAction) {
        self.thread_group_map(|tgroup| {
            for (_, thread) in tgroup.tasks.iter() {
                if let Some(thread) = thread.upgrade() {
                    thread
                        .sigactions
                        .lock()
                        .set_sigaction(signum, new_sigaction)
                }
            }
            // trace!("set sigaction for all threads in process");
        });
    }

    pub fn interrupt_count(&self, interupt_num: usize) {
        let mut lock = self.interrupt_count.lock();
        if let Some(count) = lock.get_mut(&interupt_num) {
            *count += 1;
        } else {
            lock.insert(interupt_num, 0);
        };
    }

    #[allow(unused)]
    pub fn remove_child(self: &Arc<Self>, child: &Arc<Task>) {
        let children = &mut self.pcb().children;
        let index = children.iter().position(|c| Arc::ptr_eq(c, child)).unwrap();
        children.remove(index);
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
    fn drop(&mut self) {
        port_manager_recycle_port_table(self.get_taskid());

        info!(
            "Task {} died! Process id {}",
            self.get_taskid(),
            self.tgid()
        );
    }
}

impl ProcessInfo {
    // fn status(&self) -> TaskStatus {
    //     self.task_status
    // }

    // pub fn is_zombie(&self) -> bool {
    //     self.status() == TaskStatus::Zombie
    // }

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
                child.is_zombie() && (child.get_taskid() == pid as usize || pid == -1)
            })
            .map(|(index, _)| index);
        res
    }
}

impl Task {
    ///
    pub fn pcb(&self) -> kernel_sync::spin::SpinMutexGuard<ProcessInfo, KernelLockAction> {
        self.pcb.lock()
    }

    /// 通过 elf 数据新建一个任务控制块，
    /// 目前仅用于内核中手动创建唯一一个初始进程 initproc
    pub async fn new(initproc: Arc<dyn File>) {
        // 解析传入的 ELF 格式数据构造应用的地址空间 memory_set 并获得其他信息
        let LoadedELF {
            memory_set,
            elf_entry: entry_point,
            user_stack_top: user_sp,
            auxs: _,
        } = MemorySet::load_elf(initproc.clone()).await;
        let _ = initproc.delete();
        let taskid = tid_alloc();
        let tgid: usize = taskid.0;
        let task = Arc::new(Self {
            task_id: taskid,
            task_status: SpinMutex::new(TaskStatus::Ready),
            pgid: AtomicUsize::new(0),
            tgid: AtomicUsize::new(tgid),
            pending_signals: Arc::new(SpinMutex::new(PendingSigs::new())),
            sigactions: Arc::new(SpinMutex::new(SigActions::new())),
            memory_set: Arc::new(SpinMutex::new(memory_set)),
            fd_table: Arc::new(SpinMutex::new(FdTable::new())),
            thread_group: Arc::new(SpinMutex::new(ThreadGroup::new())),
            futex_queue: Arc::new(SpinMutex::new(FutexQueue::new())),
            pcb: Arc::new(SpinMutex::new(ProcessInfo {
                trap_cause: None,
                parent: None,
                children: Vec::new(),
                // thread_group: ThreadGroup::new(),
                // exit_code: None,
                current_path: AbsolutePath::from_str("/"), // cwd
                interval_timer: None,
                rlimit_nofile: RLimit::new(FD_LIMIT, FD_LIMIT),
                robust_list: RobustList::default(),
                // futex_queue: FutexQueue::new(),
                // #[cfg(not(feature = "multicore"))]
                // pselect_times: 0,
            })),
            threadinfo: SyncUnsafeCell::new(ThreadInfo {
                trap_context: {
                    let trap_cx = TrapContext::app_init_context(entry_point, user_sp);
                    trap_cx
                },
                cpu_mask: CpuMask::new(),
                waker: None,
                clear_child_tid: None,
                set_child_tid: None,
                timeinfo: TimeInfo::new(),
            }),
            exit_signal: AtomicU8::new(0),
            sig_struct: SyncUnsafeCell::new(SignalStruct::new()),
            interrupt_count: SpinMutex::new(BTreeMap::new()),
            exitcode: AtomicI32::new(0),
        });
        task.thread_group.lock().add(task.clone());
        debug!("create a new task, pid {}", task.get_taskid());
        TASK_MANAGER.add(&task);
        PROCESS_GROUP_MANAGER.add_new_group(task.get_pgid());
        spawn_utask(task);
    }
    // todo:
    pub fn init_ustack(
        &self,
        user_sp: usize,
        args: Vec<String>,
        envs: Vec<String>,
        auxs: &mut Vec<AuxEntry>,
    ) -> (usize, usize, usize, usize) {
        fn push_slice<T: Copy>(user_sp: &mut usize, slice: &[T]) {
            let mut sp = *user_sp;
            sp -= core::mem::size_of_val(slice);
            sp -= sp % core::mem::align_of::<T>();
            check_mut_slice(sp as *mut u8, slice.len());
            unsafe { core::slice::from_raw_parts_mut(sp as *mut T, slice.len()) }
                .copy_from_slice(slice);

            *user_sp = sp
        }
        let mut user_sp = user_sp;

        // argv is a vector of each arg's addr
        let mut argv = vec![0; args.len()];
        // envp is a vector of each env's addr
        let mut envp = vec![0; envs.len()];
        // Copy each env to the newly allocated stack
        for i in 0..envs.len() {
            // Here we leave one byte to store a '\0' as a terminator
            user_sp -= envs[i].len() + 1;
            check_mut_slice(user_sp as *mut u8, envs[i].len() + 1);
            let p: *mut u8 = user_sp as *mut u8;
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
            check_mut_slice(user_sp as *mut u8, args[i].len() + 1);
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
        check_mut_slice(p as *mut u8, platform.len());
        unsafe {
            p.copy_from(platform.as_ptr(), platform.len());
            *((p as usize + platform.len()) as *mut u8) = 0;
        }

        // Copy 16 random bytes(here is 0)
        user_sp -= 16;
        check_mut_slice(user_sp as *mut u8, 16);
        auxs.push(AuxEntry(AT_RANDOM, user_sp as usize));
        // Padding
        user_sp -= user_sp % 16;

        // auxs.push(AuxEntry(AT_EXECFN, argv[0] as usize)); // file name
        auxs.push(AuxEntry(AT_NULL, 0 as usize)); // end

        // Construct auxv
        debug!("auxv len {}", auxs.len());
        let len = auxs.len() * core::mem::size_of::<AuxEntry>();
        user_sp -= len;
        check_mut_slice(user_sp as *mut u8, len);
        // let auxv_base = user_sp;
        for i in 0..auxs.len() {
            unsafe {
                *((user_sp + i * core::mem::size_of::<AuxEntry>()) as *mut usize) = auxs[i].0;
                *((user_sp + i * core::mem::size_of::<AuxEntry>() + core::mem::size_of::<usize>())
                    as *mut usize) = auxs[i].1;
            }
        }

        // Construct envp
        let len = (envs.len() + 1) * core::mem::size_of::<usize>();
        user_sp -= len;
        check_mut_slice(user_sp as *mut u8, len);
        let envp_base = user_sp;
        for i in 0..envs.len() {
            unsafe {
                *((envp_base + i * core::mem::size_of::<usize>()) as *mut usize) = envp[i];
            }
        }
        unsafe {
            *((envp_base + envs.len() * core::mem::size_of::<usize>()) as *mut usize) = 0;
        }

        // 把环境变量指针压入栈中
        // push_slice(&mut user_sp, &[null::<u8>()]);
        // push_slice(&mut user_sp, envp.as_slice());
        // let envp_base = user_sp;

        // Construct argv
        // let len = (args.len() + 1) * core::mem::size_of::<usize>();
        // user_sp -= len;
        // let argv_base = user_sp;
        // for i in 0..args.len() {
        //     unsafe {
        //         *((argv_base + i * core::mem::size_of::<usize>()) as *mut usize) =
        // argv[i];     }
        // }
        // unsafe {
        //     *((argv_base + args.len() * core::mem::size_of::<usize>()) as *mut usize)
        // = 0; }
        // 把参数指针压入栈中
        push_slice(&mut user_sp, &[null::<u8>()]);
        push_slice(&mut user_sp, argv.as_slice());
        let argv_base = user_sp;

        // We save the argc just below the argv_base.
        // Note that this is required by POSIX
        // user_sp -= core::mem::size_of::<usize>();
        // unsafe {
        //     *(user_sp as *mut usize) = args.len();
        // }
        info!("push slice");
        push_slice(&mut user_sp, &[args.len()]);
        (user_sp, args.len(), argv_base, envp_base)
    }

    /// 用来实现 exec 系统调用，即当前进程加载并执行另一个 ELF 格式可执行文件
    pub async fn exec(self:&Arc<Self>, elf_file: Arc<dyn File>, args: Vec<String>, envs: Vec<String>) {
        // 从 ELF 文件生成一个全新的地址空间并直接替换
        let LoadedELF {
            memory_set,
            user_stack_top: user_sp,
            elf_entry: entry_point,
            mut auxs,
        } = MemorySet::load_elf(elf_file).await;
        // terminate_all_tasks_except_process();
        let tasks = self.thread_group_map(|tgroup| {
            let mut tasks = Vec::new();
            for (_, task) in tgroup.tasks.iter_mut() {
                tasks.push(task.upgrade().unwrap());
            }
            tasks
        });
        for t in tasks {
            if !t.is_group_leader() {
                trace!("task {:?} terminate",t.get_taskid());
                t.terminate();
            }
        }
        memory_set.change_pagetable();
        let mut ms = self.memory_set.lock();
        *ms = memory_set;
        drop(ms);

        // info!("begin init ustack");
        let (user_sp, argc, argv_base, envp_base) =
            self.init_ustack(user_sp, args, envs, &mut auxs);
        // Initialize trap_cx
        info!("entry {:#x}, sp {:#x}", entry_point, user_sp);
        #[cfg(not(feature = "uitest"))]
        self.fd_table.lock().close_on_exec();

        self.trap_context_mut().update_user_context(
            entry_point,
            user_sp,
            argc,
            argv_base,
            envp_base,
        );
        self.sigactions.lock().reset_self();
    }

    /// 用来实现 fork 系统调用，即当前进程 fork 出来一个与之几乎相同的子进程
    pub fn process_fork(self: &Arc<Task>, flags: CloneFlags) -> Arc<Task> {
        let mut parent_pcb = self.pcb();

        let trap_context = *self.trap_context_mut();
        let memory_set;
        // 拷贝用户地址空间
        if flags.contains(CloneFlags::VM) {
            memory_set = self.memory_set.clone();
        } else {
            memory_set = Arc::new(SpinMutex::new(MemorySet::from_copy_on_write(
                &mut self.memory_set.lock(),
            )));
            riscv::asm::sfence_vma_all();
        }
        let taskid = tid_alloc();
        info!(
            "[fork]: process fork pid {}, parent process pid {}",
            taskid.0, self.task_id.0
        );

        // copy fd table
        let fd_table = if flags.contains(CloneFlags::FILES) {
            self.fd_table.clone()
        } else {
            // let mut new_fd_table = Vec::new();
            // let pfd_table_ref = &self.fd_table.lock().table;
            // for fd in pfd_table_ref.iter() {
            //     if let Some(file) = fd {
            //         new_fd_table.push(Some(file.clone()));
            //     } else {
            //         new_fd_table.push(None);
            //     }
            // }
            // new_fd_table
            Arc::new(SpinMutex::new(self.fd_table.lock().clone()))
        };
        let tgid = taskid.0;
        let pgid = self.get_pgid();
        // do not know if need sighand
        let child_task = Arc::new(Self {
            task_id: taskid,
            task_status: SpinMutex::new(TaskStatus::Ready),
            pgid: AtomicUsize::new(pgid),
            tgid: AtomicUsize::new(tgid),
            pending_signals: Arc::new(SpinMutex::new(PendingSigs::new())),
            sigactions: if flags.contains(CloneFlags::SIGHAND) {
                self.sigactions.clone()
            // } else if flags.contains(CloneFlags::CHILD_CLEAR_SIGHAND) {
            //     Arc::new(SpinMutex::new(SigActions::new()))
            } else {
                // parent sigactions
                // self.sigactions.clone()
                // Arc::new(SpinMutex::new(SigActions::new()))
                Arc::new(SpinMutex::new(self.sigactions.lock().clone()))
            },
            memory_set,
            fd_table,
            thread_group: Arc::new(SpinMutex::new(ThreadGroup::new())),
            futex_queue: Arc::new(SpinMutex::new(FutexQueue::new())),
            pcb: Arc::new(SpinMutex::new(ProcessInfo {
                trap_cause: None,
                // thread_group: ThreadGroup::new(),
                parent: Some(Arc::downgrade(self)),
                children: Vec::new(),
                current_path: parent_pcb.current_path.clone(),
                interval_timer: None,
                rlimit_nofile: RLimit::new(FD_LIMIT, FD_LIMIT),
                robust_list: RobustList::default(),
                // futex_queue: FutexQueue::new(),
                // #[cfg(not(feature = "multicore"))]
                // pselect_times: 0,
            })),
            exit_signal: AtomicU8::new(0),
            threadinfo: SyncUnsafeCell::new(ThreadInfo {
                trap_context,
                cpu_mask: CpuMask::new(),
                waker: None,
                clear_child_tid: None,
                set_child_tid: None,
                timeinfo: TimeInfo::new(),
            }),
            sig_struct: SyncUnsafeCell::new(SignalStruct::new()),
            interrupt_count: SpinMutex::new(BTreeMap::new()),
            exitcode: AtomicI32::new(0),
        });

        child_task
            .thread_group
            .lock()
            .add_leader(child_task.clone());
        parent_pcb.children.push(child_task.clone());
        PROCESS_GROUP_MANAGER.add_process(child_task.get_pgid(), child_task.get_taskid());
        child_task
    }

    pub fn thread_fork(self: &Arc<Task>, flags: CloneFlags) -> Arc<Task> {
        let trap_context = *self.trap_context_mut();
        let tgid = self.tgid();
        let pgid = self.get_pgid();
        // 拷贝用户地址空间
        let memory_set;
        if flags.contains(CloneFlags::VM) {
            memory_set = self.memory_set.clone();
        } else {
            memory_set = Arc::new(SpinMutex::new(MemorySet::from_copy_on_write(
                &mut self.memory_set.lock(),
            )));
            riscv::asm::sfence_vma_all();
        }
        let taskid = tid_alloc();
        info!(
            "[fork]: child thread tid {}, parent process pid {}",
            taskid.0, self.task_id.0
        );
        let fd_table = if flags.contains(CloneFlags::FILES) {
            self.fd_table.clone()
        } else {
            // let mut new_fd_table = Vec::new();
            // let pfd_table_ref = &self.fd_table.lock().table;
            // for fd in pfd_table_ref.iter() {
            //     if let Some(file) = fd {
            //         new_fd_table.push(Some(file.clone()));
            //     } else {
            //         new_fd_table.push(None);
            //     }
            // }
            // new_fd_table
            Arc::new(SpinMutex::new(self.fd_table.lock().clone()))
        };
        let child_task = Arc::new(Self {
            task_id: taskid,
            task_status: SpinMutex::new(TaskStatus::Ready),
            tgid: AtomicUsize::new(tgid),
            pgid: AtomicUsize::new(pgid),
            pending_signals: Arc::new(SpinMutex::new(PendingSigs::new())),
            thread_group: self.thread_group.clone(),
            futex_queue: self.futex_queue.clone(),
            sigactions: if flags.contains(CloneFlags::SIGHAND) {
                self.sigactions.clone()
            // } else if flags.contains(CloneFlags::CHILD_CLEAR_SIGHAND) {
            //     Arc::new(SpinMutex::new(SigActions::new()))
            } else {
                // parent sigactions
                // Arc::new(SpinMutex::new(SigActions::new()))
                Arc::new(SpinMutex::new(self.sigactions.lock().clone()))
            },
            memory_set,
            fd_table,
            pcb: self.pcb.clone(),
            exit_signal: AtomicU8::new(0),
            threadinfo: SyncUnsafeCell::new(ThreadInfo {
                trap_context,
                cpu_mask: CpuMask::new(),
                waker: None,
                clear_child_tid: None,
                set_child_tid: None,
                timeinfo: TimeInfo::new(),
            }),
            sig_struct: SyncUnsafeCell::new(SignalStruct::new()),
            interrupt_count: SpinMutex::new(BTreeMap::new()),
            exitcode: AtomicI32::new(0),
        });
        child_task.thread_group.lock().add(child_task.clone());
        child_task
    }

    /// Attempt to load a page on demand.
    /// - va: Virtual address of the page fault
    ///
    /// Used for:
    /// - User mode: handler page fault
    /// - Kernel mode: translate_bytes_buffer
    pub fn check_lazy_async(self:&Arc<Self>, va: VirtAddr) -> isize {
        // println!("taskid: {:?}",self.get_taskid());
        // println!("[check_lazy] va: {:#x}", va.0);
        let mut memory_set = self.memory_set.lock();
        let mmap_start = memory_set.mmap_manager.mmap_start;
        // println!("[check_lazy] mmap_start: {:#x}", mmap_start.0);
        let mmap_end = memory_set.mmap_manager.mmap_top;
        // println!("[check_lazy] mmap_end: {:#x}", mmap_end.0);
        let heap_start = VirtAddr::from(memory_set.brk_start);
        // println!("[check_lazy] heap_start: {:#x}", heap_start.0);
        let heap_end = VirtAddr::from(memory_set.brk_start + USER_HEAP_SIZE);
        // println!("[check_lazy] heap_end: {:#x}", heap_end.0);
        let stack_start = VirtAddr::from(memory_set.user_stack_start);
        // println!("[check_lazy] stack_start: {:#x}", stack_start.0);
        let stack_end = VirtAddr::from(memory_set.user_stack_end);
        // println!("[check_lazy] stack_end: {:#x}", stack_end.0);
        // fork
        let vpn: VirtPageNum = va.floor();
        let pte = memory_set.translate(vpn);
        if pte.is_some() && pte.unwrap().is_cow() {
            info!("cow alloc");
            let former_ppn = pte.unwrap().ppn();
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
        if va >= stack_start && va <= stack_end {
            info!("[check_lazy] lazy_alloc_stack va:{:#x}", va.0);
            memory_set.lazy_alloc_stack(va.floor())
        } else if va >= heap_start && va <= heap_end {
            info!("[check_lazy] lazy_alloc_heap");
            memory_set.lazy_alloc_heap(va.floor())
        } else if va >= mmap_start && va < mmap_end {
            info!("[check_lazy] lazy_alloc_mmap");
            block_on(async{memory_set.lazy_mmap(vpn).await});
            0
        } else {
            info!("false virtaddr can not lazy");
            warn!("[check_lazy] {:x?}", va);
            warn!("[check_lazy] mmap_start: 0x{:x}", mmap_start.0);
            warn!("[check_lazy] mmap_end: 0x{:x}", mmap_end.0);
            warn!("[check_lazy] heap_start: 0x{:x}", heap_start.0);
            warn!("[check_lazy] heap_end: 0x{:x}", heap_end.0);
            warn!("[check_lazy] stack_start: 0x{:x}", stack_start.0);
            warn!("[check_lazy] stack_end: 0x{:x}", stack_end.0);
            -2
        }
    }

    pub fn check_lazy(self: &Arc<Self>, va: VirtAddr) -> isize {
        let mut memory_set = self.memory_set.lock();
        let mmap_start = memory_set.mmap_manager.mmap_start;
        // trace!("[check_lazy] mmap_start: {:#x}", mmap_start.0);
        let mmap_end = memory_set.mmap_manager.mmap_top;
        // trace!("[check_lazy] mmap_end: {:#x}", mmap_end.0);
        let heap_start = VirtAddr::from(memory_set.brk_start);
        // trace!("[check_lazy] heap_start: {:#x}", heap_start.0);
        let heap_end = VirtAddr::from(memory_set.brk_start + USER_HEAP_SIZE);
        // trace!("[check_lazy] heap_end: {:#x}", heap_end.0);
        let stack_start = VirtAddr::from(memory_set.user_stack_start);
        // trace!("[check_lazy] stack_start: {:#x}", stack_start.0);
        let stack_end = VirtAddr::from(memory_set.user_stack_end);
        // trace!("[check_lazy] stack_end: {:#x}", stack_end.0);
        // fork
        let vpn: VirtPageNum = va.floor();
        let pte = memory_set.translate(vpn);
        if pte.is_none() {
            return block_on(async {
                // lazy map / lazy alloc heap / lazy alloc stack
                if va >= stack_start && va <= stack_end {
                    debug!("[check_lazy] lazy_alloc_stack va:{:#x}", va.0);
                    memory_set.lazy_alloc_stack(va.floor())
                } else if va >= heap_start && va <= heap_end {
                    debug!("[check_lazy] lazy_alloc_heap");
                    memory_set.lazy_alloc_heap(va.floor())
                } else if va >= mmap_start && va < mmap_end {
                    debug!("[check_lazy] lazy_alloc_mmap");
                    memory_set.lazy_mmap(vpn).await;
                    0
                } else {
                    warn!("[check_lazy] {:x?}", va);
                    warn!("[check_lazy] mmap_start: 0x{:x}", mmap_start.0);
                    warn!("[check_lazy] mmap_end: 0x{:x}", mmap_end.0);
                    warn!("[check_lazy] heap_start: 0x{:x}", heap_start.0);
                    warn!("[check_lazy] heap_end: 0x{:x}", heap_end.0);
                    warn!("[check_lazy] stack_start: 0x{:x}", stack_start.0);
                    warn!("[check_lazy] stack_end: 0x{:x}", stack_end.0);
                    -2
                }
            });
        };
        if pte.is_some() && pte.unwrap().is_cow() {
            // trace!("[check_lazy] pte is cow");
            let former_ppn = pte.unwrap().ppn();
            return memory_set.cow_alloc(vpn, former_ppn);
        } else if pte.is_some() && !pte.unwrap().writable() {
            // trace!("[check_lazy] pte is unwritable");
            let former_ppn = pte.unwrap().ppn();
            return memory_set.cow_alloc(vpn, former_ppn);
        } else {
            if let Some(pte1) = pte {
                if pte1.is_valid() {
                    // trace!("[check_lazy] pte is valid");
                    debug!("[check_lazy] pte is valid");
                    return -4;
                }
            }
        }
        // lazy map / lazy alloc heap / lazy alloc stack
        if va >= stack_start && va <= stack_end {
            debug!("[check_lazy] lazy_alloc_stack va:{:#x}", va.0);
            memory_set.lazy_alloc_stack(va.floor())
        } else if va >= heap_start && va <= heap_end {
            debug!("[check_lazy] lazy_alloc_heap");
            memory_set.lazy_alloc_heap(va.floor())
        } else {
            warn!("[check_lazy] {:x?}", va);
            warn!("[check_lazy] mmap_start: 0x{:x}", mmap_start.0);
            warn!("[check_lazy] mmap_end: 0x{:x}", mmap_end.0);
            warn!("[check_lazy] heap_start: 0x{:x}", heap_start.0);
            warn!("[check_lazy] heap_end: 0x{:x}", heap_end.0);
            warn!("[check_lazy] stack_start: 0x{:x}", stack_start.0);
            warn!("[check_lazy] stack_end: 0x{:x}", stack_end.0);
            -2
        }
    }

    pub fn check_lazy_for_write(&self, va: VirtAddr) -> isize {
        let vpn: VirtPageNum = va.floor();
        let mut memory_set = self.memory_set.lock();
        let pte = memory_set.translate(vpn);
        if pte.is_some() {
            return 0;
        }

        let mmap_start = memory_set.mmap_manager.mmap_start;
        let mmap_end = memory_set.mmap_manager.mmap_top;
        let heap_start = VirtAddr::from(memory_set.brk_start);
        let heap_end = VirtAddr::from(memory_set.brk_start + USER_HEAP_SIZE);
        let stack_start = VirtAddr::from(memory_set.user_stack_start);
        let stack_end = VirtAddr::from(memory_set.user_stack_end);
        // fork

        // lazy map / lazy alloc heap / lazy alloc stack
        if va >= stack_start && va <= stack_end {
            debug!("[check_lazy] lazy_alloc_stack va:{:#x}", va.0);
            memory_set.lazy_alloc_stack(va.floor())
        } else if va >= heap_start && va <= heap_end {
            debug!("[check_lazy] lazy_alloc_heap");
            memory_set.lazy_alloc_heap(va.floor())
        } else {
            warn!("[check_lazy] {:x?}", va);
            warn!("[check_lazy] mmap_start: 0x{:x}", mmap_start.0);
            warn!("[check_lazy] mmap_end: 0x{:x}", mmap_end.0);
            warn!("[check_lazy] heap_start: 0x{:x}", heap_start.0);
            warn!("[check_lazy] heap_end: 0x{:x}", heap_end.0);
            warn!("[check_lazy] stack_start: 0x{:x}", stack_start.0);
            warn!("[check_lazy] stack_end: 0x{:x}", stack_end.0);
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
        let fd_table: Vec<Option<Arc<dyn File>>> = self.fd_table.lock().table.clone();
        let mut memory_set = self.memory_set.lock();
        let mut start_va = VirtAddr::from(0);

        if addr == 0 {
            start_va = memory_set.mmap_manager.get_mmap_top();
        }
        if flags.contains(MmapFlags::MAP_FIXED) {
            start_va = VirtAddr::from(addr);
            memory_set.mmap_manager.remove(start_va, length);
        }

        let file = if flags.contains(MmapFlags::MAP_ANONYMOUS) {
            None
        } else {
            fd_table[fd as usize].clone()
        };
        info!(
            "mmap_manager push start va :{:#x} , length {:#x}",
            start_va.0, length
        );

        memory_set
            .mmap_manager
            .push(start_va, length, prot, flags, offset, file);
        // memory_set.lazy_mmap(start_va.floor()).await;
        drop(memory_set);
        start_va.0
    }

    pub fn munmap(&self, addr: usize, length: usize) -> isize {
        let start_va = VirtAddr(addr);
        // There may be cases where munmap is called without accessing the mmaped region
        // directly. It is necessary to check whether the mmaped area has been
        // accessed (i.e., whether lazy_mmap has been triggered) to prevent
        // panics caused by unmapping page table entries that do not exist.
        // This situation occurred during copy-on-write and has been handled
        // (MmapPage.valid). Refer to the from_copy_on_write function for
        // details.
        self.memory_set.lock().mmap_manager.remove(start_va, length);
        0
    }

    pub fn grow_proc(&self, grow_size: isize) -> usize {
        let mut memory_set = self.memory_set.lock();
        let brk = memory_set.brk;
        let brk_start = memory_set.brk_start;
        if grow_size > 0 {
            let growed_addr: usize = brk + grow_size as usize;
            let limit = brk_start + USER_HEAP_SIZE;
            if growed_addr > limit {
                panic!(
                    "process doesn't have enough memsize to grow! limit:0x{:x}, heap_pt:0x{:x}, growed_addr:0x{:x}, pid:{}",
                    limit,
                    brk,
                    growed_addr,
                    self.task_id.0
                );
            }
            memory_set.brk = growed_addr;
        } else {
            let shrinked_addr: usize = brk + grow_size as usize;
            if shrinked_addr < brk_start {
                panic!("Memory shrinked to the lowest boundary!")
            }
            memory_set.brk = shrinked_addr;
        }
        return memory_set.brk;
    }
}
