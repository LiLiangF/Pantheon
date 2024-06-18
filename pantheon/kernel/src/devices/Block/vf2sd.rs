use utlis::errno::Errno;

use crate::devices::DeviceData;

pub struct vfs2d {
    data: DeviceData,
}
impl vfs2d {
    pub fn new(data: DeviceData) -> Self {
        Self { data }
    }
}
