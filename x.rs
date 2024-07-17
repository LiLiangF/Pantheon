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
