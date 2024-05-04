use alloc::{sync::Arc, vec::Vec};

use log::debug;
use nix::Signal;

use crate::task::{processor::take_current_task, tcb::TaskStatus, thread::Thread, INITPROC};

/// Exit and terminate all threads of the current process.
/// Note that the caller cannot hold the process inner's lock
pub fn exit_and_terminate_all_threads(exit_code: i8) {
    debug!("exit and terminate all threads, exit code {}", exit_code);
    let threads = take_current_task().inner_handler(|proc| {
        let mut threads: Vec<Arc<Thread>> = Vec::new();
        proc.exit_code = exit_code;
        proc.task_status = TaskStatus::Zombie;
        for thread in proc.thread.iter_mut() {
            threads.push(thread.upgrade().unwrap());
        }
        threads
    });
    for thread in threads {
        thread.terminate();
    }
}

/// Terminate all threads of the current process except main thread(i.e. idx =
/// 0). Note that the caller cannot hold the process inner's lock
pub fn terminate_all_threads_except_main() {
    let threads = take_current_task().inner_handler(|proc| {
        let mut threads: Vec<Arc<Thread>> = Vec::new();
        for (i, thread) in proc.thread.iter_mut().enumerate() {
            if i == 0 {
                continue;
            }
            threads.push(thread.upgrade().unwrap());
        }
        threads
    });
    for thread in threads {
        thread.terminate();
    }
}

/// Things the thread need to do when it terminated
pub fn handle_exit(thread: &Arc<Thread>) {
    debug!("thread {} handle exit", thread.tid.0);
    if thread.process.get_pid() == 1 {
        panic!("initproc return");
    }
    let inner = unsafe { &mut (*thread.inner.get()) };
    inner.tid_addr.take();
    let mut process_inner = thread.process.inner.lock();

    process_inner.thread.remove(thread.tid.0);
    if process_inner.thread.len() > 0 {
        debug!(
            "thread {} terminated, process thread cnt {}",
            thread.tid.0,
            process_inner.thread.len(),
        );
        return;
    }
    debug!(
        "final thread {} terminated, process become zombie",
        thread.tid.0,
    );
    process_inner.set_zombie();
    for child in process_inner.children.iter() {
        unsafe {
            child.inner.lock().parent = Some(Arc::downgrade(INITPROC.as_ref().unwrap()));
            INITPROC
                .as_ref()
                .unwrap()
                .inner
                .lock()
                .children
                .push(child.clone());
        }
    }
    // TODO: Maybe we don't need to clear here?()
    process_inner.children.clear();
    let parent_prcess = {
        if let Some(parent_process) = process_inner.parent.as_ref() {
            parent_process.upgrade().unwrap()
        } else {
            panic!("initproc return !");
        }
    };
    drop(process_inner);
    debug!("Send SIGCHILD to parent {}", parent_prcess.get_pid());
    parent_prcess.inner_handler(|proc| proc.signals.send_signal(Signal::SIGCHLD))
}

/// Terminate the given thread
/// Note that the caller cannot hold the process inner's lock
pub fn terminate_given_thread(tid: usize, exit_code: i8) {
    if let Some(thread) = take_current_task().inner_handler(|proc| {
        proc.exit_code = exit_code;
        for (_, thread) in proc.thread.iter_mut().enumerate() {
            if let Some(t) = thread.upgrade() {
                if t.tid.0 == tid {
                    return Some(t);
                }
            } else {
                panic!(
                    "Weak thread pointer is invalid in process {}",
                    take_current_task().get_pid()
                );
            }
        }
        return None;
    }) {
        debug!("terminate given tid {}", tid);
        thread.terminate();
    }
}
