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

// 任务的整个生命周期都在运行user_loop函数，当这个函数结束，那么任务也真正结束
// 当任务变为僵尸态时退出loop循环并且执行任务退出的相关处理
pub async fn user_loop(task: Arc<Task>) {
    task.waker(async_utils::take_waker().await);
    loop {
        if task.is_zombie() {
            // trace!("task {} is zombie", task.get_taskid());
            break;
        }
        trap_return(&task); //内核态返回用户态时需要执行的操作
        if task.is_zombie() {
            // trace!("task {} is zombie", task.get_taskid());
            break;
        }
        user_trap_handler(&task).await; //用户态发生陷入时的处理函数
        if task.is_zombie() {
            // trace!("task {} is zombie", task.get_taskid());
            break;
        }
        check_interval_timer(&task);
        let _ = check_signal(&task); //检查并处理任务的信号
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
// 定义任务执行的Future，其本质是将运行的任务加入到处理器中，并且运行调用future的poll方法运行user_loop()函数
// 函数的返回值是一个Poll的枚举类型，分为Ready和Pending
// Ready表示Future被完成，Pending表示此时Future因某件事情而阻塞等待，此时会安排一个wake函数，
// 当未来Future准备好进一步运行时，wake将被调用然后管理该Future的执行器再次调用poll方法
// 使得Future能够继续运行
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
// 为相应的任务创建future并将其加入到调度器中等待调度
pub fn spawn_utask(task: Arc<Task>) {
    let future = UserTaskFuture::new(task.clone(), user_loop(task));
    executor::spawn(future);
}

pub fn spawn_ktask<F: Future<Output = ()> + Send + 'static>(ktask: F) {
    let future = KernelTaskFuture::new(ktask);
    executor::spawn(future);
}
