#![no_std]

extern crate alloc;
extern crate spin;
// #[macro_use]
// extern crate lazy_static;

use alloc::{collections::BTreeMap, string::String, vec::Vec};
use core::time::Duration;

use config::time::{CLOCK_FREQ, MSEC_PER_SEC, TIME_SLICE, USEC_PER_SEC};
use klog::sbi::set_timer;
use nix::TimeVal;
use riscv::register::time;
use spin::{Lazy, Mutex};

/// 取得当前 `mtime` 计数器的值
///
/// - `mtime`: 统计处理器自上电以来经过了多少个内置时钟的时钟周期,64bit
pub fn get_time() -> usize {
    time::read()
}

pub fn get_time_ns() -> usize {
    (get_time() / (CLOCK_FREQ / USEC_PER_SEC)) * MSEC_PER_SEC
}

/// 获取CPU上电时间(单位: ms)
pub fn get_time_ms() -> usize {
    get_time() / (CLOCK_FREQ / MSEC_PER_SEC)
}

pub fn get_time_us() -> usize {
    get_time() / (CLOCK_FREQ / USEC_PER_SEC)
}

pub fn get_time_s() -> usize {
    get_time() / CLOCK_FREQ
}

/// 获取 `TimeVal` 格式的时间信息
pub fn get_timeval() -> TimeVal {
    let ticks = get_time();
    let sec = ticks / CLOCK_FREQ;
    let usec = (ticks % CLOCK_FREQ) * USEC_PER_SEC / CLOCK_FREQ;
    TimeVal { sec, usec }
}

/// Setup the next time interrupt time.
pub fn set_next_trigger() {
    set_timer((get_time() + CLOCK_FREQ / TIME_SLICE) as u64);
}

pub fn get_time_duration() -> Duration {
    Duration::from_micros(get_time_us() as u64)
}

// pub fn check_interval_timer() {
//     let task = current_task().unwrap();
//     let mut inner = task.inner_mut();
//     if inner.interval_timer.is_none() {
//         return;
//     }

//     let itimer = inner.interval_timer.as_mut().unwrap();
//     let duration = get_timeval() - itimer.creation_time;
//     let itime_value = itimer.timer_value;
//     // INFO: 现在只处理 ITIMER_REAL
//     if duration > itime_value.it_value {
//         if itime_value.it_interval == TimeVal::zero() {
//             inner.interval_timer = None;
//         } else {
//             itimer.timer_value.it_value = itimer.timer_value.it_interval;
//         }
//         inner.pending_signals.set(SigMask::SIGALRM, true);
//     }
// }

// lazy_static! {
//     pub static ref TIME_ALL: Mutex<BTreeMap<String, usize>> =
// Mutex::new(BTreeMap::new());     pub static ref TIME_STACK:
// Mutex<Vec<TimeTracer>> = Mutex::new(Vec::new()); }

pub static TIME_ALL: Lazy<Mutex<BTreeMap<String, usize>>> = Lazy::new(|| {
    let map = BTreeMap::new();
    Mutex::new(map)
});

pub static TIME_STACK: Lazy<Mutex<Vec<TimeTracer>>> = Lazy::new(|| {
    let vec = Vec::new();
    Mutex::new(vec)
});

pub struct TimeTracer {
    tag: String,
    time: usize,
}
impl TimeTracer {
    pub fn new(tag: String, time: usize) -> Self {
        Self { tag, time }
    }
}
impl Drop for TimeTracer {
    fn drop(&mut self) {
        let mut lock = TIME_ALL.lock();
        let new_time = get_time_ns() - self.time;
        let old_time = if lock.get(&self.tag).is_none() {
            0
        } else {
            *lock.get(&self.tag).unwrap()
        };
        lock.insert(self.tag.clone(), new_time + old_time);
    }
}

#[macro_export]
macro_rules! time_trace {
    ($msg:literal) => {
        let s = alloc::string::String::from($msg);
        let time_tracer = $crate::TimeTracer::new(_s, $crate::get_time_ns());
    };
}

#[macro_export]
macro_rules! start_trace {
    ($msg:literal) => {
        let s = alloc::string::String::from($msg);
        let time_tracer = $crate::TimeTracer::new(_s, $crate::get_time_ns());
        let mut lock = $crate::TIME_STACK.lock();
        lock.push(time_tracer);
        drop(lock);
    };
}

#[macro_export]
macro_rules! end_trace {
    () => {
        let mut lock = $crate::TIME_STACK.lock();
        lock.pop();
        drop(lock);
    };
}
