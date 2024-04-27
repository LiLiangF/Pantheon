//! 块设备驱动层
#![no_std]
extern crate alloc;
pub mod virtio_blk;
use virtio_blk::*;

mod virtio_impl;

pub type BlockDeviceImpl = VirtIOBlock;
