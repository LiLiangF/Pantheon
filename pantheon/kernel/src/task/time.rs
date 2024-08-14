use core::time::Duration;

use ktime::get_time_duration;

use super::initproc::get_preliminary_data;

pub struct TimeInfo {
    pub start_time: Duration,

    pub utime: Duration,
    pub stime: Duration,

    pub last_task_in: Duration,
    pub last_task_out: Duration,
    schedule_time_start: Duration,

    pub last_user_to_kernel: Option<Duration>, // trap
    pub last_kernel_to_user: Option<Duration>, // trap_ret
}

impl TimeInfo {
    pub fn new() -> Self {
        let time = get_time_duration();
        Self {
            start_time: time,
            utime: Duration::ZERO,
            stime: Duration::ZERO,
            last_task_in: time,
            last_task_out: time,
            last_kernel_to_user: None,
            last_user_to_kernel: None,
            schedule_time_start: Duration::ZERO,
        }
    }

    pub fn record_user_to_kernel(&mut self) {
        let current = get_time_duration();
        self.utime += current - self.last_kernel_to_user.unwrap(); // 在用户态时间

        self.last_user_to_kernel = Some(current);
        self.last_kernel_to_user = None;
    }

    pub fn record_kernel_to_user(&mut self) {
        let current = get_time_duration();
        if let Some(last_time) = self.last_user_to_kernel {
            self.stime += current - last_time;
        } else {
            self.stime += current - self.last_task_in;
        }
        self.last_kernel_to_user = Some(current);
    }

    pub fn record_task_push_in(&mut self) {
        let current = get_time_duration();
        self.last_task_in = current;
        self.schedule_time_start = current;
    }

    pub fn record_task_pop_out(&mut self) {
        let current = get_time_duration();
        self.last_task_out = current;
    }

    pub fn schedule(&self) -> bool {
        get_time_duration() - self.schedule_time_start >= TIME_SLICE_DUATION
    }
}


pub const INTERRUPTS_PER_SECOND: usize = 100;
// pub const NANOSECONDS_PER_SECOND: usize = 1_000_000_000;
pub const NANOSECONDS_PER_SECOND: usize = 400_000_000;
pub const TIME_SLICE_DUATION: Duration =
    Duration::new(0, (NANOSECONDS_PER_SECOND / INTERRUPTS_PER_SECOND) as u32);