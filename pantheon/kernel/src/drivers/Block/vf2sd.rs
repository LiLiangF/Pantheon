pub use visionfive2_sd::Vf2SdDriver;
pub struct VF2SDDriver {
    driver: Vf2SdDriver,
    devices:DriverCommonData,
}

impl VF2SDDriver {
    pub fn new(vf2sd_driver: Vf2SdDriver) -> Self {
        Self {
            driver: vf2sd_driver,
        }
    }
    pub fn init(&self) {
        self.driver.init();
    }
}
impl Driver for VF2SDDriver {
    fn probe()->Option<ProbeInfo>{
        if cfg!(any(feature = "vf2")) {
            None
        } else {
            PROBE.probe_sdio()
        };
    }

    fn id_table(&self) -> Option<IdTable>{
        None
    }
    fn devices(&self) -> Vec<Weak<dyn Device>>{
        self.devices
    }

    fn add_device(&self, device: Arc<dyn Device>){
        self.devices.push(device)
    }

    fn delete_device(&self, device: &Arc<dyn Device>){
        self.devices.delete(device)
    }

    fn __find_device_by_name_fast(&self, _name: &str) -> Option<Arc<dyn Device>> {
        None
    }
}