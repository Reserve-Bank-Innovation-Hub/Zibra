// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-find_stats`: how often each declared type is used,
//! by brace depth.
//!
//! The C (`src_app/find_stats.c`, 76 lines) walks the token list, skips
//! preprocessor lines and the contents of every `( … )` group, and counts a
//! `type` token that is followed (past any `*` and `__`-prefixed words) by an
//! identifier that is not a function name. The count is bucketed by the
//! declaration's brace depth (0–127) and printed with the first sample's file
//! and line.
//!
//! The C allocates one `malloc` block per new type and links it into a 128-way
//! bucket array. The port reserves one array of entries sized from the engine's
//! token count (a type can be counted at most once per token) and keeps the
//! buckets as index chains, so the report's order — bucket 0 upward, newest
//! entry first — is the C's.
//!
//! Four unchecked dereferences in the C are reproduced rather than guarded,
//! because they are reachable and their status is observable:
//!
//!   * a file that ends *inside* a preprocessor line: the token after the
//!     skipped run is null, and the C tests `cur->typ` on it;
//!   * a `type` token with no predecessor (`cur->prv->txt`);
//!   * a `type` token at the very end of the file (`q = cur->nxt` is null);
//!   * an identifier that is the last token (`q->nxt->txt`).
//!
//! The translated unit crashed on the first of these
//! (`docs/evidence/diff-find-stats-cpp-regression.status`); `die_like_c` makes
//! the port terminate on SIGSEGV exactly as the C does.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
/// The engine's token count: an upper bound on the distinct types.
extern var tnew: c_int;

/// `MAXSCOPE`: the bucket count in the C.
const scopes: usize = 128;

/// One counted type.
const Entry = extern struct {
    /// Borrowed from the token that declared it; never written.
    typ: ?[*:0]u8 = null,
    count: c_int = 0,
    sample: ?*token.Prim = null,
    /// Index of the next entry in the bucket, or `no_entry`.
    next: u32 = no_entry,
};

/// `Count *counts[128]` as indices; `no_entry` is the C's null.
const no_entry: u32 = std.math.maxInt(u32);

/// The reserved entries for this run.
var entries: [*]Entry = undefined;
var entry_count: u32 = 0;
/// The first entry of each brace-depth bucket.
var heads: [scopes]u32 = @splat(no_entry);

/// `cobra_main`: count the types, then print the table.
pub fn run() void {
    assert(@sizeOf(Entry) == 32);
    assert(@sizeOf(token.Prim) == 120);
    reserve();
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (token.of_type("cpp") and current.curly == 0) {
            skip_line(current);
            // The C tests `cur->typ` next; with the cpp line at the end of the
            // file that is a read through a null cursor.
            if (token.at() == null) token.die_like_c();
        }
        const here = token.at().?;
        if (token.matches("(") and here.jmp != null) {
            token.cur = here.jmp;
            continue;
        }
        if (!token.of_type("type")) continue;
        const previous = here.prv orelse token.die_like_c();
        if (token.is_text(previous, "extern")) continue;
        if (!declares_variable()) continue;
        count_type(here);
    }
    report();
}

/// Reserves the entry array: one per token, since each token can declare one.
fn reserve() void {
    assert(@sizeOf(Entry) == 32);
    assert(tnew >= 0);
    const tokens: usize = @intCast(tnew);
    const capacity = tokens + 1;
    const bytes = capacity * @sizeOf(Entry);
    const block = emalloc(bytes, 123) orelse @panic("find_stats: no memory for counts");
    const storage: [*]u8 = @ptrCast(block);
    @memset(storage[0..bytes], 0);
    entries = @ptrCast(@alignCast(block));
    entry_count = 0;
    for (&heads) |*head| head.* = no_entry;
}

/// The C's cpp branch: advance past every token on the directive's line.
fn skip_line(directive: *const token.Prim) void {
    assert(@intFromPtr(directive) != 0);
    assert(@offsetOf(token.Prim, "lnr") == 24);
    const line = directive.lnr;
    while (token.at()) |current| {
        if (current.lnr != line) return;
        token.next();
    }
}

/// The `q` scan: skip `*` and `__`-prefixed words, then require an identifier
/// that is not a function name.
///
/// Each null the C would read through is a `die_like_c`.
fn declares_variable() bool {
    assert(@offsetOf(token.Prim, "nxt") == 48);
    assert(token.at() != null);
    const type_token = token.at().?;
    var scan = type_token.nxt orelse token.die_like_c();
    while (true) {
        const bytes = token.text_of(scan);
        if (!std.mem.eql(u8, bytes, "*") and !std.mem.startsWith(u8, bytes, "__")) break;
        scan = scan.nxt orelse token.die_like_c();
    }
    if (!token.is_type(scan, "ident")) return false;
    const following = scan.nxt orelse token.die_like_c();
    if (token.is_text(following, "(")) return false;
    return type_token.curly >= 0 and type_token.curly < scopes;
}

/// `add_type(p)`: count `p`'s text under `p`'s brace depth.
fn count_type(which: *token.Prim) void {
    assert(@intFromPtr(which) != 0);
    const depth: usize = @intCast(which.curly);
    assert(depth < scopes);
    const text = token.text_of(which);
    var index = heads[depth];
    while (index != no_entry) : (index = entries[index].next) {
        const known = entries[index].typ orelse break;
        if (std.mem.eql(u8, std.mem.span(known), text)) {
            entries[index].count += 1;
            return;
        }
    }
    if (entry_count >= reserved_entries()) @panic("find_stats: count table full");
    entries[entry_count] = .{
        .typ = @constCast(which.txt),
        .count = 1,
        .sample = which,
        .next = heads[depth],
    };
    heads[depth] = entry_count;
    entry_count += 1;
}

/// The capacity `reserve` allocated.
fn reserved_entries() u32 {
    assert(tnew >= 0);
    assert(@sizeOf(u32) == 4);
    return @intCast(@as(usize, @intCast(tnew)) + 1);
}

/// `report()`: the header, then each bucket from 0 up, newest entry first.
fn report() void {
    assert(heads.len == scopes);
    assert(entry_count <= reserved_entries());
    _ = printf("scope\ttype\tcnt\tsample ref\n");
    var depth: usize = 0;
    while (depth < scopes) : (depth += 1) {
        var index = heads[depth];
        while (index != no_entry) : (index = entries[index].next) {
            print_entry(depth, &entries[index]);
        }
    }
}

/// One `printf(" %3d\t%s\t%3d\t%s:%d\n", …)` line of the report.
fn print_entry(depth: usize, entry: *const Entry) void {
    assert(depth < scopes);
    assert(entry.sample != null);
    const sample = entry.sample.?;
    _ = printf("%3d\t%s\t%3d\t%s:%d\n", @as(c_int, @intCast(depth)), //
        token.string(entry.typ), @as(c_int, entry.count), //
        token.string(sample.fnm), @as(c_int, sample.lnr));
}
