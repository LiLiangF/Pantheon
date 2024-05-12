use alloc::{borrow::ToOwned, sync::Arc};
use core::arch::global_asm;

use kpath::AbsolutePath;
use log::info;
use nix::{CreateMode, OpenFlags};

use crate::fs::fat32::{open, Fat32File};

global_asm!(include_str!("initproc.S"));

#[allow(unused)]
pub fn get_app_data() -> Option<Arc<Fat32File>> {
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
    info!("111");
    let inode =
        open(path, OpenFlags::O_CREATE, CreateMode::empty()).expect("initproc create failed!");
    info!("111");
    inode.write_all(&initproc.to_owned());
    info!("111");
    Some(inode)
}
