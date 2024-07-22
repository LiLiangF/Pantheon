use core::{cmp::Reverse, fmt, task::Waker, time::Duration};
extern crate alloc;
use alloc::collections::{BTreeMap, BinaryHeap};

use klog::println;
use ksync::mutex::SpinMutex;
use log::{info, trace};
use spin::Lazy;

use crate::get_time_duration;

pub static TIMER_QUEUE: Lazy<TimerQueue> = Lazy::new(TimerQueue::new);

#[derive(Debug)]
pub struct Timer {
    pub expire_t: Duration,
    pub waker: Option<Waker>,
}

impl Ord for Timer {
    fn cmp(&self, other: &Self) -> core::cmp::Ordering {
        self.expire_t.cmp(&other.expire_t)
    }
}

impl PartialOrd for Timer {
    fn partial_cmp(&self, other: &Self) -> Option<core::cmp::Ordering> {
        Some(self.cmp(other))
    }
}

impl Eq for Timer {}

impl PartialEq for Timer {
    fn eq(&self, other: &Self) -> bool {
        self.expire_t == other.expire_t
    }
}

pub struct TimerQueue {
    pub timers: SpinMutex<BinaryHeap<Reverse<Timer>>>,
}

impl fmt::Debug for TimerQueue {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("TimerQueue")
            .field("timers", &self.timers)
            .finish()
    }
}

impl TimerQueue {
    fn new() -> Self {
        Self {
            timers: SpinMutex::new(BinaryHeap::new()),
        }
    }

    pub fn add_timer(&self, timer: Timer) {
        let mut timers = self.timers.lock();
        // println!("[handle_timeout_events] timers: {:?}", timers);
        timers.push(Reverse(timer));
    }

    pub fn handle_timeout(&self, current: Duration) {
        let mut timers = self.timers.lock();

        if let Some(timer) = timers.peek() {
            if current >= timer.0.expire_t {
                // trace!(
                //     "there is a timer, current:{:?}, expire_t:{:?}",
                //     current,
                //     timer.0.expire_t
                // );
                let mut timer = timers.pop().unwrap();
                timer.0.waker.take().unwrap().wake();
            }
        }
    }
}

pub fn handle_timeout_events() {
    // println!("[handle_timeout_events]: start..., sepc");
    let current_time = get_time_duration();

    let mut inner = TIMER_QUEUE.timers.lock();
    // let timers = inner.as_mut().unwrap();
    let mut timers = inner;
    // println!("[handle_timeout_events] timers: {:?}", timers);
    // TODO: should we use SleepLock instead of SpinLock? It seems that the locking
    // time may be a little long.
    loop {
        if let Some(timer) = timers.peek() {
            if current_time >= timer.0.expire_t {
                info!(
                "[handle_timeout_events] find a timeout timer, current ts: {:?}, expired ts: {:?}",
                current_time,
                timer.0.expire_t
                );
                // println!(
                //     "[handle_timeout_events] find a timeout timer, current ts: {:?}, expired
                // ts: {:?}",     current_time,
                //     timer.0.expire_t
                //     );
                trace!(
                    "[handle_timeout_events] find a timeout timer, current ts: {:?}, expired ts: {:?}",
                    current_time,
                    timer.0.expire_t
                    );
                let mut timer = timers.pop().unwrap();
                timer.0.waker.take().unwrap().wake();
            } else {
                break;
            }
        } else {
            break;
        }
    }
}

/// clock stores the deviation: arg time - dev time(current_time)
pub struct ClockManager(pub BTreeMap<usize, Duration>);

/// Clock manager that used for looking for a given process
pub static CLOCK_MANAGER: SpinMutex<ClockManager> = SpinMutex::new(ClockManager(BTreeMap::new()));

pub fn ktime_init() {
    CLOCK_MANAGER
        .lock()
        .0
        .insert(CLOCK_MONOTONIC, Duration::ZERO);

    CLOCK_MANAGER
        .lock()
        .0
        .insert(CLOCK_REALTIME, Duration::ZERO);
}

/// for clock_gettime
pub const CLOCK_REALTIME: usize = 0;
pub const CLOCK_MONOTONIC: usize = 1;
pub const CLOCK_PROCESS_CPUTIME_ID: usize = 2;
