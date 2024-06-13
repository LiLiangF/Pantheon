pub mod fs;
// pub mod futex;
pub mod mm;
pub mod others;
pub mod process;

pub use fs::*;
pub use mm::*;
pub use others::*;
pub use process::*;

extern crate time_tracer;

#[macro_export]
macro_rules! return_errno {
    ($errno:expr $(, $fmt:literal $(, $($arg: tt)+)?)?) => {{
        #[cfg(feature = "dev")]
        {
            let time = time_tracer::get_time();
            println!("\x1B[93m[{:>16}] {}:{} Errno: {}\x1B[0m", time, file!(), line!(), $errno);
            $(
                println!("\x1B[32m[{:>16}] Reason: {}\x1B[0m", time, format!($fmt $(, $($arg)+)?));
            )?
        }
        return Err($errno);
    }};
}
