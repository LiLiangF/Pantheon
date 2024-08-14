//! 进程相关系统调用

use alloc::{
    string::{String, ToString},
    sync::Arc,
    vec::Vec,
};
use core::{
    borrow::{Borrow, BorrowMut},
    time::Duration,
};

use bitflags::bitflags;
use config::{CLOCK_FREQ, NSEC_PER_SEC};
use klog::sbi::shutdown;
use ktime::{
    get_time, get_time_duration,
    timer::{CLOCK_MANAGER, CLOCK_PROCESS_CPUTIME_ID},
};
use log::{debug, info, trace, warn};
use nix::{
    CloneFlags, CpuMask, CpuSet, CreateMode, OpenFlags, OtherInfo, RUsage, Resource, RobustList,
    SchedParam, SigCode, SigInfo, SigMask, Signal, TimeSpec, RLIMIT_NOFILE, RUSAGE_SELF,
    SCHED_OTHER,
};
use rand_core::block;
use sbi_rt::NoReason;
use task::ops::yield_now;
use utils::{
    async_utils::{block_on, suspend_now},
    errno::{Errno, Result},
};

use crate::{
    fs::{ext4::open, fdtable::RLimit, pipe::make_pipe},
    kmm::{check_mut_slice, copyout, translated_str},
    return_errno,
    syscall::{user_access::{check_and_clone_cstr_array, UserBufferWriter}, Syscall},
    task::{
        exit::terminate_all_tasks,
        manager::{PROCESS_GROUP_MANAGER, TASK_MANAGER},
        processor::{current_user_token, take_current_task, take_current_trap_cx},
        schedule::spawn_utask,
    },
};

pub static mut IS_LTP: usize = 0;
impl Syscall<'_> {
    // #define SYS_clone 220
    pub fn sys_do_fork(
        &self,
        flags: usize,
        stack: usize,
        ptid: usize,
        tls: usize,
        ctid: usize,
    ) -> Result {
        trace!(
            "[sys_do_fork] flags:{:x} stack:{:?} ptid {:?} tls {:?} ctid {:?}",
            flags,
            stack,
            ptid,
            tls,
            ctid
        );
        // let sig = flags & 0xff;
        let flags = CloneFlags::from_bits(flags & !0xff).unwrap();
        let current_task = self.task;
        info!(
            "[sys_do_fork] flags:{:?} stack:{:x} ptid {:x} tls {:x} ctid {:x}",
            flags, stack, ptid, tls, ctid
        );
        // let new_task = if flags.contains(CloneFlags::THREAD) {
        //     current_task.thread_fork(flags)
        // } else {
        //     current_task.process_fork(flags)}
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
            check_mut_slice(ptid as *mut u8, core::mem::size_of::<usize>());
            unsafe {
                *(ptid as *mut usize) = new_taskid;
            }
        }
        if flags.contains(CloneFlags::CHILD_SETTID) {
            check_mut_slice(ctid as *mut u8, core::mem::size_of::<usize>());
            // new_task.set_tid_address(ctid);
            unsafe {
                *(ctid as *mut usize) = new_taskid;
            }
        }
        if flags.contains(CloneFlags::CHILD_CLEARTID) {
            new_task.set_clear_tid_address(ctid);
        }
        if flags.contains(CloneFlags::SETTLS) {
            trap_cx.set_tp(tls);
        }
        // new_task.set_exitsignal(sig as u8);
        TASK_MANAGER.add(&new_task);
        trap_cx.set_a0(0);
        spawn_utask(new_task);
        Ok(new_taskid as isize)
    }

    /// #define SYS_execve 221

    pub async fn sys_exec(&self, path: usize, argv: usize, envp: usize) -> Result {
        info!(
            "[sys_exec] enter, path ptr {:#x} ,argv ptr {:#x}, envp ptr {:#x}",
            path, argv, envp
        );
        // let task = self.task;
        // task.check_lazy(argv.into());
        // task.check_lazy(envp.into());
        let path = path as *const u8;
        let argv = argv as *const *const u8;
        let envp = envp as *const *const u8;

        let mut path = translated_str(path);
        let mut args_vec: Vec<String> = Vec::new();
        let mut envs_vec: Vec<String> = Vec::new();
        if path.contains(".sh") {
            // if path.contains("iozone") {
            //     #[cfg(feature = "multi-harts")]
            //     wake_other_harts_hsm();
            // }
            path = "busybox".to_string();
            args_vec.push("busybox".to_string());
            args_vec.push("sh".to_string());
        } else if path.ends_with("ls") || path.ends_with("sleep") {
            path = "/busybox".to_string();
            args_vec.push("busybox".to_string());
        }
        if path.contains("ltp") {
            unsafe {
                IS_LTP = 1;
            }
        } else {
            unsafe {
                IS_LTP = 0;
            }
        }
        let task = self.task;
        let inner = task.pcb();
        _ = check_and_clone_cstr_array(&mut args_vec, argv)?;
        _ = check_and_clone_cstr_array(&mut envs_vec, envp)?;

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

    // #define SYS_wait4 260
    pub async fn sys_wait4(&self, pid: isize, exit_status_addr: usize, options: i32) -> Result {
        bitflags! {
            struct WaitOption: i32 {
                const WNOHANG = 1;
                const WUNTRACED = 1 << 1;
                const WCONTINUED = 1 << 3;
            }
        }

        #[derive(Debug, Clone, Copy)]
        pub enum PidSelection {
            Group(Option<usize>),
            Task(Option<usize>),
        }

        impl From<isize> for PidSelection {
            fn from(value: isize) -> Self {
                match value {
                    -1 => PidSelection::Task(None),
                    0 => PidSelection::Group(None),
                    x if x > 0 => PidSelection::Task(Some(x as usize)),
                    x => PidSelection::Group(Some(x as usize)),
                }
            }
        }
        info!("[sys_wait4]: enter, pid {}, options {:#x}", pid, options);
        let task = self.task;
        let options = WaitOption::from_bits(options).ok_or(Errno::EINVAL)?;
        let target: PidSelection = pid.into();
        let children = task.pcb().children.clone();
        if children.is_empty() {
            drop(children);
            return_errno!(Errno::ECHILD);
        }
        let target_task = match target {
            PidSelection::Task(None) => children.into_iter().find(|task| task.is_zombie()),
            PidSelection::Group(None) => unimplemented!(),
            PidSelection::Task(pid) => {
                if let Some(task) = children
                    .iter()
                    .find(|task| task.get_taskid() == pid.unwrap())
                    .cloned()
                {
                    if task.is_zombie() {
                        Some(task)
                    } else {
                        None
                    }
                } else {
                    return_errno!(Errno::ECHILD);
                }
            }
            PidSelection::Group(x) => unimplemented!(),
        };
        // drop(children);
        if let Some(res_task) = target_task {
            info!("sys_wait4 find a target task");
            if exit_status_addr != 0 {
                task.check_lazy(exit_status_addr.into());
                info!(
                    "[sys_wait4]: write pid to exit_status_ptr {:#x} before",
                    exit_status_addr
                );
                let exit_status_ptr = exit_status_addr as *mut i32;
                unsafe {
                    exit_status_ptr.write_volatile((res_task.exitcode() & 0xff) << 8);
                    info!(
                        "[sys_wait4]: write pid to exit_code_ptr after, exit code {:#x}",
                        (*exit_status_ptr & 0xff00) >> 8
                    );
                };
            }
            let taskid = res_task.get_taskid();
            // task.remove_child(&res_task);
            task.pcb().children.retain(|x| x.get_taskid() != taskid);
            TASK_MANAGER.remove(taskid);
            // assert_eq!(Arc::strong_count(&res_task), 1);
            drop(res_task);
            // drop(target_task);
            return Ok(taskid as isize);
        } else if options.contains(WaitOption::WNOHANG) {
            return Ok(0);
        } else {
            let (found_pid, exit_code) = loop {
                task.set_wake_up_signal(!*task.sig_mask() | SigMask::SIGCHLD);
                info!("suspend_now");
                suspend_now().await;
                let siginfo = task.pending_signals.lock().dequeue_except(SigMask::SIGCHLD);
                if let Some(siginfo) = siginfo {
                    if let OtherInfo::Extend {
                        si_pid,
                        si_status,
                        si_stime: _,
                        si_utime: _,
                    } = siginfo.otherinfo
                    {
                        match target {
                            PidSelection::Task(None) => break (si_pid, si_status),
                            PidSelection::Task(target_pid) => {
                                if si_pid as usize == target_pid.unwrap() {
                                    break (si_pid, si_status);
                                }
                            }
                            PidSelection::Group(_) => unimplemented!(),
                            PidSelection::Group(None) => unimplemented!(),
                        }
                    }
                } else {
                    return_errno!(Errno::EINTR);
                }
            };
            if exit_status_addr != 0 {
                task.check_lazy(exit_status_addr.into());
                info!(
                    "[sys_waitpid]: write pid to exit_status_ptr {:#x} before",
                    exit_status_addr
                );
                let exit_status_ptr = exit_status_addr as *mut i32;
                unsafe {
                    exit_status_ptr.write_volatile((exit_code.unwrap() & 0xff) << 8);
                    info!(
                        "[sys_waitpid]: write pid to exit_code_ptr after, exit code {:#x}",
                        (*exit_status_ptr & 0xff00) >> 8
                    );
                };
            }
            // let found_task = TASK_MANAGER.get(found_pid as usize).unwrap();
            task.pcb()
                .children
                .retain(|x| x.get_taskid() != found_pid as usize);
            // assert_eq!(Arc::strong_count(&found_task), 1);
            TASK_MANAGER.remove(found_pid as usize);
            // drop(found_task);
            return Ok(found_pid as isize);
        }
    }

    // #define SYS_exit 93
    pub fn sys_exit(&self, exit_code: i32) -> Result {
        let task = self.task;
        trace!(
            "[sys_exit]: exit code {}, task_id {}",
            exit_code,
            task.get_taskid(),
        );
        task.terminate();
        if task.is_group_leader() {
            info!("sys_exit task set exitcode");
            task.set_exitcode((exit_code & 0xFF) << 8 as i32);
        }

        Ok(0)
    }

    /// #define SYS_getppid 173
    pub fn sys_getppid(&self) -> Result {
        let current_task = self.task;

        let parent_process = current_task.pcb().parent.clone();
        Ok(parent_process.unwrap().upgrade().unwrap().get_taskid() as isize)
    }

    // #define SYS_getpid 172
    pub fn sys_getpid(&self) -> Result {
        Ok(self.task.tgid() as isize)
    }

    pub async fn sys_sched_yield(&self) -> Result {
        yield_now().await;
        Ok(0)
    }

    // #define set_tid_address 96
    pub fn sys_set_tid_address(&self, tidptr: usize) -> Result {
        let task = self.task;
        info!("[sys_set_tid_address] tid_ptr: {:#x}", tidptr);
        task.set_clear_tid_address(tidptr);
        Ok(task.get_taskid() as isize)
    }

    // setpgid 154
    // setpgid()函数将pid进程的进程组ID（PGID）设置为pgid.如果pid是0，
    // 则使用调用者的进程ID.如果pgid是0，
    // 则由pid指定的进程ID（PID）将用作进程组ID（PGID）.
    // 如果使用setpgid()函数将某进程组的一个进程指定到另一个进程组，
    // 则要求两个进程组是属于同一个会话.在这种情况下，进程和进程组的会话（ID）相同，
    // 进程可以加入到由pgid指定的进程组中.
    pub fn sys_setpgid(&self, pid: usize, pgid: usize) -> Result {
        if (pgid as isize) < 0 {
            return Err(Errno::EINVAL);
        }
        let current_task = self.task;
        info!("set pgid, pid {}, pgid {}", pid, pgid);
        if pid == 0 {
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
                    0 => old_pgid,
                    _ => pgid,
                };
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
    pub fn sys_getpgid(&self, pid: usize) -> Result {
        if pid == 0 {
            let pgid = self.task.get_pgid();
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
    }

    // getuid 174
    pub fn sys_getuid(&self) -> Result {
        info!("[sys_getuid]: 0");
        Ok(0)
    }

    // geteuid 175
    pub fn sys_geteuid(&self) -> Result {
        info!("[sys_getuid]: 0");
        Ok(0)
    }

    // set_robust_list 99
    pub fn sys_set_robust_list(&self, head: usize, len: usize) -> Result {
        info!("[sys_set_robust_list] head {:x}, len {:x}", head, len);
        if len != RobustList::HEAD_SIZE {
            return_errno!(Errno::EINVAL, "robust list head len missmatch:{:?}", len);
        }
        let task = self.task;
        task.pcb().robust_list.head = head;
        Ok(0)
    }

    // get_robust_list 100
    pub fn sys_get_robust_list(
        &self,
        pid: usize,
        head_ptr: *mut usize,
        len_ptr: *mut usize,
    ) -> Result {
        warn!("[sys_get_robust_list]");
        info!(
            "[sys_get_robust_list] pid {:?} head {:x}, len {:x}",
            pid, head_ptr as usize, len_ptr as usize
        );
        let tid = if pid == 0 {
            self.task.get_taskid()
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

    pub fn sys_gettid(&self) -> Result {
        let tid = self.task.get_taskid();
        Ok(tid as isize)
    }

    // 94
    pub fn sys_exit_group(&self, exit_code: i32) -> Result {
        // terminate_all_tasks();
        let task = self.task;
        let tasks = task.thread_group_map(|tgroup| {
            let mut tasks = Vec::new();
            for (_, task) in tgroup.tasks.iter_mut() {
                let task = task.upgrade().unwrap();
                trace!("terminate_all_tasks task id {}", task.get_taskid());
                tasks.push(task);
            }
            tasks
        });
        for t in tasks {
            t.terminate();
        }
        trace!("[sys_exit_group] taskid : {}", task.get_taskid());
        task.set_exitcode((exit_code & 0xFF) << 8);
        Ok(0)
    }

    // clock_gettime 113
    pub fn sys_clock_gettime(&self, clock_id: usize, ts: *mut u64) -> Result {
        let ts = ts as *mut TimeSpec;
        trace!(
            "[sys_clock_gettime] enter, clock_id: {}, ts: {:?}",
            clock_id,
            ts
        );

        if clock_id == CLOCK_PROCESS_CPUTIME_ID {
            let task = self.task;
            let mut user_time = Duration::ZERO;
            let mut sys_time = Duration::ZERO;
            for (_, thread) in task.thread_group.lock().tasks.iter() {
                if let Some(thread) = thread.upgrade() {
                    let threadinfo = unsafe { &(*thread.threadinfo.get()) };
                    user_time += threadinfo.timeinfo.utime;
                    sys_time += threadinfo.timeinfo.stime;
                }
            }

            let cpu_time = user_time + sys_time;
            trace!("[sys_clock_gettime] get process cpu time: {:?}", cpu_time);
            unsafe {
                ts.write_volatile(TimeSpec::from(cpu_time));
            }
            return Ok(0);
        }
        let manager_locked = CLOCK_MANAGER.lock();
        let clock = manager_locked.0.get(&clock_id);
        match clock {
            Some(clock) => {
                // trace!("[sys_clock_gettime] find the clock, clock id {}", clock_id);
                let dev_time = get_time_duration();
                let clock_time = dev_time + *clock;
                trace!("[sys_clock_gettime] get time {:?}", clock_time);
                unsafe {
                    ts.write_volatile(TimeSpec::from(clock_time));
                }
                return Ok(0);
            }
            None => {
                trace!("[sys_clock_gettime] Cannot find the clock: {}", clock_id);
                return Err(Errno::EINVAL);
            }
        }

        // if ts as usize == 0 {
        //     return Ok(0);
        // }
        // let ticks = get_time();
        // let sec = (ticks / CLOCK_FREQ) as u64;
        // let nsec = ((ticks % CLOCK_FREQ) * (NSEC_PER_SEC / CLOCK_FREQ)) as
        // u64; unsafe {
        //     *ts = sec;
        //     *{ ts.add(1) } = nsec;
        // }
        // // *translated_mut(token, ts) = sec;
        // // *translated_mut(token, unsafe { ts.add(1) }) = nsec;
        // Ok(0)
    }

    // prlimit64 261
    pub fn sys_prlimit64(
        &self,
        pid: usize,
        resource: u32,
        new_limit: *const RLimit,
        old_limit: *mut RLimit,
    ) -> Result {
        if pid == 0 {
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
    pub fn sys_sched_getaffinity(&self, pid: usize, cpusetsize: usize, mask: usize) -> Result {
        debug_assert_eq!(cpusetsize, core::mem::size_of::<CpuMask>());

        // The scheduler in the kernel maintains a bitmap that records the CPU affinity
        // information of processes or threads. When the sched_getaffinity system call
        // is invoked, the scheduler copies the corresponding bits from the bitmap to
        // the memory area pointed to by the mask pointer in the user space.
        if let Some(task) = TASK_MANAGER.get(pid) {
            if let Some(thread) = task.thread_group_map(|tgroup| {
                if let Some(thread) = tgroup.tasks.get(&pid) {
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
    pub fn sys_sched_setaffinity(&self, pid: usize, cpusetsize: usize, mask: usize) -> Result {
        debug_assert_eq!(cpusetsize, core::mem::size_of::<CpuMask>());

        // The scheduler in the kernel maintains a bitmap that records the CPU affinity
        // information of processes or threads. When the sched_getaffinity system call
        // is invoked, the scheduler copies the corresponding bits from the bitmap to
        // the memory area pointed to by the mask pointer in the user space.
        if let Some(task) = TASK_MANAGER.get(pid) {
            if let Some(thread) = task.thread_group_map(|tgroup| {
                if let Some(thread) = tgroup.tasks.get(&pid) {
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
    pub fn sys_sched_setscheduler(
        &self,
        pid: usize,
        policy: isize,
        param: *const SchedParam,
    ) -> Result {
        Ok(0)
    }

    pub fn sys_sched_getscheduler(&self, pid: usize) -> Result {
        Ok(SCHED_OTHER)
    }

    pub fn sys_sched_getparam(&self, pid: usize, param: *mut SchedParam) -> Result {
        let user_param = unsafe { &mut *param };
        user_param.set_priority(1);
        Ok(0)
    }

    // clock_getres 114
    pub fn sys_clock_getres(&self, clockid: usize, res: *mut TimeSpec) -> Result {
        if res.is_null() {
            return Ok(0);
        }
        let user_res = unsafe { &mut *res };
        // 赋值看的测试样例 TODO
        user_res.tv_sec = 0;
        user_res.tv_nsec = 1;
        Ok(0)
    }

    // // socketpair 199
    // pub fn sys_socketpair(domain: isize, _type: isize, _protocol: isize, sv:
    // usize) -> Result {     let task = self.task;
    //     let len = 2 * core::mem::size_of::<u32>();
    //     let user_sv: &mut [i32] = unsafe { core::slice::from_raw_parts_mut(sv as
    // *mut i32, len) };

    //     let (sv0, sv1) = make_pipe();

    //     let mut fd_table = task.fd_table.lock();
    //     let fd_limit = fd_table.rlimit.rlim_cur;
    //     let fd0 = fd_table.alloc_fd()? as usize;
    //     if fd0 >= fd_limit {
    //         return_errno!(Errno::EMFILE);
    //     }
    //     fd_table.table[fd0] = Some(sv0);

    //     let fd1 = fd_table.alloc_fd()? as usize;
    //     if fd1 >= fd_limit {
    //         return_errno!(Errno::EMFILE);
    //     }
    //     fd_table.table[fd1] = Some(sv1);

    //     user_sv[0] = fd0 as i32;
    //     user_sv[1] = fd1 as i32;
    //     Ok(0)
    // }

    // tkill 130
    pub fn sys_tkill(&self, tid: usize, signal: i32) -> Result {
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
    pub fn sys_getrusage(&self, who: isize, usage: *mut u8) -> Result {
        if who != RUSAGE_SELF {
            return_errno!(Errno::EINVAL, "currently only supports RUSAGE_SELF");
        }
        let mut userbuf_writer = UserBufferWriter::new(usage, core::mem::size_of::<RUsage>())?;
        let mut rusage = RUsage::new();
        // todo change way
        self.task.thread_group_map(|tgroup| {
            let mut utime = Duration::ZERO;
            let mut stime = Duration::ZERO;
            let mut start_time = Duration::ZERO;
            for (_, thread) in tgroup.tasks.iter() {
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
        Ok(0)
    }

    // 157
    pub fn sys_setsid(&self) -> Result {
        // creates a new session if the calling process is not a process group leader.
        // its session ID is made the same as its process ID (if it is a leader)
        let proc = self.task;
        let pid = proc.get_taskid();
        let pgid = proc.get_pgid();
        if pid != pgid {
            debug!("[sys_setsid] current process is a child");
            PROCESS_GROUP_MANAGER.set_pgid_by_pid(pid, pid, pgid);
            proc.set_pgid(pid);
        }
        Ok(pid as isize)
    }
}
