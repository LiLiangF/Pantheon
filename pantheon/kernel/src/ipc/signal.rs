use alloc::collections::VecDeque;

use log::{debug, info};
use nix::{KSigAction, SigAction, SigInfo, SigMask, SigactionType, Signal, SIG_NUM};
use trap::ctx::UserContext;

use crate::task::{
    exit::terminate_all_tasks,
    processor::{take_current_task, take_current_trap_cx},
};

pub struct SignalContext {
    pub blocked_sigs: SigMask,
    pub user_context: UserContext,
}

pub struct PendingSigs {
    pub sigs_queue: VecDeque<SigInfo>,
    pub bitmap: SigMask,
}

// pub struct SignalQueue {
//     pub blocked_sigs: SigMask,
//     pub sig_handlers: SigActionVec,
// }

impl PendingSigs {
    pub fn new() -> Self {
        Self {
            sigs_queue: VecDeque::new(),
            bitmap: SigMask::empty(),
        }
    }
    pub fn pop(&mut self) -> Option<SigInfo> {
        if let Some(siginfo) = self.sigs_queue.pop_front() {
            self.bitmap.sub(siginfo.si_signo as u32);
            Some(siginfo)
        } else {
            None
        }
    }
    pub fn push(&mut self, siginfo: SigInfo) {
        self.sigs_queue.push_back(siginfo);
    }
    pub fn check_same(&mut self, siginfo: SigInfo) -> bool {
        if self.bitmap.if_contains(siginfo.si_signo as u32) {
            return false;
        } else {
            self.bitmap.add(siginfo.si_signo as u32);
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
// impl SignalQueue {
//     pub fn new() -> Self {
//         Self {
//             // pending_sigs: PendingSigs::new(),
//             blocked_sigs: SigMask::from_bits(0).unwrap(),
//             sig_handlers: SigHandlerManager::new(),
//         }
//     }
// }
pub struct SigActions {
    pub sigactions: [KSigAction; SIG_NUM],
}

impl SigActions {
    pub fn new() -> Self {
        let sigactions: [KSigAction; SIG_NUM] =
            core::array::from_fn(|signo| KSigAction::new(Signal::from((signo + 1) as u32)));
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
        cnt += 1;
        if siginfo.si_signo != Signal::SIGKILL.into()
            && siginfo.si_signo != Signal::SIGSTOP.into()
            && task.sig_mask_mut().if_contains(siginfo.si_signo as u32)
        {
            info!("[check_signal] sig {} has been blocked", siginfo.si_signo);
            if pending_sig.check_same(siginfo) {
                pending_sig.push(siginfo);
            }
            continue;
        }
        info!(
            "[check_signal] find a unblocked signal {:x}",
            siginfo.si_signo
        );
        let sig_action = sig_handler.get(siginfo.si_signo as usize);
        let action_type = sig_action.unwrap().clone().sa_type;
        match action_type {
            SigactionType::Ignore => {}
            SigactionType::Kill => {
                terminate_all_tasks();
                continue;
            }
            SigactionType::Resume => {
                resume_task();
                continue;
            }
            SigactionType::Suspend => {
                stop_task();
                continue;
            }
            SigactionType::Customized { handler } => {
                let old_blocked_sigs = task.sig_mask_mut();
                task.sig_mask_mut().add(siginfo.si_signo as u32);
                *old_blocked_sigs |= sig_action.unwrap().clone().sig_action.sa_mask;

                info!("handle signal {:?}", siginfo);

                // info!("find a sig {:?}", siginfo.si_signo);
                save_context_for_sig_handler();

                take_current_trap_cx().sepc = sig_handler.sigactions[siginfo.si_signo as usize]
                    .sig_action
                    .sa_handler as *const usize
                    as usize;
                // a0
                take_current_trap_cx().x[10] = siginfo.si_signo as usize;
            }
        }
    }

    None
}

// pub fn current_add_signal(signal: Signal) {
//     let task = take_current_task();
//     task.pending_signals.lock().push(signal);
// }

fn save_context_for_sig_handler() {
    let signal_context = UserContext::from_trap_context(take_current_task().trap_context());
    take_current_task().set_signal_context(signal_context);
}

pub fn resume_task() {
    log::info!("resume_task");
}

pub fn stop_task() {
    log::info!("stop_task");
}
