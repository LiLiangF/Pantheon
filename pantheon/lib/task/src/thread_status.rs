use core::sync::atomic::{AtomicUsize, Ordering};

#[derive(Copy, Clone, PartialEq, Eq)]
pub enum ThreadStatus {
    Ready,   // 准备运行
    Running, // 正在运行
    Zombie,  // 僵尸态
}

pub struct ThreadStatusAtomic(AtomicUsize);

impl ThreadStatusAtomic {
    pub fn new() -> Self {
        Self(AtomicUsize::new(ThreadStatus::Ready as usize))
    }

    pub fn store(&self, thread_state: ThreadStatus) {
        self.0.store(thread_state as usize, Ordering::Release);
    }

    pub fn load(&self) -> ThreadStatus {
        let inner = self.0.load(Ordering::Acquire);
        match inner {
            _ if inner == ThreadStatus::Ready as usize => ThreadStatus::Ready,
            // _ if inner == ThreadStatus::Sleep as usize => ThreadStatus::Sleep,
            _ if inner == ThreadStatus::Running as usize => ThreadStatus::Running,
            _ if inner == ThreadStatus::Zombie as usize => ThreadStatus::Zombie,
            _ => panic!("Unknown thread state"),
        }
    }
}

impl Default for ThreadStatusAtomic {
    fn default() -> Self {
        Self::new()
    }
}
