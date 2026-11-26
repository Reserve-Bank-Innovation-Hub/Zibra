// SPDX-License-Identifier: Apache-2.0

//! Preserve the pinned C compiler's unchecked scalar operations. This pass is
//! deliberately limited to audited Cobra functions, not imported headers.
const std = @import("std");
const assert = std.debug.assert;
const Ast = std.zig.Ast;

const Rule = struct { name: []const u8, casts: usize };
const rules = [_]Rule{
    // Official translate-c duplicates the shared UNDEF/VAL fallthrough body.
    .{ .name = "set_array_element", .casts = 2 }, .{ .name = "eval_aname", .casts = 1 },
    .{ .name = "get_var", .casts = 1 },           .{ .name = "substr", .casts = 3 },
    .{ .name = "print_args", .casts = 9 },        .{ .name = "print_format", .casts = 1 },
    .{ .name = "val2str", .casts = 4 },           .{ .name = "match_anywhere", .casts = 1 },
    .{ .name = "do_incr_decr", .casts = 2 },      .{ .name = "do_assignment", .casts = 21 },
    .{ .name = "sum_var", .casts = 2 },           .{ .name = "get_cumulative", .casts = 1 },
    .{ .name = "eval_prog", .casts = 20 },        .{ .name = "mk_var", .casts = 1 },
    .{ .name = "exec_prog", .casts = 1 },
};

/// Replace the input bytes `[first, last)` with `text`.
const Edit = struct { first: usize, last: usize, text: []const u8 };

/// Operator repairs found so far; the pinned counts span all matched functions.
const OperatorCounts = struct {
    shifts: usize = 0,
    remainders: usize = 0,
    element_updates: usize = 0,
};

// Result-location propagation retains the exact original destination type,
// including implicit argument/field/return conversions. The argument stays
// outside the inner unsafe block and runs once.
const conversion_template = "__zibra_cast: {{ const __zibra_value = {s}; " ++
    "break :__zibra_cast __zibra_unchecked: {{ @setRuntimeSafety(false); " ++
    "break :__zibra_unchecked @intFromFloat(__zibra_value); }}; }}";

const shift_helper =
    \\
    \\fn __zibra_shift_count(__zibra_count: c_int) u5 {
    \\    // The pinned x86_64 and AArch64 C executables use 32-bit native
    \\    // variable shifts, whose count is the low five bits. An unchecked
    \\    // narrowing cast would introduce a new LLVM range assumption.
    \\    comptime { if (@bitSizeOf(c_int) != 32) @compileError("unsupported C shift width"); }
    \\    return @truncate(@as(c_uint, @bitCast(__zibra_count)));
    \\}
    \\
;

const remainder_helper =
    \\
    \\fn __zibra_signed_remainder(numerator: c_int, denominator: c_int) c_int {
    \\    @setRuntimeSafety(false); // Emit the original C signed remainder operation.
    \\    return @rem(numerator, denominator);
    \\}
    \\
;

pub fn repair(allocator: std.mem.Allocator, input: [:0]const u8, pinned: bool) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    var tree = try parse(allocator, input);
    assert(tree.nodes.len > 0);
    defer tree.deinit(allocator);
    var edits: std.ArrayList(Edit) = .empty;
    for (tree.rootDecls()) |decl| {
        const name = function_name(&tree, decl) orelse continue;
        const rule = for (rules) |rule| {
            if (std.mem.eql(u8, name, rule.name)) break rule;
        } else continue;
        const count = try conversion_edits(allocator, &tree, decl, &edits);
        if (pinned and count != rule.casts) {
            std.debug.print(
                "{s}: expected {d} floating conversions, found {d}\n",
                .{ name, rule.casts, count },
            );
            return error.FloatConversionCountChanged;
        }
    }
    const converted = try apply_edits(allocator, input, edits.items);
    return repair_operators(allocator, try allocator.dupeSentinel(u8, converted, 0), pinned);
}

/// Appends an unchecked replacement for each `@intFromFloat` inside `decl`
/// and returns how many were found.
fn conversion_edits(
    allocator: std.mem.Allocator,
    tree: *const Ast,
    decl: Ast.Node.Index,
    edits: *std.ArrayList(Edit),
) !usize {
    assert(@backingInt(decl) < tree.nodes.len);
    const tags = tree.nodes.items(.tag);
    const data = tree.nodes.items(.data);
    const main_tokens = tree.nodes.items(.main_token);
    const starts = tree.tokens.items(.start);
    const first = starts[tree.firstToken(decl)];
    const last = starts[tree.lastToken(decl)];
    assert(first <= last);
    const before = edits.items.len;
    for (tags, 0..) |tag, index| {
        if (tag != .builtin_call_two) continue;
        const token = main_tokens[index];
        if (starts[token] < first or starts[token] > last or
            !std.mem.eql(u8, tree.tokenSlice(token), "@intFromFloat")) continue;
        const arguments = data[index].opt_node_and_opt_node;
        if (arguments[1] != .none) return error.FloatConversionShapeChanged;
        const value = arguments[0].unwrap() orelse return error.FloatConversionShapeChanged;
        const final_token = tree.lastToken(@fromBackingInt(@intCast(index)));
        const argument = tree.getNodeSource(value);
        try edits.append(allocator, .{
            .first = starts[token],
            .last = starts[final_token] + tree.tokenSlice(final_token).len,
            .text = try std.fmt.allocPrint(allocator, conversion_template, .{argument}),
        });
    }
    return edits.items.len - before;
}

fn repair_operators(allocator: std.mem.Allocator, input: [:0]const u8, pinned: bool) ![]const u8 {
    var tree = try parse(allocator, input);
    defer tree.deinit(allocator);
    var edits: std.ArrayList(Edit) = .empty;
    var counts: OperatorCounts = .{};
    for (tree.rootDecls()) |decl| {
        const name = function_name(&tree, decl) orelse continue;
        const interpreter = std.mem.eql(u8, name, "eval_prog");
        const array_update = std.mem.eql(u8, name, "incr_aname_el");
        if (!interpreter and !array_update) continue;
        assert(interpreter != array_update);
        try operator_edits(allocator, &tree, decl, interpreter, &edits, &counts);
        if (pinned and interpreter and (counts.shifts != 2 or counts.remainders != 1)) {
            return error.NativeOperatorCountChanged;
        }
        if (pinned and array_update and counts.element_updates != 2) {
            return error.ArrayUpdateCountChanged;
        }
    }
    assert(edits.items.len == counts.shifts + counts.remainders + counts.element_updates);
    const repaired = try apply_edits(allocator, input, edits.items);
    return std.mem.concat(allocator, u8, &.{
        repaired,
        if (counts.shifts > 0) shift_helper else "",
        if (counts.remainders > 0) remainder_helper else "",
    });
}

/// Appends the native-operator repairs inside `decl`: shifts and remainders in
/// the interpreter, otherwise the wrapping array element updates.
fn operator_edits(
    allocator: std.mem.Allocator,
    tree: *const Ast,
    decl: Ast.Node.Index,
    interpreter: bool,
    edits: *std.ArrayList(Edit),
    counts: *OperatorCounts,
) !void {
    assert(@backingInt(decl) < tree.nodes.len);
    const main_tokens = tree.nodes.items(.main_token);
    const starts = tree.tokens.items(.start);
    const first = starts[tree.firstToken(decl)];
    const last = starts[tree.lastToken(decl)];
    assert(first <= last);
    for (0..tree.nodes.len) |index| {
        const node: Ast.Node.Index = @fromBackingInt(@intCast(index));
        const token = main_tokens[index];
        if (starts[token] < first or starts[token] > last) continue;
        if (!interpreter) {
            if (try element_update(tree, node)) |edit| {
                try edits.append(allocator, edit);
                counts.element_updates += 1;
            }
            continue;
        }
        if (try shift_count(tree, node)) |edit| {
            try edits.append(allocator, edit);
            counts.shifts += 1;
        }
        if (signed_remainder(tree, node)) |edit| {
            try edits.append(allocator, edit);
            counts.remainders += 1;
        }
    }
}

fn element_update(tree: *const Ast, node: Ast.Node.Index) !?Edit {
    assert(@backingInt(node) < tree.nodes.len);
    const index = @backingInt(node);
    const tag = tree.nodes.items(.tag)[index];
    if (tag != .assign_add and tag != .assign_sub) return null;
    const lhs, const rhs = tree.nodes.items(.data)[index].node_and_node;
    if (!std.mem.eql(u8, tree.getNodeSource(lhs), "e.*.val")) return null;
    if (!std.mem.eql(u8, tree.getNodeSource(rhs), "1")) return error.ArrayUpdateShapeChanged;
    // The pinned C machine increments/decrements this signed int
    // with wrapping native instructions. Keep other additions safe.
    const token = tree.nodes.items(.main_token)[index];
    const start = tree.tokens.items(.start)[token];
    assert(tree.tokenSlice(token).len == "+=".len);
    return .{
        .first = start,
        .last = start + tree.tokenSlice(token).len,
        .text = if (tag == .assign_add) "+%=" else "-%=",
    };
}

fn shift_count(tree: *const Ast, node: Ast.Node.Index) !?Edit {
    assert(@backingInt(node) < tree.nodes.len);
    assert(tree.nodes.len > 0);
    const index = @backingInt(node);
    const tags = tree.nodes.items(.tag);
    const main_tokens = tree.nodes.items(.main_token);
    if (tags[index] != .shl and tags[index] != .shr) return null;
    const rhs = @backingInt(tree.nodes.items(.data)[index].node_and_node[1]);
    if (tags[rhs] != .builtin_call_two or
        !std.mem.eql(u8, tree.tokenSlice(main_tokens[rhs]), "@intCast"))
    {
        return error.ShiftShapeChanged;
    }
    const start = tree.tokens.items(.start)[main_tokens[rhs]];
    return .{ .first = start, .last = start + "@intCast".len, .text = "__zibra_shift_count" };
}

fn signed_remainder(tree: *const Ast, node: Ast.Node.Index) ?Edit {
    assert(@backingInt(node) < tree.nodes.len);
    const source = tree.getNodeSource(node);
    const old_name = std.mem.eql(u8, source, "__helpers.signedRemainder");
    const new_name = std.mem.eql(u8, source, "__helpers.signed_remainder");
    const tag = tree.nodes.items(.tag)[@backingInt(node)];
    if (tag != .field_access or (!old_name and !new_name)) return null;
    const starts = tree.tokens.items(.start);
    const final_token = tree.lastToken(node);
    const edit: Edit = .{
        .first = starts[tree.firstToken(node)],
        .last = starts[final_token] + tree.tokenSlice(final_token).len,
        .text = "__zibra_signed_remainder",
    };
    assert(edit.last - edit.first == source.len);
    return edit;
}

/// Applies non-overlapping edits in source order.
fn apply_edits(allocator: std.mem.Allocator, input: []const u8, edits: []Edit) ![]const u8 {
    std.mem.sort(Edit, edits, {}, edit_less);
    var out: std.ArrayList(u8) = .empty;
    var cursor: usize = 0;
    var removed: usize = 0;
    var added: usize = 0;
    for (edits) |edit| {
        if (edit.first < cursor) return error.OverlappingNumericRepair;
        assert(edit.first <= edit.last and edit.last <= input.len);
        try out.appendSlice(allocator, input[cursor..edit.first]);
        try out.appendSlice(allocator, edit.text);
        cursor = edit.last;
        removed += edit.last - edit.first;
        added += edit.text.len;
    }
    try out.appendSlice(allocator, input[cursor..]);
    assert(out.items.len + removed == input.len + added);
    return out.toOwnedSlice(allocator);
}

fn edit_less(_: void, left: Edit, right: Edit) bool {
    assert(left.first <= left.last);
    assert(right.first <= right.last);
    return left.first < right.first;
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

test "conversion repair keeps argument evaluation outside the unchecked cast" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const input = "pub fn val2str() c_int { return @intFromFloat(value + increment()); }";
    const output = try repair(allocator, input, false);
    const hoisted = "const __zibra_value = value + increment();";
    try std.testing.expect(std.mem.find(u8, output, hoisted) != null);
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, output, "increment()"));
    try std.testing.expectError(error.FloatConversionCountChanged, repair(allocator, input, true));
    const unrelated = "pub fn unrelated() c_int { return @intFromFloat(value); }";
    try std.testing.expectEqualStrings(unrelated, try repair(allocator, unrelated, false));
}
