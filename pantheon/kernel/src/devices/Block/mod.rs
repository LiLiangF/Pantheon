use super::Device;
use core::iter::Once;
use alloc::sync::Arc;
use utlis::errno::Errno;
pub static BLOCK_DEVICE: Once<Arc<dyn BlockDevice>> = Once::new();

pub fn init_block_device(block_device: Arc<dyn BlockDevice>) {
    BLOCK_DEVICE.call_once(|| block_device);
}
pub trait BlockDevice: Device {
    fn read(&self, buf: &mut [u8], offset: usize) -> Result<usize,Errno>;
    fn write(&self, buf: &[u8], offset: usize) -> Result<usize,Errno>;
    fn read_async(&self, block_id: usize, buf: &mut [u8]) -> Result<(),Errno>;
    fn write_async(&self, block_id: usize, buf: &[u8]) -> Result<(),Errno>;
    fn size(&self) -> usize;
    fn flush(&self) -> Result<(),Errno>;
}
