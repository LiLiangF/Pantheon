/// 汇编入口函数
///
/// 分配栈 初始化页表信息 并调到rust入口函数
#[naked]
#[no_mangle]
#[link_section = ".text.entry"]
unsafe extern "C" fn _start() -> ! {
    core::arch::asm!(
        // 1. 设置栈信息
        "
            mv      tp ,a0
            slli    t0, a0, 16
            la      sp, {}
            sub     sp, sp, t0
        ",
        // 2. 开启分页模式
        "
            la      t0, {page_table}
            srli    t0, t0, 12
            li      t1, 8 << 60
            or      t0, t0, t1
            csrw    satp, t0
            sfence.vma
        ",
        // 3. 跳到 rust_main 函数
        "
            add     sp, sp, {virt_addr_offset}
            la      t0, rust_main
            add     t0, t0, {virt_addr_offset}
            jalr    zero, 0(t0)                      
        ",
        page_table = sym PAGE_TABLE,
        virt_addr_offset = const VIRT_ADDR_OFFSET,
        options(noreturn),
    )
}

#[link_section = ".bss.stack"]
static mut BOOT_STACK: [u8; STACK_SIZE] = [0; STACK_SIZE];
