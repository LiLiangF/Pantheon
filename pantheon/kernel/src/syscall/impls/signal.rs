use config::INIT_PROCESS;
use log::{debug, info, trace};
use nix::{
    KSigAction, MaskFlags, OtherInfo, SAFlags, SaHandlerType, SigAction, SigCode, SigInfo, SigMask,
    SigSet, Signal, UContext, UserSigInfo, MAX_SIGNUM, SIG_DFL, SIG_ERR, SIG_IGN, SIG_NUM,
};
use utils::{
    async_utils::suspend_now,
    errno::{Errno, Result},
};

use crate::{
    ipc::signal::SignalContext, kmm::{check_const_slice, check_mut_slice}, return_errno, syscall::Syscall, task::{
        manager::{TaskManager, PROCESS_GROUP_MANAGER, TASK_MANAGER},
        processor::{current_user_token, take_current_task, take_current_trap_cx},
    }
};
impl Syscall<'_> {
    // sigaction 134
    pub fn sys_sigaction(
        &self,
        signum: isize,
        act: *const SigAction,
        oldact: *mut SigAction,
    ) -> Result {
        info!(
            "[sys_sigaction]: signum {}, new act ptr {:#x}, old act ptr {:#x}, act size {}",
            signum,
            act as usize,
            oldact as usize,
            core::mem::size_of::<SigAction>()
        );
        let task = self.task;
        let signum = signum as i32;

        // signum 超出范围, 返回错误
        if signum > MAX_SIGNUM as i32
            || signum == Signal::SIGKILL as i32
            || signum == Signal::SIGSTOP as i32
        {
            return Err(Errno::EINVAL);
        }
        if oldact as usize != 0 {
            let sigactions = task.sigactions.lock();
            let old_action = sigactions.get(signum as usize).unwrap();
            unsafe {
                match old_action.sa_type {
                    SaHandlerType::Customized { handler } => {
                        oldact.copy_from(&old_action.sig_action as *const SigAction, 1);
                    }
                    _ => {
                        let mut action = old_action.sig_action;
                        action.sa_handler = SIG_DFL;
                        oldact.copy_from(&action as *const SigAction, 1);
                    }
                }
                // oldact.copy_from(&old_action.sig_action as *const SigAction, 1);
                info!("[sys_sigaction]: sig {}, get old sig handler {:#x}, sa_mask {:#x}, sa_flags: {:#x}", signum, (*oldact).sa_handler as *const usize as usize, (*oldact).sa_mask, (*oldact).sa_flags);
            }
        }
        // 当 sigaction 存在时,  在 pcb 中注册给定的 signaction
        if act as usize != 0 {
            let mut sigaction = unsafe { *act };

            let new_sigaction = match sigaction.sa_handler {
                SIG_DFL => KSigAction::new(Signal::from(signum as i32)),
                SIG_IGN => {
                    let actype = SaHandlerType::Ignore;
                    sigaction.sa_handler = SIG_DFL;
                    KSigAction {
                        sa_type: actype,
                        sig_action: sigaction,
                    }
                }
                handler => {
                    let actype = SaHandlerType::Customized { handler };
                    KSigAction {
                        sa_type: actype,
                        sig_action: sigaction,
                    }
                }
            };
            // if println will block on
            // trace!(
            //     "[sys_sigaction]: sig {}, set new sig handler {:#x}, sa_mask {:?},
            // sa_flags: {:#x}, sa_restorer: {:#x}",     signum,
            // new_sigaction.sig_action.sa_handler as *const usize as usize,
            // new_sigaction.sig_action.sa_mask, new_sigaction.sig_action.sa_flags,
            // new_sigaction.sig_action.sa_restorer, );
            // warning
            // task.set_sigaction(signum as usize, new_sigaction);
            task.sigactions
                .lock()
                .set_sigaction(signum as usize, new_sigaction);
        }

        Ok(0)
    }

    // sigprocmask 135
    pub fn sys_sigprocmask(
        &self,
        how: usize,
        set: *const usize,
        old_set: *mut SigSet,
        _sigsetsize: usize,
    ) -> Result {
        info!(
            "[sys_sigprocmask] how {} set {:#x}, old_set {:#x}, sigsetsize {}",
            how,
            unsafe { *set },
            old_set as usize,
            _sigsetsize
        );
        let task = self.task;
        if old_set as usize != 0 {
            unsafe {
                *old_set = *task.sig_mask();
            }
        }
        if set as usize != 0 {
            let new_set = unsafe { SigMask::from_bits(*set as usize).ok_or(Errno::EINVAL)? };

            // trace!(
            //     "[sys_sigprocmask](how {} new_set: {:?},old_set: {:?})",
            //     how, new_set, old_set
            // );
            let how = MaskFlags::from_how(how);
            match how {
                MaskFlags::SIG_BLOCK => *task.sig_mask_mut() |= new_set,
                MaskFlags::SIG_UNBLOCK => *task.sig_mask_mut() &= !new_set,
                MaskFlags::SIG_SETMASK => *task.sig_mask_mut() = new_set,
                _ => panic!("ENOSYS"),
            }
        }

        Ok(0)
    }

    /// kill 129
    /// if pid = 0 add process group and send signal to every process in group

    pub fn sys_kill(&self, pid: isize, signal: u32) -> Result {
        info!("[sys_kill] send signal {} to proc {}", signal, pid);
        if signal == 0 {
            return Ok(0);
        }
        // let signal = 1 << (signal - 1);
        match pid {
            0 => {
                let current_pid = self.task.get_taskid();
                if let Some(task) = TASK_MANAGER.get(current_pid) {
                    let pgid = task.get_pgid();
                    let vec = PROCESS_GROUP_MANAGER.get_group_by_pgid(pgid);
                    let len = vec.len();
                    for id in vec {
                        debug!("[sys_kill] pid {} in pgid {}", id, pgid);
                        if id == current_pid {
                            continue;
                        }

                        if let Some(proc) = TASK_MANAGER.get(id) {
                            debug!("send signal {} to proc {} in pgid {} ", signal, id, pgid);
                            if proc.is_group_leader() && signal != 0 {
                                let siginfo = SigInfo {
                                    si_signo: signal as i32,
                                    si_code: SigCode::User,
                                    si_errno: 0,
                                    otherinfo: OtherInfo::Extend {
                                        si_pid: current_pid as u32,
                                        si_status: None,
                                        si_utime: None,
                                        si_stime: None,
                                    },
                                };
                                proc.proc_recv_siginfo(siginfo);
                            }
                        } else {
                            debug!("[sys_kill] cannot find proc {}", id);
                            return_errno!(Errno::ESRCH);
                        }
                    }
                } else {
                    return_errno!(Errno::ESRCH, "could not find task with pid:{}", current_pid);
                }
            }
            -1 => {
                TASK_MANAGER.for_each(|t| {
                    if t.tgid() == INIT_PROCESS {
                        return Ok(());
                    }
                    let current_pid = t.get_taskid();

                    if t.is_group_leader() && signal != 0 {
                        let siginfo = SigInfo {
                            si_signo: signal as i32,
                            si_code: SigCode::User,
                            si_errno: 0,
                            otherinfo: OtherInfo::Extend {
                                si_pid: current_pid as u32,
                                si_status: None,
                                si_utime: None,
                                si_stime: None,
                            },
                        };
                        t.proc_recv_siginfo(siginfo)
                    }
                    Ok(())
                })?;
            }
            _ if pid > 0 => {
                if let Some(task) = TASK_MANAGER.get(pid as usize) {
                    if task.is_group_leader() && signal != 0 {
                        let siginfo = SigInfo {
                            si_signo: signal as i32,
                            si_code: SigCode::User,
                            si_errno: 0,
                            otherinfo: OtherInfo::Extend {
                                si_pid: task.tgid() as u32,
                                si_status: None,
                                si_utime: None,
                                si_stime: None,
                            },
                        };
                        task.proc_recv_siginfo(siginfo)
                    } else {
                        return_errno!(Errno::ESRCH);
                    }
                } else {
                    return_errno!(Errno::ESRCH);
                }
            }
            _ if pid < -1 => {
                let pid = -pid;
                let pgroup = PROCESS_GROUP_MANAGER.get_group_by_pgid(pid as usize);
                for id in pgroup {
                    if let Some(proc) = TASK_MANAGER.get(id) {
                        debug!("send signal {} to proc {} in pgid {} ", signal, id, pid);
                        if proc.is_group_leader() && signal != 0 {
                            let siginfo = SigInfo {
                                si_signo: signal as i32,
                                si_code: SigCode::User,
                                si_errno: 0,
                                otherinfo: OtherInfo::Extend {
                                    si_pid: pid as u32,
                                    si_status: None,
                                    si_utime: None,
                                    si_stime: None,
                                },
                            };
                            proc.proc_recv_siginfo(siginfo);
                        }
                    } else {
                        debug!("[sys_kill] cannot find proc {}", id);
                        return_errno!(Errno::ESRCH);
                    }
                }
            }
            _ => {}
        }
        Ok(0)
    }

    // 139
    pub fn sys_sigreturn(&self) -> Result {
        let task = self.task;
        let trap_cx = task.trap_context_mut();

        // 还原被保存的 signal_context
        // 函数调用保证了 x[2] 的值是 sig_context 的地址
        // (user signal handler执行前后x[2] 值不变)
        // let sig_context_ptr = trap_cx.sp();
        // trap_cx.add_sp(core::mem::size_of::<SignalContext>());
        // let siginfo_ptr = trap_cx.sp();
        // trap_cx.add_sp(core::mem::size_of::<UserSigInfo>());
        // let ucontext_ptr = trap_cx.sp();
        // trap_cx.add_sp(core::mem::size_of::<UContext>());
        let ucontext_ptr = task.sig_ucontext_ptr();
        // let siginfo_sz = core::mem::size_of::<UserSigInfo>();
        // let sigcontext_sz = core::mem::size_of::<SignalContext>();
        // let sigcontext_ptr: usize = ucontext_ptr - siginfo_sz - sigcontext_sz;
        let ucx_ptr = ucontext_ptr as *const UContext;
        // let scx_ptr = sigcontext_ptr as *const SignalContext;

        let ucontext = unsafe { &(*ucx_ptr) };
        // let sig_context = unsafe { &(*scx_ptr) };
        // println!("[sigreturn] ucontext {:?}", ucontext);
        let sigmask = ucontext.sigmask.clone();
        // 还原 signal handler 之前的 signal mask
        task.set_sig_mask(sigmask);
        trace!("[sys_sigreturn] blocked sigs: {:?}", task.sig_mask());
        if ucontext.uc_stack.ss_size != 0 {
            task.set_sig_stack(ucontext.uc_stack);
        }
        trap_cx.sepc = ucontext.uc_mcontext.sepc;
        trap_cx.x = ucontext.uc_mcontext.greps;
        trace!(
            "[sys_sigreturn] sig return, sepc {:#x} trap_cx.x {:?}",
            trap_cx.sepc,
            trap_cx.x
        );
        Ok(trap_cx.x[10] as isize)
    }

    // sys_sigtimedwait 137
    pub fn sys_sigtimedwait(
        &self,
        _set: *const u32,
        _info: *const u8,
        _timeout: *const u8,
    ) -> Result {
        // unimplemented!();
        Ok(0)
    }

    pub async fn sys_sigsuspend(&self, mask: usize) -> Result {
        let task = self.task;
        check_const_slice(
            mask as *const u8,
            core::mem::size_of::<SigMask>(),
        );
        let mut mask = unsafe { *(mask as *const SigMask) };
        mask.remove(SigMask::SIGKILL | SigMask::SIGSTOP);
        info!("[sys_sigsuspend] set mask: {:?}", mask);
        // retore old sigmask
        let old_sigmask = {
            let ret = task.sig_mask();
            task.set_sig_mask(mask);
            ret
        };
        task.set_wake_up_signal(SigMask::SIGCHLD | SigMask::SIGKILL | !*task.sig_mask());
        suspend_now().await;
        task.set_sig_mask(*old_sigmask);
        return_errno!(Errno::EINTR);
    }
}