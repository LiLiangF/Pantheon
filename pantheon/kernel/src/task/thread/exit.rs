use alloc::{sync::Arc, vec::Vec};

use log::{debug, info};
use nix::Signal;

use crate::task::{
    manager::TASK_MANAGER,
    processor::take_current_task,
    task::{Task, TaskStatus},
};

/// Exit and terminate all tasks of the current process.
/// Note that the caller cannot hold the process inner's lock
pub fn exit_and_terminate_all_tasks(exit_code: i8) {
    debug!("exit and terminate all tasks, exit code {}", exit_code);
    let tasks = take_current_task().tcb_map(|proc| {
        let mut tasks: Vec<Arc<Task>> = Vec::new();
        proc.exit_code = exit_code;
        proc.task_status = TaskStatus::Zombie;
        for task in proc.tasks.iter_mut() {
            tasks.push(task.upgrade().unwrap());
        }
        tasks
    });
    for task in tasks {
        task.terminate();
    }
}

/// Terminate all tasks of the current process except main task(i.e. idx =
/// 0). Note that the caller cannot hold the process inner's lock
pub fn terminate_all_tasks() {
    let tasks = take_current_task().tcb_map(|proc| {
        let mut tasks: Vec<Arc<Task>> = Vec::new();
        for task in proc.tasks.iter_mut() {
            tasks.push(task.upgrade().unwrap());
        }
        tasks
    });
    for task in tasks {
        task.terminate();
    }
}

pub fn terminate_all_tasks_except_process() {
    let tasks = take_current_task().tcb_map(|proc| {
        let mut tasks: Vec<Arc<Task>> = Vec::new();
        for (i, task) in proc.tasks.iter_mut().enumerate() {
            if i == 0 {
                continue;
            }
            tasks.push(task.upgrade().unwrap());
        }
        tasks
    });
    for task in tasks {
        info!("task terminate");
        task.terminate();
    }
}

/// Things the task need to do when it terminated
pub fn handle_exit(task: &Arc<Task>) {
    info!("[handle_exit]: into handle");
    if task.get_taskid() == 1 {
        panic!("initproc return");
    }
    let inner = unsafe { &mut (*task.inner.get()) };
    let tcb = task.lock();

    // process_inner.tasks.remove(task.get_taskid());
    // if process_inner.tasks.len() > 0 {
    //     debug!(
    //         "task {} terminated, process task cnt {}",
    //         task.get_taskid(),
    //         process_inner.tasks.len(),
    //     );
    //     return;
    // }
    // debug!(
    //     "final task {} terminated, process become zombie",
    //     task.get_taskid(),
    // );
    // task.set_zombie();
    // process_inner.set_zombie();
    for child in tcb.children.iter() {
        unsafe {
            // child.set_zombie();
            let proc = TASK_MANAGER.init_proc();
            child.lock().parent = Some(Arc::downgrade(&proc));
            // INITPROC
            //     .as_ref()
            //     .unwrap()
            //     .lock()
            //     .children
            //     .push(child.clone());
            proc.lock().children.push(child.clone());
            // proc.lock().children.extend(child.clone());
        }
    }
    // TODO: Maybe we don't need to clear here?()
    // process_inner.children.clear();
    // let parent_prcess = {
    //     if let Some(parent_process) = process_inner.parent.as_ref() {
    //         parent_process.upgrade().unwrap()
    //     } else {
    //         panic!("initproc return !");
    //     }
    // };
    // drop(process_inner);
    // debug!("Send SIGCHILD to parent {}", parent_prcess.get_pid());
    // parent_prcess.inner_handler(|proc|
    // proc.signals.send_signal(Signal::SIGCHLD))
    if !task.process.is_none() {
        info!("remove process task");
        task.lock().tasks.remove(task.get_taskid());
    } else {
        task.signals.lock().send_signal(Signal::SIGCHLD);
    }
}

/// Terminate the given task
/// Note that the caller cannot hold the process inner's lock
pub fn terminate_given_task(tid: usize, exit_code: i8) {
    if let Some(task) = take_current_task().tcb_map(|proc| {
        proc.exit_code = exit_code;
        for (_, task) in proc.tasks.iter_mut().enumerate() {
            if let Some(t) = task.upgrade() {
                if t.task_id.0 == tid {
                    return Some(t);
                }
            } else {
                panic!(
                    "Weak task pointer is invalid in process {}",
                    take_current_task().get_taskid()
                );
            }
        }
        return None;
    }) {
        debug!("terminate given task id {}", tid);
        task.terminate();
    }
}
