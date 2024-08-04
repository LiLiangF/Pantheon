#![allow(dead_code, unused_imports)]
extern crate alloc;
use alloc::{boxed::Box, collections::BTreeMap, sync::Arc};
use core::{fmt::Debug, net, sync::atomic::AtomicUsize, task::Waker};

use address::KernelEndpoint;
use bitflags::bitflags;
use consts::{AddressFamily, Protocol, ShutdownType};
use hashbrown::HashMap;
use kalloc::imp;
use ktime::{get_time, get_time_s};
use lazy_static::lazy_static;
use log::{debug, info, warn};
use nix::OpenFlags;
use num_derive::{FromPrimitive, ToPrimitive};
use port_manager::PortManager;
use smoltcp::{
    iface::{SocketHandle, SocketSet},
    socket::{tcp::Socket as smol_tcpsocket, udp::Socket as smol_udpsocket},
    wire::{IpEndpoint, IpListenEndpoint},
};
use task::tid::TaskId;
use tcp::{SocketMetadata, TcpSocket, TCP_MSS};
use udp::UdpSocket;
use unix::{SeqpacketSocket, StreamSocket};
// use unix::make_unix_socket_pair;
use utils::errno::{AsyscallRet, Errno, GeneralRes, Result, SysFuture};
use vfs::{
    file::FileMeta,
    inode::{DowncastArc, Inode, InodeMeta},
    File,
};
use xmas_elf::program::Flags;

// use fs::{Fd, FdInfo, File, OpenFlags};
use crate::fs::fdtable::{self, Fd, FdTable};
use crate::task::{processor::take_current_task, schedule::UserTaskFuture};

pub mod address;
pub mod config;
pub mod consts;
pub mod port_manager;
pub mod tcp;
pub mod udp;
pub mod unix;
use kernel_sync::{RwLock, SpinMutex};

lazy_static! {
    /// 所有socket的集合
    /// TODO: 优化这里，自己实现SocketSet！！！现在这样的话，不管全局有多少个网卡，每个时间点都只会有1个进程能够访问socket
    pub static ref SOCKET_SET: SpinMutex<SocketSet<'static >> = SpinMutex::new(SocketSet::new(vec![]));


    // // SocketHandle表，每个SocketHandle对应一个SocketHandleItem，
    // /// 注意！：在网卡中断中需要拿到这张表的🔓，在获取读锁时应该确保关中断避免死锁
    // pub static ref HANDLE_MAP: RwLock<HashMap<GlobalSocketHandle, SocketHandleItem>> = RwLock::new(HashMap::new());
    /// 端口管理器
    // pub static ref PORT_MANAGER = PortManager::new();
    pub static ref PORT_MANAGER: SpinMutex<PortManager> = SpinMutex::new(PortManager::new());
}

pub fn get_tcp_socket<T>(handler: SocketHandle, f: impl FnOnce(&mut smol_tcpsocket) -> T) -> T {
    f(&mut SOCKET_SET.lock().get_mut::<smol_tcpsocket>(handler))
    // 向传入的f闭包传入一个An item of a socket set,Item包括meta和socket
    // meta中包含的是handle(一个usize，指向某个切片中的一个)，
    // neighbor_state邻居状态 socket是指向一个enum，然后指向一个具体tcp、
    // udp等的socket
}
pub fn get_udp_socket<T>(handler: SocketHandle, f: impl FnOnce(&mut smol_udpsocket) -> T) -> T {
    f(&mut SOCKET_SET.lock().get_mut::<smol_udpsocket>(handler))
    // 向传入的f闭包传入一个An item of a socket set,Item包括meta和socket
    // meta中包含的是handle(一个usize，指向某个切片中的一个)，
    // neighbor_state邻居状态 socket是指向一个enum，然后指向一个具体tcp、
    // udp等的socket
}
// bitflags! {
//     /// socket type
//     pub struct SocketType: u32 {
//         /// for TCP
//         const SOCK_STREAM = 1 <<
// 0;//数据流套接字，提供面向连接的、可靠的数据传输服务。         /// for UDP
//         const SOCK_DGRAM = 1 <<
// 1;//数据报套接字，提供无连接的、不可靠的数据传输服务。         /// unused now
//         const SOCK_CLOEXEC = 1 << 19;
//     }
// }

/// @brief socket的类型
#[derive(Debug, Clone, Copy, PartialEq)]
pub enum SocketType {
    /// 原始的socket
    Raw,
    /// 用于Tcp通信的 Socket
    Tcp,
    /// 用于Udp通信的 Socket
    Udp,
    /// unix域的 Socket
    Unix,
}

bitflags! {
    /// @brief socket的选项
    #[derive(Default)]
    pub struct SocketOptions: u32 {
        /// 是否阻塞
        const BLOCK = 1 << 0;
        /// 是否允许广播
        const BROADCAST = 1 << 1;
        /// 是否允许多播
        const MULTICAST = 1 << 2;
        /// 是否允许重用地址
        const REUSEADDR = 1 << 3;
        /// 是否允许重用端口
        const REUSEPORT = 1 << 4;
    }
}

// pub const MAX_BUFFER_SIZE: usize = 1 << 15;
// pub const MAX_BUFFER_SIZE: usize = 1 << 16;
pub const MAX_BUFFER_SIZE: usize = 1 << 17; // 128KB

// pub trait Socket: File + Debug {
pub trait Socket: Debug + Send + Sync {
    /// @brief 对应于POSIX的bind函数，用于绑定到本机指定的端点
    ///
    /// The bind() function is used to associate a socket with a particular IP
    /// address and port number on the local machine.
    ///
    /// @param endpoint 要绑定的端点
    ///
    /// @return 返回绑定是否成功
    fn bind(&mut self, addr: KernelEndpoint, sockfd: usize, taskid: usize) -> GeneralRes<usize>;

    /// @brief 对应于POSIX的listen函数，用于监听端点
    ///
    /// @param backlog 最大的等待连接数
    ///
    /// @return 返回监听是否成功
    fn listen(&mut self, backlog: usize) -> GeneralRes<usize>;

    /// @brief 对应于POSIX的connect函数，用于连接到指定的远程服务器端点
    ///
    /// It is used to establish a connection to a remote server.
    /// When a socket is connected to a remote server,
    /// the operating system will establish a network connection with the server
    /// and allow data to be sent and received between the local socket and the
    /// remote server.
    ///
    /// @param endpoint 要连接的端点
    ///
    /// @return 返回连接是否成功
    fn connect(&mut self, endpoint: KernelEndpoint, sockfd: usize) -> AsyscallRet;

    /// @brief 对应于POSIX的accept函数，用于接受连接
    ///
    /// @param endpoint 对端的端点
    ///
    /// @return 返回接受连接是否成功
    fn accept(&mut self, sockfd: usize, addr: usize, addrlen: usize, flags: u32) -> AsyscallRet;

    fn socket_type(&self) -> SocketType;

    fn get_recv_buf_size(&self) -> usize;

    fn get_send_buf_size(&self) -> usize;

    fn set_recv_buf_size(&mut self, size: usize);

    fn set_send_buf_size(&mut self, size: usize);

    /// @brief 获取socket的端点
    ///
    /// @return 返回socket的端点
    fn get_loacl_endpoint(&self) -> Option<KernelEndpoint>;

    /// @brief 获取socket的对端端点
    ///
    /// @return 返回socket的对端端点
    fn get_remote_endpoint(&self) -> Option<KernelEndpoint>;

    /// @brief 对应于 POSIX 的 shutdown 函数，用于关闭socket。
    ///
    /// shutdown() 函数用于启动网络连接的正常关闭。
    /// 当在两个端点之间建立网络连接时，任一端点都可以通过调用其端点对象上的
    /// shutdown() 函数来启动关闭序列。
    /// 此函数向远程端点发送关闭消息以指示本地端点不再接受新数据。
    ///
    /// @return 返回是否成功关闭
    fn shutdown(&self, how: ShutdownType) -> GeneralRes<usize>;

    fn set_nagle_enabled(&self, enabled: bool) -> GeneralRes<usize>;

    fn set_keep_alive(&self, enabled: bool) -> GeneralRes<usize>;
    /// @brief 关闭socket
    ///
    /// 关闭当前socket，释放其占用的资源。drop实现就好了
    // fn close(&mut self);

    /// @brief 设置socket的选项
    ///
    /// @param level 选项的层次
    /// @param optname 选项的名称
    /// @param optval 选项的值
    ///
    /// @return 返回设置是否成功, 如果不支持该选项，返回ENOSYS
    fn setsockopt(&self, _level: usize, _optname: usize, _optval: &[u8]) -> GeneralRes<()> {
        warn!("setsockopt is not implemented");
        Ok(())
    }

    /// @brief 获取socket的元数据
    fn get_socket_metadata(&self) -> SocketMetadata;

    /// @brief 获取box.clone
    fn box_clone(&self) -> Box<dyn Socket>;

    /// @brief 从socket中读取数据，如果socket是阻塞的，那么直到读取到数据才返回
    ///
    /// @param buf 读取到的数据存放的缓冲区
    ///
    /// @return - 成功：(返回读取的数据的长度，读取数据的端点).
    ///         - 失败：错误码
    fn read<'a>(
        &'a mut self,
        buf: &'a mut [u8],
        sockfd: usize,
        flags: u32,
    ) -> SysFuture<(Result, KernelEndpoint)>;

    /// @brief 向socket中写入数据。如果socket是阻塞的，
    /// 那么直到写入的数据全部写入socket中才返回
    ///
    /// @param buf 要写入的数据
    /// @param dest_point 要写入的目的端点，如果是None，那么写入的数据将会被丢弃
    ///
    /// @return 返回写入的数据的长度
    fn write<'a>(
        &'a self,
        buf: &'a [u8],
        dest_point: Option<KernelEndpoint>,
        flags: u32,
    ) -> AsyscallRet;

    // /// @brief 转化为dyn File
    // fn as_trait_file(self: Arc<Self>) -> Option<Arc<dyn File>> {
    //     Some(self)
    // }

    fn pollin(&mut self, _waker: Option<Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        debug!("[Socket_trait::pollin] enter default");
        Ok(true)
    }

    fn pollout(&mut self, _waker: Option<Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        debug!("[File::pollin] enter default");
        Ok(true)
    }
}

impl dyn Socket {
    /// 将socket的信息注册，并分配一个并放入进程的fd_table中
    pub fn new_socket(
        address_family: AddressFamily,
        socket_type: PosixSocketType,
        protocol: Protocol,
    ) -> GeneralRes<Box<dyn Socket>> {
        let socket: Box<dyn Socket> = match address_family {
            AddressFamily::Unix => match socket_type {
                PosixSocketType::Stream => Box::new(StreamSocket::new(SocketOptions::default())),
                PosixSocketType::SeqPacket => {
                    Box::new(SeqpacketSocket::new(SocketOptions::default()))
                }
                _ => {
                    return Err(Errno::EINVAL);
                }
            },
            AddressFamily::INet | AddressFamily::INet6 => match socket_type {
                PosixSocketType::Stream => {
                    Box::new(TcpSocket::new(SocketOptions::default()))
                    // let tcpfile = tcpsocket.as_trait_file().unwrap();
                    // // Arc::new(tcpfile)
                    // tcpfile
                }
                PosixSocketType::Datagram => Box::new(UdpSocket::new(SocketOptions::default())),
                // PosixSocketType::Raw => {
                //     Box::new(RawSocket::new(protocol, SocketOptions::default()))
                // }
                _ => {
                    return Err(Errno::EINVAL);
                }
            },
            _ => {
                info!(
                    "[new_socket] error: dont support address_family: {:?}",
                    address_family
                );
                return Err(Errno::EAFNOSUPPORT);
            }
        };

        // let handle_item = SocketHandleItem::new(None);
        // HANDLE_MAP
        //     .write_irqsave()
        //     .insert(socket.socket_handle(), handle_item);
        Ok(socket)
    }
}

/// @brief posix套接字类型的枚举(这些值与linux内核中的值一致)
#[derive(Debug, Clone, Copy, PartialEq, Eq, ToPrimitive, FromPrimitive)]
pub enum PosixSocketType {
    Stream = 1,
    Datagram = 2,
    Raw = 3,
    Rdm = 4,
    SeqPacket = 5,
    Dccp = 6,
    Packet = 10,
    SockCloexec = 1 << 19,
}

impl TryFrom<u8> for PosixSocketType {
    type Error = Errno;
    fn try_from(x: u8) -> GeneralRes<Self> {
        use num_traits::FromPrimitive;
        return <Self as FromPrimitive>::from_u8(x).ok_or(Errno::EINVAL);
    }
}
