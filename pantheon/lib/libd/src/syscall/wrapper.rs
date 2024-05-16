//! 提供给用户的系统调用封装

use super::syscall::*;

pub fn fork() -> isize {
    sys_fork()
}

pub fn exec(path: &str, args: &[*const u8], envp: &[*const u8]) -> isize {
    sys_exec(path, args, envp)
}

pub fn write(fd: usize, buf: &[u8]) -> isize {
    sys_write(fd, buf, buf.len())
}

pub fn exit(exit_code: isize) -> ! {
    sys_exit(exit_code);
}

pub fn clone(f: fn(*const u8) -> isize, stack: *const u8, flags: i32, arg: *const u8) -> isize {
    sys_clone(f, stack, flags, arg)
}

pub fn yield_() {
    sys_sched_yield()
}

pub fn wait(pid: isize, exit_code: &mut usize) -> isize {
    sys_waitpid(pid, exit_code as *mut _)
}
