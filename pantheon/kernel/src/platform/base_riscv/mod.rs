pub mod PlatformInfo;
pub mod sbi;
pub static DTB: Once<usize> = Once::new();
pub trait Base_Riscv{
    pub fn init_dtb(dtb: Option<usize>) ;
    pub fn basic_machine_info() -> PlatformInfo {
        PlatformInfo::machine_info_from_dtb(*DTB.get().unwrap())
    }
    
    pub fn set_timer(time: usize) {
        sbi::set_timer(time);
    }
    
    pub fn system_shutdown() -> ! {
        sbi::system_shutdown();
    }
    
    pub fn console_putchar(ch: u8) {
        sbi::console_putchar(ch);
    }

    #[allow(unused)]
    pub fn console_getchar() -> char {
        sbi::console_getchar()
    }
}