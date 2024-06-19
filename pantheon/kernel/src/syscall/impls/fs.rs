//! 文件相关的系统调用

use alloc::{string::ToString, sync::Arc, vec::Vec};
use core::mem::size_of;

use log::{debug, info, warn};
use nix::{CreateMode, Dirent, FcntlFlags, Kstat, OpenFlags, RTC_RD_TIME, TIOCSPGRP};
use utlis::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};
use vfs::File;

use crate::{
    fs::{
        fat32::{chdir, open},
        fdtable::{self, FD_LIMIT},
        mount::MNT_TABLE,
        pipe::make_pipe,
        stdio::Stdin,
    },
    kmm::{translated_bytes_buffer, translated_str},
    return_errno,
    task::{
        processor::{current_user_token, take_current_task},
        task::Task,
    },
};

const AT_FDCWD: isize = -100;

/// #define SYS_getcwd 17
///
/// 功能：获取当前工作目录；
///
/// 输入：
///
/// - char *buf：一块缓存区，用于保存当前工作目录的字符串。当buf设为NULL，
///   由系统来分配缓存区。
/// - size：buf 缓存区的大小。
///
/// 返回值：
///
/// - 成功：返回当前工作目录的字符串的指针。
/// - 失败：则返回NULL。
///
/// ```c
/// char *buf, size_t size;
/// long ret = syscall(SYS_getcwd, buf, size);
/// ```
pub fn sys_getcwd(buf: *mut u8, size: usize) -> Result {
    if buf as usize == 0 {
        return_errno!(Errno::EFAULT, "buf is NULL");
    }
    if buf as usize != 0 && size == 0 {
        return_errno!(Errno::EINVAL, "buf is not NULL but size is zero");
    }

    let inner = take_current_task().lock();
    let cwd = inner.current_path.clone().to_string();
    let cwd_str = cwd.as_bytes();

    // TODO change to copy_from_slice
    // let userbuf = unsafe { core::slice::from_raw_parts_mut(buf as *mut u8, size)
    // }; userbuf.fill(0 as u8);
    // let userbuf = unsafe { core::slice::from_raw_parts_mut(buf as *mut u8,
    // cwd.len()) }; userbuf.copy_from_slice(cwd_str);

    let token = current_user_token();

    let buf_vec = translated_bytes_buffer(token, buf, size);
    let mut userbuf = UserBuffer::wrap(buf_vec);
    userbuf.write(cwd_str);
    userbuf.write_at(cwd_str.len(), &[0]); // 添加字符串末尾的\0

    Ok(buf as isize)
}

/// #define SYS_pipe2 59
///
/// 功能：创建管道；
///
/// 输入：
///
/// - fd\[2\]：用于保存2个文件描述符。
///     - fd\[0\] 为管道的读出端
///     - fd\[1\] 为管道的写入端。
///
/// 返回值：
///
/// - 成功执行，返回0。
/// - 失败，返回-1。
///
/// ```c
/// int fd[2];
/// int ret = syscall(SYS_pipe2, fd, 0);
/// ```
pub fn sys_pipe2(pipe: *mut i32, _flag: usize) -> Result {
    let task = take_current_task();
    let mut fd_table = task.fd_table.lock();
    let (pipe_read, pipe_write) = make_pipe();
    // let write_fd = Task::alloc_fd(&mut fd_table, FD_LIMIT);
    let read_fd = fd_table.alloc_fd().unwrap();
    if read_fd as usize >= FD_LIMIT {
        return_errno!(Errno::EMFILE);
    }
    fd_table.table[read_fd as usize] = Some(pipe_read);

    // let write_fd = Task::alloc_fd(&mut fd_table, FD_LIMIT);
    let write_fd = fd_table.alloc_fd().unwrap() as usize;
    if write_fd >= FD_LIMIT {
        return_errno!(Errno::EMFILE);
    }
    fd_table.table[write_fd] = Some(pipe_write);

    let buf = unsafe { core::slice::from_raw_parts_mut(pipe, 2 * core::mem::size_of::<i32>()) };
    buf[0] = read_fd as i32;
    buf[1] = write_fd as i32;
    info!("[sys_pipe]: read fd {}, write fd {}", read_fd, write_fd);
    Ok(0)
}

/// #define SYS_dup 23
///
/// 功能：复制文件描述符；
///
/// 输入：
///
/// - fd：被复制的文件描述符。
///
/// 返回值：
///
/// - 成功：返回新的文件描述符。
/// - 失败：返回-1。
///
/// ```c
/// int fd;
/// int ret = syscall(SYS_dup, fd);
/// ```
pub fn sys_dup(fd: usize) -> Result {
    debug!("[sys_dup2] start...");
    let task = take_current_task();
    let mut fd_table = task.fd_table.lock();
    // 检查传入 fd 的合法性
    if fd >= fd_table.table.len() {
        return_errno!(Errno::EBADF, "oldfd is out of range, oldfd: {}", fd);
    }
    if fd_table.table[fd].is_none() {
        return_errno!(Errno::EBADF, "oldfd is not exist, oldfd {}", fd);
    }
    // let new_fd: usize = Task::alloc_fd(&mut fd_table, FD_LIMIT);
    let new_fd = fd_table.alloc_fd().unwrap() as usize;
    if new_fd >= FD_LIMIT {
        return_errno!(Errno::EMFILE, "too many fd, newfd: {}", new_fd);
    }
    fd_table.table[new_fd] = Some(Arc::clone(fd_table.table[fd].as_ref().unwrap()));

    Ok(new_fd as isize)
}

// #define SYS_dup3 24
pub fn sys_dup3(old_fd: usize, new_fd: usize) -> Result {
    debug!("[sys_dup3] start... oldfd:{}, newfd:{}", old_fd, new_fd);
    let task = take_current_task();
    let fd_table = &mut task.fd_table.lock().table;

    if old_fd >= fd_table.len() || fd_table[old_fd].is_none() {
        return_errno!(Errno::EBADF);
    }
    if new_fd >= fd_table.len() {
        for _ in fd_table.len()..(new_fd + 1) {
            fd_table.push(None);
        }
    }

    fd_table[new_fd] = Some(fd_table[old_fd].as_ref().unwrap().clone());
    Ok(new_fd as isize)
}

/// #define SYS_chdir 49
///
/// 功能：切换工作目录；
///
/// 输入：
///
/// - path：需要切换到的目录。
///
/// 返回值：
///
/// - 成功：返回0。
/// - 失败：返回-1。
///
/// ```c
/// const char *path;
/// int ret = syscall(SYS_chdir, path);
/// ```
pub fn sys_chdir(path: *const u8) -> Result {
    // let token = current_user_token();
    let task = take_current_task();
    let mut inner = task.lock();
    let path = translated_str(path);
    let current_path = inner.current_path.clone();
    let new_path = current_path.cd(path.clone());
    if chdir(new_path.clone()) {
        inner.current_path = new_path.clone();
        Ok(0)
    } else {
        return_errno!(Errno::ENOENT);
    }
}

/// #define SYS_openat 56
///
/// 功能：打开或创建一个文件；
///
/// 输入：
///
/// - fd：文件所在目录的文件描述符。
/// - filename：要打开或创建的文件名。如为绝对路径，则忽略fd。
///   如为相对路径，且fd是AT_FDCWD，则filename是相对于当前工作目录来说的。
///   如为相对路径，且fd是一个文件描述符，
///   则filename是相对于fd所指向的目录来说的。
/// - flags：必须包含如下访问模式的其中一种：O_RDONLY，O_WRONLY，O_RDWR。
///   还可以包含文件创建标志和文件状态标志。
/// - mode：文件的所有权描述。详见`man 7 inode `。
///
/// 返回值：成功执行，返回新的文件描述符。失败，返回-1。
///
/// ```c
/// int fd, const char *filename, int flags, mode_t mode;
/// int ret = syscall(SYS_openat, fd, filename, flags, mode);
/// ```
pub fn sys_openat(fd: isize, filename: *const u8, flags: u32, mode: u32) -> Result {
    info!(
        "[sys_openat] dirfd {}, flags {:?}, filename {}",
        fd,
        flags,
        {
            if !filename.is_null() {
                translated_str(filename)
            } else {
                "null".to_string()
            }
        }
    );
    let task = take_current_task();
    let inner = task.lock();
    let mut fd_table = task.fd_table.lock();
    let path = translated_str(filename);

    let mode = CreateMode::from_bits(mode).map_or(CreateMode::empty(), |m| m);
    let flags = OpenFlags::from_bits(flags).map_or(OpenFlags::empty(), |f| f);
    // println!("fd before AT_FDCWD:{}", fd);
    if fd == AT_FDCWD {
        // 相对路径, 在当前工作目录-
        let open_path = inner.get_work_path().cd(path);
        if let Some(inode) = open(open_path.clone(), flags, mode) {
            // let fd = Task::alloc_fd(&mut fd_table, FD_LIMIT);
            let fd = fd_table.alloc_fd().unwrap() as usize;
            if fd >= FD_LIMIT {
                return_errno!(Errno::EMFILE);
            }
            fd_table.table[fd] = Some(inode);
            return Ok(fd as isize);
        } else {
            Ok(-1 as isize)
        }
    } else {
        let dirfd = fd as usize;
        // dirfd 不合法
        if dirfd >= fd_table.table.len() && dirfd > FD_LIMIT {
            return_errno!(Errno::ENOENT, "no such a file, fd: {}", dirfd);
        }
        if let Some(file) = &fd_table.table[dirfd] {
            let open_path = file.path().cd(path.clone());
            if let Some(tar_f) = open(open_path.clone(), flags, mode) {
                let fd = fd_table.alloc_fd().unwrap() as usize;
                if fd >= FD_LIMIT {
                    return_errno!(Errno::EMFILE);
                }
                fd_table.table[fd] = Some(tar_f);
                debug!("[DEBUG] sys_openat return new fd:{}", fd);
                Ok(fd as isize)
            } else {
                warn!("[WARNING] sys_openat: can't open file:{}, return -1", path);
                return_errno!(Errno::ENOENT, "try to open {:?}", path);
                // Ok(-1 as isize)
            }
        } else {
            // dirfd 对应条目为 None
            warn!("[WARNING] sys_read: fd {} is none, return -1", dirfd);
            return_errno!(Errno::ENOENT, "no such a file, fd: {}", dirfd);
            // Ok(-1 as isize)
        }
    }
}

// #define SYS_close 57
pub fn sys_close(fd: usize) -> Result {
    let task = take_current_task();
    let fd_table = &mut task.fd_table.lock().table;
    if fd >= fd_table.len() {
        return_errno!(Errno::EBADF, "try to close fd out of range {}", fd);
    }
    if fd_table[fd].is_none() {
        return_errno!(Errno::EBADF, "try to close fd that is not exists {}", fd);
    }
    // 把 fd 对应的值取走, 变为 None
    fd_table[fd].take();
    Ok(0)
}

/// #define SYS_getdents64 61
///
/// 功能：获取目录的条目;
///
/// 输入：
///
/// - fd：所要读取目录的文件描述符。
/// - buf：一个缓存区，用于保存所读取目录的信息。
/// - len：buf的大小。
///
/// 缓存区的结构如下：
///
/// ```c
/// struct dirent {
///     uint64 d_ino;	// 索引结点号
///     int64 d_off;	// 到下一个dirent的偏移
///     unsigned short d_reclen;	// 当前dirent的长度
///     unsigned char d_type;	// 文件类型
///     char d_name[];	//文件名
/// };
/// ```
///
/// 返回值：
///
/// - 成功执行，返回读取的字节数。当到目录结尾，则返回0。
/// - 失败，则返回-1。
///
/// ```c
/// int fd, struct dirent *buf, size_t len
/// int ret = syscall(SYS_getdents64, fd, buf, len);
/// ```
pub fn sys_getdents64(fd: isize, buf: *mut u8, len: usize) -> Result {
    let token = current_user_token();
    let task = take_current_task();
    let inner = task.lock();
    let work_path = inner.current_path.clone();
    let buf_vec = translated_bytes_buffer(token, buf, len);
    let mut userbuf = UserBuffer::wrap(buf_vec);
    let mut dirent = Dirent::new();
    let dent_len = size_of::<Dirent>();
    let mut total_len: usize = 0;
    let fd_table = &task.fd_table.lock().table;

    if fd == AT_FDCWD {
        if let Some(file) = open(work_path.clone(), OpenFlags::O_RDONLY, CreateMode::empty()) {
            loop {
                if total_len + dent_len > len {
                    break;
                }
                if file.dirent(&mut dirent) > 0 {
                    userbuf.write_at(total_len, dirent.as_bytes());
                    total_len += dent_len;
                } else {
                    break;
                }
            }
            Ok(total_len as isize)
        } else {
            return_errno!(Errno::EINVAL);
        }
    } else {
        let fd = fd as usize;
        if let Some(file) = &fd_table[fd] {
            loop {
                if total_len + dent_len > len {
                    break;
                }
                if file.dirent(&mut dirent) > 0 {
                    userbuf.write_at(total_len, dirent.as_bytes());
                    total_len += dent_len;
                } else {
                    break;
                }
            }
            Ok(total_len as isize)
        } else {
            return_errno!(Errno::EBADF, "could not find fd {}", fd);
        }
    }
}

/// #define SYS_read 63
///
/// 功能：从一个文件描述符中读取；
///
/// 输入：
///
/// - fd：要读取文件的文件描述符。
/// - buf：一个缓存区，用于存放读取的内容。
/// - count：要读取的字节数。
///
/// 返回值：
///
/// - 成功执行，返回读取的字节数。如为0，表示文件结束。
/// - 错误，则返回-1。
///
/// ```c
/// int fd, void *buf, size_t count;
/// ssize_t ret = syscall(SYS_read, fd, buf, count);
/// ```
pub async fn sys_read(fd: usize, buf: usize, len: usize) -> Result {
    let task = take_current_task();
    let buf = buf as *const u8;
    let fd_table = &task.fd_table.lock().table;
    // 文件描述符不合法
    if fd >= fd_table.len() {
        warn!("[WARNING] sys_read: fd >= fd_table.len, return -1");
        return_errno!(
            Errno::EBADF,
            "fd is out of range, fd: {}, fd_table.len(): {}",
            fd,
            fd_table.len()
        );
    }
    if let Some(file) = &fd_table[fd] {
        // 文件不可读
        if !file.readable() {
            warn!("[WARNING] sys_read: file can't read, return -1");
            return_errno!(Errno::EINVAL, "fd is not readable, fd: {}", fd);
        }
        let file: Arc<dyn File> = file.clone();

        // drop(fd_table);

        // 对 /dev/zero 的处理，暂时先加在这里
        // if file.name() == "zero" {
        //     let mut userbuffer = UserBuffer::wrap(translated_bytes_buffer(token, buf,
        // len));     let zero: Vec<u8> = (0..userbuffer.buffers.len()).map(|_|
        // 0).collect();     userbuffer.write(zero.as_slice());
        //     return Ok(userbuffer.buffers.len() as isize);
        // }
        let file_size = file.file_size();
        if file_size == 0 {
            warn!("[WARNING] sys_read: file_size is zero!");
        }
        let buf: &mut [u8] = unsafe { core::slice::from_raw_parts_mut(buf as *mut u8, len) };
        let readsize = file.read(buf.len(), buf).await as isize;
        debug!("[DEBUG] sys_read: return readsize: {}", readsize);
        Ok(readsize)
    } else {
        return_errno!(Errno::EBADF, "fd is not exist, fd: {}", fd);
    }
}

/// #define SYS_write 64
///
/// 功能：从一个文件描述符中写入；
///
/// 输入：
///
/// - fd：要写入文件的文件描述符。
/// - buf：一个缓存区，用于存放要写入的内容。
/// - count：要写入的字节数。
///
/// 返回值：成功执行，返回写入的字节数。错误，则返回-1。
///
/// ```c
/// int fd, const void *buf, size_t count;
/// ssize_t ret = syscall(SYS_write, fd, buf, count);
/// ```
pub async fn sys_write(fd: usize, buf: usize, len: usize) -> Result {
    debug!(
        "sys_write @ fd: {} buf_ptr: {:#x} count: {}",
        fd as isize, buf, len
    );
    let task = take_current_task();
    let fd_table = &task.fd_table.lock().table;
    let file = fd_table[fd].as_ref().unwrap().clone();
    // 文件不可写
    if !file.writeable() {
        return_errno!(Errno::EBADF, "file can't be read, fd: {}", fd);
    }
    let buf = unsafe { core::slice::from_raw_parts(buf as *const u8, len) };
    let len = file.write(buf.len(), buf).await;
    Ok(len as isize)
}

/// #define SYS_linkat 37
/// 功能：创建文件的链接；
///
/// 输入：
///
/// - olddirfd：原来的文件所在目录的文件描述符。
/// - oldpath：文件原来的名字。如果oldpath是相对路径，
///   则它是相对于olddirfd目录而言的。如果oldpath是相对路径，
///   且olddirfd的值为AT_FDCWD，则它是相对于当前路径而言的。
///   如果oldpath是绝对路径，则olddirfd被忽略。
/// - newdirfd：新文件名所在的目录。
/// - newpath：文件的新名字。newpath的使用规则同oldpath。
/// - flags：在2.6.18内核之前，应置为0。其它的值详见`man 2 linkat`。
///
/// 返回值：成功执行，返回0。失败，返回-1。
///
/// ```c
/// int olddirfd, char *oldpath, int newdirfd, char *newpath, unsigned int flags
/// int ret = syscall(SYS_linkat, olddirfd, oldpath, newdirfd, newpath, flags);
/// ```
pub fn sys_linkat(
    _old_dirfd: isize,
    _old_path: *const u8,
    _new_dirfd: isize,
    _new_path: *const u8,
    _flags: u32,
) -> Result {
    todo!()
}

/// #define SYS_unlinkat 35
///
/// 功能：移除指定文件的链接(可用于删除文件)；
///
/// 输入：
///
/// - dirfd：要删除的链接所在的目录。
/// - path：要删除的链接的名字。如果path是相对路径，
///   则它是相对于dirfd目录而言的。如果path是相对路径，且dirfd的值为AT_FDCWD，
///   则它是相对于当前路径而言的。如果path是绝对路径，则dirfd被忽略。
/// - flags：可设置为0或AT_REMOVEDIR。
///
/// 返回值：
///
/// - 成功执行，返回0。
/// - 失败，返回-1。
///
/// ```c
/// int dirfd, char *path, unsigned int flags;
/// syscall(SYS_unlinkat, dirfd, path, flags);
/// ```
pub fn sys_unlinkat(fd: isize, path: *const u8, flags: u32) -> Result {
    let task = take_current_task();
    let inner = task.lock();
    // TODO
    _ = flags;
    let path = translated_str(path);
    let open_path = inner.get_work_path().cd(path);

    if fd == AT_FDCWD {
        if let Some(file) = open(open_path.clone(), OpenFlags::O_RDWR, CreateMode::empty()) {
            let _ = file.delete();
            Ok(0)
        } else {
            return_errno!(Errno::EINVAL);
        }
    } else {
        unimplemented!("in sys_unlinkat");
    }
}

/// #define SYS_mkdirat 34
///
/// 功能：创建目录；
///
/// 输入：
///
/// - dirfd：要创建的目录所在的目录的文件描述符。
/// - path：要创建的目录的名称。如果path是相对路径，
///   则它是相对于dirfd目录而言的。如果path是相对路径，且dirfd的值为AT_FDCWD，
///   则它是相对于当前路径而言的。如果path是绝对路径，则dirfd被忽略。
/// - mode：文件的所有权描述。详见`man 7 inode `。
///
/// 返回值：
///
/// - 成功执行，返回0。
/// - 失败，返回-1。
///
/// ```c
/// int dirfd, const char *path, mode_t mode;
/// int ret = syscall(SYS_mkdirat, dirfd, path, mode);
/// ```
pub fn sys_mkdirat(dirfd: isize, path: *const u8, _mode: u32) -> Result {
    let task = take_current_task();
    let inner = task.lock();
    let fd_table = task.fd_table.lock();
    let path = translated_str(path);

    if dirfd == AT_FDCWD {
        let open_path = inner.get_work_path().cd(path);
        let _ = open(
            open_path.clone(),
            OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
            CreateMode::empty(),
        );
        Ok(0)
    } else {
        let dirfd = dirfd as usize;
        if dirfd >= fd_table.table.len() && dirfd > FD_LIMIT {
            return_errno!(Errno::EBADF, "fd {} is out of range or reach limit", dirfd);
        }
        if let Some(file) = &fd_table.table[dirfd] {
            let open_path = file.path().cd(path);
            let _ = open(
                open_path.clone(),
                OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
                CreateMode::empty(),
            );
            Ok(0)
        } else {
            return_errno!(Errno::EBADF, "could not find fd: {}", dirfd);
        }
    }
}

/// #define SYS_umount2 39
///
/// 功能：卸载文件系统；
///
/// 输入：指定卸载目录，卸载参数；
///
/// 返回值：成功返回0，失败返回-1；
///
/// ```c
/// const char *special, int flags;
/// int ret = syscall(SYS_umount2, special, flags);
/// ```
pub fn sys_umount2(p_special: *const u8, flags: usize) -> Result {
    let special = translated_str(p_special);

    match MNT_TABLE.lock().umount(special, flags as u32) {
        0 => Ok(0),
        -1 => return_errno!(Errno::EINVAL),
        _ => unreachable!(),
    }
}

/// #define SYS_mount 40
///
/// 功能：挂载文件系统；
///
/// 输入：
///
/// - special: 挂载设备；
/// - dir: 挂载点；
/// - fstype: 挂载的文件系统类型；
/// - flags: 挂载参数；
/// - data: 传递给文件系统的字符串参数，可为NULL；
///
/// 返回值：成功返回0，失败返回-1；
///
/// ```c
/// const char *special, const char *dir, const char *fstype, unsigned long flags, const void *data;
/// int ret = syscall(SYS_mount, special, dir, fstype, flags, data);
/// ```
pub fn sys_mount(
    special: *const u8,
    dir: *const u8,
    fstype: *const u8,
    flags: usize,
    _data: *const u8,
) -> Result {
    let special = translated_str(special);
    let dir = translated_str(dir);
    let fstype = translated_str(fstype);
    match MNT_TABLE.lock().mount(special, dir, fstype, flags as u32) {
        0 => Ok(0),
        -1 => return_errno!(Errno::EMFILE, "mount too many"),
        _ => unreachable!(),
    }
}

/// #define SYS_fstat 80
///
/// 功能：获取文件状态；
///
/// 输入：
///
/// - fd: 文件句柄；
/// - kst: 接收保存文件状态的指针；
///
/// ```c
/// struct kstat {
/// 	dev_t st_dev;
/// 	ino_t st_ino;
/// 	mode_t st_mode;
/// 	nlink_t st_nlink;
/// 	uid_t st_uid;
/// 	gid_t st_gid;
/// 	dev_t st_rdev;
/// 	unsigned long __pad;
/// 	off_t st_size;
/// 	blksize_t st_blksize;
/// 	int __pad2;
/// 	blkcnt_t st_blocks;
/// 	long st_atime_sec;
/// 	long st_atime_nsec;
/// 	long st_mtime_sec;
/// 	long st_mtime_nsec;
/// 	long st_ctime_sec;
/// 	long st_ctime_nsec;
/// 	unsigned __unused[2];
/// };
/// ```
///
/// 返回值：成功返回0，失败返回-1；
///
/// ```c
/// int fd;
/// struct kstat kst;
/// int ret = syscall(SYS_fstat, fd, &kst);
/// ```
pub fn sys_fstat(fd: isize, buf: *mut u8) -> Result {
    let token = current_user_token();
    let task = take_current_task();
    let buf_vec = translated_bytes_buffer(token, buf, size_of::<Kstat>());
    let fd_table = task.fd_table.lock();

    let mut userbuf = UserBuffer::wrap(buf_vec);
    let mut kstat = Kstat::new();

    let dirfd = fd as usize;
    if dirfd >= fd_table.table.len() {
        return_errno!(
            Errno::EBADF,
            "fd {} is out of range: {}",
            dirfd,
            fd_table.table.len()
        );
    }
    if dirfd >= FD_LIMIT {
        return_errno!(Errno::EBADF, "fd {} reached limit", dirfd);
    }
    if let Some(file) = &fd_table.table[dirfd] {
        file.fstat(&mut kstat);
        userbuf.write(kstat.as_bytes());
        Ok(0)
    } else {
        return_errno!(Errno::EBADF, "could not find fd: {}", dirfd);
    }
}

// fcmtl 25
pub fn sys_fcntl(fd: i32, cmd: usize, arg: Option<usize>) -> Result {
    let task = take_current_task();
    let cmd = FcntlFlags::from_bits(cmd).unwrap();
    let mut fd_table = task.fd_table.lock();
    match cmd {
        FcntlFlags::F_SETFL => {
            if let Some(file) = &fd_table.table[fd as usize] {
                file.set_flags(OpenFlags::from_bits(arg.unwrap() as u32).unwrap());
            } else {
                return_errno!(Errno::EBADF, "fd {} is found", fd);
            }
        }
        // Currently, only one such flag is defined: FD_CLOEXEC (value: 1)
        // todo  Ok(file.available() as isize);
        FcntlFlags::F_GETFD => {
            // Return (as the function result) the file descriptor flags; arg is ignored.
            if let Some(file) = &fd_table.table[fd as usize] {
                return Ok(true as isize);
            } else {
                return_errno!(Errno::EBADF, "fd {} is found", fd);
            }
        }
        FcntlFlags::F_SETFD => {
            // Set the file descriptor flags to the value specified by arg.
            if let Some(file) = &fd_table.table[fd as usize] {
                if arg.unwrap() != 0 {
                    file.set_cloexec();
                }
            } else {
                return_errno!(Errno::EBADF, "fd {} is found", fd);
            }
        }
        FcntlFlags::F_GETFL => {
            // Return (as the function result) the file access mode and the file status
            // flags; arg is ignored. todo
            return Ok(04000);
        }
        FcntlFlags::F_DUPFD_CLOEXEC => {
            // let inner = task.lock();
            let start_num = arg.unwrap();
            let mut new_fd = 0;
            _ = new_fd;
            let mut tmp_fd = Vec::new();
            // let fd_limit = task.fd_table.lock().rlimit.rlim_cur;
            loop {
                new_fd = fd_table.alloc_fd().unwrap() as usize;
                fd_table.table[new_fd] = Some(Arc::new(Stdin));
                if new_fd >= start_num {
                    break;
                } else {
                    tmp_fd.push(new_fd);
                }
            }
            for i in tmp_fd {
                fd_table.table[i].take();
            }
            fd_table.table[new_fd] = match &fd_table.table[fd as usize] {
                Some(fd) => Some(Arc::clone(fd)),
                None => return_errno!(Errno::EBADF, "fd {} is not exist", fd),
            };
            fd_table.table[new_fd].as_ref().unwrap().set_cloexec();
            drop(fd_table);
            return Ok(new_fd as isize);
        }
        _ => return_errno!(Errno::EINVAL, "cmd {:?} is not supported", cmd),
    }
    Ok(0)
}
