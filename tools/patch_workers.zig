// SPDX-License-Identifier: Apache-2.0

//! Copy the generated `cobra_lib.zig` and take `run_threads` out of it.
//!
//! The reference tree is the replay oracle and must stay byte-identical, so
//! this tool writes the copy under `intermediate/generated/` and edits that.
//! Two count-checked edits are made, each verified to apply exactly once:
//!
//!   1. the generated `run_threads` is deleted. The symbol and its C signature
//!      are unchanged; `src/library/workers.zig` defines it and calls the
//!      hand-written pool, and nothing in the copy refers to it;
//!   2. the block `tools/extend.zig` appends (`commands_code`, the `ticks`
//!      command and its re-read) is deleted: `src/library/pre_scan.zig` runs
//!      the command and `src/driver/ticks.zig` owns `zibra_relex_input`.
//!
//! The copy must end with exactly that block, so a change in the generator's
//! last stage fails here instead of leaving extension code behind.

const std = @import("std");
const assert = std.debug.assert;
const extend = @import("extend.zig");

const source_path = "reference/generated/src/cobra_lib.zig";
const destination_dir = "intermediate/generated/src";
const destination_path = destination_dir ++ "/cobra_lib.zig";
const helpers = [_][]const u8{ "c_builtins.zig", "helpers.zig" };
const source_max = 8 * 1024 * 1024;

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

/// Deletes `run_threads` and the appended extension block.
fn patch(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    const without_threads = try drop_run_threads(allocator, source);
    const output = try drop_extension(allocator, without_threads);
    assert(std.mem.find(u8, output, "fn run_threads(") == null);
    // The definition is gone; the call in `pre_scan`'s body goes when
    // `tools/patch_library.zig` turns that function into a declaration.
    assert(std.mem.find(u8, output, "fn zibra_ticks_command(") == null);
    assert(std.mem.find(u8, output, "fn zibra_relex(") == null);
    return output;
}

/// Deletes the whole generated `run_threads` definition and the newlines that
/// follow it.
fn drop_run_threads(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len <= source_max);
    const marker = "pub export fn run_threads(";
    if (std.mem.count(u8, source, marker) != 1) return error.RunThreadsMissing;
    const start = std.mem.find(u8, source, marker).?;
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
    var end = index + 1;
    assert(end > open);
    while (end < source.len and source[end] == '\n') end += 1;
    const output = try std.mem.concat(allocator, u8, &.{ source[0..start], source[end..] });
    assert(output.len < source.len);
    return output;
}

/// Deletes the extension block `tools/extend.zig` appends to this unit.
fn drop_extension(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len <= source_max);
    assert(extend.commands_code.len > 0);
    if (!std.mem.endsWith(u8, source, extend.commands_code)) return error.ExtensionChanged;
    const output = try allocator.dupe(u8, source[0 .. source.len - extend.commands_code.len]);
    assert(output.len < source.len);
    assert(!std.mem.endsWith(u8, output, extend.commands_code));
    return output;
}
