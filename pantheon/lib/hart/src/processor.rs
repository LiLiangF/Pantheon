use core::arch::asm;

pub struct Processor {
    id: usize,
    // current: Option<Arc<TaskControlBlock>>,
    // idle_task_cx: Option<Box<TaskContext>>, /* 当前处理器上的 idle 控制流的任务上下文 */
    kstack_bottom: usize,       // Every processor has its own kernel stack
    pub noff: i32,              // Depth of push_off() nesting.
    pub interrupt_enable: bool, // Were interrupts enabled before push_off()?
}

impl Default for Processor {
    fn default() -> Self {
        Self::new()
    }
}

impl Processor {
    pub const fn new() -> Self {
        Self {
            id: 0,
            // current: None,
            // idle_task_cx: None,
            kstack_bottom: 0,
            noff: 0,
            interrupt_enable: false,
        }
    }
}

const DEFAULT_HART: Processor = Processor::new();
pub static mut HARTS: [Processor; 4] = [DEFAULT_HART; 4];

/// Get the current local hart
pub fn get_current_processor() -> &'static mut Processor {
    unsafe {
        let tp: usize;
        asm!("mv {}, tp", out(reg) tp);
        &mut *(tp as *mut Processor)
    }
}
