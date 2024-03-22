use crate::{RAM_START,VIRT_ADDR_START};

pub const USER_STACK_SIZE: usize = 4096 * 8;
pub const USER_HEAP_SIZE: usize = 4096 * 48;
pub const KERNEL_STACK_SIZE: usize = 4096 * 8; // 应用进程在内核的栈大小


/// 页面大小：4KiB
pub const PAGE_SIZE: usize = 0x1000;
pub const PAGE_SIZE_BITS: usize = 0xc;

pub const KERNEL_OFFSET: usize = 0x200000;


pub const KERNEL_START_PHYS: usize = RAM_START + KERNEL_OFFSET;
pub const KERNEL_START_VIRT: usize = VIRT_ADDR_START + KERNEL_OFFSET;

pub const CLOCK_FREQ: usize = 12500000;
pub const MAX_HARTS: usize = 2;
