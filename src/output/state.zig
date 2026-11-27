// SPDX-License-Identifier: Apache-2.0

//! The output unit's exported state.
//!
//! `cobra_json.c` defines the JSON flags, the binding buffer, the match and
//! named-set heads, and the optional type caption.  Other translated units
//! read several of these through the C ABI, so the hand-written replacement
//! must define the same symbols with the same types.  The initial values are
//! the C initialisers; the buffers are zeroed BSS as the C leaves them.
//!
//! The free list of bound records is private to `bounds.zig`; it was a
//! `static` in the C file and is not part of the ABI.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");

/// JSON formatting controls, all `int` in the C.
pub export var json_format: c_int = 0;
pub export var json_plus: c_int = 0;
pub export var nr_json: c_int = 0;
pub export var p_matched: c_int = 0;
pub export var stream: c_int = 0;

/// Bound-variable names collected while a match is emitted.  `check_bvar`
/// appends to this buffer; `json_match` clears it when `json_plus` is set.
pub export var bvars: [1024]u8 = @splat(0);

/// The range text passed to `json_match`.
pub export var json_msg: [1024]u8 = @splat(0);

/// The optional type caption.  The C initialises both to the empty literal.
pub export var glob_te: [*c]u8 = @constCast("");
pub export var scrub_caption: [*c]u8 = @constCast("");

/// The inline expression pointer.  `show_line` tests it for null; the C
/// initialises it to null.
pub export var cobra_texpr: [*c]u8 = null;

/// The match and named-set heads.  `add_pattern` and the pattern units own the
/// records; this unit only walks and links them.
pub export var matches: [*c]engine.Match = null;
pub export var old_matches: [*c]engine.Match = null;
pub export var namedset: [*c]engine.Named = null;

/// Set by `cobra_prog.y`; `show_line` reads it to suppress line numbers.
pub export var unnumbered: c_int = 0;

comptime {
    // The exported symbols are the ABI.  A size change here would change the
    // C's view of the buffers.
    assert(@sizeOf([1024]u8) == 1024);
    assert(@sizeOf(c_int) == 4);
}
