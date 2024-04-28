#[cfg(not(feature = "no-page-cache"))]
mod feature_no_page_cache {
    pub use alloc::collections::BTreeMap;

    pub use spin::RwLock;
}
use alloc::{
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};

use fat32::{root, Dir, FileSystem, VirtFile};
#[cfg(not(feature = "no-page-cache"))]
use feature_no_page_cache::*;
use kpath::AbsolutePath;
use nix::{CreateMode, InodeTime, OpenFlags};
use spin::{Lazy, Mutex};

#[cfg(not(feature = "no-page-cache"))]
pub const INODE_CACHE_LIMIT: usize = 1024;

/// InodeCache is used to cache the Inode of the file. Mainly used for the Open
/// syscall.
#[cfg(all(not(feature = "no-page-cache"), not(feature = "hash-inode-cache")))]
pub struct InodeCache(pub RwLock<BTreeMap<AbsolutePath, Arc<Inode>>>);
#[cfg(all(not(feature = "no-page-cache"), feature = "hash-inode-cache"))]
pub struct InodeCache(pub RwLock<hashbrown::HashMap<AbsolutePath, Arc<Inode>>>);
#[cfg(all(not(feature = "no-page-cache"), not(feature = "hash-inode-cache")))]
pub static INODE_CACHE: InodeCache = InodeCache(RwLock::new(BTreeMap::new()));
#[cfg(all(not(feature = "no-page-cache"), feature = "hash-inode-cache"))]
// lazy_static! {
//     pub static ref INODE_CACHE: InodeCache =
// InodeCache(RwLock::new(hashbrown::HashMap::new())); }

pub static INODE_CACHE: Lazy<InodeCache> =
    Lazy::new(|| InodeCache(RwLock::new(hashbrown::HashMap::new())));

#[cfg(not(feature = "no-page-cache"))]
#[allow(unused)]
impl InodeCache {
    pub fn get(&self, path: &AbsolutePath) -> Option<Arc<Inode>> {
        self.0.read().get(path).cloned()
    }
    pub fn insert(&self, path: AbsolutePath, inode: Arc<Inode>) {
        self.0.write().insert(path, inode);
        if self.0.read().len() > INODE_CACHE_LIMIT {
            self.shrink();
        }
    }
    pub fn remove(&self, path: &AbsolutePath) {
        self.0.write().remove(path);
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
// You can see the introduction at the beginning of this file.
pub struct InodeMeta {
    // read only feilds
    pub path: AbsolutePath, // It contains the file name, so the name field is not needed actually.
    // shared by some files (uaually happens when fork)
    pub time_info: Mutex<InodeTime>,
    pub fid: u64,
    pub page_cache: Mutex<Option<Arc<PageCache>>>,
    pub file: Mutex<Arc<VirtFile>>,
}
impl InodeMeta {
    pub fn new(path: AbsolutePath, file: Arc<VirtFile>) -> Self {
        let available = true;
        Self {
            path,
            time_info: Mutex::new(InodeTime::empty()),
            fid: ino_alloc(),
            page_cache: Mutex::new(None),
            file: Mutex::new(file.clone()),
        }
    }
}
pub static ROOT_INODE: Lazy<Arc<VirtFile>> = Lazy::new(|| {
    let fs = FileSystem::open(BLOCK_DEVICE.clone());
    Arc::new(root(fs.clone()))
});
pub struct Inode {
    pub inode_meta: Arc<InodeMeta>,
}
impl Inode {
    pub fn new(path: AbsolutePath, file: Arc<VirtFile>) -> Arc<Self> {
        let meta = Arc::new(InodeMeta::new(path.clone(), file.clone()));
        let inode = Self { inode_meta: meta };
        let inode = Arc::new(inode);
        INODE_CACHE.insert(path.clone(), inode.clone());
        inode
    }
    pub fn open(self: Arc<Self>, flags: OpenFlags, mode: CreateMode) -> Option<Arc<Fat32File>> {
        let file = self.inode_meta.file.lock();
        let (readable, writable) = flags.read_write();
        if flags.contains(OpenFlags::O_TRUNC) {
            file.clear();
        }
        let file_size = file.file_size();
        let name = file.name();
        let file_meta = FileMeta::new(
            String::from(name),
            readable,
            writable,
            file_size,
            flags,
            self.clone(),
        );
        let res = Arc::new(Fat32File::new(file_meta));
        drop(file);
        res.create_page_cache_if_needed();
        Some(res.clone())
    }
}
#[cfg(feature = "inode-drop")]
use fat32::BLOCK_SIZE;
use virtio::BLOCK_DEVICE;

use super::{fat32::Fat32File, page_cache::PageCache, FileMeta};
#[cfg(feature = "inode-drop")]
use crate::fs::DataState;
//#[cfg(feature = "inode-drop")]
// impl Drop for Inode {
//     // Actually, all the tests create files in memory, read and write files,
//     // and do not need to be written back to the file system.
//     fn drop(&mut self) {
//         let mut page_set: Vec<Arc<FilePage>> = Vec::new();
//         let pages = &self.page_cache.lock().as_ref().cloned().unwrap().pages;
//         for (_, page) in pages.read().iter() {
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
