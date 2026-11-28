// SPDX-License-Identifier: Apache-2.0

//! The command answer table.
//!
//! `cobra_lib.c` declares `static Commands table[]`. It moved here with the
//! dispatch loop, so `one_command` and `help` read one table. The rows and
//! their order are copied from the generated initialiser of
//! `reference/generated/src/cobra_lib.zig`, which is the behaviour the
//! differential suite checks; `n` is the number of characters needed to
//! disambiguate the abbreviation.
//!
//! The handlers that have not been ported are reached through `abi`, which
//! declares each one `extern`; the patch tool gives those generated definitions
//! external linkage. A row whose `cmd` is null ends the table, exactly as in
//! the C loop condition.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const text = abi.text;

/// One row of the answer table, in the C's order.
pub const row_count: usize = 25;

/// The table the dispatch loop scans and `help` lists.
pub var commands: [row_count]abi.Commands = .{
    row("mark", abi.mark, "[q] p [p2..] mark tokens matching p " ++
        "(optionally followed by p2 etc)", 1),
    row("next", abi.next, "[p]      move marks forward one step, " ++
        "or to a token matching p", 1),
    row("back", abi.back, "[p]      move marks back one step, or " ++
        "to a token matching p", 1),
    row("view", show_scripts, "         list names of known scripts", 2),
    row("stretch", abi.stretch, "[q] p [p2] add range from current marks " ++
        "upto token matching p", 1),
    row("scripts", show_scripts, "         list names of known scripts", 2),
    row("inspect", abi.inspect, "fnm lnr  show the lexical tokens on this line", 1),
    row("jump", abi.jump, "         move marks to end of range, if specified", 1),
    row("contains", abi.contains, "[q] p [p2]  clear marked ranges not " ++
        "containing token(s)", 1),
    row("extend", abi.extend, "p [p2]   select those marked items " ++
        "followed by p [and p2]", 1),
    row("reset", abi.clear, "         clear marks and ranges", 1),
    row("with", abi.eval, "(expr)   same as m & (expr): select " ++
        "marks with expr non-zero", 1),
    row("append", abi.readf, "f.c      append f.c to data structure", 1),
    row("history", history, "         list history of commands", 1),
    row("list", abi.list, "[n]      print a numbered list of marked tokens", 1),
    row("display", display, "[n [n2]] display all or a specific " ++
        "marked item from list", 1),
    row("pre", prep, "[n [n2]] like display, but show preprocessed code", 1),
    row("symbols", abi.var_links, "        link identifiers to likely " ++
        "place of declaration", 2),
    row("undo", abi.undo, "         undo effect of last operation " ++
        "on marks and ranges", 1),
    row("ff", abi.findfunction, "s        find the source text for function s", 2),
    row("ft", abi.findtype, "s        find the source text for struct s", 2),
    row("fcg", abi.fcg, "[s] [t]  print function call graph " ++
        "[from fct s] [to fct t]", 3),
    row("fcts", abi.fcts, "         print list of all functions defined", 3),
    row("?", help, "[s]      print this list, or type help", 1),
    .{ .cmd = null, .f = null, .explanation = text("end of list"), .n = 0 },
};

/// The handlers that moved with the table.
const history = @import("history.zig").history;
const show_scripts = @import("history.zig").show_scripts;
const display = @import("commands.zig").display;
const prep = @import("commands.zig").prep;
const help = @import("help.zig").help;

/// One non-terminating row.
fn row(
    comptime cmd: [:0]const u8,
    handler: abi.CommandFn,
    comptime explanation: [:0]const u8,
    comptime needs: c_int,
) abi.Commands {
    assert(cmd.len > 0);
    assert(explanation.len > 0);
    assert(needs >= 1);
    return .{
        .cmd = text(cmd),
        .f = handler,
        .explanation = text(explanation),
        .n = needs,
    };
}

test "the answer table matches the C's rows and disambiguation lengths" {
    try std.testing.expectEqual(@as(usize, 24), row_count - 1);
    try std.testing.expect(commands[0].cmd != null);
    try std.testing.expectEqual(@as(c_int, 1), commands[0].n);
    try std.testing.expect(commands[row_count - 1].cmd == null);
    try std.testing.expect(commands[row_count - 1].f == null);
    try std.testing.expectEqual(@as(c_int, 0), commands[row_count - 1].n);
    for (commands[0 .. row_count - 1]) |entry| {
        try std.testing.expect(entry.cmd != null);
        try std.testing.expect(entry.f != null);
        try std.testing.expect(entry.explanation != null);
    }
}
