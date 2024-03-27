use core::{
    alloc::{GlobalAlloc, Layout},
    ptr::{self, NonNull},
};
use buddy_system_allocator::LockedHeap;

pub struct Allocator(LockedHeap<32>);

impl Allocator {
    pub const fn new() -> Self {
        Allocator(LockedHeap::empty())
    }

    pub unsafe fn init_heap(&self, start:usize ,len:usize) {
            self.0.lock().init(start, len);
    }
}


// #[alloc_error_handler]
// pub fn handle_alloc_error(layout: core::alloc::Layout) -> ! {
//     panic!("Heap allocation error, layout = {:#x?}", layout);
// }

unsafe impl GlobalAlloc for Allocator {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        let res = self.0.lock().alloc(layout);
        res.map_or(ptr::null_mut(), NonNull::as_ptr)
    }

    unsafe fn dealloc(&self, ptr: *mut u8, layout: Layout) {
        if let Some(ptr) = NonNull::new(ptr) {
            self.0.lock().dealloc(ptr, layout)
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn alloc_dealloc() {
        static mut SPACE: [u64; 256] = [0; 256];
        let layout = Layout::from_size_align(4, 8).unwrap();
        unsafe {
            let allocator = Allocator::new();
            assert!(allocator.alloc(layout).is_null());

            allocator.init_heap(SPACE.as_ptr() as usize, SPACE.len() * 8);

            let ptr = allocator.alloc(layout);
            assert!(!ptr.is_null());
            allocator.dealloc(ptr, layout);
        }
    }
}
