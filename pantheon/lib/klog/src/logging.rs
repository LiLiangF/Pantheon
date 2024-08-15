use core::{
    fmt,
    sync::atomic::{AtomicBool, Ordering},
};

use crate_interface::call_interface;
use log::{self, info, Level, Log, Metadata, Record};

use crate::console::print;
pub static mut LOG_INITIALIZED: AtomicBool = AtomicBool::new(false);
pub struct Logger;

impl Logger {
    pub fn log(&self, log_level: usize, message: fmt::Arguments) {
        // if unsafe { KMSG.is_some() } {
        //     let timestamp: PosixTimeSpec = PosixTimeSpec::now_cpu_time();
        //     let log_level = LogLevel::from(log_level);

        //     let log_message = LogMessage::new(timestamp, log_level,
        // message.to_string());

        //     unsafe { KMSG.as_ref().unwrap().lock_irqsave().push(log_message)
        // }; }
        // todo!()
    }
}

struct KernelLogger;

#[crate_interface::def_interface]
pub trait LogInfo: Send + Sync {
    fn iodisplay(record: &Record);
    fn kernel_log(record: &Record);
}

impl Log for KernelLogger {
    fn enabled(&self, metadata: &Metadata) -> bool {
        metadata.level() == Level::Info
            || metadata.level() == Level::Trace
            || metadata.level() == Level::Error
    }

    fn log(&self, record: &Record) {
        if self.enabled(record.metadata()) {
            // call_interface!(LogInfo::kernel_log(record));
            call_interface!(LogInfo::iodisplay(record));
        }
    }

    fn flush(&self) {}
}

/// Add escape sequence to print with color in Linux console
macro_rules! with_color {
    ($args:ident, $color_code:ident) => {{
        format_args!("\u{1B}[{}m{}\u{1B}[0m", $color_code as u8, $args)
    }};
}

/// Print msg with color
pub fn print_color(args: fmt::Arguments, color_code: u8) {
    print(with_color!(args, color_code));
}

pub fn early_init_logging() {
    log::set_logger(&KernelLogger).unwrap();
    log::set_max_level(log::LevelFilter::Info);
    unsafe { LOG_INITIALIZED.store(true, Ordering::SeqCst) };
}
