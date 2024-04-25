// #[cfg(not(feature = "test"))]
// use core::{
//     mem,
//     panic::PanicInfo,
//     sync::atomic::{
//         AtomicBool,
//         Ordering::{Relaxed, Release},
//     },
// };

// use config::KERNEL_HEAP_SIZE;

// use crate::klog::sbi::shutdown;
// static mut KERNEL_HEAP: [u8; KERNEL_HEAP_SIZE] = [0; KERNEL_HEAP_SIZE];
// #[cfg(not(feature = "test"))]
// #[no_mangle]
// pub unsafe extern "C" fn global_init() {
//     use core::ptr;
//     static GLOBAL_INIT: AtomicBool = AtomicBool::new(false);
//     extern "C" {
//         static mut ekstack0: usize;
//         static mut ebss: usize;
//     }
//     if !GLOBAL_INIT.load(Relaxed) {
//         core::slice::from_raw_parts_mut(&mut ekstack0, ebss -
// ekstack0).fill(0);     }
//     if !GLOBAL_INIT.load(Relaxed) {
//         // Init logging.
//         unsafe { klog::logging_init() };

//         // Init the kernel heap.
//         unsafe {
//             kalloc::HEAP_ALLOCATOR.init_heap(KERNEL_HEAP.as_ptr() as usize,
// KERNEL_HEAP_SIZE)         };
//     }
// }

// #[panic_handler]
// fn _panic(info: &PanicInfo) -> ! {
//     if let Some(location) = info.location() {
//         println!(
//             "[kernel] hart {} panicked at {}:{} {}",
//             hartid_init!(),
//             location.file(),
//             location.line(),
//             info.message().unwrap()
//         );
//     } else {
//         println!(
//             "[kernel] hart {} panicked: {}",
//             hartid_init!(),
//             info.message().unwrap()
//         );
//     }
//     shutdown()
// }
