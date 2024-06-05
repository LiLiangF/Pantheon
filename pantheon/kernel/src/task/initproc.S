.align 3
.section .data
.globl app_num
app_num:
	.quad 2
	.quad initproc_entry
	.quad shell_entry
	.quad shell_tail
	.quad ls_entry
	.quad ls_tail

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
.globl ls_entry
.globl ls_tail
.align 3
ls_entry:
	.incbin "target/riscv64gc-unknown-none-elf/release/shell"
ls_tail:
