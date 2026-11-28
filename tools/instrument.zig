// SPDX-License-Identifier: Apache-2.0

//! Build a separate diagnostic source tree, leaving production output untouched.
const std = @import("std");
const assert = std.debug.assert;

const root = "intermediate/thread-trace";
/// Largest generated Zig unit that is rewritten.
const generated_bytes_max = 32 * 1024 * 1024;
/// Largest main.zig accepted; the C unit below has its own tighter bound.
const main_bytes_max = 64 * 1024;
const c_source_bytes_max = 256 * 1024;
/// Calls redirected to the tracing shims in every generated unit.
const traced_calls = [_][]const u8{ "pthread_create", "pthread_join" };
const zig_add_file_call = "_ = add_file(s, cid, 1);";
const zig_traced_add_file_call = "_ = zibra_trace_add_file(s, cid, 1);";
const c_add_file_call = "(void) add_file(s, cid, 1);";
const c_traced_add_file_call = "(void) zibra_trace_add_file(s, cid, 1);";

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    try std.Io.Dir.cwd().createDirPath(io, root ++ "/reference/generated/src");
    try instrument_generated(io, allocator);
    // The CLI dispatches `zibra mcp` before Cobra runs, so the trace tree needs
    // the same `src/` modules to link; copy them verbatim.
    for ([_][]const u8{ "core", "lang", "mcp", "stdx", "te" }) |dir| {
        try copy_module_tree(io, allocator, dir);
    }
    try std.Io.Dir.cwd().copyFile("src/te_entry.zig", std.Io.Dir.cwd(), root ++ "/src/te_entry.zig", io, .{});
    try instrument_main(io, allocator);
    const cwd = std.Io.Dir.cwd();
    try cwd.copyFile("src/testing/thread_trace.zig", cwd, root ++ "/thread_trace.zig", io, .{});
    try instrument_c_prep(io, allocator);
}

/// Writes a traced copy of every file in reference/generated/src.
fn instrument_generated(io: std.Io, allocator: std.mem.Allocator) !void {
    var dir = try std.Io.Dir.cwd().openDir(io, "reference/generated/src", .{ .iterate = true });
    defer dir.close(io);
    var iter = dir.iterate();
    while (try iter.next(io)) |entry| {
        if (entry.kind != .file) continue;
        assert(entry.name.len > 0 and std.mem.findScalar(u8, entry.name, '/') == null);
        const source = try dir.readFileAlloc(
            io,
            entry.name,
            allocator,
            .limited(generated_bytes_max),
        );
        const output = try rewrite_generated(allocator, entry.name, source);
        const dest = try std.fmt.allocPrint(allocator, root ++ "/reference/generated/src/{s}", .{entry.name});
        assert(std.mem.startsWith(u8, dest, root ++ "/"));
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = dest, .data = output });
    }
}

/// Returns `source` with thread calls (and, in cobra_prep.zig, file loading)
/// redirected to the tracing shims.
fn rewrite_generated(
    allocator: std.mem.Allocator,
    name: []const u8,
    source: []const u8,
) ![]const u8 {
    assert(name.len > 0);
    var output: []const u8 = source;
    for (traced_calls) |call| {
        const from = try std.fmt.allocPrint(allocator, "{s}(", .{call});
        const to = try std.fmt.allocPrint(allocator, "zibra_trace_{s}(", .{call});
        output = try std.mem.replaceOwned(u8, allocator, output, from, to);
    }
    if (std.mem.eql(u8, name, "cobra_prep.zig")) {
        const get_file = "get_file(";
        const traced_get_file = "zibra_trace_" ++ get_file;
        output = try std.mem.replaceOwned(u8, allocator, output, get_file, traced_get_file);
        if (std.mem.count(u8, output, zig_add_file_call) != 1) return error.TraceSiteChanged;
        output = try std.mem.replaceOwned(
            u8,
            allocator,
            output,
            zig_add_file_call,
            zig_traced_add_file_call,
        );
        assert(std.mem.count(u8, output, zig_traced_add_file_call) >= 1);
        output = try std.mem.concat(allocator, u8, &.{
            output,
            "\npub extern fn zibra_trace_add_file([*c]u8, c_int, c_int) c_int;\n",
        });
    }
    // The alias declarations in libc's opaque pthread type must agree.
    output = try std.mem.replaceOwned(
        u8,
        allocator,
        output,
        "__root.pthread_join",
        "__root.zibra_trace_pthread_join",
    );
    // Every replacement inserts a prefix, so the output never shrinks.
    assert(output.len >= source.len);
    return output;
}

/// True when `path` is `name/…` or `name` itself.
fn is_under(path: []const u8, name: []const u8) bool {
    assert(name.len > 0);
    if (!std.mem.startsWith(u8, path, name)) return false;
    return path.len == name.len or path[name.len] == '/';
}

/// Copies `src/<name>` into `<root>/src/<name>` so relative imports between
/// the modules resolve exactly as they do in the production tree.
fn copy_module_tree(io: std.Io, allocator: std.mem.Allocator, name: []const u8) !void {
    assert(name.len > 0);
    var dir = try std.Io.Dir.cwd().openDir(io, "src", .{ .iterate = true });
    defer dir.close(io);
    var walker = try dir.walk(allocator);
    defer walker.deinit();
    var copied: usize = 0;
    while (try walker.next(io)) |entry| {
        if (entry.kind != .file) continue;
        if (!std.mem.endsWith(u8, entry.path, ".zig")) continue;
        if (!is_under(entry.path, name)) continue;
        const source = try dir.readFileAlloc(io, entry.path, allocator, .limited(generated_bytes_max));
        const dest = try std.fmt.allocPrint(allocator, "{s}/src/{s}", .{ root, entry.path });
        try std.Io.Dir.cwd().createDirPath(io, std.fs.path.dirname(dest).?);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = dest, .data = source });
        copied += 1;
    }
    assert(copied > 0);
}

/// Copies main.zig into the trace tree with the tracing shims referenced.
fn instrument_main(io: std.Io, allocator: std.mem.Allocator) !void {
    const main_source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        "main.zig",
        allocator,
        .limited(main_bytes_max),
    );
    // The production tree reaches the hand-written engine through a named
    // module. The trace tree needs the generated pthread layer as one module
    // with its own c_builtins.zig, so rewrite the named import to the traced
    // file before copying.
    const named = "@import(\"zibra_engine_lib\")";
    const direct = "@import(\"reference/generated/src/cobra_lib.zig\")";
    if (std.mem.count(u8, main_source, named) != 1) return error.TraceSiteChanged;
    // `main.zig` binds the C symbol `cobra_main` to the hand-written command
    // layer's loop. The traced copy links the *generated* `cobra_lib`, which
    // exports `cobra_main` itself, so the binding is removed: two definitions
    // would not link.
    const binding = "/// `cobra_main`: the C name the engine calls once the token list is built.\n" ++
        "///\n" ++
        "/// The interactive loop is `zibra_library`'s; this export is the only place the\n" ++
        "/// CLI binds the C symbol, because an auxiliary checker binds the same name to\n" ++
        "/// its own body (`apps_entry.zig`). Without a single owner the two definitions\n" ++
        "/// would collide in any program that links both.\n" ++
        "pub export fn cobra_main() callconv(.c) void {\n" ++
        "    @import(\"zibra_library\").main_loop.cobra_main();\n" ++
        "}\n";
    if (std.mem.count(u8, main_source, binding) != 1) return error.TraceSiteChanged;
    const unbound = try std.mem.replaceOwned(u8, allocator, main_source, binding, "");
    assert(unbound.len + binding.len == main_source.len);
    const rewritten = try std.mem.replaceOwned(u8, allocator, unbound, named, direct);
    assert(std.mem.find(u8, rewritten, named) == null);
    // The hand-written command layer replaces generated definitions, so the
    // traced copy keeps the generated command layer instead: it defines the
    // same symbols the traced engine unit already provides.
    const library = "\n    _ = @import(\"zibra_library\"); // cobra_lib.c's command layer, hand-written";
    if (std.mem.count(u8, rewritten, library) != 1) return error.TraceSiteChanged;
    const without_library = try std.mem.replaceOwned(u8, allocator, rewritten, library, "");
    assert(without_library.len + library.len == rewritten.len);
    // The production tree reads the patched (hand-written driver) copy of
    // `cobra_prep.zig` through a named module; the trace tree traces the
    // *generated* unit so the forced-schedule comparison keeps measuring the
    // translated code.
    const patched_prep = "@import(\"zibra_engine_prep\")";
    const generated_prep = "@import(\"reference/generated/src/cobra_prep.zig\")";
    if (std.mem.count(u8, without_library, patched_prep) != 1) return error.TraceSiteChanged;
    const rewritten_prep = try std.mem.replaceOwned(
        u8,
        allocator,
        without_library,
        patched_prep,
        generated_prep,
    );
    assert(std.mem.find(u8, rewritten_prep, patched_prep) == null);
    const suffix = "\ncomptime { _ = @import(\"thread_trace.zig\"); }\n";
    const output = try std.mem.concat(allocator, u8, &.{ rewritten_prep, suffix });
    assert(output.len == rewritten_prep.len + suffix.len);
    assert(std.mem.find(u8, output, patched_prep) == null);
    assert(std.mem.find(u8, output, "zibra_library") == null);
    assert(std.mem.endsWith(u8, output, suffix));
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = root ++ "/main.zig", .data = output });
}

/// Writes the C reference unit with its single file-load site traced.
fn instrument_c_prep(io: std.Io, allocator: std.mem.Allocator) !void {
    const c_path = "reference/upstream/src/cobra_prep.c";
    const c_source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        c_path,
        allocator,
        .limited(c_source_bytes_max),
    );
    if (std.mem.count(u8, c_source, c_add_file_call) != 1) return error.TraceSiteChanged;
    const c_body = try std.mem.replaceOwned(
        u8,
        allocator,
        c_source,
        c_add_file_call,
        c_traced_add_file_call,
    );
    assert(std.mem.count(u8, c_body, c_traced_add_file_call) >= 1);
    assert(c_body.len == c_source.len + c_traced_add_file_call.len - c_add_file_call.len);
    const c_output = try std.mem.concat(allocator, u8, &.{
        "extern int zibra_trace_add_file(char *, int, int);\n#line 1 \"" ++ c_path ++ "\"\n",
        c_body,
    });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = root ++ "/cobra_prep.c", .data = c_output });
}
