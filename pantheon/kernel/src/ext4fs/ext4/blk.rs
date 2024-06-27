use lwext4_rs::{BlockDeviceConfig, BlockDeviceInterface};

use crate::devices::Block::BLOCK_DEVICE;

#[derive(Clone)]
pub struct ExtDevice {
    pub config: BlockDeviceConfig,
}
use alloc::sync::Arc;

use lazy_static::lazy_static;
unsafe impl Send for ExtDevice {}
unsafe impl Sync for ExtDevice {}

impl ExtDevice {
    pub fn new() -> Self {
        let size = BLOCK_DEVICE.get().unwrap().size();
        let blk_size = 4096;
        let res = BlockDeviceConfig {
            block_size: blk_size,
            block_count: size / blk_size as u64,
            part_size: size,
            part_offset: 0,
        };
        Self { config: res }
    }
}
impl BlockDeviceInterface for ExtDevice {
    fn open(&mut self) -> lwext4_rs::Result<BlockDeviceConfig> {
        Ok(self.config.clone())
    }

    fn read_block(
        &mut self,
        buf: &mut [u8],
        block_id: u64,
        block_count: u32,
    ) -> lwext4_rs::Result<usize> {
        let blk_size = self.config.block_size as usize;
        assert_eq!(buf.len(), blk_size * block_count as usize);
        BLOCK_DEVICE.get().unwrap().read_block(blk_id, buf)?;
        Ok(buf.len())
    }

    fn write_block(
        &mut self,
        buf: &[u8],
        block_id: u64,
        block_count: u32,
    ) -> lwext4_rs::Result<usize> {
        let blk_size = self.config.block_size as usize;
        assert_eq!(buf.len(), blk_size * block_count as usize);
        BLOCK_DEVICE.get().unwrap().write_block(block_id, buf)?;
        Ok(buf.len())
    }

    fn close(&mut self) -> lwext4_rs::Result<()> {
        BLOCK_DEVICE.get().unwrap().flush()
    }

    fn lock(&mut self) -> lwext4_rs::Result<()> {
        Ok(())
    }
    fn unlock(&mut self) -> lwext4_rs::Result<()> {
        Ok(())
    }
}

// Refer to the examples provided by virtio_drivers for implementation.
// [reference](https://github.com/rcore-os/virtio-drivers/tree/master/examples/riscv)

lazy_static! {
    pub static ref BLOCKDEVICE: Arc<dyn BlockDeviceInterface> = Arc::new(ExtDevice::new());
}
