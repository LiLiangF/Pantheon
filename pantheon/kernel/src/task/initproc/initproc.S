
.section .data
.globl initproc_entry
.globl initproc_tail
.align 3
initproc_entry:
	.incbin "target/riscv64gc-unknown-none-elf/release/initproc"
initproc_tail:

.section .data
.globl shell_entry
.globl shell_tail
.align 3
shell_entry:
	.incbin "target/riscv64gc-unknown-none-elf/release/shell"
shell_tail:

.section .data
.globl step1_entry
.globl step1_tail
.align 3
step1_entry:
	.incbin "target/riscv64gc-unknown-none-elf/release/step1"
step1_tail:

.section .data
.globl test_entry
.globl test_tail
.align 3
test_entry:
	.incbin "target/riscv64gc-unknown-none-elf/release/runtests"
test_tail:


