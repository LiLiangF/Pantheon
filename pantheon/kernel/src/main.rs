#![no_std]
#![no_main]
// features
#![feature(asm_const)]
#![feature(naked_functions)]
#![feature(panic_info_message)]
#![feature(alloc_error_handler)]
#![feature(slice_from_ptr_range)]
#![feature(error_in_core)]
#![feature(sync_unsafe_cell)]

#[macro_use]
extern crate klog;

#[macro_use]
extern crate hart;

#[macro_use]
extern crate alloc;

mod entry;
pub mod fs;
pub mod ipc;
pub mod kmm;
mod panic;
mod signal;
pub mod syscall;
mod task;
mod trap;

use core::{
    arch::{asm, global_asm},
    sync::atomic::{AtomicBool, Ordering},
};

use config::VIRT_ADDR_OFFSET;
use klog::logging_init;
use log::info;
use spin::Lazy;
use time_tracer::set_next_trigger;

use crate::{
    kmm::{init_bss, mm_init, mm_test},
    task::{processor, thread::spawn_kernel_thread},
};

// global_asm!(include_str!("entry.S"));

const BANNER: &str = r#"
     ____              __  __                        ____  _____
    / __ \____ _____  / /_/ /_  ___  ____  ____     / __ \/ ___/
   / /_/ / __ `/ __ \/ __/ __ \/ _ \/ __ \/ __ \   / / / /\__ \ 
  / ____/ /_/ / / / / /_/ / / /  __/ /_/ / / / /  / /_/ /___/ / 
 /_/    \____/_/ /_/\__/_/ /_/\___/\____/_/ /_/   \____//____/  
 "#;

// #[no_mangle]
// pub fn fake_main() {
//     unsafe {
//         asm!("add sp, sp, {}", in(reg) VIRT_ADDR_OFFSET);
//         asm!("la t0, rust_main");
//         asm!("add t0, t0, {}", in(reg) VIRT_ADDR_OFFSET);
//         asm!("jalr zero, 0(t0)");
//     }
// }

// static FIRST_HART: AtomicBool = AtomicBool::new(true);
// static INIT_FINISHED: AtomicBool = AtomicBool::new(false);
// if FIRST_HART
//     .compare_exchange(true, false, Ordering::SeqCst, Ordering::SeqCst)
//     .is_ok()
// {}
// INIT_FINISHED.store(true, Ordering::SeqCst);

static BOOTED: Lazy<AtomicBool> = Lazy::new(|| AtomicBool::new(false));
#[no_mangle]
pub fn rust_main() {
    if BOOTED.load(Ordering::SeqCst) {
        todo!()
    }
    init_bss();
    logging_init();
    println!("{}", BANNER);
    println!("[kernel] ------- Hello  world! -------");
    println!("[kernel] -------- Boot hart {} -------- ", hartid!());
    mm_init();
    mm_test();
    processor::init(hartid!());
    fs::init();
    trap::init();
    spawn_kernel_thread(async move {
        task::add_initproc();
    });
    BOOTED.store(true, Ordering::SeqCst);
    trap::enable_stimer_interrupt();
    set_next_trigger();
    info!("run task");
    loop {
        executor::run_until_idle();
    }
}

#[alloc_error_handler]
pub fn handle_alloc_error(layout: core::alloc::Layout) -> ! {
    panic!("Heap allocation error, layout = {:#x?}", layout);
}
