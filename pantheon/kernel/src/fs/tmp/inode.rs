#[cfg(not(feature = "no-page-cache"))]
mod feature_no_page_cache {}
use alloc::{boxed::Box, string::String, sync::Arc, vec::Vec};
use core::{borrow::BorrowMut, fmt::write, intrinsics::mir::Return, panic, time::Duration};

use config::PAGE_SIZE;
#[cfg(not(feature = "no-page-cache"))]
use kpath::AbsolutePath;
use ktime::timeout::ksleep;
use log::{debug, info, trace};
use lwext4_rust::{
    bindings::{O_CREAT, O_EXCL, O_RDONLY, O_TRUNC, O_WRONLY, SEEK_SET},
    Ext4File, InodeTypes,
};
use spin::{Lazy, Mutex, MutexGuard};
use utils::errno::Errno;
use vfs::{
    file::FileMeta,
    inode::{FileData, FileType, Inode, InodeCache, InodeMeta, INODE_CACHE},
    File, FileRet,
};

use crate::{
    fs::{page::DataState, page_cache::PageCache, tmp::file::TmpFile, CreateMode, OpenFlags},
    return_errno,
};
unsafe impl Send for TMPInode {}
unsafe impl Sync for TMPInode {}
pub struct TMPInode {
    inode_meta: Arc<InodeMeta>,
    page_cache: Mutex<Option<Arc<PageCache>>>,
}
impl TMPInode {
    #[inline]
    fn page_cache(&self) -> MutexGuard<'_, Option<Arc<PageCache>>> {
        self.page_cache.lock()
    }
    fn create_page_cache_if_needed(self: &Arc<Self>) {
        let mut page_cache = self.page_cache();
        if page_cache.is_none() {
            *page_cache = Some(Arc::new(PageCache::new(self.clone())));
        }
    }

    pub fn new(
        parent: Option<Arc<dyn Inode>>,
        path: AbsolutePath,
        file_type: FileType,
        file_data: FileData,
    ) -> Arc<Self> {
        // println!("new tmp inode");
        let inode_meta = InodeMeta::new(parent, path, file_type, file_data);
        let inode = TMPInode {
            inode_meta: inode_meta.into(),
            page_cache: Mutex::new(None),
        };
        let inode = Arc::new(inode);
        inode.create_page_cache_if_needed();
        // println!("tmpinode path : {:?},file_type : {?}", inode.path());
        INODE_CACHE.insert(inode.path(), inode.clone());
        inode.clone()
    }
}
impl Inode for TMPInode {
    fn read_from<'a>(self: Arc<Self>, offset: usize, buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            // ksleep(Duration::from_millis(2)).await;
            Ok(0)
        })
    }

    fn inode_meta(&self) -> Result<Arc<InodeMeta>, Errno> {
        Ok(self.inode_meta.clone())
    }
    fn rename(&self, new_path: AbsolutePath) -> Result<(), Errno> {
        let inode_meta = self.inode_meta().unwrap();
        // let new_inode_meta = InodeMeta::new(
        //     None,
        //     new_path,
        //     inode_meta.file_type.clone(),
        //     FileData::Unused,
        // );
        INODE_CACHE.remove(&inode_meta.path.clone());
        let inode = Arc::new(TMPInode {
            inode_meta: inode_meta.into(),
            page_cache: Mutex::new(self.page_cache.lock().take()),
        });
        INODE_CACHE.insert(inode.path(), inode.clone());
        Ok(())
    }

    /// Call this function through the parent inode.
    /// name: file name(not absolute path).
    /// Only need to create a new inode.

    /// operation
    fn open(self: Arc<Self>, flags: OpenFlags, _mode: CreateMode) -> Result<Arc<dyn File>, Errno> {
        let file_meta = FileMeta::new(flags, self.clone());
        let res = Arc::new(TmpFile::new(file_meta));
        // debug!(
        //     "file_path : {:?} file:size : {:?} ,file_type :{:?},file_mode:{:?}",
        //     file.get_path(),
        //     file.file_size(),
        //     file.get_type(),
        //     file.file_mode_get(),
        // );
        Ok(res.clone())
    }

    fn read_at(self: Arc<Self>, offset: usize, len: usize, buf: &mut [u8]) -> FileRet {
        Box::pin(async move {
            if buf.len() < len {
                panic!("read at");
            }
            if self.file_size() == 0 {
                return Ok(0);
            }

            if offset >= self.file_size() {
                return Ok(0);
            }

            let page_cache = self.page_cache().as_ref().cloned().unwrap();
            let mut offset = offset;
            let mut buf_offset = 0;
            let mut res = 0;

            let buf_end;
            if len > self.file_size() - offset {
                buf_end = self.file_size() - offset;
            } else {
                buf_end = len;
            }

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
                res += read_size;
            }
            Ok(res as isize)
        })
    }
    fn write_at(self: Arc<Self>, offset: usize, len: usize, buf: &[u8]) -> FileRet {
        Box::pin(async move {
            // println!("write_at");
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
                // println!("page write_at start");
                let write_size = page
                    .write(page_offset, &buf[slice_offset..slice_offset_end])
                    .await
                    .expect("read page error");
                // println!("page write_at end : {}", write_size);
                offset += write_size;
                slice_offset += write_size;
                total_write_size += write_size;
            }
            // if total_write_size > 0 && self.file_size() < offset {
            //     self.set_file_size(offset);
            // }
            Ok(total_write_size as isize)
        })
    }
    fn create(self: Arc<Self>, name: &str, file_type: FileType) -> Result<Arc<dyn Inode>, Errno> {
        panic!("1A;");
    }
}
