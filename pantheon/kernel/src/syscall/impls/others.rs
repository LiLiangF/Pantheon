use kmem::translated_bytes_buffer;
use nix::{itimerval, tms, IntervalTimer, IntervalTimerType, TimeVal, Utsname};
use time_tracer::{get_time_ms, get_timeval};
use utlis::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};

use crate::{
    kmm::{translated_mut, translated_ref},
    return_errno,
    task::{
        ops::yield_now,
        processor::{current_user_token, take_current_task},
    },
};

/// #define SYS_times 153
///
/// 功能：获取进程时间；
///
/// 输入：tms结构体指针，用于获取保存当前进程的运行时间数据；
///
/// 返回值：成功返回已经过去的滴答数，失败返回-1;
///
/// ```c
/// struct tms *tms;
/// clock_t ret = syscall(SYS_times, tms);
/// ```
pub fn sys_times(buf: *const u8) -> Result {
    let sec = get_time_ms() as isize * 1000;
    let token = current_user_token();
    let buffers = translated_bytes_buffer(token, buf, core::mem::size_of::<tms>());
    let mut userbuf = UserBuffer::wrap(buffers);
    userbuf.write(
        tms {
            tms_stime: sec,
            tms_utime: sec,
            tms_cstime: sec,
            tms_cutime: sec,
        }
        .as_bytes(),
    );
    Ok(0)
}

/// struct utsname {
/// 	char sysname\[65\];
/// 	char nodename\[65\];
/// 	char release\[65\];
/// 	char version\[65\];
/// 	char machine\[65\];
/// 	char domainname\[65\];
/// };
///
/// #define SYS_uname 160
///
/// 功能：打印系统信息；
///
/// 输入：utsname结构体指针用于获得系统信息数据；
///
/// 返回值：成功返回0，失败返回-1;
///
/// ```c
/// struct utsname *uts;
/// int ret = syscall(SYS_uname, uts);
/// ```
pub fn sys_uname(buf: *const u8) -> Result {
    let token = current_user_token();
    let mut userbuf = UserBuffer::wrap(translated_bytes_buffer(
        token,
        buf,
        core::mem::size_of::<Utsname>(),
    ));
    userbuf.write(Utsname::get().as_bytes());
    Ok(0)
}

/// ### 应用主动交出 CPU 所有权进入 Ready 状态并切换到其他应用
/// - 返回值：总是返回 0。
/// - syscall ID：124
// pub fn sys_sched_yield() -> Result<isize> {
//     suspend_current_and_run_next();
//     Ok(0)
// }

/// ```c
/// struct timespec {
/// 	time_t tv_sec;        /* 秒 */
/// 	long   tv_nsec;       /* 纳秒, 范围在0~999999999 */
/// };
/// ```
///
/// #define SYS_gettimeofday 169
///
/// 功能：获取时间；
///
/// 输入： timespec结构体指针用于获得时间值；
///
/// 返回值：成功返回0，失败返回-1;
///
/// ```c
/// struct timespec *ts;
/// int ret = syscall(SYS_gettimeofday, ts, 0);
/// ```
pub fn sys_gettimeofday(buf: *const u8) -> Result {
    let token = current_user_token();
    let buffers = translated_bytes_buffer(token, buf, core::mem::size_of::<TimeVal>());
    let mut userbuf = UserBuffer::wrap(buffers);
    userbuf.write(get_timeval().as_bytes());
    Ok(0)
}

/// #define SYS_nanosleep 101
///
/// 功能：执行线程睡眠，sleep()库函数基于此系统调用；
///
/// 输入：睡眠的时间间隔；
///
/// 返回值：成功返回0，失败返回-1;
///
/// ```c
/// const struct timespec *req, struct timespec *rem;
/// int ret = syscall(SYS_nanosleep, req, rem);
/// ```
pub async fn sys_nanosleep(buf: usize) -> Result {
    let sleep_len = {
        let buf = buf as *const TimeVal;
        let len_timeval = unsafe { &(*buf) };
        len_timeval.sec * 1000 + len_timeval.usec / 1000000
    };
    let start_ms = get_time_ms();
    let end_ms = sleep_len + start_ms;
    loop {
        let now_ms = get_time_ms();
        if now_ms >= end_ms {
            return Ok(0);
        }
        yield_now().await
    }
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
                let pcb = task.lock();
                let cv = translated_mut(task.token(), curr_value);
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
            let tcb = task.lock();
            if let Some(itimer) = &tcb.interval_timer {
                let ov = translated_mut(task.token(), old_value);
                *ov = itimer.timer_value;
            }
        }
        match itimer_type {
            IntervalTimerType::Real => {
                // 是否删除当前 itmer/新设置的 itmer 是否只触发一次
                let nv = translated_ref(task.token(), new_value);
                let zero = TimeVal::zero();
                let mut inner = task.lock();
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
