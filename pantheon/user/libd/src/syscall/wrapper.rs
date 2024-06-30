//! 提供给用户的系统调用封装

use super::{
    syscall::*,
    utils::{FileMode, OpenFlags},
};

pub fn fork() -> isize {
    sys_fork()
}

pub fn execve(path: &str, args: &[*const u8], envp: &[*const u8]) -> isize {
    sys_execve(
        path.as_ptr(),
        args.as_ptr() as *const usize,
        envp.as_ptr() as *const usize,
    )
}

pub fn write(fd: usize, buf: &[u8]) -> isize {
    sys_write(fd, buf.as_ptr(), buf.len())
}

pub fn read(fd: usize, buf: &mut [u8]) -> isize {
    sys_read(fd, buf.as_mut_ptr(), buf.len())
}

pub fn exit(exit_code: isize) -> ! {
    sys_exit(exit_code);
    loop {}
}

pub fn clone(f: fn(*const u8) -> isize, stack: *const u8, flags: i32, arg: *const u8) -> isize {
    sys_clone(f, stack, flags, arg)
}

pub fn yield_() -> isize {
    sys_sched_yield()
}

pub fn wait(pid: isize, exit_code: &mut usize) -> isize {
    sys_waitpid(pid, exit_code as *mut _)
}

pub fn chdir(path: &str) -> isize {
    sys_chdir(path.as_ptr())
}

pub fn getcwd(path: &mut [u8]) -> isize {
    sys_getcwd(path.as_mut_ptr(), path.len())
}

pub const AT_FDCWD: isize = -100isize;
pub fn open(name: &str, flag: OpenFlags) -> isize {
    sys_openat(
        AT_FDCWD,
        name.as_ptr(),
        flag.bits() as usize,
        FileMode::FMODE_RDWR.bits() as usize,
    )
}

pub fn getdents(fd: usize, buf: &mut [u8]) -> isize {
    sys_getdents(fd, buf.as_mut_ptr(), buf.len())
}

pub fn system_shutdown() -> ! {
    __system_shutdown();
    panic!("Shutdown failed!");
}
