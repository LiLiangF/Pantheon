#[cfg(not(feature = "no-page-cache"))]
mod feature_no_page_cache {}
use alloc::{boxed::Box, string::String, sync::Arc, vec::Vec};
use core::{borrow::BorrowMut, fmt::write, intrinsics::mir::Return, panic};

use config::PAGE_SIZE;
use fat32::{root, FATFile, FATFileSystem};
#[cfg(not(feature = "no-page-cache"))]
use kpath::AbsolutePath;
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

use super::ExtFile;
use crate::{
    fs::{page::DataState, page_cache::PageCache, CreateMode, OpenFlags},
    return_errno,
};
unsafe impl Send for EXT4Inode {}
unsafe impl Sync for EXT4Inode {}
pub struct EXT4Inode {
    inode_meta: Arc<InodeMeta>,
    page_cache: Mutex<Option<Arc<PageCache>>>,
}
impl EXT4Inode {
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
    pub fn file_data(&self) -> Arc<Mutex<Ext4File>> {
        let vfile = match self.inode_meta().unwrap().file_data.lock().clone().as_ref() {
            FileData::EXT4File(vfile) => Some(vfile.clone()),
            _ => None,
        }
        .unwrap();
        vfile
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
impl Inode for EXT4Inode {
    fn read_from<'a>(self: Arc<Self>, offset: usize, buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            let temp = self.inode_meta().unwrap().clone().file_data.lock().clone();
            let x = match temp.as_ref() {
                FileData::EXT4File(vfile) => vfile.clone(),
                _ => return 1 as isize,
            };
            let mut file = x.lock();
            file.file_open(self.path().to_string().as_str(), O_WRONLY | O_EXCL);
            file.file_seek(offset as i64, SEEK_SET);
            file.file_read(buf);
            let _ = file.file_close();
            buf.len() as isize
        })
    }
    // fn write_back<'a>(self: Arc<Self>, _offset: usize, len: usize, buf: &'a [u8])
    // -> FileRet {     Box::pin(async move {
    //         let temp =
    // self.inode_meta().unwrap().clone().file_data.lock().clone();         let
    // x = match temp.as_ref() {             FileData::EXT4File(vfile) =>
    // vfile.clone(),             _ => return 1 as isize,
    //         };
    //         let mut file = x.lock();
    //         file.file_open(self.path().to_string().as_str(), O_WRONLY | O_EXCL);
    //         file.file_seek(offset as i64, SEEK_SET);
    //         file.file_write(buf);
    //         let _ = file.file_close();
    //         buf.len() as isize
    //     })
    // }
    fn inode_meta(&self) -> Result<Arc<InodeMeta>, Errno> {
        Ok(self.inode_meta.clone())
    }

    /// Call this function through the parent inode.
    /// name: file name(not absolute path).
    /// Only need to create a new inode.

    /// operation
    fn open(self: Arc<Self>, flags: OpenFlags, _mode: CreateMode) -> Result<Arc<dyn File>, Errno> {
        let temp = self.inode_meta().unwrap().clone().file_data.lock().clone();
        let mut x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => return_errno!(Errno::ENOENT),
        };
        let mut file = x.lock();
        if flags.contains(OpenFlags::O_TRUNC) {
            // 张锦轩可能需要改:截断到0？，原来实现是clear清空
            // file.file_truncate(0);
        }
        let _ = file.file_open(self.path().to_string().as_str(), O_RDONLY);
        let file_size = file.file_size() as usize;
        let file_meta = FileMeta::new(file_size, flags, self.clone());
        let res = Arc::new(ExtFile::new(file_meta));
        debug!(
            "file_path : {:?} file:size : {:?} ,file_type :{:?},file_mode:{:?}",
            file.get_path(),
            file.file_size(),
            file.get_type(),
            file.file_mode_get(),
        );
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
            res as isize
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
            total_write_size as isize
        })
    }
    fn create(self: Arc<Self>, name: &str, file_type: FileType) -> Result<Arc<dyn Inode>, Errno> {
        println!("create");
        let temp = self.inode_meta().unwrap().clone().file_data.lock().clone();
        let mut x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => return_errno!(Errno::ENOENT),
        };
        let mut file = x.lock();
        let f_type = match file_type {
            FileType::File => InodeTypes::EXT4_DE_REG_FILE,
            FileType::Dir => InodeTypes::EXT4_DE_DIR,
            FileType::BlockDevice => InodeTypes::EXT4_DE_BLKDEV,
            FileType::CharDevice => InodeTypes::EXT4_DE_CHRDEV,
            FileType::Pipe => InodeTypes::EXT4_DE_FIFO,
            FileType::SymLink => InodeTypes::EXT4_DE_SYMLINK,
            FileType::Socket => InodeTypes::EXT4_DE_SOCK,
            _ => InodeTypes::EXT4_DE_UNKNOWN,
        };
        if file.check_inode_exist(name, f_type.clone()) {
            let new_path = self.path().cd(name.into());
            return Ok(EXT4Inode::new(
                Some(self.clone()),
                new_path.clone(),
                file_type,
                FileData::EXT4File(Arc::new(Mutex::new(Ext4File::new(
                    new_path.to_string().as_str(),
                    f_type,
                )))),
            ));
        } else {
            if file_type == FileType::Dir {
                file.dir_mk(name);
            } else {
                // 张锦轩要修改
                file.file_open(name, O_WRONLY | O_CREAT | O_TRUNC)
                    .expect("create file failed");
                file.file_close();
            }
        }
        let new_path = self.path().cd(name.into());

        Ok(EXT4Inode::new(
            Some(self.clone()),
            new_path.clone(),
            file_type,
            FileData::EXT4File(Arc::new(Mutex::new(Ext4File::new(
                new_path.to_string().as_str(),
                f_type,
            )))),
        ))
    }
}

// impl Drop for EXT4Inode {
//     // Actually, all the tests create files in memory, read and write files,
//     // and do not need to be written back to the file system.
//     fn drop(&mut self) {
//         let mut page_set: Vec<Arc<FilePage>> = Vec::new();
//         let pages = self.page_cache().as_ref().cloned().unwrap().pages;
//         for (_, page) in pages.read().iter() {
//             page_set.push(page.clone());
//         }
//         for page in page_set {
//             let file_info = page.file_info.as_ref().unwrap().lock().await;
//             for idx in 0..PAGE_SIZE / BLOCK_SIZE {
//                 match file_info.data_states[idx] {
//                     DataState::Dirty => {
//                         let page_offset = idx * BLOCK_SIZE;
//                         let file_offset = file_info.file_offset +
// page_offset;                         let data =
// page.data_frame.ppn.as_bytes_array()
// [page_offset..page_offset + BLOCK_SIZE]
// .to_vec();                         {
//                             let temp =
// self.inode_meta().unwrap().clone().file_data.lock().clone();
// let x = match temp.as_ref() {
// FileData::EXT4File(vfile) => vfile.clone(),                                 _
// => return,                             };
//                             let mut file = x.lock();
//                             file.file_open(self.path().to_string().as_str(),
// O_WRONLY | O_EXCL);                             file.file_seek(offset as i64,
// SEEK_SET);                             file.file_write(buf);
//                             let _ = file.file_close();
//                         }
//                     }
//                     _ => {}
//                 }
//             }
//         }
//     }
// }
