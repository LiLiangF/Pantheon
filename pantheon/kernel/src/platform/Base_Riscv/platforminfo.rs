use core::{cmp::min, fmt::Debug, ops::Range};

use fdt::Fdt;

const MEMORY: &str = "memory";
const PLIC: &str = "plic";
const CLINT: &str = "clint";
const CHOSE: &str = "chosen";

/// Platform basic information
#[derive(Clone)]
pub struct platforminfo {
    /// Platform model
    pub model: [u8; 32],
    /// Number of CPUs
    pub smp: usize,
    /// Memory range
    pub memory: Range<usize>,
    /// PLIC information
    pub plic: Range<usize>,
    /// CLINT information
    pub clint: Range<usize>,
    /// Initrd information
    pub initrd: Option<Range<usize>>,
    /// Kernel command line
    pub bootargs: Option<[u8; 255]>,
    pub bootargs_len: usize,
}

impl Debug for platforminfo {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        let index = self.model.iter().position(|&x| x == 0).unwrap_or(32);
        let model = core::str::from_utf8(&self.model[..index]).unwrap();
        write!(
            f,
            "This is a device tree representation of a {} platform\n",
            model
        )
        .unwrap();
        write!(f, "SMP:    {}\n", self.smp).unwrap();
        write!(
            f,
            "Memory: {:#x}..{:#x}\n",
            self.memory.start, self.memory.end
        )
        .unwrap();
        write!(f, "PLIC:   {:#x}..{:#x}\n", self.plic.start, self.plic.end).unwrap();
        write!(
            f,
            "CLINT:  {:#x}..{:#x}\n",
            self.clint.start, self.clint.end
        )
        .unwrap();
        write!(f, "Initrd: {:#x?}\n", self.initrd).unwrap();
        let bootargs = self
            .bootargs
            .as_ref()
            .map(|x| core::str::from_utf8(&x[..self.bootargs_len]).unwrap());
        write!(f, "Bootargs: {:?}", bootargs).unwrap();
        Ok(())
    }
}
/// Get platform information from a device-tree
pub fn platform_info_from_dtb(ptr: usize) -> platforminfo {
    println!("3333333");
    println!("ptr : {:?}", ptr as *const u8);
    let fdt = unsafe { Fdt::from_ptr(ptr as *const u8 + 0xf_ffff_fc00_0000).unwrap() };
    println!("444444444");
    walk_dt(fdt)
}

// Walk the device-tree and get platform information
fn walk_dt(fdt: Fdt) -> platforminfo {
    let mut platform = platforminfo {
        model: [0; 32],
        smp: 0,
        memory: 0..0,
        plic: 0..0,
        clint: 0..0,
        initrd: None,
        bootargs: None,
        bootargs_len: 0,
    };

    let root = fdt.root();
    platform.smp = fdt.cpus().count();

    if let Some(bootargs) = fdt.chosen().bootargs() {
        let bootargs_bytes = bootargs.as_bytes();
        let len = bootargs_bytes.len().min(255);
        let mut tmp = [0; 255];
        tmp[..len].copy_from_slice(&bootargs_bytes[..len]);
        platform.bootargs = Some(tmp);
        platform.bootargs_len = len;
    }

    let model_bytes = root.model().as_bytes();
    let len = model_bytes.len().min(platform.model.len());
    platform.model[..len].copy_from_slice(&model_bytes[..len]);

    for node in fdt.all_nodes() {
        if let name = node.name {
            match name {
                MEMORY => set_range(&node, &mut platform.memory),
                PLIC => set_range(&node, &mut platform.plic),
                CLINT => set_range(&node, &mut platform.clint),
                CHOSE => {
                    if let (Some(initrd_start), Some(initrd_end)) = (
                        node.property("linux,initrd-start"),
                        node.property("linux,initrd-end"),
                    ) {
                        if let (Some(start), Some(end)) =
                            (initrd_start.as_usize(), initrd_end.as_usize())
                        {
                            platform.initrd = Some(Range { start, end });
                        }
                    }
                }
                _ => {}
            }
        }
    }
    platform
}

fn set_range(node: &fdt::node::FdtNode, field: &mut Range<usize>) {
    if let Some(reg) = node.reg() {
        reg.for_each(|x| {
            *field = Range {
                start: x.starting_address as usize,
                end: x.starting_address as usize + x.size.unwrap(),
            }
        });
    }
}
