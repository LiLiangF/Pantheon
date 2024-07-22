use core::fmt;

use bitflags::bitflags;
use nix::OpenFlags;
use num_derive::{FromPrimitive, ToPrimitive};
use num_traits::{FromPrimitive, ToPrimitive};
use smoltcp::wire::IpProtocol;
use utils::errno::{AsyscallRet, Errno, GeneralRes, Result};

/// @brief 地址族的枚举
///
/// 参考：https://code.dragonos.org.cn/xref/linux-5.19.10/include/linux/socket.h#180
#[derive(Debug, Clone, Copy, PartialEq, Eq, FromPrimitive, ToPrimitive)]
pub enum AddressFamily {
    /// AF_UNSPEC 表示地址族未指定
    Unspecified = 0,
    /// AF_UNIX 表示Unix域的socket (与AF_LOCAL相同)
    Unix = 1,
    ///  AF_INET 表示IPv4的socket
    INet = 2,
    /// AF_AX25 表示AMPR AX.25的socket
    AX25 = 3,
    /// AF_IPX 表示IPX的socket
    IPX = 4,
    /// AF_APPLETALK 表示Appletalk的socket
    Appletalk = 5,
    /// AF_NETROM 表示AMPR NET/ROM的socket
    Netrom = 6,
    /// AF_BRIDGE 表示多协议桥接的socket
    Bridge = 7,
    /// AF_ATMPVC 表示ATM PVCs的socket
    Atmpvc = 8,
    /// AF_X25 表示X.25的socket
    X25 = 9,
    /// AF_INET6 表示IPv6的socket
    INet6 = 10,
    /// AF_ROSE 表示AMPR ROSE的socket
    Rose = 11,
    /// AF_DECnet Reserved for DECnet project
    Decnet = 12,
    /// AF_NETBEUI Reserved for 802.2LLC project
    Netbeui = 13,
    /// AF_SECURITY 表示Security callback的伪AF
    Security = 14,
    /// AF_KEY 表示Key management API
    Key = 15,
    /// AF_NETLINK 表示Netlink的socket
    Netlink = 16,
    /// AF_PACKET 表示Low level packet interface
    Packet = 17,
    /// AF_ASH 表示Ash
    Ash = 18,
    /// AF_ECONET 表示Acorn Econet
    Econet = 19,
    /// AF_ATMSVC 表示ATM SVCs
    Atmsvc = 20,
    /// AF_RDS 表示Reliable Datagram Sockets
    Rds = 21,
    /// AF_SNA 表示Linux SNA Project
    Sna = 22,
    /// AF_IRDA 表示IRDA sockets
    Irda = 23,
    /// AF_PPPOX 表示PPPoX sockets
    Pppox = 24,
    /// AF_WANPIPE 表示WANPIPE API sockets
    WanPipe = 25,
    /// AF_LLC 表示Linux LLC
    Llc = 26,
    /// AF_IB 表示Native InfiniBand address
    /// 介绍：https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/9/html-single/configuring_infiniband_and_rdma_networks/index#understanding-infiniband-and-rdma_configuring-infiniband-and-rdma-networks
    Ib = 27,
    /// AF_MPLS 表示MPLS
    Mpls = 28,
    /// AF_CAN 表示Controller Area Network
    Can = 29,
    /// AF_TIPC 表示TIPC sockets
    Tipc = 30,
    /// AF_BLUETOOTH 表示Bluetooth sockets
    Bluetooth = 31,
    /// AF_IUCV 表示IUCV sockets
    Iucv = 32,
    /// AF_RXRPC 表示RxRPC sockets
    Rxrpc = 33,
    /// AF_ISDN 表示mISDN sockets
    Isdn = 34,
    /// AF_PHONET 表示Phonet sockets
    Phonet = 35,
    /// AF_IEEE802154 表示IEEE 802.15.4 sockets
    Ieee802154 = 36,
    /// AF_CAIF 表示CAIF sockets
    Caif = 37,
    /// AF_ALG 表示Algorithm sockets
    Alg = 38,
    /// AF_NFC 表示NFC sockets
    Nfc = 39,
    /// AF_VSOCK 表示vSockets
    Vsock = 40,
    /// AF_KCM 表示Kernel Connection Multiplexor
    Kcm = 41,
    /// AF_QIPCRTR 表示Qualcomm IPC Router
    Qipcrtr = 42,
    /// AF_SMC 表示SMC-R sockets.
    /// reserve number for PF_SMC protocol family that reuses AF_INET address
    /// family
    Smc = 43,
    /// AF_XDP 表示XDP sockets
    Xdp = 44,
    /// AF_MCTP 表示Management Component Transport Protocol
    Mctp = 45,
    /// AF_MAX 表示最大的地址族
    Max = 46,
}

impl TryFrom<u16> for AddressFamily {
    type Error = Errno;
    fn try_from(x: u16) -> GeneralRes<Self> {
        return <Self as FromPrimitive>::from_u16(x).ok_or(Errno::EINVAL);
    }
}

bitflags! {
    /// @brief 用于指定socket的关闭类型
    /// 参考：https://code.dragonos.org.cn/xref/linux-6.1.9/include/net/sock.h?fi=SHUTDOWN_MASK#1573
    pub struct ShutdownType: u8 {
        //RCV_SHUTDOWN（值为1）：表示接收方向的关闭。当设置此标志时，表示socket不再接收数据。
        const RCV_SHUTDOWN = 1;
        //SEND_SHUTDOWN（值为2）：表示发送方向的关闭。当设置此标志时，表示socket不再发送数据。
        const SEND_SHUTDOWN = 2;
        //SHUTDOWN_MASK（值为3）：这是一个掩码，用于同时检查接收和发送方向的关闭。由于它是RCV_SHUTDOWN和SEND_SHUTDOWN的位或（bitwise OR）结果，它可以用来检查socket是否在任一方向上被关闭。
        const SHUTDOWN_MASK = 3;
    }
}

/// IP datagram encapsulated protocol.
#[derive(Debug, PartialEq, Eq, Clone, Copy)]
#[repr(u8)]
pub enum Protocol {
    HopByHop = 0x00,
    Icmp = 0x01,
    Igmp = 0x02,
    Tcp = 0x06,
    Udp = 0x11,
    Ipv6Route = 0x2b,
    Ipv6Frag = 0x2c,
    Icmpv6 = 0x3a,
    Ipv6NoNxt = 0x3b,
    Ipv6Opts = 0x3c,
    Unknown(u8),
}
impl fmt::Display for Protocol {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        match *self {
            Protocol::HopByHop => write!(f, "Hop-by-Hop"),
            Protocol::Icmp => write!(f, "ICMP"),
            Protocol::Igmp => write!(f, "IGMP"),
            Protocol::Tcp => write!(f, "TCP"),
            Protocol::Udp => write!(f, "UDP"),
            Protocol::Ipv6Route => write!(f, "IPv6-Route"),
            Protocol::Ipv6Frag => write!(f, "IPv6-Frag"),
            Protocol::Icmpv6 => write!(f, "ICMPv6"),
            Protocol::Ipv6NoNxt => write!(f, "IPv6-NoNxt"),
            Protocol::Ipv6Opts => write!(f, "IPv6-Opts"),
            Protocol::Unknown(id) => write!(f, "0x{id:02x}"),
        }
    }
}
impl From<IpProtocol> for Protocol {
    fn from(value: IpProtocol) -> Self {
        let x: u8 = value.into();
        Protocol::from(x)
    }
}

impl From<u8> for Protocol {
    fn from(value: u8) -> Self {
        match value {
            0x00 => Protocol::HopByHop,
            0x01 => Protocol::Icmp,
            0x02 => Protocol::Igmp,
            0x06 => Protocol::Tcp,
            0x11 => Protocol::Udp,
            0x2b => Protocol::Ipv6Route,
            0x2c => Protocol::Ipv6Frag,
            0x3a => Protocol::Icmpv6,
            0x3b => Protocol::Ipv6NoNxt,
            0x3c => Protocol::Ipv6Opts,
            _ => Protocol::Unknown(value),
        }
    }
}

impl From<Protocol> for u8 {
    fn from(value: Protocol) -> Self {
        match value {
            Protocol::HopByHop => 0x00,
            Protocol::Icmp => 0x01,
            Protocol::Igmp => 0x02,
            Protocol::Tcp => 0x06,
            Protocol::Udp => 0x11,
            Protocol::Ipv6Route => 0x2b,
            Protocol::Ipv6Frag => 0x2c,
            Protocol::Icmpv6 => 0x3a,
            Protocol::Ipv6NoNxt => 0x3b,
            Protocol::Ipv6Opts => 0x3c,
            Protocol::Unknown(id) => id,
        }
    }
}

#[allow(non_camel_case_types)]
#[derive(Debug, Clone, Copy, FromPrimitive, ToPrimitive, PartialEq, Eq)]
pub enum PosixSocketOption {
    SO_DEBUG = 1,                          // 开启调试信息
    SO_REUSEADDR = 2,                      // 允许重用本地地址
    SO_TYPE = 3,                           // 获取套接字类型
    SO_ERROR = 4,                          // 获取套接字错误状态并清除
    SO_DONTROUTE = 5,                      // 发送时不进行路由选择
    SO_BROADCAST = 6,                      // 允许发送广播信息
    SO_SNDBUF = 7,                         // 设置发送缓冲区大小
    SO_RCVBUF = 8,                         // 设置接收缓冲区大小
    SO_SNDBUFFORCE = 32,                   // 强制设置发送缓冲区大小（超过系统限制）
    SO_RCVBUFFORCE = 33,                   // 强制设置接收缓冲区大小（超过系统限制）
    SO_KEEPALIVE = 9,                      // 保持连接活动
    SO_OOBINLINE = 10,                     // 将带外数据放入正常数据流
    SO_NO_CHECK = 11,                      // 不进行校验和计算
    SO_PRIORITY = 12,                      // 设置数据包的传输优先级
    SO_LINGER = 13,                        // 控制关闭连接的行为
    SO_BSDCOMPAT = 14,                     // BSD兼容性选项（不推荐使用）
    SO_REUSEPORT = 15,                     // 允许多个套接字绑定到同一端口
    SO_PASSCRED = 16,                      // 传递凭证
    SO_PEERCRED = 17,                      // 获取对端的凭证
    SO_RCVLOWAT = 18,                      // 设置接收缓冲区的低水位标记
    SO_SNDLOWAT = 19,                      // 设置发送缓冲区的低水位标记
    SO_RCVTIMEO_OLD = 20,                  // 设置接收超时（旧版）
    SO_SNDTIMEO_OLD = 21,                  // 设置发送超时（旧版）
    SO_SECURITY_AUTHENTICATION = 22,       // 安全认证
    SO_SECURITY_ENCRYPTION_TRANSPORT = 23, // 传输层加密
    SO_SECURITY_ENCRYPTION_NETWORK = 24,   // 网络层加密
    SO_BINDTODEVICE = 25,                  // 绑定到特定设备
    SO_ATTACH_FILTER = 26,                 // 附加过滤器
    SO_DETACH_FILTER = 27,                 // 分离过滤器
    SO_PEERNAME = 28,                      // 获取对端的地址
    SO_ACCEPTCONN = 30,                    // 套接字是否处于监听状态
    SO_PEERSEC = 31,                       // 获取对端的安全标记
    SO_PASSSEC = 34,                       // 传递安全标记
    SO_MARK = 36,                          // 设置套接字的标记
    SO_PROTOCOL = 38,                      // 获取套接字的协议
    SO_DOMAIN = 39,                        // 获取套接字的域
    SO_RXQ_OVFL = 40,                      // 接收队列溢出计数
    SO_WIFI_STATUS = 41,                   // 获取WiFi状态信息
    SO_PEEK_OFF = 42,                      // 设置偷窥偏移
    SO_NOFCS = 43,                         // 不使用帧校验序列
    SO_LOCK_FILTER = 44,                   // 锁定过滤器
    SO_SELECT_ERR_QUEUE = 45,              // 选择错误队列
    SO_BUSY_POLL = 46,                     // 设置忙轮询
    SO_MAX_PACING_RATE = 47,               // 设置最大速率
    SO_BPF_EXTENSIONS = 48,                // BPF扩展
    SO_INCOMING_CPU = 49,                  // 绑定到接收CPU
    SO_ATTACH_BPF = 50,                    // 附加BPF程序
    SO_ATTACH_REUSEPORT_CBPF = 51,         // 附加重用端口的CBPF
    SO_ATTACH_REUSEPORT_EBPF = 52,         // 附加重用端口的EBPF
    SO_CNX_ADVICE = 53,                    // 连接建议
    SCM_TIMESTAMPING_OPT_STATS = 54,       // 时间戳选项统计
    SO_MEMINFO = 55,                       // 内存信息
    SO_INCOMING_NAPI_ID = 56,              // 接收NAPI ID
    SO_COOKIE = 57,                        // 套接字Cookie
    SCM_TIMESTAMPING_PKTINFO = 58,         // 数据包时间戳信息
    SO_PEERGROUPS = 59,                    // 对端组
    SO_ZEROCOPY = 60,                      // 零拷贝
    SO_TXTIME = 61,                        // 发送时间
    SO_BINDTOIFINDEX = 62,                 // 绑定到接口索引
    SO_TIMESTAMP_OLD = 29,                 // 时间戳（旧版）
    SO_TIMESTAMPNS_OLD = 35,               // 纳秒级时间戳（旧版）
    SO_TIMESTAMPING_OLD = 37,              // 时间戳选项（旧版）
    SO_TIMESTAMP_NEW = 63,                 // 时间戳（新版）
    SO_TIMESTAMPNS_NEW = 64,               // 纳秒级时间戳（新版）
    SO_TIMESTAMPING_NEW = 65,              // 时间戳选项（新版）
    SO_RCVTIMEO_NEW = 66,                  // 设置接收超时（新版）
    SO_SNDTIMEO_NEW = 67,                  // 设置发送超时（新版）
    SO_DETACH_REUSEPORT_BPF = 68,          // 分离重用端口的BPF
    SO_PREFER_BUSY_POLL = 69,              // 优先忙轮询
    SO_BUSY_POLL_BUDGET = 70,              // 忙轮询预算
    SO_NETNS_COOKIE = 71,                  // 网络命名空间Cookie
    SO_BUF_LOCK = 72,                      // 缓冲区锁
    SO_RESERVE_MEM = 73,                   // 预留内存
    SO_TXREHASH = 74,                      // 传输重哈希
    SO_RCVMARK = 75,                       // 接收标记
}

impl TryFrom<i32> for PosixSocketOption {
    type Error = Errno;

    fn try_from(value: i32) -> GeneralRes<Self> {
        match <Self as FromPrimitive>::from_i32(value) {
            Some(p) => Ok(p),
            None => Err(Errno::EINVAL),
        }
    }
}

impl From<PosixSocketOption> for i32 {
    fn from(value: PosixSocketOption) -> Self {
        <PosixSocketOption as ToPrimitive>::to_i32(&value).unwrap()
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, FromPrimitive, ToPrimitive)]
pub enum PosixTcpSocketOptions {
    NoDelay = 1,      // 关闭Nagle算法
    MaxSegment = 2,   // 限制MSS
    Cork = 3,         // 不发送部分完成的段
    KeepIdle = 4,     // 在此期间后开始保活
    KeepIntvl = 5,    // 保活间隔
    KeepCnt = 6,      // 死亡前的保活次数
    Syncnt = 7,       // SYN重传次数
    Linger2 = 8,      // 孤立的FIN-WAIT-2状态的生命周期
    DeferAccept = 9,  // 只有在数据到达时才唤醒监听者
    WindowClamp = 10, // 绑定广告窗口
    Info = 11,        // 关于此连接的信息
    QuickAck = 12,    // 阻塞/重新启用快速确认
    Congestion = 13,  // 拥塞控制算法
    Md5Sig = 14,      // TCP MD5签名（RFC2385）
    // 保留的15，未使用
    ThinLinearTimeouts = 16, // 对于细流使用线性超时
    ThinDupack = 17,         // 在1个dupack之后快速重传
    UserTimeout = 18,        // 在超时前因丢失重试的时间长短
    Repair = 19,             // TCP套接字现在正在修复中
    RepairQueue = 20,        // 修复队列
    QueueSeq = 21,           // 队列序列
    RepairOptions = 22,      // 修复选项
    FastOpen = 23,           // 在监听者上启用FastOpen
    Timestamp = 24,          // 时间戳
    NotSentLowat = 25,       // 在写队列中未发送字节的数量限制
    CCInfo = 26,             // 获取拥塞控制（可选）信息
    SaveSyn = 27,            // 为新连接记录SYN头
    SavedSyn = 28,           // 获取为连接记录的SYN头
    RepairWindow = 29,       // 获取/设置窗口参数
    FastOpenConnect = 30,    // 尝试使用connect进行FastOpen
    ULP = 31,                // 将ULP附加到TCP连接
    Md5SigExt = 32,          // 带扩展的TCP MD5签名
    FastOpenKey = 33,        // 设置Fast Open(cookie)的密钥
    FastOpenNoCookie = 34,   // 启用TFO而不需要TFO cookie
    ZeroCopyReceive = 35,    // 零拷贝接收
    INQ = 36,                // 作为读取时cmsg上可读字节的通知，与TCP_CM_INQ相同
    TxDelay = 37,            /* 将发出的包延迟XX微秒
                              * 保留的38-40，未使用 */
}

impl TryFrom<i32> for PosixTcpSocketOptions {
    type Error = Errno;

    fn try_from(value: i32) -> GeneralRes<Self> {
        match <Self as FromPrimitive>::from_i32(value) {
            Some(p) => Ok(p),
            None => Err(Errno::EINVAL),
        }
    }
}

impl From<PosixTcpSocketOptions> for i32 {
    fn from(val: PosixTcpSocketOptions) -> Self {
        <PosixTcpSocketOptions as ToPrimitive>::to_i32(&val).unwrap()
    }
}

// level for setsockopt(2)
// See: linux-5.19.10/include/uapi/asm-generic/socket.h#9
pub const SOL_SOCKET: u8 = 1;
pub const SOL_TCP: u8 = 6; // 使用 IPPROTO_TCP 作为级别，而不是 SOL_TCP。例如，要设置 TCP
                           // 的最大段大小（MSS），你可以使用 setsockopt() 函数，并指定 IPPROTO_TCP
                           // 作为级别和 TCP_MAXSEG 作为选项名。

/// Flags for socket, socketpair, accept4
pub const SOCK_CLOEXEC: OpenFlags = OpenFlags::O_CLOEXEC;
pub const SOCK_NONBLOCK: OpenFlags = OpenFlags::O_NONBLOCK;
