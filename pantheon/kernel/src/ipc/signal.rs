use alloc::collections::VecDeque;

use log::{debug, info};
use nix::{ActionType, SigAction, SigInfo, SigMask, Signal, SIG_NUM};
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

pub struct SignalQueue {
    pub blocked_sigs: SigMask,
    pub sig_handlers: SigHandlerManager,
}

pub struct SigHandlerManager {
    pub sigactions: [SigAction; SIG_NUM],
}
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
    pub fn send_signal(&mut self, sig: Signal) {
        self.sigs_queue.push_back(SigInfo {
            si_signo: sig as i32,
            si_errno: 0,
            si_code: 0,
            si_trapno: 0,
            si_pid: 0,
            si_uid: 0,
            si_status: 0,
            si_utime: 0,
            si_stime: 0,
        });
    }
}
impl SignalQueue {
    pub fn new() -> Self {
        Self {
            // pending_sigs: PendingSigs::new(),
            blocked_sigs: SigMask::from_bits(0).unwrap(),
            sig_handlers: SigHandlerManager::new(),
        }
    }
}

impl PendingSigs {
    pub fn check_same(&mut self, siginfo: SigInfo) -> bool {
        if self.bitmap.if_contains(siginfo.si_signo as u32) {
            return false;
        } else {
            self.bitmap.add(siginfo.si_signo as u32);
        }
        true
    }
}

impl SigHandlerManager {
    pub fn new() -> Self {
        let sigactions: [SigAction; SIG_NUM] =
            core::array::from_fn(|signo| SigAction::new(Signal::from((signo + 1) as u32)));
        Self { sigactions }
    }

    pub fn get(&self, signo: usize) -> Option<&SigAction> {
        if signo < SIG_NUM {
            Some(&self.sigactions[signo])
        } else {
            None
        }
    }

    pub fn set_sigaction(&mut self, signo: usize, sigaction: SigAction) {
        if signo < SIG_NUM {
            self.sigactions[signo] = sigaction;
        }
    }
}

pub fn check_signal() -> Option<(SigInfo, SigAction, SigMask)> {
    let task = take_current_task();
    if task.signals.lock().sigs_queue.is_empty() {
        return None;
    }
    let total_len = task.signals.lock().sigs_queue.len();
    let mut cnt = 0;
    while cnt < total_len {
        let mut pendingsig = task.signals.lock();
        let signo = pendingsig.pop().unwrap();
        let sig_handler = task.sig_handler_mut();
        cnt += 1;
        if signo.si_signo != 9
            && signo.si_signo != 19
            && task.sig_mask_mut().if_contains(signo.si_signo as u32)
        {
            info!("[check_signal] sig {} has been blocked", signo.si_signo);
            if pendingsig.check_same(signo) {
                pendingsig.sigs_queue.push_back(signo);
            }
            continue;
        }
        info!(
            "[check_signal] find a unblocked signal {:x}",
            signo.si_signo
        );
        let sig_action = sig_handler.get(signo.si_signo as usize);
        let action_type = sig_action.unwrap().clone().sa_type;
        match action_type {
            ActionType::Ignore => {}
            ActionType::Kill => {
                terminate_all_tasks();
                continue;
            }
            ActionType::Resume => {
                resume_task();
                continue;
            }
            ActionType::Suspend => {
                stop_task();
                continue;
            }
            ActionType::User { entry } => {
                let old_blocked_sigs = task.sig_mask_mut();
                task.sig_mask_mut().add(signo.si_signo as u32);
                *old_blocked_sigs |= sig_action.unwrap().clone().sa_mask;

                info!("handle signal {:?}", signo);

                info!("find a sig {:?}", signo.si_signo);
                save_context_for_sig_handler();

                take_current_trap_cx().sepc = sig_handler.sigactions[signo.si_signo as usize]
                    .sa_handler as *const usize
                    as usize;
                // a0
                take_current_trap_cx().x[10] = signo.si_signo as usize;
            }
        }
    }

    None
}

pub fn current_add_signal(signal: Signal) {
    let task = take_current_task();
    task.signals.lock().send_signal(signal);
}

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
