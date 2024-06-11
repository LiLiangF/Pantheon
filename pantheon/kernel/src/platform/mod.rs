pub mod base_riscv;
pub mod qemu_riscv;
pub mod starfives_riscv;
#[no_mangle]

pub fn init_platform(hart_id: usize, _dtb: usize) {
    println!("{}", ::config::FLAG);
    #[cfg(feature = "hifive")]
    hifive_riscv::init_dtb(None);
    #[cfg(feature = "vf2")]
    starfive2_riscv::init_dtb(None);
    #[cfg(feature = "qemu_riscv")]
    qemu_riscv::init_dtb(Some(_dtb));
    let machine_info = basic_machine_info();
    MACHINE_INFO.call_once(|| machine_info);
    logging::init_logger();
    preprint::init_print(&PrePrint);
    #[cfg(feature = "smp")]
    init_other_hart(hart_id);
    unsafe { main(hart_id) }
}

pub fn platform_dtb_ptr() -> usize {
    #[cfg(feature = "vf2")]
    return *starfive2_riscv::DTB.get().unwrap();
    #[cfg(feature = "qemu_riscv")]
    return *qemu_riscv::DTB.get().unwrap();
}