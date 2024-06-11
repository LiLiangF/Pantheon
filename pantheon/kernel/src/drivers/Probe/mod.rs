use alloc::{
    string::{String, ToString},
    vec::Vec,
};
use core::ops::Range;

use fdt::{standard_nodes::Compatible, Fdt};

pub static PROBE: Once<Arc<dyn GenericProbe>> = Once::new();

pub fn init_probe() {
    let dtb_ptr  = platform::platform_dtb_ptr();
    let probe = Probe::init( dtb_ptr);
    PROBE.call_once(|| block_device);
}

pub struct ProbeInfo {
    pub name: String,
    pub base_addr: usize,
    pub irq: usize,
    pub compatible: String,
}

impl ProbeInfo {
    pub fn new(name: String, base_addr: usize, irq: usize, compatible: String) -> Self {
        Self {
            name,
            base_addr,
            irq,
            compatible,
        }
    }
}

pub trait GenericProbe {
    fn init(dtb_ptr:usize) -> Option<dyn GenericProbe> ;
    /// Get the base address and irq number of the uart device from the device tree.
    fn probe_uart(&self) -> Option<ProbeInfo>;
    /// Get the base address and irq number of the rtc device from the device tree.
    fn probe_rtc(&self) -> Option<ProbeInfo>{
        self.probe_common("rtc")
    }
    /// Get the base address and irq number of the virtio devices from the device tree.
    fn probe_virtio(&self) -> Option<Vec<ProbeInfo>>;
    fn probe_common(&self, device_name: &str) -> Option<ProbeInfo>;
    #[cfg(feature = "vf2")]
    fn probe_sdio(&self) -> Option<ProbeInfo> {
        self.probe_common("sdio1")
    }
}
pub struct Probe{
    dtb: Fdt,
}
impl GenericProbe for Probe {
    fn init(&self,dtb_ptr:usize) -> Option<dyn GenericProbe>{
        let dtb_ptr = platform::platform_dtb_ptr();
        let fdt = Fdt::from_ptr(dtb_ptr as *const u8).unwrap();
        Some(Probe{dtb : fdt})
    }
    /// Get the base address and irq number of the uart device from the device tree.
    fn probe_uart(&self) -> Option<ProbeInfo>{
        match self.probe_common("uart") {
            Some(device_info) => Some(device_info),
            None => self.probe_common("serial"),
        } 
    }
    /// Get the base address and irq number of the rtc device from the device tree.
    fn probe_rtc(&self) -> Option<ProbeInfo>{
        self.probe_common("rtc")
    }
    /// Get the base address and irq number of the virtio devices from the device tree.
    fn probe_virtio(&self) -> Option<Vec<ProbeInfo>>{
        let mut virtio_devices = Vec::new();
        for node in self.dtb.all_nodes() {
            if node.name.starts_with("virtio_mmio") {
                let reg = node.reg()?.next()?;
                let paddr = reg.starting_address as usize;
                let irq = node.property("interrupts")?.value;
                let irq = u32::from_be_bytes(irq[0..4].try_into().ok()?);

                let compatible = node.compatible().map(Compatible::first).unwrap();

                virtio_devices.push(ProbeInfo::new(
                    String::from("virtio_mmio"),
                    paddr,
                    irq as usize,
                    compatible.to_string(),
                ));
            }
        }
        Some(virtio_devices)
    }
    fn probe_common(&self, device_name: &str) -> Option<ProbeInfo>{
        let node = self
        .dtb
        .all_nodes()
        .find(|node| node.name.starts_with(device_name))?;
        let reg = node.reg()?.next()?;
        let range = Range {
            start: reg.starting_address as usize,
            end: reg.starting_address as usize + reg.size.unwrap(),
        };
        let irq = node.property("interrupts").unwrap().value;
        let irq = u32::from_be_bytes(irq[0..4].try_into().unwrap());
        let compatible = node.compatible().map(Compatible::first).unwrap();
        Some(ProbeInfo::new(
            device_name.to_string(),
            range.start,
            irq as usize,
            compatible.to_string(),
        ))
    }
    
       
    }
