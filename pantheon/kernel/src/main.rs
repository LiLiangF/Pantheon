#![no_std]
#![no_main]
// features
#![feature(panic_info_message)]
#![feature(alloc_error_handler)]
#![feature(slice_from_ptr_range)]
#![feature(error_in_core)]
#![feature(sync_unsafe_cell)]
#![feature(build_hasher_simple_hash_one)]

#[macro_use]
extern crate klog;

#[macro_use]
extern crate hart;

extern crate alloc;

mod fs;
mod kmm;
mod panic;

use core::{
    arch::{asm, global_asm},
    slice,
    sync::atomic::{AtomicBool, Ordering},
};

use config::VIRT_ADDR_OFFSET;
use kalloc::init_heap;
use klog::logging_init;
use kmem::{frame_allocator, kvmm};
use log::info;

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
        // asm!("mv a0, {}", in(reg) hart_id);
        asm!("jalr zero, 0(t0)");
    }
}

// static BOOTED: Lazy<AtomicBool> = Lazy::new(|| AtomicBool::new(false));

static FIRST_HART: AtomicBool = AtomicBool::new(true);
static INIT_FINISHED: AtomicBool = AtomicBool::new(false);
#[no_mangle]
pub fn rust_main() {
    if FIRST_HART
        .compare_exchange(true, false, Ordering::SeqCst, Ordering::SeqCst)
        .is_ok()
    {
        init_bss();
        logging_init();
        init_heap();
        kmm::init();
        println!("{}", BANNER);
        println!("[kernel] Hello, world!");
        println!("[kernel] -------- hart {} start -------- ", hartid!());

        INIT_FINISHED.store(true, Ordering::SeqCst);
        ktime::set_next_trigger();
        info!("Finish");
    }
}

#[alloc_error_handler]
pub fn handle_alloc_error(layout: core::alloc::Layout) -> ! {
    panic!("Heap allocation error, layout = {:#x?}", layout);
}

pub fn init_bss() {
    extern "C" {
        fn ekstack0();
        fn ebss();
    }
    unsafe {
        let sbss = ekstack0 as usize as *mut u8;
        let ebss = ebss as usize as *mut u8;
        slice::from_mut_ptr_range(sbss..ebss)
            .into_iter()
            .for_each(|byte| (byte as *mut u8).write_volatile(0));
    }
}
