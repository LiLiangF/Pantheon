use crate::{RAM_START, VIRT_ADDR_START};

pub const KERNEL_OFFSET: usize = 0x200000;

pub const RAM_SIZE: usize = 0x8800_0000;
pub const KERNEL_START_PHYS: usize = RAM_START + KERNEL_OFFSET;
pub const KERNEL_START_VIRT: usize = VIRT_ADDR_START + KERNEL_OFFSET;

pub const CLOCK_FREQ: usize = 12500000;
pub const HART_NUM: usize = 2;

pub const KERNEL_HEAP_SIZE: usize = 4096 * 8192; // 32M