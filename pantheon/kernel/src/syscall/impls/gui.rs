use alloc::{
    boxed::Box,
    collections::{btree_map::BTreeMap, vec_deque::VecDeque},
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};

use config::VIRT_ADDR_OFFSET;
use kmem::{
    address::{PhysAddr, VirtAddr},
    permission::MapPermission,
};
use lazy_static::lazy_static;
use spin::Mutex;
use utils::{errno::{Errno, Result}, user_buffer::UserBuffer};
use vfs::File;

use crate::{
    drivers::Block::virtio::{GPU_DEVICE, KEYBOARD_DEVICE, MOUSE_DEVICE}, kmm::translated_str, return_errno, syscall::Syscall, task::processor::{current_user_token, take_current_task}
};

const FB_VADDR: usize = 0x10000000;
impl Syscall<'_> {
    pub fn sys_framebuffer(&self) -> Result {
        let fb = GPU_DEVICE.get_framebuffer();
        let len = fb.len();
        println!(
            "[kernel] FrameBuffer: addr 0x{:X}, len {}",
            fb.as_ptr() as usize,
            len
        );
        let fb_start_pa = PhysAddr::from(fb.as_ptr() as usize - VIRT_ADDR_OFFSET);
        // TODO assert!(fb_start_pa.aligned());
        let fb_start_ppn = fb_start_pa.floor();
        let fb_start_vpn = VirtAddr::from(FB_VADDR).floor();
        let pn_offset = fb_start_ppn.0 as isize - fb_start_vpn.0 as isize;
        // println!("pn_offset {:?}", pn_offset);
        let task = self.task;
        // let mut inner = task.inner_exclusive_access();
        let memory_set = &mut task.memory_set.lock();

        memory_set.insert_linear_area(
            (FB_VADDR as usize).into(),
            (FB_VADDR + len as usize).into(),
            pn_offset,
            MapPermission::R | MapPermission::W | MapPermission::U,
        );
        Ok(FB_VADDR as isize)
    }

    pub fn sys_framebuffer_flush(&self) -> Result {
        GPU_DEVICE.flush();
        Ok(0)
    }

    pub fn sys_event_get(&self) -> Result {
        let event = MOUSE_DEVICE.read_event() as isize;
        if event == 0 {
            Ok(KEYBOARD_DEVICE.read_event() as isize)
        } else {
            Ok(event)
        }
    }

    pub fn sys_listen2(&self, name: *const u8) -> Result {
        let name = translated_str(name);
        let socket = Socket {
            connect_count: 0,
            buffer1: VecDeque::new(),
            buffer2: VecDeque::new(),
        };
        insert_socket(name.clone(), socket);
        let task = self.task;
        let fd = task.fd_table.lock().alloc_fd()? as usize;
        let unix_socket = UnixSocket::new(true, name);
        task.fd_table.lock().table[fd] = Some(Arc::new(unix_socket));
        Ok(fd as isize)
    }
    pub fn sys_connect2(&self, name: *const u8) -> Result {
        let name = translated_str(name);
        // insure single connection
        if socket_counter_get(&name) >= 1 {
            return Ok(-1);
        }
        clear_socket(&name);
        let task = self.task;
        let fd = task.fd_table.lock().alloc_fd()? as usize;
        let unix_socket = UnixSocket::new(false, name);
        task.fd_table.lock().table[fd] = Some(Arc::new(unix_socket));
        Ok(fd as isize)
    }
}

pub struct Socket {
    pub connect_count: usize,
    pub buffer1: VecDeque<Vec<u8>>,
    pub buffer2: VecDeque<Vec<u8>>,
}

lazy_static! {
    pub static ref SOCKET_TABLE: Mutex<BTreeMap<String, Socket>> = Mutex::new(BTreeMap::new());
}
pub struct UnixSocket {
    pub is_creator: bool,
    pub name: String,
}

impl UnixSocket {
    pub fn new(is_creator: bool, name: String) -> Self {
        if !is_creator {
            socket_counter_add(&name);
        }
        Self { is_creator, name }
    }
}
impl Drop for UnixSocket {
    fn drop(&mut self) {
        if !self.is_creator {
            socket_counter_sub(&self.name);
        }
    }
}
impl File for UnixSocket {
    fn read<'a>(&'a self, _len: usize, buf: &'a mut [u8]) -> vfs::FileRet {
        Box::pin(async move {
            let data = if let Some(data) = pop_data(&self.name, self.is_creator) {
                data
            } else {
                return Ok(0);
            };
            let total_len = data.len();
            let mut total_read_size = 0;
            // println!("slice:{:?},total_len:{:?},total_read:{:?}",slice.len(),total_len,
            // total_read_size);
            let read_size = buf.len().min(total_len - total_read_size);
            if read_size == 0 {
                return Ok(0);
            }
            let data_start = total_read_size;
            let data_end = total_read_size + read_size;
            buf[..read_size].copy_from_slice(&data[data_start..data_end]);
            total_read_size += read_size;

            Ok(total_read_size as isize)
        })
    }

    fn write<'a>(&'a self, _len: usize, buf: &'a [u8]) -> vfs::FileRet {
        Box::pin(async move {
            let mut data = Vec::<u8>::new();
            let mut vec = buf.to_vec();
            data.append(&mut vec);
            push_data(&self.name, self.is_creator, data);
            Ok(buf.len() as isize)
        })
    }

    fn readable(&self) -> bool {
        true
    }
    fn writable(&self) -> bool {
        true
    }

    // fn read(&self, mut buf: UserBuffer) -> usize {
    //     let data = if let Some(data) = pop_data(&self.name, self.is_creator) {
    //         data
    //     } else {
    //         return 0;
    //     };
    //     let total_len = data.len();
    //     let mut total_read_size = 0;
    //     for slice in buf.buffers.iter_mut() {
    //         //
    // println!("slice:{:?},total_len:{:?},total_read:{:?}",slice.len(),total_len,
    //         // total_read_size);
    //         let read_size = slice.len().min(total_len - total_read_size);
    //         if read_size == 0 {
    //             break;
    //         }
    //         let data_start = total_read_size;
    //         let data_end = total_read_size + read_size;
    //         slice[..read_size].copy_from_slice(&data[data_start..data_end]);
    //         total_read_size += read_size
    //     }
    //     total_read_size
    // }
    // fn write(&self, buf: UserBuffer) -> usize {
    //     let mut data = Vec::<u8>::new();
    //     for slice in buf.buffers.iter() {
    //         let mut vec = slice.to_vec();
    //         data.append(&mut vec)
    //     }
    //     push_data(&self.name, self.is_creator, data);
    //     buf.len()
    // }

    fn name(&self) -> String {
        self.name.to_string()
    }
    fn file_meta(&self) -> core::result::Result<Arc<vfs::file::FileMeta>, utils::errno::Errno> {
        todo!()
    }
    fn file_size(&self) -> usize {
        1024
    }
}

pub fn insert_socket(name: String, socket: Socket) {
    let mut lock = SOCKET_TABLE.lock();
    lock.insert(name, socket);
}
pub fn clear_socket(name: &String) {
    let mut lock = SOCKET_TABLE.lock();
    let socket = lock.get_mut(name).unwrap();
    socket.buffer1.clear();
    socket.buffer2.clear();
}
pub fn socket_counter_get(name: &String) -> usize {
    let lock = SOCKET_TABLE.lock();
    let socket = lock.get(name).unwrap();
    socket.connect_count
}
pub fn socket_counter_add(name: &String) {
    let mut lock = SOCKET_TABLE.lock();
    let socket = lock.get_mut(name).unwrap();
    socket.connect_count += 1
}
pub fn socket_counter_sub(name: &String) {
    let mut lock = SOCKET_TABLE.lock();
    let socket = lock.get_mut(name).unwrap();
    assert!(socket.connect_count >= 1);
    socket.connect_count -= 1
}

pub fn remove_socket(name: &String) {
    let mut lock = SOCKET_TABLE.lock();
    lock.remove(name);
}
pub fn pop_data(name: &String, is_creator: bool) -> Option<Vec<u8>> {
    let mut lock = SOCKET_TABLE.lock();
    let socket = lock.get_mut(name).unwrap();
    let buffer = if is_creator {
        &mut socket.buffer1
    } else {
        &mut socket.buffer2
    };
    buffer.pop_front()
}
pub fn push_data(name: &String, is_creator: bool, data: Vec<u8>) {
    let mut lock = SOCKET_TABLE.lock();
    let socket = lock.get_mut(name).unwrap();
    // reverse
    let buffer = if !is_creator {
        &mut socket.buffer1
    } else {
        &mut socket.buffer2
    };
    buffer.push_back(data)
}
