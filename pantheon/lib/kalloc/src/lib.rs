#![no_std]
extern crate alloc;
pub mod imp;
use alloc::{boxed::Box, vec::Vec};

pub use self::imp::init_heap;

#[allow(unused)]
pub fn heap_test() {
    log::info!("heap_test start...");
    extern "C" {
        fn sbss();
        fn ebss();
    }
    let bss_range = sbss as usize..ebss as usize;
    let a = Box::new(5);
    assert_eq!(*a, 5);
    assert!(bss_range.contains(&(a.as_ref() as *const _ as usize)));
    drop(a);
    let mut v: Vec<usize> = Vec::new();
    const KERNEL_HEAP_SIZE: usize = 4096 * 256; // 1M
    let max_len = (KERNEL_HEAP_SIZE - 10000) / core::mem::size_of::<usize>();
    for i in 0..500 {
        v.push(i);
    }
    for (i, val) in v.iter().take(500).enumerate() {
        assert_eq!(*val, i);
    }
    assert!(bss_range.contains(&(v.as_ptr() as usize)));
    drop(v);
    log::info!("heap_test passed!");
}
