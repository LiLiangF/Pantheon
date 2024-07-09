// use ext4_rs::BlockDevice;

use crate::devices::Block::BLOCK_DEVICE;

#[derive(Clone)]
pub struct ExtDevice {}
use alloc::{sync::Arc, vec::Vec};

use lazy_static::lazy_static;
unsafe impl Send for ExtDevice {}
unsafe impl Sync for ExtDevice {}

impl BlockDevice for ExtDevice {
    fn read_offset(&self, offset: usize) -> Vec<u8> {
        let blk_id = offset / 4096;
        let mut buf: [u8; 512] = [0 as u8; 512];
        BLOCK_DEVICE.get().unwrap().read_block(blk_id, &mut buf);
        buf.into()
    }

    fn write_offset(&self, offset: usize, data: &[u8]) {
        let blk_id = offset / 4096;
        BLOCK_DEVICE.get().unwrap().write_block(blk_id, data);
    }
}

// Refer to the examples provided by virtio_drivers for implementation.
// [reference](https://github.com/rcore-os/virtio-drivers/tree/master/examples/riscv)

impl ExtDevice {
    pub fn new() -> Self {
        Self {}
    }
}
lazy_static! {
    pub static ref BLOCKDEVICE: Arc<dyn BlockDevice> = Arc::new(ExtDevice::new());
}
