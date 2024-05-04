use alloc::{boxed::Box, sync::Arc};
use core::{arch::asm, cell::SyncUnsafeCell};

use config::PAGE_SIZE;
use hart::env::EnvContext;
use kmem::{kvmm::acquire_kvmm, page_table::PageTable};
use log::{debug, info};
use riscv::register::sstatus::{self, FS};
use trap::ctx::TrapContext;

use super::{tcb::TaskControlBlock, thread::Thread};

pub struct Processor {
    id: usize,
    idle_task_cx: Option<Box<TaskContext>>, // 当前处理器上的 idle 控制流的任务上下文
    kstack_bottom: usize,                   // Every processor has its own kernel stack
}

impl Default for Processor {
    fn default() -> Self {
        Self::new()
    }
}

impl Processor {
    pub const fn new() -> Self {
        Self {
            id: 0,
            idle_task_cx: None,
            kstack_bottom: 0,
        }
    }

    pub fn set_id(&mut self, id: usize) {
        self.id = id;
    }

    pub fn get_id(&self) -> usize {
        self.id
    }

    pub fn set_stack(&mut self, kstack: usize) {
        self.kstack_bottom = kstack;
    }

    pub fn env(&self) -> &EnvContext {
        self.idle_task_cx.as_ref().unwrap().env()
    }

    pub fn env_mut(&mut self) -> &mut EnvContext {
        self.idle_task_cx.as_mut().unwrap().env_mut()
    }

    pub fn current_thread(&self) -> &Arc<Thread> {
        &self.idle_task_cx.as_ref().unwrap().task_ctx().thread
    }

    pub fn is_idle(&self) -> bool {
        self.idle_task_cx.is_none() || self.idle_task_cx.as_ref().unwrap().is_idle()
    }

    pub fn init_local_ctx(&mut self) {
        self.idle_task_cx = Some(Box::new(TaskContext::new(None, None)));
    }

    pub fn change_page_table(&mut self, page_table: Arc<SyncUnsafeCell<PageTable>>) {
        let task_ctx = self.idle_task_cx.as_mut().unwrap().task_ctx_mut();
        task_ctx.page_table = page_table;
    }

    pub fn push_task(&mut self, task: &mut Box<TaskContext>) {
        let new_env = task.env();
        let old_env = self.env();
        EnvContext::env_change(new_env, old_env);
        if self.is_idle()
            || task.task_ctx().thread.process.get_pid()
                != self
                    .idle_task_cx
                    .as_ref()
                    .unwrap()
                    .task_ctx()
                    .thread
                    .process
                    .get_pid()
        {
            assert!(!task.is_idle());
            // Only flush tlb when switching process
            unsafe {
                (*task.task_ctx().page_table.get()).activate();
            }
        }
        core::mem::swap(self.idle_task_cx.as_mut().unwrap(), task);
    }

    pub fn pop_task(&mut self, task: &mut Box<TaskContext>) {
        let new_env = task.env();
        let old_env = self.env();
        EnvContext::env_change(new_env, old_env);
        PageTable::from_token(acquire_kvmm().token()).activate();
        // task.task_ctx().page_table.activate();
        core::mem::swap(self.idle_task_cx.as_mut().unwrap(), task);
    }

    pub fn push_kernel_task(&mut self, task: &mut Box<TaskContext>) {
        let new_env = task.env();
        let old_env = self.env();
        EnvContext::env_change(new_env, old_env);
        core::mem::swap(self.idle_task_cx.as_mut().unwrap(), task);
    }

    pub fn pop_kernel_task(&mut self, task: &mut Box<TaskContext>) {
        let new_env = task.env();
        let old_env = self.env();
        EnvContext::env_change(new_env, old_env);
        core::mem::swap(self.idle_task_cx.as_mut().unwrap(), task);
    }
}

const DEFAULT_HART: Processor = Processor::new();
pub static mut HARTS: [Processor; 4] = [DEFAULT_HART; 4];

pub fn init(hart_id: usize) {
    debug!("start to init hart {}...", hart_id);
    unsafe {
        set_local_hart(hart_id);
    }
    set_hart_stack();
    unsafe {
        sstatus::set_fs(FS::Initial);
    }
    debug!("init hart {} finished", hart_id);
}

pub unsafe fn acquire_processor_by_id(hart_id: usize) -> &'static mut Processor {
    &mut HARTS[hart_id]
}

pub fn set_hart_stack() {
    let h = get_current_processor();
    let sp: usize;
    unsafe {
        asm!("mv {}, sp", out(reg) sp);
    }
    println!("[kernel][hart{}] set_hart_stack: sp {:#x}", h.id, sp);
    h.set_stack((sp & !(PAGE_SIZE - 1)) + PAGE_SIZE);
}

/// Set the cpu hart control block according to `hard_id`
pub unsafe fn set_local_hart(hart_id: usize) {
    let hart = acquire_processor_by_id(hart_id);
    hart.id = hart_id;
    let hart_addr = hart as *const _ as usize;
    info!("hart_addr : {:x}", hart_addr);
    asm!("mv tp, {}", in(reg) hart_addr);
}

/// Get the current local hart
pub fn get_current_processor() -> &'static mut Processor {
    unsafe {
        let tp: usize;
        asm!("mv {}, tp", out(reg) tp);
        &mut *(tp as *mut Processor)
    }
}

pub fn take_current_task() -> &'static Arc<TaskControlBlock> {
    &take_current_thread().process
}

pub fn take_current_thread() -> &'static Arc<Thread> {
    &get_current_processor().current_thread()
}

pub fn take_current_trap_cx() -> &'static mut TrapContext {
    get_current_processor().current_thread().trap_context_mut()
}

pub fn take_local_env() -> &'static mut EnvContext {
    get_current_processor().env_mut()
}
/// 从全局变量 `PROCESSOR` 中取出当前正在执行任务的用户地址空间 token
pub fn current_user_token() -> usize {
    let task = take_current_task();
    let token = task.lock().get_user_token();

    token
}

pub struct TaskContext {
    user_task_ctx: Option<UserTaskContext>,
    pub env: EnvContext,
}

pub struct UserTaskContext {
    pub thread: Arc<Thread>,
    pub page_table: Arc<SyncUnsafeCell<PageTable>>,
}

impl TaskContext {
    pub fn new(user_task_ctx: Option<UserTaskContext>, env: Option<EnvContext>) -> Self {
        let env = match env {
            Some(env) => env,
            None => EnvContext::new(),
        };
        Self { user_task_ctx, env }
    }

    pub fn task_ctx_mut(&mut self) -> &mut UserTaskContext {
        match self.user_task_ctx.as_mut() {
            Some(user_ctx) => user_ctx,
            None => panic!("Idle LocalContext"),
        }
    }

    pub fn task_ctx(&self) -> &UserTaskContext {
        match self.user_task_ctx.as_ref() {
            Some(user_ctx) => user_ctx,
            None => panic!("Idle LocalContext"),
        }
    }

    pub fn env_mut(&mut self) -> &mut EnvContext {
        &mut self.env
    }

    pub fn env(&self) -> &EnvContext {
        &self.env
    }

    /// Whether there is no user task now(i.e. kernel thread is running)
    pub fn is_idle(&self) -> bool {
        self.user_task_ctx.is_none()
    }
}

pub struct SumGuard {}

impl SumGuard {
    pub fn new() -> Self {
        take_local_env().sum_inc();
        Self {}
    }
}

impl Drop for SumGuard {
    fn drop(&mut self) {
        take_local_env().sum_dec();
    }
}
