//! 块设备驱动层
#![no_std]
extern crate alloc;
pub mod virtio_blk;
use alloc::sync::Arc;

use lazy_static::lazy_static;
use virtio_blk::*;

mod virtio_impl;
