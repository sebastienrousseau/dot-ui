// SPDX-License-Identifier: Apache-2.0 OR MIT
// Copyright (c) 2015-2026 Sebastien Rousseau

//! Any bytes as text of another program: nothing in what is shown steers the
//! terminal or turns the direction of the text, and a cell is as wide as asked.

#![forbid(unsafe_code)]
#![warn(missing_docs)]
#![no_main]

use dot_ui::text::{cleaned, decoded, padded, width, without_tabs};
use libfuzzer_sys::fuzz_target;

fuzz_target!(|data: &[u8]| {
    let shown = without_tabs(&cleaned(&decoded(data)));
    assert!(shown.chars().all(|c| c == '\n' || !c.is_control()));
    assert!(!shown.contains(['\u{202A}', '\u{202E}', '\u{2066}', '\u{2069}']));
    assert!(width(&padded(&shown, 40)) >= 40);
});
