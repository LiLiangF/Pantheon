use alloc::{
    boxed::Box,
    string::String,
    sync::{Arc, Weak},
    vec::Vec,
};
use core::{
    future::Future,
    task::{Poll, Waker},
};

use ksync::mutex::SpinMutex;
use log::{debug, info, trace};
use nix::{futex, Kstat, OpenFlags};
use task::ops::yield_now;
use utils::errno::Errno;
use vfs::{file::FileMeta, File, FileRet};

use crate::return_errno;

type Mutex<T> = SpinMutex<T>;

pub struct Pipe {
    readable: bool,
    writable: bool,
    buffer: Arc<Mutex<PipeRingBuffer>>,
    // meta: FileMeta,
}
impl Pipe {
    /// Create the read end of a pipe.
    pub fn read_end_with_buffer(buffer: Arc<Mutex<PipeRingBuffer>>) -> Self {
        Self {
            readable: true,
            writable: false,
            buffer,
        }
    }
    /// Create the write end of a pipe.
    pub fn write_end_with_buffer(buffer: Arc<Mutex<PipeRingBuffer>>) -> Self {
        Self {
            readable: false,
            writable: true,
            buffer,
        }
    }

    fn inner_handler<T>(&self, f: impl FnOnce(&mut PipeRingBuffer) -> T) -> T {
        f(&mut self.buffer.lock())
    }
}

impl Drop for Pipe {
    fn drop(&mut self) {
        log::info!("[Pipe::drop] start drop..., writable {}", self.writable);
        if self.writable {
            // Write end,
            // we should wake up all read waiters(if any)
            let mut buffer = self.buffer.lock();
            while !buffer.read_waiters.is_empty() {
                let waker = buffer.read_waiters.pop().unwrap();
                log::info!("[Pipe::drop] wake up");
                waker.wake();
            }
        } else if self.readable {
            let mut buffer = self.buffer.lock();
            while !buffer.write_waiters.is_empty() {
                let waker = buffer.write_waiters.pop().unwrap();
                log::info!("[Pipe::drop] wake up");
                waker.wake();
            }
        }
    }
}

#[derive(Copy, Clone, PartialEq)]
enum RingBufferStatus {
    Full,
    Empty,
    Normal,
}

const RING_BUFFER_SIZE: usize = 4096;

pub struct PipeRingBuffer {
    /// Buffer memory block
    arr: [u8; RING_BUFFER_SIZE],
    /// Queue head, read
    head: usize,
    /// Queue tail, write
    tail: usize,
    /// Queue status
    status: RingBufferStatus,
    /// Save a weak reference count of its write end.
    /// Used to determine if all write ends of the pipe have been closed.
    write_end: Option<Weak<Pipe>>,
    /// Save a weak reference count of its read end.
    /// Used to determine if all read ends of the pipe have been closed.
    read_end: Option<Weak<Pipe>>,
    /// Waker
    write_waiters: Vec<Waker>,
    read_waiters: Vec<Waker>,
}

impl PipeRingBuffer {
    pub fn new() -> Self {
        Self {
            arr: [0; RING_BUFFER_SIZE],
            head: 0,
            tail: 0,
            status: RingBufferStatus::Empty,
            write_end: None,
            read_end: None,
            write_waiters: Vec::new(),
            read_waiters: Vec::new(),
        }
    }
    pub fn set_write_end(&mut self, write_end: &Arc<Pipe>) {
        self.write_end = Some(Arc::downgrade(write_end));
    }

    fn set_read_end(&mut self, read_end: &Arc<Pipe>) {
        self.read_end = Some(Arc::downgrade(read_end));
    }
    /// Write a byte to the tail of the pipe
    pub fn write_byte(&mut self, byte: u8) {
        self.status = RingBufferStatus::Normal;
        self.arr[self.tail] = byte;
        self.tail = (self.tail + 1) % RING_BUFFER_SIZE;
        if self.tail == self.head {
            self.status = RingBufferStatus::Full;
        }
    }
    /// Read a byte from the head of the pipe
    pub fn read_byte(&mut self) -> u8 {
        self.status = RingBufferStatus::Normal;
        let c = self.arr[self.head];
        self.head = (self.head + 1) % RING_BUFFER_SIZE;
        if self.head == self.tail {
            self.status = RingBufferStatus::Empty;
        }
        c
    }
    /// Get the remaining readable length in the pipe
    pub fn available_read(&self) -> usize {
        if self.status == RingBufferStatus::Empty {
            0
        } else if self.tail > self.head {
            self.tail - self.head
        } else {
            self.tail + RING_BUFFER_SIZE - self.head
        }
    }
    /// Get the remaining writable length in the pipe
    pub fn available_write(&self) -> usize {
        if self.status == RingBufferStatus::Full {
            0
        } else {
            RING_BUFFER_SIZE - self.available_read()
        }
    }

    fn read_range(&mut self, buf: &mut [u8]) -> usize {
        self.status = RingBufferStatus::Normal;
        let end = match self.tail > self.head {
            true => self.tail,
            false => RING_BUFFER_SIZE,
        };
        let ret = (end - self.head).min(buf.len());
        let end = self.head + ret;
        buf[..ret].copy_from_slice(&mut self.arr[self.head..end]);
        self.head = end % RING_BUFFER_SIZE;
        if self.head == self.tail {
            self.status = RingBufferStatus::Empty;
        }
        ret
    }

    fn write_range(&mut self, buf: &[u8]) -> usize {
        self.status = RingBufferStatus::Normal;
        let end = match self.head > self.tail {
            true => self.head,
            false => RING_BUFFER_SIZE,
        };
        let ret = (end - self.tail).min(buf.len());
        let end = self.tail + ret;
        self.arr[self.tail..end].copy_from_slice(&buf[..ret]);
        self.tail = end % RING_BUFFER_SIZE;
        if self.tail == self.head {
            self.status = RingBufferStatus::Full;
        }
        ret
    }

    /// Check if all write ends of the pipe have been closed by the weak pointer
    /// of the pipe buffer write end
    pub fn all_write_ends_closed(&self) -> bool {
        trace!(
            "[all_write_end_closed] write end ref cnt {}",
            self.write_end.as_ref().unwrap().strong_count()
        );
        self.write_end.as_ref().unwrap().upgrade().is_none()
    }

    /// Check if all read ends of the pipe have been closed by the weak pointer
    /// of the pipe buffer read end
    fn all_read_ends_closed(&self) -> bool {
        trace!(
            "read end ref cnt {}",
            self.read_end.as_ref().unwrap().strong_count()
        );
        self.read_end.as_ref().unwrap().upgrade().is_none()
    }

    fn wait_for_reading(&mut self, waker: Waker) {
        self.read_waiters.push(waker);
    }

    fn wait_for_writing(&mut self, waker: Waker) {
        self.write_waiters.push(waker);
    }

    fn wake(&mut self, for_reader: bool) {
        let queue = match for_reader {
            true => &mut self.read_waiters,
            false => &mut self.write_waiters,
        };
        while !queue.is_empty() {
            let waker = queue.pop().unwrap();
            debug!("[Pipe::wake] wake up");
            waker.wake();
        }
    }
}

/// Create a pipe and return the read end and write end of the pipe (read_end,
/// write_end)
pub fn make_pipe() -> (Arc<Pipe>, Arc<Pipe>) {
    let buffer = Arc::new(Mutex::new(PipeRingBuffer::new()));
    let read_end = Arc::new(Pipe::read_end_with_buffer(buffer.clone()));
    let write_end = Arc::new(Pipe::write_end_with_buffer(buffer.clone()));

    buffer.lock().set_write_end(&write_end);
    buffer.lock().set_read_end(&read_end);

    (read_end, write_end)
}

impl File for Pipe {
    // 需要修改
    fn readable(&self) -> bool {
        self.readable
    }
    fn writable(&self) -> bool {
        self.writable
    }
    fn available(&self) -> Result<(), Errno> {
        Ok(())
    }

    // fn read<'a>(&'a self, len: usize, buf: &'a mut [u8]) -> FileRet {
    //     Box::pin(async move {
    //         assert_eq!(self.readable(), true);
    //         let need_read = buf.len();
    //         let mut buf_iter = buf.into_iter();
    //         let mut read_size = 0usize;
    //         loop {
    //             if let Some(ret) = self.inner_handler(|ring_buffer| {
    //                 let loop_read = ring_buffer.available_read();
    //                 println!("loop read size {:?}", loop_read);
    //                 if loop_read == 0 {
    //                     if ring_buffer.all_write_ends_closed() {
    //                         return Some(read_size);
    //                     }
    //                     return None;
    //                 }
    //                 // read at most loop_read bytes
    //                 for _ in 0..loop_read {
    //                     println!("333333");
    //                     if let Some(byte_ref) = buf_iter.next() {
    //                         *byte_ref = ring_buffer.read_byte();
    //                         read_size += 1;
    //                         println!("read size {:?}", read_size);
    //                         if read_size == need_read {
    //                             return Some(read_size);
    //                         }
    //                     } else {
    //                         return Some(read_size);
    //                     }
    //                 }
    //                 return Some(read_size);
    //             }) {
    //                 return ret as isize;
    //             } else {
    //                 yield_now().await;
    //             }
    //         }
    //     })
    // }

    // fn write<'a>(&'a self, len: usize, buf: &'a [u8]) -> FileRet {
    //     Box::pin(async move {
    //         assert_eq!(self.writable(), true);
    //         let mut buf_iter = buf.into_iter();
    //         let need_write = buf.len();
    //         let mut write_size = 0usize;
    //         loop {
    //             if let Some(ret) = self.inner_handler(|ring_buffer| {
    //                 let loop_write = ring_buffer.available_write();
    //                 if loop_write == 0 {
    //                     return None;
    //                 }

    //                 for _ in 0..loop_write {
    //                     if let Some(byte_ref) = buf_iter.next() {
    //                         ring_buffer.write_byte(*byte_ref);
    //                         write_size += 1;
    //                         if write_size == need_write {
    //                             return Some(write_size);
    //                         }
    //                     } else {
    //                         return Some(write_size);
    //                     }
    //                 }
    //                 return None;
    //             }) {
    //                 return ret as isize;
    //             } else {
    //                 yield_now().await;
    //             }
    //         }
    //     })
    // }

    fn read<'a>(&'a self, len: usize, buf: &'a mut [u8]) -> FileRet {
        log::info!("[Pipe::read] start to pipe read {} bytes", buf.len());
        let buf_addr = buf.as_ptr() as usize;
        Box::pin(
            // debug!("start to pipe read {} bytes", buf.len());
            async move {
                // TODO: not sure event
                let pipefuture = PipeFuture::new(
                    self.buffer.clone(),
                    buf_addr,
                    buf.len(),
                    PipeOperation::Read,
                );
                pipefuture.await
            },
        )
    }

    fn write<'a>(&'a self, len: usize, buf: &'a [u8]) -> FileRet {
        log::info!("[Pipe::write] start to pipe write {} bytes", buf.len());
        let buf_addr = buf.as_ptr() as usize;
        Box::pin(async move {
            // TODO: not sure event
            let pipefuture = PipeFuture::new(
                self.buffer.clone(),
                buf_addr,
                buf.len(),
                PipeOperation::Read,
            );
            pipefuture.await
        })
    }

    fn name(&self) -> String {
        "pipe".into()
    }
    fn offset(&self) -> usize {
        return 0;
    }

    fn file_size(&self) -> usize {
        core::usize::MAX
    }
    fn r_ready(&self) -> bool {
        let ring_buffer = self.buffer.lock();
        let loop_read = ring_buffer.available_read();
        loop_read > 0
    }
    fn w_ready(&self) -> bool {
        let ring_buffer = self.buffer.lock();
        let loop_write = ring_buffer.available_write();
        loop_write > 0
    }
    fn fstat(&self, _kstat: &mut Kstat) {
        // TODO: if needed to implement?
        todo!()
    }
    fn set_cloexec(&self) {
        let pipe = unsafe { (self as *const _ as *mut Self).as_mut().unwrap() };
        pipe.readable = false;
        pipe.writable = false;
    }

    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        todo!()
    }

    fn lseek(&self, origin: vfs::file::SeekFrom) -> Result<usize, Errno> {
        return Ok(0);
    }
}

#[allow(unused)]
enum PipeOperation {
    Read,
    Write,
}

struct PipeFuture {
    buffer: Arc<Mutex<PipeRingBuffer>>,
    user_buf: usize,
    user_buf_len: usize,
    already_put: usize,
    operation: PipeOperation,
}

impl PipeFuture {
    pub fn new(
        buffer: Arc<Mutex<PipeRingBuffer>>,
        user_buf: usize,
        user_buf_len: usize,
        operation: PipeOperation,
    ) -> Self {
        Self {
            buffer,
            user_buf,
            user_buf_len,
            already_put: 0,
            operation,
        }
    }
}

impl Future for PipeFuture {
    type Output = isize;
    fn poll(
        self: core::pin::Pin<&mut Self>,
        cx: &mut core::task::Context<'_>,
    ) -> core::task::Poll<Self::Output> {
        if self.user_buf_len == 0 {
            return Poll::Ready(0);
        }
        let this = unsafe { self.get_unchecked_mut() };
        let mut ring_buffer = this.buffer.lock();
        match this.operation {
            PipeOperation::Read => {
                debug!("[PipeFuture::poll] read");
                let buf = unsafe {
                    core::slice::from_raw_parts_mut(this.user_buf as *mut u8, this.user_buf_len)
                };
                let loop_read = ring_buffer.available_read();
                if loop_read == 0 {
                    if ring_buffer.all_write_ends_closed() {
                        // all of the buffer's write ends have
                        // been closed, then just end reading
                        log::info!("[PipeFuture::poll] all write ends has closed");
                        return Poll::Ready(this.already_put as isize);
                    } else {
                        ring_buffer.wait_for_reading(cx.waker().clone());
                        log::info!("[PipeFuture::poll] nothing to read, wait...");
                        return Poll::Pending;
                    }
                }
                this.already_put += ring_buffer.read_range(&mut buf[this.already_put..]);
                ring_buffer.wake(false);
                debug!("[PipeFuture::poll] read return {}", this.already_put);
                return Poll::Ready(this.already_put as isize);
            }
            PipeOperation::Write => {
                debug!("[PipeFuture::poll] write");
                let buf = unsafe {
                    core::slice::from_raw_parts(this.user_buf as *const u8, this.user_buf_len)
                };
                let loop_write = ring_buffer.available_write();
                if loop_write == 0 {
                    if ring_buffer.all_read_ends_closed() {
                        // all of the buffer's read ends have
                        // been closed, then just end writing
                        return Poll::Ready(this.already_put as isize);
                    } else {
                        ring_buffer.wait_for_writing(cx.waker().clone());
                        debug!("[PipeFuture::poll] no space to write, wait...");
                        return Poll::Pending;
                    }
                }
                debug!("[PipeFuture::poll] available write {}", loop_write);
                this.already_put += ring_buffer.write_range(&buf[this.already_put..]);
                ring_buffer.wake(true);
                debug!("[PipeFuture::poll] write return {}", this.already_put);
                return Poll::Ready(this.already_put as isize);
            }
        }
    }
}
