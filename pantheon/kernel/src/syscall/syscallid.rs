//! Syscall Implementation
//!
//! About syscall id in RISC-V: https://marcin.juszkiewicz.com.pl/download/tables/syscalls.html
//! About syscall detail: [1](https://man7.org/linux/man-pages/index.html) [2](https://man7.org/linux/man-pages/dir_section_2.html)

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
     SYS_CHDIR = 49,
     SYS_OPENAT = 56,
     SYS_CLOSE = 57,
     SYS_PIPE2 = 59,
     SYS_GETDENTS64 = 61,
     SYS_READ = 63,
     SYS_WRITE = 64,
     SYS_WRITEV = 66,
     SYS_PPOLL = 73,
     SYS_FSTAT = 80,
     SYS_EXIT = 93,
     SYS_SET_TID_ADDRESS = 96,
     SYS_GET_ROBUST_LIST = 100,
     SYS_NANOSLEEP = 101,
     SYS_SETITIMER = 103,
     SYS_SCHED_YIELD = 124,
     SYS_KILL = 129,
     SYS_SIGACTION = 134,
     SYS_SIGPROCMASK = 135,
     SYS_TIMES = 153,
     SYS_SETPGID = 154,
     SYS_GETPGID = 155,
     SYS_UNAME = 160,
     SYS_GETTIMEOFDAY = 169,
     SYS_GETPID = 172,
     SYS_GETPPID = 173,
     SYS_GETUID = 174,
     SYS_GETEUID = 175,
     SYS_SHMGET = 194,
     SYS_SHMCTL = 195,
     SYS_SHMAT = 196,
     SYS_SHMDT = 197,
     SYS_BRK = 214,
     SYS_MUNMAP = 215,
     SYS_CLONE = 220,
     SYS_EXECVE = 221,
     SYS_MMAP = 222,
     SYS_MPROTECT = 226,
     SYS_WAIT4 = 260,
}
