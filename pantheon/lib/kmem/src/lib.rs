#![no_std]

use riscv::register::satp;
pub mod address;
pub mod frame_allocator;
pub mod kvmm;
pub mod memory_set;
pub mod page_table;
pub mod permission;
pub mod vm_area;
extern crate alloc;

pub fn enable_mmu() {
    satp::write(acquire_kvmm().token());
    unsafe { core::arch::asm!("sfence.vma") } // Refresh MMU's TLB
}
