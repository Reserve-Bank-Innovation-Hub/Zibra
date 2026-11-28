// SPDX-License-Identifier: Apache-2.0

//! Copy the generated `cobra_prog.zig` and hand its parser half to `zibra_parse`.
//!
//! The reference tree is the replay oracle and must stay byte-identical, so
//! this tool writes a patched copy under `intermediate/generated/src_prog/`.
//! It has a directory of its own because Zig refuses to compile one file into
//! two modules, and `cobra_lib.zig` already owns `c_builtins.zig` from
//! `intermediate/generated/src/`. Exactly two mechanical changes are made, and
//! each one is checked by count:
//!
//! 1. The file-scope statics the parser and the evaluator share become
//!    `extern` declarations. The hand-written parser module (`zibra_parse`,
//!    `src/parse/context.zig`) is their single definition, so the tree the
//!    parser builds and the tables it fills are the ones `exec_prog`,
//!    `eval_prog`, `slice_set` and `rm_var` read.
//! 2. `xxparse` and the five parser-side globals stop being defined here; the
//!    hand-written parser exports them. `prep_prog` still calls `xxparse()`,
//!    which now resolves to the hand-written parse.
//!
//! 3. The trees/table actions the hand-written side now owns are replaced by
//!    `extern` declarations (`delegated` below). Their bodies are dropped with
//!    brace matching, so the translated half calls the hand-written
//!    implementation through the same symbol the C had; no copy of the body
//!    stays behind.
//!
//! Nothing else changes: the evaluator half of the unit is still the
//! translated code, and `test-replay` still compares the untouched generator
//! output. Re-run with `zig run tools/patch_prog.zig` or through any build
//! (`zibra` and the trace target depend on this step).

const std = @import("std");
const assert = std.debug.assert;

const source_path = "reference/generated/src/cobra_prog.zig";
const destination_dir = "intermediate/generated/src_prog";
const destination_path = destination_dir ++ "/cobra_prog.zig";
const helpers = [_][]const u8{ "c_builtins.zig", "helpers.zig" };
const source_max = 8 * 1024 * 1024;

/// File-scope statics of `cobra_prog.y` that both halves read. The parser
/// module owns the only definition of each.
const shared_vars = [_][]const u8{
    "block",     "b_free",   "cstack",  "c_free",    "v_names",  "v_free",
    "functions", "none",     "p_tree",  "break_out", "break_nm", "in_fct_def",
    "my_tree",   "sep",      "lab_lst", "has_lock",  "nest",     "p_lnr",
    "p_seq",     "n_blocks", "a_cnt",   "v_cnt",     "t_stop",   "pfd",
};

/// Exported symbols the parser module defines. `xxparse` is an exported
/// function, the rest are exported globals.
const parser_exports = [_][]const u8{
    "Cdepth", "xxchar", "xxdebug", "xxlval", "xxnerrs",
};

/// Functions the hand-written parser module owns. Each has exactly one
/// definition in the C unit; the translated copy becomes an `extern`
/// declaration so every caller — `prep_prog`, `cpush`, `cpop`, the evaluator —
/// reaches the hand-written implementation and no second copy can drift.
const delegated = [_][]const u8{
    "hash2",      "new_lex",      "find_label",  "mk_var",
    "check_var",  "rm_var",       "ini_vars",    "ini_blocks",
    "mk_varpool", "fix_while",    "opt_fsm",     "mk_fsm",
    "find_fct",   "push_context", "pop_context", "bfree",
    "dup_tree",   "clr_marks",
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    assert(@intFromPtr(allocator.ptr) != 0);
    const source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        source_path,
        allocator,
        .limited(source_max),
    );
    assert(source.len > 0);
    const patched = try patch(allocator, source);
    assert(patched.len <= source.len);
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

/// Returns the generated unit with the shared statics declared `extern` and
/// the parser-side definitions removed.
fn patch(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    var output = try externate(allocator, source);
    output = try drop_xxparse(allocator, output);
    for (delegated) |name| output = try delegate(allocator, output, name);
    if (std.mem.find(u8, output, "pub export var Cdepth") != null) return error.ParserExportKept;
    if (std.mem.find(u8, output, "pub export var xxchar") != null) return error.ParserExportKept;
    if (std.mem.find(u8, output, "pub export fn xxparse") != null) return error.XxparseKept;
    return output;
}

/// Rewrites `pub var NAME: TYPE = INIT;` to `pub extern var NAME: TYPE;` for
/// every shared static, and `pub export var NAME: TYPE = INIT;` the same way
/// for the five parser-side globals. A missing or duplicated declaration fails
/// the step rather than producing a unit with a second copy of the state.
fn externate(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    try out.ensureTotalCapacity(allocator, source.len);
    var converted: usize = 0;
    var first = true;
    var lines = std.mem.splitScalar(u8, source, '\n');
    while (lines.next()) |line| {
        if (!first) try out.append(allocator, '\n');
        first = false;
        const matched = match_decl(line, "pub var ", &shared_vars) orelse
            match_decl(line, "pub export var ", &parser_exports);
        if (matched) |decl| {
            try out.print(allocator, "pub extern var {s}: {s};", .{ decl.name, decl.typ });
            converted += 1;
        } else {
            try out.appendSlice(allocator, line);
        }
    }
    if (converted != shared_vars.len + parser_exports.len) return error.SharedVarCountChanged;
    assert(converted == shared_vars.len + parser_exports.len);
    return try out.toOwnedSlice(allocator);
}

const Declaration = struct { name: []const u8, typ: []const u8 };

/// Returns the name and type when `line` defines one of `names` after
/// `prefix`.
fn match_decl(line: []const u8, prefix: []const u8, names: []const []const u8) ?Declaration {
    assert(line.len <= source_max);
    assert(prefix.len > 0);
    if (!std.mem.startsWith(u8, line, prefix)) return null;
    const rest = line[prefix.len..];
    const colon = std.mem.findScalar(u8, rest, ':') orelse return null;
    const name = rest[0..colon];
    for (names) |candidate| {
        if (!std.mem.eql(u8, candidate, name)) continue;
        const body = std.mem.trimEnd(u8, rest[colon + 1 ..], ";");
        const eq = std.mem.find(u8, body, " = ") orelse return null;
        const typ = std.mem.trim(u8, body[0..eq], " ");
        assert(typ.len > 0);
        return .{ .name = name, .typ = typ };
    }
    return null;
}

/// Replaces the whole `xxparse` definition, body included, with an `extern`
/// declaration so `prep_prog` calls the hand-written parser.
fn drop_xxparse(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(std.mem.find(u8, source, "fn xxparse(") != null);
    const marker = "pub export fn xxparse(";
    if (std.mem.count(u8, source, marker) != 1) return error.XxparseMissing;
    const start = std.mem.find(u8, source, marker).?;
    const open = std.mem.findScalarPos(u8, source, start, '{') orelse return error.XxparseMalformed;
    var depth: usize = 0;
    var index = open;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '{' => depth += 1,
            '}' => {
                depth -= 1;
                if (depth == 0) break;
            },
            else => {},
        }
    }
    if (depth != 0) return error.XxparseMalformed;
    const end = index + 1;
    assert(end > open);
    const replacement = "pub extern fn xxparse() c_int;";
    const output = try std.mem.concat(allocator, u8, &.{
        source[0..start],
        replacement,
        source[end..],
    });
    assert(output.len < source.len);
    return output;
}

/// Replaces the definition of `name` with an `extern` declaration that keeps
/// the translated signature. The name must appear exactly once as a top-level
/// `fn`, otherwise the step fails instead of leaving a duplicate behind.
fn delegate(allocator: std.mem.Allocator, source: []const u8, name: []const u8) ![]const u8 {
    assert(name.len > 0);
    assert(name.len <= source_max);
    const plain = try std.fmt.allocPrint(allocator, "\npub fn {s}(", .{name});
    const exported = try std.fmt.allocPrint(allocator, "\npub export fn {s}(", .{name});
    const plain_hits = std.mem.count(u8, source, plain);
    const export_hits = std.mem.count(u8, source, exported);
    if (plain_hits + export_hits != 1) return error.DelegatedShapeChanged;
    const marker = if (export_hits == 1) exported else plain;
    const start = std.mem.find(u8, source, marker).? + 1;
    const open = std.mem.findScalarPos(u8, source, start, '{') orelse
        return error.DelegatedShapeChanged;
    var depth: usize = 0;
    var index = open;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '{' => depth += 1,
            '}' => {
                depth -= 1;
                if (depth == 0) break;
            },
            else => {},
        }
    }
    if (depth != 0) return error.DelegatedShapeChanged;
    const end = index + 1;
    assert(end > open);
    const prefix = if (export_hits == 1) "pub export fn " else "pub fn ";
    const signature = std.mem.trimEnd(u8, source[start..open], " ");
    if (!std.mem.startsWith(u8, signature, prefix)) return error.DelegatedShapeChanged;
    const extern_prefix = "pub extern fn ";
    const body = try std.fmt.allocPrint(allocator, "{s}{s};", .{
        extern_prefix, signature[prefix.len..],
    });
    const output = try std.mem.concat(allocator, u8, &.{ source[0..start], body, source[end..] });
    if (std.mem.find(u8, output, marker) != null) return error.DelegatedShapeChanged;
    return output;
}
