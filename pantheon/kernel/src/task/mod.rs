use alloc::sync::Arc;

use log::info;

use self::task::{Task, TaskControlBlock};
use crate::task::initproc::get_app_data;
pub mod exit;
pub mod initproc;
pub mod manager;
pub mod ops;
pub mod processor;
pub mod schedule;
pub mod task;

/// 将初始进程 `initproc` 加入任务管理器
pub fn add_initproc() {
    info!("begin add initproc");
    let data = get_app_data().unwrap();
    Task::new(data);
}
