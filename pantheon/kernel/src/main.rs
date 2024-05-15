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
pub mod impls;
pub mod ipc;
pub mod kmm;
mod panic;
pub mod syscall;
mod task;
mod trap;

use core::sync::atomic::{AtomicBool, Ordering};

use config::time;
use klog::logging;
use log::info;
use spin::Lazy;
use time_tracer::set_next_trigger;
use utlis::riscv::{enable_stimer_interrupt, enable_visit_user_memory};

use crate::{
    entry::init_other_hart,
    kmm::init_bss,
    task::{
        processor::{self, get_current_processor},
        thread::spawn_ktask,
    },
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
        init_bss();
        logging::init();
        kmm::init();
        processor::init(hartid!());
        println!("{}", BANNER);
        println!("[kernel] -------- Boot hart {} start -------- ", hartid!());

        fs::init();
        trap::init();
        enable_visit_user_memory();
        spawn_ktask(async move {
            task::add_initproc();
        });
        // set_next_trigger();
        BOOTED.store(false, Ordering::SeqCst);
    } else {
        while BOOTED.load(Ordering::SeqCst) {}
        start_hart();
        println!("[kernel] -------- hart {} start --------", hartid!());
    }
    enable_stimer_interrupt();
    set_next_trigger();
    loop {
        executor::run();
    }
}

fn start_hart() {
    processor::init(hartid!());
    kmm::refresh_tlb();
    trap::init();
    enable_visit_user_memory();
}
