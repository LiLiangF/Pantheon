// use crate::{stack_trace, sync::mutex::SpinNoIrqLock,
// timer::current_time_duration};
use alloc::vec;

use kernel_sync::{RwLock, SpinMutex};
use ktime::get_time_duration;
use log::info;
use smoltcp::{
    iface::{Config, Interface, SocketHandle, SocketSet},
    phy::{Device, Loopback, Medium},
    socket::{self, tcp, udp, AnySocket},
    time::Instant,
    wire::{EthernetAddress, IpAddress, IpCidr},
};
use spin::lazy::Lazy;

use crate::knet::SOCKET_SET;
type Mutex<T> = SpinMutex<T>;

// pub static NET_INTERFACE: KernelNetInterface = KernelNetInterface{
//         Mutex::new(None)
//     };

pub static NET_INTERFACE: Lazy<KernelNetInterface> = Lazy::new(|| {
    KernelNetInterface {
        // 假设这里是你的Mutex初始化
        inner: Mutex::new(None),
    }
});

pub fn init() {
    NET_INTERFACE.init();
}

pub struct KernelNetInterface {
    pub inner: Mutex<Option<NetInterfaceInner>>,
}

pub struct NetInterfaceInner {
    pub device: Loopback,
    pub iface: Interface,
}

impl NetInterfaceInner {
    fn new() -> Self {
        // stack_trace!();
        let mut device = Loopback::new(Medium::Ethernet);
        let iface = {
            let mut config = match device.capabilities().medium {
                Medium::Ethernet => {
                    Config::new(EthernetAddress([0x02, 0x00, 0x00, 0x00, 0x00, 0x01]).into())
                }
                Medium::Ip => Config::new(smoltcp::wire::HardwareAddress::Ip),
            };
            config.random_seed = 0x9898998;
            let mut iface = Interface::new(
                config,
                &mut device,
                Instant::from_millis(get_time_duration().as_millis() as i64),
            );
            iface.update_ip_addrs(|ip_addrs| {
                ip_addrs
                    .push(IpCidr::new(IpAddress::v4(127, 0, 0, 1), 24))
                    .unwrap();
                ip_addrs
                    .push(IpCidr::new(IpAddress::v6(0, 0, 0, 0, 0, 0, 0, 1), 128))
                    .unwrap();
            });
            let gate_way = IpAddress::v4(127, 0, 0, 1);
            match gate_way {
                IpAddress::Ipv4(v4) => iface.routes_mut().add_default_ipv4_route(v4).unwrap(),
                IpAddress::Ipv6(_) => todo!(),
            };
            iface
        };
        Self { device, iface }
    }
}

impl KernelNetInterface {
    pub fn init(&self) {
        // stack_trace!();
        *self.inner.lock() = Some(NetInterfaceInner::new());
    }

    pub fn poll(&self) -> bool {
        // stack_trace!();
        info!("[NetInterface::poll] poll...");
        let mut binding = self.inner.lock();
        // info!("11111");
        let inner = binding.as_mut().unwrap();
        let mut iface = &mut inner.iface;
        let mut device = &mut inner.device;
        let mut sockets = SOCKET_SET.lock();
        // info!("get sockets and enter iface poll");
        let a = iface.poll(
            Instant::from_millis(get_time_duration().as_millis() as i64),
            device,
            &mut sockets,
        );
        if !a {
            info!("[NetInterface::poll] poll failed");
        } else {
            info!("[NetInterface::poll] poll successfully");
        }
        info!("finish poll");
        a
    }
    pub fn inner_handler<T>(&self, f: impl FnOnce(&mut NetInterfaceInner) -> T) -> T {
        f(&mut self.inner.lock().as_mut().unwrap())
    }
}
