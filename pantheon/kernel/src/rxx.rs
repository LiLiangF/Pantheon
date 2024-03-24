#[cfg(not(feature = "test"))]
use core::arch::asm;
use core::panic::PanicInfo;

use crate::klog::sbi::shutdown;

#[panic_handler]
fn _panic(info: &PanicInfo) -> ! {
    if let Some(location) = info.location() {
        println!(
            "[kernel] hart {} panicked at {}:{} {}",
            hartid_init!(),
            location.file(),
            location.line(),
            info.message().unwrap()
        );
    } else {
        println!(
            "[kernel] hart {} panicked: {}",
            hartid_init!(),
            info.message().unwrap()
        );
    }
    shutdown()
}
