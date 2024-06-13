#![no_std]
#![feature(linkage)]
#![feature(panic_info_message)]
#![feature(alloc_error_handler)]

extern crate alloc;

#[macro_use]
pub mod console;
pub mod entry;
pub mod errno;
mod heap;
mod panic;
pub mod syscall;

pub use console::*;
