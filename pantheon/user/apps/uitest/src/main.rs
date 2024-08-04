#![no_std]
#![no_main]

extern crate alloc;
use alloc::{string::ToString, vec::Vec};

use lazy_static::lazy_static;
use libd::{
    debug, error, info, print, println,
    syscall::{execve, fork, system_shutdown, wait, yield_},
};

lazy_static! {
    // note: In Rust, string will not be added '\0' automatically, so we should add it manually.
    static ref TESTS: Vec<&'static str> = alloc::vec![
        // "test_hello\0",
        "window_manager\0",
        // "test_socket_server\0",
        // "test_my_syscall\0",
        ];
}

const TESTCASES: [&str; 1] = ["window_manager"];
// #[no_mangle]
// pub fn main() -> i32 {
//     let mut pass = 1;
//     for test in TESTS.iter() {
//         let pid = fork();
//         if pid == 0 {
//             return execve(test, &[core::ptr::null::<u8>()],
// &[core::ptr::null::<u8>()]) as i32;         } else {
//             let mut exit_code: usize = Default::default();
//             let wait_pid = wait(pid as isize, &mut exit_code);
//             assert_eq!(pid, wait_pid);
//             if exit_code == 0 {
//                 info!("[TEST] {} pass!", test);
//             } else {
//                 error!("[TEST] {} error!", test);
//                 pass = 0;
//             }
//         }
//     }
//     if pass == 1 {
//         debug!("[TEST] All test pass!");
//     }
//     0
// }
#[no_mangle]
fn main() -> i32 {
    if fork() == 0 {
        for testcase in TESTCASES {
            let pid = fork();
            if pid == 0 {
                let testname = testcase.to_string() + "\0";
                if execve(
                    &testname,
                    &[core::ptr::null::<u8>()],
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
