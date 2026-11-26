// SPDX-License-Identifier: Apache-2.0

//! The canonical token classes emitted by Cobra.
//!
//! Every consumer -- the lexer, patterns, evaluation, analysis, `-tok`, the
//! JSON writers and rule scripts -- compares token classes as strings, because
//! Cobra prints the class name itself in token dumps and rule conditions match
//! on it. `text` is therefore the only supported source of those bytes: it
//! returns exactly what `cobra_lex.c` emits through `show2` and what the
//! `c_name[].typ` column stores, so renaming an enum field can never change
//! observable output.
//!
//! Two classes in the pinned C source are deliberately *not* modelled here:
//! - `const_oct`: `number()` in `cobra_lex.c` returns it for octal ints.
//! - the `#if`/`#else`/`#elif`/`#endif` directive tokens: those are emitted as
//!   class `cpp` with a `#` prefix, never as `if`/`else`/`elif` classes.
//! `if`, `else` and `elif` remain in the enum because the approved class list
//! names them and front ends may need to refer to the directive classes by
//! name; the divergence is recorded in the language-layer report.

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
    str,
    chr,
    cmnt,
    oper,
    cpp,
    @"if",
    @"else",
    elif,

    /// The exact bytes printed for this class in `-tok`, JSON and rules.
    pub fn wire(self: TokenClass) []const u8 {
        return text(self);
    }
};

/// Every class, in the order the approved class list gives them.
pub const all = std.enums.values(TokenClass);

/// The wire spelling of `class`; never allocated, never formatted.
pub fn text(class: TokenClass) []const u8 {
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
        .str => "str",
        .chr => "chr",
        .cmnt => "cmnt",
        .oper => "oper",
        .cpp => "cpp",
        .@"if" => "if",
        .@"else" => "else",
        .elif => "elif",
    };
}

/// Inverse of `text`; null for any string Cobra never prints as a class.
pub fn fromText(class: []const u8) ?TokenClass {
    for (all) |candidate| {
        if (std.mem.eql(u8, text(candidate), class)) return candidate;
    }
    return null;
}

test "wire text is unique and round-trips" {
    try std.testing.expectEqual(@as(usize, 17), all.len);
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
}

test "approved class list is byte-stable" {
    const approved = [_][]const u8{
        "key",   "type",      "storage",   "specifier", "qualifier", "modifier",
        "ident", "const_int", "const_flt", "str",       "chr",       "cmnt",
        "oper",  "cpp",       "if",        "else",      "elif",
    };
    try std.testing.expectEqual(approved.len, all.len);
    for (approved, all) |wire, class| try std.testing.expectEqualStrings(wire, text(class));
    // Cobra also emits this one; it is not in the approved list.
    try std.testing.expectEqual(@as(?TokenClass, null), fromText("const_oct"));
}
