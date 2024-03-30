#![cfg_attr(not(feature = "test"), no_std)]
#![feature(split_array)]
mod virto_blk;
pub mod virto_impl;

use core::any::Any;
use core::marker::{Send, Sync};
extern crate alloc;

use alloc::sync::Arc;
// use fat32::BlockDevice;

use spin::Lazy;
use virto_blk::VirtIOBlock;

// lazy_static! {
//     pub static ref BLOCK_DEVICE: Arc<dyn BlockDevice> = Arc::new(BlockDeviceImpl::new());
// }

pub static BLOCK_DEVICE: Lazy<Arc<dyn BlockDevice>> = Lazy::new(|| {
    let block_device = Arc::new(VirtIOBlock::new());
    block_device
});
pub trait BlockDevice: Send + Sync + Any {
    fn read_block(&self, blk_id: usize, buf: &mut [u8]);
    fn write_block(&self, blk_id: usize, buf: &[u8]);
}