// pub mod config;
// use core::ops::Range;

// use spin::Once;

// use super::{
//     Base_Riscv::{
//         base_riscv,
//         platforminfo::{platform_info_from_dtb, platforminfo},
//     },
//     DTB,
// };

// pub const FDT: &[u8] =
//     include_bytes!("/home/kawaii/WorkSpace/Pantheon/pantheon/
// jh7110-visionfive-v2.dtb"); static INITRD: &'static [u8] =
//     include_bytes!("/home/kawaii/WorkSpace/Pantheon/pantheon/
// jh7110-visionfive-v2.dtb"); pub struct starfive2_riscv {}
// impl starfive2_riscv {
//     pub fn new() -> Option<starfive2_riscv> {
//         Some(starfive2_riscv {})
//     }
// }
// impl base_riscv for starfive2_riscv {
//     fn init_dtb(&self, dtb: Option<usize>) {
//         let dtb_ptr = dtb.unwrap_or(FDT.as_ptr() as usize);
//         DTB.call_once(|| dtb_ptr);
//     }
//     fn base_info(&self) -> platforminfo {
//         let mut info = platform_info_from_dtb(*DTB.get().unwrap());
//         info.initrd = Some(Range {
//             start: INITRD.as_ptr() as usize,
//             end: INITRD.as_ptr() as usize + INITRD.len(),
//         });
//         info
//     }
// }
