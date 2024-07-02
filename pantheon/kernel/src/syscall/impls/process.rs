//! 进程相关系统调用

use alloc::{
    string::{String, ToString},
    vec::Vec,
};

use bitflags::bitflags;
use config::{CLOCK_FREQ, NSEC_PER_SEC};
use klog::sbi::shutdown;
use ktime::get_time;
use log::{debug, info, warn};
use nix::{CloneFlags, CreateMode, OpenFlags, Resource, Signal, RLIMIT_NOFILE};
use task::ops::yield_now;
use utils::errno::{Errno, Result};

use crate::{
    fs::{fat32::open, fdtable::RLimit},
    kmm::{copyout, translated_str},
    return_errno,
    syscall::user_access::check_and_clone_cstr_array,
    task::{
        exit::terminate_all_tasks,
        manager::TASK_MANAGER,
        processor::{current_user_token, take_current_task, take_current_trap_cx},
        schedule::spawn_utask,
    },
};

// #define SYS_clone 220
pub fn sys_do_fork(flags: usize, stack: usize, _ptid: usize, _tls: usize, ctid: usize) -> Result {
    let flags = CloneFlags::from_bits(flags & !0xff).unwrap();
    let current_task = take_current_task();
    info!("[sys_do_fork] flags:{:x} stack:{:x} ", flags, stack);
    let stack = match stack as usize {
        0 => None,
        _ => Some(stack as usize),
    };
    let ctid = if flags.contains(CloneFlags::CHILD_CLEARTID) {
        Some(ctid)
    } else {
        None
    };
    let new_task = match flags.contains(CloneFlags::THREAD) {
        true => current_task.thread_fork(stack, flags, ctid),
        false => current_task.process_fork(stack, flags, ctid),
    };

    TASK_MANAGER.add(&new_task);
    let task_id = new_task.get_taskid();
    info!("[sys_do_fork],fork a new task {:x}", task_id);
    new_task.trap_context_mut().set_a0(0);
    spawn_utask(new_task);
    Ok(task_id as isize)
}

/// #define SYS_execve 221
///
/// 功能：执行一个指定的程序；
///
/// 输入：
///
/// - path: 待执行程序路径名称，
/// - argv: 程序的参数，
/// - envp: 环境变量的数组指针
///
/// 返回值：成功不返回，失败返回-1；
///
/// ```c
/// const char *path, char *const argv[], char *const envp[];
/// int ret = syscall(SYS_execve, path, argv, envp);
/// ```
pub async fn sys_exec(path: usize, argv: usize, envp: usize) -> Result {
    info!(
        "[sys_exec] enter, path ptr {:#x} ,argv ptr {:#x}, envp ptr {:#x}",
        path, argv, envp
    );
    let path = path as *const u8;
    let argv = argv as *const *const u8;
    let envp = envp as *const *const u8;

    let mut path = translated_str(path);
    let mut args_vec: Vec<String> = Vec::new();
    let mut envs_vec: Vec<String> = Vec::new();
    if path.ends_with(".sh") {
        // if path.contains("iozone") {
        //     #[cfg(feature = "multi-harts")]
        //     wake_other_harts_hsm();
        // }
        path = "busybox".to_string();
        args_vec.push("sh".to_string());
    } else if path.ends_with("ls") {
        path = "/busybox".to_string();
        args_vec.push("busybox".to_string());
    }
    let task = take_current_task();
    let inner = task.lock();
    check_and_clone_cstr_array(&mut args_vec, argv)?;
    check_and_clone_cstr_array(&mut envs_vec, envp)?;

    envs_vec.push("PATH=/".to_string());
    envs_vec.push("LD_LIBRARY_PATH=/".to_string());

    let new_path = inner.current_path.clone().cd(path);
    let app_inode = open(new_path.clone(), OpenFlags::O_RDONLY, CreateMode::empty())?;
    if app_inode.file_size() < 64 {
        return_errno!(Errno::ENOEXEC);
    }
    drop(inner);
    task.exec(app_inode, args_vec, envs_vec).await;
    Ok(0 as isize)
}

bitflags! {
    struct WaitOption: i32 {
        const WNOHANG = 1;
        const WUNTRACED = 1 << 1;
        const WCONTINUED = 1 << 3;
    }
}

struct WaitFuture {
    options: WaitOption,
    pid: usize,
    exit_status_addr: usize,
}

impl WaitFuture {
    fn new(options: WaitOption, pid: usize, exit_status_addr: usize) -> Self {
        Self {
            options,
            pid,
            exit_status_addr,
        }
    }
}

// #define SYS_wait4 260
pub async fn sys_wait4(pid: isize, exit_status_addr: usize, options: i32) -> Result {
    info!("[sys_wait] begin");
    let process = take_current_task();
    loop {
        if let Some((found_pid, exit_code)) = process.pcb_map(|proc| {
            // find a child process
            if !proc
                .children
                .iter()
                .any(|p| pid as isize == -1 || pid as usize == p.get_taskid())
            {
                if pid == 1 && proc.children.is_empty() {
                    info!("[kernel] kernel will shutdown...");
                    shutdown();
                }
                info!(
                    "proc[{}] no such pid {} exit code addr {:#x}",
                    take_current_task().get_taskid(),
                    pid,
                    exit_status_addr
                );
                // return_errno!(Errno::ECHILD, "pid {} does not exist", pid);
                return_errno!(Errno::ECHILD);
            }
            let idx = proc.check_child(pid);
            if let Some(idx) = idx {
                let child = proc.children.remove(idx);

                // After being removed, the child process may still not be destructed
                // because the child process's threads may still alive and own its reference
                // TODO: not sure whether we should exit all of its threads in advance
                // // confirm that child will be deallocated after removing from children list
                let found_pid = child.get_taskid();
                // get child's exit code
                let exit_code = child.exitcode();
                info!(
                    "[sys_waitpid]: found pid {} exit code {:?}",
                    found_pid, exit_code
                );
                Ok(Some((found_pid as isize, exit_code as i32)))
            } else {
                // the child still alive
                Ok(None)
            }
        })? {
            if exit_status_addr != 0 {
                let task = take_current_task();
                task.check_lazy(exit_status_addr.into());
                info!(
                    "[sys_waitpid]: write pid to exit_status_ptr {:#x} before",
                    exit_status_addr
                );
                let exit_status_ptr = exit_status_addr as *mut i32;
                unsafe {
                    exit_status_ptr.write_volatile((exit_code & 0xff) << 8);
                    info!(
                        "[sys_waitpid]: write pid to exit_code_ptr after, exit code {:#x}",
                        (*exit_status_ptr & 0xff00) >> 8
                    );
                };
            }
            return Ok(found_pid);
        } else {
            info!("[sys_wait] yield_now");
            yield_now().await;
        };
    }
}

// #define SYS_exit 93
pub fn sys_exit(exit_code: i8) -> Result {
    info!(
        "[sys_exit]: exit code {}, sepc {:#x}",
        exit_code,
        take_current_trap_cx().sepc
    );
    let task = take_current_task();
    task.terminate();
    if task.is_group_leader() {
        task.set_exitcode(exit_code as i32);
    }
    // terminate_given_task(tid, exit_code);
    Ok(0)
}

/// #define SYS_getppid 173
///
/// 功能：获取父进程ID；
///
/// 输入：系统调用ID；
///
/// 返回值：成功返回父进程ID；
///
/// ```c
/// pid_t ret = syscall(SYS_getppid);
/// ```
pub fn sys_getppid() -> Result {
    let current_task = take_current_task();

    let parent_process = current_task.lock().parent.clone();
    Ok(parent_process.unwrap().upgrade().unwrap().get_taskid() as isize)
}

// #define SYS_getpid 172
pub fn sys_getpid() -> Result {
    Ok(take_current_task().tgid() as isize)
}

pub async fn sys_sched_yield() -> Result {
    yield_now().await;
    Ok(0)
}

// #define set_tid_address 96
pub fn sys_set_tid_address(tidptr: usize) -> Result {
    let task = take_current_task();
    info!("[sys_set_tid_address] tid_ptr: {:#x}", tidptr);
    task.set_tid_address(tidptr);
    Ok(task.get_taskid() as isize)
}

// setpgid 154
pub fn sys_setpgid(pid: usize, pgid: usize) -> Result {
    if (pgid as isize) < 0 {
        return Err(Errno::EINVAL);
    }
    info!("set pgid, pid {}, pgid {}", pid, pgid);
    Ok(0)
}

// getpgid 155
// todo add process_group
pub fn sys_getpgid(pid: usize) -> Result {
    // if pid == 0 {
    //     let task = take_current_task();
    //     let pgid = task.get_leader_id();
    //     info!("[sys_getpgid] pid :{}, pgid :{}", pid, pgid);
    //     Ok(pgid as isize)
    // } else {
    //     let task = TASK_MANAGER.get(pid);
    //     if !task.is_none() {
    //         let pgid = task.unwrap().get_leader_id();
    //         info!("[sys_getpgid] pid :{}, pgid :{}", pid, pgid);
    //         Ok(pgid as isize)
    //     } else {
    //         Err(Errno::ESRCH)
    //     }
    // }
    Ok(0)
}

// getuid 174
pub fn sys_getuid() -> Result {
    info!("[sys_getuid]: 0");
    Ok(0)
}

// geteuid 175
pub fn sys_geteuid() -> Result {
    info!("[sys_getuid]: 0");
    Ok(0)
}

// get_robust_list 100
pub fn sys_get_robust_list(_pid: usize, _head_ptr: *mut usize, _len_ptr: *mut usize) -> Result {
    // warn!("[sys_get_robust_list]");
    // let task = if pid == 0 {
    //     take_current_task()
    // } else {
    //     match TASK_MANAGER.get(pid).as_ref() {
    //         Some(tsk) => tsk,
    //         None => return_errno!(Errno::ESRCH, "no such pid:{:?}", pid),
    //     }
    // };
    // let token = current_user_token();
    // // let inner = task.inner_ref();
    // let robust_list = task.lock().robust_list;
    // copyout(token, head_ptr, &robust_list.head);
    // copyout(token, len_ptr, &robust_list.len);
    // drop(inner);
    Ok(0)
}

pub fn sys_gettid() -> Result {
    let tid = take_current_task().get_taskid();
    Ok(tid as isize)
}

pub fn sys_exit_group(exit_code: i32) -> Result {
    let task = take_current_task();
    terminate_all_tasks();
    task.set_exitcode(exit_code);
    Ok(0)
}

// clock_gettime 113
pub fn sys_clock_gettime(_clk_id: usize, ts: *mut u64) -> Result {
    if ts as usize == 0 {
        return Ok(0);
    }
    // let token = current_user_token();
    let ticks = get_time();
    let sec = (ticks / CLOCK_FREQ) as u64;
    let nsec = ((ticks % CLOCK_FREQ) * (NSEC_PER_SEC / CLOCK_FREQ)) as u64;
    unsafe {
        *ts = sec;
        *{ ts.add(1) } = nsec;
    }
    // *translated_mut(token, ts) = sec;
    // *translated_mut(token, unsafe { ts.add(1) }) = nsec;
    Ok(0)
}

// prlimit64 261
pub fn sys_prlimit64(
    pid: usize,
    resource: u32,
    new_limit: *const RLimit,
    old_limit: *mut RLimit,
) -> Result {
    if pid == 0 {
        let task = take_current_task();
        let resource = if resource == 7 {
            Resource::NOFILE
        } else {
            Resource::ILLEAGAL
        };
        if !old_limit.is_null() {
            match resource {
                Resource::NOFILE => {
                    let rlimit_nofile = RLimit::get_rlimit(RLIMIT_NOFILE);
                    unsafe {
                        *old_limit = rlimit_nofile;
                    }
                }
                _ => (),
            }
        }
        if !new_limit.is_null() {
            let new_limit = unsafe { &*new_limit };
            match resource {
                Resource::NOFILE => {
                    RLimit::set_rlimit(new_limit);
                }
                _ => (),
            }
        }
        Ok(0)
    } else {
        todo!()
    }
}
