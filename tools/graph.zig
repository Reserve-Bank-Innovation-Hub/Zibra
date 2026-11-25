// SPDX-License-Identifier: Apache-2.0

//! Removes the external graph *display* from the translated engine while
//! keeping graph *computation*.
//!
//! Upstream Cobra writes a DOT digraph to a temporary file and then shells out
//! to the Graphviz `dot` command (and, for the review popup, `window.tcl`) to
//! show it. Zibra ships no graph viewer: the web UI renders the review, and the
//! engine keeps computing the graph data (nodes, edges, cyclomatic complexity)
//! but no longer invokes an external program to display it. Each edited site is
//! count-checked so a changed translation fails rather than silently skipping.
//!
//! The affected generated units are:
//! - `src/cobra_cfg.c`: the `system(ShowDot)` display block.
//! - `src/cobra_fcg.c`: the `system(ShowDot)` display block and the
//!   `view with: !%s` hint.
//! - `src/cobra_lib.c`: the `window.tcl` review popup shell-out.
const std = @import("std");
const assert = std.debug.assert;

/// Present in a unit exactly when the display removal has been applied.
const marker = "// Zibra graph display removed (Apache-2.0); graph computation kept.";

/// Nested `system(ShowDot) { perror(ShowDot) }` emitted by translate-c.
const shell_nested =
    "            if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {\n" ++
    "                perror(@ptrCast(@alignCast(&ShowDot)));\n" ++
    "            }\n";

/// Simpler `system(ShowDot) { perror(ShowDot) }` outside a nested condition.
const shell_simple =
    "        if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {\n" ++
    "            perror(@ptrCast(@alignCast(&ShowDot)));\n" ++
    "        }\n";

/// The `view with: !%s` hint printed next to a DOT file.
const view_line =
    "            _ = printf(\"view with: !%s\\n\", @as([*c]u8, @ptrCast(@alignCast(&ShowDot))));\n";

/// Head of the translated `popup_window` function.
const popup_head = "pub fn popup_window(arg_fnm: [*c]const u8, lnr: c_int) callconv(.c) void {";

/// Head of the function immediately after `popup_window`.
const set_ncore_head = "pub fn set_ncore(arg_n: c_int) callconv(.c) void {";

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    assert(args.len > 0);
    if (args.len != 3) return error.UsageGraphDisplayUpstreamPathGeneratedFile;
    const input = try std.fs.cwd().readFileAlloc(allocator, args[2], 64 * 1024 * 1024);
    const output = try remove_display(allocator, input, args[1]);
    try std.fs.cwd().writeFile(.{ .sub_path = args[2], .data = output });
}

/// Removes the external graph-display shell-outs for upstream unit `path`.
pub fn remove_display(
    allocator: std.mem.Allocator,
    input: []const u8,
    path: []const u8,
) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    return if (std.mem.eql(u8, path, "src/cobra_cfg.c"))
        try remove_cfg_display(allocator, input)
    else if (std.mem.eql(u8, path, "src/cobra_fcg.c"))
        try remove_fcg_display(allocator, input)
    else if (std.mem.eql(u8, path, "src/cobra_lib.c"))
        try remove_lib_popup(allocator, input)
    else
        input;
}

fn remove_cfg_display(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(input.len <= 64 * 1024 * 1024);
    try count_exact(input, shell_nested, 1);
    const replaced = try std.mem.replaceOwned(u8, allocator, input, shell_nested, "");
    return std.mem.concat(allocator, u8, &.{ marker, "\n", replaced });
}

fn remove_fcg_display(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(input.len <= 64 * 1024 * 1024);
    try count_exact(input, shell_nested, 1);
    try count_exact(input, shell_simple, 1);
    try count_exact(input, view_line, 1);
    const one = try std.mem.replaceOwned(u8, allocator, input, shell_nested, "");
    const two = try std.mem.replaceOwned(u8, allocator, one, shell_simple, "");
    const three = try std.mem.replaceOwned(u8, allocator, two, view_line, "");
    return std.mem.concat(allocator, u8, &.{ marker, "\n", three });
}

fn remove_lib_popup(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(input.len <= 64 * 1024 * 1024);
    // Neutralize popup_window so the `view` command no longer opens window.tcl.
    try count_exact(input, popup_head, 1);
    try count_exact(input, set_ncore_head, 1);
    const start = std.mem.indexOf(u8, input, popup_head) orelse return error.PreconditionChanged;
    const end = std.mem.indexOf(u8, input, set_ncore_head) orelse return error.PreconditionChanged;
    if (start >= end) return error.PreconditionChanged;
    const replacement =
        popup_head ++ "\n" ++
        "    _ = arg_fnm;\n" ++
        "    _ = lnr;\n" ++
        "}\n";
    const rebuilt = try std.mem.concat(allocator, u8, &.{
        input[0..start],
        replacement,
        input[end..],
    });
    return std.mem.concat(allocator, u8, &.{ marker, "\n", rebuilt });
}

fn count_exact(input: []const u8, needle: []const u8, expected: usize) !void {
    assert(input.len <= 64 * 1024 * 1024);
    assert(needle.len > 0);
    const found = std.mem.count(u8, input, needle);
    if (found != expected) {
        std.debug.print("graph display point: expected {d}, found {d}\n", .{ expected, found });
        return error.PreconditionChanged;
    }
}

test "cfg display removal keeps the computation and drops the shell-out" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const unit = "        _ = block();\n" ++
        "        _ = printf(\"edges %d, nodes %d, cyclomatic complexity %d\\n\"," ++
        " nr_edges, nr_nodes, (nr_edges - nr_nodes) + @as(c_int, 2));\n" ++
        "        if (((nr_nodes > @as(c_int, 0)) and (nr_edges > @as(c_int, 0)))" ++
        " and !(preserve != 0)) {\n" ++
        "            if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {\n" ++
        "                perror(@ptrCast(@alignCast(&ShowDot)));\n" ++
        "            }\n" ++
        "        }\n" ++
        "        _ = sleep(2);\n" ++
        "        _ = unlink(@ptrCast(@alignCast(&CobraDot)));\n";
    const output = try remove_display(a, unit, "src/cobra_cfg.c");
    const fixture = "edges %d, nodes %d, cyclomatic complexity";
    try std.testing.expect(std.mem.indexOf(u8, output, fixture) != null);
    const shell_site = "system(@ptrCast(@alignCast(&ShowDot)))";
    try std.testing.expect(std.mem.indexOf(u8, output, shell_site) == null);
    try std.testing.expect(std.mem.indexOf(u8, output, "_ = sleep(2);") != null);
    try std.testing.expect(std.mem.indexOf(u8, output, marker) != null);
}

test "fcg display removal keeps the computation and the file write" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const unit = "        if (nodes <= @as(c_int, 32)) {\n" ++
        "            if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {\n" ++
        "                perror(@ptrCast(@alignCast(&ShowDot)));\n" ++
        "            }\n" ++
        "            _ = sleep(1);\n" ++
        "            _ = unlink(@ptrCast(@alignCast(&CobraDot)));\n" ++
        "        } else {\n" ++
        "            _ = printf(\"wrote: %s (%d nodes, %d edges)\\n\"," ++
        " @as([*c]u8, @ptrCast(@alignCast(&CobraDot))), nodes, edges);\n" ++
        "            _ = printf(\"view with: !%s\\n\"," ++
        " @as([*c]u8, @ptrCast(@alignCast(&ShowDot))));\n" ++
        "        }\n" ++
        "    if (fd != null) {\n" ++
        "        _ = fprintf(fd, \"}\\n\");\n" ++
        "        _ = fclose(fd);\n" ++
        "        if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {\n" ++
        "            perror(@ptrCast(@alignCast(&ShowDot)));\n" ++
        "        }\n" ++
        "        _ = sleep(1);\n" ++
        "        _ = unlink(@ptrCast(@alignCast(&CobraDot)));\n" ++
        "    }\n";
    const output = try remove_display(a, unit, "src/cobra_fcg.c");
    const shell_site = "system(@ptrCast(@alignCast(&ShowDot)))";
    try std.testing.expect(std.mem.indexOf(u8, output, shell_site) == null);
    try std.testing.expect(std.mem.indexOf(u8, output, "view with") == null);
    const unlink_site = "_ = unlink(@ptrCast(@alignCast(&CobraDot)))";
    try std.testing.expect(std.mem.indexOf(u8, output, unlink_site) != null);
    try std.testing.expect(std.mem.indexOf(u8, output, "wrote: %s (%d nodes, %d edges)") != null);
}

test "lib popup shells out only when the review feature is used; it is neutralized here" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const unit = "pub fn popup_window(arg_fnm: [*c]const u8, lnr: c_int) callconv(.c) void {\n" ++
        "    var fnm = arg_fnm;\n    _ = &fnm;\n    snprintf(...);\n    system(buf);\n}\n" ++
        "pub fn set_ncore(arg_n: c_int) callconv(.c) void {\n    var n = arg_n;\n}\n";
    const output = try remove_display(a, unit, "src/cobra_lib.c");
    try std.testing.expect(std.mem.indexOf(u8, output, "_ = arg_fnm;") != null);
    try std.testing.expect(std.mem.indexOf(u8, output, "system(buf)") == null);
    try std.testing.expect(std.mem.indexOf(u8, output, "pub fn set_ncore") != null);
    try std.testing.expect(std.mem.indexOf(u8, output, marker) != null);
}
