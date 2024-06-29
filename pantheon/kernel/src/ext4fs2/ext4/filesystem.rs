use alloc::sync::Arc;

use ext4_defs::{Ext4DirSearchResult, ROOT_INODE};
use ext4_rs::*;
use kpath::AbsolutePath;
use ksync::mutex::Mutex;
use spin::{Lazy, RwLock};
use utlis::errno::Errno;
use vfs::{
    filesystem::{FSInfo, FileSystem},
    inode::{FileData, FileType, Inode},
    superblock::{Magic, SuperBlock},
};

use super::{blk::ExtDevice, inode::Ext4Inode};
use crate::ext4fs2::ext4::{self, blk::BLOCKDEVICE};

const EXT_MAX_NAMELEN: u64 = 255;

pub const MAX_FILE_SIZE: u64 = 0xffff_ffff;

pub static EXT4_FS: Lazy<Arc<Ext4FileSystem>> = Lazy::new(|| Ext4FileSystem::new().unwrap());

pub struct Ext4FileSystem {
    /// 当前文件系统所在的分区
    pub ext4_fs: Arc<RwLock<Ext4>>,
    /// 文件系统信息结构体
    pub fs_info: Arc<Mutex<FSInfo>>,
    /// 文件系统的根inode
    pub root_inode: Arc<Ext4Inode>,
}

impl Ext4FileSystem {
    pub fn new() -> Result<Arc<Ext4FileSystem>, Errno> {
        let ext4_fs = Ext4::open(BLOCKDEVICE);
        let root = ext4_fs.get_inode_ref(ROOT_INODE);

        let root_inode = Ext4Inode::new(
            None,
            AbsolutePath::from_str('/'),
            FileType::Dir,
            FileData::EXT4Inode(ROOT_INODE),
        );
        let fs_info = Arc::new(Mutex::new(FSInfo {
            blk_dev_id: None,
            max_name_len: EXT_MAX_NAMELEN as usize,
        }));
        Ok(Arc::new(EXT4FileSystem {
            ext4_fs,
            fs_info,
            root_inode,
        }))
    }
}

impl FileSystem for Ext4FileSystem {
    fn root_inode(&self) -> Arc<dyn Inode> {
        return self.root_inode.clone();
    }

    fn info(&self) -> FSInfo {
        todo!()
    }

    fn name(&self) -> &str {
        "EXT4"
    }

    fn super_block(&self) -> SuperBlock {
        SuperBlock::new(
            // 张锦轩要修改
            Magic::FAT_MAGIC,
            4096,
            EXT_MAX_NAMELEN,
        )
    }
}
