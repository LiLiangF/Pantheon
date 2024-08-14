#![no_std]
#![no_main]

extern crate alloc;
use alloc::{borrow::ToOwned, string::ToString};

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
const TESTCASES: [&str; 8] = [
    // "./busybox_testcode.sh",
    // "./run-static.sh",
    // "./run-dynamic.sh",
    "./time-test",
    "./libc-bench",
    // "./netperf_testcode.sh",
    // "./iperf_testcode.sh",
    "./iozone_testcode.sh",
    "./lua_testcode.sh",
    "./libctest_testcode.sh",
    "./lmbench_testcode.sh",
    "./unixbench_testcode.sh",
    // "./test-ltp.sh ltp/testcases/bin/abs01",
    // "./test-ltp.sh ltp/testcases/bin/read01",
    // "./test-ltp.sh ltp/testcases/bin/read02",
    // "./test-ltp.sh ltp/testcases/bin/mmap01",
    // "./test-ltp.sh ltp/testcases/bin/mmap02",
    // "./test-ltp.sh ltp/testcases/bin/mount01",
    // "./test-ltp.sh ltp/testcases/bin/mount02",
    // "./test-ltp.sh ltp/testcases/bin/nanosleep01",
    // "./test-ltp.sh ltp/testcases/bin/nanosleep02",
    // "./test-ltp.sh ltp/testcases/bin/munmap01",
    // "./test-ltp.sh ltp/testcases/bin/munmap02",
    // "./test-ltp.sh ltp/testcases/bin/open01",
    // "./test-ltp.sh ltp/testcases/bin/open02",
    // "./test-ltp.sh ltp/testcases/bin/openat01",
    // "./test-ltp.sh ltp/testcases/bin/openat02",
    // "./test-ltp.sh ltp/testcases/bin/pipe01",
    // "./test-ltp.sh ltp/testcases/bin/pipe02",
    // "./test-ltp.sh ltp/testcases/bin/readlinkat01",
    // "./test-ltp.sh ltp/testcases/bin/readlinkat02",
    // "./test-ltp.sh ltp/testcases/bin/rename01",
    // "./test-ltp.sh ltp/testcases/bin/rt_sigaction01",
    // "./test-ltp.sh ltp/testcases/bin/rt_sigaction02",
    // "./test-ltp.sh ltp/testcases/bin/sched_setparam01",
    // "./test-ltp.sh ltp/testcases/bin/sched_setparam02",
    // "./test-ltp.sh ltp/testcases/bin/sched_getscheduler01",
    // "./test-ltp.sh ltp/testcases/bin/sched_getscheduler02",
    // "./test-ltp.sh ltp/testcases/bin/setitimer01",
    // "./test-ltp.sh ltp/testcases/bin/setitimer02",
    // "./test-ltp.sh ltp/testcases/bin/shmat01",
    // "./test-ltp.sh ltp/testcases/bin/shmat02",
    // "./test-ltp.sh ltp/testcases/bin/shmctl01",
    // "./test-ltp.sh ltp/testcases/bin/shmctl02",
    // "./test-ltp.sh ltp/testcases/bin/shmdt01",
    // "./test-ltp.sh ltp/testcases/bin/shmdt02",
    // "./test-ltp.sh ltp/testcases/bin/waitpid01",
    // "./test-ltp.sh ltp/testcases/bin/write01",
    // "./test-ltp.sh ltp/testcases/bin/write02",
    // "./test-ltp.sh ltp/testcases/bin/writev01",
    // "./test-ltp.sh ltp/testcases/bin/writev02",
    // "./test-ltp.sh ltp/testcases/bin/setrlimit01",
    // "./test-ltp.sh ltp/testcases/bin/setrlimit02",
    // "./test-ltp.sh ltp/testcases/bin/setpgid01",
    // "./test-ltp.sh ltp/testcases/bin/setpgid02",
    // //
    // "./test-ltp.sh ltp/testcases/bin/abort01",
    // "./test-ltp.sh ltp/testcases/bin/accept01",
    // "./test-ltp.sh ltp/testcases/bin/accept02",
    // "./test-ltp.sh ltp/testcases/bin/bind01",
    // "./test-ltp.sh ltp/testcases/bin/bind02",
    // "./test-ltp.sh ltp/testcases/bin/clone01",
    // "./test-ltp.sh ltp/testcases/bin/clone02",
    // "./test-ltp.sh ltp/testcases/bin/dup01",
    // "./test-ltp.sh ltp/testcases/bin/dup02",
    // "./test-ltp.sh ltp/testcases/bin/exit01",
    // "./test-ltp.sh ltp/testcases/bin/exit02",
    // "./test-ltp.sh ltp/testcases/bin/fchdir01",
    // "./test-ltp.sh ltp/testcases/bin/fchdir02",
    // "./test-ltp.sh ltp/testcases/bin/fchmod01",
    // "./test-ltp.sh ltp/testcases/bin/fchmod02",
    // "./test-ltp.sh ltp/testcases/bin/fcntl01",
    // "./test-ltp.sh ltp/testcases/bin/fcntl02",
    // "./test-ltp.sh ltp/testcases/bin/fork01",
    // "./test-ltp.sh ltp/testcases/bin/fsopen01",
    // "./test-ltp.sh ltp/testcases/bin/fsopen02",
    // "./test-ltp.sh ltp/testcases/bin/fsmount01",
    // "./test-ltp.sh ltp/testcases/bin/fsmount02",
    // "./test-ltp.sh ltp/testcases/bin/getcwd01",
    // "./test-ltp.sh ltp/testcases/bin/getcwd02",
    // "./test-ltp.sh ltp/testcases/bin/getgid01",
    // "./test-ltp.sh ltp/testcases/bin/getitimer01",
    // "./test-ltp.sh ltp/testcases/bin/getitimer02",
    // "./test-ltp.sh ltp/testcases/bin/getpeername01",
    // "./test-ltp.sh ltp/testcases/bin/getpgid01",
    // "./test-ltp.sh ltp/testcases/bin/getpid01",
    // "./test-ltp.sh ltp/testcases/bin/getpid02",
    // "./test-ltp.sh ltp/testcases/bin/getsockname01",
    // "./test-ltp.sh ltp/testcases/bin/getsockopt01",
    // "./test-ltp.sh ltp/testcases/bin/getsockopt02",
    // "./test-ltp.sh ltp/testcases/bin/ioctl01",
    // "./test-ltp.sh ltp/testcases/bin/ioctl02",
    // "./test-ltp.sh ltp/testcases/bin/kill02",
    // "./test-ltp.sh ltp/testcases/bin/kill03",
    // "./test-ltp.sh ltp/testcases/bin/lseek01",
    // "./test-ltp.sh ltp/testcases/bin/lseek02",
    // "./test-ltp.sh ltp/testcases/bin/mbind01",
    // "./test-ltp.sh ltp/testcases/bin/mbind02",
    // "./test-ltp.sh ltp/testcases/bin/mkdir02",
    // "./test-ltp.sh ltp/testcases/bin/mkdir03",
    // "./test-ltp.sh ltp/testcases/bin/mkdirat01",
    // "./test-ltp.sh ltp/testcases/bin/mkdirat02",
    // "./test-ltp.sh ltp/testcases/bin/mknod01",
    // "./test-ltp.sh ltp/testcases/bin/alarm02",
    // "./test-ltp.sh ltp/testcases/bin/alarm03",
    // //
    // "./test-ltp.sh ltp/testcases/bin/atof01",
    // "./test-ltp.sh ltp/testcases/bin/float_bessel",
    // "./test-ltp.sh ltp/testcases/bin/float_exp_log",
    // "./test-ltp.sh ltp/testcases/bin/float_iperb",
    // "./test-ltp.sh ltp/testcases/bin/float_power",
    // "./test-ltp.sh ltp/testcases/bin/float_trigo",
    // "./test-ltp.sh ltp/testcases/bin/fptest01",
    // "./test-ltp.sh ltp/testcases/bin/fptest02",
    // "./test-ltp.sh ltp/testcases/bin/nextafter01",
    "./cyclictest_testcode.sh",
    // "./interrupts-test-1",
    // "./interrupts-test-2",
    // "./copy-file-range-test-1",
    // "./copy-file-range-test-2",
    // "./copy-file-range-test-3",
    // "./copy-file-range-test-4",
];

pub fn run_tests() {
    let commands = [
        "./time-test\0",
        "./libc-bench\0",
        "./run-static.sh\0",
        "./run-dynamic.sh\0",
        "./unixbench_testcode.sh\0",
        "./lmbench_testcode.sh\0",
        "./lua_testcode.sh\0",
        "./netperf_testcode.sh\0",
        "./iperf_testcode.sh\0",
        "./iozone_testcode.sh\0",
        "./cyclictest_testcode.sh\0",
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
                if testcase.contains("./test-ltp.sh") {
                    let testname = "./test-ltp.sh".to_string() + "\0";
                    let prefix_to_remove = "./test-ltp.sh ";
                    let arg = testcase.strip_prefix(prefix_to_remove).unwrap().to_string() + "\0";
                    if execve(
                        &testname,
                        &[testname.as_ptr(), arg.as_ptr(), core::ptr::null::<u8>()],
                        &[core::ptr::null::<u8>()],
                    ) != 0
                    {
                        println!("Error when executing!");
                        return 0;
                    }
                } else {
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
