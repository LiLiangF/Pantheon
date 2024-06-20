use fdt::Fdt;

use crate::{
    drivers::{
        self,
        Block::virtio,
        Probe::{Probe, PROBE},
    },
    platform,
};
pub fn init_device() {
    let dtb_ptr = platform::platform_dtb_ptr();

    let dtb = unsafe { Fdt::from_ptr(dtb_ptr as *const u8).unwrap() };
    Probe::init(dtb_ptr);

    #[cfg(not(all(feature = "vf2", feature = "hifive")))]
    {
        match virtio::virtio_blk::probe() {
            Some(virtio_mmio_devices) => {
                println!("11");
            }
            None => {
                println!("There is no virtio-mmio device");
            }
        }
    }

    #[cfg(feature = "vf2")]
    match dtb.probe_sdio() {
        Some(sdio) => init_block_device(sdio, None),
        None => {
            panic!("There is no sdio device");
        }
    }

    #[cfg(any(feature = "hifive", feature = "vf2"))]
    init_net(None);
}
