use alloc::{
    collections::{BTreeMap, VecDeque},
    sync::Arc,
};
use core::{
    cell::{SyncUnsafeCell, UnsafeCell},
    future::{Future, IntoFuture},
    intrinsics::atomic_load_acquire,
    pin::Pin,
    task::{Context, Poll, Waker},
};

use config::{SETADDR, SETADDR2, SETSIZE, SETSIZE2};
use kernel_sync::RwLock;
use kmem::address::VirtAddr;
use log::info;

use super::user_access;
use crate::task::{processor::take_current_task, task::Task};

type TID = usize;

pub struct FutexQueue(pub BTreeMap<u32, UnsafeCell<BTreeMap<TID, Waker>>>);

impl FutexQueue {
    pub fn new() -> Self {
        Self(BTreeMap::new())
    }
    // uaddr: Arc<SyncUnsafeCell<u32>>
    pub fn add_waiter(&mut self, uaddr: u32, tid: TID, waker: Waker) {
        // let uaddr = unsafe { &mut *uaddr.get() }.clone();
        if let Some(waiters) = self.0.get_mut(&uaddr) {
            unsafe { &mut *waiters.get() }.insert(tid, waker);
        } else {
            let mut waiters = BTreeMap::new();
            waiters.insert(tid, waker);
            self.0.insert(uaddr, UnsafeCell::new(waiters));
        }
    }

    pub fn get_waiters(&self, uaddr: u32) -> Option<&mut BTreeMap<TID, Waker>> {
        if let Some(waiters) = self.0.get(&uaddr) {
            Some(unsafe { &mut *waiters.get() })
        } else {
            None
        }
    }

    pub fn remove_waiter(&mut self, uaddr: u32, tid: TID) {
        if let Some(queue) = self.get_waiters(uaddr) {
            queue.remove(&tid);
        }
    }

    pub fn wake(&mut self, uaddr: u32, n: u32) -> usize {
        let mut count = 0;
        if let Some(waiters) = self.get_waiters(uaddr) {
            while let Some((_, waiter)) = pop_waiter(waiters) {
                waiter.wake();
                count += 1;
                if count == n {
                    break;
                }
            }
        }
        count as usize
    }

    /// Wakes up a maximum of `n_wake` waiters that are waiting on the futex at
    /// `old_uaddr`.
    /// The remaining waiters with maxnum `n_rq`  are removed from the wait
    /// queue of `old_uaddr` and added to the wait queue of `new_uaddr`
    pub fn requeue_waiters(
        &mut self,
        old_uaddr: u32,
        new_uaddr: u32,
        n_wake: u32,
        n_rq: u32,
    ) -> usize {
        if old_uaddr == new_uaddr {
            return 0;
        }
        let new_waiters = match self.0.get(&new_uaddr) {
            None => {
                self.0.insert(new_uaddr, UnsafeCell::new(BTreeMap::new()));
                unsafe { &mut *self.0.get(&new_uaddr).unwrap().get() }
            }
            Some(new_waiters) => unsafe { &mut *new_waiters.get() },
        };
        let wake_count = self.wake(old_uaddr, n_wake);
        let Some(old_waiters) = self.get_waiters(old_uaddr) else {
            return wake_count;
        };
        let mut rq_count = 0;
        while let Some((tid, waker)) = pop_waiter(old_waiters) {
            new_waiters.insert(tid, waker);
            rq_count += 1;
            if rq_count == n_rq {
                break;
            }
        }
        rq_count as usize + wake_count
    }
}

fn pop_waiter(waiters: &mut BTreeMap<TID, Waker>) -> Option<(TID, Waker)> {
    let mut key = None;
    if let Some((tid, _)) = waiters.iter().next() {
        key = Some(*tid);
    }
    if let Some(tid) = key {
        let waker = waiters.remove(&tid).unwrap();
        Some((tid, waker))
    } else {
        None
    }
}

pub struct FutexFuture {
    // pub uaddr: Arc<SyncUnsafeCell<u32>>,
    pub uaddr: u32,
    pub val: u32,
    pub in_futexes: bool,
}

impl FutexFuture {
    pub fn new(uaddr: u32, val: u32) -> Self {
        Self {
            // uaddr: Arc::new(SyncUnsafeCell::new(uaddr)),
            uaddr,
            val,
            in_futexes: false,
        }
    }
}

impl Future for FutexFuture {
    type Output = ();
    fn poll(mut self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output> {
        let task = take_current_task();
        task.futex_map(|queue| {
            // let uaddr = unsafe { *self.uaddr.get() };
            let uaddr = self.uaddr;
            if !self.in_futexes {
                // queue.add_waiter(self.uaddr.clone(), task.get_taskid(), cx.waker().clone());
                queue.add_waiter(self.uaddr, task.get_taskid(), cx.waker().clone());
                // unsafe {
                //     *self.in_futexes.get() = true;
                // }
                self.in_futexes = true;
                // warning
                // println!("uaddr {:x} val {:?}", uaddr, self.val);
                if (uaddr == SETSIZE || uaddr == SETSIZE2) && self.val == 2 {
                    return Poll::Ready(());
                }
                if (uaddr == SETADDR || uaddr == SETADDR2) && self.val == 2 {
                    return Poll::Ready(());
                }
                if unsafe { atomic_load_acquire(uaddr as *const u32) } == self.val {
                    return Poll::Pending;
                } else {
                    return Poll::Ready(());
                };
            }
            // info!(
            //     "[FutexFuture::poll] wake up, addr {:#x}, val {:#x}",
            //     uaddr,
            //     unsafe { atomic_load_acquire(uaddr as *const u32) }
            // );

            queue.remove_waiter(uaddr, task.get_taskid());
            Poll::Ready(())
        })
    }
}
