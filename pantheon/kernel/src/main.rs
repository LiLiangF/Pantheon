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
#![feature(custom_mir)]
#![feature(core_intrinsics)]

#[macro_use]
extern crate klog;

#[macro_use]
extern crate hart;

#[macro_use]
extern crate alloc;

mod entry;
pub mod fs;
pub mod impls;
pub mod ipc;
pub mod kmm;
pub mod knet;
mod panic;
pub mod syscall;
mod task;
mod trap;

use core::{
    hint::spin_loop,
    sync::atomic::{AtomicBool, Ordering},
};

use fat32::info;
use klog::logging::{self, early_init_logging};
use ktime::set_next_trigger;
use spin::Lazy;

use crate::task::{
    processor::{self},
    schedule::spawn_ktask,
};

const BANNER: &str = r#"
     ____              __  __                        ____  _____
    / __ \____ _____  / /_/ /_  ___  ____  ____     / __ \/ ___/
   / /_/ / __ `/ __ \/ __/ __ \/ _ \/ __ \/ __ \   / / / /\__ \ 
  / ____/ /_/ / / / / /_/ / / /  __/ /_/ / / / /  / /_/ /___/ / 
 /_/    \____/_/ /_/\__/_/ /_/\___/\____/_/ /_/   \____//____/  
 "#;

static BOOTED: Lazy<AtomicBool> = Lazy::new(|| AtomicBool::new(false));

#[no_mangle]
pub fn rust_main() {
    if BOOTED
        .compare_exchange(false, true, Ordering::SeqCst, Ordering::SeqCst)
        .is_ok()
    {
        early_init_logging();
        kmm::init();
        processor::init(hartid!());
        println!("{}", BANNER);
        println!("[kernel] -------- Boot hart {} start -------- ", hartid!());

        fs::init();
        trap::init();
        spawn_ktask(async move {
            task::add_initproc().await;
        });
        BOOTED.store(false, Ordering::SeqCst);
    } else {
        while BOOTED.load(Ordering::SeqCst) {
            spin_loop();
        }
        start_hart();
        println!("[kernel] -------- hart {} start --------", hartid!());
    }
    set_next_trigger();
    loop {
        executor::run();
    }
}

fn start_hart() {
    processor::init(hartid!());
    trap::init();
    kmm::refresh_tlb();
}
