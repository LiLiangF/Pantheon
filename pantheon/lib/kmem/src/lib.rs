#![cfg_attr(not(feature = "test"), no_std)]

// mod frame;

pub fn init_bss() {
    extern "C" {
        fn ekstack0();
        fn ebss();
    }
    unsafe {
        core::slice::from_raw_parts_mut(ekstack0 as usize as *mut u8, ebss as usize - ekstack0 as usize)
            .fill(0);
    }
}
