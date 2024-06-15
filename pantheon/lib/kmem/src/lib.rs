#![no_std]
#![feature(sync_unsafe_cell)]
#![feature(slice_pattern)]
use alloc::vec::Vec;
use core::cmp::min;

use address::{Step, VirtAddr};
use page_table::PageTable;
pub mod address;
pub mod frame_allocator;
// pub mod kvmm;
// pub mod memory_set;
// pub mod mmap;
pub mod page_table;
pub mod permission;
pub mod vm_area;
extern crate alloc;

pub use self::frame_allocator::init as frame_allocator_init;

/// 以向量的形式返回一组可以在内存空间中直接访问的字节数组切片
///
/// - `token`: 某个应用地址空间的 token
/// - `ptr`: 应用地址空间中的一段缓冲区的起始地址
/// - `len`: 应用地址空间中的一段缓冲区的长度
pub fn translated_bytes_buffer2(
    token: usize,
    ptr: *const u8,
    len: usize,
) -> Vec<&'static mut [u8]> {
    let page_table = PageTable::from_token(token);

    let mut start = VirtAddr::from(ptr as usize);
    let end = VirtAddr::from(start.0 + len);

    let mut v = Vec::new();
    while start < end {
        let mut vpn = start.floor();
        let ppn = match page_table.translate(vpn) {
            Some(pte) => pte.ppn(),
            None => {
                // if take_current_task().check_lazy(start, true) != 0 {
                //     panic!("check lazy error");
                // }
                page_table.translate(vpn).unwrap().ppn()
            }
        };

        vpn.step();

        // 避免跨页
        let in_page_end_va: VirtAddr = min(vpn.into(), end);
        if in_page_end_va.page_offset() == 0 {
            v.push(&mut ppn.as_bytes_array()[start.page_offset()..]);
        } else {
            v.push(&mut ppn.as_bytes_array()[start.page_offset()..in_page_end_va.page_offset()]);
        }

        start = in_page_end_va.into();
    }

    v
}
