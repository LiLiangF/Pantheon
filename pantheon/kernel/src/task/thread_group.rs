use alloc::{
    borrow::ToOwned,
    collections::BTreeMap,
    sync::{Arc, Weak},
    task::Wake,
};

use super::task::Task;

pub struct ThreadGroup {
    pub group_leader: Option<Weak<Task>>,
    pub tasks: BTreeMap<usize, Weak<Task>>,
}

impl ThreadGroup {
    pub fn new() -> Self {
        Self {
            group_leader: None,
            tasks: BTreeMap::new(),
        }
    }
    // pub fn group_leader(&self) -> Option<Weak<Task>> {
    //     self.group_leader
    // }
    pub fn is_group_leader(&self) -> bool {
        self.group_leader.is_none()
    }

    pub fn add(&mut self, task: Arc<Task>) {
        self.tasks.insert(task.get_taskid(), Arc::downgrade(&task));
    }

    pub fn add_leader(&mut self, task: Arc<Task>) {
        self.group_leader = Some(Arc::downgrade(&task));
        self.tasks.insert(task.get_taskid(), Arc::downgrade(&task));
    }

    pub fn remove(&mut self, taskid: usize) {
        self.tasks.remove(&taskid);
    }

    // pub fn iter(&self) -> impl Iterator<Item = Arc<Task>> + '_ {
    //     self.tasks.values().map(|t| t.upgrade().unwrap())
    // }

    #[allow(unused)]
    pub fn total_num(&self) -> usize {
        self.tasks.len()
    }
}
