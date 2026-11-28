// SPDX-License-Identifier: Apache-2.0

//! Move the command layer out of the generated `cobra_lib.zig` copy.
//!
//! The reference tree is the replay oracle and must stay byte-identical, so
//! this tool edits the copy `tools/patch_workers.zig` already writes under
//! `intermediate/generated/src/`. It applies four mechanical edits, each
//! count-checked:
//!
//! | edit | why |
//! |---|---|
//! | replace `one_line`, `trimline`, `skipwhite`, `nextarg`, `help` with `extern` declarations | the generated copy still calls them, and `src/library/` defines them |
//! | delete `one_command`, `add_history`, `rev_print`, `history`, `show_scripts`, `display`, `prep`, `ps_help`, `help_summary*` | only the library or its answer table refers to them |
//! | give the generated handlers external linkage | the library's answer table stores their addresses |
//! | turn the moved state into `extern` and drop `table` | the library owns the definitions |
//!
//! Every replacement keeps the C symbol name, so no caller changes. The tool
//! refuses to run twice on one file: the marker it appends is checked first.

const std = @import("std");
const assert = std.debug.assert;

const path = "intermediate/generated/src/cobra_lib.zig";
const marker = "// patched by tools/patch_library.zig";
const source_max = 8 * 1024 * 1024;

/// Definitions the generated copy still calls: turned into declarations.
const declared = [_][]const u8{
    "one_line", "trimline", "skipwhite", "nextarg", "help", "ps_help", "rev_print",
};

/// Definitions nothing outside the library refers to: removed.
const removed = [_][]const u8{
    "one_command",         "add_history",         "history",             "show_scripts",
    "display",             "prep",                "help_summary",        "help_summary_part_1",
    "help_summary_part_2", "help_summary_part_3", "help_summary_part_4", "help_summary_part_5",
    "help_summary_part_6", "help_summary_part_7",
};

/// Generated functions the library calls or takes the address of.
const addressed = [_][]const u8{
    "mark",     "next",   "back",     "stretch",   "inspect",  "jump",
    "contains", "extend", "clear",    "eval",      "readf",    "undo",
    "findtype", "fcts",   "pre_scan", "do_script", "try_read",
};

/// File-scope state whose definition moved to `src/library/state.zig`.
const moved = [_][]const u8{
    "cnt",         "did_prep", "inscript", "prog_fd", "dflt",
    "specialcase", "prefix",   "suffix",   "source",  "raw",
    "scripts",     "h_last",
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    const source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        path,
        allocator,
        .limited(source_max),
    );
    assert(source.len > 0);
    if (std.mem.find(u8, source, marker) != null) return;
    const patched = try patch(allocator, source);
    assert(std.mem.find(u8, patched, marker) != null);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = patched });
}

/// Applies every edit and appends the marker.
fn patch(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    var output: []const u8 = source;
    for (declared) |name| output = try declare(allocator, output, name);
    for (removed) |name| output = try remove(allocator, output, name);
    for (addressed) |name| output = try expose(allocator, output, name);
    for (moved) |name| output = try undefine(allocator, output, name);
    output = try drop_table(allocator, output);
    output = try std.mem.concat(allocator, u8, &.{ output, "\n", marker, "\n" });
    assert(std.mem.find(u8, output, "pub var table") == null);
    return output;
}

/// Replaces the definition `name` with an `extern` declaration of it.
fn declare(allocator: std.mem.Allocator, source: []const u8, name: []const u8) ![]const u8 {
    assert(source.len > 0);
    const span = find_function(source, name) orelse return error.FunctionMissing;
    const prefix = if (std.mem.startsWith(u8, source[span.start..], "pub export fn "))
        "pub export fn "
    else
        "pub fn ";
    assert(span.start + prefix.len <= span.open);
    const signature = std.mem.trimEnd(u8, source[span.start + prefix.len .. span.open], " \n");
    const replacement = try std.mem.concat(allocator, u8, &.{
        "pub extern fn ", signature, ";\n",
    });
    return splice(allocator, source, span.start, span.end, replacement);
}

/// Deletes the definition `name` and the whitespace that followed it.
fn remove(allocator: std.mem.Allocator, source: []const u8, name: []const u8) ![]const u8 {
    assert(source.len > 0);
    const span = find_function(source, name) orelse return error.FunctionMissing;
    var end = span.end;
    while (end < source.len and source[end] == '\n') end += 1;
    assert(end >= span.end);
    return splice(allocator, source, span.start, end, "");
}

/// Gives the generated handler `name` external linkage.
fn expose(allocator: std.mem.Allocator, source: []const u8, name: []const u8) ![]const u8 {
    assert(source.len > 0);
    const needle = try std.fmt.allocPrint(allocator, "pub fn {s}(", .{name});
    const found = std.mem.find(u8, source, needle) orelse
        return error.HandlerMissing;
    const replacement = try std.fmt.allocPrint(allocator, "pub export fn {s}(", .{name});
    return splice(allocator, source, found, found + needle.len, replacement);
}

/// Turns `pub var name: T = init;` into `pub extern var name: T;`.
fn undefine(allocator: std.mem.Allocator, source: []const u8, name: []const u8) ![]const u8 {
    assert(source.len > 0);
    const needle = try std.fmt.allocPrint(allocator, "pub var {s}:", .{name});
    const found = std.mem.find(u8, source, needle) orelse return error.StateMissing;
    const colon = found + "pub var ".len + name.len;
    const equals = std.mem.findPos(u8, source, found, " = ") orelse
        return error.StateInitializerMissing;
    const end = (std.mem.findScalarPos(u8, source, equals, ';') orelse
        return error.StateMissing) + 1;
    const kind = std.mem.trim(u8, source[colon + 1 .. equals], " ");
    assert(kind.len > 0);
    const replacement = try std.mem.concat(allocator, u8, &.{
        "pub extern var ", name, ": ", kind, ";",
    });
    return splice(allocator, source, found, end, replacement);
}

/// Deletes the generated answer table; the library owns the only one.
fn drop_table(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    const found = std.mem.find(u8, source, "pub var table:") orelse return error.TableMissing;
    const open = std.mem.findScalarPos(u8, source, found, '{') orelse return error.TableMissing;
    const close = closing_brace(source, open) orelse return error.TableMalformed;
    const end = (std.mem.findScalarPos(u8, source, close, ';') orelse
        return error.TableMalformed) + 1;
    var after = end;
    while (after < source.len and source[after] == '\n') after += 1;
    assert(after >= end);
    return splice(allocator, source, found, after, "");
}

/// Where one top-level definition starts, its body's `{` and its final `}`.
const Span = struct {
    start: usize,
    open: usize,
    end: usize,
};

/// Finds `pub fn name(`, `pub export fn name(` or `fn name(` at column zero.
fn find_function(source: []const u8, name: []const u8) ?Span {
    assert(source.len > 0);
    assert(name.len > 0);
    for ([_][]const u8{ "pub export fn ", "pub fn ", "fn " }) |prefix| {
        var from: usize = 0;
        while (std.mem.findPos(u8, source, from, prefix)) |found| {
            from = found + 1;
            if (found != 0 and source[found - 1] != '\n') continue;
            const tail = source[found + prefix.len ..];
            if (!std.mem.startsWith(u8, tail, name)) continue;
            if (tail.len <= name.len or tail[name.len] != '(') continue;
            const open = std.mem.findScalarPos(u8, source, found, '{') orelse return null;
            const close = closing_brace(source, open) orelse return null;
            return .{ .start = found, .open = open, .end = close + 1 };
        }
    }
    return null;
}

/// The index of the `}` that closes the block opening at `open`, skipping
/// string literals, character literals and line comments.
fn closing_brace(source: []const u8, open: usize) ?usize {
    assert(open < source.len);
    assert(source[open] == '{');
    var depth: usize = 0;
    var index = open;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '"' => index = skip_quoted(source, index, '"') orelse return null,
            '\'' => index = skip_quoted(source, index, '\'') orelse return null,
            '/' => {
                if (index + 1 < source.len and source[index + 1] == '/') {
                    index = std.mem.findScalarPos(u8, source, index, '\n') orelse
                        return null;
                }
            },
            '{' => depth += 1,
            '}' => {
                depth -= 1;
                if (depth == 0) return index;
            },
            else => {},
        }
    }
    return null;
}

/// The index of the closing quote of the literal starting at `open`.
fn skip_quoted(source: []const u8, open: usize, quote: u8) ?usize {
    assert(open < source.len);
    assert(source[open] == quote);
    var index = open + 1;
    while (index < source.len) : (index += 1) {
        if (source[index] == '\\') {
            index += 1;
            continue;
        }
        if (source[index] == quote) return index;
    }
    return null;
}

/// Replaces `source[start..end]` with `replacement`.
fn splice(
    allocator: std.mem.Allocator,
    source: []const u8,
    start: usize,
    end: usize,
    replacement: []const u8,
) ![]const u8 {
    assert(start <= end);
    assert(end <= source.len);
    return std.mem.concat(allocator, u8, &.{ source[0..start], replacement, source[end..] });
}
