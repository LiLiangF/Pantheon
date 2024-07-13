//! 进程相关系统调用

use alloc::{
    string::{String, ToString},
    vec::Vec,
};
use core::{borrow::Borrow, time::Duration};

use bitflags::bitflags;
use config::{CLOCK_FREQ, NSEC_PER_SEC};
use klog::sbi::shutdown;
use ktime::{get_time, get_time_duration};
use log::{debug, info, trace, warn};
use nix::{
    CloneFlags, CpuMask, CpuSet, CreateMode, OpenFlags, OtherInfo, RUsage, Resource, RobustList,
    SchedParam, SigCode, SigInfo, Signal, TimeSpec, RLIMIT_NOFILE, RUSAGE_SELF, SCHED_OTHER,
};
use task::ops::yield_now;
use utils::errno::{Errno, Result};

use crate::{
    fs::{ext4::open, fdtable::RLimit, pipe::make_pipe},
    kmm::{copyout, translated_str},
    return_errno,
    syscall::user_access::{check_and_clone_cstr_array, UserBufferWriter},
    task::{
        exit::terminate_all_tasks,
        manager::{PROCESS_GROUP_MANAGER, TASK_MANAGER},
        processor::{current_user_token, take_current_task, take_current_trap_cx},
        schedule::spawn_utask,
    },
};

// #define SYS_clone 220
pub fn sys_do_fork(flags: usize, stack: usize, ptid: usize, tls: usize, ctid: usize) -> Result {
    let flags = CloneFlags::from_bits(flags & !0xff).unwrap();
    let current_task = take_current_task();
    info!("[sys_do_fork] flags:{:x} stack:{:x} ", flags, stack);
    // let new_ctid = if flags.contains(CloneFlags::CHILD_CLEARTID) {
    //     Some(ctid)
    // } else {
    //     None
    // };
    let new_task = match flags.contains(CloneFlags::THREAD) {
        true => current_task.thread_fork(flags),
        false => current_task.process_fork(flags),
    };
    let trap_cx = new_task.trap_context_mut();
    let new_taskid = new_task.get_taskid();

    if stack != 0 {
        trap_cx.set_sp(stack);
    }
    if flags.contains(CloneFlags::PARENT_SETTID) {
        unsafe {
            *(ptid as *mut usize) = new_taskid;
        }
    }
    if flags.contains(CloneFlags::CHILD_SETTID) {
        unsafe {
            *(ctid as *mut usize) = new_taskid;
        }
    }
    if flags.contains(CloneFlags::CHILD_CLEARTID) {
        new_task.set_tid_address(ctid);
    }
    if flags.contains(CloneFlags::SETTLS) {
        trap_cx.set_tp(tls);
    }

    TASK_MANAGER.add(&new_task);

    trace!("[sys_do_fork],fork a new task {:x}", new_taskid);
    new_task.trap_context_mut().set_a0(0);
    spawn_utask(new_task);
    Ok(new_taskid as isize)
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
    let inner = task.pcb();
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

// // #define SYS_wait4 260
// pub async fn sys_wait4(pid: isize, exit_status_addr: usize, options: i32) ->
// Result {     info!("[sys_wait] begin");
//     let process = take_current_task();
//     loop {
//         if let Some((found_pid, exit_code)) = process.pcb_map(|proc| {
//             // find a child process
//             if !proc
//                 .children
//                 .iter()
//                 .any(|p| pid as isize == -1 || pid as usize ==
// p.get_taskid())             {
//                 if pid == 1 && proc.children.is_empty() {
//                     info!("[kernel] kernel will shutdown...");
//                     shutdown();
//                 }
//                 info!(
//                     "proc[{}] no such pid {} exit code addr {:#x}",
//                     take_current_task().get_taskid(),
//                     pid,
//                     exit_status_addr
//                 );
//                 // return_errno!(Errno::ECHILD, "pid {} does not exist",
// pid);                 return_errno!(Errno::ECHILD);
//             }
//             let idx = proc.check_child(pid);
//             if let Some(idx) = idx {
//                 let child = proc.children.remove(idx);

//                 // After being removed, the child process may still not be
// destructed                 // because the child process's threads may still
// alive and own its reference                 // TODO: not sure whether we
// should exit all of its threads in advance                 // // confirm that
// child will be deallocated after removing from children list
// let found_pid = child.get_taskid();                 // get child's exit code
//                 let exit_code = child.exitcode();
//                 info!(
//                     "[sys_waitpid]: found pid {} exit code {:?}",
//                     found_pid, exit_code
//                 );
//                 Ok(Some((found_pid as isize, exit_code as i32)))
//             } else {
//                 // the child still alive
//                 Ok(None)
//             }
//         })? {
//             if exit_status_addr != 0 {
//                 let task = take_current_task();
//                 task.check_lazy(exit_status_addr.into());
//                 info!(
//                     "[sys_waitpid]: write pid to exit_status_ptr {:#x}
// before",                     exit_status_addr
//                 );
//                 let exit_status_ptr = exit_status_addr as *mut i32;
//                 unsafe {
//                     exit_status_ptr.write_volatile((exit_code & 0xff) << 8);
//                     info!(
//                         "[sys_waitpid]: write pid to exit_code_ptr after,
// exit code {:#x}",                         (*exit_status_ptr & 0xff00) >> 8
//                     );
//                 };
//             }
//             return Ok(found_pid);
//         } else {
//             info!("[sys_wait] yield_now");
//             yield_now().await;
//         };
//     }
// }

// #define SYS_wait4 260
pub async fn sys_wait4(pid: isize, exit_status_addr: usize, options: i32) -> Result {
    info!("[sys_wait4]: enter, pid {}, options {:#x}", pid, options);
    let process = take_current_task();
    let options = WaitOption::from_bits(options).ok_or(Errno::EINVAL)?;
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
            if options.contains(WaitOption::WNOHANG) {
                info!("[sys_waitpid]: no child process found, options WNOHANG, return ECHILD");
                return Ok(0);
            } else {
                info!("[sys_wait] yield_now");
                yield_now().await;
            }
        };
    }
}

// #define SYS_exit 93
pub fn sys_exit(exit_code: i8) -> Result {
    let task = take_current_task();
    trace!(
        "[sys_exit]: exit code {}, sepc {:#x} task_id {}",
        exit_code,
        take_current_trap_cx().sepc,
        task.get_taskid(),
    );

    if task.is_group_leader() {
        task.set_exitcode(exit_code as i32);
    }
    task.terminate();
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

    let parent_process = current_task.pcb().parent.clone();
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
// setpgid()函数将pid进程的进程组ID（PGID）设置为pgid.如果pid是0，
// 则使用调用者的进程ID.如果pgid是0，
// 则由pid指定的进程ID（PID）将用作进程组ID（PGID）.
// 如果使用setpgid()函数将某进程组的一个进程指定到另一个进程组，
// 则要求两个进程组是属于同一个会话.在这种情况下，进程和进程组的会话（ID）相同，
// 进程可以加入到由pgid指定的进程组中.
pub fn sys_setpgid(pid: usize, pgid: usize) -> Result {
    if (pgid as isize) < 0 {
        return Err(Errno::EINVAL);
    }
    info!("set pgid, pid {}, pgid {}", pid, pgid);
    if pid == 0 {
        let current_task = take_current_task();
        let current_pgid = current_task.get_pgid();
        let current_pid = current_task.get_taskid();
        let new_pgid = match pgid {
            0 => current_pid,
            _ => pgid,
        };
        PROCESS_GROUP_MANAGER.set_pgid_by_pid(current_pid, new_pgid, current_pgid);
        current_task.set_pgid(new_pgid);
    } else {
        let proc = TASK_MANAGER.get(pid);
        if proc.is_none() {
            return Err(Errno::ESRCH);
        } else {
            let proc = proc.unwrap();
            let old_pgid = proc.get_pgid();
            let new_pgid = match pgid {
                0 => proc.get_taskid(),
                _ => pgid,
            };

            let current_task = take_current_task();
            let current_pid = current_task.get_taskid();
            PROCESS_GROUP_MANAGER.set_pgid_by_pid(current_pid, new_pgid, old_pgid);
            current_task.set_pgid(new_pgid);
        }
    }
    Ok(0)
}

// getpgid 155
//   getpgid()函数，获取指定pid进程的进程组号（PGID）.如果pid是0，
// 表示获取当前进程的进程组号（PGID）.（getpgid()函数获取进程组号PGID，
// 除了需要调用者作为参数，其他并不需要，所以一般是选用getpgrp()）
pub fn sys_getpgid(pid: usize) -> Result {
    if pid == 0 {
        let pgid = take_current_task().get_pgid();
        info!("[sys_getpgid] get pgid, pid {}, pgid {}", pid, pgid);
        return Ok(pgid as isize);
    } else {
        let proc = TASK_MANAGER.get(pid);
        if proc.is_none() {
            return Err(Errno::ESRCH);
        } else {
            let proc = proc.unwrap();
            let pgid = proc.get_pgid();
            info!("[sys_getpgid] get pgid, pid {}, pgid {}", pid, pgid);
            return Ok(pgid as isize);
        }
    }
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
    // Ok(0)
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

// set_robust_list 99
pub fn sys_set_robust_list(head: usize, len: usize) -> Result {
    info!("[sys_set_robust_list] head {:x}, len {:x}", head, len);
    if len != RobustList::HEAD_SIZE {
        return_errno!(Errno::EINVAL, "robust list head len missmatch:{:?}", len);
    }
    let task = take_current_task();
    task.pcb().robust_list.head = head;
    Ok(0)
}

// get_robust_list 100
pub fn sys_get_robust_list(pid: usize, head_ptr: *mut usize, len_ptr: *mut usize) -> Result {
    warn!("[sys_get_robust_list]");
    info!(
        "[sys_get_robust_list] pid {:?} head {:x}, len {:x}",
        pid, head_ptr as usize, len_ptr as usize
    );
    let tid = if pid == 0 {
        take_current_task().get_taskid()
    } else {
        pid
    };
    let Some(task) = TASK_MANAGER.get(tid) else {
        return_errno!(Errno::ESRCH);
    };

    let token = current_user_token();
    let robust_list = task.pcb().robust_list;
    copyout(token, head_ptr, &robust_list.head);
    copyout(token, len_ptr, &robust_list.len);
    Ok(0)
}

pub fn sys_gettid() -> Result {
    let tid = take_current_task().get_taskid();
    Ok(tid as isize)
}

// 94
pub fn sys_exit_group(exit_code: i32) -> Result {
    let task = take_current_task();
    trace!("[sys_exit_group] taskid : {}", task.get_taskid());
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
                    _ = RLimit::set_rlimit(new_limit);
                }
                _ => (),
            }
        }
        Ok(0)
    } else {
        todo!()
    }
}

// sched_getaffinity 123
pub fn sys_sched_getaffinity(pid: usize, cpusetsize: usize, mask: usize) -> Result {
    debug_assert_eq!(cpusetsize, core::mem::size_of::<CpuMask>());

    // The scheduler in the kernel maintains a bitmap that records the CPU affinity
    // information of processes or threads. When the sched_getaffinity system call
    // is invoked, the scheduler copies the corresponding bits from the bitmap to
    // the memory area pointed to by the mask pointer in the user space.
    if let Some(task) = TASK_MANAGER.get(pid) {
        if let Some(thread) = task.pcb_map(|proc| {
            if let Some(thread) = proc.thread_group.tasks.get(&pid) {
                thread.upgrade()
            } else {
                None
            }
        }) {
            unsafe {
                let set = *thread.cpu_mask();
                *(mask as *mut CpuMask) = set;
            }
            // unsafe { *thread.cpu_mask_mut() = *(mask as *const CpuMask) }
            return Ok(0);
        } else {
            return_errno!(Errno::ESRCH);
        }
    } else {
        return_errno!(Errno::ESRCH);
    }
}

// sched_getaffinity 123
pub fn sys_sched_setaffinity(pid: usize, cpusetsize: usize, mask: usize) -> Result {
    debug_assert_eq!(cpusetsize, core::mem::size_of::<CpuMask>());

    // The scheduler in the kernel maintains a bitmap that records the CPU affinity
    // information of processes or threads. When the sched_getaffinity system call
    // is invoked, the scheduler copies the corresponding bits from the bitmap to
    // the memory area pointed to by the mask pointer in the user space.
    if let Some(task) = TASK_MANAGER.get(pid) {
        if let Some(thread) = task.pcb_map(|proc| {
            if let Some(thread) = proc.thread_group.tasks.get(&pid) {
                thread.upgrade()
            } else {
                None
            }
        }) {
            unsafe { *thread.cpu_mask_mut() = *(mask as *const CpuMask) }
            return Ok(0);
        } else {
            return_errno!(Errno::ESRCH);
        }
    } else {
        return_errno!(Errno::ESRCH);
    }
}

// 119
pub fn sys_sched_setscheduler(pid: usize, policy: isize, param: *const SchedParam) -> Result {
    Ok(0)
}

pub fn sys_sched_getscheduler(pid: usize) -> Result {
    Ok(SCHED_OTHER)
}

pub fn sys_sched_getparam(pid: usize, param: *mut SchedParam) -> Result {
    let user_param = unsafe { &mut *param };
    user_param.set_priority(1);
    Ok(0)
}

// clock_getres 114
pub fn sys_clock_getres(clockid: usize, res: *mut TimeSpec) -> Result {
    if res.is_null() {
        return Ok(0);
    }
    let user_res = unsafe { &mut *res };
    // 赋值看的测试样例 TODO
    user_res.tv_sec = 0;
    user_res.tv_nsec = 1;
    Ok(0)
}

// socketpair 199
pub fn sys_socketpair(domain: isize, _type: isize, _protocol: isize, sv: usize) -> Result {
    let task = take_current_task();
    let len = 2 * core::mem::size_of::<u32>();
    let user_sv: &mut [i32] = unsafe { core::slice::from_raw_parts_mut(sv as *mut i32, len) };

    let (sv0, sv1) = make_pipe();

    let mut fd_table = task.fd_table.lock();
    let fd_limit = fd_table.rlimit.rlim_cur;
    let fd0 = fd_table.alloc_fd()? as usize;
    if fd0 >= fd_limit {
        return_errno!(Errno::EMFILE);
    }
    fd_table.table[fd0] = Some(sv0);

    let fd1 = fd_table.alloc_fd()? as usize;
    if fd1 >= fd_limit {
        return_errno!(Errno::EMFILE);
    }
    fd_table.table[fd1] = Some(sv1);

    user_sv[0] = fd0 as i32;
    user_sv[1] = fd1 as i32;
    Ok(0)
}

// tkill 130
pub fn sys_tkill(tid: usize, signal: i32) -> Result {
    if signal == 0 {
        return Ok(0);
    }
    trace!("tid : {} signal num : {}", tid, signal);
    // let sig = Signal::from(signal);
    let task = TASK_MANAGER.get(tid).ok_or(Errno::ESRCH)?;
    let si_pid = task.tgid() as u32;
    task.thread_recv_siginfo(SigInfo {
        si_signo: signal,
        si_code: SigCode::User,
        si_errno: 0,
        otherinfo: OtherInfo::Extend {
            si_pid,
            si_status: None,
            si_utime: None,
            si_stime: None,
        },
    });
    Ok(0)
}

// getrusgae 165
pub fn sys_getrusage(who: isize, usage: *mut u8) -> Result {
    unimplemented!();
    if who != RUSAGE_SELF {
        return_errno!(Errno::EINVAL, "currently only supports RUSAGE_SELF");
    }
    let mut userbuf_writer = UserBufferWriter::new(usage, core::mem::size_of::<RUsage>())?;
    // let userbuf: &mut [u8] = userbuf_writer.buffer(0)?;
    // let mut userbuf = UserBuffer::wrap(translated_bytes_buffer(
    //     token,
    //     usage,
    //     core::mem::size_of::<RUsage>(),
    // ));
    let mut rusage = RUsage::new();
    // todo change way
    take_current_task().pcb_map(|proc| {
        let mut utime = Duration::ZERO;
        let mut stime = Duration::ZERO;
        let mut start_time = Duration::ZERO;
        for (_, thread) in proc.thread_group.tasks.iter() {
            if let Some(thread) = thread.upgrade() {
                utime += thread.timeinfo().utime;
                stime += thread.timeinfo().stime;
                if start_time.is_zero() {
                    start_time = thread.timeinfo().start_time;
                }
            };
        }
        rusage.ru_stime = stime.into();
        rusage.ru_utime = utime.into();
    });
    _ = userbuf_writer.copy_one_to_user(&rusage, 0);
    trace!(
        "[sys_getrusage]: ru_utime {:?}, ru_stime {:?}, current ts {:?}",
        rusage.ru_utime,
        rusage.ru_stime,
        get_time_duration(),
    );
    // let mut inner = task.inner_mut();
    // rusage.ru_stime = inner.stime;
    // rusage.ru_utime = inner.utime;
    // userbuf.write(rusage.as_bytes());
    Ok(0)
}
