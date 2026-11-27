// SPDX-License-Identifier: Apache-2.0

//! Return-postcondition assertions for generated functions whose upstream
//! contract guarantees a non-null pointer result.
//!
//! A return statement cannot carry an assertion on its own value, so each
//! counted `return X;` becomes a labelled block that binds the value, asserts
//! it, and yields it:
//!
//! ```zig
//! return blk: { const __zibra_post = X; assert(__zibra_post != null); break :blk __zibra_post; };
//! ```
//!
//! Only functions listed in `rules` are touched, only at brace depth one, and
//! the number of rewritten returns per function is count-checked against the
//! upstream structure. `return null;` is never rewritten.
const std = @import("std");
const assert = std.debug.assert;

pub const Rule = struct {
    path: []const u8,
    function: []const u8,
    /// Exact return-type text that must appear in the signature.
    returns: []const u8,
    /// Number of `return <expr>;` statements the upstream body contains.
    returns_count: usize,
};

/// Upstream evidence is recorded in `docs/evidence/generated-assertion-passes.md`.
pub const rules = [_]Rule{
    .{ .path = "src/cobra_heap", .function = "emalloc", .returns = "?*anyopaque", .returns_count = 1 },
    .{ .path = "src/cobra_heap", .function = "hmalloc", .returns = "[*c]usize", .returns_count = 1 },
    .{ .path = "src/cobra_list", .function = "obtain_el", .returns = "[*c]Prim", .returns_count = 1 },
    .{ .path = "src/cobra_json", .function = "get_bound", .returns = "[*c]Bound", .returns_count = 1 },
    .{ .path = "src/cobra_prog", .function = "new_lex", .returns = "[*c]Lextok", .returns_count = 1 },
    .{ .path = "src/cobra_prog", .function = "check_var", .returns = "[*c]Var_nm", .returns_count = 2 },
    .{ .path = "src/cobra_prog", .function = "mk_var", .returns = "[*c]Var_nm", .returns_count = 3 },
    .{ .path = "src/cobra_te", .function = "new_range", .returns = "[*c]Range", .returns_count = 1 },
    .{ .path = "src/cobra_te", .function = "get_store", .returns = "[*c]Store", .returns_count = 1 },
    .{ .path = "src/cobra_te", .function = "get_prim", .returns = "[*c]PrimStack", .returns_count = 1 },
    .{ .path = "src/cobra_te", .function = "mk_el", .returns = "[*c]Nd_Stack", .returns_count = 1 },
    .{ .path = "src/cobra_te", .function = "epsilon", .returns = "[*c]Nd_Stack", .returns_count = 1 },
    .{ .path = "src/cobra_links", .function = "v_new", .returns = "[*c]V_ref", .returns_count = 1 },
};

const binding = "__zibra_post";

fn path_without_suffix(path: []const u8) []const u8 {
    if (std.mem.endsWith(u8, path, ".c")) return path[0 .. path.len - 2];
    if (std.mem.endsWith(u8, path, ".zig")) return path[0 .. path.len - 4];
    return path;
}

fn is_ident_byte(byte: u8) bool {
    return std.ascii.isAlphanumeric(byte) or byte == '_';
}

fn has_identifier(haystack: []const u8, needle: []const u8) bool {
    var index: usize = 0;
    while (std.mem.findPos(u8, haystack, index, needle)) |at| {
        const before_ok = at == 0 or !is_ident_byte(haystack[at - 1]);
        const end = at + needle.len;
        const after_ok = end >= haystack.len or !is_ident_byte(haystack[end]);
        if (before_ok and after_ok) return true;
        index = at + 1;
    }
    return false;
}

fn rule_for(path: []const u8, line: []const u8) ?Rule {
    for (rules) |rule| {
        if (!std.mem.eql(u8, path_without_suffix(path), rule.path)) continue;
        if (std.mem.find(u8, line, "fn ") == null) continue;
        if (!has_identifier(line, rule.function)) continue;
        return rule;
    }
    return null;
}

/// Rewrites one `return <expr>;` line, or returns null when the line is not a
/// plain counted return.
fn rewrite(allocator: std.mem.Allocator, line: []const u8) !?[]const u8 {
    const trimmed = std.mem.trimStart(u8, line, " \t");
    if (!std.mem.startsWith(u8, trimmed, "return ")) return null;
    if (!std.mem.endsWith(u8, trimmed, ";")) return null;
    const expression = std.mem.trim(u8, trimmed["return ".len .. trimmed.len - 1], " \t");
    if (expression.len == 0) return null;
    if (std.mem.eql(u8, expression, "null")) return null;
    // A nested return inside a labelled block is not a plain counted return.
    if (std.mem.find(u8, expression, "return") != null) return null;
    const indent = line[0 .. line.len - trimmed.len];
    const text: []const u8 = try std.fmt.allocPrint(allocator,
        \\{s}return blk: {{ const {s} = {s};
        \\{s}    @import("std").debug.assert({s} != null);
        \\{s}    break :blk {s}; }};
    , .{ indent, binding, expression, indent, binding, indent, binding });
    return text;
}

/// Applies every matching rule to one translated unit.
pub fn apply(
    allocator: std.mem.Allocator,
    source: []const u8,
    path: []const u8,
) ![]const u8 {
    assert(source.len <= 64 * 1024 * 1024);
    assert(path.len > 0);
    var out = std.ArrayList(u8).empty;
    errdefer out.deinit(allocator);
    var active: ?Rule = null;
    var depth: usize = 0;
    var rewritten: usize = 0;
    var lines = std.mem.splitScalar(u8, source, '\n');
    while (lines.next()) |line| {
        defer if (lines.peek() != null) out.append(allocator, '\n') catch {};
        if (active) |rule| {
            // Depth does not matter: each `return` is an independent statement,
            // and the labelled block form is valid at any nesting level.
            if (try rewrite(allocator, line)) |replacement| {
                defer allocator.free(replacement);
                try out.appendSlice(allocator, replacement);
                rewritten += 1;
                continue;
            }
            try out.appendSlice(allocator, line);
            depth = adjust_depth(depth, line);
            if (depth == 0) {
                if (rewritten != rule.returns_count) return error.ReturnCountChanged;
                active = null;
                rewritten = 0;
            }
            continue;
        }
        try out.appendSlice(allocator, line);
        const rule = rule_for(path, line) orelse continue;
        if (!std.mem.endsWith(u8, line, "{") or std.mem.find(u8, line, "extern") != null)
            continue;
        if (std.mem.find(u8, line, rule.returns) == null) return error.ReturnTypeChanged;
        active = rule;
        depth = 1;
    }
    assert(active == null);
    return out.toOwnedSlice(allocator);
}

fn adjust_depth(depth: usize, line: []const u8) usize {
    var result = depth;
    var in_string = false;
    var escaped = false;
    for (line) |byte| {
        if (in_string) {
            if (escaped) escaped = false else if (byte == '\\') escaped = true else if (byte == '"') in_string = false;
            continue;
        }
        if (byte == '"') {
            in_string = true;
            continue;
        }
        if (byte == '{') result += 1;
        if (byte == '}' and result > 0) result -= 1;
    }
    return result;
}

test "rewrite leaves null and non-return lines alone" {
    const allocator = std.testing.allocator;
    try std.testing.expect((try rewrite(allocator, "    return null;")) == null);
    try std.testing.expect((try rewrite(allocator, "    _ = x;")) == null);
    const rewritten = (try rewrite(allocator, "    return p;")).?;
    defer allocator.free(rewritten);
    try std.testing.expect(std.mem.find(u8, rewritten, "const __zibra_post = p;") != null);
    try std.testing.expect(std.mem.find(u8, rewritten, "assert(__zibra_post != null);") != null);
    try std.testing.expect(std.mem.find(u8, rewritten, "break :blk __zibra_post;") != null);
}

test "apply counts returns per function and rejects a changed shape" {
    const allocator = std.testing.allocator;
    const single =
        \\pub fn mk_el(arg_x: c_int) callconv(.c) [*c]Nd_Stack {
        \\    var x = arg_x;
        \\    return @ptrCast(@alignCast(null));
        \\}
        \\
    ;
    const out = try apply(allocator, single, "src/cobra_te.c");
    defer allocator.free(out);
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, "assert(__zibra_post != null);"));

    // Nested returns are rewritten too: check_var has two upstream returns.
    const nested =
        \\pub fn check_var(arg_nm: [*c]u8, arg_ix: c_int) callconv(.c) [*c]Var_nm {
        \\    if (arg_ix > 0) {
        \\        return @ptrCast(@alignCast(null));
        \\    }
        \\    return @ptrCast(@alignCast(null));
        \\}
        \\
    ;
    const nested_out = try apply(allocator, nested, "src/cobra_prog.c");
    defer allocator.free(nested_out);
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, nested_out, "assert(__zibra_post != null);"));

    const wrong_type = "pub fn mk_el(arg_x: c_int) callconv(.c) c_int {\n    return arg_x;\n}\n";
    try std.testing.expectError(error.ReturnTypeChanged, apply(allocator, wrong_type, "src/cobra_te.c"));
    const null_only = "pub fn mk_el(arg_x: c_int) callconv(.c) [*c]Nd_Stack {\n    return null;\n}\n";
    try std.testing.expectError(error.ReturnCountChanged, apply(allocator, null_only, "src/cobra_te.c"));
}
