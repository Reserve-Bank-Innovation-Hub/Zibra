// SPDX-License-Identifier: Apache-2.0

//! The command layer's mutable state.
//!
//! `cobra_lib.c` keeps these flags, buffers and links in file scope. They are
//! shared by functions that are still generated (`pre_scan`, `do_script`,
//! `list`, `set_default`, `prep_print`, `cobra_main`) and functions that moved
//! here, so the library owns the definitions and the generated copy declares
//! them `extern` after the patch. Each C name is the exported symbol, so the
//! two halves read and write the same storage and no state is duplicated.
//!
//! Initial values are the C's file-scope initialisers. `specialcase` is the
//! `MAXYYTEXT` buffer `one_command` splices a pattern and its expression into.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Number of matches printed after a command; also the history line counter.
pub export var cnt: c_int = 0;

/// Set by `one_command` when a `(expr)` operand was preprocessed: 1 when
/// `prep_eval` succeeded, -1 when it did not.
pub export var did_prep: c_int = 0;

/// Non-zero while a named script body is being recorded or replayed.
pub export var inscript: c_int = 0;

/// The file a `%{ ... %}` inline program is being written to, or null.
pub export var prog_fd: [*c]abi.FILE = null;

/// Pattern prefix and suffix produced by the last command's expression.
pub export var prefix: [*c]u8 = null;
pub export var suffix: [*c]u8 = null;

/// The command substituted for an empty line, set by the `default` command.
pub export var dflt: [*c]u8 = @as([*c]u8, @constCast(""));

/// The merged pattern and expression `one_command` hands to a handler.
pub export var specialcase: [abi.max_yytext]u8 = @import("std").mem.zeroes(
    [abi.max_yytext]u8,
);

/// Non-zero while `list` prints source text (`display`) rather than raw text.
pub export var source: c_int = 0;

/// Non-zero while `list` prints preprocessed text (`pre`).
pub export var raw: c_int = 0;

/// The named command scripts, in definition order.
pub export var scripts: [*c]abi.Script = null;

/// The most recent command line; the history list runs backwards from here.
pub export var h_last: [*c]abi.History = null;

comptime {
    // The C declares these six as `static`, so nothing outside the unit names
    // them today; the patch makes the copy's declarations `extern` instead.
    assert(@sizeOf(@TypeOf(cnt)) == @sizeOf(c_int));
    assert(@sizeOf(@TypeOf(prog_fd)) == @sizeOf([*c]abi.FILE));
    assert(@sizeOf(@TypeOf(dflt)) == @sizeOf([*c]u8));
    assert(@sizeOf(@TypeOf(specialcase)) == abi.max_yytext);
    assert(@sizeOf(@TypeOf(scripts)) == @sizeOf([*c]abi.Script));
    assert(@sizeOf(@TypeOf(h_last)) == @sizeOf([*c]abi.History));
}
