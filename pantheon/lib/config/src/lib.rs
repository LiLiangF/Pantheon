#![no_std]

pub mod mm;
pub use mm::*;
pub mod time;
pub use time::*;
pub mod task;
pub use task::*;
pub mod fs;
pub use fs::*;

pub const NCPU: usize = 2;
