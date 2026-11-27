// SPDX-License-Identifier: Apache-2.0

//! Inventory floating-to-integer conversions in the pinned preprocessed C units.
//! Run with Zig 0.17.1; clang is used only to inspect the original C AST.
const std = @import("std");
const assert = std.debug.assert;

const report_header = "unit\tfunction\tcast\tdestination\tsource-expression\tparent-expression\n";
const report_path = "docs/evidence/numeric-conversions.tsv";
/// Largest preprocessed C unit read from intermediate/.
const source_bytes_max = 16 * 1024 * 1024;
/// Largest clang JSON AST dump accepted for one unit.
const ast_bytes_max = 128 * 1024 * 1024;
/// AST node kinds that convert their single operand.
const cast_expression_kinds = [_][]const u8{ "ImplicitCastExpr", "CStyleCastExpr" };
/// Clang cast kinds that convert a floating operand to an integer.
const cast_kinds = [_][]const u8{"FloatingToIntegral"};
/// Operand types (desugared when clang provides it) that are reported.
const operand_types = [_][]const u8{ "float", "double", "long double" };
/// A parent expression longer than this is reported by its AST kind instead.
const parent_bytes_max = 256;

/// The report being built and the allocator that owns its storage.
const Sink = struct {
    allocator: std.mem.Allocator,
    report: *std.ArrayList(u8),
};

/// One pending AST node of the explicit depth-first traversal.
const Frame = struct {
    node: std.json.Value,
    /// Name of the enclosing function definition, or "" outside functions.
    owner: []const u8,
    /// Source text (or AST kind) of the parent node.
    parent: []const u8,
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 2) return error.UsageNumericAuditClang;
    const clang = args[1];
    var report: std.ArrayList(u8) = .empty;
    try report.appendSlice(allocator, report_header);
    const sink = Sink{ .allocator = allocator, .report = &report };
    const paths = try collect_sources(io, allocator);
    for (paths) |path| try audit_unit(io, clang, path, sink);
    assert(std.mem.startsWith(u8, report.items, report_header));
    assert(report.items[report.items.len - 1] == '\n');
    const cwd = std.Io.Dir.cwd();
    try cwd.writeFile(io, .{ .sub_path = report_path, .data = report.items });
    const rows = std.mem.count(u8, report.items, "\n") - 1;
    std.debug.print("{d} units, {d} floating-to-integer conversions\n", .{ paths.len, rows });
}

/// Returns the sorted paths of every C file below reference/upstream/, relative to it.
fn collect_sources(io: std.Io, allocator: std.mem.Allocator) ![]const []const u8 {
    var dir = try std.Io.Dir.cwd().openDir(io, "reference/upstream", .{ .iterate = true });
    defer dir.close(io);
    var paths: std.ArrayList([]const u8) = .empty;
    var walk = try dir.walk(allocator);
    defer walk.deinit();
    while (try walk.next(io)) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.path, ".c")) {
            try paths.append(allocator, try allocator.dupe(u8, entry.path));
        }
    }
    std.mem.sort([]const u8, paths.items, {}, less);
    for (paths.items, 0..) |path, index| {
        assert(std.mem.endsWith(u8, path, ".c"));
        if (index > 0) assert(less({}, paths.items[index - 1], path));
    }
    return paths.items;
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}

/// Parses one preprocessed unit with clang and appends its matching casts.
/// The parsed JSON is unit scratch memory, released before the next unit.
fn audit_unit(
    io: std.Io,
    clang: []const u8,
    path: []const u8,
    sink: Sink,
) !void {
    assert(std.mem.endsWith(u8, path, ".c"));
    const report_len_before = sink.report.items.len;
    var unit = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer unit.deinit();
    const scratch = unit.allocator();
    const prepared = try std.fmt.allocPrint(scratch, "intermediate/{s}", .{path});
    const source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        prepared,
        scratch,
        .limited(source_bytes_max),
    );
    const command = try std.process.run(scratch, io, .{
        .argv = &.{
            clang,            "-target",         "x86_64-linux-musl", "-std=c99",
            "-ffreestanding", "-Wno-everything", "-fsyntax-only",     "-Xclang",
            "-ast-dump=json", prepared,
        },
        .stdout_limit = .limited(ast_bytes_max),
        .stderr_limit = .limited(ast_bytes_max),
    });
    if (!command.term.success()) return error.CParseFailed;
    const parsed = try std.json.parseFromSlice(std.json.Value, scratch, command.stdout, .{});
    try inspect(sink, scratch, parsed.value, source, path);
    assert(sink.report.items.len >= report_len_before);
}

/// Visits the AST in the same pre-order as a recursive walk, using an explicit
/// stack. The AST is a tree, so each JSON value is pushed at most once and the
/// loop runs at most once per value of the parsed document.
fn inspect(
    sink: Sink,
    allocator: std.mem.Allocator,
    root: std.json.Value,
    source: []const u8,
    path: []const u8,
) !void {
    var stack: std.ArrayList(Frame) = .empty;
    defer stack.deinit(allocator);
    try stack.append(allocator, .{ .node = root, .owner = "", .parent = "" });
    var pushed: usize = 1;
    var visited: usize = 0;
    while (stack.pop()) |frame| {
        visited += 1;
        assert(visited <= pushed);
        pushed += try visit(frame, sink, allocator, source, path, &stack);
    }
    assert(visited == pushed);
    assert(stack.items.len == 0);
}

/// Reports a matching cast at this node and queues its children. Returns the
/// number of children queued.
fn visit(
    frame: Frame,
    sink: Sink,
    allocator: std.mem.Allocator,
    source: []const u8,
    path: []const u8,
    stack: *std.ArrayList(Frame),
) !usize {
    assert(source.len <= 64 * 1024 * 1024);
    const node = frame.node;
    if (node != .object) return 0;
    const kind = node.object.get("kind") orelse return 0;
    const function = if (std.mem.eql(u8, kind.string, "FunctionDecl"))
        (node.object.get("name") orelse return 0).string
    else
        frame.owner;
    const children = node.object.get("inner") orelse return 0;
    const in_function_with_one_child = function.len > 0 and children.array.items.len == 1;
    if (in_function_with_one_child and contains(&cast_expression_kinds, kind.string)) {
        const row = Row{ .path = path, .function = function, .parent = frame.parent };
        try report_cast(sink, node, children.array.items[0], source, row);
    }
    const context = parent_context(node, kind.string, source);
    const stack_len_before = stack.items.len;
    // Push in reverse so that children are visited in their original order.
    var index = children.array.items.len;
    while (index > 0) {
        index -= 1;
        const child = children.array.items[index];
        try stack.append(allocator, .{ .node = child, .owner = function, .parent = context });
    }
    assert(stack.items.len == stack_len_before + children.array.items.len);
    return children.array.items.len;
}

/// Returns whether `value` is one of `list`.
fn contains(list: []const []const u8, value: []const u8) bool {
    assert(value.len <= 64 * 1024 * 1024);
    assert(list.len > 0);
    for (list) |item| {
        if (std.mem.eql(u8, item, value)) return true;
    }
    return false;
}

/// Report columns that come from the traversal rather than the cast node.
const Row = struct { path: []const u8, function: []const u8, parent: []const u8 };

/// Appends one report row when `node` converts a floating operand `child`.
fn report_cast(
    sink: Sink,
    node: std.json.Value,
    child: std.json.Value,
    source: []const u8,
    row: Row,
) !void {
    assert(node == .object);
    assert(row.function.len > 0);
    const cast = node.object.get("castKind") orelse return;
    if (!contains(&cast_kinds, cast.string)) return;
    const operand_type = child.object.get("type") orelse return;
    const qual_type = operand_type.object.get("desugaredQualType") orelse
        operand_type.object.get("qualType").?;
    if (!contains(&operand_types, qual_type.string)) return;
    const range = child.object.get("range").?.object;
    const begin = range.get("begin").?.object;
    const end = range.get("end").?.object;
    const first: usize = @intCast(begin.get("offset").?.integer);
    const last: usize = @intCast(end.get("offset").?.integer + end.get("tokLen").?.integer);
    const destination = node.object.get("type").?.object.get("qualType").?.string;
    const report = sink.report;
    const report_len_before = report.items.len;
    try report.print(
        sink.allocator,
        "{s}\t{s}\t{s}\t{s}\t",
        .{ row.path, row.function, cast.string, destination },
    );
    try append_flattened(sink, source[first..last]);
    try report.append(sink.allocator, '\t');
    try append_flattened(sink, row.parent);
    try report.append(sink.allocator, '\n');
    assert(report.items.len > report_len_before);
    assert(report.items[report.items.len - 1] == '\n');
}

/// Appends `bytes` with each whitespace byte replaced by a space, keeping the
/// row on one TSV line.
fn append_flattened(sink: Sink, bytes: []const u8) !void {
    const report = sink.report;
    const report_len_before = report.items.len;
    for (bytes) |byte| {
        try report.append(sink.allocator, if (std.ascii.isWhitespace(byte)) ' ' else byte);
    }
    assert(report.items.len == report_len_before + bytes.len);
    for (report.items[report_len_before..]) |byte| {
        assert(byte == ' ' or !std.ascii.isWhitespace(byte));
    }
}

/// Returns the node's source text when it is short, otherwise its AST kind.
fn parent_context(node: std.json.Value, kind: []const u8, source: []const u8) []const u8 {
    assert(node == .object);
    const range = node.object.get("range") orelse return kind;
    const begin = range.object.get("begin").?.object;
    const end = range.object.get("end").?.object;
    const first = begin.get("offset") orelse return kind;
    const last = end.get("offset") orelse return kind;
    const start: usize = @intCast(first.integer);
    const finish: usize = @intCast(last.integer + end.get("tokLen").?.integer);
    if (finish >= start and finish - start <= parent_bytes_max) {
        const context = source[start..finish];
        assert(context.len <= parent_bytes_max);
        return context;
    }
    return kind;
}
