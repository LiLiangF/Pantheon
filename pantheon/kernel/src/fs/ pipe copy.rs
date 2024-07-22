use alloc::{
    boxed::Box,
    string::String,
    sync::{Arc, Weak},
};

use ksync::mutex::SpinMutex;
use log::info;
use nix::{Kstat, OpenFlags};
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
}

impl PipeRingBuffer {
    pub fn new() -> Self {
        Self {
            arr: [0; RING_BUFFER_SIZE],
            head: 0,
            tail: 0,
            status: RingBufferStatus::Empty,
            write_end: None,
        }
    }
    pub fn set_write_end(&mut self, write_end: &Arc<Pipe>) {
        self.write_end = Some(Arc::downgrade(write_end));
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
    /// Check if all write ends of the pipe have been closed by the weak pointer
    /// of the pipe buffer write end
    pub fn all_write_ends_closed(&self) -> bool {
        self.write_end.as_ref().unwrap().upgrade().is_none()
    }
}

/// Create a pipe and return the read end and write end of the pipe (read_end,
/// write_end)
pub fn make_pipe() -> (Arc<Pipe>, Arc<Pipe>) {
    let buffer = Arc::new(Mutex::new(PipeRingBuffer::new()));
    let read_end = Arc::new(Pipe::read_end_with_buffer(buffer.clone()));
    let write_end = Arc::new(Pipe::write_end_with_buffer(buffer.clone()));
    buffer.lock().set_write_end(&write_end);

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

    fn read<'a>(&'a self, len: usize, buf: &'a mut [u8]) -> FileRet {
        Box::pin(async move {
            assert_eq!(self.readable(), true);
            // let need_read = buf.len();
            let mut buf_iter = buf.into_iter();
            let mut read_size = 0usize;
            loop {
                if let Some(ret) = self.inner_handler(|ring_buffer| {
                    let loop_read = ring_buffer.available_read();
                    if loop_read == 0 {
                        if ring_buffer.all_write_ends_closed() {
                            return Some(read_size);
                        }
                        return None;
                    }
                    // read at most loop_read bytes
                    for _ in 0..loop_read {
                        if let Some(byte_ref) = buf_iter.next() {
                            *byte_ref = ring_buffer.read_byte();
                            read_size += 1;
                            // if read_size == need_read {
                            //     return Some(read_size);
                            // }
                        } else {
                            return Some(read_size);
                        }
                    }
                    return Some(read_size);
                }) {
                    return Ok(ret as isize);
                } else {
                    yield_now().await;
                }
            }
        })
    }

    fn write<'a>(&'a self, len: usize, buf: &'a [u8]) -> FileRet {
        Box::pin(async move {
            assert_eq!(self.writable(), true);
            let mut buf_iter = buf.into_iter();
            let need_write = buf.len();
            let mut write_size = 0usize;
            loop {
                if let Some(ret) = self.inner_handler(|ring_buffer| {
                    let loop_write = ring_buffer.available_write();
                    if loop_write == 0 {
                        return None;
                    }

                    for _ in 0..loop_write {
                        if let Some(byte_ref) = buf_iter.next() {
                            ring_buffer.write_byte(*byte_ref);
                            write_size += 1;
                            if write_size == need_write {
                                return Some(write_size);
                            }
                        } else {
                            return Some(write_size);
                        }
                    }
                    return None;
                }) {
                    return Ok(ret as isize);
                } else {
                    yield_now().await;
                }
            }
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
    }
    fn set_cloexec(&self) {
        let pipe = unsafe { (self as *const _ as *mut Self).as_mut().unwrap() };
        pipe.readable = false;
        pipe.writable = false;
    }

    fn file_meta(&self) -> Result<Arc<FileMeta>, Errno> {
        todo!()
    }

    fn flags(&self) -> OpenFlags {
        OpenFlags::O_RDWR
    }

    fn lseek(&self, origin: vfs::file::SeekFrom) -> Result<usize, Errno> {
        return Ok(0);
    }
}
