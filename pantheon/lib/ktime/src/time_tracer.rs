use alloc::{collections::BTreeMap, string::String, vec::Vec};

use spin::{mutex::Mutex, Lazy};

use crate::get_time_ns;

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
        let ktime = $crate::TimeTracer::new(_s, $crate::get_time_ns());
    };
}

#[macro_export]
macro_rules! start_trace {
    ($msg:literal) => {
        let s = alloc::string::String::from($msg);
        let ktime = $crate::TimeTracer::new(_s, $crate::get_time_ns());
        let mut lock = $crate::TIME_STACK.lock();
        lock.push(ktime);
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
