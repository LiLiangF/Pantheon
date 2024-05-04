use alloc::vec::Vec;


/// 栈式进程标识符分配器
pub struct IdAllocator {
    /// 当前可用的最小PID
    current: usize,

    /// 已回收的 PID
    recycled: Vec<usize>,
}


impl IdAllocator {
    /// 返回一个初始化好的进程标识符分配器
    pub const fn new() -> Self {
        IdAllocator {
            current: 0,
            recycled: vec![],
        }
    }

    /// 分配一个进程标识符
    pub fn alloc(&mut self) -> usize {
        if let Some(id) = self.recycled.pop() {
            id
        } else {
            self.current += 1;
            self.current - 1
        }
    }

    /// 释放一个进程标识符
    pub fn dealloc(&mut self, pid: usize) {
        assert!(pid < self.current);
        assert!(
            !self.recycled.iter().any(|ppid| *ppid == pid),
            "pid {} has been deallocated!",
            pid
        );
        self.recycled.push(pid);
    }
}


