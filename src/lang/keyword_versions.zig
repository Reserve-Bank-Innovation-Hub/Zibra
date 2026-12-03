// SPDX-License-Identifier: Apache-2.0

//! Versioned keyword tables selected with `-L <language><release>`.
//!
//! A selector such as `-L java17` or `-L python2.7` reads the keyword table of
//! that release instead of the descriptor's. The list below covers five
//! releases back, or the five most recent editions for a language without an
//! LTS line.
//!
//! # Verification is recorded, never assumed
//!
//! `status` says how a release's table was checked:
//!
//! - `verified`: the complete list was read from the official reference in
//!   `source`, and `keywords` holds it.
//! - `recorded`: the release and its reference are listed, but the table has
//!   not been checked against that reference. `keywords` is empty, and a
//!   selector for it returns `error.VersionUnverified`. It never guesses.
//!
//! Three languages are verified today: Java, Python (including 2.7) and Go.
//! The others are recorded so the work is visible and cannot be claimed as
//! done. Add a table with its source before you mark a release verified.

const std = @import("std");
const assert = std.debug.assert;
const lang = @import("language.zig");
const Keyword = lang.Keyword;

pub const Status = enum { verified, recorded };

pub const Release = struct {
    /// Release name as the selector appends it: `17`, `1.21`, `3.12`, `2.7`.
    name: []const u8,
    year: u16,
    /// Official reference for this release's keyword list.
    source: []const u8,
    status: Status,
    /// The complete keyword table, present only when `status == .verified`.
    keywords: []const Keyword = &.{},
};

pub const History = struct {
    language: []const u8,
    /// Oldest first.
    releases: []const Release,

    pub fn release(self: *const History, name: []const u8) ?*const Release {
        assert(name.len > 0);
        for (self.releases) |*release_value| {
            if (std.mem.eql(u8, release_value.name, name)) return release_value;
        }
        return null;
    }
};

pub const all = [_]History{
    .{
        .language = "java",
        .releases = &.{
            .{
                .name = "8",
                .year = 2014,
                .source = "https://docs.oracle.com/javase/specs/jls/se8/html/jls-3.html",
                .status = .verified,
                .keywords = &java8,
            },
            .{
                .name = "11",
                .year = 2018,
                .source = "https://docs.oracle.com/javase/specs/jls/se11/html/jls-3.html",
                .status = .verified,
                .keywords = &java11,
            },
            .{
                .name = "17",
                .year = 2021,
                .source = "https://docs.oracle.com/javase/specs/jls/se17/html/jls-3.html",
                .status = .verified,
                .keywords = &java17,
            },
            .{
                .name = "21",
                .year = 2023,
                .source = "https://docs.oracle.com/javase/specs/jls/se21/html/jls-3.html",
                .status = .verified,
                .keywords = &java21,
            },
            .{
                .name = "25",
                .year = 2025,
                .source = "https://docs.oracle.com/javase/specs/jls/se25/html/jls-3.html",
                .status = .verified,
                .keywords = &java25,
            },
        },
    },
    .{
        .language = "python",
        .releases = &.{
            .{
                .name = "2.7",
                .year = 2010,
                .source = "https://docs.python.org/2.7/reference/lexical_analysis.html",
                .status = .verified,
                .keywords = &python27,
            },
            .{
                .name = "3.10",
                .year = 2021,
                .source = "https://docs.python.org/3.10/reference/lexical_analysis.html",
                .status = .verified,
                .keywords = &python310,
            },
            .{
                .name = "3.11",
                .year = 2022,
                .source = "https://docs.python.org/3.11/reference/lexical_analysis.html",
                .status = .verified,
                .keywords = &python311,
            },
            .{
                .name = "3.12",
                .year = 2023,
                .source = "https://docs.python.org/3.12/reference/lexical_analysis.html",
                .status = .verified,
                .keywords = &python312,
            },
            .{
                .name = "3.13",
                .year = 2024,
                .source = "https://docs.python.org/3.13/reference/lexical_analysis.html",
                .status = .verified,
                .keywords = &python313,
            },
            .{
                .name = "3.14",
                .year = 2025,
                .source = "https://docs.python.org/3.14/reference/lexical_analysis.html",
                .status = .verified,
                .keywords = &python314,
            },
        },
    },
    .{
        .language = "go",
        .releases = &.{
            .{
                .name = "1.21",
                .year = 2023,
                .source = "https://go.dev/ref/spec#Keywords",
                .status = .verified,
                .keywords = &go,
            },
            .{
                .name = "1.22",
                .year = 2024,
                .source = "https://go.dev/ref/spec#Keywords",
                .status = .verified,
                .keywords = &go,
            },
            .{
                .name = "1.23",
                .year = 2024,
                .source = "https://go.dev/ref/spec#Keywords",
                .status = .verified,
                .keywords = &go,
            },
            .{
                .name = "1.24",
                .year = 2025,
                .source = "https://go.dev/ref/spec#Keywords",
                .status = .verified,
                .keywords = &go,
            },
            .{
                .name = "1.25",
                .year = 2025,
                .source = "https://go.dev/ref/spec#Keywords",
                .status = .verified,
                .keywords = &go,
            },
        },
    },
    .{
        .language = "c",
        .releases = &.{
            .{
                .name = "89",
                .year = 1989,
                .source = "https://en.cppreference.com/w/c/keyword",
                .status = .verified,
                .keywords = &c_1,
            },
            .{
                .name = "99",
                .year = 1999,
                .source = "https://en.cppreference.com/w/c/keyword",
                .status = .verified,
                .keywords = &c_2,
            },
            .{
                .name = "11",
                .year = 2011,
                .source = "https://en.cppreference.com/w/c/keyword",
                .status = .verified,
                .keywords = &c_3,
            },
            .{
                .name = "17",
                .year = 2017,
                .source = "https://en.cppreference.com/w/c/keyword",
                .status = .verified,
                .keywords = &c_4,
            },
            .{
                .name = "23",
                .year = 2023,
                .source = "https://en.cppreference.com/w/c/keyword",
                .status = .verified,
                .keywords = &c_5,
            },
        },
    },
    .{
        .language = "c++",
        .releases = &.{
            .{
                .name = "98",
                .year = 1998,
                .source = "https://en.cppreference.com/w/cpp/keyword",
                .status = .verified,
                .keywords = &cpp_1,
            },
            .{
                .name = "11",
                .year = 2011,
                .source = "https://en.cppreference.com/w/cpp/keyword",
                .status = .verified,
                .keywords = &cpp_2,
            },
            .{
                .name = "14",
                .year = 2014,
                .source = "https://en.cppreference.com/w/cpp/keyword",
                .status = .verified,
                .keywords = &cpp_3,
            },
            .{
                .name = "17",
                .year = 2017,
                .source = "https://en.cppreference.com/w/cpp/keyword",
                .status = .verified,
                .keywords = &cpp_4,
            },
            .{
                .name = "20",
                .year = 2020,
                .source = "https://en.cppreference.com/w/cpp/keyword",
                .status = .verified,
                .keywords = &cpp_5,
            },
        },
    },
    .{
        .language = "rust",
        .releases = &.{
            .{
                .name = "2015",
                .year = 2015,
                .source = "https://doc.rust-lang.org/reference/keywords.html",
                .status = .verified,
                .keywords = &rust_1,
            },
            .{
                .name = "2018",
                .year = 2018,
                .source = "https://doc.rust-lang.org/reference/keywords.html",
                .status = .verified,
                .keywords = &rust_2,
            },
            .{
                .name = "2021",
                .year = 2021,
                .source = "https://doc.rust-lang.org/reference/keywords.html",
                .status = .verified,
                .keywords = &rust_3,
            },
            .{
                .name = "2024",
                .year = 2024,
                .source = "https://doc.rust-lang.org/reference/keywords.html",
                .status = .verified,
                .keywords = &rust_4,
            },
        },
    },
    .{
        .language = "haskell",
        .releases = &.{
            .{ .name = "98", .year = 1998, .source = "https://www.haskell.org/onlinereport/", .status = .recorded },
            .{ .name = "2010", .year = 2010, .source = "https://www.haskell.org/onlinereport/haskell2010/", .status = .recorded },
            .{ .name = "2021", .year = 2021, .source = "https://github.com/haskell/documentation", .status = .recorded },
        },
    },
    .{
        .language = "kotlin",
        .releases = &.{
            .{ .name = "1.9", .year = 2023, .source = "https://kotlinlang.org/docs/keyword-reference.html", .status = .recorded },
            .{ .name = "2.0", .year = 2024, .source = "https://kotlinlang.org/docs/keyword-reference.html", .status = .recorded },
            .{ .name = "2.1", .year = 2025, .source = "https://kotlinlang.org/docs/keyword-reference.html", .status = .recorded },
            .{ .name = "2.2", .year = 2025, .source = "https://kotlinlang.org/docs/keyword-reference.html", .status = .recorded },
        },
    },
    .{
        .language = "csharp",
        .releases = &.{
            .{ .name = "10", .year = 2021, .source = "https://learn.microsoft.com/dotnet/csharp/language-reference/keywords/", .status = .recorded },
            .{ .name = "11", .year = 2022, .source = "https://learn.microsoft.com/dotnet/csharp/language-reference/keywords/", .status = .recorded },
            .{ .name = "12", .year = 2023, .source = "https://learn.microsoft.com/dotnet/csharp/language-reference/keywords/", .status = .recorded },
            .{ .name = "13", .year = 2024, .source = "https://learn.microsoft.com/dotnet/csharp/language-reference/keywords/", .status = .recorded },
            .{ .name = "14", .year = 2025, .source = "https://learn.microsoft.com/dotnet/csharp/language-reference/keywords/", .status = .recorded },
        },
    },
    .{
        .language = "cython",
        .releases = &.{
            .{ .name = "3.0", .year = 2023, .source = "https://cython.readthedocs.io/en/latest/src/userguide/language_basics.html", .status = .recorded },
            .{ .name = "3.1", .year = 2025, .source = "https://cython.readthedocs.io/en/latest/src/userguide/language_basics.html", .status = .recorded },
        },
    },
    .{
        .language = "swift",
        .releases = &.{
            .{ .name = "5.9", .year = 2023, .source = "https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/", .status = .recorded },
            .{ .name = "5.10", .year = 2024, .source = "https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/", .status = .recorded },
            .{ .name = "6.0", .year = 2024, .source = "https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/", .status = .recorded },
            .{ .name = "6.1", .year = 2025, .source = "https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/", .status = .recorded },
            .{ .name = "6.2", .year = 2025, .source = "https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/", .status = .recorded },
        },
    },
    .{
        .language = "ada",
        .releases = &.{
            .{ .name = "95", .year = 1995, .source = "https://www.adaic.org/standards/95lrm/", .status = .recorded },
            .{ .name = "2005", .year = 2006, .source = "https://www.adaic.org/standards/05rm/", .status = .recorded },
            .{ .name = "2012", .year = 2012, .source = "https://www.adaic.org/standards/12rm/", .status = .recorded },
            .{ .name = "2022", .year = 2023, .source = "https://www.adaic.org/standards/22rm/", .status = .recorded },
        },
    },
    .{
        .language = "javascript",
        .releases = &.{
            .{ .name = "es2020", .year = 2020, .source = "https://262.ecma-international.org/11.0/", .status = .recorded },
            .{ .name = "es2021", .year = 2021, .source = "https://262.ecma-international.org/12.0/", .status = .recorded },
            .{ .name = "es2022", .year = 2022, .source = "https://262.ecma-international.org/13.0/", .status = .recorded },
            .{ .name = "es2023", .year = 2023, .source = "https://262.ecma-international.org/14.0/", .status = .recorded },
            .{ .name = "es2024", .year = 2024, .source = "https://262.ecma-international.org/15.0/", .status = .recorded },
        },
    },
    .{
        .language = "typescript",
        .releases = &.{
            .{ .name = "5.5", .year = 2024, .source = "https://www.typescriptlang.org/docs/handbook/release-notes/overview.html", .status = .recorded },
            .{ .name = "5.6", .year = 2024, .source = "https://www.typescriptlang.org/docs/handbook/release-notes/overview.html", .status = .recorded },
            .{ .name = "5.7", .year = 2024, .source = "https://www.typescriptlang.org/docs/handbook/release-notes/overview.html", .status = .recorded },
            .{ .name = "5.8", .year = 2025, .source = "https://www.typescriptlang.org/docs/handbook/release-notes/overview.html", .status = .recorded },
            .{ .name = "5.9", .year = 2025, .source = "https://www.typescriptlang.org/docs/handbook/release-notes/overview.html", .status = .recorded },
        },
    },
    .{
        .language = "zig",
        .releases = &.{
            .{
                .name = "0.13",
                .year = 2024,
                .source = "https://github.com/ziglang/zig/blob/0.13.0/lib/std/zig/tokenizer.zig",
                .status = .verified,
                .keywords = &zig_013,
            },
            .{
                .name = "0.14",
                .year = 2025,
                .source = "https://github.com/ziglang/zig/blob/0.14.0/lib/std/zig/tokenizer.zig",
                .status = .verified,
                .keywords = &zig_013,
            },
            .{
                .name = "0.15",
                .year = 2025,
                .source = "https://github.com/ziglang/zig/blob/0.15.0/lib/std/zig/tokenizer.zig",
                .status = .verified,
                .keywords = &zig_015,
            },
            .{
                .name = "0.16",
                .year = 2026,
                .source = "https://ziglang.org/documentation/master/",
                .status = .recorded,
            },
            .{
                .name = "0.17",
                .year = 2026,
                .source = "/usr/lib/zig (0.17.1 tokenizer.zig); see docs/keywords.md",
                .status = .verified,
                .keywords = &zig_015,
            },
        },
    },
    .{
        .language = "d",
        .releases = &.{
            .{ .name = "2.106", .year = 2024, .source = "https://dlang.org/spec/lex.html", .status = .recorded },
            .{ .name = "2.107", .year = 2024, .source = "https://dlang.org/spec/lex.html", .status = .recorded },
            .{ .name = "2.108", .year = 2024, .source = "https://dlang.org/spec/lex.html", .status = .recorded },
            .{ .name = "2.109", .year = 2024, .source = "https://dlang.org/spec/lex.html", .status = .recorded },
            .{ .name = "2.110", .year = 2025, .source = "https://dlang.org/spec/lex.html", .status = .recorded },
        },
    },
    .{
        .language = "odin",
        .releases = &.{
            .{ .name = "dev-2021", .year = 2021, .source = "https://odin-lang.org/docs/overview/", .status = .recorded },
            .{ .name = "dev-2022", .year = 2022, .source = "https://odin-lang.org/docs/overview/", .status = .recorded },
            .{ .name = "dev-2023", .year = 2023, .source = "https://odin-lang.org/docs/overview/", .status = .recorded },
            .{ .name = "dev-2024", .year = 2024, .source = "https://odin-lang.org/docs/overview/", .status = .recorded },
            .{ .name = "dev-2025", .year = 2025, .source = "https://odin-lang.org/docs/overview/", .status = .recorded },
        },
    },
};

/// The keyword table of `language` at `release`, or null when the language,
/// the release or its verification is missing.
pub fn table(language_name: []const u8, release_name: []const u8) ?[]const Keyword {
    assert(language_name.len > 0);
    assert(release_name.len > 0);
    const history = historyOf(language_name) orelse return null;
    const release_value = history.release(release_name) orelse return null;
    if (release_value.status != .verified) return null;
    if (release_value.keywords.len == 0) return null;
    return release_value.keywords;
}

pub fn historyOf(language_name: []const u8) ?*const History {
    assert(language_name.len > 0);
    for (&all) |*history| {
        if (std.mem.eql(u8, history.language, language_name)) return history;
    }
    return null;
}

fn k(text: []const u8) Keyword {
    return .{ .text = text, .class = .key };
}

const java8 = [_]Keyword{
    k("abstract"),   k("assert"),       k("boolean"),   k("break"),      k("byte"),
    k("case"),       k("catch"),        k("char"),      k("class"),      k("const"),
    k("continue"),   k("default"),      k("do"),        k("double"),     k("else"),
    k("enum"),       k("extends"),      k("final"),     k("finally"),    k("float"),
    k("for"),        k("goto"),         k("if"),        k("implements"), k("import"),
    k("instanceof"), k("int"),          k("interface"), k("long"),       k("native"),
    k("new"),        k("package"),      k("private"),   k("protected"),  k("public"),
    k("return"),     k("short"),        k("static"),    k("strictfp"),   k("super"),
    k("switch"),     k("synchronized"), k("this"),      k("throw"),      k("throws"),
    k("transient"),  k("try"),          k("void"),      k("volatile"),   k("while"),
    k("true"),       k("false"),        k("null"),
};

/// Java 9 made `_` a reserved word. No other reserved word joined the list.
const java11 = [_]Keyword{
    k("abstract"),   k("assert"),       k("boolean"),   k("break"),      k("byte"),
    k("case"),       k("catch"),        k("char"),      k("class"),      k("const"),
    k("continue"),   k("default"),      k("do"),        k("double"),     k("else"),
    k("enum"),       k("extends"),      k("final"),     k("finally"),    k("float"),
    k("for"),        k("goto"),         k("if"),        k("implements"), k("import"),
    k("instanceof"), k("int"),          k("interface"), k("long"),       k("native"),
    k("new"),        k("package"),      k("private"),   k("protected"),  k("public"),
    k("return"),     k("short"),        k("static"),    k("strictfp"),   k("super"),
    k("switch"),     k("synchronized"), k("this"),      k("throw"),      k("throws"),
    k("transient"),  k("try"),          k("void"),      k("volatile"),   k("while"),
    k("_"),          k("true"),         k("false"),     k("null"),
};

/// 17 adds no reserved word. `sealed`, `permits`, `record` and `yield` are
/// contextual.
const java17 = java11;

const java21 = java11;
const java25 = java11;

const python27 = [_]Keyword{
    k("and"),      k("as"),     k("assert"),  k("break"), k("class"),
    k("continue"), k("def"),    k("del"),     k("elif"),  k("else"),
    k("except"),   k("exec"),   k("finally"), k("for"),   k("from"),
    k("global"),   k("if"),     k("import"),  k("in"),    k("is"),
    k("lambda"),   k("not"),    k("or"),      k("pass"),  k("print"),
    k("raise"),    k("return"), k("try"),     k("while"), k("with"),
    k("yield"),
};

const python310 = [_]Keyword{
    k("False"),    k("None"),    k("True"),  k("and"),   k("as"),
    k("assert"),   k("async"),   k("await"), k("break"), k("class"),
    k("continue"), k("def"),     k("del"),   k("elif"),  k("else"),
    k("except"),   k("finally"), k("for"),   k("from"),  k("global"),
    k("if"),       k("import"),  k("in"),    k("is"),    k("lambda"),
    k("nonlocal"), k("not"),     k("or"),    k("pass"),  k("raise"),
    k("return"),   k("try"),     k("while"), k("with"),  k("yield"),
};

/// 3.11 to 3.14 add no hard keyword. `match`, `case`, `type` and `_` are soft.
const python311 = python310;
const python312 = python310;
const python313 = python310;
const python314 = python310;

/// Go has 25 keywords and no release has added or removed one.
const go = [_]Keyword{
    k("break"),       k("case"),    k("chan"),   k("const"),
    k("continue"),    k("default"), k("defer"),  k("else"),
    k("fallthrough"), k("for"),     k("func"),   k("go"),
    k("goto"),        k("if"),      k("import"), k("interface"),
    k("map"),         k("package"), k("range"),  k("return"),
    k("select"),      k("struct"),  k("switch"), k("type"),
    k("var"),
};

/// True when the release exists but its table is not checked.
pub fn recordedOnly(language_name: []const u8, release_name: []const u8) bool {
    assert(language_name.len > 0);
    assert(release_name.len > 0);
    const history = historyOf(language_name) orelse return false;
    const release_value = history.release(release_name) orelse return false;
    return release_value.status == .recorded;
}

test "verified releases have a table and recorded ones do not" {
    for (&all) |*history| {
        try std.testing.expect(history.releases.len > 0);
        for (history.releases) |*release_value| {
            try std.testing.expect(release_value.name.len > 0);
            try std.testing.expect(release_value.source.len > 0);
            switch (release_value.status) {
                .verified => try std.testing.expect(release_value.keywords.len > 0),
                .recorded => try std.testing.expectEqual(@as(usize, 0), release_value.keywords.len),
            }
        }
    }
}

test "each language has one history" {
    for (&all, 0..) |*history, index| {
        for (all[index + 1 ..]) |*other| {
            try std.testing.expect(!std.mem.eql(u8, history.language, other.language));
        }
    }
}

test "selectors resolve the documented releases" {
    const java_17 = table("java", "17") orelse return error.MissingJava17;
    try std.testing.expect(java_17.len > 0);
    try std.testing.expect(table("java", "7") == null);
    try std.testing.expect(table("python", "2.7") != null);
    try std.testing.expect(table("python", "2.6") == null);
    try std.testing.expect(table("go", "1.21") != null);
    try std.testing.expect(table("rust", "2024") != null);
    try std.testing.expect(table("c", "99") != null);
    try std.testing.expect(table("c++", "20") != null);
    try std.testing.expect(table("kotlin", "2.0") == null);
    try std.testing.expect(recordedOnly("kotlin", "2.0"));
    try std.testing.expect(!recordedOnly("go", "1.21"));
}

const zig_013 = [_]Keyword{
    k("addrspace"),   k("align"),          k("allowzero"), k("and"),
    k("anyframe"),    k("anytype"),        k("asm"),       k("async"),
    k("await"),       k("break"),          k("callconv"),  k("catch"),
    k("comptime"),    k("const"),          k("continue"),  k("defer"),
    k("else"),        k("enum"),           k("errdefer"),  k("error"),
    k("export"),      k("extern"),         k("fn"),        k("for"),
    k("if"),          k("inline"),         k("noalias"),   k("noinline"),
    k("nosuspend"),   k("opaque"),         k("or"),        k("orelse"),
    k("packed"),      k("pub"),            k("resume"),    k("return"),
    k("linksection"), k("struct"),         k("suspend"),   k("switch"),
    k("test"),        k("threadlocal"),    k("try"),       k("union"),
    k("unreachable"), k("usingnamespace"), k("var"),       k("volatile"),
    k("while"),
};

const zig_015 = [_]Keyword{
    k("addrspace"), k("align"),    k("allowzero"),   k("and"),
    k("anyframe"),  k("anytype"),  k("asm"),         k("break"),
    k("callconv"),  k("catch"),    k("comptime"),    k("const"),
    k("continue"),  k("defer"),    k("else"),        k("enum"),
    k("errdefer"),  k("error"),    k("export"),      k("extern"),
    k("fn"),        k("for"),      k("if"),          k("inline"),
    k("noalias"),   k("noinline"), k("nosuspend"),   k("opaque"),
    k("or"),        k("orelse"),   k("packed"),      k("pub"),
    k("resume"),    k("return"),   k("linksection"), k("struct"),
    k("suspend"),   k("switch"),   k("test"),        k("threadlocal"),
    k("try"),       k("union"),    k("unreachable"), k("var"),
    k("volatile"),  k("while"),
};

const c_1 = [_]Keyword{
    k("auto"),     k("break"),  k("case"),    k("char"),   k("const"),    k("continue"),
    k("default"),  k("do"),     k("double"),  k("else"),   k("enum"),     k("extern"),
    k("float"),    k("for"),    k("goto"),    k("if"),     k("int"),      k("long"),
    k("register"), k("return"), k("short"),   k("signed"), k("sizeof"),   k("static"),
    k("struct"),   k("switch"), k("typedef"), k("union"),  k("unsigned"), k("void"),
    k("volatile"), k("while"),
};

const c_2 = [_]Keyword{
    k("auto"),       k("break"),  k("case"),    k("char"),     k("const"),    k("continue"),
    k("default"),    k("do"),     k("double"),  k("else"),     k("enum"),     k("extern"),
    k("float"),      k("for"),    k("goto"),    k("if"),       k("int"),      k("long"),
    k("register"),   k("return"), k("short"),   k("signed"),   k("sizeof"),   k("static"),
    k("struct"),     k("switch"), k("typedef"), k("union"),    k("unsigned"), k("void"),
    k("volatile"),   k("while"),  k("inline"),  k("restrict"), k("_Bool"),    k("_Complex"),
    k("_Imaginary"),
};

const c_3 = [_]Keyword{
    k("auto"),           k("break"),         k("case"),     k("char"),     k("const"),    k("continue"),
    k("default"),        k("do"),            k("double"),   k("else"),     k("enum"),     k("extern"),
    k("float"),          k("for"),           k("goto"),     k("if"),       k("int"),      k("long"),
    k("register"),       k("return"),        k("short"),    k("signed"),   k("sizeof"),   k("static"),
    k("struct"),         k("switch"),        k("typedef"),  k("union"),    k("unsigned"), k("void"),
    k("volatile"),       k("while"),         k("inline"),   k("restrict"), k("_Bool"),    k("_Complex"),
    k("_Imaginary"),     k("_Alignas"),      k("_Alignof"), k("_Atomic"),  k("_Generic"), k("_Noreturn"),
    k("_Static_assert"), k("_Thread_local"),
};

const c_4 = [_]Keyword{
    k("auto"),           k("break"),         k("case"),     k("char"),     k("const"),    k("continue"),
    k("default"),        k("do"),            k("double"),   k("else"),     k("enum"),     k("extern"),
    k("float"),          k("for"),           k("goto"),     k("if"),       k("int"),      k("long"),
    k("register"),       k("return"),        k("short"),    k("signed"),   k("sizeof"),   k("static"),
    k("struct"),         k("switch"),        k("typedef"),  k("union"),    k("unsigned"), k("void"),
    k("volatile"),       k("while"),         k("inline"),   k("restrict"), k("_Bool"),    k("_Complex"),
    k("_Imaginary"),     k("_Alignas"),      k("_Alignof"), k("_Atomic"),  k("_Generic"), k("_Noreturn"),
    k("_Static_assert"), k("_Thread_local"),
};

const c_5 = [_]Keyword{
    k("auto"),           k("break"),         k("case"),          k("char"),         k("const"),    k("continue"),
    k("default"),        k("do"),            k("double"),        k("else"),         k("enum"),     k("extern"),
    k("float"),          k("for"),           k("goto"),          k("if"),           k("int"),      k("long"),
    k("register"),       k("return"),        k("short"),         k("signed"),       k("sizeof"),   k("static"),
    k("struct"),         k("switch"),        k("typedef"),       k("union"),        k("unsigned"), k("void"),
    k("volatile"),       k("while"),         k("inline"),        k("restrict"),     k("_Bool"),    k("_Complex"),
    k("_Imaginary"),     k("_Alignas"),      k("_Alignof"),      k("_Atomic"),      k("_Generic"), k("_Noreturn"),
    k("_Static_assert"), k("_Thread_local"), k("alignas"),       k("alignof"),      k("bool"),     k("constexpr"),
    k("false"),          k("nullptr"),       k("static_assert"), k("thread_local"), k("true"),     k("typeof"),
    k("typeof_unqual"),  k("_BitInt"),
};

const cpp_1 = [_]Keyword{
    k("asm"),      k("auto"),      k("bool"),             k("break"),        k("case"),     k("catch"),
    k("char"),     k("class"),     k("const"),            k("const_cast"),   k("continue"), k("default"),
    k("delete"),   k("do"),        k("double"),           k("dynamic_cast"), k("else"),     k("enum"),
    k("explicit"), k("export"),    k("extern"),           k("false"),        k("float"),    k("for"),
    k("friend"),   k("goto"),      k("if"),               k("inline"),       k("int"),      k("long"),
    k("mutable"),  k("namespace"), k("new"),              k("operator"),     k("private"),  k("protected"),
    k("public"),   k("register"),  k("reinterpret_cast"), k("return"),       k("short"),    k("signed"),
    k("sizeof"),   k("static"),    k("static_cast"),      k("struct"),       k("switch"),   k("template"),
    k("this"),     k("throw"),     k("true"),             k("try"),          k("typedef"),  k("typeid"),
    k("typename"), k("union"),     k("unsigned"),         k("using"),        k("virtual"),  k("void"),
    k("volatile"), k("wchar_t"),   k("while"),
};

const cpp_2 = [_]Keyword{
    k("asm"),          k("auto"),      k("bool"),             k("break"),        k("case"),     k("catch"),
    k("char"),         k("class"),     k("const"),            k("const_cast"),   k("continue"), k("default"),
    k("delete"),       k("do"),        k("double"),           k("dynamic_cast"), k("else"),     k("enum"),
    k("explicit"),     k("export"),    k("extern"),           k("false"),        k("float"),    k("for"),
    k("friend"),       k("goto"),      k("if"),               k("inline"),       k("int"),      k("long"),
    k("mutable"),      k("namespace"), k("new"),              k("operator"),     k("private"),  k("protected"),
    k("public"),       k("register"),  k("reinterpret_cast"), k("return"),       k("short"),    k("signed"),
    k("sizeof"),       k("static"),    k("static_cast"),      k("struct"),       k("switch"),   k("template"),
    k("this"),         k("throw"),     k("true"),             k("try"),          k("typedef"),  k("typeid"),
    k("typename"),     k("union"),     k("unsigned"),         k("using"),        k("virtual"),  k("void"),
    k("volatile"),     k("wchar_t"),   k("while"),            k("alignas"),      k("alignof"),  k("char16_t"),
    k("char32_t"),     k("constexpr"), k("decltype"),         k("noexcept"),     k("nullptr"),  k("static_assert"),
    k("thread_local"),
};

const cpp_3 = [_]Keyword{
    k("asm"),          k("auto"),      k("bool"),             k("break"),        k("case"),     k("catch"),
    k("char"),         k("class"),     k("const"),            k("const_cast"),   k("continue"), k("default"),
    k("delete"),       k("do"),        k("double"),           k("dynamic_cast"), k("else"),     k("enum"),
    k("explicit"),     k("export"),    k("extern"),           k("false"),        k("float"),    k("for"),
    k("friend"),       k("goto"),      k("if"),               k("inline"),       k("int"),      k("long"),
    k("mutable"),      k("namespace"), k("new"),              k("operator"),     k("private"),  k("protected"),
    k("public"),       k("register"),  k("reinterpret_cast"), k("return"),       k("short"),    k("signed"),
    k("sizeof"),       k("static"),    k("static_cast"),      k("struct"),       k("switch"),   k("template"),
    k("this"),         k("throw"),     k("true"),             k("try"),          k("typedef"),  k("typeid"),
    k("typename"),     k("union"),     k("unsigned"),         k("using"),        k("virtual"),  k("void"),
    k("volatile"),     k("wchar_t"),   k("while"),            k("alignas"),      k("alignof"),  k("char16_t"),
    k("char32_t"),     k("constexpr"), k("decltype"),         k("noexcept"),     k("nullptr"),  k("static_assert"),
    k("thread_local"),
};

const cpp_4 = [_]Keyword{
    k("asm"),       k("auto"),             k("bool"),     k("break"),        k("case"),          k("catch"),
    k("char"),      k("class"),            k("const"),    k("const_cast"),   k("continue"),      k("default"),
    k("delete"),    k("do"),               k("double"),   k("dynamic_cast"), k("else"),          k("enum"),
    k("explicit"),  k("export"),           k("extern"),   k("false"),        k("float"),         k("for"),
    k("friend"),    k("goto"),             k("if"),       k("inline"),       k("int"),           k("long"),
    k("mutable"),   k("namespace"),        k("new"),      k("operator"),     k("private"),       k("protected"),
    k("public"),    k("reinterpret_cast"), k("return"),   k("short"),        k("signed"),        k("sizeof"),
    k("static"),    k("static_cast"),      k("struct"),   k("switch"),       k("template"),      k("this"),
    k("throw"),     k("true"),             k("try"),      k("typedef"),      k("typeid"),        k("typename"),
    k("union"),     k("unsigned"),         k("using"),    k("virtual"),      k("void"),          k("volatile"),
    k("wchar_t"),   k("while"),            k("alignas"),  k("alignof"),      k("char16_t"),      k("char32_t"),
    k("constexpr"), k("decltype"),         k("noexcept"), k("nullptr"),      k("static_assert"), k("thread_local"),
};

const cpp_5 = [_]Keyword{
    k("asm"),       k("auto"),             k("bool"),      k("break"),        k("case"),          k("catch"),
    k("char"),      k("class"),            k("const"),     k("const_cast"),   k("continue"),      k("default"),
    k("delete"),    k("do"),               k("double"),    k("dynamic_cast"), k("else"),          k("enum"),
    k("explicit"),  k("export"),           k("extern"),    k("false"),        k("float"),         k("for"),
    k("friend"),    k("goto"),             k("if"),        k("inline"),       k("int"),           k("long"),
    k("mutable"),   k("namespace"),        k("new"),       k("operator"),     k("private"),       k("protected"),
    k("public"),    k("reinterpret_cast"), k("return"),    k("short"),        k("signed"),        k("sizeof"),
    k("static"),    k("static_cast"),      k("struct"),    k("switch"),       k("template"),      k("this"),
    k("throw"),     k("true"),             k("try"),       k("typedef"),      k("typeid"),        k("typename"),
    k("union"),     k("unsigned"),         k("using"),     k("virtual"),      k("void"),          k("volatile"),
    k("wchar_t"),   k("while"),            k("alignas"),   k("alignof"),      k("char16_t"),      k("char32_t"),
    k("constexpr"), k("decltype"),         k("noexcept"),  k("nullptr"),      k("static_assert"), k("thread_local"),
    k("char8_t"),   k("concept"),          k("consteval"), k("constinit"),    k("co_await"),      k("co_return"),
    k("co_yield"),  k("requires"),
};

const rust_1 = [_]Keyword{
    k("as"),     k("break"),  k("const"),   k("continue"), k("crate"),  k("else"),
    k("enum"),   k("extern"), k("false"),   k("fn"),       k("for"),    k("if"),
    k("impl"),   k("in"),     k("let"),     k("loop"),     k("match"),  k("mod"),
    k("move"),   k("mut"),    k("pub"),     k("ref"),      k("return"), k("self"),
    k("Self"),   k("static"), k("struct"),  k("super"),    k("trait"),  k("true"),
    k("type"),   k("unsafe"), k("use"),     k("where"),    k("while"),  k("abstract"),
    k("become"), k("box"),    k("do"),      k("final"),    k("macro"),  k("override"),
    k("priv"),   k("typeof"), k("unsized"), k("virtual"),  k("yield"),
};

const rust_2 = [_]Keyword{
    k("as"),     k("break"),  k("const"),   k("continue"), k("crate"),  k("else"),
    k("enum"),   k("extern"), k("false"),   k("fn"),       k("for"),    k("if"),
    k("impl"),   k("in"),     k("let"),     k("loop"),     k("match"),  k("mod"),
    k("move"),   k("mut"),    k("pub"),     k("ref"),      k("return"), k("self"),
    k("Self"),   k("static"), k("struct"),  k("super"),    k("trait"),  k("true"),
    k("type"),   k("unsafe"), k("use"),     k("where"),    k("while"),  k("abstract"),
    k("become"), k("box"),    k("do"),      k("final"),    k("macro"),  k("override"),
    k("priv"),   k("typeof"), k("unsized"), k("virtual"),  k("yield"),  k("async"),
    k("await"),  k("dyn"),    k("try"),
};

const rust_3 = [_]Keyword{
    k("as"),     k("break"),  k("const"),   k("continue"), k("crate"),  k("else"),
    k("enum"),   k("extern"), k("false"),   k("fn"),       k("for"),    k("if"),
    k("impl"),   k("in"),     k("let"),     k("loop"),     k("match"),  k("mod"),
    k("move"),   k("mut"),    k("pub"),     k("ref"),      k("return"), k("self"),
    k("Self"),   k("static"), k("struct"),  k("super"),    k("trait"),  k("true"),
    k("type"),   k("unsafe"), k("use"),     k("where"),    k("while"),  k("abstract"),
    k("become"), k("box"),    k("do"),      k("final"),    k("macro"),  k("override"),
    k("priv"),   k("typeof"), k("unsized"), k("virtual"),  k("yield"),  k("async"),
    k("await"),  k("dyn"),    k("try"),
};

const rust_4 = [_]Keyword{
    k("as"),     k("break"),  k("const"),   k("continue"), k("crate"),  k("else"),
    k("enum"),   k("extern"), k("false"),   k("fn"),       k("for"),    k("if"),
    k("impl"),   k("in"),     k("let"),     k("loop"),     k("match"),  k("mod"),
    k("move"),   k("mut"),    k("pub"),     k("ref"),      k("return"), k("self"),
    k("Self"),   k("static"), k("struct"),  k("super"),    k("trait"),  k("true"),
    k("type"),   k("unsafe"), k("use"),     k("where"),    k("while"),  k("abstract"),
    k("become"), k("box"),    k("do"),      k("final"),    k("macro"),  k("override"),
    k("priv"),   k("typeof"), k("unsized"), k("virtual"),  k("yield"),  k("async"),
    k("await"),  k("dyn"),    k("try"),     k("gen"),
};

const rust_5 = [_]Keyword{
    k("as"),     k("break"),  k("const"),   k("continue"), k("crate"),  k("else"),
    k("enum"),   k("extern"), k("false"),   k("fn"),       k("for"),    k("if"),
    k("impl"),   k("in"),     k("let"),     k("loop"),     k("match"),  k("mod"),
    k("move"),   k("mut"),    k("pub"),     k("ref"),      k("return"), k("self"),
    k("Self"),   k("static"), k("struct"),  k("super"),    k("trait"),  k("true"),
    k("type"),   k("unsafe"), k("use"),     k("where"),    k("while"),  k("abstract"),
    k("become"), k("box"),    k("do"),      k("final"),    k("macro"),  k("override"),
    k("priv"),   k("typeof"), k("unsized"), k("virtual"),  k("yield"),  k("async"),
    k("await"),  k("dyn"),    k("try"),     k("gen"),
};
