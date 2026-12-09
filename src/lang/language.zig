// SPDX-License-Identifier: Apache-2.0

//! The language descriptor: Cobra's only language-specific data.
//!
//! Cobra is already table driven per language (`c_name[]` keywords, the
//! `directive[]` preprocessor table, comment and literal syntax), and every
//! stage after lexing works on token classes rather than on C. This module is
//! that data, generalised: one `Language` value describes one language
//! completely.
//!
//! # Extension contract
//!
//! Adding a language is **one file plus one registry line**:
//!
//! 1. create `src/lang/<name>.zig` exporting `pub const language: Language`;
//! 2. add it to `all` in `src/lang/registry.zig`.
//!
//! Nothing else changes. `lex/`, `pattern/`, `eval/`, `analysis/` and
//! `output/` read descriptors and never the language name; there is no
//! per-language code path, no `switch` on `name`, and no new flag. A language
//! that needs a field this struct does not have is a design change to the
//! contract, not a descriptor: that is what keeps the promise honest.
//!
//! The contract is tested: `test "extension contract"` defines a synthetic
//! language entirely inside the test and exercises `keyword`,
//! `directiveCode` and `advisoryFor` on it.
//!
//! # Allocation
//!
//! Descriptors are compile-time constants: static slices, no allocator, no I/O,
//! no lazy initialisation. `advisoryFor` therefore returns a fixed-capacity
//! `AdvisorySet` by value (call `.slice()` for the list) instead of allocating
//! or returning a non-contiguous slice. That is the one intentional difference
//! from the plan's `[]const Advisory` sketch, and it is reported.

const std = @import("std");
const assert = std.debug.assert;
const token_class = @import("zibra_token_class");
const profile_mod = @import("zibra_profile");

pub const TokenClass = token_class.TokenClass;

/// Ruleset identifiers named by `Language.tiger_style_ruleset` and
/// `Advisory.affects`. They match the trees described in the plan
/// (`reference/rules/{main,tiger}/`).
pub const ruleset = struct {
    pub const tiger_style = "tiger_style";
    pub const tiger_style_c = "tiger_style_c";
    pub const tiger_style_cpp = "tiger_style_cpp";
    pub const tiger_style_java = "tiger_style_java";
    pub const tiger_style_python = "tiger_style_python";
    pub const tiger_style_rust = "tiger_style_rust";
    pub const tiger_style_go = "tiger_style_go";
    pub const tiger_style_kotlin = "tiger_style_kotlin";
    pub const tiger_style_csharp = "tiger_style_csharp";
    pub const tiger_style_haskell = "tiger_style_haskell";
    pub const tiger_style_cython = "tiger_style_cython";
    pub const tiger_style_swift = "tiger_style_swift";
    pub const tiger_style_d = "tiger_style_d";
    pub const tiger_style_odin = "tiger_style_odin";
    pub const tiger_style_javascript = "tiger_style_javascript";
    pub const tiger_style_typescript = "tiger_style_typescript";
    pub const tiger_style_ada = "tiger_style_ada";
    pub const cwe = "cwe";
    pub const cert_c = "cert_c";
    pub const misra = "misra";

    /// Every identifier a descriptor may use; the registry test enforces it.
    pub const all = [_][]const u8{
        tiger_style,
        tiger_style_c,
        tiger_style_cpp,
        tiger_style_java,
        tiger_style_python,
        tiger_style_rust,
        tiger_style_go,
        tiger_style_kotlin,
        tiger_style_csharp,
        tiger_style_haskell,
        tiger_style_cython,
        tiger_style_swift,
        tiger_style_d,
        tiger_style_odin,
        cwe,
        cert_c,
        misra,
        tiger_style_javascript,
        tiger_style_typescript,
        tiger_style_ada,
    };

    pub fn known(name: []const u8) bool {
        assert(name.len > 0);
        for (all) |candidate| {
            if (std.mem.eql(u8, candidate, name)) return true;
        }
        return false;
    }
};

/// One keyword: its text and the class Cobra assigns to it.
///
/// Declared in `src/lex/profile.zig` (the `zibra_profile` module) and re-exported
/// here: the lexer is a module of its own, so the descriptor tables and the
/// profile's tables must be one type, and a type has one declaration.
pub const Keyword = profile_mod.Keyword;

/// A caveat that travels with a language definition (approved additions §B).
pub const Advisory = struct {
    /// Short label shown in LSP diagnostics, MCP tool results and the web UI.
    label: []const u8,
    /// Why the caveat exists, in one sentence.
    detail: []const u8,
    /// Rulesets this caveat modifies; empty means all of them.
    affects: []const []const u8 = &.{},

    /// True when this caveat is relevant to `named`; an empty `affects` list
    /// applies everywhere.
    pub fn appliesTo(self: Advisory, named: []const u8) bool {
        assert(self.label.len > 0);
        assert(named.len <= std.fs.max_path_bytes);
        if (self.affects.len == 0) return true;
        for (self.affects) |candidate| {
            if (std.mem.eql(u8, candidate, named)) return true;
        }
        return false;
    }
};

/// The advisories relevant to one ruleset, computed without an allocator.
pub const AdvisorySet = struct {
    /// No language ships more caveats than this; `push` asserts it.
    pub const capacity = 8;

    buffer: [capacity]Advisory = undefined,
    len: usize = 0,

    /// The advisories in descriptor order.
    pub fn slice(self: *const AdvisorySet) []const Advisory {
        assert(self.len <= capacity);
        return self.buffer[0..self.len];
    }

    fn push(self: *AdvisorySet, advisory: Advisory) void {
        assert(self.len < capacity);
        self.buffer[self.len] = advisory;
        self.len += 1;
    }
};

/// A token-map override for one extension of a language.
pub const ExtensionInvocation = struct {
    /// Extension without the dot, lower-case.
    extension: []const u8,
    /// Engine token-map flag for this extension; must start with '-'.
    flag: []const u8,
};

/// Block comment delimiters; `nested` records languages where `open` inside a
/// comment starts another comment (Rust), which a flat scan gets wrong.
/// Declared in `src/lex/profile.zig` and re-exported for the same reason as
/// `Keyword`.
pub const BlockComment = profile_mod.BlockComment;

/// String literal syntax. `delimiters` holds every opening quote form the
/// language accepts; `triple_quotes` covers Python-style `"""`/`'''`;
/// `escapes` is backslash escaping; `doubled_quote_escape` covers languages
/// that write a quote inside a literal by doubling it (Ada); `interpolation`
/// marks literals that embed expressions (Python f-strings, JS templates).
pub const StringSyntax = struct {
    delimiters: []const []const u8 = &.{"\""},
    triple_quotes: bool = false,
    escapes: bool = true,
    doubled_quote_escape: bool = false,
    interpolation: bool = false,
};

/// Character literal syntax; charset languages such as Go call it a rune.
pub const CharSyntax = struct {
    delimiter: []const u8 = "'",
    escapes: bool = true,
};

/// Which member-access operators the language uses. The lexer emits them as
/// `oper` (as Cobra does); analyses use the flags to resolve members.
pub const Members = struct {
    dot: bool = false,
    arrow: bool = false,
    scope: bool = false,
};

/// A complete language definition.
pub const Language = struct {
    /// Canonical name, as selected by `-L <name>` in the registry.
    name: []const u8,
    /// Lower-case file extensions without the dot; the first one is primary.
    extensions: []const []const u8,
    /// Keyword text to class, in the order Cobra's `c_name[]` lists them:
    /// the lexer's first match wins.
    keywords: []const Keyword = &.{},
    /// Preprocessor directives in Cobra `directive[]` order. Position + 1 is
    /// the code `isdirective()` returns, so `-prune`/`-eof` keep working;
    /// empty when the language has no preprocessor.
    directives: []const []const u8 = &.{},
    line_comment: ?[]const u8 = null,
    block_comment: ?BlockComment = null,
    strings: StringSyntax = .{},
    /// Null when single quotes are not literals (Python: `'x'` is a string).
    chars: ?CharSyntax = null,
    case_sensitive: bool = true,
    members: Members = .{},
    /// Quirks surfaced next to results by every front end.
    advisories: []const Advisory = &.{},
    /// Tiger Style ruleset selected with this language; empty means none.
    tiger_style_ruleset: []const u8 = "",
    /// The engine's token-map flag, e.g. `-Java`; empty keeps the engine's
    /// default C table. It lives here so a front end never keeps its own
    /// language-to-flag table (`registry.engineFlag` is the accessor).
    engine_flag: []const u8 = "",
    /// Extensions whose token map differs from `engine_flag`, e.g. Objective-C++
    /// `.mm` needs `-C++` while `.m` keeps the C map. One table, read by every
    /// adapter, so no front end keeps its own extension list.
    extension_invocations: []const ExtensionInvocation = &.{},

    /// Class Cobra assigns to `text` in this language, if it is a keyword.
    pub fn keyword(self: *const Language, text: []const u8) ?TokenClass {
        assert(self.keywords.len <= 4096);
        for (self.keywords) |entry| {
            if (std.mem.eql(u8, entry.text, text)) return entry.class;
        }
        return null;
    }

    /// True when `text` is a keyword of this language.
    pub fn hasKeyword(self: *const Language, text: []const u8) bool {
        assert(self.keywords.len <= 4096);
        assert(text.len <= std.fs.max_path_bytes);
        return self.keyword(text) != null;
    }

    /// `isdirective()` value: 1-based position in `directives`, null if the
    /// text is not a directive of this language.
    pub fn directiveCode(self: *const Language, text: []const u8) ?usize {
        assert(self.directives.len <= 64);
        for (self.directives, 0..) |directive, index| {
            if (std.mem.eql(u8, directive, text)) return index + 1;
        }
        return null;
    }

    /// True when `extension` (with or without the leading dot) is this
    /// language's, compared case-insensitively.
    pub fn acceptsExtension(self: *const Language, extension: []const u8) bool {
        const stripped = if (std.mem.startsWith(u8, extension, "."))
            extension[1..]
        else
            extension;
        assert(extension.len <= 64);
        for (self.extensions) |candidate| {
            if (std.ascii.eqlIgnoreCase(candidate, stripped)) return true;
        }
        return false;
    }

    /// The engine token-map flag for `extension`, or the language default.
    pub fn tokenMap(self: *const Language, extension: ?[]const u8) ?[]const u8 {
        if (extension) |suffix| {
            for (self.extension_invocations) |row| {
                if (std.ascii.eqlIgnoreCase(row.extension, suffix)) return row.flag;
            }
        }
        if (self.engine_flag.len == 0) return null;
        assert(self.engine_flag[0] == '-');
        return self.engine_flag;
    }

    /// The caveats that apply to `named`, in descriptor order.
    pub fn advisoryFor(self: *const Language, named: []const u8) AdvisorySet {
        assert(self.advisories.len <= AdvisorySet.capacity);
        var set = AdvisorySet{};
        for (self.advisories) |advisory| {
            if (advisory.appliesTo(named)) set.push(advisory);
        }
        return set;
    }
};

/// Structural checks every descriptor must pass. Each descriptor's own test
/// calls it, so a new language is checked by the file that defines it, and a
/// malformed table cannot reach a front end.
pub fn validate(language: *const Language) !void {
    assert(language.extensions.len <= 32);
    try validateIdentity(language);
    try validateKeywords(language);
    try validateDirectives(language);
    try validateSyntax(language);
    try validateAdvisories(language);
}

fn validateIdentity(language: *const Language) !void {
    assert(language.name.len < 256);
    if (language.name.len == 0) return error.NameMissing;
    if (language.extensions.len == 0) return error.ExtensionsMissing;
    for (language.extensions) |extension| {
        if (extension.len == 0) return error.ExtensionEmpty;
        if (extension[0] == '.') return error.ExtensionHasDot;
        for (extension) |byte| {
            // `c++` and, later, `c#` are legitimate extension spellings.
            const plain = std.ascii.isLower(byte) or std.ascii.isDigit(byte);
            const symbolic = byte == '+' or byte == '#' or byte == '-' or byte == '_';
            if (!plain and !symbolic) return error.ExtensionNotLowercase;
        }
    }
    if (language.tiger_style_ruleset.len > 0) {
        if (!ruleset.known(language.tiger_style_ruleset)) return error.RulesetUnknown;
    }
    if (language.engine_flag.len > 0) {
        // The flag is one argv word: `-` followed by a name the engine accepts.
        if (language.engine_flag[0] != '-') return error.EngineFlagWithoutDash;
        if (language.engine_flag.len == 1) return error.EngineFlagEmpty;
        for (language.engine_flag) |byte| {
            if (std.ascii.isWhitespace(byte)) return error.EngineFlagHasWhitespace;
        }
    }
}

fn validateKeywords(language: *const Language) !void {
    assert(language.keywords.len <= 4096);
    for (language.keywords, 0..) |entry, index| {
        if (entry.text.len == 0) return error.KeywordTextEmpty;
        if (!std.unicode.utf8ValidateSlice(entry.text)) return error.KeywordNotUtf8;
        for (language.keywords[0..index]) |earlier| {
            if (std.mem.eql(u8, earlier.text, entry.text)) return error.KeywordDuplicated;
        }
        for (entry.text) |byte| {
            if (std.ascii.isWhitespace(byte)) return error.KeywordHasWhitespace;
        }
    }
}

fn validateDirectives(language: *const Language) !void {
    assert(language.directives.len <= 64);
    for (language.directives, 0..) |directive, index| {
        if (directive.len == 0) return error.DirectiveEmpty;
        if (directive[0] == '#') return error.DirectiveHasPrefix;
        for (language.directives[0..index]) |earlier| {
            if (std.mem.eql(u8, earlier, directive)) return error.DirectiveDuplicated;
        }
    }
}

fn validateSyntax(language: *const Language) !void {
    assert(language.strings.delimiters.len <= 8);
    if (language.line_comment) |marker| {
        if (marker.len == 0) return error.LineCommentEmpty;
    }
    if (language.block_comment) |block| {
        if (block.open.len == 0 or block.close.len == 0) return error.BlockCommentEmpty;
        if (std.mem.eql(u8, block.open, block.close)) return error.BlockCommentAmbiguous;
    }
    for (language.strings.delimiters) |delimiter| {
        if (delimiter.len == 0) return error.StringDelimiterEmpty;
    }
    if (language.chars) |chars| {
        if (chars.delimiter.len == 0) return error.CharDelimiterEmpty;
    }
    if (language.strings.triple_quotes and language.strings.delimiters.len == 0) {
        return error.TripleQuotesWithoutDelimiter;
    }
}

fn validateAdvisories(language: *const Language) !void {
    assert(language.advisories.len <= AdvisorySet.capacity);
    for (language.advisories, 0..) |advisory, index| {
        if (advisory.label.len == 0) return error.AdvisoryLabelEmpty;
        if (advisory.detail.len == 0) return error.AdvisoryDetailEmpty;
        for (advisory.affects) |named| {
            if (!ruleset.known(named)) return error.AdvisoryRulesetUnknown;
            if (!advisory.appliesTo(named)) return error.AdvisoryAffectsIgnored;
        }
        for (language.advisories[0..index]) |earlier| {
            if (std.mem.eql(u8, earlier.label, advisory.label)) {
                return error.AdvisoryDuplicated;
            }
        }
    }
}

test "extension contract: a synthetic language needs no code change" {
    const synthetic = Language{
        .name = "synthetic",
        .extensions = &.{ "syn", "syn2" },
        .keywords = &.{
            .{ .text = "let", .class = .key },
            .{ .text = "var", .class = .storage },
            .{ .text = "Word", .class = .type },
        },
        .directives = &.{ "define", "include" },
        .line_comment = "#",
        .block_comment = .{ .open = "<#", .close = "#>", .nested = true },
        .strings = .{ .delimiters = &.{ "\"", "'" }, .triple_quotes = true },
        .chars = null,
        .case_sensitive = false,
        .members = .{ .dot = true, .scope = true },
        .advisories = &.{
            .{
                .label = "synthetic-caveat",
                .detail = "Invented in a test to prove the contract holds.",
                .affects = &.{ruleset.tiger_style},
            },
            .{
                .label = "synthetic-global",
                .detail = "Applies to every ruleset because affects is empty.",
            },
        },
        .tiger_style_ruleset = ruleset.tiger_style,
        .engine_flag = "-Synthetic",
    };

    try std.testing.expectEqual(TokenClass.key, synthetic.keyword("let").?);
    try std.testing.expectEqual(TokenClass.storage, synthetic.keyword("var").?);
    try std.testing.expectEqual(TokenClass.type, synthetic.keyword("Word").?);
    try std.testing.expectEqual(@as(?TokenClass, null), synthetic.keyword("while"));
    try std.testing.expect(synthetic.hasKeyword("let"));
    try std.testing.expectEqual(@as(?usize, 1), synthetic.directiveCode("define"));
    try std.testing.expectEqual(@as(?usize, 2), synthetic.directiveCode("include"));
    try std.testing.expectEqual(@as(?usize, null), synthetic.directiveCode("pragma"));
    try std.testing.expect(synthetic.acceptsExtension("syn"));
    try std.testing.expect(synthetic.acceptsExtension(".SYN2"));
    try std.testing.expect(!synthetic.acceptsExtension("syn3"));
    try std.testing.expectEqualStrings("-Synthetic", synthetic.engine_flag);

    const tiger = synthetic.advisoryFor(ruleset.tiger_style);
    try std.testing.expectEqual(@as(usize, 2), tiger.slice().len);
    try std.testing.expectEqualStrings("synthetic-caveat", tiger.slice()[0].label);
    try std.testing.expectEqualStrings("synthetic-global", tiger.slice()[1].label);
    const other = synthetic.advisoryFor(ruleset.cwe);
    try std.testing.expectEqual(@as(usize, 1), other.slice().len);
    try std.testing.expectEqualStrings("synthetic-global", other.slice()[0].label);
}

test "advisory affects filtering is exact" {
    const scoped = Advisory{
        .label = "scoped",
        .detail = "Only the named rulesets.",
        .affects = &.{ ruleset.cwe, ruleset.misra },
    };
    const global_caveat = Advisory{ .label = "global", .detail = "Every ruleset." };
    try std.testing.expect(scoped.appliesTo(ruleset.cwe));
    try std.testing.expect(scoped.appliesTo(ruleset.misra));
    try std.testing.expect(!scoped.appliesTo(ruleset.tiger_style));
    try std.testing.expect(!scoped.appliesTo("cwe_1"));
    try std.testing.expect(global_caveat.appliesTo(ruleset.tiger_style_rust));
    try std.testing.expect(ruleset.known(ruleset.tiger_style_c));
    try std.testing.expect(!ruleset.known("tiger_style_cobol"));
}
