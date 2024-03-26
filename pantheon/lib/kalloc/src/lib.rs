#![cfg_attr(not(feature = "test"), no_std)]
#![feature(alloc_error_handler)]

pub use imp::Allocator;
mod imp;

#[cfg(not(feature = "test"))]
#[global_allocator]
pub static HEAP_ALLOCATOR: imp::Allocator= imp::Allocator::new();




// #[cfg(not(feature = "test"))]
// pub unsafe fn init<T: Copy>(start: &mut T, end: &mut T) {
//     let start_ptr = (start as *mut T).cast();
//     let end_ptr = (end as *mut T).cast::<u8>();
//     let len = end_ptr.offset_from(start_ptr);
//     HEAP_ALLOCATOR.init_(start_ptr as usize, len as usize)
// }




