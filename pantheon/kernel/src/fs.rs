//! 内核 fs
mod mount;
mod page;
mod page_cache;
mod pipe;
pub mod stdio;
use alloc::string::ToString;

use kpath::AbsolutePath;

pub fn init() {
    println!("======== Pantheon OS Load Files ========");
    // list_apps(AbsolutePath::from_string("/".to_string()));
    println!("========================================");
}
