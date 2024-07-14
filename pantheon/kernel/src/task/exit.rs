use alloc::{sync::Arc, vec::Vec};

use config::INIT_PROCESS;
use klog::sbi::shutdown;
use log::{debug, info};
use nix::{OtherInfo, SigCode, SigInfo, Signal};

use crate::{
    kmm::check_mut_slice,
    task::{
        manager::TASK_MANAGER,
        processor::take_current_task,
        task::{Task, TaskStatus},
    },
};

/// Exit and terminate all tasks of the current process.
/// Note that the caller cannot hold the process inner's lock
// pub fn exit_and_terminate_all_tasks(exit_code: i8) {
//     debug!("exit and terminate all tasks, exit code {}", exit_code);
//     let tasks = take_current_task().pcb_map(|proc| {
//         let mut tasks: Vec<Arc<Task>> = Vec::new();
//         proc.exit_code = exit_code;
//         proc.task_status = TaskStatus::Zombie;
//         for task in proc.tasks.iter_mut() {
//             tasks.push(task.upgrade().unwrap());
//         }
//         tasks
//     });
//     for task in tasks {
//         task.terminate();
//     }
// }

pub fn terminate_all_tasks() {
    let tasks = take_current_task().pcb_map(|proc| {
        let mut tasks: Vec<Arc<Task>> = Vec::new();
        for (_, task) in proc.thread_group.tasks.iter_mut() {
            tasks.push(task.upgrade().unwrap());
        }
        tasks
    });
    for t in tasks {
        t.terminate();
    }
}

pub fn terminate_all_tasks_except_process() {
    let tasks = take_current_task().pcb_map(|proc| {
        let mut tasks: Vec<Arc<Task>> = Vec::new();
        for (_, task) in proc.thread_group.tasks.iter_mut() {
            tasks.push(task.upgrade().unwrap());
        }
        tasks
    });
    for t in tasks {
        if !t.is_group_leader() {
            t.terminate();
        }
    }
}

/// Things the task need to do when it terminated
pub fn handle_exit(task: &Arc<Task>) {
    info!("[handle_exit]: into handle");
    let tid = task.get_taskid();
    if tid == INIT_PROCESS {
        shutdown();
    }
    let mut tcb = task.pcb();
    // 将进程移到init proc下面
    if tcb.children.is_empty() {
        return;
    }
    for child in tcb.children.iter() {
        let initproc = TASK_MANAGER.init_proc();
        child.terminate();
        child.pcb().parent = Some(Arc::downgrade(&initproc));
        initproc.pcb().children.push(child.clone());
    }

    if let Some(tidaddress) = task.clear_child_tid() {
        check_mut_slice(tidaddress as *mut u8, core::mem::size_of::<usize>());
        unsafe {
            *(tidaddress as *mut u8) = 0;
        }
        tcb.futex_queue.wake(tidaddress as u32, 1);
    }
    // // todo 1.change to push signalinfo  2.lock 3.group leader
    if !task.is_group_leader() {
        tcb.thread_group.remove(tid);
        TASK_MANAGER.remove(tid);
    } else {
        if let Some(proc) = tcb.parent.clone() {
            let task = proc.upgrade().unwrap();
            let signo: usize = Signal::SIGCHLD.into();
            let siginfo = SigInfo {
                si_signo: signo as i32,
                si_code: SigCode::User,
                si_errno: 0,
                otherinfo: OtherInfo::Extend {
                    si_pid: task.tgid() as u32,
                    si_status: None,
                    si_utime: None,
                    si_stime: None,
                },
            };
            task.proc_recv_siginfo(siginfo);
        }
    }
}
