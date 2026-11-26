// SPDX-License-Identifier: Apache-2.0

//! Count-checked extraction of the two translated, unconditional output runs.
//! Original statement source is moved verbatim into short sequential helpers;
//! public entry points retain their signatures, filtering and return behavior.
const std = @import("std");
const assert = std.debug.assert;
const Ast = std.zig.Ast;
const Node = Ast.Node.Index;

const statements_per_part = 16;
const source_size_max = 64 * 1024 * 1024;

pub const Result = struct {
    output: []const u8,
    helpers: usize,
};

const Spec = struct {
    path: []const u8,
    name: []const u8,
    signature: []const u8,
    part_base: []const u8,
    print_prefix: []const u8,
    prefix_count: usize,
    print_count: usize,
    suffix_count: usize,
    summary: bool,
};

const usage_spec = Spec{
    .path = "src/cobra_prep.c",
    .name = "usage",
    .signature = "pub fn usage(arg_s: [*c]u8) callconv(.c) c_int {",
    .part_base = "usage_part",
    .print_prefix = "_ = fprintf(",
    .prefix_count = 2,
    .print_count = 77,
    .suffix_count = 1,
    .summary = false,
};

const help_spec = Spec{
    .path = "src/cobra_lib.c",
    .name = "help",
    .signature = "pub fn help(arg_s: [*c]u8, arg_unused: [*c]u8) callconv(.c) void {",
    .part_base = "help_summary_part",
    .print_prefix = "_ = printf(",
    .prefix_count = 17,
    .print_count = 98,
    .suffix_count = 0,
    .summary = true,
};

/// Applies only the specified unit pass. Other units are returned by identity.
pub fn split(allocator: std.mem.Allocator, source: [:0]const u8, path: []const u8) !Result {
    assert(source.len <= source_size_max);
    assert(std.mem.endsWith(u8, path, ".c"));
    const spec: Spec = if (std.mem.eql(u8, path, usage_spec.path))
        usage_spec
    else if (std.mem.eql(u8, path, help_spec.path))
        help_spec
    else
        return .{ .output = source, .helpers = 0 };
    if (std.mem.count(u8, source, spec.signature) != 1) {
        return error.UnexpectedSignatureCount;
    }
    if (std.mem.find(u8, source, spec.part_base) != null) {
        return error.HelpersAlreadyPresent;
    }
    const output = try split_function(allocator, source, spec);
    assert(std.mem.count(u8, output, spec.signature) == 1);
    return .{
        .output = output,
        .helpers = part_count(spec) + @intFromBool(spec.summary),
    };
}

fn part_count(spec: Spec) usize {
    assert(spec.print_count > 0);
    assert(statements_per_part > 0);
    return std.math.divCeil(usize, spec.print_count, statements_per_part) catch unreachable;
}

fn split_function(
    allocator: std.mem.Allocator,
    source: [:0]const u8,
    spec: Spec,
) ![]const u8 {
    var tree = try Ast.parse(allocator, source, .{});
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidTranslatedZig;
    const node = try find_function(&tree, spec.name);
    // `fn_decl` payload is `(prototype, body)`; node indices are typed enums.
    const body = tree.nodeData(node).node_and_node[1];
    const statements = try block_statements(&tree, body);
    try validate_function(&tree, source, node, statements, spec);

    var output = std.ArrayList(u8).empty;
    errdefer output.deinit(allocator);
    const function_start = tree.tokens.items(.start)[tree.firstToken(node)];
    const last = tree.lastToken(node);
    const function_end = tree.tokens.items(.start)[last] + tree.tokenSlice(last).len;
    try output.appendSlice(allocator, source[0..function_start]);
    try emit_wrapper(allocator, &output, &tree, statements, spec);
    if (spec.summary) try emit_summary(allocator, &output, spec);
    try emit_parts(allocator, &output, &tree, statements, spec);
    try output.appendSlice(allocator, source[function_end..]);
    assert(output.items.len > source.len);
    return output.toOwnedSlice(allocator);
}

fn find_function(tree: *const Ast, name: []const u8) !Node {
    assert(name.len > 0);
    var found: ?Node = null;
    for (tree.rootDecls()) |node| {
        if (tree.nodeTag(node) != .fn_decl) continue;
        var buffer: [1]Node = undefined;
        const proto = tree.fullFnProto(&buffer, node).?;
        const token = proto.name_token orelse continue;
        if (!std.mem.eql(u8, tree.tokenSlice(token), name)) continue;
        if (found != null) return error.DuplicateFunction;
        found = node;
    }
    return found orelse error.MissingFunction;
}

fn block_statements(tree: *const Ast, body: Node) ![]const Node {
    assert(@backingInt(body) < tree.nodes.len);
    const data = tree.nodeData(body);
    return switch (tree.nodeTag(body)) {
        // Block contents live in the AST node's `extra_data` range, as the Zig
        // AST defines it.
        .block, .block_semicolon => tree.extraDataSlice(data.extra_range, Node),
        else => error.UnexpectedFunctionBody,
    };
}

fn validate_function(
    tree: *const Ast,
    source: []const u8,
    node: Node,
    statements: []const Node,
    spec: Spec,
) !void {
    const start = tree.tokens.items(.start)[tree.firstToken(node)];
    if (!std.mem.startsWith(u8, source[start..], spec.signature)) {
        return error.UnexpectedSignatureSpan;
    }
    const expected = spec.prefix_count + spec.print_count + spec.suffix_count;
    if (statements.len != expected) return error.UnexpectedStatementCount;
    const prints = statements[spec.prefix_count .. spec.prefix_count + spec.print_count];
    for (prints) |statement| {
        const text = statement_source(tree, statement);
        if (!std.mem.startsWith(u8, text, spec.print_prefix) or
            !std.mem.endsWith(u8, text, ";")) return error.UnexpectedPrintStatement;
        if (std.mem.find(u8, text, "__zibra_") != null) return error.UnexpectedMarker;
    }
    if (spec.summary) {
        try validate_help(tree, statements, prints);
    } else {
        try validate_usage(tree, statements);
    }
    assert(prints.len == spec.print_count);
}

fn validate_usage(tree: *const Ast, statements: []const Node) !void {
    const first = statement_source(tree, statements[0]);
    const second = statement_source(tree, statements[1]);
    const last = statement_source(tree, statements[statements.len - 1]);
    if (!std.mem.eql(u8, first, "var s = arg_s;") or
        !std.mem.eql(u8, second, "_ = &s;") or
        !std.mem.eql(u8, last, "return 1;")) return error.UnexpectedUsageShape;
    assert(statements.len == usage_spec.prefix_count + usage_spec.print_count + 1);
}

fn validate_help(tree: *const Ast, statements: []const Node, prints: []const Node) !void {
    const function_prefix = statements[0..help_spec.prefix_count];
    var early_returns: usize = 0;
    for (function_prefix) |statement| {
        if (std.mem.find(u8, statement_source(tree, statement), "return;") != null) {
            early_returns += 1;
        }
    }
    if (early_returns != 4) return error.UnexpectedHelpControlFlow;
    const first = statement_source(tree, prints[0]);
    const last = statement_source(tree, prints[prints.len - 1]);
    if (std.mem.find(u8, first, "@constCast(\"quit\")") == null or
        std.mem.find(u8, last, "which can be useful with mark ir in scripts") == null)
    {
        return error.UnexpectedHelpSummarySpan;
    }
    for (prints) |statement| {
        for ([_][]const u8{ "s", "i", "j", "unused" }) |name| {
            if (uses_identifier(tree, statement, name)) return error.SummaryUsesWrapperLocal;
        }
    }
    assert(early_returns == 4);
}

fn emit_wrapper(
    allocator: std.mem.Allocator,
    output: *std.ArrayList(u8),
    tree: *const Ast,
    statements: []const Node,
    spec: Spec,
) !void {
    try output.print(allocator, "{s}\n", .{spec.signature});
    for (statements[0..spec.prefix_count]) |statement| {
        try emit_statement(allocator, output, statement_source(tree, statement));
    }
    if (spec.summary) {
        try output.appendSlice(allocator, "    help_summary();\n");
    } else {
        for (0..part_count(spec)) |part| {
            const prints = part_statements(statements, spec, part);
            const argument = uses_s(tree, prints);
            try output.print(allocator, "    {s}_{d}({s});\n", .{
                spec.part_base, part + 1, if (argument) "s" else "",
            });
        }
    }
    for (statements[spec.prefix_count + spec.print_count ..]) |statement| {
        try emit_statement(allocator, output, statement_source(tree, statement));
    }
    try output.appendSlice(allocator, "}\n");
    assert(output.items.len > spec.signature.len);
}

fn emit_summary(allocator: std.mem.Allocator, output: *std.ArrayList(u8), spec: Spec) !void {
    assert(spec.summary);
    try output.appendSlice(allocator, "fn help_summary() void {\n");
    for (0..part_count(spec)) |part| {
        try output.print(allocator, "    {s}_{d}();\n", .{ spec.part_base, part + 1 });
    }
    try output.appendSlice(allocator, "}\n");
    assert(part_count(spec) == 7);
}

fn emit_parts(
    allocator: std.mem.Allocator,
    output: *std.ArrayList(u8),
    tree: *const Ast,
    statements: []const Node,
    spec: Spec,
) !void {
    for (0..part_count(spec)) |part| {
        const prints = part_statements(statements, spec, part);
        const argument = !spec.summary and uses_s(tree, prints);
        try output.print(allocator, "fn {s}_{d}(", .{ spec.part_base, part + 1 });
        if (argument) try output.appendSlice(allocator, "s: [*c]u8");
        try output.appendSlice(allocator, ") void {\n");
        for (prints) |statement| {
            try emit_statement(allocator, output, statement_source(tree, statement));
        }
        try output.appendSlice(allocator, "}\n");
        assert(prints.len <= statements_per_part);
    }
}

fn part_statements(statements: []const Node, spec: Spec, part: usize) []const Node {
    assert(part < part_count(spec));
    const first = spec.prefix_count + part * statements_per_part;
    const last = @min(first + statements_per_part, spec.prefix_count + spec.print_count);
    assert(first < last);
    return statements[first..last];
}

fn uses_s(tree: *const Ast, statements: []const Node) bool {
    assert(statements.len > 0);
    assert(statements.len <= statements_per_part);
    for (statements) |statement| {
        if (uses_identifier(tree, statement, "s")) return true;
    }
    return false;
}

fn uses_identifier(tree: *const Ast, statement: Node, name: []const u8) bool {
    assert(@backingInt(statement) < tree.nodes.len);
    assert(name.len > 0);
    for (tree.firstToken(statement)..tree.lastToken(statement) + 1) |token| {
        if (tree.tokens.items(.tag)[token] != .identifier) continue;
        if (std.mem.eql(u8, tree.tokenSlice(@intCast(token)), name)) return true;
    }
    return false;
}

fn statement_source(tree: *const Ast, statement: Node) []const u8 {
    assert(@backingInt(statement) < tree.nodes.len);
    const first = tree.firstToken(statement);
    var last = tree.lastToken(statement);
    if (tree.tokens.items(.tag)[last] != .semicolon and
        tree.tokens.items(.tag)[last + 1] == .semicolon) last += 1;
    const starts = tree.tokens.items(.start);
    return tree.source[starts[first] .. starts[last] + tree.tokenSlice(last).len];
}

fn emit_statement(
    allocator: std.mem.Allocator,
    output: *std.ArrayList(u8),
    statement: []const u8,
) !void {
    assert(statement.len > 0);
    try output.print(allocator, "    {s}\n", .{statement});
    assert(statement[statement.len - 1] == ';' or statement[statement.len - 1] == '}');
}

fn make_usage_fixture(allocator: std.mem.Allocator, count: usize) ![:0]const u8 {
    var source = std.ArrayList(u8).empty;
    defer source.deinit(allocator);
    try source.print(allocator, "{s}\n    var s = arg_s;\n    _ = &s;\n", .{usage_spec.signature});
    for (0..count) |line| {
        if (line == 0) {
            try source.appendSlice(allocator, "    _ = fprintf(stderr, \"line 0\", s);\n");
        } else {
            try source.print(allocator, "    _ = fprintf(stderr, \"line {d}\");\n", .{line});
        }
    }
    try source.appendSlice(allocator, "    return 1;\n}\n");
    return allocator.dupeSentinel(u8, source.items, 0);
}

fn make_help_fixture(allocator: std.mem.Allocator, count: usize) ![:0]const u8 {
    var source = std.ArrayList(u8).empty;
    defer source.deinit(allocator);
    try source.print(allocator, "{s}\n", .{help_spec.signature});
    try source.appendSlice(
        allocator,
        "    var s = arg_s;\n    _ = &s;\n" ++
            "    var unused = arg_unused;\n    _ = &unused;\n" ++
            "    var i: c_int = undefined;\n    _ = &i;\n" ++
            "    var j: c_int = 0;\n    _ = &j;\n" ++
            "    if (strcmp(s, \"ps\") == 0) { return; }\n" ++
            "    if (strcmp(s, \"dp\") == 0) { return; }\n" ++
            "    if (strcmp(s, \"pe\") == 0) { return; }\n",
    );
    for (0..4) |_| try source.appendSlice(allocator, "    _ = printf(\"header\");\n");
    try source.appendSlice(
        allocator,
        "    while (i < 0) : (i += 1) { j += 1; }\n" ++
            "    if (@as(c_int, s.*) != 0) { if (j != 0) { return; } }\n",
    );
    for (0..count) |line| {
        if (line == 0) {
            try source.appendSlice(allocator, "    _ = printf(@constCast(\"quit\"));\n");
        } else if (line + 1 == count) {
            try source.appendSlice(
                allocator,
                "    _ = printf(\"which can be useful with mark ir in scripts\");\n",
            );
        } else {
            try source.print(allocator, "    _ = printf(\"line {d}\");\n", .{line});
        }
    }
    try source.appendSlice(allocator, "}\n");
    return allocator.dupeSentinel(u8, source.items, 0);
}

fn expect_print_order(source: []const u8, prefix: []const u8, first: usize, count: usize) !void {
    var previous: usize = 0;
    for (first..first + count) |line| {
        var buffer: [64]u8 = undefined;
        const needle = try std.fmt.bufPrint(&buffer, "{s}{d}", .{ prefix, line });
        const found = std.mem.findPos(u8, source, previous, needle) orelse
            return error.MissingOrderedPrint;
        previous = found + needle.len;
    }
    try std.testing.expect(previous <= source.len);
}

test "usage split retains all output statements in order" {
    const allocator = std.testing.allocator;
    const fixture = try make_usage_fixture(allocator, usage_spec.print_count);
    defer allocator.free(fixture);
    const result = try split(allocator, fixture, usage_spec.path);
    defer allocator.free(result.output);
    try std.testing.expectEqual(@as(usize, 5), result.helpers);
    try std.testing.expectEqual(@as(usize, 77), std.mem.count(u8, result.output, "_ = fprintf("));
    try expect_print_order(result.output, "line ", 0, 77);
    try std.testing.expect(std.mem.find(u8, result.output, "usage_part_1(s);") != null);
    try std.testing.expect(std.mem.find(u8, result.output, "usage_part_2();") != null);
    try std.testing.expectEqual(
        @as(usize, 1),
        std.mem.count(u8, result.output, usage_spec.signature),
    );
}

test "help split retains filtering before ordered summary parts" {
    const allocator = std.testing.allocator;
    const fixture = try make_help_fixture(allocator, help_spec.print_count);
    defer allocator.free(fixture);
    const result = try split(allocator, fixture, help_spec.path);
    defer allocator.free(result.output);
    try std.testing.expectEqual(@as(usize, 8), result.helpers);
    try std.testing.expectEqual(@as(usize, 102), std.mem.count(u8, result.output, "_ = printf("));
    try expect_print_order(result.output, "line ", 1, 96);
    const filter = std.mem.find(u8, result.output, "strcmp(s, \"pe\")").?;
    const summary = std.mem.find(u8, result.output, "    help_summary();").?;
    try std.testing.expect(filter < summary);
}

test "split rejects changed counts and leaves other units identical" {
    const allocator = std.testing.allocator;
    const fixture = try make_usage_fixture(allocator, usage_spec.print_count - 1);
    defer allocator.free(fixture);
    try std.testing.expectError(error.UnexpectedStatementCount, split(
        allocator,
        fixture,
        usage_spec.path,
    ));
    const other = try split(allocator, fixture, "src/other.c");
    try std.testing.expectEqual(@as(usize, 0), other.helpers);
    try std.testing.expect(other.output.ptr == fixture.ptr);
}
