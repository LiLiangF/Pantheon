use alloc::sync::Arc;

use log::info;

use self::tcb::{Task, TaskControlBlock};
use crate::task::initproc::get_app_data;
pub mod initproc;
pub mod manager;
pub mod processor;
pub mod tcb;
pub mod thread;
// pub static mut INITPROC: Option<Arc<Task>> = None;

/// 将初始进程 `initproc` 加入任务管理器
pub fn add_initproc() {
    // stack_trace!();
    info!("begin add initproc");
    let data = get_app_data().unwrap();
    info!("111");
    Task::new(data);
}
