#![no_std]
#![allow(dead_code, unused_imports)]
#![feature(trait_upcasting)]
#[macro_use]
extern crate alloc;

pub mod file;
pub mod filesystem;
pub mod inode;
pub mod superblock;
use alloc::boxed::Box;
use core::{future::Future, pin::Pin};

pub use file::File;
use utils::errno::Errno;

pub type FileRet<'a> = Pin<Box<dyn Future<Output = Result<isize, Errno>> + Send + 'a>>;
