// SPDX-License-Identifier: Apache-2.0

//! A borrowed view of the engine's per-worker token ranges.
//!
//! The translated engine stores one `TokRange` per core in a C array.  The
//! worker layer must not copy that array: each worker writes `param` in the
//! slot its callback owns, and the engine reads the same slots after the join.
//! This module gives the worker layer the smallest ABI-compatible view it
//! needs (`seq` and `param`) while the original `from`/`upto` pointers stay
//! opaque.  The view is borrowed for the duration of one `run`; it never owns
//! storage and never allocates.

const std = @import("std");
const assert = std.debug.assert;

/// The first two fields of the generated `struct_TokRange`.  The original
/// struct is `{ seq: c_int, param: c_int, from: [*c]Prim, upto: [*c]Prim }`;
/// `from`/`upto` are not read by the worker layer, so two opaque pointers keep
/// the layout identical without importing the generated type.
pub const TokRange = extern struct {
    seq: c_int,
    param: c_int,
    from: ?*anyopaque,
    upto: ?*anyopaque,
};

/// A borrowed array of token-range pointers and its length.
pub const Ranges = struct {
    items: [*c][*c]TokRange,
    len: usize,

    /// Borrows `items[0..len]`.  The caller keeps the array alive until the
    /// worker layer returns; this view never frees it.
    pub fn init(items: [*c][*c]TokRange, len: usize) Ranges {
        assert(items != null);
        assert(len > 0);
        assert(len <= 4096);
        return .{ .items = items, .len = len };
    }

    /// Returns the range at `index`; the index is the worker's own slot.
    pub fn at(ranges: *const Ranges, index: usize) *TokRange {
        assert(ranges.items != null);
        assert(index < ranges.len);
        assert(index < 4096);
        return @ptrCast(ranges.items[index]);
    }

    /// Clears every `param` before the workers start.  The original engine
    /// clears each slot before `pthread_create`; doing it here keeps the
    /// control-plane work outside the pool's critical section.
    pub fn zero_params(ranges: *const Ranges) void {
        assert(ranges.items != null);
        assert(ranges.len > 0);
        var index: usize = 0;
        while (index < ranges.len) : (index += 1) ranges.at(index).param = 0;
    }

    /// Sums `param` in submission order.  The order is the engine's, not the
    /// completion order, so the total does not depend on the schedule.
    pub fn sum_params(ranges: *const Ranges) c_int {
        assert(ranges.items != null);
        assert(ranges.len > 0);
        var total: c_int = 0;
        var index: usize = 0;
        while (index < ranges.len) : (index += 1) total += ranges.at(index).param;
        return total;
    }
};

test "the range view reads and writes the borrowed slots" {
    var slots: [2]TokRange = .{
        .{ .seq = 0, .param = 7, .from = null, .upto = null },
        .{ .seq = 1, .param = 11, .from = null, .upto = null },
    };
    var pointers: [2][*c]TokRange = .{ &slots[0], &slots[1] };
    const ranges = Ranges.init(&pointers, pointers.len);
    try std.testing.expectEqual(@as(c_int, 1), ranges.at(1).seq);
    try std.testing.expectEqual(@as(c_int, 18), ranges.sum_params());
    ranges.zero_params();
    try std.testing.expectEqual(@as(c_int, 0), ranges.sum_params());
}
