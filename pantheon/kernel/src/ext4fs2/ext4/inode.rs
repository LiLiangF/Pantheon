use alloc::{boxed::Box, string::String, sync::Arc, vec::Vec};
use core::{intrinsics::mir::Return, panic};

use config::PAGE_SIZE;
use kpath::AbsolutePath;
use log::info;
use lwext4_rs::{File as EXT4FILE, MetaDataExt};
use nix::{CreateMode, OpenFlags};
use spin::{Lazy, Mutex, MutexGuard};
use utils::errno::Errno;
use vfs::{
    file::FileMeta,
    inode::{EXTFile, FileData, FileType, Inode, InodeCache, InodeMeta, INODE_CACHE},
    File, FileRet,
};

use super::filesystem::EXT4_FS;
use crate::{ext4fs::page_cache::PageCache, return_errno};

pub struct Ext4Inode {
    inode_meta: Arc<InodeMeta>,
    page_cache: Mutex<Option<Arc<PageCache>>>,
}
impl Ext4Inode {
    #[inline]
    fn page_cache(&self) -> MutexGuard<'_, Option<Arc<PageCache>>> {
        self.page_cache.lock()
    }
    fn create_page_cache_if_needed(self: &Arc<Self>) {
        let mut page_cache = self.page_cache();
        if page_cache.is_none() {
            let file_data_arc = self.inode_meta().unwrap().file_data.lock().clone();
            let file_data_ref = Arc::as_ref(&file_data_arc); // 从Arc获取引用

            let file: Option<&Arc<dyn any>> = match file_data_ref {
                FileData::EXT4DIR(vfile) => Some(vfile),
                FileData::EXT4FILE(vfile) => Some(vfile),
                _ => {
                    None
                    // 处理其他情况
                }
            };
            *page_cache = Some(Arc::new(PageCache::new(file.unwrap().clone())));
        }
    }
    pub fn file_data(&self) -> Arc<EXTFile> {
        let vfile = match self.inode_meta().unwrap().file_data.lock().clone().as_ref() {
            FileData::EXT4FILE(vfile) => Some(vfile.clone()),
            FileData::EXT4DIR(vfile) => Some(vfile.clone()),
            _ => None,
        }
        .unwrap();
        vfile.clone()
    }
    pub fn new(
        parent: Option<Arc<dyn Inode>>,
        path: AbsolutePath,
        file_type: FileType,
        file_data: FileData,
    ) -> Arc<Self> {
        let inode_meta = InodeMeta::new(parent, path, file_type, file_data);
        let inode = EXT4Inode {
            inode_meta: inode_meta.into(),
            page_cache: Mutex::new(None),
        };
        let inode = Arc::new(inode);
        inode.create_page_cache_if_needed();
        INODE_CACHE.insert(inode.path(), inode.clone());
        inode.clone()
    }
}
impl Inode for Ext4Inode {
    fn inode_meta(&self) -> Result<Arc<InodeMeta>, Errno> {
        Ok(self.inode_meta.clone())
    }

    /// Call this function through the parent inode.
    /// name: file name(not absolute path).
    /// Only need to create a new inode.

    /// operation
    fn open(self: Arc<Self>, flags: OpenFlags, _mode: CreateMode) -> Result<Arc<dyn File>, Errno> {
        let file = match self
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone()
            .as_ref()
        {
            FileData::EXT4FILE(vfile) => vfile.clone(),
            FileData::EXT4DIR(vfile) => vfile.clone(),
            _ => return_errno!(Errno::ENOENT),
        };

        if flags.contains(OpenFlags::O_TRUNC) {
            file.clear();
        }
        let meta = file.metadata()?;
        let file_size = meta.size();
        let file_meta = FileMeta::new(file_size, flags, self.clone());
        let res = Arc::new(Ext4File::new(file_meta));
        Ok(res.clone())
    }

    fn read_at(self: Arc<Self>, offset: usize, len: usize, buf: &mut [u8]) -> FileRet {
        Box::pin(async move {
            if buf.len() < len {
                panic!("read at");
            }
            if self.file_size() == 0 {
                return 0;
            }
            if offset >= self.file_size() {
                return 0;
            }

            let page_cache = self.page_cache().as_ref().cloned().unwrap();
            let mut offset = offset;
            let mut buf_offset = 0;
            let buf_end = len;

            while buf_offset < buf_end {
                let page = page_cache.get_page(offset, None).expect("get page error");
                let page_offset = offset % PAGE_SIZE;
                let mut buf_offset_end = buf_offset + (PAGE_SIZE - page_offset);
                if buf_offset_end > buf_end {
                    buf_offset_end = buf_end;
                }
                let read_size = page
                    .read(page_offset, &mut buf[buf_offset..buf_offset_end])
                    .expect("read page error");
                offset += read_size;
                buf_offset += read_size;
            }

            buf.len() as isize
        })
    }
    fn write_at(self: Arc<Self>, offset: usize, len: usize, buf: &[u8]) -> FileRet {
        Box::pin(async move {
            if buf.len() < len {
                panic!("write at");
            }
            let mut total_write_size = 0usize;
            let page_cache = self.page_cache().as_ref().cloned().unwrap();
            let mut slice_offset = 0;
            let mut offset = offset;
            let slice_end = buf.len();
            while slice_offset < slice_end {
                let page = page_cache.get_page(offset, None).expect("get page error");
                let page_offset = offset % PAGE_SIZE;
                let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
                if slice_offset_end > slice_end {
                    slice_offset_end = slice_end;
                }
                let write_size = page
                    .write(page_offset, &buf[slice_offset..slice_offset_end])
                    .expect("read page error");
                offset += write_size;
                slice_offset += write_size;
                total_write_size += write_size;
            }
            // if total_write_size > 0 && self.file_size() < offset {
            //     self.set_file_size(offset);
            // }
            total_write_size as isize
        })
    }
    fn read_from<'a>(self: Arc<Self>, _offset: usize, buf: &'a mut [u8]) -> FileRet {
        let ino = match self
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone()
            .as_ref()
        {
            FileData::EXT4File(ino) => ino,
            _ => return 1 as isize,
        };
        let read_len = EXT4_FS.ext4_fs.read().read_at(ino, offset, read_buf)?;
        read_len
    }
}
