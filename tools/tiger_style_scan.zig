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
//! Build with Zig 0.14.1: `zig run tools/tiger_style_scan.zig -- file.zig ...`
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

/// Scans one named function body, updating the counts and writing its row.
fn scan_function(
    out: anytype,
    source: []const u8,
    tree: *const Ast,
    node: Ast.Node.Index,
    path: []const u8,
    counts: *Counts,
) !void {
    var buffer: [1]Ast.Node.Index = undefined;
    const tag = tree.nodes.items(.tag)[node];
    const name: []const u8 = if (tag == .test_decl) blk: {
        const name_token: Ast.TokenIndex = @intCast(tree.nodes.items(.data)[node].lhs);
        break :blk tree.tokenSlice(name_token);
    } else blk: {
        const proto = tree.fullFnProto(&buffer, node).?;
        break :blk tree.tokenSlice(proto.name_token.?);
    };
    // Extern and export declarations have no body and are not counted.
    if (tag != .test_decl) {
        if (tree.fullFnProto(&buffer, node).?.extern_export_inline_token) |token| {
            if (tree.tokens.items(.tag)[token] == .keyword_extern or
                tree.tokens.items(.tag)[token] == .keyword_export) return;
        }
    }
    counts.funcs += 1;
    const starts = tree.tokens.items(.start);
    const first = tree.firstToken(node);
    const last = tree.lastToken(node);
    const line_start = 1 + std.mem.count(u8, source[0..starts[first]], "\n");
    const line_end = 1 + std.mem.count(u8, source[0..starts[last]], "\n");
    const len = line_end - line_start + 1;
    var asserts: usize = 0;
    for (first..last) |token| {
        const tok = tree.tokenSlice(@intCast(token));
        if (std.mem.eql(u8, tok, "assert") or std.mem.startsWith(u8, tok, "expect")) {
            if (tree.tokens.items(.tag)[token + 1] == .l_paren) asserts += 1;
        }
    }
    var sanitized = std.ArrayList(u8).init(std.heap.page_allocator);
    defer sanitized.deinit();
    for (name) |byte| try sanitized.append(if (byte == ' ') '_' else byte);
    const display_name = sanitized.items;
    var uppercase = false;
    if (tag == .fn_decl) for (name) |byte| {
        if (byte >= 'A' and byte <= 'Z') uppercase = true;
    };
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
    out: anytype,
    allocator: std.mem.Allocator,
    path: []const u8,
    counts: *Counts,
) !void {
    const source = try std.fs.cwd().readFileAllocOptions(
        allocator,
        path,
        64 * 1024 * 1024,
        null,
        1,
        0,
    );
    var tree = try Ast.parse(allocator, source, .zig);
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.ParseFailure;
    counts.lines_over_cols += count_wide_lines(source);
    for (tree.nodes.items(.tag), 0..) |tag, index| {
        if (tag != .fn_decl and tag != .test_decl) continue;
        try scan_function(out, source, &tree, @intCast(index), path, counts);
    }
}

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    assert(args.len > 0);
    const out = std.io.getStdOut().writer();
    var counts = Counts{};

    try out.print("path\tfunction\tstart\tend\tlines\tasserts\tmax_cols\n", .{});
    for (args[1..]) |path| try scan_file(out, allocator, path, &counts);
    try out.print(
        "SUMMARY\tfuncs={d}\tover_len={d}\tover_cols={d}\tlow_assert={d}" ++
            "\tuppercase={d}\tlines_over_cols={d}\n",
        .{
            counts.funcs, counts.over_len, //
            counts.over_cols, counts.low_assert, //
            counts.uppercase, counts.lines_over_cols,
        },
    );
}
