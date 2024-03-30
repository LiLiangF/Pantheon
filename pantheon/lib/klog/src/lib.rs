#![cfg_attr(not(feature = "test"), no_std)]

pub mod imp;
pub mod logger;
pub mod sbi;

pub use self::logger::init as logger_init;

pub fn set_timer(timer: usize) {
    sbi::set_timer(timer);
}