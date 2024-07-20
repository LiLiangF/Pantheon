use core::time::Duration;

use ktime::{
    get_time_duration, get_time_ms, get_time_ns, get_timeval,
    timeout::{ksleep, ksleep_ms},
};
use nix::{itimerval, tms, IntervalTimer, IntervalTimerType, TimeSpec, TimeVal, Utsname};
use task::ops::yield_now;
use utils::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};

use crate::{
    kmm::{check_const_slice, translated_bytes_buffer},
    return_errno,
    syscall::user_access::{self, UserBufferWriter},
    task::processor::{current_user_token, take_current_task},
};

/// #define SYS_times 153
pub fn sys_times(buf: *mut tms) -> Result {
    check_const_slice(buf as *mut u8, core::mem::size_of::<tms>());
    let sec = get_time_ms() as isize * 1000;
    let time = unsafe { &mut *buf };
    time.tms_cstime = sec;
    time.tms_utime = sec;
    time.tms_cstime = sec;
    time.tms_cstime = sec;
    // let token = current_user_token();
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
pub fn sys_gettimeofday(buf: *mut TimeVal) -> Result {
    // let token = current_user_token();
    // let buffers = translated_bytes_buffer(token, buf,
    // core::mem::size_of::<TimeVal>()); let mut userbuf =
    // UserBuffer::wrap(buffers); userbuf.write(get_timeval().as_bytes());
    let mut timeval = get_timeval();
    let mut userwriter = UserBufferWriter::new(buf, core::mem::size_of::<TimeVal>())?;
    userwriter.copy_one_to_user(&timeval, 0);

    Ok(0)
}

/// #define SYS_nanosleep 101
pub async fn sys_nanosleep(buf: usize) -> Result {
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
pub fn sys_getitimer(which: i32, curr_value: *mut itimerval) -> Result {
    let cv_usize = curr_value as usize;
    if cv_usize == 0 {
        return_errno!(Errno::EFAULT);
    }
    if let Ok(itimer_type) = IntervalTimerType::try_from(which) {
        let task = take_current_task();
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
pub fn sys_setitimer(which: i32, new_value: *const itimerval, old_value: *mut itimerval) -> Result {
    let nvp_usize = new_value as usize;
    let ovp_usize = old_value as usize;
    if nvp_usize == 0 {
        return_errno!(Errno::EFAULT);
    }
    if let Ok(itimer_type) = IntervalTimerType::try_from(which) {
        let task = take_current_task();
        if ovp_usize != 0 {
            let pcb = task.pcb();
            if let Some(itimer) = &pcb.interval_timer {
                let ov = unsafe { &mut *old_value };
                *ov = itimer.timer_value;
            }
        }
        match itimer_type {
            IntervalTimerType::Real => {
                // 是否删除当前 itmer/新设置的 itmer 是否只触发一次
                let nv = unsafe { &*new_value };
                let zero = TimeVal::zero();
                let mut inner = task.pcb();
                if nv.it_interval == zero && nv.it_value == zero {
                    inner.interval_timer = None;
                    return Ok(0);
                }
                inner.interval_timer = Some(IntervalTimer::new(*nv, get_timeval()));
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

/// for clock_nanosleep
pub const TIMER_ABSTIME: usize = 1;
// 115
pub async fn sys_clock_nanosleep(
    _clock_id: usize,
    flags: isize,
    request: usize,
    remain: usize,
) -> Result {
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

// recvfrom 207
pub fn sys_recvfrom(
    _sockfd: usize,
    buf: *mut u8,
    _len: usize,
    _flags: usize,
    _src_addr: usize,
    _addrlen: usize,
) -> Result {
    let src = "x";
    let token = current_user_token();
    let len = src.as_bytes().len();
    let mut buffer = UserBuffer::wrap(translated_bytes_buffer(token, buf, len));
    buffer.write(src.as_bytes());
    Ok(1)
}
