//! Narrow, reproducible fixes for translate-c 2.0.1 output.
const std = @import("std");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 2) return error.UsageFixOutput;
    const input = try std.fs.cwd().readFileAllocOptions(a, args[1], 32 * 1024 * 1024, null, 1, 0);
    const output = try fix(a, input);
    try std.fs.cwd().writeFile(.{ .sub_path = args[1], .data = output });
}

pub fn fix(a: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    return fixSignedness(a, input, true);
}

pub fn fixSignedness(a: std.mem.Allocator, input: [:0]const u8, signed_char: bool) ![]const u8 {
    var tree = try std.zig.Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidZig;
    var out = std.ArrayList(u8).init(a);
    var cursor: usize = 0;
    const tags = tree.tokens.items(.tag);
    const starts = tree.tokens.items(.start);
    // C string literals decay to char pointers. Explicitly carry that C type
    // through conditional expressions, especially arguments to varargs calls.
    for (tags, 0..) |tag, i| {
        if (tag != .builtin or i + 3 >= tags.len or
            !std.mem.eql(u8, tree.tokenSlice(@intCast(i)), "@constCast") or
            tags[i + 1] != .l_paren or tags[i + 2] != .string_literal or tags[i + 3] != .r_paren) continue;
        try out.appendSlice(input[cursor..starts[i]]);
        try out.appendSlice("@as([*c]u8, ");
        cursor = starts[i + 3] + 1;
        try out.appendSlice(input[starts[i]..cursor]);
        try out.append(')');
    }
    try out.appendSlice(input[cursor..]);
    const first = try std.mem.replaceOwned(u8, a, out.items, "@as(usize, @intCast(-@as(c_int, 1)))", "@as(usize, @bitCast(@as(isize, -1)))");
    const second = try std.mem.replaceOwned(u8, a, first, "@as(Renum, @bitCast(@intFromBool(", "@as(Renum, @intCast(@intFromBool(");
    const third = try std.mem.replaceOwned(u8, a, second, "static_local_have_mem.have_mem == @as([*c]usize, @ptrFromInt(@as(usize, @bitCast(@as(isize, -1)))))", "@intFromPtr(static_local_have_mem.have_mem) == ~@as(usize, 0)");
    // Upstream defines this shared tentative global in the link analysis unit
    // and three auxiliaries. Keep one definition, matching C -fcommon linking.
    const common = if (std.mem.indexOf(u8, third, "pub export fn set_links(") != null) third else try std.mem.replaceOwned(u8, a, third, "pub export var track_fd: [*c]FILE = null;", "pub extern var track_fd: [*c]FILE;");
    // Preserve only unchecked Prim pointer conversions in find_stats. Arithmetic,
    // indexing and the rest of the function retain the selected Zig safety mode.
    const compatible = if (std.mem.indexOf(u8, common, "pub export var counts: [128][*c]Count") != null)
        try std.mem.concat(a, u8, &.{
            try rawPrimPointers(a, common),
            "\nfn __zibra_prim(pointer: [*c]Prim) *Prim {\n    @setRuntimeSafety(false); // Preserve upstream unchecked C pointer conversion.\n    return @ptrCast(pointer);\n}\n",
        })
    else
        common;
    const level = if (signed_char) try std.mem.replaceOwned(u8, a, compatible, "var level: u8 = @bitCast(@as(i8, @truncate(c.*.curly)));", "var level: i8 = @bitCast(@as(i8, @truncate(c.*.curly)));") else compatible;
    const chars = if (signed_char) try signedDiagnosticByte(a, try a.dupeZ(u8, try signedHashReads(a, try a.dupeZ(u8, try signedLexerReads(a, try a.dupeZ(u8, level)))))) else level;
    const needle = "strstr(progname, \"cobra\")";
    if (std.mem.indexOf(u8, chars, needle) == null) return chars;
    const renamed = try std.mem.replaceOwned(u8, a, chars, needle, "__zibra_main_name(progname)");
    return std.mem.concat(a, u8, &.{
        renamed,
        \\
        \\fn __zibra_main_name(name: [*c]const u8) [*c]u8 {
        \\    const std = @import("std");
        \\    const base = std.fs.path.basename(std.mem.span(name));
        \\    if (std.mem.eql(u8, base, "zibra")) return @constCast(name);
        \\    return strstr(name, "cobra");
        \\}
    });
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

fn signedHashReads(a: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    var tree = try std.zig.Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidZig;
    const tags = tree.nodes.items(.tag);
    const data = tree.nodes.items(.data);
    const starts = tree.tokens.items(.start);
    const Edit = struct { first: usize, last: usize };
    var edits = std.ArrayList(Edit).init(a);
    for (tree.rootDecls()) |decl| {
        if (tags[decl] != .fn_decl) continue;
        var buffer: [1]std.zig.Ast.Node.Index = undefined;
        const proto = tree.fullFnProto(&buffer, decl).?;
        const name = tree.tokenSlice(proto.name_token orelse continue);
        const rule = for (hash_rules) |rule| {
            if (std.mem.eql(u8, name, rule.name)) break rule;
        } else continue;
        const first = starts[tree.firstToken(decl)];
        const last = starts[tree.lastToken(decl)];
        const before = edits.items.len;
        for (tags, 0..) |tag, index| {
            if (tag != .builtin_call_two) continue;
            const token = tree.nodes.items(.main_token)[index];
            if (starts[token] < first or starts[token] > last or
                !std.mem.eql(u8, tree.tokenSlice(token), "@as") or
                !std.mem.eql(u8, tree.getNodeSource(data[index].lhs), "c_int")) continue;
            const value = data[index].rhs;
            const bytes = tree.getNodeSource(value);
            const selected = switch (tags[value]) {
                .deref => std.mem.endsWith(u8, bytes, ".*"),
                .identifier => std.mem.eql(u8, bytes, "t"),
                .field_access => std.mem.eql(u8, bytes, "static_local_t.t"),
                .array_access => std.mem.eql(u8, name, "hasher") and std.mem.eql(u8, tree.getNodeSource(data[value].lhs), "s"),
                else => false,
            };
            if (!selected) continue;
            const final_token = tree.lastToken(value);
            try edits.append(.{ .first = starts[tree.firstToken(value)], .last = starts[final_token] + tree.tokenSlice(final_token).len });
        }
        if (edits.items.len - before != rule.promotions) {
            std.debug.print("{s}: expected {d} plain-char promotions, found {d}\n", .{ name, rule.promotions, edits.items.len - before });
            return error.HashPromotionCountChanged;
        }
    }
    std.mem.sort(Edit, edits.items, {}, struct {
        fn less(_: void, left: Edit, right: Edit) bool {
            return left.first < right.first;
        }
    }.less);
    var out = std.ArrayList(u8).init(a);
    var cursor: usize = 0;
    for (edits.items) |edit| {
        if (edit.first < cursor) return error.OverlappingHashPromotion;
        try out.appendSlice(input[cursor..edit.first]);
        try out.appendSlice("@as(i8, @bitCast(");
        try out.appendSlice(input[edit.first..edit.last]);
        try out.appendSlice("))");
        cursor = edit.last;
    }
    try out.appendSlice(input[cursor..]);
    return out.toOwnedSlice();
}

// translate-c represents plain char as u8, including integer promotions. On
// signed-char targets the two lexer buffer reads must instead sign-extend;
// notably pushback(EOF) stores 0xff, which nextchar must return as -1.
// Select actual assignment expressions inside nextchar; never rewrite stores,
// unsigned lex_pcnt reads, string literals, or unrelated byte buffers.
fn signedLexerReads(a: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    var tree = try std.zig.Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidZig;
    const tags = tree.nodes.items(.tag);
    const data = tree.nodes.items(.data);
    const starts = tree.tokens.items(.start);
    var bounds: ?struct { first: usize, last: usize } = null;
    for (tree.rootDecls()) |decl| {
        if (tags[decl] != .fn_decl) continue;
        var buffer: [1]std.zig.Ast.Node.Index = undefined;
        const proto = tree.fullFnProto(&buffer, decl).?;
        if (proto.name_token) |name| {
            if (std.mem.eql(u8, tree.tokenSlice(name), "nextchar")) {
                if (bounds != null) return error.DuplicateLexer;
                bounds = .{ .first = starts[tree.firstToken(decl)], .last = starts[tree.lastToken(decl)] };
            }
        }
    }
    const range = bounds orelse return input;
    const Edit = struct { first: usize, last: usize };
    var edits: [2]Edit = undefined;
    var count: usize = 0;
    var fields: u2 = 0;
    for (tags, 0..) |tag, index| {
        if (tag != .assign) continue;
        const lhs = data[index].lhs;
        const rhs = data[index].rhs;
        const first = starts[tree.firstToken(rhs)];
        if (first < range.first or first > range.last or tags[lhs] != .identifier or
            !std.mem.eql(u8, tree.getNodeSource(lhs), "n")) continue;
        if (tags[rhs] != .array_access) return error.LexerReadShapeChanged;
        const accessed = data[rhs].lhs;
        if (tags[accessed] != .field_access) return error.LexerReadShapeChanged;
        const field = tree.tokenSlice(data[accessed].rhs);
        const bit: u2 = if (std.mem.eql(u8, field, "lex_pback")) 1 else if (std.mem.eql(u8, field, "lex_in")) 2 else return error.LexerReadShapeChanged;
        if (fields & bit != 0 or count == edits.len) return error.LexerReadCountChanged;
        fields |= bit;
        const last_token = tree.lastToken(rhs);
        edits[count] = .{ .first = first, .last = starts[last_token] + tree.tokenSlice(last_token).len };
        count += 1;
    }
    if (count != 2 or fields != 3) return error.LexerReadCountChanged;
    if (edits[0].first > edits[1].first) std.mem.swap(Edit, &edits[0], &edits[1]);
    var out = std.ArrayList(u8).init(a);
    var cursor: usize = 0;
    for (edits) |edit| {
        try out.appendSlice(input[cursor..edit.first]);
        try out.appendSlice("@as(c_int, @as(i8, @bitCast(");
        try out.appendSlice(input[edit.first..edit.last]);
        try out.appendSlice(")))");
        cursor = edit.last;
    }
    try out.appendSlice(input[cursor..]);
    return out.toOwnedSlice();
}

// This diagnostic prints the numeric byte value, so C's default promotion of
// signed plain char is observable even though other %c calls preserve its bits.
fn signedDiagnosticByte(a: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    var tree = try std.zig.Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidZig;
    const tags = tree.nodes.items(.tag);
    const starts = tree.tokens.items(.start);
    var result: ?[]const u8 = null;
    for (tree.rootDecls()) |decl| {
        if (tags[decl] != .fn_decl) continue;
        var proto_buffer: [1]std.zig.Ast.Node.Index = undefined;
        const proto = tree.fullFnProto(&proto_buffer, decl).?;
        if (!std.mem.eql(u8, tree.tokenSlice(proto.name_token orelse continue), "yyerror")) continue;
        const first = starts[tree.firstToken(decl)];
        const last = starts[tree.lastToken(decl)];
        for (tags, 0..) |_, index| {
            var call_buffer: [1]std.zig.Ast.Node.Index = undefined;
            const call = tree.fullCall(&call_buffer, @intCast(index)) orelse continue;
            const position = starts[tree.firstToken(@intCast(index))];
            if (position < first or position > last or
                !std.mem.eql(u8, tree.getNodeSource(call.ast.fn_expr), "printf") or
                call.ast.params.len != 2 or
                !std.mem.eql(u8, tree.getNodeSource(call.ast.params[0]), "\"^\\n<%d>\"")) continue;
            const value = call.ast.params[1];
            if (tags[value] != .array_access or
                !std.mem.eql(u8, tree.getNodeSource(tree.nodes.items(.data)[value].lhs), "yytext"))
                return error.DiagnosticByteShapeChanged;
            if (result != null) return error.DiagnosticByteCountChanged;
            const start = starts[tree.firstToken(value)];
            const end_token = tree.lastToken(value);
            const end = starts[end_token] + tree.tokenSlice(end_token).len;
            result = try std.mem.concat(a, u8, &.{ input[0..start], "@as(c_int, @as(i8, @bitCast(", input[start..end], ")))", input[end..] });
        }
    }
    return result orelse input;
}

fn rawPrimPointers(a: std.mem.Allocator, input: []const u8) ![]const u8 {
    var output = input;
    for ([_][]const u8{ "cur.*.prv", "q.*.nxt", "cur", "q" }) |pointer| {
        output = try std.mem.replaceOwned(u8, a, output, try std.fmt.allocPrint(a, "{s}.*", .{pointer}), try std.fmt.allocPrint(a, "__zibra_prim({s}).*", .{pointer}));
    }
    return output;
}

/// Every pinned textual repair has an exact, source-specific precondition.
/// An upstream/compiler change must be reviewed instead of silently skipping
/// a fix or applying it to additional locations.
pub fn fixPinned(a: std.mem.Allocator, input: [:0]const u8, path: []const u8) ![]const u8 {
    return fixPinnedSignedness(a, input, path, true);
}

pub fn fixPinnedSignedness(a: std.mem.Allocator, input: [:0]const u8, path: []const u8, signed_char: bool) ![]const u8 {
    const heap = std.mem.eql(u8, path, "src/cobra_heap.c");
    const array = std.mem.eql(u8, path, "src/cobra_array.c");
    const links = std.mem.eql(u8, path, "src/cobra_links.c");
    const common = links or std.mem.eql(u8, path, "src_app/duplicates.c") or
        std.mem.eql(u8, path, "src_app/scope_check.c") or std.mem.eql(u8, path, "src_app/find_taint.c");
    const stats = std.mem.eql(u8, path, "src_app/find_stats.c");
    const prep = std.mem.eql(u8, path, "src/cobra_prep.c");
    const lexer = std.mem.eql(u8, path, "src/cobra_lex.c");
    const prim = std.mem.eql(u8, path, "src/cobra_prim.c");
    const prog = std.mem.eql(u8, path, "src/cobra_prog.c");
    const duplicates = std.mem.eql(u8, path, "src_app/duplicates.c");
    const scope = std.mem.eql(u8, path, "src_app/scope_check.c");
    const taint_table = std.mem.eql(u8, path, "src_app/find_taint_tbl.c");
    const eval = std.mem.eql(u8, path, "src/cobra_eval.c");
    try countExact(input, "printf(\"^\\n<%d>\", yytext[", @intFromBool(eval), path);
    try countExact(input, "var level: u8 = @bitCast(@as(i8, @truncate(c.*.curly)));", @intFromBool(prep), path);
    try countExact(input, "pub fn nextchar(", @intFromBool(lexer), path);
    try countExact(input, "pub fn fhash(", @intFromBool(prim), path);
    try countExact(input, "pub fn s_hash(", @intFromBool(prep), path);
    try countExact(input, "pub export fn hasher(", @intFromBool(links), path);
    try countExact(input, "pub fn hash2_cum(", @intFromBool(prog or duplicates), path);
    try countExact(input, "pub export fn hash_s(", @intFromBool(scope), path);
    try countExact(input, "pub fn t_hash(", @intFromBool(taint_table), path);
    for ([_][]const u8{ "pub fn hash2(", "pub fn hash3(" }) |needle|
        try countExact(input, needle, @intFromBool(prog), path);
    try countExact(input, "@as(usize, @intCast(-@as(c_int, 1)))", @intFromBool(heap), path);
    try countExact(input, "@as(Renum, @bitCast(@intFromBool(", @intFromBool(array), path);
    try countExact(input, "static_local_have_mem.have_mem == @as([*c]usize, @ptrFromInt(", @intFromBool(heap), path);
    try countExact(input, "pub export var track_fd: [*c]FILE = null;", @intFromBool(common), path);
    try countExact(input, "pub export fn set_links(", @intFromBool(links), path);
    try countExact(input, "pub export var counts: [128][*c]Count", @intFromBool(stats), path);
    if (stats) {
        try countExact(input, "cur.*", 13, path);
        try countExact(input, "q.*", 6, path);
        try countExact(input, "cur.*.prv.*.txt", 1, path);
        try countExact(input, "q.*.nxt.*", 1, path);
    }
    try countExact(input, "strstr(progname, \"cobra\")", @intFromBool(prep), path);
    const output = try fixSignedness(a, input, signed_char);
    try countExact(output, "@as(c_int, @as(i8, @bitCast(", if (signed_char) @as(usize, if (lexer or prim or prep or links or scope) 2 else if (prog) 15 else if (duplicates or taint_table) 3 else if (eval) 1 else 0) else 0, path);
    try countExact(output, "@setRuntimeSafety(false)", @intFromBool(stats), path);
    try countExact(output, "var level: i8 = @bitCast(@as(i8, @truncate(c.*.curly)));", @intFromBool(prep and signed_char), path);
    try countExact(output, "__zibra_main_name(progname)", @intFromBool(prep), path);
    return output;
}

test "signed lexer promotions touch two reads once and preserve unsigned targets" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const fixture = "pub fn nextchar(cid: c_int) c_int { var n: c_int = undefined; n = pre[cid].lex_pback[blk: { counter -= 1; break :blk counter; }]; n = pre[cid].lex_in[0]; return n; }";
    const signed = try fixSignedness(a, fixture, true);
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, signed, "@as(c_int, @as(i8, @bitCast("));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, signed, "counter -= 1"));
    try std.testing.expectEqualStrings(fixture, try fixSignedness(a, fixture, false));
    try std.testing.expectError(error.LexerReadCountChanged, fixSignedness(a, "pub fn nextchar() c_int { var n: c_int = 0; n = pre[0].lex_in[0]; return n; }", true));
    try std.testing.expectError(error.LexerReadShapeChanged, fixSignedness(a, "pub fn nextchar() c_int { var n: c_int = 0; n = other[0]; return n; }", true));
}

fn countExact(input: []const u8, needle: []const u8, expected: usize, path: []const u8) !void {
    const found = std.mem.count(u8, input, needle);
    if (found != expected) {
        std.debug.print("{s}: repair pattern {s}: expected {d}, found {d}\n", .{ path, needle, expected, found });
        return error.RepairPreconditionChanged;
    }
}

test "C literal decay is explicit and quoted code is not rewritten" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const output = try fix(arena.allocator(), "pub fn f() void { foo(if (true) @constCast(\"abc\") else @constCast(\"\")); }");
    try std.testing.expectEqualStrings("pub fn f() void { foo(if (true) @as([*c]u8, @constCast(\"abc\")) else @as([*c]u8, @constCast(\"\"))); }", output);
}

test "pinned repairs reject missing and unexpectedly repeated source forms" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    try std.testing.expectError(error.RepairPreconditionChanged, fixPinned(arena.allocator(), "", "src/cobra_heap.c"));
    try std.testing.expectError(error.RepairPreconditionChanged, fixPinned(arena.allocator(), "pub fn f() void { _ = strstr(progname, \"cobra\"); _ = strstr(progname, \"cobra\"); }", "src/cobra_prep.c"));
}
