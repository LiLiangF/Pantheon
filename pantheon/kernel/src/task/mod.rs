use initproc::{
    get_busybox_data, get_preliminary_data, get_shell_data, get_test_data, get_uitest_data,
};
use log::info;

use self::task::Task;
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
    #[cfg(feature = "busybox")]
    let data = get_busybox_data().await.unwrap();
    #[cfg(feature = "runtests")]
    let data = get_test_data().await.unwrap();
    #[cfg(feature = "customized-sh")]
    let data = get_shell_data().await.unwrap();
    #[cfg(feature = "preliminary")]
    let data = get_preliminary_data().await.unwrap();
    #[cfg(feature = "uitest")]
    let data = get_uitest_data().await.unwrap();
    Task::new(data).await;
}
