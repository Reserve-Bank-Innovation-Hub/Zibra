//! Build a separate diagnostic source tree, leaving production output untouched.
const std = @import("std");
pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const root = "intermediate/thread-trace";
    try std.fs.cwd().makePath(root ++ "/generated/src");
    var dir = try std.fs.cwd().openDir("generated/src", .{ .iterate = true });
    defer dir.close();
    var iter = dir.iterate();
    while (try iter.next()) |entry| {
        if (entry.kind != .file) continue;
        const source = try dir.readFileAlloc(a, entry.name, 32 * 1024 * 1024);
        var output: []const u8 = source;
        for ([_][]const u8{ "pthread_create", "pthread_join" }) |name| {
            const from = try std.fmt.allocPrint(a, "{s}(", .{name});
            const to = try std.fmt.allocPrint(a, "zibra_trace_{s}(", .{name});
            output = try std.mem.replaceOwned(u8, a, output, from, to);
        }
        if (std.mem.eql(u8, entry.name, "cobra_prep.zig")) {
            output = try std.mem.replaceOwned(u8, a, output, "get_file(", "zibra_trace_get_file(");
            if (std.mem.count(u8, output, "_ = add_file(s, cid, 1);") != 1) return error.TraceSiteChanged;
            output = try std.mem.replaceOwned(u8, a, output, "_ = add_file(s, cid, 1);", "_ = zibra_trace_add_file(s, cid, 1);");
            output = try std.mem.concat(a, u8, &.{ output, "\npub extern fn zibra_trace_add_file([*c]u8, c_int, c_int) c_int;\n" });
        }
        // The alias declarations in libc's opaque pthread type must agree.
        output = try std.mem.replaceOwned(u8, a, output, "__root.pthread_join", "__root.zibra_trace_pthread_join");
        const dest = try std.fmt.allocPrint(a, root ++ "/generated/src/{s}", .{entry.name});
        try std.fs.cwd().writeFile(.{ .sub_path = dest, .data = output });
    }
    const main_source = try std.fs.cwd().readFileAlloc(a, "main.zig", 8192);
    const output = try std.mem.concat(a, u8, &.{ main_source, "\ncomptime { _ = @import(\"thread_trace.zig\"); }\n" });
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/main.zig", .data = output });
    try std.fs.cwd().copyFile("tests/thread_trace.zig", std.fs.cwd(), root ++ "/thread_trace.zig", .{});
    const c_source = try std.fs.cwd().readFileAlloc(a, "upstream/src/cobra_prep.c", 256 * 1024);
    if (std.mem.count(u8, c_source, "(void) add_file(s, cid, 1);") != 1) return error.TraceSiteChanged;
    const c_body = try std.mem.replaceOwned(u8, a, c_source, "(void) add_file(s, cid, 1);", "(void) zibra_trace_add_file(s, cid, 1);");
    const c_output = try std.mem.concat(a, u8, &.{ "extern int zibra_trace_add_file(char *, int, int);\n#line 1 \"upstream/src/cobra_prep.c\"\n", c_body });
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/cobra_prep.c", .data = c_output });
}
