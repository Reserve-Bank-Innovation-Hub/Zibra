// SPDX-License-Identifier: Apache-2.0

//! Narrow, reproducible fixes for translate-c 2.0.1 output.
const std = @import("std");
const assert = std.debug.assert;
const Ast = std.zig.Ast;
const numeric_fix = @import("numeric_fix.zig");

/// Upper bound for files read by the command-line entry point.
const input_size_max = 32 * 1024 * 1024;

/// A byte range `[first, last)` of the text being repaired.
const Span = struct { first: usize, last: usize };
/// A declaration's first byte and the first byte of its last token.
const Bounds = struct { first: usize, last: usize };

const level_unsigned = "var level: u8 = @bitCast(@as(i8, @truncate(c.*.curly)));";
const level_signed = "var level: i8 = @bitCast(@as(i8, @truncate(c.*.curly)));";
const have_mem_sentinel = "static_local_have_mem.have_mem == " ++
    "@as([*c]usize, @ptrFromInt(@as(usize, @bitCast(@as(isize, -1)))))";
const have_mem_repaired = "@intFromPtr(static_local_have_mem.have_mem) == ~@as(usize, 0)";
const prim_helper = "\nfn __zibra_prim(pointer: [*c]Prim) *Prim {\n" ++
    "    @setRuntimeSafety(false); // Preserve upstream unchecked C pointer conversion.\n" ++
    "    return @ptrCast(pointer);\n}\n";
const main_name_needle = "strstr(progname, \"cobra\")";
const main_name_helper =
    \\
    \\fn __zibra_main_name(name: [*c]const u8) [*c]u8 {
    \\    const std = @import("std");
    \\    const base = std.fs.path.basename(std.mem.span(name));
    \\    if (std.mem.eql(u8, base, "zibra")) return @constCast(name);
    \\    return strstr(name, "cobra");
    \\}
;
const signed_byte_prefix = "@as(c_int, @as(i8, @bitCast(";
const signed_byte_suffix = ")))";

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 2) return error.UsageFixOutput;
    const input = try std.Io.Dir.cwd().readFileAllocOptions(
        init.io,
        args[1],
        allocator,
        .limited(input_size_max),
        .@"1",
        0,
    );
    const output = try fix(allocator, input);
    try std.Io.Dir.cwd().writeFile(init.io, .{ .sub_path = args[1], .data = output });
}

pub fn fix(allocator: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(input.len > 0);
    return fix_signedness(allocator, input, true);
}

pub fn fix_signedness(
    allocator: std.mem.Allocator,
    input: [:0]const u8,
    signed_char: bool,
) ![]const u8 {
    const decayed = try explicit_literal_decay(allocator, input);
    const replaced = try pinned_replacements(allocator, decayed, signed_char);
    const chars_raw = if (signed_char)
        try signed_char_promotions(allocator, replaced)
    else
        replaced;
    const chars = try numeric_fix.repair(
        allocator,
        try allocator.dupeSentinel(u8, chars_raw, 0),
        false,
    );
    const output = try main_name(allocator, chars);
    assert(output.len >= chars.len);
    assert(output.len <= 64 * 1024 * 1024);
    return output;
}

/// C string literals decay to char pointers. Explicitly carry that C type
/// through conditional expressions, especially arguments to varargs calls.
fn explicit_literal_decay(allocator: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    var tree = try parse(allocator, input);
    defer tree.deinit(allocator);
    const tags = tree.tokens.items(.tag);
    const starts = tree.tokens.items(.start);
    var out: std.ArrayList(u8) = .empty;
    var cursor: usize = 0;
    var count: usize = 0;
    for (tags, 0..) |tag, index| {
        if (tag != .builtin or index + 3 >= tags.len or
            !std.mem.eql(u8, tree.tokenSlice(@intCast(index)), "@constCast") or
            tags[index + 1] != .l_paren or tags[index + 2] != .string_literal or
            tags[index + 3] != .r_paren) continue;
        assert(cursor <= starts[index]);
        try out.appendSlice(allocator, input[cursor..starts[index]]);
        try out.appendSlice(allocator, "@as([*c]u8, ");
        cursor = starts[index + 3] + 1;
        try out.appendSlice(allocator, input[starts[index]..cursor]);
        try out.append(allocator, ')');
        count += 1;
    }
    try out.appendSlice(allocator, input[cursor..]);
    assert(out.items.len == input.len + count * "@as([*c]u8, )".len);
    return out.toOwnedSlice(allocator);
}

/// Exact textual repairs whose preconditions `fix_pinned_signedness` counts.
fn pinned_replacements(
    allocator: std.mem.Allocator,
    input: []const u8,
    signed_char: bool,
) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    const first = try std.mem.replaceOwned(
        u8,
        allocator,
        input,
        "@as(usize, @intCast(-@as(c_int, 1)))",
        "@as(usize, @bitCast(@as(isize, -1)))",
    );
    const second = try std.mem.replaceOwned(
        u8,
        allocator,
        first,
        "@as(Renum, @bitCast(@intFromBool(",
        "@as(Renum, @intCast(@intFromBool(",
    );
    const third = try std.mem.replaceOwned(
        u8,
        allocator,
        second,
        have_mem_sentinel,
        have_mem_repaired,
    );
    // Upstream defines this shared tentative global in the link analysis unit
    // and three auxiliaries. Keep one definition, matching C -fcommon linking.
    const common = if (std.mem.find(u8, third, "pub export fn set_links(") != null)
        third
    else
        try std.mem.replaceOwned(
            u8,
            allocator,
            third,
            "pub export var track_fd: [*c]FILE = null;",
            "pub extern var track_fd: [*c]FILE;",
        );
    // Preserve only unchecked Prim pointer conversions in find_stats. Arithmetic,
    // indexing and the rest of the function retain the selected Zig safety mode.
    const has_counts = std.mem.find(u8, common, "pub export var counts: [128][*c]Count") != null;
    const compatible = if (has_counts) try std.mem.concat(allocator, u8, &.{
        try raw_prim_pointers(allocator, common),
        prim_helper,
    }) else common;
    if (!signed_char) return compatible;
    return std.mem.replaceOwned(u8, allocator, compatible, level_unsigned, level_signed);
}

/// Signed plain-char promotions: lexer reads, byte hashes, then the diagnostic.
fn signed_char_promotions(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    const lexer = try signed_lexer_reads(allocator, try allocator.dupeSentinel(u8, input, 0));
    const hashes = try signed_hash_reads(allocator, try allocator.dupeSentinel(u8, lexer, 0));
    const output = try signed_diagnostic_byte(allocator, try allocator.dupeSentinel(u8, hashes, 0));
    // Each pass only inserts promotion casts around existing expressions.
    assert(lexer.len >= input.len and hashes.len >= lexer.len and output.len >= hashes.len);
    return output;
}

/// Keeps the upstream program-name check, but also accepts the `zibra` name.
fn main_name(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    if (std.mem.find(u8, input, main_name_needle) == null) return input;
    const renamed = try std.mem.replaceOwned(
        u8,
        allocator,
        input,
        main_name_needle,
        "__zibra_main_name(progname)",
    );
    assert(std.mem.find(u8, renamed, main_name_needle) == null);
    return std.mem.concat(allocator, u8, &.{ renamed, main_name_helper });
}

const HashRule = struct { name: []const u8, promotions: usize };
const hash_rules = [_]HashRule{
    .{ .name = "fhash", .promotions = 2 },
    .{ .name = "s_hash", .promotions = 2 },
    .{ .name = "hasher", .promotions = 2 },
    .{ .name = "hash2_cum", .promotions = 3 },
    .{ .name = "hash2", .promotions = 6 },
    .{ .name = "hash3", .promotions = 6 },
    .{ .name = "hash_s", .promotions = 2 },
    .{ .name = "t_hash", .promotions = 3 },
};

fn signed_hash_reads(allocator: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    var tree = try parse(allocator, input);
    assert(tree.nodes.len > 0);
    defer tree.deinit(allocator);
    var edits: std.ArrayList(Span) = .empty;
    for (tree.rootDecls()) |decl| {
        const name = function_name(&tree, decl) orelse continue;
        const rule = for (hash_rules) |rule| {
            if (std.mem.eql(u8, name, rule.name)) break rule;
        } else continue;
        const before = edits.items.len;
        try hash_promotions(allocator, &tree, name, decl_bounds(&tree, decl), &edits);
        const found = edits.items.len - before;
        if (found != rule.promotions) {
            std.debug.print(
                "{s}: expected {d} plain-char promotions, found {d}\n",
                .{ name, rule.promotions, found },
            );
            return error.HashPromotionCountChanged;
        }
    }
    std.mem.sort(Span, edits.items, {}, span_less);
    var cursor: usize = 0;
    for (edits.items) |edit| {
        if (edit.first < cursor) return error.OverlappingHashPromotion;
        cursor = edit.last;
    }
    return wrap_spans(allocator, input, edits.items, "@as(i8, @bitCast(", "))");
}

/// Appends the plain-char reads of hash function `name` that C promotes to int.
fn hash_promotions(
    allocator: std.mem.Allocator,
    tree: *const Ast,
    name: []const u8,
    bounds: Bounds,
    edits: *std.ArrayList(Span),
) !void {
    assert(name.len <= 64 * 1024 * 1024);
    const tags = tree.nodes.items(.tag);
    const data = tree.nodes.items(.data);
    const main_tokens = tree.nodes.items(.main_token);
    const starts = tree.tokens.items(.start);
    assert(bounds.first <= bounds.last);
    for (tags, 0..) |tag, index| {
        if (tag != .builtin_call_two) continue;
        const token = main_tokens[index];
        const arguments = data[index].opt_node_and_opt_node;
        const type_name = arguments[0].unwrap() orelse continue;
        const value = arguments[1].unwrap() orelse continue;
        if (starts[token] < bounds.first or starts[token] > bounds.last or
            !std.mem.eql(u8, tree.tokenSlice(token), "@as") or
            !std.mem.eql(u8, tree.getNodeSource(type_name), "c_int")) continue;
        const bytes = tree.getNodeSource(value);
        const selected = switch (tags[@backingInt(value)]) {
            .deref => std.mem.endsWith(u8, bytes, ".*"),
            .identifier => std.mem.eql(u8, bytes, "t"),
            .field_access => std.mem.eql(u8, bytes, "static_local_t.t"),
            .array_access => std.mem.eql(u8, name, "hasher") and
                std.mem.eql(u8, tree.getNodeSource(data[@backingInt(value)].node_and_node[0]), "s"),
            else => false,
        };
        if (selected) try edits.append(allocator, node_span(tree, value));
    }
}

// translate-c represents plain char as u8, including integer promotions. On
// signed-char targets the two lexer buffer reads must instead sign-extend;
// notably pushback(EOF) stores 0xff, which nextchar must return as -1.
// Select actual assignment expressions inside nextchar; never rewrite stores,
// unsigned lex_pcnt reads, string literals, or unrelated byte buffers.
fn signed_lexer_reads(allocator: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    assert(input.len > 0);
    var tree = try parse(allocator, input);
    defer tree.deinit(allocator);
    var bounds: ?Bounds = null;
    for (tree.rootDecls()) |decl| {
        const name = function_name(&tree, decl) orelse continue;
        if (!std.mem.eql(u8, name, "nextchar")) continue;
        if (bounds != null) return error.DuplicateLexer;
        bounds = decl_bounds(&tree, decl);
    }
    assert(input.len <= 64 * 1024 * 1024);
    const range = bounds orelse return input;
    const edits = try lexer_read_spans(&tree, range);
    return wrap_spans(allocator, input, &edits, signed_byte_prefix, signed_byte_suffix);
}

/// Returns the `lex_pback` and `lex_in` reads assigned to `n`, in source order.
fn lexer_read_spans(tree: *const Ast, range: Bounds) ![2]Span {
    assert(tree.nodes.len > 0);
    const tags = tree.nodes.items(.tag);
    const data = tree.nodes.items(.data);
    const starts = tree.tokens.items(.start);
    var edits: [2]Span = undefined;
    var count: usize = 0;
    var fields: u2 = 0;
    for (tags, 0..) |tag, index| {
        if (tag != .assign) continue;
        const lhs, const rhs = data[index].node_and_node;
        const first = starts[tree.firstToken(rhs)];
        if (first < range.first or first > range.last or tags[@backingInt(lhs)] != .identifier or
            !std.mem.eql(u8, tree.getNodeSource(lhs), "n")) continue;
        if (tags[@backingInt(rhs)] != .array_access) return error.LexerReadShapeChanged;
        const accessed = data[@backingInt(rhs)].node_and_node[0];
        if (tags[@backingInt(accessed)] != .field_access) return error.LexerReadShapeChanged;
        const field = data[@backingInt(accessed)].node_and_token[1];
        const bit = try lexer_field_bit(tree.tokenSlice(field));
        if (fields & bit != 0 or count == edits.len) return error.LexerReadCountChanged;
        fields |= bit;
        edits[count] = node_span(tree, rhs);
        count += 1;
    }
    if (count != 2 or fields != 3) return error.LexerReadCountChanged;
    if (edits[0].first > edits[1].first) std.mem.swap(Span, &edits[0], &edits[1]);
    assert(edits[0].first <= edits[1].first);
    return edits;
}

fn lexer_field_bit(field: []const u8) !u2 {
    assert(field.len <= 64 * 1024 * 1024);
    if (std.mem.eql(u8, field, "lex_pback")) return 1;
    if (std.mem.eql(u8, field, "lex_in")) return 2;
    return error.LexerReadShapeChanged;
}

// This diagnostic prints the numeric byte value, so C's default promotion of
// signed plain char is observable even though other %c calls preserve its bits.
fn signed_diagnostic_byte(allocator: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    assert(input.len > 0);
    var tree = try parse(allocator, input);
    defer tree.deinit(allocator);
    var found: ?Span = null;
    for (tree.rootDecls()) |decl| {
        const name = function_name(&tree, decl) orelse continue;
        if (!std.mem.eql(u8, name, "yyerror")) continue;
        const bounds = decl_bounds(&tree, decl);
        for (0..tree.nodes.len) |index| {
            const node: Ast.Node.Index = @fromBackingInt(@intCast(index));
            const value = try diagnostic_byte(&tree, node, bounds) orelse continue;
            if (found != null) return error.DiagnosticByteCountChanged;
            found = node_span(&tree, value);
        }
    }
    assert(input.len <= 64 * 1024 * 1024);
    const span = found orelse return input;
    return wrap_spans(allocator, input, &.{span}, signed_byte_prefix, signed_byte_suffix);
}

/// The byte argument of `printf("^\n<%d>", yytext[...])` when `node` is that
/// call within `bounds`.
fn diagnostic_byte(tree: *const Ast, node: Ast.Node.Index, bounds: Bounds) !?Ast.Node.Index {
    assert(@backingInt(node) < tree.nodes.len);
    assert(bounds.first <= bounds.last);
    var call_buffer: [1]Ast.Node.Index = undefined;
    const call = tree.fullCall(&call_buffer, node) orelse return null;
    const position = tree.tokens.items(.start)[tree.firstToken(node)];
    if (position < bounds.first or position > bounds.last or
        !std.mem.eql(u8, tree.getNodeSource(call.ast.fn_expr), "printf") or
        call.ast.params.len != 2 or
        !std.mem.eql(u8, tree.getNodeSource(call.ast.params[0]), "\"^\\n<%d>\"")) return null;
    const value = call.ast.params[1];
    if (tree.nodes.items(.tag)[@backingInt(value)] != .array_access or
        !std.mem.eql(
            u8,
            tree.getNodeSource(tree.nodes.items(.data)[@backingInt(value)].node_and_node[0]),
            "yytext",
        ))
    {
        return error.DiagnosticByteShapeChanged;
    }
    return value;
}

fn raw_prim_pointers(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    var output = input;
    for ([_][]const u8{ "cur.*.prv", "q.*.nxt", "cur", "q" }) |pointer| {
        const dereference = try std.fmt.allocPrint(allocator, "{s}.*", .{pointer});
        const unchecked = try std.fmt.allocPrint(allocator, "__zibra_prim({s}).*", .{pointer});
        output = try std.mem.replaceOwned(u8, allocator, output, dereference, unchecked);
    }
    assert(output.len >= input.len);
    return output;
}

/// Surrounds each sorted, disjoint span of `input` with `prefix` and `suffix`.
fn wrap_spans(
    allocator: std.mem.Allocator,
    input: []const u8,
    spans: []const Span,
    prefix: []const u8,
    suffix: []const u8,
) ![]const u8 {
    var out: std.ArrayList(u8) = .empty;
    var cursor: usize = 0;
    for (spans) |span| {
        assert(cursor <= span.first);
        assert(span.first < span.last and span.last <= input.len);
        try out.appendSlice(allocator, input[cursor..span.first]);
        try out.appendSlice(allocator, prefix);
        try out.appendSlice(allocator, input[span.first..span.last]);
        try out.appendSlice(allocator, suffix);
        cursor = span.last;
    }
    try out.appendSlice(allocator, input[cursor..]);
    assert(out.items.len == input.len + spans.len * (prefix.len + suffix.len));
    return out.toOwnedSlice(allocator);
}

fn parse(allocator: std.mem.Allocator, input: [:0]const u8) !Ast {
    assert(input.len <= 64 * 1024 * 1024);
    var tree = try Ast.parse(allocator, input, .{});
    errdefer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidZig;
    assert(tree.nodes.len > 0);
    return tree;
}

/// The name of a top-level function declaration, or null for anything else.
fn function_name(tree: *const Ast, decl: Ast.Node.Index) ?[]const u8 {
    assert(tree.nodes.len > 0);
    assert(@backingInt(decl) < tree.nodes.len);
    if (tree.nodes.items(.tag)[@backingInt(decl)] != .fn_decl) return null;
    var buffer: [1]Ast.Node.Index = undefined;
    const proto = tree.fullFnProto(&buffer, decl).?;
    return tree.tokenSlice(proto.name_token orelse return null);
}

fn decl_bounds(tree: *const Ast, decl: Ast.Node.Index) Bounds {
    assert(@backingInt(decl) < tree.nodes.len);
    const starts = tree.tokens.items(.start);
    const bounds: Bounds = .{
        .first = starts[tree.firstToken(decl)],
        .last = starts[tree.lastToken(decl)],
    };
    assert(bounds.first <= bounds.last);
    return bounds;
}

fn node_span(tree: *const Ast, node: Ast.Node.Index) Span {
    assert(@backingInt(node) < tree.nodes.len);
    const starts = tree.tokens.items(.start);
    const final_token = tree.lastToken(node);
    const span: Span = .{
        .first = starts[tree.firstToken(node)],
        .last = starts[final_token] + tree.tokenSlice(final_token).len,
    };
    assert(span.first < span.last);
    return span;
}

fn span_less(_: void, left: Span, right: Span) bool {
    assert(left.first <= left.last);
    assert(right.first <= right.last);
    return left.first < right.first;
}

/// Every pinned textual repair has an exact, source-specific precondition.
/// An upstream/compiler change must be reviewed instead of silently skipping
/// a fix or applying it to additional locations.
pub fn fix_pinned(
    allocator: std.mem.Allocator,
    input: [:0]const u8,
    path: []const u8,
) ![]const u8 {
    assert(path.len <= 64 * 1024 * 1024);
    return fix_pinned_signedness(allocator, input, path, true);
}

pub fn fix_pinned_signedness(
    allocator: std.mem.Allocator,
    input: [:0]const u8,
    path: []const u8,
    signed_char: bool,
) ![]const u8 {
    assert(path.len <= 64 * 1024 * 1024);
    const unit = PinnedUnit.init(path);
    try check_pinned_input(input, path, unit);
    _ = try numeric_fix.repair(allocator, input, true);
    const output = try fix_signedness(allocator, input, signed_char);
    try check_pinned_output(output, path, unit, signed_char);
    return output;
}

/// Which pinned upstream unit, if any, a translated file comes from.
const PinnedUnit = struct {
    heap: bool,
    array: bool,
    links: bool,
    /// Units that define the shared tentative `track_fd` global.
    common: bool,
    stats: bool,
    prep: bool,
    lexer: bool,
    prim: bool,
    prog: bool,
    duplicates: bool,
    scope: bool,
    taint_table: bool,
    eval: bool,

    fn init(path: []const u8) PinnedUnit {
        assert(path.len <= 64 * 1024 * 1024);
        const links = std.mem.eql(u8, path, "src/cobra_links.c");
        const unit: PinnedUnit = .{
            .heap = std.mem.eql(u8, path, "src/cobra_heap.c"),
            .array = std.mem.eql(u8, path, "src/cobra_array.c"),
            .links = links,
            .common = links or std.mem.eql(u8, path, "src_app/duplicates.c") or
                std.mem.eql(u8, path, "src_app/scope_check.c") or
                std.mem.eql(u8, path, "src_app/find_taint.c"),
            .stats = std.mem.eql(u8, path, "src_app/find_stats.c"),
            .prep = std.mem.eql(u8, path, "src/cobra_prep.c"),
            .lexer = std.mem.eql(u8, path, "src/cobra_lex.c"),
            .prim = std.mem.eql(u8, path, "src/cobra_prim.c"),
            .prog = std.mem.eql(u8, path, "src/cobra_prog.c"),
            .duplicates = std.mem.eql(u8, path, "src_app/duplicates.c"),
            .scope = std.mem.eql(u8, path, "src_app/scope_check.c"),
            .taint_table = std.mem.eql(u8, path, "src_app/find_taint_tbl.c"),
            .eval = std.mem.eql(u8, path, "src/cobra_eval.c"),
        };
        // A path names at most one unit; `common` groups several of them.
        var named: usize = 0;
        inline for (@typeInfo(PinnedUnit).@"struct".field_names) |field_name| {
            if (comptime !std.mem.eql(u8, field_name, "common")) {
                named += @intFromBool(@field(unit, field_name));
            }
        }
        assert(named <= 1);
        return unit;
    }
};

fn check_pinned_input(input: []const u8, path: []const u8, unit: PinnedUnit) !void {
    assert(input.len <= 64 * 1024 * 1024);
    try count_flag(input, "printf(\"^\\n<%d>\", yytext[", unit.eval, path);
    try count_flag(input, level_unsigned, unit.prep, path);
    try count_flag(input, "pub fn nextchar(", unit.lexer, path);
    try count_flag(input, "pub fn fhash(", unit.prim, path);
    try count_flag(input, "pub fn s_hash(", unit.prep, path);
    try count_flag(input, "pub export fn hasher(", unit.links, path);
    try count_flag(input, "pub fn hash2_cum(", unit.prog or unit.duplicates, path);
    try count_flag(input, "pub export fn hash_s(", unit.scope, path);
    try count_flag(input, "pub fn t_hash(", unit.taint_table, path);
    for ([_][]const u8{ "pub fn hash2(", "pub fn hash3(" }) |needle| {
        try count_flag(input, needle, unit.prog, path);
    }
    try count_flag(input, "@as(usize, @intCast(-@as(c_int, 1)))", unit.heap, path);
    try count_flag(input, "@as(Renum, @bitCast(@intFromBool(", unit.array, path);
    try count_flag(
        input,
        "static_local_have_mem.have_mem == @as([*c]usize, @ptrFromInt(",
        unit.heap,
        path,
    );
    try count_flag(input, "pub export var track_fd: [*c]FILE = null;", unit.common, path);
    try count_flag(input, "pub export fn set_links(", unit.links, path);
    try count_flag(input, "pub export var counts: [128][*c]Count", unit.stats, path);
    if (unit.stats) {
        try count_exact(input, "cur.*", 13, path);
        try count_exact(input, "q.*", 6, path);
        try count_exact(input, "cur.*.prv.*.txt", 1, path);
        try count_exact(input, "q.*.nxt.*", 1, path);
    }
    try count_flag(input, main_name_needle, unit.prep, path);
}

fn check_pinned_output(
    output: []const u8,
    path: []const u8,
    unit: PinnedUnit,
    signed_char: bool,
) !void {
    assert(output.len <= 64 * 1024 * 1024);
    const promotions: usize = if (!signed_char)
        0
    else if (unit.lexer or unit.prim or unit.prep or unit.links or unit.scope)
        2
    else if (unit.prog)
        15
    else if (unit.duplicates or unit.taint_table)
        3
    else if (unit.eval)
        1
    else
        0;
    try count_exact(output, signed_byte_prefix, promotions, path);
    // Exact number of unchecked blocks expected in the repaired output.
    const unchecked = @as(usize, @intFromBool(unit.stats)) +
        @as(usize, if (unit.prog) 68 else if (unit.array) 3 else 0);
    try count_exact(output, "@setRuntimeSafety(false)", unchecked, path);
    try count_flag(output, level_signed, unit.prep and signed_char, path);
    try count_flag(output, "__zibra_main_name(progname)", unit.prep, path);
}

fn count_flag(input: []const u8, needle: []const u8, present: bool, path: []const u8) !void {
    assert(input.len <= 64 * 1024 * 1024);
    return count_exact(input, needle, @intFromBool(present), path);
}

fn count_exact(input: []const u8, needle: []const u8, expected: usize, path: []const u8) !void {
    assert(input.len <= 64 * 1024 * 1024);
    assert(needle.len > 0);
    const found = std.mem.count(u8, input, needle);
    if (found != expected) {
        std.debug.print(
            "{s}: repair pattern {s}: expected {d}, found {d}\n",
            .{ path, needle, expected, found },
        );
        return error.RepairPreconditionChanged;
    }
}

test "signed lexer promotions touch two reads once and preserve unsigned targets" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const fixture = "pub fn nextchar(cid: c_int) c_int { var n: c_int = undefined; " ++
        "n = pre[cid].lex_pback[blk: { counter -= 1; break :blk counter; }]; " ++
        "n = pre[cid].lex_in[0]; return n; }";
    const signed = try fix_signedness(allocator, fixture, true);
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, signed, signed_byte_prefix));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, signed, "counter -= 1"));
    try std.testing.expectEqualStrings(fixture, try fix_signedness(allocator, fixture, false));
    try std.testing.expectError(error.LexerReadCountChanged, fix_signedness(
        allocator,
        "pub fn nextchar() c_int { var n: c_int = 0; n = pre[0].lex_in[0]; return n; }",
        true,
    ));
    try std.testing.expectError(error.LexerReadShapeChanged, fix_signedness(
        allocator,
        "pub fn nextchar() c_int { var n: c_int = 0; n = other[0]; return n; }",
        true,
    ));
}

test "C literal decay is explicit and quoted code is not rewritten" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const output = try fix(
        arena.allocator(),
        "pub fn f() void { foo(if (true) @constCast(\"abc\") else @constCast(\"\")); }",
    );
    try std.testing.expectEqualStrings(
        "pub fn f() void { foo(if (true) @as([*c]u8, @constCast(\"abc\")) " ++
            "else @as([*c]u8, @constCast(\"\"))); }",
        output,
    );
}

test "pinned repairs reject missing and unexpectedly repeated source forms" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    try std.testing.expectError(
        error.RepairPreconditionChanged,
        fix_pinned(arena.allocator(), "", "src/cobra_heap.c"),
    );
    try std.testing.expectError(error.RepairPreconditionChanged, fix_pinned(
        arena.allocator(),
        "pub fn f() void { _ = strstr(progname, \"cobra\"); _ = strstr(progname, \"cobra\"); }",
        "src/cobra_prep.c",
    ));
}
