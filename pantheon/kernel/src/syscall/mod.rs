//! Syscall Implementation
//!
//! About syscall id in RISC-V: https://marcin.juszkiewicz.com.pl/download/tables/syscalls.html
//! About syscall detail: [1](https://man7.org/linux/man-pages/index.html) [2](https://man7.org/linux/man-pages/dir_section_2.html)

pub mod futex;
pub mod impls;
pub mod user_access;
use alloc::sync::Arc;
// 系统调用号
// use impls::{
//     sys_accept, sys_accept4, sys_bind, sys_clock_getres, sys_clock_gettime, sys_clock_nanosleep, sys_connect, sys_connect2, sys_copy_file_range, sys_event_get, sys_exit_group, sys_faccessat, sys_fchmodat, sys_fcntl, sys_framebuffer, sys_framebuffer_flush, sys_ftruncate64, sys_futex, sys_get_robust_list, sys_geteuid, sys_getpeername, sys_getpgid, sys_getrusage, sys_getsockname, sys_getsockopt, sys_gettid, sys_getuid, sys_ioctl, sys_kill, sys_listen, sys_listen2, sys_lseek, sys_mprotect, sys_newfstatat, sys_ppoll, sys_pread64, sys_prlimit64, sys_pselect6, sys_pwrite64, sys_readlinkat, sys_readv, sys_recvfrom, sys_renameat2, sys_sched_getaffinity, sys_sched_getparam, sys_sched_getscheduler, sys_sched_setaffinity, sys_sched_setscheduler, sys_sendfile, sys_sendto, sys_set_robust_list, sys_set_tid_address, sys_setitimer, sys_setpgid, sys_setsid, sys_setsockopt, sys_shmat, sys_shmctl, sys_shmdt, sys_shmget, sys_shutdown, sys_sigaction, sys_sigprocmask, sys_sigreturn, sys_sigsuspend, sys_sigtimedwait, sys_socket, sys_socketpair, sys_statfs, sys_sync, sys_sysinfo, sys_syslog, sys_tkill, sys_utimensat, sys_writev
// };
use klog::sbi::shutdown;
use nix::{
    itimerval, tms, SchedParam, SigAction, SigMask, SigSet, Statfs, TimeSpec, TimeVal,
    UserSigaction,
};

// use self::impls::{
//     sys_brk, sys_chdir, sys_close, sys_do_fork, sys_dup, sys_dup3, sys_exec, sys_exit, sys_fstat,
//     sys_getcwd, sys_getdents64, sys_getpid, sys_getppid, sys_gettimeofday, sys_linkat, sys_mkdirat,
//     sys_mmap, sys_mount, sys_munmap, sys_nanosleep, sys_openat, sys_pipe2, sys_read,
//     sys_sched_yield, sys_times, sys_umount2, sys_uname, sys_unlinkat, sys_wait4, sys_write,
// };
use crate::{fs::fdtable::RLimit, print_current_time, task::task::Task};

macro_rules! gen_syscallid {
    ($($id:ident = $v:expr),*$(,)?) => {
        $(
            #[allow(unused)]
            pub const $id :usize = $v;
         )*
        #[allow(non_camel_case_types)]
        #[allow(dead_code)]
        #[derive(Copy, Clone, PartialEq, Eq, PartialOrd, Ord)]
        pub enum SyscallId {
            $(
                $id = $v,
             )*
        }
        impl core::fmt::Debug for SyscallId {
            fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
                write!(f, "{}", match self {
                    $(
                        Self::$id => stringify!($id),
                     )*
                })
            }
        }
        impl core::fmt::Display for SyscallId {
            fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
                write!(f, "{}", match self {
                    $(
                        Self::$id => stringify!($id),
                     )*
                })
            }
        }
        impl From<usize> for SyscallId {
            fn from(v: usize) -> SyscallId {
                match v {
                    $(
                        $v => SyscallId::$id,
                     )*
                    unknown => panic!("unsupported syscall id: {}", unknown),
                }
            }
        }
    }
}

gen_syscallid! {
     SYS_GETCWD = 17,
     SYS_DUP = 23,
     SYS_DUP3 = 24,
     SYS_FCNTL = 25,
     SYS_IOCTL = 29,
     SYS_MKDIRAT = 34,
     SYS_UNLINKAT = 35,
     SYS_LINKAT = 37,
     SYS_UMOUNT2 = 39,
     SYS_MOUNT = 40,
     SYS_STATFS = 43,
     SYS_FTRUNCATE64 = 46,
     SYS_FACCESSAT = 48,
     SYS_CHDIR = 49,
     SYS_FCHMODAT = 53,
     SYS_OPENAT = 56,
     SYS_CLOSE = 57,
     SYS_PIPE2 = 59,
     SYS_GETDENTS64 = 61,
     SYS_LSEEK = 62,
     SYS_READ = 63,
     SYS_WRITE = 64,
     SYS_READV = 65,
     SYS_WRITEV = 66,
     SYS_PREAD64 = 67,
     SYS_PWRITE64 = 68,
     SYS_SENDFILE = 71,
     SYS_PSELECT = 72,
     SYS_PPOLL = 73,
     SYS_READLINKAT = 78,
     SYS_NEWFSTATAT = 79,
     SYS_FSTAT = 80,
     SYS_SYNC = 81,
     SYS_FSYNC = 82,
     SYS_UTIMENSAT = 88,
     SYS_EXIT = 93,
     SYS_EXIT_GROUP = 94,
     SYS_SET_TID_ADDRESS = 96,
     SYS_FUTEX = 98,
     SYS_SET_ROBUST_LIST = 99,
     SYS_GET_ROBUST_LIST = 100,
     SYS_NANOSLEEP = 101,
     SYS_SETITIMER = 103,
     SYS_CLOCK_GETTIME = 113,
     SYS_CLOCK_GETRES = 114,
     SYS_CLOCK_NANOSLEEP = 115,
     SYS_SYSLOG = 116,
     SYS_SCHED_SETSCHEDULER = 119,
     SYS_SCHEED_GETSCHEDULER = 120,
     SYS_SCHED_GETPARAM = 121,
     SYS_SCHED_SETAFFINITY = 122,
     SYS_SCHED_GETAFFINITY = 123,
     SYS_SCHED_YIELD = 124,
     SYS_KILL = 129,
     SYS_TKILL = 130,
     SYS_SIGSUSPEND = 133,
     SYS_SIGACTION = 134,
     SYS_SIGPROCMASK = 135,
     SYS_SIGTIMEDWAIT = 137,
     SYS_SIGRETURN = 139,
     SYS_TIMES = 153,
     SYS_SETPGID = 154,
     SYS_GETPGID = 155,
     SYS_SETSID = 157,
     SYS_UNAME = 160,
     SYS_GETRUSAGE = 165,
     SYS_UMASK = 166,
     SYS_GETTIMEOFDAY = 169,
     SYS_GETPID = 172,
     SYS_GETPPID = 173,
     SYS_GETUID = 174,
     SYS_GETEUID = 175,
     SYS_GETEGID = 177,
     SYS_GETTID = 178,
     SYS_SYSINFO = 179,
     SYS_SHMGET = 194,
     SYS_SHMCTL = 195,
     SYS_SHMAT = 196,
     SYS_SHMDT = 197,
     SYS_SOCKET = 198,
     SYS_SOCKETPAIR = 199,
     SYS_BIND = 200,
     SYS_LISTEN = 201,
     SYS_ACCEPT = 202,
     SYS_CONNECT = 203,
     SYS_GETSOCKNAME = 204,
     SYS_GETPEERNAME = 205,
     SYS_SENDTO = 206,
     SYS_RECVFROM = 207,
     SYS_SETSOCKOPT = 208,
     SYS_GETSOCKOPT = 209,
     SYS_SHUTDOWN = 210,
     SYS_BRK = 214,
     SYS_MUNMAP = 215,
     SYS_CLONE = 220,
     SYS_EXECVE = 221,
     SYS_MMAP = 222,
     SYS_MPROTECT = 226,
     SYS_MSYNC = 227,
     SYS_MADVISE = 233,
     SYS_ACCEPT4 = 242,
     SYS_WAIT4 = 260,
     SYS_PRLIMIT64 = 261,
     SYS_RENAMEAT2 = 276,
     SYS_MEMBARRIER = 283,
     SYS_COPY_FILE_RANGE = 285,
     SYS_SYSTEMSHUTDOWN = 2003,
     SYSCALL_FRAMEBUFFER = 1002,
     SYSCALL_FRAMEBUFFER_FLUSH = 1003,
     SYSCALL_EVENT_GET = 1004,
     SYSCALL_LISTEN = 1005,
     SYSCALL_CONNNET = 1006,
     SYS_SPLICE = 76,
}

pub struct Syscall<'a> {
    task: &'a Arc<Task>,
}

/// Syscall dispatcher.
impl<'a> Syscall<'a> {
    pub fn new(task: &'a Arc<Task>) -> Self {
        Self { task }
    }
    pub async fn syscall(&self, id: usize, args: [usize; 6]) -> isize {
        let syscall_id = SyscallId::from(id); // This will check if syscall id is valid.

        let ret = match syscall_id {
            SyscallId::SYS_CLONE => self.sys_do_fork(args[0], args[1], args[2], args[3], args[4]),

            SyscallId::SYS_EXECVE => self.sys_exec(args[0], args[1], args[2]).await,

            SyscallId::SYS_LINKAT => self.sys_linkat(
                args[0] as isize,
                args[1] as *const u8,
                args[2] as isize,
                args[3] as *const u8,
                args[4] as u32,
            ),

            SyscallId::SYS_OPENAT => self.sys_openat(
                args[0] as isize,
                args[1] as *const u8,
                args[2] as u32,
                args[3] as u32,
            ),

            SyscallId::SYS_GETCWD => self.sys_getcwd(args[0] as *mut u8, args[1]),
            SyscallId::SYS_DUP => self.sys_dup(args[0]),
            SyscallId::SYS_DUP3 => self.sys_dup3(args[0], args[1]),
            SyscallId::SYS_MKDIRAT => {
                self.sys_mkdirat(args[0] as isize, args[1] as *const u8, args[2] as u32)
            }
            SyscallId::SYS_UNLINKAT => {
                self.sys_unlinkat(args[0] as isize, args[1] as *const u8, args[2] as u32)
            }
            SyscallId::SYS_UMOUNT2 => self.sys_umount2(args[0] as *const u8, args[1]),
            SyscallId::SYS_MOUNT => self.sys_mount(
                args[0] as *const u8,
                args[1] as *const u8,
                args[2] as *const u8,
                args[3],
                args[4] as *const u8,
            ),
            SyscallId::SYS_CHDIR => self.sys_chdir(args[0] as *const u8),
            SyscallId::SYS_CLOSE => self.sys_close(args[0]),
            SyscallId::SYS_PIPE2 => self.sys_pipe2(args[0] as *mut i32, args[1] as usize),
            SyscallId::SYS_GETDENTS64 => {
                self.sys_getdents64(args[0] as isize, args[1] as *mut u8, args[2])
            }
            SyscallId::SYS_READ => self.sys_read(args[0], args[1] as usize, args[2]).await,
            SyscallId::SYS_WRITE => {
                self.sys_write(args[0] as usize, args[1] as usize, args[2] as usize)
                    .await
            }
            SyscallId::SYS_FSTAT => self.sys_fstat(args[0] as isize, args[1] as *mut u8),
            SyscallId::SYS_EXIT => self.sys_exit(args[0] as i32),
            SyscallId::SYS_NANOSLEEP => self.sys_nanosleep(args[0] as usize).await,
            SyscallId::SYS_SCHED_YIELD => self.sys_sched_yield().await,
            SyscallId::SYS_TIMES => self.sys_times(args[0] as *mut tms),
            SyscallId::SYS_UNAME => self.sys_uname(args[0] as *const u8),
            SyscallId::SYS_GETTIMEOFDAY => self.sys_gettimeofday(args[0] as *mut TimeVal),
            SyscallId::SYS_GETPID => self.sys_getpid(),
            SyscallId::SYS_GETPPID => self.sys_getppid(),
            SyscallId::SYS_BRK => self.sys_brk(args[0]),
            SyscallId::SYS_MMAP => self.sys_mmap(
                args[0],
                args[1],
                args[2],
                args[3],
                args[4] as isize,
                args[5],
            ),
            SyscallId::SYS_MUNMAP => self.sys_munmap(args[0], args[1]),
            SyscallId::SYS_WAIT4 => {
                self.sys_wait4(args[0] as isize, args[1] as usize, args[2] as i32)
                    .await
            }
            SyscallId::SYS_SET_TID_ADDRESS => self.sys_set_tid_address(args[0] as usize),
            SyscallId::SYS_GETUID => self.sys_getuid(),
            SyscallId::SYS_GET_ROBUST_LIST => {
                self.sys_get_robust_list(args[0], args[1] as *mut usize, args[2] as *mut usize)
            }
            SyscallId::SYS_SETITIMER => self.sys_setitimer(
                args[0] as i32,
                args[1] as *const itimerval,
                args[2] as *mut itimerval,
            ),
            SyscallId::SYS_SHMGET => self.sys_shmget(args[0], args[1], args[2]),
            SyscallId::SYS_SHMCTL => self.sys_shmctl(args[0], args[1], args[2] as *const u8),
            SyscallId::SYS_SHMAT => self.sys_shmat(args[0], args[1], args[2]),
            SyscallId::SYS_SHMDT => self.sys_shmdt(args[0]),
            SyscallId::SYS_MPROTECT => self.sys_mprotect(args[0], args[1], args[2]),
            SyscallId::SYS_SIGPROCMASK => self.sys_sigprocmask(
                args[0] as usize,
                args[1] as *const usize,
                args[2] as *mut SigSet,
                args[3],
            ),
            SyscallId::SYS_SIGACTION => self.sys_sigaction(
                args[0] as isize,
                args[1] as *const SigAction,
                args[2] as *mut SigAction,
            ),
            SyscallId::SYS_IOCTL => self.sys_ioctl(args[0] as i32, args[1], args[2] as *mut u8),
            SyscallId::SYS_FCNTL => {
                self.sys_fcntl(args[0] as i32, args[1] as usize, args[2] as usize)
            }
            SyscallId::SYS_GETPGID => self.sys_getpgid(args[0]),
            SyscallId::SYS_SETPGID => self.sys_setpgid(args[0], args[1]),
            SyscallId::SYS_KILL => self.sys_kill(args[0] as isize, args[1] as u32),
            SyscallId::SYS_GETEUID => self.sys_geteuid(),
            SyscallId::SYS_WRITEV => self.sys_writev(args[0], args[1], args[2]).await,
            SyscallId::SYS_PPOLL => self.sys_ppoll(args[0], args[1], args[2], args[3]).await,
            SyscallId::SYS_NEWFSTATAT => self.sys_newfstatat(
                args[0] as isize,
                args[1] as *const u8,
                args[2] as usize,
                args[3],
            ),
            SyscallId::SYS_GETTID => self.sys_gettid(),
            SyscallId::SYS_EXIT_GROUP => self.sys_exit_group(args[0] as i32),
            SyscallId::SYS_CLOCK_GETTIME => self.sys_clock_gettime(args[0], args[1] as *mut u64),
            SyscallId::SYS_SENDFILE => {
                self.sys_sendfile(args[0] as i32, args[1] as i32, args[2], args[3])
                    .await
            }
            SyscallId::SYS_SIGRETURN => self.sys_sigreturn(),
            SyscallId::SYS_SYSLOG => {
                self.sys_syslog(args[0] as u32, args[1] as usize, args[2] as usize)
            }
            SyscallId::SYS_FACCESSAT => self.sys_faccessat(
                args[0] as isize,
                args[1] as usize,
                args[2] as usize,
                args[3] as usize,
            ),
            SyscallId::SYS_SYSINFO => self.sys_sysinfo(args[0] as usize),
            SyscallId::SYS_UTIMENSAT => self.sys_utimensat(
                args[0] as isize,
                args[1] as *const u8,
                args[2] as *const [TimeSpec; 2],
                args[3],
            ),
            SyscallId::SYS_READV => self.sys_readv(args[0], args[1] as usize, args[2]).await,
            SyscallId::SYS_LSEEK => self.sys_lseek(args[0], args[1] as isize, args[2]),
            SyscallId::SYS_RENAMEAT2 => self.sys_renameat2(
                args[0] as isize,
                args[1] as *const u8,
                args[2] as isize,
                args[3] as *const u8,
                args[4] as u32,
            ),
            SyscallId::SYS_COPY_FILE_RANGE => {
                self.sys_copy_file_range(
                    args[0],
                    args[1],
                    args[2],
                    args[3],
                    args[4] as usize,
                    args[5] as u32,
                )
                .await
            }
            SyscallId::SYS_FTRUNCATE64 => self.sys_ftruncate64(args[0], args[1]),
            SyscallId::SYS_SIGTIMEDWAIT => self.sys_sigtimedwait(
                args[0] as *const u32,
                args[1] as *const u8,
                args[2] as *const u8,
            ),
            SyscallId::SYS_PRLIMIT64 => self.sys_prlimit64(
                args[0],
                args[1] as u32,
                args[2] as *const RLimit,
                args[3] as *mut RLimit,
            ),
            SyscallId::SYS_FUTEX => {
                self.sys_futex(
                    args[0] as u32,
                    args[1] as usize,
                    args[2] as u32,
                    args[3] as u32,
                    args[4] as u32,
                    args[5] as u32,
                )
                .await
            }
            SyscallId::SYS_MEMBARRIER => Ok(0),
            SyscallId::SYS_MADVISE => Ok(0),
            SyscallId::SYS_SCHED_GETAFFINITY => {
                self.sys_sched_getaffinity(args[0] as usize, args[1] as usize, args[2] as usize)
            }
            SyscallId::SYS_SCHED_SETAFFINITY => {
                self.sys_sched_setaffinity(args[0] as usize, args[1] as usize, args[2] as usize)
            }
            SyscallId::SYS_SCHEED_GETSCHEDULER => self.sys_sched_getscheduler(args[0] as usize),
            SyscallId::SYS_SCHED_GETPARAM => {
                self.sys_sched_getparam(args[0] as usize, args[1] as *mut SchedParam)
            }
            SyscallId::SYS_SCHED_SETSCHEDULER => self.sys_sched_setscheduler(
                args[0] as usize,
                args[1] as isize,
                args[2] as *const SchedParam,
            ),
            SyscallId::SYS_CLOCK_GETRES => {
                self.sys_clock_getres(args[0] as usize, args[1] as *mut TimeSpec)
            }
            SyscallId::SYS_CLOCK_NANOSLEEP => {
                self.sys_clock_nanosleep(
                    args[0] as usize,
                    args[1] as isize,
                    args[2] as usize,
                    args[3] as usize,
                )
                .await
            }
            SyscallId::SYS_SOCKETPAIR => self.sys_socketpair(
                args[0] as isize,
                args[1] as isize,
                args[2] as isize,
                args[3] as usize,
            ),
            SyscallId::SYS_TKILL => self.sys_tkill(args[0], args[1] as i32),
            SyscallId::SYS_READLINKAT => self.sys_readlinkat(
                args[0] as isize,
                args[1] as *const u8,
                args[2] as usize,
                args[3],
            ),
            SyscallId::SYS_GETRUSAGE => self.sys_getrusage(args[0] as isize, args[1] as *mut u8),
            SyscallId::SYS_PREAD64 => self.sys_pread64(args[0], args[1], args[2], args[3]).await,
            SyscallId::SYS_SOCKET => {
                self.sys_socket(args[0] as usize, args[1] as usize, args[2] as usize)
            }
            SyscallId::SYS_BIND => self.sys_bind(args[0] as usize, args[1], args[2] as usize),
            SyscallId::SYS_LISTEN => self.sys_listen(args[0] as usize, args[1] as usize),
            SyscallId::SYS_CONNECT => {
                // let addr = Arc::new(args[1] as SockAddr);
                self.sys_connect(args[0] as usize, args[1] as usize, args[2] as usize)
                    .await
            }
            SyscallId::SYS_ACCEPT => {
                self.sys_accept(args[0] as usize, args[1] as usize, args[2] as usize)
                    .await
            }
            SyscallId::SYS_ACCEPT4 => {
                self.sys_accept4(
                    args[0] as usize,
                    args[1] as usize,
                    args[2] as usize,
                    args[3] as u32,
                )
                .await
            }
            SyscallId::SYS_SENDTO => {
                self.sys_sendto(
                    args[0] as usize,
                    args[1] as usize,
                    args[2] as usize,
                    args[3] as u32,
                    args[4] as usize,
                    args[5] as usize,
                )
                .await
            }
            SyscallId::SYS_RECVFROM => {
                self.sys_recvfrom(
                    args[0] as usize,
                    args[1] as usize,
                    args[2] as usize,
                    args[3] as u32,
                    args[4] as usize,
                    args[5] as usize,
                )
                .await
            }
            SyscallId::SYS_SHUTDOWN => self.sys_shutdown(args[0] as usize, args[1] as usize),
            SyscallId::SYS_GETSOCKNAME => {
                self.sys_getsockname(args[0] as usize, args[1] as usize, args[2] as *mut u32)
            }
            SyscallId::SYS_GETPEERNAME => {
                self.sys_getpeername(args[0] as usize, args[1] as usize, args[2] as *mut u32)
            }
            SyscallId::SYS_SETSOCKOPT => self.sys_setsockopt(
                args[0] as usize,
                args[1] as usize,
                args[2] as usize,
                args[3] as usize,
                args[4] as usize,
            ),
            SyscallId::SYS_GETSOCKOPT => {
                let optval = args[3] as *mut u8;
                let optlen = args[4] as *mut u32;
                self.sys_getsockopt(args[0], args[1], args[2], optval, optlen)
            }
            SyscallId::SYS_PSELECT => {
                self.sys_pselect6(args[0], args[1], args[2], args[3], args[4], args[5])
                    .await
            }

            SyscallId::SYS_GETEGID => Ok(0),
            SyscallId::SYS_SET_ROBUST_LIST => self.sys_set_robust_list(args[0], args[1]),
            SyscallId::SYS_STATFS => self.sys_statfs(args[0] as *const u8, args[1] as *mut Statfs),
            SyscallId::SYS_SYNC => self.sys_sync(),
            SyscallId::SYS_FSYNC => Ok(0),
            SyscallId::SYS_FCHMODAT => self.sys_fchmodat(),
            SyscallId::SYS_SETSID => self.sys_setsid(),
            SyscallId::SYS_UMASK => Ok(0),
            SyscallId::SYS_MSYNC => Ok(0),
            SyscallId::SYS_SIGSUSPEND => self.sys_sigsuspend(args[0] as usize).await,
            SyscallId::SYS_SYSTEMSHUTDOWN => {
                print_current_time();
                shutdown()
            },
            SyscallId::SYS_PWRITE64 => {
                self.sys_pwrite64(args[0] as i32, args[1], args[2], args[3])
                    .await
            }
            SyscallId::SYSCALL_FRAMEBUFFER => self.sys_framebuffer(),
            SyscallId::SYSCALL_FRAMEBUFFER_FLUSH => self.sys_framebuffer_flush(),
            SyscallId::SYSCALL_EVENT_GET => self.sys_event_get(),
            SyscallId::SYSCALL_LISTEN => self.sys_listen2(args[0] as *const u8),
            SyscallId::SYSCALL_CONNNET => self.sys_connect2(args[0] as *const u8),
            SyscallId::SYS_SPLICE => self.sys_splice(args[0],args[1] as isize,args[2],args[3] as isize,args[4],args[5] as u32).await,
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
}