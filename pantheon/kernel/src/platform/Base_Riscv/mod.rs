pub mod platforminfo;
pub mod sbi;
use core::{any::Any, iter::Once};

use platforminfo::platforminfo as other_platforminfo;

pub trait base_riscv: Send + Sync + Any {
    fn init_dtb(&self, dtb: Option<usize>);

    fn base_info(&self) -> other_platforminfo;

    fn set_timer(&self, time: usize) {
        sbi::set_timer(time.try_into().unwrap());
    }

    fn system_shutdown(&self) -> ! {
        sbi::shutdown();
    }

    fn console_putchar(&self, ch: u8) {
        sbi::console_putchar(ch.into());
    }

    #[allow(unused)]
    fn console_getchar(&self) -> isize {
        sbi::console_getchar()
    }
}
