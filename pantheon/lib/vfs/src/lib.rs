#![no_std]

#[macro_use]
extern crate alloc;

pub mod file;
pub mod filesystem;
pub mod inode;
pub mod superblock;
use alloc::boxed::Box;
use core::{future::Future, pin::Pin};

pub use file::File;

pub type FileRet<'a> = Pin<Box<dyn Future<Output = isize> + Send + 'a>>;
