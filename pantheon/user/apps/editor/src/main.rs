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
    lib_widget::{LayoutDirection, State, Widget, WidgetBox, WidgetButton, WidgetInputArea},
    syscall::{open, read, utils::OpenFlags, write},
};
use spin::Mutex;
// o--> x
// |
// |
// v
//
// y
#[no_mangle]
pub fn main() -> i32 {
    let mut client = Client::init("Editor".to_string(), true);
    client.add_menu_item("File".to_string());
    client.add_sub_menu_item(0, "Open".to_string());
    client.add_sub_menu_item(0, "Save".to_string());
    client.register_menu_handler(
        0,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            let request = Request::popupp_request("FILE_SELECT\0".to_string());
            *popup_request = Some("open_file".to_string());
            pending_requests.push_back(request);
        },
    );
    client.register_menu_handler(
        1,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            let request = Request::popupp_request("FILE_SELECT\0".to_string());
            *popup_request = Some("save_file".to_string());
            pending_requests.push_back(request);
        },
    );
    client.register_popup_handler(
        "open_file".to_string(),
        |popup_result: String,
         pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            if state.data.get("file_name").is_none() {
                state.data.insert("file_name".to_string(), String::new());
            }
            let data = state.data.get_mut("file_name").unwrap();
            data.clear();
            data.push_str(&popup_result);
            pending_actions.push_back("open_file".to_string());
        },
    );
    client.register_popup_handler(
        "save_file".to_string(),
        |popup_result: String,
         pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            if state.data.get("file_name").is_none() {
                state.data.insert("file_name".to_string(), String::new());
            }
            let data = state.data.get_mut("file_name").unwrap();
            data.clear();
            data.push_str(&popup_result);
            pending_actions.push_back("save_file".to_string());
        },
    );
    let mut input_area = WidgetInputArea::new(false);
    input_area.set_margin(2);
    let func_open_file = |input_area: &mut WidgetInputArea, state: &mut State| {
        if let Some(mut file_name) = state.data.get(&"file_name".to_string()).cloned() {
            file_name.push('\0');
            let fd = open(&file_name, OpenFlags::O_RDWR);
            if fd >= 0 {
                let mut buf = Box::new([0u8; 1024]);
                let len = read(fd as usize, buf.as_mut_slice()) as usize;
                let file_data = str::from_utf8(&buf.as_slice()[..len]).unwrap();
                input_area.data = file_data.lines().map(|s| s.to_string()).collect();
                input_area.index = (0, 0);
            };
        };
    };
    let func_save_file = |input_area: &mut WidgetInputArea, state: &mut State| {
        if let Some(mut file_name) = state.data.get(&"file_name".to_string()).cloned() {
            file_name.push('\0');
            let fd = open(&file_name, OpenFlags::O_RDWR | OpenFlags::O_CREATE);
            if fd >= 0 {
                let data: String = input_area
                    .data
                    .iter()
                    .map(|s| {
                        if s.is_empty() {
                            "\n".to_string()
                        } else {
                            s.clone()
                        }
                    })
                    .collect();
                let len = write(fd as usize, data.as_bytes()) as usize;
            };
        };
    };

    input_area.register_action("open_file".to_string(), func_open_file);
    input_area.register_action("save_file".to_string(), func_save_file);

    let mut main_box = WidgetBox::new(LayoutDirection::Vertical, None);
    let main_box_id = client.attach_root_widget(Box::new(main_box));
    let input_area_id = client.add_child_widget(main_box_id, Box::new(input_area));
    client.register_action("open_file".to_string(), input_area_id);
    client.register_action("save_file".to_string(), input_area_id);
    loop {
        if client.need_update {
            client.draw();
        }
        client.on_event();
        client.on_action();
        client.flush();
    }
    0
}
