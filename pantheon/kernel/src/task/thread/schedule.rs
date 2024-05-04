use alloc::{boxed::Box, sync::Arc};
use core::{
    future::Future,
    pin::Pin,
    task::{Context, Poll},
};

use super::Thread;
use crate::task::processor::{get_current_processor, TaskContext, UserTaskContext};

pub struct UserTaskFuture<F: Future + Send + 'static> {
    task_ctx: Box<TaskContext>,
    task_future: F,
}

impl<F: Future + Send + 'static> UserTaskFuture<F> {
    pub fn new(thread: Arc<Thread>, future: F) -> Self {
        let user_task_ctx = UserTaskContext {
            thread: thread.clone(),
            page_table: thread.process.inner.lock().memory_set.page_table.clone(),
        };
        let task_ctx = Box::new(TaskContext::new(Some(user_task_ctx), None));
        Self {
            task_ctx,
            task_future: future,
        }
    }
}

impl<F: Future + Send + 'static> Future for UserTaskFuture<F> {
    type Output = F::Output;

    fn poll(self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output> {
        let this = unsafe { self.get_unchecked_mut() };
        let p = get_current_processor();
        p.push_task(&mut this.task_ctx);
        let ret = unsafe { Pin::new_unchecked(&mut this.task_future).poll(cx) };
        p.pop_task(&mut this.task_ctx);

        ret
    }
}

pub struct KernelTaskFuture<F: Future<Output = ()> + Send + 'static> {
    task_ctx: Box<TaskContext>,
    task: F,
}

impl<F: Future<Output = ()> + Send + 'static> KernelTaskFuture<F> {
    pub fn new(task: F) -> Self {
        Self {
            task_ctx: Box::new(TaskContext::new(None, None)),
            task,
        }
    }
}

impl<F: Future<Output = ()> + Send + 'static> Future for KernelTaskFuture<F> {
    type Output = F::Output;

    fn poll(self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output> {
        let this = unsafe { self.get_unchecked_mut() };
        let p = get_current_processor();
        p.push_kernel_task(&mut this.task_ctx);
        let ret = unsafe { Pin::new_unchecked(&mut this.task).poll(cx) };
        p.pop_kernel_task(&mut this.task_ctx);

        ret
    }
}
