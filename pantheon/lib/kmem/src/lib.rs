#![no_std]
#![feature(sync_unsafe_cell)]
#![feature(slice_pattern)]
use alloc::vec::Vec;
use core::cmp::min;

use address::{Step, VirtAddr};
use page_table::PageTable;
pub mod address;
pub mod frame_allocator;
// pub mod kvmm;
// pub mod memory_set;
// pub mod mmap;
pub mod page_table;
pub mod permission;
pub mod vm_area;
extern crate alloc;

pub use self::frame_allocator::init as frame_allocator_init;
