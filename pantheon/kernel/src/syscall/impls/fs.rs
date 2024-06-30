//! 文件相关的系统调用

use alloc::{string::ToString, sync::Arc, vec::Vec};
use core::{cmp::min, intrinsics::mir::Return, mem::size_of, ops::Add};

use config::MAX_PATHLEN;
use log::{debug, info, warn};
use nix::{
    CreateMode, Dirent, FcntlFlags, Iovec, Kstat, OpenFlags, SigMask, SyslogAction, TimeSpec,
    RTC_RD_TIME, TIOCSPGRP,
};
use utlis::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};
use vfs::File;

use crate::{
    fs::{
        fat32::{chdir, open},
        fdtable,
        mount::MNT_TABLE,
        pipe::make_pipe,
        stdio::Stdin,
    },
    kmm::{copyout, translated_bytes_buffer, translated_str},
    return_errno,
    syscall::user_access::{check_and_clone_cstr, UserBufferReader, UserBufferWriter},
    task::{
        processor::{current_user_token, take_current_task},
        task::Task,
    },
};

const AT_FDCWD: isize = -100;
const LOG_BUF_LEN: usize = 4096;
const LOG: &str = r"
[    0.000000] Linux version 6.5.0-1-riscv64 (debian-kernel@lists.debian.org) (gcc-13 (Debian 13.3.0-1) 13.3.0, GNU ld (GNU Binutils for Debian) 2.40.0) #1 SMP Debian 6.5.10-1 (2024-06-30)
";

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

    let read_fd = fd_table.alloc_fd().unwrap();
    let fd_limit = fd_table.rlimit.rlim_cur;
    if read_fd as usize >= fd_limit {
        return_errno!(Errno::EMFILE);
    }
    fd_table.table[read_fd as usize] = Some(pipe_read);

    let write_fd = fd_table.alloc_fd().unwrap() as usize;
    if write_fd >= fd_limit {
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
    let new_fd = fd_table.alloc_fd().unwrap() as usize;
    let fd_limit = fd_table.rlimit.rlim_cur;
    if new_fd >= fd_limit {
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
                check_and_clone_cstr(filename, Some(MAX_PATHLEN))?
            } else {
                "null".to_string()
            }
        }
    );
    let path = check_and_clone_cstr(filename, Some(MAX_PATHLEN))?;
    let mode = CreateMode::from_bits(mode).unwrap_or(CreateMode::empty());
    let flags = OpenFlags::from_bits(flags).unwrap_or(OpenFlags::empty());
    let task = take_current_task();
    let inner = task.lock();
    let mut fd_table = task.fd_table.lock();

    let fd_limit = fd_table.rlimit.rlim_cur;
    if fd == AT_FDCWD {
        // 相对路径, 在当前工作目录-
        let open_path = inner.get_work_path().cd(path);
        let inode = open(open_path.clone(), flags, mode)?;

        let fd = fd_table.alloc_fd().unwrap() as usize;
        if fd >= fd_limit {
            return_errno!(Errno::EMFILE);
        }
        fd_table.table[fd] = Some(inode);
        Ok(fd as isize)
    } else {
        let dirfd = fd as usize;
        // dirfd 不合法
        if dirfd >= fd_table.table.len() && dirfd > fd_limit {
            return_errno!(Errno::ENOENT, "no such a file, fd: {}", dirfd);
        }
        if let Some(file) = &fd_table.table[dirfd] {
            let open_path = file.path().cd(path.clone());
            let tar_f = open(open_path.clone(), flags, mode)?;
            let fd = fd_table.alloc_fd().unwrap() as usize;
            if fd >= fd_limit {
                return_errno!(Errno::EMFILE);
            }
            debug!("[DEBUG] sys_openat return new fd:{}", fd);
            fd_table.table[fd] = Some(tar_f);
            Ok(fd as isize)
        } else {
            // dirfd 对应条目为 None
            warn!("[WARNING] sys_read: fd {} is none, return -1", dirfd);
            return_errno!(Errno::ENOENT, "no such a file, fd: {}", dirfd);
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
        let file = open(work_path.clone(), OpenFlags::O_RDONLY, CreateMode::empty())?;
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
pub async fn sys_read(fd: usize, buf: usize, len: usize) -> Result {
    let token = current_user_token();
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
        if file.name() == "zero" || file.name() == "ZERO" {
            let mut userbuffer = UserBuffer::wrap(translated_bytes_buffer(token, buf, len));
            let zero: Vec<u8> = (0..userbuffer.buffers.len()).map(|_| 0).collect();
            userbuffer.write(zero.as_slice());
            return Ok(userbuffer.buffers.len() as isize);
        }
        // if file.name() == "interrupts" || file.name() == "INTERRUPTS" {
        //     let old_offset = file.offset();
        //     file.seek(0);
        //     let task = current_task().unwrap();
        //     let lock = task.interupt_count.read();
        //     let mut string_data = String::new();
        //     for (k, v) in lock.iter() {
        //         let s = format!("{}: {}\n", k, v);
        //         string_data += s.as_str();
        //     }
        //     let data = string_data.as_bytes().to_vec();
        //     file.write_from_kspace(&data);
        //     file.seek(old_offset);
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
pub async fn sys_write(fd: usize, buf: usize, len: usize) -> Result {
    debug!(
        "sys_write @ fd: {} buf_ptr: {:#x} count: {}",
        fd as isize, buf, len
    );
    let task = take_current_task();
    let fd_table = &task.fd_table.lock().table;
    let file = fd_table[fd].as_ref().unwrap().clone();
    // 文件不可写
    if !file.writable() {
        return_errno!(Errno::EBADF, "file can't be read, fd: {}", fd);
    }
    let userbuf_reader = UserBufferReader::new(buf as *const u8, len)?;
    let user_buf: &[u8] = userbuf_reader.read_from_user(0)?;
    // let buf = unsafe { core::slice::from_raw_parts(buf as *const u8, len) };
    let len = file.write(user_buf.len(), user_buf).await;
    Ok(len as isize)
}

// wirtev 66
pub async fn sys_writev(fd: usize, iovp: usize, iovcnt: usize) -> Result {
    // let token = current_user_token();
    let task = take_current_task();
    let fd_table = task.fd_table.lock();
    // 文件描述符不合法
    if fd >= fd_table.table.len() {
        return_errno!(
            Errno::EBADF,
            "fd {} is out of fd_table.len: {}",
            fd,
            fd_table.table.len()
        );
    }
    if let Some(file) = &fd_table.table[fd] {
        // 文件不可写
        if !file.writable() {
            return_errno!(
                Errno::EINVAL,
                "fd is not writable, fd: {}, filename: {}",
                fd,
                file.name()
            );
        }
        let iovec_size = size_of::<Iovec>();
        let mut addr = iovp as *const usize as usize;
        let mut total_write_len = 0;
        for _ in 0..iovcnt {
            let iov = unsafe { &*(addr as *const Iovec) };
            if iov.iov_len <= 0 {
                addr += iovec_size;
                continue;
            }
            let buf =
                unsafe { core::slice::from_raw_parts(iov.iov_base as *const u8, iov.iov_len) };

            total_write_len += file.write(buf.len(), buf).await;

            addr += iovec_size;
        }

        Ok(total_write_len as isize)
    } else {
        return_errno!(Errno::EBADF, "fd {} did not exist", fd);
    }
}

/// #define SYS_linkat 37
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
pub fn sys_unlinkat(fd: isize, path: *const u8, flags: u32) -> Result {
    let task = take_current_task();
    let inner = task.lock();
    // TODO
    _ = flags;
    let path = translated_str(path);
    let open_path = inner.get_work_path().cd(path);

    if fd == AT_FDCWD {
        let file = open(open_path.clone(), OpenFlags::O_RDWR, CreateMode::empty())?;
        _ = file.delete();
        Ok(0)
    } else {
        unimplemented!("in sys_unlinkat");
    }
}

/// #define SYS_mkdirat 34
pub fn sys_mkdirat(dirfd: isize, path: *const u8, _mode: u32) -> Result {
    let task = take_current_task();
    let inner = task.lock();
    let fd_table = task.fd_table.lock();
    let path = translated_str(path);
    let fd_limit = fd_table.rlimit.rlim_cur;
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
        if dirfd >= fd_table.table.len() && dirfd > fd_limit {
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
pub fn sys_umount2(p_special: *const u8, flags: usize) -> Result {
    let special = translated_str(p_special);

    match MNT_TABLE.lock().umount(special, flags as u32) {
        0 => Ok(0),
        -1 => return_errno!(Errno::EINVAL),
        _ => unreachable!(),
    }
}

/// #define SYS_mount 40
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
pub fn sys_fstat(fd: isize, buf: *mut u8) -> Result {
    // let token = current_user_token();
    let task = take_current_task();
    let buf_ptr: *mut Kstat = buf as *mut Kstat;
    let mut writer = UserBufferWriter::new(buf_ptr, size_of::<Kstat>())?;
    // let buf_vec = translated_bytes_buffer(token, buf, size_of::<Kstat>());
    let fd_table = task.fd_table.lock();

    // let mut userbuf = UserBuffer::wrap(buf_vec);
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
    let fd_limit = fd_table.rlimit.rlim_cur;
    if dirfd >= fd_limit {
        return_errno!(Errno::EBADF, "fd {} reached limit", dirfd);
    }
    if let Some(file) = &fd_table.table[dirfd] {
        file.fstat(&mut kstat);
        writer.copy_one_to_user(&kstat, 0)?;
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
                file.set_flags(OpenFlags::from_bits(arg.unwrap() as u32).unwrap())?;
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

// ppoll 73
pub fn sys_ppoll(
    fds: usize,
    nfds: usize,
    tmo_p: *const TimeSpec,
    sigmask: *const SigMask,
) -> Result {
    Ok(1)
}

// newfstatat 79
pub fn sys_newfstatat(
    dirfd: isize,
    pathname: *const u8,
    satabuf: *const usize,
    _flags: usize,
) -> Result {
    let token = current_user_token();
    let task = take_current_task();
    let fd_table = task.fd_table.lock();
    let path = translated_str(pathname);
    info!(
        "[sys_newfstatat] drifd:{}, flags:{}, path {}",
        dirfd, _flags, path
    );
    let inner = task.lock();

    let buf_vec = translated_bytes_buffer(token, satabuf as *const u8, size_of::<Kstat>());
    let mut userbuf = UserBuffer::wrap(buf_vec);
    let mut kstat = Kstat::new();
    let fd_limit = inner.rlimit_nofile.rlim_cur;
    // 相对路径, 在当前工作目录
    if dirfd == AT_FDCWD {
        let open_path = inner.get_work_path().cd(path);
        let inode = open(open_path.clone(), OpenFlags::O_RDONLY, CreateMode::empty())?;
        inode.fstat(&mut kstat);
        userbuf.write(kstat.as_bytes());
        Ok(0)
    } else {
        let dirfd = dirfd as usize;
        if dirfd >= fd_table.table.len() {
            return_errno!(Errno::EBADF, "fd {} is out of fd_table_len", dirfd);
        }
        if dirfd >= fd_limit {
            return_errno!(Errno::EBADF, "too many fd, fd: {}", dirfd);
        }

        if let Some(_file) = &fd_table.table[dirfd] {
            let open_path = inner.get_work_path().cd(path);
            let inode = open(open_path, OpenFlags::O_RDONLY, CreateMode::empty())?;
            inode.fstat(&mut kstat);
            userbuf.write(kstat.as_bytes());
            Ok(0)
        } else {
            return_errno!(Errno::EBADF, "fd {} could not be found", dirfd);
        }
    }
}

// sendfile 71
pub async fn sys_sendfile(out_fd: i32, in_fd: i32, offset: usize, count: usize) -> Result {
    info!(
        "[sys_sendfile]: out fd {} in fd {} offset {:#x} count {:#x}",
        out_fd, in_fd, offset, count
    );
    let task = take_current_task();
    let fd_table = task.fd_table.lock();
    let mut total_write_size = 0usize;
    let in_file = fd_table.table[in_fd as usize].as_ref().unwrap();
    let out_file = fd_table.table[out_fd as usize].as_ref().unwrap();
    if !in_file.readable() {
        return_errno!(Errno::EBADF);
    }
    if !out_file.writable() {
        return_errno!(Errno::EBADF);
    }
    let mut data_buffer = vec![0u8; count];
    if offset as usize != 0 {
        unimplemented!();
    } else {
        loop {
            let len = in_file.read(data_buffer.len(), &mut data_buffer).await;
            println!("[sys_sendfile]: read {:x} bytes from input_file", len);
            if len == 0 {
                break;
            } else {
                out_file
                    .write(len as usize, &data_buffer[0..len as usize])
                    .await;
                total_write_size += len as usize;
            }
        }
        info!("[sys_sendfile]: return {:x} ", total_write_size);
        Ok(total_write_size as isize)
    }
}

// syslog 116
pub fn sys_syslog(log_type: u32, buf: usize, len: usize) -> Result {
    let log_type = SyslogAction::try_from(log_type);
    if log_type.is_err() {
        return_errno!(Errno::EINVAL);
    }
    let mut user_writer_buffer = UserBufferWriter::new(buf as *mut u8, len)?;
    let user_buf: &mut [u8] = user_writer_buffer.buffer(0)?;
    match log_type.unwrap() {
        SyslogAction::OPEN | SyslogAction::CLOSE => Ok(0),
        SyslogAction::READ | SyslogAction::ReadAll | SyslogAction::ReadClear => {
            // let min_len = min(len, LOG_BUF_LEN);
            let task = take_current_task();
            let log = LOG.as_bytes();
            let len = min(len, log.len());
            // let token = current_user_token();
            // the buf may be not valid, so we need to check it -- > sbrk heap
            // let mut buf = translated_bytes_buffer(token, buf as *mut u8, min_len);

            // let mut offset = 0;
            // buf.iter_mut().for_each(|buf| {
            //     let copy_len = min(log.len() - offset, buf.len());
            //     buf[..copy_len].copy_from_slice(&log[offset..offset + copy_len]);
            //     offset += copy_len;
            // });
            user_buf[0..len].copy_from_slice(log);
            Ok(len as isize)
        }
        SyslogAction::Unknown => return_errno!(Errno::EINVAL),
        _ => Ok(0),
    }
}
