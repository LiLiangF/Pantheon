#![no_std]
#![feature(sync_unsafe_cell)]
#![feature(negative_impls)]

use mutex::SpinMutex;

pub mod cell;
pub mod mutex;
pub mod mutex_add;
