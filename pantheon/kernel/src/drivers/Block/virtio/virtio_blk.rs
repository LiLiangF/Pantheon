// //!  VirtIO 总线架构下的块设备

use alloc::vec::Vec;
use core::ptr::NonNull;

use config::VIRT_ADDR_OFFSET;
use fat32::BLOCK_SIZE;
use ksync::mutex::SpinMutex;
use utlis::errno::Errno;
use virtio_drivers::{
    device::blk::VirtIOBlk,
    transport::mmio::{MmioTransport, VirtIOHeader},
};

use super::{virtio_impl::HalImpl, BlockDevice};
use crate::{
    devices,
    drivers::{
        Block::BlockDriver,
        Driver, DriverCommonData,
        Probe::{ProbeInfo, PROBE},
    },
};

const VIRTIO0: usize = 0x10001000 + VIRT_ADDR_OFFSET;

pub struct VirtIOBlockDriver {
    driver: SpinMutex<VirtIOBlk<HalImpl, MmioTransport>>,
    devices: DriverCommonData,
}

unsafe impl Send for VirtIOBlockDriver {}
unsafe impl Sync for VirtIOBlockDriver {}
pub fn probe() -> Option<Vec<ProbeInfo>> {
    if cfg!(any(feature = "qemu_riscv")) {
        return None;
    }
    PROBE.get().unwrap().probe_virtio()
}
impl BlockDriver for VirtIOBlockDriver {
    fn read_block(&self, blk_id: usize, buf: &mut [u8]) -> Result<(), Errno> {
        assert_eq!(buf.len(), BLOCK_SIZE);
        self.driver.lock().read_blocks(blk_id, buf).unwrap();
        Ok(())
    }

    fn write_block(&self, blk_id: usize, buf: &[u8]) -> Result<(), Errno> {
        self.driver.lock().write_blocks(blk_id, buf).unwrap();
        Ok(())
    }

    fn read_async_block(&self, block_id: usize, buf: &mut [u8]) -> Result<(), utlis::errno::Errno> {
        todo!()
    }

    fn write_async_block(&self, block_id: usize, buf: &[u8]) -> Result<(), utlis::errno::Errno> {
        todo!()
    }

    fn size(&self) -> usize {
        self.driver.lock().capacity() as usize
    }

    fn flush(&self) -> Result<(), utlis::errno::Errno> {
        todo!()
    }

    fn handle_irq(&self) {
        todo!()
    }
}

impl Driver for VirtIOBlockDriver {
    fn id_table(&self) -> Option<crate::devices::IdTable> {
        None
    }

    fn add_device(&mut self, device: alloc::sync::Arc<dyn crate::devices::Device>) {
        self.devices.push_device(device)
    }

    fn delete_device(&mut self, device: &alloc::sync::Arc<dyn crate::devices::Device>) {
        self.devices.delete_device(device)
    }

    fn as_blk(self: alloc::sync::Arc<Self>) -> Option<alloc::sync::Arc<dyn BlockDriver>> {
        Some(self)
    }
}
impl VirtIOBlockDriver {
    pub fn new() -> Self {
        let header = NonNull::new(VIRTIO0 as *mut VirtIOHeader).unwrap();
        let blk = match unsafe { MmioTransport::new(header) } {
            Err(e) => {
                panic!("Error creating VirtIO MMIO transport: {}", e)
            }
            Ok(transport) => VirtIOBlk::<HalImpl, MmioTransport>::new(transport)
                .expect("failed to create blk driver"),
        };
        Self {
            driver: SpinMutex::new(blk),
            devices: DriverCommonData::default(),
        }
    }

    pub fn from_mmio(mmio_transport: MmioTransport) -> Self {
        let blk = VirtIOBlk::<HalImpl, MmioTransport>::new(mmio_transport)
            .expect("failed to create blk driver");
        Self {
            driver: SpinMutex::new(blk),
            devices: DriverCommonData::default(),
        }
    }
}
