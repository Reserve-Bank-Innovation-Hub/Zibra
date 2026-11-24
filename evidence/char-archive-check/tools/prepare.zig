//! Preserve C source tokens while replacing goto edges with translation markers.
//! Marker calls are removed by lower.zig; they must never reach a linked artifact.
const std = @import("std");
const Allocator = std.mem.Allocator;
pub const Token = struct { start: usize, end: usize };

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 3) return error.UsagePrepareInputOutput;
    const input = try std.fs.cwd().readFileAlloc(a, args[1], 32 * 1024 * 1024);
    const result = try prepare(a, input);
    try std.fs.cwd().writeFile(.{ .sub_path = args[2], .data = result });
}

pub fn prepare(a: Allocator, input: []const u8) ![]const u8 {
    const tokens = try tokenize(a, input);
    var names = std.StringHashMap(void).init(a);
    for (tokens, 0..) |t, i| {
        if (std.mem.eql(u8, input[t.start..t.end], "goto")) {
            if (i + 2 >= tokens.len) return error.MalformedGoto;
            const n = tokens[i + 1];
            const semi = tokens[i + 2];
            if (!std.mem.eql(u8, input[semi.start..semi.end], ";"))
                return error.ComputedGotoUnsupported;
            try names.put(input[n.start..n.end], {});
        }
    }
    var out = std.ArrayList(u8).init(a);
    try out.appendSlice("extern void __zibra_goto(const char *);\nextern void __zibra_label(const char *);\n");
    var pos: usize = 0;
    var i: usize = 0;
    var depth: usize = 0;
    var questions = std.ArrayList(usize).init(a);
    while (i < tokens.len) : (i += 1) {
        const t = tokens[i];
        const word = input[t.start..t.end];
        if (word.len == 1) switch (word[0]) {
            '(', '[', '{' => depth += 1,
            ')', ']', '}' => {
                if (depth == 0) return error.UnbalancedDelimiter;
                depth -= 1;
            },
            '?' => try questions.append(depth),
            ':' => {
                if (questions.items.len > 0 and questions.items[questions.items.len - 1] == depth)
                    _ = questions.pop();
            },
            else => {},
        };
        if (std.mem.eql(u8, word, "goto")) {
            const n = tokens[i + 1];
            try out.appendSlice(input[pos..t.start]);
            try out.writer().print("__zibra_goto(\"{s}\")", .{input[n.start..n.end]});
            pos = n.end;
            i += 1;
        } else if (names.contains(word) and i + 1 < tokens.len and
            !(questions.items.len > 0 and questions.items[questions.items.len - 1] == depth) and
            std.mem.eql(u8, input[tokens[i + 1].start..tokens[i + 1].end], ":"))
        {
            try out.appendSlice(input[pos..t.start]);
            try out.writer().print("__zibra_label(\"{s}\");", .{word});
            pos = tokens[i + 1].end;
            i += 1;
        }
    }
    try out.appendSlice(input[pos..]);
    return out.toOwnedSlice();
}

pub fn tokenize(a: Allocator, input: []const u8) ![]Token {
    var result = std.ArrayList(Token).init(a);
    var i: usize = 0;
    while (i < input.len) {
        if (std.ascii.isWhitespace(input[i])) {
            i += 1;
            continue;
        }
        const start = i;
        if (i + 1 < input.len and input[i] == '/' and input[i + 1] == '/') {
            while (i < input.len and input[i] != '\n') : (i += 1) {}
            continue;
        }
        if (i + 1 < input.len and input[i] == '/' and input[i + 1] == '*') {
            i += 2;
            while (i + 1 < input.len and !(input[i] == '*' and input[i + 1] == '/')) : (i += 1) {}
            if (i + 1 == input.len) return error.UnclosedComment;
            i += 2;
            continue;
        }
        if (input[i] == '"' or input[i] == '\'') {
            const quote = input[i];
            i += 1;
            while (i < input.len and input[i] != quote) {
                if (input[i] == '\\') i += 1;
                i += 1;
            }
            if (i >= input.len) return error.UnclosedString;
            i += 1;
        } else if (std.ascii.isAlphanumeric(input[i]) or input[i] == '_') {
            while (i < input.len and (std.ascii.isAlphanumeric(input[i]) or input[i] == '_')) : (i += 1) {}
        } else i += 1;
        try result.append(.{ .start = start, .end = i });
    }
    return result.toOwnedSlice();
}

test "markers preserve comments strings and forward or backward edges" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const out = try prepare(arena.allocator(), "void f(void) { /* goto bad; */ const char *x=\"goto bad;\"; goto done; done: goto done; }");
    try std.testing.expect(std.mem.indexOf(u8, out, "/* goto bad; */") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "\"goto bad;\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, out, "__zibra_goto(\"done\"); __zibra_label(\"done\");") != null);
}

test "computed goto fails explicitly" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    try std.testing.expectError(error.ComputedGotoUnsupported, prepare(arena.allocator(), "void f(void) { goto *p; }"));
}

test "ternary value sharing a goto label is not rewritten as a label" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const output = try prepare(arena.allocator(), "void f(void) { p = p ? p->nxt : 0; goto nxt; nxt: return; }");
    try std.testing.expect(std.mem.indexOf(u8, output, "p ? p->nxt : 0") != null);
}
