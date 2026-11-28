// SPDX-License-Identifier: Apache-2.0

//! The command history and the named-script listing.
//!
//! `add_history` records each accepted line, `history` prints the list, and
//! `show_scripts` prints the names of the defined command scripts. All three
//! read the same globals the rest of the engine uses (`h_last`, `cnt`,
//! `scripts`), which moved to `state.zig`.
//!
//! The C `rev_print` walks the list backwards with recursion to print it
//! oldest first. The rewrite makes two bounded passes: back to the oldest
//! entry, then forward through `nxt`. The output order and the `%3d` counter
//! are unchanged; no stack depth is used.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const state = @import("state.zig");

/// The C's history has no limit; this bounds the rewrite's list walk so a
/// corrupt `prv` chain cannot loop forever. Reaching it panics in safe mode.
pub const history_lines_max: usize = 1 << 20;

/// `add_history`: records `line` unless it repeats the previous command.
pub fn add_history(line: [*c]const u8) void {
    assert(line != null);
    if (state.h_last != null and abi.strcmp(state.h_last.*.s, line) == 0) return;
    const entry: [*c]abi.History = @ptrCast(@alignCast(
        abi.emalloc(@sizeOf(abi.History), 45),
    ));
    assert(entry != null);
    entry.*.s = @ptrCast(@alignCast(
        abi.emalloc(abi.strlen(line) + 1, 46),
    ));
    assert(entry.*.s != null);
    _ = abi.strcpy(entry.*.s, line);
    if (state.h_last != null) state.h_last.*.nxt = entry;
    entry.*.prv = state.h_last;
    state.h_last = entry;
    assert(state.h_last == entry);
}

/// `rev_print`: prints every history line, oldest first, numbered from 1.
pub export fn rev_print(newest: [*c]const abi.History) callconv(.c) void {
    if (newest == null) return;
    var oldest: [*c]const abi.History = newest;
    var steps: usize = 0;
    while (oldest.*.prv != null) : (steps += 1) {
        assert(steps < history_lines_max);
        oldest = oldest.*.prv;
    }
    var entry = oldest;
    while (entry != null) : (entry = entry.*.nxt) {
        state.cnt += 1;
        _ = abi.printf("%3d: %s\n", state.cnt, entry.*.s);
    }
    assert(steps < history_lines_max);
}

/// `history`: the `history` command; prints the list with a fresh counter.
pub export fn history(unused1: [*c]u8, unused2: [*c]u8) callconv(.c) void {
    assert(unused1 != null);
    assert(unused2 != null);
    state.cnt = 0;
    rev_print(state.h_last);
}

/// `show_scripts`: the `view` and `scripts` commands; one script per line,
/// with its formal parameters in parentheses.
pub export fn show_scripts(unused1: [*c]u8, unused2: [*c]u8) callconv(.c) void {
    assert(unused1 != null);
    assert(unused2 != null);
    var script = state.scripts;
    while (script != null) : (script = script.*.nxt) {
        _ = abi.printf(" %s", script.*.nm);
        print_arguments(script.*.arg);
    }
}

/// Prints `(a, b, c)` for one script, or just a newline when it takes none.
fn print_arguments(first: [*c]abi.ArgList) void {
    var count: c_int = 0;
    var argument = first;
    while (argument != null) : (argument = argument.*.nxt) {
        if (count > 0) {
            _ = abi.printf(", ");
        } else {
            _ = abi.printf("(");
        }
        count += 1;
        _ = abi.printf("%s", argument.*.nm);
    }
    if (count > 0) {
        _ = abi.printf(")\n");
    } else {
        _ = abi.printf("\n");
    }
    assert(count >= 0);
    assert(count <= abi.max_yytext);
}
