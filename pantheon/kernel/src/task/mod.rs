use initproc::{get_app_shell_data, get_step1_data};
use log::info;

use self::task::Task;
use crate::task::initproc::get_app_data;
pub mod exit;
pub mod initproc;
pub mod manager;
pub mod ops;
pub mod processor;
pub mod schedule;
pub mod task;
pub mod thread_group;
pub mod time;

/// 将初始进程 `initproc` 加入任务管理器
pub async fn add_initproc() {
    info!("begin add initproc");
    let data = get_step1_data().await.unwrap();
    Task::new(data).await;
}
