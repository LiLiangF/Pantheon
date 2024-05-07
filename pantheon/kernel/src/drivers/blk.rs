// //!  VirtIO 总线架构下的块设备

use core::ptr::NonNull;

use config::VIRT_ADDR_OFFSET;
use fat32::{BlockDevice, BLOCK_SIZE};
use ksync::mutex::SpinMutex;
use virtio_drivers::{
    device::blk::VirtIOBlk,
    transport::mmio::{MmioTransport, VirtIOHeader},
};

use super::virtio_impl::HalImpl;

const VIRTIO0: usize = 0x10001000 + VIRT_ADDR_OFFSET;

pub struct VirtIOBlock(SpinMutex<VirtIOBlk<HalImpl, MmioTransport>>);

unsafe impl Send for VirtIOBlock {}
unsafe impl Sync for VirtIOBlock {}

impl BlockDevice for VirtIOBlock {
    fn read_block(&self, blk_id: usize, buf: &mut [u8]) {
        assert_eq!(buf.len(), BLOCK_SIZE);
        self.0.lock().read_blocks(blk_id, buf).unwrap();
    }

    fn write_block(&self, blk_id: usize, buf: &[u8]) {
        self.0.lock().write_blocks(blk_id, buf).unwrap();
    }
}

// Refer to the examples provided by virtio_drivers for implementation.
// [reference](https://github.com/rcore-os/virtio-drivers/tree/master/examples/riscv)

impl VirtIOBlock {
    pub fn new() -> Self {
        let header = NonNull::new(VIRTIO0 as *mut VirtIOHeader).unwrap();
        let blk = match unsafe { MmioTransport::new(header) } {
            Err(e) => {
                panic!("Error creating VirtIO MMIO transport: {}", e)
            }
            Ok(transport) => VirtIOBlk::<HalImpl, MmioTransport>::new(transport)
                .expect("failed to create blk driver"),
        };
        Self(SpinMutex::new(blk))
    }
}
