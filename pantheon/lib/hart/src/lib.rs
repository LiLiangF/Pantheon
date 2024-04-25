#![no_std]
extern crate alloc;
pub mod processor;

#[macro_export]
macro_rules! hartid {
    () => { {
        let hartid: usize;
        unsafe {core::arch::asm!("mv {}, tp", out(reg) hartid)}

        hartid
    }};
}
