// SPDX-License-Identifier: Apache-2.0

//! Measures Tiger Style numeric rules on authored Zig files (current toolchain
//! port of the 2026-11-08 audit, extended with line width). Prints a TSV line
//! per function plus a SUMMARY row. Used as the style gate for the rewrite.
//!
//! Rules measured: physical lines per function (limit 70), physical line width
//! (limit 100, tab=4), direct `assert(...)` statements per function (want >= 2),
//! and snake_case function names. Test blocks and extern declarations are not
//! counted as named function bodies.
//!
//! Build with Zig 0.17.1: `zig run tools/tiger_style_scan.zig -- file.zig ...`
const std = @import("std");
const assert = std.debug.assert;
const Ast = std.zig.Ast;

/// Accumulated violations across all scanned files.
const Counts = struct {
    funcs: usize = 0,
    over_len: usize = 0,
    over_cols: usize = 0,
    low_assert: usize = 0,
    uppercase: usize = 0,
    lines_over_cols: usize = 0,
};

/// Width of one physical line, with tab counted as four columns.
fn line_width(line: []const u8) usize {
    assert(line.len <= 64 * 1024 * 1024);
    assert(line.len <= 64 * 1024);
    var cols: usize = 0;
    for (line) |byte| {
        cols += if (byte == '\t') 4 else @as(usize, @intFromBool(byte & 0xc0 != 0x80));
    }
    return cols;
}

/// Counts physical lines over 100 columns in a source file.
fn count_wide_lines(source: []const u8) usize {
    var total: usize = 0;
    var lines = std.mem.splitScalar(u8, source, '\n');
    while (lines.next()) |line| {
        if (line_width(line) > 100) total += 1;
    }
    return total;
}

/// Longest physical line within an inclusive 1-based line range.
fn longest_line(source: []const u8, first: usize, last: usize) usize {
    var max: usize = 0;
    var lines = std.mem.splitScalar(u8, source, '\n');
    var current: usize = 1;
    while (lines.next()) |line| : (current += 1) {
        if (current < first or current > last) continue;
        const width = line_width(line);
        if (width > max) max = width;
    }
    return max;
}

/// Returns the name a function or test is reported under.
fn node_name(tree: Ast, node: Ast.Node.Index, tag: Ast.Node.Tag) []const u8 {
    var buffer: [1]Ast.Node.Index = undefined;
    if (tag == .test_decl) {
        // An unnamed test declaration stores no name token, which reads as
        // token 0 exactly as it did before node data became per-tag.
        const name_token = tree.nodeData(node).opt_token_and_node[0].unwrap() orelse 0;
        return tree.tokenSlice(name_token);
    }
    const proto = tree.fullFnProto(&buffer, node).?;
    return tree.tokenSlice(proto.name_token.?);
}

/// Returns whether the declaration is an extern or export prototype.
fn is_extern_or_export(tree: Ast, node: Ast.Node.Index, tag: Ast.Node.Tag) bool {
    assert(tag != .test_decl);
    var buffer: [1]Ast.Node.Index = undefined;
    const token = tree.fullFnProto(&buffer, node).?.extern_export_inline_token orelse
        return false;
    return tree.tokenTag(token) == .keyword_extern or tree.tokenTag(token) == .keyword_export;
}

/// Counts `assert(` and `expect*` calls between the first and last token.
fn count_asserts(tree: Ast, node: Ast.Node.Index) usize {
    var asserts: usize = 0;
    const first = tree.firstToken(node);
    const last = tree.lastToken(node);
    assert(first <= last);
    for (first..last) |token| {
        const tok = tree.tokenSlice(@intCast(token));
        if (std.mem.eql(u8, tok, "assert") or std.mem.startsWith(u8, tok, "expect")) {
            if (tree.tokenTag(@intCast(token + 1)) == .l_paren) asserts += 1;
        }
    }
    return asserts;
}

/// Returns whether a function name contains an ASCII uppercase letter.
fn has_uppercase(name: []const u8) bool {
    assert(name.len <= 64 * 1024 * 1024);
    for (name) |byte| {
        if (byte >= 'A' and byte <= 'Z') return true;
    }
    return false;
}

/// Scans one named function body, updating the counts and writing its row.
fn scan_function(
    out: *std.Io.Writer,
    source: []const u8,
    tree: *const Ast,
    node: Ast.Node.Index,
    path: []const u8,
    counts: *Counts,
) !void {
    const tag = tree.nodeTag(node);
    const name = node_name(tree.*, node, tag);
    // Extern and export declarations have no body and are not counted.
    if (tag != .test_decl and is_extern_or_export(tree.*, node, tag)) return;
    counts.funcs += 1;
    const first = tree.firstToken(node);
    const last = tree.lastToken(node);
    const line_start = 1 + std.mem.count(u8, source[0..tree.tokenStart(first)], "\n");
    const line_end = 1 + std.mem.count(u8, source[0..tree.tokenStart(last)], "\n");
    assert(line_end >= line_start);
    const len = line_end - line_start + 1;
    const asserts = count_asserts(tree.*, node);
    const page = std.heap.page_allocator;
    var sanitized: std.ArrayList(u8) = .empty;
    defer sanitized.deinit(page);
    for (name) |byte| try sanitized.append(page, if (byte == ' ') '_' else byte);
    const display_name = sanitized.items;
    const uppercase = tag == .fn_decl and has_uppercase(name);
    const max_cols = longest_line(source, line_start, line_end);
    if (len > 70) counts.over_len += 1;
    if (asserts < 2) counts.low_assert += 1;
    if (uppercase) counts.uppercase += 1;
    if (max_cols > 100) counts.over_cols += 1;
    try out.print("{s}\t{s}\t{d}\t{d}\t{d}\t{d}\t{d}\n", .{
        path, display_name, line_start, line_end, len, asserts, max_cols,
    });
}

/// Scans one file, updating counts and writing one row per named function.
fn scan_file(
    io: std.Io,
    out: *std.Io.Writer,
    allocator: std.mem.Allocator,
    path: []const u8,
    counts: *Counts,
) !void {
    const source = try std.Io.Dir.cwd().readFileAllocOptions(
        io,
        path,
        allocator,
        .limited(64 * 1024 * 1024),
        .@"1",
        0,
    );
    var tree = try Ast.parse(allocator, source, .{});
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.ParseFailure;
    counts.lines_over_cols += count_wide_lines(source);
    for (tree.nodes.items(.tag), 0..) |tag, index| {
        if (tag != .fn_decl and tag != .test_decl) continue;
        const node: Ast.Node.Index = @fromBackingInt(@intCast(index));
        try scan_function(out, source, &tree, node, path, counts);
    }
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    var buffer: [0x1000]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(init.io, &buffer);
    const out = &stdout_writer.interface;
    var counts = Counts{};

    try out.print("path\tfunction\tstart\tend\tlines\tasserts\tmax_cols\n", .{});
    for (args[1..]) |path| try scan_file(init.io, out, allocator, path, &counts);
    try out.print(
        "SUMMARY\tfuncs={d}\tover_len={d}\tover_cols={d}\tlow_assert={d}" ++
            "\tuppercase={d}\tlines_over_cols={d}\n",
        .{
            counts.funcs, counts.over_len, //
            counts.over_cols, counts.low_assert, //
            counts.uppercase, counts.lines_over_cols,
        },
    );
    try stdout_writer.flush();
}
