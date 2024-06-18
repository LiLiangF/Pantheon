//! 块设备驱动层
#![no_std]
extern crate alloc;
pub mod virtio_blk;
use alloc::sync::Arc;

use lazy_static::lazy_static;
use virtio::virtio_blk::VirtIOBlock;
use virtio_blk::*;

mod virtio_impl;
use fat32::BlockDevice;
pub type BlockDeviceImpl = VirtIOBlock;

lazy_static! {
    pub static ref BLOCK_DEVICE: Arc<dyn BlockDevice> = Arc::new(BlockDeviceImpl::new());
}
