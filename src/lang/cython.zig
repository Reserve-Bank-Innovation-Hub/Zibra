// SPDX-License-Identifier: Apache-2.0

//! Cython descriptor: Python syntax with C declarations and a preprocessor.
//!
//! Cython keeps Python's line comments, triple-quoted strings and `#`
//! preprocessor-style conditionals. It adds the `cdef`/`cpdef`/`cimport`
//! family, and the `DEF`/`IF`/`ELIF`/`ELSE` compile-time words. Block structure
//! again comes from indentation.
//!
//! Memory is not managed by a garbage collector when the code holds C pointers,
//! so allocation-lifetime rules apply. Ownership of Python objects needs the
//! GIL, which a token analyzer cannot prove; the advisory records that.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "cython",
    .extensions = &.{ "pyx", "pxd", "pxi" },
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "#",
    .block_comment = null,
    .strings = .{
        .delimiters = &.{ "\"", "'" },
        .triple_quotes = true,
        .interpolation = true,
    },
    .chars = null,
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_cython,
};

const keyword_table = [_]Keyword{
    .{ .text = "def", .class = .key },
    .{ .text = "del", .class = .key },
    .{ .text = "except", .class = .key },
    .{ .text = "from", .class = .key },
    .{ .text = "global", .class = .key },
    .{ .text = "lambda", .class = .key },
    .{ .text = "pass", .class = .key },
    .{ .text = "elif", .class = .key },
    .{ .text = "is", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "raise", .class = .key },
    .{ .text = "and", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "not", .class = .key },
    .{ .text = "or", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "assert", .class = .key },
    .{ .text = "finally", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "cdef", .class = .storage },
    .{ .text = "cpdef", .class = .storage },
    .{ .text = "cimport", .class = .key },
    .{ .text = "ctypedef", .class = .storage },
    .{ .text = "cinclude", .class = .key },
    .{ .text = "DEF", .class = .key },
    .{ .text = "IF", .class = .key },
    .{ .text = "ELIF", .class = .key },
    .{ .text = "ELSE", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "python-superset",
        .detail = "Cython is a Python superset with C declarations. Allocation-lifetime rules " ++
            "apply to C pointers, and Python object ownership needs the GIL.",
        .affects = &.{ ruleset.tiger_style, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("cython", language.name);
    try std.testing.expect(language.hasKeyword("cpdef"));
}
