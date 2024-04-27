//! 内核 fs
pub mod fat32;
mod mount;
mod page;
mod page_cache;
mod pipe;
pub mod stdio;
use alloc::string::ToString;

use kpath::AbsolutePath;

use crate::fs::fat32::list_apps;

pub fn fs_init() {
    println!("======== Pantheon OS Load Files ========");
    list_apps(AbsolutePath::from_string("/".to_string()));
    println!("========================================");
}
