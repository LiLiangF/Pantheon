use core::{fmt::Debug, pin::Pin};

use utils::errno::Errno;

use super::{ADevResult, Device};

pub mod Uart;

#[macro_export]
macro_rules! here {
    () => {
        concat!(file!(), ":", line!())
    };
}

pub trait CharDevice: Device + Debug {
    fn read<'a>(&'a self, buf: Pin<&'a mut [u8]>) -> ADevResult<isize>;
    fn write(&self, buf: &[u8]) -> Result<(), Errno>;
}
