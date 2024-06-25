use core::time::Duration;

use time_tracer::get_time_duration;

pub struct TimeInfo {
    pub start_time: Duration,
    pub user_time: Duration,
    pub sys_time: Duration,

    pub last_enter_ts: Duration,
    pub last_leave_ts: Duration,

    pub last_user_to_kernel: Option<Duration>,
    pub last_kernel_to_user: Option<Duration>,
}

impl TimeInfo {
    pub fn new() -> Self {
        let time = get_time_duration();
        Self {
            start_time: time,
            user_time: Duration::ZERO,
            sys_time: Duration::ZERO,
            last_enter_ts: time,
            last_leave_ts: time,
            last_kernel_to_user: None,
            last_user_to_kernel: None,
        }
    }
}
