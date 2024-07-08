use core::{cmp::Reverse, task::Waker, time::Duration};
extern crate alloc;
use alloc::collections::BinaryHeap;

use ksync::mutex::SpinMutex;
use log::{info, trace};
use spin::Lazy;

pub static TIMER_QUEUE: Lazy<TimerQueue> = Lazy::new(TimerQueue::new);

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

impl TimerQueue {
    fn new() -> Self {
        Self {
            timers: SpinMutex::new(BinaryHeap::new()),
        }
    }

    pub fn add_timer(&self, timer: Timer) {
        self.timers.lock().push(Reverse(timer));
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
