#![no_std]
#![no_main]
// features
#![feature(panic_info_message)]
#![feature(alloc_error_handler)]
#![feature(slice_from_ptr_range)]
#![feature(error_in_core)]

#[macro_use]
extern crate klog;


#[macro_use]
extern crate hart_id;

extern crate alloc;

use core::{
    arch::{asm, global_asm},
    slice,
};

mod rxx;

mod process;

mod processor;

use config::VIRT_ADDR_OFFSET;

global_asm!(include_str!("entry.S"));

const BANNER: &str = r#"
     ____              __  __                        ____  _____
    / __ \____ _____  / /_/ /_  ___  ____  ____     / __ \/ ___/
   / /_/ / __ `/ __ \/ __/ __ \/ _ \/ __ \/ __ \   / / / /\__ \ 
  / ____/ /_/ / / / / /_/ / / /  __/ /_/ / / / /  / /_/ /___/ / 
 /_/    \__,_/_/ /_/\__/_/ /_/\___/\____/_/ /_/   \____//____/  
 "#;

#[no_mangle]
pub fn fake_main() {
    unsafe {
        asm!("add sp, sp, {}", in(reg) VIRT_ADDR_OFFSET);
        asm!("la t0, rust_main");
        asm!("add t0, t0, {}", in(reg) VIRT_ADDR_OFFSET);
        //asm!("mv a0, {}", in(reg) hart_id);
        asm!("jalr zero, 0(t0)");
    }
}

#[no_mangle]
pub fn rust_main(){
    // if hartid_init!() == 0
    // {   
        
    // }else {
    //     loop{}
    // }
        unsafe {
            rxx::global_init();
        }
        // heap_test();
        println!("{}",BANNER);
        println!("[kernel] Hello, world!");
        println!("[kernel] -------- hart {} start -------- ", hartid_init!());
        log::info!("Finish");
}

#[alloc_error_handler]
pub fn handle_alloc_error(layout: core::alloc::Layout) -> ! {
    panic!("Heap allocation error, layout = {:#x?}", layout);
}
