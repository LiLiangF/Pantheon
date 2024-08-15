pub mod handler;
pub mod interrupt;

use alloc::sync::Arc;
use core::arch::global_asm;

use arch::interrupt::{
    enable_stimer_interrupt, external_interrupt_enable, interrupt_disable, interrupt_enable,
};
use log::{debug, error, info};
use riscv::register::{mtvec::TrapMode, sstatus, stvec};
use trap::ctx::TrapContext;

use crate::{
    ipc::signal::check_signal,
    task::{
        processor::{current_user_token, take_current_trap_cx},
        task::Task,
    },
};

global_asm!(include_str!("./trap.S"));

extern "C" {
    fn user_trapvec();
    fn user_trapret(cx: *mut TrapContext);
    fn trap_from_kernel();
}
/// trap 初始化
pub fn init() {
    external_interrupt_enable();
    set_kernel_trap_entry();
    // kernel_itr
    interrupt_enable();
    enable_stimer_interrupt();
    // showsstatus();
}

pub fn showsstatus() {
    println!("showsstatus");
    let sstatus = sstatus::read();
    let spie = sstatus.spie(); // 保存的是上一次的sie值，之后通过此位来恢复sie位值
    let sie = sstatus.sie();
    println!("spie:{:?}", spie);
    println!("sie:{:?}", sie);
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
/// kernel back to user
pub fn trap_return(task: &Arc<Task>) {
    // interrupt_disable();
    set_user_trap_entry();
    // let _ = check_signal(&task);

    let cx = task.trap_context_mut();
    debug!("trap return sepc {:#x}", cx.sepc);
    debug!("trap return, sp {:#x}", cx.x[2]);
    debug!("trap return, fp {:#x}", cx.kernel_fp);
    task.timeinfo_mut().record_kernel_to_user();
    take_current_trap_cx().freg.restore();
    unsafe { sstatus::set_fs(sstatus::FS::Clean) };
    unsafe {
        user_trapret(take_current_trap_cx());
    }
    take_current_trap_cx()
        .freg
        .mark_save_if_needed(take_current_trap_cx().sstatus);

    task.timeinfo_mut().record_user_to_kernel();
}
