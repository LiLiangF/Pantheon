use alloc::{boxed::Box, string::String, sync::Arc, vec::Vec};

use klog::sbi::console_getchar;
use utlis::{errno::Errno, user_buffer::UserBuffer};
use vfs::{file::FileMeta, File, FileRet};

pub struct Stdin;

impl File for Stdin {
    fn readable(&self) -> bool {
        true
    }
    fn writeable(&self) -> bool {
        false
    }
    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }

    fn read<'a>(&'a self, len: usize, user_buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            assert_eq!(user_buf.len(), 1);
            // busy loop
            let mut c = console_getchar() as i8;
            loop {
                if c != -1 {
                    break;
                }
                c = console_getchar() as i8;
            }
            user_buf[0] = c as u8;
            1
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
}

pub struct Stdout;

impl File for Stdout {
    fn readable(&self) -> bool {
        false
    }
    fn writeable(&self) -> bool {
        true
    }
    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }
    fn read(&self, len: usize, _user_buf: &mut [u8]) -> FileRet {
        panic!("Cannot write to stdout!");
    }
    fn write<'a>(&'a self, len: usize, user_buf: &'a [u8]) -> FileRet {
        Box::pin(async move {
            print!("{}", core::str::from_utf8(user_buf).unwrap());
            user_buf.len() as isize
        })
    }

    fn name(&self) -> String {
        "Stdout".into()
    }

    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        todo!()
    }
}
