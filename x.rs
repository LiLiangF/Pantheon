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
                let taskid = child.get_taskid();
                info!("child taskid {:?}", taskid);
                TASK_MANAGER.remove(taskid);
                // assert_eq!(Arc::strong_count(&child), 1);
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
                yield_now().await;
            }
        };
    }
}

// #define SYS_wait4 260
pub async fn sys_wait4(pid: isize, exit_status_addr: usize, options: i32) -> Result {
    info!("[sys_wait4]: enter, pid {}, options {:#x}", pid, options);
    let task = take_current_task();
    let options = WaitOption::from_bits(options).ok_or(Errno::EINVAL)?;
    let target: PidSelection = pid.into();
    let children = task.pcb().children.clone();
    if children.is_empty() {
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
    if let Some(res_task) = target_task {
        info!("sys_wait4 find a target task");
        if exit_status_addr != 0 {
            task.check_lazy(exit_status_addr.into());
            info!(
                "[sys_waitpid]: write pid to exit_status_ptr {:#x} before",
                exit_status_addr
            );
            let exit_status_ptr = exit_status_addr as *mut i32;
            unsafe {
                exit_status_ptr.write_volatile((res_task.exitcode() & 0xff) << 8);
                info!(
                    "[sys_waitpid]: write pid to exit_code_ptr after, exit code {:#x}",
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

pub fn wake(&mut self, uaddr: u32, n: u32) -> usize {
    let mut count = 0;
    if let Some(waiters) = self.get_waiters(uaddr) {
        // while let Some((id, waiter)) = pop_waiter(waiters) {
        //     info!("[FutexQueue::wake] wake up {}", id);
        //     waiter.wake();
        //     count += 1;
        //     if count == n {
        //         break;
        //     }
        // }
        for i in 0..n {
            if waiters.is_empty() {
                return i as usize;
            }
            let waiter = waiters.pop_first().unwrap();
            info!("[FutexQueue::wake] wake up {}", waiter.0);
            waiter.1.wake();
        }
        return n as usize;
    } else {
        return 0;
    }
    info!(
        "[futex] wake {} waiters in uaddr {:#x}, expect to wake {} waiters",
        count, uaddr, n,
    );
    // count as usize
}


b_malloc_sparse (0)
  time: 0.180157000, virt: 0, res: 0, dirty: 0

b_malloc_bubble (0)
  time: 0.161590000, virt: 0, res: 0, dirty: 0

b_malloc_tiny1 (0)
  time: 0.008835000, virt: 0, res: 0, dirty: 0

b_malloc_tiny2 (0)
  time: 0.006182000, virt: 0, res: 0, dirty: 0

b_malloc_big1 (0)
  time: 0.052320000, virt: 0, res: 0, dirty: 0

b_malloc_big2 (0)
  time: 0.049630000, virt: 0, res: 0, dirty: 0

b_malloc_thread_stress (0)
  time: 0.099557000, virt: 0, res: 0, dirty: 0

b_malloc_thread_local (0)
  time: 0.091099000, virt: 0, res: 0, dirty: 0

b_string_strstr ("abcdefghijklmnopqrstuvwxyz")
  time: 0.017585000, virt: 0, res: 0, dirty: 0

b_string_strstr ("azbycxdwevfugthsirjqkplomn")
  time: 0.025069000, virt: 0, res: 0, dirty: 0

b_string_strstr ("aaaaaaaaaaaaaacccccccccccc")
  time: 0.037131000, virt: 0, res: 0, dirty: 0

b_string_strstr ("aaaaaaaaaaaaaaaaaaaaaaaaac")
  time: 0.022623000, virt: 0, res: 0, dirty: 0

b_string_strstr ("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaac")
  time: 0.031405000, virt: 0, res: 0, dirty: 0

b_string_memset (0)
  time: 0.021569000, virt: 0, res: 0, dirty: 0

b_string_strchr (0)
  time: 0.019779000, virt: 0, res: 0, dirty: 0

b_string_strlen (0)
  time: 0.017355000, virt: 0, res: 0, dirty: 0

b_pthread_createjoin_serial1 (0)
  time: 0.604928000, virt: 0, res: 0, dirty: 0

b_pthread_createjoin_serial2 (0)
  time: 0.534113000, virt: 0, res: 0, dirty: 0

b_pthread_create_serial1 (0)
  time: 0.530286000, virt: 0, res: 0, dirty: 0

b_pthread_uselesslock (0)
  time: 0.179015000, virt: 0, res: 0, dirty: 0

b_utf8_bigbuf (0)
  time: 0.044548000, virt: 0, res: 0, dirty: 0

b_utf8_onebyone (0)
  time: 0.128075000, virt: 0, res: 0, dirty: 0

b_stdio_putcgetc (0)
  time: 1.097284000, virt: 0, res: 0, dirty: 0

b_stdio_putcgetc_unlocked (0)
  time: 1.079602000, virt: 0, res: 0, dirty: 0

b_regex_compile ("(a|b|c)*d*b")
  time: 0.102717000, virt: 0, res: 0, dirty: 0

b_regex_search ("(a|b|c)*d*b")
  time: 0.087369000, virt: 0, res: 0, dirty: 0

b_regex_search ("a{25}b")
  time: 0.277472000, virt: 0, res: 0, dirty: 0