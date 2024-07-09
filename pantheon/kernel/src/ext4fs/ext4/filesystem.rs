use alloc::sync::Arc;

use kpath::AbsolutePath;
use ksync::mutex::Mutex;
pub use lwext4_rs::FsType as ExtFsType;
use lwext4_rs::{
    BlockDevice, BlockDeviceConfig, File, FsType, MountHandle, ReadDir, RegisterHandle,
};
use spin::{Lazy, RwLock};
use utils::errno::Errno;
use vfs::{
    filesystem::{FSInfo, FileSystem},
    inode::{FileData, FileType, Inode},
    superblock::{Magic, SuperBlock},
};

use super::{blk::ExtDevice, inode::Ext4Inode};
use crate::ext4fs::ext4::blk::{ExtDevice, BLOCKDEVICE};

type EXT4FILESYSTEM = lwext4_rs::FileSystem<ExtDevice>;

const EXT_MAX_NAMELEN: u64 = 255;

/// FAT32文件系统的最大的文件大小
pub const MAX_FILE_SIZE: u64 = 0xffff_ffff;

pub static EXT4_FS: Lazy<Arc<Ext4FileSystem>> = Lazy::new(|| Ext4FileSystem::new('/').unwrap());

pub struct Ext4FileSystem {
    /// 当前文件系统所在的分区
    pub ext4_fs: Arc<RwLock<EXT4FILESYSTEM>>,
    /// 文件系统信息结构体
    pub fs_info: Arc<Mutex<FSInfo>>,
    /// 文件系统的根inode
    pub root_inode: Arc<Ext4Inode>,
}

impl Ext4FileSystem {
    pub fn new(abs_mnt: &str) -> Result<Arc<Ext4FileSystem>, Errno> {
        let blk = BlockDevice::new(BLOCKDEVICE.clone());
        let register_handler = RegisterHandle::register(blk, "ext4fs".to_string())?;
        info!("register ext fs");
        let mount_handler = MountHandle::mount(register_handler, ab_mnt.to_string(), true, false)?;
        let ext4_fs = EXT4FILESYSTEM::new(mount_handler)?;
        println!("create ext fs");
        let roo_dir = Arc::new(ext4_fs.readdir(abs_mnt)?);

        let root_inode = Ext4Inode::new(
            None,
            AbsolutePath::from_str(abs_mnt),
            FileType::Dir,
            FileData::EXT4Dir(root_dir),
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
