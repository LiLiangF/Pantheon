#![no_std]
#![no_main]

#[macro_use]
extern crate alloc;

use alloc::{
    borrow::ToOwned,
    boxed::Box,
    collections::{BTreeMap, VecDeque},
    string::{String, ToString},
    vec::{self, Vec},
};
use core::{
    alloc::Layout, any::Any, borrow::Borrow, cell::RefCell, cmp::max, convert::TryInto, str,
};

use embedded_graphics::{pixelcolor::Rgb888, prelude::*};
use lazy_static::lazy_static;
use libd::{
    lib_client::Client,
    lib_event::{Event, EventArgType, EventReceiver, EventType},
    lib_request::{self, Request, RequestSender},
    lib_widget::{
        LayoutDirection, State, Widget, WidgetBox, WidgetButton, WidgetFileSelect, WidgetInputArea,
        WidgetTextBox,
    },
    println,
    syscall::{execve, exit, fork, getdents, open, utils::OpenFlags},
};
use spin::Mutex;
use virtio_input_decoder::Key;
// o--> x
// |
// |
// v
//
// y
#[no_mangle]
pub fn main() -> i32 {
    let mut client = Client::init("Shell".to_string(), false);
    let mut main_box = WidgetBox::new(LayoutDirection::Vertical, None);
    let mut widget_textbox = WidgetTextBox::new();
    widget_textbox.set_margin(4);
    widget_textbox.register_action(
        "update_text".to_string(),
        |widget: &mut WidgetTextBox, state: &mut State| {
            if let Some(text) = state.data.remove("shell_output") {
                println!("OUTPUT:{:?}", text);
                for line in text.lines() {
                    widget.data.push_back(line.to_string());
                }
            }
        },
    );

    let mut input_area = WidgetInputArea::new(true);
    input_area.set_margin(4);
    input_area.register_event_handler(
        EventType::KeyDown,
        |widget: &mut WidgetInputArea,
         event: Event,
         pending_requests: &mut VecDeque<Request>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            let key_code: u32 = event.args[0].clone().try_into().unwrap();
            let key = virtio_input_decoder::Key::from_code(key_code as usize).unwrap();
            match key {
                Key::Enter => {
                    let command = widget.data[0].clone();
                    widget.data.clear();
                    widget.data.push(String::new());
                    widget.index = (0, 0);
                    let fd = open("/\0", OpenFlags::O_RDONLY);
                    let mut file_names: Vec<String> = if fd > 0 {
                        let mut buf = [0u8; 512];
                        getdents(fd as usize, buf.as_mut_slice()).unwrap_or_default()
                    } else {
                        Vec::new()
                    };
                    let mut vec_output: Vec<String> = Vec::new();
                    vec_output.push("> ".to_owned() + command.as_str());
                    match command.as_str() {
                        "ls" => {
                            vec_output.append(&mut file_names);
                        }
                        "shutdown" => {
                            let request = Request::shutdown();
                            pending_requests.push_back(request);
                        }

                        // exec
                        _ => {
                            // if file_names.contains(&command) {
                            //     let exec_command = command + "\0";
                            //     let pid = fork();
                            //     if pid == 0 {
                            //         execve(
                            //             &exec_command.as_str(),
                            //             &[core::ptr::null::<u8>()],
                            //             &[core::ptr::null::<u8>()],
                            //         );
                            //     }
                            // }
                            let exec_command = command + "\0";
                            let pid = fork();
                            if pid == 0 {
                                execve(
                                    &exec_command.as_str(),
                                    &[core::ptr::null::<u8>()],
                                    &[core::ptr::null::<u8>()],
                                );
                            }
                        }
                    }
                    let text: String = vec_output.into_iter().map(|x| x + "\n").collect();
                    println!("OOUTPUT:{:?}", text);
                    state.data.insert("shell_output".to_string(), text);
                    pending_actions.push_back("update_text".to_string());
                }
                _ => {}
            }
        },
    );

    let main_box_id = client.attach_root_widget(Box::new(main_box));
    let textbox_id = client.add_child_widget(main_box_id, Box::new(widget_textbox));
    let input_area_id = client.add_child_widget(main_box_id, Box::new(input_area));
    client.register_action("update_text".to_string(), textbox_id);

    loop {
        if client.closed {
            exit(0);
        }
        if client.need_update {
            client.draw();
        }
        client.on_event();
        client.on_action();
        client.flush();
    }
    0
}
