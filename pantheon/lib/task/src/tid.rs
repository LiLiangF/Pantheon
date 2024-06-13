//! 进程标识符
//!
//! 在多核环境下，每个 [`Cpu`] 都缓存了一定数量的 PID，以减少进程创建获取 PID 时
//! 频繁加锁所带来的性能损耗
//!
//! [`Cpu`]: crate::task::processor::cpu::Cpu

use alloc::vec::Vec;

use ksync::cell::SyncRefCell;

static TID_ALLOCATOR: SyncRefCell<TidAllocator> = SyncRefCell::new(TidAllocator::new());

/// 栈式任务标识符分配器
struct TidAllocator {
    /// 当前可用的最小PID
    current: usize,

    /// 已回收的 PID
    recycled: Vec<usize>,
}

/// 进程标识符
pub struct TaskId(pub usize);

impl TidAllocator {
    /// 返回一个初始化好的进程标识符分配器
    pub const fn new() -> Self {
        TidAllocator {
            current: 1,
            recycled: vec![],
        }
    }

    /// 分配一个进程标识符
    pub fn alloc(&mut self) -> TaskId {
        if let Some(tid) = self.recycled.pop() {
            TaskId(tid)
        } else {
            self.current += 1;
            TaskId(self.current - 1)
        }
    }

    /// 释放一个进程标识符
    pub fn dealloc(&mut self, tid: usize) {
        assert!(tid < self.current);
        assert!(
            !self.recycled.iter().any(|ttid| *ttid == tid),
            "tid {} has been deallocated!",
            tid
        );
        self.recycled.push(tid);
    }
}

impl Drop for TaskId {
    fn drop(&mut self) {
        TID_ALLOCATOR.borrow_mut().dealloc(self.0);
    }
}

/// 从全局栈式进程标识符分配器 `TID_ALLOCATOR` 分配一个进程标识符
pub fn tid_alloc() -> TaskId {
    TID_ALLOCATOR.borrow_mut().alloc()
}
