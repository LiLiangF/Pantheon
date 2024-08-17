#[cfg(feature = "vf2")]
pub const RAM_START: usize = 0x4000_0000;
#[cfg(feature = "vf2")]
pub const RAM_SIZE: usize = 0x2_0000_0000;

#[cfg(feature = "qemu_riscv")]
pub const RAM_START: usize = 0x8000_0000;
#[cfg(feature = "qemu_riscv")]
pub const RAM_SIZE: usize = 0x800_0000;

pub const VIRT_ADDR_OFFSET: usize = 0xffff_ffc0_0000_0000;
pub const VIRT_ADDR_START: usize = VIRT_ADDR_OFFSET + RAM_START;
pub const VIRT_ADDR_END: usize = VIRT_ADDR_START + RAM_SIZE;

pub const KERNEL_DIRECT_OFFSET: usize = 0xf_ffff_fc00_0000;
pub const KERNEL_OFFSET: usize = 0x200000;
// pub const KERNEL_START_PHYS: usize = RAM_START + KERNEL_OFFSET;
// pub const KERNEL_START_VIRT: usize = VIRT_ADDR_START + KERNEL_OFFSET;
// pub const RAM_END: usize = RAM_START + RAM_SIZE;
pub const USER_HEAP_SIZE: usize = 4096 * 30000;

#[cfg(feature = "qemu_riscv")]
pub const KERNEL_HEAP_SIZE: usize = 4096 * 8192; 

#[cfg(feature = "vf2")]
pub const KERNEL_HEAP_SIZE: usize = 0x2000_0000;

// pub const KERNEL_HEAP_SIZE: usize = 0x40_00000;
pub const USER_STACK_SIZE: usize = 4096 * 2048;
pub const KERNEL_STACK_SIZE: usize = 4096 * 32;
pub const KSTACK_SIZ: usize = 0x10000;

pub const PAGE_SIZE: usize = 0x1000;

/// MMIO on Qemu of VirtIO.
#[cfg(feature = "qemu_riscv")]
pub const MMIO: &[(usize, usize)] = &[
    (0x0010_0000, 0x00_2000), // VIRT_TEST/RTC  in virt machine
    (0x2000000, 0x10000),
    (0xc00_0000, 0x21_0000), // VIRT_PLIC in virt machine
    (0x1000_0000, 0x9000),   // VIRT_UART0 with GPU  in virt machine
    (0x3000_0000, 0x1000_0000),
];

// / VF2 MMIO
#[cfg(feature = "vf2")]
pub const MMIO: &[(usize, usize)] = &[
    (0x17040000, 0x10000),  // RTC
    (0xc000000, 0x4000000), // PLIC
    (0x1000_0000, 0x10000), // UART
    (0x16020000, 0x10000),  // sdio1
];

/// 页内偏移：12bit
pub const IN_PAGE_OFFSET: usize = 0xc;

pub const MMAP_BASE: usize = 0x6000_0000;

pub const SHM_BASE: usize = 0x7000_0000;

pub const LAYOUTSIZE: usize = 1024 * 8;

pub const STACK_SIZE_BITS: usize = 16;

/// Dynamic linked interpreter address range in user space
pub const DL_INTERP_OFFSET: usize = 0x20_0000_0000;

pub const USER_SPACE_SIZE: usize = 0x30_0000_0000;

// Mmap area toppest address
// pub const MMAP_END: usize = 0x3080000;
// pub const MMAP_SIZE: usize = 0x80000;
// pub const MMAP_END: usize = USER_SPACE_SIZE; // mmap 区大小为 128 MiB
// pub const MMAP_BASE: usize = MMAP_END - MMAP_SIZE;
