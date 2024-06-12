use core::{
    future::Future,
    pin::Pin,
    task::{Context, Poll},
};

use fat32::info;

pub struct Yield(pub bool);

impl Yield {
    pub const fn new() -> Self {
        Self(false)
    }
}

impl Future for Yield {
    type Output = ();

    fn poll(mut self: Pin<&mut Self>, cx: &mut Context) -> Poll<Self::Output> {
        //println!("entering Yield Poll");
        match self.0 {
            true => {
                //println!("Yield Poll is true");
                Poll::Ready(())
            },
            false => {
                //println!("Yield Poll is false,entering cx waker");
                
                self.0 = true;
                // Wake up this future, which means putting this thread into
                // the tail of the task queue
                cx.waker().wake_by_ref();
                
                //println!("cx.waker().wake_by_ref() finished");
                Poll::Pending
            }
        }
    }
}

pub async fn yield_now() {
    Yield::new().await;
}
