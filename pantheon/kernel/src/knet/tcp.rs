// #![no_std]
extern crate alloc;
use alloc::{
    boxed::Box,
    sync::Arc,
    vec::{self, Vec},
};
use core::{
    f64::consts::E,
    future::Future,
    isize,
    mem::take,
    task::{Context, Poll},
    time::Duration,
};

use log::{info, trace, warn};
use managed::ManagedSlice;
use nix::{info, OpenFlags, Signal};
use smoltcp::{
    iface::SocketHandle,
    socket::{self, tcp},
    wire::{IpAddress, IpEndpoint, IpListenEndpoint},
};
use task::ops::yield_now;
use utils::errno::{self, AsyscallRet, Errno, GeneralRes, Result, SysFuture};
use vfs::{file::FileMeta, File, FileRet};
use xmas_elf::program::Flags;

use super::{
    address::{to_endpoint, KernelEndpoint, SockAddr},
    consts::{ShutdownType, SOCK_CLOEXEC, SOCK_NONBLOCK},
    port_manager::port_manager_bind,
    Socket, SocketOptions, SocketType, PORT_MANAGER, SOCKET_SET,
};
use crate::{
    fs::socketfile::{SocketFile, SocketInode},
    ipc::signal::check_signal,
    kmm::check_const_slice,
    knet::{
        config::NET_INTERFACE,
        get_tcp_socket,
        port_manager::{port_manager_get_random_port, port_manager_remove_and_insert},
        MAX_BUFFER_SIZE,
    },
    task::processor::take_current_task,
};

pub const TCP_MSS_DEFAULT: u32 = 1 << 15;
pub const TCP_MSS: u32 = if TCP_MSS_DEFAULT > MAX_BUFFER_SIZE as u32 {
    MAX_BUFFER_SIZE as u32
} else {
    TCP_MSS_DEFAULT
};

/// @brief 表示 tcp socket
///
/// https://man7.org/linux/man-pages/man7/tcp.7.html
#[derive(Debug, Clone)]
pub struct TcpSocket {
    handles: Vec<SocketHandle>,
    local_endpoint: Option<IpListenEndpoint>,
    remote_endpoint: Option<IpEndpoint>,
    last_state: tcp::State,
    // 是否正在监听
    is_listening: bool,
    metadata: SocketMetadata,
}
#[derive(Debug, Clone)]
/// @brief 在trait Socket的metadata函数中返回该结构体供外部使用
pub struct SocketMetadata {
    /// socket的类型
    pub socket_type: SocketType,
    /// 接收缓冲区的大小
    pub rx_buf_size: usize,
    /// 发送缓冲区的大小
    pub tx_buf_size: usize,
    /// 元数据的缓冲区的大小
    pub metadata_buf_size: usize,
    /// socket的选项
    pub options: SocketOptions,
}
impl SocketMetadata {
    pub fn new(
        socket_type: SocketType,
        rx_buf_size: usize,
        tx_buf_size: usize,
        metadata_buf_size: usize,
        options: SocketOptions,
    ) -> Self {
        Self {
            socket_type,
            rx_buf_size,
            tx_buf_size,
            metadata_buf_size,
            options,
        }
    }
}
impl Socket for TcpSocket {
    fn bind(
        &mut self,
        endpoint: KernelEndpoint,
        sockfd: usize,
        taskid: usize,
    ) -> GeneralRes<usize> {
        if let KernelEndpoint::Ip(Some(mut ip)) = endpoint {
            // 如果端口为0，则分配随机端口，这是内核指定的端口，肯定不重复
            let local = if ip.addr.is_unspecified() {
                info!("[Tcpsocket::bind] ip.addr is unspecified");
                if ip.port == 0 {
                    ip.port = port_manager_get_random_port(self.metadata.socket_type, taskid)?;
                    info!(
                        "[Tcpsocket::bind] change the port to random port:{}",
                        ip.port
                    );
                }
                IpListenEndpoint::from(ip.port)
            } else {
                info!("[Tcpsocket::bind] ip.addr is ok");
                IpListenEndpoint::from(ip)
            };
            port_manager_bind(SocketType::Tcp, local.port, sockfd, taskid).unwrap();
            // todo:检测端口是否已被占用,
            // 用于设置多端口的sys_setsocketopt和sys_getsocketopt复用逻辑，
            // PORT_MANAGER.lock().bind_port(self.metadata.socket_type, ip.port)?;
            // debug!("tcp socket:bind,socket'len={}",self.handle.len());

            self.local_endpoint = Some(local);
            self.is_listening = false;
            return Ok(0);
        }
        return Err(Errno::EINVAL);
    }
    fn connect(&mut self, remote_endpoint: KernelEndpoint, sockfd: usize) -> AsyscallRet {
        Box::pin(async move {
            trace!("[TcpSocket::connect] enter connect");
            let remote_endpoint = match remote_endpoint {
                KernelEndpoint::Ip(Some(IpEndpoint { addr, port })) => {
                    let addr = if addr.is_unspecified() {
                        IpAddress::v4(127, 0, 0, 1)
                    } else {
                        addr
                    };
                    let remote_endpoint = IpEndpoint::new(addr, port);
                    KernelEndpoint::Ip(Some(remote_endpoint))
                }
                _ => {
                    return Err(Errno::EINVAL);
                }
            };
            let remote_endpoint_ref = &remote_endpoint;
            let handle = *self.handles.get(0).unwrap();
            yield_now().await;

            // NET_INTERFACE.poll();
            info!("[Tcp::connect] enter loop");
            self.do_connect(remote_endpoint_ref);
            loop {
                NET_INTERFACE.poll();
                // info!("[tcp::connect]get socket from socket_set");
                let state = get_tcp_socket(handle, |socket| socket.state());
                // info!("[tcp::connect]get socket from socket_set");
                match state {
                    // todo:缺少SynSent
                    tcp::State::Closed => {
                        // close but not already connect, retry
                        info!(
                            "[Tcp::connect] {} already closed, try again, entering yield",
                            handle
                        );
                        self.do_connect(remote_endpoint_ref)?;
                        yield_now().await;
                        // return Err(Errno::EINPROGRESS);
                    }
                    tcp::State::Established => {
                        info!("[Tcp::connect] {} connected, state {:?}", handle, state);
                        yield_now().await;

                        return Ok(0 as isize);
                    }
                    // tcp::State::SynSent => {
                    //     info!("[Tcp::connect] {} state SynSent ", handle);
                    //     NET_INTERFACE.poll();
                    //     let state11 = get_tcp_socket(handle, |socket| socket.state());
                    //     info!("[Tcp::connect] SynSent, state {:?}", state11);
                    //     if state11 == tcp::State::Established {
                    //         return Ok(0 as isize);
                    //     }
                    // }
                    _ => {
                        info!(
                            "[Tcp::connect] {} not connect yet, state {:?}, entering yield",
                            handle, state
                        );
                        yield_now().await;
                    }
                }
            }

            // return Ok(0 as isize);
        })
    }
    /// @brief tcp socket 监听 local_endpoint 端口
    ///
    /// @param backlog 未处理的连接队列的最大长度
    fn listen(&mut self, backlog: usize) -> GeneralRes<usize> {
        if self.is_listening {
            return Ok(0);
        }
        // todo:backlog还未实现的问题
        let local = self.local_endpoint.unwrap();
        let handle = self.handles.get(0).unwrap();
        info!("[Tcp::listen] {:?} listening: {:?}", handle, local);
        // let mut sockets = SOCKET_SET.lock();
        // let tcp_socket =
        // sockets.get_mut::<tcp::Socket>(*self.handles.get(0).unwrap());

        // todo
        info!("[Tcp::listen] get tcp_socket from socket_set");
        // tcp_socket.listen(local).ok();
        self.last_state = get_tcp_socket(*handle, |socket| {
            socket.listen(local).ok();
            socket.state()
        });
        info!(
            "[Tcp::listen] get tcp_socket from socket_set,last_state:{:?}",
            self.last_state
        );
        self.is_listening = true;
        info!("[Tcp::listen] get tcp_socket from socket_set");
        return Ok(0);
    }
    fn accept(&mut self, sockfd: usize, addr: usize, addrlen: usize, flags: u32) -> AsyscallRet {
        Box::pin(async move {
            if !self.is_listening {
                return Err(Errno::EINVAL);
            }
            let current_task = take_current_task();
            let mut fdtable = current_task.fd_table.lock();
            let old_file = fdtable.get(sockfd).unwrap();
            let old_flags = old_file.flags();
            let mut newflags = OpenFlags::O_RDWR;
            // 输入为0，这边没用吧
            if flags & SOCK_NONBLOCK.bits() != 0 {
                newflags |= OpenFlags::O_NONBLOCK;
            }
            if flags & SOCK_CLOEXEC.bits() != 0 {
                newflags |= OpenFlags::O_CLOEXEC;
            }
            // 获取远程的endpoint
            let remote_endpoint = self.do_accept(old_flags).await?;
            let remote_endpoint = KernelEndpoint::Ip(Some(remote_endpoint));
            // 创建一个新的socket，并将原来的endpoint绑定到新的上去
            let mut new_socket = Self::create_new_socket();
            // 为新的连接创建一个新的handle
            let mut socket_set_guard = SOCKET_SET.lock();
            let new_handle = socket_set_guard.add(new_socket);
            // let old_handle = *self.handles.get(0).unwrap();
            // 更新原来的
            // let old_handle =
            //     core::mem::replace(self.handles.get_mut(0).unwrap(), new_handle);
            // info!(
            //     "[TcpSocket::accept] old_handle:{:?},new_handle:{:?}",
            //     old_handle, new_handle
            // );
            // 不能使用new函数，要将handle进行新老socket的替换，new中默认申请了一个新的
            // let old_options = self.metadata.options.clone();
            // 建立新socket的metadata
            let metadata = SocketMetadata::new(
                SocketType::Tcp,
                Self::DEFAULT_TX_BUF_SIZE,
                Self::DEFAULT_RX_BUF_SIZE,
                Self::DEFAULT_METADATA_BUF_SIZE,
                self.metadata.options,
            );

            // let new_socket = TcpSocket::new(old_options);
            // 利用过去的handle生成一个新的TcpSocket,同时完成了bind的工作
            let mut new_tcpsocket = Box::new(TcpSocket {
                handles: vec![new_handle],
                local_endpoint: self.local_endpoint,
                is_listening: false,
                remote_endpoint: None,
                last_state: tcp::State::Closed,
                metadata,
            });
            // todo:check bind is able to cancel and backlog的问题
            drop(socket_set_guard);
            // 更新new_tcpsocket的状态
            new_tcpsocket.listen(0);
            info!("finish listen");
            // 创建新的socketfile然后加入到当前进程的fd_table
            let new_socketinode: Arc<SocketInode> = SocketInode::new(new_tcpsocket);
            let new_socketfile = SocketFile::new(FileMeta::new(newflags, new_socketinode));

            // let new_fd = fdtable.alloc_fd()?;
            // fdtable.put(new_fd as usize, Arc::new(new_socketfile));
            // 若addr不是null,则处理,若为NULL,则不处理
            let new_fd = fdtable.alloc_fd()?;
            let old_file = fdtable.take(sockfd).unwrap();
            fdtable.put(sockfd as usize, Arc::new(new_socketfile));
            fdtable.put(new_fd as usize, old_file);
            port_manager_remove_and_insert(
                SocketType::Tcp,
                self.local_endpoint.unwrap().port,
                sockfd,
                new_fd as usize,
                current_task.get_taskid(),
            );
            let addr = addr as *mut SockAddr;
            match !addr.is_null() {
                true => {
                    info!("[Tcp::accept]: return , write remote_endpoint to user");
                    // 将对端地址写入用户空间
                    let sockaddr_in = SockAddr::from(remote_endpoint);
                    unsafe {
                        sockaddr_in.write_to_user(addr, addrlen as *mut u32)?;
                    }
                }
                false => (),
            }
            return Ok(new_fd);
        })
    }

    fn shutdown(&self, how: ShutdownType) -> GeneralRes<usize> {
        info!("[TcpSocket::shutdown] how {:?}", how);
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handles.get(0).unwrap();
        let mut socket = sockets.get_mut::<tcp::Socket>(*handle);
        if how.contains(ShutdownType::RCV_SHUTDOWN) {
            info!("[TcpSocket::shutdown] socket close");
            socket.close();
        } else {
            info!("[TcpSocket::shutdown] socket abort");
            socket.abort(); // 不再希望接收任何数据，并希望立即重用套接字，
                            // 可以使用[abort](#method.abort)。状态关闭
        }
        // drop(socket);
        drop(sockets);
        NET_INTERFACE.poll();
        Ok(0)
    }

    fn get_loacl_endpoint(&self) -> Option<KernelEndpoint> {
        info!("[TcpSocket::get_local_endpoint] enter get local endpoint");
        let mut listen_endpoint = self.local_endpoint.unwrap();
        let addr = if listen_endpoint.addr.is_none() {
            IpAddress::v4(127, 0, 0, 1)
        } else {
            listen_endpoint.addr.unwrap()
        };
        info!("[TcpSocket::get_local_endpoint] enter get local endpoint");
        return Some(KernelEndpoint::Ip(Some(IpEndpoint::new(
            addr,
            listen_endpoint.port,
        ))));
        // if result.is_none() {
        //     let sockets = SOCKET_SET.lock();
        //     // debug!("tcp socket:endpoint,
        // socket'len={}",self.handle.len());     info!("
        // [TcpSocket::get_local_endpoint] enter None");     let socket
        // = sockets.get::<tcp::Socket>(*self.handles.get(0).unwrap());
        //     if let Some(ep) = socket.local_endpoint() {
        //         result = Some(KernelEndpoint::Ip(Some(ep)));
        //     }
        // }

        // return result;
    }

    // todo:从全局的socket_set中获取socket的远程端点还是直接self中获取，很关键
    fn get_remote_endpoint(&self) -> Option<KernelEndpoint> {
        let sockets = SOCKET_SET.lock();
        // debug!("tcp socket:peer_endpoint, socket'len={}",self.handle.len());

        let socket = sockets.get::<tcp::Socket>(*self.handles.get(0).unwrap());
        return socket
            .remote_endpoint()
            .map(|x| KernelEndpoint::Ip(Some(x)));
        // self.remote_endpoint
        //     .map(|endpoint| KernelEndpoint::Ip(Some(endpoint)))
    }

    fn socket_type(&self) -> SocketType {
        SocketType::Tcp
    }

    fn get_recv_buf_size(&self) -> usize {
        self.metadata.rx_buf_size
    }

    fn get_send_buf_size(&self) -> usize {
        self.metadata.tx_buf_size
    }

    fn set_recv_buf_size(&mut self, size: usize) {
        self.metadata.rx_buf_size = size;
    }

    fn set_send_buf_size(&mut self, size: usize) {
        self.metadata.tx_buf_size = size;
    }

    fn set_nagle_enabled(&self, enabled: bool) -> GeneralRes<usize> {
        if enabled {
            let mut sockets = SOCKET_SET.lock();
            let handle = self.handles.get(0).unwrap();
            let socket = sockets.get_mut::<tcp::Socket>(*handle);
            socket.set_nagle_enabled(enabled)
        }
        Ok(0)
    }

    fn set_keep_alive(&self, enabled: bool) -> GeneralRes<usize> {
        if enabled {
            let mut sockets = SOCKET_SET.lock();
            let handle = self.handles.get(0).unwrap();
            let socket = sockets.get_mut::<tcp::Socket>(*handle);
            socket.set_keep_alive(Some(Duration::from_secs(1).into()));
        }
        Ok(0)
    }

    fn box_clone(&self) -> Box<dyn Socket> {
        todo!()
    }

    fn get_socket_metadata(&self) -> SocketMetadata {
        todo!()
    }

    fn setsockopt(&self, _level: usize, _optname: usize, _optval: &[u8]) -> GeneralRes<()> {
        log::warn!("setsockopt is not implemented");
        Ok(())
    }

    fn read<'a>(
        &'a mut self,
        buf: &'a mut [u8],
        sockfd: usize,
        flags: u32,
    ) -> SysFuture<(Result, KernelEndpoint)> {
        Box::pin(async move {
            // todo:网卡中断这边要判断，dragon
            info!("[TcpSocket::read]");
            let mut sockets = SOCKET_SET.lock();
            let handle = self.handles.get(0).unwrap();
            let mut socket = sockets.get_mut::<tcp::Socket>(*handle);
            self.remote_endpoint = socket.remote_endpoint();
            let flags = OpenFlags::from_bits(flags).unwrap();
            // let current_task = take_current_task();
            // let mut fdtable = current_task.fd_table.lock();
            // let old_file = fdtable.get(sockfd).unwrap();
            // let old_flags = old_file.flags();
            drop(socket);
            drop(sockets);
            loop {
                NET_INTERFACE.poll();
                let mut sockets = SOCKET_SET.lock();
                let handle = self.handles.get(0).unwrap();
                let mut socket = sockets.get_mut::<tcp::Socket>(*handle);
                // 如果socket已经关闭，返回错误
                // if !socket.is_active() {
                //     info!("[TcpSocket::read] Tcp Socket Read Error, socket is closed");
                //     trace!("[TcpSocket::read] Tcp Socket Read Error, socket is closed");
                //     return (Err(Errno::ENOTCONN), KernelEndpoint::Ip(None));
                // }
                info!("[TcpSocket::read] state become {:?}", socket.state());
                trace!("[TcpSocket::read] state become {:?}", socket.state());
                if socket.state() == tcp::State::CloseWait || socket.state() == tcp::State::TimeWait
                // || socket.state() ==tcp::State::FinWait2
                {
                    return (Ok(0 as isize), KernelEndpoint::Ip(None));
                }
                // 使用may_recv()检查是否可以接收数据，和recv_slice()接收数据
                if socket.may_recv() {
                    info!("[TcpSocket::read] Tcp Socket Read, may_recv");
                    trace!("[TcpSocket::read] Tcp Socket Read, may_recv");
                    // if !socket.can_recv() {

                    // } else {
                    match socket.recv_slice(buf) {
                        Ok(size) => {
                            info!("[TcpSocket::read] Tcp Socket recv_slice, size:{}", size);
                            trace!("[TcpSocket::read] Tcp Socket recv_slice, size: {}", size); // 说明接收到了
                            if size > 0 {
                                // todo:need to be slow;
                                // if len > MAX_BUFFER_SIZE / 2 {
                                //     ksleep(Duration::from_millis(2)).await;
                                // } else {
                                //     #[cfg(not(feature = "multi_hart"))]
                                //     thread::yield_now().await;
                                // }
                                // 将远端的地址返回
                                let endpoint = if let Some(p) = self.remote_endpoint {
                                    p
                                } else {
                                    return (Err(Errno::ENOTCONN), KernelEndpoint::Ip(None));
                                };
                                trace!("[TcpSocket::read] return");
                                // drop(socket);
                                drop(sockets);
                                // NET_INTERFACE.poll();
                                // yield_now().await;
                                return (Ok(size as isize), KernelEndpoint::Ip(Some(endpoint)));
                            } else {
                                drop(sockets);
                                yield_now().await;
                            }
                        }
                        Err(tcp::RecvError::InvalidState) => {
                            warn!("[TcpSocket::read] Tcp Socket Read Error,InvalidState");
                            trace!("[TcpSocket::read] Tcp Socket Read Error, InvalidState");
                            return (Err(Errno::ENOTCONN), KernelEndpoint::Ip(None));
                        }
                        Err(tcp::RecvError::Finished) => {
                            // //todo: 对端写端已关闭，我们应该关闭读端
                            // HANDLE_MAP
                            //     .write_irqsave()
                            //     .get_mut(&self.socket_handle())
                            //     .unwrap()
                            //     .shutdown_type_writer()
                            //     .insert(ShutdownType::RCV_SHUTDOWN);
                            trace!("[TcpSocket::read] Tcp Socket Read Error,Finished");
                            return (Err(Errno::ENOTCONN), KernelEndpoint::Ip(None));
                            // }
                        }
                    }
                } else {
                    // info!("[TcpRecvFuture::poll] cannot recv yet");
                    if flags.contains(OpenFlags::O_NONBLOCK) {
                        info!("[TcpRecvFuture::poll] already set nonblock");
                        info!("[TcpRecvFuture::poll] already set nonblock");
                        return (Err(Errno::EAGAIN), KernelEndpoint::Ip(None));
                    }
                    info!("[TcpSocket::read] Tcp Socket Read, dont may_recv,retrun error");
                    trace!("[TcpSocket::read] Tcp SocketRead, dont may_recv, retrun error"); // drop(socket);
                    drop(sockets);
                    return (Err(Errno::ENOTCONN), KernelEndpoint::Ip(None));
                }
                // todo:item
                // SocketHandleItem::sleep(
                //     self.socket_handle(),
                //     (EPollEventType::EPOLLIN.bits() |
                // EPollEventType::EPOLLHUP.bits()) as u64,
                //     HANDLE_MAP.read_irqsave(),
                // );
            }
        })
    }

    // fn read<'a>(
    //     &'a mut self,
    //     buf: &'a mut [u8],
    //     sockfd: usize,
    // ) -> SysFuture<(Result, KernelEndpoint)> {
    //     Box::pin(async move {
    //         // todo:网卡中断这边要判断，dragon
    //         info!("[TcpSocket::read]");
    //         let current_task = take_current_task();
    //         let mut fdtable = current_task.fd_table.lock();
    //         let old_file = fdtable.get(sockfd).unwrap();
    //         let old_flags = old_file.flags();
    //         self.do_recvf(buf, old_flags).await
    //     })
    // }
    fn write<'a>(
        &'a self,
        buf: &'a [u8],
        _dest_point: Option<KernelEndpoint>,
        flags: u32,
    ) -> AsyscallRet {
        Box::pin(async move {
            // todo:网卡中断这边要判断，dragon
            info!("[TcpSocket::write]");
            let mut sockets = SOCKET_SET.lock();
            let handle = self.handles.get(0).unwrap();
            let mut socket = sockets.get_mut::<tcp::Socket>(*handle);
            let flags = OpenFlags::from_bits(flags).unwrap();
            // 使用is_open()检查socket是否打开，使用can_send()检查是否可以发送数据，
            // 使用send_slice()发送数据
            if socket.is_open() {
                info!("[TcpSocket::write] TcpSocket is open");
                if socket.can_send() {
                    info!("[TcpSocket::write] TcpSocket can send");
                    match socket.send_slice(buf) {
                        Ok(size) => {
                            info!("[TcpSocket::write] TcpSocket is send slice,size:{}", size);
                            // todo:need to be slow;
                            // if len > MAX_BUFFER_SIZE / 2 {
                            //     ksleep(Duration::from_millis(2)).await;
                            // } else {
                            //     #[cfg(not(feature = "multi_hart"))]
                            //     thread::yield_now().await;
                            // }
                            // drop(socket);
                            drop(sockets);
                            NET_INTERFACE.poll();
                            yield_now().await;
                            return Ok(size as isize);
                        }
                        Err(e) => {
                            info!("[TcpSocket::write] Tcp Socket Write Error {e:?}");
                            return Err(Errno::ENOBUFS);
                        }
                    }
                } else {
                    if flags.contains(OpenFlags::O_NONBLOCK) {
                        info!("[TcpSendFuture::poll] already set nonblock");
                        return Err(Errno::EAGAIN);
                    }
                    info!("[TcpSocket::write] TcpSocket can not send");
                    return Err(Errno::ENOBUFS);
                }
            }
            info!("[TcpSocket::write] TcpSocket is not open");
            return Err(Errno::ENOTCONN);
        })
    }

    fn pollin(&mut self, waker: Option<core::task::Waker>) -> GeneralRes<bool> {
        info!("[TcpSocket::pollin]");
        trace!("[TcpSocket::pollin]");
        // todo:一定要实现，io相关，ioqueue
        NET_INTERFACE.poll();
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handles.get(0).unwrap();
        let mut socket = sockets.get_mut::<tcp::Socket>(*handle);
        info!("[TcpSocket::pollin] Tcp_handle:{} enter pollin", *handle);
        trace!("[TcpSocket::pollin] Tcp_handle:{} enter pollin", *handle);
        // 如果套接字可以接收数据（socket.can_recv() 返回 true），则打印日志并返回
        // Ok(true)。
        if socket.can_recv() {
            info!("[Tcp::pollin] {} recv buf have item", *handle);
            trace!("[Tcp::pollin] {} recv buf have item", *handle);
            return Ok(true);
        } else if socket.state() == tcp::State::CloseWait
            || socket.state() == tcp::State::FinWait2
            || socket.state() == tcp::State::TimeWait
            || (self.last_state == tcp::State::Listen && socket.state() == tcp::State::Established)
            || socket.state() == tcp::State::SynReceived
        {
            // if socket.state() == tcp::State::Closed {
            //     // let remote_endpoint = self.remote_endpoint;
            //     // self.connect()
            //     return Err(Errno::ENOTCONN);
            // }
            // 如果套接字处于 CloseWait、FinWait2、TimeWait、SynReceived 状态，或者套接字从
            // Listen 状态变为 Established 状态，那么也打印日志并返回 Ok(true)。
            info!("[Tcp::pollin] state become {:?}", socket.state());
            trace!("[Tcp::pollin] state become {:?}", socket.state());
            return Ok(true);
        } else {
            // 如果套接字不能接收数据，并且不满足上述状态，那么打印日志，注册
            // waker（如果提供了的话），并返回 Ok(false)。
            info!("[Tcp::pollin] nothing to read, state {:?}", socket.state());
            trace!("[Tcp::pollin] nothing to read, state {:?}", socket.state());
            // self.last_state = socket.state();
            if let Some(waker) = waker {
                socket.register_recv_waker(&waker);
            }
            return Ok(false);
        }
    }

    fn pollout(&mut self, waker: Option<core::task::Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        NET_INTERFACE.poll();
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handles.get(0).unwrap();
        let mut socket = sockets.get_mut::<tcp::Socket>(*handle);
        info!("Tcp_handle:{} enter pollout", *handle);
        if socket.can_send() {
            info!("[Tcp::pollout] {} tx buf have slots", *handle);
            return Ok(true);
        } else {
            info!("[Tcp::pollout] cant send");
            if let Some(waker) = waker {
                socket.register_send_waker(&waker);
            }
            return Ok(false);
        }
        // return Ok(true);
    }
}

impl TcpSocket {
    /// 元数据的缓冲区的大小
    pub const DEFAULT_METADATA_BUF_SIZE: usize = 1024;
    /// 默认的接收缓冲区的大小 receive
    pub const DEFAULT_RX_BUF_SIZE: usize = 512 * 1024;
    /// 默认的发送缓冲区的大小 transmiss
    pub const DEFAULT_TX_BUF_SIZE: usize = 512 * 1024;

    /// TcpSocket的特殊事件，用于在事件等待队列上sleep
    pub const CAN_CONNECT: u64 = 1u64 << 63;
    pub const CAN_ACCPET: u64 = 1u64 << 62;

    /// @brief 创建一个tcp的socket
    ///
    /// @param options socket的选项
    ///
    /// @return 返回创建的tcp的socket
    pub fn new(options: SocketOptions) -> Self {
        // 创建handles数组并把socket添加到socket集合中，并得到socket的句柄，
        // 然后把句柄添加到handles数组中，默认为第一个socket，
        // 后面的get(0)就是取第一个socket
        let handles: Vec<SocketHandle> = vec![SOCKET_SET.lock().add(Self::create_new_socket())];

        let metadata = SocketMetadata::new(
            SocketType::Tcp,
            Self::DEFAULT_RX_BUF_SIZE,
            Self::DEFAULT_TX_BUF_SIZE,
            Self::DEFAULT_METADATA_BUF_SIZE,
            options,
        );
        // debug!("when there's a new tcp socket,its'len: {}",handles.len());

        let port = port_manager_get_random_port(SocketType::Tcp, take_current_task().get_taskid())
            .unwrap() as u16;
        info!("[Tcp::new] handle:{:?}, port : {}", handles, port);
        trace!("[Tcp::new] handle:{:?}, port : {}", handles, port);
        NET_INTERFACE.poll();
        return Self {
            handles,
            local_endpoint: Some(IpListenEndpoint::from(port)),
            remote_endpoint: None,
            last_state: tcp::State::Closed,
            is_listening: false,
            metadata,
        };
    }
    /// # create_new_socket - 创建新的TCP套接字
    ///
    /// 该函数用于创建一个新的TCP套接字，并返回该套接字的引用。
    fn create_new_socket() -> tcp::Socket<'static> {
        // 初始化tcp的buffer
        let rx_buffer = tcp::SocketBuffer::new(vec![0; Self::DEFAULT_RX_BUF_SIZE]);
        let tx_buffer = tcp::SocketBuffer::new(vec![0; Self::DEFAULT_TX_BUF_SIZE]);
        tcp::Socket::new(rx_buffer, tx_buffer)
    }

    fn do_connect(&mut self, remote_endpoint: &KernelEndpoint) -> GeneralRes<()> {
        // NET_INTERFACE.poll();
        if let KernelEndpoint::Ip(remote_endpoint) = remote_endpoint {
            self.remote_endpoint = *remote_endpoint;
        } else {
            trace!("[do_connect] error");
            return Err(Errno::EINVAL);
        }
        trace!("[do_connect]");
        // let local_endpoint = match self.local_endpoint {
        //     Some(ep) => ep,
        //     None => {
        //         info!(
        //             "[Tcp::do_connect] local_endpoint is None, get random port for
        // local endpoint"         );
        //         let temp_port =
        // PORT_MANAGER.lock().get_random_port(self.metadata.socket_type)?;
        //         IpListenEndpoint::from(temp_port)
        //     }
        // };
        let local_endpoint = self.local_endpoint.unwrap();
        trace!("[do_connect]");
        info!(
            "[Tcp::do_connect] local: {:?}, remote: {:?}",
            local_endpoint, self.remote_endpoint
        );
        let remote_endpoint = self.remote_endpoint.unwrap();
        trace!("[do_connect]");
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handles.get(0).unwrap();
        trace!("[do_connect]");
        let socket = sockets.get_mut::<tcp::Socket>(*handle);
        // let net_interface_inner =NET_INTERFACE.inner.lock().as_mut().unwrap();
        // todo:change the write type
        let mut binding = NET_INTERFACE.inner.lock();
        let a = binding.as_mut().unwrap();
        let context = a.iface.context();
        let ret = socket.connect(context, remote_endpoint, local_endpoint);
        trace!("[do_connect]");
        if ret.is_err() {
            log::info!(
                "[Tcp::do_connect]  {} connect error occur, ret:{:?}",
                handle,
                ret
            );
            log::trace!(
                "[Tcp::do_connect]  {} connect error occur, ret:{:?}",
                handle,
                ret
            );
            match ret.err().unwrap() {
                tcp::ConnectError::Unaddressable => return Err(Errno::EINVAL),
                tcp::ConnectError::InvalidState => return Err(Errno::EISCONN),
            }
        }
        trace!("[do_connect]");
        trace!(
            "[Tcp::do_connect] berfore poll socket state: {}",
            socket.state()
        );
        Ok(())
    }

    async fn do_accept(&mut self, flags: OpenFlags) -> GeneralRes<IpEndpoint> {
        TcpAcceptFuture::new(self, flags).await
    }
    async fn do_recvf(&mut self, buf: &mut [u8], flags: OpenFlags) -> (Result, KernelEndpoint) {
        match TcpRecvFuture::new(self, buf, flags).await {
            (Ok(size), kernel_endpoint) => {
                yield_now().await;
                return (Ok(size), kernel_endpoint);
            }
            (Err(e), kernel_endpoint) => return (Err(e), kernel_endpoint),
        }
    }
    // async fn do_sendf(&mut self, buf: &[u8], flags: OpenFlags) -> Result {
    //     match TcpSendFuture::new(self, buf, flags).await? {
    //         Ok(size) => {
    //             yield_now().await;
    //             Ok(size)
    //         }
    //         Err(e) => Err(e),
    //     }
    // }

    // /// @brief 转化为dyn File
    // pub fn as_trait_file(self: Arc<Self>) -> Arc<dyn File> {
    //     self
    // }
}

struct TcpAcceptFuture<'a> {
    socket: &'a mut TcpSocket,
    flags: OpenFlags,
}

impl<'a> TcpAcceptFuture<'a> {
    fn new(socket: &'a mut TcpSocket, flags: OpenFlags) -> Self {
        Self { socket, flags }
    }
}

impl<'a> Future for TcpAcceptFuture<'a> {
    type Output = GeneralRes<IpEndpoint>;
    fn poll(
        mut self: core::pin::Pin<&mut Self>,
        cx: &mut core::task::Context<'_>,
    ) -> Poll<Self::Output> {
        NET_INTERFACE.poll();
        let mut socket_set_guard = SOCKET_SET.lock();
        // todo:Get the corresponding activated handler
        // 从自己的套接字集合并查找第一个处于活动状态的套接字的索引位置

        let mut socket =
            socket_set_guard.get_mut::<tcp::Socket>(*self.socket.handles.get(0).unwrap());
        // 判断是否is_open
        if !socket.is_open() {
            info!("[TcpAcceptFuture::poll] this socket is not open");
            trace!("[TcpAcceptFuture::poll] this socket is not open");
            return Poll::Ready(Err(Errno::EINVAL));
        }
        // 更新状态,因为这个last_state
        if socket.state() == tcp::State::SynReceived || socket.state() == tcp::State::Established {
            self.socket.last_state = socket.state();
            info!("[TcpAcceptFuture::poll] state become {:?}", socket.state());
            trace!("[TcpAcceptFuture::poll] state become {:?}", socket.state());
            return Poll::Ready(Ok(socket.remote_endpoint().unwrap()));
            // return Poll::Ready(Err(SyscallErr::EINVAL));
        }
        info!(
            "[TcpAcceptFuture::poll] not syn yet, state {:?}",
            socket.state()
        );
        trace!(
            "[TcpAcceptFuture::poll] not syn yet, state {:?}",
            socket.state()
        );
        // if self.flags.contains(OpenFlags::NONBLOCK) {
        //     log::info!("[TcpAcceptFuture::poll] flags set nonblock");
        //     return Poll::Ready(Err(SyscallErr::EAGAIN));
        // }
        // 好像很重要
        socket.register_recv_waker(cx.waker());
        // Poll::Pending
        drop(socket_set_guard);
        NET_INTERFACE.poll();
        cx.waker().clone().wake();
        // return Poll::Pending;
        let pending = take_current_task().pending_signals.lock();
        if let Some(siginfo) = pending.has_expect_signal(vec![Signal::SIGALRM]) {
            return Poll::Ready(Err(Errno::EINTR));
        } else {
            return Poll::Pending;
        }
    }
}

struct TcpRecvFuture<'a> {
    socket: &'a TcpSocket,
    buf: ManagedSlice<'a, u8>,
    flags: OpenFlags,
}

impl<'a> TcpRecvFuture<'a> {
    fn new<S>(socket: &'a TcpSocket, buf: S, flags: OpenFlags) -> Self
    where
        S: Into<ManagedSlice<'a, u8>>,
    {
        Self {
            socket,
            buf: buf.into(),
            flags,
        }
    }
}

impl<'a> Future for TcpRecvFuture<'a> {
    type Output = (Result, KernelEndpoint);
    fn poll(
        self: core::pin::Pin<&mut Self>,
        cx: &mut core::task::Context<'_>,
    ) -> core::task::Poll<Self::Output> {
        NET_INTERFACE.poll();
        let mut socket_set_guard = SOCKET_SET.lock();
        // todo:Get the corresponding activated handler
        // 从自己的套接字集合并查找第一个处于活动状态的套接字的索引位置

        let mut socket =
            socket_set_guard.get_mut::<tcp::Socket>(*self.socket.handles.get(0).unwrap());

        if socket.state() == tcp::State::CloseWait || socket.state() == tcp::State::TimeWait {
            info!("[TcpRecvFuture::poll] state become {:?}", socket.state());
            trace!("[TcpRecvFuture::poll] state become {:?}", socket.state());
            return Poll::Ready((Ok(0), KernelEndpoint::Ip(None)));
        }
        if !socket.may_recv() {
            info!(
                "[TcpRecvFuture::poll] err when recv, state {:?}",
                socket.state()
            );
            trace!(
                "[TcpRecvFuture::poll] err when recv, state {:?}",
                socket.state()
            );
            return Poll::Ready((Err(Errno::ENOTCONN), KernelEndpoint::Ip(None)));
        }
        info!("[TcpRecvFuture::poll] state {:?}", socket.state());
        trace!("[TcpRecvFuture::poll] state {:?}", socket.state());
        if !socket.can_recv() {
            info!("[TcpRecvFuture::poll] cannot recv yet");
            trace!("[TcpRecvFuture::poll] cannot recv yet");
            if self.flags.contains(OpenFlags::O_NONBLOCK) {
                info!("[TcpRecvFuture::poll] already set nonblock");
                trace!("[TcpRecvFuture::poll] already set nonblock");
                return Poll::Ready((Err(Errno::EAGAIN), KernelEndpoint::Ip(None)));
            }
            socket.register_recv_waker(cx.waker());
            cx.waker().clone().wake();
            return Poll::Pending;
        }
        info!("[TcpRecvFuture::poll] start to recv...");
        trace!("[TcpRecvFuture::poll] start to recv...");
        let this = self.get_mut();
        info!(
            "[TcpRecvFuture::poll] {:?} <- {:?}",
            socket.local_endpoint(),
            socket.remote_endpoint()
        );
        trace!(
            "[TcpRecvFuture::poll] {:?} <- {:?}",
            socket.local_endpoint(),
            socket.remote_endpoint()
        );
        let ret = Poll::Ready(match socket.recv_slice(&mut this.buf) {
            Ok(nbytes) => {
                info!("[TcpRecvFuture::poll] recv {} bytes", nbytes);
                trace!("[TcpRecvFuture::poll] recv {} bytes", nbytes);
                if nbytes > 0 {
                    let endpoint = if let Some(p) = socket.remote_endpoint() {
                        p
                    } else {
                        return Poll::Ready((Err(Errno::ENOTCONN), KernelEndpoint::Ip(None)));
                    };
                    trace!("[TcpSocket::read] return");
                    // NET_INTERFACE.poll();
                    // yield_now().await;
                    (Ok(nbytes as isize), KernelEndpoint::Ip(Some(endpoint)))
                } else {
                    cx.waker().clone().wake();
                    return Poll::Pending;
                }
            }
            Err(_) => (Err(Errno::ENOTCONN), KernelEndpoint::Ip(None)),
        });
        NET_INTERFACE.poll();
        ret
    }
}

// struct TcpSendFuture<'a> {
//     socket: &'a TcpSocket,
//     buf: &'a [u8],
//     flags: OpenFlags,
// }

// impl<'a> TcpSendFuture<'a> {
//     fn new(socket: &'a TcpSocket, buf: &'a [u8], flags: OpenFlags) -> Self {
//         Self { socket, buf, flags }
//     }
// }

// impl<'a> Future for TcpSendFuture<'a> {
//     type Output = (Result, KernelEndpoint);
//     fn poll(
//         self: core::pin::Pin<&mut Self>,
//         cx: &mut core::task::Context<'_>,
//     ) -> core::task::Poll<Self::Output> {
//         NET_INTERFACE.poll();
//         let mut socket_set_guard = SOCKET_SET.lock();
//         let mut socket =
//
// socket_set_guard.get_mut::<tcp::Socket>(*self.socket.handles.get(0).
// unwrap());         if !socket.may_send() {
//             info!("[TcpSendFuture::poll] err when send");
//             trace!("[TcpSendFuture::poll] err when send");
//             return Poll::Ready(Err(Errno::ENOTCONN));
//         }
//         if !socket.can_send() {
//             info!("[TcpSendFuture::poll] cannot send yet");
//             trace!("[TcpSendFuture::poll] cannot send yet");
//             if self.flags.contains(OpenFlags::O_NONBLOCK) {
//                 info!("[TcpSendFuture::poll] already set nonblock");
//                 trace!("[TcpSendFuture::poll] already set nonblock");
//                 return Poll::Ready(Err(Errno::EAGAIN));
//             }
//             socket.register_send_waker(cx.waker());
//             return Poll::Pending;
//         }
//         info!("[TcpSendFuture::poll] start to send...");
//         trace!("[TcpSendFuture::poll] start to send...");
//         let this = self.get_mut();
//         info!(
//             "[TcpSendFuture::poll] {:?} -> {:?}",
//             socket.local_endpoint(),
//             socket.remote_endpoint()
//         );
//         trace!(
//             "[TcpSendFuture::poll] {:?} -> {:?}",
//             socket.local_endpoint(),
//             socket.remote_endpoint()
//         );
//         let ret = Poll::Ready(match socket.send_slice(&mut this.buf) {
//             Ok(nbytes) => {
//                 info!("[TcpSendFuture::poll] send {} bytes", nbytes);
//                 trace!("[TcpSendFuture::poll] send {} bytes", nbytes);
//                 Ok(nbytes as isize)
//             }
//             Err(_) => Err(Errno::ENOTCONN),
//         });
//         NET_INTERFACE.poll();
//         ret
//     }
// }

impl Drop for TcpSocket {
    fn drop(&mut self) {
        info!(
            "[TcpSocket::drop] drop socket {}, localep {:?}",
            self.handles.get(0).unwrap(),
            self.local_endpoint
        );
        NET_INTERFACE.poll();
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handles.get(0).unwrap();
        let socket = sockets.get_mut::<tcp::Socket>(*handle);
        if socket.is_open() {
            socket.close();
        }
        info!("[TcpSocket::drop] after state is {:?}", socket.state());
        // drop(socket);
        drop(sockets);
        NET_INTERFACE.poll();
        let mut sockets = SOCKET_SET.lock();
        sockets.remove(*handle);
        drop(sockets);
        NET_INTERFACE.poll();
    }
}
