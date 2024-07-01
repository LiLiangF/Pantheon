//! Kernel file system implementation for FAT32.
//!
//! Design considerations for [`Inode`]:
//! 1. Enhance lookup efficiency by utilizing InodeCache for file caching.
//! 2. Regarding the fields of file and page cache:
//!     - Due to time constraints after the first stage of the national
//!       competition, it was not feasible to redesign the FAT32 file system or
//!       implement tempfs within the kernel. As a result, the VirtFile provided
//!       by the FAT32 file system was adopted as the kernel's file manipulation
//!       object.
//!     - During the submission process of the first stage of the national
//!       competition, we discovered that our file system design was inadequate,
//!       resulting in very slow execution speed. After the first stage, we
//!       conducted our own analysis and addressed the issue of inefficient
//!       cluster chain lookup in the FAT32 library. However, we were still
//!       troubled by the efficiency problems caused by direct disk/SD card
//!       read/write operations. That's when we came across TitanixOS, which was
//!       developed by contestants of the same session.
//!     - We greatly appreciate the design of TitanixOS. Its file and file
//!       system structure, as well as its functional design, are exceptionally
//!       excellent. In comparison, our kernel file design appears somewhat
//!       rudimentary: In our kernel, the files actually encapsulate the
//!       VirtFile provided by FAT32 into KFile, which results in data being
//!       synchronized to the disk every time it is written. However, after
//!       studying TitanixOS's PageCache design, we introduced a page caching
//!       mechanism for kernel files, effectively creating a virtual tempfs and
//!       significantly improving execution efficiency.
//! 3. Regarding the file_size field (storing the file size in the Inode):
//!     - During kernel execution, files created are often memory-mapped,
//!       treating them as files managed by a virtual tempfs.
//!     - The read and write operations on these files created during kernel
//!       execution are actually performed in memory using the Page Cache and
//!       are often not directly written back to the file system. This is
//!       because a large number of direct disk writes in a single-core
//!       environment would significantly slow down the kernel's execution
//!       speed.
//!     - Since the file_size parameter is required during file read and write
//!       operations and the files are not directly written back to the file
//!       system after each write or file close, retrieving the file size from
//!       the file system (inconsistently) is not feasible.
//!     - As different processes may write to the file, altering its size, when
//!       reopening the file with the Inode Cache, it is essential to ensure
//!       consistency in file size.

#[cfg(not(feature = "no-page-cache"))]
mod feature_no_page_cache {}

use alloc::{
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};

use fat32::{Dir as FatDir, DirError, FATFile, VirtFileType, ATTR_DIRECTORY};
use kpath::AbsolutePath;
use log::info;
use nix::{Dirent, InodeTime, Kstat, S_IFCHR, S_IFDIR, S_IFREG};
use utils::errno::Errno;
use vfs::{
    file::{FileMeta, SeekFrom},
    inode::{FileData, FileType, Inode, InodeCache, INODE_CACHE},
    File,
};

use crate::{
    fs::{
        fat32::{filesystem::FAT32_FS, inode::*},
        CreateMode, OpenFlags,
    },
    return_errno,
};

/// Kernel File
pub struct Fat32File {
    pub file_meta: Arc<FileMeta>,
}

impl Fat32File {
    pub fn new(file_meta: FileMeta) -> Self {
        Self {
            file_meta: Arc::new(file_meta),
        }
    }
    // Because of the weak pointer, we need to create a page cache after creating
    // KFile.
    fn file(&self) -> Arc<FATFile> {
        let vfile = match self
            .file_meta
            .inode
            .inode_meta()
            .unwrap()
            .file_data
            .lock()
            .clone()
            .as_ref()
        {
            FileData::FAT32File(vfile) => Some(vfile.clone()),
            _ => None,
        }
        .unwrap();
        vfile
    }

    pub fn is_dir(&self) -> bool {
        let file = self.file();
        file.is_dir()
    }

    pub fn delete_direntry(&self) {
        let file = self.file();
        file.clear_direntry();
    }

    pub fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        // duplicate a new file, and set file cluster and file size
        let file = self.file();
        // check file exits
        let new_file = open(new_path, flags, CreateMode::empty()).unwrap();
        let new_file = match new_file
            .file_meta()
            .unwrap()
            .inode
            .inode_meta()
            .unwrap()
            .file_data
            .lock()
            .clone()
            .as_ref()
        {
            FileData::FAT32File(vfile) => Some(vfile.clone()),
            _ => None,
        }
        .unwrap();
        let first_cluster = file.first_cluster();
        let file_size = file.file_size();
        new_file.set_first_cluster(first_cluster);
        new_file.set_file_size(file_size);
        drop(file);
        // clear old direntry
        self.delete_direntry();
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
        let dir = FAT32_FS
            .root_inode
            .file_data()
            .find(path.as_vec_str())
            .unwrap();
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

pub fn open(
    path: AbsolutePath,
    flags: OpenFlags,
    _mode: CreateMode,
) -> Result<Arc<dyn File>, Errno> {
    let mut pathv = path.as_vec_str();
    if let Some(inode) = INODE_CACHE.get(&path) {
        return inode.open(flags, _mode);
    }
    if flags.contains(OpenFlags::O_CREATE) {
        let res = FAT32_FS.root_inode.file_data().find(pathv.clone());
        match res {
            Ok(file) => {
                let inode = FAT32Inode::new(
                    None,
                    path.clone(),
                    FileType::File,
                    FileData::FAT32File(file),
                );
                inode.open(flags, _mode)
            }
            Err(_err) => {
                if _err == DirError::NotDir {
                    return Err(Errno::ENOTDIR);
                }
                let mut create_type = VirtFileType::File;
                let mut file_type = FileType::File;
                if flags.contains(OpenFlags::O_DIRECTROY) {
                    file_type = FileType::Dir;
                    create_type = VirtFileType::Dir;
                }
                let name = pathv.pop().unwrap();
                info!("CREATE FILE IN DIR ,THE file name is {} ", name);
                match FAT32_FS.root_inode.file_data().find(pathv.clone()) {
                    Ok(parent) => match parent.create(name, create_type as VirtFileType) {
                        Ok(file) => {
                            let inode = FAT32Inode::new(
                                None,
                                path.clone(),
                                file_type,
                                FileData::FAT32File(Arc::new(file)),
                            );
                            inode.open(flags, _mode)
                        }
                        Err(_err) => Err(Errno::DISCARD),
                    },
                    Err(_err) => {
                        return_errno!(Errno::ENOENT, "parent path not exist path:{:?}", path)
                    }
                }
            }
        }
    } else {
        match FAT32_FS.root_inode.file_data().find(pathv.clone()) {
            Ok(file) => {
                if flags.contains(OpenFlags::O_TRUNC) {
                    file.clear();
                }
                let name = file.name();
                info!("OPEN FILE:{}", name);
                let inode = FAT32Inode::new(
                    None,
                    path.clone(),
                    FileType::File,
                    FileData::FAT32File(file.clone()),
                );
                inode.open(flags, _mode)
            }
            // 修改
            Err(_err) => return_errno!(Errno::ENOENT, "no such file or path:{:?}", path),
            // Err(_err) => None,
        }
    }
}

// TODO This only used to check whether can cd to path
pub fn chdir(path: AbsolutePath) -> bool {
    if let Ok(_) = FAT32_FS.root_inode.file_data().find(path.as_vec_str()) {
        true
    } else {
        false
    }
}

impl File for Fat32File {
    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        Ok(self.file_meta.clone())
    }

    fn delete(&self) -> Result<(), Errno> {
        let file = self.file();
        let path = self.path();
        INODE_CACHE.remove(&path);
        file.clear();
        Ok(())
    }

    fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        // duplicate a new file, and set file cluster and file size
        let file = self.file();
        // check file exits
        let new_file = open(new_path, flags, CreateMode::empty()).unwrap();
        let new_file = match new_file
            .file_meta()
            .unwrap()
            .inode
            .inode_meta()
            .unwrap()
            .file_data
            .lock()
            .clone()
            .as_ref()
        {
            FileData::FAT32File(vfile) => Some(vfile.clone()),
            _ => None,
        }
        .unwrap();
        let first_cluster = file.first_cluster();
        let file_size = file.file_size();
        new_file.set_first_cluster(first_cluster);
        new_file.set_file_size(file_size);
        drop(file);
        // clear old direntry
        self.delete_direntry();
    }

    fn dirent(&self, dirent: &mut Dirent) -> isize {
        if !self.is_dir() {
            return -1;
        }
        let file = self.file();
        let offset = self.offset();
        if let Some((name, offset, first_cluster, attr)) = file.dir_info(offset) {
            dirent.init(
                name.as_str(),
                offset as isize,
                first_cluster as usize,
                attr as u8,
            );
            let _ = self.lseek(SeekFrom::SeekSet((offset as usize).try_into().unwrap()));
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
        let (_, st_blksize, st_blocks, is_dir, _time) = vfile.stat();
        let st_size = self.file_size();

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
        let time_info = self.file_meta.inode.time_info();
        let atime = time_info.access_time.into_ticks();
        let mtime = time_info.modify_time.into_ticks();
        let ctime = time_info.create_time.into_ticks();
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
    fn name(&self) -> String {
        self.file_meta.inode.name()
    }

    fn set_cloexec(&self) {
        *self.file_meta.inode.inode_meta().unwrap().available.lock() = false;
    }

    fn truncate(&self, new_length: usize) {
        let file = self.file();
        #[cfg(not(feature = "no-page-cache"))]
        {
            let _ = self.file_meta.inode.set_file_size(new_length);
        }
        file.modify_size(new_length);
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
        let file_size = self.file_size();
        if offset + data.len() > file_size {
            let _ = self.inode().unwrap().set_file_size(offset + data.len());
        }
        file.write_at(offset, data)
    }

    fn inode(&self) -> Result<Arc<dyn Inode>, Errno> {
        Ok(self.file_meta().unwrap().inode.clone())
    }

    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }

    fn set_time(&self, time_info: InodeTime) -> Result<(), Errno> {
        self.file_meta().unwrap().inode.set_time_info(time_info)
    }

    fn set_flags(&self, flags: OpenFlags) -> Result<(), Errno> {
        *self.file_meta().unwrap().flags.lock() = flags;
        Ok(())
    }

    fn file_size(&self) -> usize {
        self.file_meta().unwrap().inode.file_size()
    }

    fn r_ready(&self) -> bool {
        true
    }

    fn w_ready(&self) -> bool {
        true
    }

    fn path(&self) -> AbsolutePath {
        self.file_meta().unwrap().inode.path()
    }

    fn fid(&self) -> u64 {
        self.file_meta().unwrap().inode.fid()
    }
}
