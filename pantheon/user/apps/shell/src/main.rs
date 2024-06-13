#![no_std]
#![no_main]

pub mod other;

use alloc::{
    string::{String, ToString},
    vec::Vec,
};

use libd::{
    print, println, read_line,
    syscall::{
        chdir, execve, exit, fork, getcwd, getdents, open,
        utlis::{Dirent64, DirentType, OpenFlags},
        wait, yield_,
    },
};
use other::ls_prase;
use spin::Mutex;

extern crate alloc;

// const BANNER: &str = r#"
//  ____             _   _                            _          _ _
// |  _ \ __ _ _ __ | |_| |__   ___  ___  _ __    ___| |__   ___| | |
// | |_) / _` | '_ \| __| '_ \ / _ \/ _ \| '_ \  / __| '_ \ / _ \ | |
// |  __/ (_| | | | | |_| | | |  __/ (_) | | | | \__ \ | | |  __/ | |
// |_|   \__,_|_| |_|\__|_| |_|\___|\___/|_| |_| |___/_| |_|\___|_|_|
//  "#;

pub static CURRENT_DIR: Mutex<Option<String>> = Mutex::new(None);

#[derive(Debug)]
pub struct Executor {
    parameter: Parameter,
    cmd: String,
}

#[derive(Debug)]
pub struct Parameter {
    args: Vec<String>,
}

impl Executor {
    pub fn new(input: &str) -> Self {
        let (cmd, args) = input.split_once(' ').unwrap_or((input, ""));
        let cmd = cmd.to_string();
        Self {
            parameter: Parameter::from_str(args),
            cmd,
        }
    }
    pub fn run(mut self) {
        if self.cmd.is_empty() {
            return;
        }
        // 更多操作实现
        match self.cmd.as_str() {
            "echo" => println!("{}", self.parameter.args.join(" ")),
            "help" => println!("{}", HELP),
            "cd" => {
                // todo : 实现cd ..
                let res = chdir(&self.parameter.args[0]);
                if res != 0 {
                    println!("chdir failed");
                } else {
                    let mut buf = [0u8; 50];
                    let len = getcwd(&mut buf);
                    if len == -1 {
                        println!("getcwd failed");
                        return;
                    }
                    let res = buf.iter().enumerate().find(|(_, &x)| x == 0);
                    let len = if res.is_none() {
                        buf.len()
                    } else {
                        res.unwrap().0
                    };
                    let cwd = core::str::from_utf8(&buf[..len as usize]).unwrap();
                    println!("chdir success, now cwd: {}", cwd);
                    *CURRENT_DIR.lock() = Some(cwd.to_string());
                }
            }
            "exit" => {
                println!("\nSHUTDOWN!");
                exit(0);
            }
            "init" => {
                let pid = fork();
                if pid == 0 {
                    execve(
                        "busybox\0",
                        &[
                            "busybox\0".as_ptr(),
                            "sh\0".as_ptr(),
                            core::ptr::null::<u8>(),
                        ],
                        BASH_ENV,
                    );
                    exit(0);
                } else {
                    yield_();
                    let mut exit_code: usize = 0;
                    let x = wait(pid as isize, &mut exit_code);
                    println!("[sys_wait] waittid: {}, exit_code: {}", x, exit_code);
                }
            }
            "ls" => {
                let argv = self.parameter.args;
                // println!("argv{:?}", argv);
                if argv.len() == 0 {
                    ls_prase("./\0");
                } else {
                    let mut path = argv[0].clone();
                    path.push('\0');
                    ls_prase(path.as_str());
                }
            }
            _ => {
                let mut cmd = self.cmd;
                cmd.push('\0');
                if !cmd.starts_with("/") && !cmd.starts_with("./") {
                    cmd.insert_str(0, "/bin/");
                }
                let env = if cmd.ends_with("bash\0") {
                    BASH_ENV
                } else {
                    &[0 as *const u8]
                };
                let pid = fork();
                if pid == 0 {
                    self.parameter.args.insert(0, cmd.clone());
                    execve(cmd.as_str(), self.parameter.get_args_raw().as_slice(), env);
                    exit(0);
                } else {
                    yield_();
                    let mut exit_code: usize = 0;
                    let x = wait(pid as isize, &mut exit_code);
                    println!("[sys_wait] waittid: {}, exit_code: {}", x, exit_code);
                }
            }
        }
    }
}

impl Parameter {
    fn new() -> Self {
        Self { args: Vec::new() }
    }

    fn add(&mut self, s: &str) {
        self.args.push(s.to_string());
    }

    fn get_args_raw(&self) -> Vec<*const u8> {
        let mut raw_points = self
            .args
            .iter()
            .map(|arg| arg.as_ptr())
            .collect::<Vec<*const u8>>();
        raw_points.push(0 as *const u8);
        raw_points
    }

    fn from_str(s: &str) -> Self {
        let mut parsed = Self::new();
        let mut current = "".to_string();
        let mut in_quote = false;
        // let mut escape = false;
        for c in s.chars() {
            match c {
                ' ' if !in_quote => {
                    if !current.is_empty() {
                        parsed.add(&current);
                        current = "".to_string();
                    }
                }
                '=' if in_quote => current.push(c),
                '"' => in_quote = !in_quote,
                _ => current.push(c),
            }
        }
        if !current.is_empty() {
            parsed.add(&current);
        }
        let args = parsed
            .args
            .into_iter()
            .map(|mut arg| {
                arg.push('\0');
                arg
            })
            .collect::<Vec<String>>();
        Self { args }
    }
}

#[no_mangle]
fn main() -> ! {
    // println!("{}", BANNER);
    *CURRENT_DIR.lock() = Some("/".to_string()); // 根目录
    loop {
        print!(
            "Pantheon {} >",
            CURRENT_DIR.lock().as_ref().unwrap().as_str()
        );
        let str = read_line();
        let executor = Executor::new(&str);
        executor.run();
    }
}

const BASH_ENV: &[*const u8] = &[
    "SHELL=/bash\0".as_ptr(),
    "PWD=/\0".as_ptr(),
    "LOGNAME=root\0".as_ptr(),
    "MOTD_SHOWN=pam\0".as_ptr(),
    "HOME=/root\0".as_ptr(),
    "LANG=C.UTF-8\0".as_ptr(),
    "TERM=vt220\0".as_ptr(),
    "USER=root\0".as_ptr(),
    "SHLVL=0\0".as_ptr(),
    "OLDPWD=/root\0".as_ptr(),
    "PS1=\x1b[1m\x1b[32mPantheon\x1b[0m:\x1b[1m\x1b[34m\\w\x1b[0m\\$ \0".as_ptr(),
    "_=/bin/bash\0".as_ptr(),
    "PATH=/:/bin\0".as_ptr(),
    "LD_LIBRARY_PATH=/\0".as_ptr(),
    core::ptr::null(),
];

const HELP: &str = r#"
    help - Display this message
    echo - Echo the arguments
    exit - Exit the shell
    "#;
