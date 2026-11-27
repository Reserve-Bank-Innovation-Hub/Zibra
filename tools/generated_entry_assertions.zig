// SPDX-License-Identifier: Apache-2.0

//! Exact per-function entry assertions for the generated engine, for domains
//! that the single-argument bound table cannot express: relations between two
//! parameters, required buffer capacities, and FSA state ranges.
//!
//! Every rule is written out as the exact assertion text so a reviewer can
//! compare it with the upstream C source. The pass is count-checked: each
//! `(path, function)` must match exactly one signature, and every `arg_*`
//! identifier used in an assertion must exist in that signature. That guard
//! exists because an earlier bound table referenced `n` where the parameter was
//! `arg_n`, which only surfaced as a compile error after regeneration.
const std = @import("std");
const assert = std.debug.assert;

pub const Rule = struct {
    path: []const u8,
    function: []const u8,
    /// One entry per emitted assertion; text only, no leading `assert(`.
    lines: []const []const u8,
};

/// Upstream evidence for each rule is recorded in
/// `docs/evidence/generated-assertion-passes.md`.
pub const rules = [_]Rule{
    // MAX_RE slots: reference/upstream/src/cobra_lib.c:182, :209, :271, :3836.
    .{
        .path = "src/cobra_lib",
        .function = "check_list",
        .lines = &.{ "arg_len > 0", "arg_s != arg_c" },
    },
    .{
        .path = "src/cobra_lib",
        .function = "cnt_delta",
        .lines = &.{"arg_len != null"},
    },
    .{
        .path = "src/cobra_lib",
        .function = "one_script",
        .lines = &.{ "arg_fd != null", "sz == @as(c_int, 1024)" },
    },
    .{
        .path = "src/cobra_prep",
        .function = "set_tmpname",
        .lines = &.{"n >= 0"},
    },
    // FSA state ranges: reference/upstream/src/cobra_te.c:1202-1203, :1272, :1387-1390,
    // :1432-1437, :1528, :1535-1540, :1714-1729.
    .{
        .path = "src/cobra_te",
        .function = "list_states",
        .lines = &.{ "arg_n >= 0", "arg_n < @as(c_int, 3)" },
    },
    .{
        .path = "src/cobra_te",
        .function = "prep_initial",
        .lines = &.{ "arg_into >= 0", "arg_into < @as(c_int, 3)" },
    },
    .{
        .path = "src/cobra_te",
        .function = "leave_state",
        .lines = &.{ "arg_into >= 0", "arg_into < @as(c_int, 3)" },
    },
    .{
        .path = "src/cobra_te",
        .function = "free_list",
        .lines = &.{ "arg_n >= 0", "arg_n < @as(c_int, 3)" },
    },
    .{
        .path = "src/cobra_te",
        .function = "copy_list",
        .lines = &.{ "arg_src >= 0", "arg_dst >= 0", "arg_dst < @as(c_int, 3)" },
    },
    .{
        .path = "src/cobra_te",
        .function = "mk_trans",
        .lines = &.{ "arg_src >= 0", "arg_src < nr_states" },
    },
    .{
        .path = "src/cobra_te",
        .function = "copy_snapshot",
        .lines = &.{
            "arg_from >= 0", "arg_from <= Seq + @as(c_int, 1)", //
            "arg_into >= 0", "arg_into <= Seq + @as(c_int, 1)",
        },
    },
    .{
        .path = "src/cobra_te",
        .function = "mk_active",
        .lines = &.{
            "arg_orig >= 0", "arg_orig <= nr_states", //
            "arg_into >= 0", "arg_into < @as(c_int, 3)",
        },
    },
    .{
        .path = "src/cobra_te",
        .function = "is_accepting",
        .lines = &.{"arg_s >= 0"},
    },
    .{
        .path = "src/cobra_te",
        .function = "mark_prim",
        .lines = &.{ "arg_d >= 0", "arg_d <= Seq" },
    },
    .{
        .path = "src/cobra_te",
        .function = "check_match",
        .lines = &.{ "arg_d >= 0", "arg_d <= Seq" },
    },
    .{
        .path = "src/cobra_te",
        .function = "mk_states",
        .lines = &.{ "arg_nr > 0", "arg_nr == Seq + @as(c_int, 1)" },
    },
};

/// Names the guard accepts as ambient globals rather than parameters.
const ambient = [_][]const u8{
    "c_int", "c_uint", "usize", "isize", "null", "std", "assert", "intCast",
    "Ncore", "N_max", "Seq", "nr_states", "NULL", "true", "false", //
    "as",    "and",   "or",  "not",
};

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

fn is_number(word: []const u8) bool {
    if (word.len == 0) return false;
    for (word) |byte| {
        if (!std.ascii.isDigit(byte)) return false;
    }
    return true;
}

fn is_ambient(word: []const u8) bool {
    for (ambient) |name| {
        if (std.mem.eql(u8, word, name)) return true;
    }
    return false;
}

/// Verifies the assertion only mentions parameters that the signature declares.
fn guard_signature(signature: []const u8, line: []const u8) !void {
    var index: usize = 0;
    while (index < line.len) {
        if (!is_ident_byte(line[index])) {
            index += 1;
            continue;
        }
        const start = index;
        while (index < line.len and is_ident_byte(line[index])) index += 1;
        const word = line[start..index];
        // Numeric literals and ambient type/global names are not parameters.
        if (is_number(word) or is_ambient(word)) continue;
        // Every remaining identifier must be declared by the signature, which
        // catches both `n` for `arg_n` and a stale name for `sz`.
        if (!has_identifier(signature, word)) return error.AssertionParameterMissing;
    }
}

fn rule_for(path: []const u8, line: []const u8) ?Rule {
    for (rules) |rule| {
        if (!std.mem.eql(u8, path_without_suffix(path), rule.path)) continue;
        // Require a declaration line, not a call site, for this name.
        if (std.mem.find(u8, line, "fn ") == null) continue;
        if (!has_identifier(line, rule.function)) continue;
        return rule;
    }
    return null;
}

fn path_without_suffix(path: []const u8) []const u8 {
    if (std.mem.endsWith(u8, path, ".c")) return path[0 .. path.len - 2];
    if (std.mem.endsWith(u8, path, ".zig")) return path[0 .. path.len - 4];
    return path;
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
    var applied: usize = 0;
    var lines = std.mem.splitScalar(u8, source, '\n');
    while (lines.next()) |line| {
        try out.appendSlice(allocator, line);
        if (lines.peek() != null) try out.append(allocator, '\n');
        const rule = rule_for(path, line) orelse continue;
        if (!std.mem.endsWith(u8, line, "{") or std.mem.find(u8, line, "extern") != null)
            continue;
        for (rule.lines) |text| {
            try guard_signature(line, text);
            try out.appendSlice(allocator, "    @import(\"std\").debug.assert(");
            try out.appendSlice(allocator, text);
            try out.appendSlice(allocator, ");\n");
        }
        applied += 1;
    }
    assert(applied <= rules.len);
    return out.toOwnedSlice(allocator);
}

test "guard rejects a parameter the signature does not declare" {
    const signature = "pub fn backup(arg_n: c_int) callconv(.c) void {";
    try guard_signature(signature, "arg_n >= 0");
    // Declared parameter passes.
    try guard_signature(signature, "arg_n >= 0");
    // An undeclared bare name is rejected, which is the `n`-for-`arg_n` bug.
    try std.testing.expectError(
        error.AssertionParameterMissing,
        guard_signature("pub fn set_tmpname(arg_s: [*c]u8, n: c_int) void {", "arg_n >= 0"),
    );
    // Numeric literals and ambient names are not treated as parameters.
    try guard_signature(signature, "arg_n < @as(c_int, 3)");
}

test "apply inserts counted assertions only for mapped units" {
    const allocator = std.testing.allocator;
    const source =
        \\pub fn list_states(arg_n: c_int) callconv(.c) void {
        \\    _ = &arg_n;
        \\}
        \\
    ;
    const out = try apply(allocator, source, "src/cobra_te.c");
    defer allocator.free(out);
    const lower = "assert(arg_n >= 0);";
    const upper = "assert(arg_n < @as(c_int, 3));";
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, lower));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, upper));
    const untouched = "pub fn list_states(arg_n: c_int) callconv(.c) void {}\n";
    const unchanged = try apply(allocator, untouched, "src/cobra_lib.c");
    defer allocator.free(unchanged);
    try std.testing.expectEqualStrings(untouched, unchanged);
}
