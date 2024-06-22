pub mod Block;
pub mod Probe;
pub mod Uart;

use alloc::{fmt::Debug, rc::Weak, sync::Arc, vec::Vec};

use spin::{Lazy, Mutex};
use utlis::errno::Errno;
use Block::BlockDriver;
use Probe::ProbeInfo;

use crate::devices::{Device, IdTable};
/// @brief: Driver error
#[allow(dead_code)]
#[derive(Debug, PartialEq, Eq, Clone, Copy)]
pub enum DriverError {
    ProbeError,            // 探测设备失败(该驱动不能初始化这个设备)
    RegisterError,         // 设备注册失败
    AllocateResourceError, // 获取设备所需资源失败
    UnsupportedOperation,  // 不支持的操作
    UnInitialized,         // 未初始化
}

impl From<DriverError> for Errno {
    fn from(value: DriverError) -> Self {
        match value {
            DriverError::ProbeError => Errno::ENODEV,
            DriverError::RegisterError => Errno::ENODEV,
            DriverError::AllocateResourceError => Errno::EIO,
            DriverError::UnsupportedOperation => Errno::EIO,
            DriverError::UnInitialized => Errno::ENODEV,
        }
    }
}

pub trait Driver: Sync + Send {
    /// @brief: 获取驱动标识符
    /// @parameter: None
    /// @return: 该驱动驱动唯一标识符
    fn id_table(&self) -> Option<IdTable>;

    fn add_device(&mut self, device: Arc<dyn Device>);

    fn delete_device(&mut self, device: &Arc<dyn Device>);

    fn __find_device_by_name_fast(&self, _name: &str) -> Option<Arc<dyn Device>> {
        None
    }
    fn as_blk(self: Arc<Self>) -> Option<Arc<dyn BlockDriver>>;
}

#[derive(Default)]
pub struct DriverCommonData {
    pub devices: Vec<Arc<dyn Device>>,
}

impl DriverCommonData {
    pub fn push_device(&mut self, device: Arc<dyn Device>) {
        if !self.devices.iter().any(|d| Arc::ptr_eq(d, &device)) {
            self.devices.push(device);
        }
    }

    pub fn delete_device(&mut self, device: &Arc<dyn Device>) {
        self.devices.retain(|d| !Arc::ptr_eq(d, device));
    }
}

pub struct Driver_Manager {
    pub drivers: Vec<Arc<dyn Driver>>,
}
impl Driver_Manager {
    pub fn push_driver(&mut self, driver: Arc<dyn Driver>) {
        if !self.drivers.iter().any(|d| Arc::ptr_eq(d, &driver)) {
            self.drivers.push(driver);
        }
    }

    pub fn delete_driver(&mut self, driver: &Arc<dyn Driver>) {
        self.drivers.retain(|d| !Arc::ptr_eq(d, driver));
    }
}
pub static DRIVER_MANAGER: Lazy<Mutex<Driver_Manager>> =
    Lazy::new(|| Mutex::new(Driver_Manager { drivers: vec![] }));
