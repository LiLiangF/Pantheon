#![no_std]
#![no_main]

extern crate alloc;
use alloc::string::ToString;

use libd::{
    print, println,
    syscall::{execve, exit, fork, system_shutdown, wait, yield_},
};

// #[no_mangle]
// fn main() -> i32 {
//     run_tests();
//     println!("TESTS FINISH");
//     system_shutdown();
// }

// this can pass once
const TESTCASES: [&str; 9] = [
    "./time-test",
    "./libc-bench",
    "./unixbench_testcode.sh",
    "./lmbench_testcode.sh",
    "./run-static.sh",
    "./run-dynamic.sh",
    // pass the test but dlopen error loading shared library
    "./cyclictest_testcode.sh",
    "./lua_testcode.sh",
    // "./netperf_testcode.sh",
    // "./iperf_testcode.sh",
    "./iozone_testcode.sh",
    // "./interrupts-test-1",
    // "./interrupts-test-2",
    // "./busybox_testcode.sh",
    // "./copy-file-range-test-1",
    // "./copy-file-range-test-2",
    // "./copy-file-range-test-3",
    // "./copy-file-range-test-4",
];

pub fn run_tests() {
    let commands = [
        "./unixbench_testcode.sh\0",
        "./time-test\0",
        "./libc-bench\0",
        "./run-static.sh\0",
        "./run-dynamic.sh\0",
        // pass the test but dlopen error loading shared library
        "./cyclictest_testcode.sh\0",
        "./lua_testcode.sh\0",
        // "./netperf_testcode.sh\0",
        // "./iperf_testcode.sh\0",
        "./iozone_testcode.sh\0",
        "./lmbench_testcode.sh\0",
        // "./interrupts-test-1\0",
        // "./interrupts-test-2\0",
        // "./busybox_testcode.sh\0",
        // "./copy-file-range-test-1\0",
        // "./copy-file-range-test-2\0",
        // "./copy-file-range-test-3\0",
        // "./copy-file-range-test-4\0",
    ];
    commands.into_iter().for_each(|app| {
        let args = [app.as_ptr(), core::ptr::null::<u8>()];
        let envp = [core::ptr::null::<u8>()];
        let pid = fork();
        if fork() == 0 {
            execve(app, &args, &envp);
            exit(0);
        } else {
            yield_();
            let mut exit_code: usize = 0;
            let _x = wait(pid as isize, &mut exit_code);
        }
    });
}

#[no_mangle]
fn main() -> i32 {
    if fork() == 0 {
        for testcase in TESTCASES {
            let pid = fork();
            if pid == 0 {
                let testname = testcase.to_string() + "\0";
                if execve(
                    &testname,
                    &[testname.as_ptr(), core::ptr::null::<u8>()],
                    &[core::ptr::null::<u8>()],
                ) != 0
                {
                    println!("Error when executing!");
                    return 0;
                }
            } else {
                let mut exit_code: usize = 0;
                wait(pid, &mut exit_code);
            }
        }
        println!(" TEST FINISH! ");
        system_shutdown();
    } else {
        loop {
            let mut exit_code: usize = 0;
            let _pid = wait(-1, &mut exit_code);
        }
    }
    0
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
