mod feature_no_page_cache {
    pub use alloc::collections::BTreeMap;

    pub use spin::RwLock;
}

use alloc::{
    boxed::Box,
    string::String,
    sync::{Arc, Weak},
    vec::Vec,
};
use core::{clone, panic};

use fat32::{print, println, FATFile};
use feature_no_page_cache::*;
use kpath::AbsolutePath;
use lwext4_rust::{bindings::O_RDONLY, Ext4File};
use nix::{CreateMode, InodeTime, OpenFlags};
use spin::{mutex::Mutex, Lazy, MutexGuard};
use utils::errno::Errno;

pub const INODE_CACHE_LIMIT: usize = 1000000;
/// InodeCache is used to cache the Inode of the file. Mainly used for the Open
/// syscall.
pub struct InodeCache(pub RwLock<BTreeMap<AbsolutePath, Arc<dyn Inode>>>);

// pub struct InodeCacheRemoveList(pub Mutex<Vec<AbsolutePath>>);

// pub static INODECACHEREMOVELIST: Mutex<Vec<AbsolutePath>> =
// Mutex::new(Vec::new());

pub static INODE_CACHE: InodeCache = InodeCache(RwLock::new(BTreeMap::new()));

#[allow(unused)]
impl InodeCache {
    pub fn get(&self, path: &AbsolutePath) -> Option<Arc<dyn Inode>> {
        self.0.read().get(path).cloned()
    }
    pub fn insert(&self, path: AbsolutePath, inode: Arc<dyn Inode>) {
        self.0.write().insert(path, inode);
        if self.0.read().len() > INODE_CACHE_LIMIT {
            self.shrink();
        }
    }
    pub fn remove(&self, path: &AbsolutePath) {
        self.0.write().remove(path);
    }
    pub fn size(&self) -> usize {
        self.0.read().len()
    }
    pub fn release(&self) {
        self.0.write().clear();
    }
    pub fn shrink(&self) {
        // remove the item whose Inode strong reference count is 1
        let mut map = self.0.write();
        let mut remove_list = Vec::new();
        for (path, inode) in map.iter() {
            if Arc::strong_count(inode) == 1 {
                remove_list.push(path.clone());
            }
        }
        for path in remove_list {
            map.remove(&path);
        }
    }
}

#[derive(Clone)]
pub enum FileData {
    FAT32File(Arc<FATFile>),
    EXT4File(Arc<Mutex<Ext4File>>),
    Unused,
}
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum FileType {
    /// 文件
    File,
    /// 文件夹
    Dir,
    /// 块设备
    BlockDevice,
    /// 字符设备
    CharDevice,
    /// 帧缓冲设备
    FramebufferDevice,
    /// kvm设备
    KvmDevice,
    /// 管道文件
    Pipe,
    /// 符号链接
    SymLink,
    /// 套接字
    Socket,
}

// You can see the introduction at the beginning of this file.
pub struct InodeMeta {
    pub name: String,
    pub available: Mutex<bool>,
    pub path: AbsolutePath, /* It contains the file name, so the name field is not needed
                             * actually. */
    pub time_info: Mutex<InodeTime>,
    pub fid: u64,
    pub file_size: Mutex<usize>,
    pub file_type: FileType,
    pub file_data: Mutex<Arc<FileData>>,
    pub parent: Option<Weak<dyn Inode>>,
    pub children: BTreeMap<String, Arc<dyn Inode>>,
}

impl InodeMeta {
    pub fn new(
        parent: Option<Arc<dyn Inode>>,
        path: AbsolutePath,
        file_type: FileType,
        file_data: FileData,
    ) -> Self {
        let available = true;
        let mut file_dd = match file_data.clone() {
            FileData::EXT4File(file) => Some(file.clone()),
            _ => None,
        };
        let parent = match parent {
            Some(parent) => Some(Arc::downgrade(&parent)),
            None => None,
        };
        match file_dd {
            None => {
                return Self {
                    name: path.name(),
                    available: Mutex::new(available),
                    path,
                    time_info: Mutex::new(InodeTime::empty()),
                    fid: ino_alloc(),
                    file_size: Mutex::new(0 as usize),
                    file_type,
                    file_data: Mutex::new(Arc::new(file_data)),
                    parent,
                    children: BTreeMap::new(),
                }
            }
            _ => {
                let file_d = file_dd.unwrap();
                file_d.lock().file_open(path.to_string().as_str(), O_RDONLY);

                let file_size = file_d.lock().file_size();
                file_d.lock().file_close();
                return Self {
                    name: path.name(),
                    available: Mutex::new(available),
                    path,
                    time_info: Mutex::new(InodeTime::empty()),
                    fid: ino_alloc(),
                    file_size: Mutex::new(file_size as usize),
                    file_type,
                    file_data: Mutex::new(Arc::new(file_data)),
                    parent,
                    children: BTreeMap::new(),
                };
            }
        }
    }
}

pub trait Inode: Any + Sync + Send {
    /// data
    #[inline]
    fn inode_meta(&self) -> Result<Arc<InodeMeta>, Errno> {
        panic!("inode_meta");
    }
    // fn load_children(self: Arc<Self>){

    // }
    // fn find(self: Arc<Self>, name: &str) -> Result<Arc<dyn Inode>, Errno> {
    //     if let inode = self.inode_meta()?.children.get_mut(name) {
    //         Ok(inode.unwrap().clone())
    //     } else {
    //         self.load_children();
    //         if let inode = self.inode_meta()?.children.get_mut(name) {
    //             return Ok(inode.unwrap().clone());
    //         }
    //         Err(Errno::ENOENT)
    //     }
    // }

    fn create(self: Arc<Self>, name: &str, file_type: FileType) -> Result<Arc<dyn Inode>, Errno> {
        panic!("create");
    }

    // fn mkdir(self: Arc<Self>, name: &str) -> Result<Arc<dyn Inode>, Errno> {
    //     match self.find(name) {
    //         Ok(inode) => {
    //             if inode.inode_meta()?.file_type == FileType::Dir {
    //                 Ok(inode)
    //             } else {
    //                 panic!("mkdir");
    //             }
    //         }
    //         _ => self.create(name, FileType::Dir),
    //     }
    // }
    /// Call this function through the parent inode.
    /// name: file name(not absolute path).
    /// Only need to create a new inode.
    fn mknod(self: Arc<Self>, name: &str, file_type: FileType) -> Result<Arc<dyn Inode>, Errno> {
        panic!("mknod");
    }

    /// operation
    fn open(self: Arc<Self>, _flags: OpenFlags, _mode: CreateMode) -> Result<Arc<dyn File>, Errno> {
        panic!("open");
    }

    fn read_at<'a>(self: Arc<Self>, _offset: usize, len: usize, buf: &'a mut [u8]) -> FileRet {
        panic!("read_at");
    }

    fn write_at<'a>(self: Arc<Self>, _offset: usize, len: usize, buf: &'a [u8]) -> FileRet {
        panic!("write_at");
    }
    fn name(&self) -> String {
        self.inode_meta().unwrap().name.clone()
    }

    fn path(&self) -> AbsolutePath {
        self.inode_meta().unwrap().path.clone()
    }

    #[inline]
    fn available(&self) -> bool {
        true
    }
    #[inline]
    fn time_info(&self) -> InodeTime {
        *self.inode_meta().unwrap().time_info.lock()
    }
    fn set_time_info(&self, time_info: InodeTime) -> Result<(), Errno> {
        *self.inode_meta().unwrap().time_info.lock() = time_info;
        Ok(())
    }
    #[inline]
    fn fid(&self) -> u64 {
        self.inode_meta().unwrap().fid
    }

    fn file_size(&self) -> usize {
        *self.inode_meta().unwrap().file_size.lock()
    }
    fn set_file_size(&self, len: usize) -> Result<(), Errno> {
        *self.inode_meta().unwrap().file_size.lock() = len;
        Ok(())
    }
    fn write_back<'a>(self: Arc<Self>, _offset: usize, len: usize, buf: &'a [u8]) -> FileRet {
        panic!("write_back");
    }

    fn read_from<'a>(self: Arc<Self>, _offset: usize, buf: &'a mut [u8]) -> FileRet {
        panic!("read_from");
    }
    fn rename(&self, new_path: AbsolutePath) -> Result<(), Errno> {
        panic!("rename");
    }
}
impl dyn Inode {}

impl DowncastArc for dyn Inode {
    fn as_any_arc(self: Arc<Self>) -> Arc<dyn Any> {
        self
    }
}
use core::any::Any;
pub trait DowncastArc: Any + Send + Sync {
    /// 请在具体类型中实现这个函数，返回self
    fn as_any_arc(self: Arc<Self>) -> Arc<dyn Any>;

    /// @brief 将Arc<dyn xxx>转换为Arc<具体类型>
    ///
    /// 如果Arc<dyn xxx>是Arc<具体类型>，则返回Some(Arc<具体类型>)，否则返回None
    ///
    /// @param self Arc<dyn xxx>
    fn downcast_arc<T: Any + Send + Sync>(self: Arc<Self>) -> Option<Arc<T>> {
        let x: Arc<dyn Any> = self.as_any_arc();
        if x.is::<T>() {
            // into_raw不会改变引用计数
            let p = Arc::into_raw(x);
            let new = unsafe { Arc::from_raw(p as *const T) };
            return Some(new);
        }
        return None;
    }
}

#[cfg(feature = "inode-drop")]
use fat32::BLOCK_SIZE;

use super::File;
use crate::FileRet;

//#[cfg(feature = "inode-drop")]
// impl Drop for Inode {
//     // Actually, all the tests create files in memory, read and write files,
//     // and do not need to be written back to the file system.
//     fn drop(&mut self) {
//         let mut page_set: Vec<Arc<FilePage>> = Vec::new();
//         let pages = &self.page_cache.lock().as_ref().cloned().unwrap().pages;
//         for (_, page) in pages.lock().iter() {
//             page_set.push(page.clone());
//         }
//         for page in page_set {
//             let file_info = page.file_info.as_ref().unwrap().lock();
//             for idx in 0..PAGE_SIZE / BLOCK_SIZE {
//                 match file_info.data_states[idx] {
//                     DataState::Dirty => {
//                         let page_offset = idx * BLOCK_SIZE;
//                         let file_offset = file_info.file_offset +
// page_offset;                         let data =
// page.data_frame.ppn.as_bytes_array()
// [page_offset..page_offset + BLOCK_SIZE]
// .to_vec();                         self.file.lock().write_at(file_offset,
// &data);                     }
//                     _ => {}
//                 }
//             }
//         }
//     }
// }

static INO_ALLOCATOR: Mutex<Allocator> = Mutex::new(Allocator::new());

struct Allocator {
    current: u64,
}

impl Allocator {
    pub const fn new() -> Self {
        Allocator { current: 0 }
    }
    fn fetch_add(&mut self) -> u64 {
        let id = self.current;
        self.current += 1;
        id
    }
    pub fn alloc(&mut self) -> u64 {
        self.fetch_add()
    }
}

pub fn ino_alloc() -> u64 {
    INO_ALLOCATOR.lock().alloc()
}
