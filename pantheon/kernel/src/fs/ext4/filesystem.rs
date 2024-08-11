use alloc::{string::String, sync::Arc};
use core::borrow::BorrowMut;

use kpath::AbsolutePath;
use lwext4_rust::{bindings::O_RDONLY, Ext4BlockWrapper, Ext4File, InodeTypes};
use spin::{Lazy, Mutex, RwLock};
use utils::errno::Errno;
use vfs::{
    filesystem::{FSInfo, FileSystem},
    inode::{FileData, FileType, Inode},
    superblock::{Magic, SuperBlock},
};

use super::{
    blk::{self, Ext4Block},
    EXT4Inode,
};

const EXT_MAX_NAMELEN: u64 = 255;

pub const MAX_FILE_SIZE: u64 = 0xffff_ffff;

pub static EXT4_FS: Lazy<Arc<EXT4FileSystem>> = Lazy::new(|| EXT4FileSystem::new().unwrap());
unsafe impl Send for EXT4FileSystem {}
unsafe impl Sync for EXT4FileSystem {}

pub struct EXT4FileSystem {
    /// 当前文件系统所在的分区
    pub ext4_fs: Arc<RwLock<Ext4BlockWrapper<Ext4Block>>>,
    /// 文件系统信息结构体
    pub fs_info: Arc<Mutex<FSInfo>>,
    /// 文件系统的根inode
    pub root_inode: Arc<EXT4Inode>,
}

impl EXT4FileSystem {
    pub fn new() -> Result<Arc<EXT4FileSystem>, Errno> {
        let ext4_fs = Ext4BlockWrapper::<Ext4Block>::new(Ext4Block::new())
            .expect("failed to initialize EXT4 filesystem");

        let mut root_file = Arc::new(Mutex::new(Ext4File::new("/", InodeTypes::EXT4_DE_DIR)));
        let mut file = root_file.lock();
        let dir = file.lwext4_dir_entries();
        for mut name in dir.unwrap().0 {
            name.pop();
            let name = String::from_utf8(name).unwrap();
            println!("-- {:?} ", name);
        }
        let mut root_file = Arc::new(Mutex::new(Ext4File::new("/", InodeTypes::EXT4_DE_DIR)));
        let root_inode = EXT4Inode::new(
            None,
            AbsolutePath::from_str("/"),
            FileType::Dir,
            FileData::EXT4File(root_file),
        );
        let fs_info = Arc::new(Mutex::new(FSInfo {
            blk_dev_id: None,
            max_name_len: EXT_MAX_NAMELEN as usize,
        }));
        Ok(Arc::new(EXT4FileSystem {
            ext4_fs: Arc::new(RwLock::new(ext4_fs)),
            fs_info,
            root_inode,
        }))
    }
}
impl FileSystem for EXT4FileSystem {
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
        // 张锦轩要修改;
        SuperBlock::new(Magic::FAT_MAGIC, 4096, EXT_MAX_NAMELEN)
    }
}
