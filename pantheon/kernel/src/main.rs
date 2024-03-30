#![no_std]
#![no_main]
// features
#![feature(panic_info_message)]
#![feature(alloc_error_handler)]
#![feature(slice_from_ptr_range)]
#![feature(error_in_core)]
#![feature(sync_unsafe_cell)]

#[macro_use]
extern crate klog;


#[macro_use]
extern crate hart_id;

#[macro_use]
extern crate debug;

#[macro_use]
extern crate bitflags;

extern crate alloc;

use core::{
    arch::{asm, global_asm},
    sync::atomic::{AtomicBool, Ordering},
    time::Duration,
};

mod rxx;
mod trace;
mod process;
mod trap;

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
pub fn fake_main(hart_id: usize) {
    unsafe {
        asm!("add sp, sp, {}", in(reg) VIRT_ADDR_OFFSET);
        asm!("la t0, rust_main");
        asm!("add t0, t0, {}", in(reg) VIRT_ADDR_OFFSET);
        asm!("mv a0, {}", in(reg) hart_id);
        asm!("jalr zero, 0(t0)");
    }
}

static FIRST_HART: AtomicBool = AtomicBool::new(true);
static INIT_FINISHED: AtomicBool = AtomicBool::new(false);
#[no_mangle]
pub fn rust_main(hart_id: usize){
    if FIRST_HART
    .compare_exchange(true, false, Ordering::SeqCst, Ordering::SeqCst)
    .is_ok()
    {
        unsafe {
            rxx::global_init();
        }
        // heap_test();
        println!("{}",BANNER);
        println!("[kernel] Hello, world!");
        println!("[kernel] -------- hart {} start -------- ", hartid_init!());
        log::info!("Finish");
        trap::init();
        executor::init();
        INIT_FINISHED.store(true, Ordering::SeqCst);
        trap::enable_timer_interrupt();
        ktime::set_next_trigger();
    }
}

#[alloc_error_handler]
pub fn handle_alloc_error(layout: core::alloc::Layout) -> ! {
    panic!("Heap allocation error, layout = {:#x?}", layout);
}
