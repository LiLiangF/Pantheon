use alloc::sync::{Arc, Weak};

use spin::{Mutex, MutexGuard};
use utlis::errno::Errno;

use super::BlockDevice;
use crate::{
    devices::{Device, DeviceData, DeviceType},
    drivers::Driver,
};

pub struct virtio {
    pub inner: Mutex<DeviceData>,
    pub base_address: usize,
    pub size: usize,
    pub pos: u64,
}

impl virtio {
    pub fn inner(&self) -> MutexGuard<DeviceData> {
        self.inner.lock()
    }
}
impl BlockDevice for virtio {
    fn read_block(&self, buf: &mut [u8], offset: usize) -> Result<usize, Errno> {
        todo!()
    }

    fn write_block(&self, buf: &[u8], offset: usize) -> Result<usize, Errno> {
        todo!()
    }

    fn read_async_block(&self, block_id: usize, buf: &mut [u8]) -> Result<(), Errno> {
        todo!()
    }

    fn write_async_block(&self, block_id: usize, buf: &[u8]) -> Result<(), Errno> {
        todo!()
    }

    fn size(&self) -> usize {
        todo!()
    }

    fn flush(&self) -> Result<(), Errno> {
        todo!()
    }
}

impl Device for virtio {
    fn name(&self) -> &str {
        "vfs2d"
    }
    fn dev_type(&self) -> DeviceType {
        DeviceType::Block
    }
    /// Register base address
    fn mmio_base(&self) -> usize {
        self.base_address
    }
    fn mmio_size(&self) -> usize {
        self.size
    }
    fn interrupt_number(&self) -> Option<usize> {
        None
    }
    fn interrupt_handler(&self) {
        panic!();
    }

    fn as_blk(self: Arc<Self>) -> Option<Arc<dyn BlockDevice>> {
        Some(self)
    }

    fn init(&self) {
        // Not init needed
    }

    fn driver(&self) -> Option<Arc<dyn crate::drivers::Driver>> {
        let r = self.inner().common.driver.clone()?.upgrade();
        if r.is_none() {
            self.inner().common.driver = None;
        }

        return r;
    }

    fn set_driver(&self, driver: Option<Weak<dyn Driver>>) {
        self.inner().common.driver = driver;
    }

    fn is_dead(&self) -> bool {
        self.inner().common.dead
    }
}
