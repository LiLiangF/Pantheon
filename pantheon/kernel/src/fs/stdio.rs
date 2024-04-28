use alloc::{boxed::Box, vec::Vec};

use file::file::{File, FileRet};
use klog::sbi::console_getchar;

pub struct Stdin;

impl File for Stdin {
    fn readable(&self) -> bool {
        true
    }
    fn writable(&self) -> bool {
        false
    }
    fn available(&self) -> bool {
        true
    }

    fn read<'a>(&'a self, user_buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            // let _sum_guard = SumGuard::new();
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

    fn write(&self, _user_buf: &[u8]) -> FileRet {
        panic!("Cannot write to stdin!");
    }

    fn name(&self) -> &str {
        "Stdin"
    }

    fn offset(&self) -> usize {
        0
    }

    fn set_offset(&self, _offset: usize) {}

    fn write_kernel_space(&self, data: Vec<u8>) -> usize {
        panic!("Cannot write to stdin!");
    }

    fn file_size(&self) -> usize {
        usize::MAX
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
    fn available(&self) -> bool {
        true
    }
    fn read(&self, _user_buf: &mut [u8]) -> FileRet {
        panic!("Cannot write to stdout!");
    }
    fn write<'a>(&'a self, user_buf: &'a [u8]) -> FileRet {
        Box::pin(async move {
            // let _sum_guard = SumGuard::new();
            print!("{}", core::str::from_utf8(user_buf).unwrap());
            user_buf.len() as isize
        })
    }

    fn name(&self) -> &str {
        "Stdout"
    }

    fn write_kernel_space(&self, data: Vec<u8>) -> usize {
        let buffer = data.as_slice();
        print!("{}", core::str::from_utf8(buffer).unwrap());

        data.len()
    }

    fn set_offset(&self, _offset: usize) {}
}
