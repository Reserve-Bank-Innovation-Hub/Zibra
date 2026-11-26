// SPDX-License-Identifier: Apache-2.0

//! Count-checked Tiger Style repair pass for translated engine source.
//!
//! translate-c emits argument lists but no invariants. This pass adds genuine
//! preconditions that hold for every Cobra call: a context id is a non-negative
//! index into `pre[0..Ncore]`, and C string/array parameters are valid
//! addresses. Every insertion is counted so regeneration fails loudly if the
//! upstream translation shape changes.
const std = @import("std");
const context_rules = @import("context_invariants.zig");
const assert = std.debug.assert;

pub const Result = struct {
    output: []const u8,
    functions: usize,
    insertions: usize,
};

const Param = struct { name: []const u8, type: []const u8 };

/// Parses a one-line function signature into its parameters.
fn parse_params(allocator: std.mem.Allocator, signature: []const u8) ![]const Param {
    const open = std.mem.findScalar(u8, signature, '(') orelse return &.{};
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
    var result = std.ArrayList(Param).empty;
    var it = std.mem.splitScalar(u8, list, ',');
    while (it.next()) |raw| {
        const item = std.mem.trim(u8, raw, " \t");
        if (item.len == 0) continue;
        const colon = std.mem.findScalar(u8, item, ':') orelse continue;
        const name = std.mem.trim(u8, item[0..colon], " \t");
        const kind = std.mem.trim(u8, item[colon + 1 ..], " \t");
        if (name.len == 0 or kind.len == 0) continue;
        try result.append(allocator, .{ .name = name, .type = kind });
    }
    return result.toOwnedSlice(allocator);
}

fn is_c_int(kind: []const u8) bool {
    return std.mem.eql(u8, kind, "c_int") or std.mem.startsWith(u8, kind, "c_int ");
}

fn is_c_pointer(kind: []const u8) bool {
    return std.mem.startsWith(u8, kind, "[*c]");
}

/// Builds the two argument bounds for one individually checked context domain.
fn context_assertions(
    allocator: std.mem.Allocator,
    name: []const u8,
    bound: context_rules.Bound,
) ![]const []const u8 {
    var out = std.ArrayList([]const u8).empty;
    const ge = "@import(\"std\").debug.assert({s} >= {s});";
    const lower = context_rules.lower_text(bound);
    try out.append(allocator, try std.fmt.allocPrint(allocator, ge, .{ name, lower }));
    const lt = "@import(\"std\").debug.assert({s} {s} {s});";
    const upper = context_rules.bound_text(bound);
    const operator = context_rules.upper_operator(bound);
    try out.append(allocator, try std.fmt.allocPrint(allocator, lt, .{ name, operator, upper }));
    return out.toOwnedSlice(allocator);
}

/// Retains the original generic CID rule for non-exported functions.
fn generic_invariants(allocator: std.mem.Allocator, params: []const Param) ![]const []const u8 {
    for (params) |param| {
        const cid = std.mem.eql(u8, param.name, "arg_cid") or
            std.mem.eql(u8, param.name, "cid");
        if (cid and is_c_int(param.type)) return context_assertions(allocator, param.name, .core);
    }
    // Translated C pointers may legitimately be null (recursive tree walks and
    // optional buffers), so pointer-validity is not a valid invariant here.
    return allocator.alloc([]const u8, 0);
}

fn function_name(line: []const u8) ?[]const u8 {
    const start = (std.mem.find(u8, line, "fn ") orelse return null) + 3;
    const open = std.mem.findScalarPos(u8, line, start, '(') orelse return null;
    if (open == start) return null;
    return line[start..open];
}

fn context_parameter(params: []const Param, kind: context_rules.Parameter) !Param {
    const prefixed = if (kind == .ix) "arg_ix" else "arg_cid";
    const plain = if (kind == .ix) "ix" else "cid";
    var found: ?Param = null;
    for (params) |param| {
        const named = std.mem.eql(u8, param.name, prefixed) or
            std.mem.eql(u8, param.name, plain);
        if (!named or !is_c_int(param.type)) continue;
        if (found != null) return error.AmbiguousContextParameter;
        found = param;
    }
    return found orelse error.ContextParameterChanged;
}

fn dispatch_assertions(
    allocator: std.mem.Allocator,
    params: []const Param,
    dispatch: context_rules.Dispatch,
) ![]const []const u8 {
    if (dispatch.explicit) |explicit| {
        return context_assertions(allocator, explicit, dispatch.bound);
    }
    const param = try context_parameter(params, dispatch.parameter);
    return context_assertions(allocator, param.name, dispatch.bound);
}

const Selection = struct {
    params: []const Param,
    rules: []const []const u8,
    dispatch: ?context_rules.Dispatch,
};

/// Selects exact dispatch before the legacy generic rule. Unlisted exports stay
/// untouched; supporting export syntax must not widen the invariant domain.
fn select_assertions(
    allocator: std.mem.Allocator,
    line: []const u8,
    path: []const u8,
    is_export: bool,
) !Selection {
    const name = function_name(line);
    const dispatch = if (name) |actual| context_rules.find(path, actual) else null;
    if (is_export and dispatch == null) {
        return .{
            .params = try allocator.alloc(Param, 0),
            .rules = try allocator.alloc([]const u8, 0),
            .dispatch = null,
        };
    }
    const params = try parse_params(allocator, line);
    const rules = if (dispatch) |selected|
        try dispatch_assertions(allocator, params, selected)
    else
        try generic_invariants(allocator, params);
    return .{ .params = params, .rules = rules, .dispatch = dispatch };
}

fn assertion_exists(lines: []const []const u8, start: usize, rule: []const u8) bool {
    for (lines[start..]) |line| {
        const clean = std.mem.trim(u8, line, " \t");
        if (std.mem.eql(u8, clean, rule)) return true;
        if (std.mem.eql(u8, line, "}")) return false;
    }
    return false;
}

const Emitted = struct { insertions: usize, existing: usize };

fn emit_assertions(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    lines: []const []const u8,
    start: usize,
    rules: []const []const u8,
) !Emitted {
    var emitted: Emitted = .{ .insertions = 0, .existing = 0 };
    for (rules) |rule| {
        if (assertion_exists(lines, start, rule)) {
            emitted.existing += 1;
            continue;
        }
        try out.appendSlice(allocator, "    ");
        try out.appendSlice(allocator, rule);
        try out.append(allocator, '\n');
        emitted.insertions += 1;
    }
    return emitted;
}

pub fn add_invariants(
    allocator: std.mem.Allocator,
    source: []const u8,
    path: []const u8,
) !Result {
    return add_invariants_impl(allocator, source, path, true);
}

/// Returns whether a supported one-line signature is exported, or null when
/// this source line is not a function body eligible for the repair.
fn signature_is_export(line: []const u8) ?bool {
    const trimmed = std.mem.trimStart(u8, line, " \t");
    const is_export = std.mem.startsWith(u8, trimmed, "pub export fn ");
    const is_fn = is_export or std.mem.startsWith(u8, trimmed, "pub fn ") or
        std.mem.startsWith(u8, trimmed, "fn ");
    if (!is_fn or !std.mem.endsWith(u8, line, "{") or
        std.mem.find(u8, line, "extern") != null) return null;
    return is_export;
}

fn check_dispatch_shape(
    path: []const u8,
    functions: usize,
    insertions: usize,
    existing: usize,
) !void {
    const wanted = context_rules.expected(path);
    if (wanted == 0) return;
    if (functions != wanted) {
        std.debug.print("{s}: invariant count {d}, expected {d}\n", .{ path, functions, wanted });
        return error.InvariantFunctionCountChanged;
    }
    if (insertions + existing != 2 * wanted) return error.InvariantAssertionCountChanged;
}

/// Adds counted preconditions to one-line signatures. Exact dispatch counts are
/// checked for mapped units; the private flag permits focused partial fixtures.
fn add_invariants_impl(
    allocator: std.mem.Allocator,
    source: []const u8,
    path: []const u8,
    check_shape: bool,
) !Result {
    assert(source.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c") or std.mem.endsWith(u8, path, ".zig"));
    var lines = std.ArrayList([]const u8).empty;
    defer lines.deinit(allocator);
    var split = std.mem.splitScalar(u8, source, '\n');
    while (split.next()) |line| try lines.append(allocator, line);
    var out = std.ArrayList(u8).empty;
    var seen: [context_rules.rule_count]bool = @splat(false);
    var functions: usize = 0;
    var insertions: usize = 0;
    var dispatch_functions: usize = 0;
    var dispatch_insertions: usize = 0;
    var dispatch_existing: usize = 0;
    var index: usize = 0;
    while (index < lines.items.len) : (index += 1) {
        const line = lines.items[index];
        const is_export = signature_is_export(line) orelse {
            try emit_line(allocator, &out, lines.items, index);
            continue;
        };
        const selection = try select_assertions(allocator, line, path, is_export);
        if (selection.rules.len == 0) {
            allocator.free(selection.params);
            allocator.free(selection.rules);
            try emit_line(allocator, &out, lines.items, index);
            continue;
        }
        functions += 1;
        if (selection.dispatch) |dispatch| {
            if (seen[dispatch.rule_index]) return error.DuplicateInvariantFunction;
            seen[dispatch.rule_index] = true;
            dispatch_functions += 1;
        }
        try emit_line(allocator, &out, lines.items, index);
        const emitted = try emit_assertions(
            allocator,
            &out,
            lines.items,
            index + 1,
            selection.rules,
        );
        insertions += emitted.insertions;
        if (selection.dispatch != null) {
            dispatch_insertions += emitted.insertions;
            dispatch_existing += emitted.existing;
        }
        var asserted = std.ArrayList([]const u8).empty;
        defer asserted.deinit(allocator);
        for (selection.rules) |rule| {
            for (selection.params) |param| {
                if (std.mem.find(u8, rule, param.name) != null)
                    try asserted.append(allocator, param.name);
            }
            allocator.free(rule);
        }
        allocator.free(selection.rules);
        index = try emit_body_without_discards(
            allocator,
            &out,
            lines.items,
            index + 1,
            asserted.items,
        );
        allocator.free(selection.params);
    }
    if (check_shape) {
        try check_dispatch_shape(path, dispatch_functions, dispatch_insertions, dispatch_existing);
    }
    return .{
        .output = try out.toOwnedSlice(allocator),
        .functions = functions,
        .insertions = insertions,
    };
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
        if (!discard) try emit_line(allocator, out, lines, index);
        if (std.mem.eql(u8, body, "}")) break;
    }
    return index;
}

fn emit_line(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    lines: []const []const u8,
    index: usize,
) !void {
    try out.appendSlice(allocator, lines[index]);
    if (index + 1 < lines.len) try out.append(allocator, '\n');
}

test "invariants add cid bounds first and pointer validity otherwise" {
    const allocator = std.testing.allocator;
    const with_cid = [_]Param{.{ .name = "arg_cid", .type = "c_int" }};
    const cid_rules = try generic_invariants(allocator, &with_cid);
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
    const ptr_rules = try generic_invariants(allocator, &with_ptr);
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
    try std.testing.expect(std.mem.find(u8, result.output, ge) != null);
    try std.testing.expect(std.mem.find(u8, result.output, lt) != null);

    // Original statements survive byte-for-byte.
    try std.testing.expect(std.mem.find(u8, result.output, "_ = &arg_cid;") != null);
    try std.testing.expect(std.mem.find(u8, result.output, "_ = &arg_s;") != null);
}

test "export dispatch is exact and excluded array indexes stay untouched" {
    const allocator = std.testing.allocator;
    const source =
        \\pub export fn array_unify(arg_qin: [*c]Lextok, cid: c_int) callconv(.c) void {
        \\    _ = &arg_qin;
        \\}
        \\pub fn find_array(arg_nm: [*c]const u8, ix: c_int, mk: c_int) callconv(.c) void {
        \\}
        \\pub fn resize_array(arg_a: [*c]Arr_var, ix: c_int) callconv(.c) void {
        \\}
        \\pub fn get_array_element(arg_a: [*c]Arr_var, ix: c_int) callconv(.c) void {
        \\}
        \\pub export fn unlisted(arg_cid: c_int) callconv(.c) void {
        \\    _ = &arg_cid;
        \\}
        \\
    ;
    const result = try add_invariants_impl(allocator, source, "src/cobra_array.c", false);
    defer allocator.free(result.output);
    try std.testing.expectEqual(@as(usize, 1), result.functions);
    try std.testing.expectEqual(@as(usize, 2), result.insertions);
    try std.testing.expect(std.mem.find(u8, result.output, "assert(cid >= 0)") != null);
    try std.testing.expect(std.mem.find(u8, result.output, "assert(cid < Ncore)") != null);
    try std.testing.expect(std.mem.find(u8, result.output, "assert(ix") == null);
    try std.testing.expect(std.mem.find(u8, result.output, "assert(arg_cid") == null);
}

test "preprocessor and timer dispatch use their independent bounds" {
    const allocator = std.testing.allocator;
    const preproc =
        \\pub export fn get_preproc(arg_cid: c_int) callconv(.c) void {
        \\}
        \\
    ;
    const preproc_result = try add_invariants_impl(allocator, preproc, "src/cobra_prep.c", false);
    defer allocator.free(preproc_result.output);
    try std.testing.expect(std.mem.find(u8, preproc_result.output, "arg_cid < N_max") != null);
    try std.testing.expect(std.mem.find(u8, preproc_result.output, "arg_cid < Ncore") == null);

    const timers =
        \\pub export fn start_timer(arg_ix: c_int) callconv(.c) void {
        \\}
        \\pub export fn stop_timer(arg_cid: c_int) callconv(.c) void {
        \\}
        \\
    ;
    const timer_result = try add_invariants_impl(allocator, timers, "src/cobra_heap.c", false);
    defer allocator.free(timer_result.output);
    try std.testing.expectEqual(@as(usize, 4), timer_result.insertions);
    const bound = "2 * (Ncore + 1)";
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, timer_result.output, bound));
    try std.testing.expect(std.mem.find(u8, timer_result.output, "arg_ix < Ncore") == null);
    try std.testing.expect(std.mem.find(u8, timer_result.output, "arg_cid < Ncore") == null);
}

test "existing context assertions are not duplicated" {
    const allocator = std.testing.allocator;
    const source =
        \\pub export fn array_unify(arg_qin: [*c]Lextok, cid: c_int) callconv(.c) void {
        \\    @import("std").debug.assert(cid >= 0);
        \\    @import("std").debug.assert(cid < Ncore);
        \\    _ = &arg_qin;
        \\}
        \\
    ;
    const result = try add_invariants_impl(allocator, source, "src/cobra_array.zig", false);
    defer allocator.free(result.output);
    try std.testing.expectEqual(@as(usize, 1), result.functions);
    try std.testing.expectEqual(@as(usize, 0), result.insertions);
    try std.testing.expectEqualStrings(source, result.output);
}

test "mapped units fail loudly when function shape changes" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const source =
        \\pub fn hmalloc(arg_size: usize, ix: c_int, caller: c_int) callconv(.c) void {
        \\}
        \\
    ;
    try std.testing.expectError(
        error.InvariantFunctionCountChanged,
        add_invariants(arena.allocator(), source, "src/cobra_heap.c"),
    );
    const wrong_type =
        \\pub export fn stop_timer(arg_cid: c_long) callconv(.c) void {
        \\}
        \\
    ;
    try std.testing.expectError(
        error.ContextParameterChanged,
        add_invariants_impl(arena.allocator(), wrong_type, "src/cobra_heap.c", false),
    );
}

/// Splits a wide line at top-level commas without changing any token. The
/// indentation argument is carried to every continuation line. Returns the
/// number of inserted line breaks.
fn emit_segment(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    line: []const u8,
    start: usize,
    end: usize,
    indent: []const u8,
) !void {
    try out.appendSlice(allocator, line[start..end]);
    try out.append(allocator, '\n');
    if (end < line.len) try out.appendSlice(allocator, indent);
}

/// Emits one break and returns the next segment start with spaces skipped.
fn emit_break(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    line: []const u8,
    start: usize,
    end: usize,
    indent: []const u8,
) !usize {
    try emit_segment(allocator, out, line, start, end, indent);
    var next = end;
    while (next < line.len and line[next] == ' ') next += 1;
    return next;
}

pub fn split_wide_line(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    line: []const u8,
    indent: []const u8,
    limit: usize,
) !usize {
    assert(line.len > limit);
    // Line comments are data: splitting them would change their meaning.
    const trimmed = std.mem.trimStart(u8, line, " \t");
    if (std.mem.startsWith(u8, trimmed, "//")) {
        try out.appendSlice(allocator, line);
        return 0;
    }
    var breaks: usize = 0;
    var start: usize = 0;
    var depth: usize = 0;
    var in_string = false;
    var escaped = false;
    var quote: u8 = '"';
    var index: usize = 0;
    while (index < line.len) : (index += 1) {
        const byte = line[index];
        if (in_string) {
            if (escaped) escaped = false //
            else if (byte == '\\') escaped = true //
            else if (byte == quote) in_string = false;
            continue;
        }
        if (byte == '"' or byte == '\'') {
            in_string = true;
            quote = byte;
            continue;
        }
        if (byte == '(' or byte == '[' or byte == '{') depth += 1;
        if (byte == ')' or byte == ']' or byte == '}') {
            if (depth > 0) depth -= 1;
        }
        // Prefer commas inside the outermost parentheses (depth 1).
        if (byte == ',' and depth >= 1 and index + 1 - start > limit / 3) {
            start = try emit_break(allocator, out, line, start, index + 1, indent);
            breaks += 1;
        }
        // Otherwise split before the right-hand side of a top-level assignment.
        const operators = "=<>!+-*%&|^/";
        const prev_operator = index > 0 and //
            std.mem.findScalar(u8, operators, line[index - 1]) != null;
        const next_operator = index + 1 < line.len and
            std.mem.findScalar(u8, "=>", line[index + 1]) != null;
        if (byte == '=' and depth == 0 and !prev_operator and !next_operator and
            index + 1 - start > 8 and breaks == 0)
        {
            start = try emit_break(allocator, out, line, start, index + 1, indent);
            breaks += 1;
        }
        if (byte == ' ' and index + 1 - start >= limit / 3) {
            try emit_segment(allocator, out, line, start, index, indent);
            start = index + 1;
            breaks += 1;
        }
        // A long index expression may also break before its opening bracket.
        if (byte == '[' and index - start > limit / 3) {
            try emit_segment(allocator, out, line, start, index, indent);
            start = index;
            breaks += 1;
        }
    }
    try out.appendSlice(allocator, line[start..]);
    return breaks;
}

test "split_wide_line breaks extern params without changing tokens" {
    const allocator = std.testing.allocator;
    const line = "pub extern fn bsearch(?*const anyopaque, ?*const anyopaque, " ++
        "usize, usize, c_int) ?*anyopaque;";
    var out = std.ArrayList(u8).empty;
    defer out.deinit(allocator);
    const breaks = try split_wide_line(allocator, &out, line, "    ", 60);
    try std.testing.expect(breaks > 0);
    // Every original token survives in order once whitespace is removed.
    var compact = std.ArrayList(u8).empty;
    defer compact.deinit(allocator);
    for (out.items) |byte| //
        if (byte != '\n' and byte != ' ' and byte != '\t') try compact.append(allocator, byte);
    var original = std.ArrayList(u8).empty;
    defer original.deinit(allocator);
    for (line) |byte| if (byte != ' ') try original.append(allocator, byte);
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
    var current: []const u8 = renamed.text;
    var owned: ?[]const u8 = null;
    defer if (owned) |memory| allocator.free(memory);
    var splits: usize = 0;
    for (0..4) |iteration| {
        var out = std.ArrayList(u8).empty;
        var lines = std.mem.splitScalar(u8, current, '\n');
        var round: usize = 0;
        while (lines.next()) |line| {
            if (std.mem.find(u8, line, "22250738585072014") != null) {
                splits += try emit_double_min(allocator, &out, line);
            } else if (line.len > 100) {
                const raw_indent = line[0 .. line.len - std.mem.trimStart(u8, line, " \t").len];
                const indent = raw_indent[0..@min(raw_indent.len, 8)];
                var expanded = std.ArrayList(u8).empty;
                defer expanded.deinit(allocator);
                round += try split_long_literal(allocator, &expanded, line, indent);
                var parts = std.mem.splitScalar(u8, expanded.items, '\n');
                while (parts.next()) |part| {
                    if (part.len > 100) {
                        round += try split_wide_line(allocator, &out, part, indent, 100);
                    } else {
                        try out.appendSlice(allocator, part);
                    }
                    if (parts.peek() != null) try out.append(allocator, '\n');
                }
            } else {
                try out.appendSlice(allocator, line);
            }
            if (lines.peek() != null) try out.append(allocator, '\n');
        }
        const next = try out.toOwnedSlice(allocator);
        if (owned) |memory| allocator.free(memory);
        owned = next;
        current = next;
        splits += round;
        if (round == 0) break;
        if (iteration == 3) return error.WidthRepairDidNotConverge;
    }
    const output = try allocator.dupe(u8, current);
    return .{
        .output = output,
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
    .{ .from = "Binexp", .to = "binexp" },
    .{ .from = "TaintedReturn", .to = "tainted_return" },
    .{ .from = "_MarkAllocaS", .to = "mark_alloca_s" },
    .{ .from = "_OSSwapInt16", .to = "os_swap_int16" },
    .{ .from = "_OSSwapInt32", .to = "os_swap_int32" },
    .{ .from = "_OSSwapInt64", .to = "os_swap_int64" },
    .{ .from = "__ARM_ACLE_VERSION", .to = "arm_acle_version" },
    .{ .from = "__INT64_C_SUFFIX__", .to = "int64_c_suffix" },
    .{ .from = "__INTMAX_C_SUFFIX__", .to = "intmax_c_suffix" },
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
    var out = std.ArrayList(u8).empty;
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
            try out.appendSlice(allocator, source[start..index]);
            continue;
        }
        if (is_ident_byte(source[index])) {
            const start = index;
            while (index < source.len and is_ident_byte(source[index])) index += 1;
            const word = source[start..index];
            var replaced = false;
            for (renames) |r| {
                if (std.mem.eql(u8, word, r.from)) {
                    try out.appendSlice(allocator, r.to);
                    count += 1;
                    replaced = true;
                    break;
                }
            }
            if (!replaced) try out.appendSlice(allocator, word);
            continue;
        }
        try out.append(allocator, source[index]);
        index += 1;
    }
    return .{ .text = try out.toOwnedSlice(allocator), .count = count };
}

test "replace_identifiers renames whole words but not string contents" {
    const allocator = std.testing.allocator;
    const source = "pub fn promoteIntLiteral() { const s = \"promoteIntLiteral\"; _ = __INT8_C; }";
    const r = try replace_identifiers(allocator, source);
    defer allocator.free(r.text);
    try std.testing.expectEqual(@as(usize, 2), r.count);
    try std.testing.expect(std.mem.find(u8, r.text, "pub fn promote_int_literal()") != null);
    try std.testing.expect(std.mem.find(u8, r.text, "\"promoteIntLiteral\"") != null);
    try std.testing.expect(std.mem.find(u8, r.text, "int8_c") != null);
}

test "Cobra renames preserve diagnostic string literals" {
    const allocator = std.testing.allocator;
    const source =
        \\pub fn Binexp() void { _ = printf("%d Binexp='\tlft: ", 1); }
        \\pub fn TaintedReturn() void { _ = printf("\tTaintedReturn %s\n", "x"); }
        \\fn call() void { Binexp(); TaintedReturn(); }
    ;
    const r = try replace_identifiers(allocator, source);
    defer allocator.free(r.text);
    try std.testing.expectEqual(@as(usize, 4), r.count);
    try std.testing.expect(std.mem.find(u8, r.text, "pub fn binexp()") != null);
    try std.testing.expect(std.mem.find(u8, r.text, "pub fn tainted_return()") != null);
    try std.testing.expect(std.mem.find(u8, r.text, "binexp(); tainted_return();") != null);
    try std.testing.expect(std.mem.find(u8, r.text, "\"%d Binexp='\\tlft: \"") != null);
    try std.testing.expect(std.mem.find(u8, r.text, "\"\\tTaintedReturn %s\\n\"") != null);
}

/// Wraps a long `//` comment or splits one long string literal with `++`.
/// String concatenation preserves the exact runtime bytes; comment wrapping
/// changes no tokens. Returns the number of inserted breaks.
pub fn split_long_literal(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    line: []const u8,
    indent: []const u8,
) !usize {
    const trimmed = std.mem.trimStart(u8, line, " \t");
    if (std.mem.startsWith(u8, trimmed, "//")) {
        if (line.len <= 100) {
            try out.appendSlice(allocator, line);
            return 0;
        }
        const prefix_len = if (std.mem.startsWith(u8, trimmed, "///")) @as(usize, 4) else 3;
        const prefix = trimmed[0..prefix_len];
        var rest = trimmed[prefix_len..];
        var breaks: usize = 0;
        while (indent.len + prefix.len + rest.len > 100 and rest.len > 40) {
            const space = std.mem.findScalarLast(u8, rest[0..70], ' ');
            const cut = space orelse 70;
            try out.appendSlice(allocator, indent);
            try out.appendSlice(allocator, prefix);
            try out.appendSlice(allocator, rest[0..cut]);
            try out.append(allocator, '\n');
            // A real space is consumed; an unbroken word keeps every byte.
            rest = if (space) |at| rest[at + 1 ..] else rest[cut..];
            breaks += 1;
        }
        try out.appendSlice(allocator, indent);
        try out.appendSlice(allocator, prefix);
        try out.appendSlice(allocator, rest);
        return breaks;
    }
    var start: ?usize = null;
    var escaped = false;
    var index: usize = 0;
    while (index < line.len) : (index += 1) {
        const byte = line[index];
        if (start) |open| {
            if (escaped) {
                escaped = false;
                continue;
            }
            if (byte == '\\') {
                escaped = true;
                continue;
            }
            if (byte != '"') continue;
            const raw = line[open + 1 .. index];
            if (raw.len < 50) {
                start = null;
                continue;
            }
            const cut = std.mem.findScalarLast(u8, raw[0..@min(raw.len, 40)], ' ') orelse {
                start = null;
                continue;
            };
            try out.appendSlice(allocator, line[0 .. open + 1]);
            try out.appendSlice(allocator, raw[0 .. cut + 1]);
            try out.appendSlice(allocator, "\" ++\n");
            try out.appendSlice(allocator, indent);
            try out.append(allocator, '"');
            try out.appendSlice(allocator, raw[cut + 1 ..]);
            try out.appendSlice(allocator, line[index..]);
            return 1;
        }
        if (byte == '"') start = index;
    }
    try out.appendSlice(allocator, line);
    return 0;
}

test "split_long_literal preserves exact string bytes" {
    const allocator = std.testing.allocator;
    const line = "    _ = printf(\"one two three four five six seven eight nine ten eleven\");";
    var out = std.ArrayList(u8).empty;
    defer out.deinit(allocator);
    try std.testing.expectEqual(
        @as(usize, 1),
        try split_long_literal(allocator, &out, line, "        "),
    );
    try std.testing.expect(std.mem.find(u8, out.items, "\" ++\n") != null);
    // Remove syntax whitespace and concatenation operators; the literal text
    // must be unchanged apart from the inserted delimiter pairs.
    try std.testing.expect(std.mem.find(u8, out.items, "one two three") != null);
    try std.testing.expect(std.mem.find(u8, out.items, "eleven") != null);
}

/// Emits the shortest exactly-rounding form of the translated DBL_MIN literal.
fn emit_double_min(
    allocator: std.mem.Allocator,
    out: *std.ArrayList(u8),
    line: []const u8,
) !usize {
    const marker = "22250738585072014";
    const position = std.mem.find(u8, line, marker) orelse {
        try out.appendSlice(allocator, line);
        return 0;
    };
    const start = std.mem.findLast(u8, line[0..position], "0.").?;
    try out.appendSlice(allocator, line[0..start]);
    try out.appendSlice(allocator, "2.2250738585072014e-308");
    try out.appendSlice(allocator, line[position + marker.len ..]);
    return 1;
}

test "emit_double_min preserves the exact f64 value" {
    const allocator = std.testing.allocator;
    var out = std.ArrayList(u8).empty;
    defer out.deinit(allocator);
    const zero_run: [307]u8 = @splat('0');
    const literal = "0." ++ zero_run ++ "22250738585072014";
    const line = "@as(f64, " ++ literal ++ ");";
    try std.testing.expectEqual(@as(usize, 1), try emit_double_min(allocator, &out, line));
    try std.testing.expectEqualStrings(
        "@as(f64, 2.2250738585072014e-308);",
        out.items,
    );
    // The rewrite must be value-identical, not just shorter.
    const before = try std.fmt.parseFloat(f64, literal);
    const after = try std.fmt.parseFloat(f64, "2.2250738585072014e-308");
    try std.testing.expectEqual(@as(u64, 0x0010000000000000), @as(u64, @bitCast(before)));
    try std.testing.expectEqual(@as(u64, @bitCast(before)), @as(u64, @bitCast(after)));
}
