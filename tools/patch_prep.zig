// SPDX-License-Identifier: Apache-2.0

//! Copy the generated `cobra_prep.zig` and hand its driver half to `zibra_driver`.
//!
//! The reference tree is the replay oracle and must stay byte-identical, so
//! every change is made in a copy under `intermediate/generated/prep/`, which
//! is a module of its own: the generated `c_builtins.zig` may belong to only
//! one module, and `cobra_lib.zig` already claims the `src/` copy. Five edits
//! are made, each verified to apply exactly once:
//!
//!   1. the body of every function the hand-written driver owns is replaced by
//!      one delegation call. The signature, its linkage (`pub export` or
//!      `pub`) and the function's name do not change, so every symbol the rest
//!      of the engine links against is exactly the same;
//!   2. thirteen file-scope variables that were `static` in the C are widened
//!      to `pub export var`, because the driver's Zig modules must read and
//!      write the same storage the translated unit uses. No other unit defines
//!      those names, so the symbol set only gains the names the C had;
//!   3. every file-scope variable the hand-written driver needs is widened to
//!      `pub export var` (the translated unit kept it private);
//!   4. the block `tools/extend.zig` appends (`relex_code`, `zibra_relex_input`)
//!      is deleted: `src/driver/ticks.zig` owns that function now;
//!   5. the definitions whose storage moved into a hand-written file become
//!      `pub extern var` declarations. Before each one, the tool reads the
//!      owner file named in `owned` and requires it to define the same name
//!      with the same type and the same initial value; a rename, a retype or a
//!      new default in either file stops the build instead of silently
//!      splitting one variable into two;
//!   6. the C prelude wrappers and the `zb_*` container are deleted: every
//!      caller was a translated body that is now a delegation, so
//!      `tools/patch_shims.zig` proves the reference set empty before removing
//!      them, and a surviving call fails the build.
//!
//! Why patch instead of exporting the same symbols from the new module: the
//! translated unit defines both exported and file-local functions, and a file
//! local symbol cannot be redefined from another Zig module without also
//! exporting it. Patching keeps the symbol table, and keeps the generated code
//! that is not yet rewritten in charge of its own part.

const std = @import("std");
const assert = std.debug.assert;
const extend = @import("extend.zig");
const patch_shims = @import("patch_shims.zig");
const patch_state = @import("patch_state.zig");

const source_path = "reference/generated/src/cobra_prep.zig";
const destination_dir = "intermediate/generated/prep";
const destination_path = destination_dir ++ "/cobra_prep.zig";
const helpers = [_][]const u8{ "c_builtins.zig", "helpers.zig" };
const source_max = 8 * 1024 * 1024;
const entry_max = 128;

/// One function whose body becomes a call into `zibra_driver`: the generated
/// name, the module-qualified function to call (`module.function`), and the
/// arguments to forward, in the generated signature's names.
const Delegation = [3][]const u8;

/// Every owned function that returns a value.
const returning = [_]Delegation{
    .{ "process", "process.process", "arg_cid" },
    .{ "get_preproc", "cpp.get_preproc", "arg_cid" },
    .{ "strip_directives", "cpp.strip_directives", "arg_f, arg_cid" },
    .{ "usage", "usage.usage", "arg_s" },
    .{ "get_work", "files.get_work", "arg_cid" },
    .{ "one_core", "files.one_core", "arg_arg" },
    .{ "renumber", "files.renumber", "arg_arg" },
    .{ "prep_args", "files.prep_args", "arg_f, arg_ac" },
    .{ "check_negations", "patterns.check_negations", "arg_p" },
    .{ "unquoted", "patterns.unquoted", "arg_p" },
    .{ "pattern", "patterns.pattern", "arg_p" },
    .{ "istagname", "html.istagname", "arg_s" },
    .{ "is_nesting", "html.is_nesting", "arg_s" },
    .{ "is_selfclosing", "html.is_selfclosing", "arg_s" },
    .{ "find_close_tag", "html.find_close_tag", "arg_q, arg_tn" },
    .{ "find_next", "html.find_next", "arg_q, arg_s" },
    .{ "find_end", "html.find_end", "arg_q" },
    .{ "spaces_only", "python.spaces_only", "arg_s" },
    .{ "istag_field", "html.istag_field", "arg_p" },
    .{ "pop_tstack", "html.pop_tstack", "arg_ptr" },
    .{ "is_comments_or_source", "comments.is_comments_or_source", "" },
    .{ "matches_suppress", "comments.matches_suppress", "arg_r, arg_s" },
    .{ "add_file", "addfile.add_file", "arg_f, arg_cid, arg_slno" },
    .{ "add_stream", "addfile.add_stream", "arg_pt" },
    .{ "s_hash", "typedefs.s_hash", "arg_p" },
    .{ "is_typename", "typedefs.is_typename", "arg_c, arg_cid" },
    .{ "set_base", "config.set_base", "" },
    .{ "zibra_engine_entry", "entry_mod.entry", "arg_argc, arg_argv" },
};

/// Every owned function that returns nothing.
const plain = [_]Delegation{
    .{ "add_preproc", "cpp.add_preproc", "arg_s" },
    .{ "nthreads", "values.nthreads", "arg_s" },
    .{ "preproc_setdefault", "cpp.preproc_setdefault", "" },
    .{ "set_preproc", "cpp.set_preproc", "arg_s, arg_cid" },
    .{ "set_par", "values.set_par", "arg_varname, arg_value" },
    .{ "ini_files", "files.ini_files", "arg_argc, arg_argv" },
    .{ "seq_scan", "files.seq_scan", "arg_argc, arg_argv" },
    .{ "clear_file_list", "files.clear_file_list", "" },
    .{ "ini_pre", "process.ini_pre", "arg_cid" },
    .{ "set_textmode", "process.set_textmode", "" },
    .{ "set_tmpname", "process.set_tmpname", "arg_s, arg_t, n" },
    .{ "Nthreads_set", "values.set_thread_count", "arg_n" },
    .{ "push_tstack", "html.push_tstack", "arg_ptr" },
    .{ "clear_stack", "html.clear_stack", "" },
    .{ "warn_stack", "html.warn_stack", "arg_fnm" },
    .{ "set_jmp", "html.set_jmp", "arg_p" },
    .{ "end_of_block", "python.end_of_block", "arg_ptr" },
    .{ "handle_python", "python.handle_python", "" },
    .{ "handle_html", "html.handle_html", "" },
    .{ "strip_comments_and_renumber", "comments.strip_comments_and_renumber", "arg_reset_ranges" },
    .{ "comments_or_source", "comments.comments_or_source", "arg_to_comments" },
    .{ "set_ranges", "addfile.set_ranges", "arg_a, arg_b, arg_who" },
    .{ "typedefs", "typedefs.typedefs", "arg_cid" },
    .{ "record_typename", "typedefs.record_typename", "arg_c, arg_cid" },
    .{ "scope_up", "typedefs.scope_up", "arg_level, arg_cid" },
    .{ "list_checkers", "config.list_checkers", "" },
    .{ "do_configure", "config.do_configure", "arg_s" },
    .{ "do_typedefs", "typedefs.do_typedefs", "arg_cid" },
    .{ "prune_if_zero", "prune.prune_if_zero", "" },
    .{ "ini_par", "files.ini_par", "" },
    .{ "par_scan", "files.par_scan", "" },
};

/// The driver's own state that the translated unit kept `static`, plus the
/// tables only the HTML, Python and comment passes read.
const widened = [_][]const u8{
    "pass_arg",
    "CPP",
    "lang",
    "file_list",
    "Preproc",
    "handle_typedefs",
    "recursive",
    "seedfile",
    "textmode",
    "tmpf",
    "with_qual",
    "with_type",
    "N_max",
    "Tname",
    "Selfclosing",
    "NestingTags",
    "cmnt_head",
    "cmnt_tail",
    "s_prim",
    "s_plst",
};

/// The shared state-move step, and its record type.
const Owned = patch_state.Owned;

/// The driver's option state, defined by `src/driver/state.zig`.
const owned = [_]Owned{
    .{ .name = "ada", .owner = "src/driver/state.zig" },
    .{ .name = "across_file_match", .owner = "src/driver/state.zig" },
    .{ .name = "all_headers", .owner = "src/driver/state.zig" },
    .{ .name = "case_insensitive", .owner = "src/driver/state.zig" },
    .{ .name = "cplusplus", .owner = "src/driver/state.zig" },
    .{ .name = "Ctok", .owner = "src/driver/state.zig" },
    .{ .name = "echo", .owner = "src/driver/state.zig" },
    .{ .name = "eol", .owner = "src/driver/state.zig" },
    .{ .name = "eof", .owner = "src/driver/state.zig" },
    .{ .name = "gui", .owner = "src/driver/state.zig" },
    .{ .name = "has_suppress_tags", .owner = "src/driver/state.zig" },
    .{ .name = "html", .owner = "src/driver/state.zig" },
    .{ .name = "java", .owner = "src/driver/state.zig" },
    .{ .name = "Ncore", .owner = "src/driver/state.zig" },
    .{ .name = "Nfiles", .owner = "src/driver/state.zig" },
    .{ .name = "no_cpp", .owner = "src/driver/state.zig" },
    .{ .name = "no_cpp_sticks", .owner = "src/driver/state.zig" },
    .{ .name = "no_echo", .owner = "src/driver/state.zig" },
    .{ .name = "no_display", .owner = "src/driver/state.zig" },
    .{ .name = "no_headers", .owner = "src/driver/state.zig" },
    .{ .name = "no_match", .owner = "src/driver/state.zig" },
    .{ .name = "parse_macros", .owner = "src/driver/state.zig" },
    .{ .name = "p_debug", .owner = "src/driver/state.zig" },
    .{ .name = "preserve", .owner = "src/driver/state.zig" },
    .{ .name = "pruneifzero", .owner = "src/driver/state.zig" },
    .{ .name = "python", .owner = "src/driver/state.zig" },
    .{ .name = "read_stdin", .owner = "src/driver/state.zig" },
    .{ .name = "solo", .owner = "src/driver/state.zig" },
    .{ .name = "stream_lim", .owner = "src/driver/state.zig" },
    .{ .name = "stream_margin", .owner = "src/driver/state.zig" },
    .{ .name = "stream_margin_set", .owner = "src/driver/state.zig" },
    .{ .name = "stream_override", .owner = "src/driver/state.zig" },
    .{ .name = "runtimes", .owner = "src/driver/state.zig" },
    .{ .name = "scrub", .owner = "src/driver/state.zig" },
    .{ .name = "showprog", .owner = "src/driver/state.zig" },
    .{ .name = "lcount", .owner = "src/driver/state.zig" },
    .{ .name = "tcount", .owner = "src/driver/state.zig" },
    .{ .name = "tgrep", .owner = "src/driver/state.zig" },
    .{ .name = "verbose", .owner = "src/driver/state.zig" },
    .{ .name = "view", .owner = "src/driver/state.zig" },
    .{ .name = "MaxMemory", .owner = "src/driver/state.zig" },
    .{ .name = "cl_var", .owner = "src/driver/state.zig" },
    .{ .name = "t_id", .owner = "src/driver/state.zig" },
    .{ .name = "C_BASE", .owner = "src/driver/state.zig" },
    .{ .name = "C_TMP", .owner = "src/driver/state.zig" },
    .{ .name = "cobra_target", .owner = "src/driver/state.zig" },
    .{ .name = "cobra_commands", .owner = "src/driver/state.zig" },
    .{ .name = "cwe_args", .owner = "src/driver/state.zig" },
    .{ .name = "progname", .owner = "src/driver/state.zig" },
    .{ .name = "backend", .owner = "src/driver/state.zig" },
    .{ .name = "tokrange", .owner = "src/driver/state.zig" },
    .{ .name = "pass_arg", .owner = "src/driver/state.zig" },
    .{ .name = "CPP", .owner = "src/driver/state.zig" },
    .{ .name = "lang", .owner = "src/driver/state.zig" },
    .{ .name = "file_list", .owner = "src/driver/state.zig" },
    .{ .name = "Preproc", .owner = "src/driver/state.zig" },
    .{ .name = "handle_typedefs", .owner = "src/driver/state.zig" },
    .{ .name = "recursive", .owner = "src/driver/state.zig" },
    .{ .name = "seedfile", .owner = "src/driver/state.zig" },
    .{ .name = "textmode", .owner = "src/driver/state.zig" },
    .{ .name = "tmpf", .owner = "src/driver/state.zig" },
    .{ .name = "with_qual", .owner = "src/driver/state.zig" },
    .{ .name = "with_type", .owner = "src/driver/state.zig" },
    .{ .name = "N_max", .owner = "src/driver/state.zig" },
    // The comment streams, the HTML tag tables and the open-tag stack.
    .{ .name = "cmnt_head", .owner = "src/driver/comments.zig" },
    .{ .name = "cmnt_tail", .owner = "src/driver/comments.zig" },
    .{ .name = "s_prim", .owner = "src/driver/comments.zig" },
    .{ .name = "s_plst", .owner = "src/driver/comments.zig" },
    .{ .name = "Tname", .owner = "src/driver/tag_tables.zig" },
    .{ .name = "Selfclosing", .owner = "src/driver/tag_tables.zig" },
    .{ .name = "NestingTags", .owner = "src/driver/tag_tables.zig" },
    .{ .name = "tstack", .owner = "src/driver/html.zig" },
    .{ .name = "tstack_free", .owner = "src/driver/html.zig" },
};

/// Generated helpers that became dead when their callers were replaced: the
/// translator's split of the old `usage` body, and the `zibra` main-name helper
/// whose single use moved to `main_body`. No other unit refers to them.
const removed = [_][]const u8{
    "usage_part_1",
    "usage_part_2",
    "usage_part_3",
    "usage_part_4",
    "usage_part_5",
    // The generator's `zibra` main-name helper. Its one use was the streaming
    // check, now `main_body.main_name`; the dead copy would be a second source
    // of truth for the same extension.
    "__zibra_main_name",
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    const source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        source_path,
        allocator,
        .limited(source_max),
    );
    assert(source.len > 0);
    const patched = try patch(io, allocator, source);
    try std.Io.Dir.cwd().createDirPath(io, destination_dir);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = destination_path, .data = patched });
    for (helpers) |name| {
        const from = try std.fmt.allocPrint(allocator, "reference/generated/src/{s}", .{name});
        const to = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ destination_dir, name });
        const bytes = try std.Io.Dir.cwd().readFileAlloc(
            io,
            from,
            allocator,
            .limited(source_max),
        );
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = to, .data = bytes });
    }
}

/// Applies every edit to `source` and returns the copy.
fn patch(io: std.Io, allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    var output = source;
    assert(returning.len + plain.len <= entry_max);
    for (returning) |item| output = try replace_body(allocator, output, item, true);
    for (plain) |item| output = try replace_body(allocator, output, item, false);
    output = try widen_state(allocator, output);
    for (owned) |item| output = try patch_state.undefine(io, allocator, output, item);
    for (removed) |name| output = try remove_function(allocator, output, name);
    output = try drop_extension(allocator, output);
    output = try drop_shims(allocator, output);
    assert(std.mem.find(u8, output, "zibra_engine_entry") != null);
    assert(std.mem.find(u8, output, "zibra_engine_continue") == null);
    return output;
}

/// Deletes the libc prelude wrappers and the `zb_*` string helpers.
///
/// The option loop, the preprocessing passes and the three entry points are
/// hand-written now, so no body in this copy calls `strlen` or `zibra_libc`
/// any more. `patch_shims.drop` refuses to delete one that is still called, so
/// a translated body that returns fails the build rather than the link.
fn drop_shims(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len <= source_max);
    const shims = patch_shims.all;
    assert(shims.len <= patch_shims.shim_max);
    return patch_shims.drop(allocator, source, &shims);
}

/// Replaces one function's body with its delegation, keeping its signature.
fn replace_body(
    allocator: std.mem.Allocator,
    source: []const u8,
    item: Delegation,
    returns: bool,
) ![]const u8 {
    assert(item[0].len > 0);
    assert(item[1].len > 0);
    assert(source.len <= source_max);
    const marker = try std.fmt.allocPrint(allocator, "fn {s}(", .{item[0]});
    defer allocator.free(marker);
    if (std.mem.count(u8, source, marker) != 1) return error.DelegationSiteChanged;
    const start = std.mem.find(u8, source, marker).?;
    const open = body_open(source, start) orelse return error.DelegationBodyMissing;
    const close = body_close(source, open) orelse return error.DelegationBodyMalformed;
    const call = if (returns) "return " else "";
    const body = try std.fmt.allocPrint(
        allocator,
        "\n    {s}@import(\"zibra_driver\").{s}({s});\n",
        .{ call, item[1], item[2] },
    );
    defer allocator.free(body);
    const output = try std.mem.concat(allocator, u8, &.{
        source[0 .. open + 1],
        body,
        source[close..],
    });
    assert(output.len > 0);
    assert(std.mem.count(u8, output, marker) == 1);
    return output;
}

/// Deletes one whole function definition (marker through closing brace).
fn remove_function(
    allocator: std.mem.Allocator,
    source: []const u8,
    name: []const u8,
) ![]const u8 {
    assert(name.len > 0);
    assert(source.len <= source_max);
    const marker = try std.fmt.allocPrint(allocator, "fn {s}(", .{name});
    defer allocator.free(marker);
    if (std.mem.count(u8, source, marker) != 1) return error.RemoveSiteChanged;
    const start = std.mem.find(u8, source, marker).?;
    const open = body_open(source, start) orelse return error.RemoveBodyMissing;
    const close = body_close(source, open) orelse return error.RemoveBodyMalformed;
    var end = close + 1;
    if (end < source.len and source[end] == '\n') end += 1;
    const output = try std.mem.concat(allocator, u8, &.{ source[0..start], source[end..] });
    assert(output.len < source.len);
    assert(std.mem.find(u8, output, marker) == null);
    return output;
}

/// Index of the `{` that opens the body after a function marker.
fn body_open(source: []const u8, marker_start: usize) ?usize {
    assert(marker_start < source.len);
    var index = marker_start;
    var parentheses: usize = 0;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '(' => parentheses += 1,
            ')' => parentheses -= 1,
            '{' => if (parentheses == 0) return index,
            ';' => return null,
            else => {},
        }
    }
    return null;
}

/// Index of the `}` that closes the body opened at `open`.
///
/// The translated bodies contain `}` inside string literals (the token `"}"`
/// in `typedefs`, for one), so braces inside strings, character literals,
/// `//` comments and `\\` multiline strings do not count.
fn body_close(source: []const u8, open: usize) ?usize {
    assert(open < source.len);
    assert(source[open] == '{');
    var depth: usize = 0;
    var index = open;
    var line_start = false;
    while (index < source.len) : (index += 1) {
        const byte = source[index];
        if (byte == '\n') {
            line_start = true;
            continue;
        }
        if (line_start and (byte == ' ' or byte == '\t')) continue;
        if (line_start and byte == '\\' and index + 1 < source.len and
            source[index + 1] == '\\')
        {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        line_start = false;
        if (byte == '/' and index + 1 < source.len and source[index + 1] == '/') {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        if (byte == '"' or byte == '\'') {
            index = quoted_end(source, index, byte);
            continue;
        }
        switch (byte) {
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

/// The index of the quote that closes the literal opened at `start`.
fn quoted_end(source: []const u8, start: usize, quote: u8) usize {
    assert(start < source.len);
    assert(source[start] == quote);
    var index = start + 1;
    while (index < source.len) : (index += 1) {
        if (source[index] == '\\') {
            index += 1;
            continue;
        }
        if (source[index] == quote) return index;
    }
    return source.len - 1;
}

/// Widens the `static` state the driver now shares.
fn widen_state(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len <= source_max);
    var output = source;
    for (widened) |name| {
        const before = try std.fmt.allocPrint(allocator, "pub var {s}:", .{name});
        defer allocator.free(before);
        const after = try std.fmt.allocPrint(allocator, "pub export var {s}:", .{name});
        defer allocator.free(after);
        if (std.mem.count(u8, output, before) != 1) return error.WidenedStateChanged;
        output = try std.mem.replaceOwned(u8, allocator, output, before, after);
    }
    assert(std.mem.find(u8, output, "pub var Preproc:") == null);
    return output;
}

/// Deletes the extension block `tools/extend.zig` appends to this unit.
///
/// The block holds `zibra_relex_input`'s body, which `src/driver/ticks.zig`
/// now owns. The copy must end with exactly that block, so a change in the
/// generator's last stage fails here instead of leaving extension code behind.
fn drop_extension(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len <= source_max);
    assert(extend.relex_code.len > 0);
    if (!std.mem.endsWith(u8, source, extend.relex_code)) return error.ExtensionChanged;
    const output = try allocator.dupe(u8, source[0 .. source.len - extend.relex_code.len]);
    assert(output.len < source.len);
    assert(!std.mem.endsWith(u8, output, extend.relex_code));
    return output;
}
