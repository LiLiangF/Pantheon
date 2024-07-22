pub const AT_FDCWD: isize = -100;

pub const TCGETS: usize = 0x5401;
pub const TCSETS: usize = 0x5402;
pub const TIOCGPGRP: usize = 0x540f;
pub const TIOCSPGRP: usize = 0x5410;
pub const TIOCGWINSZ: usize = 0x5413;
pub const RTC_RD_TIME: usize = 0xffffffff80247009; // 这个值还需考量

bitflags! {
    #[derive(PartialEq, Eq, Debug)]
    pub struct FcntlFlags:usize{
        const F_DUPFD = 0;
        const F_GETFD = 1;
        const F_SETFD = 2;
        const F_GETFL = 3;
        const F_SETFL = 4;
        const F_GETLK = 5;
        const F_SETLK = 6;
        const F_SETLKW = 7;
        const F_SETOWN = 8;
        const F_GETOWN = 9;
        const F_SETSIG = 10;
        const F_GETSIG = 11;
        const F_SETOWN_EX = 15;
        const F_GETOWN_EX = 16;
        const F_GETOWNER_UIDS = 17;

        // 发现 F_UNLCK = 2 , 这个标记分类待研究
        const F_DUPFD_CLOEXEC = 1030;
    }


    /// fcntl flags
    #[derive(PartialEq, Eq, Debug)]
    pub struct FcntlArgFlags: u32 {
        const FD_CLOEXEC = 1;
        const AT_EMPTY_PATH = 1 << 0;
        const AT_SYMLINK_NOFOLLOW = 1 << 8;
        const AT_EACCESS = 1 << 9;
        const AT_NO_AUTOMOUNT = 1 << 11;
        const AT_DUMMY = 1 << 12;
    }
}

pub const UTIME_NOW: u64 = 0x3fffffff;
pub const UTIME_OMIT: u64 = 0x3ffffffe;

bitflags! {
    #[derive(PartialEq, Eq)]
    pub struct SeekFlags: usize {
        const SEEK_SET = 0;   // 参数 offset 即为新的读写位置
        const SEEK_CUR = 1;   // 以目前的读写位置往后增加 offset 个位移量
        const SEEK_END = 2;   // 将读写位置指向文件尾后再增加 offset 个位移量
    }
}

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct Statfs {
    pub f_type: u64,
    pub f_bsize: u64,
    pub f_blocks: u64,
    pub f_bfree: u64,
    pub f_bavail: u64,
    pub f_files: u64,
    pub f_ffree: u64,
    pub f_fsid: u64,
    pub f_namelen: u64,
    pub f_frsize: u64,
    pub f_flag: u64,
    pub f_spare: [u64; 4],
}
impl Statfs {
    // TODO
    pub fn new() -> Self {
        Self {
            f_type: 1,
            f_bsize: 512,
            f_blocks: 12345,
            f_bfree: 1234,
            f_bavail: 123,
            f_files: 1000,
            f_ffree: 100,
            f_fsid: 1,
            f_namelen: 123,
            f_frsize: 4096,
            f_flag: 123,
            f_spare: [0; 4],
        }
    }
    pub fn as_bytes(&self) -> &[u8] {
        let size = core::mem::size_of::<Self>();
        unsafe { core::slice::from_raw_parts(self as *const _ as usize as *const u8, size) }
    }
}

pub const NAME_LIMIT: usize = 64;

/// File information stored in directory entries
#[repr(C)]
#[derive(Debug)]
pub struct Dirent {
    d_ino: usize,             // inode number
    d_off: isize,             // offset from 0 to next dirent
    d_reclen: u16,            // length of this dirent
    d_type: u8,               // file type
    d_name: [u8; NAME_LIMIT], // file name (null-terminated)
}
impl Dirent {
    pub fn new() -> Self {
        Self {
            d_ino: 0,
            d_off: 0,
            d_reclen: core::mem::size_of::<Self>() as u16,
            d_type: 0,
            d_name: [0; NAME_LIMIT],
        }
    }
    pub fn init(&mut self, name: &str, offset: isize, first_clu: usize, attr: u8) {
        self.d_ino = first_clu;
        self.d_off = offset;
        self.fill_name(name);
        self.d_type = attr;
    }
    fn fill_name(&mut self, name: &str) {
        let len = name.len().min(NAME_LIMIT);
        let name_bytes = name.as_bytes();
        for i in 0..len {
            self.d_name[i] = name_bytes[i];
        }
        self.d_name[len] = 0;
    }
    pub fn as_bytes(&self) -> &[u8] {
        let size = core::mem::size_of::<Self>();
        unsafe { core::slice::from_raw_parts(self as *const _ as usize as *const u8, size) }
    }
}

bitflags! {
    #[derive(Debug, Clone, Copy)]
    pub struct OpenFlags: u32 {
        // TODO do not use 0
        const O_RDONLY    = 0;
        const O_WRONLY    = 1 << 0;
        const O_RDWR      = 1 << 1;
        const O_CREATE    = 1 << 6;
        const O_EXCL      = 1 << 7;
        const O_TRUNC     = 1 << 9;
        const O_APPEND    = 1 << 10;
        const O_NONBLOCK  = 1 << 11;
        const O_LARGEFILE = 1 << 15;
        const O_DIRECTROY = 1 << 16;
        const O_NOFOLLOW  = 1 << 17;
        const O_CLOEXEC   = 1 << 19;
    }

    /// User group read and write permissions
    #[derive(Debug)]
    pub struct CreateMode: u32 {
        const S_ISUID  = 0o4000;
        const S_ISGID  = 0o2000;
        const S_ISVTX  = 0o1000;

        const S_IRWXU  = 0o700;
        const S_IRUSR  = 0o400;
        const S_IWUSR  = 0o200;
        const S_IXUSR  = 0o100;

        const S_IRWXG  = 0o070;
        const S_IRGRP  = 0o040;
        const S_IWGRP  = 0o020;
        const S_IXGRP  = 0o010;

        const S_IRWXO  = 0o007;
        const S_IROTH  = 0o004;
        const S_IWOTH  = 0o002;
        const S_IXOTH  = 0o001;
    }
}
impl OpenFlags {
    pub fn read_write(&self) -> (bool, bool) {
        if self.is_empty() {
            (true, false)
        } else if self.contains(Self::O_WRONLY) {
            (false, true)
        } else {
            (true, true)
        }
    }
}

use alloc::vec::Vec;

use crate::TimeVal;

pub struct FdSet {
    fd_list: [u64; 16],
}

impl FdSet {
    pub fn new() -> Self {
        Self { fd_list: [0; 16] }
    }

    fn check_fd(fd: usize) -> bool {
        if fd < 1024 {
            return true;
        } else {
            return false;
        }
    }

    pub fn set_fd(&mut self, fd: usize) {
        if Self::check_fd(fd) {
            let index = fd >> 8; // fd/64
            let offset = fd - (index << 8); // fd%64
            self.fd_list[index] |= 1 << offset;
        }
    }

    pub fn clear_fd(&mut self, fd: usize) {
        // TODO wrong implement
        if Self::check_fd(fd) {
            let index = fd >> 8;
            let offset = fd - (index << 8);
            self.fd_list[index] &= (0 << offset) & 0xFFFFFFFFFFFFFFFF;
        }
    }

    pub fn clear_all(&mut self) {
        for i in 0..16 {
            self.fd_list[i] = 0;
        }
    }

    pub fn count(&mut self) -> usize {
        let fd_vec = self.get_fd_vec();
        fd_vec.len()
    }

    pub fn get_fd_vec(&self) -> Vec<usize> {
        let mut fd_v = Vec::new();
        for i in 0..16 {
            let mut tmp = self.fd_list[i];
            for off in 0..64 {
                let fd_bit = tmp & 1;
                if fd_bit == 1 {
                    fd_v.push((i << 8) + off); // index*64 + offset
                }
                tmp = tmp >> 1;
            }
        }
        fd_v
    }

    pub fn as_bytes(&self) -> &[u8] {
        let size = core::mem::size_of::<Self>();
        unsafe { core::slice::from_raw_parts(self as *const _ as usize as *const u8, size) }
    }

    pub fn as_bytes_mut(&mut self) -> &mut [u8] {
        let size = core::mem::size_of::<Self>();
        unsafe { core::slice::from_raw_parts_mut(self as *mut _ as usize as *mut u8, size) }
    }
}

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct PollFd {
    /// File descriptor
    pub fd: u32,
    /// Requested events
    pub events: PollEvent,
    /// Returned events
    pub revents: PollEvent,
}

bitflags! {
    /// Event types that can be polled for.
    ///
    /// These bits may be set in `events`(see `ppoll()`) to indicate the interesting event types;
    ///
    /// they will appear in `revents` to indicate the status of the file descriptor.
    #[derive(Debug, Clone, Copy)]
    pub struct PollEvent:u16 {
    /// There is data to read.
    const POLLIN = 0x001;
    /// There is urgent data to read.
    const POLLPRI = 0x002;
    /// Writing now will not block.
    const POLLOUT = 0x004;

    // These values are defined in XPG4.2.
    /// Normal data may be read.
    const POLLRDNORM = 0x040;
    /// Priority data may be read.
    const POLLRDBAND = 0x080;
    /// Writing now will not block.
    const POLLWRNORM = 0x100;
    /// Priority data may be written.
    const POLLWRBAND = 0x200;


    /// Linux Extension.
    const POLLMSG = 0x400;
    /// Linux Extension.
    const POLLREMOVE = 0x1000;
    /// Linux Extension.
    const POLLRDHUP = 0x2000;

    /* Event types always implicitly polled for.
    These bits need not be set in `events',
    but they will appear in `revents' to indicate the status of the file descriptor.*/

    /// Implicitly polled for only.
    /// Error condition.
    const POLLERR = 0x008;
    /// Implicitly polled for only.
    /// Hung up.
    const POLLHUP = 0x010;
    /// Implicitly polled for only.
    /// Invalid polling request.
    const POLLNVAL = 0x020;
    }
}

#[derive(Debug, Clone, Copy)]
pub struct InodeTime {
    pub create_time: TimeVal,
    pub access_time: TimeVal,
    pub modify_time: TimeVal,
}
#[allow(unused)]
impl InodeTime {
    pub fn empty() -> Self {
        Self {
            access_time: TimeVal::new(),
            modify_time: TimeVal::new(),
            create_time: TimeVal::new(),
        }
    }
    /// Set the inode time's create time.
    pub fn set_create_time(&mut self, create_time: TimeVal) {
        self.create_time = create_time;
    }
    /// Get a reference to the inode time's create time.
    pub fn create_time(&self) -> &TimeVal {
        &self.create_time
    }
    /// Set the inode time's access time.
    pub fn set_access_time(&mut self, access_time: TimeVal) {
        self.access_time = access_time;
    }
    /// Get a reference to the inode time's access time.
    pub fn access_time(&self) -> &TimeVal {
        &self.access_time
    }
    /// Set the inode time's modify time.
    pub fn set_modify_time(&mut self, modify_time: TimeVal) {
        self.modify_time = modify_time;
    }
    /// Get a reference to the inode time's modify time.
    pub fn modify_time(&self) -> &TimeVal {
        &self.modify_time
    }
}

pub const S_IFDIR: u32 = 0o0040000;
pub const S_IFCHR: u32 = 0o0020000;
pub const S_IFBLK: u32 = 0o0060000;
pub const S_IFREG: u32 = 0o0100000;
pub const S_IFIFO: u32 = 0o0010000;
pub const S_IFLNK: u32 = 0o0120000;
pub const S_IFSOCK: u32 = 0o0140000;

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct Kstat {
    st_dev: u64,     // 包含文件的设备 ID
    pub st_ino: u64, // 索引节点号
    st_mode: u32,    // 文件类型和模式
    st_nlink: u32,   // 硬链接数
    st_uid: u32,     // 所有者的用户 ID
    st_gid: u32,     // 所有者的组 ID
    st_rdev: u64,    // 设备 ID(如果是特殊文件)
    __pad: u64,
    st_size: i64,    // 总大小, 以字节为单位
    st_blksize: i32, // 文件系统 I/O 的块大小
    __pad2: i32,
    st_blocks: u64,     // 分配的 512B 块数
    st_atime_sec: i64,  // 上次访问时间
    st_atime_nsec: i64, // 上次访问时间(纳秒精度)
    st_mtime_sec: i64,  // 上次修改时间
    st_mtime_nsec: i64, // 上次修改时间(纳秒精度)
    st_ctime_sec: i64,  // 上次状态变化的时间
    st_ctime_nsec: i64, // 上次状态变化的时间(纳秒精度)
    __unused: [u32; 2],
}

impl Kstat {
    pub fn new() -> Self {
        Self {
            st_dev: 0,
            st_ino: 0 as u64,
            st_mode: 0,
            st_nlink: 0,
            st_uid: 0,
            st_gid: 0,
            st_rdev: 0,
            __pad: 0,
            st_size: 0,
            st_blksize: 0,
            __pad2: 0,
            st_blocks: 0,
            st_atime_sec: 0,
            st_atime_nsec: 0,
            st_mtime_sec: 0,
            st_mtime_nsec: 0,
            st_ctime_sec: 0,
            st_ctime_nsec: 0,
            __unused: [0; 2],
        }
    }

    pub fn init(
        &mut self,
        st_size: i64,
        st_blksize: i32,
        st_blocks: u64,
        st_ino: u64,
        st_mode: u32,
        st_atime_sec: i64,
        st_mtime_sec: i64,
        st_ctime_sec: i64,
    ) {
        self.st_nlink = 1;
        self.st_ino = st_ino;
        self.st_size = st_size;
        self.st_blksize = st_blksize;
        self.st_blocks = st_blocks;
        self.st_mode = st_mode;
        self.st_atime_sec = st_atime_sec;
        self.st_mtime_sec = st_mtime_sec;
        self.st_ctime_sec = st_ctime_sec;
    }

    pub fn as_bytes(&self) -> &[u8] {
        let size = core::mem::size_of::<Self>();
        unsafe { core::slice::from_raw_parts(self as *const _ as usize as *const u8, size) }
    }
}

pub const RLIMIT_CPU: u32 = 0; // CPU 使用时间的最大量
pub const RLIMIT_FSIZE: u32 = 1; // 可以创建的文件的最大大小
pub const RLIMIT_DATA: u32 = 2; // 程序的数据段的最大字节长度
pub const RLIMIT_STACK: u32 = 3; // 栈的最大字节长度
pub const RLIMIT_CORE: u32 = 4; // 核心文件的最大字节长度
pub const RLIMIT_RSS: u32 = 5; // 最大驻留集大小
pub const RLIMIT_NPROC: u32 = 6; // 用户可以拥有的最大进程数
pub const RLIMIT_NOFILE: u32 = 7; // 用户可以打开的最大文件数
pub const RLIMIT_MEMLOCK: u32 = 8; // 用户可以锁定的最大内存量
pub const RLIMIT_AS: u32 = 9; // 进程的最大地址空间字节长度
pub const RLIMIT_LOCKS: u32 = 10; // 用户可以拥有的最大文件锁数
pub const RLIMIT_SIGPENDING: u32 = 11; // 用户可以排队的最大信号数
pub const RLIMIT_MSGQUEUE: u32 = 12; // 用户可以为 POSIX 消息队列分配的最大字节长度
pub const RLIMIT_NICE: u32 = 13; // 用户可以设置的最大 nice 值
pub const RLIMIT_RTPRIO: u32 = 14; // 用户可以设置的最大实时优先级
pub const RLIMIT_RTTIME: u32 = 15; // 用户可以消耗的最大实时 CPU 时间

bitflags! {
    pub struct FaccessatMode: u32 {
        const F_OK = 0;
        const R_OK = 4;
        const W_OK = 2;
        const X_OK = 1;
    }
    pub struct FaccessatFlags: u32 {
        const AT_SYMLINK_NOFOLLOW = 0x100;
        const AT_EACCESS = 0x200;
    }
}
