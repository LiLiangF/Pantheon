pub mod Probe;
use alloc::{rc::Weak, sync::Arc};
use alloc::fmt::Debug;
use utlis::errno::Errno;
use alloc::vec::Vec;
use  crate::devices::Device;
use crate::devices::IdTable;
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

pub trait Driver: Sync + Send + Debug  {
    fn probe(&self)->Result<(), Errno> ;
    /// @brief: 获取驱动标识符
    /// @parameter: None
    /// @return: 该驱动驱动唯一标识符
    fn id_table(&self) -> Option<IdTable>;

    fn devices(&self) -> Vec<Arc<dyn Device>>;

    fn add_device(&self, device: Arc<dyn Device>);

    fn delete_device(&self, device: &Arc<dyn Device>);

    fn __find_device_by_name_fast(&self, _name: &str) -> Option<Arc<dyn Device>> {
        None
    }
}

#[derive(Debug, Default)]
pub struct DriverCommonData {
    pub devices: Vec<Weak<dyn Device>>,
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

impl dyn Driver {
    /// 根据条件寻找一个绑定到这个驱动的设备(低效实现)
    /// ## 参数

    /// - `matcher` - 匹配器
    /// - `data` - 传给匹配器的数据
    ///
    /// ## 注意
    ///
    /// 这里的默认实现很低效，请为特定的驱动自行实现高效的查询
    fn find_device_slow<T: Copy>(
        &self,
        matcher: &dyn DriverMatcher<T>,
        data: T,
    ) -> Option<Arc<dyn Device>> {
        self.devices()
            .into_iter()
            .find(|dev| matcher.match_device(dev, data))
    }
    pub fn find_device_by_name(&self, name: &str) -> Option<Arc<dyn Device>> {
        if let Some(r) = self.__find_device_by_name_fast(name) {
            return Some(r);
        }
        return self.find_device_slow(&DriverMatchName, name);
    }
}

/// 驱动匹配器
///
/// 用于匹配驱动是否符合某个条件
///
/// ## 参数
///
/// - `T` - 匹配器的数据类型
/// - `data` - 匹配器的数据
 
pub trait DriverMatcher<T>: Debug {
    fn match_driver(&self, driver: &Arc<dyn Driver>, data: T) -> bool;
}

/// 根据名称匹配驱动
#[derive(Debug)]
pub struct DriverMatchName;
impl DriverMatcher<&str> for DriverMatchName {
    #[inline(always)]
    fn match_driver(&self, driver: &Arc<dyn Driver>, data: &str) -> bool {
        driver.name() == data
    }
}