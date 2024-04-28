.attribute arch, "rv64gc"
.equ NCPU, 2             # Number of CPU
.equ KSTACK_SIZ, 0x10000 # Stack size per hart


.section .text.entry
.globl _entry
_entry:
    # la sp, stack0
    # li a0, KSTACK_SIZ  # 64KiB
    # addi a1, tp, 1
    # mul a0, a0, a1
    # add sp, sp, a0
    
    # mv tp ,a0
    slli t0, a0, 16
    la sp, stack1
    sub sp, sp, t0

    la t0, boot_pagetable
    srli t0, t0, 12
    li t1, 8 << 60
    or t0, t0, t1
    csrw satp, t0
    sfence.vma
    call fake_main

.section .bss.stack
.globl stack0

stack0: 
    .space KSTACK_SIZ * NCPU  # -smp 2

.globl stack1
stack1:

    .section .data
    .align 12

boot_pagetable:
    # 0x0000_0000_8000_0000 -> 0x0000_0000_8000_0000
    # 0xffff_fc00_8000_0000 -> 0x0000_0000_8000_0000
    .quad 0
    .quad 0
    .quad (0x80000 << 10) | 0xcf # VRWXAD
    .zero 8 * 255
    .quad (0x80000 << 10) | 0xcf # VRWXAD
    .zero 8 * 253
