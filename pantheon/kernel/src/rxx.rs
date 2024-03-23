#[cfg(not(feature = "test"))]
use core::arch::asm;
use core::panic::PanicInfo;

use crate::klog::sbi::shutdown;
#[cfg(any(target_arch = "riscv32", target_arch = "riscv64"))]
// #[panic_handler]
// fn panic(info: &core::panic::PanicInfo) -> ! {
//     use sbi_rt::{Shutdown, SystemFailure};
//     log::error!("#{} kernel {info}", hart_id::hart_id());
//     sbi_rt::system_reset(Shutdown, SystemFailure);
//     loop {
//         unsafe { core::arch::asm!("wfi") }
//     }
// }
#[panic_handler]
fn _panic(info: &PanicInfo) -> ! {
    if let Some(location) = info.location() {
        println!(
            "[kernel] Panicked at {}:{} {}",
            location.file(),
            location.line(),
            info.message().unwrap()
        );
    } else {
        println!("[kernel] Panicked: {}", info.message().unwrap());
    }
    shutdown()
}
