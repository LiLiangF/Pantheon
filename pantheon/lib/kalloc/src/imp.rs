#![allow(warnings)]
use core::{
    alloc::{GlobalAlloc, Layout},
    ptr::NonNull,
};

use buddy_system_allocator::Heap;
use config::{KERNEL_HEAP_SIZE, LAYOUTSIZE, PAGE_SIZE};
use klog::println;
use kmem::frame_allocator::alloc_sequential_frames;
use ksync::mutex::SpinMutex;
use log::info;

#[global_allocator]
static HEAP_ALLOCATOR: GlobalHeap = GlobalHeap::empty();

struct GlobalHeap(SpinMutex<Heap<32>>);

impl GlobalHeap {
    const fn empty() -> Self {
        Self(SpinMutex::new(Heap::empty()))
    }
}
unsafe impl GlobalAlloc for GlobalHeap {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        self.0
            .lock()
            .alloc(layout)
            .ok()
            .map_or(0 as *mut u8, |allocation| allocation.as_ptr())
    }
    // unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
    //     if layout.size() >= LAYOUTSIZE {
    //         let need_page: usize = (layout.size() + PAGE_SIZE - 1) / PAGE_SIZE;
    //         // trace!("alloc big page: {:#x}", layout.size());
    //         info!("alloc big page: {:#x}", layout.size());
    //         alloc_sequential_frames(need_page)
    //     } else {
    //         self.0
    //             .lock()
    //             .alloc(layout)
    //             .ok()
    //             .map_or(0 as *mut u8, |allocation| allocation.as_ptr())
    //     }
    // }

    unsafe fn dealloc(&self, ptr: *mut u8, layout: Layout) {
        self.0.lock().dealloc(NonNull::new_unchecked(ptr), layout)
    }
}

// 给全局分配器用于分配的一块内存，位于内核的 .bss 段中
static mut KERNEL_HEAP: [u8; KERNEL_HEAP_SIZE] = [0; KERNEL_HEAP_SIZE];

pub fn init_heap() {
    unsafe {
        HEAP_ALLOCATOR
            .0
            .lock()
            .init(KERNEL_HEAP.as_ptr() as usize, KERNEL_HEAP_SIZE);
    }
}
