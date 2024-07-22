use alloc::{boxed::Box, string::String, sync::Arc};

use kpath::AbsolutePath;
use log::debug;
use nix::{CreateMode, InodeTime, Kstat, OpenFlags};
use rand_core::RngCore;
use utils::errno::Errno;
use vfs::{
    file::SeekFrom,
    inode::{Inode, INODE_CACHE},
    File, FileRet,
};

use crate::devices::Random::RNG;

pub struct UrandomInode {}

impl Inode for UrandomInode {
    fn open(self: Arc<Self>, _flags: OpenFlags, _mode: CreateMode) -> Result<Arc<dyn File>, Errno> {
        Ok(Arc::new(UrandomFile {}))
    }

    fn name(&self) -> String {
        "Urandom".into()
    }

    fn path(&self) -> AbsolutePath {
        AbsolutePath::from_str("/dev/urandom")
    }

    #[inline]
    fn available(&self) -> bool {
        true
    }
}

pub struct UrandomFile {}

// #[async_trait]
impl File for UrandomFile {
    fn inode(&self) -> Result<Arc<dyn Inode>, Errno> {
        Ok(self.file_meta().unwrap().inode.clone())
    }

    fn is_dir(&self) -> bool {
        false
    }

    fn do_read<'a>(
        &'a self,
        offset: usize,
        len: usize,
        buf: &'a mut [u8],
        update_offset: bool,
    ) -> FileRet {
        panic!("do_read");
    }

    fn do_write<'a>(
        &'a self,
        offset: usize,
        len: usize,
        buf: &'a [u8],
        update_offset: bool,
    ) -> FileRet {
        panic!("do_write");
    }

    fn readable(&self) -> bool {
        true
    }
    fn writable(&self) -> bool {
        false
    }
    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }
    /// 从文件中读取数据放到缓冲区中, 最多将缓冲区填满, 并返回实际读取的字节数

    /// read 指的是从文件中读取数据放到缓冲区中，最多将缓冲区填满，
    /// 并返回实际读取的字节数
    fn read<'a>(&'a self, len: usize, buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            unsafe {
                RNG.fill_bytes(buf);
            }
            Ok(buf.len() as isize)
        })
    }
    /// 将缓冲区中的数据写入文件，最多将缓冲区中的数据全部写入，
    /// 并返回直接写入的字节数
    fn write<'a>(&'a self, len: usize, buf: &'a [u8]) -> FileRet {
        panic!("do_write");
    }
    // fn write_kernel_space(&self, data: Vec<u8>) -> usize;
    fn lseek(&self, origin: SeekFrom) -> Result<usize, Errno> {
        Ok(0)
    }

    /// 将缓冲区中的数据写入文件, 最多将缓冲区中的数据全部写入,
    /// 并返回直接写入的字节数

    fn pread<'a>(&'a self, offset: usize, len: usize, buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            unsafe {
                RNG.fill_bytes(buf);
            }
            Ok(buf.len() as isize)
        })
    }

    fn pwrite<'a>(&'a self, offset: usize, len: usize, buf: &'a [u8]) -> FileRet {
        panic!("do_write");
    }

    fn name(&self) -> String {
        "urandom".into()
    }

    fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        panic!("{} not implement rename", self.name());
    }

    fn fstat(&self, _kstat: &mut Kstat) {
        panic!("{} not implement fstat", self.name());
    }
    fn set_time(&self, time_info: InodeTime) -> Result<(), Errno> {
        // self.file_meta().unwrap().inode.set_time_info(time_info)
        panic!("{} not implement set_time", self.name());
    }
    fn time(&self) -> InodeTime {
        panic!("{} not implement get_dirent", self.name());
    }
    fn set_flags(&self, flags: OpenFlags) -> Result<(), Errno> {
        panic!("{} not implement get_dirent", self.name());
    }
    fn set_cloexec(&self) {
        panic!("{} not implement set_cloexec", self.name());
    }
    fn file_size(&self) -> usize {
        panic!("{} not implement set_cloexec", self.name());
    }
    fn r_ready(&self) -> bool {
        true
    }
    fn w_ready(&self) -> bool {
        false
    }
    fn path(&self) -> AbsolutePath {
        AbsolutePath::from_str("/dev/urandom")
    }
    fn truncate(&self, _new_length: usize) {
        unimplemented!("not implemente yet");
    }
    fn fid(&self) -> u64 {
        panic!("{} not implement set_cloexec", self.name());
    }

    fn file_meta(&self) -> Result<Arc<vfs::file::FileMeta>, Errno> {
        panic!("file_meta");
    }
}
