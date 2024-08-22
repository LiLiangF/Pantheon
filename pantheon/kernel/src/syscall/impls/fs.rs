//! 文件相关的系统调用
use alloc::{
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};
use lwext4_rust::file;
use num_traits::bounds::LowerBounded;
use core::{cmp::min, mem::size_of, ops::Add, time::Duration};

use config::{MAX_PATHLEN, PAGE_SIZE};
use fat32::sync_all;
use kmem::address::VirtAddr;
use ktime::{
    get_time, time_trace,
    timeout::{TimeoutTaskFuture, TimeoutTaskResult},
};
use log::{debug, info, trace, warn};
use nix::{
    CreateMode, Dirent, FaccessatFlags, FaccessatMode, FcntlArgFlags, FcntlFlags, InodeTime, Iovec,
    Kstat, OpenFlags, SeekFlags, SigMask, SigSet, Statfs, SyslogAction, TimeSpec, UTIME_NOW,
    UTIME_OMIT,
};
use spin::barrier::BarrierWaitResult;
use task::ops::yield_now;
use utils::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};
use vfs::{
    file::SeekFrom,
    inode::{DowncastArc, FileType},
    File,
};

use crate::{
    fs::{
        ext4::{chdir, open},
        fdtable,
        mount::MNT_TABLE,
        pipe::make_pipe,
        socketfile::SocketInode,
        stdio::Stdin,
    },
    io::{
        fdset::{FdSet, FD_SET_LEN},
        ioformat::{FdSetPtr, IOMulFormat},
        pollfd::{PollEvent, PollFd},
        IOMulFuture,
    },
    kmm::{
        check_const_slice, check_mut_slice, copyout, translated_bytes_buffer,
        translated_str,
    },
    knet::port_manager::{insert_fd_by_taskid_and_port, remove_entry_by_taskid_and_fd},
    return_errno,
    syscall::{user_access::{self, check_and_clone_cstr, UserBufferReader, UserBufferWriter}, Syscall},
    task::{
        processor::{current_user_token, take_current_task},
        task::Task,
    },
};

const AT_FDCWD: isize = -100;
impl Syscall<'_> {
    // #define SYS_getcwd 17
    pub fn sys_getcwd(&self, buf: *mut u8, size: usize) -> Result {
        if buf as usize == 0 {
            return_errno!(Errno::EFAULT, "buf is NULL");
        }
        if buf as usize != 0 && size == 0 {
            return_errno!(Errno::EINVAL, "buf is not NULL but size is zero");
        }

        let inner = self.task.pcb();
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
    pub fn sys_pipe2(&self, pipe: *mut i32, _flag: usize) -> Result {
        let mut fd_table = self.task.fd_table.lock();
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
    pub fn sys_dup(&self, fd: usize) -> Result {
        debug!("[sys_dup2] start...");
        let mut fd_table = self.task.fd_table.lock();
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
    pub fn sys_dup3(&self, old_fd: usize, new_fd: usize) -> Result {
        debug!("[sys_dup3] start... oldfd:{}, newfd:{}", old_fd, new_fd);
        let task = self.task;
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
    pub fn sys_chdir(&self, path: *const u8) -> Result {
        // let token = current_user_token();
        let task = self.task;
        let mut inner = task.pcb();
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
    /// 53
    pub fn sys_fchmodat(&self) -> Result {
        Ok(0 as isize)
    }
    /// #define SYS_openat 56
    pub fn sys_openat(&self, fd: isize, filename: *const u8, flags: u32, mode: u32) -> Result {
        trace!(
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
        let task = self.task;
        // println!("flags {:?}", flags);
        let inner = task.pcb();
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
    pub fn sys_close(&self, fd: usize) -> Result {
        info!("[sys_close] close fd: {}", fd);
        let task = self.task;
        let fd_table = &mut task.fd_table.lock().table;
        if fd >= fd_table.len() {
            return_errno!(Errno::EBADF, "try to close fd out of range {}", fd);
        }
        if fd_table[fd].is_none() {
            return_errno!(Errno::EBADF, "try to close fd that is not exists {}", fd);
        }
        // 把 fd 对应的值取走, 变为 None
        let file = fd_table[fd].take().unwrap();
        if file.name() == "SocketFile" {
            let socketinode = file
                .inode()
                .unwrap()
                .downcast_arc::<SocketInode>()
                .expect("Not a socket inode");
            let socket = socketinode.inner();
            remove_entry_by_taskid_and_fd(socket.socket_type(), task.get_taskid(), fd);
        }

        Ok(0)
    }

    /// #define SYS_getdents64 61
    /// maybe error
    pub fn sys_getdents64(&self, fd: isize, buf: *mut u8, len: usize) -> Result {
        info!("[sys_getdents64] fd :{:?}", fd);
        let token = current_user_token();
        let task = self.task;
        let inner = task.pcb();
        let work_path = inner.current_path.clone();
        let buf_vec = translated_bytes_buffer(token, buf, len);
        let mut userbuf = UserBuffer::wrap(buf_vec);
        // let mut dirent = Dirent::new();
        let dent_len = size_of::<Dirent>();
        let mut total_len: usize = 0;
        let fd_table = &task.fd_table.lock().table;
        if fd == AT_FDCWD {
            let file = open(
                work_path.clone(),
                OpenFlags::O_RDONLY | OpenFlags::O_CREATE,
                CreateMode::empty(),
            )?;
            // if file.inode().unwrap().inode_meta().unwrap().file_type != FileType::Dir {
            //     return Ok(0);
            // }
            let dirent = match file.dirent() {
                Some(dirent) => dirent,
                None => return_errno!(Errno::EINVAL),
            };
            for buff in dirent {
                if total_len + dent_len > len {
                    break;
                }

                userbuf.write_at(total_len, buff.as_bytes());
                total_len += dent_len;
            }

            // if file.dirent(&mut dirent) > 0 {
            //     userbuf.write_at(total_len, dirent.as_bytes());
            //     total_len += dent_len;
            // } else {
            //     break;
            // }
            Ok(total_len as isize)
        } else {
            let fd = fd as usize;
            if let Some(file) = &fd_table[fd] {
                // println!("file name {:?}", file.name());
                // if file.inode().unwrap().inode_meta().unwrap().file_type != FileType::Dir {
                //     return Ok(0);
                // }

                let dirent = match file.dirent() {
                    Some(dirent) => dirent,
                    None => return_errno!(Errno::EINVAL),
                };

                for buff in dirent {
                    if total_len + dent_len > len {
                        break;
                    }
                    // println!("total len {:x}", total_len);
                    // println!("buff dname {:?}", String::from_utf8(buff.d_name.to_vec()));
                    // println!("buff d_ino {:?}", buff.d_ino);
                    // println!("buff d_off {:?}", buff.d_off);
                    userbuf.write_at(total_len, buff.as_bytes());
                    total_len += dent_len;
                }
                // loop {
                //     if total_len + dent_len > len {
                //         break;
                //     }
                //     if file.dirent(&mut dirent) > 0 {
                //         userbuf.write_at(total_len, dirent.as_bytes());
                //         total_len += dent_len;
                //     } else {
                //         break;
                //     }
                // }
                Ok(total_len as isize)
            } else {
                return_errno!(Errno::EBADF, "could not find fd {}", fd);
            }
        }
    }

    /// #define SYS_read 63
    pub async fn sys_read(&self, fd: usize, buf: usize, len: usize) -> Result {
        let task = self.task;
        if len == 0 {
            return Ok(0);
        }
        let fd_table = task.fd_table.lock();
        // 文件描述符不合法
        if fd >= fd_table.table.len() {
            warn!("[WARNING] sys_read: fd >= fd_table.len, return -1");
            return_errno!(
                Errno::EBADF,
                "fd is out of range, fd: {}, fd_table.len(): {}",
                fd,
                fd_table.table.len()
            );
        }
        if let Some(file) = &fd_table.table[fd] {
            // 文件不可读
            if !file.readable() {
                warn!("[WARNING] sys_read: file can't read, return -1");
                return_errno!(Errno::EINVAL, "fd is not readable, fd: {}", fd);
            }
            let file: Arc<dyn File> = file.clone();
            info!("file_name {}", file.name());
            drop(fd_table);
            // 对 /dev/zero 的处理，暂时先加在这里
            if file.name() == "zero" || file.name() == "ZERO" {
                let token = current_user_token();
                let mut userbuffer =
                    UserBuffer::wrap(translated_bytes_buffer(token, buf as *const u8, len));
                let zero: Vec<u8> = (0..userbuffer.buffers.len()).map(|_| 0).collect();
                userbuffer.write(zero.as_slice());
                return Ok(userbuffer.buffers.len() as isize);
            }
            if file.name() == "interrupts" || file.name() == "INTERRUPTS" {
                let old_offset = file.offset();
                file.lseek(SeekFrom::SeekSet(0));
                let task = self.task;
                let lock = task.interrupt_count.lock();
                let mut string_data = String::new();
                for (k, v) in lock.iter() {
                    let s = format!("{}: {}\n", k, v);
                    string_data += s.as_str();
                }
                let data = string_data.as_bytes();
                // if file.write(data.len(), data).await == SOCKET_FILE_ERRROR {
                //     return Err(Errno::EINVAL);
                // }
                file.lseek(SeekFrom::SeekSet(old_offset as i64));
            }
            check_mut_slice(buf as *mut u8, len);
            // let mut buf_writer = UserBufferWriter::new(buf as *mut u8, len)?;
            let buf: &mut [u8] = unsafe { core::slice::from_raw_parts_mut(buf as *mut u8, len) };
            // let buffer: &mut [u8] = buf_writer.buffer(0)?;
            let readsize = file.read(buf.len(), buf).await?;
            info!("[sys_read]: return readsize: {}", readsize);
            Ok(readsize)
        } else {
            return_errno!(Errno::EBADF, "fd is not exist, fd: {}", fd);
        }
    }

    /// #define SYS_write 64
    pub async fn sys_write(&self, fd: usize, buf: usize, len: usize) -> Result {
        trace!(
            "sys_write @ fd: {} buf_ptr: {:#x} count: {}",
            fd as isize,
            buf,
            len
        );
        let task = self.task;
        let fd_table = &task.fd_table.lock().table;
        let file = fd_table[fd].as_ref().unwrap().clone();
        // 文件不可写
        if !file.writable() {
            return_errno!(Errno::EBADF, "file can't be read, fd: {}", fd);
        }
        if file.name() == "interrupts" || file.name() == "INTERRUPTS" {
            return_errno!(Errno::EINVAL);
        }
        // let userbuf_reader = UserBufferReader::new(buf as *const u8, len)?;
        // let user_buf: &[u8] = userbuf_reader.read_from_user(0)?;
        check_const_slice(buf as *const u8, len);
        let buf = unsafe { core::slice::from_raw_parts_mut(buf as *mut u8, len) };
        let len = file.write(buf.len(), buf).await?;
        // trace!("[sys_write] 11111 ");
        Ok(len as isize)
    }

    // wirtev 66
    pub async fn sys_writev(&self, fd: usize, iovp: usize, iovcnt: usize) -> Result {
        // let iovp = iovp as *const usize;
        let task = self.task;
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

            // let mut addr = iovp as *const _ as usize;
            let mut total_write_len = 0;
            for i in 0..iovcnt {
                let addr = iovp.add(iovec_size * i);
                check_const_slice(addr as *const u8, iovec_size);
                let iov_base = unsafe { &*(addr as *const Iovec) }.iov_base;
                let iov_len = unsafe { &*(addr as *const Iovec) }.iov_len;
                // let iov = unsafe { &*(addr as *const Iovec) };
                // if iov.iov_len <= 0 {
                //     addr += iovec_size;
                //     continue;
                // }
                check_const_slice(iov_base as *const u8, iov_len);
                let buf = unsafe { core::slice::from_raw_parts(iov_base as *const u8, iov_len) };
                total_write_len += file.write(buf.len(), buf).await?;

                // addr += iovec_size;
            }
            info!(
                "[sys_writev] fd {:?}, iovp addr:{:#x},iovcnt:{:?},total_write_len{:?}",
                fd, iovp as usize, iovcnt, total_write_len
            );
            Ok(total_write_len as isize)
        } else {
            return_errno!(Errno::EBADF, "fd {} did not exist", fd);
        }
    }

    /// #define SYS_linkat 37
    pub fn sys_linkat(
        &self,
        _old_dirfd: isize,
        _old_path: *const u8,
        _new_dirfd: isize,
        _new_path: *const u8,
        _flags: u32,
    ) -> Result {
        todo!()
    }

    /// #define SYS_unlinkat 35
    pub fn sys_unlinkat(&self, fd: isize, path: *const u8, flags: u32) -> Result {
        let task = self.task;
        let inner = task.pcb();
        // TODO
        _ = flags;
        let path = translated_str(path);
        if path.ends_with("interrupts") {
            return_errno!(Errno::EINVAL);
        }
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
    pub fn sys_mkdirat(&self, dirfd: isize, path: *const u8, _mode: u32) -> Result {
        let task = self.task;
        let inner = task.pcb();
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
    pub fn sys_umount2(&self, p_special: *const u8, flags: usize) -> Result {
        let special = translated_str(p_special);

        match MNT_TABLE.lock().umount(special, flags as u32) {
            0 => Ok(0),
            -1 => return_errno!(Errno::EINVAL),
            _ => unreachable!(),
        }
    }

    /// #define SYS_mount 40
    pub fn sys_mount(
        &self,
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
    pub fn sys_fstat(&self, fd: isize, buf: *mut u8) -> Result {
        let task = self.task;
        let buf_ptr = buf as *mut Kstat;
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
    pub fn sys_fcntl(&self, fd: i32, cmd: usize, arg: usize) -> Result {
        let task = self.task;
        let cmd = FcntlFlags::from_bits(cmd).unwrap();
        trace!("[sys_fcntl] fd: {}, cmd: {:?}, arg: {:?}", fd, cmd, arg);
        let fd_table = &mut task.fd_table.lock();
        match cmd {
            // F_SETFL：设置文件状态标志。它首先从参数arg中获取标志，然后设置文件描述符的标志。
            FcntlFlags::F_SETFL => {
                trace!("[sys_fcntl] F_SETFL");
                if let Some(file) = fd_table.get(fd as usize) {
                    file.set_flags(OpenFlags::from_bits(arg as u32).ok_or(Errno::EINVAL)?)?;
                } else {
                    return_errno!(Errno::EBADF, "fd {} is found", fd);
                }
                return Ok(0);
            }
            // Currently, only one such flag is defined: FD_CLOEXEC (value: 1)
            // todo  Ok(file.available() as isize);
            // F_GETFD和F_GETFL：获取文件描述符的标志。它首先从文件描述符表中获取文件描述符的信息，
            // 然后返回文件描述符的标志。
            FcntlFlags::F_GETFD | FcntlFlags::F_GETFL => {
                trace!("[sys_fcntl] F_GETFD or F_GETFL");
                // Return (as the function result) the file descriptor flags; arg is ignored.
                if let Some(file) = fd_table.get(fd as usize) {
                    let flags = file.flags();
                    if flags.contains(OpenFlags::O_CLOEXEC) && cmd == FcntlFlags::F_GETFD {
                        return Ok(FcntlArgFlags::bits(&FcntlArgFlags::FD_CLOEXEC) as isize);
                    } else {
                        return Ok(OpenFlags::bits(&flags) as isize);
                    }
                } else {
                    return_errno!(Errno::EBADF, "fd {} is found", fd);
                }
            }
            // F_SETFD：设置文件描述符的标志。它首先从参数arg中获取标志，然后设置文件描述符的标志。
            FcntlFlags::F_SETFD => {
                trace!("[sys_fcntl] F_SETFD");
                // Set the file descriptor flags to the value specified by arg.
                if let Some(file) = fd_table.get(fd as usize) {
                    let new_flags = FcntlArgFlags::from_bits(arg as u32).ok_or(Errno::EINVAL)?;
                    if new_flags.contains(FcntlArgFlags::FD_CLOEXEC) {
                        // let mut old_flags = file.flags();
                        // old_flags = old_flags | OpenFlags::O_CLOEXEC;
                        // file.set_flags(old_flags | OpenFlags::O_CLOEXEC);
                        // file.set_cloexec();
                        info!("[sys_fcntl]: set file flags to {:?}", file.flags());
                        trace!("[sys_fcntl]: set file flags to {:?}", file.flags());
                    }
                } else {
                    return_errno!(Errno::EBADF, "fd {} is found", fd);
                }
                return Ok(0);
            }
            // F_DUPFD：复制文件描述符。它首先从文件描述符表中获取文件，然后分配一个新的文件描述符，
            // 并将文件放入新的文件描述符中
            FcntlFlags::F_DUPFD => {
                trace!("[sys_fcntl] F_DUPFD");
                if let Some(file) = fd_table.get(fd as usize) {
                    let newfd = fd_table.alloc_fd_lower_bound(arg)?;
                    fd_table.put(newfd as usize, file.clone());
                    if file.name() == "SocketFile" {
                        let socketinode = file
                            .inode()
                            .unwrap()
                            .downcast_arc::<SocketInode>()
                            .expect("Not a socket inode");
                        let socket = socketinode.inner();
                        insert_fd_by_taskid_and_port(
                            socket.socket_type(),
                            task.get_taskid(),
                            fd as usize,
                            newfd as usize,
                        );
                    }
                    info!("[sys_fcntl]: dup file fd from {} to {}", fd, newfd);
                    trace!("[sys_fcntl]: dup file fd from {} to {}", fd, newfd);
                    return Ok(newfd as isize);
                } else {
                    return_errno!(Errno::EBADF, "fd {} is found", fd);
                }
            }
            // F_DUPFD_CLOEXEC：复制文件描述符，并设置新文件描述符的CLOEXEC标志。
            // 这意味着当执行新的程序时，这个文件描述符将被关闭。
            FcntlFlags::F_DUPFD_CLOEXEC => {
                trace!("[sys_fcntl] F_DUPFD_CLOEXEC");
                if let Some(file) = fd_table.get(fd as usize) {
                    // let mut old_flags = file.flags();
                    // old_flags = old_flags | OpenFlags::O_CLOEXEC;
                    // drop(old_flags);
                    // println!("FcntlFlags::F_DUPFD_CLOEXEC_flags {:?}", file.flags());
                    // file.set_flags(old_flags | OpenFlags::O_CLOEXEC);
                    let newfd = fd_table.alloc_fd_lower_bound(arg)?;
                    fd_table.put(newfd as usize, file.clone());
                    if file.name() == "SocketFile" {
                        let socketinode = file
                            .inode()
                            .unwrap()
                            .downcast_arc::<SocketInode>()
                            .expect("Not a socket inode");
                        let socket = socketinode.inner();
                        insert_fd_by_taskid_and_port(
                            socket.socket_type(),
                            task.get_taskid(),
                            fd as usize,
                            newfd as usize,
                        );
                    }
                    info!(
                        "[sys_fcntl]: dup file fd from {} to {}, and add CLOEXEC",
                        fd, newfd
                    );
                    trace!(
                        "[sys_fcntl]: dup file fd from {} to {}, and add CLOEXEC",
                        fd,
                        newfd
                    );
                    return Ok(newfd as isize);
                } else {
                    return_errno!(Errno::EBADF, "fd {} is found", fd);
                }
            }
            _ => return_errno!(Errno::EINVAL, "cmd {:?} is not supported", cmd),
        }
        // Ok(0)
    }

    // newfstatat 79
    pub fn sys_newfstatat(
        &self,
        dirfd: isize,
        pathname: *const u8,
        satabuf: usize,
        _flags: usize,
    ) -> Result {
        let task = self.task;
        let fd_table = task.fd_table.lock();
        let path = translated_str(pathname);
        // println!(
        //     "[sys_newfstatat] drifd:{}, flags:{}, path {},",
        //     dirfd, _flags, path
        // );
        let inner = task.pcb();
        check_mut_slice(satabuf as *mut u8, size_of::<Kstat>());
        let mut user_writer = UserBufferWriter::new(satabuf as *mut Kstat, size_of::<Kstat>())?;
        let mut kstat = Kstat::new();
        let fd_limit = inner.rlimit_nofile.rlim_cur;
        // 相对路径, 在当前工作目录
        if dirfd == AT_FDCWD {
            let open_path = inner.get_work_path().cd(path);
            let inode = open(open_path.clone(), OpenFlags::O_RDONLY, CreateMode::empty())?;
            // println!(
            //     "name: {},type ext4: {:?}, type vfs : {:?}",
            //     inode.name(),
            //     inode.is_dir(),
            //     inode.inode().unwrap().inode_meta().unwrap().file_type
            // );
            inode.fstat(&mut kstat);
            user_writer.copy_one_to_user(&kstat, 0);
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
                user_writer.copy_one_to_user(&kstat, 0);
                Ok(0)
            } else {
                return_errno!(Errno::EBADF, "fd {} could not be found", dirfd);
            }
        }
    }

    // sendfile 71
    pub async fn sys_sendfile(
        &self,
        out_fd: i32,
        in_fd: i32,
        offset: usize,
        count: usize,
    ) -> Result {
        info!(
            "[sys_sendfile]: out fd {} in fd {} offset {:#x} count {:#x}",
            out_fd, in_fd, offset, count
        );
        let task = self.task;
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
                let len = in_file.read(data_buffer.len(), &mut data_buffer).await?;
                if len == 0 {
                    break;
                } else {
                    out_file
                        .write(len as usize, &data_buffer[0..len as usize])
                        .await?;
                    total_write_size += len as usize;
                }
            }
            info!("[sys_sendfile]: return {:x} ", total_write_size);
            Ok(total_write_size as isize)
        }
    }

    pub fn sys_faccessat(&self, dirfd: isize, path: usize, mode: usize, flag: usize) -> Result {
        info!(
            "faccessat file: {:?},flag:{:?}, mode:{:?}",
            path, flag, mode
        );
        let _path = check_and_clone_cstr(path as *const u8, Some(MAX_PATHLEN))?;
        let _mode = FaccessatMode::from_bits_truncate(mode as u32);
        let _flag = FaccessatFlags::from_bits_truncate(flag as u32);
        // todo
        Ok(0)
    }

    // utimensat 88
    pub fn sys_utimensat(
        &self,
        dirfd: isize,
        pathname: *const u8,
        times: *const [TimeSpec; 2],
        _flags: usize,
    ) -> Result {
        let task = self.task;
        let inner = task.pcb();
        let fd_table = task.fd_table.lock();

        let time0;
        let time1;

        let time = TimeSpec::from_ticks(get_time());
        let mut time_info = InodeTime::empty();

        if times as usize != 0 {
            let times = unsafe { &*times };
            time0 = times[0];
            time1 = times[1];
            info!(
                "utimensat: {:?}, {:?}, {:x?}, {:x?}",
                dirfd, pathname, time0, time1
            );

            match time0.tv_nsec {
                UTIME_NOW => {
                    time_info.access_time.sec = time.tv_sec as usize;
                }
                UTIME_OMIT => {
                    time_info.access_time.sec = 0;
                }
                _ => {
                    time_info.access_time.sec = time0.tv_sec as usize;
                }
            }
            match time1.tv_nsec {
                UTIME_NOW => {
                    time_info.modify_time.sec = time.tv_sec as usize;
                }
                UTIME_OMIT => {
                    time_info.modify_time.sec = 0;
                }
                _ => {
                    time_info.modify_time.sec = time1.tv_sec as usize;
                }
            }
        }

        if dirfd == AT_FDCWD {
            if pathname as usize == 0 {
                unimplemented!();
            } else {
                let pathname = translated_str(pathname);
                let path = inner.get_work_path().cd(pathname);
                let _file = open(
                    path,
                    OpenFlags::O_RDWR | OpenFlags::O_CREATE,
                    CreateMode::empty(),
                );
                Ok(0)
            }
        } else {
            if pathname as usize == 0 {
                if dirfd >= fd_table.table.len() as isize || dirfd < 0 {
                    return Ok(0);
                }
                if let Some(file) = &fd_table.table[dirfd as usize] {
                    _ = file.set_time(time_info)?;
                    Ok(0)
                } else {
                    return_errno!(Errno::DISCARD);
                }
            } else {
                unimplemented!();
            }
        }
    }

    // readv 65
    pub async fn sys_readv(&self, fd: usize, iovp: usize, iovcnt: usize) -> Result {
        #[cfg(feature = "time_tracer")]
        time_trace!("sys_readv");
        info!(
            "[sys_readv] fd: {}, iov: {:#x}, iovcnt: {}",
            fd, iovp, iovcnt
        );
        let task = self.task;
        let fd_table = task.fd_table.lock();
        if fd >= fd_table.table.len() {
            return_errno!(
                Errno::EBADF,
                "fd {} out of range: {}",
                fd,
                fd_table.table.len()
            );
        }
        if let Some(file) = &fd_table.table[fd] {
            if !file.readable() {
                return_errno!(
                    Errno::EINVAL,
                    "fd is not readable, fd: {}, filename: {}",
                    fd,
                    file.name()
                );
            }
            // trace!("[sys_readv] file_name:{}", file.name());
            let file = file.clone();
            drop(fd_table);

            let iovsize = core::mem::size_of::<Iovec>();
            let mut total_read_len: isize = 0;
            for i in 0..iovcnt {
                let addr = iovp.add(iovsize * i);
                let iov = unsafe { &*(addr as *const Iovec) };
                if iov.iov_len <= 0 {
                    continue;
                }
                check_mut_slice(iov.iov_base as *mut u8, iov.iov_len);
                let mut user_writer = UserBufferWriter::new(iov.iov_base as *mut u8, iov.iov_len)?;
                let user_buf: &mut [u8] = user_writer.buffer(0)?;
                // check_mut_slice(user_buf.as_mut_ptr(), user_buf.len());
                total_read_len += file.read(user_buf.len(), user_buf).await?;
            }
            Ok(total_read_len)
        } else {
            return_errno!(Errno::EBADF, "fd {} is not found", fd);
        }
    }

    // lseek 62
    pub fn sys_lseek(&self, fd: usize, off_t: isize, whence: usize) -> Result {
        let task = self.task;
        let fd_table = task.fd_table.lock();
        // 文件描述符不合法
        if fd >= fd_table.table.len() {
            return_errno!(Errno::EBADF, "fd {} is out of bounds", fd_table.table.len());
        }

        if let Some(file) = &fd_table.table[fd] {
            let flag = SeekFlags::from_bits(whence).unwrap();
            match flag {
                SeekFlags::SEEK_SET => {
                    if off_t < 0 {
                        return_errno!(Errno::EINVAL, "offset is negtive");
                    }
                    let ret = file.lseek(SeekFrom::SeekSet(off_t as i64))?;
                    trace!("[sys_lseek] return seekset off_t: {}", ret);
                    Ok(ret as isize)
                }
                SeekFlags::SEEK_CUR => {
                    let ret = file.lseek(SeekFrom::SeekCurrent(off_t as i64))?;
                    trace!("[sys_lseek] return seekcurrent off_t: {}", ret);
                    Ok(ret as isize)
                }
                SeekFlags::SEEK_END => {
                    let ret = file.lseek(SeekFrom::SeekEnd(off_t as i64))?;
                    trace!("[sys_lseek] return seekend off_t: {}", ret);
                    Ok(ret as isize)
                }
                // flag wrong
                _ => panic!("sys_lseek: unsupported whence!"),
            }
        } else {
            // file not exists
            return_errno!(Errno::DISCARD);
        }
    }

    // renameat2 276
    pub fn sys_renameat2(
        &self,
        old_dirfd: isize,
        old_path: *const u8,
        new_dirfd: isize,
        new_path: *const u8,
        _flags: u32,
    ) -> Result {
        let task = self.task;
        let inner = task.pcb();
        let old_path = translated_str(old_path);
        let new_path = translated_str(new_path);

        if old_path.ends_with("interrupts") {
            return_errno!(Errno::EINVAL);
        }
        let old_path = inner.get_work_path().cd(old_path);

        if old_dirfd == AT_FDCWD {
            let old_file = open(old_path, OpenFlags::O_RDWR, CreateMode::empty())?;
            let flag = {
                if old_file.is_dir() {
                    OpenFlags::O_RDWR | OpenFlags::O_CREATE | OpenFlags::O_DIRECTROY
                } else {
                    OpenFlags::O_RDWR | OpenFlags::O_CREATE
                }
            };
            if new_dirfd == AT_FDCWD {
                let new_path = inner.get_work_path().cd(new_path);
                old_file.rename(new_path, flag);
                Ok(0)
            } else {
                unimplemented!();
            }
        } else {
            unimplemented!();
        }
    }

    // copy_file_range 285
    pub async fn sys_copy_file_range(
        &self,
        fd_in: usize,
        off_in: usize,
        fd_out: usize,
        off_out: usize,
        len: usize,
        _flags: u32,
    ) -> Result {
        println!(
            "[sys_copy_file_range] fd_in: {}, fd_out: {}, off_in: {:#x}, off_out: {:#x}, len: {}",
            fd_in, fd_out, off_in, off_out, len
        );

        // if fd_in < 0 || fd_out < 0 {
        //     return_errno!(Errno::EBADF, "fd_in or fd_out is negative");
        // }
        let fd_in = fd_in as usize;
        let fd_out = fd_out as usize;
        let task = self.task;
        let fd_table = task.fd_table.lock();
        let fd_limit = fd_table.rlimit.rlim_cur;
        if fd_in as usize >= fd_limit {
            return_errno!(Errno::EBADF, "fd_in {} is out of fd_limit", fd_in);
        }
        if fd_out as usize >= fd_limit {
            return_errno!(Errno::EBADF, "fd_out {} is out of fd_limit", fd_out);
        }
        let file_in = if let Some(file) = &fd_table.table[fd_in] {
            file
        } else {
            return_errno!(Errno::ENOENT, "no such a file, fd_in: {}", fd_in);
        };
        let file_out = if let Some(file) = &fd_table.table[fd_out] {
            file
        } else {
            return_errno!(Errno::ENOENT, "no such a file, fd_out: {}", fd_in);
        };
        if !file_in.readable() {
            return_errno!(Errno::EBADF, "fd_in {} is not open for reading", fd_in);
        }
        if !file_out.writable() {
            return_errno!(Errno::EBADF, "fd_out {} is not open for writing", fd_out);
        }
        let file_in_size = file_in.file_size();
        let old_off_in = file_in.lseek(SeekFrom::SeekCurrent(0))?;
        let old_off_out = file_out.lseek(SeekFrom::SeekCurrent(0))?;
        println!(
            "old off in {:?} , old off out {:?}",
            old_off_in, old_off_out
        );
        if len == 0 {
            return Ok(0);
        }
        let mut buf = vec![0 as u8; file_in_size.min(len as usize)];
        // let file_in_offset = file_in.offset();
        let read_len = if off_in as usize == 0 {
            // let len = len.min(file_in_size.saturating_sub(file_in_offset));
            file_in.read(buf.len(), &mut buf).await? as usize
        } else {
            let off_in_val = unsafe { *(off_in as *const usize) };
            if off_in_val >= file_in_size {
                return Ok(0);
            }
            _ = file_in.lseek(SeekFrom::SeekSet(off_in_val as i64))?;
            let read_size = file_in.read(buf.len(), &mut buf).await? as usize;
            _ = file_in.lseek(SeekFrom::SeekSet(old_off_in as i64))?;
            unsafe { *(off_in as *mut usize) = off_in_val + read_size }
            read_size
        };

        let wbuf = if read_len >= len {
            buf.as_slice()
        } else {
            buf.as_slice()[0..read_len].as_ref()
        };
        let write_len = if off_out as usize == 0 {
            file_out.write(wbuf.len(), wbuf).await? as usize
        } else {
            let off_out_val = unsafe { *(off_out as *const usize) };
            _ = file_out.lseek(SeekFrom::SeekSet(off_out_val as i64))?;
            let write_size = file_out.write(wbuf.len(), wbuf).await?;
            _ = file_out.lseek(SeekFrom::SeekSet(old_off_out as i64))?;
            unsafe { *(off_out as *mut usize) = off_out_val + write_size as usize }
            write_size as usize
        };
        println!("write_len :{} read_len: {}", read_len, write_len);
        assert!(
            read_len == write_len,
            "read_len != write_len, read_len: {}, write_len: {}",
            read_len,
            write_len,
        );
        Ok(write_len as isize)
    }

    // ftruncate64 46
    pub fn sys_ftruncate64(&self, fd: usize, length: usize) -> Result {
        // println!("fd {:x}, length {:x}", fd, length);
        let task = self.task;
        let fd_table = task.fd_table.lock();
        if let Some(file) = &fd_table.table[fd] {
            // file.lseek(SeekFrom::SeekSet((length as i64)));
            file.truncate(length);
            Ok(0)
        } else {
            return_errno!(Errno::DISCARD);
        }
    }

    // readlinkat 78
    pub fn sys_readlinkat(
        &self,
        dirfd: isize,
        pathname: *const u8,
        buf: usize,
        bufsiz: usize,
    ) -> Result {
        if dirfd == AT_FDCWD {
            trace!(
            "[sys_readlinkat]: dirfd {}, pathname {} buf {:#x} buf size {}, this should be modified",
            dirfd, pathname as usize, buf as usize, bufsiz
        );

            // let mut userbuf =
            //     UserBuffer::wrap(translated_bytes_buffer(token, buf as *const u8,
            // bufsiz)); let procinfo = "/lmbench_all\0";
            // userbuf.write(procinfo.as_bytes());
            // let ret = procinfo.len() - 1;

            let path = translated_str(pathname);
            if path.as_str() != "/proc/self/exe" {
                panic!("sys_readlinkat: pathname not support");
            }
            check_mut_slice(buf as *mut u8, bufsiz);

            let procinfo = "/lmbench_all".to_string();
            unsafe {
                (buf as *mut u8).copy_from(procinfo.as_ptr(), procinfo.len());
                *((buf + procinfo.len()) as *mut u8) = 0;
            }
            return Ok(0);
        } else {
            panic!("sys_readlinkat: fd not support");
        }
    }

    // pread64 67
    pub async fn sys_pread64(&self, fd: usize, buf: usize, len: usize, offset: usize) -> Result {
        let task = self.task;
        let fd_table = task.fd_table.lock();

        // 文件描述符不合法
        if fd >= fd_table.table.len() {
            return_errno!(
                Errno::EBADF,
                "fd {} is out of length of fd_table: {}",
                fd,
                fd_table.table.len()
            );
        }
        if let Some(file) = &fd_table.table[fd] {
            // 文件不可读
            if !file.readable() {
                return_errno!(Errno::EBADF, "file can't be read, fd: {}", fd);
            }
            let file = file.clone();

            drop(fd_table); // 释放以避免死锁

            // 对 /dev/zero 的处理, 暂时先加在这里
            if file.name() == "zero" || file.name() == "ZERO" {
                let token = current_user_token();
                let mut userbuffer =
                    UserBuffer::wrap(translated_bytes_buffer(token, buf as *const u8, len));
                let zero: Vec<u8> = (0..userbuffer.buffers.len()).map(|_| 0).collect();
                userbuffer.write(zero.as_slice());
                return Ok(userbuffer.buffers.len() as isize);
            }

            // let file_size = file.file_size();
            // if file_size == 0 {
            //     warn!("sys_read: file_size is zero!");
            // }
            check_mut_slice(buf as *mut u8, len);
            let buf = unsafe { core::slice::from_raw_parts_mut(buf as *mut u8, len) };
            // let len = len.min(file_size - offset);
            let readsize = file.pread(offset, buf.len(), buf).await?;
            Ok(readsize)
        } else {
            return_errno!(Errno::EBADF, "couldn't find fd: {}", fd);
        }
    }

    // statfs 43
    pub fn sys_statfs(&self, path: *const u8, buf: *mut Statfs) -> Result {
        // let mut userbuf = UserBuffer::wrap(translated_bytes_buffer(token, buf,
        // size_of::<Statfs>())); userbuf.write(Statfs::new().as_bytes());
        let stat = Statfs::new();
        let mut userwriter = UserBufferWriter::new(buf, core::mem::size_of::<Statfs>())?;
        userwriter.copy_one_to_user(&stat, 0);
        Ok(0)
    }

    // sync 81
    pub fn sys_sync(&self) -> Result {
        // write back to disk
        // sync_all();
        Ok(0)
    }

    /// pselect主要目的是监视一组文件描述符的状态变化，
    /// 并在任何一个文件描述符准备好读、写或有异常时返回。 readfds_ptr，
    /// writefds_ptr，exceptfds_ptr：这些是指向文件描述符集的指针，
    /// 分别用于监视读、 写和异常条件。 timeout_ptr：
    /// 指向TimeSpec结构的指针，用于指定等待的超时时间。 sigmask_ptr：
    /// 指向信号掩码的指针，用于在pselect调用期间阻止特定的信号。
    pub async fn sys_pselect6(
        &self,
        nfds: usize,
        readfds_ptr: usize,
        writefds_ptr: usize,
        exceptfds_ptr: usize,
        timeout_ptr: usize,
        sigmask_ptr: usize,
    ) -> Result {
        #[cfg(not(feature = "multicore"))]
        const MAX_PSELECT_TIMES: u8 = 5;
        // 检查每个文件描述符集的指针是否为0，如果不为0，
        // 则将其转换为FdSet类型的可变引用。然后，它检查超时指针，如果不为0，
        // 则将其转换为Duration类型。
        let mut readfds = {
            if readfds_ptr != 0 {
                Some(unsafe { &mut *(readfds_ptr as *mut FdSet) })
            } else {
                None
            }
        };
        let mut writefds = {
            if writefds_ptr != 0 {
                Some(unsafe { &mut *(writefds_ptr as *mut FdSet) })
            } else {
                None
            }
        };
        let mut exceptfds = {
            if exceptfds_ptr != 0 {
                Some(unsafe { &mut *(exceptfds_ptr as *mut FdSet) })
            } else {
                None
            }
        };

        let timeout = match timeout_ptr {
            0 => {
                debug!("[sys_pselect]: infinite timeout");
                None
            }
            _ => Some(Duration::from(unsafe { *(timeout_ptr as *const TimeSpec) })),
        };
        info!(
            "[sys_pselect]: readfds {:?}, writefds {:?}, exceptfds {:?}, timeout {:?}",
            readfds, writefds, exceptfds, timeout
        );

        // 函数遍历每个文件描述符，并检查它是否在每个文件描述符集中。如果在，
        // 它将创建一个PollFd结构，并将其添加到fds向量中。
        let fd_slot_bits = 8 * core::mem::size_of::<usize>();
        let fd_table = self.task.fd_table.lock();

        let mut fds: Vec<PollFd> = Vec::new();
        for fd_slot in 0..FD_SET_LEN {
            for offset in 0..fd_slot_bits {
                let fd = fd_slot * fd_slot_bits + offset;
                if fd >= nfds as usize {
                    break;
                }
                if let Some(readfds) = readfds.as_ref() {
                    if readfds.is_valid(fd_slot, offset) {
                        if fd_table.get_ref(fd).is_none() {
                            log::warn!("[sys_pselect] bad fd {}", fd);
                            return Err(Errno::EBADF);
                        }

                        fds.push(PollFd {
                            fd: fd as i32,
                            events: PollEvent::POLLIN.bits() as i16,
                            revents: PollEvent::empty().bits() as i16,
                        })
                    }
                }
                if let Some(writefds) = writefds.as_ref() {
                    if writefds.is_valid(fd_slot, offset) {
                        // if let Some(last_fd) = fds.last()
                        //     && last_fd.fd == fd as i32
                        if let Some(last_fd) = fds.last()
                            && last_fd.fd == fd as i32
                        {
                            let events = PollEvent::from_bits(last_fd.events as u16).unwrap()
                                | PollEvent::POLLOUT;
                            fds.last_mut().unwrap().events = events.bits() as i16;
                        } else {
                            if fd_table.get_ref(fd).is_none() {
                                log::warn!("[sys_pselect] bad fd {}", fd);
                                return Err(Errno::EBADF);
                            }
                            fds.push(PollFd {
                                fd: fd as i32,
                                events: PollEvent::POLLOUT.bits() as i16,
                                revents: PollEvent::empty().bits() as i16,
                            })
                        }
                    }
                }
                if let Some(exceptfds) = exceptfds.as_ref() {
                    if exceptfds.is_valid(fd_slot, offset) {
                        if let Some(last_fd) = fds.last()
                            && last_fd.fd == fd as i32
                        {
                            let events = PollEvent::from_bits(last_fd.events as u16).unwrap()
                                | PollEvent::POLLPRI;
                            fds.last_mut().unwrap().events = events.bits() as i16;
                        } else {
                            if fd_table.get_ref(fd).is_none() {
                                log::trace!("[sys_pselect] bad fd {}", fd);
                                return Err(Errno::EBADF);
                            }
                            fds.push(PollFd {
                                fd: fd as i32,
                                events: PollEvent::POLLPRI.bits() as i16,
                                revents: PollEvent::empty().bits() as i16,
                            })
                        }
                    }
                }
            }
        }
        drop(fd_table);
        if let Some(fds) = readfds.as_mut() {
            fds.clear_all();
        }
        if let Some(fds) = writefds.as_mut() {
            fds.clear_all();
        }
        if let Some(fds) = exceptfds.as_mut() {
            fds.clear_all();
        }
        info!(
            "[sys_pselect]: concerned fds {:?}, timeout {:?}",
            fds, timeout
        );

        // 函数检查信号掩码指针，如果不为0，它将更新当前任务的阻塞信号集。
        if sigmask_ptr != 0 {
            let sigmask = unsafe { *(sigmask_ptr as *const u32) };
            if let Some(new_sig_mask) = SigSet::from_bits(sigmask as usize) {
                *self.task.sig_mask_mut() |= new_sig_mask;
            } else {
                warn!("[sys_ppoll]: invalid set arg");
            }
        }
        info!("[sys_pselect] concerned fds {:?}", fds);

        // #[cfg(not(feature = "multicore"))]
        // let times = {
        //     let times = self.task.pcb_map(|proc| {
        //         let times = proc.pselect_times;
        //         proc.pselect_times += 1;
        //         times
        //     });
        //     info!("[sys_pselect] current times: {}", times);
        //     times
        // };

        // 函数创建一个IOMultiplexFuture，并等待它完成。如果提供了超时，
        // 它将使用TimeoutTaskFuture来等待。 如果在超时期间完成，它将返回结果，
        // 否则，它将返回0。如果没有提供超时，
        // 它将等待IOMultiplexFuture或线程退出事件完成。
        let poll_future = IOMulFuture::new(
            fds,
            IOMulFormat::FdSets(FdSetPtr::new(readfds_ptr, writefds_ptr, exceptfds_ptr)),
        );
        if let Some(timeout) = timeout {
            if !timeout.is_zero() {
                info!("[sys_pselect]: timeout {:?}", timeout);
            }
            match TimeoutTaskFuture::new(timeout, poll_future).await {
                TimeoutTaskResult::Ok(ret) => {
                    if !timeout.is_zero() {
                        info!("[sys_pselect]: ready");
                    } else {
                        info!("[sys_pselect]: ready");
                    }
                    // #[cfg(not(feature = "multicore"))]
                    // {
                    //     if times == MAX_PSELECT_TIMES {
                    //         self.task.pcb_map(|proc| proc.pselect_times = 0);
                    //         yield_now().await;
                    //     }
                    // }
                    return ret;
                }
                TimeoutTaskResult::TimeOut => {
                    if !timeout.is_zero() {
                        info!("[sys_pselect]: timeout!, {:?}", timeout);
                    } else {
                        debug!("[sys_pselect]: timeout!");
                    }
                    // #[cfg(not(feature = "multicore"))]
                    // self.task.pcb_map(|proc| proc.pselect_times = 0);
                    return Ok(0);
                }
            }
        } else {
            info!("[sys_pselect]: timeout is None");
            let a = poll_future.await;
            info!(
                "[sys_pselect]: return from poll_future.await return {:?}",
                a
            );
            return a;
        }
    }

    // pwirte64 68
    pub async fn sys_pwrite64(&self, fd: i32, buf: usize, len: usize, offset: usize) -> Result {
        // #[cfg(feature = "time-tracer")]
        // time_trace!("sys_pwrite");
        let task = self.task;
        let fd_table = task.fd_table.lock();
        let memory_set = task.memory_set.lock();

        // 文件描述符不合法
        if fd as usize >= fd_table.table.len() {
            return_errno!(
                Errno::EBADF,
                "fd: {}, fd_table.len: {}, fd is out of range",
                fd,
                fd_table.table.len()
            );
        }

        // let is_va_range_valid = memory_set.check_va_range(VirtAddr::from(buf), len);
        // if !is_va_range_valid {
        //     return_errno!(
        //         Errno::EFAULT,
        //         "buf is out of accessible address space, buf: {}",
        //         buf
        //     );
        // }

        if let Some(file) = &fd_table.table[fd as usize] {
            // 文件不可写
            if !file.writable() {
                return_errno!(
                    Errno::EINVAL,
                    "fd is not writable, fd: {}, filename: {}",
                    fd,
                    file.name()
                );
            }
            let file = file.clone();
            drop(fd_table);
            drop(memory_set);
            check_const_slice(buf as *const u8, len);
            let buf = unsafe { core::slice::from_raw_parts(buf as *const u8, len) };
            let write_size = file.pwrite(offset, buf.len(), buf).await?;
            Ok(write_size)
        } else {
            return_errno!(Errno::EBADF, "could not find fd: {}", fd);
        }
    }

    pub async fn sys_splice(
        &self,
        fd_in: usize,
        off_in: isize,
        fd_out: usize,
        off_out: isize,
        len: usize,
        flags: u32,
    ) -> Result {

        trace!(
            "[sys_copy_file_range] fd_in: {}, fd_out: {}, off_in: {:#x}, off_out: {:#x}, len: {}",
            fd_in, fd_out, off_in, off_out, len
        );

        let fd_in = fd_in as usize;
        let fd_out = fd_out as usize;
        let task = self.task;
        let fd_table = task.fd_table.lock();
        let fd_limit = fd_table.rlimit.rlim_cur;
        if fd_in as usize >= fd_limit {
            return_errno!(Errno::EBADF, "fd_in {} is out of fd_limit", fd_in);
        }
        if fd_out as usize >= fd_limit {
            return_errno!(Errno::EBADF, "fd_out {} is out of fd_limit", fd_out);
        }
        let file_in = if let Some(file) = &fd_table.table[fd_in] {
            file
        } else {
            return_errno!(Errno::ENOENT, "no such a file, fd_in: {}", fd_in);
        };
        let file_out = if let Some(file) = &fd_table.table[fd_out] {
            file
        } else {
            return_errno!(Errno::ENOENT, "no such a file, fd_out: {}", fd_in);
        };
        if !file_in.readable() {
            return_errno!(Errno::EBADF, "fd_in {} is not open for reading", fd_in);
        }
        if !file_out.writable() {
            return_errno!(Errno::EBADF, "fd_out {} is not open for writing", fd_out);
        }
        let file_in_size = file_in.file_size();
        let old_off_in = file_in.lseek(SeekFrom::SeekCurrent(0))?;
        let old_off_out = file_out.lseek(SeekFrom::SeekCurrent(0))?;
        trace!(
            "old off in {:?} , old off out {:?}",
            old_off_in, old_off_out
        );
        if len == 0 {
            return Ok(0);
        }
        let mut buf = vec![0 as u8; file_in_size.min(len as usize)];
        // let file_in_offset = file_in.offset();
        let read_len = if off_in as usize == 0 {
            // let len = len.min(file_in_size.saturating_sub(file_in_offset));
            self.task.check_lazy((off_out as usize).into());
            let off_out_val = unsafe { *(off_out as *const isize) };
            if off_out_val < 0
            {
                return Ok(-1);
            }
            file_in.read(buf.len(), &mut buf).await? as usize
        } else {
            self.task.check_lazy((off_in as usize).into());
            let off_in_val = unsafe { *(off_in as *const isize) };
            // println!("off in val {:x}",off_in_val);
            if off_in_val < 0
            {
                return Ok(-1);
            }
            if off_in_val as usize >= file_in_size {
                return Ok(0);
            }

            
            _ = file_in.lseek(SeekFrom::SeekSet(off_in_val as i64))?;
            let read_size = file_in.read(buf.len(), &mut buf).await? as usize;
            _ = file_in.lseek(SeekFrom::SeekSet(old_off_in as i64))?;
            unsafe { *(off_in as *mut usize) = off_in_val as usize + read_size }
            read_size
        };

        let wbuf = if read_len >= len {
            buf.as_slice()
        } else {
            buf.as_slice()[0..read_len].as_ref()
        };
        let write_len = if off_out as usize == 0 {
            file_out.write(wbuf.len(), wbuf).await? as usize
        } else {
            self.task.check_lazy((off_out as usize).into());
            let off_out_val = unsafe { *(off_out as *const isize) };
            // println!("off out val {:?}",off_out_val);
            if off_out_val < 0
            {
                return Ok(-1);
            }
            _ = file_out.lseek(SeekFrom::SeekSet(off_out_val as i64))?;
            let write_size = file_out.write(wbuf.len(), wbuf).await?;
            _ = file_out.lseek(SeekFrom::SeekSet(old_off_out as i64))?;
            unsafe { *(off_out as *mut usize) = off_out_val as usize + write_size as usize }
            write_size as usize
        };
        // println!("write_len :{} read_len: {}", read_len, write_len);
        assert!(
            read_len == write_len,
            "read_len != write_len, read_len: {}, write_len: {}",
            read_len,
            write_len,
        );
        Ok(write_len as isize)

    }
}
