#![no_std]

pub mod mm;
pub use mm::*;
pub mod time;
pub use time::*;
pub mod task;
pub use task::*;

pub const NCPU: usize = 2;
