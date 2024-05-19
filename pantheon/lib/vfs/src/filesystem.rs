use core::any::Any;

use alloc::sync::Arc;

use super::{inode::Inode, superblock::SuperBlock};

/// @brief 所有文件系统都应该实现的trait
pub trait FileSystem: Any + Sync + Send {
    /// @brief 获取当前文件系统的root inode的指针
    fn root_inode(&self) -> Arc<dyn Inode>;

    /// @brief 获取当前文件系统的信息
    fn info(&self) -> FSInfo;

    fn name(&self) -> &str;

    fn super_block(&self) -> SuperBlock;
}

#[derive(Debug)]
pub struct FSInfo {
    /// 文件系统所在的块设备的id
    pub blk_dev_id: Option<usize>,
    /// 文件名的最大长度
    pub max_name_len: usize,
}
