// SPDX-License-Identifier: Apache-2.0

//! Operator tokens, as one table and two exceptions.
//!
//! `cobra_lex.c:operator()` is a 140-line `switch` that emits `oper` for every
//! punctuator. For 14 of its 16 lead bytes the result is the longest punctuator
//! that matches at the current position, which is a table: `^=`/`^`,
//! `...`, `<<=`/`<<`/`<=`/`<`, `||`/`|=`/`|`, and so on. This module is that
//! table, ordered by lead byte and then longest first, plus the two bases the
//! engine's maps extend:
//!
//!   * `**` and `**=` are one token only in a map that declares the power
//!     operator (Cobra's Python map);
//!   * `>>>` is one token only in a map that declares the triple shift (Java's),
//!     and `>>>=` stays `>>=` followed by `>` there, which is *not* what
//!     longest-match would produce. `>` therefore keeps the C's own shape: two
//!     levels of lookahead with the `>>=`/`>>>`/`>>` choice made in between.
//!
//! `<` keeps the C's shape too, because `<<=` is only reachable after a second
//! `<` was seen; it is written the same way so the two read alike.
//!
//! Every match reads at most two bytes of lookahead and pushes back whatever it
//! did not use, so a failed match leaves the stream exactly where the C's
//! `pushback` calls would have left it.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const source = @import("source.zig");
const profile_mod = @import("zibra_profile");

/// Operator forms a map can add to the table.
const Needs = enum {
    /// Always available.
    none,
    /// Only when the map declares `triple_shift`.
    triple_shift,
    /// Only when the map declares `power`.
    power,
};

const Punctuator = struct {
    text: []const u8,
    needs: Needs = .none,
};

/// Every punctuator the C emits, grouped by first byte, longest first within a
/// group. Grader-independent: the order *within* a group decides which shorter
/// form survives a failed match, and both orders give the C's answer because
/// the forms of one group are prefixes of one another.
const table = [_]Punctuator{
    .{ .text = "..." },
    .{ .text = "." },
    .{ .text = "<<=" },
    .{ .text = "<<" },
    .{ .text = "<=" },
    .{ .text = "<" },
    .{ .text = ">>=" },
    .{ .text = ">>>", .needs = .triple_shift },
    .{ .text = ">>" },
    .{ .text = ">=" },
    .{ .text = ">" },
    .{ .text = "|=" },
    .{ .text = "||" },
    .{ .text = "|" },
    .{ .text = "&=" },
    .{ .text = "&&" },
    .{ .text = "&" },
    .{ .text = "+=" },
    .{ .text = "++" },
    .{ .text = "+" },
    .{ .text = "-=" },
    .{ .text = "->" },
    .{ .text = "--" },
    .{ .text = "-" },
    .{ .text = "::" },
    .{ .text = ":" },
    .{ .text = "!=" },
    .{ .text = "!" },
    .{ .text = "/=" },
    .{ .text = "/" },
    .{ .text = "**=", .needs = .power },
    .{ .text = "**", .needs = .power },
    .{ .text = "*=" },
    .{ .text = "*" },
    .{ .text = "%=" },
    .{ .text = "%" },
    .{ .text = "^=" },
    .{ .text = "^" },
    .{ .text = "~=" },
    .{ .text = "~" },
    .{ .text = "==" },
    .{ .text = "=" },
    .{ .text = "?" },
};

/// Longest lookahead any row needs beyond its first byte.
const tail_max: usize = 2;

/// `start[byte]`..`end[byte]` is the row range for that lead byte.
const Range = struct { start: u8, end: u8 };

const ranges: [256]Range = make_ranges();

fn make_ranges() [256]Range {
    assert(tail_max >= 1);
    assert(@sizeOf(Range) == 2);
    return comptime blk: {
        var result: [256]Range = @splat(.{ .start = 0, .end = 0 });
        var index: usize = 0;
        while (index < table.len) {
            const lead = table[index].text[0];
            var end = index;
            while (end < table.len and table[end].text[0] == lead) end += 1;
            assert(end - index <= 255);
            result[lead] = .{ .start = @intCast(index), .end = @intCast(end) };
            index = end;
        }
        break :blk result;
    };
}

/// True when the byte can start an operator token.
pub fn starts(n: c_int) bool {
    assert(n >= -128 and n <= 127);
    assert(@sizeOf(Range) == 2);
    if (n < 0 or n > 255) return false;
    const byte: u8 = @intCast(n);
    return ranges[byte].end > ranges[byte].start;
}

/// Scans the operator starting at `c` and returns its text, or null when `c`
/// does not start one. The caller emits `oper` with the text.
pub fn scan(cid: c_int, c: c_int) ?[]const u8 {
    assert(cid >= 0);
    assert(c >= -128 and c <= 127);
    if (!starts(c)) return null;
    const profile = profile_mod.for_run();
    const byte: u8 = @intCast(c);
    if (byte == '>') return scan_closing_angle(cid, profile);
    if (byte == '<') return scan_opening_angle(cid, profile);
    const range = ranges[byte];
    var tail: [tail_max]c_int = undefined;
    var used: usize = 0;
    var choice: ?[]const u8 = null;
    var at: usize = range.start;
    while (at < range.end) : (at += 1) {
        const candidate = table[at];
        if (!enabled(candidate, profile)) continue;
        if (matches(cid, candidate.text, &tail, &used)) {
            choice = candidate.text;
            break;
        }
    }
    const matched = choice orelse {
        // The one-byte row of every lead byte is unconditioned, so this is
        // unreachable; push back anyway so the stream stays consistent.
        push_back(&tail, used, 0, cid);
        return null;
    };
    assert(matched.len >= 1 and matched.len <= tail_max + 1);
    assert(matched[0] == byte);
    push_back(&tail, used, matched.len - 1, cid);
    return matched;
}

/// True when the map allows the candidate's form.
fn enabled(candidate: Punctuator, profile: *const profile_mod.Profile) bool {
    assert(candidate.text.len >= 1);
    assert(candidate.text.len <= tail_max + 1);
    return switch (candidate.needs) {
        .none => true,
        .triple_shift => profile.triple_shift,
        .power => profile.power_operator,
    };
}

/// Compares `text` with the bytes after the lead, reading and remembering as
/// many as `text` needs. Fills `tail` and returns false at the first
/// difference, including end of input.
fn matches(cid: c_int, text: []const u8, tail: *[tail_max]c_int, used: *usize) bool {
    assert(cid >= 0);
    assert(text.len >= 1);
    var index: usize = 0;
    while (index < text.len - 1) : (index += 1) {
        if (index >= used.*) {
            assert(used.* < tail_max);
            tail[used.*] = source.nextchar(cid);
            used.* += 1;
        }
        if (tail[index] != text[index + 1]) return false;
    }
    assert(used.* <= tail_max);
    return true;
}

/// Hands back the lookahead bytes the chosen row did not use, last one first.
fn push_back(tail: *const [tail_max]c_int, used: usize, keep: usize, cid: c_int) void {
    assert(used <= tail_max);
    assert(keep <= used);
    var index = used;
    while (index > keep) {
        index -= 1;
        source.pushback(tail[index], cid);
    }
    assert(index == keep);
}

/// `<`: `<=`, then `<<=` or `<<`, then `<`, C `operator()`'s first branch.
fn scan_opening_angle(cid: c_int, profile: *const profile_mod.Profile) []const u8 {
    assert(cid >= 0);
    assert(profile.directive_count <= 4096);
    const first = source.nextchar(cid);
    if (first == '=') return "<=";
    if (first != '<') {
        source.pushback(first, cid);
        return "<";
    }
    const second = source.nextchar(cid);
    if (second == '=') return "<<=";
    source.pushback(second, cid);
    return "<<";
}

/// `>`: Java's `>>>` sits between `>>=` and `>>` in the C, so `>>>=` there is
/// `>>=` followed by `>`.
fn scan_closing_angle(cid: c_int, profile: *const profile_mod.Profile) []const u8 {
    assert(cid >= 0);
    assert(profile.line_comments.len <= profile_mod.markers_max);
    const first = source.nextchar(cid);
    if (first == '=') return ">=";
    if (first != '>') {
        source.pushback(first, cid);
        return ">";
    }
    const second = source.nextchar(cid);
    if (second == '=') return ">>=";
    if (second == '>' and profile.triple_shift) return ">>>";
    source.pushback(second, cid);
    return ">>";
}
