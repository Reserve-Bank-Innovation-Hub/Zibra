// SPDX-License-Identifier: Apache-2.0

//! The syntax in force: what the lexer must recognise, as plain data.
//!
//! The pinned lexer reads three kinds of language facts: the keyword tables
//! (`c_name[]`), the directive vocabulary (`directive[]`), and the syntax that
//! decides where a comment or a literal ends (`--`, `#`, `"""`, `>>>`, `0b`).
//! All of it is descriptor data in `src/lang/`, and this file says what the
//! lexer needs from it, without naming a language and without importing the
//! descriptors.
//!
//! # Why data, not descriptors
//!
//! The lexer is a named module (`src/lex_entry.zig`) so the thread-trace target
//! can compile it, and a Zig file may belong to one module only: a module that
//! imported `src/lang/registry.zig` would put that file in two modules, which
//! does not compile. The seam is therefore a value: the caller that *does* see
//! the descriptors (`src/lang/engine_map.zig`) resolves them into a `Profile`,
//! and the lexer reads that. `src/lex/` consequently has no language name, no
//! registry and no `if` on a language anywhere.
//!
//! This file is the root of the `zibra_profile` module so that the lexer, the
//! descriptor side and the tests all name one `Profile` type.
//!
//! # A value, not a buffer
//!
//! A profile holds *slices into the descriptors themselves* — compile-time
//! tables and string literals — and its own arrays of them. It therefore owns
//! no storage, needs no buffer to be built into, and can be resolved by whoever
//! calls `install` or by the resolver, in any order, without one resolution
//! overwriting another. That is what lets the engine resolve it lazily on the
//! first token: the engine parses its command line inside `engine_main`, after
//! this module is linked.
//!
//! # Base syntax plus overlays
//!
//! Cobra's lexer is C's lexer with per-language overlays: `/* */` and `//` are
//! comments in *every* mode, `--` in Ada's, `#` in Python's, `"""` opens a
//! literal in Python's. A descriptor alone cannot express that, and Ada's
//! descriptor says so itself (`block_comment = null`, though Cobra still strips
//! `/* */` when it lexes Ada). The profile therefore already contains the union
//! the map needs: the baseline's markers plus the selected map's.
//!
//! # One profile per run
//!
//! A run has one language, because the engine's flags are process-wide. The
//! profile is resolved once per thread: the first token of each worker asks
//! `for_run`, which resolves into a thread-local copy, so two workers never
//! write the same field and no lock is needed. Resolving is cheap (it copies
//! slices and a dozen flags) and produces the same value in every thread.
//!
//! # Bounds
//!
//! A profile names at most `tables_max` keyword tables, `markers_max` line
//! markers and `directives_max` directives, and a keyword lookup is a bounded
//! linear scan of those tables — for the engine at most the 99 words of
//! `-C++`'s union table, the same shape as the C's scan of `c_name[]` over
//! fewer rows.

const std = @import("std");
const assert = std.debug.assert;
const token_class = @import("zibra_token_class");

/// One keyword and the class it gets. `src/lang/language.zig` re-exports this
/// as its own `Keyword`, so a descriptor's table and a profile's table are the
/// same type and resolving a profile copies slices instead of words.
pub const Keyword = struct {
    text: []const u8,
    class: token_class.TokenClass,
};

/// A block-comment form; `nested` makes an inner opener deepen the comment.
/// `src/lang/language.zig` re-exports this as its own `BlockComment`.
pub const BlockComment = struct {
    open: []const u8,
    close: []const u8,
    nested: bool = false,
};

/// Most keyword tables one profile may intersect.
pub const tables_max: usize = 8;
/// Distinct line-comment markers one profile may combine.
pub const markers_max: usize = 6;
/// Directives one profile may hold (Cobra's table has 12).
pub const directives_max: usize = 24;

/// Everything one lexical run needs to know about the language.
pub const Profile = struct {
    /// Keyword tables in force. A word is a keyword when *every* table names
    /// it, which is the C's rule that a `c_name[]` row must carry the bit of
    /// every active flag; the class is the first table's.
    tables: [tables_max][]const Keyword = @splat(&.{}),
    table_count: usize = 0,
    /// Line-comment markers in force, at least one byte each.
    line_comments: [markers_max][]const u8 = @splat(""),
    line_comment_count: usize = 0,
    block_comment: ?BlockComment = null,
    /// `"""` opens a literal instead of three empty strings.
    triple_quotes: bool = false,
    /// `0b1010` is a binary literal.
    binary_literals: bool = false,
    /// `1'000` keeps its separators.
    digit_separators: bool = false,
    /// `>>>` is one operator.
    triple_shift: bool = false,
    /// `**` and `**=` are one operator each.
    power_operator: bool = false,
    /// A newline is pushed back before the first token.
    leading_eol: bool = false,
    /// A newline emits `cpp EOL` and the indentation report.
    statement_eol: bool = false,
    /// False when the input is a document, not a program: no comments.
    comments: bool = true,
    /// Byte that starts a preprocessor line.
    directive_marker: u8 = '#',
    /// Directive vocabulary, in `isdirective()` order: position plus one is
    /// the code `-prune`/`-eof` use.
    directives: [directives_max][]const u8 = @splat(""),
    directive_count: usize = 0,

    /// Adds a keyword table.
    pub fn add_table(profile: *Profile, table: []const Keyword) void {
        assert(profile.table_count <= tables_max);
        assert(table.len >= 1);
        assert(profile.table_count < tables_max);
        profile.tables[profile.table_count] = table;
        profile.table_count += 1;
    }

    /// Adds a line-comment marker unless it is already in force.
    pub fn add_line_comment(profile: *Profile, marker: []const u8) void {
        assert(marker.len >= 1);
        assert(profile.line_comment_count <= markers_max);
        for (profile.line_comments[0..profile.line_comment_count]) |present| {
            if (std.mem.eql(u8, present, marker)) return;
        }
        assert(profile.line_comment_count < markers_max);
        profile.line_comments[profile.line_comment_count] = marker;
        profile.line_comment_count += 1;
    }

    /// Adds a block-comment form; the first one in force wins, which is the
    /// baseline's because it is added first.
    pub fn add_block(profile: *Profile, block: BlockComment) void {
        assert(block.open.len >= 2);
        assert(block.close.len >= 1);
        if (profile.block_comment == null) profile.block_comment = block;
    }

    /// Adds a directive unless it is already in force, keeping first-seen
    /// order: the position in this list is the code `isdirective()` returned.
    pub fn add_directive(profile: *Profile, name: []const u8) void {
        assert(name.len >= 1);
        assert(profile.directive_count <= directives_max);
        for (profile.directives[0..profile.directive_count]) |present| {
            if (std.mem.eql(u8, present, name)) return;
        }
        assert(profile.directive_count < directives_max);
        profile.directives[profile.directive_count] = name;
        profile.directive_count += 1;
    }
};

/// The profile of the run. One run has one language — the engine's flags are
/// process-wide — so each thread resolves it once and reads it afterwards.
threadlocal var resolved: Profile = .{};
threadlocal var resolved_ready: bool = false;

/// The profile installed by `install`, for callers that resolve it themselves
/// (the tests, and a front end that knows its language).
var installed: Profile = .{};
var installed_ready: bool = false;

/// Who resolves the profile from the engine's flags. Set once by the entry
/// point before the engine runs, then read by every worker: a single write
/// before the threads exist, so no lock is needed.
var resolver: ?*const fn () Profile = null;

/// Names the resolver. Called once by the entry point before the engine runs.
pub fn set_resolver(resolve: *const fn () Profile) void {
    resolver = resolve;
    assert(resolver != null);
    assert(@sizeOf(*const fn () Profile) == @sizeOf(usize));
}

/// Installs `profile`, resolved by the caller. The tests use this between
/// runs; the engine names a resolver instead, because its flags are parsed
/// after the entry point starts.
pub fn install(profile: Profile) void {
    assert(profile.table_count <= tables_max);
    assert(profile.line_comment_count <= markers_max);
    assert(profile.directive_count <= directives_max);
    installed = profile;
    installed_ready = true;
}

/// Forgets the installed profile; the tests call it between runs.
pub fn reset() void {
    assert(tables_max >= 1);
    assert(markers_max >= 1);
    installed = .{};
    installed_ready = false;
    resolved = .{};
    resolved_ready = false;
}

/// The profile of the run, resolved on this thread's first call.
pub fn for_run() *const Profile {
    assert(tables_max >= 1);
    assert(markers_max >= 1);
    if (installed_ready) return &installed;
    if (!resolved_ready) {
        const resolve = resolver orelse @panic("lex: no language profile was resolved");
        resolved = resolve();
        resolved_ready = true;
    }
    return &resolved;
}

/// The wire class number `text` has, or null when it is not a keyword in
/// force: every table must name it.
pub fn keyword(profile: *const Profile, text: []const u8) ?token_class.TokenClass {
    assert(profile.table_count <= tables_max);
    if (text.len == 0) return null;
    if (profile.table_count == 0) return null;
    var class: ?token_class.TokenClass = null;
    for (profile.tables[0..profile.table_count]) |table| {
        var found: ?token_class.TokenClass = null;
        for (table) |entry| {
            assert(entry.text.len >= 1);
            if (entry.text.len != text.len) continue;
            if (std.mem.eql(u8, entry.text, text)) {
                found = entry.class;
                break;
            }
        }
        const value = found orelse return null;
        if (class) |known| assert(known == value);
        class = value;
    }
    return class;
}

/// The code `isdirective()` returns for `word` (position plus one), or null.
pub fn directive_code(profile: *const Profile, word: []const u8) ?usize {
    assert(profile.directive_count <= directives_max);
    for (profile.directives[0..profile.directive_count], 0..) |name, index| {
        assert(name.len >= 1);
        if (std.mem.eql(u8, name, word)) return index + 1;
    }
    return null;
}

/// The one-byte line marker `byte` is, if any.
pub fn single_line_marker(profile: *const Profile, byte: u8) ?[]const u8 {
    assert(byte <= 0xff);
    assert(profile.line_comment_count <= markers_max);
    if (!profile.comments) return null;
    for (profile.line_comments[0..profile.line_comment_count]) |marker| {
        if (marker.len == 1 and marker[0] == byte) return marker;
    }
    return null;
}

/// The line marker that starts with `byte` and needs `len - 1` more bytes.
pub fn line_marker_starting(profile: *const Profile, byte: u8) ?[]const u8 {
    assert(byte <= 0xff);
    assert(profile.line_comment_count <= markers_max);
    if (!profile.comments) return null;
    for (profile.line_comments[0..profile.line_comment_count]) |marker| {
        if (marker.len >= 2 and marker[0] == byte) return marker;
    }
    return null;
}

/// The block-comment opener, when it starts with `byte`.
pub fn block_starting(profile: *const Profile, byte: u8) ?[]const u8 {
    assert(byte <= 0xff);
    assert(profile.block_comment == null or profile.block_comment.?.open.len >= 2);
    if (!profile.comments) return null;
    const block = profile.block_comment orelse return null;
    if (block.open[0] == byte) return block.open;
    return null;
}

/// The block-comment closer, when block comments are in force.
pub fn block_closing(profile: *const Profile) ?[]const u8 {
    assert(profile.block_comment == null or profile.block_comment.?.close.len >= 1);
    assert(profile.block_comment == null or profile.block_comment.?.open.len >= 2);
    const block = profile.block_comment orelse return null;
    return block.close;
}

/// True when a block comment nests.
pub fn block_nests(profile: *const Profile) bool {
    assert(profile.block_comment == null or profile.block_comment.?.open.len >= 2);
    assert(profile.block_comment == null or profile.block_comment.?.close.len >= 1);
    const block = profile.block_comment orelse return false;
    return block.nested;
}

test "profile: a word needs every table, and the first table names the class" {
    const one = [_]Keyword{
        .{ .text = "class", .class = .key },
        .{ .text = "int", .class = .type },
    };
    const two = [_]Keyword{
        .{ .text = "class", .class = .key },
        .{ .text = "true", .class = .ident },
    };
    var profile = Profile{};
    profile.add_table(&one);
    try std.testing.expectEqual(@as(?token_class.TokenClass, .key), keyword(&profile, "class"));
    profile.add_table(&two);
    // `int` is in one table only, so it stops being a keyword; `class` is in
    // both with the same class.
    try std.testing.expectEqual(@as(?token_class.TokenClass, null), keyword(&profile, "int"));
    try std.testing.expectEqual(@as(?token_class.TokenClass, .key), keyword(&profile, "class"));
    try std.testing.expectEqual(@as(?token_class.TokenClass, null), keyword(&profile, "true"));
    try std.testing.expectEqual(@as(?u8, null), keyword(&profile, ""));
}

test "profile: markers and directives keep first-seen order" {
    var profile = Profile{};
    profile.add_line_comment("//");
    profile.add_line_comment("--");
    profile.add_line_comment("//");
    try std.testing.expectEqual(@as(usize, 2), profile.line_comment_count);
    try std.testing.expectEqualStrings("//", single_line_marker(&profile, '/').?);
    try std.testing.expectEqualStrings("--", line_marker_starting(&profile, '-').?);
    try std.testing.expectEqual(@as(?[]const u8, null), single_line_marker(&profile, '#'));
    profile.add_directive("define");
    profile.add_directive("if");
    profile.add_directive("define");
    try std.testing.expectEqual(@as(?usize, 1), directive_code(&profile, "define"));
    try std.testing.expectEqual(@as(?usize, 2), directive_code(&profile, "if"));
    try std.testing.expectEqual(@as(?usize, null), directive_code(&profile, "endif"));
    profile.comments = false;
    try std.testing.expectEqual(@as(?[]const u8, null), single_line_marker(&profile, '/'));
}
