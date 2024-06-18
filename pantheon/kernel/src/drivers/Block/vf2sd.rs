use alloc::{sync::Arc, vec::Vec};

use utlis::errno::Errno;
pub use visionfive2_sd::Vf2SdDriver;

use super::BlockDriver;
use crate::{
    devices::{Device, IdTable},
    drivers::{
        Driver, DriverCommonData,
        Probe::{ProbeInfo, PROBE},
    },
};

fn probe() -> Option<ProbeInfo> {
    if cfg!(any(feature = "vf2")) {
        return None;
    }
    PROBE.get().unwrap().probe_sdio()
}

pub struct VF2SDDriver {
    driver: Vf2SdDriver,
    devices: DriverCommonData,
}

impl VF2SDDriver {
    pub fn new(vf2sd_driver: Vf2SdDriver) -> Self {
        Self {
            driver: vf2sd_driver,
            devices: DriverCommonData::default(),
        }
    }
    pub fn init(&self) {
        self.driver.init();
    }
}
impl Driver for VF2SDDriver {
    fn id_table(&self) -> Option<IdTable> {
        None
    }

    fn add_device(&mut self, device: Arc<dyn Device>) {
        self.devices.push_device(device)
    }

    fn delete_device(&mut self, device: &Arc<dyn Device>) {
        self.devices.delete_device(device)
    }

    fn __find_device_by_name_fast(&self, _name: &str) -> Option<Arc<dyn Device>> {
        None
    }

    fn as_blk(self: Arc<Self>) -> Option<Arc<dyn BlockDriver>> {
        Some(self)
    }
}
impl BlockDriver for VF2SDDriver {
    fn handle_irq(&self) {
        unimplemented!()
    }
    fn read_block(&self, blk_id: usize, buf: &mut [u8]) -> Result<(), Errno> {
        self.driver.read_block(blk_id, buf);
        Ok(())
    }

    fn write_block(&self, blk_id: usize, buf: &mut [u8]) -> Result<(), Errno> {
        self.driver.write_block(blk_id, buf);
        Ok(())
    }

    fn read_async_block(&self, blk_id: usize, buf: &mut [u8]) -> Result<(), Errno> {
        todo!()
    }

    fn write_async_block(&self, blk_id: usize, buf: &[u8]) -> Result<(), Errno> {
        todo!()
    }

    fn size(&self) -> usize {
        32 * 1024 * 1024 * 1024 / 512
    }

    fn flush(&self) -> Result<(), Errno> {
        todo!()
    }
}
