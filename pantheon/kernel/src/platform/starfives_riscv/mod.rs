pub mod config;
use spin::Once;

use crate::PlatformInfo;

use super::base_riscv::Base_Riscv;
pub const FDT: &[u8] = include_bytes!("../../../../tools/jh7110-visionfive-v2.dtb");
static INITRD: &'static [u8] = include_bytes!("../../../../tools/initrd/initramfs.cpio.gz");
pub struct Qemu_Riscv;
impl Base_Riscv for QemuRiscv {
   fn init_dtb(dtb: Option<usize>) {
        let dtb_ptr = dtb.expect("No dtb found");
        DTB.call_once(|| dtb_ptr);
    }
    fn basic_machine_info() -> PlatformInfo {
        let mut info = crate::common_riscv::basic::machine_info_from_dtb(*DTB.get().unwrap());
        info.initrd = Some(Range {
            start: INITRD.as_ptr() as usize,
            end: INITRD.as_ptr() as usize + INITRD.len(),
        });
        info
    }

}

