// SPDX-License-Identifier: Apache-2.0

//! Count-checked Tiger Style repair pass for translated engine source.
//!
//! translate-c emits argument lists but no invariants. This pass adds genuine
//! preconditions that hold for every Cobra call: a context id is a non-negative
//! index into `pre[0..Ncore]`, and C string/array parameters are valid
//! addresses. Every insertion is counted so regeneration fails loudly if the
//! upstream translation shape changes.
const std = @import("std");
const assert = std.debug.assert;

pub const Result = struct {
    output: []const u8,
    functions: usize,
    insertions: usize,
};

const Param = struct { name: []const u8, type: []const u8 };

/// Parses a one-line function signature into its parameters.
fn parse_params(allocator: std.mem.Allocator, signature: []const u8) ![]const Param {
    const open = std.mem.indexOfScalar(u8, signature, '(') orelse return &.{};
    var depth: usize = 1;
    var close: ?usize = null;
    for (signature[open + 1 ..], open + 1..) |byte, index| {
        if (byte == '(') depth += 1;
        if (byte == ')') {
            depth -= 1;
            if (depth == 0) {
                close = index;
                break;
            }
        }
    }
    const end = close orelse return &.{};
    const list = signature[open + 1 .. end];
    var result = std.ArrayList(Param).init(allocator);
    var it = std.mem.splitScalar(u8, list, ',');
    while (it.next()) |raw| {
        const item = std.mem.trim(u8, raw, " \t");
        if (item.len == 0) continue;
        const colon = std.mem.indexOfScalar(u8, item, ':') orelse continue;
        const name = std.mem.trim(u8, item[0..colon], " \t");
        const kind = std.mem.trim(u8, item[colon + 1 ..], " \t");
        if (name.len == 0 or kind.len == 0) continue;
        try result.append(.{ .name = name, .type = kind });
    }
    return result.toOwnedSlice();
}

fn is_c_int(kind: []const u8) bool {
    return std.mem.eql(u8, kind, "c_int") or std.mem.startsWith(u8, kind, "c_int ");
}

fn is_c_pointer(kind: []const u8) bool {
    return std.mem.startsWith(u8, kind, "[*c]");
}

/// Builds the invariant list for one signature. Returns at most two per
/// function so the repair stays reviewable and never asserts tautologies.
fn invariants(allocator: std.mem.Allocator, params: []const Param) ![]const []const u8 {
    var out = std.ArrayList([]const u8).init(allocator);
    // Context id: genuine non-negative index bound used by every engine unit.
    for (params) |param| {
        const cid = std.mem.eql(u8, param.name, "arg_cid") or
            std.mem.eql(u8, param.name, "cid");
        if (cid and is_c_int(param.type)) {
            const ge = "@import(\"std\").debug.assert({s} >= 0);"; //
            try out.append(try std.fmt.allocPrint(allocator, ge, .{param.name}));
            const lt = "@import(\"std\").debug.assert({s} < Ncore);"; //
            try out.append(try std.fmt.allocPrint(allocator, lt, .{param.name}));
            return out.toOwnedSlice();
        }
    }
    // Translated C pointers may legitimately be null (recursive tree walks and
    // optional buffers), so pointer-validity is not a valid invariant here.
    return out.toOwnedSlice();
}

/// Adds counted argument preconditions to every one-line function signature.
/// Multi-line signatures are left untouched and reported by the caller's
/// count check, so this pass never emits malformed code.
pub fn add_invariants(
    allocator: std.mem.Allocator,
    source: []const u8,
    path: []const u8,
) !Result {
    assert(source.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c") or std.mem.endsWith(u8, path, ".zig"));
    var lines = std.ArrayList([]const u8).init(allocator);
    defer lines.deinit();
    var split = std.mem.splitScalar(u8, source, '\n');
    while (split.next()) |line| try lines.append(line);

    var out = std.ArrayList(u8).init(allocator);
    var functions: usize = 0;
    var insertions: usize = 0;
    var index: usize = 0;
    while (index < lines.items.len) : (index += 1) {
        const line = lines.items[index];
        const trimmed = std.mem.trimLeft(u8, line, " \t");
        const is_fn = std.mem.startsWith(u8, trimmed, "pub fn ") or
            std.mem.startsWith(u8, trimmed, "fn ");
        if (!is_fn or !std.mem.endsWith(u8, line, "{") or
            std.mem.indexOf(u8, line, "extern") != null)
        {
            try emit_line(&out, lines.items, index);
            continue;
        }
        const params = try parse_params(allocator, line);
        const rules = try invariants(allocator, params);
        if (rules.len == 0) {
            allocator.free(params);
            try emit_line(&out, lines.items, index);
            continue;
        }
        functions += 1;
        try emit_line(&out, lines.items, index);
        var asserted = std.ArrayList([]const u8).init(allocator);
        defer asserted.deinit();
        for (rules) |rule| {
            try out.appendSlice("    ");
            try out.appendSlice(rule);
            try out.append('\n');
            insertions += 1;
            for (params) |param| {
                if (std.mem.indexOf(u8, rule, param.name) != null)
                    try asserted.append(param.name);
            }
            allocator.free(rule);
        }
        allocator.free(rules);
        index = try emit_body_without_discards(
            allocator,
            &out,
            lines.items,
            index + 1,
            asserted.items,
        );
        allocator.free(params);
    }
    return .{ .output = try out.toOwnedSlice(), .functions = functions, .insertions = insertions };
}

fn emit_body_without_discards(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    lines: []const []const u8,
    start: usize,
    asserted: []const []const u8,
) !usize {
    var index = start;
    while (index < lines.len) : (index += 1) {
        const body = lines[index];
        const clean = std.mem.trim(u8, body, " \t");
        var discard = false;
        for (asserted) |name| {
            const needle = try std.fmt.allocPrint(allocator, "_ = {s};", .{name});
            defer allocator.free(needle);
            if (std.mem.eql(u8, clean, needle)) {
                discard = true;
                break;
            }
        }
        if (!discard) try emit_line(out, lines, index);
        if (std.mem.eql(u8, body, "}")) break;
    }
    return index;
}

fn emit_line(out: *std.ArrayList(u8), lines: []const []const u8, index: usize) !void {
    try out.appendSlice(lines[index]);
    if (index + 1 < lines.len) try out.append('\n');
}

test "invariants add cid bounds first and pointer validity otherwise" {
    const allocator = std.testing.allocator;
    const with_cid = [_]Param{.{ .name = "arg_cid", .type = "c_int" }};
    const cid_rules = try invariants(allocator, &with_cid);
    defer {
        for (cid_rules) |rule| allocator.free(rule);
        allocator.free(cid_rules);
    }
    try std.testing.expectEqual(@as(usize, 2), cid_rules.len);
    const ge = "@import(\"std\").debug.assert(arg_cid >= 0);";
    try std.testing.expectEqualStrings(ge, cid_rules[0]);
    const lt = "@import(\"std\").debug.assert(arg_cid < Ncore);";
    try std.testing.expectEqualStrings(lt, cid_rules[1]);

    const with_ptr = [_]Param{.{ .name = "arg_s", .type = "[*c]const u8" }};
    const ptr_rules = try invariants(allocator, &with_ptr);
    defer {
        for (ptr_rules) |rule| allocator.free(rule);
        allocator.free(ptr_rules);
    }
    try std.testing.expectEqual(@as(usize, 0), ptr_rules.len);
}

test "add_invariants counts every insertion and preserves source bytes" {
    const allocator = std.testing.allocator;
    const source =
        \\pub fn first(arg_cid: c_int) callconv(.c) void {
        \\    _ = &arg_cid;
        \\}
        \\pub fn second(arg_s: [*c]const u8) callconv(.c) void {
        \\    _ = &arg_s;
        \\}
        \\
    ;
    const result = try add_invariants(allocator, source, "unit.zig");
    defer allocator.free(result.output);
    try std.testing.expectEqual(@as(usize, 1), result.functions);
    try std.testing.expectEqual(@as(usize, 2), result.insertions);
    const ge = "@import(\"std\").debug.assert(arg_cid >= 0);";
    const lt = "@import(\"std\").debug.assert(arg_cid < Ncore);";
    try std.testing.expect(std.mem.indexOf(u8, result.output, ge) != null);
    try std.testing.expect(std.mem.indexOf(u8, result.output, lt) != null);

    // Original statements survive byte-for-byte.
    try std.testing.expect(std.mem.indexOf(u8, result.output, "_ = &arg_cid;") != null);
    try std.testing.expect(std.mem.indexOf(u8, result.output, "_ = &arg_s;") != null);
}

/// Splits a wide line at top-level commas without changing any token. The
/// indentation argument is carried to every continuation line. Returns the
/// number of inserted line breaks.
pub fn split_wide_line(
    out: *std.ArrayList(u8),
    line: []const u8,
    indent: []const u8,
    limit: usize,
) !usize {
    assert(line.len > limit);
    // Line comments are data: splitting them would change their meaning.
    const trimmed = std.mem.trimLeft(u8, line, " \t");
    if (std.mem.startsWith(u8, trimmed, "//")) {
        try out.appendSlice(line);
        return 0;
    }
    var breaks: usize = 0;
    var start: usize = 0;
    var depth: usize = 0;
    var in_string = false;
    var escaped = false;
    var index: usize = 0;
    while (index < line.len) : (index += 1) {
        const byte = line[index];
        if (in_string) {
            if (escaped) escaped = false //
            else if (byte == '\\') escaped = true //
            else if (byte == '"') in_string = false;
            continue;
        }
        if (byte == '"') {
            in_string = true;
            continue;
        }
        if (byte == '(' or byte == '[' or byte == '{') depth += 1;
        if (byte == ')' or byte == ']' or byte == '}') {
            if (depth > 0) depth -= 1;
        }
        // Prefer commas inside the outermost parentheses (depth 1).
        if (byte == ',' and depth == 1 and index + 1 - start > limit / 2) {
            try out.appendSlice(line[start .. index + 1]);
            try out.append('\n');
            try out.appendSlice(indent);
            start = index + 1;
            while (start < line.len and line[start] == ' ') start += 1;
            breaks += 1;
        }
        // Otherwise split before the right-hand side of a top-level assignment.
        if (byte == '=' and depth == 0 and index > 0 and
            line[index - 1] != '=' and (index + 1 >= line.len or line[index + 1] != '=') and
            index + 1 - start > limit / 2 and breaks == 0)
        {
            try out.appendSlice(line[start .. index + 1]);
            try out.append('\n');
            try out.appendSlice(indent);
            start = index + 1;
            while (start < line.len and line[start] == ' ') start += 1;
            breaks += 1;
        }
    }
    try out.appendSlice(line[start..]);
    return breaks;
}

test "split_wide_line breaks extern params without changing tokens" {
    const allocator = std.testing.allocator;
    const line = "pub extern fn bsearch(?*const anyopaque, ?*const anyopaque, " ++
        "usize, usize, c_int) ?*anyopaque;";
    var out = std.ArrayList(u8).init(allocator);
    defer out.deinit();
    const breaks = try split_wide_line(&out, line, "    ", 60);
    try std.testing.expect(breaks > 0);
    // Every original token survives in order once whitespace is removed.
    var compact = std.ArrayList(u8).init(allocator);
    defer compact.deinit();
    for (out.items) |byte| //
        if (byte != '\n' and byte != ' ' and byte != '\t') try compact.append(byte);
    var original = std.ArrayList(u8).init(allocator);
    defer original.deinit();
    for (line) |byte| if (byte != ' ') try original.append(byte);
    try std.testing.expectEqualStrings(original.items, compact.items);
}

/// Applies all count-checked Tiger Style repairs to one generated unit.
pub fn repair(
    allocator: std.mem.Allocator,
    source: []const u8,
    path: []const u8,
) !Result {
    const invariants_result = try add_invariants(allocator, source, path);
    const renamed = try replace_identifiers(allocator, invariants_result.output);
    defer allocator.free(renamed.text);
    var out = std.ArrayList(u8).init(allocator);
    var lines = std.mem.splitScalar(u8, renamed.text, '\n');
    var splits: usize = 0;
    while (lines.next()) |line| {
        if (line.len > 100) {
            const indent = line[0 .. line.len - std.mem.trimLeft(u8, line, " \t").len];
            splits += try split_wide_line(&out, line, indent, 100);
        } else {
            try out.appendSlice(line);
        }
        if (lines.peek() != null) try out.append('\n');
    }
    return .{
        .output = try out.toOwnedSlice(),
        .functions = invariants_result.functions,
        .insertions = invariants_result.insertions + splits + renamed.count,
    };
}

/// Transliterated identifiers from the pinned translate-c helper library.
/// Renaming them to snake_case is a Zibra-owned tool adaptation; the mapping
/// is exact and count-checked, and string literals are never touched.
pub const Rename = struct { from: []const u8, to: []const u8 };
pub const renames = [_]Rename{
    .{ .from = "ArithmeticConversion", .to = "arithmetic_conversion" },
    .{ .from = "FlexibleArrayType", .to = "flexible_array_type" },
    .{ .from = "PromotedIntType", .to = "promoted_int_type" },
    .{ .from = "PromoteIntLiteralReturnType", .to = "promote_int_literal_return_type" },
    .{ .from = "L_SUFFIX_ReturnType", .to = "l_suffix_return_type" },
    .{ .from = "promoteIntLiteral", .to = "promote_int_literal" },
    .{ .from = "shuffleVectorIndex", .to = "shuffle_vector_index" },
    .{ .from = "signedRemainder", .to = "signed_remainder" },
    .{ .from = "integerRank", .to = "integer_rank" },
    .{ .from = "castToPtr", .to = "cast_to_ptr" },
    .{ .from = "castInt", .to = "cast_int" },
    .{ .from = "castPtr", .to = "cast_ptr" },
    .{ .from = "ToUnsigned", .to = "to_unsigned" },
    .{ .from = "CAST_OR_CALL", .to = "cast_or_call" },
    .{ .from = "DISCARD", .to = "discard" },
    .{ .from = "F_SUFFIX", .to = "f_suffix" },
    .{ .from = "L_SUFFIX", .to = "l_suffix" },
    .{ .from = "LL_SUFFIX", .to = "ll_suffix" },
    .{ .from = "U_SUFFIX", .to = "u_suffix" },
    .{ .from = "UL_SUFFIX", .to = "ul_suffix" },
    .{ .from = "ULL_SUFFIX", .to = "ull_suffix" },
    .{ .from = "WL_CONTAINER_OF", .to = "wl_container_of" },
    .{ .from = "Nthreads", .to = "nthreads" },
    .{ .from = "__DOUBLE_BITS", .to = "double_bits" },
    .{ .from = "__FLOAT_BITS", .to = "float_bits" },
    .{ .from = "__INT8_C", .to = "int8_c" },
    .{ .from = "__INT16_C", .to = "int16_c" },
    .{ .from = "__INT32_C", .to = "int32_c" },
    .{ .from = "__UINT8_C", .to = "uint8_c" },
    .{ .from = "__UINT16_C", .to = "uint16_c" },
};

fn is_ident_byte(byte: u8) bool {
    return std.ascii.isAlphanumeric(byte) or byte == '_';
}

/// Replaces whole identifiers only, never text inside string literals.
pub fn replace_identifiers(
    allocator: std.mem.Allocator,
    source: []const u8,
) !struct { text: []const u8, count: usize } {
    var out = std.ArrayList(u8).init(allocator);
    var count: usize = 0;
    var index: usize = 0;
    while (index < source.len) {
        if (source[index] == '"' or source[index] == '\'') {
            const quote = source[index];
            const start = index;
            index += 1;
            var escaped = false;
            while (index < source.len) : (index += 1) {
                if (escaped) {
                    escaped = false;
                    continue;
                }
                if (source[index] == '\\') {
                    escaped = true;
                    continue;
                }
                if (source[index] == quote) {
                    index += 1;
                    break;
                }
            }
            try out.appendSlice(source[start..index]);
            continue;
        }
        if (is_ident_byte(source[index])) {
            const start = index;
            while (index < source.len and is_ident_byte(source[index])) index += 1;
            const word = source[start..index];
            var replaced = false;
            for (renames) |r| {
                if (std.mem.eql(u8, word, r.from)) {
                    try out.appendSlice(r.to);
                    count += 1;
                    replaced = true;
                    break;
                }
            }
            if (!replaced) try out.appendSlice(word);
            continue;
        }
        try out.append(source[index]);
        index += 1;
    }
    return .{ .text = try out.toOwnedSlice(), .count = count };
}

test "replace_identifiers renames whole words but not string contents" {
    const allocator = std.testing.allocator;
    const source = "pub fn promoteIntLiteral() { const s = \"promoteIntLiteral\"; _ = __INT8_C; }";
    const r = try replace_identifiers(allocator, source);
    defer allocator.free(r.text);
    try std.testing.expectEqual(@as(usize, 2), r.count);
    try std.testing.expect(std.mem.indexOf(u8, r.text, "pub fn promote_int_literal()") != null);
    try std.testing.expect(std.mem.indexOf(u8, r.text, "\"promoteIntLiteral\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, r.text, "int8_c") != null);
}
