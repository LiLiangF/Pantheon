use config::{KSTACK_SIZ, NCPU, VIRT_ADDR_OFFSET, VIRT_ADDR_START};
use kmem::page_table::{PTEFlags, PageTable, PageTableEntry};

#[naked]
#[no_mangle]
#[link_section = ".text.entry"]
unsafe extern "C" fn _entry() -> ! {
    core::arch::asm!(
        // 1. 设置栈信息
        "
            mv      tp ,a0
            li      t0, {stack_size}
            la      sp, {boot_stack}
            add     sp, sp, t0

            li      s0, {virt_addr_offset}
            or      sp, sp, s0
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
            la      t0, rust_main
            or      t0, t0, s0
            jalr    t0           
        ",
        page_table = sym PAGE_TABLE,
        boot_stack = sym BOOT_STACK,
        virt_addr_offset = const VIRT_ADDR_OFFSET,
        stack_size = const KSTACK_SIZ,
        options(noreturn),
    )
}

#[link_section = ".bss.stack"]
static mut BOOT_STACK: [u8; KSTACK_SIZ] = [0; KSTACK_SIZ];

#[link_section = ".data.prepage"]
static mut PAGE_TABLE: [PageTableEntry; 512] = {
    let mut arr: [PageTableEntry; 512] = [PageTableEntry { bits: 0 }; 512];
    arr[2] = PageTableEntry {
        bits: (0x80000 << 10) | 0xcf,
    };
    arr[0x102] = PageTableEntry {
        bits: (0x80000 << 10) | 0xcf,
    };
    arr
};
