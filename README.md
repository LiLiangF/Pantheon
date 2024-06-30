![](docs/assets/hdu1.png)
# Pantheon

#### 项目简介

Pantheon是一个基于 RISCV-64 硬件平台实现的采用无栈协程架构、支持多核CPU的宏内核操作系统。

#### 完成情况
初赛阶段满分:
![](docs/assets/step1.jpg)

#### 项目结构
```
Pantheon                                                             
├─ cargo-config                                                      
├─ docs                                                              
├─ pantheon                                                          
│  ├─ drivers                                                        
│  │  ├─ board                                                       
│  │  └─ virtio                                                      
│  ├─ kernel                                                         
│  │  ├─ src                                                         
│  │  │  ├─ fs                                                       
│  │  │  ├─ ipc                                                      
│  │  │  ├─ kmm                                                      
│  │  │  ├─ syscall                                                  
│  │  │  ├─ task                                                     
│  │  │  ├─ trap                                                     
│  │  │  ├─ entry.rs                                                 
│  │  │  ├─ impls.rs                                                 
│  │  │  ├─ linker.ld                                                
│  │  │  ├─ main.rs                                                  
│  │  │  ├─ panic.rs                                                 
│  │  │  └─ traptodo.rs                                              
│  │  ├─ Cargo.toml                                                  
│  │  ├─ Makefile                                                    
│  │  └─ build.rs                                                    
│  ├─ lib                                                            
│  │  ├─ arch                                                        
│  │  ├─ config                                                      
│  │  ├─ executor                                                    
│  │  ├─ fat32                                                       
│  │  ├─ hart                                                        
│  │  ├─ kalloc                                                      
│  │  ├─ klog                                                        
│  │  ├─ kmem                                                        
│  │  ├─ kpath                                                       
│  │  ├─ ksync                                                       
│  │  ├─ nix                                                         
│  │  ├─ signal                                                      
│  │  ├─ task                                                        
│  │  ├─ time_tracer                                                 
│  │  ├─ trap                                                        
│  │  ├─ utils                                                       
│  │  └─ vfs                                                         
│  └─ user                                                           
│     ├─ apps                                                        
│     └─ libd                                                        
├─ part                                                              
│  └─ vendor                                                         
├─ Cargo.lock                                                        
├─ Cargo.toml                                                        
├─ Makefile                                                          
├─ README.md                                                         
├─ rust-toolchain.toml                                               
└─ rustfmt.toml                                                      
```
#### 内核构建

- 在项目根目录下构建os内核
``` bash
make all
```

- 清理内核映像
``` bash
make clean
```


#### 项目分工

**初赛阶段：**

- 李梁锋 ：负责进程模块和地址空间的设计与构建、编写测试环境

- 张锦轩 ：负责完善地址空间与文件系统，代码审查与调试，修复内核问题

- 周家正 ：负责文件系统模块的构建以及地址空间的完善


#### 项目文档

[初赛文档](/Pantheon初赛文档%20.pdf)

[TODO](docs/todolist.md)

#### 参考

[BTD OS](https://gitlab.eduxiji.net/bite_the_disk/oskernel2023_bitethedisk)

[LostWakeup](https://gitlab.eduxiji.net/202310336101112/LostWakeup)

[rCore](https://rcore-os.cn/rCore-Tutorial-Book-v3/)





