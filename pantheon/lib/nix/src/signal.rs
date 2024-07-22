use log::error;

pub const MAX_SIGNUM: u32 = 64;
pub const SIG_ERR: usize = usize::MAX;
pub const SIG_DFL: usize = 0;
pub const SIG_IGN: usize = 1;

pub const SIG_NUM: usize = 64;

#[derive(PartialEq, Eq, Copy, Clone, Debug)]
#[repr(usize)]
#[allow(non_camel_case_types)]
pub enum Signal {
    INVALID = 0,
    SIGHUP = 1,
    SIGINT = 2,
    SIGQUIT = 3,
    SIGILL = 4,
    SIGTRAP = 5,
    SIGABRT = 6,
    SIGBUS = 7,
    SIGFPE = 8,
    SIGKILL = 9,
    SIGUSR1 = 10,

    SIGSEGV = 11,
    SIGUSR2 = 12,
    SIGPIPE = 13,
    SIGALRM = 14,
    SIGTERM = 15,
    SIGSTKFLT = 16,
    SIGCHLD = 17,
    SIGCONT = 18,
    SIGSTOP = 19,
    SIGTSTP = 20,

    SIGTTIN = 21,
    SIGTTOU = 22,
    SIGURG = 23,
    SIGXCPU = 24,
    SIGXFSZ = 25,
    SIGVTALRM = 26,
    SIGPROF = 27,
    SIGWINCH = 28,
    SIGIO = 29,
    SIGPWR = 30,
    SIGSYS = 31,
    // --- other realtime signals ---
    SIGTIMER = 32,
    // SIGCANCEL = 33,
    // SIGSYNCCALL = 34,
    // SIGRT_3 = 35,
    // SIGRT_4 = 36,
    // SIGRT_5 = 37,
    // SIGRT_6 = 38,
    // SIGRT_7 = 39,
    // SIGRT_8 = 40,
    // SIGRT_9 = 41,
    // SIGRT_10 = 42,
    // SIGRT_11 = 43,
    // SIGRT_12 = 44,
    // SIGRT_13 = 45,
    // SIGRT_14 = 46,
    // SIGRT_15 = 47,
    // SIGRT_16 = 48,
    // SIGRT_17 = 49,
    // SIGRT_18 = 50,
    // SIGRT_19 = 51,
    // SIGRT_20 = 52,
    // SIGRT_21 = 53,
    // SIGRT_22 = 54,
    // SIGRT_23 = 55,
    // SIGRT_24 = 56,
    // SIGRT_25 = 57,
    // SIGRT_26 = 58,
    // SIGRT_27 = 59,
    // SIGRT_28 = 60,
    // SIGRT_29 = 61,
    // SIGRT_30 = 62,
    // SIGRT_31 = 63,
    SIGRTMAX = 64,
}

/// 为Signal实现判断相等的trait
// impl PartialEq for Signal {
//     fn eq(&self, other: &Signal) -> bool {
//         *self as usize == *other as usize
//     }
// }

impl From<usize> for Signal {
    fn from(value: usize) -> Self {
        if value <= MAX_SIGNUM as usize {
            let ret: Signal = unsafe { core::mem::transmute(value) };
            return ret;
        } else {
            error!("Try to convert an invalid number to Signal");
            return Signal::INVALID;
        }
    }
}

impl Into<usize> for Signal {
    fn into(self) -> usize {
        self as usize
    }
}

impl Into<i32> for Signal {
    fn into(self) -> i32 {
        self as i32
    }
}

impl From<i32> for Signal {
    fn from(value: i32) -> Self {
        if value < 0 {
            error!("Try to convert an invalid number to Signal");
            return Signal::INVALID;
        } else {
            return Self::from(value as usize);
        }
    }
}

// impl Into<SigMask> for Signal {
//     fn into(self) -> SigMask {
//         SigMask {
//             bits: (1 << (self as usize - 1) as u64),
//         }
//     }
// }

bitflags! {
    #[derive(PartialEq, Eq, Debug, Copy, Clone)]
    pub struct SigMask: usize {
        const SIGHUP    = 1 << 0;
        const SIGINT    = 1 << 1;
        const SIGQUIT   = 1 << 2;
        const SIGILL    = 1 << 3;
        const SIGTRAP   = 1 << 4;
        const SIGABRT   = 1 << 5;
        const SIGBUS    = 1 << 6;
        const SIGFPE    = 1 << 7;
        const SIGKILL   = 1 << 8;
        const SIGUSR1   = 1 << 9;
        const SIGSEGV   = 1 << 10;
        const SIGUSR2   = 1 << 11;
        const SIGPIPE   = 1 << 12;
        const SIGALRM   = 1 << 13;
        const SIGTERM   = 1 << 14;
        const SIGSTKFLT = 1 << 15;
        const SIGCHLD   = 1 << 16;
        const SIGCONT   = 1 << 17;
        const SIGSTOP   = 1 << 18;
        const SIGTSTP   = 1 << 19;
        const SIGTTIN   = 1 << 20;
        const SIGTTOU   = 1 << 21;
        const SIGURG    = 1 << 22;
        const SIGXCPU   = 1 << 23;
        const SIGXFSZ   = 1 << 24;
        const SIGVTALRM = 1 << 25;
        const SIGPROF   = 1 << 26;
        const SIGWINCH  = 1 << 27;
        const SIGIO     = 1 << 28;
        const SIGPWR    = 1 << 29;
        const SIGSYS    = 1 << 30;
        /* --- other realtime signals --- */
        const   SIGTIMER    = 1 << 31;
        const   SIGCANCEL   = 1 << 32;
        const   SIGSYNCCALL = 1 << 33;
        const   SIGRT_3     = 1 << 34;
        const   SIGRT_4     = 1 << 35;
        const   SIGRT_5     = 1 << 36;
        const   SIGRT_6     = 1 << 37;
        const   SIGRT_7     = 1 << 38;
        const   SIGRT_8     = 1 << 39;
        const   SIGRT_9     = 1 << 40;
        const   SIGRT_10    = 1 << 41;
        const   SIGRT_11    = 1 << 42;
        const   SIGRT_12    = 1 << 43;
        const   SIGRT_13    = 1 << 44;
        const   SIGRT_14    = 1 << 45;
        const   SIGRT_15    = 1 << 46;
        const   SIGRT_16    = 1 << 47;
        const   SIGRT_17    = 1 << 48;
        const   SIGRT_18    = 1 << 49;
        const   SIGRT_19    = 1 << 50;
        const   SIGRT_20    = 1 << 51;
        const   SIGRT_21    = 1 << 52;
        const   SIGRT_22    = 1 << 53;
        const   SIGRT_23    = 1 << 54;
        const   SIGRT_24    = 1 << 55;
        const   SIGRT_25    = 1 << 56;
        const   SIGRT_26    = 1 << 57;
        const   SIGRT_27    = 1 << 58;
        const   SIGRT_28    = 1 << 59;
        const   SIGRT_29    = 1 << 60;
        const   SIGRT_30    = 1 << 61;
        const   SIGRT_31    = 1 << 62;
        const   SIGRTMAX   = 1 << MAX_SIGNUM-1;
    }
}

pub type SigSet = SigMask;

impl SigMask {
    pub fn add(&mut self, signum: u32) {
        let signum = signum - 1;
        if signum >= MAX_SIGNUM {
            panic!(
                "[Kernel] task/signals/siginfo.rs: invalid signum: {}",
                signum
            );
        }
        // self.set(SigMask::from_bits_truncate(1 << signum), true);
        *self |= SigMask::from_bits_truncate(1 << signum);
    }
    pub fn sub(&mut self, signum: u32) {
        let signum = signum - 1;
        if signum >= MAX_SIGNUM {
            panic!(
                "[Kernel] task/signals/siginfo.rs: invalid signum: {}",
                signum
            );
        }
        *self -= SigMask::from_bits_truncate(1 << signum);
    }
    pub fn add_other(&mut self, other: SigMask) {
        *self |= other;
    }
    #[allow(unused)]
    pub fn sub_other(&mut self, other: SigMask) {
        *self -= other;
    }
    pub fn if_contains(&self, signum: u32) -> bool {
        let signum = signum - 1;
        self.contains(SigMask::from_bits_truncate(1 << signum))
    }
    pub fn fetch(&mut self) -> Option<u32> {
        let mut signum = 1;
        while signum < MAX_SIGNUM {
            if self.if_contains(signum) {
                return Some(signum);
            }
            signum += 1;
        }
        None
    }
}

#[repr(usize)]
#[allow(non_camel_case_types)]
#[derive(PartialEq, Eq, Copy, Clone, Debug)]
pub enum MaskFlags {
    SIG_BLOCK = 0,
    SIG_UNBLOCK = 1,
    SIG_SETMASK = 2,

    UNKNOWN,
}

impl MaskFlags {
    pub fn from_how(how: usize) -> Self {
        match how {
            0 => MaskFlags::SIG_BLOCK,
            1 => MaskFlags::SIG_UNBLOCK,
            2 => MaskFlags::SIG_SETMASK,

            _ => MaskFlags::UNKNOWN,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SaHandlerType {
    Default,
    Ignore,
    Customized { handler: usize },
    Error, // unused
}

impl SaHandlerType {
    pub const fn default(sig: Signal) -> Self {
        match sig {
            Signal::SIGCHLD | Signal::SIGURG | Signal::SIGWINCH => Self::Ignore,
            _ => Self::Default,
        }
    }
}

/// 用户态传入的sigaction结构体（符合posix规范）
/// sys_sigaction函数里面将其转换成内核使用的sigaction结构体
#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct UserSigaction {
    pub handler: *mut core::ffi::c_void,
    pub flags: SAFlags,
    pub restorer: *mut core::ffi::c_void,
    pub mask: SigSet,
}

#[repr(C)]
#[derive(Copy, Clone, Debug)]
pub struct SigAction {
    pub sa_handler: usize,
    pub sa_flags: SAFlags,
    pub sa_restorer: usize,
    pub sa_mask: SigMask,
}

#[derive(Copy, Clone, Debug)]
pub struct KSigAction {
    pub sa_type: SaHandlerType,
    pub sig_action: SigAction,
    // pub sa_handler: usize,
    // pub sa_flags: SAFlags,
    // pub sa_restorer: usize,
    // pub sa_mask: SigMask,
}

impl KSigAction {
    pub fn new(signal: Signal) -> Self {
        Self {
            sa_type: SaHandlerType::default(signal),
            sig_action: SigAction::new(),
        }
    }
}

impl SigAction {
    pub fn new() -> Self {
        Self {
            sa_handler: SIG_DFL,
            sa_mask: SigMask::empty(),
            sa_flags: SAFlags::empty(),
            sa_restorer: 0,
        }
    }
}

impl Default for SigAction {
    fn default() -> Self {
        Self::new()
    }
}

bitflags! {
    #[derive(Copy, Clone, Debug)]
    pub struct SAFlags: u32 {
        const SA_NOCLDSTOP = 1;		 /* Don't send SIGCHLD when children stop.  */
        const SA_NOCLDWAIT = 2;		 /* Don't create zombie on child death.  */
        const SA_SIGINFO   = 4;  	 /* Invoke signal-catching function with
                                        three arguments instead of one.  */
        const SA_ONSTACK   = 0x08000000; /* Use signal stack by using `sa_restorer'. */
        const SA_RESTART   = 0x10000000; /* Restart syscall on signal return.  */
        const SA_NODEFER   = 0x40000000; /* Don't automatically block the signal when
                                            its handler is being executed.  */
        const SA_RESETHAND = 0x80000000; /* Reset to SIG_DFL on entry to handler.  */
        const SA_RESTORER   =0x04000000;
        const SA_ALL = Self::SA_NOCLDSTOP.bits()|Self::SA_NOCLDWAIT.bits()|Self::SA_NODEFER.bits()|Self::SA_ONSTACK.bits()|Self::SA_RESETHAND.bits()|Self::SA_RESTART.bits()|Self::SA_SIGINFO.bits()|Self::SA_RESTORER.bits();
    }
}

#[allow(unused)]
pub fn is_signal_valid(signum: u32) -> bool {
    signum < MAX_SIGNUM
}

#[repr(C)]
#[derive(Copy, Clone, Debug)]
pub struct SigInfo {
    pub si_signo: i32,    // Signal number
    pub si_code: SigCode, // Signal code
    pub si_errno: i32,    // An errno value
    pub otherinfo: OtherInfo,
}

#[derive(Copy, Clone, PartialEq, Debug)]
pub enum OtherInfo {
    Basic,
    Extend {
        si_pid: u32, // Sending process ID
        // si_uid: u32,    // Real user ID of sending process
        si_status: Option<i32>, // Exit value or signal
        si_utime: Option<i32>,  // User time consumed
        si_stime: Option<i32>,  // System time consumed
    },
}
#[repr(C)]
#[derive(Copy, Clone, PartialEq, Debug)]
pub struct UserSigInfo {
    si_signo: i32, // Signal number
    si_errno: i32, // An errno value
    si_code: i32,  // Signal code
    si_trapno: i32, /* Trap number that caused hardware-generated signal (unused on most
                    * architectures) */
    si_pid: u32,    // Sending process ID
    si_uid: u32,    // Real user ID of sending process
    si_status: i32, // Exit value or signal
    si_utime: i32,  // User time consumed
    si_stime: i32,  // System time consumed
}

// #[repr(C)]
// #[derive(Copy, Clone, PartialEq, Debug)]
// pub struct UContext {
//     pub uc_flags: usize,
//     pub uc_link: usize,
//     pub uc_stack: SignalStack,
//     pub uc_mcontext: MContext,
//     pub sigmask: SigMask,
//     pub __unused: [u8; 1024 / 8 - core::mem::size_of::<SigMask>()],
// }

// impl UContext {
//     pub fn empty() -> Self {
//         Self {
//             uc_flags: 0,
//             uc_link: 0,
//             uc_stack: SignalStack::new(),
//             uc_mcontext: MContext {
//                 greps: [0; 32],
//                 sepc: 0,
//             },
//             sigmask: SigMask::empty(),
//             __unused: [0; 1024 / 8 - core::mem::size_of::<SigMask>()],
//         }
//     }

//     pub fn create(sigmask: SigMask, sigstack: Option<SignalStack>) -> Self {
//         Self {
//             uc_flags: 0,
//             uc_link: 0,
//             uc_stack: sigstack.unwrap_or_default(),
//             uc_mcontext: MContext {
//                 greps: [0; 32],
//                 sepc: 0,
//             },
//             sigmask,
//             __unused: [0; 1024 / 8 - core::mem::size_of::<SigMask>()],
//         }
//     }
// }

#[repr(C)]
#[derive(Copy, Clone, PartialEq, Debug)]
pub struct UContext {
    pub uc_flags: usize,
    pub uc_link: usize,
    pub uc_stack: SignalStack,
    pub sigmask: SigMask,
    pub __unused: [u8; 1024 / 8 - core::mem::size_of::<SigMask>()],
    pub uc_mcontext: MContext,
}
impl UContext {
    pub fn empty() -> Self {
        Self {
            uc_flags: 0,
            uc_link: 0,
            uc_stack: SignalStack::new(),
            sigmask: SigMask::empty(),
            __unused: [0; 1024 / 8 - core::mem::size_of::<SigMask>()],
            uc_mcontext: MContext {
                greps: [0; 32],
                sepc: 0,
                __reserved: [0; 520],
            },
        }
    }

    pub fn create(sigmask: SigMask, sigstack: Option<SignalStack>) -> Self {
        Self {
            uc_flags: 0,
            uc_link: 0,
            uc_stack: sigstack.unwrap_or_default(),
            sigmask,
            __unused: [0; 1024 / 8 - core::mem::size_of::<SigMask>()],
            uc_mcontext: MContext {
                greps: [0; 32],
                sepc: 0,
                __reserved: [0; 520],
            },
        }
    }
}

#[repr(C)]
#[derive(Copy, Clone, PartialEq, Debug)]
pub struct SignalStack {
    pub ss_sp: usize,
    pub ss_flags: i32,
    pub ss_size: usize,
}

impl Default for SignalStack {
    fn default() -> Self {
        SignalStack {
            ss_sp: 0usize.into(),
            ss_flags: 0,
            ss_size: 0,
        }
    }
}

impl SignalStack {
    pub fn new() -> Self {
        Self {
            ss_sp: 0,
            ss_flags: 0,
            ss_size: 0,
        }
    }
}

#[repr(C)]
#[derive(Copy, Clone, PartialEq, Debug)]
pub struct MContext {
    pub greps: [usize; 32], // general registers
    pub sepc: usize,
    pub __reserved: [u8; 520], // size of mcontext_t is 784 bytes
}
impl MContext {
    pub fn set_greps(&mut self, x: [usize; 32]) {
        self.greps = x;
    }
}

// Reference
//  arch/risv/include/uapi/asm/ucontext.h */
// struct ucontext {
// unsigned long	  uc_flags;
// struct ucontext	 *uc_link;
// stack_t		  uc_stack;
// sigset_t	  uc_sigmask;
// __u8		  __unused[1024 / 8 - sizeof(sigset_t)];
// struct sigcontext uc_mcontext;
// };
// arch/risv/include/uapi/asm/sigcontext.h */
// struct sigcontext {
// struct user_regs_struct sc_regs;
// union __riscv_fp_state sc_fpregs;
// };

/// siginfo中的si_code的可选值
/// 请注意，当这个值小于0时，表示siginfo来自用户态，否则来自内核态
#[derive(Copy, Debug, Clone)]
#[repr(i32)]
pub enum SigCode {
    /// sent by kill, sigsend, raise
    User = 0,
    /// sent by kernel from somewhere
    Kernel = 0x80,
    /// 通过sigqueue发送
    Queue = -1,
    /// 定时器过期时发送
    Timer = -2,
    /// 当实时消息队列的状态发生改变时发送
    Mesgq = -3,
    /// 当异步IO完成时发送
    AsyncIO = -4,
    /// sent by queued SIGIO
    SigIO = -5,
}

impl SigCode {
    /// 为SigCode这个枚举类型实现从i32转换到枚举类型的转换函数
    #[allow(dead_code)]
    pub fn from_i32(x: i32) -> SigCode {
        match x {
            0 => Self::User,
            0x80 => Self::Kernel,
            -1 => Self::Queue,
            -2 => Self::Timer,
            -3 => Self::Mesgq,
            -4 => Self::AsyncIO,
            -5 => Self::SigIO,
            _ => panic!("signal code not valid"),
        }
    }
}
