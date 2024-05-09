use core::arch::asm;

const SBI_SET_TIMER: usize = 0;
const SBI_CONSOLE_PUTCHAR: usize = 1;
const SBI_CONSOLE_GETCHAR: usize = 2;
const SBI_SHUTDOWN: usize = 8;

/// SBI 基本扩展
pub const EXTENSION_BASE: usize = 0x10;
/// SBI 时钟扩展
pub const EXTENSION_TIMER: usize = 0x54494D45;
// pub const EXTENSION_IPI: usize = 0x735049;
// pub const EXTENSION_RFENCE: usize = 0x52464E43;
/// SBI HSM 扩展
pub const EXTENSION_HSM: usize = 0x48534D;
// pub const EXTENSION_SRST: usize = 0x53525354;

/// SBI HSM扩展的启动cpu功能
const FUNCTION_HSM_HART_START: usize = 0x0;
// const FUNCTION_HSM_HART_STOP: usize = 0x1;
// const FUNCTION_HSM_HART_GET_STATUS: usize = 0x2;
const FUNCTION_HSM_HART_SUSPEND: usize = 0x3;

/// sbi调用返回值
#[repr(C)]
#[derive(Debug)]
pub struct SbiRet {
    /// Error number
    pub error: isize,
    /// Result value
    pub value: isize,
}

#[inline(always)]
fn sbi_call(which: usize, arg0: usize, arg1: usize, arg2: usize) -> usize {
    let mut ret;
    unsafe {
        asm!(
            "ecall",
            inlateout("a0") arg0 => ret,
            in("a1") arg1,
            in("a2") arg2,
            in("a7") which,
        );
    }

    ret
}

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

pub fn set_timer(stime_value: u64) -> usize {
    sbi_call(SBI_SET_TIMER, stime_value as usize, 0, 0) as usize
}

pub fn console_putchar(c: usize) -> usize {
    sbi_call(SBI_CONSOLE_PUTCHAR, c, 0, 0)
}

pub fn console_getchar() -> usize {
    sbi_call(SBI_CONSOLE_GETCHAR, 0, 0, 0)
}

pub fn shutdown() -> ! {
    sbi_call(SBI_SHUTDOWN, 0, 0, 0);
    unreachable!("kernel has already shutdown");
}

/// wrap sbi FUNCTION_HSM_HART_START call
pub fn hart_start(hart_id: usize, start_addr: usize, opaque: usize) -> SbiRet {
    sbi_call_3(
        EXTENSION_HSM,
        FUNCTION_HSM_HART_START,
        hart_id,
        start_addr,
        opaque,
    )
}
