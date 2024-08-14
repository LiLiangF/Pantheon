#![no_std]
extern crate alloc;
use alloc::collections::VecDeque;
use core::future::Future;

use async_task::{Runnable, ScheduleInfo, Task, WithInfo};
use ksync::mutex::SpinMutex;
use ktime::timer::handle_timeout_events;
use ktime::timer::TimerQueue;
use lazy_static::*;
use log::info;

lazy_static! {
    static ref EXECUTOR: Executor = Executor::new();
}
struct Executor {
    task_queue: SpinMutex<VecDeque<Runnable>>,
}

impl Executor {
    pub fn new() -> Self {
        Self {
            task_queue: SpinMutex::new(VecDeque::new()),
        }
    }
    pub fn push_back(&self, runnable: Runnable) {
        self.task_queue.lock().push_back(runnable);
    }

    pub fn push_front(&self, runnable: Runnable) {
        self.task_queue.lock().push_front(runnable);
    }
    // pub fn send_preempt(&clself, runnable: Runnable) {
    //     self.queue.lock().push_front(runnable);
    // }

    // // 在队列前插入任务
    // pub fn send_front(&self, runnable: Runnable) {
    //     self.queue.lock().push_front(runnable); // 将任务插入到队列的开头
    // }

    pub fn fetch(&self) -> Option<Runnable> {
        self.task_queue.lock().pop_front()
    }
}

/// Add a task into task queue
pub fn spawn<F, R>(future: F)
where
    F: Future<Output = R> + Send + 'static,
    R: Send + 'static,
{
    let schedule = move |task: Runnable, info: ScheduleInfo| {
        if info.woken_while_running {
            EXECUTOR.push_back(task);
        } else {
            EXECUTOR.push_front(task);
        }
    };
    // let schedule = |task| EXECUTOR.push_back(task);
    let (task, handle) = async_task::spawn(future, WithInfo(schedule));
    task.schedule();
    handle.detach();
}

pub fn run() {
    loop {
        if let Some(task) = EXECUTOR.fetch() {
            task.run();
            handle_timeout_events();
        } else {
            break;
        }
    }
}

pub fn has_task() -> bool {
    EXECUTOR.task_queue.lock().len() >= 1
}