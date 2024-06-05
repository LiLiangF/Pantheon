use initproc::get_app_shell_data;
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
pub async fn add_initproc() {
    info!("begin add initproc");
    // let data = get_app_data().await.unwrap();
    let data = get_app_shell_data().await.unwrap();
    Task::new(data).await;
}
