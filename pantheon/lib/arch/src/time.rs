use log::debug;
use time_tracer::set_next_trigger;

/// 检查时钟中断是否被屏蔽
pub fn check_timer_interrupt_pending() {
    let sip = riscv::register::sip::read();
    if sip.stimer() {
        debug!("timer interrupt pending");
        set_next_trigger();
    }
    let sie = riscv::register::sie::read();
    if !sie.stimer() {
        panic!("[check_timer_interrupt_pending] timer interrupt not enable");
    }
}
