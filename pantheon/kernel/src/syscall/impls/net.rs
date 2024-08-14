use alloc::{boxed::Box, sync::Arc};
use core::ptr::addr_of;

use log::{info, trace, warn};
use nix::OpenFlags;
use smoltcp::socket;
use task::ops::yield_now;
use utils::{
    async_utils::block_on,
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};
use vfs::{file::FileMeta, inode::DowncastArc};

// use virtio_drivers::device::socket;
use crate::{
    fs::{
        ext4::ExtFile,
        fdtable::{self, Fd},
        pipe::make_pipe,
        socketfile::{SocketFile, SocketInode},
    }, kmm::{check_const_slice, check_mut_slice}, knet::{
        address::{KernelEndpoint, SockAddr},
        config::NET_INTERFACE,
        consts::{
            AddressFamily, PosixSocketOption, PosixTcpSocketOptions, Protocol, ShutdownType,
            SOCK_CLOEXEC, SOCK_NONBLOCK, SOL_SOCKET, SOL_TCP,
        },
        port_manager::{
            port_manager_bind, port_manager_can_bind_find, port_manager_can_bind_remove,
        },
        tcp::TCP_MSS,
        PosixSocketType, Socket, SocketType, PORT_MANAGER,
    }, return_errno, syscall::Syscall, task::processor::take_current_task
};

#[derive(Debug)]
struct MyBox<T>(*mut T);

unsafe impl<T> Send for MyBox<T> {}

impl Syscall<'_> {
    /// @brief sys_socket系统调用的实际执行函数
    ///
    /// @param address_family 地址族
    /// @param socket_type socket类型
    /// @param protocol 传输协议
    pub fn sys_socket(&self, address_family: usize, socket_type: usize, protocol: usize) -> Result {
        let address_family = AddressFamily::try_from(address_family as u16)?;
        let socket_type = PosixSocketType::try_from((socket_type & 0xf) as u8)?;
        let protocol = Protocol::from(protocol as u8);

        let socket = <dyn Socket>::new_socket(
            address_family,
            socket_type,
            protocol,
        )?;
        let socket_inode: Arc<SocketInode> = SocketInode::new(socket);
        let socketfile = SocketFile::new(FileMeta::new(OpenFlags::O_RDWR, socket_inode.clone()));
        // // 将 Box 转换为裸指针
        // let into_raw = Box::into_raw(socket);
        // let raw_socket: *mut dyn Socket = into_raw;
        // // 将裸指针转换为 Arc
        // let arc_socket: Arc<dyn Socket> = unsafe { Arc::from_raw(raw_socket) };
        // 把socket添加到当前进程的文件描述符表中
        let mut fdtable = self.task.fd_table.lock();
        let sockfd = fdtable.alloc_fd()?;
        fdtable.put(sockfd as usize, Arc::new(socketfile));
        info!(
            "[sys_socket] sockfd :{} , address_family: {:?}, socket_type: {:?}, protocol: {:?}",
            sockfd, address_family, socket_type, protocol
        );
        trace!(
            "[sys_socket] sockfd :{} , address_family: {:?}, socket_type: {:?}, protocol: {:?}",
            sockfd,
            address_family,
            socket_type,
            protocol
        );
        Ok(sockfd)
    }

    /// @brief sys_bind系统调用的实际执行函数
    ///
    /// @param sockfd 文件描述符
    /// @param addr SockAddr
    /// @param addrlen 地址长度
    ///
    /// @return 成功返回0，失败返回错误码
    pub fn sys_bind(&self, sockfd: usize, addr: usize, addrlen: usize) -> Result {
        // let addr = addr as *const SockAddr;
        info!(
            "[sys_bind] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd, addr, addrlen
        );
        trace!(
            "[sys_bind] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd,
            addr,
            addrlen
        );
        // UserCheck::new().check_readable_slice(addr as *const u8, addrlen as usize)?;
        let endpoint: KernelEndpoint = SockAddr::to_KernelEndpoint(addr, addrlen)?;
        info!("[sys_bind] endpoint before bind : {:?}", endpoint);
        trace!("[sys_bind] endpoint before bind : {:?}", endpoint);
        let task = self.task;
        let mut fd_table = task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::ENOTSOCK)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        let taskid = task.get_taskid();

        match socket.socket_type() {
            SocketType::Tcp => match socket.bind(endpoint, sockfd, taskid) {
                Ok(_) => {
                    info!(
                        "[sys_bind::tcp] task {} bind sockfd {} success",
                        taskid, sockfd
                    );
                    return Ok(0 as isize);
                }
                Err(e) => {
                    info!(
                        "[sys_bind::tcp] task {} bind sockfd {} failed",
                        taskid, sockfd
                    );
                    return Err(e);
                }
            },
            SocketType::Udp => {
                // // 检测端口是否已被占用
                if let KernelEndpoint::Ip(Some(ip)) = endpoint {
                    match port_manager_can_bind_find(SocketType::Udp, ip.port, taskid) {
                        Some(old_fds) => {
                            info!(
                            "[UdpSocket::bind] can not bind, taskid :{} find old_sockfds {:?} and exist port :{} ",
                            taskid,old_fds,ip.port
                        );
                            trace!(
                            "[UdpSocket::bind] can not bind, taskid :{} find old_sockfds {:?} and exist port :{} ",
                            taskid,old_fds,ip.port
                        );
                            // for old_fd in old_fds {
                            // 每个复用端口内部所指向的文件都是同一个，
                            // 且第一个文件描述符是原始的文件描述符，指向的是原始文件
                            let old_fd = old_fds.get(0).unwrap();
                            let old_file = fd_table.get(*old_fd).unwrap();
                            // 将要bind的fd从原来的文件描述符表中删除，并放入old_file
                            let old_socket_file = fd_table.take(sockfd).ok_or(Errno::ENOTSOCK)?;
                            fd_table.put(sockfd, old_file.clone());
                            port_manager_bind(SocketType::Udp, ip.port, sockfd, taskid).unwrap();
                            // }
                            return Ok(0 as isize);
                        }
                        None => {
                            info!("[UdpSocket::bind] can bind");
                            trace!("[UdpSocket::bind] can bind");
                            match socket.bind(endpoint, sockfd, taskid) {
                                Ok(_) => {
                                    // PORT_MANAGER.lock().bind(SocketType::Udp, ip.port, sockfd,
                                    // taskid)?;
                                    info!(
                                        "[sys_bind::udp] task {} bind sockfd {} success",
                                        taskid, sockfd
                                    );
                                    return Ok(0 as isize);
                                }
                                Err(e) => {
                                    info!(
                                        "[sys_bind::udp] task {} bind sockfd {} failed",
                                        taskid, sockfd
                                    );
                                    return Err(e);
                                }
                            }
                        }
                    }
                } else {
                    panic!();
                }
            }
            _ => panic!(),
        }
    }

    /// @brief sys_listen系统调用的实际执行函数
    ///
    /// @param sockfd 文件描述符
    /// @param backlog 队列最大连接数
    ///
    /// @return 成功返回0，失败返回错误码
    pub fn sys_listen(&self, sockfd: usize, backlog: usize) -> Result {
        info!("[sys_listen] sockfd: {:?}, backlog: {:?}", sockfd, backlog);
        trace!("[sys_listen] sockfd: {:?}, backlog: {:?}", sockfd, backlog);
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::ENOTSOCK)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        // let socket = socket as &mut Arc<dyn Socket>;
        socket.listen(backlog);
        info!("[sys_listen] listen success");
        return Ok(0 as isize);
    }

    /// @brief sys_connect系统调用的实际执行函数
    ///
    /// @param fd 文件描述符
    /// @param addr SockAddr
    /// @param addrlen 地址长度
    ///
    /// @return 成功返回0，失败返回错误码
    pub async fn sys_connect(&self, sockfd: usize, addr: usize, addrlen: usize) -> Result {
        info!(
            "[sys_connect] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd, addr, addrlen
        );
        trace!(
            "[sys_connect] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd,
            addr,
            addrlen
        );
        let endpoint: KernelEndpoint = SockAddr::to_KernelEndpoint(addr, addrlen)?;
        info!("[sys_connect] endpoint: {:?}", endpoint);
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::ENOTSOCK)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        // info!("not support ipv6, retrun Err(Errno::EINVAL)");
        let mut socket = socketinode.inner();
        info!("[sys_connect] connect to {:?}", endpoint);
        trace!("[sys_connect] connect to {:?}", endpoint);
        // let socket = socket as &mut Arc<dyn Socket>;
        socket
            .connect(endpoint, sockfd)
            .await;
        return Ok(0 as isize);
    }

    //
    /// @brief sys_accept系统调用的实际执行函数
    /// @param fd 文件描述符
    /// @param addr SockAddr
    /// @param addrlen 地址长度
    ///
    /// @return 成功返回新的文件描述符，失败返回错误码
    /// 未完成，tcp那边卡住了，async await的问题
    pub async fn sys_accept(&self, sockfd: usize, addr: usize, addrlen: usize) -> Result {
        info!(
            "[sys_accept] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd, addr, addrlen
        );
        trace!(
            "[sys_accept] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd,
            addr,
            addrlen
        );
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::ENOTSOCK)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        drop(fd_table);
        let new_fd = socket
            .accept(sockfd, addr, addrlen, 0 as u32)
            .await;
        return new_fd;
    }

    /// sys_accept4 - accept a connection on a socket
    ///
    ///
    /// If flags is 0, then accept4() is the same as accept().  The
    ///    following values can be bitwise ORed in flags to obtain different
    ///    behavior:
    ///
    /// - SOCK_NONBLOCK Set the O_NONBLOCK file status flag on the open file
    ///   description (see open(2)) referred to by the new file descriptor.
    ///   Using this flag saves extra calls to fcntl(2) to achieve the same
    ///   result.
    ///
    /// - SOCK_CLOEXEC Set the close-on-exec (FD_CLOEXEC) flag on the new file
    ///   descriptor.  See the description of the O_CLOEXEC flag in open(2) for
    ///   reasons why this may be useful.
    pub async fn sys_accept4(
        &self,
        sockfd: usize,
        addr: usize,
        addrlen: usize,
        flags: u32,
    ) -> Result {
        // let addr = addr as *mut SockAddr;
        // 如果flags不合法，返回错误
        info!(
            "[sys_accept4] sockfd: {:?}, addr: {:?}, addrlen: {:?}, flags: {:?}",
            sockfd, addr, addrlen, flags
        );
        let mut new_flags = flags;
        if (new_flags & (!(SOCK_CLOEXEC | SOCK_NONBLOCK)).bits()) != 0 {
            return Err(Errno::EINVAL);
        }
        // 如果flags中包含SOCK_CLOEXEC，设置O_CLOEXEC标志
        if SOCK_NONBLOCK.bits() != OpenFlags::O_NONBLOCK.bits()
            && ((new_flags & SOCK_NONBLOCK.bits()) != 0)
        {
            new_flags = (new_flags & !OpenFlags::O_NONBLOCK.bits()) | OpenFlags::O_NONBLOCK.bits();
        }
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        let new_fd = socket
            .accept(sockfd, addr, addrlen, new_flags)
            .await;
        return new_fd;
    }

    /// @brief sys_sendto系统调用的实际执行函数
    ///
    /// @param fd 文件描述符
    /// @param buf 发送缓冲区
    /// @param flags 标志
    /// @param addr SockAddr
    /// @param addrlen 地址长度
    ///
    /// @return 成功返回发送的字节数，失败返回错误码
    pub async fn sys_sendto(
        &self,
        sockfd: usize,
        buf: usize,
        len: usize,
        _flags: u32,
        addr: usize,
        addrlen: usize,
    ) -> Result {
        let socket_addr = MyBox(addr as *mut SockAddr);
        info!(
            "[sys_sendto] sockfd: {}, buf: {:?}, len: {}, flags: {}, addr: {:?}, addrlen: {}",
            sockfd, buf, len, _flags, addr, addrlen
        );
        trace!(
            "[sys_sendto] sockfd: {}, buf: {:?}, len: {}, flags: {}, addr: {:?}, addrlen: {}",
            sockfd,
            buf,
            len,
            _flags,
            addr,
            addrlen
        );
        let endpoint = if socket_addr.0.is_null() {
            None
        } else {
            Some(SockAddr::to_KernelEndpoint(addr, addrlen)?)
        };
        info!("[sys_sendto] endpoint: {:?}", endpoint);
        trace!("[sys_sendto] endpoint: {:?}", endpoint);
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
        let socketfile_flags = socket_file.flags();
        let socket_bits = socketfile_flags.bits();
        // drop(socketfile_flags);
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        check_const_slice(buf as *const u8, len);
        let buf = unsafe { core::slice::from_raw_parts(buf as *const u8, len) };
        // let a = socket.write(buf, endpoint).await;
        // let a = a?;
        // if a == 1000 {
        //     return Ok(0);
        // } else {
        //     return Ok(a);
        // }
        info!("[sys_sendto] will write to {:?}, buf : {:?}", endpoint, buf);
        let ret = match socket.socket_type() {
            SocketType::Tcp => {
                info!("[sys_sendto] socket is TCP");
                socket.write(buf, endpoint, socket_bits).await
            }
            SocketType::Udp => {
                info!("[sys_sendto] socket is UDP");
                socket
                    .connect(endpoint.clone().unwrap(), sockfd)
                    .await?;
                socket.write(buf, endpoint, socket_bits).await
            }
            _ => todo!(),
        };
        // drop(socketfile_flags);
        // yield_now().await;
        info!("[sys_sendto] write finish");

        return ret;
        // Ok(len);
        // let ret = socket.write(buf, endpoint).await;
        // info!("[sys_sendto] write finish");
        // // NET_INTERFACE.poll();
    }

    /// @brief sys_recvfrom系统调用的实际执行函数
    ///
    /// @param fd 文件描述符
    /// @param buf 接收缓冲区
    /// @param flags 标志
    /// @param addr SockAddr
    /// @param addrlen 地址长度
    ///
    /// @return 成功返回接收的字节数，失败返回错误码
    pub async fn sys_recvfrom(
        &self,
        sockfd: usize,
        buf_ptr: usize,
        len: usize,
        _flags: u32,
        addr: usize,
        addrlen: usize,
    ) -> Result {
        let buf_ptr = buf_ptr as *mut u8;
        check_mut_slice(buf_ptr, len);
        let buf = unsafe { core::slice::from_raw_parts_mut(buf_ptr, len) };
        let addr = MyBox(addr as *mut SockAddr);
        let addrlen = MyBox(addrlen as *mut u32);
        info!(
            "[sys_recvfrom] sockfd: {}, buf: {:?}, flags: {}, addr: {:?}, addrlen: {:?}",
            sockfd, buf, _flags, addr.0, addrlen.0
        );
        trace!(
            "[sys_recvfrom] sockfd: {}, buf: {:?}, flags: {}, addr: {:?}, addrlen: {:?}",
            sockfd,
            buf,
            _flags,
            addr.0,
            addrlen.0
        );
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
        let socketfile_flags = socket_file.flags();
        let flags_bit = socketfile_flags.bits();
        // drop(socketfile_flags);
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        let (n, endpoint) = socket.read(buf, sockfd, flags_bit).await;
        // NET_INTERFACE.poll();
        info!("[sys_recvfrom] read {:?} bytes from {:?}", n, endpoint);
        let n = n?;
        // 如果有地址信息，将地址信息写入用户空间
        if !addr.0.is_null() {
            info!("addr is not null");
            let sockaddr_in = SockAddr::from(endpoint);
            unsafe {
                sockaddr_in.write_to_user(addr.0, addrlen.0)?;
            }
        }
        info!("[sys_recvfrom] return size :{:?}", n);
        // if n == 1000 {
        //     return Ok(0);
        // } else {
        //     return Ok(n);
        // }
        return Ok(n);
    }

    /// @brief sys_shutdown系统调用的实际执行函数
    ///
    /// @param fd 文件描述符
    /// @param how 关闭方式
    ///
    /// @return 成功返回0，失败返回错误码
    pub fn sys_shutdown(&self, sockfd: usize, how: usize) -> Result {
        info!("[sys_shutdown] sockfd {}, how {}", sockfd, how);
        trace!("[sys_shutdown] sockfd {}, how {}", sockfd, how);
        // current_process().close_file(sockfd as usize)?;
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let socket = socketinode.inner();
        socket.shutdown(ShutdownType::from_bits_truncate(how as u8))?;
        Ok(0 as isize)
    }

    /// @brief sys_getsockname系统调用的实际执行函数
    ///
    ///  Returns the current address to which the socket
    ///     sockfd is bound, in the buffer pointed to by addr.
    ///
    /// @param fd 文件描述符
    /// @param addr SockAddr
    /// @param addrlen 地址长度
    ///
    /// @return 成功返回0，失败返回错误码
    pub fn sys_getsockname(&self, sockfd: usize, addr: usize, addrlen: *mut u32) -> Result {
        let addr = addr as *mut SockAddr;
        info!(
            "[sys_getsockname] sockfd: {}, addr: {:?}, addrlen: {:?}",
            sockfd, addr, addrlen
        );
        trace!(
            "[sys_getsockname] sockfd: {}, addr: {:?}, addrlen: {:?}",
            sockfd,
            addr,
            addrlen
        );
        if addr.is_null() {
            return Err(Errno::EINVAL);
        }
        info!("[sys_getsockname]");
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
        info!("[sys_getsockname]");
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        info!("[sys_getsockname]");
        let socket = socketinode.inner();
        let kernel_endpoint: KernelEndpoint = socket.get_loacl_endpoint().ok_or(Errno::ENOTSOCK)?;
        info!("[sys_getsockname]");
        let sockaddr_in = SockAddr::from(kernel_endpoint);
        unsafe {
            sockaddr_in.write_to_user(addr, addrlen)?;
            info!("[sys_getsockname]");
        }
        return Ok(0 as isize);
    }

    /// @brief sys_getpeername系统调用的实际执行函数
    ///
    /// @param fd 文件描述符
    /// @param addr SockAddr
    /// @param addrlen 地址长度
    ///
    /// @return 成功返回0，失败返回错误码
    pub fn sys_getpeername(&self, sockfd: usize, addr: usize, addrlen: *mut u32) -> Result {
        let addr = addr as *mut SockAddr;
        info!(
            "[sys_getpeername] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd, addr, addrlen
        );
        trace!(
            "[sys_getpeername] sockfd: {:?}, addr: {:?}, addrlen: {:?}",
            sockfd,
            addr,
            addrlen
        );
        if addr.is_null() {
            return Err(Errno::EINVAL);
        }

        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let socket = socketinode.inner();
        let kernel_endpoint: KernelEndpoint = socket.get_remote_endpoint().ok_or(Errno::EINVAL)?;
        let sockaddr_in = SockAddr::from(kernel_endpoint);
        unsafe {
            sockaddr_in.write_to_user(addr, addrlen)?;
        }
        return Ok(0 as isize);
    }

    /// @brief sys_setsockopt系统调用的实际执行函数
    ///
    /// @param fd 文件描述符
    /// @param level 选项级别
    /// @param optname 选项名称
    /// @param optval 选项值
    /// @param optlen optval缓冲区长度
    pub fn sys_setsockopt(
        &self,
        sockfd: usize,
        level: usize,
        optname: usize,
        optval_ptr: usize,
        optlen: usize,
    ) -> Result {
        // 获取socket
        // let optval = optval as *mut u32;
        info!(
            "[sys_setsockopt] sockfd: {}, level: {}, optname: {}, optval_ptr: {}, optlen: {}",
            sockfd, level, optname, optval_ptr, optlen
        );
        trace!(
            "[sys_setsockopt] sockfd: {}, level: {}, optname: {}, optval_ptr: {}, optlen: {}",
            sockfd,
            level,
            optname,
            optval_ptr,
            optlen
        );
        let mut fd_table = self.task.fd_table.lock();
        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
        let socketinode = socket_file
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        match level as u8 {
            SOL_SOCKET => {
                let optname =
                    PosixSocketOption::try_from(optname as i32).map_err(|_| Errno::ENOPROTOOPT)?;
                let size = unsafe { *(optval_ptr as *mut u32) };
                match optname {
                    PosixSocketOption::SO_SNDBUF => {
                        // 设置发送缓冲区大小
                        socket.set_send_buf_size(size as usize);
                        return Ok(0 as isize);
                    }
                    PosixSocketOption::SO_RCVBUF => {
                        // 设置接收缓冲区大小
                        socket.set_recv_buf_size(size as usize);
                        return Ok(0 as isize);
                    }
                    PosixSocketOption::SO_KEEPALIVE => {
                        // 设置是否保持连接
                        let enabled = unsafe { *(optval_ptr as *const u32) };
                        // info!("[sys_setsockopt] set socket KEEPALIVE: {}", enabled);
                        match enabled {
                            1 => socket.set_keep_alive(true)?,
                            _ => socket.set_keep_alive(false)?,
                        };
                        return Ok(0 as isize);
                    }
                    _ => return Ok(0 as isize), // Err(Errno::ENOPROTOOPT),
                }
            }
            SOL_TCP => {
                let optname = PosixTcpSocketOptions::try_from(optname as i32)
                    .map_err(|_| Errno::ENOPROTOOPT)?;
                // let enabled = unsafe { *(optval_ptr as *const u32) };
                match optname {
                    PosixTcpSocketOptions::NoDelay => {
                        // return max tcp fregment size (MSS)
                        let enabled = unsafe { *(optval_ptr as *const u32) };
                        // info!("[sys_setsockopt] set TCPNODELY: {}", enabled);
                        match enabled {
                            0 => socket.set_nagle_enabled(true)?,
                            _ => socket.set_nagle_enabled(false)?,
                        };
                        return Ok(0 as isize);
                    }
                    _ => return Ok(0 as isize), // Err(Errno::ENOPROTOOPT),
                }
            }
            __ => return Ok(0 as isize), // Err(Errno::ENOPROTOOPT),
        }
    }

    /// @brief sys_getsockopt系统调用的实际执行函数
    ///
    /// 参考：https://man7.org/linux/man-pages/man2/setsockopt.2.html
    ///
    /// @param fd 文件描述符
    /// @param level 选项级别
    /// @param optname 选项名称
    /// @param optval 返回的选项值
    /// @param optlen 返回的optval缓冲区长度
    pub fn sys_getsockopt(
        &self,
        sockfd: usize,
        level: usize,
        optname: usize,
        optval_ptr: *mut u8,
        optlen: *mut u32,
    ) -> Result {
        // 获取socket
        // let optval = optval as *mut u32;
        info!(
        "[sys_getsockopt] sockfd: {:?}, level: {:?}, optname: {:?}, optval_ptr: {:?}, optlen: {:?}",
        sockfd, level, optname, optval_ptr, optlen
    );
        trace!(
        "[sys_getsockopt] sockfd: {:?}, level: {:?}, optname: {:?}, optval_ptr: {:?}, optlen: {:?}",
        sockfd,
        level,
        optname,
        optval_ptr,
        optlen
    );
        let ret = match level as u8 {
            SOL_SOCKET => {
                let optname =
                    PosixSocketOption::try_from(optname as i32).map_err(|_| Errno::ENOPROTOOPT)?;
                match optname {
                    PosixSocketOption::SO_SNDBUF => {
                        let mut fd_table = self.task.fd_table.lock();
                        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
                        let socketinode = socket_file
                            .inode()
                            .unwrap()
                            .downcast_arc::<SocketInode>()
                            .expect("Not a socket inode");
                        let socket = socketinode.inner();
                        // 返回发送缓冲区大小
                        unsafe {
                            *(optval_ptr as *mut u32) = socket.get_send_buf_size() as u32;
                            *(optlen as *mut u32) = core::mem::size_of::<u32>() as u32;
                        }
                        Ok(0)
                    }
                    PosixSocketOption::SO_RCVBUF => {
                        let mut fd_table = self.task.fd_table.lock();
                        let socket_file = fd_table.get_mut(sockfd).ok_or(Errno::EBADF)?;
                        let socketinode = socket_file
                            .inode()
                            .unwrap()
                            .downcast_arc::<SocketInode>()
                            .expect("Not a socket inode");
                        let socket = socketinode.inner();
                        // 返回默认的接收缓冲区大小
                        unsafe {
                            *(optval_ptr as *mut u32) = socket.get_recv_buf_size() as u32;
                            *(optlen as *mut u32) = core::mem::size_of::<u32>() as u32;
                        }
                        Ok(0)
                    }
                    _ => {
                        warn!("[sys_getsockopt] sockfd: {:?}, level: {:?}, optname: {:?}, optval_ptr: {:?}, optlen: {:?}",sockfd,level,optname,optval_ptr,optlen);
                        Ok(0)
                    }
                }
            }
            SOL_TCP => {
                let optname = PosixTcpSocketOptions::try_from(optname as i32)
                    .map_err(|_| Errno::ENOPROTOOPT)?;
                match optname {
                    PosixTcpSocketOptions::MaxSegment => {
                        // return max tcp fregment size (MSS)
                        let len = core::mem::size_of::<u32>();
                        unsafe {
                            *(optval_ptr as *mut u32) = TCP_MSS;
                            *(optlen as *mut u32) = len as u32;
                        }
                        Ok(0)
                    }
                    PosixTcpSocketOptions::Congestion => {
                        // return tcp congestion control algorithm
                        let congestion = "reno";
                        check_const_slice(optval_ptr as *const u8, congestion.len());
                        let buf = unsafe {
                            core::slice::from_raw_parts_mut(optval_ptr as *mut u8, congestion.len())
                        };
                        buf.copy_from_slice(congestion.as_bytes());
                        unsafe {
                            *(optlen as *mut u32) = congestion.len() as u32;
                        }
                        Ok(0)
                    }
                    _ => {
                        warn!("[sys_getsockopt] sockfd: {:?}, level: {:?}, optname: {:?}, optval_ptr: {:?}, optlen: {:?}",sockfd,level,optname,optval_ptr,optlen);
                        Ok(0)
                    }
                }
            }
            __ => {
                warn!("[sys_getsockopt] sockfd: {:?}, level: {:?}, optname: {:?}, optval_ptr: {:?}, optlen: {:?}",sockfd,level,optname,optval_ptr,optlen);
                Ok(0)
            }
        };
        ret
    }

    // pub async fn sys_socketpair(
    //     address_family: usize,
    //     socket_type: usize,
    //     protocol: usize,
    //     fds: &mut [i32],
    // ) -> Result {
    //     // let fds =UserBuffer::new(fds as *mut i32, 2);
    //     let address_family = AddressFamily::try_from(address_family as u16)?;
    //     let socket_type = PosixSocketType::try_from((socket_type & 0xf) as u8)?;
    //     let protocol = Protocol::from(protocol as u8);
    //     info!(
    //         "[sys_socketpair] address_family: {:?}, socket_type: {:?}, protocol:
    // {:?}",         address_family, socket_type, protocol
    //     );
    //     trace!(
    //         "[sys_socketpair] address_family: {:?}, socket_type: {:?}, protocol:
    // {:?}",         address_family,
    //         socket_type,
    //         protocol
    //     );
    //     // let binding = ProcessManager::current_pcb().fd_table();
    //     // let mut fd_table_guard = binding.write();

    //     // let socket1 = <dyn Socket>::new_socket(address_family, socket_type,
    //     // protocol)?; let socket2 = <dyn Socket>::new_socket(address_family,
    //     // socket_type, protocol)?; 创建一对socket
    //     let inode0 = SocketInode::new(<dyn Socket>::new_socket(
    //         address_family,
    //         socket_type,
    //         protocol,
    //     )?);
    //     let inode1 = SocketInode::new(<dyn Socket>::new_socket(
    //         address_family,
    //         socket_type,
    //         protocol,
    //     )?);

    //     let mut fd_table = self.task.fd_table.lock();
    //     let fd0 = fd_table.alloc_fd()? as usize;
    //     let fd1 = fd_table.alloc_fd()? as usize;
    //     // 进行pair
    //     // todo:unsafe???
    //     inode0
    //         .inner()
    //         .connect(KernelEndpoint::Inode(Some(inode1.clone())), fd0)
    //         .await?;
    //     inode1
    //         .inner()
    //         .connect(KernelEndpoint::Inode(Some(inode0.clone())), fd1)
    //         .await?;

    //     let socketfile0 = SocketFile::new(FileMeta::new(OpenFlags::O_RDWR,
    // inode0));     fd_table.put(fd0, Arc::new(socketfile0));

    //     let socketfile1 = SocketFile::new(FileMeta::new(OpenFlags::O_RDWR,
    // inode1));     fd_table.put(fd1, Arc::new(socketfile1));
    //     fds[0] = fd0 as i32;
    //     fds[1] = fd1 as i32;
    //     Ok(0)
    // }

    // socketpair 199
    pub fn sys_socketpair(
        &self,
        domain: isize,
        _type: isize,
        _protocol: isize,
        sv: usize,
    ) -> Result {
        let task = self.task;
        let len = 2 * core::mem::size_of::<u32>();
        let user_sv: &mut [i32] = unsafe { core::slice::from_raw_parts_mut(sv as *mut i32, len) };

        let (sv0, sv1) = make_pipe();

        let mut fd_table = task.fd_table.lock();
        let fd_limit = fd_table.rlimit.rlim_cur;
        let fd0 = fd_table.alloc_fd()? as usize;
        if fd0 >= fd_limit {
            return_errno!(Errno::EMFILE);
        }
        fd_table.table[fd0] = Some(sv0);

        let fd1 = fd_table.alloc_fd()? as usize;
        if fd1 >= fd_limit {
            return_errno!(Errno::EMFILE);
        }
        fd_table.table[fd1] = Some(sv1);

        user_sv[0] = fd0 as i32;
        user_sv[1] = fd1 as i32;
        Ok(0)
    }
}
