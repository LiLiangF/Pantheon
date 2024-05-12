use core::sync::atomic::{AtomicUsize, Ordering};

#[derive(Copy, Clone, PartialEq, Eq)]
pub enum TaskStatus {
    Ready,   // 准备运行
    Running, // 正在运行
    Zombie,  // 僵尸态
}

pub struct TaskStatusAtomic(AtomicUsize);

impl TaskStatusAtomic {
    pub fn new() -> Self {
        Self(AtomicUsize::new(TaskStatus::Ready as usize))
    }

    pub fn store(&self, thread_state: TaskStatus) {
        self.0.store(thread_state as usize, Ordering::Release);
    }

    pub fn load(&self) -> TaskStatus {
        let inner = self.0.load(Ordering::Acquire);
        match inner {
            _ if inner == TaskStatus::Ready as usize => TaskStatus::Ready,
            // _ if inner == TaskStatus::Sleep as usize => TaskStatus::Sleep,
            _ if inner == TaskStatus::Running as usize => TaskStatus::Running,
            _ if inner == TaskStatus::Zombie as usize => TaskStatus::Zombie,
            _ => panic!("Unknown thread state"),
        }
    }
}

impl Default for TaskStatusAtomic {
    fn default() -> Self {
        Self::new()
    }
}
