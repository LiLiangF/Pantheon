use alloc::{boxed::Box, sync::Arc};
use core::{
    arch::asm,
    cell::{SyncUnsafeCell, UnsafeCell},
};

use config::{NCPU, PAGE_SIZE};
use hart::env::EnvContext;
use log::{debug, info};
use riscv::register::sstatus::{self, FS};
use trap::ctx::TrapContext;

use super::task::{Task, TaskControlBlock};
use crate::kmm::refresh_tlb;

pub struct Processor {
    id: usize,
    task: Option<Arc<Task>>, // 当前处理器上的 idle 控制流的任务上下文
    env: EnvContext,
    kstack_bottom: usize, // Every processor has its own kernel stack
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
            task: None,
            kstack_bottom: 0,
            env: EnvContext::new(),
        }
    }

    pub fn set_stack(&mut self, kstack: usize) {
        self.kstack_bottom = kstack;
    }

    pub fn env(&self) -> &EnvContext {
        &self.env
    }

    pub fn env_mut(&mut self) -> &mut EnvContext {
        &mut self.env
    }

    pub fn push_task(&mut self, task: Arc<Task>) {
        self.task = Some(task);
    }

    pub fn pop_task(&mut self) {
        self.task = None;
    }
    pub fn current_task(&self) -> &Arc<Task> {
        &self.task.as_ref().unwrap()
    }

    pub fn is_idle(&self) -> bool {
        self.task.is_none()
    }

    pub fn push_utask(&mut self, env: &mut EnvContext, task: &mut Arc<Task>) {
        // interrupt_disable();
        // EnvContext::env_change(env, &self.env);
        // todo 不刷新页表如果这个任务属于同一个user
        // if self.is_idle() || task.process != self.task.as_ref().unwrap().get_taskid()
        // {     unsafe {
        //         (*task.lock().memory_set.page_table.get()).activate();
        //     }
        // }
        self.push_task(Arc::clone(task));
        unsafe {
            (*task.memory_set.lock().page_table.get()).activate();
        }
        // core::mem::swap(self.env_mut(), env);
        // interrupt_enable();
    }

    pub fn pop_utask(&mut self, env: &mut EnvContext) {
        // interrupt_disable();
        // EnvContext::env_change(env, &self.env);
        refresh_tlb();
        core::mem::swap(self.env_mut(), env);
        self.pop_task();
        // interrupt_enable();
    }

    pub fn switch_ktask(&mut self, env: &mut EnvContext) {
        // interrupt_disable();
        info!("switch_ktask");
        // EnvContext::env_change(env, &self.env);
        core::mem::swap(self.env_mut(), env);
        // interrupt_enable();
    }
}

pub struct SafeRefCell<T>(UnsafeCell<T>);
impl<T> SafeRefCell<T> {
    const fn new(t: T) -> Self {
        Self(UnsafeCell::new(t))
    }
}
/// #Safety: Only the corresponding Processor will access it.
unsafe impl<Processor> Sync for SafeRefCell<Processor> {}

const DEFAULT_CPU: SafeRefCell<Processor> = SafeRefCell::new(Processor::new());
/// 保存每个核的信息
pub static mut CPU_MANAGER: [SafeRefCell<Processor>; NCPU] = [DEFAULT_CPU; NCPU];

pub fn init(hart_id: usize) {
    debug!("start to init hart {}...", hart_id);
    let hart = get_current_processor();
    let sp: usize;
    hart.id = hart_id;
    unsafe {
        asm!("mv {}, sp", out(reg) sp);
    }
    println!("[kernel][hart{}] set_hart_stack: sp {:#x}", hart.id, sp);
    hart.set_stack((sp & !(PAGE_SIZE - 1)) + PAGE_SIZE);
    unsafe {
        sstatus::set_fs(FS::Initial);
    }
}

/// Get the current local hart
pub fn get_current_processor() -> &'static mut Processor {
    unsafe { &mut (*(CPU_MANAGER[hartid!()].0.get())) }
}

pub fn take_current_task() -> &'static Arc<Task> {
    get_current_processor().current_task()
}

pub fn take_current_trap_cx() -> &'static mut TrapContext {
    get_current_processor().current_task().trap_context_mut()
}

pub fn take_local_env() -> &'static mut EnvContext {
    get_current_processor().env_mut()
}
/// 从全局变量 `PROCESSOR` 中取出当前正在执行任务的用户地址空间 token
pub fn current_user_token() -> usize {
    let task = take_current_task();
    let memory_set = task.memory_set.lock();
    let token = memory_set.token();
    drop(memory_set);
    token
}

// pub struct SumGuard {}

// impl SumGuard {
//     pub fn new() -> Self {
//         take_local_env().sum_inc();
//         Self {}
//     }
// }

// impl Drop for SumGuard {
//     fn drop(&mut self) {
//         take_local_env().sum_dec();
//     }
// }
