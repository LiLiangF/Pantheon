pub mod vf2sd;
pub mod virtio;
pub mod memoryimg;
use alloc::sync::Arc;

use spin::Once;
use utils::errno::Errno;

use super::Device;

pub static BLOCK_DEVICE: Once<Arc<dyn BlockDevice>> = Once::new();

pub fn init_block_device(block_device: Arc<dyn BlockDevice>) {
    BLOCK_DEVICE.call_once(|| block_device);
}
pub trait BlockDevice: Device {
    fn read_block(&self, block_id: usize, buf: &mut [u8]) -> Result<(), Errno>;
    fn write_block(&self, block_id: usize, buf: &[u8]) -> Result<(), Errno>;
    fn read_async_block(&self, block_id: usize, buf: &mut [u8]) -> Result<(), Errno>;
    fn write_async_block(&self, block_id: usize, buf: &[u8]) -> Result<(), Errno>;
    fn size(&self) -> usize;
    fn flush(&self) -> Result<(), Errno>;
}
impl dyn BlockDevice {
    pub fn read(&self, buf: &mut [u8], offset: usize) -> Result<(), Errno> {
        let mut blk = offset / 4096;
        println!("block device read");
        self.read_block(blk, buf).unwrap();
        Ok(())
    }
    pub fn write(&self, buf: &[u8], offset: usize) -> Result<(), Errno> {
        let mut blk = offset / 4096;
        self.write_block(blk, buf).unwrap();
        Ok(())
    }
    pub fn read_async(&self, buf: &mut [u8], offset: usize) -> Result<(), Errno> {
        let mut blk = offset % 4096;
        self.read_async_block(blk, buf).unwrap();
        Ok(())
    }
    pub fn write_async(&self, buf: &[u8], offset: usize) -> Result<(), Errno> {
        let mut blk = offset % 4096;
        self.write_async_block(blk, buf).unwrap();
        Ok(())
    }
}
