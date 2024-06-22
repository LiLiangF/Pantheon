use klog::logging::{print_in_color, LogIf};
use log::Level;

use crate::task::processor::{get_current_processor, take_current_task};

struct LogIfImpl;

#[crate_interface::impl_interface]
impl LogIf for LogIfImpl {
    fn print_log(record: &log::Record) {
        let color = match record.level() {
            Level::Error => 31, // 红色
            Level::Warn => 93,  // 黄色
            Level::Info => 34,  // 蓝色
            Level::Debug => 32, // 绿色
            Level::Trace => 36, // 青色
        };
        if !get_current_processor().is_idle() {
            print_in_color(
                format_args!(
                    "[{:>5}][{}:{}][H:{},P:{},T:{}] {}\n",
                    record.level(),
                    record.file().unwrap(),
                    record.line().unwrap(),
                    hartid!(),
                    take_current_task().get_taskid(), // need to change to tgid
                    take_current_task().get_taskid(),
                    record.args()
                ),
                color,
            )
        } else {
            print_in_color(
                format_args!(
                    "[{:>5}][{}:{}][-,-] {}\n",
                    record.level(),
                    record.file().unwrap(),
                    record.line().unwrap(),
                    record.args()
                ),
                color,
            )
        }
    }
}
