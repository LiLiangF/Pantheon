use alloc::{
    boxed::Box,
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};
use core::{
    fmt::{self, Debug, Formatter},
    sync::atomic::{AtomicUsize, Ordering},
    task::Waker,
};

use kernel_sync::SpinMutex;
use klog::println;
use kpath::AbsolutePath;
use log::{debug, info, trace};
use nix::{Dirent, InodeTime, Kstat, OpenFlags};
use riscv::register::sepc;
use spin::{Mutex, MutexGuard};
use utils::errno::{Errno, GeneralRes};

use super::inode::Inode;
use crate::{inode::FileType, FileRet};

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
    pub flags: SpinMutex<OpenFlags>,
    pub inode: Arc<dyn Inode>,
}
impl FileMeta {
    pub fn new(flags: OpenFlags, inode: Arc<dyn Inode>) -> Self {
        let available = true;
        Self {
            offset: AtomicUsize::new(0),
            flags: SpinMutex::new(flags),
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

    fn is_dir(&self) -> bool {
        self.inode().unwrap().inode_meta().unwrap().file_type == FileType::Dir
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
            let len = self
                .file_meta()
                .unwrap()
                .inode
                .clone()
                .read_at(offset, len, buf)
                .await?;

            if update_offset {
                self.file_meta().unwrap().offset.fetch_add(
                    len.try_into().unwrap(),
                    core::sync::atomic::Ordering::SeqCst,
                );
            }

            Ok(len as isize)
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
            // assert_eq!(self.writable(), true);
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
                .await?;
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
            Ok(len as isize)
        })
    }

    fn readable(&self) -> bool {
        if self.flags().contains(OpenFlags::O_RDONLY) || self.flags().contains(OpenFlags::O_RDWR) {
            true
        } else {
            false
        }
    }
    fn writable(&self) -> bool {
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
        // if self.name() == "pipe".to_string() {
        //     return Ok(0);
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
        // delete by lee iozone error
        // if pos < 0 {
        //     panic!("lseek");
        // }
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

    fn pwrite<'a>(&'a self, offset: usize, len: usize, buf: &'a [u8]) -> FileRet {
        self.do_write(offset, len, buf, false)
    }

    fn name(&self) -> String;

    fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        panic!("{} not implement rename", self.name());
    }

    fn fstat(&self, _kstat: &mut Kstat) {
        // panic!("{} not implement fstat", self.name());
    }
    fn set_time(&self, time_info: InodeTime) -> Result<(), Errno> {
        // self.file_meta().unwrap().inode.set_time_info(time_info)
        panic!("{} not implement set_time", self.name());
    }
    fn time(&self) -> InodeTime {
        self.file_meta().unwrap().inode.time_info()
    }

    fn dirent(&self) -> Option<Vec<Dirent>> {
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
    fn pollin(&self, waker: Option<Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        info!("[File::pollin] enter default");
        // todo!()
        Ok(true)
    }
    fn pollout(&self, _waker: Option<Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        info!("[File::pollout] enter default");
        // todo!()
        Ok(true)
    }
}
impl dyn File {}
impl Debug for dyn File + Send + Sync {
    fn fmt(&self, f: &mut Formatter<'_>) -> fmt::Result {
        write!(f, "name:{}", self.name())
    }
}
