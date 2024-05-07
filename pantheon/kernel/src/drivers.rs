extern crate alloc;
pub mod blk;
use alloc::sync::Arc;

use blk::*;
use lazy_static::lazy_static;

mod virtio_impl;
use fat32::BlockDevice;
pub type BlockDeviceImpl = VirtIOBlock;

lazy_static! {
    pub static ref BLOCK_DEVICE: Arc<dyn BlockDevice> = Arc::new(BlockDeviceImpl::new());
}
