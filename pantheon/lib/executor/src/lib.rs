#![no_std]
extern crate alloc;
use alloc::collections::VecDeque;
use log::info;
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

    // 在队列前插入任务
    pub fn send_front(&self, runnable: Runnable) {
        self.queue.lock().push_front(runnable); // 将任务插入到队列的开头
    }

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
    let schedule = move |runnable: Runnable, info: ScheduleInfo| {
        // 安排任务的执行
        if info.woken_while_running {
            // 如果在运行时被唤醒, 由yield_now()唤醒
            // i.e `yield_now()`
            // log::error!("yield now");
            info!("EXECUTOR send now");
            EXECUTOR.send(runnable); // 将任务添加到队列末尾
        } else {
            // i.e. woken up by some signal
            // 如果是被某个信号唤醒
            info!("EXECUTOR send_front");
            EXECUTOR.send_front(runnable); // 将任务插入到队列开头
        }
    };
    //let schedule = |task| EXECUTOR.send(task);
    let (task, handle) = async_task::spawn(future, WithInfo(schedule));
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
