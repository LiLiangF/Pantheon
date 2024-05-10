use core::arch::asm;

use config::{KSTACK_SIZ, NCPU, STACK_SIZE_BITS, VIRT_ADDR_OFFSET};
use klog::{logging, sbi::hart_start};
use kmem::page_table::{PTEFlags, PageTable, PageTableEntry};
use log::info;

use crate::kmm::init_bss;

#[naked]
#[no_mangle]
#[link_section = ".text.entry"]
unsafe extern "C" fn _entry() -> ! {
    asm!("
            mv      tp ,a0
            add     t0, a0, 1
            slli    t0, t0, {stack_size_bits}
            la      sp, {boot_stack}
            add     sp, sp, t0

            li      s0, {virt_addr_offset}
            or      sp, sp, s0
        
            la      t0, {page_table}
            srli    t0, t0, 12
            li      t1, 8 << 60
            or      t0, t0, t1
            csrw    satp, t0
            sfence.vma

            mv      a0 ,tp
            call    {first_init}

            la      t0, rust_main
            or      t0, t0, s0
            jalr    t0           
        ",
        page_table = sym PAGE_TABLE,
        boot_stack = sym BOOT_STACK,
        virt_addr_offset = const VIRT_ADDR_OFFSET,
        stack_size_bits = const STACK_SIZE_BITS,
        first_init = sym first_init,
        options(noreturn),
    )
}

#[naked]
#[no_mangle]
unsafe extern "C" fn _hart_start() {
    asm!("
            mv      tp ,a0
            add     t0, a0, 1
            slli    t0, t0, {stack_size_bits}
            la      sp, {boot_stack}
            add     sp, sp, t0

            li      s0, {virt_addr_offset}
            or      sp, sp, s0

            la      t0, {page_table}
            srli    t0, t0, 12
            li      t1, 8 << 60
            or      t0, t0, t1
            csrw    satp, t0
            sfence.vma

            la      t0, rust_main
            or      t0, t0, s0
            jalr    t0           
        ",
        boot_stack = sym BOOT_STACK,
        page_table = sym PAGE_TABLE,
        virt_addr_offset = const VIRT_ADDR_OFFSET,
        stack_size_bits = const STACK_SIZE_BITS,
        options(noreturn),
    )
}

#[link_section = ".bss.stack"]
static mut BOOT_STACK: [u8; KSTACK_SIZ * NCPU] = [0; KSTACK_SIZ * NCPU];

#[link_section = ".data.prepage"]
static mut PAGE_TABLE: [PageTableEntry; 512] = {
    let mut arr: [PageTableEntry; 512] = [PageTableEntry { bits: 0 }; 512];
    arr[2] = PageTableEntry {
        bits: (0x80000 << 10) | 0xcf,
    };
    arr[0x100] = PageTableEntry {
        bits: (0x00000 << 10) | 0xcf,
    };
    arr[0x102] = PageTableEntry {
        bits: (0x80000 << 10) | 0xcf,
    };
    arr
};

#[no_mangle]
pub fn first_init(hart_id: usize) {
    init_bss();
    init_other_hart(hart_id);
}

// 唤醒其它核
//
// 对于qemu来说，只需要工具所有的核都是一样的，因此从0号核开始唤醒。
// 对于visionfive2来说，0号核只有M态，因此不进行唤醒
pub fn init_other_hart(hart_id: usize) {
    let start_hart = 0; // qemu
    for i in start_hart..NCPU {
        if i != hart_id {
            let res = hart_start(i, _hart_start as usize, 0);
            if res.error == 0 {
                break;
            }
        }
    }
}
