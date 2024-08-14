/// 获取CPU上电时间(单位: ms)
#[cfg(feature = "vf2")]
pub const CLOCK_FREQ: usize = 4000000;
#[cfg(feature = "vf2")]
pub const TIME_SLICE: usize = 1000;
#[cfg(feature = "qemu_riscv")]
pub const CLOCK_FREQ: usize = 12500000;
#[cfg(feature = "qemu_riscv")]
pub const TIME_SLICE: usize = 10;
pub const MSEC_PER_SEC: usize = 1000;
pub const USEC_PER_SEC: usize = 100_0000;
pub const NSEC_PER_SEC: usize = 10_0000_0000;
