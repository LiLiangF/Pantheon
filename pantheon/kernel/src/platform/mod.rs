use crate::platform;

pub mod Base_Riscv;
pub mod Qemu_Riscv;
pub mod Starfive2_Riscv;
use alloc::sync::Arc;
use core::borrow::{Borrow, BorrowMut};

use spin::{Lazy, Once};
use Base_Riscv::base_riscv;

use crate::platform::Base_Riscv::platforminfo::platforminfo;

static PLATFORM: Once<Arc<dyn base_riscv>> = Once::new();
pub static DTB: Once<usize> = Once::new();
static MACHINE_INFO: Once<platforminfo> = Once::new();

#[no_mangle]
pub fn init(hart_id: usize, _dtb: usize) {
    println!("11111");
    #[cfg(feature = "vf2")]
    PLATFORM.call_once(|| Arc::new(Starfive2_Riscv::starfive2_riscv));
    println!("01923092309");
    // #[cfg(feature = "qemu_riscv")]
    let riscv = Qemu_Riscv::qemu_riscv::new().unwrap();
    PLATFORM.call_once(|| Arc::new(riscv));
    println!("01923092309");
    // #[cfg(feature = "qemu_riscv")]
    PLATFORM.get().unwrap().clone().init_dtb(Some(_dtb));
    println!("01923092309");
    #[cfg(feature = "vf2")]
    PLATFORM.get().unwrap().clone().init_dtb(None);
    println!("01923092309");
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
