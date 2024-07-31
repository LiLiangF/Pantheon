# 开发日志


## 2024.6.15

1. user_sp指针参数传递问题

## 2024.6.20

1. busybox初始化出现`load_page_fault`

原来内核中对`execv`参数的处理比较简单，没有按照libc的要求进行放置，导致进入到用户态总是发生`loadpage`异常，在按照libc的初始化过程重新放置参数和环境变量后，没有发生异常，但是程序会卡死。使用gdb单步调试后，发现其在获取hartid时发生了错误，在内核中，我们将hartid放置在tp寄存器中，但是用户态程序使用了这个寄存器，在之前的实现中，进程陷入内核时，我们不没有恢复tp的值，导致tp的值是用户态设置的值，而在异常处理和panic程序中，都会获取hartid，因此直接导致了内核处于panic的死循环中。
问题出现在trap.S中tp值恢复问题
``` rust
[ INFO][pantheon/kernel/src/trap/handler.rs:39][H1,P2,T2] [user_trap_handler]
[ INFO][pantheon/kernel/src/trap/handler.rs:43][H1,P2,T2] trap in, sepc 0x105364, user sp 0x966660, kernel sp 0xffffffc0802c57a0
[ INFO][pantheon/kernel/src/trap/handler.rs:71][H1,P2,T2] user_trap_handler: memory fault, task: at 0xffffffffffffff5c, 0xfffffffffffff, scause Exception(StorePageFault) stval 0xffffffffffffff5c
[ INFO][pantheon/kernel/src/trap/handler.rs:81][H1,P2,T2] user_trap_handler: lazy mapping, task: 2
[ WARN][pantheon/kernel/src/task/task.rs:617][H1,P2,T2] [check_lazy] VirtAddr(ffffffffffffff5c)
[ WARN][pantheon/kernel/src/task/task.rs:618][H1,P2,T2] [check_lazy] mmap_start: 0x60000000
[ WARN][pantheon/kernel/src/task/task.rs:619][H1,P2,T2] [check_lazy] mmap_end: 0x60000000
[ WARN][pantheon/kernel/src/task/task.rs:620][H1,P2,T2] [check_lazy] heap_start: 0x968000
[ WARN][pantheon/kernel/src/task/task.rs:621][H1,P2,T2] [check_lazy] heap_end: 0x3078000
[ WARN][pantheon/kernel/src/task/task.rs:622][H1,P2,T2] [check_lazy] stack_start: 0x167000
[ WARN][pantheon/kernel/src/task/task.rs:623][H1,P2,T2] [check_lazy] stack_end: 0x967000
```