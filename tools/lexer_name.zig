// SPDX-License-Identifier: Apache-2.0

//! Splits the pinned lexer `name` translation before control-flow lowering.
//! The complete platform-specific source span must match exactly. The public
//! wrapper retains both C assertions, buffer initialization and termination.
const std = @import("std");
const assert = std.debug.assert;

pub const Platform = enum { linux, macos, windows };
pub const Result = struct { output: []const u8, replacements: usize };
const Split = struct { wrapper: []const u8, helpers: []const u8 };

const Variant = struct {
    prologue: []const u8,
    bounds_assert: []const u8,
    clear: []const u8,
    length_assert: []const u8,
    directive_format: []const u8,
};

const source_template = @embedFile("lexer_name_source.txt");
const n_declaration = "    var n: c_int = undefined;\n    _ = &n;\n";
const m_declaration = "    var m: c_int = undefined;\n    _ = &m;\n";
const scan_start = "    {\n        m = append_char(c, 0, cid);\n";
const preprocessing_start =
    "    if (@as(c_int, pre[@bitCast(@as(isize, @intCast(cid)))].lex_preprocessing)" ++
    " == @as(c_int, 1)) {\n";
const preprocessing_return = "        return;\n    }\n";
const classification_start = "    {\n        n = 0;\n";
const name_termination =
    "        pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext" ++
    "[@bitCast(@as(isize, @intCast(m)))] = '\\x00';\n";

const unix_prologue =
    "pub fn name(arg_c: c_int, arg_cid: c_int) callconv(.c) void {\n" ++
    "    var c = arg_c;\n    _ = &c;\n" ++
    "    var cid = arg_cid;\n    _ = &cid;\n" ++
    "    const static_local___func__ = struct {\n" ++
    "        const __func__: [4:0]u8 = \"name\".*;\n" ++
    "    };\n    _ = &static_local___func__;\n";
const windows_prologue =
    "pub fn name(arg_c: c_int, arg_cid: c_int) callconv(.c) void {\n" ++
    "    var c = arg_c;\n    _ = &c;\n" ++
    "    var cid = arg_cid;\n    _ = &cid;\n";

const linux_bounds =
    "    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {\n" ++
    "        __assert_fail(\"cid >= 0 && cid < Ncore\", " ++
    "\"reference/upstream/src/cobra_lex.c\", 661, " ++
    "@ptrCast(@alignCast(&static_local___func__.__func__)));\n" ++
    "        break :blk 0;\n    }) != 0);\n";
const linux_clear =
    "    _ = strcpy(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))]" ++
    ".lex_yytext)), \"\");\n";
const linux_length =
    "        _ = (m < @as(c_int, 2048)) or ((blk: {\n" ++
    "            __assert_fail(\"m < MAXYYTEXT\", \"reference/upstream/src/cobra_lex.c\", 678, " ++
    "@ptrCast(@alignCast(&static_local___func__.__func__)));\n" ++
    "            break :blk 0;\n        }) != 0);\n";
const linux_format =
    "            _ = snprintf(@ptrCast(@alignCast(&buf)), @sizeOf(@TypeOf(buf)), " ++
    "\"#%s\", @as([*c]u8, @ptrCast(@alignCast(&pre[@bitCast(@as(isize, " ++
    "@intCast(cid)))].lex_yytext))));\n";

const darwin_bounds =
    "    if (__builtin.expect(@as(c_long, @intFromBool(!((cid >= @as(c_int, 0)) " ++
    "and (cid < Ncore)))), @as(c_long, 0)) != 0) {\n" ++
    "        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), " ++
    "\"cobra_lex.c\", 661, \"cid >= 0 && cid < Ncore\");\n" ++
    "    } else _ = @as(c_int, 0);\n";
const darwin_clear =
    "    _ = __strcpy_chk(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))]" ++
    ".lex_yytext)), \"\", __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, " ++
    "@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext))))), " ++
    "if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));\n";
const darwin_length =
    "        if (__builtin.expect(@as(c_long, @intFromBool(!(m < @as(c_int, 2048)))), " ++
    "@as(c_long, 0)) != 0) {\n" ++
    "            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), " ++
    "\"cobra_lex.c\", 678, \"m < MAXYYTEXT\");\n" ++
    "        } else _ = @as(c_int, 0);\n";
const darwin_format =
    "            _ = __snprintf_chk(@ptrCast(@alignCast(&buf)), @sizeOf(@TypeOf(buf)), " ++
    "0, __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, " ++
    "@ptrCast(@alignCast(&buf))))), if (@as(c_int, 2) > @as(c_int, 1)) " ++
    "@as(c_int, 1) else @as(c_int, 0)), \"#%s\", @as([*c]u8, " ++
    "@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext))));\n";

const windows_bounds =
    "    _ = !!((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {\n" ++
    "        _assert(\"cid >= 0 && cid < Ncore\", \"reference/upstream/src/cobra_lex.c\", 661);\n" ++
    "        break :blk 0;\n    }) != 0);\n";
const windows_length =
    "        _ = !!(m < @as(c_int, 2048)) or ((blk: {\n" ++
    "            _assert(\"m < MAXYYTEXT\", \"reference/upstream/src/cobra_lex.c\", 678);\n" ++
    "            break :blk 0;\n        }) != 0);\n";

fn variant(platform: Platform) Variant {
    const linux: Variant = .{
        .prologue = unix_prologue,
        .bounds_assert = linux_bounds,
        .clear = linux_clear,
        .length_assert = linux_length,
        .directive_format = linux_format,
    };
    const darwin: Variant = .{
        .prologue = unix_prologue,
        .bounds_assert = darwin_bounds,
        .clear = darwin_clear,
        .length_assert = darwin_length,
        .directive_format = darwin_format,
    };
    const windows: Variant = .{
        .prologue = windows_prologue,
        .bounds_assert = windows_bounds,
        .clear = linux_clear,
        .length_assert = windows_length,
        .directive_format = linux_format,
    };
    return switch (platform) {
        .linux => linux,
        .macos => darwin,
        .windows => windows,
    };
}

fn substitute(
    allocator: std.mem.Allocator,
    input: []const u8,
    marker: []const u8,
    text: []const u8,
) ![]const u8 {
    if (std.mem.count(u8, input, marker) != 1) return error.LexerNameSourceChanged;
    return std.mem.replaceOwned(u8, allocator, input, marker, text);
}

fn original(allocator: std.mem.Allocator, pinned: Variant) ![]const u8 {
    var output = try substitute(allocator, source_template, "@PROLOGUE@", pinned.prologue);
    output = try substitute(allocator, output, "@BOUNDS_ASSERT@", pinned.bounds_assert);
    output = try substitute(allocator, output, "@CLEAR@", pinned.clear);
    output = try substitute(allocator, output, "@LENGTH_ASSERT@", pinned.length_assert);
    output = try substitute(allocator, output, "@DIRECTIVE_FORMAT@", pinned.directive_format);
    return output;
}

fn index_exact(source: []const u8, needle: []const u8) !usize {
    if (std.mem.count(u8, source, needle) != 1) return error.LexerNameSourceChanged;
    return std.mem.find(u8, source, needle).?;
}

fn replacement(
    allocator: std.mem.Allocator,
    pinned: []const u8,
    source: Variant,
) !Split {
    const n_at = try index_exact(pinned, n_declaration);
    const m_at = try index_exact(pinned, m_declaration);
    const scan_at = try index_exact(pinned, scan_start);
    const length_at = try index_exact(pinned, source.length_assert);
    const preprocessing_at = try index_exact(pinned, preprocessing_start);
    const return_at = try index_exact(pinned, preprocessing_return);
    const classify_at = return_at + preprocessing_return.len;
    if (n_at + n_declaration.len != m_at or m_at >= scan_at or
        scan_at >= length_at or length_at >= preprocessing_at)
    {
        return error.LexerNameSourceChanged;
    }
    const scan_tail = pinned[length_at + source.length_assert.len .. preprocessing_at];
    if (!std.mem.eql(u8, scan_tail, name_termination ++ "    }\n") or
        !std.mem.startsWith(u8, pinned[classify_at..], classification_start) or
        !std.mem.endsWith(u8, pinned, "}\n")) return error.LexerNameSourceChanged;

    var wrapper = std.ArrayList(u8).empty;
    try wrapper.appendSlice(allocator, pinned[0..n_at]);
    try wrapper.appendSlice(allocator, pinned[m_at..scan_at]);
    try wrapper.appendSlice(allocator, "    {\n        m = name_scan(c, cid);\n");
    try wrapper.appendSlice(allocator, pinned[length_at..preprocessing_at]);
    try wrapper.appendSlice(
        allocator,
        "    if (name_preprocessing(cid)) return;\n    name_classify(cid);\n}\n",
    );

    var helpers = std.ArrayList(u8).empty;
    try helpers.appendSlice(allocator, "fn name_scan(c: c_int, cid: c_int) c_int {\n");
    try helpers.appendSlice(allocator, n_declaration);
    try helpers.appendSlice(allocator, m_declaration);
    try helpers.appendSlice(allocator, pinned[scan_at..length_at]);
    try helpers.appendSlice(allocator, "        return m;\n    }\n}\n");

    try helpers.appendSlice(allocator, "fn name_preprocessing(cid: c_int) bool {\n");
    try helpers.appendSlice(allocator, pinned[preprocessing_at..return_at]);
    try helpers.appendSlice(allocator, "        return true;\n    }\n    return false;\n}\n");

    try helpers.appendSlice(allocator, "fn name_classify(cid: c_int) void {\n");
    try helpers.appendSlice(allocator, n_declaration);
    try helpers.appendSlice(allocator, pinned[classify_at .. pinned.len - 2]);
    try helpers.appendSlice(allocator, "}\n");
    return .{
        .wrapper = try wrapper.toOwnedSlice(allocator),
        .helpers = try helpers.toOwnedSlice(allocator),
    };
}

pub fn repair(
    allocator: std.mem.Allocator,
    input: []const u8,
    path: []const u8,
    platform: Platform,
) !Result {
    assert(input.len <= 64 * 1024 * 1024);
    if (!std.mem.eql(u8, path, "src/cobra_lex.c")) return .{ .output = input, .replacements = 0 };
    const pinned = try original(allocator, variant(platform));
    if (std.mem.count(u8, input, pinned) != 1) return error.LexerNameSourceChanged;
    const split = try replacement(allocator, pinned, variant(platform));
    const renamed = try std.mem.replaceOwned(u8, allocator, input, pinned, split.wrapper);
    // Append helpers so later declarations retain their AST indices for lowering.
    const output = try std.mem.concat(allocator, u8, &.{ renamed, split.helpers });
    assert(std.mem.count(u8, output, "pub fn name(arg_c: c_int, arg_cid: c_int)") == 1);
    assert(std.mem.count(u8, output, "fn name_scan(") == 1);
    assert(std.mem.count(u8, output, "fn name_preprocessing(") == 1);
    assert(std.mem.count(u8, output, "fn name_classify(") == 1);
    return .{ .output = output, .replacements = 1 };
}

test "platform source spans split with assertions and termination in the wrapper" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    inline for (@typeInfo(Platform).@"enum".field_values) |value| {
        const platform: Platform = @fromBackingInt(@intCast(value));
        const source = variant(platform);
        const pinned = try original(allocator, source);
        const following = "pub fn following() void {}\n";
        const unit = try std.mem.concat(allocator, u8, &.{ pinned, following });
        const result = try repair(allocator, unit, "src/cobra_lex.c", platform);
        try std.testing.expectEqual(@as(usize, 1), result.replacements);
        const helper_at = try index_exact(result.output, "fn name_scan(");
        const following_at = try index_exact(result.output, following);
        try std.testing.expect(following_at < helper_at);
        const wrapper = result.output[0..following_at];
        try std.testing.expect(std.mem.find(u8, wrapper, source.bounds_assert) != null);
        try std.testing.expect(std.mem.find(u8, wrapper, source.clear) != null);
        try std.testing.expect(std.mem.find(u8, wrapper, source.length_assert) != null);
        try std.testing.expect(std.mem.find(u8, wrapper, name_termination) != null);
        try std.testing.expect(std.mem.find(u8, wrapper, "m = name_scan(c, cid);") != null);
        try std.testing.expect(std.mem.find(u8, result.output, source.directive_format) != null);
        var tree = try std.zig.Ast.parse(
            allocator,
            try allocator.dupeSentinel(u8, result.output, 0),
            .{},
        );
        defer tree.deinit(allocator);
        try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
    }
}

test "changed name source fails and unrelated units stay byte-identical" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const pinned = try original(allocator, variant(.linux));
    const changed = try std.mem.replaceOwned(
        u8,
        allocator,
        pinned,
        "arg_cid: c_int",
        "arg_cid: c_long",
    );
    try std.testing.expectError(
        error.LexerNameSourceChanged,
        repair(allocator, changed, "src/cobra_lex.c", .linux),
    );
    const number = "pub fn number() void {}\n";
    const result = try repair(allocator, number, "src/other.c", .linux);
    try std.testing.expectEqual(@as(usize, 0), result.replacements);
    try std.testing.expectEqualStrings(number, result.output);
}
