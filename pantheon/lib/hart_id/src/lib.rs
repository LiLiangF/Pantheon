#![cfg_attr(not(test), no_std)]


#[macro_export]
macro_rules! hartid_init {
    () => { {
        let hartid: usize;
        unsafe {core::arch::asm!("mv {}, tp", out(reg) hartid)}

        hartid
    }};
}
