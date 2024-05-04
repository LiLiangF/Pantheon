use alloc::collections::VecDeque;

use log::{debug, info};
use nix::{SigAction, SigInfo, SigMask, Signal, SIG_NUM};
use trap::ctx::UserContext;

use crate::task::processor::{take_current_task, take_current_thread, take_current_trap_cx};

pub struct SignalContext {
    pub blocked_sigs: SigMask,
    pub user_context: UserContext,
}

pub struct SignalQueue {
    pub sig_queue: VecDeque<SigInfo>,
    pub blocked_sigs: SigMask,
}

#[derive(Clone, Copy)]
pub struct SigActionKernel {
    pub sig_action: SigAction,
    pub is_user_defined: bool,
}

pub struct SigHandlerManager {
    pub sigactions: [SigActionKernel; SIG_NUM],
}

impl SignalQueue {
    pub fn new() -> Self {
        Self {
            sig_queue: VecDeque::new(),
            blocked_sigs: SigMask::from_bits(0).unwrap(),
        }
    }
    pub fn send_signal(&mut self, sig: Signal) {
        self.sig_queue.push_back(SigInfo {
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

impl SigActionKernel {
    pub fn new(is_user_defined: bool) -> Self {
        Self {
            is_user_defined,
            sig_action: SigAction::new(),
        }
    }
}

impl SigHandlerManager {
    pub fn new() -> Self {
        let mut sigactions: [SigActionKernel; SIG_NUM] =
            core::array::from_fn(|_| SigActionKernel::new(false));
        Self { sigactions }
    }

    pub fn get(&self, signo: usize) -> Option<&SigActionKernel> {
        if signo < SIG_NUM {
            Some(&self.sigactions[signo])
        } else {
            None
        }
    }

    pub fn set_sigaction(&mut self, signo: usize, sigaction: SigActionKernel) {
        if signo < SIG_NUM {
            self.sigactions[signo] = sigaction;
        }
    }
}

pub fn current_add_signal(signal: Signal) {
    let task = take_current_task();
    let mut task_inner = task.lock();
    task_inner.signals.send_signal(signal);
}

pub fn check_signal_for_current_process() {
    loop {
        if let Some((sig_info, sig_action)) = take_current_task().inner_handler(|proc| {
            if proc.signals.sig_queue.is_empty() {
                return None;
            }
            let sig_info = proc.signals.sig_queue.pop_front().unwrap();

            debug!("find a sig {:?}", sig_info.si_signo);

            let signo = sig_info.si_signo;

            let signo_shift = SigMask::from_bits(1 << sig_info.si_signo).unwrap();

            if proc.signals.blocked_sigs.contains(signo_shift) {
                return None;
            }

            save_context_for_sig_handler(proc.signals.blocked_sigs);

            proc.signals.blocked_sigs |= signo_shift;
            // TODO: only use the first element now
            let mask = proc.sig_handler.lock().sigactions[sig_info.si_signo as usize]
                .sig_action
                .sa_mask;
            proc.signals.blocked_sigs |= mask;

            Some((sig_info, proc.sig_handler.lock().sigactions[signo as usize]))
        }) {
            // Note that serveral sig handlers may be executed at the same time by different
            // threads since we don't hold the process inner lock
            handle_signal(sig_info.si_signo as usize, sig_action);
        } else {
            break;
        }
    }
}

fn save_context_for_sig_handler(blocked_sigs: SigMask) {
    let signal_context = SignalContext {
        blocked_sigs,
        user_context: UserContext::from_trap_context(take_current_thread().trap_context_ref()),
    };
    take_current_thread().set_signal_context(signal_context);
}

pub fn handle_signal(signo: usize, sig_action: SigActionKernel) {
    debug!("handle signal {:?}", signo);
    if sig_action.is_user_defined {
        take_current_trap_cx().sepc = sig_action.sig_action.sa_handler as *const usize as usize;
        // a0
        take_current_trap_cx().x[10] = signo;
        if sig_action.sig_action.sa_restorer != 0 {
            // ra
            take_current_trap_cx().x[1] = sig_action.sig_action.sa_restorer;
        }
    } else {
        // Just in kernel mode
        // TODO: change to async
        let handler: fn(usize) = unsafe {
            core::mem::transmute::<*const (), fn(usize)>(
                sig_action.sig_action.sa_handler as *const (),
            )
        };
        info!("111");
        // handler(signo);
    }
    // current_trap_cx().sepc = sigaction_handler_wrapper as *const u8 as usize;
    // // a0
    // current_trap_cx().user_x[10] = sig_handler;
    // // a1
    // current_trap_cx().user_x[11] = signo;
}
