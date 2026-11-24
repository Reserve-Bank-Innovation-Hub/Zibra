// SPDX-License-Identifier: Apache-2.0

const std = @import("std");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    const out = std.io.getStdOut().writer();
    for (args[1..]) |path| {
        const source = try std.fs.cwd().readFileAllocOptions(
            allocator,
            path,
            32 * 1024 * 1024,
            null,
            1,
            0,
        );
        var tree = try std.zig.Ast.parse(allocator, source, .zig);
        defer tree.deinit(allocator);
        if (tree.errors.len != 0) return error.ParseFailure;
        for (tree.nodes.items(.tag), 0..) |tag, index| {
            if (tag != .fn_decl) continue;
            const node: std.zig.Ast.Node.Index = @intCast(index);
            var buffer: [1]std.zig.Ast.Node.Index = undefined;
            const proto = tree.fullFnProto(&buffer, node).?;
            const name = tree.tokenSlice(proto.name_token.?);
            const first = tree.firstToken(node);
            const last = tree.lastToken(node);
            const starts = tree.tokens.items(.start);
            const line_start = 1 + std.mem.count(u8, source[0..starts[first]], "\n");
            const line_end = 1 + std.mem.count(u8, source[0..starts[last]], "\n");
            var asserts: usize = 0;
            for (first..last) |token| {
                if (std.mem.eql(u8, tree.tokenSlice(@intCast(token)), "assert") and
                    tree.tokens.items(.tag)[token + 1] == .l_paren) asserts += 1;
            }
            try out.print("{s}\t{s}\t{d}\t{d}\t{d}\t{d}\n", .{
                path, name, line_start, line_end, line_end - line_start + 1, asserts,
            });
        }
    }
}
