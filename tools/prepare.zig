// SPDX-License-Identifier: Apache-2.0

//! Preserve C source tokens while replacing goto edges with translation markers.
//! Marker calls are removed by lower.zig; they must never reach a linked artifact.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
pub const Token = struct { start: usize, end: usize };

/// Upper bound for files read by the command-line entry point.
const input_size_max = 32 * 1024 * 1024;

const marker_declarations = "extern void __zibra_goto(const char *);\n" ++
    "extern void __zibra_label(const char *);\n";

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 3) return error.UsagePrepareInputOutput;
    const cwd = std.Io.Dir.cwd();
    const input = try cwd.readFileAlloc(init.io, args[1], allocator, .limited(input_size_max));
    const result = try prepare(allocator, input);
    try cwd.writeFile(init.io, .{ .sub_path = args[2], .data = result });
}

pub fn prepare(allocator: Allocator, input: []const u8) ![]const u8 {
    const tokens = try tokenize(allocator, input);
    const labels = try goto_labels(allocator, input, tokens);
    var out: std.ArrayList(u8) = .empty;
    try out.appendSlice(allocator, marker_declarations);
    var pos: usize = 0;
    var index: usize = 0;
    var depth: usize = 0;
    // The delimiter depth of each `?` whose `:` has not been seen yet.
    var questions: std.ArrayList(usize) = .empty;
    while (index < tokens.len) : (index += 1) {
        const token = tokens[index];
        assert(pos <= token.start);
        const word = input[token.start..token.end];
        if (word.len == 1) try track_delimiter(allocator, word[0], &depth, &questions);
        if (std.mem.eql(u8, word, "goto")) {
            // `goto_labels` checked that a label and `;` follow every goto.
            assert(index + 2 < tokens.len);
            const label = tokens[index + 1];
            try out.appendSlice(allocator, input[pos..token.start]);
            const target = input[label.start..label.end];
            try out.print(allocator, "__zibra_goto(\"{s}\")", .{target});
            pos = label.end;
            index += 1;
        } else if (labels.contains(word) and index + 1 < tokens.len and
            !in_conditional(questions.items, depth) and
            std.mem.eql(u8, token_text(input, tokens[index + 1]), ":"))
        {
            try out.appendSlice(allocator, input[pos..token.start]);
            try out.print(allocator, "__zibra_label(\"{s}\");", .{word});
            pos = tokens[index + 1].end;
            index += 1;
        }
    }
    assert(pos <= input.len);
    try out.appendSlice(allocator, input[pos..]);
    return out.toOwnedSlice(allocator);
}

/// Names used as `goto` targets; rejects computed and truncated gotos.
fn goto_labels(
    allocator: Allocator,
    input: []const u8,
    tokens: []const Token,
) !std.StringHashMap(void) {
    assert(input.len <= 64 * 1024 * 1024);
    var names = std.StringHashMap(void).init(allocator);
    for (tokens, 0..) |token, index| {
        if (!std.mem.eql(u8, token_text(input, token), "goto")) continue;
        if (index + 2 >= tokens.len) return error.MalformedGoto;
        const label = tokens[index + 1];
        const semicolon = tokens[index + 2];
        if (!std.mem.eql(u8, token_text(input, semicolon), ";")) {
            return error.ComputedGotoUnsupported;
        }
        try names.put(token_text(input, label), {});
    }
    return names;
}

/// Tracks delimiter depth and the `?` of each conditional awaiting its `:`.
fn track_delimiter(
    allocator: Allocator,
    char: u8,
    depth: *usize,
    questions: *std.ArrayList(usize),
) !void {
    const questions_len = questions.items.len;
    switch (char) {
        '(', '[', '{' => depth.* += 1,
        ')', ']', '}' => {
            if (depth.* == 0) return error.UnbalancedDelimiter;
            depth.* -= 1;
        },
        '?' => try questions.append(allocator, depth.*),
        ':' => if (in_conditional(questions.items, depth.*)) {
            _ = questions.pop();
        },
        else => {},
    }
    // One token opens or closes at most one pending conditional.
    assert(questions.items.len + 1 >= questions_len);
    assert(questions.items.len <= questions_len + 1);
}

/// True when a `:` at `depth` would close the innermost pending conditional.
fn in_conditional(questions: []const usize, depth: usize) bool {
    assert(questions.len <= 64 * 1024 * 1024);
    return questions.len > 0 and questions[questions.len - 1] == depth;
}

fn token_text(input: []const u8, token: Token) []const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(token.start < token.end);
    return input[token.start..token.end];
}

pub fn tokenize(allocator: Allocator, input: []const u8) ![]Token {
    assert(input.len <= 64 * 1024 * 1024);
    var result: std.ArrayList(Token) = .empty;
    var index: usize = 0;
    // Every iteration consumes at least one byte, so the loop runs at most
    // `input.len` times.
    while (index < input.len) {
        if (std.ascii.isWhitespace(input[index])) {
            index += 1;
            continue;
        }
        const start = index;
        if (index + 1 < input.len and input[index] == '/' and input[index + 1] == '/') {
            while (index < input.len and input[index] != '\n') : (index += 1) {}
            continue;
        }
        if (index + 1 < input.len and input[index] == '/' and input[index + 1] == '*') {
            index = try block_comment_end(input, index);
            continue;
        }
        if (input[index] == '"' or input[index] == '\'') {
            index = try quoted_end(input, index);
        } else if (is_identifier_byte(input[index])) {
            while (index < input.len and is_identifier_byte(input[index])) : (index += 1) {}
        } else index += 1;
        assert(start < index and index <= input.len);
        try result.append(allocator, .{ .start = start, .end = index });
    }
    return result.toOwnedSlice(allocator);
}

/// Returns the index after the `*/` closing the comment opened at `start`.
/// An opener that ends the input is accepted without a closer, matching the
/// historical scanner.
fn block_comment_end(input: []const u8, start: usize) !usize {
    assert(input.len <= 64 * 1024 * 1024);
    assert(input[start] == '/' and input[start + 1] == '*');
    var index = start + 2;
    while (index + 1 < input.len and !(input[index] == '*' and input[index + 1] == '/')) {
        index += 1;
    }
    if (index + 1 == input.len) return error.UnclosedComment;
    return index + 2;
}

/// Returns the index after the quote closing the literal opened at `start`.
fn quoted_end(input: []const u8, start: usize) !usize {
    assert(input.len <= 64 * 1024 * 1024);
    const quote = input[start];
    assert(quote == '"' or quote == '\'');
    var index = start + 1;
    while (index < input.len and input[index] != quote) {
        if (input[index] == '\\') index += 1;
        index += 1;
    }
    if (index >= input.len) return error.UnclosedString;
    return index + 1;
}

fn is_identifier_byte(byte: u8) bool {
    return std.ascii.isAlphanumeric(byte) or byte == '_';
}

test "markers preserve comments strings and forward or backward edges" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const out = try prepare(
        arena.allocator(),
        "void f(void) { /* goto bad; */ const char *x=\"goto bad;\"; " ++
            "goto done; done: goto done; }",
    );
    try std.testing.expect(std.mem.find(u8, out, "/* goto bad; */") != null);
    try std.testing.expect(std.mem.find(u8, out, "\"goto bad;\"") != null);
    const edges = "__zibra_goto(\"done\"); __zibra_label(\"done\");";
    try std.testing.expect(std.mem.find(u8, out, edges) != null);
}

test "computed goto fails explicitly" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    try std.testing.expectError(
        error.ComputedGotoUnsupported,
        prepare(arena.allocator(), "void f(void) { goto *p; }"),
    );
}

test "ternary value sharing a goto label is not rewritten as a label" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const output = try prepare(
        arena.allocator(),
        "void f(void) { p = p ? p->nxt : 0; goto nxt; nxt: return; }",
    );
    try std.testing.expect(std.mem.find(u8, output, "p ? p->nxt : 0") != null);
}
