use core::arch::global_asm;

use log::info;
use riscv::register::{
    mtvec::TrapMode,
    scause::{self, Trap},
    sie, sscratch, sstatus, stval, stvec,
};
use utlis::interrupt::{
    external_interrupt_disable, external_interrupt_enable, interrupt_enable, is_interrupt_enable,
    timer_interrupt_enable,
};
// pub mod trap_handler;

global_asm!(include_str!("trap.S"));

extern "C" {
    fn user_trapvec();
    fn user_trapret(cx: *mut TrapContext);
    fn __trap_from_kernel();
}
/// trap 初始化
/// 在内核初始化阶段发生的 trap 为 S 特权器的 trap，设置成相应的内核态 trap
/// 处理函数 [`trap_from_kernel`]
pub fn init() {
    info!("----interrupt init----");
    set_kernel_trap_entry();
    external_interrupt_enable();
    enable_stimer_interrupt();
    interrupt_enable();
}

/// 设置内核态下的 trap 入口
/// 在内核态发生 trap 后，CPU 会跳转执行 [`trap_from_kernel`] 处的代码
fn set_kernel_trap_entry() {
    unsafe {
        sscratch::write(trap_from_kernel as usize);
        stvec::write(__trap_from_kernel as usize, TrapMode::Direct)
    }
}

/// 设置用户态下的 trap 入口
fn set_user_trap_entry() {
    unsafe { stvec::write(user_trapvec as usize, TrapMode::Direct) }
}

/// 使能 S 特权级时钟中断
pub fn enable_stimer_interrupt() {
    unsafe { sie::set_stimer() }
}

#[no_mangle]
/// Back to user mode.
/// Note that we don't need to flush TLB since user and
/// kernel use the same pagetable.
pub fn trap_return(trap_context: &mut TrapContext) {
    set_user_trap_entry();
    // check_signal_for_current_process();
    debug!("trap return sepc {:#x}", trap_context.sepc);
    // debug!("trap return, sp {:#x}", trap_context.x[2]);
    // debug!("trap return, fp {:#x}", trap_context.kernel_fp);
    // debug!("trap return, tp {:#x}", trap_context.kernel_tp);
    unsafe {
        user_trapret(trap_context);
    }
}

/// 是否是由于时间片耗尽导致的 trap
fn is_time_intr_trap() -> bool {
    let scause: scause::Scause = scause::read();
    scause.cause() == Trap::Interrupt(scause::Interrupt::SupervisorTimer)
}

/// 内核态 trap 发生时的处理函数
#[no_mangle]
pub fn trap_from_kernel() -> ! {
    error!(
        "[kernel] {:?}(scause:{}) in application, bad addr = {:#x}",
        scause::read().cause(),
        scause::read().bits(),
        stval::read(),
    );
    panic!(
        "a trap {:?} from kernel! stval {:#x}",
        scause::read().cause(),
        stval::read(),
    );
}

/// 只有在内核态下才能进入这个函数
/// 避免嵌套中断发生这里不会再开启中断
#[no_mangle]
pub fn kernel_trap_vector(sp: usize) {
    let sstatus = sstatus::read();
    let spp = sstatus.spp();
    if spp == SPP::User {
        panic!("kernel_trap_vector: spp == SPP::User");
    }
    let enable = is_interrupt_enable();
    assert!(!enable);
    let cause = riscv::register::scause::read().cause();
    // trap handler
}
