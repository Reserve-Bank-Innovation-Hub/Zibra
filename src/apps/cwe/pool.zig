// SPDX-License-Identifier: Apache-2.0

//! The fixed arena the CWE rules allocate their list records from.
//!
//! `c_util.c` called `hmalloc` — a per-core engine heap — for every `TrackVar`,
//! `Lnrs` and result record, so a rule could grow until the heap ran out and
//! the process printed `out of memory` and exited 1. A Tiger Style checker may
//! not allocate while it works, so the records come from one arena reserved
//! once, before the first rule runs, and sized from the token count.
//!
//! One arena, not one per core as the C had, and no lock: the bump cursor is an
//! atomic, so a worker reserves its bytes and the next worker reserves the ones
//! after them, with no waiting and no order that any report can observe. The C
//! passed a per-core heap index to `hmalloc` and a *different* index to its
//! lock, and some rules passed a constant (`cwe_134`, `cwe_120_1` and
//! `cwe_120_3` all allocate in core 0's heap from every core). Two workers then
//! bumped one heap without holding the same lock: with `-N2` and two input
//! files the C prints `error: double lock by 0, caller 10` and dies on
//! `assert(lock_held != ix)` (measured, `docs/apps.md`). One region cannot take
//! that path, and where the C did not abort, its per-core split had no effect
//! on the report, which only reads the lists.
//!
//! Capacity: `bytes_per_token` bytes per token of the whole list plus `slack`
//! per core. Every record a rule allocates is tied to one token — at most six
//! lists hold a record for the same token in one rule (`cwe_120`'s call lists,
//! `cwe_119_2`'s two) — so six 32-byte records per token covers the maximum a
//! rule can ask for. Exhaustion cannot be silent and cannot corrupt: `alloc`
//! panics with the rule name and the capacity, and the measured peak on the
//! repository's sources is in `docs/apps.md`. The C would instead have grown
//! its heap, so this is the one input-dependent behaviour the port adds; it is
//! a capacity limit, never a different answer on the same input.
//!
//! `begin` resets the arena at the start of every rule. Records of the previous
//! rule are dead at that point (each rule builds its lists from scratch and
//! reports before the next rule starts), so nothing is overwritten while it is
//! still referenced.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// The largest core count the arena accounts for, `constants.core_count_max`.
pub const cores_max: usize = 1024;

/// Bytes of arena per token; see the header for the bound.
pub const bytes_per_token: usize = 192;

/// Fixed slack per core, for the rules that allocate before they scan.
pub const slack_bytes: usize = 4096;

var base: ?[*]u8 = null;
/// The bump cursor: the number of bytes handed out in this rule.
var used: std.atomic.Value(usize) = .init(0);
var capacity: usize = 0;
var reserved: bool = false;
/// The rule that is running, for the exhaustion message.
var current_rule: []const u8 = "none";

/// Reserves the arena once. Returns false when the engine's heap refuses,
/// which the caller reports as a failure to start.
pub fn reserve() bool {
    assert(!reserved);
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= cores_max);
    const tokens: usize = @intCast(@max(abi.count, 0));
    const cores: usize = @intCast(abi.Ncore);
    capacity = tokens * bytes_per_token + cores * slack_bytes;
    const raw = abi.emalloc(capacity, 31) orelse return false;
    base = @ptrCast(raw);
    used.store(0, .monotonic);
    reserved = true;
    return true;
}

/// Starts one rule: a new allocation epoch and the name used in messages.
pub fn begin(rule: []const u8) void {
    assert(rule.len > 0);
    assert(reserved);
    current_rule = rule;
    used.store(0, .monotonic);
}

/// `size` bytes, or a panic naming the rule.
///
/// Every record is a multiple of eight bytes with an alignment of eight or
/// less, so recording a whole number of them keeps the cursor aligned for the
/// next one and no per-allocation rounding is needed.
fn alloc(size: usize, alignment: usize) [*]u8 {
    assert(size > 0);
    assert(size % 8 == 0);
    assert(alignment > 0 and alignment <= 8);
    assert(reserved);
    const start = used.fetchAdd(size, .monotonic);
    if (start + size > capacity) exhausted();
    const origin = base orelse @panic("cwe: pool used before it was reserved");
    return origin + start;
}

/// Reports an arena that ran out, naming the rule and the capacity.
fn exhausted() noreturn {
    assert(abi.stderr() != null);
    assert(capacity > 0);
    _ = abi.fprintf(
        abi.stderr(),
        "cwe: %s: pool exhausted (capacity %zu bytes)\n",
        current_rule.ptr,
        capacity,
    );
    abi.exit(1);
}

/// A `TrackVar` record. Uninitialised: the caller writes it whole.
pub fn new_var() *abi.TrackVar {
    assert(@sizeOf(abi.TrackVar) == 32);
    const raw = alloc(@sizeOf(abi.TrackVar), @alignOf(abi.TrackVar));
    return @ptrCast(@alignCast(raw));
}

/// An `Lnrs` record. Uninitialised: the caller writes it whole.
pub fn new_line() *abi.Lnrs {
    assert(@sizeOf(abi.Lnrs) == 24);
    const raw = alloc(@sizeOf(abi.Lnrs), @alignOf(abi.Lnrs));
    return @ptrCast(@alignCast(raw));
}

/// Any other record type (`cwe_170` values, `cwe_197` pointers, ...).
pub fn new(comptime T: type) *T {
    assert(@sizeOf(T) > 0);
    assert(@alignOf(T) <= 16);
    const alignment = @alignOf(T);
    const raw = alloc(@sizeOf(T), alignment);
    return @ptrCast(@alignCast(raw));
}

/// Bytes used so far in the current rule (for the evidence table).
pub fn used_bytes() usize {
    assert(@sizeOf(usize) == 8);
    assert(reserved);
    return used.load(.monotonic);
}
