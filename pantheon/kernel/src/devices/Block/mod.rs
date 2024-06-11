use super::Device;

pub static BLOCK_DEVICE: Once<Arc<dyn BlockDevice>> = Once::new();

pub fn init_block_device(block_device: Arc<dyn BlockDevics>) {
    BLOCK_DEVICE.call_once(|| block_device);
}
pub trait BlockDevice: Device {
    fn read(&self, buf: &mut [u8], offset: usize) -> AlienResult<usize>;
    fn write(&self, buf: &[u8], offset: usize) -> AlienResult<usize>;
    fn read_async(&self, block_id: usize, buf: &mut [u8]) -> AlienResult<()>;
    fn write_async(&self, block_id: usize, buf: &[u8]) -> AlienResult<()>;
    fn size(&self) -> usize;
    fn flush(&self) -> AlienResult<()>;
}
pub trait LowBlockDevice: Send + Sync {
    fn read_block(&self, block_id: usize, buf: &mut [u8]) -> AlienResult<()>;
    fn write_block(&self, block_id: usize, buf: &[u8]) -> AlienResult<()>;
    fn capacity(&self) -> usize;
    fn read_block_async(&self, block_id: usize, buf: &mut [u8]) -> AlienResult<()>;
    fn write_block_async(&self, block_id: usize, buf: &[u8]) -> AlienResult<()>;
    fn handle_irq(&self);
    fn flush(&self) {}
}
