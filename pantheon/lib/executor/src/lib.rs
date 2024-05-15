#![no_std]
extern crate alloc;
use alloc::collections::VecDeque;
use core::future::Future;

use async_task::{Runnable, ScheduleInfo, Task, WithInfo};
use ksync::mutex::SpinMutex;
use lazy_static::*;

// pub static TASK_QUEUE: Mutex<VecDeque<Arc<dyn AsyncTask>>> =
// Mutex::new(VecDeque::new());
struct Executor {
    queue: SpinMutex<VecDeque<Runnable>>,
}

impl Executor {
    pub fn new() -> Self {
        Self {
            queue: SpinMutex::new(VecDeque::new()),
        }
    }
    pub fn send(&self, runnable: Runnable) {
        self.queue.lock().push_back(runnable);
    }
    // pub fn send_preempt(&self, runnable: Runnable) {
    //     self.queue.lock().push_front(runnable);
    // }
    pub fn fetch(&self) -> Option<Runnable> {
        self.queue.lock().pop_front()
    }
}

lazy_static! {
    static ref EXECUTOR: Executor = Executor::new();
}

/// Add a task into task queue
pub fn spawn<F, R>(future: F)
where
    F: Future<Output = R> + Send + 'static,
    R: Send + 'static,
{
    let schedule = |task| EXECUTOR.send(task);
    let (task, handle) = async_task::spawn(future, schedule);
    task.schedule();
    handle.detach();
}

/// Return the number of the tasks executed
pub fn run() {
    loop {
        if let Some(task) = EXECUTOR.fetch() {
            task.run();
        } else {
            break;
        }
    }
}
