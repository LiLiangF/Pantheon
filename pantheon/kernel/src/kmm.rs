use alloc::{string::String, vec::Vec};
use core::{
    borrow::{Borrow, BorrowMut},
    cmp::min,
    mem::size_of,
};

pub use address::*;
pub use frame_allocator::{alloc_frame, dealloc_frame, FrameTracker};
use kmem::frame_allocator;
pub use memory_set::{MapPermission, MemorySet};
pub use page_table::{PageTable, PageTableEntry};
use riscv::register::satp;
pub use vma::*;

use self::{address::Step, kernel_vmm::acquire_kvmm};
// use crate::consts::{KERNEL_DIRECT_OFFSET, PAGE_SIZE_BITS};
use crate::{
    consts::PAGE_SIZE,
    task::{
        processor::{env::SumGuard, HARTS},
        take_current_task,
    },
};

extern "C" {
    fn stext();
    fn etext();
    fn srodata();
    fn erodata();
    fn sdata();
    fn edata();
}
/// 内存管理子系统的初始化
pub fn init() {
    init_frame_allocator();
    enable_mmu();
    // unsafe {
    //     for hart in HARTS.iter_mut() {
    //         hart.init_local_ctx();
    //     }
    // }
}

pub fn init_frame_allocator() {
    frame_allocator::init();
}

pub fn enable_mmu() {
    satp::write(acquire_kvmm().token());
    unsafe { core::arch::asm!("sfence.vma") } // 刷新 MMU 的 TLB
}

/// 以向量的形式返回一组可以在内存空间中直接访问的字节数组切片
///
/// - `token`: 某个应用地址空间的 token
/// - `ptr`: 应用地址空间中的一段缓冲区的起始地址
/// - `len`: 应用地址空间中的一段缓冲区的长度
pub fn translated_bytes_buffer(token: usize, ptr: *const u8, len: usize) -> Vec<&'static mut [u8]> {
    let page_table = PageTable::from_token(token);

    let mut start = VirtAddr::from(ptr as usize);
    let end = VirtAddr::from(start.0 + len);

    let mut v = Vec::new();
    while start < end {
        let mut vpn: VirtPageNum = start.floor();

        let ppn = match page_table.translate(vpn) {
            Some(pte) => pte.ppn(),
            None => {
                if take_current_task().check_lazy(start, true) != 0 {
                    panic!("check lazy error");
                }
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

/// 从内核地址空间之外的某个应用的用户态地址空间中拿到一个字符串
///
/// 针对应用的字符串中字符的用户态虚拟地址，查页表，找到对应的内核虚拟地址，
/// 逐字节地构造字符串，直到发现一个 \0 为止
pub fn translated_str(ptr: *const u8) -> String {
    let _sum_guard = SumGuard::new();
    let mut ptr = ptr as usize;
    let mut string = String::new();
    loop {
        let ch: u8 = unsafe { *(ptr as *const u8) };
        if ch == 0 {
            break;
        }
        string.push(ch as char);
        ptr += 1;
    }
    string
}

/// 根据 多级页表token (satp) 和 虚拟地址 获取大小为 T 的空间的不可变切片
pub fn translated_ref<T>(token: usize, ptr: *const T) -> &'static T {
    let offset = ptr as usize % PAGE_SIZE;
    assert!(PAGE_SIZE - offset >= size_of::<T>(), "cross-page access");
    let page_table = PageTable::from_token(token);
    page_table
        .translate_va(VirtAddr::from(ptr as usize))
        .unwrap()
        .as_ref()
}

/// 根据 多级页表token (satp) 和 虚拟地址 获取大小为 T 的空间的切片
pub fn translated_mut<T>(token: usize, ptr: *mut T) -> &'static mut T {
    let offset: usize = ptr as usize % PAGE_SIZE;
    assert!(PAGE_SIZE - offset >= size_of::<T>(), "cross-page access");
    let page_table = PageTable::from_token(token);
    let va = ptr as usize;
    // info!("111");
    page_table
        .translate_va(VirtAddr::from(va))
        .unwrap()
        .as_mut()
}

pub fn remap_test() {
    // todo!();
    info!("remap_test start...");
    let page_table = PageTable::from_token(acquire_kvmm().token());
    // let mid_text: VirtAddr = ((stext as usize + etext as usize) / 2).into();
    let mid_text: VirtAddr = (stext as usize + (etext as usize - stext as usize) / 2).into();
    let mid_rodata: VirtAddr =
        (srodata as usize + (erodata as usize - srodata as usize) / 2).into();
    let mid_data: VirtAddr = (sdata as usize + (edata as usize - sdata as usize) / 2).into();
    debug!(
        "mid text {:#x}, mid rodata {:#x}, mid data {:#x}",
        mid_text.0, mid_rodata.0, mid_data.0
    );
    assert_eq!(
        page_table.translate(mid_text.floor()).unwrap().writable(),
        false,
    );
    assert_eq!(
        page_table.translate(mid_rodata.floor()).unwrap().writable(),
        false,
    );
    assert_eq!(
        page_table.translate(mid_data.floor()).unwrap().executable(),
        false,
    );
    info!("remap_test passed!");
}
