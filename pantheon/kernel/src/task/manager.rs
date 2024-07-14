use alloc::{
    collections::{BTreeMap, BTreeSet},
    sync::{Arc, Weak},
    vec::Vec,
};

use config::INIT_PROCESS;
use kalloc::imp;
use ksync::mutex::SpinMutex;
use spin::Lazy;
use utils::errno::{GeneralRes, Result};

use super::task::Task;

type PGID = usize;
type PID = usize;
type TID = usize;

pub static TASK_MANAGER: Lazy<TaskManager> = Lazy::new(TaskManager::new);
pub struct TaskManager(SpinMutex<BTreeMap<TID, Weak<Task>>>);

impl TaskManager {
    pub const fn new() -> Self {
        Self(SpinMutex::new(BTreeMap::new()))
    }

    pub fn add(&self, task: &Arc<Task>) {
        self.0
            .lock()
            .insert(task.get_taskid(), Arc::downgrade(task));
    }

    pub fn remove(&self, taskid: TID) {
        self.0.lock().remove(&taskid);
    }

    pub fn get(&self, taskid: TID) -> Option<Arc<Task>> {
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
    }

    pub fn for_each(&self, f: impl Fn(&Arc<Task>) -> GeneralRes<()>) -> GeneralRes<()> {
        let mut pids: BTreeSet<usize> = BTreeSet::new();
        for (_, p) in self.0.lock().iter() {
            if let Some(p) = p.upgrade() {
                if pids.get(&p.get_taskid()).is_some() {
                    continue;
                }
                pids.insert(p.get_taskid());
                f(&p)?
            }
        }
        Ok(())
    }
}

pub static PROCESS_GROUP_MANAGER: Lazy<ProcessGroupManager> = Lazy::new(ProcessGroupManager::new);

pub struct ProcessGroupManager(pub SpinMutex<BTreeMap<PGID, Vec<PID>>>);

impl ProcessGroupManager {
    pub const fn new() -> Self {
        Self(SpinMutex::new(BTreeMap::new()))
    }

    pub fn add_process(&self, pgid: PGID, pid: PID) {
        let mut inner = self.0.lock();
        let vec = inner.get(&pgid);
        let mut vec = vec.cloned().unwrap();
        vec.push(pid);
        inner.insert(pgid, vec);
    }

    pub fn add_new_group(&self, pgid: PGID) {
        let mut inner = self.0.lock();
        let mut vec: Vec<usize> = Vec::new();
        if pgid != INIT_PROCESS {
            vec.push(pgid);
        }
        inner.insert(pgid, vec);
    }

    pub fn get_group_by_pgid(&self, pgid: PGID) -> Vec<usize> {
        self.0.lock().get(&pgid).cloned().unwrap()
    }

    pub fn set_pgid_by_pid(&self, pid: PID, new_pgid: PGID, old_pgid: PGID) {
        let mut inner = self.0.lock();
        let old_group_vec = inner.get_mut(&old_pgid).unwrap();
        old_group_vec.retain(|&x| x != pid);
        let new_group_vec = inner.get_mut(&new_pgid);
        if let Some(new_group_vec) = new_group_vec {
            new_group_vec.push(pid);
        } else {
            let new_group: Vec<usize> = vec![new_pgid];
            inner.insert(new_pgid, new_group);
        }
    }
}
