pub mod fs;
// pub mod futex;
pub mod dev;
pub mod futex;
pub mod gui;
pub mod io;
pub mod mm;
pub mod net;
pub mod others;
pub mod process;
pub mod signal;
pub mod system;

pub use dev::*;
pub use fs::*;
pub use futex::*;
pub use gui::*;
pub use io::*;
pub use mm::*;
pub use net::*;
pub use others::*;
pub use process::*;
pub use signal::*;
pub use system::*;
extern crate ktime;

#[macro_export]
macro_rules! return_errno {
    ($errno:expr $(, $fmt:literal $(, $($arg: tt)+)?)?) => {{
        #[cfg(feature = "dev")]
        {
            let time = ktime::get_time();
            println!("\x1B[93m[{:>1}] {}:{} Errno: {}\x1B[0m", time, file!(), line!(), $errno);
            $(
                println!("\x1B[32m[{:>1}] Reason: {}\x1B[0m", time, format!($fmt $(, $($arg)+)?));
            )?
        }
        return Err($errno);
    }};
}
