pub mod impls;
pub mod syscallid;
// 系统调用号

use impls::{
    sys_fcntl, sys_get_robust_list, sys_geteuid, sys_getpgid, sys_getuid, sys_ioctl, sys_kill,
    sys_mprotect, sys_ppoll, sys_set_tid_address, sys_setitimer, sys_setpgid, sys_shmat,
    sys_shmctl, sys_shmdt, sys_shmget, sys_sigaction, sys_sigprocmask, sys_writev,
};
use nix::{itimerval, SigAction, SigMask, SigSet, TimeSpec, UserSigaction};

use self::{
    impls::{
        sys_brk, sys_chdir, sys_close, sys_do_fork, sys_dup, sys_dup3, sys_exec, sys_exit,
        sys_fstat, sys_getcwd, sys_getdents64, sys_getpid, sys_getppid, sys_gettimeofday,
        sys_linkat, sys_mkdirat, sys_mmap, sys_mount, sys_munmap, sys_nanosleep, sys_openat,
        sys_pipe2, sys_read, sys_sched_yield, sys_times, sys_umount2, sys_uname, sys_unlinkat,
        sys_wait4, sys_write,
    },
    syscallid::SyscallId,
};

/// Syscall dispatcher.
pub async fn syscall(id: usize, args: [usize; 6]) -> isize {
    let syscall_id = SyscallId::from(id); // This will check if syscall id is valid.

    // if syscall_id != SyscallId::SYS_BRK {
    //     println!("On hart {}: [{}]", hartid!(), syscall_id);
    // }
    let ret = match syscall_id {
        SyscallId::SYS_CLONE => sys_do_fork(args[0], args[1], args[2], args[3], args[4]),

        SyscallId::SYS_EXECVE => sys_exec(args[0], args[1], args[2]).await,

        SyscallId::SYS_LINKAT => sys_linkat(
            args[0] as isize,
            args[1] as *const u8,
            args[2] as isize,
            args[3] as *const u8,
            args[4] as u32,
        ),

        SyscallId::SYS_OPENAT => sys_openat(
            args[0] as isize,
            args[1] as *const u8,
            args[2] as u32,
            args[3] as u32,
        ),

        SyscallId::SYS_GETCWD => sys_getcwd(args[0] as *mut u8, args[1]),
        SyscallId::SYS_DUP => sys_dup(args[0]),
        SyscallId::SYS_DUP3 => sys_dup3(args[0], args[1]),
        SyscallId::SYS_MKDIRAT => {
            sys_mkdirat(args[0] as isize, args[1] as *const u8, args[2] as u32)
        }
        SyscallId::SYS_UNLINKAT => {
            sys_unlinkat(args[0] as isize, args[1] as *const u8, args[2] as u32)
        }
        SyscallId::SYS_UMOUNT2 => sys_umount2(args[0] as *const u8, args[1]),
        SyscallId::SYS_MOUNT => sys_mount(
            args[0] as *const u8,
            args[1] as *const u8,
            args[2] as *const u8,
            args[3],
            args[4] as *const u8,
        ),
        SyscallId::SYS_CHDIR => sys_chdir(args[0] as *const u8),
        SyscallId::SYS_CLOSE => sys_close(args[0]),
        SyscallId::SYS_PIPE2 => sys_pipe2(args[0] as *mut i32, args[1] as usize),
        SyscallId::SYS_GETDENTS64 => sys_getdents64(args[0] as isize, args[1] as *mut u8, args[2]),
        SyscallId::SYS_READ => sys_read(args[0], args[1] as usize, args[2]).await,
        SyscallId::SYS_WRITE => {
            sys_write(args[0] as usize, args[1] as usize, args[2] as usize).await
        }
        SyscallId::SYS_FSTAT => sys_fstat(args[0] as isize, args[1] as *mut u8),
        SyscallId::SYS_EXIT => sys_exit(args[0] as i8),
        SyscallId::SYS_NANOSLEEP => sys_nanosleep(args[0] as usize).await,
        SyscallId::SYS_SCHED_YIELD => sys_sched_yield().await,
        SyscallId::SYS_TIMES => sys_times(args[0] as *const u8),
        SyscallId::SYS_UNAME => sys_uname(args[0] as *const u8),
        SyscallId::SYS_GETTIMEOFDAY => sys_gettimeofday(args[0] as *const u8),
        SyscallId::SYS_GETPID => sys_getpid(),
        SyscallId::SYS_GETPPID => sys_getppid(),
        SyscallId::SYS_BRK => sys_brk(args[0]),
        SyscallId::SYS_MMAP => sys_mmap(
            args[0],
            args[1],
            args[2],
            args[3],
            args[4] as isize,
            args[5],
        ),
        SyscallId::SYS_MUNMAP => sys_munmap(args[0], args[1]),
        SyscallId::SYS_WAIT4 => sys_wait4(args[0] as isize, args[1] as usize, args[2] as i32).await,
        SyscallId::SYS_SET_TID_ADDRESS => sys_set_tid_address(args[0] as usize),
        SyscallId::SYS_GETUID => sys_getuid(),
        SyscallId::SYS_GET_ROBUST_LIST => {
            sys_get_robust_list(args[0], args[1] as *mut usize, args[2] as *mut usize)
        }
        SyscallId::SYS_SETITIMER => sys_setitimer(
            args[0] as i32,
            args[1] as *const itimerval,
            args[2] as *mut itimerval,
        ),
        SyscallId::SYS_SHMGET => sys_shmget(args[0], args[1], args[2]),
        SyscallId::SYS_SHMCTL => sys_shmctl(args[0], args[1], args[2] as *const u8),
        SyscallId::SYS_SHMAT => sys_shmat(args[0], args[1], args[2]),
        SyscallId::SYS_SHMDT => sys_shmdt(args[0]),
        SyscallId::SYS_MPROTECT => sys_mprotect(args[0], args[1], args[2]),
        SyscallId::SYS_SIGPROCMASK => sys_sigprocmask(
            args[0] as usize,
            args[1] as *const usize,
            args[2] as *mut SigSet,
            args[3],
        ),
        SyscallId::SYS_SIGACTION => sys_sigaction(
            args[0] as isize,
            args[1] as *const SigAction,
            args[2] as *mut SigAction,
        ),
        SyscallId::SYS_IOCTL => sys_ioctl(args[0] as i32, args[1], args[2] as *mut u8),
        SyscallId::SYS_FCNTL => sys_fcntl(
            args[0] as i32,
            args[1] as usize,
            Option::<usize>::from(args[2]),
        ),
        SyscallId::SYS_GETPGID => sys_getpgid(args[0]),
        SyscallId::SYS_SETPGID => sys_setpgid(args[0], args[1]),
        SyscallId::SYS_KILL => sys_kill(args[0] as isize, args[1] as u32),
        SyscallId::SYS_GETEUID => sys_geteuid(),
        SyscallId::SYS_WRITEV => sys_writev(args[0], args[1], args[2]).await,
        SyscallId::SYS_PPOLL => sys_ppoll(
            args[0],
            args[1],
            args[2] as *const TimeSpec,
            args[3] as *const SigMask,
        ),
    };

    match ret {
        Ok(data) => data,
        Err(err) => {
            let errno = err as isize;
            if errno > 0 {
                -errno
            } else {
                errno
            }
        }
    }
}
