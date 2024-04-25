/// 检查全局中断是否开启
pub fn is_interrupt_enable() -> bool {
    riscv::register::sstatus::read().sie()
}

/// 关闭全局中断
pub fn interrupt_disable() {
    unsafe {
        riscv::register::sstatus::clear_sie();
    }
}

/// 开启全局中断
pub fn interrupt_enable() {
    unsafe {
        riscv::register::sstatus::set_sie();
    }
}
