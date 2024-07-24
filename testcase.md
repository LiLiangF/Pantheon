/** 

lmbench_test
#!/bin/bash

echo latency measurements
lmbench_all lat_syscall -P 1 null
lmbench_all lat_syscall -P 1 read
lmbench_all lat_syscall -P 1 write

busybox mkdir -p /var/tmp
busybox touch /var/tmp/lmbench
lmbench_all lat_syscall -P 1 stat /var/tmp/lmbench
lmbench_all lat_syscall -P 1 fstat /var/tmp/lmbench
lmbench_all lat_syscall -P 1 open /var/tmp/lmbench
lmbench_all lat_select -n 100 -P 1 file
lmbench_all lat_sig -P 1 install //output 3.8268
lmbench_all lat_sig -P 1 catch //output 7.1153
lmbench_all lat_sig -P 1 prot lat_sig 
lmbench_all lat_pipe -P 1 // have output
lmbench_all lat_proc -P 1 fork // have output
lmbench_all lat_proc -P 1 exec // have output

busybox cp hello /tmp
lmbench_all lat_proc -P 1 shell // have output
lmbench_all lmdd label="File /var/tmp/XXX write bandwidth:" of=/var/tmp/XXX move=1m fsync=1 print=3 //have output 3869 
lmbench_all lat_pagefault -P 1 /var/tmp/XXX 
lmbench_all lat_mmap -P 1 512k /var/tmp/XXX
0.524288 5129

busybox echo file system latency
lmbench_all lat_fs /var/tmp 

busybox echo Bandwidth measurements
lmbench_all bw_pipe -P 1  // have output
lmbench_all bw_file_rd -P 1 512k io_only /var/tmp/XXX 

lmbench_all bw_file_rd -P 1 512k open2close /var/tmp/XXX 
lmbench_all bw_mmap_rd -P 1 512k mmap_only /var/tmp/XXX  
lmbench_all bw_mmap_rd -P 1 512k open2close /var/tmp/XXX 

busybox echo context switch overhead
lmbench_all lat_ctx -P 1 -s 32 2 4 8 16 24 32 64 96 



#!/bin/bash

#export CC=gcc

./dhry2reg 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench DHRY2 test(lps): "$0}'
./whetstone-double 10 | ./busybox grep -o "COUNT|[[:digit:]]\+.[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+.[[:digit:]]\+" | ./busybox awk '{print "Unixbench WHETSTONE test(MFLOPS): "$0}'
./syscall 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench SYSCALL test(lps): "$0}'
./context1 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox tail -n1 | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench CONTEXT test(lps): "$0}'
./pipe 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench PIPE test(lps): "$0}'
./spawn 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench SPAWN test(lps): "$0}'
UB_BINDIR=./ ./execl 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench EXECL test(lps): "$0}'

#./fstime 
./fstime -w -t 20 -b 256 -m 500 | ./busybox grep -o "WRITE COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_WRITE_SMALL test(KBps): "$0}'
./fstime -r -t 20 -b 256 -m 500 | ./busybox grep -o "READ COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_READ_SMALL test(KBps): "$0}'
./fstime -c -t 20 -b 256 -m 500 | ./busybox grep -o "COPY COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_COPY_SMALL test(KBps): "$0}'

./fstime -w -t 20 -b 1024 -m 2000 | ./busybox grep -o "WRITE COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_WRITE_MIDDLE test(KBps): "$0}'
./fstime -r -t 20 -b 1024 -m 2000 | ./busybox grep -o "READ COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_READ_MIDDLE test(KBps): "$0}'
./fstime -c -t 20 -b 1024 -m 2000 | ./busybox grep -o "COPY COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_COPY_MIDDLE test(KBps): "$0}'

./fstime -w -t 20 -b 4096 -m 8000 | ./busybox grep -o "WRITE COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_WRITE_BIG test(KBps): "$0}'
./fstime -r -t 20 -b 4096 -m 8000 | ./busybox grep -o "READ COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_READ_BIG test(KBps): "$0}'
./fstime -c -t 20 -b 4096 -m 8000 | ./busybox grep -o "COPY COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FS_COPY_BIG test(KBps): "$0}'


./looper 20 ./multi.sh 1 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench SHELL1 test(lpm): "$0}' //syscall 133
./looper 20 ./multi.sh 8 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench SHELL8 test(lpm): "$0}'
./looper 20 ./multi.sh 16 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench SHELL16 test(lpm): "$0}' // out of mm
#./looper 30 dc < ../testdir/dc.dat 2>&1

./arithoh 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench ARITHOH test(lps): "$0}'
./short 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench SHORT test(lps): "$0}'
./int 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench INT test(lps): "$0}'
./long 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench LONG test(lps): "$0}'
./float 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench FLOAT test(lps): "$0}'
./double 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench DOUBLE test(lps): "$0}'
./hanoi 10 | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench HANOI test(lps): "$0}'
./syscall 10 exec | ./busybox grep -o "COUNT|[[:digit:]]\+|" | ./busybox grep -o "[[:digit:]]\+" | ./busybox awk '{print "Unixbench EXEC test(lps): "$0}'



[ INFO][pantheon/kernel/src/fs/ext4/file.rs:317][-,-,-][736.178ms] CREATE FILE IN DIR ,THE file name is runtests 
[ INFO][pantheon/kernel/src/fs/ext4/file.rs:343][-,-,-][741.162ms] file_name : "/runtests",file_existed:true
[ INFO][pantheon/kernel/src/kmm/memory_set.rs:426][-,-,-][779.446ms] [from_elf] map ustack: 0x48000, 0x848000
[ INFO][pantheon/kernel/src/kmm/memory_set.rs:442][-,-,-][780.169ms] [from_elf] map heap: 0x849000, 0x7d79000
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:1,T:1][783.963ms] user_trap_handler: lazy mapping, task: 1
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:1,T:1][785.213ms] syscall_id:220
[TRACE][pantheon/kernel/src/syscall/impls/process.rs:49][H:0,P:1,T:1][785.984ms] [sys_do_fork] flags:0 stack:0 ptid 0 tls 0 ctid 0
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:60][H:0,P:1,T:1][786.916ms] [sys_do_fork] flags:CloneFlags(0x0) stack:0 ptid 0 tls 0 ctid 0
[ INFO][pantheon/kernel/src/task/task.rs:713][H:0,P:1,T:1][795.899ms] [fork]: process fork pid 2, parent process pid 1
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:2,T:2][797.544ms] syscall_id:220
[TRACE][pantheon/kernel/src/syscall/impls/process.rs:49][H:0,P:2,T:2][798.121ms] [sys_do_fork] flags:0 stack:0 ptid 0 tls 0 ctid 0
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:60][H:0,P:2,T:2][798.771ms] [sys_do_fork] flags:CloneFlags(0x0) stack:0 ptid 0 tls 0 ctid 0
[ INFO][pantheon/kernel/src/task/task.rs:713][H:0,P:2,T:2][806.45ms] [fork]: process fork pid 3, parent process pid 2
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:2,T:2][807.419ms] user_trap_handler: lazy mapping, task: 2
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][808.7ms] user_trap_handler: lazy mapping, task: 3
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][809.559ms] user_trap_handler: lazy mapping, task: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][810.413ms] syscall_id:221
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:121][H:0,P:3,T:3][811.022ms] [sys_exec] enter, path ptr 0x46040 ,argv ptr 0x847f18, envp ptr 0x13038
[ INFO][pantheon/kernel/src/kmm/memory_set.rs:426][H:0,P:3,T:3][1.323221s] [from_elf] map ustack: 0x167000, 0x967000
[ INFO][pantheon/kernel/src/kmm/memory_set.rs:442][H:0,P:3,T:3][1.323968s] [from_elf] map heap: 0x968000, 0x7e98000
[ INFO][pantheon/kernel/src/task/task.rs:655][H:0,P:3,T:3][1.326937s] push slice
[ INFO][pantheon/kernel/src/task/task.rs:679][H:0,P:3,T:3][1.327656s] entry 0x10148, sp 0x966e68
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:1,T:1][1.328542s] user_trap_handler: lazy mapping, task: 1
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:1,T:1][1.329166s] syscall_id:260
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:191][H:0,P:1,T:1][1.329655s] [sys_wait4]: enter, pid -1, options 0x0
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:251][H:0,P:1,T:1][1.330352s] suspend_now
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:2,T:2][1.330808s] syscall_id:260
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:191][H:0,P:2,T:2][1.33136s] [sys_wait4]: enter, pid 3, options 0x0
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:251][H:0,P:2,T:2][1.332084s] suspend_now
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.332826s] syscall_id:96
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:352][H:0,P:3,T:3][1.33335s] [sys_set_tid_address] tid_ptr: 0x163c14
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.334195s] syscall_id:174
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:422][H:0,P:3,T:3][1.334698s] [sys_getuid]: 0
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.33564s] syscall_id:214
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.336057s] syscall_id:214
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][1.336509s] user_trap_handler: lazy mapping, task: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.337632s] syscall_id:172
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.338344s] syscall_id:135
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:105][H:0,P:3,T:3][1.338849s] [sys_sigprocmask] how 1 set 0x300000000, old_set 0x0, sigsetsize 8
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.340003s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:3,T:3][1.340633s] [sys_sigaction]: signum 17, new act ptr 0x966810, old act ptr 0x0, act size 32
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.341789s] syscall_id:173
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.342607s] syscall_id:214
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][1.34342s] user_trap_handler: lazy mapping, task: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.344608s] syscall_id:160
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.345639s] syscall_id:17
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.347383s] syscall_id:56
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:251][H:0,P:3,T:3][1.347978s] [sys_openat] dirfd -100, flags 557056, filename ./busybox_testcode.sh
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.349782s] syscall_id:25
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:695][H:0,P:3,T:3][1.350763s] [sys_fcntl] fd: 3, cmd: FcntlFlags(F_SETFD), arg: 1
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:728][H:0,P:3,T:3][1.352594s] [sys_fcntl] F_SETFD
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:737][H:0,P:3,T:3][1.353425s] [sys_fcntl]: set file flags to OpenFlags(O_LARGEFILE | O_CLOEXEC)
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:738][H:0,P:3,T:3][1.354502s] [sys_fcntl]: set file flags to OpenFlags(O_LARGEFILE | O_CLOEXEC)
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.355499s] syscall_id:25
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:695][H:0,P:3,T:3][1.356107s] [sys_fcntl] fd: 3, cmd: FcntlFlags(F_SETFD | F_SETFL | F_DUPFD_CLOEXEC), arg: 10
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:776][H:0,P:3,T:3][1.357193s] [sys_fcntl] F_DUPFD_CLOEXEC
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:799][H:0,P:3,T:3][1.358125s] [sys_fcntl]: dup file fd from 3 to 10, and add CLOEXEC
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:803][H:0,P:3,T:3][1.359052s] [sys_fcntl]: dup file fd from 3 to 10, and add CLOEXEC
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.359915s] syscall_id:25
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:695][H:0,P:3,T:3][1.36043s] [sys_fcntl] fd: 10, cmd: FcntlFlags(F_SETFD), arg: 1
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:728][H:0,P:3,T:3][1.3613s] [sys_fcntl] F_SETFD
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:737][H:0,P:3,T:3][1.361886s] [sys_fcntl]: set file flags to OpenFlags(O_LARGEFILE | O_CLOEXEC)
[TRACE][pantheon/kernel/src/syscall/impls/fs.rs:738][H:0,P:3,T:3][1.362883s] [sys_fcntl]: set file flags to OpenFlags(O_LARGEFILE | O_CLOEXEC)
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.364034s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:3,T:3][1.364578s] [sys_close] close fd: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.365364s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:3,T:3][1.365874s] [sys_sigaction]: signum 2, new act ptr 0x0, old act ptr 0x966a40, act size 32
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:56][H:0,P:3,T:3][1.367307s] [sys_sigaction]: sig 2, get old sig handler 0x0, sa_mask 0x0, sa_flags: 0x0
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.368596s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:3,T:3][1.369124s] [sys_sigaction]: signum 2, new act ptr 0x966a20, old act ptr 0x0, act size 32
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.370102s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:3,T:3][1.370619s] [sys_sigaction]: signum 3, new act ptr 0x0, old act ptr 0x966a40, act size 32
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:56][H:0,P:3,T:3][1.371528s] [sys_sigaction]: sig 3, get old sig handler 0x0, sa_mask 0x0, sa_flags: 0x0
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.372473s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:3,T:3][1.373091s] [sys_sigaction]: signum 3, new act ptr 0x966a20, old act ptr 0x0, act size 32
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.374169s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:3,T:3][1.374678s] [sys_sigaction]: signum 15, new act ptr 0x0, old act ptr 0x966a40, act size 32
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:56][H:0,P:3,T:3][1.375683s] [sys_sigaction]: sig 15, get old sig handler 0x0, sa_mask 0x0, sa_flags: 0x0
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.376928s] syscall_id:63
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:440][H:0,P:3,T:3][1.377576s] file_name busybox_testcode.sh
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:472][H:0,P:3,T:3][1.379427s] [sys_read]: return readsize: 533
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.3821s] syscall_id:59
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:133][H:0,P:3,T:3][1.383282s] [sys_pipe]: read fd 3, write fd 4
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.38429s] syscall_id:135
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:105][H:0,P:3,T:3][1.384809s] [sys_sigprocmask] how 0 set 0xffffffffffffffff, old_set 0x966930, sigsetsize 8
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.385799s] syscall_id:220
[TRACE][pantheon/kernel/src/syscall/impls/process.rs:49][H:0,P:3,T:3][1.386305s] [sys_do_fork] flags:11 stack:0 ptid 9857328 tls 8 ctid 25
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:60][H:0,P:3,T:3][1.387034s] [sys_do_fork] flags:CloneFlags(0x0) stack:0 ptid 966930 tls 8 ctid 19
[ INFO][pantheon/kernel/src/task/task.rs:713][H:0,P:3,T:3][1.395722s] [fork]: process fork pid 4, parent process pid 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.396803s] syscall_id:178
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:4,T:4][1.397679s] user_trap_handler: lazy mapping, task: 4
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:4,T:4][1.398433s] user_trap_handler: lazy mapping, task: 4
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:4,T:4][1.399248s] user_trap_handler: lazy mapping, task: 4
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.40003s] syscall_id:135
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:105][H:0,P:4,T:4][1.400568s] [sys_sigprocmask] how 2 set 0x0, old_set 0x0, sigsetsize 8
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:4,T:4][1.401638s] user_trap_handler: lazy mapping, task: 4
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:4,T:4][1.402549s] user_trap_handler: lazy mapping, task: 4
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.403588s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:4,T:4][1.404158s] [sys_close] close fd: 10
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.404809s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:4,T:4][1.40536s] [sys_sigaction]: signum 3, new act ptr 0x966820, old act ptr 0x0, act size 32
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:4,T:4][1.406573s] user_trap_handler: lazy mapping, task: 4
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.407501s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:4,T:4][1.408395s] [sys_close] close fd: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.409774s] syscall_id:135
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:105][H:0,P:3,T:3][1.410856s] [sys_sigprocmask] how 2 set 0x0, old_set 0x0, sigsetsize 8
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][1.412169s] user_trap_handler: lazy mapping, task: 3
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][1.413192s] user_trap_handler: lazy mapping, task: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.414028s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:3,T:3][1.414595s] [sys_close] close fd: 4
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.41517s] syscall_id:135
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:105][H:0,P:3,T:3][1.415694s] [sys_sigprocmask] how 0 set 0xffffffffffffffff, old_set 0x966930, sigsetsize 8
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.416465s] syscall_id:220
[TRACE][pantheon/kernel/src/syscall/impls/process.rs:49][H:0,P:3,T:3][1.41689s] [sys_do_fork] flags:11 stack:0 ptid 9857328 tls 8 ctid 0
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:60][H:0,P:3,T:3][1.417524s] [sys_do_fork] flags:CloneFlags(0x0) stack:0 ptid 966930 tls 8 ctid 0
[ INFO][pantheon/kernel/src/task/task.rs:713][H:0,P:3,T:3][1.426763s] [fork]: process fork pid 5, parent process pid 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:5,T:5][1.427929s] syscall_id:178
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:5,T:5][1.428559s] user_trap_handler: lazy mapping, task: 5
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:5,T:5][1.429087s] user_trap_handler: lazy mapping, task: 5
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:5,T:5][1.429675s] user_trap_handler: lazy mapping, task: 5
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:5,T:5][1.430116s] syscall_id:135
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:105][H:0,P:5,T:5][1.430541s] [sys_sigprocmask] how 2 set 0x0, old_set 0x0, sigsetsize 8
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:5,T:5][1.431441s] user_trap_handler: lazy mapping, task: 5
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:5,T:5][1.432141s] user_trap_handler: lazy mapping, task: 5
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:5,T:5][1.432836s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:5,T:5][1.433205s] [sys_close] close fd: 10
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:5,T:5][1.433771s] syscall_id:134
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:24][H:0,P:5,T:5][1.434206s] [sys_sigaction]: signum 3, new act ptr 0x966820, old act ptr 0x0, act size 32
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:5,T:5][1.435012s] user_trap_handler: lazy mapping, task: 5
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:5,T:5][1.435473s] syscall_id:24
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:5,T:5][1.436079s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:5,T:5][1.436489s] [sys_close] close fd: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:5,T:5][1.43797s] syscall_id:73
[ INFO][pantheon/kernel/src/syscall/impls/io.rs:65][H:0,P:5,T:5][1.438563s] [sys_ppoll]: fds_ptr 0x966488, nfds 1, timeout_ptr 0x0, sigmask_ptr 0x0
[ INFO][pantheon/kernel/src/io/mod.rs:62][H:0,P:5,T:5][1.439911s] [IOMultiplexFuture::poll] enter
[ INFO][pantheon/kernel/src/io/mod.rs:124][H:0,P:5,T:5][1.440681s] [IOMultiplexFuture]: no event happens
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.441503s] syscall_id:135
[ INFO][pantheon/kernel/src/syscall/impls/signal.rs:105][H:0,P:3,T:3][1.442157s] [sys_sigprocmask] how 2 set 0x0, old_set 0x0, sigsetsize 8
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][1.442927s] user_trap_handler: lazy mapping, task: 3
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][1.443623s] user_trap_handler: lazy mapping, task: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.444254s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:3,T:3][1.444765s] [sys_close] close fd: 3
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:3,T:3][1.445372s] user_trap_handler: lazy mapping, task: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.446081s] syscall_id:260
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:191][H:0,P:3,T:3][1.446749s] [sys_wait4]: enter, pid -1, options 0x0
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:251][H:0,P:3,T:3][1.447593s] suspend_now
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.448161s] syscall_id:24
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.448584s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:4,T:4][1.448969s] [sys_close] close fd: 4
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.449704s] syscall_id:221
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:121][H:0,P:4,T:4][1.450218s] [sys_exec] enter, path ptr 0x9694f8 ,argv ptr 0x969560, envp ptr 0x9696a8
[ INFO][pantheon/kernel/src/kmm/memory_set.rs:426][H:0,P:4,T:4][1.467986s] [from_elf] map ustack: 0x167000, 0x967000
[ INFO][pantheon/kernel/src/kmm/memory_set.rs:442][H:0,P:4,T:4][1.468758s] [from_elf] map heap: 0x968000, 0x7e98000
[ INFO][pantheon/kernel/src/task/task.rs:655][H:0,P:4,T:4][1.470173s] push slice
[ INFO][pantheon/kernel/src/task/task.rs:679][H:0,P:4,T:4][1.470742s] entry 0x10148, sp 0x966e20
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.471881s] syscall_id:96
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:352][H:0,P:4,T:4][1.472454s] [sys_set_tid_address] tid_ptr: 0x163c14
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.473488s] syscall_id:174
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:422][H:0,P:4,T:4][1.474005s] [sys_getuid]: 0
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.475593s] syscall_id:56
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:251][H:0,P:4,T:4][1.47618s] [sys_openat] dirfd -100, flags 32768, filename ./busybox_cmd.txt
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.477537s] syscall_id:71
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:868][H:0,P:4,T:4][1.478253s] [sys_sendfile]: out fd 1 in fd 3 offset 0x0 count 0x1000000
[ INFO][pantheon/kernel/src/fs/pipe.rs:296][H:0,P:4,T:4][1.507907s] [Pipe::write] start to pipe write 840 bytes
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:898][H:0,P:4,T:4][1.508924s] [sys_sendfile]: return 348 
[ INFO][pantheon/kernel/src/trap/handler.rs:143][H:0,P:4,T:4][1.509724s] user_trap_handler: lazy mapping, task: 4
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.510344s] syscall_id:71
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:868][H:0,P:4,T:4][1.510867s] [sys_sendfile]: out fd 1 in fd 3 offset 0x0 count 0x1000000
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:898][H:0,P:4,T:4][1.541333s] [sys_sendfile]: return 0 
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.542181s] syscall_id:57
[ INFO][pantheon/kernel/src/syscall/impls/fs.rs:307][H:0,P:4,T:4][1.542666s] [sys_close] close fd: 3
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:4,T:4][1.543412s] syscall_id:94
[ INFO][pantheon/kernel/src/task/exit.rs:39][H:0,P:4,T:4][1.543978s] [terminate_all_tasks] 11111
[TRACE][pantheon/kernel/src/task/exit.rs:42][H:0,P:4,T:4][1.544583s] terminate_all_tasks task id 4
[TRACE][pantheon/kernel/src/syscall/impls/process.rs:475][H:0,P:4,T:4][1.545292s] [sys_exit_group] taskid : 4
[ INFO][pantheon/kernel/src/task/schedule.rs:39][H:0,P:4,T:4][1.546002s] task 4 terminated
[ INFO][pantheon/kernel/src/task/exit.rs:75][H:0,P:4,T:4][1.546526s] [handle_exit]: process/thread do exit
[ INFO][pantheon/kernel/src/task/exit.rs:91][H:0,P:4,T:4][1.547227s] [handle exit] clear child tid 0x163c14
[ INFO][pantheon/kernel/src/task/task.rs:348][H:0,P:4,T:4][1.548284s] proc 3 recv signal:17
[ INFO][pantheon/kernel/src/task/task.rs:367][H:0,P:4,T:4][1.548852s] thread 3 recv signal:17
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:279][H:0,P:3,T:3][1.549871s] [sys_waitpid]: write pid to exit_status_ptr 0x9668ec before
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:286][H:0,P:3,T:3][1.550734s] [sys_waitpid]: write pid to exit_code_ptr after, exit code 0x0
[ INFO][pantheon/kernel/src/task/task.rs:428][H:0,P:3,T:3][1.55173s] Task 4 died! Process id 4
[ INFO][pantheon/kernel/src/fs/pipe.rs:57][H:0,P:3,T:3][1.553535s] [Pipe::drop] start drop..., writable true
[TRACE][pantheon/kernel/src/trap/handler.rs:115][H:0,P:3,T:3][1.55505s] syscall_id:260
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:191][H:0,P:3,T:3][1.555495s] [sys_wait4]: enter, pid -1, options 0x0
[ INFO][pantheon/kernel/src/syscall/impls/process.rs:251][H:0,P:3,T:3][1.55613s] suspend_now
