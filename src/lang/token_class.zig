// SPDX-License-Identifier: Apache-2.0

//! The canonical token classes emitted by Cobra.
//!
//! Every consumer -- the lexer, patterns, evaluation, analysis, `-tok` output
//! (`cobra_lib.c:3193` prints `r->typ` verbatim), rule scripts (`@const_hex`,
//! `@const_oct`, `@tag` in `reference/upstream/rules/`) -- compares token classes as
//! strings, so `text` is the only supported source of those bytes: it returns
//! exactly what the C source puts in `->typ`, and renaming an enum field can
//! never change observable output.
//!
//! # The complete emitted set, and where each class comes from
//!
//! `cobra_lex.c`, `c_name[].typ` column (lines 19-203): `key`, `type`,
//! `storage`, `specifier`, `qualifier`, `modifier`.
//!
//! `cobra_lex.c` `show2` calls: `ident` (706, 734, 1162), `oper` (903, 1129),
//! `str`/`chr` (469, 1165, 1223), `cmnt` (440, 521), and `cpp` for directive
//! and preprocessor lines (687, 948, 975, 1063, 1099).
//!
//! `cobra_lex.c` `number()` (lines 556-641) returns five numeric classes:
//!
//! ```c
//! cobra_lex.c:556  char *s = (c == '.')?"const_flt":"const_int";
//! cobra_lex.c:581              s = "const_bin";   // C++ only: 0b / 0B
//! cobra_lex.c:592              s = "const_hex";   // 0x/0X prefix
//! cobra_lex.c:599              s = (m == 1) ? "const_int" : "const_oct";
//! cobra_lex.c:623              s = "const_flt";   // fraction seen
//! cobra_lex.c:628              s = "const_flt";   // exponent seen
//! ```
//!
//! Line 599 is why `const_oct` exists: a leading `0` followed by octal digits
//! is `const_oct` unless it is the bare literal `0` (`m == 1`, still
//! `const_int`). Line 581 only fires in C++ mode (`cplusplus` guard), so
//! `const_bin` never appears in C input.
//!
//! `cobra_prep.c` HTML mode sets `tag` on tag-name tokens (lines 336, 338,
//! 348, 749, 766, 772) and reuses `cmnt` for `<!-- -->` (380).
//!
//! # Accepted but never emitted
//!
//! `if`, `else` and `elif` are kept because the approved class list names them
//! and rule/`-tok` consumers may refer to them by name, but the pinned source
//! never emits them as classes: `#if`/`#else`/`#elif`/`#endif` are emitted as
//! class `cpp` with the text `#if`, `#else`, `#elif`, `#endif`
//! (`cobra_lex.c:683-690`), and the old "emit `elif` as `else`" rewrite is
//! dead code inside `#if 0` (722-728). They are therefore accepted-but-unused
//! for `-tok` compatibility, not part of the emitted set.

const std = @import("std");
const assert = std.debug.assert;

/// One Cobra token class. Field names match the wire strings except where Zig
/// requires an escape (`type`, `if`, `else` are Zig keywords).
pub const TokenClass = enum {
    key,
    type,
    storage,
    specifier,
    qualifier,
    modifier,
    ident,
    const_int,
    const_flt,
    const_oct,
    const_bin,
    const_hex,
    str,
    chr,
    cmnt,
    oper,
    cpp,
    tag,
    /// Accepted for `-tok` compatibility; the pinned lexer never emits it.
    @"if",
    /// Accepted for `-tok` compatibility; the pinned lexer never emits it.
    @"else",
    /// Accepted for `-tok` compatibility; the pinned lexer never emits it.
    elif,

    /// The exact bytes printed for this class in `-tok`, JSON and rules.
    pub fn wire(self: TokenClass) []const u8 {
        assert(@backingInt(self) < all.len);
        return text(self);
    }

    /// True when the pinned lexer/preprocessor can actually produce this
    /// class; false only for the three accepted-but-unused names.
    pub fn emitted(self: TokenClass) bool {
        assert(@backingInt(self) < all.len);
        return switch (self) {
            .@"if", .@"else", .elif => false,
            else => true,
        };
    }
};

/// Every class, in declaration order: the emitted set first, then the three
/// accepted-but-unused names.
pub const all = std.enums.values(TokenClass);

/// The wire spelling of `class`; never allocated, never formatted.
pub fn text(class: TokenClass) []const u8 {
    assert(@backingInt(class) < all.len);
    return switch (class) {
        .key => "key",
        .type => "type",
        .storage => "storage",
        .specifier => "specifier",
        .qualifier => "qualifier",
        .modifier => "modifier",
        .ident => "ident",
        .const_int => "const_int",
        .const_flt => "const_flt",
        .const_oct => "const_oct",
        .const_bin => "const_bin",
        .const_hex => "const_hex",
        .str => "str",
        .chr => "chr",
        .cmnt => "cmnt",
        .oper => "oper",
        .cpp => "cpp",
        .tag => "tag",
        .@"if" => "if",
        .@"else" => "else",
        .elif => "elif",
    };
}

/// Inverse of `text`; null for any string that is not a class.
pub fn fromText(class: []const u8) ?TokenClass {
    assert(class.len <= std.fs.max_path_bytes);
    for (all) |candidate| {
        if (std.mem.eql(u8, text(candidate), class)) return candidate;
    }
    return null;
}

test "wire text is unique and round-trips" {
    try std.testing.expectEqual(@as(usize, 21), all.len);
    var index: usize = 0;
    while (index < all.len) : (index += 1) {
        const class = all[index];
        const wire = text(class);
        assert(wire.len > 0);
        try std.testing.expectEqualStrings(wire, class.wire());
        try std.testing.expectEqual(class, fromText(wire).?);
        for (all[index + 1 ..]) |other| {
            try std.testing.expect(!std.mem.eql(u8, wire, text(other)));
        }
    }
    try std.testing.expectEqual(@as(?TokenClass, null), fromText(""));
    try std.testing.expectEqual(@as(?TokenClass, null), fromText("Key"));
    try std.testing.expectEqual(@as(?TokenClass, null), fromText("const_Oct"));
}

test "approved class list is byte-stable" {
    const approved = [_][]const u8{
        "key",       "type",      "storage",   "specifier", "qualifier",
        "modifier",  "ident",     "const_int", "const_flt", "const_oct",
        "const_bin", "const_hex", "str",       "chr",       "cmnt",
        "oper",      "cpp",       "tag",       "if",        "else",
        "elif",
    };
    try std.testing.expectEqual(approved.len, all.len);
    for (approved, all) |wire, class| try std.testing.expectEqualStrings(wire, text(class));
}

test "numeric and html classes are modelled, not dropped" {
    // `number()` can return all five; dropping any one leaves a hole.
    try std.testing.expectEqual(TokenClass.const_int, fromText("const_int").?);
    try std.testing.expectEqual(TokenClass.const_flt, fromText("const_flt").?);
    try std.testing.expectEqual(TokenClass.const_oct, fromText("const_oct").?);
    try std.testing.expectEqual(TokenClass.const_bin, fromText("const_bin").?);
    try std.testing.expectEqual(TokenClass.const_hex, fromText("const_hex").?);
    try std.testing.expectEqual(TokenClass.tag, fromText("tag").?);
    try std.testing.expectEqualStrings("const_oct", TokenClass.const_oct.wire());
    var emitted: usize = 0;
    for (all) |class| {
        if (class.emitted()) emitted += 1;
    }
    try std.testing.expectEqual(@as(usize, 18), emitted);
    try std.testing.expect(!TokenClass.@"if".emitted());
    try std.testing.expect(!TokenClass.@"else".emitted());
    try std.testing.expect(!TokenClass.elif.emitted());
}
