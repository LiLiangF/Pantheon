use alloc::{
    boxed::Box,
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};

use config::PAGE_SIZE;
use fat32::{root, Dir as FatDir, DirError, FileSystem, VirtFile, VirtFileType, ATTR_DIRECTORY};
use file::file::{File, FileRet};
use kpath::AbsolutePath;
use log::info;
use nix::{CreateMode, Dirent, InodeTime, Kstat, OpenFlags, TimeSpec, S_IFCHR, S_IFDIR, S_IFREG};
use spin::{Mutex, MutexGuard};
use utlis::user_buffer::UserBuffer;

use super::FileMeta;
use crate::fs::{
    inode::{Inode, INODE_CACHE, ROOT_INODE},
    page_cache::PageCache,
};

pub struct Fat32File {
    pub file_meta: Arc<FileMeta>,
}

impl Fat32File {
    pub fn new(file_meta: FileMeta) -> Self {
        Self {
            file_meta: Arc::new(file_meta),
        }
    }

    pub fn file(&self) -> MutexGuard<'_, Arc<VirtFile>> {
        self.file_meta.inode.inode_meta.file.lock()
    }
    #[cfg(not(feature = "no-page-cache"))]
    pub fn page_cache(&self) -> MutexGuard<'_, Option<Arc<PageCache>>> {
        self.file_meta.inode.inode_meta.page_cache.lock()
    }
    #[cfg(not(feature = "no-page-cache"))]
    // Because of the weak pointer, we need to create a page cache after creating
    // KFile.
    pub fn create_page_cache_if_needed(self: &Arc<Self>) {
        let mut page_cache = self.page_cache();
        if page_cache.is_none() {
            *page_cache = Some(Arc::new(PageCache::new(self.file().clone())));
        }
    }
    #[cfg(not(feature = "no-page-cache"))]
    pub fn write_all(&self, data: &Vec<u8>) -> usize {
        let mut total_write_size = 0usize;
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        let mut offset = if self.flags().contains(OpenFlags::O_APPEND) {
            self.file_size()
        } else {
            self.offset()
        };
        let mut slice_offset = 0;
        let slice_end = data.len();
        while slice_offset < slice_end {
            // to avoid slice's length spread page boundary
            let page = page_cache.get_page(offset, None).expect("get page error");
            let page_offset = offset % PAGE_SIZE;
            let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
            if slice_offset_end > slice_end {
                slice_offset_end = slice_end;
            }
            let write_size = page
                .write(page_offset, &data[slice_offset..slice_offset_end])
                .expect("read page error");
            offset += write_size;
            self.seek(offset);
            slice_offset += write_size;
            total_write_size += write_size;
        }
        if self.file_size() < offset {
            self.set_file_size(offset);
        }
        total_write_size
    }

    pub fn is_dir(&self) -> bool {
        let file = self.file();
        file.is_dir()
    }
    pub fn name(&self) -> &str {
        self.file_meta.name.as_str()
    }

    pub fn delete(&self) -> usize {
        let file = self.file();
        #[cfg(not(feature = "no-page-cache"))]
        let path = self.path();
        #[cfg(not(feature = "no-page-cache"))]
        INODE_CACHE.remove(&path);
        file.clear()
    }
    pub fn delete_direntry(&self) {
        let file = self.file();
        file.clear_direntry();
    }
    #[cfg(not(feature = "no-page-cache"))]
    pub fn file_size(&self) -> usize {
        *self.file_meta.file_size.lock()
    }

    #[cfg(not(feature = "no-page-cache"))]
    pub fn set_file_size(&self, file_size: usize) {
        *self.file_meta.file_size.lock() = file_size;
    }
    #[cfg(feature = "no-page-cache")]
    pub fn set_file_size(&self, file_size: usize) {
        let file = self.file();
        file.set_file_size(file_size);
    }
    pub fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        // duplicate a new file, and set file cluster and file size
        let file = self.file();
        // check file exits
        let new_file = open(new_path, flags, CreateMode::empty()).unwrap();
        let new_file = new_file.file();
        let first_cluster = file.first_cluster();
        let file_size = file.file_size();
        new_file.set_first_cluster(first_cluster);
        new_file.set_file_size(file_size);
        drop(file);
        // clear old direntry
        self.delete_direntry();
    }

    pub fn fid(&self) -> u64 {
        self.file_meta.inode.clone().inode_meta.fid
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

pub fn list_apps(path: AbsolutePath) {
    let layer: usize = 0;

    fn ls(path: AbsolutePath, layer: usize) {
        let dir = ROOT_INODE.find(path.as_vec_str()).unwrap();
        for app in dir.ls_with_attr().unwrap() {
            // no print initproc(However, it is deleted after task::new)
            if layer == 0 && app.0 == "initproc" {
                continue;
            }
            let app_path = path.cd(app.0.clone());
            if app.1 & ATTR_DIRECTORY == 0 {
                // if it is not directory
                for _ in 0..layer {
                    print!("    ");
                }
                println!("{}", app.0);
            } else if app.0 != "." && app.0 != ".." {
                // if it is directory
                for _ in 0..layer {
                    print!("    ");
                }
                println!("{}/", app.0);
                ls(app_path.clone(), layer + 1);
            }
        }
    }

    ls(path, layer);
}

pub fn open(path: AbsolutePath, flags: OpenFlags, _mode: CreateMode) -> Option<Arc<Fat32File>> {
    #[cfg(feature = "time-tracer")]
    time_trace!("open");
    let (readable, writable) = flags.read_write();
    let mut pathv = path.as_vec_str();
    info!("START OPEN FILE");
    #[cfg(not(feature = "no-page-cache"))]
    if let Some(inode) = INODE_CACHE.get(&path) {
        return inode.open(flags, _mode);
    }
    if flags.contains(OpenFlags::O_CREATE) {
        let res = ROOT_INODE.find(pathv.clone());
        match res {
            Ok(file) => {
                info!("Creat FILE");
                let name = if let Some(name_) = pathv.pop() {
                    name_.to_string()
                } else {
                    "/".to_string()
                };
                let inode = Inode::new(path.clone(), file.clone());
                inode.open(flags, _mode)
            }
            Err(_err) => {
                if _err == DirError::NotDir {
                    // return Err(Errno::ENOTDIR);
                    return None;
                }
                let mut create_type = VirtFileType::File;
                if flags.contains(OpenFlags::O_DIRECTROY) {
                    create_type = VirtFileType::Dir;
                }
                let name = pathv.pop().unwrap();
                info!("CREATE FILE IN DIR ,THE file name is {} ", name.clone());
                match ROOT_INODE.find(pathv.clone()) {
                    Ok(parent) => match parent.create(name, create_type as VirtFileType) {
                        Ok(file) => {
                            let inode = Inode::new(path.clone(), Arc::new(file));
                            inode.open(flags, _mode)
                        }
                        // Err(_err) => Err(Errno::DISCARD),
                        Err(_err) => None,
                    },
                    Err(_err) => {
                        None
                        // return_errno!(Errno::ENOENT, "parent path not exist
                        // path:{:?}", path)
                    }
                }
            }
        }
    } else {
        match ROOT_INODE.find(pathv.clone()) {
            Ok(file) => {
                let name = file.name();
                info!("OPEN FILE:{}", name.clone());
                let inode = Inode::new(path.clone(), file.clone());
                inode.open(flags, _mode)
            }
            // 修改
            // Err(_err) => return_errno!(Errno::ENOENT, "no such file or path:{:?}", path),
            Err(_err) => None,
        }
    }
}

// TODO This only used to check whether can cd to path
pub fn chdir(path: AbsolutePath) -> bool {
    if let Ok(_) = ROOT_INODE.find(path.as_vec_str()) {
        true
    } else {
        false
    }
}

impl File for Fat32File {
    // 需要修改
    fn read_to_vec(&self, offset: usize, len: usize) -> Vec<u8> {
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        let mut offset = offset;
        let mut buf: Vec<u8> = vec![0; len];
        let mut buf_offset = 0;
        let buf_end = len;
        while buf_offset < buf_end {
            let page = page_cache.get_page(offset, None).expect("get page error");
            let page_offset = offset % PAGE_SIZE;
            let mut buf_offset_end = buf_offset + (PAGE_SIZE - page_offset);
            if buf_offset_end > buf_end {
                buf_offset_end = buf_end;
            }
            let slice = buf.as_mut_slice();
            let read_size = page
                .read(page_offset, &mut slice[buf_offset..buf_offset_end])
                .expect("read page error");
            offset += read_size;
            buf_offset += read_size;
        }

        buf
    }
    fn write_kernel_space(&self, _data: Vec<u8>) -> usize {
        return 0;
    }
    // 需要修改
    //  No change file offset
    #[cfg(not(feature = "no-page-cache"))]
    fn kernel_read_with_offset(&self, offset: usize, len: usize) -> Vec<u8> {
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        let mut offset = offset;
        let mut buf: Vec<u8> = vec![0; len];
        let mut buf_offset = 0;
        let buf_end = len;
        while buf_offset < buf_end {
            let page = page_cache.get_page(offset, None).expect("get page error");
            let page_offset = offset % PAGE_SIZE;
            let mut buf_offset_end = buf_offset + (PAGE_SIZE - page_offset);
            if buf_offset_end > buf_end {
                buf_offset_end = buf_end;
            }
            let slice = buf.as_mut_slice();
            let read_size = page
                .read(page_offset, &mut slice[buf_offset..buf_offset_end])
                .expect("read page error");
            offset += read_size;
            buf_offset += read_size;
        }

        buf
    }
    #[cfg(feature = "no-page-cache")]
    fn kernel_read_with_offset(&self, offset: usize, len: usize) -> Vec<u8> {
        let file = self.file();
        let mut len = len;
        let mut offset = offset;
        let mut buffer = [0u8; 512];
        let mut ret: Vec<u8> = Vec::new();
        if len >= 96 * 4096 {
            // avoid ret's capacity too large
            ret.reserve(96 * 4096);
        }
        loop {
            let read_size = file.read_at(offset, &mut buffer);
            if read_size == 0 {
                break;
            }
            offset += read_size;
            if len > read_size {
                len -= read_size;
                ret.extend_from_slice(&buffer[..read_size]);
            } else {
                ret.extend_from_slice(&buffer[..len]);
                break;
            }
        }
        ret
    }
    // change file offset
    fn read_to_kspace(&self) -> Vec<u8> {
        let file_size = self.file_size();
        let offset = self.offset();
        let len = file_size - offset;
        let res = self.kernel_read_with_offset(offset, len);
        self.seek(offset + res.len());
        res
    }
    // //需要修改
    // fn read(&self, buf:  &mut [u8]) -> usize {
    //     // with page cache
    //     #[cfg(feature = "time_trace")]
    //     time_trace!("read");
    //     let offset = self.offset();
    //     let file_size = self.file_size();
    //     let mut total_read_size = 0usize;
    //     if file_size == 0 {
    //         return 0;
    //     }
    //     if offset >= file_size {
    //         return 0;
    //     }
    //     let page_cache = self.page_cache().as_ref().cloned().unwrap();
    //     //待修改
    //     let slice = buf;
    //         let slice_end = slice.len();
    //         let mut slice_offset = 0;
    //         while slice_offset < slice_end {
    //             // to avoid slice's length spread page boundary
    //             let offset = self.offset();
    //             let page = page_cache.get_page(offset, None).expect("get page
    // error");             let page_offset = offset % PAGE_SIZE;
    //             let mut slice_offset_end = slice_offset + (PAGE_SIZE -
    // page_offset);             if slice_offset_end > slice_end {
    //                 slice_offset_end = slice_end;
    //             }
    //             let read_size = page
    //                 .read(page_offset, &mut
    // slice[slice_offset..slice_offset_end])                 .expect("read page
    // error");             self.seek(offset + read_size);
    //             slice_offset += read_size;
    //             total_read_size += read_size;
    //         }
    //     total_read_size
    // }
    fn read<'a>(&'a self, buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            let offset = self.offset();
            let file_size = self.file_size();

            // TODO 如果是目录文件
            if file_size == 0 {
                todo!("handle dir typed file")
            }

            if offset > file_size {
                return 0;
            }
            let mut offset = self.offset();
            let mut total_read_size = 0usize;
            let file = self.file();
            let read_size = file.read_at(offset, buf);
            offset += read_size;
            total_read_size += read_size;
            total_read_size as isize
        })
    }
    fn read_to_ubuf(&self, mut buf: UserBuffer) -> usize {
        // with page cache
        #[cfg(feature = "time_trace")]
        time_trace!("read");
        let offset = self.offset();
        let file_size = self.file_size();
        let mut total_read_size = 0usize;
        if file_size == 0 {
            // if self.file_meta.name == "zero" {
            //     buf.write_zeros();
            // }
            return 0;
        }
        if offset >= file_size {
            return 0;
        }
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        for slice in buf.buffers.iter_mut() {
            let slice_end = slice.len();
            let mut slice_offset = 0;
            while slice_offset < slice_end {
                // to avoid slice's length spread page boundary
                let offset = self.offset();
                let page = page_cache.get_page(offset, None).expect("get page error");
                let page_offset = offset % PAGE_SIZE;
                let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
                if slice_offset_end > slice_end {
                    slice_offset_end = slice_end;
                }
                let read_size = page
                    .read(page_offset, &mut slice[slice_offset..slice_offset_end])
                    .expect("read page error");
                self.seek(offset + read_size);
                slice_offset += read_size;
                total_read_size += read_size;
            }
        }
        total_read_size
    }
    // The same as read_to_ubuf, but will not change offset
    #[cfg(not(feature = "no-page-cache"))]
    fn pread(&self, mut buf: UserBuffer, offset: usize) -> usize {
        #[cfg(feature = "time-tracer")]
        time_trace!("read");
        let mut offset = offset;
        let file_size = self.file_size();
        let mut total_read_size = 0usize;
        if file_size == 0 {
            // if self.file_meta.name == "zero" {
            //     buf.write_zeros();
            // }
            return 0;
        }
        if offset >= file_size {
            return 0;
        }
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        for slice in buf.buffers.iter_mut() {
            let slice_end = slice.len();
            let mut slice_offset = 0;
            while slice_offset < slice_end {
                // to avoid slice's length spread page boundary
                let page = page_cache.get_page(offset, None).expect("get page error");
                let page_offset = offset % PAGE_SIZE;
                let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
                if slice_offset_end > slice_end {
                    slice_offset_end = slice_end;
                }
                let read_size = page
                    .read(page_offset, &mut slice[slice_offset..slice_offset_end])
                    .expect("read page error");
                offset += read_size;
                slice_offset += read_size;
                total_read_size += read_size;
            }
        }
        total_read_size
    }
    #[cfg(feature = "no-page-cache")]
    fn pread(&self, mut buf: UserBuffer, mut offset: usize) -> usize {
        #[cfg(feature = "time_trace")]
        time_trace!("read");
        let file_size = self.file_size();
        let file = self.file();
        let mut total_read_size = 0usize;

        if file_size == 0 {
            if self.name == "zero" {
                buf.write_zeros();
            }
            return 0;
        }
        if offset >= file_size {
            return 0;
        }

        for slice in buf.buffers.iter_mut() {
            let read_size = file.read_at(offset, *slice);
            if read_size == 0 {
                break;
            }
            offset += read_size;
            total_read_size += read_size;
        }
        total_read_size
    }
    // no change file offset
    #[cfg(not(feature = "no-page-cache"))]
    fn kernel_write_with_offset(&self, mut offset: usize, data: &Vec<u8>) -> usize {
        let mut total_write_size = 0usize;
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        let mut slice_offset = 0;
        let slice_end = data.len();
        while slice_offset < slice_end {
            let page = page_cache.get_page(offset, None).expect("get page error");
            let page_offset = offset % PAGE_SIZE;
            let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
            if slice_offset_end > slice_end {
                slice_offset_end = slice_end;
            }
            let write_size = page
                .write(page_offset, &data[slice_offset..slice_offset_end])
                .expect("read page error");
            offset += write_size;
            slice_offset += write_size;
            total_write_size += write_size;
        }
        if total_write_size > 0 && self.file_size() < offset {
            self.set_file_size(offset);
        }
        total_write_size
    }
    // no change file offset
    #[cfg(feature = "no-page-cache")]
    fn kernel_write_with_offset(&self, mut offset: usize, data: &Vec<u8>) -> usize {
        let file = self.file();
        let mut remain = data.len();
        let mut base = 0;
        loop {
            let len = remain.min(512);
            file.write_at(offset, &data.as_slice()[base..base + len]);
            offset += len;
            base += len;
            remain -= len;
            if remain == 0 {
                break;
            }
        }
        base
    }
    #[cfg(not(feature = "no-page-cache"))]
    fn write_from_kspace(&self, data: &Vec<u8>) -> usize {
        #[cfg(feature = "time-tracer")]
        time_trace!("write");
        let mut total_write_size = 0usize;
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        let mut offset = if self.flags().contains(OpenFlags::O_APPEND) {
            self.file_size()
        } else {
            self.offset()
        };
        let mut slice_offset = 0;
        let slice_end = data.len();
        while slice_offset < slice_end {
            // to avoid slice's length spread page boundary
            let page = page_cache.get_page(offset, None).expect("get page error");
            let page_offset = offset % PAGE_SIZE;
            let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
            if slice_offset_end > slice_end {
                slice_offset_end = slice_end;
            }
            let write_size = page
                .write(page_offset, &data[slice_offset..slice_offset_end])
                .expect("read page error");
            offset += write_size;
            self.seek(offset);
            slice_offset += write_size;
            total_write_size += write_size;
        }
        if self.file_size() < offset {
            self.set_file_size(offset);
        }
        total_write_size
    }
    #[cfg(feature = "no-page-cache")]
    fn write_from_kspace(&self, data: &Vec<u8>) -> usize {
        #[cfg(feature = "time-tracer")]
        time_trace!("write");
        let file = self.file();
        let mut remain = data.len();
        let mut base = 0;
        loop {
            let len = remain.min(512);
            let offset = self.offset();
            file.write_at(offset, &data.as_slice()[base..base + len]);
            self.seek(offset + len);
            base += len;
            remain -= len;
            if remain == 0 {
                break;
            }
        }
        base
    }
    #[cfg(not(feature = "no-page-cache"))]
    fn write_from_ubuf(&self, buf: UserBuffer) -> usize {
        #[cfg(feature = "time-tracer")]
        time_trace!("write");
        let mut total_write_size = 0usize;
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        let mut offset = if self.flags().contains(OpenFlags::O_APPEND) {
            self.file_size()
        } else {
            self.offset()
        };
        for slice in buf.buffers.iter() {
            let slice_end = slice.len();
            let mut slice_offset = 0;
            while slice_offset < slice_end {
                // to avoid slice's length spread page boundary
                let page = page_cache.get_page(offset, None).expect("get page error");
                let page_offset = offset % PAGE_SIZE;
                let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
                if slice_offset_end > slice_end {
                    slice_offset_end = slice_end;
                }
                let write_size = page
                    .write(page_offset, &slice[slice_offset..slice_offset_end])
                    .expect("read page error");
                offset += write_size;
                self.seek(offset);
                slice_offset += write_size;
                total_write_size += write_size;
            }
        }
        if self.file_size() < offset {
            self.set_file_size(offset);
        }
        total_write_size
    }
    // 需要修改
    // #[cfg(not(feature = "no-page-cache"))]
    // fn write(&self, buf: &[u8]) -> usize {
    //     #[cfg(feature = "time-tracer")]
    //     time_trace!("write");
    //     let mut total_write_size = 0usize;
    //     let page_cache = self.page_cache().as_ref().cloned().unwrap();
    //     let mut offset = if self.flags().contains(OpenFlags::O_APPEND) {
    //         self.file_size()
    //     } else {
    //         self.offset()
    //     };
    //     let slice = buf;
    //         let slice_end = slice.len();
    //         let mut slice_offset = 0;
    //         while slice_offset < slice_end {
    //             // to avoid slice's length spread page boundary
    //             let page = page_cache.get_page(offset, None).expect("get page
    // error");             let page_offset = offset % PAGE_SIZE;
    //             let mut slice_offset_end = slice_offset + (PAGE_SIZE -
    // page_offset);             if slice_offset_end > slice_end {
    //                 slice_offset_end = slice_end;
    //             }
    //             let write_size = page
    //                 .write(page_offset, &slice[slice_offset..slice_offset_end])
    //                 .expect("read page error");
    //             offset += write_size;
    //             self.seek(offset);
    //             slice_offset += write_size;
    //             total_write_size += write_size;
    //         }

    //     if self.file_size() < offset {
    //         self.set_file_size(offset);
    //     }
    //     total_write_size
    // }
    // 需要修改
    fn write<'a>(&'a self, buf: &'a [u8]) -> FileRet {
        Box::pin(async move {
            let mut total_write_size = 0usize;
            let filesize = self.file_size();
            let file = self.file();
            if self.flags().contains(OpenFlags::O_APPEND) {
                let write_size = file.write_at(filesize, buf);
                self.add_offset(write_size);
                total_write_size += write_size;
            } else {
                let offset = self.offset();
                let write_size = file.write_at(offset, buf);
                assert_eq!(write_size, buf.len());
                drop(offset);
                self.add_offset(write_size);
                total_write_size += write_size;
            }
            let offset = self.offset();
            if total_write_size > 0 && self.file_size() < offset {
                self.set_file_size(offset);
            }
            total_write_size as isize
        })
    }
    #[cfg(feature = "no-page-cache")]
    fn write_from_ubuf(&self, buf: UserBuffer) -> usize {
        #[cfg(feature = "time-tracer")]
        time_trace!("write");
        let mut total_write_size = 0usize;
        let file_size = self.file_size();
        let file = self.file();
        let mut offset = if self.flags().contains(OpenFlags::O_APPEND) {
            file_size
        } else {
            self.offset()
        };
        for slice in buf.buffers.iter() {
            let write_size = file.write_at(offset, *slice);
            assert_eq!(write_size, slice.len());
            offset += write_size;
            self.seek(offset);
            total_write_size += write_size;
        }
        total_write_size
    }
    #[cfg(not(feature = "no-page-cache"))]
    // The same as write_from_ubuf, but will not change offset
    fn pwrite(&self, buf: UserBuffer, offset: usize) -> usize {
        #[cfg(feature = "time-tracer")]
        time_trace!("write");
        let mut total_write_size = 0usize;
        let page_cache = self.page_cache().as_ref().cloned().unwrap();
        let mut offset = if self.flags().contains(OpenFlags::O_APPEND) {
            self.file_size()
        } else {
            offset
        };
        for slice in buf.buffers.iter() {
            let slice_end = slice.len();
            let mut slice_offset = 0;
            while slice_offset < slice_end {
                // to avoid slice's length spread page boundary (howerver, it's low probability)
                let page = page_cache.get_page(offset, None).expect("get page error");
                let page_offset = offset % PAGE_SIZE;
                let mut slice_offset_end = slice_offset + (PAGE_SIZE - page_offset);
                if slice_offset_end > slice_end {
                    slice_offset_end = slice_end;
                }
                let write_size = page
                    .write(page_offset, &slice[slice_offset..slice_offset_end])
                    .expect("read page error");
                offset += write_size;
                slice_offset += write_size;
                total_write_size += write_size;
            }
        }
        if self.file_size() < offset {
            self.set_file_size(offset);
        }
        total_write_size
    }
    #[cfg(feature = "no-page-cache")]
    fn pwrite(&self, buf: UserBuffer, offset: usize) -> usize {
        #[cfg(feature = "time-tracer")]
        time_trace!("write");
        let mut total_write_size = 0usize;
        let file_size = self.file_size();
        let file = self.file();
        let mut offset = if self.flags().contains(OpenFlags::O_APPEND) {
            file_size
        } else {
            offset
        };
        for slice in buf.buffers.iter() {
            let write_size = file.write_at(offset, *slice);
            assert_eq!(write_size, slice.len());
            offset += write_size;
            total_write_size += write_size;
        }
        total_write_size
    }
    fn set_time(&self, time_info: InodeTime) {
        let mut time_lock = self.file_meta.inode.inode_meta.time_info.lock();
        // 根据测例改动
        if time_info.modify_time < time_lock.modify_time {
            time_lock.access_time = time_info.access_time;
            time_lock.create_time = time_info.create_time;
        } else {
            *time_lock = time_info;
        }
    }
    // set dir entry
    fn dirent(&self, dirent: &mut Dirent) -> isize {
        if !self.is_dir() {
            return -1;
        }
        let file = self.file();
        let offset = self.offset();
        if let Some((name, offset, first_cluster, _attr)) = file.dir_info(offset) {
            dirent.init(name.as_str(), offset as isize, first_cluster as usize);
            self.seek(offset as usize);
            // return size of Dirent as read size
            core::mem::size_of::<Dirent>() as isize
        } else {
            -1
        }
    }
    fn fstat(&self, kstat: &mut Kstat) {
        let file = self.file();
        let vfile = file.clone();
        let mut st_mode = 0;
        _ = st_mode;
        #[cfg(not(feature = "no-page-cache"))]
        let (_, st_blksize, st_blocks, is_dir, _time) = vfile.stat();
        #[cfg(not(feature = "no-page-cache"))]
        let st_size = self.file_size();
        #[cfg(feature = "no-page-cache")]
        let (st_size, st_blksize, st_blocks, is_dir, _time) = vfile.stat();

        if is_dir {
            st_mode = S_IFDIR;
        } else {
            st_mode = S_IFREG;
        }
        if vfile.name() == "null"
            || vfile.name() == "NULL"
            || vfile.name() == "zero"
            || vfile.name() == "ZERO"
        {
            st_mode = S_IFCHR;
        }
        let time_info = self.file_meta.inode.inode_meta.time_info.lock();
        let atime = time_info.access_time;
        let mtime = time_info.modify_time;
        let ctime = time_info.create_time;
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
    fn name(&self) -> &str {
        self.name()
    }
    fn offset(&self) -> usize {
        *self.file_meta.offset.lock()
    }
    fn seek(&self, offset: usize) {
        *self.file_meta.offset.lock() = offset;
    }
    fn flags(&self) -> OpenFlags {
        *self.file_meta.flags.lock()
    }
    fn set_flags(&self, flag: OpenFlags) {
        self.file_meta.flags.lock().set(flag, true);
    }
    fn set_cloexec(&self) {
        *self.file_meta.available.lock() = false;
    }
    fn path(&self) -> AbsolutePath {
        let inode = self.file_meta.inode.clone();
        inode.inode_meta.path.clone()
    }
    fn readable(&self) -> bool {
        self.file_meta.readable
    }
    fn writable(&self) -> bool {
        self.file_meta.writable
    }
    fn available(&self) -> bool {
        *self.file_meta.available.lock()
    }
    fn file_size(&self) -> usize {
        self.file_size()
    }
    fn truncate(&self, new_length: usize) {
        let file = self.file();
        #[cfg(not(feature = "no-page-cache"))]
        {
            let mut lock = self.file_meta.file_size.lock();
            *lock = new_length;
        }
        file.modify_size(new_length);
    }
    fn fid(&self) -> u64 {
        self.file_meta.inode.clone().inode_meta.fid
    }
    fn add_offset(&self, offset: usize) {
        *self.file_meta.offset.lock() += offset;
    }
    // Currently not used in the kernel. Design problem, it can be used to design
    // general Inode and PageCache, which can use this method to create page
    // cache (the file parameter field of Inode and PageCache can be Arc<dyn
    // File>, but the current kernel file is coupled with fat32 file),
    fn read_at_direct(&self, offset: usize, len: usize) -> Vec<u8> {
        let mut buf: Vec<u8> = vec![0; len];
        let file = self.file();
        file.read_at(offset, &mut buf);
        buf
    }

    // Currently not used in the kernel. Design problem, it can be used to design
    // general Inode and PageCache, which can use this method to create page
    // cache (the file parameter field of Inode and PageCache can be Arc<dyn
    // File>, but the current kernel file is coupled with fat32 file),
    fn write_from_direct(&self, offset: usize, data: &Vec<u8>) -> usize {
        let file = self.file();
        if offset + data.len() > self.file_size() {
            self.set_file_size(offset + data.len());
        }
        file.write_at(offset, data)
    }
}
