use alloc::sync::Arc;

use log::debug;
use trap::ctx::TrapContext;

use super::exit::handle_exit;
use crate::{
    task::tcb::Task,
    trap::{handler::user_trap_handler, trap_return},
};

pub async fn user_loop(task: Arc<Task>) {
    // debug!(
    //     "into thread loop, sepc {:#x}, trap cx addr {:#x}",
    //     take_current_thread().trap_context_ref().sepc,
    //     take_current_thread().trap_context_ref() as *const TrapContext as usize
    // );
    loop {
        let trap_context = unsafe {
            let p = &mut *task.inner.get();
            &mut p.trap_context
        };
        trap_return(trap_context);
        user_trap_handler().await;
        if task.is_zombie() {
            break;
        }
    }
    handle_exit(&task);
}
