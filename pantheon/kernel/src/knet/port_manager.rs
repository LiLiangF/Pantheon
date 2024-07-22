use alloc::{collections::BTreeMap, vec::Vec};
use core::panic;

use hashbrown::HashMap;
use kernel_sync::{RwLock, SpinMutex};
use log::trace;
use utils::errno::{Errno, GeneralRes};

use super::udp::UdpSocket;
use crate::{
    devices::Random::RNG,
    knet::{port_manager, SocketType, PORT_MANAGER},
    task::processor::take_current_task,
};
/// # TCP 和 UDP 的端口管理器。
/// 如果 TCP/UDP 的 socket
/// 绑定了某个端口，它会在对应的表中记录，以检测端口冲突。
pub struct PortManager {
    // TCP 端口记录表<TaskId,<port,fd>>
    tcp_port_table: BTreeMap<usize, SpinMutex<HashMap<u16, Vec<usize>>>>,
    // UDP 端口记录表<TaskId,<port,fd>>
    udp_port_table: BTreeMap<usize, SpinMutex<HashMap<u16, Vec<usize>>>>,
}

impl PortManager {
    pub fn new() -> Self {
        return Self {
            tcp_port_table: BTreeMap::new(), // SpinMutex::new(HashMap::new()),
            udp_port_table: BTreeMap::new(), // SpinMutex::new(HashMap::new()),
        };
    }
}
/// @brief 自动分配一个相对应协议中未被使用的PORT，如果动态端口均已被占用，
/// 返回错误码 EADDRINUSE
pub fn port_manager_get_random_port(socket_type: SocketType, taskid: usize) -> GeneralRes<u16> {
    // TODO: selects non-conflict high port
    let mut port_manager = PORT_MANAGER.lock();
    static mut EPHEMERAL_PORT: u16 = 0;
    unsafe {
        if EPHEMERAL_PORT == 0 {
            // todo:rand()函数
            EPHEMERAL_PORT = (49152 + RNG.positive_usize() % (65536 - 49152)) as u16;
        }
    }

    let mut remaining = 65536 - 49152; // 剩余尝试分配端口次数
    let mut port: u16;
    while remaining > 0 {
        unsafe {
            if EPHEMERAL_PORT == 65535 {
                EPHEMERAL_PORT = 49152;
            } else {
                EPHEMERAL_PORT += 1;
            }
            port = EPHEMERAL_PORT;
        }
        // 使用 ListenTable 检查端口是否被占用
        let listen_table_guard = match socket_type {
            SocketType::Udp => port_manager
                                    .udp_port_table
                                    .entry(taskid)
                                    .or_insert_with(|| SpinMutex::new(HashMap::new())) // 使用entry().or_insert_with()来确保值的存在
                                    .lock(),
            SocketType::Tcp => port_manager
                                    .tcp_port_table
                                    .entry(taskid)
                                    .or_insert_with(|| SpinMutex::new(HashMap::new())) // 同上
                                    .lock(),
            _ => panic!("{:?} cann't get a port", socket_type),
        };
        if listen_table_guard.get(&port).is_none() {
            drop(listen_table_guard);
            return Ok(port);
        }
        remaining -= 1;
    }
    return Err(Errno::EADDRINUSE);
}

/// @brief 检测给定端口是否已被占用，如果未被占用则在 TCP/UDP
/// 对应的表中移除，并返回相应的vec<fd>
pub fn port_manager_can_bind_remove(
    socket_type: SocketType,
    port: u16,
    taskid: usize,
) -> Option<Vec<usize>> {
    let mut port_manager = PORT_MANAGER.lock();
    if port > 0 {
        let mut listen_table_guard = match socket_type {
            SocketType::Udp => port_manager
                .udp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            SocketType::Tcp => port_manager
                .tcp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            _ => panic!("{:?} cann't get a port", socket_type),
        };
        // 如果找到的话就将其remove掉
        match listen_table_guard.remove(&port) {
            Some(fds) => return Some(fds),
            None => return None, // listen_table_guard.insert(port, fd),
        };
    }
    return None;
}

/// @brief 检测给定端口是否已被占用，如果未被占用则在 TCP/UDP
/// 对应的表中移除，并返回相应的vec<fd>
pub fn port_manager_can_bind_find(
    socket_type: SocketType,
    port: u16,
    taskid: usize,
) -> Option<Vec<usize>> {
    trace!(
        "port_manager_can_bind_find: socket_type: {:?}, port: {}, taskid: {}",
        socket_type,
        port,
        taskid
    );
    let mut port_manager = PORT_MANAGER.lock();
    if port > 0 {
        let mut listen_table_guard = match socket_type {
            SocketType::Udp => port_manager
                .udp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            SocketType::Tcp => port_manager
                .tcp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            _ => panic!("{:?} cann't get a port", socket_type),
        };
        // 如果找到的话就将其remove掉
        match listen_table_guard.get(&port) {
            Some(fds) if !fds.is_empty() => {
                trace!("port_manager_can_bind_find: {:?}", fds);
                return Some(fds.clone());
            }
            _ => {
                trace!("port_manager can not find");
                return None;
            } /* Some(fds) => {
               *     return {
               *         trace!("port_manager_can_bind_find: {:?}", fds);
               *         Some(fds.clone())
               *     }
               * }
               * None => {
               *     return {
               *         trace!("port_manager can not find");
               *         None
               *     }
               * } // listen_table_guard.insert(port, fd), */
        };
    }
    return None;
}

/// @brief 向UDP/TCP对应的表中插入端口和fd,可能会直接覆盖原来的
pub fn port_manager_bind(
    socket_type: SocketType,
    port: u16,
    fd: usize,
    taskid: usize,
) -> Option<()> {
    trace!(
        "port_manager_bind: socket_type: {:?}, port: {}, fd: {}, taskid: {}",
        socket_type,
        port,
        fd,
        taskid
    );
    let mut port_manager = PORT_MANAGER.lock();
    if port > 0 {
        let mut listen_table_guard = match socket_type {
            SocketType::Udp => port_manager
                .udp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            SocketType::Tcp => port_manager
                .tcp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            _ => panic!("{:?} cann't get a port", socket_type),
        };
        // 检查端口是否已存在，如果存在，则向fd列表中添加新的fd
        listen_table_guard
            .entry(port)
            .or_insert_with(Vec::new)
            .push(fd);
        trace!("port_manager_bind: {:?}", listen_table_guard.get(&port));
        // listen_table_guard.insert(port, vec![fd]);
        return Some(());
    }
    return None;
}

/// @brief 检测给定端口是否已被占用，如果未被占用则在 TCP/UDP
/// 对应的表中移除并插入新的fd
pub fn port_manager_remove_and_insert(
    socket_type: SocketType,
    port: u16,
    old_fd: usize,
    new_fd: usize,
    taskid: usize,
) -> Option<()> {
    let mut port_manager = PORT_MANAGER.lock();
    if port > 0 {
        let mut listen_table_guard = match socket_type {
            SocketType::Udp => port_manager
                .udp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            SocketType::Tcp => port_manager
                .tcp_port_table
                .entry(taskid)
                .or_insert_with(|| SpinMutex::new(HashMap::new()))
                .lock(),
            _ => panic!("{:?} cann't get a port", socket_type),
        };
        // 检查端口是否存在，并且旧的fd是否匹配
        if let Some(fds) = listen_table_guard.get_mut(&port) {
            if let Some(pos) = fds.iter().position(|&fd| fd == old_fd) {
                fds.remove(pos); // 移除旧的fd
                fds.push(new_fd); // 添加新的fd
                return Some(());
            } else {
                // panic!("fd not match");
                fds.push(new_fd); // 添加新的fd
            }
        }
        return None;
        // // 如果找到的话就将其remove掉
        // match listen_table_guard.remove(&port) {
        //     Some(fd) => {
        //         if fd == old_fd {
        //             listen_table_guard.insert(port, new_fd);
        //             return Some(());
        //         } else {
        //             panic!("fd not match");
        //         }
        //     }
        //     None => return None, // listen_table_guard.insert(port, fd),
        // };
    }
    return None;
}

/// 根据 taskid 回收 TCP 或 UDP 端口表
pub fn port_manager_recycle_port_table(taskid: usize) {
    let mut port_manager = PORT_MANAGER.lock();
    port_manager.tcp_port_table.remove(&taskid);
    port_manager.udp_port_table.remove(&taskid);
}

// /// @brief 检测给定端口是否已被占用，如果被占用则在 TCP/UDP
// /// 对应的表中移除fd
// pub fn port_manager_remove_fd(socket_type: SocketType, port: u16, taskid:
// usize) -> Option<usize> {     let mut port_manager = PORT_MANAGER.lock();
//     if port > 0 {
//         let mut listen_table_guard = match socket_type {
//             SocketType::Udp => port_manager
//                 .udp_port_table
//                 .entry(taskid)
//                 .or_insert_with(|| SpinMutex::new(HashMap::new()))
//                 .lock(),
//             SocketType::Tcp => port_manager
//                 .tcp_port_table
//                 .entry(taskid)
//                 .or_insert_with(|| SpinMutex::new(HashMap::new()))
//                 .lock(),
//             _ => panic!("{:?} cann't get a port", socket_type),
//         };
//         // 如果找到的话就将其remove掉
//         match listen_table_guard.remove(&port) {
//             Some(fd) => return Some(fd),
//             None => return None, // listen_table_guard.insert(port, fd),
//         };
//     }
//     return None;
// }

/// @brief 检测给定端口是否已被占用，如果被占用则在 TCP/UDP
/// 对应的表中移除fd
pub fn remove_entry_by_taskid_and_fd(
    socket_type: SocketType,
    taskid: usize,
    fd: usize,
) -> Option<(u16, usize)> {
    // 尝试根据taskid找到对应的SpinMutex<HashMap<u16, usize>>
    trace!(
        "remove_entry_by_taskid_and_fd: taskid: {}, fd: {}",
        taskid,
        fd
    );
    let mut port_manager = PORT_MANAGER.lock();
    let mut listen_table_guard = match socket_type {
        SocketType::Udp => port_manager
            .udp_port_table
            .entry(taskid)
            .or_insert_with(|| SpinMutex::new(HashMap::new()))
            .lock(),
        SocketType::Tcp => port_manager
            .tcp_port_table
            .entry(taskid)
            .or_insert_with(|| SpinMutex::new(HashMap::new()))
            .lock(),
        _ => panic!("{:?} cann't get a port", socket_type),
    };
    let mut found_port = None;
    for (&port, fds) in listen_table_guard.iter_mut() {
        if let Some(pos) = fds.iter().position(|&x| x == fd) {
            fds.remove(pos); // 移除找到的fd
            if fds.is_empty() {
                // 如果这个端口下没有更多的fd，记录端口以便后续移除
                found_port = Some(port);
            }
            return Some((port, fd));
        }
    }
    if let Some(port) = found_port {
        // 移除空的端口条目
        listen_table_guard.remove(&port);
    }
    return None;
    // // 遍历HashMap寻找对应的fd
    // if let Some((&port, &_fd)) = listen_table_guard
    //     .iter()
    //     .find(|(_port, &stored_fd)| stored_fd == fd)
    // {
    //     // 移除找到的键值对
    //     listen_table_guard.remove(&port).map(|fd| (port, fd));
    //     return Some((port, fd));
    // }
}

/// @brief 通过socket_type，taskid，old_fd找到相应的port的vec，
/// 然后将new_fd插入到相应的vec
pub fn insert_fd_by_taskid_and_port(
    socket_type: SocketType,
    taskid: usize,
    old_fd: usize,
    new_fd: usize,
) {
    let mut port_manager = PORT_MANAGER.lock();
    let mut listen_table_guard = match socket_type {
        SocketType::Udp => port_manager
            .udp_port_table
            .entry(taskid)
            .or_insert_with(|| SpinMutex::new(HashMap::new()))
            .lock(),
        SocketType::Tcp => port_manager
            .tcp_port_table
            .entry(taskid)
            .or_insert_with(|| SpinMutex::new(HashMap::new()))
            .lock(),
        _ => panic!("{:?} cannot get a port", socket_type),
    };

    // 遍历HashMap寻找对应的port的vec
    for (&port, fds) in listen_table_guard.iter_mut() {
        if fds.iter().any(|&x| x == old_fd) {
            fds.push(new_fd); // 将new_fd插入到相应的vec
            break; // 找到后退出循环
        }
    }
}
