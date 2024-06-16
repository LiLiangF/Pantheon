pub mod fs;
// pub mod futex;
pub mod dev;
pub mod mm;
pub mod others;
pub mod process;
pub mod signal;

pub use dev::*;
pub use fs::*;
pub use mm::*;
pub use others::*;
pub use process::*;
pub use signal::*;

extern crate time_tracer;

#[macro_export]
macro_rules! return_errno {
    ($errno:expr $(, $fmt:literal $(, $($arg: tt)+)?)?) => {{
        #[cfg(feature = "dev")]
        {
            let time = time_tracer::get_time();
            println!("\x1B[93m[{:>12}] {}:{} Errno: {}\x1B[0m", time, file!(), line!(), $errno);
            $(
                println!("\x1B[32m[{:>12}] Reason: {}\x1B[0m", time, format!($fmt $(, $($arg)+)?));
            )?
        }
        return Err($errno);
    }};
}
