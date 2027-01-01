// SPDX-License-Identifier: Apache-2.0 OR MIT
// Copyright (c) 2015-2026 Sebastien Rousseau

//! Any line as an event of `dot`: it is read or refused, never a panic, and
//! the spaces around it change nothing.

#![forbid(unsafe_code)]
#![warn(missing_docs)]
#![no_main]

use dot_ui::event::Event;
use libfuzzer_sys::fuzz_target;

fuzz_target!(|line: &str| {
    assert_eq!(Event::parse(line), Event::parse(&format!("  {line}\n")));
});
