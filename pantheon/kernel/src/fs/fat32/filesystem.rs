use alloc::sync::Arc;

use fat32::{root, FATFileSystem};
use kpath::AbsolutePath;
use ksync::mutex::Mutex;
use spin::{Lazy, RwLock};
use utlis::errno::Errno;
use vfs::{
    filesystem::{FSInfo, FileSystem},
    inode::{FileData, FileType, Inode},
    superblock::{Magic, SuperBlock},
};

use super::FAT32Inode;
use crate::fs::blk::{self, BLOCKDEVICE};

const FAT_MAX_NAMELEN: u64 = 255;

/// FAT32文件系统的最大的文件大小
pub const MAX_FILE_SIZE: u64 = 0xffff_ffff;

pub static FAT32_FS: Lazy<Arc<FAT32FileSystem>> = Lazy::new(|| FAT32FileSystem::new().unwrap());

pub struct FAT32FileSystem {
    /// 当前文件系统所在的分区
    pub fat32_fs: Arc<RwLock<FATFileSystem>>,
    /// 文件系统信息结构体
    pub fs_info: Arc<Mutex<FSInfo>>,
    /// 文件系统的根inode
    pub root_inode: Arc<FAT32Inode>,
}

impl FAT32FileSystem {
    pub fn new() -> Result<Arc<FAT32FileSystem>, Errno> {
        let fat32_fs = FATFileSystem::open(BLOCKDEVICE.clone());
        let root_file = Arc::new(root(fat32_fs.clone()));
        let root_inode = FAT32Inode::new(
            None,
            AbsolutePath::from_str(""),
            FileType::Dir,
            FileData::FAT32File(root_file),
        );
        let fs_info = Arc::new(Mutex::new(FSInfo {
            blk_dev_id: None,
            max_name_len: FAT_MAX_NAMELEN as usize,
        }));
        Ok(Arc::new(FAT32FileSystem {
            fat32_fs,
            fs_info,
            root_inode,
        }))
    }
}
impl FileSystem for FAT32FileSystem {
    fn root_inode(&self) -> Arc<dyn Inode> {
        return self.root_inode.clone();
    }

    fn info(&self) -> FSInfo {
        todo!()
    }

    fn name(&self) -> &str {
        "FAT32"
    }

    fn super_block(&self) -> SuperBlock {
        SuperBlock::new(
            Magic::FAT_MAGIC,
            self.fat32_fs.as_ref().read().sector_size() as u64,
            FAT_MAX_NAMELEN,
        )
    }
}
