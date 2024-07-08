use alloc::{
    collections::{BTreeMap, VecDeque},
    sync::Arc,
};
use core::{
    cell::{SyncUnsafeCell, UnsafeCell},
    future::Future,
    pin::Pin,
    task::{Context, Poll, Waker},
};

use kernel_sync::RwLock;
use kmem::address::VirtAddr;

use super::user_access;
use crate::task::{processor::take_current_task, task::Task};

// pub struct FutexWaiter {
//     pub task: Arc<Task>,
//     expire_time: usize,
// }

// pub struct FutexQueue {
//     pub waiters: RwLock<usize>,
//     pub chain: RwLock<VecDeque<FutexWaiter>>,
// }
type TID = usize;

pub struct FutexWaiter {
    addr: UnsafeCell<VirtAddr>,
    waker: Waker,
}

impl FutexWaiter {
    fn new(addr: UnsafeCell<VirtAddr>, waker: Waker) -> Self {
        Self { addr, waker }
    }
    fn wake(self) {
        self.waker.wake();
    }
    #[allow(unused)]
    fn wake_by_ref(&self) {
        self.waker.wake_by_ref();
    }
}

pub struct FutexQueue(pub BTreeMap<u32, UnsafeCell<BTreeMap<TID, Waker>>>);

/// Futex future for waiters
// pub struct FutexFuture {
//     /// The reason why we use Arc here is that we may need to change the
//     /// addr this thread is waiting for(i.e. futex queue) through another
//     /// thread. The reason why we use UnsafeCell is that since we will lock
//     /// the process every time we poll, there is no need locking again.
//     addr: Arc<SyncUnsafeCell<VirtAddr>>,
//     expected_val: u32,
//     has_added_waiter: UnsafeCell<bool>,
// }

// impl FutexFuture {
//     /// Construct a futex future
//     pub fn new(addr: VirtAddr, expected_val: u32) -> Self {
//         Self {
//             addr: Arc::new(SyncUnsafeCell::new(addr)),
//             expected_val,
//             has_added_waiter: UnsafeCell::new(false),
//         }
//     }
// }

impl FutexQueue {
    pub fn new() -> Self {
        Self(BTreeMap::new())
    }

    pub fn add_waiter(&mut self, uaddr: u32, tid: TID, waker: Waker) {
        if let Some(waiters) = self.0.get(&uaddr) {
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
        let waiters = self.get_waiters(uaddr).unwrap();
        waiters.remove(&tid).expect("no waiters of this tid");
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
    pub uaddr: u32,
    pub val: u32,
    pub in_futexes: bool,
}

impl FutexFuture {
    pub fn new(uaddr: u32, val: u32) -> Self {
        Self {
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
        task.pcb_map(|proc| {
            if !self.in_futexes {
                proc.futex_queue
                    .add_waiter(self.uaddr, task.get_taskid(), cx.waker().clone());
                self.in_futexes = true;
                if self.uaddr == self.val {
                    return Poll::Pending;
                    // 一旦返回Pending就会被移出调度队列，直到被wake
                } else {
                    return Poll::Ready(());
                };
            }
            // task is waked and will run the following code
            proc.futex_queue
                .remove_waiter(self.uaddr, task.get_taskid());
            Poll::Ready(())
        })
    }
}
