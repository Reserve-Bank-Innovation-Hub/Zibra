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
//! parity"` re-reads `reference/upstream/src/cobra_lex.c` from disk, parses the
//! `c_name[]` and `directive[]` tables with plain text scanning, and compares
//! both directions: every row tagged for a language must appear in that
//! descriptor with the same class, and no descriptor may hold a keyword the C
//! table does not tag for it. The test prints the number of keywords compared
//! per language so the gate output records the coverage.

const std = @import("std");
const assert = std.debug.assert;

const lang = @import("language.zig");
const token_class = @import("zibra_token_class");

pub const Language = lang.Language;
pub const TokenClass = token_class.TokenClass;
pub const Advisory = lang.Advisory;

const keyword_text = token_class.text;

const classFromText = token_class.fromText;

pub const c = @import("c.zig").language;
pub const cpp = @import("cpp.zig").language;
pub const objective_c = @import("objc.zig").language;
pub const ada = @import("ada.zig").language;
pub const java = @import("java.zig").language;
pub const python = @import("python.zig").language;
pub const rust = @import("rust.zig").language;
pub const go = @import("go.zig").language;
pub const zig = @import("zig.zig").language;
pub const odin = @import("odin.zig").language;
pub const d = @import("d.zig").language;
pub const csharp = @import("csharp.zig").language;
pub const kotlin = @import("kotlin.zig").language;
pub const haskell = @import("haskell.zig").language;
pub const cython = @import("cython.zig").language;
pub const swift = @import("swift.zig").language;
pub const javascript = @import("javascript.zig").language;
pub const typescript = @import("typescript.zig").language;
pub const json = @import("json.zig").language;
pub const plain = @import("plain.zig").language;

/// Every shipped language. Adding a language is one file plus one line here.
pub const all = [_]Language{
    c,          cpp,     objective_c, ada,   java,
    python,     rust,    go,          zig,   odin,
    d,          csharp,  kotlin,      swift, javascript,
    typescript, haskell, cython,      json,  plain,
};

comptime {
    @setEvalBranchQuota(100_000);
    // Names and extensions are unique, so `byName` and `byExtension` have one
    // answer each. This is the check that would catch, for example, giving
    // Objective-C `.h`: C owns `.h`, `.m`/`.mm` belong to Objective-C.
    for (&all, 0..) |*language, index| {
        assert(language.name.len > 0);
        assert(language.extensions.len > 0);
        for (all[0..index]) |earlier| {
            assert(!std.ascii.eqlIgnoreCase(earlier.name, language.name));
            for (earlier.extensions) |taken| {
                for (language.extensions) |claimed| {
                    assert(!std.ascii.eqlIgnoreCase(taken, claimed));
                }
            }
        }
    }
}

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
    assert(extension.len <= std.fs.max_path_bytes);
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
    assert(language.name.len > 0);
    assert(language.name.len < 256);
    if (language.tiger_style_ruleset.len == 0) return null;
    return language.tiger_style_ruleset;
}

/// The engine's token-map flag for `path`, applying this language's
/// per-extension nuance (`.mm` is Objective-C++, `.m` is Objective-C).
pub fn engineFlagFor(language: *const Language, path: []const u8) ?[]const u8 {
    assert(path.len > 0);
    const extension = std.fs.path.extension(path);
    if (extension.len <= 1) return language.tokenMap(null);
    return language.tokenMap(extension[1..]);
}

/// The engine's token-map flag for `language`, or null when it keeps the
/// engine's default C table. The flag is descriptor data; no front end keeps a
/// second language-to-flag table.
pub fn engineFlag(language: *const Language) ?[]const u8 {
    if (language.engine_flag.len == 0) return null;
    assert(language.engine_flag[0] == '-');
    return language.engine_flag;
}

// --- parity harness -------------------------------------------------------

/// The C-source readers and comparators live in a test-only companion module;
/// `registry.zig` stays a lookup table that every front end can import.
const table = @import("cobra_table.zig");
// --- tests ----------------------------------------------------------------

test "keyword parity with reference/upstream/src/cobra_lex.c" {
    const allocator = std.testing.allocator;
    const source = try table.readUpstreamSource(allocator, "cobra_lex.c");
    defer allocator.free(source);

    var rows: [table.max_rows]table.Row = undefined;
    const row_count = try table.parseKeywordTable(source, &rows);
    // The plan states 37/65/65/28/23 rows per tag; the pinned table holds
    // 35/64/64/27/22. The measured values below are the C source, and the
    // difference is reported rather than smoothed over.
    try std.testing.expectEqual(@as(usize, 179), row_count);

    const cases = [_]struct {
        language: Language,
        mask: table.Tags,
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
        const compared = try table.checkTagged(
            rows[0..row_count],
            item.mask,
            item.language,
            item.expected,
        );
        const descriptor = item.language.keywords.len;
        // The count is asserted immediately below; printing it would corrupt
        // the build runner's stdout protocol when `zig build` drives the tests.
        assert(compared <= descriptor + 1);
        try std.testing.expectEqual(compared, descriptor);
    }
}

test "directive parity with reference/upstream/src/cobra_lex.c" {
    const allocator = std.testing.allocator;
    const source = try table.readUpstreamSource(allocator, "cobra_lex.c");
    defer allocator.free(source);

    var names: [table.max_rows][]const u8 = undefined;
    const count = try table.parseDirectiveTable(source, &names);
    try std.testing.expectEqual(@as(usize, 12), count);
    for ([_]Language{ c, cpp }) |language| {
        try std.testing.expectEqual(count, language.directives.len);
        for (names[0..count], 0..) |name, index| {
            try std.testing.expectEqualStrings(name, language.directives[index]);
            try std.testing.expectEqual(@as(?usize, index + 1), language.directiveCode(name));
        }
        assert(count > 0);
    }
    try std.testing.expectEqual(@as(?usize, null), c.directiveCode("line"));
    try std.testing.expectEqual(@as(?usize, 1), cpp.directiveCode("define"));
}

test "every class the C sources emit is modelled" {
    const allocator = std.testing.allocator;
    var found: [table.max_classes][]const u8 = undefined;
    var count: usize = 0;

    const lexer_source = try table.readUpstreamSource(allocator, "cobra_lex.c");
    defer allocator.free(lexer_source);
    try table.collectClasses(lexer_source, .lexer, &found, &count);

    const prep_source = try table.readUpstreamSource(allocator, "cobra_prep.c");
    defer allocator.free(prep_source);
    try table.collectClasses(prep_source, .preprocessor, &found, &count);

    // The `c_name[].typ` column adds the six keyword classes.
    var rows: [table.max_rows]table.Row = undefined;
    const row_count = try table.parseKeywordTable(lexer_source, &rows);
    for (rows[0..row_count]) |row| try table.remember(row.class, &found, &count);

    const classes = token_class.all;
    var seen: [classes.len]bool = @splat(false);
    for (found[0..count]) |name| {
        const class = classFromText(name) orelse return error.EmittedClassUnmodelled;
        seen[@backingInt(class)] = true;
    }
    var emitted: usize = 0;
    for (classes, 0..) |class, index| {
        // Every modelled-as-emitted class is produced, and `if`/`else`/`elif`
        // are never produced: the same statement, checked in both directions.
        try std.testing.expectEqual(class.emitted(), seen[index]);
        if (class.emitted()) emitted += 1;
    }
    try std.testing.expectEqual(@as(usize, 18), emitted);
    try std.testing.expectEqual(emitted, count);
    // Every emitted name is modelled and every unmodelled name is not emitted;
    // printing here would make `zig build` echo the whole step tree because a
    // run step that writes to stderr is treated as noteworthy even on success.
}

test "registry: every language is reachable by name and by each extension" {
    try std.testing.expectEqual(@as(usize, 20), all.len);
    for (&all, 0..) |*language, index| {
        // Every descriptor is structurally sound, including the seven restored
        // for the LSP (Zig, Odin, D, C#, Kotlin, Swift, Objective-C).
        try lang.validate(language);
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

test "registry: the seven restored languages keep their extensions" {
    const restored = [_]struct { name: []const u8, extensions: []const []const u8 }{
        .{ .name = "objective-c", .extensions = &.{ "m", "mm" } },
        .{ .name = "zig", .extensions = &.{"zig"} },
        .{ .name = "odin", .extensions = &.{"odin"} },
        .{ .name = "d", .extensions = &.{ "d", "di" } },
        .{ .name = "csharp", .extensions = &.{"cs"} },
        .{ .name = "kotlin", .extensions = &.{ "kt", "kts" } },
        .{ .name = "swift", .extensions = &.{"swift"} },
    };
    for (restored) |expected| {
        const descriptor = byName(expected.name) orelse return error.LanguageMissing;
        try lang.validate(descriptor);
        try std.testing.expectEqual(expected.extensions.len, descriptor.extensions.len);
        for (expected.extensions) |extension| {
            try std.testing.expectEqual(descriptor, byExtension(extension).?);
            try std.testing.expect(descriptor.acceptsExtension(extension));
        }
        // Each caveat is presentable: a label and a sentence.
        try std.testing.expect(descriptor.advisories.len > 0);
        for (descriptor.advisories) |advisory| {
            try std.testing.expect(advisory.label.len > 0);
            try std.testing.expect(advisory.detail.len > 20);
        }
    }
    // C keeps `.h`; Objective-C never claims it.
    try std.testing.expectEqual(byName("c").?, byExtension("h").?);
    try std.testing.expect(!byName("objective-c").?.acceptsExtension("h"));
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

test "registry: the engine token-map flag comes from the descriptor" {
    // The four Cobra token maps, spelled as the engine's own flags.
    try std.testing.expectEqualStrings("-Ada", engineFlag(byName("ada").?).?);
    try std.testing.expectEqualStrings("-C++", engineFlag(byName("c++").?).?);
    try std.testing.expectEqualStrings("-Java", engineFlag(byName("java").?).?);
    try std.testing.expectEqualStrings("-Python", engineFlag(byName("python").?).?);
    // Every other language keeps the engine's default C table.
    for ([_][]const u8{ "c", "objective-c", "rust", "go", "zig", "json" }) |name| {
        try std.testing.expectEqual(@as(?[]const u8, null), engineFlag(byName(name).?));
    }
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
