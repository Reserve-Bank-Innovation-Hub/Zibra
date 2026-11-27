// SPDX-License-Identifier: Apache-2.0

//! Copy the generated `cobra_lib.zig` and replace only `run_threads`.
//!
//! The reference tree is the replay oracle and must stay byte-identical.  This
//! tool writes the copy under `intermediate/generated/`, so the production
//! engine can link the hand-written worker layer while `test-replay` still
//! compares the untouched generator output.  The replacement keeps the exported
//! `run_threads` symbol and its C ABI; only the body changes.

const std = @import("std");
const assert = std.debug.assert;

const source_path = "reference/generated/src/cobra_lib.zig";
const destination_dir = "intermediate/generated/src";
const destination_path = destination_dir ++ "/cobra_lib.zig";
const helpers = [_][]const u8{ "c_builtins.zig", "helpers.zig" };
const source_max = 8 * 1024 * 1024;

const replacement =
    \\pub export fn run_threads(arg_f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void {
    \\    if (@as(?*anyopaque, @ptrCast(@alignCast(tokrange))) == @as(?*anyopaque, null)) {
    \\        _ = fprintf(stderr, "error: no tokens\n");
    \\        return;
    \\    }
    \\    @import("zibra_workers").run(arg_f, @ptrCast(@alignCast(tokrange)), Ncore, &cnt);
    \\}
    \\
;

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

/// Replace the body of the generated `run_threads` with the pool call.
fn patch(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    const marker = "pub export fn run_threads(";
    const start = std.mem.find(u8, source, marker) orelse return error.RunThreadsMissing;
    const open = std.mem.findScalarPos(u8, source, start, '{') orelse
        return error.RunThreadsMissing;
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
    if (depth != 0) return error.RunThreadsMalformed;
    const end = index + 1;
    assert(end > open);
    assert(end <= source.len);
    const output = try std.mem.concat(allocator, u8, &.{
        source[0..start],
        replacement,
        source[end..],
    });
    assert(std.mem.find(u8, output, "zibra_workers") != null);
    return output;
}
