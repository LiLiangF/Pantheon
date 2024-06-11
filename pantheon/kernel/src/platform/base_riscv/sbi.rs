#![allow(unused)]
//! SBI 调用接口
use sbi_rt::{self, SbiRet};

/// 设置定时器
pub fn set_timer(time: usize) {
    sbi_rt::set_timer(time);
}

/// 系统关机
pub fn system_shutdown() -> ! {
    sbi_rt::shutdown();
    loop {}
}

/// 向控制台输出字符
pub fn console_putchar(ch: u8) {
    sbi_rt::console_write_byte(ch);
}

/// 从控制台读取字符
#[allow(unused)]
pub fn console_getchar() -> char {
    sbi_rt::console_read_byte() as char
}

/// 发送 IPI
#[allow(unused)]
pub fn send_ipi(ptr: usize) {
    sbi_rt::send_ipi(ptr);
}

/// SBI HSM扩展的启动 CPU 功能
const FUNCTION_HSM_HART_START: usize = 0x0;
const FUNCTION_HSM_HART_SUSPEND: usize = 0x3;

/// 第三种类型的 SBI 调用
///
/// 可以传递更多参数
#[inline(always)]
fn sbi_call_3(extension: usize, function: usize, arg0: usize, arg1: usize, arg2: usize) -> SbiRet {
    let (error, value);
    unsafe {
        asm!(
        "ecall",
        in("a0") arg0, in("a1") arg1, in("a2") arg2,
        in("a6") function, in("a7") extension,
        lateout("a0") error, lateout("a1") value,
        )
    }
    SbiRet { error, value }
}

/// 挂起 CPU
pub fn hart_suspend(suspend_type: u32, resume_addr: usize, opaque: usize) -> SbiRet {
    sbi_call_3(
        sbi_rt::EXTENSION_HSM,
        FUNCTION_HSM_HART_SUSPEND,
        suspend_type as usize,
        resume_addr,
        opaque,
    )
}

/// 启动 CPU
pub fn hart_start(hart_id: usize, start_addr: usize, opaque: usize) -> SbiRet {
    sbi_call_3(
        sbi_rt::EXTENSION_HSM,
        FUNCTION_HSM_HART_START,
        hart_id,
        start_addr,
        opaque,
    )
}
