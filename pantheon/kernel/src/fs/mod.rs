//! 内核 fs
pub mod ext4;
pub mod fdtable;
pub mod mount;
pub mod page;
pub mod page_cache;
pub mod pipe;
pub mod socketfile;
pub mod stdio;
pub mod tmp;
pub mod urandom;
use alloc::string::{String, ToString};

use kpath::AbsolutePath;
use log::info;
use nix::{CreateMode, OpenFlags};

use crate::fs::ext4::{list_apps, open};

pub fn init() {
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
    // unsafe
    open("/ls".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();

    // let file = open(
    //     "/lmbench_all".into(),
    //     OpenFlags::O_CREATE,
    //     CreateMode::empty(),
    // )
    // .unwrap();
    // let mut rbuf = vec![0 as u8; file.file_size()];
    // println!("buf len: {}, file_len : {}", rbuf.len(), file.file_size());
    // block_on(file.do_read(0, file.file_size() as usize, &mut rbuf, false));

    open("iozone.DUMMY.0".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open("iozone.DUMMY.1".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open("iozone.DUMMY.2".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open("iozone.DUMMY.3".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open("iozone.tmp".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();
    open("iozone.DUMMY".into(), OpenFlags::O_CREATE, CreateMode::empty()).unwrap();

    println!("======== Pantheon OS Load Files ========");
    list_apps(AbsolutePath::from_string("/".to_string()));
    println!("========================================");
}
