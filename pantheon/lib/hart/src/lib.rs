#![no_std]
#![feature(sync_unsafe_cell)]
extern crate alloc;
pub mod env;

#[macro_export]
macro_rules! hartid {
    () => { {
        let hartid: usize;
        unsafe {core::arch::asm!("mv {}, tp", out(reg) hartid)}

        hartid
    }};
}
