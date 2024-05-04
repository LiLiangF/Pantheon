use alloc::{boxed::Box, vec::Vec};
use core::{
    fmt::{self, Debug, Formatter},
    future::Future,
    pin::Pin,
};

use kpath::AbsolutePath;
use nix::{Dirent, InodeTime, Kstat, OpenFlags};
use spin::mutex::Mutex;
use utlis::user_buffer::UserBuffer;

pub type FileFuture<'a, T> = Pin<Box<dyn Future<Output = T> + Send + 'a>>;

pub type FileRet<'a> = FileFuture<'a, isize>;

pub trait File: Send + Sync {
    // 需要修改
    fn read_to_vec(&self, offset: usize, len: usize) -> Vec<u8> {
        panic!("{} not implement read_to_vec", self.name());
    }
    // 需要修改
    fn readable(&self) -> bool;
    fn writable(&self) -> bool;
    fn available(&self) -> bool;
    /// 从文件中读取数据放到缓冲区中, 最多将缓冲区填满, 并返回实际读取的字节数
    fn read_to_ubuf(&self, buf: UserBuffer) -> usize;
    /// read 指的是从文件中读取数据放到缓冲区中，最多将缓冲区填满，
    /// 并返回实际读取的字节数
    fn read<'a>(&'a self, buf: &'a mut [u8]) -> FileRet;
    /// 将缓冲区中的数据写入文件，最多将缓冲区中的数据全部写入，
    /// 并返回直接写入的字节数
    fn write<'a>(&'a self, buf: &'a [u8]) -> FileRet;
    fn write_kernel_space(&self, data: Vec<u8>) -> usize;
    fn add_offset(&self, _offset: usize) {
        panic!("{} not implement add_offset", self.name());
    }
    fn set_offset(&self, _offset: usize) {
        panic!("{} not implement set_offset", self.name());
    }
    /// 将缓冲区中的数据写入文件, 最多将缓冲区中的数据全部写入,
    /// 并返回直接写入的字节数
    fn write_from_ubuf(&self, buf: UserBuffer) -> usize;
    fn pread(&self, _buf: UserBuffer, _offset: usize) -> usize {
        panic!("{} not implement pread", self.name());
    }
    fn pwrite(&self, _buf: UserBuffer, _offset: usize) -> usize {
        panic!("{} not implement pwrite", self.name());
    }
    fn read_at_direct(&self, _offset: usize, _len: usize) -> Vec<u8> {
        panic!("{} not implement read_at_direct", self.name());
    }
    fn write_from_direct(&self, _offset: usize, _data: &Vec<u8>) -> usize {
        panic!("{} not implement write_from_direct", self.name());
    }
    fn kernel_read_with_offset(&self, _offset: usize, _len: usize) -> Vec<u8> {
        panic!("{} not implement read_to_kspace_with_offset", self.name());
    }
    fn kernel_write_with_offset(&self, _offset: usize, _data: &Vec<u8>) -> usize {
        panic!(
            "{} not implement write_from_kspace_with_offset",
            self.name()
        );
    }
    fn seek(&self, _pos: usize) {
        panic!("{} not implement seek", self.name());
    }
    fn name(&self) -> &str;
    fn fstat(&self, _kstat: &mut Kstat) {
        panic!("{} not implement fstat", self.name());
    }
    fn set_time(&self, _xtime_info: InodeTime) {
        panic!("{} not implement set_time", self.name());
    }
    fn time(&self) -> InodeTime {
        panic!("{} not implement get_time", self.name());
    }
    fn dirent(&self, _dirent: &mut Dirent) -> isize {
        panic!("{} not implement get_dirent", self.name());
    }
    fn offset(&self) -> usize {
        panic!("{} not implement get_offset", self.name());
    }
    fn set_flags(&self, _flag: OpenFlags) {
        panic!("{} not implement set_flags", self.name());
    }
    fn flags(&self) -> OpenFlags {
        panic!("{} not implement get_flags", self.name());
    }
    fn set_cloexec(&self) {
        panic!("{} not implement set_cloexec", self.name());
    }
    fn read_to_kspace(&self) -> Vec<u8> {
        panic!("{} not implement read_kernel_space", self.name());
    }
    fn write_from_kspace(&self, _data: &Vec<u8>) -> usize {
        panic!("{} not implement write_kernel_space", self.name());
    }
    fn file_size(&self) -> usize {
        panic!("{} not implement file_size", self.name());
    }
    fn r_ready(&self) -> bool {
        true
    }
    fn w_ready(&self) -> bool {
        true
    }
    fn path(&self) -> AbsolutePath {
        unimplemented!("not implemente yet");
    }
    fn truncate(&self, _new_length: usize) {
        unimplemented!("not implemente yet");
    }
    fn fid(&self) -> u64 {
        unimplemented!("not implemente yet");
    }
}
impl dyn File {}
impl Debug for dyn File + Send + Sync {
    fn fmt(&self, f: &mut Formatter<'_>) -> fmt::Result {
        write!(f, "name:{}", self.name())
    }
}
