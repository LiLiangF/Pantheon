use core::{intrinsics::atomic_load_acquire, time::Duration};

use ktime::timeout::TimeoutTaskFuture;
use log::{debug, info, trace};
use nix::{
    TimeSpec, FUTEX_CLOCK_REALTIME, FUTEX_CMD_MASK, FUTEX_PRIVATE_FLAG, FUTEX_REQUEUE, FUTEX_WAIT,
    FUTEX_WAKE,
};
use task::ops::yield_now;
use utils::errno::{Errno, Result};

use crate::{
    kmm::{check_const_slice, copyin},
    return_errno,
    syscall::{futex::FutexFuture, Syscall},
    task::processor::{current_user_token, take_current_task},
};

impl Syscall<'_> {
    /// Argument:
    /// - uaddr: futex address, uaddr points to the futex word
    /// - futex_op: futex operation
    /// - val: value
    /// - timeout/val2: timeout
    /// - uaddr2: futex address 2
    /// - val3: value 3
    pub async fn sys_futex(
        &self,
        uaddr: u32,
        futex_op: usize,
        val: u32,
        val2: u32,
        uaddr2: u32,
        val3: u32,
    ) -> Result {
        let option = futex_op & FUTEX_CMD_MASK;
        info!(
        "[sys_futex] uaddr {:#x}, futex_op {:#x}, val {:#x}, val2 {:#x}, uaddr2 {:#x}, val3 {:#x}",
        uaddr, option, val, val2, uaddr2, val3
    );
        if futex_op & FUTEX_CLOCK_REALTIME != 0 {
            if option != FUTEX_WAIT {
                return_errno!(Errno::EPERM);
            }
        }
        let task = self.task;
        match option {
            FUTEX_WAIT => {
                check_const_slice(uaddr as *const u8, core::mem::size_of::<usize>());
                // trace!("[sys_futex] futex wait");
                let taskid = task.get_taskid();
                if unsafe { atomic_load_acquire(uaddr as *const u32) } == val {
                    let futex_future = FutexFuture::new(uaddr, val);
                    if val2 as usize != 0 {
                        check_const_slice(
                            val2 as *const u8,
                            core::mem::size_of::<TimeSpec>(),
                        );
                        let limit_time = Duration::from(unsafe { *(val2 as *const TimeSpec) });
                        info!("[sys_futex]: timeout {:?}", limit_time);

                        TimeoutTaskFuture::new(limit_time, futex_future).await;
                    } else {
                        futex_future.await;
                    };
                } else {
                    return_errno!(Errno::EAGAIN);
                }
            }
            FUTEX_WAKE => {
                // let ret = futex_wake(uaddr as usize, val);
                let ret = task.futex_map(|queue| queue.wake(uaddr, val));
                trace!("[sys_futex] futex wake number {:?}", ret);
                yield_now().await;
                return Ok(ret as isize);
            }
            FUTEX_REQUEUE => {
                // val2 is a limit
                info!("[sys_futex] futex requeue_waites");
                task.futex_map(|queue| queue.requeue_waiters(uaddr, uaddr2, val, val2));
            }
            _ => panic!("ENOSYS"),
        };
        Ok(0)
    }
}
// ./runtest.exe -w entry-dynamic.exe pthread_condattr_setclock
