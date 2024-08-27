use alloc::{sync::Arc, vec::Vec};

use config::INIT_PROCESS;
use klog::sbi::shutdown;
use log::{debug, info, trace};
use nix::{OtherInfo, SigCode, SigInfo, Signal};

use crate::{
    kmm::check_mut_slice,
    knet::PORT_MANAGER,
    task::{
        manager::TASK_MANAGER,
        processor::take_current_task,
        task::{Task, TaskStatus},
    },
};

pub fn terminate_all_tasks() {
    let tasks = take_current_task().thread_group_map(|tgroup| {
        let mut tasks = Vec::new();
        for (_, task) in tgroup.tasks.iter_mut() {
            let task = task.upgrade().unwrap();
            trace!("terminate_all_tasks task id {}", task.get_taskid());
            tasks.push(task);
        }
        tasks
    });
    for t in tasks {
        trace!("task {:?} terminate",t.get_taskid());
        t.terminate();
    }
}

/// 任务退出时需要执行的操作
pub fn handle_exit(task: &Arc<Task>) {
    // 确保退出的任务不是初始进程
    assert_ne!(
        task.get_taskid(),
        INIT_PROCESS,
        "initproc die!!!, sepc {:#x}",
        task.trap_context_mut().sepc
    );
    info!("[handle_exit]: process/thread do exit");
    let tid = task.get_taskid();
    if tid == INIT_PROCESS {
        shutdown();
    }
    let mut pcb = task.pcb();

    if let Some(tidaddress) = task.clear_child_tid() {
        info!("[handle exit] clear child tid {:#x}", tidaddress);
        check_mut_slice(tidaddress as *mut u8, core::mem::size_of::<usize>());
        unsafe {
            *(tidaddress as *mut u8) = 0;
        }
        task.futex_queue.lock().wake(tidaddress as u32, 1);
    }
    // 如果任务是线程，直接从线程组和全局任务队列中删除即可
    // 不需要回收线程的资源
    if !task.is_group_leader() {
        pcb.children.clear();
        task.thread_group.lock().remove(tid);
        info!(
            "handle exit thread_group len {:?}",
            task.thread_group.lock().total_num()
        );
        TASK_MANAGER.remove(tid);
    } else {
        // 如果任务是进程，需要将进程的子进程加入到初始进程的子进程数组中初始化
        // 需要清空该进程的子进程
        if !pcb.children.is_empty() {
            for child in pcb.children.iter() {
                let initproc = TASK_MANAGER.init_proc();
                // child.terminate();
                child.pcb().parent = Some(Arc::downgrade(&initproc));
                initproc.pcb().children.push(child.clone());
            }
            pcb.children.clear();
        }
        // 父进程会执行waitpid系统调用等待子进程的退出
        // 向该进程的父进程发送退出的信号告知父进程的退出
        // 当父进程获取到这个信号后，才帮助子进程回收所有的资源
        if let Some(proc) = pcb.parent.clone() {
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
        } else {
            pcb.children.clear();
        }
        task.fd_table.lock().table.clear();
    }
}
