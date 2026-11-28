// SPDX-License-Identifier: Apache-2.0

//! Copy the generated `cobra_prep.zig` and hand its driver half to `zibra_driver`.
//!
//! The reference tree is the replay oracle and must stay byte-identical, so
//! every change is made in a copy under `intermediate/generated/prep/`, which
//! is a module of its own: the generated `c_builtins.zig` may belong to only
//! one module, and `cobra_lib.zig` already claims the `src/` copy. Three edits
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
//!   3. the translated `main` (`zibra_engine_entry`) is renamed
//!      `zibra_engine_continue` and takes the state to enter. A new
//!      `zibra_engine_entry` with the original signature hands the option loop
//!      to `zibra_driver.entry` and passes the remaining `argc`/`argv` and the
//!      state number (`148` after the loop, `139` for the C's `cwe_mode`
//!      label) back to it.
//!
//! Why patch instead of exporting the same symbols from the new module: the
//! translated unit defines both exported and file-local functions, and a file
//! local symbol cannot be redefined from another Zig module without also
//! exporting it. Patching keeps the symbol table, and keeps the generated code
//! that is not yet rewritten in charge of its own part.

const std = @import("std");
const assert = std.debug.assert;

const source_path = "reference/generated/src/cobra_prep.zig";
const destination_dir = "intermediate/generated/prep";
const destination_path = destination_dir ++ "/cobra_prep.zig";
const helpers = [_][]const u8{ "c_builtins.zig", "helpers.zig" };
const source_max = 8 * 1024 * 1024;
const entry_max = 64;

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
};

/// The driver's own state that the translated unit kept `static`.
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
};

/// The translated main's signature, as `tools/entry_name.zig` left it.
const main_signature =
    "pub export fn zibra_engine_entry(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {";
const main_continue_signature =
    "pub fn zibra_engine_continue(arg_argc: c_int, arg_argv: [*c][*c]u8, entry_state: c_int) " ++
    "callconv(.c) c_int {";
/// The two machine locals that mirror the function parameters. The machine
/// copies them in its first blocks; entering after those blocks (from the
/// hand-written option loop) needs them already set, so the declarations are
/// initialised from the parameters and the copy blocks re-assign the same value.
const main_argc_local = "var __zibra_v16214_argc: @TypeOf(arg_argc) = undefined;";
const main_argc_parameter = "var __zibra_v16214_argc: @TypeOf(arg_argc) = arg_argc;";
const main_argv_local = "var __zibra_v16220_argv: @TypeOf(arg_argv) = undefined;";
const main_argv_parameter = "var __zibra_v16220_argv: @TypeOf(arg_argv) = arg_argv;";
/// The state machine's initial state: the C's first statement, the prologue.
const main_initial_state = "var __zibra_pc: usize = 383;";
const main_state_parameter = "var __zibra_pc: usize = @intCast(entry_state);";

/// The seam `main.zig` imports: same name and signature as `tools/entry_name.zig`
/// created, now entering the hand-written option loop.
const main_wrapper =
    \\
    \\/// The driver seam. The C's prologue and option loop are hand-written
    \\/// (`zibra_driver.entry`); the rest of the translated main continues at the
    \\/// state the loop chose.
    \\pub export fn zibra_engine_entry(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {
    \\    return @import("zibra_driver").entry(arg_argc, arg_argv, .{
    \\        .set_base = &set_base,
    \\        .list_checkers = &list_checkers,
    \\        .do_configure = &do_configure,
    \\        .continue_main = &zibra_engine_continue,
    \\    });
    \\}
    \\
;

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
    const patched = try patch(allocator, source);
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
fn patch(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    var output = source;
    assert(returning.len + plain.len <= entry_max);
    for (returning) |item| output = try replace_body(allocator, output, item, true);
    for (plain) |item| output = try replace_body(allocator, output, item, false);
    output = try widen_state(allocator, output);
    output = try rename_entry(allocator, output);
    output = try std.mem.concat(allocator, u8, &.{ output, main_wrapper });
    assert(std.mem.find(u8, output, main_signature) != null);
    assert(std.mem.find(u8, output, "zibra_engine_continue") != null);
    return output;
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
fn body_close(source: []const u8, open: usize) ?usize {
    assert(open < source.len);
    assert(source[open] == '{');
    var depth: usize = 0;
    var index = open;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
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

/// Renames the translated main, adds its entry state, and exports `typedefs`.
fn rename_entry(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len <= source_max);
    if (std.mem.count(u8, source, main_signature) != 1) return error.MainSignatureChanged;
    var output = try std.mem.replaceOwned(
        u8,
        allocator,
        source,
        main_signature,
        main_continue_signature,
    );
    if (std.mem.count(u8, output, main_argc_local) != 1) return error.MainArgumentChanged;
    output = try std.mem.replaceOwned(u8, allocator, output, main_argc_local, main_argc_parameter);
    if (std.mem.count(u8, output, main_argv_local) != 1) return error.MainArgumentChanged;
    output = try std.mem.replaceOwned(u8, allocator, output, main_argv_local, main_argv_parameter);
    if (std.mem.count(u8, output, main_initial_state) != 1) return error.MainStateChanged;
    output = try std.mem.replaceOwned(
        u8,
        allocator,
        output,
        main_initial_state,
        main_state_parameter,
    );
    // The hand-written worker loop calls the typedef pass; exporting the one
    // function keeps it reachable without a function pointer in `void* arg`.
    const typedefs_before = "pub fn typedefs(arg_cid: c_int) callconv(.c) void {";
    const typedefs_after = "pub export fn typedefs(arg_cid: c_int) callconv(.c) void {";
    if (std.mem.count(u8, output, typedefs_before) != 1) return error.TypedefsSignatureChanged;
    output = try std.mem.replaceOwned(u8, allocator, output, typedefs_before, typedefs_after);
    assert(std.mem.find(u8, output, typedefs_after) != null);
    return output;
}
