// use super::TaskContext;
use alloc::sync::Arc;
use core::{cell::UnsafeCell, future::Future};

use log::info;

use self::threadloop::user_loop;
use super::task::Task;

pub mod exit;
pub mod ops;
pub mod schedule;
pub mod threadloop;
pub mod tid;

pub fn spawn_utask(task: Arc<Task>) {
    info!("spawn_utask");
    let future = schedule::UserTaskFuture::new(task.clone(), user_loop(task));
    executor::spawn(future);
}

pub fn spawn_ktask<F: Future<Output = ()> + Send + 'static>(ktask: F) {
    let future = schedule::KernelTaskFuture::new(ktask);
    executor::spawn(future);
}
