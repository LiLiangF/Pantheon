//! 内核 fs
pub mod fat32;
pub mod inode;
pub mod mount;
pub mod page;
pub mod page_cache;
pub mod pipe;
pub mod stdio;

use alloc::{
    string::{String, ToString},
    sync::Arc,
};

use kpath::AbsolutePath;
use ksync::mutex::Mutex;
use log::info;
use nix::{CreateMode, OpenFlags};

use self::inode::Inode;
use crate::fs::fat32::{list_apps, open};

pub struct FileMeta {
    pub name: String,
    pub readable: bool,
    pub writable: bool,
    pub offset: Mutex<usize>,
    pub flags: Mutex<OpenFlags>,
    pub available: Mutex<bool>,
    pub file_size: Mutex<usize>,
    pub inode: Arc<Inode>,
}

impl FileMeta {
    pub fn new(
        name: String,
        readable: bool,
        writable: bool,
        file_size: usize,
        flags: OpenFlags,
        inode: Arc<Inode>,
    ) -> Self {
        let available = true;
        Self {
            name,
            readable,
            writable,
            file_size: Mutex::new(file_size),
            offset: Mutex::new(0),
            flags: Mutex::new(flags),
            available: Mutex::new(available),
            inode: inode.clone(),
        }
    }
}

pub fn init() {
    info!("Pantheon OS Fs Begin Init");
    open(
        "/proc".into(),
        OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/tmp".into(),
        OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/dev".into(),
        OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/var".into(),
        OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/dev/misc".into(),
        OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/dev/shm".into(),
        OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/var/tmp".into(),
        OpenFlags::O_DIRECTROY | OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open("/dev/null".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open("/dev/zero".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open(
        "/proc/mounts".into(),
        OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/proc/meminfo".into(),
        OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/proc/interrupts".into(),
        OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/dev/misc/rtc".into(),
        OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();
    open(
        "/var/tmp/lmbench".into(),
        OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();

    // sys_clock_getres
    // 应用程序可以通过打开 /dev/cpu_dma_latency 设备文件, 并向其写入一个非负整数,
    // 来请求将 CPU 切换到低延迟模式. 写入的整数值表示请求的最大延迟时间,
    // 单位为微秒
    open(
        "/dev/cpu_dma_latency".into(),
        OpenFlags::O_CREATE,
        CreateMode::empty(),
    )
    .unwrap();

    open("/dev/tty".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open("/lat_sig".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    println!("======== Pantheon OS Load Files ========");
    list_apps(AbsolutePath::from_string("/".to_string()));
    println!("========================================");
}
