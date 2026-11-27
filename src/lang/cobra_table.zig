// SPDX-License-Identifier: Apache-2.0

//! Test-only harness: reads the pinned Cobra C sources and extracts the tables
//! the language layer must agree with.
//!
//! Nothing here is compiled into a front end. It exists so `registry.zig` can
//! *prove* parity instead of asserting it: `c_name[]` keywords, `directive[]`
//! order, and every class string the lexer and preprocessor store in a token's
//! type column are parsed from `reference/upstream/src/*.c` with plain text scanning.
//!
//! The parsers are deliberately dumb: a table row is a line starting with `{`,
//! a class is a double-quoted literal, and `//` lines are skipped. That is
//! enough for the pinned sources and keeps the harness readable, while any
//! layout change in the C file fails loudly (missing marker, too many rows,
//! unmodelled class) rather than silently comparing fewer rows.
//!
//! Kept out of `registry.zig` so the registry stays a pure lookup module under
//! the repository's module-size guidance.

const std = @import("std");
const assert = std.debug.assert;
const lang = @import("language.zig");
const token_class = @import("zibra_token_class");

pub const Language = lang.Language;
pub const TokenClass = token_class.TokenClass;
pub const classFromText = token_class.fromText;

// --- parity harness -------------------------------------------------------

/// Reads a pinned C source. The first candidate is derived from this file's
/// module path (`src/lang/../../reference/upstream/src/<name>`), which is what
/// `zig build` and the gate (`cd <repo> && zig test src/lang/registry.zig`)
/// provide; the second is the path from the repository root. Neither exists
/// when the test is started from an unrelated directory, so that case fails
/// loudly with `error.UpstreamSourceNotFound` instead of silently skipping
/// parity.
pub fn readUpstreamSource(allocator: std.mem.Allocator, name: []const u8) ![]u8 {
    const here = std.fs.path.dirname(@src().file) orelse ".";
    var path_buffer: [std.fs.max_path_bytes]u8 = undefined;
    var relative_buffer: [128]u8 = undefined;
    const derived = try std.fmt.bufPrint(
        &path_buffer,
        "{s}/../../reference/upstream/src/{s}",
        .{ here, name },
    );
    const relative = try std.fmt.bufPrint(&relative_buffer, "reference/upstream/src/{s}", .{name});
    assert(derived.len < path_buffer.len and relative.len < relative_buffer.len);
    const candidates = [_][]const u8{ derived, relative };
    for (candidates) |path| {
        const file = std.Io.Dir.cwd().openFile(std.testing.io, path, .{}) catch |err| switch (err) {
            error.FileNotFound => continue,
            else => return err,
        };
        defer file.close(std.testing.io);
        return readWhole(allocator, file);
    }
    return error.UpstreamSourceNotFound;
}

fn readWhole(allocator: std.mem.Allocator, file: std.Io.File) ![]u8 {
    var contents: std.ArrayList(u8) = .empty;
    errdefer contents.deinit(allocator);
    var chunk: [16 * 1024]u8 = undefined;
    var reader = file.reader(std.testing.io, &.{});
    while (true) {
        const length = try reader.interface.readSliceShort(&chunk);
        assert(length <= chunk.len);
        if (length == 0) break;
        try contents.appendSlice(allocator, chunk[0..length]);
    }
    return contents.toOwnedSlice(allocator);
}

/// Which Cobra language tags a `c_name[]` row carried.
pub const Tags = packed struct {
    c: bool = false,
    cpp: bool = false,
    ada: bool = false,
    java: bool = false,
    python: bool = false,

    fn any(self: Tags, other: Tags) bool {
        const bits: u5 = @bitCast(self);
        const mask: u5 = @bitCast(other);
        return bits & mask != 0;
    }
};

pub const Row = struct {
    text: []const u8,
    class: []const u8,
    tags: Tags,
};

pub const max_rows = 256;

pub fn parseKeywordTable(source: []const u8, rows: *[max_rows]Row) !usize {
    assert(source.len <= 64 * 1024 * 1024);
    const marker = "c_name[] = {";
    const start = std.mem.indexOf(u8, source, marker) orelse
        return error.KeywordTableMissing;
    var count: usize = 0;
    var lines = std.mem.splitScalar(u8, source[start + marker.len ..], '\n');
    while (lines.next()) |line| {
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (std.mem.startsWith(u8, trimmed, "};")) break;
        if (trimmed.len == 0 or trimmed[0] != '{') continue;
        const row = (try parseRow(trimmed)) orelse continue;
        if (count == rows.len) return error.KeywordTableTooLong;
        rows[count] = row;
        count += 1;
    }
    return count;
}

fn parseRow(line: []const u8) !?Row {
    assert(line.len > 0 and line[0] == '{');
    var quoted: [2][]const u8 = undefined;
    var found: usize = 0;
    var after: usize = 0;
    var index: usize = 0;
    while (index < line.len and found < 2) : (index += 1) {
        if (line[index] != '"') continue;
        const close = std.mem.indexOfScalarPos(u8, line, index + 1, '"') orelse
            return error.UnterminatedClassString;
        quoted[found] = line[index + 1 .. close];
        found += 1;
        index = close;
        after = close + 1;
    }
    // The `{ 0, 0, 0 }` terminator has no strings; everything else has two.
    if (found != 2) return null;
    const begin = std.mem.indexOfScalarPos(u8, line, after, ',') orelse
        return error.TagColumnMissing;
    const end = std.mem.indexOfScalarPos(u8, line, begin, '}') orelse
        return error.TagColumnMissing;
    return .{
        .text = quoted[0],
        .class = quoted[1],
        .tags = try parseTags(line[begin + 1 .. end]),
    };
}

fn parseTags(column: []const u8) !Tags {
    assert(column.len > 0);
    var tags = Tags{};
    var parts = std.mem.splitScalar(u8, column, '|');
    while (parts.next()) |part| {
        const name = std.mem.trim(u8, part, " \t\r");
        if (std.mem.eql(u8, name, "c_t")) tags.c = true;
        if (std.mem.eql(u8, name, "cpp_t")) tags.cpp = true;
        if (std.mem.eql(u8, name, "ada_t")) tags.ada = true;
        if (std.mem.eql(u8, name, "java_t")) tags.java = true;
        if (std.mem.eql(u8, name, "python_t")) tags.python = true;
    }
    return tags;
}

pub fn parseDirectiveTable(source: []const u8, names: *[max_rows][]const u8) !usize {
    assert(source.len <= 64 * 1024 * 1024);
    const marker = "directive[] = {";
    const start = std.mem.indexOf(u8, source, marker) orelse
        return error.DirectiveTableMissing;
    var count: usize = 0;
    var lines = std.mem.splitScalar(u8, source[start + marker.len ..], '\n');
    while (lines.next()) |line| {
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (std.mem.startsWith(u8, trimmed, "};")) break;
        if (trimmed.len == 0 or trimmed[0] != '{') continue;
        const open_quote = std.mem.indexOfScalar(u8, trimmed, '"') orelse continue;
        const close_quote = std.mem.indexOfScalarPos(u8, trimmed, open_quote + 1, '"') orelse
            return error.UnterminatedDirective;
        if (count == names.len) return error.DirectiveTableTooLong;
        names[count] = trimmed[open_quote + 1 .. close_quote];
        count += 1;
    }
    return count;
}

// --- emitted-class audit --------------------------------------------------

pub const max_classes = 64;

/// Which assignment forms create a token class in a given C source.
const ClassSource = enum {
    /// `cobra_lex.c`: `show2("class", ...)` plus `number()`'s `s = "class"`.
    lexer,
    /// `cobra_prep.c`: `ptr->typ = "class"`.
    preprocessor,
};

/// Collects the class strings a C source actually stores in a token's type
/// column. Comparisons such as `strcmp(q->typ, "cmnt")` are not assignments
/// and are not collected, and `//` lines are skipped so the commented-out
/// `show2("token", ...)` at `cobra_lex.c:959` stays out of the set.
pub fn collectClasses(
    source: []const u8,
    origin: ClassSource,
    found: *[max_classes][]const u8,
    count: *usize,
) !void {
    assert(source.len <= 64 * 1024 * 1024);
    assert(count.* <= found.len);
    var lines = std.mem.splitScalar(u8, source, '\n');
    while (lines.next()) |line| {
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (std.mem.startsWith(u8, trimmed, "//")) continue;
        switch (origin) {
            .lexer => {
                if (std.mem.indexOf(u8, line, "show2(")) |at| {
                    try scanLiterals(line[at + "show2(".len ..], true, found, count);
                }
                if (numberClassAssignment(trimmed)) {
                    try scanLiterals(line, false, found, count);
                }
            },
            .preprocessor => {
                if (std.mem.indexOf(u8, line, "typ = \"") != null) {
                    try scanLiterals(line, false, found, count);
                }
            },
        }
    }
}

/// `number()` returns its class through `char *s = ...` / `s = ...`; those are
/// the only assignments in the lexer that name a class (`cobra_lex.c:556-628`).
fn numberClassAssignment(line: []const u8) bool {
    if (std.mem.indexOf(u8, line, "*s = ") != null) return true;
    return std.mem.startsWith(u8, line, "s = ");
}

/// Appends every double-quoted literal in `text`, skipping `'x'` character
/// literals. With `stop_at_comma`, scanning ends at the first comma outside
/// parentheses, which is how a `show2` call's first argument is isolated.
fn scanLiterals(
    text: []const u8,
    stop_at_comma: bool,
    found: *[max_classes][]const u8,
    count: *usize,
) !void {
    var index: usize = 0;
    var depth: usize = 0;
    while (index < text.len) {
        const byte = text[index];
        if (byte == '\'') {
            index += 1;
            while (index < text.len and text[index] != '\'') : (index += 1) {
                if (text[index] == '\\') index += 1;
            }
            index += 1;
            continue;
        }
        if (byte == '"') {
            const close = std.mem.indexOfScalarPos(u8, text, index + 1, '"') orelse
                return error.UnterminatedClassString;
            try remember(text[index + 1 .. close], found, count);
            index = close + 1;
            continue;
        }
        if (stop_at_comma) {
            if (byte == '(') depth += 1;
            if (byte == ')' and depth > 0) depth -= 1;
            if (byte == ',' and depth == 0) return;
        }
        index += 1;
    }
}

/// Adds `name` to the set once; the set is a plain array because the audit has
/// no allocator and at most `max_classes` entries.
pub fn remember(name: []const u8, found: *[max_classes][]const u8, count: *usize) !void {
    assert(name.len > 0);
    for (found[0..count.*]) |seen| {
        if (std.mem.eql(u8, seen, name)) return;
    }
    if (count.* == found.len) return error.TooManyClasses;
    found[count.*] = name;
    count.* += 1;
}

/// Compares one descriptor against the rows carrying `mask`, both ways.
pub fn checkTagged(rows: []const Row, mask: Tags, language: Language, expected: usize) !usize {
    var compared: usize = 0;
    for (rows) |row| {
        if (!row.tags.any(mask)) continue;
        const class = classFromText(row.class) orelse
            return error.UnknownClass;
        const actual = language.keyword(row.text) orelse
            return error.DescriptorKeywordMissing;
        try std.testing.expectEqual(class, actual);
        compared += 1;
    }
    try std.testing.expectEqual(expected, compared);
    try std.testing.expectEqual(compared, language.keywords.len);
    for (language.keywords) |entry| {
        var tagged = false;
        for (rows) |row| {
            if (row.tags.any(mask) and std.mem.eql(u8, row.text, entry.text)) tagged = true;
        }
        try std.testing.expect(tagged);
    }
    return compared;
}

test "pinned tables parse to the measured sizes" {
    const allocator = std.testing.allocator;
    const source = try readUpstreamSource(allocator, "cobra_lex.c");
    defer allocator.free(source);

    var rows: [max_rows]Row = undefined;
    try std.testing.expectEqual(@as(usize, 179), try parseKeywordTable(source, &rows));
    var directives: [max_rows][]const u8 = undefined;
    try std.testing.expectEqual(@as(usize, 12), try parseDirectiveTable(source, &directives));
}

test "class collection ignores comparisons and comments" {
    const snippet =
        \\static const struct { char *str; char *typ; } c_name[] = {
        \\  { "int", "type", c_t },
        \\};
        \\  //  show2("token", Px.lex_yytext, cid);
        \\    if (strcmp(q->typ, "cmnt") == 0)
        \\  show2((n=='"')?"str":"chr", Px.lex_yytext, cid);
        \\  show2("cpp", buf, cid);
        \\  char *s = (c == '.')?"const_flt":"const_int";
        \\  s = (m == 1) ? "const_int" : "const_oct";
        \\
    ;
    var found: [max_classes][]const u8 = undefined;
    var count: usize = 0;
    try collectClasses(snippet, .lexer, &found, &count);
    // `strcmp`, the commented `show2` and the `int`/`type` table row stay out.
    try std.testing.expectEqual(@as(usize, 6), count);
    try std.testing.expectEqualStrings("str", found[0]);
    try std.testing.expectEqualStrings("chr", found[1]);
    try std.testing.expectEqualStrings("cpp", found[2]);
    try std.testing.expectEqualStrings("const_flt", found[3]);
    try std.testing.expectEqualStrings("const_int", found[4]);
    try std.testing.expectEqualStrings("const_oct", found[5]);

    // The preprocessor form only collects `->typ = "..."` assignments.
    try collectClasses("\toq->typ = \"tag\";\n", .preprocessor, &found, &count);
    try std.testing.expectEqual(@as(usize, 7), count);
    try std.testing.expectEqualStrings("tag", found[6]);
    try remember("tag", &found, &count);
    try std.testing.expectEqual(@as(usize, 7), count);
}
