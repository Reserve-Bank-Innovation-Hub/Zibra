// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-binop`: a one-line expression mixing operators of
//! one precedence level without parentheses.
//!
//! The C (`src_app/binop.c`, 162 lines) counts operators by kind (`bin`,
//! `bop`, `aop`), remembers the last one seen at each of 15 C precedence
//! levels between a `=` and the end of the statement (`L[1..15]`), and then
//! reports a statement in which at least two precedence levels have more than
//! one operator at the same `()`/`[]` nesting depth — that is, `a + b / c`
//! written without the parentheses the rule wants.
//!
//! What the port keeps, because each is observable:
//!
//!   * the walk starts at the engine's cursor, not at the head (the C has no
//!     `cur = prim`);
//!   * `L[i]` is indexed by `q->round + q->bracket`, so `N`'s array bound is
//!     the C's 256; a deeper nesting would write past it in the C and the port
//!     stops there with a message instead of corrupting memory;
//!   * `++`/`--` classify by the token *before* them, and in the
//!     non-identifier case the C stores that preceding token in `L[2]`, not the
//!     operator itself;
//!   * `check_range`, `a > b` and `ptr <= cur` compare token *addresses*, which
//!     is how the C decides "before/after in the list"; the port compares
//!     `@intFromPtr`, so the answers are the C's including its null reads.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `L[32]` in the C: one slot per precedence level, 1–15 used.
const levels: usize = 32;
/// `N[256]` in the C: one counter per `round + bracket` depth.
const depths: usize = 256;
/// The highest precedence level the C examines.
const highest: usize = 16;

/// The C's globals: operator counts by kind, the statement's `=`, and the two
/// tables.
var bin: c_int = 0;
var bop: c_int = 0;
var aop: c_int = 0;
var pm: ?*token.Prim = null;
var last_at: [levels]?*token.Prim = @splat(null);
var per_depth: [depths]c_int = @splat(0);

/// One row per single-token operator: its text, precedence level and count.
const Operator = struct {
    text: []const u8,
    level: usize,
    kind: enum { bin, bop, aop },
};

/// The C's chain of `if (MATCH(x)) { …; L[n] = cur; continue; }`, as a table.
const operators = [_]Operator{
    .{ .text = "~", .level = 2, .kind = .bin },
    .{ .text = "*", .level = 3, .kind = .aop },
    .{ .text = "/", .level = 3, .kind = .aop },
    .{ .text = "%", .level = 3, .kind = .aop },
    .{ .text = "+", .level = 4, .kind = .aop },
    .{ .text = "-", .level = 4, .kind = .aop },
    .{ .text = "<<", .level = 5, .kind = .bin },
    .{ .text = ">>", .level = 5, .kind = .bin },
    .{ .text = ">", .level = 6, .kind = .bop },
    .{ .text = ">=", .level = 6, .kind = .bop },
    .{ .text = "<", .level = 6, .kind = .bop },
    .{ .text = "<=", .level = 6, .kind = .bop },
    .{ .text = "==", .level = 7, .kind = .bop },
    .{ .text = "!=", .level = 7, .kind = .bop },
    .{ .text = "&", .level = 8, .kind = .bin },
    .{ .text = "^", .level = 9, .kind = .bin },
    .{ .text = "|", .level = 10, .kind = .bin },
    .{ .text = "&&", .level = 11, .kind = .bop },
    .{ .text = "||", .level = 12, .kind = .bop },
    .{ .text = "?", .level = 13, .kind = .bop },
};

/// `cobra_main`: classify every operator, then check each statement.
pub fn run() void {
    assert(@sizeOf(?*token.Prim) == 8);
    while (token.at()) |current| : (token.next()) {
        if (token.matches("++") or token.matches("--")) {
            increments();
            continue;
        }
        if (classify(token.at().?)) continue;
        if (token.matches("=")) {
            reset();
            pm = current;
            continue;
        }
        if (pm == null) continue;
        if (!statement_ends(current)) continue;
        if ((aop + bop) != 0 and bin != 0) check();
        reset();
    }
    assert(token.at() == null);
}

/// `reset()`: forget the statement.
fn reset() void {
    assert(levels == 32);
    assert(depths == 256);
    for (&last_at) |*slot| slot.* = null;
    for (&per_depth) |*slot| slot.* = 0;
    bin = 0;
    bop = 0;
    aop = 0;
    pm = null;
}

/// The `++`/`--` branch: `aop++`, then the operator's level depends on the
/// token before it.
fn increments() void {
    assert(token.at() != null);
    assert(@offsetOf(token.Prim, "prv") == 56);
    aop += 1;
    token.prev();
    if (token.of_type("ident")) {
        token.next();
        last_at[1] = token.at();
        return;
    }
    last_at[2] = token.at();
    token.next();
}

/// The single-token operators: record the cursor at its precedence level and
/// say whether it was one of them.
fn classify(current: *token.Prim) bool {
    assert(@intFromPtr(current) != 0);
    assert(operators.len == 20);
    const text = token.text_of(current);
    for (operators) |row| {
        if (!std.mem.eql(u8, text, row.text)) continue;
        switch (row.kind) {
            .bin => bin += 1,
            .bop => bop += 1,
            .aop => aop += 1,
        }
        last_at[row.level] = current;
        return true;
    }
    return false;
}

/// `;`, `,`, or a token that dedents past the statement's `=`.
fn statement_ends(current: *const token.Prim) bool {
    assert(@intFromPtr(current) != 0);
    assert(pm != null);
    if (token.matches(";") or token.matches(",")) return true;
    const start = pm orelse return false;
    return current.round < start.round or current.curly < start.curly;
}

/// `check()`: report an unparenthesised mix inside one nesting depth.
fn check() void {
    assert(per_depth.len == depths);
    assert(last_at.len == levels);
    for (&per_depth) |*slot| slot.* = 0;
    var mixed: c_int = 0;
    var level: usize = 1;
    while (level < highest) : (level += 1) {
        const operator = last_at[level] orelse continue;
        const slot = depth_of(operator);
        per_depth[slot] += 1;
        if (per_depth[slot] > 1) mixed += 1;
    }
    if (mixed == 0) return;
    report_duplicates();
}

/// The `for (j = 1; j < 16; j++)` pass that clears one of a duplicated pair
/// when a `(`/`[` separates them.
///
/// The C keeps the first-seen operator in `a`/`aj`; a swap makes the *later*
/// one the new `a`, so the next pair is compared against it. The port keeps
/// both reassignments.
fn report_duplicates() void {
    assert(levels == 32);
    assert(pm != null);
    var a: ?*token.Prim = null;
    var aj: usize = 0;
    var level: usize = 1;
    while (level < highest) : (level += 1) {
        const candidate = last_at[level] orelse continue;
        if (per_depth[depth_of(candidate)] <= 1) continue;
        const earlier = a orelse {
            a = candidate;
            aj = level;
            continue;
        };
        var lo = earlier;
        var lo_level = aj;
        var hi = candidate;
        if (@intFromPtr(lo) > @intFromPtr(hi)) {
            lo = candidate;
            hi = earlier;
            lo_level = level;
        }
        if (!check_range(lo, hi)) last_at[lo_level] = null;
        a = lo;
        aj = lo_level;
    }
    report();
}

/// `check_range(lo, hi)`: no `(`, `)`, `[` or `]` between `lo` and `hi`.
///
/// The C compares addresses, so a null `q` is "before" `hi` and is
/// dereferenced; `die_like_c` keeps that termination.
fn check_range(lo: *token.Prim, hi: *token.Prim) bool {
    assert(@intFromPtr(lo) != 0);
    assert(@intFromPtr(hi) != 0);
    var scan = lo.nxt;
    while (true) {
        const current = scan orelse token.die_like_c();
        if (@intFromPtr(current) >= @intFromPtr(hi)) return true;
        const text = token.text_of(current);
        if (std.mem.eql(u8, text, "(") or std.mem.eql(u8, text, ")") or
            std.mem.eql(u8, text, "[") or std.mem.eql(u8, text, "]")) return false;
        scan = current.nxt;
    }
}

/// The second count pass: only a real mix of two levels is reported.
fn report() void {
    assert(per_depth.len == depths);
    assert(token.at() != null);
    var mixed: c_int = 0;
    var level: usize = 1;
    while (level < highest) : (level += 1) {
        const operator = last_at[level] orelse continue;
        if (per_depth[depth_of(operator)] > 1) mixed += 1;
    }
    if (mixed <= 1) return;
    const start = pm orelse token.die_like_c();
    _ = printf("%s:%d: ", token.base_name(), @as(c_int, token.line()) - 1);
    var scan: ?*token.Prim = start;
    const cursor = token.at() orelse token.die_like_c();
    while (scan) |current| {
        if (@intFromPtr(current) > @intFromPtr(cursor)) break;
        _ = printf("%s ", token.string(current.txt));
        scan = current.nxt;
    }
    _ = printf("\n\tprecedence (high to low):  ");
    level = 1;
    while (level < highest) : (level += 1) {
        const operator = last_at[level] orelse continue;
        if (per_depth[depth_of(operator)] > 1) {
            _ = printf("%s, ", token.string(operator.txt));
        }
    }
    _ = printf("\n");
}

/// `L[i]->round + L[i]->bracket` as an index into `per_depth`.
///
/// The C would write past `N` for a nesting depth above 255; the port states
/// the bound and refuses instead of corrupting its own tables.
fn depth_of(operator: *const token.Prim) usize {
    assert(@offsetOf(token.Prim, "round") == 38);
    assert(@offsetOf(token.Prim, "bracket") == 40);
    const sum: c_int = @as(c_int, operator.round) + @as(c_int, operator.bracket);
    if (sum < 0 or sum >= depths) @panic("binop: nesting deeper than 255 levels");
    return @intCast(sum);
}
