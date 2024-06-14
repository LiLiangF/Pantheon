use alloc::{boxed::Box, string::String, sync::Arc, vec::Vec};
use core::{
    fmt::{self, Debug, Formatter},
    sync::atomic::{AtomicUsize, Ordering},
};

use fat32::info;
use klog::println;
use kpath::AbsolutePath;
use nix::{Dirent, InodeTime, Kstat, OpenFlags};
use spin::{Mutex, MutexGuard};
use utlis::{async_utlis::block_on, errno::Errno};

use super::inode::Inode;
use crate::FileRet;

#[derive(Debug)]
#[allow(dead_code)]
pub enum SeekFrom {
    SeekSet(i64),
    SeekCurrent(i64),
    SeekEnd(i64),
    Invalid,
}

pub struct FileMeta {
    pub offset: AtomicUsize,
    pub flags: Mutex<OpenFlags>,
    pub inode: Arc<dyn Inode>,
}
impl FileMeta {
    pub fn new(file_size: usize, flags: OpenFlags, inode: Arc<dyn Inode>) -> Self {
        let available = true;
        Self {
            offset: AtomicUsize::new(0),
            flags: Mutex::new(flags),
            inode: inode.clone(),
        }
    }
}

pub trait File: Send + Sync {
    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno>;
    fn flags(&self) -> OpenFlags {
        *self.file_meta().unwrap().flags.lock()
    }
    fn offset(&self) -> usize {
        self.file_meta().unwrap().offset.load(Ordering::SeqCst) as usize
    }
    fn delete(&self) -> Result<(), Errno> {
        panic!("delete");
    }
    fn inode(&self) -> Result<Arc<dyn Inode>, Errno> {
        Ok(self.file_meta().unwrap().inode.clone())
    }

    fn do_read<'a>(
        &'a self,
        offset: usize,
        len: usize,
        buf: &'a mut [u8],
        update_offset: bool,
    ) -> FileRet {
        Box::pin(async move {
            assert_eq!(self.readable(), true);
            // println!("do_read");
            let len = self
                .file_meta()
                .unwrap()
                .inode
                .clone()
                .read_at(offset, len, buf)
                .await;

            if update_offset {
                self.file_meta().unwrap().offset.fetch_add(
                    len.try_into().unwrap(),
                    core::sync::atomic::Ordering::SeqCst,
                );
            }

            len as isize
        })
    }

    fn do_write<'a>(
        &'a self,
        offset: usize,
        len: usize,
        buf: &'a [u8],
        update_offset: bool,
    ) -> FileRet {
        Box::pin(async move {
            assert_eq!(self.writeable(), true);
            // 如果文件指针已经超过了文件大小，则需要扩展文件大小
            let file_size = self.file_meta().unwrap().inode.file_size();
            if offset > file_size {
                self.file_meta()
                    .unwrap()
                    .inode
                    .set_file_size(offset)
                    .unwrap();
            }
            let len = self
                .file_meta()
                .unwrap()
                .inode
                .clone()
                .write_at(offset, len, buf)
                .await;
            if update_offset {
                self.file_meta().unwrap().offset.fetch_add(
                    len.try_into().unwrap(),
                    core::sync::atomic::Ordering::SeqCst,
                );
            }
            let file_size = self.file_size();
            if file_size < offset + len as usize {
                self.inode().unwrap().set_file_size(offset + len as usize);
            }
            len as isize
        })
    }

    // fn read_to_vec(&self, offset: usize, len: usize) -> Vec<u8> {
    //     panic!("{} not implement read_to_vec", self.name());
    // }

    fn readable(&self) -> bool {
        if self.flags().contains(OpenFlags::O_RDONLY) || self.flags().contains(OpenFlags::O_RDWR) {
            true
        } else {
            false
        }
    }
    fn writeable(&self) -> bool {
        if self.flags().contains(OpenFlags::O_WRONLY) || self.flags().contains(OpenFlags::O_RDWR) {
            true
        } else {
            false
        }
    }
    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }
    /// 从文件中读取数据放到缓冲区中, 最多将缓冲区填满, 并返回实际读取的字节数

    /// read 指的是从文件中读取数据放到缓冲区中，最多将缓冲区填满，
    /// 并返回实际读取的字节数
    fn read<'a>(&'a self, len: usize, buf: &'a mut [u8]) -> FileRet {
        self.do_read(
            self.file_meta()
                .unwrap()
                .offset
                .load(core::sync::atomic::Ordering::SeqCst),
            len,
            buf,
            true,
        )
    }

    /// 将缓冲区中的数据写入文件，最多将缓冲区中的数据全部写入，
    /// 并返回直接写入的字节数
    fn write<'a>(&'a self, len: usize, buf: &'a [u8]) -> FileRet {
        self.do_write(
            self.file_meta()
                .unwrap()
                .offset
                .load(core::sync::atomic::Ordering::SeqCst),
            len,
            buf,
            true,
        )
    }
    // fn write_kernel_space(&self, data: Vec<u8>) -> usize;
    fn lseek(&self, origin: SeekFrom) -> Result<usize, Errno> {
        //        let file_type = self.inode.metadata()?.file_type;
        // match file_type {
        //     FileType::Pipe  => {
        //         return Err(SystemError::ESPIPE);
        //     }
        //     _ => {}
        // }

        let pos: i64 = match origin {
            SeekFrom::SeekSet(offset) => offset,
            SeekFrom::SeekCurrent(offset) => {
                self.file_meta().unwrap().offset.load(Ordering::SeqCst) as i64 + offset
            }
            SeekFrom::SeekEnd(offset) => {
                let file_size = self.file_meta().unwrap().inode.file_size();
                file_size as i64 + offset
            }
            SeekFrom::Invalid => {
                panic!("lseek");
            }
        };
        // 根据linux man page, lseek允许超出文件末尾，并且不改变文件大小
        // 当pos超出文件末尾时，read返回0。直到开始写入数据时，才会改变文件大小
        if pos < 0 {
            panic!("lseek");
        }
        self.file_meta()?
            .offset
            .store(pos as usize, Ordering::SeqCst);
        return Ok(pos as usize);
    }

    /// 将缓冲区中的数据写入文件, 最多将缓冲区中的数据全部写入,
    /// 并返回直接写入的字节数

    fn pread<'a>(&'a self, offset: usize, len: usize, buf: &'a mut [u8]) -> FileRet {
        self.do_read(offset, len, buf, false)
    }

    fn pwrite<'a>(&'a self, offset: usize, len: usize, buf: &'a mut [u8]) -> FileRet {
        self.do_write(offset, len, buf, false)
    }
    fn read_at_direct(&self, _offset: usize, _len: usize) -> Vec<u8> {
        panic!("{} not implement read_at_direct", self.name());
    }
    fn write_from_direct(&self, _offset: usize, _data: &Vec<u8>) -> usize {
        panic!("{} not implement write_from_direct", self.name());
    }

    fn name(&self) -> String;

    fn fstat(&self, _kstat: &mut Kstat) {
        panic!("{} not implement fstat", self.name());
    }
    fn set_time(&self, time_info: InodeTime) -> Result<(), Errno> {
        self.file_meta().unwrap().inode.set_time_info(time_info)
    }
    fn time(&self) -> InodeTime {
        self.file_meta().unwrap().inode.time_info()
    }
    fn dirent(&self, _dirent: &mut Dirent) -> isize {
        panic!("{} not implement get_dirent", self.name());
    }

    fn set_flags(&self, flags: OpenFlags) -> Result<(), Errno> {
        *self.file_meta().unwrap().flags.lock() = flags;
        Ok(())
    }
    fn set_cloexec(&self) {
        panic!("{} not implement set_cloexec", self.name());
    }
    fn file_size(&self) -> usize {
        self.file_meta().unwrap().inode.file_size()
    }
    fn r_ready(&self) -> bool {
        true
    }
    fn w_ready(&self) -> bool {
        true
    }
    fn path(&self) -> AbsolutePath {
        self.file_meta().unwrap().inode.path()
    }
    fn truncate(&self, _new_length: usize) {
        unimplemented!("not implemente yet");
    }
    fn fid(&self) -> u64 {
        self.file_meta().unwrap().inode.fid()
    }
}
impl dyn File {}
impl Debug for dyn File + Send + Sync {
    fn fmt(&self, f: &mut Formatter<'_>) -> fmt::Result {
        write!(f, "name:{}", self.name())
    }
}
