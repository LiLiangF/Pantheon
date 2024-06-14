use alloc::{
    collections::BTreeMap,
    sync::{Arc, Weak},
    task::Wake,
};

use task::tid::TaskId;

use super::task::Task;

pub struct ThreadGroup {
    num: usize,
    group_leader: Option<Weak<Task>>,
    tasks: BTreeMap<usize, Weak<Task>>,
}

impl ThreadGroup {
    pub fn new() -> Self {
        Self {
            num: 0,
            group_leader: None,
            tasks: BTreeMap::new(),
        }
    }

    pub fn add(&mut self, task: Arc<Task>) {
        self.tasks.insert(task.get_taskid(), Arc::downgrade(&task));
    }

    pub fn remove(&mut self, task_id: usize) {
        self.tasks.remove(&task_id);
    }
}
