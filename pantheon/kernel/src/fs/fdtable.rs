use config::USER_STACK_SIZE;
use log::{debug, info};
use nix::{CreateMode, OpenFlags};
use time_tracer::get_timeval;
use utlis::errno::{Errno, GernelRes, Result};
use vfs::{file::File, inode::Inode};

use crate::task::processor::{get_current_processor, take_current_task};

#[allow(unused)]
const RLIMIT_CPU: u32 = 0; // CPU 使用时间的最大量
#[allow(unused)]
const RLIMIT_FSIZE: u32 = 1; // 可以创建的文件的最大大小
#[allow(unused)]
const RLIMIT_DATA: u32 = 2; // 程序的数据段的最大字节长度
#[allow(unused)]
const RLIMIT_STACK: u32 = 3; // 栈的最大字节长度
#[allow(unused)]
const RLIMIT_CORE: u32 = 4; // 核心文件的最大字节长度
#[allow(unused)]
const RLIMIT_RSS: u32 = 5; // 最大驻留集大小
#[allow(unused)]
const RLIMIT_NPROC: u32 = 6; // 用户可以拥有的最大进程数
#[allow(unused)]
const RLIMIT_NOFILE: u32 = 7; // 用户可以打开的最大文件数
#[allow(unused)]
const RLIMIT_MEMLOCK: u32 = 8; // 用户可以锁定的最大内存量
#[allow(unused)]
const RLIMIT_AS: u32 = 9; // 进程的最大地址空间字节长度
#[allow(unused)]
const RLIMIT_LOCKS: u32 = 10; // 用户可以拥有的最大文件锁数
#[allow(unused)]
const RLIMIT_SIGPENDING: u32 = 11; // 用户可以排队的最大信号数
#[allow(unused)]
const RLIMIT_MSGQUEUE: u32 = 12; // 用户可以为 POSIX 消息队列分配的最大字节长度
#[allow(unused)]
const RLIMIT_NICE: u32 = 13; // 用户可以设置的最大 nice 值
#[allow(unused)]
const RLIMIT_RTPRIO: u32 = 14; // 用户可以设置的最大实时优先级
#[allow(unused)]
const RLIMIT_RTTIME: u32 = 15; // 用户可以消耗的最大实时 CPU 时间

/// Resource Limit
#[derive(Debug, Clone, Copy)]
pub struct RLimit {
    /// Soft limit
    pub rlim_cur: usize,
    /// Hard limit (ceiling for rlim_cur)
    pub rlim_max: usize,
}

impl RLimit {
    /// New a RLimit
    pub fn new(cur: usize, max: usize) -> Self {
        // stack_trace!();
        Self {
            rlim_cur: cur,
            rlim_max: max,
        }
    }
    /// Set RLimit
    pub fn set_rlimit(resource: u32, rlimit: &RLimit) -> Result {
        // stack_trace!();
        log::info!("[set_rlimit] try to set limit: {:?}", resource);
        match resource {
            RLIMIT_NOFILE => take_current_task().fd_table.lock().set_rlimit(*rlimit),
            _ => {}
        }
        Ok(0)
    }
    /// Get RLimit
    pub fn get_rlimit(resource: u32) -> Self {
        // stack_trace!();
        match resource {
            RLIMIT_STACK => Self::new(USER_STACK_SIZE, RLIM_INFINITY),
            RLIMIT_NOFILE => take_current_task().fd_table.lock().rlimit(),
            _ => Self {
                rlim_cur: 0,
                rlim_max: 0,
            },
        }
    }
}

pub struct FdTable {
    pub table: Vec<Option<Arc<dyn File>>>,
    /// max fd
    pub rlimit: RLimit,
}
extern crate alloc;
use alloc::{
    slice,
    string::String,
    sync::{Arc, Weak},
    vec::{self, Vec},
};

use crate::fs::stdio::{Stdin, Stdout};

/// max num file descriptors
pub const MAX_FD_NUM: usize = 1024;
/// Infinity for RLimit
pub const RLIM_INFINITY: usize = usize::MAX;

pub const FD_LIMIT: usize = 128;
type Fd = usize;

impl FdTable {
    pub fn new() -> Self {
        Self {
            table: vec![
                // 0 -> stdin
                Some(Arc::new(Stdin)),
                // 1 -> stdout
                Some(Arc::new(Stdout)),
                // 2 -> stderr
                Some(Arc::new(Stdout)),
            ],
            rlimit: RLimit {
                rlim_cur: MAX_FD_NUM,
                rlim_max: RLIM_INFINITY,
            },
        }
    }

    /// Open a file according to the inode.
    /// Return file descriptor.
    pub fn open(&mut self, inode: Arc<dyn Inode>, flags: OpenFlags) -> GernelRes<isize> {
        // stack_trace!();
        let mut inner_lock = inode.inode_meta().unwrap();
        inner_lock.time_info.lock().set_access_time(get_timeval()); // 设置inode的access时间
        debug!(
            "[FdTable::open] inode ino: {}, name: {}",
            inner_lock.fid, inner_lock.name
        );
        // todo:inode.state
        // TODO: add to fs's dirty list
        let fd = self.alloc_fd()?;
        let file = inode.open(flags, CreateMode::empty()).unwrap();
        self.table[fd as usize] = Some(file);
        debug!("[FdTable::open] find fd: {}", fd);
        Ok(fd)
    }

    // 根据另一个fdtable复制一份,用于fork
    pub fn from_another(Fd_table: &FdTable) -> GernelRes<FdTable> {
        // stack_trace!();
        // if fd_table.fd_table.len() >=
        // MAX_FD.load(core::sync::atomic::Ordering::Relaxed) {     return
        // Err(SyscallErr::EMFILE); }
        let mut ret = Vec::new();
        for fd in Fd_table.table.iter() {
            if fd.is_none() {
                ret.push(None);
            } else {
                ret.push(fd.as_ref().cloned());
            }
        }

        Ok(Self {
            table: ret,
            rlimit: Fd_table.rlimit,
        })
    }

    /// Get a ref of the given fd
    pub fn get_ref<'a>(&'a self, fd: Fd) -> Option<&'a Arc<dyn File>> {
        // stack_trace!();
        if fd >= self.table.len() {
            None
        } else {
            // let mut cnt = 0;
            // if self.fd_table[fd].is_some() {
            //     let cnt = self.fd_table[fd].as_ref().unwrap()
            // }
            // debug!("get fd {}, ref cnt {}", fd, self.fd_table[fd].)
            self.table[fd].as_ref()
        }
    }

    /// Get the ownership of the given fd by clone
    pub fn get(&self, fd: Fd) -> Option<Arc<dyn File>> {
        // stack_trace!();
        if fd >= self.table.len() {
            None
        } else {
            self.table[fd].clone()
        }
    }

    // /// Get the ownership of the given fd by clone
    // pub fn get_mut(&mut self, fd: Fd) -> Option<&mut Arc<dyn File>> {
    //     // stack_trace!();
    //     if fd >= self.fd_table.len() {
    //         None
    //     } else {
    //         self.fd_table[fd].as_mut()
    //     }
    // }

    // // Take the ownership of the given fd
    // pub fn take(&mut self, fd: Fd) -> Option<Arc<dyn File>> {
    //     // stack_trace!();
    //     if fd >= self.fd_table.len() {
    //         None
    //     } else {
    //         self.fd_table[fd].take()
    //     }
    // }

    // 向Fdtable中放入一个fd
    pub fn put(&mut self, fd: Fd, file: Arc<dyn File>) {
        // stack_trace!();
        assert!(fd < self.table.len());
        assert!(self.table[fd].is_none());
        self.table[fd] = Some(file);
    }

    // 分配一个fd
    pub fn alloc_fd(&mut self) -> Result {
        // stack_trace!();
        if let Some(fd) = (0..self.table.len()).find(|fd| self.table[*fd].is_none()) {
            Ok(fd as isize)
        } else {
            if self.table.len() >= self.rlimit.rlim_cur {
                return Err(Errno::EMFILE);
            }
            self.table.push(None);
            // println!("[alloc_fd] alloc {}", self.fd_table.len() - 1);
            Ok((self.table.len() - 1) as isize)
        }
    }

    // 分配一个大于等于bound的fd
    pub fn alloc_fd_lower_bound(&mut self, bound: Fd) -> Result {
        // stack_trace!();
        if let Some(fd) =
            (0..self.table.len()).find(|fd| *fd >= bound && self.table[*fd].is_none())
        {
            Ok(fd as isize)
        } else {
            if bound >= self.rlimit.rlim_cur {
                return Err(Errno::EMFILE);
            }
            if bound >= self.table.len() {
                self.table.resize(bound + 1, None);
            } else {
                if self.table.len() >= self.rlimit.rlim_cur {
                    return Err(Errno::EMFILE);
                }
                self.table.push(None)
            }
            Ok((self.table.len() - 1) as isize)
        }
    }

    // 分配一个None的fd，等待分配
    pub fn alloc_spec_fd(&mut self, newfd: Fd) -> Result {
        // stack_trace!();

        if newfd >= self.rlimit.rlim_cur {
            return Err(Errno::EMFILE);
        }
        if newfd >= self.table.len() {
            self.table.resize(newfd + 1, None);
        }
        Ok(newfd as isize)
    }

    // 在exec中关闭一个文件描述符，设置None
    pub fn close_on_exec(&mut self) {
        // stack_trace!();
        for (_fd, file) in self.table.iter_mut().enumerate() {
            if let Some(f) = file {
                if f.flags().contains(OpenFlags::O_CLOEXEC) {
                    // log::error!("[close_on_exec] close fd {}, flags {:?}", fd, f.flags);
                    *file = None;
                }
            }
        }
    }

    // 设置资源限制
    pub fn set_rlimit(&mut self, rlimit: RLimit) {
        // stack_trace!();
        self.rlimit = rlimit;
    }

    // 获取资源限制
    pub fn rlimit(&self) -> RLimit {
        // stack_trace!();
        self.rlimit
    }
}
