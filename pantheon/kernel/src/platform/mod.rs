use crate::platform;

pub mod Base_Riscv;
pub mod Qemu_Riscv;
pub mod Starfive2_Riscv;
use alloc::sync::Arc;
use core::borrow::{Borrow, BorrowMut};

use spin::{Lazy, Once};
use Base_Riscv::base_riscv;

use crate::platform::Base_Riscv::platforminfo::platforminfo;

pub static PLATFORM: Once<Arc<dyn base_riscv>> = Once::new();
pub static DTB: Once<usize> = Once::new();
static MACHINE_INFO: Once<platforminfo> = Once::new();

#[no_mangle]
pub fn platform_init(hart_id: usize, _dtb: usize) {
    #[cfg(feature = "vf2")]
    PLATFORM.call_once(|| Arc::new(Starfive2_Riscv::starfive2_riscv));
    #[cfg(feature = "qemu_riscv")]
    PLATFORM.call_once(|| Arc::new(Qemu_Riscv::qemu_riscv));
    #[cfg(feature = "qemu_riscv")]
    PLATFORM.init_dtb(_dtb);
    #[cfg(feature = "vf2")]
    PLATFORM.init_dtb(None);
    let machine_info = PLATFORM.get().unwrap().clone().base_info();
    MACHINE_INFO.call_once(|| machine_info);
}

pub fn platform() -> Arc<dyn base_riscv> {
    PLATFORM.get().unwrap().clone()
}

pub fn platform_machine_info() -> platforminfo {
    MACHINE_INFO.get().unwrap().clone()
}
pub fn platform_dtb_ptr() -> usize {
    DTB.get().unwrap().clone()
}
