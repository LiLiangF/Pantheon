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
    // debug!(
    //     "into thread loop, sepc {:#x}, trap cx addr {:#x}",
    //     take_current_thread().trap_context_ref().sepc,
    //     take_current_thread().trap_context_ref() as *const TrapContext as usize
    // );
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
    handle_exit(&task);
}
