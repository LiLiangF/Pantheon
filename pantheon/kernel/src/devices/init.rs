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
            vf2sd::{SdIoImpl, SleepOpsImpl, VF2SDDriver},
            virtio::{
                virtio_blk::{probe, VirtIOBlockDriver},
                virtio_gpu::VirtIOGpuWrapper,
            },
            BlockDriver,
        },
        Driver,
        Probe::{Probe, ProbeInfo, PROBE},
        DRIVER_MANAGER,
    },
    platform,
};
const VIRTIO5: usize = 0x10005000 + VIRT_ADDR_OFFSET;

const VIRTIO6: usize = 0x10006000 + VIRT_ADDR_OFFSET;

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

    #[cfg(feature = "vf2")]
    match PROBE.get().unwrap().probe_sdio() {
        Some(sdio) => {
            println!("vf2 into probe");
            init_block_device(sdio, None)
        }
        None => {
            panic!("There is no sdio device");
        }
    }

    // #[cfg(any(feature = "hifive", feature = "vf2"))]
    // init_net(None);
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
    println!("start init block device");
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
                // let sd = SdIoImpl;
                // let sleep = SleepOpsImpl;

                let sd = Vf2SdDriver::<_, SleepOpsImpl>::new(SdIoImpl);
                let driver = VF2SDDriver::new(sd);
                println!("Init block device, base_addr:{:#x},irq:{}", base_addr, irq);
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

// fn init_gpu(gpu: ProbeInfo, mmio_transport: Option<MmioTransport>) {
//     let (base_addr, irq) = (gpu.base_addr, gpu.irq);
//     println!("Init gpu, base_addr:{:#x},irq:{}", base_addr, irq);
//     match gpu.compatible.as_str() {
//         "virtio,mmio" => {
//             // qemu
//             let gpu = VirtIOGpuWrapper::from_mmio(mmio_transport.unwrap());
//             let resolution = gpu.resolution();
//             println!("GPU resolution: {:?}", resolution);
//             let gpu = Arc::new(gpu);
//             gpu::init_gpu(gpu);
//             // let _ = register_device_to_plic(irq, gpu);
//             println!("Init gpu success");
//         }
//         name => {
//             println!("Don't support gpu: {}", name);
//         }
//     }
// }


#[cfg(feature = "ramdisk")]
fn init_ramdisk() {
    use super::Block::memoryimg::MemoryFat32Img;

    checkout_fs_img();
    let data =
        unsafe { core::slice::from_raw_parts_mut(RAMDISK.as_ptr() as *mut u8, RAMDISK.len()) };
    let block_device = super::Block::memoryimg::MemoryFat32Img::new(data);
    let block_device = Arc::new(block_device);
    super::Block::init_block_device(block_device);
    println!("Init fake block device success");
}


#[cfg(feature = "ramdisk")]
static RAMDISK: &'static [u8] = include_bytes!("/home/kawaii/WorkSpace/Pantheon/fs.img");

#[cfg(feature = "ramdisk")]
pub fn checkout_fs_img() {
    let img_start = RAMDISK.as_ptr() as usize;
    let img_size = RAMDISK.len();
    println!("img_start: {:#x}, img_size: {:#x}", img_start, img_size);
}