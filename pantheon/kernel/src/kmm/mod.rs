use alloc::{slice, string::String};
use core::mem::size_of;

use arch::interrupt::enable_visit_user_memory;
use config::PAGE_SIZE;
use kalloc::{heap_test, init_heap};
use kmem::{address::VirtAddr, frame_allocator_init, page_table::PageTable};
use log::{debug, info};
use riscv::register::satp;

use self::kvmm::acquire_kvmm;

pub mod kvmm;
pub mod memory_set;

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
    init_heap();
    frame_allocator_init();
    refresh_tlb();
    remap_test();
    heap_test();
}

#[alloc_error_handler]
pub fn handle_alloc_error(layout: core::alloc::Layout) -> ! {
    panic!("Heap allocation error, layout = {:#x?}", layout);
}

pub fn refresh_tlb() {
    satp::write(acquire_kvmm().token());
    unsafe { core::arch::asm!("sfence.vma") } // 刷新 MMU 的 TLB
}

/// 从内核地址空间之外的某个应用的用户态地址空间中拿到一个字符串
///
/// 针对应用的字符串中字符的用户态虚拟地址，查页表，找到对应的内核虚拟地址，
/// 逐字节地构造字符串，直到发现一个 \0 为止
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

pub fn remap_test() {
    info!("remap_test start...");
    let page_table = PageTable::from_token(acquire_kvmm().token());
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
