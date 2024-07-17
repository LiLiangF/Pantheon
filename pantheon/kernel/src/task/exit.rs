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
    assert_ne!(
        task.get_taskid(),
        INIT_PROCESS,
        "initproc die!!!, sepc {:#x}",
        task.trap_context_mut().sepc
    );
    info!("[handle_exit]: into handle");
    let tid = task.get_taskid();
    if tid == INIT_PROCESS {
        shutdown();
    }
    let mut tcb = task.pcb();
    // 将进程移到init proc下面

    if !tcb.children.is_empty() {
        for child in tcb.children.iter() {
            // if tcb.children.is_empty() {
            //     return;
            // }
            let initproc = TASK_MANAGER.init_proc();
            // child.terminate();
            child.pcb().parent = Some(Arc::downgrade(&initproc));
            initproc.pcb().children.push(child.clone());
        }
    }

    tcb.children.clear();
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
            let parent = proc.upgrade().unwrap();
            let signo: i32 = Signal::SIGCHLD.into();
            let siginfo = SigInfo {
                si_signo: signo,
                si_code: SigCode::User,
                si_errno: 0,
                otherinfo: OtherInfo::Extend {
                    si_pid: task.tgid() as u32,
                    si_status: Some(task.exitcode()),
                    si_utime: None,
                    si_stime: None,
                },
            };
            parent.proc_recv_siginfo(siginfo);
        }
    }
}
