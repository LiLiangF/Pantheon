use fat32::BlockDevice;

use crate::devices::Block::BLOCK_DEVICE;
pub struct VirtIOBlock {}
use alloc::sync::Arc;

use lazy_static::lazy_static;
unsafe impl Send for VirtIOBlock {}
unsafe impl Sync for VirtIOBlock {}

impl BlockDevice for VirtIOBlock {
    fn read_block(&self, blk_id: usize, buf: &mut [u8]) {
        BLOCK_DEVICE.get().unwrap().read_block(blk_id, buf);
    }

    fn write_block(&self, blk_id: usize, buf: &[u8]) {
        BLOCK_DEVICE.get().unwrap().write_block(blk_id, buf);
    }
}

// Refer to the examples provided by virtio_drivers for implementation.
// [reference](https://github.com/rcore-os/virtio-drivers/tree/master/examples/riscv)

impl VirtIOBlock {
    pub fn new() -> Self {
        Self {}
    }
}
lazy_static! {
    pub static ref BLOCKDEVICE: Arc<dyn BlockDevice> = Arc::new(VirtIOBlock::new());
}
