pub mod handler;

use core::arch::global_asm;

use arch::interrupt::{enable_stimer_interrupt, external_interrupt_enable, interrupt_enable};
use log::{debug, error, info};
use riscv::register::{mtvec::TrapMode, stvec};
use trap::ctx::TrapContext;

use crate::ipc::signal::check_signal;

global_asm!(include_str!("./trap.S"));

extern "C" {
    fn user_trapvec();
    fn user_trapret(cx: *mut TrapContext);
    fn trap_from_kernel();
}
/// trap 初始化
pub fn init() {
    info!("interrupt init");
    external_interrupt_enable();
    set_kernel_trap_entry();
    enable_stimer_interrupt();
}

/// 设置内核态下的 trap 入口
fn set_kernel_trap_entry() {
    unsafe { stvec::write(trap_from_kernel as usize, TrapMode::Direct) }
}

/// 设置用户态下的 trap 入口
fn set_user_trap_entry() {
    unsafe { stvec::write(user_trapvec as usize, TrapMode::Direct) }
}

#[no_mangle]
/// Back to user mode.
pub fn trap_return(trap_context: &mut TrapContext) {
    set_user_trap_entry();
    check_signal();
    debug!("trap return sepc {:#x}", trap_context.sepc);
    debug!("trap return, sp {:#x}", trap_context.x[2]);
    debug!("trap return, fp {:#x}", trap_context.kernel_fp);
    // debug!("trap return, tp {:#x}", trap_context.kernel_tp);
    unsafe {
        user_trapret(trap_context);
    }
}
