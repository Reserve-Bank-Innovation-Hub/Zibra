// SPDX-License-Identifier: Apache-2.0

//! The one language registry every front end reads.
//!
//! The CLI (`-L <name>`, extension detection), the LSP `documentSelector`, the
//! MCP tool schemas and the web UI filters all resolve languages here, so they
//! can never disagree about what is supported or which advisory applies. A
//! language is added with one file and one line in `all` (see
//! `language.zig`); nothing else in the tree needs to know its name.
//!
//! `all` is ordered: `c` is first because it is Cobra's default and the index
//! order is the order front ends present languages in.
//!
//! # Parity
//!
//! The five Cobra languages are not trusted, they are checked. `test "keyword
//! parity"` re-reads `upstream/src/cobra_lex.c` from disk, parses the
//! `c_name[]` and `directive[]` tables with plain text scanning, and compares
//! both directions: every row tagged for a language must appear in that
//! descriptor with the same class, and no descriptor may hold a keyword the C
//! table does not tag for it. The test prints the number of keywords compared
//! per language so the gate output records the coverage.

const std = @import("std");
const assert = std.debug.assert;

const lang = @import("language.zig");
const token_class = @import("token_class.zig");

pub const Language = lang.Language;
pub const TokenClass = token_class.TokenClass;
pub const Advisory = lang.Advisory;

const keyword_text = token_class.text;
const classFromText = token_class.fromText;

pub const c = @import("c.zig").language;
pub const cpp = @import("cpp.zig").language;
pub const ada = @import("ada.zig").language;
pub const java = @import("java.zig").language;
pub const python = @import("python.zig").language;
pub const rust = @import("rust.zig").language;
pub const go = @import("go.zig").language;
pub const javascript = @import("javascript.zig").language;
pub const typescript = @import("typescript.zig").language;
pub const json = @import("json.zig").language;
pub const plain = @import("plain.zig").language;

/// Every shipped language. Adding a language is one file plus one line here.
pub const all = [_]Language{
    c,     cpp, ada,        java,       python,
    rust,  go,  javascript, typescript, json,
    plain,
};

/// The language with this name, compared case-insensitively; null if none.
pub fn byName(name: []const u8) ?*const Language {
    assert(name.len <= std.fs.max_path_bytes);
    for (&all) |*language| {
        if (std.ascii.eqlIgnoreCase(language.name, name)) return language;
    }
    return null;
}

/// The language owning this file extension (with or without a leading dot),
/// compared case-insensitively; null if none. Extensions never collide: the
/// registry test enforces uniqueness.
pub fn byExtension(extension: []const u8) ?*const Language {
    const stripped = if (std.mem.startsWith(u8, extension, "."))
        extension[1..]
    else
        extension;
    for (&all) |*language| {
        if (language.acceptsExtension(stripped)) return language;
    }
    return null;
}

/// The Tiger Style ruleset this language selects, or null when it has none.
pub fn tigerStyleRuleset(language: *const Language) ?[]const u8 {
    if (language.tiger_style_ruleset.len == 0) return null;
    return language.tiger_style_ruleset;
}

// --- parity harness -------------------------------------------------------

/// Reads the pinned C table. The first candidate is derived from this file's
/// module path (`src/lang/../../upstream/...`), which is what `zig build` and
/// the gate (`cd <repo> && zig test src/lang/registry.zig`) provide; the
/// second is the path from the repository root. Neither exists when the test
/// is started from an unrelated directory, so that case fails loudly with
/// `error.CobraLexNotFound` instead of silently skipping parity.
fn readCobraLex(allocator: std.mem.Allocator) ![]u8 {
    const here = std.fs.path.dirname(@src().file) orelse ".";
    var path_buffer: [std.fs.max_path_bytes]u8 = undefined;
    const derived = try std.fmt.bufPrint(
        &path_buffer,
        "{s}/../../upstream/src/cobra_lex.c",
        .{here},
    );
    assert(derived.len < path_buffer.len);
    const candidates = [_][]const u8{ derived, "upstream/src/cobra_lex.c" };
    for (candidates) |path| {
        const file = std.Io.Dir.cwd().openFile(std.testing.io, path, .{}) catch |err| switch (err) {
            error.FileNotFound => continue,
            else => return err,
        };
        defer file.close(std.testing.io);
        return readWhole(allocator, file);
    }
    return error.CobraLexNotFound;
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
const Tags = packed struct {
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

const Row = struct {
    text: []const u8,
    class: []const u8,
    tags: Tags,
};

const max_rows = 256;

fn parseKeywordTable(source: []const u8, rows: *[max_rows]Row) !usize {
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

fn parseDirectiveTable(source: []const u8, names: *[max_rows][]const u8) !usize {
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

/// Compares one descriptor against the rows carrying `mask`, both ways.
fn checkTagged(rows: []const Row, mask: Tags, language: Language, expected: usize) !usize {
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

// --- tests ----------------------------------------------------------------

test "keyword parity with upstream/src/cobra_lex.c" {
    const allocator = std.testing.allocator;
    const source = try readCobraLex(allocator);
    defer allocator.free(source);

    var rows: [max_rows]Row = undefined;
    const row_count = try parseKeywordTable(source, &rows);
    // The plan states 37/65/65/28/23 rows per tag; the pinned table holds
    // 35/64/64/27/22. The measured values below are the C source, and the
    // difference is reported rather than smoothed over.
    try std.testing.expectEqual(@as(usize, 179), row_count);

    const cases = [_]struct {
        language: Language,
        mask: Tags,
        expected: usize,
    }{
        .{ .language = c, .mask = .{ .c = true }, .expected = 35 },
        // `-c++` selects `c_t | cpp_t` in `cobra_lex.c`, hence the union.
        .{ .language = cpp, .mask = .{ .c = true, .cpp = true }, .expected = 99 },
        .{ .language = ada, .mask = .{ .ada = true }, .expected = 64 },
        .{ .language = java, .mask = .{ .java = true }, .expected = 27 },
        .{ .language = python, .mask = .{ .python = true }, .expected = 22 },
    };
    for (cases) |item| {
        const compared = try checkTagged(
            rows[0..row_count],
            item.mask,
            item.language,
            item.expected,
        );
        const descriptor = item.language.keywords.len;
        std.debug.print(
            "parity: {s:<10} compared {d:>3} rows, descriptor holds {d:>3} keywords\n",
            .{ item.language.name, compared, descriptor },
        );
        try std.testing.expectEqual(compared, descriptor);
    }
}

test "directive parity with upstream/src/cobra_lex.c" {
    const allocator = std.testing.allocator;
    const source = try readCobraLex(allocator);
    defer allocator.free(source);

    var names: [max_rows][]const u8 = undefined;
    const count = try parseDirectiveTable(source, &names);
    try std.testing.expectEqual(@as(usize, 12), count);
    for ([_]Language{ c, cpp }) |language| {
        try std.testing.expectEqual(count, language.directives.len);
        for (names[0..count], 0..) |name, index| {
            try std.testing.expectEqualStrings(name, language.directives[index]);
            try std.testing.expectEqual(@as(?usize, index + 1), language.directiveCode(name));
        }
        std.debug.print(
            "parity: {s:<10} compared {d:>3} directives, order preserved\n",
            .{ language.name, count },
        );
    }
    try std.testing.expectEqual(@as(?usize, null), c.directiveCode("line"));
    try std.testing.expectEqual(@as(?usize, 1), cpp.directiveCode("define"));
}

test "registry: every language is reachable by name and by each extension" {
    try std.testing.expectEqual(@as(usize, 11), all.len);
    for (&all, 0..) |*language, index| {
        try std.testing.expectEqual(language, byName(language.name).?);
        try std.testing.expect(byNameUpper(language.name));
        // Unique names: the first match must be this same descriptor.
        for (all[0..index]) |earlier| {
            try std.testing.expect(!std.ascii.eqlIgnoreCase(earlier.name, language.name));
        }
        try std.testing.expect(language.extensions.len > 0);
        for (language.extensions) |extension| {
            try std.testing.expectEqual(language, byExtension(extension).?);
            try std.testing.expect(language.acceptsExtension(extension));
        }
        for (language.advisories) |advisory| {
            try std.testing.expect(advisory.label.len > 0);
            try std.testing.expect(advisory.detail.len > 0);
            for (advisory.affects) |named| {
                try std.testing.expect(lang.ruleset.known(named));
            }
        }
    }
    try std.testing.expectEqual(@as(?*const Language, null), byName("cobol"));
    try std.testing.expectEqual(@as(?*const Language, null), byExtension("cob"));
}

fn byNameUpper(name: []const u8) bool {
    var buffer: [32]u8 = undefined;
    assert(name.len <= buffer.len);
    const upper = std.ascii.upperString(buffer[0..name.len], name);
    return byName(upper) != null;
}

test "registry: extensions never collide and rulesets are declared" {
    var seen: usize = 0;
    for (&all) |*language| {
        for (language.extensions) |extension| {
            seen += 1;
            try std.testing.expectEqual(language, byExtension(extension).?);
            try std.testing.expectEqual(@as(u8, 1), countExtension(extension));
        }
        const selected = tigerStyleRuleset(language);
        if (selected) |named| {
            try std.testing.expect(lang.ruleset.known(named));
        } else {
            try std.testing.expectEqual(@as(usize, 0), language.tiger_style_ruleset.len);
        }
    }
    try std.testing.expect(seen >= 20);
    try std.testing.expectEqualStrings("tiger_style_c", tigerStyleRuleset(byName("c").?).?);
    try std.testing.expectEqual(@as(?[]const u8, null), tigerStyleRuleset(byName("json").?));
}

fn countExtension(extension: []const u8) u8 {
    var count: u8 = 0;
    for (&all) |*language| {
        for (language.extensions) |candidate| {
            if (std.ascii.eqlIgnoreCase(candidate, extension)) count += 1;
        }
    }
    return count;
}

test "registry: every keyword class is a real wire string" {
    for (&all) |*language| {
        for (language.keywords) |entry| {
            try std.testing.expect(keyword_text(entry.class).len > 0);
            try std.testing.expect(!std.mem.eql(u8, entry.text, ""));
            try std.testing.expectEqual(entry.class, classFromText(keyword_text(entry.class)).?);
        }
        if (language.tiger_style_ruleset.len > 0) {
            const set = language.advisoryFor(language.tiger_style_ruleset);
            try std.testing.expect(set.slice().len <= language.advisories.len);
        }
    }
    // C is manual memory: its advisory applies to every ruleset.
    try std.testing.expectEqual(@as(usize, 1), c.advisoryFor("misra").slice().len);
    // Java's advisory names the rulesets it modifies, so others see none.
    try std.testing.expectEqual(@as(usize, 0), java.advisoryFor("misra").slice().len);
    try std.testing.expectEqual(@as(usize, 1), java.advisoryFor("tiger_style").slice().len);
}
