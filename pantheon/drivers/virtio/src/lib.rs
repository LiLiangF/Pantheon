//! 块设备驱动层
#![no_std]

pub mod virtio_blk;
mod virtio_impl;

use virtio_blk::*;
pub type BlockDeviceImpl = VirtIOBlock;
