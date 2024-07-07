use klog::logging::{print_color, LogInfo, Logger};
use ktime::get_time_duration;
use log::Level;

use crate::task::processor::{get_current_processor, take_current_task};

struct LogImpl;

#[crate_interface::impl_interface]
impl LogInfo for LogImpl {
    fn iodisplay(record: &log::Record) {
        let color = match record.level() {
            Level::Error => 31, // 红色
            Level::Warn => 93,  // 黄色
            Level::Info => 34,  // 蓝色
            Level::Debug => 32, // 绿色
            Level::Trace => 36, // 青色
        };
        if !get_current_processor().is_idle() {
            print_color(
                format_args!(
                    "[{:>5}][{}:{}][H:{},P:{},T:{}][{:?}] {}\n",
                    record.level(),
                    record.file().unwrap(),
                    record.line().unwrap(),
                    hartid!(),
                    take_current_task().tgid(), // need to change to tgid
                    take_current_task().get_taskid(),
                    get_time_duration(),
                    record.args()
                ),
                color,
            )
        } else {
            print_color(
                format_args!(
                    "[{:>5}][{}:{}][-,-,-][{:?}] {}\n",
                    record.level(),
                    record.file().unwrap(),
                    record.line().unwrap(),
                    get_time_duration(),
                    record.args()
                ),
                color,
            )
        }
    }

    fn kernel_log(record: &log::Record) {
        match record.level() {
            Level::Debug => Logger.log(
                7,
                format_args!(
                    "({}:{})\t {}\n",
                    record.file().unwrap_or(""),
                    record.line().unwrap_or(0),
                    record.args()
                ),
            ),
            Level::Error => Logger.log(
                3,
                format_args!(
                    "({}:{})\t {}\n",
                    record.file().unwrap_or(""),
                    record.line().unwrap_or(0),
                    record.args()
                ),
            ),
            Level::Info => Logger.log(
                6,
                format_args!(
                    "({}:{})\t {}\n",
                    record.file().unwrap_or(""),
                    record.line().unwrap_or(0),
                    record.args()
                ),
            ),
            Level::Warn => Logger.log(
                4,
                format_args!(
                    "({}:{})\t {}\n",
                    record.file().unwrap_or(""),
                    record.line().unwrap_or(0),
                    record.args()
                ),
            ),
            Level::Trace => {
                unimplemented!();
            }
        }
    }
}
