#![no_std]
extern crate alloc;
pub mod console;
pub mod logging;
pub mod sbi;

pub use self::logging::init as logging_init;

pub fn set_timer(timer: usize) {
    sbi::set_timer(timer);
}
