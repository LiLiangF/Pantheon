use alloc::{sync::Arc, vec::Vec};

use ktime::get_time;
use utils::errno::Errno;
pub use visionfive2_sd::Vf2SdDriver;
use visionfive2_sd::{SDIo, SleepOps};

use super::BlockDriver;
use crate::{
    devices::{Device, IdTable},
    drivers::{
        Driver,
        Probe::{ProbeInfo, PROBE},
    },
};

fn probe() -> Option<ProbeInfo> {
    if cfg!(any(feature = "vf2")) {
        return None;
    }
    PROBE.get().unwrap().probe_sdio()
}

pub struct VF2SDDriver<SdIoImpl, SleepOpsImpl> {
    driver: Vf2SdDriver<SdIoImpl, SleepOpsImpl>,
}

impl<
        T: SDIo + core::marker::Sync + core::marker::Send,
        S: SleepOps + core::marker::Sync + core::marker::Send,
    > VF2SDDriver<T, S>
{
    pub fn new(sd: Vf2SdDriver<T, S>) -> Self {
        Self { driver: sd }
    }
    pub fn init(&self) {
        self.driver.init();
    }
}
impl<
        T: SDIo + core::marker::Sync + core::marker::Send,
        S: SleepOps + core::marker::Sync + core::marker::Send,
    > Driver for VF2SDDriver<T, S>
{
    fn id_table(&self) -> Option<IdTable> {
        None
    }

    fn as_blk(self: Arc<Self>) -> Option<Arc<dyn BlockDriver>> {
        Some(self)
    }
}
impl<
        T: SDIo + core::marker::Sync + core::marker::Send,
        S: SleepOps + core::marker::Sync + core::marker::Send,
    > BlockDriver for VF2SDDriver<T, S>
{
    fn handle_irq(&self) {
        unimplemented!()
    }
    fn read_block(&self, blk_id: usize, buf: &mut [u8]) -> Result<(), Errno> {
        self.driver.read_block(blk_id, buf);
        Ok(())
    }

    fn write_block(&self, blk_id: usize, buf: &[u8]) -> Result<(), Errno> {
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
