use libd::{
    println,
    syscall::{
        getdents, getdents_len, open,
        utils::{Dirent64, DirentType, OpenFlags},
    },
};

const BUF_SIZE: usize = 512;
pub fn ls_prase(path: &str) {
    let fd = open(path, OpenFlags::O_RDONLY);
    assert!(fd >= 0, "open failed");
    let mut buf = [0u8; BUF_SIZE];
    loop {
        let size = getdents_len(fd as usize, &mut buf);
        // assert!(size >= 0, "getdents failed");
        if size == 0 || size == -1 {
            break;
        }
        let mut ptr = buf.as_ptr();
        let mut count = 0;
        loop {
            let dirent = unsafe { &*(ptr as *const Dirent64) };
            if dirent.get_name() != "." && dirent.get_name() != ".." {
                // println!("{} {}", trans(dirent.type_), dirent.get_name());
                println!("{}", dirent.get_name());
            }
            count += dirent.len();
            if count >= size as usize {
                break;
            }
            ptr = unsafe { ptr.add(dirent.len()) };
        }
        buf.fill(0);
    }
}

fn trans(type_: DirentType) -> char {
    match type_ {
        DirentType::DT_UNKNOWN => '?',
        DirentType::DT_FIFO => 'p',
        DirentType::DT_CHR => 'c',
        DirentType::DT_DIR => 'd',
        DirentType::DT_BLK => 'b',
        DirentType::DT_REG => '-',
        DirentType::DT_LNK => 'l',
        DirentType::DT_SOCK => 's',
        DirentType::DT_WHT => 'w',
        _ => '?',
    }
}
