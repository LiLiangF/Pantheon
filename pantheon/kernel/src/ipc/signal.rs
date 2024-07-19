use alloc::{collections::VecDeque, sync::Arc, task::Wake, vec::Vec};
use core::{
    alloc::Layout,
    clone,
    future::Future,
    pin::Pin,
    ptr,
    task::{Context, Poll, Waker},
};

use log::{debug, error, info, trace};
use nix::{
    KSigAction, MContext, SAFlags, SaHandlerType, SigAction, SigInfo, SigMask, Signal, SignalStack,
    UContext, UserSigInfo, SIG_NUM,
};
use trap::ctx::TrapContext;
use utils::errno::Result;

use crate::{
    kmm::{check_mut_slice, copyout},
    syscall::user_access::UserBufferWriter,
    task::{
        exit::terminate_all_tasks,
        processor::{current_user_token, take_current_task, take_current_trap_cx},
        task::Task,
    },
};

// pub struct SignalContext {
//     pub blocked_sigs: SigMask,
//     pub user_context: UserContext,
// }

// Pushing the signal processing context onto the stack.
// [man7: 关于 signal context 的要求](https://man7.org/linux/man-pages/man7/signal.7.html)
#[derive(Debug, Clone, Copy)]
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
    pub waker: Option<Waker>,
    pub should_wake: SigMask,
}

impl PendingSigs {
    pub fn new() -> Self {
        Self {
            sigs_queue: VecDeque::new(),
            signal: SigMask::empty(),
            waker: None,
            should_wake: SigMask::empty(),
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

    #[inline]
    pub fn set_waker(&mut self, waker: Option<Waker>) {
        self.waker = waker;
    }

    pub fn push_with_check(&mut self, siginfo: SigInfo) {
        if self.signal.if_contains(siginfo.si_signo as u32) {
            return;
        } else {
            self.signal.add(siginfo.si_signo as u32);
            self.push(siginfo);
        }
        if let Some(waker) = self.waker.as_ref() {
            waker.wake_by_ref();
        }
    }

    #[inline]
    pub fn has_expect_signals(&self, expect: SigMask) -> bool {
        !(expect & self.signal).is_empty()
    }

    #[inline]
    pub fn has_expect_signal(&self, expect: Vec<Signal>) -> Option<SigInfo> {
        for signal in expect {
            if self.signal.if_contains(signal as u32) {
                return Some(
                    self.sigs_queue
                        .iter()
                        .find(|si| si.si_signo == signal as i32)
                        .unwrap()
                        .clone(),
                );
            }
        }
        return None;
    }

    pub fn is_empty(&self) -> bool {
        self.sigs_queue.is_empty()
    }

    pub fn total_len(&self) -> usize {
        self.sigs_queue.len()
    }

    pub fn dequeue_except(&mut self, except: SigMask) -> Option<SigInfo> {
        let x = self.signal & except;
        if x.is_empty() {
            return None;
        }
        for i in 0..self.sigs_queue.len() {
            let sig = self.sigs_queue[i].si_signo;
            if x.if_contains(sig as u32) {
                self.signal.sub(sig as u32);
                return self.sigs_queue.remove(i);
            }
        }
        error!("[dequeue_except] I suppose it won't go here");
        None
    }
}
#[derive(Debug, Clone, Copy)]
#[repr(C)]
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

pub fn check_signal() -> Result {
    let task = take_current_task();
    if task.pending_signals.lock().is_empty() {
        return Ok(0);
    }
    let total_len = task.pending_signals.lock().total_len();
    let mut cnt = 0;
    while cnt < total_len {
        let mut pending_sig = task.pending_signals.lock();
        let siginfo = pending_sig.pop().unwrap();
        let sig_handler = task.sigactions.lock();
        let signo = siginfo.si_signo;
        trace!("[check_signal] find a signal {}", signo);
        cnt += 1;
        if Signal::from(signo) != Signal::SIGKILL
            && Signal::from(signo) != Signal::SIGSTOP
            && task.sig_mask().if_contains(signo as u32)
        {
            info!("[check_signal] sig {} has been blocked", signo);
            pending_sig.push_with_check(siginfo);
            continue;
        }

        let ksig_action = sig_handler.get(signo as usize).unwrap().clone();
        let action_type = ksig_action.sa_type;
        match action_type {
            SaHandlerType::Ignore => {}
            SaHandlerType::Default => handle_default(signo),
            SaHandlerType::Customized { handler } => {
                let old_sigmask = task.sig_mask().clone();

                if !ksig_action
                    .sig_action
                    .sa_flags
                    .contains(SAFlags::SA_NODEFER)
                {
                    task.sig_mask_mut().add(signo as u32);
                }
                task.sig_mask_mut()
                    .add_other(ksig_action.sig_action.sa_mask);

                info!("handle signal , siginfo: {:?}", siginfo);
                let trap_cx = task.trap_context_mut();

                // let mut sig_context = SignalContext::from_another(trap_cx, old_sigmask);
                trap_cx.freg.encounter_signal();
                let sigstack = task.sig_stack_mut().take();
                let stack_top = trap_cx.sp();
                let ucontext_sz = Layout::new::<UContext>().pad_to_align().size();
                // let sigcontext_sz = core::mem::size_of::<SignalContext>();
                let ucontext_ptr = stack_top - ucontext_sz;
                task.set_sig_ucontext_ptr(ucontext_ptr);
                // trap_cx.sub_sp(core::mem::size_of::<UserSigInfo>()); // sp -= sizeof(siginfo)
                // let siginfo_ptr = ucontext_ptr - core::mem::size_of::<UserSigInfo>(); //
                // unknown to add let sigcontext_ptr = siginfo_ptr -
                // sigcontext_sz;
                let mut ucontext = UContext::create(old_sigmask, sigstack);
                ucontext.uc_mcontext.greps = trap_cx.x;
                ucontext.uc_mcontext.sepc = trap_cx.sepc;
                let mut user_writer =
                    UserBufferWriter::new(ucontext_ptr as *mut UContext, ucontext_sz)?;
                user_writer.copy_one_to_user(&ucontext, 0)?;
                // let mut user_writer_sigcontext =
                //     UserBufferWriter::new(sigcontext_ptr as *mut SignalContext,
                // sigcontext_sz)?; user_writer_sigcontext.copy_one_to_user(&
                // sig_context, 0)?; sp -= sizeof(sigcontext)
                // trap_cx.sub_sp(core::mem::size_of::<SignalContext>());
                // let sig_context_ptr = trap_cx.sp();
                // can not use ptr::write
                // copyout(token, sig_context_ptr as *mut SignalContext, &sig_context);
                // unsafe { ptr::write(sig_context_ptr as *mut SignalContext, sig_context) }

                trap_cx.update_sig_context(
                    signo as usize,
                    // siginfo_ptr,
                    ucontext_ptr,
                    user_sigreturn as usize,
                    handler,
                );
            }
            SaHandlerType::Error => {
                unimplemented!()
            }
        }
    }
    Ok(0)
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
        // Signal::SIGCANCEL => sig_terminate(sig.clone()),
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

/// wait for signals and don't need siginfo as return value
// pub struct WaitExpectSignals<'a> {
//     task: &'a Arc<Task>,
//     expect: SigMask,
//     set_waker: bool,
// }

// impl<'a> WaitExpectSignals<'a> {
//     pub fn new(task: &'a Arc<Task>, expect: SigMask) -> Self {
//         Self {
//             task,
//             expect,
//             set_waker: false,
//         }
//     }
// }

// impl<'a> Future for WaitExpectSignals<'a> {
//     type Output = ();
//     fn poll(self: Pin<&mut Self>, cx: &mut Context) -> Poll<Self::Output> {
//         if !self.set_waker {
//             self.task
//                 .pending_signals
//                 .lock()
//                 .set_waker(Some(cx.waker().clone()));
//         };
//         // self.task
//         //     .with_mut_sig_pending(|pending| -> Poll<Self::Output> {
//         //         match pending.has_expect_signals(self.expect) {
//         //             true => {
//         //                 pending.set_waker(None);
//         //                 Poll::Ready(())
//         //             }
//         //             false => Poll::Pending,
//         //         }
//         //     })
//         let mut pending = self.task.pending_signals.lock();
//         if pending.has_expect_signals(self.expect) {
//             pending.set_waker(None);
//             Poll::Ready(())
//         } else {
//             Poll::Pending
//         }
//     }
// }

// /// wait for a signal and need the siginfo of the expected signal
// pub struct WaitExpectSignal<'a> {
//     task: &'a Arc<Task>,
//     expect: Signal,
//     set_waker: bool,
// }

// impl<'a> WaitExpectSignal<'a> {
//     pub fn new(task: &'a Arc<Task>, expect: Signal) -> Self {
//         Self {
//             task,
//             expect,
//             set_waker: false,
//         }
//     }
// }

// impl<'a> Future for WaitExpectSignal<'a> {
//     type Output = SigInfo;
//     fn poll(mut self: Pin<&mut Self>, cx: &mut Context) -> Poll<Self::Output>
// {         if !self.set_waker {
//             self.task
//                 .pending_signals
//                 .lock()
//                 .set_waker(Some(cx.waker().clone()));
//             self.set_waker = true;
//             // Poll::Pending
//         };

//         let mut pending = self.task.pending_signals.lock();
//         if let Some(siginfo) = pending.has_expect_signal(self.expect) {
//             pending.set_waker(None);
//             Poll::Ready(siginfo)
//         } else {
//             Poll::Pending
//         }
//     }
// }

impl Task {
    pub fn set_wake_up_signal(&self, except: SigMask) {
        // debug_assert!(self.is_interruptable());
        self.pending_signals.lock().should_wake = except;
    }
}
/// wait for a signal and need the siginfo of the expected signal
pub struct WaitExpectSignal<'a> {
    task: &'a Arc<Task>,
    expect: Vec<Signal>,
    set_waker: bool,
}

impl<'a> WaitExpectSignal<'a> {
    pub fn new(task: &'a Arc<Task>, expect: Vec<Signal>) -> Self {
        Self {
            task,
            expect,
            set_waker: false,
        }
    }
}

impl<'a> Future for WaitExpectSignal<'a> {
    type Output = SigInfo;
    fn poll(mut self: Pin<&mut Self>, cx: &mut Context) -> Poll<Self::Output> {
        if !self.set_waker {
            self.task
                .pending_signals
                .lock()
                .set_waker(Some(cx.waker().clone()));
            self.set_waker = true;
            return Poll::Pending;
        };

        let mut pending = self.task.pending_signals.lock();
        let expect = self.expect.clone();
        if let Some(siginfo) = pending.has_expect_signal(expect) {
            pending.set_waker(None);
            Poll::Ready(siginfo)
        } else {
            Poll::Pending
        }
    }
}
