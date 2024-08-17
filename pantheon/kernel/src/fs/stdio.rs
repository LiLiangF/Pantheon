use alloc::{boxed::Box, string::String, sync::Arc, vec::Vec};
use core::pin::Pin;

use klog::sbi::console_getchar;
use ksync::mutex::SpinMutex;
use log::warn;
use plic::PLIC;
use utils::errno::Errno;
use vfs::{file::FileMeta, File, FileRet};

use crate::{
    devices::Char::Uart::UART_DEVICE, drivers::Uart::uart8250::Uart,
    task::processor::take_current_task,
};

static PRINT_MUTEX: SpinMutex<bool> = SpinMutex::new(false);

pub struct Stdin;

impl File for Stdin {
    fn readable(&self) -> bool {
        true
    }
    fn writable(&self) -> bool {
        false
    }
    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }
    #[cfg(feature = "uart")]
    fn read<'a>(&'a self, len: usize, user_buf: &'a mut [u8]) -> FileRet {
        let buf = Pin::new(user_buf);
        Box::pin(async {
            if buf.len() == 0 {
                return Ok(0);
            }
            UART_DEVICE.get().unwrap().read(buf).await;
            Ok(1)
        })
    }
    #[cfg(not(feature = "uart"))]
    fn read<'a>(&'a self, len: usize, user_buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            // busy loop
            let mut c = console_getchar() as i8;
            loop {
                if c != -1 {
                    break;
                }
                c = console_getchar() as i8;
            }
            user_buf[0] = c as u8;
            Ok(1 as isize)
        })
    }

    fn write(&self, len: usize, _user_buf: &[u8]) -> FileRet {
        panic!("Cannot write to stdin!");
    }

    fn name(&self) -> String {
        "Stdin".into()
    }

    fn offset(&self) -> usize {
        0
    }

    fn file_size(&self) -> usize {
        usize::MAX
    }

    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        todo!()
    }

    fn flags(&self) -> nix::OpenFlags {
        nix::OpenFlags::O_RDONLY
    }

    fn lseek(&self, origin: vfs::file::SeekFrom) -> Result<usize, Errno> {
        return Ok(0);
    }
}

pub struct Stdout;

impl File for Stdout {
    fn readable(&self) -> bool {
        false
    }
    fn writable(&self) -> bool {
        true
    }
    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }
    fn read(&self, len: usize, _user_buf: &mut [u8]) -> FileRet {
        panic!("Cannot write to stdout!");
    }
    #[cfg(feature = "uart")]
    fn write<'a>(&'a self, len: usize, user_buf: &'a [u8]) -> FileRet {
        Box::pin(async move {
            UART_DEVICE.get().unwrap().write(user_buf);
            // println!("stdout write \n");
            Ok(user_buf.len() as isize)
        })
    }
    #[cfg(not(feature = "uart"))]
    fn write<'a>(&'a self, len: usize, user_buf: &'a [u8]) -> FileRet {
        Box::pin(async move {
            print!("{}", core::str::from_utf8(user_buf).unwrap());
            Ok(user_buf.len() as isize)
        })
    }

    fn name(&self) -> String {
        "Stdout".into()
    }

    fn set_cloexec(&self) {}

    fn flags(&self) -> nix::OpenFlags {
        nix::OpenFlags::O_WRONLY
    }

    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        todo!()
    }
}
