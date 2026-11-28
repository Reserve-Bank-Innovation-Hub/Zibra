// SPDX-License-Identifier: Apache-2.0

//! The `?` / `help` command.
//!
//! `help` first answers the three sub-helps (`ps`, `dp`, `pe`), then prints
//! the answer-table rows whose explanation fits on one line, and finally the
//! fixed summary. When it is given a filter string and at least one row
//! matched, the summary is suppressed, exactly as the C does.
//!
//! The row text comes from `table.zig`, the only answer table in the engine, so
//! the dispatch and the help listing cannot disagree. The summary text lives in
//! `help_text.zig`; `ps_help` is in `help_ps.zig`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const table = @import("table.zig");
const help_text = @import("help_text.zig");

/// `help`: the `?` command, optionally filtered by a substring.
pub export fn help(filter: [*c]u8, unused: [*c]u8) callconv(.c) void {
    assert(filter != null);
    assert(unused != null);
    if (abi.strcmp(filter, "ps") == 0) {
        @import("help_ps.zig").ps_help();
        return;
    }
    if (abi.strcmp(filter, "dp") == 0) {
        abi.dp_help();
        return;
    }
    if (abi.strcmp(filter, "pe") == 0) {
        abi.pe_help();
        return;
    }
    _ = abi.printf("Command Summary\n");
    _ = abi.printf("q is a qualifier (see below), s, t, and f are strings\n");
    _ = abi.printf("p and p2 are strings or expressions matching the text of a token\n");
    _ = abi.printf("short-hand / full-text / arguments / explanation\n");
    const listed = list_commands(filter);
    if (filter[0] != 0 and listed != 0) return;
    help_text.emit_all();
    assert(listed >= 0);
}

/// Prints the rows that fit on one line and match `filter`; returns how many.
fn list_commands(filter: [*c]const u8) c_int {
    assert(filter != null);
    var listed: c_int = 0;
    var index: usize = 0;
    while (index < table.commands.len and table.commands[index].cmd != null) : (index += 1) {
        assert(index < table.commands.len);
        const entry = table.commands[index];
        if (entry.n > 1) continue;
        if (filter[0] != 0 and abi.strstr(entry.cmd, filter) == null) continue;
        _ = abi.printf(
            " %c  %8s  %s\n",
            @as(c_int, entry.cmd[0]),
            entry.cmd,
            entry.explanation,
        );
        listed += 1;
    }
    return listed;
}
