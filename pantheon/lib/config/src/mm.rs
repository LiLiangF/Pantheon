pub const RAM_START: usize = 0x8000_0000;
pub const RAM_END: usize = RAM_START + 0x800_0000;
pub const RAM_SIZE: usize = 0x800_0000;

pub const VIRT_ADDR_OFFSET: usize = 0xffff_ffc0_0000_0000;
pub const VIRT_ADDR_START: usize = VIRT_ADDR_OFFSET + RAM_START;
pub const VIRT_ADDR_END: usize = VIRT_ADDR_START + RAM_SIZE;

pub const KERNEL_DIRECT_OFFSET: usize = 0xfffff_fc00_0000;
pub const KERNEL_OFFSET: usize = 0x200000;
pub const KERNEL_START_PHYS: usize = RAM_START + KERNEL_OFFSET;
pub const KERNEL_START_VIRT: usize = VIRT_ADDR_START + KERNEL_OFFSET;

pub const CLOCK_FREQ: usize = 12500000;
// pub const NCPU: usize = 2;

pub const USER_HEAP_SIZE: usize = 4096 * 30000;
pub const KERNEL_HEAP_SIZE: usize = 4096 * 8192; // 32M

pub const USER_STACK_SIZE: usize = 4096 * 2048;
pub const KERNEL_STACK_SIZE: usize = 4096 * 32;

pub const PAGE_SIZE: usize = 0x1000;

/// MMIO on Qemu of VirtIO.
pub const MMIO: &[(usize, usize)] = &[(0x10001000, 0x1000)];
