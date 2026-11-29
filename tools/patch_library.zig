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
//! | check the view/display `extern`s against `state.zig` | the library owns them |
//! | delete the libc prelude and the `zb_*` container | nothing in the copy calls them |
//!
//! Every replacement keeps the C symbol name, so no caller changes. The tool
//! refuses to run twice on one file: the marker it appends is checked first.

const std = @import("std");
const assert = std.debug.assert;
const patch_shims = @import("patch_shims.zig");
const patch_state = @import("patch_state.zig");

const path = "intermediate/generated/src/cobra_lib.zig";
const marker = "// patched by tools/patch_library.zig";
const source_max = 8 * 1024 * 1024;

/// Definitions the generated copy still calls: turned into declarations.
const declared = [_][]const u8{
    "one_line",        "trimline",         "skipwhite",        "nextarg",
    "help",            "ps_help",          "rev_print",        "save",
    "restore",         "clear",            "mark",             "nr_marks",
    "regstop",         "undo",             "with_eval",        "backup",
    "run_bup_threads", "set_regex",        "regex_match",      "reproduce",
    "push_stack",      "pop_stack",        "prog_range",       "save_range",
    "restore_range",   "clear_range",      "nr_marks_range",   "try_read",
    "read_scripts",    "addscriptfile",    "set_default",      "prog",
    "do_script",       "one_script",       "list",             "xchange",
    "ctokens",         "set_ncore",        "patterns_caption", "prep_print",
    "browse",          "ihandler",         "done",             "cleanup",
    "check_run",       "set_cnt",          "show_error",       "re_enable",
    "noreturn",        "check_qualifiers", "popup_window",     "load_map",
    "cobra_main",      "pre_scan",
};

/// Definitions nothing outside the library refers to: removed.
const removed = [_][]const u8{
    "one_command",         "add_history",           "history",             "show_scripts",
    "display",             "prep",                  "help_summary",        "help_summary_part_1",
    "help_summary_part_2", "help_summary_part_3",   "help_summary_part_4", "help_summary_part_5",
    "help_summary_part_6", "help_summary_part_7",   "regstart",            "regmark",
    "apply",               "r_apply",               "same_level",          "one_up",
    "t_chain",             "backup_range",          "findtype_range",      "undo_range",
    "contains_range",      "extend_range",          "stretch_range",       "mark_range",
    "inspect_range",       "jump_range",            "next_range",          "back_range",
    "eval_range",          "preamble",              "contains",            "extend",
    "stretch",             "inspect",               "jump",                "next",
    "back",                "eval",                  "findtype",            "fcts",
    "parse_args",          "check_list",            "cnt_delta",           "replace_args",
    "readf",               "starts_with_qualifier", "check_for_setname",   "map_range",
};

/// Generated functions the library calls or takes the address of.
const addressed = [_][]const u8{};

/// File-scope state whose definition moved to `src/library/state.zig`.
const moved = [_][]const u8{
    "cnt",         "did_prep", "inscript", "prog_fd",     "dflt",
    "specialcase", "prefix",   "suffix",   "source",      "raw",
    "scripts",     "h_last",   "global_s", "clearbounds", "p_stop",
    "re_set",      "rex",      "NrArgs",   "ScriptArg",   "stack",
    "free_stack",  "s_tail",   "C_MAIN",   "CobraProg",   "nowindow",
    "CobraDot",    "FsmDot",   "n_tio",
};

/// The view and display state, defined by `src/library/state.zig`. Each entry
/// is checked against that file before the copy's definition becomes `extern`,
/// the same way `tools/patch_prep.zig` moves the driver's state.
const owned = [_]patch_state.Owned{
    .{ .name = "b_cmd", .owner = "src/library/state.zig" },
    .{ .name = "ShowDot", .owner = "src/library/state.zig" },
    .{ .name = "ShowFsm", .owner = "src/library/state.zig" },
    .{ .name = "yytext", .owner = "src/library/state.zig" },
    .{ .name = "global_t", .owner = "src/library/state.zig" },
    .{ .name = "global_n", .owner = "src/library/state.zig" },
    .{ .name = "inside_range", .owner = "src/library/state.zig" },
    .{ .name = "inverse", .owner = "src/library/state.zig" },
    .{ .name = "and_mode", .owner = "src/library/state.zig" },
    .{ .name = "display_mode", .owner = "src/library/state.zig" },
    .{ .name = "view_mode", .owner = "src/library/state.zig" },
    .{ .name = "top_only", .owner = "src/library/state.zig" },
    .{ .name = "top_up", .owner = "src/library/state.zig" },
    .{ .name = "no_caller_info", .owner = "src/library/state.zig" },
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
    const patched = try patch(io, allocator, source);
    assert(std.mem.find(u8, patched, marker) != null);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = patched });
}

/// Applies every edit and appends the marker.
fn patch(io: std.Io, allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    var output: []const u8 = source;
    for (declared) |name| output = try declare(allocator, output, name);
    for (removed) |name| output = try remove(allocator, output, name);
    for (addressed) |name| output = try expose(allocator, output, name);
    for (moved) |name| output = try undefine(allocator, output, name);
    for (owned) |item| output = try patch_state.undefine(io, allocator, output, item);
    output = try drop_table(allocator, output);
    output = try drop_shims(allocator, output);
    output = try std.mem.concat(allocator, u8, &.{ output, "\n", marker, "\n" });
    assert(std.mem.find(u8, output, "pub var table") == null);
    // `pre_scan`'s body is a declaration now, so the Zibra `ticks` hook that
    // called into the deleted extension block is gone with it.
    assert(std.mem.find(u8, output, "zibra_ticks_command") == null);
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

/// Turns `pub var name: T = init;` (or `pub export var ...`) into
/// `pub extern var name: T;` so the library owns the definition.
fn undefine(allocator: std.mem.Allocator, source: []const u8, name: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(name.len > 0);
    const plain = try std.fmt.allocPrint(allocator, "pub var {s}:", .{name});
    const exported = try std.fmt.allocPrint(allocator, "pub export var {s}:", .{name});
    var at: usize = undefined;
    var head: usize = undefined;
    if (std.mem.find(u8, source, plain)) |found| {
        at = found;
        head = "pub var ".len;
    } else if (std.mem.find(u8, source, exported)) |found| {
        at = found;
        head = "pub export var ".len;
    } else {
        return error.StateMissing;
    }
    const colon = at + head + name.len;
    assert(source[colon] == ':');
    const equals = std.mem.findPos(u8, source, at, " = ") orelse
        return error.StateInitializerMissing;
    const end = (std.mem.findScalarPos(u8, source, equals, ';') orelse
        return error.StateMissing) + 1;
    const kind = std.mem.trim(u8, source[colon + 1 .. equals], " ");
    assert(kind.len > 0);
    const replacement = try std.mem.concat(allocator, u8, &.{
        "pub extern var ", name, ": ", kind, ";",
    });
    return splice(allocator, source, at, end, replacement);
}

/// Deletes the libc prelude wrappers and the `zb_*` string helpers.
///
/// Every handler is either a declaration or a delegation to `zibra_library`,
/// so nothing in the copy calls `strlen` or `zibra_libc`. `patch_shims.drop`
/// refuses to delete a shim that a surviving body still calls.
fn drop_shims(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    const shims = patch_shims.all;
    assert(shims.len <= patch_shims.shim_max);
    return patch_shims.drop(allocator, source, &shims);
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
            if (!named_here(tail, name)) continue;
            const name_len = tail_name_len(name, tail);
            if (tail.len <= name_len or tail[name_len] != '(') continue;
            const open = std.mem.findScalarPos(u8, source, found, '{') orelse return null;
            const close = closing_brace(source, open) orelse return null;
            return .{ .start = found, .open = open, .end = close + 1 };
        }
    }
    return null;
}

/// Whether `tail` starts with `name` or its quoted spelling `@"name"`.
fn named_here(tail: []const u8, name: []const u8) bool {
    assert(name.len > 0);
    if (std.mem.startsWith(u8, tail, name)) return true;
    if (tail.len > name.len + 3 and std.mem.startsWith(u8, tail, "@\"")) {
        return std.mem.startsWith(u8, tail[2..], name) and tail[name.len + 2] == '"';
    }
    return false;
}

/// The byte length of the identifier at the start of `tail`.
fn tail_name_len(name: []const u8, tail: []const u8) usize {
    assert(name.len > 0);
    if (std.mem.startsWith(u8, tail, name)) return name.len;
    return name.len + 3;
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
