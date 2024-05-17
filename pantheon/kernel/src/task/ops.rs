use core::{
    future::Future,
    pin::Pin,
    task::{Context, Poll},
};

pub struct Yield(pub bool);

impl Yield {
    pub const fn new() -> Self {
        Self(false)
    }
}

impl Future for Yield {
    type Output = ();

    fn poll(mut self: Pin<&mut Self>, cx: &mut Context) -> Poll<Self::Output> {
        match self.0 {
            true => Poll::Ready(()),
            false => {
                self.0 = true;
                // Wake up this future, which means putting this thread into
                // the tail of the task queue
                cx.waker().wake_by_ref();
                Poll::Pending
            }
        }
    }
}

pub async fn yield_now() {
    Yield::new().await;
}
