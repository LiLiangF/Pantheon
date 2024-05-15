use alloc::{
    collections::{BTreeMap, BTreeSet},
    sync::{Arc, Weak},
};

use config::INIT_PROCESS;
use hashbrown::HashMap;
use kernel_sync::SpinMutex;
use spin::Lazy;

use super::task::Task;

pub static TASK_MANAGER: Lazy<TaskManager> = Lazy::new(TaskManager::new);
pub struct TaskManager(SpinMutex<BTreeMap<usize, Weak<Task>>>);

impl TaskManager {
    pub const fn new() -> Self {
        Self(SpinMutex::new(BTreeMap::new()))
    }

    pub fn add(&self, task: &Arc<Task>) {
        self.0
            .lock()
            .insert(task.get_taskid(), Arc::downgrade(task));
    }

    pub fn remove(&self, taskid: usize) {
        self.0.lock().remove(&taskid);
    }

    pub fn get(&self, taskid: usize) -> Option<Arc<Task>> {
        match self.0.lock().get(&taskid) {
            Some(task) => task.upgrade(),
            None => None,
        }
    }

    /// Get the init process
    pub fn init_proc(&self) -> Arc<Task> {
        self.get(INIT_PROCESS).unwrap()
    }

    pub fn total_num(&self) -> usize {
        self.0.lock().len()
        // let mut cnt = 0;
        // let mut tids: BTreeSet<usize> = BTreeSet::new();
        // for (_, task) in self.0.lock().iter() {
        //     if let Some(task) = task.upgrade() {
        //         if tids.get(&task.get_taskid()).is_some() {
        //             continue;
        //         }
        //         tids.insert(task.get_taskid());
        //         cnt += 1;
        //     }
        // }
    }

    // pub fn for_each(&self, f: impl Fn(&Arc<Task>) -> GeneralRet<()>) ->
    // GeneralRet<()> {     let mut pids: BTreeSet<usize> = BTreeSet::new();
    //     for (_, p) in self.0.lock().iter() {
    //         if let Some(p) = p.upgrade() {
    //             if pids.get(&p.pid()).is_some() {
    //                 continue;
    //             }
    //             pids.insert(p.pid());
    //             f(&p)?
    //         }
    //     }
    //     Ok(())
    // }
}
