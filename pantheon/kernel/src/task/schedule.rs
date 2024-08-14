use alloc::sync::Arc;
use core::{
    future::Future,
    pin::Pin,
    task::{Context, Poll},
};

use hart::env::EnvContext;
use ktime::timer::handle_timeout_events;
use log::{info, trace};
use utils::async_utils;

use crate::{
    ipc::signal::check_signal,
    task::{exit::handle_exit, processor::get_current_processor, task::Task},
    trap::{
        handler::{check_interval_timer, user_trap_handler},
        trap_return,
    },
};

pub async fn user_loop(task: Arc<Task>) {
    task.waker(async_utils::take_waker().await);
    loop {
        if task.is_zombie() {
            // trace!("task {} is zombie", task.get_taskid());
            break;
        }
        trap_return(&task);
        if task.is_zombie() {
            // trace!("task {} is zombie", task.get_taskid());
            break;
        }
        user_trap_handler(&task).await;
        if task.is_zombie() {
            // trace!("task {} is zombie", task.get_taskid());
            break;
        }
        // handle_timeout_events();
        check_interval_timer(&task);
        let _ = check_signal(&task);
    }
    info!("task {} terminated", task.get_taskid());
    handle_exit(&task);
}

pub struct UserTaskFuture<F: Future + Send + 'static> {
    task: Arc<Task>,
    task_future: F,
    // env: EnvContext,
}

impl<F: Future + Send + 'static> UserTaskFuture<F> {
    pub fn new(task: Arc<Task>, future: F) -> Self {
        Self {
            task,
            task_future: future,
            // env: EnvContext::new(),
        }
    }
}

impl<F: Future + Send + 'static> Future for UserTaskFuture<F> {
    type Output = F::Output;

    fn poll(self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output> {
        let this = unsafe { self.get_unchecked_mut() };
        let p = get_current_processor();
        p.push_utask(&mut this.task);
        let ret = unsafe { Pin::new_unchecked(&mut this.task_future).poll(cx) };
        p.pop_utask();

        ret
    }
}

pub struct KernelTaskFuture<F: Future<Output = ()> + Send + 'static> {
    task_future: F,
    // env: EnvContext,
}

impl<F: Future<Output = ()> + Send + 'static> KernelTaskFuture<F> {
    pub fn new(task_future: F) -> Self {
        Self {
            task_future,
            // env: EnvContext::new(),
        }
    }
}

impl<F: Future<Output = ()> + Send + 'static> Future for KernelTaskFuture<F> {
    type Output = F::Output;

    fn poll(self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output> {
        let this = unsafe { self.get_unchecked_mut() };
        // let p = get_current_processor();
        // p.switch_ktask(&mut this.env);
        let ret = unsafe { Pin::new_unchecked(&mut this.task_future).poll(cx) };
        // p.switch_ktask(&mut this.env);

        ret
    }
}

pub fn spawn_utask(task: Arc<Task>) {
    let future = UserTaskFuture::new(task.clone(), user_loop(task));
    executor::spawn(future);
}

pub fn spawn_ktask<F: Future<Output = ()> + Send + 'static>(ktask: F) {
    let future = KernelTaskFuture::new(ktask);
    executor::spawn(future);
}
