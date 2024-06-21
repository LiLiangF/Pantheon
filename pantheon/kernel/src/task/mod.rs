use initproc::{get_app_shell_data, get_preliminary_data};
use log::info;

use self::task::Task;
use crate::task::initproc::get_app_data;
pub mod exit;
pub mod initproc;
pub mod manager;
pub mod processor;
pub mod schedule;
pub mod task;
pub mod thread_group;
pub mod time;

/// 将初始进程 `initproc` 加入任务管理器
pub async fn add_initproc() {
    info!("begin add initproc");
    #[cfg(feature = "busybox")]
    let data = get_app_data().await.unwrap();
    #[cfg(feature = "shell")]
    let data = get_app_shell_data().await.unwrap();
    #[cfg(feature = "preliminary")]
    let data = get_preliminary_data().await.unwrap();
    Task::new(data).await;
}
