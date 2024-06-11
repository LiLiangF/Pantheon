pub mod config;
use spin::Once;

use crate::PlatformInfo;

use super::base_riscv::Base_Riscv;
pub struct Qemu_Riscv;
impl Base_Riscv for QemuRiscv {
   fn init_dtb(dtb: Option<usize>) {
        let dtb_ptr = dtb.expect("No dtb found");
        DTB.call_once(|| dtb_ptr);
    }
}

