//! 进程相关系统调用

use alloc::{string::String, vec::Vec};

use klog::sbi::shutdown;
use log::{debug, info, warn};
use nix::{CloneFlags, CreateMode, OpenFlags, Signal};
use utlis::{
    errno::{Errno, Result},
    riscv::allow_access_user_memory,
};

use crate::{
    fs::fat32::open,
    kmm::translated_str,
    return_errno,
    task::{
        processor::{
            get_current_processor, take_current_task, take_current_thread, take_current_trap_cx,
            SumGuard,
        },
        thread::{exit::terminate_given_thread, ops::yield_now},
    },
};

/// #define SYS_clone 220
///
/// 功能：创建一个子进程；
///
/// 输入：
///
/// - flags: 创建的标志，如SIGCHLD；
/// - stack: 指定新进程的栈，可为0；
/// - ptid: 父线程ID；
/// - tls: TLS线程本地存储描述符；
/// - ctid: 子线程ID；
///
/// 返回值：成功则返回子进程的线程ID，失败返回-1；
///
/// ```c
/// pid_t ret = syscall(SYS_clone, flags, stack, ptid, tls, ctid)
/// ```
pub fn sys_do_fork(flags: usize, stack: usize, _ptid: usize, _tls: usize, _ctid: usize) -> Result {
    let cflags: Option<CloneFlags> = CloneFlags::from_bits(flags.try_into().unwrap());
    if cflags.is_none() && flags != Signal::SIGCHLD as usize {
        warn!("Invalid clone flags {}", flags);
    }
    let cflags = {
        // TODO: This is just a workaround for preliminary test
        if flags == Signal::SIGCHLD as usize {
            CloneFlags::from_bits(0).unwrap()
        } else {
            cflags.unwrap()
        }
    };

    if !cflags.contains(CloneFlags::THREAD) {
        // fork

        // TODO: maybe we should take more flags into account?
        if cflags.contains(CloneFlags::CHILD_CLEARTID) {
            debug!("clone process contains CLEARTID");
        }
        if cflags.contains(CloneFlags::CHILD_SETTID) {
            debug!("clone process contains SETTID");
        }
        let current_task = take_current_task();
        let stack = match stack as usize {
            0 => None,
            _ => Some(stack as usize),
        };
        let new_process = current_task.fork(stack);
        let new_pid = new_process.get_pid();
        // modify trap context of new_task, because it returns immediately after
        // switching
        let trap_cx = new_process.trap_context_main();
        // we do not have to move to next instruction since we have done it before
        // for child process, fork returns 0
        trap_cx.x[10] = 0;
        info!(
            "[sys_clone] clone a new process, pid {}, clone flags {:?}",
            new_pid, cflags,
        );
        Ok(new_pid as isize)
    } else {
        info!("clone a new thread");
        let current_task = take_current_task();
        let ret = current_task.create_thread(stack as usize);
        Ok(ret as isize)
    }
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
pub fn sys_exec(path: *const u8, mut argv: *const usize, mut envp: *const u8) -> Result {
    info!(
        "[sys_exec] enter, path ptr {:#x} ,argv ptr {:#x}, envp ptr {:#x}",
        path as usize, argv as usize, envp as usize
    );
    allow_access_user_memory();
    let task = take_current_task();
    let inner = task.lock();
    let mut args_vec: Vec<String> = Vec::new();
    if argv as usize != 0 {
        loop {
            if unsafe { *argv == 0 } {
                break;
            }
            args_vec.push(translated_str(unsafe { (*argv) as *const u8 }));
            debug!("exec get an arg {}", args_vec[args_vec.len() - 1]);
            unsafe {
                argv = argv.add(1);
            }
        }
    }
    let mut envs_vec: Vec<String> = Vec::new();
    if envp as usize != 0 {
        loop {
            if unsafe { *envp == 0 } {
                break;
            }
            envs_vec.push(translated_str(unsafe { (*envp) as *const u8 }));
            debug!("exec get an env {}", envs_vec[envs_vec.len() - 1]);
            unsafe {
                envp = envp.add(1);
            }
        }
    }
    let path = translated_str(path);
    let new_path = inner.current_path.clone().join_string(path);
    let app_inode = open(new_path.clone(), OpenFlags::O_RDONLY, CreateMode::empty());
    if app_inode.clone().unwrap().file_size() < 64 {
        return_errno!(Errno::ENOEXEC);
    }
    drop(inner);
    task.exec(app_inode.unwrap(), args_vec, envs_vec);
    Ok(0 as isize)
}

/// #define SYS_wait4 260
///
/// 功能：等待进程改变状态;
///
/// 输入：
///
/// - pid: 指定进程ID，可为-1等待任何子进程；
/// - status: 接收状态的指针；
/// - options: 选项：WNOHANG，WUNTRACED，WCONTINUED；
///
/// 返回值：成功则返回进程ID；如果指定了WNOHANG，且进程还未改变状态，直接返回0；
/// 失败则返回-1；
///
/// ```c
/// pid_t pid, int *status, int options;
/// pid_t ret = syscall(SYS_wait4, pid, status, options);
/// ```

pub async fn sys_wait4(pid: isize, exit_status_addr: usize) -> Result {
    let process = take_current_task();
    loop {
        if let Some((found_pid, exit_code)) = process.inner_handler(|proc| {
            // find a child process
            if !proc
                .children
                .iter()
                .any(|p| pid as isize == -1 || pid as usize == p.get_pid())
            {
                if pid == 1 && proc.children.is_empty() {
                    println!("[kernel] kernel will shutdown...");
                    shutdown();
                }
                info!(
                    "proc[{}] no such pid {} exit code addr {:#x}",
                    take_current_task().get_pid(),
                    pid,
                    exit_status_addr
                );
                return_errno!(Errno::ECHILD, "pid {} does not exist", pid);
            }

            let idx = proc
                .children
                .iter()
                .enumerate()
                .find(|(_, p)| {
                    p.lock().is_zombie() && (pid as isize == -1 || pid as usize == p.get_pid())
                })
                .map(|(idx, _)| idx);
            if let Some(idx) = idx {
                let child = proc.children.remove(idx);

                // After being removed, the child process may still not be destructed
                // because the child process's threads may still alive and own its reference
                // TODO: not sure whether we should exit all of its threads in advance
                // // confirm that child will be deallocated after removing from children list
                let found_pid = child.get_pid();
                // get child's exit code
                let exit_code = child.inner.lock().exit_code;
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
                let task: &alloc::sync::Arc<crate::task::tcb::TaskControlBlock> =
                    take_current_task();
                task.check_lazy(exit_status_addr.into());
                allow_access_user_memory();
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
            yield_now().await;
        };
    }
}

/// #define SYS_exit 93
///
/// 功能：触发进程终止，无返回值；
///
/// 输入：终止状态值；
///
/// 返回值：无返回值；
///
/// ```c
/// int ec;
/// syscall(SYS_exit, ec);
/// ```
pub fn sys_exit(exit_code: i8) -> Result {
    info!(
        "[sys_exit]: exit code {}, sepc {:#x}",
        exit_code,
        take_current_trap_cx().sepc
    );
    let tid = get_current_processor().current_thread().tid.0;
    terminate_given_thread(tid, exit_code);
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

    let parent_process = current_task.inner_handler(move |proc| proc.parent.clone());
    Ok(parent_process.unwrap().upgrade().unwrap().get_pid() as isize)
}

/// #define SYS_getpid 172
///
/// 功能：获取进程ID；
///
/// 输入：系统调用ID；
///
/// 返回值：成功返回进程ID；
///
/// ```c
/// pid_t ret = syscall(SYS_getpid);
/// ```
pub fn sys_getpid() -> Result {
    Ok(take_current_thread().as_ref().process.get_pid() as isize)
}

pub async fn sys_sched_yield() -> Result {
    yield_now().await;
    Ok(0)
}
