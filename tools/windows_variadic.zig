// SPDX-License-Identifier: Apache-2.0

//! Translate Windows header variadic bodies through ordinary C helpers, then
//! restore Zig C-ABI variadic entry points. The official translator still owns
//! expression and type translation. Only Windows' pointer-valued va_list is used.
//!
//! Each pass visits every Clang AST declaration, C token, or Zig root
//! declaration once, so work is bounded by the input size.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const Ast = std.zig.Ast;
const tokenize = @import("prepare.zig").tokenize;

pub const Prepared = struct { output: []const u8, functions: []const []const u8 };

const SourceRange = struct { start: usize, end: usize };

/// A variadic C function definition located through the Clang JSON AST.
const VariadicDefinition = struct {
    name: []const u8,
    range: SourceRange,
    block: SourceRange,
    name_start: usize,
};

pub fn prepare(allocator: Allocator, input: []const u8, ast: std.json.Value) !Prepared {
    assert(input.len <= 64 * 1024 * 1024);
    var output = std.ArrayList(u8).init(allocator);
    var functions = std.ArrayList([]const u8).init(allocator);
    var cursor: usize = 0;
    for (ast.object.get("inner").?.array.items) |decl| {
        const definition = try variadic_definition(decl) orelse continue;
        const range = definition.range;
        const block = definition.block;
        const name_start = definition.name_start;
        if (range.start < cursor or name_start < range.start or
            name_start + definition.name.len > block.start or block.end != range.end)
            return error.UnsupportedVariadicFunctionRange;
        try output.appendSlice(input[cursor..range.start]);
        try emit_helper(allocator, &output, input, definition);
        cursor = range.end;
        try functions.append(definition.name);
    }
    try output.appendSlice(input[cursor..]);
    assert(cursor <= input.len);
    return .{ .output = output.items, .functions = functions.items };
}

/// Return the definition when `decl` is a variadic function with a body.
fn variadic_definition(decl: std.json.Value) !?VariadicDefinition {
    if (!is_kind(decl, "FunctionDecl")) return null;
    const variadic = decl.object.get("variadic") orelse return null;
    if (!variadic.bool) return null;
    const inner = decl.object.get("inner") orelse return null;
    var body: ?std.json.Value = null;
    for (inner.array.items) |child| if (is_kind(child, "CompoundStmt")) {
        body = child;
        break;
    };
    const compound = body orelse return null;
    const name = decl.object.get("name").?.string;
    const range = try positions(decl);
    const block = try positions(compound);
    const name_start: usize = @intCast(decl.object.get("loc").?.object.get("offset").?.integer);
    return .{ .name = name, .range = range, .block = block, .name_start = name_start };
}

/// Emit the unchanged prototype followed by a `va_list` helper definition.
fn emit_helper(
    allocator: Allocator,
    output: *std.ArrayList(u8),
    input: []const u8,
    definition: VariadicDefinition,
) !void {
    const range = definition.range;
    const block = definition.block;
    const name_start = definition.name_start;
    assert(range.start <= name_start);
    assert(name_start + definition.name.len <= block.start);
    const params = input[name_start + definition.name.len .. block.start];
    if (std.mem.count(u8, params, "...") != 1) return error.VariadicParameterChanged;
    const helper = try std.fmt.allocPrint(allocator, "__zibra_va_{s}", .{definition.name});
    // Keep the exact declaration and its linkage/attributes visible to C.
    try output.appendSlice(input[range.start..block.start]);
    try output.appendSlice(";\n");
    try output.appendSlice(input[range.start..name_start]);
    try output.appendSlice(helper);
    const list = "__builtin_va_list __zibra_incoming_varargs";
    try output.appendSlice(try std.mem.replaceOwned(u8, allocator, params, "...", list));
    try output.appendSlice(try prepare_body(allocator, input[block.start..block.end]));
    try output.append('\n');
}

fn token_text(body: []const u8, token: @import("prepare.zig").Token) []const u8 {
    assert(token.start <= token.end);
    assert(token.end <= body.len);
    return body[token.start..token.end];
}

/// Replace `va_start(list, last)` by assignment from the incoming list and
/// `va_end(list)` by a no-op; the caller owns the list lifetime.
fn prepare_body(allocator: Allocator, body: []const u8) ![]const u8 {
    const tokens = try tokenize(allocator, body);
    var output = std.ArrayList(u8).init(allocator);
    var cursor: usize = 0;
    var starts: usize = 0;
    var ends: usize = 0;
    for (tokens, 0..) |token, i| {
        if (token.start < cursor) continue;
        const word = token_text(body, token);
        const start = std.mem.eql(u8, word, "__builtin_va_start");
        const end = std.mem.eql(u8, word, "__builtin_va_end");
        if (!start and !end) continue;
        if (i + 3 >= tokens.len or !std.mem.eql(u8, token_text(body, tokens[i + 1]), "("))
            return error.UnsupportedVaBuiltin;
        const variable = token_text(body, tokens[i + 2]);
        if (variable.len == 0 or (!std.ascii.isAlphabetic(variable[0]) and variable[0] != '_'))
            return error.UnsupportedVaOperand;
        const closing: usize = if (start) i + 5 else i + 3;
        if (closing >= tokens.len or !std.mem.eql(u8, token_text(body, tokens[closing]), ")"))
            return error.UnsupportedVaOperand;
        if (start and !std.mem.eql(u8, token_text(body, tokens[i + 3]), ","))
            return error.UnsupportedVaStart;
        try output.appendSlice(body[cursor..token.start]);
        if (start) {
            starts += 1;
            try output.writer().print("({s} = __zibra_incoming_varargs)", .{variable});
        } else {
            ends += 1;
            try output.appendSlice("((void)0)");
        }
        cursor = tokens[closing].end;
        assert(cursor > token.end);
    }
    // All pinned MinGW wrappers start/end exactly one list. Changed input fails.
    if (starts != 1 or ends != 1) return error.VariadicLifetimeChanged;
    assert(cursor <= body.len);
    try output.appendSlice(body[cursor..]);
    return output.items;
}

const va_intrinsics = "\nextern fn @\"llvm.va_start.p0\"(*anyopaque) callconv(.c) void;\n" ++
    "extern fn @\"llvm.va_end.p0\"(*anyopaque) callconv(.c) void;\n";

pub fn restore(
    allocator: Allocator,
    input: [:0]const u8,
    functions: []const []const u8,
) ![]const u8 {
    var tree = try Ast.parse(allocator, input, .zig);
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidVariadicZig;
    // Maps each expected function to whether its prototype was restored.
    var names = std.StringHashMap(bool).init(allocator);
    for (functions) |name| {
        const entry = try names.getOrPut(name);
        if (entry.found_existing) return error.DuplicateVariadicDefinition;
        entry.value_ptr.* = false;
    }
    assert(names.count() == functions.len);
    var output = std.ArrayList(u8).init(allocator);
    var cursor: usize = 0;
    for (tree.rootDecls()) |node| {
        cursor = try restore_prototype(&tree, &names, &output, cursor, node);
    }
    var iterator = names.iterator();
    while (iterator.next()) |entry| if (!entry.value_ptr.*) {
        std.debug.print("missing variadic prototype: {s}\n", .{entry.key_ptr.*});
        return error.MissingVariadicPrototype;
    };
    assert(cursor <= input.len);
    try output.appendSlice(input[cursor..]);
    if (functions.len != 0) {
        if (std.mem.indexOf(u8, input, "llvm.va_start") != null or
            std.mem.indexOf(u8, input, "llvm.va_end") != null)
            return error.VariadicIntrinsicCollision;
        try output.appendSlice(va_intrinsics);
    }
    return output.items;
}

/// Replace one expected extern prototype by a Zig variadic wrapper that forwards
/// to the translated helper. Returns the new input cursor.
fn restore_prototype(
    tree: *const Ast,
    names: *std.StringHashMap(bool),
    output: *std.ArrayList(u8),
    cursor: usize,
    node: Ast.Node.Index,
) !usize {
    var buffer: [1]Ast.Node.Index = undefined;
    const proto = tree.fullFnProto(&buffer, node) orelse return cursor;
    const token = proto.name_token orelse return cursor;
    const name = tree.tokenSlice(token);
    const found = names.getPtr(name) orelse return cursor;
    if (found.* or tree.nodes.items(.tag)[node] == .fn_decl)
        return error.UnexpectedVariadicDefinition;
    const modifier = proto.extern_export_inline_token;
    if (modifier == null or tree.tokens.items(.tag)[modifier.?] != .keyword_extern or
        proto.ast.callconv_expr != 0)
        return error.UnexpectedVariadicPrototype;
    found.* = true;
    const starts = tree.tokens.items(.start);
    const input = tree.source;
    const start = starts[proto.firstToken()];
    const end = starts[tree.lastToken(node)] + tree.tokenSlice(tree.lastToken(node)).len;
    const return_start = starts[tree.firstToken(proto.ast.return_type)];
    assert(cursor <= start);
    assert(start < return_start and return_start < end);
    try output.appendSlice(input[cursor..start]);
    try output.appendSlice("pub fn ");
    try output.appendSlice(input[starts[token]..return_start]);
    try output.appendSlice("callconv(.c) ");
    try output.appendSlice(tree.getNodeSource(proto.ast.return_type));
    // Zig17's std.lang.VaList rejects Windows LLVM code generation. Use
    // the pointer-valued Win64 list and the same typed LLVM intrinsics as
    // Clang, without depending on the disabled generic builtin.
    try output.appendSlice(" {\n    var __zibra_ap: [*c]u8 = undefined;\n" ++
        "    @\"llvm.va_start.p0\"(@ptrCast(&__zibra_ap));\n" ++
        "    defer @\"llvm.va_end.p0\"(@ptrCast(&__zibra_ap));\n    return ");
    try output.writer().print("__zibra_va_{s}(", .{name});
    try emit_forward_arguments(tree, proto, output);
    try output.appendSlice("@ptrCast(__zibra_ap));\n}\n");
    var next = end;
    if (next < input.len and input[next] == ';') next += 1;
    assert(next > cursor);
    return next;
}

/// Forward each named parameter; exactly one `...` must close the list.
fn emit_forward_arguments(
    tree: *const Ast,
    proto: Ast.full.FnProto,
    output: *std.ArrayList(u8),
) !void {
    var iterator = proto.iterate(tree);
    var ellipsis: usize = 0;
    while (iterator.next()) |param| {
        if (param.anytype_ellipsis3) |ellipsis_token| {
            if (tree.tokens.items(.tag)[ellipsis_token] != .ellipsis3)
                return error.UnexpectedVariadicParameter;
            ellipsis += 1;
        } else {
            const parameter_name = param.name_token orelse return error.UnnamedVariadicParameter;
            try output.writer().print("{s}, ", .{tree.tokenSlice(parameter_name)});
        }
    }
    if (ellipsis != 1) return error.MissingVariadicParameter;
}

fn is_kind(value: std.json.Value, kind: []const u8) bool {
    assert(kind.len <= 64 * 1024 * 1024);
    assert(kind.len != 0);
    const actual = value.object.get("kind") orelse return false;
    return std.mem.eql(u8, actual.string, kind);
}

fn positions(value: std.json.Value) !SourceRange {
    const range = value.object.get("range").?.object;
    const start = range.get("begin").?.object.get("offset") orelse return error.MissingSourceOffset;
    const end = range.get("end").?.object;
    const offset = end.get("offset") orelse return error.MissingSourceOffset;
    return .{
        .start = @intCast(start.integer),
        .end = @intCast(offset.integer + end.get("tokLen").?.integer),
    };
}

test "Windows va_list forwarding preserves list operand and checks lifetime counts" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const body = "{ va_list ap; __builtin_va_start(ap, last); int r = vf(ap); " ++
        "__builtin_va_end(ap); return r; }";
    const result = try prepare_body(allocator, body);
    try std.testing.expect(std.mem.indexOf(u8, result, "(ap = __zibra_incoming_varargs)") != null);
    try std.testing.expect(std.mem.indexOf(u8, result, "vf(ap)") != null);
    const empty = prepare_body(allocator, "{ return 0; }");
    try std.testing.expectError(error.VariadicLifetimeChanged, empty);
    try std.testing.expectError(
        error.UnsupportedVaOperand,
        prepare_body(allocator, "{ __builtin_va_start(*ap, last); __builtin_va_end(*ap); }"),
    );
}
