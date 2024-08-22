#![no_std]
#![no_main]
#![allow(dead_code, unused_imports)]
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
#![feature(negative_impls)]
#![feature(ascii_char)]
#![feature(let_chains)]
#![allow(unused_variables)]
#[macro_use]
extern crate klog;

#[macro_use]
extern crate hart;

#[macro_use]
extern crate alloc;

mod entry;
// pub mod ext4fs3;
pub mod devices;
pub mod drivers;
pub mod fs;
pub mod impls;
pub mod interrupt;
pub mod io;
pub mod ipc;
pub mod kmm;
pub mod knet;
mod panic;
pub mod platform;
pub mod syscall;
mod task;
mod trap;

use core::{
    hint::spin_loop,
    sync::atomic::{AtomicBool, Ordering},
};

use config::{USEC_PER_SEC, VIRT_ADDR_OFFSET,CLOCK_FREQ};
use devices::init::init_device;
use fat32::info;
use klog::logging::early_init_logging;
use ktime::{
    get_time, set_next_trigger, timer::{ktime_init, CLOCK_MANAGER}
};
use platform::Base_Riscv::platforminfo::platform_info_from_dtb;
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
pub fn rust_main(hart_id: usize, dtb: usize) {
    if BOOTED
        .compare_exchange(false, true, Ordering::SeqCst, Ordering::SeqCst)
        .is_ok()
    {
        // early_init_logging();
        // // platform::init(hart_id, dtb);
        // let platform_info = platform_info_from_dtb(dtb);
        // println!("{:#?}", platform_info);
        // kmm::init();
        // platform::init(hart_id, dtb);
        processor::init(hartid!());
        println!("hart_id : {}", hart_id);
        println!("{}", BANNER);
        println!("[kernel] -------- Boot hart {} start -------- ", hartid!());
        #[cfg(feature = "uart")]
        interrupt::init_plic(0xc000000 + VIRT_ADDR_OFFSET);
        init_device();
        #[cfg(not(feature = "uitest"))]
        fs::init();
        ktime_init();
        knet::config::init();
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
    print_current_time();
    loop {
        executor::run();
    }
}

fn start_hart() {
    processor::init(hartid!());
    trap::init();
    kmm::refresh_tlb();
}


pub fn print_current_time() {
    let ticks = get_time();
    let sec = ticks / CLOCK_FREQ;
    let usec = (ticks % CLOCK_FREQ) * USEC_PER_SEC / CLOCK_FREQ;
    println!("current sys clock sec :{:?}, usec :{:?}", sec, usec);
}