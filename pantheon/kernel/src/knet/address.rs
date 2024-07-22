// #![no_std]
use core::{
    cmp::min,
    mem::size_of,
    slice::{from_raw_parts, from_raw_parts_mut},
};

use log::{debug, info, warn};
use smoltcp::wire::{IpAddress, IpEndpoint, IpListenEndpoint, Ipv4Address, Ipv6Address};

extern crate alloc;
use alloc::{collections::BTreeMap, sync::Arc};

use bitflags::bitflags;
use kernel_sync::SpinMutex;
use nix::OpenFlags;
use utils::errno::{AsyscallRet, Errno, GeneralRes, Result};
use vfs::File;

// use fs::{Fd, FdInfo, File, OpenFlags};
use crate::{
    fs::fdtable::{Fd, FdTable},
    kmm::{check_const_slice, check_mut_slice},
    knet::PORT_MANAGER,
};
use crate::{fs::socketfile::SocketInode, task::processor::take_current_task};
type Mutex<T> = SpinMutex<T>;
use super::consts::AddressFamily;

#[derive(Debug, Clone, Copy, PartialEq, PartialOrd, Eq, Ord)]
#[repr(C)]
pub struct SockAddrIpv4 {
    /// 地址协议族
    pub sin_family: u16,
    /// Ipv4 的端口
    pub sin_port: u16,
    /// Ipv4 的地址
    pub sin_addr: u32,
    /// 零位，用于后续扩展
    pub sin_zero: [u8; 8],
}

#[derive(Debug, Clone, Copy, PartialEq, PartialOrd, Eq, Ord)]
#[repr(C)]
pub struct SockAddrIpv6 {
    /// 地址协议族
    pub sin6_family: u16,
    /// Ipv6 的端口
    pub sin6_port: u16,
    /// Ipv6 的流信息
    pub sin6_flowinfo: u32,
    /// Ipv6 的地址
    pub sin6_addr: [u8; 16],
    /// IPv6 的范围ID
    pub sin6_scope_id: u32,
}

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct SockAddrUnix {
    pub sun_family: u16,
    pub sun_path: [u8; 108],
}

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct SockAddrLinklayer {
    pub sll_family: u16,
    pub sll_protocol: u16,
    pub sll_ifindex: u32,
    pub sll_hatype: u16,
    pub sll_pkttype: u8,
    pub sll_halen: u8,
    pub sll_addr: [u8; 8],
}

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct SockAddrNetlink {
    nl_family: u16,
    nl_pad: u16,
    nl_pid: u32,
    nl_groups: u32,
}

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct SockAddrPlaceholder {
    pub family: u16,
    pub data: [u8; 14],
}

#[repr(C)]
#[derive(Clone, Copy)]
pub union SockAddr {
    pub family: u16, // 地址协议族,用于match分配
    pub addr_ipv4: SockAddrIpv4,
    pub addr_ipv6: SockAddrIpv6,
    pub addr_unix: SockAddrUnix,
    pub addr_linklayer: SockAddrLinklayer,
    pub addr_netlink: SockAddrNetlink,
    pub addr_ph: SockAddrPlaceholder,
}

#[derive(Debug, Clone)]
pub enum KernelEndpoint {
    /// 链路层端点
    // LinkLayer(LinkLayerEndpoint),
    /// 网络层端点
    Ip(Option<IpEndpoint>),
    // Ipv6(Option<Ipv6Endpoint>),
    /// inode端点
    Inode(Option<Arc<SocketInode>>),
    // todo: 增加NetLink机制后，增加NetLink端点
}

impl SockAddr {
    /// @brief 把用户传入的SockAddr转换为Endpoint结构体
    pub fn to_KernelEndpoint(addr: usize, len: usize) -> GeneralRes<KernelEndpoint> {
        // todo: 检查用户地址是否合法
        // UserCheck(
        //     VirtAddr::new(addr as usize),
        //     core::mem::size_of::<SockAddr>(),
        // )
        // .map_err(|_| SystemError::EFAULT)?;
        let addr = addr as *const SockAddr;
        let addr = unsafe { addr.as_ref() }.ok_or(Errno::EFAULT)?;
        unsafe {
            match AddressFamily::try_from(addr.family)? {
                AddressFamily::INet => {
                    if len < addr.len()? {
                        return Err(Errno::EINVAL);
                    }
                    let addr_in: SockAddrIpv4 = addr.addr_ipv4;
                    // if addr_in.sin_addr == 0 {
                    //     return Ok(KernelEndpoint::Ip(None));
                    // }
                    let ip: IpAddress = IpAddress::from(Ipv4Address::from_bytes(
                        &u32::from_be(addr_in.sin_addr).to_be_bytes()[..],
                    ));
                    // let ip = if addr_in.sin_addr == 0 {
                    //     IpAddress::v4(127, 0, 0, 1)
                    // } else {
                    //     IpAddress::from(Ipv4Address::from_bytes(
                    //         &u32::from_be(addr_in.sin_addr).to_be_bytes()[..],
                    //     ))
                    // };
                    let port = u16::from_be(addr_in.sin_port);

                    return Ok(KernelEndpoint::Ip(Some(IpEndpoint::new(ip, port))));
                }
                AddressFamily::INet6 => {
                    if len < addr.len()? {
                        // info!("not support ipv6, retrun Err(Errno::EINVAL)");
                        return Err(Errno::EINVAL);
                    }
                    let addr_in: SockAddrIpv6 = addr.addr_ipv6;
                    // info!("not support ipv6, retrun Err(Errno::EINVAL)");
                    let ip: IpAddress =
                        IpAddress::from(Ipv6Address::from_bytes(&addr_in.sin6_addr));
                    // info!("not support ipv6, retrun Err(Errno::EINVAL)");
                    let port = u16::from_be(addr_in.sin6_port);
                    // info!("not support ipv6, retrun Err(Errno::EINVAL)");
                    return Ok(KernelEndpoint::Ip(Some(IpEndpoint::new(ip, port))));
                    // return Err(Errno::EINVAL);
                }
                AddressFamily::Unix => {
                    // let addr_un: SockAddrUnix = addr.addr_unix;

                    // let path = CStr::from_bytes_until_nul(&addr_un.sun_path)
                    //     .map_err(|_| SystemError::EINVAL)?
                    //     .to_str()
                    //     .map_err(|_| SystemError::EINVAL)?;

                    // let fd = Syscall::open(path.as_ptr(), FileMode::O_RDWR.bits(), 0o755, true)?;

                    // let binding = ProcessManager::current_pcb().fd_table();
                    // let fd_table_guard = binding.read();

                    // let file = fd_table_guard.get_file_by_fd(fd as i32).unwrap();
                    // if file.file_type() != FileType::Socket {
                    //     return Err(SystemError::ENOTSOCK);
                    // }
                    // let inode = file.inode();
                    // let socketinode = inode.as_any_ref().downcast_ref::<Arc<SocketInode>>();

                    // return Ok(KernelEndpoint::Inode(socketinode.cloned()));

                    // TODO: support netlink socket
                    panic!("not support unix socket");
                    // return Err(Errno::EINVAL);
                }
                AddressFamily::Packet => {
                    // TODO: support packet socket
                    return Err(Errno::EINVAL);
                }
                AddressFamily::Netlink => {
                    // TODO: support netlink socket
                    return Err(Errno::EINVAL);
                }
                _ => {
                    return Err(Errno::EINVAL);
                }
            }
        }
    }

    /// @brief 获取地址长度
    pub fn len(&self) -> GeneralRes<usize> {
        let ret = match AddressFamily::try_from(unsafe { self.family })? {
            AddressFamily::INet => Ok(size_of::<SockAddrIpv4>()),
            AddressFamily::INet6 => Ok(size_of::<SockAddrIpv6>()),
            AddressFamily::Packet => Ok(size_of::<SockAddrLinklayer>()),
            AddressFamily::Netlink => Ok(size_of::<SockAddrNetlink>()),
            AddressFamily::Unix => Err(Errno::EINVAL), // todo:len of unix
            _ => Err(Errno::EINVAL),
        };

        return ret;
    }

    /// @brief 把SockAddr的数据写入用户空间
    ///
    /// @param addr 用户空间的SockAddr的地址
    /// @param len 要写入的长度
    ///
    /// @return 成功返回写入的长度，失败返回错误码
    pub unsafe fn write_to_user(
        &self,
        addr: *mut SockAddr,
        addr_len: *mut u32,
    ) -> GeneralRes<usize> {
        // 当用户传入的地址或者长度为空时，直接返回0
        if addr.is_null() || addr_len.is_null() {
            info!("addr or addr_len is null");
            return Ok(0);
        }

        // todo 检查用户传入的地址是否合法
        // verify_area(
        //     VirtAddr::new(addr as usize),
        //     core::mem::size_of::<SockAddr>(),
        // )
        // .map_err(|_| SystemError::EFAULT)?;

        // verify_area(
        //     VirtAddr::new(addr_len as usize),
        //     core::mem::size_of::<u32>(),
        // )
        // .map_err(|_| SystemError::EFAULT)?;

        // 判断写入的长度
        let to_write = min(self.len()?, *addr_len as usize);
        if to_write > 0 {
            check_mut_slice(addr as *mut u8, to_write);
            let buf = from_raw_parts_mut(addr as *mut u8, to_write);
            buf.copy_from_slice(from_raw_parts(
                self as *const SockAddr as *const u8,
                to_write,
            ));
            info!("[tcp::write_to_user] write to buf success: buf: {:?}", buf);
        }
        info!(
            "[tcp::write_to_user] write to user success: write_size: {}",
            to_write
        );
        *addr_len = to_write as u32;
        return Ok(to_write);
    }
}

// 从IpListenEndpoint转换为Endpoint
pub fn to_endpoint(listen_endpoint: IpListenEndpoint) -> IpEndpoint {
    let addr = if listen_endpoint.addr.is_none() {
        IpAddress::v4(127, 0, 0, 1)
    } else {
        listen_endpoint.addr.unwrap()
    };
    IpEndpoint::new(addr, listen_endpoint.port)
}

// 从Endpoint转换为SockAddr
impl From<KernelEndpoint> for SockAddr {
    fn from(value: KernelEndpoint) -> Self {
        match value {
            KernelEndpoint::Ip(ip_endpoint) => {
                // 未指定地址
                if ip_endpoint.is_none() {
                    return SockAddr {
                        addr_ph: SockAddrPlaceholder {
                            family: AddressFamily::Unspecified as u16,
                            data: [0; 14],
                        },
                    };
                }
                // 指定了地址
                let ip_endpoint = ip_endpoint.unwrap();
                match ip_endpoint.addr {
                    IpAddress::Ipv4(ipv4_addr) => {
                        let addr_ipv4 = SockAddrIpv4 {
                            sin_family: AddressFamily::INet as u16,
                            sin_port: ip_endpoint.port.to_be(),
                            sin_addr: u32::from_be_bytes(ipv4_addr.0).to_be(),
                            sin_zero: [0; 8],
                        };

                        return SockAddr { addr_ipv4 };
                    }
                    _ => {
                        panic!("not support ipv6");
                    }
                }
            }

            // KernelEndpoint::LinkLayer(link_endpoint) => {
            //     let addr_ll = SockAddrLl {
            //         sll_family: AddressFamily::Packet as u16,
            //         sll_protocol: 0,
            //         sll_ifindex: link_endpoint.interface as u32,
            //         sll_hatype: 0,
            //         sll_pkttype: 0,
            //         sll_halen: 0,
            //         sll_addr: [0; 8],
            //     };

            //     return SockAddr { addr_ll };
            // }
            _ => {
                // todo: support other endpoint, like Netlink...
                panic!("not support {value:?}");
            }
        }
    }
}
