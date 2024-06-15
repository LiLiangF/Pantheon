use nix::MaskFlags;
use utlis::errno::Result;

use crate::task::processor::take_current_task;

// sigprocmask 135
pub fn sys_sigprocmask(
    how: usize,
    set: *const usize,
    old_set: *mut usize,
    sigsetsize: usize,
) -> Result {
    let task = take_current_task();
    let mut task_inner = task.inner_mut();
    let mut old_mask = task_inner.sigmask.clone();

    if old_set as usize != 0 {
        *translated_mut(token, old_set as *mut SigMask) = old_mask;
    }

    if set as usize != 0 {
        let mut new_set = translated_ref(token, set as *const SigMask).clone();
        new_set.sub(Signal::SIGKILL as u32); // sub 函数保证即使不存在 SIGKILL 也无影响
        new_set.sub(Signal::SIGSTOP as u32);
        new_set.sub(Signal::SIGILL as u32);
        new_set.sub(Signal::SIGSEGV as u32);

        let how = MaskFlags::from_how(how);
        match how {
            MaskFlags::SIG_BLOCK => old_mask |= new_set,
            MaskFlags::SIG_UNBLOCK => old_mask &= !new_set,
            MaskFlags::SIG_SETMASK => old_mask = new_set,
            _ => panic!("ENOSYS"),
        }
        task_inner.sigmask = old_mask;
    }

    // println!(
    //     "[Kernel] syscall/impls/process: sys_sigprocmask(how: {}, set: {:#x?},
    // old_set: {:#x?}) = 0",     how, set, old_set
    // );
    Ok(0)
}
