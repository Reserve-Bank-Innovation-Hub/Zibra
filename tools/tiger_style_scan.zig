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
const Ast = std.zig.Ast;

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    const out = std.io.getStdOut().writer();

    var funcs: usize = 0;
    var over_len: usize = 0;
    var over_cols: usize = 0;
    var low_assert: usize = 0;
    var uppercase: usize = 0;
    var lines_over_cols: usize = 0;

    try out.print("path\tfunction\tstart\tend\tlines\tasserts\tmax_cols\n", .{});
    for (args[1..]) |path| {
        const source = try std.fs.cwd().readFileAllocOptions(allocator, path, 64 * 1024 * 1024, null, 1, 0);
        var tree = try Ast.parse(allocator, source, .zig);
        defer tree.deinit(allocator);
        if (tree.errors.len != 0) return error.ParseFailure;

        // Physical line width across the whole file (tab = 4 columns).
        {
            var split = std.mem.splitScalar(u8, source, '\n');
            while (split.next()) |line| {
                var cols: usize = 0;
                for (line) |byte| {
                    if (cols > 100) break;
                    cols += if (byte == '\t') 4 else @as(usize, @intFromBool(byte & 0xc0 != 0x80));
                }
                if (cols > 100) lines_over_cols += 1;
            }
        }

        const starts = tree.tokens.items(.start);
        for (tree.nodes.items(.tag), 0..) |tag, index| {
            if (tag != .fn_decl) continue;
            const node: Ast.Node.Index = @intCast(index);
            var buffer: [1]Ast.Node.Index = undefined;
            const proto = tree.fullFnProto(&buffer, node).?;
            const name = tree.tokenSlice(proto.name_token.?);
            // Skip extern/export declarations (no body) and `test` blocks.
            if (proto.extern_export_inline_token) |token| {
                if (tree.tokens.items(.tag)[token] == .keyword_extern or
                    tree.tokens.items(.tag)[token] == .keyword_export)
                    continue;
            }
            // The syntax-audit convention: test blocks and extern declarations
            // are not named function bodies. A `test` has no name token.
            funcs += 1;
            const first = tree.firstToken(node);
            const last = tree.lastToken(node);
            const line_start = 1 + std.mem.count(u8, source[0..starts[first]], "\n");
            const line_end = 1 + std.mem.count(u8, source[0..starts[last]], "\n");
            const len = line_end - line_start + 1;
            var asserts: usize = 0;
            for (first..last) |token| {
                if (std.mem.eql(u8, tree.tokenSlice(@intCast(token)), "assert") and
                    tree.tokens.items(.tag)[token + 1] == .l_paren) asserts += 1;
            }
            var has_upper = false;
            for (name) |byte| {
                if (byte >= 'A' and byte <= 'Z') has_upper = true;
            }
            if (len > 70) over_len += 1;
            if (asserts < 2) low_assert += 1;
            if (has_upper) uppercase += 1;

            // Longest physical line within the function body line range.
            var split = std.mem.splitScalar(u8, source, '\n');
            var max_cols: usize = 0;
            var cur_line: usize = 1;
            while (split.next()) |l| : (cur_line += 1) {
                if (cur_line < line_start or cur_line > line_end) continue;
                var cols: usize = 0;
                for (l) |byte| cols += if (byte == '\t') 4 else @as(usize, @intFromBool(byte & 0xc0 != 0x80));
                if (cols > max_cols) max_cols = cols;
            }
            if (max_cols > 100) over_cols += 1;

            try out.print("{s}\t{s}\t{d}\t{d}\t{d}\t{d}\t{d}\n", .{
                path, name, line_start, line_end, len, asserts, max_cols,
            });
        }
    }
    try out.print("SUMMARY\tfuncs={d}\tover_len={d}\tover_cols={d}\tlow_assert={d}\tuppercase={d}\tlines_over_cols={d}\n", .{
        funcs, over_len, over_cols, low_assert, uppercase, lines_over_cols,
    });
}