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
extern crate log;

#[macro_use]
extern crate alloc;

#[macro_use]
extern crate hart_id;

use core::{
    arch::{asm, global_asm},
    slice,
};

mod rxx;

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

const KERNEL_HEAP_SIZE: usize = 4096 * 256; // 1M

static mut KERNEL_HEAP: [u8; KERNEL_HEAP_SIZE] = [0; KERNEL_HEAP_SIZE];
#[no_mangle]
pub fn rust_main(){
    // if hartid_init!() == 0
    // {   
        
    // }else {
    //     loop{}
    // }
        kmem::init_bss();
        klog::logger_init();
        unsafe {
            kalloc::HEAP_ALLOCATOR.init_heap(KERNEL_HEAP.as_ptr() as usize, KERNEL_HEAP_SIZE);
        }
        // heap_test();
        println!("{}",BANNER);
        println!("[kernel] Hello, world!");
        println!("[kernel] -------- hart {} start -------- ", hartid_init!());
}





