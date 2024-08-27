use alloc::{slice, string::String, vec::Vec};
use core::{cmp::min, intrinsics::unlikely, mem::size_of, ops::Add};

use config::PAGE_SIZE;
use kalloc::{heap_test, init_heap};
use kmem::{
    address::{Step, VirtAddr},
    frame_allocator_init,
    page_table::PageTable,
};
use kvmm::{init_kernel_vmm, KERNEL_VMM};
use log::{debug, info, trace};
use riscv::register::satp;
use utils::{
    async_utils::block_on,
    errno::{Errno, Result},
};

use crate::{kmm::kvmm::acquire_kvmm, return_errno, task::processor::take_current_task};
pub mod kvmm;
pub mod memory_set;
pub mod mmap;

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
    init_heap(); //内核堆的初始化
    frame_allocator_init(); //物理页帧全局管理器的初始化，实现物理页帧的分配与回收机制
    init_kernel_vmm(); //初始化内核地址空间
    refresh_tlb(); //将内核地址空间页表的token写入satp寄存器，开启MMU的物理地址和虚拟地址转换
    println!("Activate paging mode success");
    remap_test();
    heap_test();
}

#[alloc_error_handler]
pub fn handle_alloc_error(layout: core::alloc::Layout) -> ! {
    panic!("Heap allocation error, layout = {:#x?}", layout);
}

pub fn refresh_tlb() {
    /// 按照 satp CSR 格式要求 构造一个无符号 64 位无符号整数，使得其分页模式为
    /// SV39 ，且将当前多级页表的根节点所在的物理页号填充进去
    satp::write(KERNEL_VMM.get().unwrap().token());
    unsafe { core::arch::asm!("sfence.vma") } // 刷新 MMU 的 TLB
}

/// 从内核地址空间之外的某个应用的用户态地址空间中拿到一个字符串
pub fn translated_str(ptr: *const u8) -> String {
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

// /// todo delete
// /// 根据 多级页表token (satp) 和 虚拟地址 获取大小为 T 的空间的不可变切片
// pub fn translated_ref<T>(token: usize, ptr: *const T) -> &'static T {
//     let offset = ptr as usize % PAGE_SIZE;
//     assert!(PAGE_SIZE - offset >= size_of::<T>(), "cross-page access");
//     let page_table = PageTable::from_token(token);
//     page_table
//         .translate_va(VirtAddr::from(ptr as usize))
//         .unwrap()
//         .as_ref()
// }

// /// todo delete
// /// 根据 多级页表token (satp) 和 虚拟地址 获取大小为 T 的空间的切片
// pub fn translated_mut<T>(token: usize, ptr: *mut T) -> &'static mut T {
//     let offset: usize = ptr as usize % PAGE_SIZE;
//     assert!(PAGE_SIZE - offset >= size_of::<T>(), "cross-page access");
//     let page_table = PageTable::from_token(token);
//     let va = ptr as usize;
//     page_table
//         .translate_va(VirtAddr::from(va))
//         .unwrap()
//         .as_mut()
// }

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
        let mut vpn = start.floor();
        let ppn = match page_table.translate(vpn) {
            Some(pte) => pte.ppn(),
            None => {
                if take_current_task().check_lazy_async(start) != 0 {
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

pub fn init_bss() {
    extern "C" {
        fn ekstack0();
        fn ebss();
    }
    unsafe {
        let sbss = ekstack0 as usize as *mut u8;
        let ebss = ebss as usize as *mut u8;
        slice::from_mut_ptr_range(sbss..ebss)
            .into_iter()
            .for_each(|byte| (byte as *mut u8).write_volatile(0));
    }
}

/// ## 判断虚拟地址是否超出了用户空间
///
/// 如果虚拟地址超出了用户空间，返回Err(SystemError::EFAULT).
/// 如果end < start，返回Err(SystemError::EOVERFLOW)
///
/// 否则返回Ok(())
pub fn verify_area(addr: VirtAddr, size: usize) -> Result {
    let end = addr.add(size);
    if unlikely(end.0 < addr.0) {
        // return Err(SystemError::EOVERFLOW);
        return Err(Errno::EOVERFLOW);
    }
    if !addr.is_user() || !end.is_user() {
        return Err(Errno::EFAULT);
    }
    Ok(0)
}

pub fn check_mut_slice(buf: *mut u8, len: usize) {
    let buf_start: VirtAddr = VirtAddr::from(buf as usize).floor().into();
    let buf_end: VirtAddr = VirtAddr::from(buf as usize + len).ceil().into();
    let mut va = buf_start;
    while va < buf_end {
        // trace!(
        //     "[check_mut_slice] check_mut_slice: {:#x} - {:#x}",
        //     va.0,
        //     buf_end.0
        // );
        take_current_task().check_lazy(va);
        va.0 += PAGE_SIZE;
    }
}

pub fn check_const_slice(buf: *const u8, len: usize) {
    let buf_start: VirtAddr = VirtAddr::from(buf as usize).floor().into();
    let buf_end: VirtAddr = VirtAddr::from(buf as usize + len).ceil().into();
    let mut va = buf_start;
    while va < buf_end {
        // trace!(
        //     "[check_const_slice] check_const_slice: {:#x} - {:#x}",
        //     va.0,
        //     buf_end.0
        // );
        take_current_task().check_lazy(va);
        va.0 += PAGE_SIZE;
    }
}

// pub fn check_write_slice(buf: *const u8, len: usize) {
//     let buf_start: VirtAddr = VirtAddr::from(buf as usize).floor().into();
//     let buf_end: VirtAddr = VirtAddr::from(buf as usize + len).ceil().into();
//     let mut va = buf_start;
//     while va < buf_end {
//         take_current_task().check_lazy_for_write(va);
//         va.0 += PAGE_SIZE;
//     }
// }

/// Copy data from `src` from memory set indicated by the given token into `dst`
/// in kernel's memory set.
pub fn copyin<T>(token: usize, dst: &mut T, src: *const T) {
    let src_buffer = translated_bytes_buffer(token, src as *const u8, core::mem::size_of::<T>());

    let dst_slice = unsafe {
        core::slice::from_raw_parts_mut(dst as *mut T as *mut u8, core::mem::size_of::<T>())
    };

    let mut start_byte = 0;
    let mut index = 0;
    loop {
        let src_slice = &src_buffer[index];
        index += 1;
        let src_slice_len = src_slice.len();
        dst_slice[start_byte..start_byte + src_slice_len].copy_from_slice(src_slice);
        start_byte += src_slice_len;
        if src_buffer.len() == index {
            break;
        }
    }
}

/// Copy data from `src` out of kernel memory set into `dst` which lives in the
/// given memory set indicated by the given `token`.
pub fn copyout<T>(token: usize, dst: *mut T, src: &T) {
    let mut dst_buffer =
        translated_bytes_buffer(token, dst as *const u8, core::mem::size_of::<T>());

    let src_slice = unsafe {
        core::slice::from_raw_parts(src as *const T as *const u8, core::mem::size_of::<T>())
    };
    let mut index = 0;

    let mut start_byte = 0;
    loop {
        let dst_slice = &mut dst_buffer[index];
        index += 1;
        let dst_slice_len = dst_slice.len();
        dst_slice.copy_from_slice(&src_slice[start_byte..start_byte + dst_slice_len]);
        start_byte += dst_slice_len;
        if dst_buffer.len() == index {
            break;
        }
    }
}

pub fn remap_test() {
    info!("remap_test start...");
    let page_table = PageTable::from_token(KERNEL_VMM.get().unwrap().token());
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
