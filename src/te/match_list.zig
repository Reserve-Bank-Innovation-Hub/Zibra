// SPDX-License-Identifier: Apache-2.0

//! The match list and the binding clones the pattern commands build.
//!
//! A `Match` is the engine's record of one accepted text range. The C keeps two
//! lists, `matches` and `old_matches`, and returns records to the engine with
//! `put_match`. The port keeps the same ownership: the engine owns the records,
//! this unit only links and unlinks them.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// `NEW_M` and `OLD_M` in the C's `cobra_fe.h`.
pub const new_m: c_int = 0;
pub const old_m: c_int = 1;

/// Empties the new or old match list. Exported to C.
pub export fn clr_matches(which: c_int) void {
    assert(which == new_m or which == old_m);
    var current = if (which == new_m) abi.matches else abi.old_matches;
    while (current != null) {
        const next = current.*.nxt;
        abi.put_match(current);
        current = next;
    }
    if (which == new_m) {
        abi.matches = null;
    } else {
        abi.old_matches = null;
    }
}

/// Returns the next record after handing `record` back to the engine. The C's
/// `free_m`; the caller must not use `record` afterwards.
pub fn free_m(record: [*c]abi.Match) [*c]abi.Match {
    assert(record != null);
    const next = record.*.nxt;
    abi.put_match(record);
    return next;
}

/// Copies a binding chain, reversing its order the way the C does. The new
/// records come from the engine's bound pool and are owned by the caller.
pub fn clone_bound(binding: [*c]abi.Bound) [*c]abi.Bound {
    assert(binding == null or @intFromPtr(binding) != 0);
    var cloned: [*c]abi.Bound = null;
    var current = binding;
    while (current != null) {
        const fresh = abi.get_bound();
        fresh.*.bdef = current.*.bdef;
        fresh.*.ref = current.*.ref;
        fresh.*.aref = current.*.aref;
        fresh.*.nxt = cloned;
        cloned = fresh;
        current = current.*.nxt;
    }
    return cloned;
}

/// Turns each match into marks on the token list. The C's `matches2marks`.
pub fn matches2marks(doclear: c_int) c_int {
    assert(doclear == 0 or doclear == 1);
    assert(abi.matches == null or @intFromPtr(abi.matches) != 0);
    var count: c_int = 0;
    var record: ?*abi.Match = abi.matches;
    while (record) |entry| {
        const token = entry.*.from;
        if (token) |first| {
            first.*.bound = entry.*.upto;
            if (first.*.mark == 0) count += 1;
            first.*.mark |= 2;
            var cursor: ?*abi.Prim = first;
            while (cursor) |current| {
                if (current.*.mark == 0) count += 1;
                current.*.mark |= 1;
                if (current == entry.*.upto) {
                    current.*.mark |= 8;
                    break;
                }
                cursor = current.*.nxt;
            }
        }
        record = entry.*.nxt;
    }
    if (doclear != 0) clr_matches(new_m);
    return count;
}
