#![cfg_attr(not(feature = "test"), no_std)]
#![cfg_attr(not(feature = "test"), no_main)]

// features
#![feature(panic_info_message)]
#![feature(alloc_error_handler)]
#![feature(slice_from_ptr_range)]
#![feature(error_in_core)]



#[macro_use]
extern crate klog;

// #[macro_use]
// extern crate hart_id;


use core::{
    arch::{asm, global_asm},
    slice,
};

mod rxx;

// use config::VIRT_ADDR_OFFSET;

pub const KERNEL_DIRECT_OFFSET: usize = 0xffff_ffc0_0000_0;
pub const PAGE_SIZE_BITS: usize = 0xc;

global_asm!(include_str!("entry.S"));

#[no_mangle]
pub fn fake_main(hart_id: usize) {
    unsafe {
        asm!("add sp, sp, {}", in(reg) KERNEL_DIRECT_OFFSET << PAGE_SIZE_BITS);
        asm!("la t0, rust_main");
        asm!("add t0, t0, {}", in(reg) KERNEL_DIRECT_OFFSET << PAGE_SIZE_BITS);
        asm!("mv a0, {}", in(reg) hart_id);
        asm!("jalr zero, 0(t0)");
    }
}

#[no_mangle]
pub fn rust_main() -> ! {
        println!( 
            r#"
     ____              __  __                        ____  _____
    / __ \____ _____  / /_/ /_  ___  ____  ____     / __ \/ ___/
   / /_/ / __ `/ __ \/ __/ __ \/ _ \/ __ \/ __ \   / / / /\__ \ 
  / ____/ /_/ / / / / /_/ / / /  __/ /_/ / / / /  / /_/ /___/ / 
 /_/    \__,_/_/ /_/\__/_/ /_/\___/\____/_/ /_/   \____//____/  "#
        );
        println!("[kernel] Hello, world!");
        println!("[kernel] -------- hart {} start -------- ", 1); 


    unreachable!("main.rs/meow: you should not be here!");
}