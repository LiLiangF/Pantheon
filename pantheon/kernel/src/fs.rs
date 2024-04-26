//! 内核 fs
mod mount;
mod page;
mod page_cache;
mod pipe;
pub mod stdio;
use alloc::string::ToString;

pub fn init() {
    println!("======== Pantheon OS Load Files ========");
    // println!("{:?}",AbsolutePath::from_string("/".to_string()));
    list_apps(AbsolutePath::from_string("/".to_string()));
    println!("========================================");
}
