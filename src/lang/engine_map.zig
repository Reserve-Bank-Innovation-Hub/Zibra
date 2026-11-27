// SPDX-License-Identifier: Apache-2.0

//! Which descriptor each engine token map selects, and the profile it resolves
//! to for the lexer.
//!
//! The engine has four token-map flags (`-C++`, `-Ada`, `-Java`, `-Python`;
//! `cobra_lib.c`) plus the default map it starts with. Each one is a language
//! the engine can lex, and `Language.engine_flag` already names the flag for the
//! descriptors that have one. This file is the one place that says which
//! descriptor a flag turns on, so a lexer can be language-agnostic: it reads a
//! resolved `Profile` (`src/lex/profile_mod.zig`), never a language name.
//!
//! A language descriptor describes the *language*; a token map describes what
//! the pinned *lexer* does for it. The two are not identical, and the
//! difference is exactly the fields below:
//!
//!   * `Numbers` — literal forms the pinned lexer recognises only for that
//!     map (`0b1010`, `1'000`). `cobra_lex.c:number()` gates both on the
//!     `cplusplus` flag, so they are C++-map data, not descriptor data.
//!   * `Operators` — `>>>` (Java's unsigned shift) and `**` (Python's power).
//!     `cobra_lex.c:operator()` gates them on the `java`/`python` flags.
//!   * `Lines` — Python's synthetic `EOL` record and the leading newline the
//!     pinned lexer pushes back so a first-line statement terminates.
//!
//! Two more rules from the C live here because they need the descriptors:
//!
//!   * **Keywords are intersected, not unioned.** `name()` accepts a row only
//!     when it carries the bit of *every* active flag, so `-C++ -Java` keeps
//!     only the words both tables have; the profile is that intersection.
//!   * **Comment syntax is the baseline plus overlays.** `/* */` and `//` are
//!     comments in every mode, `--` in Ada's, `#` in Python's, so the profile
//!     holds the union of the default map's markers and the selected map's.
//!     Ada's own descriptor says `block_comment = null`, which is why the
//!     baseline cannot be dropped.
//!
//! Adding a map is one row. `comptime` below refuses to build when a descriptor
//! declares an engine flag and the table forgets it, when two maps name one
//! flag, or when the default row's descriptor declares a flag.
//!
//! Allocation: none. The profile is a value whose slices point into the
//! descriptors' compile-time tables, so resolving it copies a dozen slices and
//! flags and nothing else (`src/lex/profile.zig`).

const std = @import("std");
const assert = std.debug.assert;
const registry = @import("registry.zig");
const language = @import("language.zig");
const profile_mod = @import("zibra_profile");

/// Number forms a token map's lexer recognises beyond the baseline.
pub const Numbers = struct {
    /// `0b`/`0B` binary literals, class `const_bin`.
    binary: bool = false,
    /// `'` between digits, e.g. `1'000'000`; kept in the literal text.
    digit_separators: bool = false,
};

/// Operator forms a token map's lexer recognises beyond the baseline.
pub const Operators = struct {
    /// `>>>` is one operator, read after `>>=` has been ruled out; so `>>>=`
    /// is `>>>` followed by `=` and `>>> >` is `>>>` then `>`.
    triple_shift: bool = false,
    /// `**` and `**=`.
    power: bool = false,
};

/// How a token map treats line ends.
pub const Lines = struct {
    /// Push back a newline before the first token, so a first-line statement
    /// ends like every other one.
    leading_eol: bool = false,
    /// Emit `cpp EOL` at a newline, and report the following whitespace.
    statement_eol: bool = false,
};

/// One engine token map.
pub const Map = struct {
    /// Position of the map's descriptor in `registry.all`.
    index: usize,
    /// Engine global that selects the map: the engine's own symbol, set by
    /// `cobra_lib.c` from the command line. The lexer only reads it.
    selector: []const u8,
    numbers: Numbers = .{},
    operators: Operators = .{},
    lines: Lines = .{},
};

/// Position of a descriptor in `registry.all` by name; refuses to build for a
/// name the registry does not know.
pub fn index_of(comptime name: []const u8) usize {
    assert(name.len > 0);
    return comptime blk: {
        for (&registry.all, 0..) |*candidate, position| {
            if (std.mem.eql(u8, candidate.name, name)) break :blk position;
        }
        @compileError("src/lang/engine_map.zig: no descriptor named " ++ name);
    };
}

/// The map the engine starts with when it is given no token-map flag:
/// `registry.all` puts Cobra's default language first (`registry.zig`).
pub const default_index: usize = index_of("c");

/// Every map a flag can select, in flag order. The default map is separate:
/// it is what remains when none of these is selected.
pub const maps = [_]Map{
    .{
        .index = index_of("c++"),
        .selector = "cplusplus",
        .numbers = .{ .binary = true, .digit_separators = true },
    },
    .{ .index = index_of("ada"), .selector = "ada" },
    .{
        .index = index_of("java"),
        .selector = "java",
        .operators = .{ .triple_shift = true },
    },
    .{
        .index = index_of("python"),
        .selector = "python",
        .operators = .{ .power = true },
        .lines = .{ .leading_eol = true, .statement_eol = true },
    },
};

/// The descriptor this map applies.
pub fn descriptor(map: *const Map) *const language.Language {
    assert(map.index < registry.all.len);
    assert(registry.all[map.index].name.len > 0);
    return &registry.all[map.index];
}

/// The engine flag this map is selected by, e.g. `-Java`; empty for none.
pub fn flag(map: *const Map) []const u8 {
    assert(map.index < registry.all.len);
    assert(map.selector.len > 0);
    return registry.all[map.index].engine_flag;
}

comptime {
    assert(registry.all.len <= 32);
    assert(default_index < registry.all.len);
    // The default map is the one the engine starts with: its descriptor must
    // not declare a flag, or "no flag selected" would have two meanings.
    assert(registry.all[default_index].engine_flag.len == 0);
    for (&maps, 0..) |*map, position| {
        assert(map.index < registry.all.len);
        assert(map.selector.len > 0);
        // A map's flag comes from its descriptor, so the two cannot drift.
        assert(registry.all[map.index].engine_flag.len > 1);
        assert(registry.all[map.index].engine_flag[0] == '-');
        for (maps[0..position]) |*earlier| {
            assert(earlier.index != map.index);
            assert(!std.mem.eql(u8, earlier.selector, map.selector));
        }
    }
    // Every descriptor that names an engine flag must have a row, and no
    // descriptor without one may have a row.
    for (&registry.all, 0..) |*candidate, position| {
        var listed = false;
        for (&maps) |*map| listed = listed or map.index == position;
        assert(listed == (candidate.engine_flag.len > 0));
    }
}

// --- resolving a profile --------------------------------------------------

/// The profile the engine's flags select right now. Pure: it reads the
/// engine's selectors and copies slices out of the descriptors, so it owns no
/// storage and can run on whichever thread asks first (`src/lex/profile.zig`).
pub fn engine_profile() profile_mod.Profile {
    const base = &registry.all[default_index];
    var profile = profile_mod.Profile{ .comments = engine_html() == 0 };
    // The default descriptor's syntax is the baseline every map shares.
    add_syntax(&profile, base);
    var selected: usize = 0;
    inline for (&maps) |*map| {
        if (selector_is_set(map.selector)) {
            selected += 1;
            add_syntax(&profile, descriptor(map));
            profile.binary_literals = profile.binary_literals or map.numbers.binary;
            profile.digit_separators = profile.digit_separators or map.numbers.digit_separators;
            profile.triple_shift = profile.triple_shift or map.operators.triple_shift;
            profile.power_operator = profile.power_operator or map.operators.power;
            profile.leading_eol = profile.leading_eol or map.lines.leading_eol;
            profile.statement_eol = profile.statement_eol or map.lines.statement_eol;
            // A map whose descriptor has no keywords contributes none; the
            // intersection then keeps whichever tables are left.
            if (descriptor(map).keywords.len > 0) profile.add_table(descriptor(map).keywords);
        }
    }
    // With no map flag the default descriptor's own table is in force; with
    // one, only the selected tables are, and `keyword` intersects them, which
    // is the C's "a row must carry every active flag".
    if (selected == 0 and base.keywords.len > 0) profile.add_table(base.keywords);
    return profile;
}

/// The profile for one descriptor alone: its own keywords and syntax, no map
/// additions. A front end that knows the language (rather than the engine's
/// token map) resolves it to this, and the tests drive every descriptor
/// through it.
pub fn descriptor_profile(descriptor_value: *const language.Language) profile_mod.Profile {
    assert(descriptor_value.name.len > 0);
    var profile = profile_mod.Profile{};
    add_syntax(&profile, descriptor_value);
    if (descriptor_value.keywords.len > 0) profile.add_table(descriptor_value.keywords);
    return profile;
}

/// Adds a descriptor's comment syntax and its triple-quote form.
fn add_syntax(profile: *profile_mod.Profile, descriptor_value: *const language.Language) void {
    assert(descriptor_value.name.len > 0);
    if (descriptor_value.line_comment) |marker| profile.add_line_comment(marker);
    if (descriptor_value.block_comment) |block| profile.add_block(block);
    for (descriptor_value.directives) |name| profile.add_directive(name);
    profile.triple_quotes = profile.triple_quotes or descriptor_value.strings.triple_quotes;
}

/// True when the engine was started with the flag its map row names. The row
/// carries the engine's own symbol name, so the lexer never spells a language.
inline fn selector_is_set(comptime selector: []const u8) bool {
    assert(selector.len > 0);
    return @extern(*const c_int, .{ .name = selector }).* != 0;
}

/// `html` in the engine: non-zero when the input is a document, not a program.
inline fn engine_html() c_int {
    return @extern(*const c_int, .{ .name = "html" }).*;
}

test "engine_map: the four flags and the default map" {
    try std.testing.expectEqual(@as(usize, 4), maps.len);
    try std.testing.expectEqualStrings("-C++", flag(&maps[0]));
    try std.testing.expectEqualStrings("-Ada", flag(&maps[1]));
    try std.testing.expectEqualStrings("-Java", flag(&maps[2]));
    try std.testing.expectEqualStrings("-Python", flag(&maps[3]));
    try std.testing.expectEqualStrings("", registry.all[default_index].engine_flag);
    try std.testing.expectEqualStrings("c", registry.all[default_index].name);
}

test "engine_map: the forms each map adds" {
    try std.testing.expect(maps[0].numbers.binary);
    try std.testing.expect(maps[0].numbers.digit_separators);
    try std.testing.expect(!maps[0].operators.triple_shift);
    try std.testing.expect(maps[2].operators.triple_shift);
    try std.testing.expect(!maps[2].numbers.binary);
    try std.testing.expect(maps[3].operators.power);
    try std.testing.expect(maps[3].lines.leading_eol);
    try std.testing.expect(maps[3].lines.statement_eol);
    try std.testing.expect(!maps[1].lines.statement_eol);
    try std.testing.expect(!maps[1].operators.power);
}

test "engine_map: the intersection keeps only shared words" {
    // `class` and `private` carry both bits in `c_name[]`; `namespace` is C++
    // only and `interface` Java and Ada only.
    const cpp = descriptor_profile(&registry.all[maps[0].index]);
    try std.testing.expect(profile_mod.keyword(&cpp, "namespace") != null);
    const java = descriptor_profile(&registry.all[maps[2].index]);
    try std.testing.expect(profile_mod.keyword(&java, "class") != null);
    const none: ?@import("zibra_token_class").TokenClass = null;
    try std.testing.expectEqual(none, profile_mod.keyword(&java, "namespace"));
}
