#![no_std]
extern crate alloc;
use alloc::collections::VecDeque;
use core::future::Future;

use async_task::{Runnable, Task};
use ksync::mutex::{Mutex, SpinMutex};
use lazy_static::*;
use log::info;

pub static TASK_QUEUE: Mutex<VecDeque<Runnable>> = Mutex::new(VecDeque::new());
pub struct Executor2;

impl Executor2 {
    pub fn new() -> Self {
        Executor2
    }
    // pub fn send(&self, runnable: Runnable) {
    //     self.queue.lock().push_back(runnable);
    // }
    // pub fn fetch(&self) -> Option<Runnable> {
    //     self.queue.lock().pop_front()
    // }
    /// Add a task into task queue
    pub fn spawn<F, R>(&self, future: F) -> (Runnable, Task<F::Output>)
    where
        F: Future<Output = R> + Send + 'static,
        R: Send + 'static,
    {
        let schedule = |task| TASK_QUEUE.lock().push_back(task);

        async_task::spawn(future, schedule)
    }
    pub fn run(&self) {
        loop {
            if TASK_QUEUE.lock().len() == 0 {
                break;
            }
            if let Some(task) = TASK_QUEUE.lock().pop_front() {
                task.run();
            } else {
                break;
            }
        }
    }
}

// lazy_static! {
//     static ref EXECUTOR: Executor = Executor::new();
// }

// /// Return the number of the tasks executed
// pub fn run_until_idle() -> usize {
//     let mut n = 0;
//     loop {
//         if let Some(task) = EXECUTOR.fetch() {
//             task.run();
//             n += 1;
//         } else {
//             break;
//         }
//     }
//     n
// }
