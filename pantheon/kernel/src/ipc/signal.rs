use alloc::collections::VecDeque;

use log::{debug, error, info};
use nix::{
    KSigAction, MContext, SAFlags, SaHandlerType, SigAction, SigInfo, SigMask, Signal, SignalStack,
    UContext, UserSigInfo, SIG_NUM,
};
use trap::ctx::{TrapContext, UserContext};
use utlis::errno::Errno;

use crate::{
    kmm::copyout,
    syscall::user_access::UserBufferWriter,
    task::{
        exit::terminate_all_tasks,
        processor::{take_current_task, take_current_trap_cx},
    },
};

// pub struct SignalContext {
//     pub blocked_sigs: SigMask,
//     pub user_context: UserContext,
// }

// Pushing the signal processing context onto the stack.
// [man7: 关于 signal context 的要求](https://man7.org/linux/man-pages/man7/signal.7.html)
#[derive(Debug, Clone)]
#[repr(C)]
pub struct SignalContext {
    pub context: TrapContext,
    pub mask: SigMask,
}

impl SignalContext {
    pub fn from_another(cx: &TrapContext, mask: SigMask) -> Self {
        SignalContext {
            context: cx.clone(),
            mask: mask.clone(),
        }
    }
}

pub struct PendingSigs {
    pub signal: SigMask,
    pub sigs_queue: VecDeque<SigInfo>,
}

impl PendingSigs {
    pub fn new() -> Self {
        Self {
            sigs_queue: VecDeque::new(),
            signal: SigMask::empty(),
        }
    }
    pub fn pop(&mut self) -> Option<SigInfo> {
        if let Some(siginfo) = self.sigs_queue.pop_front() {
            self.signal.sub(siginfo.si_signo as u32);
            Some(siginfo)
        } else {
            None
        }
    }
    pub fn push(&mut self, siginfo: SigInfo) {
        self.sigs_queue.push_back(siginfo);
    }

    pub fn check_same(&mut self, siginfo: SigInfo) -> bool {
        if self.signal.if_contains(siginfo.si_signo as u32) {
            return false;
        } else {
            self.signal.add(siginfo.si_signo as u32);
        }
        true
    }

    pub fn is_empty(&self) -> bool {
        self.sigs_queue.is_empty()
    }

    pub fn total_len(&self) -> usize {
        self.sigs_queue.len()
    }
}

pub struct SigActions {
    pub sigactions: [KSigAction; SIG_NUM],
}

impl SigActions {
    pub fn new() -> Self {
        let sigactions: [KSigAction; SIG_NUM] =
            core::array::from_fn(|signo| KSigAction::new(Signal::from(signo + 1)));
        Self { sigactions }
    }

    pub fn get(&self, signo: usize) -> Option<&KSigAction> {
        if signo < SIG_NUM {
            Some(&self.sigactions[signo])
        } else {
            None
        }
    }

    pub fn set_sigaction(&mut self, signo: usize, sigaction: KSigAction) {
        if signo < SIG_NUM {
            self.sigactions[signo] = sigaction;
        }
    }
}

extern "C" {
    fn user_sigreturn();
}

pub fn check_signal() -> Option<(SigInfo, SigAction, SigMask)> {
    let task = take_current_task();
    if task.pending_signals.lock().is_empty() {
        return None;
    }
    let total_len = task.pending_signals.lock().total_len();
    let mut cnt = 0;
    while cnt < total_len {
        let mut pending_sig = task.pending_signals.lock();
        let siginfo = pending_sig.pop().unwrap();
        let sig_handler = task.sig_actions_mut();
        let signo = siginfo.si_signo;
        cnt += 1;
        if signo as usize != Signal::SIGKILL.into()
            && signo as usize != Signal::SIGSTOP.into()
            && task.sig_mask_mut().if_contains(signo as u32)
        {
            info!("[check_signal] sig {} has been blocked", signo);
            if pending_sig.check_same(siginfo) {
                pending_sig.push(siginfo);
            }
            continue;
        }
        info!("[check_signal] find a unblocked signal {:x}", signo);
        let sig_action = sig_handler.get(signo as usize);
        let action_type = sig_action.unwrap().clone().sa_type;
        match action_type {
            SaHandlerType::Ignore => {}
            SaHandlerType::Default => handle_default(signo),
            SaHandlerType::Customized { handler } => {
                let trap_cx = take_current_trap_cx();
                let old_sigmask = task.sig_mask().clone();
                // let old = task.sig_mask_mut();

                if !sig_action
                    .unwrap()
                    .sig_action
                    .sa_flags
                    .contains(SAFlags::SA_NODEFER)
                {
                    task.sig_mask_mut().add(signo as u32);
                }
                task.sig_mask_mut()
                    .add_other(sig_action.unwrap().clone().sig_action.sa_mask);

                info!("handle signal , siginfo: {:?}", siginfo);

                let sig_context = SignalContext::from_another(trap_cx, old_sigmask);

                let memory_set = task.memory_set.lock();
                let token = memory_set.token();
                drop(memory_set);
                // save_context(old);
                // todo add update trap_cx.set_sigcontext()

                trap_cx.x[2] -= core::mem::size_of::<UContext>(); // sp -= sizeof(ucontext)
                let ucontext_ptr = trap_cx.sp();
                trap_cx.x[2] -= core::mem::size_of::<UserSigInfo>(); // sp -= sizeof(siginfo)
                let siginfo_ptr = trap_cx.sp();

                // a0
                trap_cx.set_a0(signo as usize);
                // a1 (args1 = siginfo)
                trap_cx.set_a1(siginfo_ptr);
                // a2 (args2 = ucontext)
                trap_cx.set_a2(ucontext_ptr);
                let mut ucontext = UContext::empty();
                ucontext.uc_mcontext.greps[1] = trap_cx.sepc; // pc
                copyout(token, ucontext_ptr as *mut UContext, &ucontext);

                // sp -= sizeof(sigcontext)
                trap_cx.x[2] -= core::mem::size_of::<SignalContext>();
                let sig_context_ptr = trap_cx.sp() as *mut SignalContext;
                copyout(token, sig_context_ptr, &sig_context);
                // ra
                trap_cx.set_ra(user_sigreturn as usize);
                // sepc
                trap_cx.sepc = handler;
            }
            SaHandlerType::Error => {
                unimplemented!()
            }
        }
    }

    None
}

fn save_context(blocked_sigs: &mut SigMask) {
    // let signal_context =
    // UserContext::from_trap_context(take_current_task().trap_context());
    let task = take_current_task();
    let cx = take_current_trap_cx();
    let mut ucx = UContext::empty();
    ucx.uc_mcontext.set_greps(cx.x);
    task.set_signal_context(ucx);
}

pub fn handle_default(signo: i32) {
    let sig: Signal = signo.into();
    match sig {
        Signal::INVALID => {
            error!("attempting to handler an Invalid");
        }
        Signal::SIGHUP => sig_terminate(sig.clone()),
        Signal::SIGINT => sig_terminate(sig.clone()),
        Signal::SIGQUIT => sig_terminate_dump(sig.clone()),
        Signal::SIGILL => sig_terminate_dump(sig.clone()),
        Signal::SIGTRAP => sig_terminate_dump(sig.clone()),
        Signal::SIGABRT => sig_terminate_dump(sig.clone()),
        Signal::SIGBUS => sig_terminate_dump(sig.clone()),
        Signal::SIGFPE => sig_terminate_dump(sig.clone()),
        Signal::SIGKILL => sig_terminate(sig.clone()),
        Signal::SIGUSR1 => sig_terminate(sig.clone()),
        Signal::SIGSEGV => sig_terminate_dump(sig.clone()),
        Signal::SIGUSR2 => sig_terminate(sig.clone()),
        Signal::SIGPIPE => sig_terminate(sig.clone()),
        Signal::SIGALRM => sig_terminate(sig.clone()),
        Signal::SIGTERM => sig_terminate(sig.clone()),
        Signal::SIGSTKFLT => sig_terminate(sig.clone()),
        Signal::SIGCHLD => sig_ignore(sig.clone()),
        Signal::SIGCONT => sig_continue(sig.clone()),
        Signal::SIGSTOP => sig_stop(sig.clone()),
        Signal::SIGTSTP => sig_stop(sig.clone()),
        Signal::SIGTTIN => sig_stop(sig.clone()),
        Signal::SIGTTOU => sig_stop(sig.clone()),
        Signal::SIGURG => sig_ignore(sig.clone()),
        Signal::SIGXCPU => sig_terminate_dump(sig.clone()),
        Signal::SIGXFSZ => sig_terminate_dump(sig.clone()),
        Signal::SIGVTALRM => sig_terminate(sig.clone()),
        Signal::SIGPROF => sig_terminate(sig.clone()),
        Signal::SIGWINCH => sig_ignore(sig.clone()),
        Signal::SIGIO => sig_terminate(sig.clone()),
        Signal::SIGPWR => sig_terminate(sig.clone()),
        Signal::SIGSYS => sig_terminate(sig.clone()),
        Signal::SIGTIMER => sig_terminate(sig.clone()),
        Signal::SIGRTMAX => sig_terminate(sig.clone()),
    }
}

/// 信号默认处理函数——终止进程
fn sig_terminate(sig: Signal) {
    terminate_all_tasks();
}

/// 信号默认处理函数——终止进程并生成 core dump
fn sig_terminate_dump(sig: Signal) {
    unimplemented!()
}

/// 信号默认处理函数——暂停进程
fn sig_stop(sig: Signal) {
    unimplemented!()
}

/// 信号默认处理函数——继续进程
fn sig_continue(sig: Signal) {
    unimplemented!()
}

/// 信号默认处理函数——忽略
fn sig_ignore(_sig: Signal) {
    return;
}

pub fn copy_to_user<T>(dst: *mut T, src: &T) -> Result<(), Errno> {
    let src_slice = unsafe {
        core::slice::from_raw_parts(src as *const T as *const u8, core::mem::size_of::<T>())
    };

    let buffer = UserBufferWriter::new(dst as *mut T, core::mem::size_of::<T>())?
        .copy_to_user(&src_slice, 0);
    Ok(())
}
