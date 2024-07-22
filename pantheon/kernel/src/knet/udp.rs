// #![no_std]
use alloc::{boxed::Box, sync::Arc, vec};
use core::{f32::consts::E, future::Future, task::Poll, time::Duration};

use ktime::timeout::ksleep;
use log::{debug, info, trace};
use nix::OpenFlags;
use smoltcp::{
    iface::SocketHandle,
    phy::PacketMeta,
    socket::{
        self,
        udp::{self, PacketMetadata, SendError, UdpMetadata},
    },
    wire::{IpAddress, IpEndpoint, IpListenEndpoint},
};
use task::ops::yield_now;
use utils::errno::{AsyscallRet, Errno, GeneralRes, Result, SysFuture};
use vfs::File;

use super::{
    address::KernelEndpoint, config::NET_INTERFACE, consts::ShutdownType, tcp::SocketMetadata,
    Socket, SocketOptions, SocketType, PORT_MANAGER, SOCKET_SET,
};
use crate::{
    knet::port_manager::{port_manager_bind, port_manager_get_random_port},
    task::processor::take_current_task,
};
// use crate::{ipc::shm::shm_get_nattch, trap::handler};
#[derive(Debug)]
pub struct UdpSocket {
    pub handle: SocketHandle,
    remote_endpoint: Option<KernelEndpoint>, // 记录远程endpoint提供给connect()， 应该使用IP地址。
    metadata: SocketMetadata,
}
pub const MAX_BUFFER_SIZE: usize = 1 << 17; // 128KB
impl Socket for UdpSocket {
    fn bind(
        &mut self,
        endpoint: KernelEndpoint,
        sockfd: usize,
        taskid: usize,
    ) -> GeneralRes<usize> {
        NET_INTERFACE.poll();
        let mut sockets = SOCKET_SET.lock();
        let socket = sockets.get_mut::<udp::Socket>(self.handle);
        if let KernelEndpoint::Ip(Some(mut ip)) = endpoint {
            // NET_INTERFACE.poll();
            let bind_res = if ip.addr.is_unspecified() {
                info!("[UdpSocket::bind] ip.addr is unspecified");
                // ip.addr为全0，表示本地网络上的广播地址
                // 端口为0则分配随机端口，并更新端口，肯定不重复
                // 端口不为0或者已经被随机分配了端口，被绑定
                if ip.port == 0 {
                    ip.port = port_manager_get_random_port(self.metadata.socket_type, taskid)?;
                    info!("[UdpSocket::bind] bind random port: {}", ip.port);
                }
                socket.bind(ip.port)
            } else {
                info!("[UdpSocket::bind] ip.addr is ok");
                socket.bind(ip)
            };
            // NET_INTERFACE.poll();
            match bind_res {
                Ok(()) => {
                    port_manager_bind(SocketType::Udp, ip.port, sockfd, taskid).unwrap();
                    return Ok(0);
                }
                Err(_) => return Err(Errno::EINVAL),
            }
        } else {
            return Err(Errno::EINVAL);
        }
    }
    fn connect(&mut self, remote_endpoint: KernelEndpoint, sockfd: usize) -> AsyscallRet {
        Box::pin(async move {
            // if let KernelEndpoint::Ip(remote_endpoint) = remote_endpoint {
            //     self.remote_endpoint = remote_endpoint;
            // } else {
            //     return Err(Errno::EINVAL);
            // }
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
            self.remote_endpoint = Some(remote_endpoint);
            NET_INTERFACE.poll();

            // todo:也需不需要进行，因为我们在bind的时候就已经实现判断了，
            // 然后分配了内核的随机端口
            let mut sockets = SOCKET_SET.lock();
            let socket = sockets.get_mut::<udp::Socket>(self.handle);
            let mut local = socket.endpoint();

            info!("[Udp::connect] local: {:?}", local);
            if local.port == 0 {
                info!("[Udp::connect] don't have local");
                // let addr = ::new([0; 16].as_slice());
                // let endpoint = IpListenEndpoint::from(addr);
                let taskid = take_current_task().get_taskid();
                let new_port = port_manager_get_random_port(self.metadata.socket_type, taskid)?;
                let ret = socket.bind(IpListenEndpoint::from(new_port));
                // let ret = socket.bind(local);
                // todo
                // let ret = Ok(0);
                if ret.is_err() {
                    match ret.err().unwrap() {
                        socket::udp::BindError::Unaddressable => {
                            info!("[Udp::bind] unaddr");
                            return Err(Errno::EINVAL);
                        }
                        socket::udp::BindError::InvalidState => {
                            info!("[Udp::bind] invaild state");
                            return Err(Errno::EINVAL);
                        }
                    }
                }
                port_manager_bind(SocketType::Udp, new_port, sockfd, taskid).unwrap();
                // info!("[Udp::bind] bind to {:?}", endpoint);
            }
            // drop(socket);
            drop(sockets);
            info!("[Udp::connect] connect try to poll");
            NET_INTERFACE.poll();
            info!("[Udp::connect] connect return ok(0)");
            Ok(0 as isize)
        })
    }
    fn listen(&mut self, backlog: usize) -> GeneralRes<usize> {
        Err(Errno::EOPNOTSUPP)
    }
    fn shutdown(&self, how: ShutdownType) -> GeneralRes<usize> {
        Err(Errno::ENOSYS)
    }

    fn get_loacl_endpoint(&self) -> Option<KernelEndpoint> {
        let sockets = SOCKET_SET.lock();
        let socket = sockets.get::<udp::Socket>(self.handle);
        let listen_endpoint = socket.endpoint();
        let addr = if listen_endpoint.addr.is_none() {
            IpAddress::v4(127, 0, 0, 1)
        } else {
            listen_endpoint.addr.unwrap()
        };
        return Some(KernelEndpoint::Ip(Some(IpEndpoint::new(
            addr,
            listen_endpoint.port,
        ))));
        // IpEndpoint::new(addr, listen_endpoint.port)
        // if listen_endpoint.port == 0 {
        //     return None;
        // } else {
        //     // 如果listen_endpoint的address是None，意味着“监听所有的地址”。
        //     // 这里假设所有的地址都是ipv4
        //     // TODO: 支持ipv6
        //     let result = IpEndpoint::new(
        //         listen_endpoint.addr.unwrap_or(IpAddress::v4(0, 0, 0, 0)),
        //         listen_endpoint.port,
        //     );

        // }
    }

    fn get_remote_endpoint(&self) -> Option<KernelEndpoint> {
        self.remote_endpoint.clone()
    }

    fn accept(&mut self, sockfd: usize, addr: usize, addrlen: usize, flags: u32) -> AsyscallRet {
        todo!()
    }

    fn socket_type(&self) -> super::SocketType {
        SocketType::Udp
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
        todo!()
    }

    fn set_keep_alive(&self, enabled: bool) -> GeneralRes<usize> {
        todo!()
    }

    fn box_clone(&self) -> Box<dyn Socket> {
        todo!()
    }

    fn get_socket_metadata(&self) -> SocketMetadata {
        todo!()
    }

    fn read<'a>(
        &'a mut self,
        buf: &'a mut [u8],
        sockfd: usize,
        flags: u32,
    ) -> SysFuture<(Result, KernelEndpoint)> {
        Box::pin(async move {
            info!("[UdpSocket::read] ");
            trace!("[UdpSocket::read] sockfd: {:?}", sockfd);
            NET_INTERFACE.poll();
            let flags = OpenFlags::from_bits(flags).unwrap();

            loop {
                // debug!("Wait22 to Read");
                let mut sockets = SOCKET_SET.lock();
                let handle = self.handle;
                let mut socket = sockets.get_mut::<udp::Socket>(handle);
                trace!(
                    "[UdpSocket::read] {:?} <- {:?}",
                    socket.endpoint(),
                    self.remote_endpoint
                );
                if socket.can_recv() {
                    info!("[UdpSocket::read] UdpSocket::read can_recv");
                    trace!("[UdpSocket::read] UdpSocket::read can_recv");
                    if let Ok((size, metadata)) = socket.recv_slice(buf) {
                        info!("UdpSocket::read recv_slice,size:{}", size);
                        trace!("[UdpSocket::read] UdpSocket::read recv_slice,size:{}", size);
                        // drop(socket);
                        // self.remote_endpoint = Some(KernelEndpoint::Ip(Some(metadata.endpoint)));

                        drop(sockets);
                        if size > MAX_BUFFER_SIZE / 2 {
                            // need to be slow
                            ksleep(Duration::from_millis(2)).await;
                        } else {
                            // #[cfg(not(feature = "multi_hart"))]
                            // yield_now().await;
                        }
                        // NET_INTERFACE.poll();
                        return (
                            Ok(size as isize),
                            KernelEndpoint::Ip(Some(metadata.endpoint)),
                        );
                    }
                    info!("[UdpSocket::read] UdpSocket::read dont recv_slice");
                    trace!("[UdpSocket::read] UdpSocket::read dont recv_slice");
                } else {
                    if flags.contains(OpenFlags::O_NONBLOCK) {
                        info!("[UdpRecvFuture::poll] already set nonblock");
                        trace!("[UdpRecvFuture::poll] already set nonblock");
                        return ((Err(Errno::EAGAIN), KernelEndpoint::Ip(None)));
                    }
                    info!("[UdpSocket::read] UdpSocket::read can not recv");
                    trace!("[UdpSocket::read] UdpSocket::read can not recv");
                }
                // drop(socket);
                drop(sockets);
                // NET_INTERFACE.poll();
                info!("[UdpSocket::read] UdpSocket::read dont can_recv,entering yiled_now");
                trace!("[UdpSocket::read] UdpSocket::read dont can_recv,entering yiled_now");
                yield_now().await;
                // } else {
                //     // 如果socket没有连接，则忙等
                //     // return (Err(SystemError::ENOTCONN),
                // Endpoint::Ip(None)); }
                // todo:item
                // SocketHandleItem::sleep(
                //     self.socket_handle(),
                //     EPollEventType::EPOLLIN.bits() as u64,
                //     HANDLE_MAP.read_irqsave(),
                // );
            }
        })
    }

    fn write<'a>(
        &'a self,
        buf: &'a [u8],
        dest_point: Option<KernelEndpoint>,
        flags: u32,
    ) -> AsyscallRet {
        Box::pin(async move {
            info!("UdpSocket::write");
            trace!("[UdpSocket::write]");
            // if !dest_point.is_none() {
            //     self.connect(dest_point.unwrap()).await;
            // }

            let remote_endpoint = {
                if let Some(KernelEndpoint::Ip(Some(ref endpoint))) = dest_point {
                    endpoint
                } else if let Some(KernelEndpoint::Ip(Some(ref endpoint))) = self.remote_endpoint {
                    endpoint
                } else {
                    info!("[UdpSocket::write] UdpSocket::write: remote endpoint is none");
                    trace!("[UdpSocket::write] UdpSocket::write: remote endpoint is none");
                    return Err(Errno::ENOTCONN);
                }
            };
            // debug!("udp write: remote = {:?}", remote_endpoint);
            // NET_INTERFACE.poll();
            let mut sockets = SOCKET_SET.lock();
            let handle = self.handle;
            let mut socket = sockets.get_mut::<udp::Socket>(handle);
            let flags = OpenFlags::from_bits(flags).unwrap();
            // let meta = UdpMetadata {
            //     endpoint: *remote_endpoint,
            //     meta: PacketMeta::default(),
            // };
            trace!(
                "[UdpSocket::write] {:?} -> {:?}  and self.remote_endpoint:{:?}",
                socket.endpoint(),
                remote_endpoint,
                self.remote_endpoint
            );
            // todo:maybe要完善查看bind的端口是否为0，Tanix
            if socket.can_send() {
                info!("[UdpSocket::write] UdpSocket::write: can send");
                trace!("[UdpSocket::write] UdpSocket::write: can send");
                match socket.send_slice(buf, *remote_endpoint) {
                    Ok(()) => {
                        info!("[UdpSocket::write] UdpSocket::write: send slice");
                        trace!("[UdpSocket::write] UdpSocket::write: send slice");
                        // debug!("udp write: send ok");
                        // drop(socket);
                        // self.remote_endpoint = Some(KernelEndpoint::Ip(Some(*remote_endpoint)));
                        drop(sockets);
                        // yield_now().await;
                        NET_INTERFACE.poll();
                        info!(
                            "[UdpSocket::write] UdpSocket::write: send slice ok,size:{}",
                            buf.len()
                        );
                        trace!(
                            "[UdpSocket::write] UdpSocket::write: send slice ok,size:{}",
                            buf.len()
                        );
                        return Ok(buf.len() as isize);
                    }
                    Err(_) => {
                        info!("[UdpSocket::write] UdpSocket::write: send error");
                        trace!("[UdpSocket::write] UdpSocket::write: send error");
                        // debug!("udp write: send err");
                        return Err(Errno::ENOBUFS);
                    }
                }
            } else {
                if flags.contains(OpenFlags::O_NONBLOCK) {
                    info!("[UdpSendFuture::poll] already set nonblock");
                    trace!("[UdpSendFuture::poll] already set nonblock");
                    return Err(Errno::EAGAIN);
                }
                info!("[UdpSocket::write] UdpSocket::write: cant send");
                trace!("[UdpSocket::write] UdpSocket::write: cant send");
                // debug!("udp write: can not send");
                return Err(Errno::ENOBUFS);
            };
        })
    }

    fn pollin(&mut self, waker: Option<core::task::Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        info!("[Udp::pollin] handle:{}", self.handle);
        trace!("[Udp::pollin] handle:{}", self.handle);
        NET_INTERFACE.poll();
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handle;
        let mut socket = sockets.get_mut::<udp::Socket>(handle);
        info!("[Udp::pollin] {} enter", handle);
        if socket.can_recv() {
            log::info!("[Udp::pollin] {} recv buf have item", handle);
            trace!("[Udp::pollin] {} recv buf have item", handle);
            return Ok(true);
        } else {
            info!("[Udp::pollin] {} cant recv", handle);
            if let Some(waker) = waker {
                socket.register_recv_waker(&waker);
            }
            return Ok(false);
        }
    }

    fn pollout(&mut self, waker: Option<core::task::Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        info!("[Udp::pollout] handle:{}", self.handle);
        trace!("[Udp::pollout] handle:{}", self.handle);
        NET_INTERFACE.poll();
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handle;
        let mut socket = sockets.get_mut::<udp::Socket>(handle);
        info!("[Udp::pollin] {} enter", handle);

        if socket.can_send() {
            log::info!("[Udp::pollout] {} tx buf have slots", handle);
            trace!("[Udp::pollout] {} tx buf have slots", handle);
            return Ok(true);
        } else {
            info!("Udp::pollout {} cant send", handle);
            if let Some(waker) = waker {
                socket.register_send_waker(&waker);
            }
            return Ok(false);
        }
    }
}

impl UdpSocket {
    /// 元数据的缓冲区的大小
    pub const DEFAULT_METADATA_BUF_SIZE: usize = 1024;
    /// 默认的接收缓冲区的大小 receive
    pub const DEFAULT_RX_BUF_SIZE: usize = 512 * 1024;
    /// 默认的发送缓冲区的大小 transmiss
    pub const DEFAULT_TX_BUF_SIZE: usize = 512 * 1024;

    /// @brief 创建一个udp的socket
    ///
    /// @param options socket的选项
    ///
    /// @return 返回创建的udp的socket
    pub fn new(options: SocketOptions) -> Self {
        let rx_buffer = udp::PacketBuffer::new(
            vec![udp::PacketMetadata::EMPTY; Self::DEFAULT_METADATA_BUF_SIZE],
            // vec![PacketMetadata::EMPTY, PacketMetadata::EMPTY],
            vec![0; Self::DEFAULT_RX_BUF_SIZE],
        );
        let tx_buffer = udp::PacketBuffer::new(
            vec![udp::PacketMetadata::EMPTY; Self::DEFAULT_METADATA_BUF_SIZE],
            // vec![PacketMetadata::EMPTY, PacketMetadata::EMPTY], /*
            // vec![udp::PacketMetadata::EMPTY; Self::DEFAULT_METADATA_BUF_SIZE], */
            vec![0; Self::DEFAULT_TX_BUF_SIZE],
        );
        let socket = udp::Socket::new(rx_buffer, tx_buffer);

        // 把socket添加到socket集合中，并得到socket的句柄
        let handle = SOCKET_SET.lock().add(socket);

        let metadata = SocketMetadata::new(
            SocketType::Udp,
            Self::DEFAULT_RX_BUF_SIZE,
            Self::DEFAULT_TX_BUF_SIZE,
            Self::DEFAULT_METADATA_BUF_SIZE,
            options,
        );
        info!("[Udp::new] handle:{:?}", handle);
        trace!("[Udp::new] handle:{:?}", handle);
        NET_INTERFACE.poll();
        return Self {
            handle,
            remote_endpoint: None,
            metadata,
        };
    }

    // /// @brief 转化为dyn File
    // pub fn as_trait_file(self: Arc<Self>) -> Arc<dyn File> {
    //     self
    // }
}

impl Drop for UdpSocket {
    fn drop(&mut self) {
        info!(
            "[UdpSocket::drop] drop socket : {} , self.remote_endpoint:{:?}",
            self.handle, self.remote_endpoint
        );
        trace!(
            "[UdpSocket::drop] drop socket : {} , self.remote_endpoint:{:?}",
            self.handle,
            self.remote_endpoint
        );
        let mut sockets = SOCKET_SET.lock();
        let handle = self.handle;
        let mut socket = sockets.get_mut::<udp::Socket>(handle);
        if socket.is_open() {
            socket.close();
        }
        // drop(socket);
        sockets.remove(handle);
        drop(sockets);
        NET_INTERFACE.poll();
    }
}

// impl File for UdpSocket {
//     fn file_meta(&self) ->
// core::result::Result<alloc::sync::Arc<vfs::file::FileMeta>, Errno> {
//         todo!()
//     }

//     fn name(&self) -> alloc::string::String {
//         todo!()
//     }
// }
