pub mod config;
use spin::Once;

use super::{
    Base_Riscv::{
        base_riscv,
        platforminfo::{platform_info_from_dtb, platforminfo},
    },
    DTB,
};
pub struct qemu_riscv;
impl qemu_riscv {
    pub fn new() -> Option<qemu_riscv> {
        println!("new qemue_riscv");
        Some(qemu_riscv {})
    }
}

impl base_riscv for qemu_riscv {
    fn base_info(&self) -> platforminfo {
        platform_info_from_dtb(*DTB.get().unwrap())
    }
    fn init_dtb(&self, dtb: Option<usize>) {
        println!("2222");
        let dtb_ptr = dtb.expect("No dtb found");
        DTB.call_once(|| dtb_ptr);
    }
}
