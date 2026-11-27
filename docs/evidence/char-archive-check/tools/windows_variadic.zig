//! Translate Windows header variadic bodies through ordinary C helpers, then
//! restore Zig C-ABI variadic entry points. The official translator still owns
//! expression and type translation. Only Windows' pointer-valued va_list is used.
const std = @import("std");
const tokenize = @import("prepare.zig").tokenize;

pub const Prepared = struct { output: []const u8, functions: []const []const u8 };

pub fn prepare(a: std.mem.Allocator, input: []const u8, ast: std.json.Value) !Prepared {
    var output = std.ArrayList(u8).init(a);
    var functions = std.ArrayList([]const u8).init(a);
    var cursor: usize = 0;
    for (ast.object.get("inner").?.array.items) |decl| {
        if (!isKind(decl, "FunctionDecl")) continue;
        const variadic = decl.object.get("variadic") orelse continue;
        if (!variadic.bool) continue;
        const inner = decl.object.get("inner") orelse continue;
        var body: ?std.json.Value = null;
        for (inner.array.items) |child| if (isKind(child, "CompoundStmt")) {
            body = child;
            break;
        };
        const compound = body orelse continue;
        const name = decl.object.get("name").?.string;
        const range = try positions(decl);
        const block = try positions(compound);
        const name_start: usize = @intCast(decl.object.get("loc").?.object.get("offset").?.integer);
        if (range.start < cursor or name_start < range.start or name_start + name.len > block.start or block.end != range.end)
            return error.UnsupportedVariadicFunctionRange;
        const params = input[name_start + name.len .. block.start];
        if (std.mem.count(u8, params, "...") != 1) return error.VariadicParameterChanged;
        const helper = try std.fmt.allocPrint(a, "__zibra_va_{s}", .{name});
        try output.appendSlice(input[cursor..range.start]);
        // Keep the exact declaration and its linkage/attributes visible to C.
        try output.appendSlice(input[range.start..block.start]);
        try output.appendSlice(";\n");
        try output.appendSlice(input[range.start..name_start]);
        try output.appendSlice(helper);
        try output.appendSlice(try std.mem.replaceOwned(u8, a, params, "...", "__builtin_va_list __zibra_incoming_varargs"));
        try output.appendSlice(try prepareBody(a, input[block.start..block.end]));
        try output.append('\n');
        cursor = range.end;
        try functions.append(name);
    }
    try output.appendSlice(input[cursor..]);
    return .{ .output = output.items, .functions = functions.items };
}

fn prepareBody(a: std.mem.Allocator, body: []const u8) ![]const u8 {
    const tokens = try tokenize(a, body);
    var output = std.ArrayList(u8).init(a);
    var cursor: usize = 0;
    var starts: usize = 0;
    var ends: usize = 0;
    for (tokens, 0..) |token, i| {
        if (token.start < cursor) continue;
        const word = body[token.start..token.end];
        const start = std.mem.eql(u8, word, "__builtin_va_start");
        const end = std.mem.eql(u8, word, "__builtin_va_end");
        if (!start and !end) continue;
        if (i + 3 >= tokens.len or !std.mem.eql(u8, body[tokens[i + 1].start..tokens[i + 1].end], "(")) return error.UnsupportedVaBuiltin;
        const variable = body[tokens[i + 2].start..tokens[i + 2].end];
        if (variable.len == 0 or (!std.ascii.isAlphabetic(variable[0]) and variable[0] != '_')) return error.UnsupportedVaOperand;
        const closing: usize = if (start) i + 5 else i + 3;
        if (closing >= tokens.len or !std.mem.eql(u8, body[tokens[closing].start..tokens[closing].end], ")")) return error.UnsupportedVaOperand;
        if (start and !std.mem.eql(u8, body[tokens[i + 3].start..tokens[i + 3].end], ",")) return error.UnsupportedVaStart;
        try output.appendSlice(body[cursor..token.start]);
        if (start) {
            starts += 1;
            try output.writer().print("({s} = __zibra_incoming_varargs)", .{variable});
        } else {
            ends += 1;
            try output.appendSlice("((void)0)");
        }
        cursor = tokens[closing].end;
    }
    // All pinned MinGW wrappers start/end exactly one list. Changed input fails.
    if (starts != 1 or ends != 1) return error.VariadicLifetimeChanged;
    try output.appendSlice(body[cursor..]);
    return output.items;
}

pub fn restore(a: std.mem.Allocator, input: [:0]const u8, functions: []const []const u8) ![]const u8 {
    var tree = try std.zig.Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidVariadicZig;
    var names = std.StringHashMap(bool).init(a);
    for (functions) |name| {
        const entry = try names.getOrPut(name);
        if (entry.found_existing) return error.DuplicateVariadicDefinition;
        entry.value_ptr.* = false;
    }
    var output = std.ArrayList(u8).init(a);
    var cursor: usize = 0;
    for (tree.rootDecls()) |node| {
        var buffer: [1]std.zig.Ast.Node.Index = undefined;
        const proto = tree.fullFnProto(&buffer, node) orelse continue;
        const token = proto.name_token orelse continue;
        const name = tree.tokenSlice(token);
        const found = names.getPtr(name) orelse continue;
        if (found.* or tree.nodes.items(.tag)[node] == .fn_decl) return error.UnexpectedVariadicDefinition;
        if (proto.extern_export_inline_token == null or tree.tokens.items(.tag)[proto.extern_export_inline_token.?] != .keyword_extern or proto.ast.callconv_expr != 0)
            return error.UnexpectedVariadicPrototype;
        found.* = true;
        const start = tree.tokens.items(.start)[proto.firstToken()];
        const end = tree.tokens.items(.start)[tree.lastToken(node)] + tree.tokenSlice(tree.lastToken(node)).len;
        const return_start = tree.tokens.items(.start)[tree.firstToken(proto.ast.return_type)];
        try output.appendSlice(input[cursor..start]);
        try output.appendSlice("pub fn ");
        try output.appendSlice(input[tree.tokens.items(.start)[token]..return_start]);
        try output.appendSlice("callconv(.c) ");
        try output.appendSlice(tree.getNodeSource(proto.ast.return_type));
        // Zig17's std.lang.VaList rejects Windows LLVM code generation. Use
        // the pointer-valued Win64 list and the same typed LLVM intrinsics as
        // Clang, without depending on the disabled generic builtin.
        try output.appendSlice(" {\n    var __zibra_ap: [*c]u8 = undefined;\n    @\"llvm.va_start.p0\"(@ptrCast(&__zibra_ap));\n    defer @\"llvm.va_end.p0\"(@ptrCast(&__zibra_ap));\n    return ");
        try output.writer().print("__zibra_va_{s}(", .{name});
        var iterator = proto.iterate(&tree);
        var ellipsis: usize = 0;
        while (iterator.next()) |param| {
            if (param.anytype_ellipsis3) |ellipsis_token| {
                if (tree.tokens.items(.tag)[ellipsis_token] != .ellipsis3) return error.UnexpectedVariadicParameter;
                ellipsis += 1;
            } else {
                const parameter_name = param.name_token orelse return error.UnnamedVariadicParameter;
                try output.writer().print("{s}, ", .{tree.tokenSlice(parameter_name)});
            }
        }
        if (ellipsis != 1) return error.MissingVariadicParameter;
        try output.appendSlice("@ptrCast(__zibra_ap));\n}\n");
        cursor = end;
        if (cursor < input.len and input[cursor] == ';') cursor += 1;
    }
    var iter = names.iterator();
    while (iter.next()) |entry| if (!entry.value_ptr.*) {
        std.debug.print("missing variadic prototype: {s}\n", .{entry.key_ptr.*});
        return error.MissingVariadicPrototype;
    };
    try output.appendSlice(input[cursor..]);
    if (functions.len != 0) {
        if (std.mem.indexOf(u8, input, "llvm.va_start") != null or std.mem.indexOf(u8, input, "llvm.va_end") != null)
            return error.VariadicIntrinsicCollision;
        try output.appendSlice("\nextern fn @\"llvm.va_start.p0\"(*anyopaque) callconv(.c) void;\nextern fn @\"llvm.va_end.p0\"(*anyopaque) callconv(.c) void;\n");
    }
    return output.items;
}

fn isKind(value: std.json.Value, kind: []const u8) bool {
    const actual = value.object.get("kind") orelse return false;
    return std.mem.eql(u8, actual.string, kind);
}
fn positions(value: std.json.Value) !struct { start: usize, end: usize } {
    const range = value.object.get("range").?.object;
    const start = range.get("begin").?.object.get("offset") orelse return error.MissingSourceOffset;
    const end = range.get("end").?.object;
    const offset = end.get("offset") orelse return error.MissingSourceOffset;
    return .{ .start = @intCast(start.integer), .end = @intCast(offset.integer + end.get("tokLen").?.integer) };
}

test "Windows va_list forwarding preserves list operand and checks lifetime counts" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const body = "{ va_list ap; __builtin_va_start(ap, last); int r = vf(ap); __builtin_va_end(ap); return r; }";
    const result = try prepareBody(a, body);
    try std.testing.expect(std.mem.indexOf(u8, result, "(ap = __zibra_incoming_varargs)") != null);
    try std.testing.expect(std.mem.indexOf(u8, result, "vf(ap)") != null);
    try std.testing.expectError(error.VariadicLifetimeChanged, prepareBody(a, "{ return 0; }"));
    try std.testing.expectError(error.UnsupportedVaOperand, prepareBody(a, "{ __builtin_va_start(*ap, last); __builtin_va_end(*ap); }"));
}
