use core::time::Duration;

use ktime::{
    get_time_duration, get_time_ms, get_time_ns, get_timeval,
    timeout::{ksleep, ksleep_ms, TimedTaskFuture},
};
use log::{info, trace};
use nix::{
    itimerval, tms, IntervalTimer, IntervalTimerType, OtherInfo, SigCode, SigInfo, Signal,
    TimeSpec, TimeVal, Utsname,
};
use task::ops::yield_now;
use utils::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};

use crate::{
    kmm::{check_const_slice, translated_bytes_buffer},
    return_errno,
    syscall::{user_access::{self, UserBufferWriter}, Syscall},
    task::{manager::TASK_MANAGER, processor::take_current_task, schedule::spawn_ktask},
};

impl Syscall<'_> {
    /// #define SYS_times 153
    pub fn sys_times(&self, buf: *mut tms) -> Result {
        check_const_slice(buf as *mut u8, core::mem::size_of::<tms>());
        let sec = get_time_ms() as isize * 1000;
        let time = unsafe { &mut *buf };
        time.tms_cstime = sec;
        time.tms_utime = sec;
        time.tms_cstime = sec;
        time.tms_cstime = sec;
        // let buffers = translated_bytes_buffer(token, buf,
        // core::mem::size_of::<tms>()); let mut userbuf =
        // UserBuffer::wrap(buffers); userbuf.write(
        //     tms {
        //         tms_stime: sec,
        //         tms_utime: sec,
        //         tms_cstime: sec,
        //         tms_cutime: sec,
        //     }
        //     .as_bytes(),
        // );
        Ok(0)
    }

    /// #define SYS_gettimeofday 169
    pub fn sys_gettimeofday(&self, buf: *mut TimeVal) -> Result {
        if buf as usize == 0 {
            // differences due to specifications
            return Ok(get_time_ms() as isize);
        }
        // let buffers = translated_bytes_buffer(token, buf,
        // core::mem::size_of::<TimeVal>()); let mut userbuf =
        // UserBuffer::wrap(buffers); userbuf.write(get_timeval().as_bytes());
        let timeval = get_timeval();
        let mut userwriter = UserBufferWriter::new(buf, core::mem::size_of::<TimeVal>())?;
        let _ = userwriter.copy_one_to_user(&timeval, 0);

        Ok(0)
    }

    /// #define SYS_nanosleep 101
    pub async fn sys_nanosleep(&self, buf: usize) -> Result {
        let sleep_len = {
            let buf = buf as *const TimeSpec;
            let len_timespec = unsafe { &(*buf) };
            len_timespec.tv_sec * 1000 + len_timespec.tv_nsec / 1000000
        } as usize;
        let start_ms = get_time_ms();
        let end_ms = sleep_len + start_ms;
        loop {
            let now_ms = get_time_ms();
            if now_ms >= end_ms {
                return Ok(0);
            }
            yield_now().await
        }
        // ksleep(Duration::from_millis(sleep_len as u64)).await;
        // Ok(0)
    }

    // getitimer 102
    pub fn sys_getitimer(&self, which: i32, curr_value: *mut itimerval) -> Result {
        let cv_usize = curr_value as usize;
        if cv_usize == 0 {
            return_errno!(Errno::EFAULT);
        }
        if let Ok(itimer_type) = IntervalTimerType::try_from(which) {
            let task = self.task;
            match itimer_type {
                IntervalTimerType::Real => {
                    let pcb = task.pcb();
                    let cv = unsafe { &mut *curr_value };
                    *cv = if let Some(itimerval) = &pcb.interval_timer {
                        itimerval.timer_value
                    } else {
                        itimerval::empty()
                    };
                }
                // TODO: 用到再写
                IntervalTimerType::Virtual => {
                    unimplemented!("ITIMER_VIRTUAL")
                }
                IntervalTimerType::Profile => {
                    unimplemented!("ITIMER_PROF")
                }
            }
        } else {
            return_errno!(
                Errno::EINVAL,
                "which {} is not one of ITIMER_REAL, ITIMER_VIRTUAL, or ITIMER_PROF",
                which
            );
        }
        Ok(0)
    }

    // setitimer 103
    pub fn sys_setitimer(
        &self,
        which: i32,
        new_value: *const itimerval,
        old_value: *mut itimerval,
    ) -> Result {
        trace!(
            "[sys_setitimer] which: {}, new_value: {:?}, old_value: {:?}",
            which,
            new_value,
            old_value
        );
        let nvp_usize = new_value as usize;
        let ovp_usize = old_value as usize;
        let current_pid = self.task.tgid();
        if nvp_usize == 0 {
            return_errno!(Errno::EFAULT);
        }
        if let Ok(itimer_type) = IntervalTimerType::try_from(which) {
            let task = self.task;
            let mut tcb = task.pcb();
            if ovp_usize != 0 {
                info!(
                    "former pid: {} ,tcb.interval_timer:{:?}",
                    current_pid, tcb.interval_timer
                );
                // 确保interval_timer有值，如果是None，则使用empty方法赋值
                let itimer = tcb.interval_timer.get_or_insert_with(IntervalTimer::empty);
                // 接下来是原有逻辑，但现在不需要if let Some(...)了，因为itimer已经确保是Some
                let next_trigger_ts = Duration::from(itimer.timer_value.it_value);
                let mut value = next_trigger_ts;
                if !value.is_zero() {
                    let current_ts = get_time_duration();
                    if value > current_ts {
                        value -= get_time_duration();
                    } else {
                        value = Duration::ZERO;
                    }
                }
                itimer.timer_value.it_value = value.into();
                // let ov = unsafe { &mut *old_value };
                // *ov = itimer.timer_value;
                // if let Some(itimer) = &mut tcb.interval_timer {
                //     let next_trigger_ts =
                // Duration::from(itimer.timer_value.it_value);
                //     let mut value = next_trigger_ts;
                //     if !value.is_zero() {
                //         let current_ts = get_time_duration();
                //         if value > current_ts {
                //             value -= get_time_duration();
                //         } else {
                //             value = Duration::ZERO;
                //         }
                //     }
                //     itimer.timer_value.it_value = value.into();
                //     // let ov = unsafe { &mut *old_value };
                //     // *ov = itimer.timer_value;
                // }
                // else {
                //     info!("[sys_setitimer] interval_timer is None");
                // }
            }
            let zero = TimeVal::zero();
            let nv = unsafe { &*new_value };
            let interval = Duration::from(nv.it_interval);
            let next_timeout = Duration::from(nv.it_value);
            match itimer_type {
                IntervalTimerType::Real => {
                    info!("[sys_setitimer] ITIMER_REAL");
                    let callback = move || {
                        trace!("[sys_setitimer] enter setitimer callback");
                        if let Some(process) = TASK_MANAGER.get(current_pid) {
                            let pcb = process.pcb();
                            let interval_timer = &pcb.interval_timer;
                            if let Some(interval_timer) = interval_timer.as_ref() {
                                let mut timer = interval_timer.timer_value;
                                let mut it_value = timer.it_value;
                                let it_interval = timer.it_interval;
                                if it_value == zero {
                                    info!("[sys_setitimer] callback timer.it_value is zero");
                                    timer.it_value = Duration::ZERO.into();
                                    return false;
                                } else {
                                    info!("[sys_setitimer] callback timer.it_value is not zero");
                                    let expired_time = get_time_duration() + interval;
                                    it_value = expired_time.into();
                                    let signo: usize = Signal::SIGALRM.into();
                                    let siginfo = SigInfo {
                                        si_signo: signo as i32,
                                        si_code: SigCode::Kernel,
                                        si_errno: 0,
                                        otherinfo: OtherInfo::Basic,
                                    };
                                    info!("[sys_setitimer] callback pid :{}", current_pid);
                                    // drop(interval_timer);
                                    drop(pcb);
                                    process.proc_recv_siginfo(siginfo);
                                }
                                if it_interval == zero {
                                    return false;
                                } else {
                                    return true;
                                }
                            } else {
                                return false;
                            }
                        } else {
                            return false;
                        }
                    };
                    info!("[sys_setitimer] ITIMER_REAL");
                    // 是否删除当前 itmer/新设置的 itmer 是否只触发一次
                    let zero = TimeVal::zero();
                    if next_timeout.is_zero() {
                        // Disarm the old timer
                        info!("[sys_setitimer] next_timerout is zero");
                        if let Some(interval_timer) = tcb.interval_timer.as_mut() {
                            interval_timer.timer_value.it_value = Duration::ZERO.into();
                        }
                    } else {
                        info!("[sys_setitimer] next_timerout is not zero");
                        if let Some(interval_timer) = tcb.interval_timer.as_mut() {
                            interval_timer.timer_value.it_value =
                                (get_time_duration() + next_timeout).into();
                            info!("[sys_setitimer] spawn_ktask TimedTaskFuture");
                            spawn_ktask(async move {
                                info!("[sys_setitimer] enter TimedTaskFuture");
                                TimedTaskFuture::new(
                                    interval,
                                    callback,
                                    next_timeout + get_time_duration(),
                                )
                                .await
                            });
                        } else {
                            info!("[sys_setitimer] cant get interval_timer");
                        }
                    }
                    if nv.it_interval == zero && nv.it_value == zero {
                        tcb.interval_timer = None;
                        return Ok(0);
                    }
                    tcb.interval_timer = Some(IntervalTimer::new(*nv, get_timeval()));
                }

                // TODO: 用到再写
                IntervalTimerType::Virtual => {
                    panic!("ITIMER_VIRTUAL")
                }
                IntervalTimerType::Profile => {
                    panic!("ITIMER_PROF")
                }
            }
        } else {
            return_errno!(
                Errno::EINVAL,
                "which {} is not one of ITIMER_REAL, ITIMER_VIRTUAL, or ITIMER_PROF",
                which
            );
        }
        Ok(0)
    }

    // 115
    pub async fn sys_clock_nanosleep(
        &self,
        _clock_id: usize,
        flags: isize,
        request: usize,
        remain: usize,
    ) -> Result {
        /// for clock_nanosleep
        pub const TIMER_ABSTIME: usize = 1;
        let req = unsafe { *(request as *const TimeSpec) };
        let request_d: Duration = req.into();
        let has_remain = if (remain as *mut TimeSpec).is_null() {
            false
        } else {
            true
        };
        let current = get_time_duration();
        if flags as usize == TIMER_ABSTIME {
            // request time is absolutely
            if request_d.le(&current) {
                return Ok(0);
            }
            let sleep = request_d - current;
            ksleep(sleep).await;
            return Ok(0);
        } else {
            // request time is relative
            ksleep(request_d).await;
            if has_remain {
                unsafe {
                    *(remain as *mut TimeSpec) = Duration::ZERO.into();
                }
            }
            return Ok(0);
        }
    }
}
// // recvfrom 207
// pub fn sys_recvfrom(
//     _sockfd: usize,
//     buf: *mut u8,
//     _len: usize,
//     _flags: usize,
//     _src_addr: usize,
//     _addrlen: usize,
// ) -> Result {
//     let src = "x";
//     let len = src.as_bytes().len();
//     let mut buffer = UserBuffer::wrap(translated_bytes_buffer(token, buf,
// len));     buffer.write(src.as_bytes());
//     Ok(1)
// }
