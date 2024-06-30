use alloc::{borrow::ToOwned, sync::Arc};
use core::arch::global_asm;

use kpath::AbsolutePath;
use log::info;
use nix::{CreateMode, OpenFlags};
use vfs::File;

use crate::fs::fat32::{open, Fat32File};

global_asm!(include_str!("initproc.S"));

#[allow(unused)]
pub async fn get_busybox_data() -> Option<Arc<dyn File>> {
    extern "C" {
        fn initproc_entry();
        fn initproc_tail();
    }
    let entry = initproc_entry as usize;
    let tail = initproc_tail as usize;
    let siz = tail - entry;
    info!("{:x}  {:x}", entry, tail);
    let initproc = unsafe { core::slice::from_raw_parts(entry as *const u8, siz) };
    let path = AbsolutePath::from_str("/initproc");
    let inode = open(
        path,
        OpenFlags::O_CREATE | OpenFlags::O_WRONLY,
        CreateMode::empty(),
    )
    .expect("initproc create failed!");
    inode
        .write(initproc.to_owned().len(), &initproc.to_owned())
        .await;
    Some(inode)
}

#[allow(unused)]
pub async fn get_shell_data() -> Option<Arc<dyn File>> {
    extern "C" {
        fn shell_entry();
        fn shell_tail();
    }
    let entry = shell_entry as usize;
    let tail = shell_tail as usize;
    let siz = tail - entry;
    info!("{:x}  {:x}", entry, tail);

    let initproc = unsafe { core::slice::from_raw_parts(entry as *const u8, siz) };
    let path = AbsolutePath::from_str("/shell");
    let inode = open(
        path,
        OpenFlags::O_CREATE | OpenFlags::O_WRONLY,
        CreateMode::empty(),
    )
    .expect("initproc create failed!");

    inode
        .write(initproc.to_owned().len(), &initproc.to_owned())
        .await;
    Some(inode)
}

#[allow(unused)]
pub async fn get_preliminary_data() -> Option<Arc<dyn File>> {
    extern "C" {
        fn step1_entry();
        fn step1_tail();
    }
    let entry = step1_entry as usize;
    let tail = step1_tail as usize;
    let siz = tail - entry;
    info!("{:x}  {:x}", entry, tail);

    let initproc = unsafe { core::slice::from_raw_parts(entry as *const u8, siz) };
    let path = AbsolutePath::from_str("/step1");
    let inode = open(
        path,
        OpenFlags::O_CREATE | OpenFlags::O_WRONLY,
        CreateMode::empty(),
    )
    .expect("initproc create failed!");

    inode
        .write(initproc.to_owned().len(), &initproc.to_owned())
        .await;
    Some(inode)
}

#[allow(unused)]
pub async fn get_test_data() -> Option<Arc<dyn File>> {
    extern "C" {
        fn test_entry();
        fn test_tail();
    }
    let entry = test_entry as usize;
    let tail = test_tail as usize;
    let siz = tail - entry;
    info!("{:x}  {:x}", entry, tail);

    let initproc = unsafe { core::slice::from_raw_parts(entry as *const u8, siz) };
    let path = AbsolutePath::from_str("/runtests");
    let inode = open(
        path,
        OpenFlags::O_CREATE | OpenFlags::O_WRONLY,
        CreateMode::empty(),
    )
    .expect("initproc create failed!");

    inode
        .write(initproc.to_owned().len(), &initproc.to_owned())
        .await;
    Some(inode)
}
