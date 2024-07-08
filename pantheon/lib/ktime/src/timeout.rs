use core::{
    future::Future,
    pin::Pin,
    task::{Context, Poll},
    time::Duration,
};

use klog::println;
use log::{info, trace};

use crate::{
    get_time_duration,
    timer::{Timer, TIMER_QUEUE},
};

pub enum TimeoutTaskResult<T> {
    TimeOut,
    Ok(T),
}

pub struct TimeoutTaskFuture<F: Future + Send + 'static> {
    expire_t: Duration,
    task_future: F,
    in_timermanager: bool,
}

impl<F: Future + Send + 'static> TimeoutTaskFuture<F> {
    pub fn new(limit_time: Duration, task_future: F) -> Self {
        Self {
            expire_t: get_time_duration() + limit_time,
            task_future,
            in_timermanager: false,
        }
    }
}

impl<F: Future + Send + 'static> Future for TimeoutTaskFuture<F> {
    type Output = TimeoutTaskResult<F::Output>;

    fn poll(self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output> {
        let this = unsafe { self.get_unchecked_mut() };
        let ret = unsafe { Pin::new_unchecked(&mut this.task_future).poll(cx) };
        match ret {
            Poll::Pending => {
                if get_time_duration() >= this.expire_t {
                    // trace!("[TimeoutTaskFuture] time out");
                    Poll::Ready(TimeoutTaskResult::TimeOut)
                } else {
                    if !this.in_timermanager {
                        TIMER_QUEUE.add_timer(Timer {
                            expire_t: this.expire_t,
                            waker: Some(cx.waker().clone()),
                        });
                        this.in_timermanager = true;
                        // trace!("[TimeoutTaskFuture] first add into
                        // TIME_MANAGER");
                    }
                    Poll::Pending
                }
            }
            Poll::Ready(ret) => Poll::Ready(TimeoutTaskResult::Ok(ret)),
        }
    }
}

struct IdleFuture;

impl Future for IdleFuture {
    type Output = ();
    fn poll(self: Pin<&mut Self>, _cx: &mut Context<'_>) -> Poll<Self::Output> {
        Poll::Pending
    }
}

pub async fn ksleep_ms(msec: usize) {
    TimeoutTaskFuture::new(Duration::from_millis(msec as u64), IdleFuture).await;
}

pub async fn ksleep(duration: Duration) {
    TimeoutTaskFuture::new(duration, IdleFuture {}).await;
}
