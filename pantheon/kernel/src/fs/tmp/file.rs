mod feature_no_page_cache {}
use alloc::{
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};
use core::{borrow::BorrowMut, str};

use kpath::AbsolutePath;
use log::info;
use lwext4_rust::{
    bindings::{O_CREAT, O_RDONLY, O_RDWR, O_TRUNC, O_WRONLY, SEEK_SET},
    Ext4File, InodeTypes,
};
use nix::{Dirent, InodeTime, Kstat, S_IFCHR, S_IFDIR, S_IFREG};
use spin::{mutex::Mutex, MutexGuard};
use utils::errno::Errno;
use vfs::{
    file::{FileMeta, SeekFrom},
    inode::{FileData, FileType, Inode, InodeCache, InodeMeta, INODE_CACHE},
    File,
};

use crate::{
    fs::{ext4::inode::*, urandom::UrandomFile, CreateMode, OpenFlags},
    return_errno,
};
unsafe impl Send for TmpFile {}
unsafe impl Sync for TmpFile {}

/// Kernel File
pub struct TmpFile {
    pub file_meta: Arc<FileMeta>,
}

impl TmpFile {
    pub fn new(file_meta: FileMeta) -> Self {
        Self {
            file_meta: Arc::new(file_meta),
        }
    }

    pub fn is_dir(&self) -> bool {
        let mut is_dir = false;
        if self.inode().unwrap().inode_meta().unwrap().file_type == FileType::Dir {
            is_dir = true;
        }
        is_dir
    }
}

// lazy_static! {
//     pub static ref ROOT_INODE: Arc<VirtFile> = {
//         let fs = FileSystem::open(BLOCK_DEVICE.clone());
//         Arc::new(root(fs.clone()))
//     };
// }

// pub static ROOT_INODE: Lazy<Arc<VirtFile>> = Lazy::new(|| {
//     let fs = FileSystem::open(BLOCK_DEVICE.clone());
//     Arc::new(root(fs.clone()))
// });

#[allow(unused_must_use)]
impl File for TmpFile {
    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        Ok(self.file_meta.clone())
    }

    fn delete(&self) -> Result<(), Errno> {
        let path = self.path();
        // println!("delete {:?}", path.clone());
        INODE_CACHE.remove(&path);
        Ok(())
    }

    fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        self.inode().unwrap().rename(new_path);
    }

    fn dirent(&self) -> Option<Vec<Dirent>> {
        // return size of Dirent as read size
        panic!("tmp");
    }
    fn fstat(&self, kstat: &mut Kstat) {
        let mut st_mode = 0;

        // let (_, st_blksize, st_blocks, is_dir, _time) = vfile.stat();
        let st_size = self.file_size();
        let st_blksize = 512;
        let st_blocks = st_size / 512;
        // println!("path {:?} name {:?}", self.path(), self.name());
        if self.is_dir() {
            st_mode = S_IFDIR;
        } else {
            st_mode = S_IFREG;
        }
        if self.name() == "null"
            || self.name() == "NULL"
            || self.name() == "zero"
            || self.name() == "ZERO"
        {
            st_mode = S_IFCHR;
        }
        if self.name() == "/" && self.path().to_string() == "/" {
            st_mode = S_IFDIR;
        }
        let time_info = self.file_meta.inode.time_info();

        let atime = time_info.access_time.sec;
        let mtime = time_info.modify_time.sec;
        let ctime = time_info.create_time.sec;
        let ino = self.fid();
        kstat.init(
            st_size as i64,
            st_blksize as i32,
            st_blocks as u64,
            ino,
            st_mode as u32,
            atime as i64,
            mtime as i64,
            ctime as i64,
        );
        info!("st_size {:?} st_blksize {:?}", st_size, st_blksize);
    }
    // ok
    fn name(&self) -> String {
        self.file_meta.inode.name()
    }

    fn set_cloexec(&self) {
        *self.file_meta.inode.inode_meta().unwrap().available.lock() = false;
    }

    fn truncate(&self, new_length: usize) {
        // panic!("tmp")
    }

    fn inode(&self) -> Result<Arc<dyn Inode>, Errno> {
        Ok(self.file_meta().unwrap().inode.clone())
    }

    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }

    fn set_time(&self, time_info: InodeTime) -> Result<(), Errno> {
        let time_lock = self.file_meta().unwrap().inode.time_info();
        let modify_time = time_lock.modify_time;
        self.file_meta().unwrap().inode.set_time_info(time_info);
        if time_info.modify_time.sec == 0 {
            self.file_meta()
                .unwrap()
                .inode
                .inode_meta()
                .unwrap()
                .time_info
                .lock()
                .set_modify_time(modify_time);
        };
        Ok(())
    }

    fn set_flags(&self, flags: OpenFlags) -> Result<(), Errno> {
        *self.file_meta().unwrap().flags.lock() = flags;
        Ok(())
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

    fn fid(&self) -> u64 {
        self.file_meta().unwrap().inode.fid()
    }
}
