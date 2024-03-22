#![no_std]

#[cfg_attr(feature = "qemu-virt", path = "qemu-virt.rs")]
mod qemu;

pub use qemu::*;

pub const RAM_START: usize = 0x8000_0000;
pub const RAM_END:usize = RAM_START + 0x8800_0000;

pub const  VIRT_ADDR_OFFSET :usize = 0xffff_ffc0_0000_0000;

pub const VIRT_ADDR_START: usize = VIRT_ADDR_OFFSET + RAM_START;
pub const VIRT_ADDR_END: usize = VIRT_ADDR_START + 0x8800_0000;

