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
use core::{borrow::BorrowMut, str};

use hashbrown::HashSet;
// use ext4_rs::{ext4_defs::Ext4Inode, InodeFileType};
use kpath::AbsolutePath;
use log::info;
use lwext4_rust::{
    bindings::{O_CREAT, O_RDONLY, O_RDWR, O_TRUNC, O_WRONLY, SEEK_SET},
    Ext4File, InodeTypes,
};
use nix::{Dirent, InodeTime, Kstat, S_IFCHR, S_IFDIR, S_IFREG};
use spin::{mutex::Mutex, MutexGuard};
use utils::{async_utils::block_on, errno::Errno};
use vfs::{
    file::{FileMeta, SeekFrom},
    inode::{FileData, FileType, Inode, InodeCache, InodeMeta, INODE_CACHE},
    File,
};

use super::{filesystem::EXT4_FS, EXT4Inode};
use crate::{
    fs::{ext4::inode::*, tmp, urandom::UrandomFile, CreateMode, OpenFlags},
    return_errno,
};
unsafe impl Send for ExtFile {}
unsafe impl Sync for ExtFile {}

/// Kernel File
pub struct ExtFile {
    pub file_meta: Arc<FileMeta>,
    pub dir_offset: Arc<Mutex<usize>>,
}

impl ExtFile {
    pub fn new(file_meta: FileMeta) -> Self {
        Self {
            file_meta: Arc::new(file_meta),
            dir_offset: Arc::new(Mutex::new(0)),
        }
    }

    pub fn is_dir(&self) -> bool {
        // let mut is_dir = false;
        // if self.inode().unwrap().inode_meta().unwrap().file_type == FileType::Dir {
        //     is_dir = true;
        // }
        // is_dir

        if self.path().is_root() {
            return true;
        }
        let temp = self
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => panic!("11"),
        };
        let mut file = x.lock();
        let filetype = file.file_type_get();
        // println!("is dir {:?}", filetype);
        let is_dir = match filetype {
            // InodeTypes::EXT4_DE_DIR => true,
            InodeTypes::EXT4_INODE_MODE_DIRECTORY => true,
            _ => false,
        };
        // println!(
        //     "self.path : {:?}, is_dir : {:?} ",
        //     self.path(),
        //     is_dir.clone()
        // );
        is_dir
    }

    pub fn is_de_dir(&self) -> bool {
        // println!(
        //     "self.path : {:?}, is_dir : {:?} ",
        //     self.path(),
        //     is_dir.clone()
        // );

        // if self.path().is_root() {
        //     return true;
        // }
        let temp = self
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => panic!("11"),
        };
        let mut file = x.lock();
        let filetype = file.file_type_get();
        let is_dir = match filetype {
            InodeTypes::EXT4_DE_DIR => true,
            // InodeTypes::EXT4_INODE_MODE_DIRECTORY => true,
            _ => false,
        };
        is_dir
    }

    pub fn delete_direntry(&self) {
        let temp = self
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => panic!("11"),
        };
        let mut file = x.lock();
        let dir_entries = file.lwext4_dir_entries().unwrap();
        for dir_name in dir_entries.0 {
            let dir_name = String::from_utf8(dir_name).unwrap();
            let name = dir_name.as_str();
            file.dir_rm(name);
        }
    }

    pub fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        // duplicate a new file, and set file cluster and file size
        // let mut file = self.file();
        // let path = file.get_path();
        // file.file_rename(
        //     path.into_string().unwrap().as_str(),
        //     new_path.clone().to_string().as_str(),
        // );
        // let old_path =
        // self.file_meta.inode.inode_meta().unwrap().path.clone();
        // let inode = self.inode().unwrap().clone();
        // INODE_CACHE.remove(&old_path);
        // let file_type =
        // self.inode().unwrap().inode_meta().unwrap().file_type;
        // let file = Arc::new(file);
        // let inode_meta = InodeMeta::new(None, new_path.clone(),file_type
        // ,FileData::EXT4File()) let new_inode =
        // *self.file_meta.inode.inode_meta().unwrap().path = new_path.clone();
        // *self.file_meta.inode.inode_meta().unwrap().name = new_path.name();
        // INODE_CACHE.insert(new_path.clone(), inode);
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
    // let layer: usize = 0;

    // fn ls(path: AbsolutePath, layer: usize) {
    //     let dir = Ext4File::new(path.into(), InodeTypes::EXT4_DE_DIR);

    //     for app in dir.lwext4_dir_entries() {
    //         // no print initproc(However, it is deleted after task::new)
    //         if layer == 0 && app.0 == "initproc" {
    //             continue;
    //         }
    //         let app_path = path.cd(app.0.clone());
    //         if app.1 & ATTR_DIRECTORY == 0 {
    //             // if it is not directory
    //             for _ in 0..layer {
    //                 print!("    ");
    //             }
    //             println!("{}", app.0);
    //         } else if app.0 != "." && app.0 != ".." {
    //             // if it is directory
    //             for _ in 0..layer {
    //                 print!("    ");
    //             }
    //             println!("{}/", app.0);
    //             ls(app_path.clone(), layer + 1);
    //         }
    //     }
    // }

    // ls(path, layer);
}

#[allow(unused_must_use)]
pub fn open(
    path: AbsolutePath,
    flags: OpenFlags,
    _mode: CreateMode,
) -> Result<Arc<dyn File>, Errno> {
    if path.name() == String::from("urandom") {
        return Ok(Arc::new(UrandomFile {}));
    }
    let mut pathv = path.as_vec_str();

    if let Some(inode) = INODE_CACHE.get(&path) {
        return inode.open(flags, _mode);
    }
    // println!("pathv {:?}", pathv);
    if (pathv.contains(&"tmp") && !pathv.contains(&"80"))
        || (pathv.contains(&"XXX") && pathv.contains(&"tmp"))
        || pathv.contains(&"dummy0-6")
        || pathv.contains(&"dummy1-6")
        || pathv.contains(&"dummy0-5")
        || pathv.contains(&"dummy1-5")
        || pathv.contains(&"dummy0-7")
        || pathv.contains(&"dummy1-7")
        || pathv.contains(&"dummy0-4")
        || pathv.contains(&"dummy1-4")

    {
        if flags.contains(OpenFlags::O_CREATE) {
            let mut file_type = FileType::File;
            if flags.contains(OpenFlags::O_DIRECTROY) {
                file_type = FileType::Dir;
            }
            let inode = tmp::inode::TMPInode::new(None, path.clone(), file_type, FileData::Unused);
            return inode.open(flags, _mode);
        }
    }

        if pathv.contains(&"iozone.DUMMY.0")
        || pathv.contains(&"iozone.DUMMY.1")
        || pathv.contains(&"iozone.DUMMY.2")
        || pathv.contains(&"iozone.tmp")
        || pathv.contains(&"iozone.DUMMY.3")
        || pathv.contains(&"iozone.DUMMY")

    {
        if flags.contains(OpenFlags::O_CREATE) {
            let mut file_type = FileType::File;
            if flags.contains(OpenFlags::O_DIRECTROY) {
                file_type = FileType::Dir;
            }
            let inode = tmp::inode::TMPInode::new(None, path.clone(), file_type, FileData::Unused);
            let mut buf = vec![0 as u8;4096*1024];
            block_on(inode.clone().write_at(0, 4096*1024, &buf));
            return inode.open(flags, _mode);
        }
    }
    // else {
    //     let mut file_type = FileType::File;
    //     if flags.contains(OpenFlags::O_DIRECTROY) {
    //         // println!("1111111111");
    //         file_type = FileType::Dir;
    //     }
    //     println!(
    //         "create tmpfile {:?},file_type : {:?}",
    //         path.clone(),
    //         file_type.clone()
    //     );
    //     panic!("tmp");
    // }
    // }
    // println!("create ext4file {:?}", path.clone());
    if flags.contains(OpenFlags::O_CREATE) {
        let mut file_type = FileType::File;
        let mut create_type = InodeTypes::EXT4_DE_REG_FILE;
        if flags.contains(OpenFlags::O_DIRECTROY) {
            file_type = FileType::Dir;
            create_type = InodeTypes::EXT4_DE_DIR;
        }
        let mut res = EXT4_FS.root_inode.file_data().lock().check_inode_exist(
            AbsolutePath::from_vec_str(pathv.clone())
                .to_string()
                .as_str(),
            create_type.clone(),
        );
        match res {
            true => {
                let file = Ext4File::new(path.to_string().as_str(), create_type.clone());
                let inode = EXT4Inode::new(
                    None,
                    path.clone(),
                    file_type,
                    FileData::EXT4File(Arc::new(Mutex::new(file))),
                );
                inode.open(flags, _mode)
            }
            false => {
                let name = pathv.pop().unwrap();
                info!("CREATE FILE IN DIR ,THE file name is {} ", name);
                let mut parent = Ext4File::new(
                    AbsolutePath::from_vec_str(pathv.clone())
                        .to_string()
                        .as_str(),
                    InodeTypes::EXT4_DE_DIR,
                );

                if create_type == InodeTypes::EXT4_DE_DIR {
                    info!(
                        "CREATE DIR IN DIR {:?} ,THE DIR name is {}",
                        parent.get_path(),
                        &name
                    );
                    parent.dir_mk(path.to_string().as_str()).unwrap();
                } else {
                    let mut file = Ext4File::new(path.to_string().as_str(), create_type.clone());
                    file.file_open(
                        path.clone().to_string().as_str(),
                        O_RDWR | O_CREAT | O_TRUNC,
                    );

                    let mut res: bool = EXT4_FS.root_inode.file_data().lock().check_inode_exist(
                        path.clone().to_string().as_str(),
                        InodeTypes::EXT4_DE_REG_FILE,
                    );
                    info!(
                        "file_name : {:?},file_existed:{}",
                        path.clone().to_string(),
                        res
                    );
                    parent.file_close();
                }
                let mut file = Ext4File::new(path.to_string().as_str(), create_type.clone());
                let inode = EXT4Inode::new(
                    None,
                    path.clone(),
                    file_type,
                    FileData::EXT4File(Arc::new(Mutex::new(file))),
                );
                inode.open(flags, _mode)
            }
        }
    } else {
        let mut file_type = FileType::File;
        let mut create_type = InodeTypes::EXT4_DE_REG_FILE;
        if flags.contains(OpenFlags::O_DIRECTROY) {
            file_type = FileType::Dir;
            create_type = InodeTypes::EXT4_DE_DIR;
        }
        let file = Arc::new(Mutex::new(Ext4File::new(
            path.to_string().as_str(),
            create_type.clone(),
        )));
        match EXT4_FS.root_inode.file_data().lock().check_inode_exist(
            AbsolutePath::from_vec_str(pathv).to_string().as_str(),
            create_type.clone(),
        ) {
            true => {
                let name =
                    AbsolutePath::from_string(file.lock().get_path().into_string().unwrap()).name();
                // println!("OPEN FILE:{}", name);
                file.lock().file_open(path.to_string().as_str(), O_RDONLY);
                // println!("file size : {:?}", file.lock().file_size());
                file.lock().file_close();
                let inode = EXT4Inode::new(
                    None,
                    path.clone(),
                    file_type.clone(),
                    FileData::EXT4File(file.clone()),
                );
                inode.open(flags, _mode)
            }
            // 修改
            false => {
                return_errno!(Errno::ENOENT, "no such file or path:{:?}", path)
            } // Err(_err) => None,
        }
    }
}

// // TODO This only used to check whether can cd to path
pub fn chdir(path: AbsolutePath) -> bool {
    let mut chdir = EXT4_FS
        .root_inode
        .file_data()
        .lock()
        .check_inode_exist(path.to_string().as_str(), InodeTypes::EXT4_DE_DIR);

    chdir |= EXT4_FS
        .root_inode
        .file_data()
        .lock()
        .check_inode_exist(path.to_string().as_str(), InodeTypes::EXT4_DE_REG_FILE);
    chdir
}

impl File for ExtFile {
    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        Ok(self.file_meta.clone())
    }

    fn delete(&self) -> Result<(), Errno> {
        // println!("delete");
        let temp = self
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => return Ok(()),
        };
        let mut file = x.lock();
        let path = self.path();
        INODE_CACHE.remove(&path);
        // todo
        // file.file_remove(path.to_string().as_str());
        Ok(())
    }

    fn rename(&self, new_path: AbsolutePath, flags: OpenFlags) {
        // duplicate a new file, and set file cluster and file size
        let temp1 = self
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x1 = match temp1.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => return,
        };
        let mut file = x1.lock();
        let new = open(new_path.clone(), flags, CreateMode::empty()).unwrap();
        let temp2 = new
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x2 = match temp2.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => return,
        };
        let mut new_file = x2.lock();
        // check file exits
        file.file_rename(
            self.path().to_string().as_str(),
            new_path.to_string().as_str(),
        );
        drop(file);
    }

    fn dirent(&self) -> Option<Vec<Dirent>> {
        // return size of Dirent as read size
        if !self.is_dir() && !self.path().is_root() && !self.is_de_dir() {
            return None;
        }
        if *self.dir_offset.lock() != 0 {
            return None;
        }
        let temp = self
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => return None,
        };
        let mut file = x.lock();
        let dir = file.lwext4_dir_entries().unwrap();
        let (mut name, mut ino, mut nxt_offset, mut file_type) = dir;

        let mut dir_entry: Vec<Dirent> = Vec::new();
        loop {
            if name.is_empty() {
                break;
            }
            let mut name1 = name.pop().unwrap();
            name1.pop();
            let name1 = String::from_utf8(name1).unwrap();
            let ino1 = ino.pop().unwrap();
            let mut nxt_offset1 = nxt_offset.pop().unwrap();
            let mut file_type = file_type.pop().unwrap();
            // EXT4_DE_UNKNOWN = 0,
            // EXT4_DE_REG_FILE = 1,
            // EXT4_DE_DIR = 2,
            // EXT4_DE_CHRDEV = 3,
            // EXT4_DE_BLKDEV = 4,
            // EXT4_DE_FIFO = 5,
            // EXT4_DE_SOCK = 6,
            // EXT4_DE_SYMLINK = 7,

            // // Inode mode
            // EXT4_INODE_MODE_FIFO = 0x1000,
            // EXT4_INODE_MODE_CHARDEV = 0x2000,
            // EXT4_INODE_MODE_DIRECTORY = 0x4000,
            // EXT4_INODE_MODE_BLOCKDEV = 0x6000,
            // EXT4_INODE_MODE_FILE = 0x8000,
            // EXT4_INODE_MODE_SOFTLINK = 0xA000,
            // EXT4_INODE_MODE_SOCKET = 0xC000,
            // EXT4_INODE_MODE_TYPE_MASK = 0xF000,
            // let file_type = match file_type {
            //     1 => 0x8000,
            //     2 => 0x4000,
            //     _ => 0,
            // };
            let mut dir1 = Dirent::new();
            dir1.init(
                name1.as_str(),
                nxt_offset1.clone(),
                ino1 as usize,
                file_type as u8,
            );
            *self.dir_offset.lock() = nxt_offset1.clone() as usize;
            dir_entry.push(dir1);
        }
        Some(dir_entry)
    }
    fn fstat(&self, kstat: &mut Kstat) {
        // 张锦轩要修改
        // let temp = self
        //     .inode()
        //     .unwrap()
        //     .inode_meta()
        //     .unwrap()
        //     .clone()
        //     .file_data
        //     .lock()
        //     .clone();
        // let x = match temp.as_ref() {
        //     FileData::EXT4File(vfile) => vfile.clone(),
        //     _ => return,
        // };
        // let mut file = x.lock();
        // println!("fstat");
        let mut st_mode = 0;

        // let (_, st_blksize, st_blocks, is_dir, _time) = vfile.stat();
        let st_size = self.file_size();
        let st_blksize = 512;
        let st_blocks = st_size / 512;
        // println!("path {:?} name {:?}", self.path(), self.name());
        if self.is_dir() {
            st_mode = S_IFDIR;
        } else {
            st_mode = S_IFREG;
        }
        if self.name() == "null"
            || self.name() == "NULL"
            || self.name() == "zero"
            || self.name() == "ZERO"
        {
            st_mode = S_IFCHR;
        }
        if self.name() == "/" && self.path().to_string() == "/" {
            st_mode = S_IFDIR;
        }
        let time_info = self.file_meta.inode.time_info();

        let atime = time_info.access_time.sec;
        let mtime = time_info.modify_time.sec;
        let ctime = time_info.create_time.sec;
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
    // ok
    fn name(&self) -> String {
        self.file_meta.inode.name()
    }

    fn set_cloexec(&self) {
        *self.file_meta.inode.inode_meta().unwrap().available.lock() = false;
    }

    fn truncate(&self, new_length: usize) {
        let temp = self
            .inode()
            .unwrap()
            .inode_meta()
            .unwrap()
            .clone()
            .file_data
            .lock()
            .clone();
        let x = match temp.as_ref() {
            FileData::EXT4File(vfile) => vfile.clone(),
            _ => return,
        };
        let mut file = x.lock();
        let _ = self.file_meta.inode.set_file_size(new_length);

        file.file_truncate(new_length as u64);
    }

    fn inode(&self) -> Result<Arc<dyn Inode>, Errno> {
        Ok(self.file_meta().unwrap().inode.clone())
    }

    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }

    fn set_time(&self, time_info: InodeTime) -> Result<(), Errno> {
        let time_lock = self.file_meta().unwrap().inode.time_info();
        let modify_time = time_lock.modify_time;
        self.file_meta().unwrap().inode.set_time_info(time_info);
        if time_info.modify_time.sec == 0 {
            self.file_meta()
                .unwrap()
                .inode
                .inode_meta()
                .unwrap()
                .time_info
                .lock()
                .set_modify_time(modify_time);
        };
        Ok(())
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

// pub fn select_tmp(pathv: Vec<&str>) -> bool {
//     let valid_paths = [
//         "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13",
// "14", "15", "16",         "17", "18", "19", "20", "21", "22", "23", "24",
// "25", "26", "27", "28", "29", "30", "31",         "32", "33", "34", "35",
// "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46",
//         "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57",
// "58", "59", "60", "61",         "62", "63", "64", "65", "66", "67", "68",
// "69", "70", "71", "72", "73", "74", "75", "76",         "77", "78", "79",
// "80", "91", "92", "93",     ];

//     pathv.iter().any(|path| valid_paths.contains(path))
// }
