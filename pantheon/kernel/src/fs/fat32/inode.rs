#[cfg(not(feature = "no-page-cache"))]
mod feature_no_page_cache {}
use alloc::{boxed::Box, string::String, sync::Arc, vec::Vec};
use core::{intrinsics::mir::Return, panic};

use config::PAGE_SIZE;
use fat32::{root, FATFile, FATFileSystem};
#[cfg(not(feature = "no-page-cache"))]
use kpath::AbsolutePath;
use log::info;
use spin::{Lazy, Mutex, MutexGuard};
use utlis::errno::Errno;
use vfs::{
    file::FileMeta,
    inode::{FileData, FileType, Inode, InodeCache, InodeMeta, INODE_CACHE},
    File, FileRet,
};

use crate::{
    fs::{fat32::file::Fat32File, page_cache::PageCache, CreateMode, OpenFlags},
    return_errno,
};

pub struct FAT32Inode {
    inode_meta: Arc<InodeMeta>,
    page_cache: Mutex<Option<Arc<PageCache>>>,
}
impl FAT32Inode {
    #[inline]
    fn page_cache(&self) -> MutexGuard<'_, Option<Arc<PageCache>>> {
        self.page_cache.lock()
    }
    fn create_page_cache_if_needed(self: &Arc<Self>) {
        let mut page_cache = self.page_cache();
        if page_cache.is_none() {
            let file_data_arc = self.inode_meta().unwrap().file_data.lock().clone();
            let file_data_ref = Arc::as_ref(&file_data_arc); // 从Arc获取引用

            *page_cache = Some(Arc::new(PageCache::new(self.clone())));
        }
    }
    pub fn file_data(&self) -> Arc<FATFile> {
        let vfile = match self.inode_meta().unwrap().file_data.lock().clone().as_ref() {
            FileData::FAT32File(vfile) => Some(vfile.clone()),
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
        let inode = FAT32Inode {
            inode_meta: inode_meta.into(),
            page_cache: Mutex::new(None),
        };
        let inode = Arc::new(inode);
        inode.create_page_cache_if_needed();
        INODE_CACHE.insert(inode.path(), inode.clone());
        inode.clone()
    }
}
impl Inode for FAT32Inode {
    fn read_from<'a>(self: Arc<Self>, offset: usize, buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            let file = match self
                .inode_meta()
                .unwrap()
                .clone()
                .file_data
                .lock()
                .clone()
                .as_ref()
            {
                FileData::FAT32File(vfile) => vfile.clone(),
                _ => return 1 as isize,
            };
            file.read_at(offset, buf);
            buf.len() as isize
        })
    }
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
            FileData::FAT32File(vfile) => vfile.clone(),
            _ => return_errno!(Errno::ENOENT),
        };
        if flags.contains(OpenFlags::O_TRUNC) {
            file.clear();
        }
        let file_size = file.file_size();
        let file_meta = FileMeta::new(file_size, flags, self.clone());
        let res = Arc::new(Fat32File::new(file_meta));
        println!("open");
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
                    .await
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
                    .await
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
}
