#![no_std]
#![no_main]

extern crate alloc;
use alloc::string::ToString;

use libd::{
    print, println,
    syscall::{execve, exit, fork, system_shutdown, wait, yield_},
};

#[no_mangle]
fn main() -> i32 {
    run_tests();
    println!("TESTS FINISH");
    system_shutdown();
}

pub fn run_tests() {
    let commands = [
        // time test
        // "./time-test\0",
        // lseek
        // "./copy-file-range-test-3\0",
        // "./copy-file-range-test-4\0",
        // "./iozone_testcode.sh\0",
        "./unixbench_testcode.sh\0",
        // some test not pass thread recycle
        // "./libc-bench\0",
        // "./lmbench_testcode.sh\0",
        // pass the test but dlopen error loading shared library
        // "./run-dynamic.sh\0",
        // pass the test but no info
        // "./cyclictest_testcode.sh\0",
        // not do
        // "./netperf_testcode.sh\0",
        // not do
        // "./iperf_testcode.sh\0",
        // "./lua_testcode.sh\0",
        // pass the test
        // "./interrupts-test-1\0",
        // "./interrupts-test-2\0",

        // pass the test

        // pass the test
        // "./run-static.sh\0",
        // pass the test
        // dirent error
        // "./busybox_testcode.sh\0",
        // pass the test
        // "./copy-file-range-test-1\0",
        // pass the test
        // "./copy-file-range-test-2\0",
    ];
    commands.into_iter().for_each(|app| {
        let args = [app.as_ptr(), core::ptr::null::<u8>()];
        let envp = [core::ptr::null::<u8>()];
        let pid = fork();
        if pid == 0 {
            execve(app, &args, &envp);
            exit(0);
        } else {
            yield_();
            let mut exit_code: usize = 0;
            let _x = wait(pid as isize, &mut exit_code);
        }
    });
}

const BASH_ENV: &[*const u8] = &[
    "SHELL=/bash\0".as_ptr(),
    "PWD=/\0".as_ptr(),
    "LOGNAME=root\0".as_ptr(),
    "MOTD_SHOWN=pam\0".as_ptr(),
    "HOME=/root\0".as_ptr(),
    "LANG=C.UTF-8\0".as_ptr(),
    "TERM=vt220\0".as_ptr(),
    "USER=root\0".as_ptr(),
    "SHLVL=0\0".as_ptr(),
    "OLDPWD=/root\0".as_ptr(),
    "PS1=\x1b[1m\x1b[32mPantheon\x1b[0m:\x1b[1m\x1b[34m\\w\x1b[0m\\$ \0".as_ptr(),
    "_=/bin/bash\0".as_ptr(),
    "PATH=/:/bin\0".as_ptr(),
    "LD_LIBRARY_PATH=/\0".as_ptr(),
    core::ptr::null(),
];
// lmbench_test
// #!/bin/bash
// echo latency measurements
// lmbench_all lat_syscall -P 1 null
// lmbench_all lat_syscall -P 1 read
// lmbench_all lat_syscall -P 1 write
// busybox mkdir -p /var/tmp
// busybox touch /var/tmp/lmbench
// lmbench_all lat_syscall -P 1 stat /var/tmp/lmbench
// lmbench_all lat_syscall -P 1 fstat /var/tmp/lmbench
// lmbench_all lat_syscall -P 1 open /var/tmp/lmbench
// lmbench_all lat_select -n 100 -P 1 file
// lmbench_all lat_sig -P 1 install //output 3.8268
// lmbench_all lat_sig -P 1 catch //output 7.1153
// lmbench_all lat_sig -P 1 prot lat_sig //no output
// lmbench_all lat_pipe -P 1 // no ouput
// lmbench_all lat_proc -P 1 fork // have output
// lmbench_all lat_proc -P 1 exec // have output
// busybox cp hello /tmp
// lmbench_all lat_proc -P 1 shell // have output
// lmbench_all lmdd label="File /var/tmp/XXX write bandwidth:" of=/var/tmp/XXX
// move=1m fsync=1 print=3 //have output 3869
// lmbench_all lat_pagefault -P 1 /var/tmp/XXX have output
// lmbench_all lat_mmap -P 1 512k /var/tmp/XXX 0.524288 5129

// busybox echo file system latency
// lmbench_all lat_fs /var/tmp //error
// busybox echo Bandwidth measurements
// lmbench_all bw_pipe -P 1  // have output
// lmbench_all bw_file_rd -P 1 512k io_only /var/tmp/XXX \
// ofd = open(state->filename, O_RDONLY): No such file or directory
// lmbench_all bw_file_rd -P 1 512k open2close /var/tmp/XXX // have output
// lmbench_all bw_mmap_rd -P 1 512k mmap_only /var/tmp/XXX  //x: No such file
// lmbench_all bw_mmap_rd -P 1 512k open2close /var/tmp/XXX //x: No such file
// busybox echo context switch overhead
// lmbench_all lat_ctx -P 1 -s 32 2 4 8 16 24 32 64 96 have output
