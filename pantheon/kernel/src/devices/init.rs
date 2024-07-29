use alloc::{sync::Arc, vec::Vec};
use core::{fmt::Error, ptr::NonNull};

use config::VIRT_ADDR_OFFSET;
use fdt::Fdt;
use ktime::get_time;
use virtio_drivers::transport::{
    mmio::{MmioTransport, VirtIOHeader},
    DeviceType, Transport,
};
use visionfive2_sd::{SDIo, SleepOps, Vf2SdDriver};

use crate::{
    devices::Block::{self, virtio::virtio},
    drivers::{
        self,
        Block::{
            // vf2sd::VF2SDDriver,
            vf2sd::VF2SDDriver,
            virtio::virtio_blk::{probe, VirtIOBlockDriver},
            BlockDriver,
        },
        Driver,
        Probe::{Probe, ProbeInfo, PROBE},
        DRIVER_MANAGER,
    },
    platform,
};
pub fn init_device() {
    let dtb_ptr = platform::platform_dtb_ptr();

    let dtb = unsafe { Fdt::from_ptr(dtb_ptr as *const u8).unwrap() };
    Probe::init(dtb_ptr);

    #[cfg(not(all(feature = "vf2", feature = "hifive")))]
    {
        match PROBE.get().unwrap().probe_virtio() {
            Some(virtio_mmio_devices) => {
                init_virtio_mmio(virtio_mmio_devices);
            }
            None => {
                println!("There is no virtio-mmio device");
            }
        }
    }

    // #[cfg(feature = "vf2")]
    // match PROBE.get().unwrap().probe_sdio() {
    //     Some(sdio) => init_block_device(sdio, None),
    //     None => {
    //         panic!("There is no sdio device");
    //     }
    // }

    #[cfg(any(feature = "hifive", feature = "vf2"))]
    init_net(None);
}

pub fn init_virtio_mmio(devices: Vec<ProbeInfo>) {
    //  To 张锦轩:在想想如何去去掉下方的for循环注释,mmio内存
    for device in devices {
        // println!("name : {}", device.name);
        let paddr = device.base_addr + VIRT_ADDR_OFFSET;
        // println!("device.base_addr:{:x}", paddr);
        const VIRTIO0: usize = 0x10001000 + VIRT_ADDR_OFFSET;
        // 需要修改
        if paddr != VIRTIO0 {
            // println!("paddr : {:x}", paddr);
            continue;
        }

        let header = NonNull::new(paddr as *mut VirtIOHeader).unwrap();
        // println!("header:{:?}", header);

        match unsafe { MmioTransport::new(header) } {
            Err(_) => {
                println!("header err");
            }
            Ok(mut transport) => {
                println!(
                    "Detected virtio MMIO device with vendor id {:#X}, device type {:?}, version {:?}, features:{:?}",
                    transport.vendor_id(),
                    transport.device_type(),
                    transport.version(),
                    transport.read_device_features(),
                );
                println!("Probe virtio device: {:?}", transport.device_type());
                match transport.device_type() {
                    // DeviceType::Input => {
                    //     if paddr == VIRTIO5 {
                    //         init_input_device(device, "keyboard", Some(transport));
                    //     } else if paddr == VIRTIO6 {
                    //         init_input_device(device, "mouse", Some(transport));
                    //     }
                    // }
                    DeviceType::Block => init_block_device(device, Some(transport)),
                    // DeviceType::GPU => init_gpu(device, Some(transport)),
                    // DeviceType::Network => init_net(Some(device)),
                    ty => {
                        println!("Don't support virtio device type: {:?}", ty);
                    }
                }
            }
            _ => {
                println!("12ohjkjsakhdk");
            }
        }
    }
}

fn init_block_device(blk: ProbeInfo, mmio_transport: Option<MmioTransport>) {
    print!("start init block device");
    let (base_addr, irq) = (blk.base_addr, blk.irq);
    match blk.compatible.as_str() {
        "virtio,mmio" => {
            // qemu
            // let mut block_device = VirtIOBlkWrapper::new(blk.base_addr);
            let block_driver = VirtIOBlockDriver::from_mmio(mmio_transport.unwrap());
            println!("Init block device, base_addr:{:#x},irq:{}", base_addr, irq);
            let size = block_driver.size();
            println!("Block device size is {}MB", size * 512 / 1024 / 1024);
            let driver: Arc<dyn Driver> = Arc::new(block_driver);
            DRIVER_MANAGER.lock().push_driver(driver.clone());
            let driver = Some(Arc::downgrade(&driver));

            let block_device = Arc::new(super::Block::virtio::virtio::new(driver, base_addr, size));

            super::Block::init_block_device(block_device);
            // register_device_to_plic(irq, block_device);
            println!("Init block device success");
        }
        "starfive,jh7110-sdio" => {
            // starfive2
            #[cfg(not(feature = "ramdisk"))]
            {
                pub fn sleep_ms(ms: usize) {
                    let start = get_time();
                    while get_time() - start < ms * 400_0000 / 1000 {
                        core::hint::spin_loop();
                    }
                }

                pub fn sleep_ms_until(ms: usize, mut f: impl FnMut() -> bool) {
                    let start = get_time();
                    while get_time() - start < ms * 400_0000 / 1000 {
                        if f() {
                            return;
                        }
                        core::hint::spin_loop();
                    }
                }
                unsafe impl Send for SdIoImpl {}
                unsafe impl Sync for SdIoImpl {}
                pub struct SdIoImpl;
                pub const SDIO_BASE: usize = 0x16020000;
                impl SDIo for SdIoImpl {
                    fn read_data_at(&self, offset: usize) -> u64 {
                        let addr = (SDIO_BASE + offset) as *mut u64;
                        unsafe { addr.read_volatile() }
                    }
                    fn read_reg_at(&self, offset: usize) -> u32 {
                        let addr = (SDIO_BASE + offset) as *mut u32;
                        unsafe { addr.read_volatile() }
                    }
                    fn write_data_at(&mut self, offset: usize, val: u64) {
                        let addr = (SDIO_BASE + offset) as *mut u64;
                        unsafe { addr.write_volatile(val) }
                    }
                    fn write_reg_at(&mut self, offset: usize, val: u32) {
                        let addr = (SDIO_BASE + offset) as *mut u32;
                        unsafe { addr.write_volatile(val) }
                    }
                }
                unsafe impl Send for SleepOpsImpl {}
                unsafe impl Sync for SleepOpsImpl {}
                pub struct SleepOpsImpl;

                impl SleepOps for SleepOpsImpl {
                    fn sleep_ms(ms: usize) {
                        sleep_ms(ms)
                    }
                    fn sleep_ms_until(ms: usize, f: impl FnMut() -> bool) {
                        sleep_ms_until(ms, f)
                    }
                }
                let mut sd = Vf2SdDriver::<_, SleepOpsImpl>::new(SdIoImpl);
                let driver = VF2SDDriver::new(sd);
                let size = driver.size();
                println!("Block device size is {}MB", size);
                let driver: Arc<dyn Driver> = Arc::new(driver);
                DRIVER_MANAGER.lock().push_driver(driver.clone());
                let driver = Some(Arc::downgrade(&driver));
                let block_device =
                    Arc::new(super::Block::vf2sd::vfs2d::new(driver, base_addr, size));
                super::Block::init_block_device(block_device);
                // register_device_to_plic(irq, block_device);
                println!("Init SDIO block device success");
            }
            #[cfg(feature = "ramdisk")]
            {
                init_ramdisk();
            }
        }
        name => {
            println!("Don't support block device: {}", name);
            #[cfg(feature = "ramdisk")]
            {
                init_ramdisk();
            }
            #[cfg(not(feature = "ramdisk"))]
            panic!("System need block device, but there is no block device");
        }
    }
}
