// use super::TaskContext;
use alloc::sync::Arc;
use core::{cell::UnsafeCell, future::Future};

use self::threadloop::user_loop;
use super::tcb::Task;

pub mod exit;
pub mod ops;
pub mod schedule;
pub mod threadloop;
pub mod tid;

// pub struct Thread {
//     pub tid: TidHandle,

//     pub process: Arc<TaskControlBlock>,

//     pub inner: UnsafeCell<ThreadInner>,
// }

// unsafe impl Send for Thread {}
// unsafe impl Sync for Thread {}

// pub struct ThreadInner {
//     pub trap_context: TrapContext,

//     pub signal_context: Option<SignalContext>,

//     pub user_stack_bottom: usize,

//     pub thread_status: ThreadStatusAtomic,

//     pub tid_addr: Option<TidAddress>,
// }

// impl Thread {
//     /// Construct a thread control block
//     pub fn new(
//         task_control_block: Arc<TaskControlBlock>,
//         trap_context: TrapContext,
//         user_stack_bottom: usize,
//     ) -> Self {
//         let res = Self {
//             tid: todo!(),
//             process: task_control_block.clone(),
//             inner: UnsafeCell::new(ThreadInner {
//                 trap_context,
//                 signal_context: None,
//                 user_stack_bottom,
//                 thread_status: ThreadStatusAtomic::new(),
//                 tid_addr: None,
//             }),
//         };
//         res
//     }

// /// Set the signal context for the current thread
// pub fn set_signal_context(&self, signal_context: SignalContext) {
//     unsafe {
//         (*self.inner.get()).signal_context = Some(signal_context);
//     }
// }

//     pub fn is_zombie(&self) -> bool {
//         unsafe { (*self.inner.get()).thread_status.load() ==
// ThreadStatus::Zombie }     }

//     /// Get the ref of trap context
//     pub fn trap_context_ref(&self) -> &TrapContext {
//         unsafe { &(*self.inner.get()).trap_context }
//     }

//     /// Get the mutable ref of trap context
//     pub fn trap_context_mut(&self) -> &mut TrapContext {
//         unsafe { &mut (*self.inner.get()).trap_context }
//     }

//     /// Terminate this thread
//     pub fn terminate(&self) {
//         let inner = unsafe { &mut (*self.inner.get()) };
//         inner.thread_status.store(ThreadStatus::Zombie);
//     }

//     /// Construct a new thread from the current thread
//     pub fn from_current(&self, new_process: Arc<TaskControlBlock>, stack:
// Option<usize>) {         // Self {
//         //     tid: new_process.inner.lock().alloc_tid(),
//         //     process: new_process.clone(),
//         //     inner: UnsafeCell::new(ThreadInner {
//         //         trap_context: {
//         //             let mut trap_context = self.trap_context();
//         //             if let Some(stack) = stack {
//         //                 trap_context.set_sp(stack);
//         //             }
//         //             trap_context
//         //         },
//         //         signal_context: None,
//         //         user_stack_bottom: unsafe {
//         // (*self.inner.get()).user_stack_bottom },
//         //         thread_status: ThreadStatusAtomic::new(),
//         //         tid_addr: None,
//         //         // terminated: AtomicBool::new(false),
//         //     }),
//         // }
//     }

//     /// Get the copied trap context
//     pub fn trap_context(&self) -> TrapContext {
//         unsafe { (*self.inner.get()).trap_context }
//     }
// }

pub fn spawn_utask(task: Arc<Task>) {
    let future = schedule::UserTaskFuture::new(task.clone(), user_loop(task));
    executor::spawn(future);
}

pub fn spawn_ktask<F: Future<Output = ()> + Send + 'static>(ktask: F) {
    let future = schedule::KernelTaskFuture::new(ktask);
    executor::spawn(future);
}
