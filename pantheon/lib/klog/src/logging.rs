use core::fmt;

use crate_interface::call_interface;
use log::{self, Level, LevelFilter, Log, Metadata, Record};

use crate::console::print;

struct SimpleLogger;

#[crate_interface::def_interface]
pub trait LogIf: Send + Sync {
    fn print_log(record: &Record);
}

static LOGGER: SimpleLogger = SimpleLogger;

impl Log for SimpleLogger {
    fn enabled(&self, metadata: &Metadata) -> bool {
        metadata.level() <= Level::Debug
    }

    fn log(&self, record: &Record) {
        if !self.enabled(record.metadata()) {
            return;
        }
        call_interface!(LogIf::print_log(record));
    }

    fn flush(&self) {
        unimplemented!("flush in Log trait for SimpleLogger is unimplemented");
    }
}

pub fn init() {
    log::set_logger(&LOGGER).unwrap();

    log::set_max_level(match option_env!("RUST_LOG") {
        Some(log_level) => match log_level {
            "ERROR" | "error" => LevelFilter::Error,
            "WARN" | "warn" => LevelFilter::Warn,
            "INFO" | "info" => LevelFilter::Info,
            "DEBUG" | "debug" => LevelFilter::Debug,
            "TRACE" | "trace" => LevelFilter::Trace,
            _ => LevelFilter::Off,
        },
<<<<<<< HEAD
        None => LevelFilter::Info,//
=======
        None => LevelFilter::Debug,
>>>>>>> master
    });
}

/// Add escape sequence to print with color in Linux console
macro_rules! with_color {
    ($args:ident, $color_code:ident) => {{
        format_args!("\u{1B}[{}m{}\u{1B}[0m", $color_code as u8, $args)
    }};
}

/// Print msg with color
pub fn print_in_color(args: fmt::Arguments, color_code: u8) {
    print(with_color!(args, color_code));
}
