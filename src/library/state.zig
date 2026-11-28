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

/// Which `rex` slots hold a compiled expression, and the expressions.
pub export var re_set: [abi.max_re]c_int = @import("std").mem.zeroes([abi.max_re]c_int);
pub export var rex: [abi.max_re]abi.regex_t = @import("std").mem.zeroes([abi.max_re]abi.regex_t);

/// Set by `Ctrl-C` handling to end a long search; `list` and `reproduce` read
/// it, `ihandler` and `cobra_main` write it.
pub export var p_stop: c_int = 0;

/// The `map` command's retyping buckets.
pub export var remap: [abi.max_map_buckets][*c]abi.Map = @import("std").mem.zeroes(
    [abi.max_map_buckets][*c]abi.Map,
);

/// The saved terminal settings and the temporary graph-file names.
pub export var n_tio: abi.termios = @import("std").mem.zeroes(abi.termios);
pub export var CobraDot: [64]u8 = @import("std").mem.zeroes([64]u8);
pub export var FsmDot: [64]u8 = @import("std").mem.zeroes([64]u8);

/// Non-zero when the `display` command may not open a popup window.
pub export var nowindow: c_int = 1;

/// Set by `reset all`: `clear_range` then also drops the bound links.
pub export var clearbounds: c_int = 0;

/// The pattern word a `ft` or `mark` search compares against.
pub export var global_s: [*c]u8 = null;

/// The tail of the script list, and the `main` scope name `read_scripts`
/// searches the rules directory under.
pub export var s_tail: [*c]abi.Script = null;
pub export var C_MAIN: [*c]const u8 = "main";

/// The generated program-file name buffer `done` unlinks.
pub export var CobraProg: [32]u8 = @import("std").mem.zeroes([32]u8);

/// The named-script call stack and the argument slots `push_stack` saves.
pub export var NrArgs: c_int = 0;
pub export var ScriptArg: [abi.max_script_args][*c]u8 = @import("std").mem.zeroes(
    [abi.max_script_args][*c]u8,
);
pub export var stack: [*c]abi.Stack = null;
pub export var free_stack: [*c]abi.Stack = null;

// --- view and display state -----------------------------------------------

/// The command line `one_command` is running. `dispatch` saves and restores it
/// around a `!` escape and advances it over a `;` chain; `history` records it.
pub export var b_cmd: [*c]u8 = null;

/// The command text the old `cobra_eval.y` and `cobra_prog.y` readers share
/// with `b_cmd`; `main_loop` points it at the `MAXYYTEXT` buffer.
pub export var yytext: [*c]u8 = null;

/// The graph file names a `-showprog` run writes for the first inline program
/// and for its finite-state machine.
pub export var ShowDot: [128]u8 = @import("std").mem.zeroes([128]u8);
pub export var ShowFsm: [128]u8 = @import("std").mem.zeroes([128]u8);

/// Which pattern set the next command works on, and the operator that
/// combines it with the next one: `|` union, `&` intersection, `^`
/// subtraction.
pub export var global_n: c_int = 0;
pub export var global_t: [*c]u8 = null;

/// The search qualifiers, one flag each: `no` inverts, `ir` stays inside the
/// enclosing range, `and` requires both operands, `top` and `up` select the
/// outermost or the enclosing match. The `qual` table stores their addresses.
pub export var inside_range: c_int = 0;
pub export var inverse: c_int = 0;
pub export var and_mode: c_int = 0;
pub export var top_only: c_int = 0;
pub export var top_up: c_int = 0;

/// The GUI `mode tok|src|pre` setting: 1 tokens, 2 source, 3 preprocessed.
/// Only `cobra_te.c`'s display reads it; this build never starts the GUI.
pub export var display_mode: c_int = 0;

/// Non-zero while the `=` command prints its result view.
pub export var view_mode: c_int = 0;

/// The `fcts` display mode: 1 leaves the caller information out.
pub export var no_caller_info: c_int = 0;

comptime {
    // The C declares these six as `static`, so nothing outside the unit names
    // them today; the patch makes the copy's declarations `extern` instead.
    assert(@sizeOf(@TypeOf(cnt)) == @sizeOf(c_int));
    assert(@sizeOf(@TypeOf(prog_fd)) == @sizeOf([*c]abi.FILE));
    assert(@sizeOf(@TypeOf(dflt)) == @sizeOf([*c]u8));
    assert(@sizeOf(@TypeOf(specialcase)) == abi.max_yytext);
    assert(@sizeOf(@TypeOf(scripts)) == @sizeOf([*c]abi.Script));
    assert(@sizeOf(@TypeOf(h_last)) == @sizeOf([*c]abi.History));
    assert(@sizeOf(@TypeOf(ShowDot)) == 128);
    assert(@sizeOf(@TypeOf(ShowFsm)) == 128);
}
