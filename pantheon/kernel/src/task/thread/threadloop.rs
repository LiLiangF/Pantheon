use alloc::sync::Arc;

use log::{debug, info};
use trap::ctx::TrapContext;
use utlis::async_utlis;

use super::exit::handle_exit;
use crate::{
    task::task::Task,
    trap::{handler::user_trap_handler, trap_return},
};

pub async fn user_loop(task: Arc<Task>) {
    info!("into user_loop");
    task.waker(async_utlis::take_waker().await);
    loop {
        let trap_context = task.trap_context_mut();
        trap_return(trap_context);
        info!("[user_loop] into user_trap_handler");
        user_trap_handler().await;
        if task.is_zombie() {
            break;
        }
    }
    info!("task {} terminated", task.get_taskid());
    handle_exit(&task);
}
