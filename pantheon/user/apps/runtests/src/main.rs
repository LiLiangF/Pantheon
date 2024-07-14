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
        // "./lmbench_testcode.sh\0",
        // "./iozone_testcode.sh\0",
        // "./unixbench_testcode.sh\0",
        // some test not pass
        // "./libc-bench\0",
        // pass the test but dlopen error loading shared library
        // ucontext
        // "./run-dynamic.sh\0",
        // pass the test but no info
        // "./cyclictest_testcode.sh\0",
        // not do
        // "./netperf_testcode.sh\0",
        // not do
        // "./iperf_testcode.sh\0",

        // pass the test
        // "./interrupts-test-1\0",
        // "./interrupts-test-2\0",
        // pass the test
        // "./lua_testcode.sh\0",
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
