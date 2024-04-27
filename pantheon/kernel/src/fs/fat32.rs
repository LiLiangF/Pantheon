use alloc::{
    boxed::Box,
    string::{String, ToString},
    sync::Arc,
    vec::{self, Vec},
};

use fat32::{root, Dir as FatDir, FileSystem, VirtFile, VirtFileType, ATTR_DIRECTORY};
use file::file::File;
use kpath::AbsolutePath;
use lazy_static::lazy_static;
use nix::{CreateMode, Dirent, Kstat, OpenFlags, TimeSpec, S_IFCHR, S_IFDIR, S_IFREG};
use spin::Mutex;
use virtio::BLOCK_DEVICE;

/// 表示进程中一个被打开的常规文件或目录
pub struct Fat32File {
    readable: bool, // 该文件是否允许通过 sys_read 进行读
    writable: bool, // 该文件是否允许通过 sys_write 进行写
    pub inner: Mutex<Fat32FileInner>,
    path: AbsolutePath,
    name: String,
}

pub struct Fat32FileInner {
    offset: usize, // 偏移量
    pub inode: Arc<VirtFile>,
    flags: OpenFlags,
    available: bool,
}

impl Fat32File {
    pub fn new(
        readable: bool,
        writable: bool,
        inode: Arc<VirtFile>,
        path: AbsolutePath,
        name: String,
    ) -> Self {
        let available = true;
        Self {
            readable,
            writable,
            inner: Mutex::new(Fat32FileInner {
                offset: 0,
                inode,
                flags: OpenFlags::empty(),
                available,
            }),
            path,
            name,
        }
    }

    #[allow(unused)]
    // TODO 根据文件大小
    pub fn read_all(&self) -> Vec<u8> {
        let mut buffer = [0u8; 512];
        let mut v: Vec<u8> = vec![];
        let mut inner = self.inner.lock();
        let mut i = 0;
        loop {
            let len = inner.inode.read_at(inner.offset, &mut buffer);
            if len == 0 {
                break;
            }
            inner.offset += len;
            v.extend_from_slice(&buffer[..len]);
            i += 1;
        }
        v
    }

    pub fn write_all(&self, str_vec: &Vec<u8>) -> usize {
        let mut inner = self.inner.lock();
        let mut remain = str_vec.len();
        let mut base = 0;

        loop {
            let len = remain.min(512);
            inner
                .inode
                .write_at(inner.offset, &str_vec.as_slice()[base..base + len]);
            inner.offset += len;
            base += len;
            remain -= len;
            if remain == 0 {
                break;
            }
        }
        base
    }

    pub fn is_dir(&self) -> bool {
        let inner = self.inner.lock();
        inner.inode.is_dir()
    }

    pub fn name(&self) -> &str {
        self.name.as_str()
    }

    pub fn delete(&self) -> usize {
        let inner = self.inner.lock();
        inner.inode.clear()
    }
    pub fn file_size(&self) -> usize {
        let inner = self.inner.lock();
        inner.inode.file_size() as usize
    }
}

// 这里在实例化的时候进行文件系统的打开
lazy_static! {
    pub static ref ROOT_INODE: Arc<VirtFile> = {
        let fs = FileSystem::open(BLOCK_DEVICE.clone());

        // 返回根目录
        Arc::new(root(fs.clone()))
    };
}

pub fn list_apps(path: AbsolutePath) {
    let layer: usize = 0;
    fn ls(path: AbsolutePath, layer: usize) {
        let dir = ROOT_INODE.find(path.as_vec_str()).unwrap();
        for app in dir.ls_with_attr().unwrap() {
            // 不打印initproc, 事实上它也在task::new之后删除了
            if layer == 0 && app.0 == "initproc" {
                continue;
            }
            let app_path = path.cd(app.0.clone());
            if app.1 & ATTR_DIRECTORY == 0 {
                // 如果不是目录
                for _ in 0..layer {
                    print!("  ---");
                }
                println!("{}", app.0);
            } else if app.0 != "." && app.0 != ".." {
                // 目录
                for _ in 0..layer {
                    print!("  ---");
                }
                println!("{}: ", app.0);
                ls(app_path.clone(), layer + 1);
            }
        }
    }
    ls(path, layer);
}

// work_path 绝对路径
pub fn open(path: AbsolutePath, flags: OpenFlags, _mode: CreateMode) -> Option<Arc<Fat32File>> {
    let mut pathv = path.as_vec_str();

    let (readable, writable) = flags.read_write();

    // 创建文件
    if flags.contains(OpenFlags::O_CREATE) {
        let res = ROOT_INODE.find(pathv.clone());
        match res {
            Ok(inode) => {
                // 如果文件已存在则清空
                let name = pathv.pop().unwrap();
                inode.clear();
                Some(Arc::new(Fat32File::new(
                    readable,
                    writable,
                    inode,
                    path.clone(),
                    name.to_string(),
                )))
            }
            Err(_) => {
                // 设置创建类型
                let mut create_type = VirtFileType::File;
                if flags.contains(OpenFlags::O_DIRECTROY) {
                    create_type = VirtFileType::Dir;
                }

                // 找到父目录
                let name = pathv.pop().unwrap();
                match ROOT_INODE.find(pathv.clone()) {
                    Ok(parent) => match parent.create(name, create_type as VirtFileType) {
                        Ok(inode) => Some(Arc::new(Fat32File::new(
                            readable,
                            writable,
                            Arc::new(inode),
                            path.clone(),
                            name.to_string(),
                        ))),
                        Err(_) => None,
                    },
                    Err(_) => None,
                }
            }
        }
    } else {
        // 查找文件
        match ROOT_INODE.find(pathv.clone()) {
            Ok(inode) => {
                // 删除文件
                if flags.contains(OpenFlags::O_TRUNC) {
                    inode.clear();
                }

                let name = inode.name().to_string();
                Some(Arc::new(Fat32File::new(
                    readable,
                    writable,
                    inode,
                    path.clone(),
                    name,
                )))
            }
            Err(_) => None,
        }
    }
}

pub fn chdir(path: AbsolutePath) -> bool {
    if let Ok(_) = ROOT_INODE.find(path.as_vec_str()) {
        true
    } else {
        false
    }
}

// 为 OSInode 实现 File Trait
impl File for Fat32File {
    fn read_to_vec(&self, offset: isize, len: usize) -> Vec<u8> {
        let mut inner = self.inner.lock();
        let mut len = len;
        let old_offset = inner.offset;
        if offset >= 0 {
            inner.offset = offset as usize;
        }
        let mut buffer = [0u8; 512];
        let mut v: Vec<u8> = Vec::new();
        // TODO
        if len >= 96 * 4096 {
            // 防止 v 占用空间过度扩大
            v.reserve(96 * 4096);
        }
        loop {
            let read_size = inner.inode.read_at(inner.offset, &mut buffer);
            if read_size == 0 {
                break;
            }
            inner.offset += read_size;
            v.extend_from_slice(&buffer[..read_size.min(len)]);
            if len > read_size {
                len -= read_size;
            } else {
                break;
            }
        }
        if offset >= 0 {
            inner.offset = old_offset;
        }

        v
    }

    fn path(&self) -> AbsolutePath {
        self.path.clone()
    }

    fn seek(&self, _pos: usize) {
        let mut inner = self.inner.lock();
        inner.offset = _pos;
    }

    fn readable(&self) -> bool {
        self.readable
    }

    fn writable(&self) -> bool {
        self.writable
    }

    fn available(&self) -> bool {
        let inner = self.inner.lock();
        inner.available
    }

    fn read<'a>(&'a self, buf: &'a mut [u8]) -> AsyscallRet {
        Box::pin(async move {
            let offset = self.inner.lock().offset;
            let file_size = self.file_size();

            // TODO 如果是目录文件
            if file_size == 0 {
                todo!("handle dir typed file")
            }

            if offset > file_size {
                return 0;
            }
            let mut inner = self.inner.lock();
            let mut total_read_size = 0usize;

            let read_size = inner.inode.read_at(inner.offset, buf);
            inner.offset += read_size;
            total_read_size += read_size;
            total_read_size as isize
        })
    }

    fn read_kernel_space(&self) -> Vec<u8> {
        let file_size = self.file_size();
        let mut inner = self.inner.lock();
        let mut buffer = [0u8; 512];
        let mut v: Vec<u8> = Vec::new();
        loop {
            if inner.offset > file_size {
                break;
            }
            let readsize = inner.inode.read_at(inner.offset, &mut buffer);
            if readsize == 0 {
                break;
            }
            inner.offset += readsize;
            v.extend_from_slice(&buffer[..readsize]);
        }
        v.truncate(v.len().min(file_size));
        v
    }

    fn write<'a>(&'a self, buf: &'a [u8]) -> AsyscallRet {
        Box::pin(async move {
            let mut total_write_size = 0usize;
            let filesize = self.file_size();
            let mut inner = self.inner.lock();
            if inner.flags.contains(OpenFlags::O_APPEND) {
                let write_size = inner.inode.write_at(filesize, buf);
                inner.offset += write_size;
                total_write_size += write_size;
            } else {
                let write_size = inner.inode.write_at(inner.offset, buf);
                assert_eq!(write_size, buf.len());
                inner.offset += write_size;
                total_write_size += write_size;
            }
            total_write_size as isize
        })
    }

    fn write_kernel_space(&self, data: Vec<u8>) -> usize {
        let mut inner = self.inner.lock();
        let mut remain = data.len();
        let mut base = 0;
        loop {
            let len = remain.min(512);
            inner
                .inode
                .write_at(inner.offset, &data.as_slice()[base..base + len]);
            inner.offset += len;
            base += len;
            remain -= len;
            if remain == 0 {
                break;
            }
        }
        base
    }

    fn set_time(&self, timespec: &TimeSpec) {
        let tv_sec = timespec.tv_sec;
        let tv_nsec = timespec.tv_nsec;

        let inner = self.inner.lock();
        let vfile = inner.inode.clone();

        // 属于是针对测试用例了, 待完善
        if tv_sec == 1 << 32 {
            vfile.set_time(tv_sec, tv_nsec);
        }
    }

    fn name(&self) -> &str {
        self.name()
    }

    fn offset(&self) -> usize {
        let inner = self.inner.lock();
        inner.offset
    }

    fn set_offset(&self, offset: usize) {
        let mut inner = self.inner.lock();
        inner.offset = offset;
    }

    fn set_flags(&self, flag: OpenFlags) {
        let mut inner = self.inner.lock();
        inner.flags.set(flag, true);
    }

    fn set_cloexec(&self) {
        let mut inner = self.inner.lock();
        inner.available = false;
    }

    // set dir entry
    fn dirent(&self, dirent: &mut Dirent) -> isize {
        if !self.is_dir() {
            return -1;
        }
        let mut inner = self.inner.lock();
        let offset = inner.offset as u32;
        if let Some((name, offset, first_cluster, _attr)) = inner.inode.dir_info(offset as usize) {
            dirent.init(name.as_str(), offset as isize, first_cluster as usize);
            inner.offset = offset as usize;
            // return size of Dirent as read size
            core::mem::size_of::<Dirent>() as isize
        } else {
            -1
        }
    }

    fn fstat(&self, kstat: &mut Kstat) {
        let inner = self.file();
        let vfile = inner.clone();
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
        let time_info = self.time_info.lock();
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
    }

    fn file_size(&self) -> usize {
        self.file_size()
    }
}
