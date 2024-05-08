use alloc::sync::Arc;

use log::info;

use self::tcb::TaskControlBlock;
use crate::task::initproc::get_app_data;
pub mod initproc;
pub mod processor;
pub mod tcb;
pub mod thread;
pub static mut INITPROC: Option<Arc<TaskControlBlock>> = None;

/// 将初始进程 `initproc` 加入任务管理器
pub fn add_initproc() {
    // stack_trace!();
    info!("begin add initproc");
    let data = get_app_data().unwrap();
    unsafe { INITPROC = Some(TaskControlBlock::new(data)) };
}
