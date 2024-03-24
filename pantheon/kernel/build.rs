use std::path::Path;

static INITPROC: &str = "../lib/libd/target/riscv64gc-unknown-none-elf/release/initproc";

fn main() {
    if !Path::new(INITPROC).exists() {
        panic!("an initproc is needed, please run `cargo build --release` in `lib/libd` first.");
    }
    println!("cargo:rerun-if-changed={}", INITPROC);
}
