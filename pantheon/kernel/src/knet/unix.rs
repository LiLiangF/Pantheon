// #![no_std]
extern crate alloc;
use alloc::{
    boxed::Box,
    sync::Arc,
    vec::{self, Vec},
};
use core::{f64::consts::E, future::Future, isize, task::Poll, time::Duration};

use kernel_sync::{RwLock, SpinMutex};
use log::{info, warn};
use managed::ManagedSlice;
use nix::OpenFlags;
use smoltcp::{
    iface::SocketHandle,
    socket::{self, tcp},
    wire::{IpEndpoint, IpListenEndpoint},
};
use spin::Spin;
use task::ops::yield_now;
use utils::errno::{self, AsyscallRet, Errno, GeneralRes, Result, SysFuture};
use vfs::{file::FileMeta, File, FileRet};

use super::{address::KernelEndpoint, tcp::SocketMetadata, Socket, SocketOptions, SocketType};
use crate::fs::socketfile::SocketInode;
/// 流式套接字
/// 通常对应于TCP协议，提供面向连接的、可靠的、双向的、基于字节流的通信。
/// 数据以连续流的形式发送，没有固定的边界，因此接收方不知道消息的开始和结束，
/// 需要应用层协议来解决这个问题。
/// 适用于需要大量数据传输且对数据完整性要求高的场景，如文件传输、Web服务器等。
#[derive(Debug, Clone)]
pub struct StreamSocket {
    metadata: SocketMetadata,
    buffer: Arc<SpinMutex<Vec<u8>>>,
    peer_inode: Option<Arc<SocketInode>>,
    // handle: Fd,
}

impl StreamSocket {
    /// 默认的元数据缓冲区大小
    pub const DEFAULT_METADATA_BUF_SIZE: usize = 1024;
    /// 默认的缓冲区大小
    pub const DEFAULT_BUF_SIZE: usize = 64 * 1024;

    /// # 创建一个 Stream Socket
    ///
    /// ## 参数
    /// - `options`: socket选项
    pub fn new(options: SocketOptions) -> Self {
        let buffer = Arc::new(SpinMutex::new(Vec::with_capacity(Self::DEFAULT_BUF_SIZE)));

        let metadata = SocketMetadata::new(
            SocketType::Unix,
            Self::DEFAULT_BUF_SIZE,
            Self::DEFAULT_BUF_SIZE,
            Self::DEFAULT_METADATA_BUF_SIZE,
            options,
        );

        Self {
            metadata,
            buffer,
            peer_inode: None,
            // handle: GlobalSocketHandle::new_kernel_handle(),
        }
    }
    // pub fn write_buffer(&self, buf: &[u8]) -> Result {
    //     let mut buffer = self.buffer.lock();

    //     let len = buf.len();
    //     if buffer.capacity() - buffer.len() < len {
    //         return Err(Errno::ENOBUFS);
    //     }
    //     buffer.extend_from_slice(buf);

    //     Ok(len as isize)
    // }
}

impl Socket for StreamSocket {
    fn bind(
        &mut self,
        addr: super::address::KernelEndpoint,
        sockfd: usize,
        taskid: usize,
    ) -> GeneralRes<usize> {
        todo!()
    }

    fn listen(&mut self, backlog: usize) -> GeneralRes<usize> {
        todo!()
    }

    fn connect(&mut self, endpoint: super::address::KernelEndpoint, sockfd: usize) -> AsyscallRet {
        Box::pin(async move {
            if self.peer_inode.is_some() {
                return Err(Errno::EISCONN);
            }

            if let KernelEndpoint::Inode(inode) = endpoint {
                self.peer_inode = inode;
                Ok(0)
            } else {
                Err(Errno::EINVAL)
            }
        })
    }

    fn accept(&mut self, sockfd: usize, addr: usize, addrlen: usize, flags: u32) -> AsyscallRet {
        todo!()
    }

    fn socket_type(&self) -> SocketType {
        SocketType::Unix
    }

    fn get_recv_buf_size(&self) -> usize {
        todo!()
    }

    fn get_send_buf_size(&self) -> usize {
        todo!()
    }

    fn set_recv_buf_size(&mut self, size: usize) {
        todo!()
    }

    fn set_send_buf_size(&mut self, size: usize) {
        todo!()
    }

    fn get_loacl_endpoint(&self) -> Option<super::address::KernelEndpoint> {
        todo!()
    }

    fn get_remote_endpoint(&self) -> Option<super::address::KernelEndpoint> {
        todo!()
    }

    fn shutdown(&self, how: super::consts::ShutdownType) -> GeneralRes<usize> {
        todo!()
    }

    fn set_nagle_enabled(&self, enabled: bool) -> GeneralRes<usize> {
        todo!()
    }

    fn set_keep_alive(&self, enabled: bool) -> GeneralRes<usize> {
        todo!()
    }

    fn get_socket_metadata(&self) -> SocketMetadata {
        todo!()
    }

    fn box_clone(&self) -> Box<dyn Socket> {
        todo!()
    }

    fn read<'a>(
        &'a mut self,
        buf: &'a mut [u8],
        sockfd: usize,
        flags: u32,
    ) -> SysFuture<(Result, super::address::KernelEndpoint)> {
        Box::pin(async move {
            let mut buffer = self.buffer.lock();

            let len = core::cmp::min(buf.len(), buffer.len());
            buf[..len].copy_from_slice(&buffer[..len]);

            let _ = buffer.split_off(len);

            (
                Ok(len as isize),
                KernelEndpoint::Inode(self.peer_inode.clone()),
            )
        })
    }

    fn write<'a>(
        &'a self,
        buf: &'a [u8],
        dest_point: Option<super::address::KernelEndpoint>,
        flags: u32,
    ) -> AsyscallRet {
        Box::pin(async move {
            if self.peer_inode.is_none() {
                return Err(Errno::ENOTCONN);
            }

            let peer_inode = self.peer_inode.clone().unwrap();
            let mut buffer = self.buffer.lock();
            let len = buf.len();
            if buffer.capacity() - buffer.len() < len {
                return Err(Errno::ENOBUFS);
            }
            buffer.extend_from_slice(buf);
            Ok(len as isize)
        })
    }
}

/// 顺序分组套接字）:
/// 介于流式套接字（StreamSocket）和数据报套接字（如UDP）之间，提供面向连接的、
/// 可靠的、双向的、基于记录的通信。 数据以独立的、有序的、
/// 固定边界的记录（分组）发送，每个分组都完整保存了发送时的边界，
/// 接收方可以明确知道每个消息的开始和结束。
/// 适用于需要同时保证数据传输的可靠性和消息边界明确的场景，如某些实时通信系统。

#[derive(Debug, Clone)]
pub struct SeqpacketSocket {
    metadata: SocketMetadata,
    buffer: Arc<SpinMutex<Vec<u8>>>,
    peer_inode: Option<Arc<SocketInode>>,
    // handle: GlobalSocketHandle,
}

impl SeqpacketSocket {
    /// 默认的元数据缓冲区大小
    pub const DEFAULT_METADATA_BUF_SIZE: usize = 1024;
    /// 默认的缓冲区大小
    pub const DEFAULT_BUF_SIZE: usize = 64 * 1024;

    /// # 创建一个 Seqpacket Socket
    ///
    /// ## 参数
    /// - `options`: socket选项
    pub fn new(options: SocketOptions) -> Self {
        let buffer = Arc::new(SpinMutex::new(Vec::with_capacity(Self::DEFAULT_BUF_SIZE)));

        let metadata = SocketMetadata::new(
            SocketType::Unix,
            Self::DEFAULT_BUF_SIZE,
            Self::DEFAULT_BUF_SIZE,
            Self::DEFAULT_METADATA_BUF_SIZE,
            options,
        );

        Self {
            metadata,
            buffer,
            peer_inode: None,
            // handle: GlobalSocketHandle::new_kernel_handle(),
        }
    }
    // pub fn write_buffer(&self, buf: &[u8]) -> Result {
    //     let mut buffer = self.buffer.lock();

    //     let len = buf.len();
    //     if buffer.capacity() - buffer.len() < len {
    //         return Err(Errno::ENOBUFS);
    //     }
    //     buffer.extend_from_slice(buf);

    //     Ok(len as isize)
    // }
}

impl Socket for SeqpacketSocket {
    fn bind(
        &mut self,
        addr: super::address::KernelEndpoint,
        sockfd: usize,
        taskid: usize,
    ) -> GeneralRes<usize> {
        todo!()
    }

    fn listen(&mut self, backlog: usize) -> GeneralRes<usize> {
        todo!()
    }

    fn connect(&mut self, endpoint: super::address::KernelEndpoint, sockfd: usize) -> AsyscallRet {
        Box::pin(async move {
            if self.peer_inode.is_some() {
                return Err(Errno::EISCONN);
            }

            if let KernelEndpoint::Inode(inode) = endpoint {
                self.peer_inode = inode;
                Ok(0)
            } else {
                Err(Errno::EINVAL)
            }
        })
    }

    fn accept(&mut self, sockfd: usize, addr: usize, addrlen: usize, flags: u32) -> AsyscallRet {
        todo!()
    }

    fn socket_type(&self) -> SocketType {
        SocketType::Unix
    }

    fn get_recv_buf_size(&self) -> usize {
        todo!()
    }

    fn get_send_buf_size(&self) -> usize {
        todo!()
    }

    fn set_recv_buf_size(&mut self, size: usize) {
        todo!()
    }

    fn set_send_buf_size(&mut self, size: usize) {
        todo!()
    }

    fn get_loacl_endpoint(&self) -> Option<super::address::KernelEndpoint> {
        todo!()
    }

    fn get_remote_endpoint(&self) -> Option<super::address::KernelEndpoint> {
        todo!()
    }

    fn shutdown(&self, how: super::consts::ShutdownType) -> GeneralRes<usize> {
        todo!()
    }

    fn set_nagle_enabled(&self, enabled: bool) -> GeneralRes<usize> {
        todo!()
    }

    fn set_keep_alive(&self, enabled: bool) -> GeneralRes<usize> {
        todo!()
    }

    fn get_socket_metadata(&self) -> SocketMetadata {
        todo!()
    }

    fn box_clone(&self) -> Box<dyn Socket> {
        todo!()
    }

    fn read<'a>(
        &'a mut self,
        buf: &'a mut [u8],
        sockfd: usize,
        flags: u32,
    ) -> SysFuture<(Result, super::address::KernelEndpoint)> {
        Box::pin(async move {
            let mut buffer = self.buffer.lock();

            let len = core::cmp::min(buf.len(), buffer.len());
            buf[..len].copy_from_slice(&buffer[..len]);

            let _ = buffer.split_off(len);

            (
                Ok(len as isize),
                KernelEndpoint::Inode(self.peer_inode.clone()),
            )
        })
    }

    fn write<'a>(
        &'a self,
        buf: &'a [u8],
        dest_point: Option<super::address::KernelEndpoint>,
        flags: u32,
    ) -> AsyscallRet {
        Box::pin(async move {
            if self.peer_inode.is_none() {
                return Err(Errno::ENOTCONN);
            }

            let peer_inode = self.peer_inode.clone().unwrap();
            let mut buffer = self.buffer.lock();
            let len = buf.len();
            if buffer.capacity() - buffer.len() < len {
                return Err(Errno::ENOBUFS);
            }
            buffer.extend_from_slice(buf);
            Ok(len as isize)
        })
    }
}
