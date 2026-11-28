// SPDX-License-Identifier: Apache-2.0

//! Line and argument scanning for the command layer.
//!
//! Three helpers from `cobra_lib.c` decide where one command ends and how its
//! two arguments start:
//!
//! * `skipwhite` advances past C whitespace.
//! * `nextarg` splits off one argument in place and consumes any leading
//!   qualifier words (`no`, `ir`, `and`, `top`, `up`), setting their flags.
//! * `trimline` strips a trailing comment and a newline in place.
//!
//! The C versions of `nextarg` and `trimline` mutate the caller's buffer; the
//! replacements do the same, byte for byte, because the dispatch loop and
//! `pre_scan` pass the line they are about to interpret. `nextarg` is a loop
//! here instead of a recursive call: the C recurses once per qualifier and the
//! qualifier list is six entries, so the loop bounded by that list is exact.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// One qualifier and the flag it sets. The C keeps `inverse`, `inside_range`,
/// `and_mode`, `top_only` and `top_up` in the generated copy; this list points
/// at the same storage.
pub const Qualifier = struct {
    text: [:0]const u8,
    flag: *c_int,
};

pub const qualifiers = [_]Qualifier{
    .{ .text = "no", .flag = &abi.inverse },
    .{ .text = "ir", .flag = &abi.inside_range },
    .{ .text = "and", .flag = &abi.and_mode },
    .{ .text = "&", .flag = &abi.and_mode },
    .{ .text = "top", .flag = &abi.top_only },
    .{ .text = "up", .flag = &abi.top_up },
};

/// `skipwhite`: the first non-whitespace byte at or after `start`.
pub export fn skipwhite(start: [*c]const u8) callconv(.c) [*c]const u8 {
    assert(start != null);
    var at = start;
    while (abi.is_space(at[0])) : (at += 1) {}
    assert(@intFromPtr(at) >= @intFromPtr(start));
    return at;
}

/// `nextarg`: terminates one argument and returns the next one, in place.
///
/// A backslash escapes the following byte, so `a\ b` stays one argument. The
/// qualifier words are consumed and each one's flag is set; the C returns the
/// result of a recursive call, this repeats the scan for each qualifier.
pub export fn nextarg(input: [*c]u8) callconv(.c) [*c]u8 {
    assert(input != null);
    var at = input;
    while (true) {
        if (at[0] == 0) return at;
        while (!abi.is_space(at[0]) and at[0] != 0) : (at += 1) {
            if (at[0] == '\\' and (at + 1)[0] != 0) at += 1;
        }
        while (abi.is_space(at[0])) {
            at[0] = 0;
            at += 1;
        }
        const qualifier = take_qualifier(at);
        if (qualifier == null) {
            assert(at[0] == 0 or !abi.is_space(at[0]));
            return at;
        }
        assert(qualifier.?.flag.* == 1);
    }
}

/// Consumes one leading qualifier word by setting its flag, or returns null.
fn take_qualifier(at: [*c]u8) ?*const Qualifier {
    assert(at != null);
    for (&qualifiers) |*qualifier| {
        const name: [*c]const u8 = qualifier.text.ptr;
        const length = qualifier.text.len;
        if (abi.strncmp(at, name, length) != 0) continue;
        const after = at + length;
        if (!abi.is_space(after[0]) and after[0] != 0) continue;
        qualifier.flag.* = 1;
        assert(qualifier.flag.* == 1);
        return qualifier;
    }
    return null;
}

/// `trimline`: strips a trailing comment and newline in place, then whitespace.
///
/// A `#` counts as a comment only when it follows whitespace, so `a#b` is left
/// alone; a newline always ends the line. The C walks backwards with a pointer
/// that may step before the buffer, this walks indices instead and stops at 0.
pub export fn trimline(buffer: [*c]u8) callconv(.c) [*c]u8 {
    assert(buffer != null);
    if (@import("state.zig").prog_fd == null) {
        const comment = find_comment(buffer);
        if (comment != null) cut_line(buffer, comment.?);
    }
    const result = skipwhite(buffer);
    assert(@intFromPtr(result) >= @intFromPtr(buffer));
    return @constCast(result);
}

/// The byte `trimline` cuts from: a whitespace-preceded `#`, or a newline.
fn find_comment(buffer: [*c]u8) ?[*c]u8 {
    assert(buffer != null);
    const hash = abi.strchr(buffer, '#');
    if (hash != null and abi.order(hash, buffer) > 0 and abi.is_space((hash - 1)[0])) {
        return hash;
    }
    const last_hash = abi.strrchr(buffer, '#');
    if (last_hash != null and abi.order(last_hash, buffer) > 0 and
        abi.is_space((last_hash - 1)[0]))
    {
        return last_hash;
    }
    const newline = abi.strchr(buffer, '\n');
    if (newline != null) return newline;
    assert(abi.strchr(buffer, '#') == null or !abi.is_space((hash - 1)[0]));
    return null;
}

/// Truncates at `cut` and then removes the whitespace before it.
fn cut_line(buffer: [*c]u8, cut: [*c]u8) void {
    assert(buffer != null);
    assert(@intFromPtr(cut) >= @intFromPtr(buffer));
    var at = cut;
    while (true) {
        at[0] = 0;
        if (@intFromPtr(at) == @intFromPtr(buffer)) break;
        at -= 1;
        if (!abi.is_space(at[0])) break;
    }
}

test "the qualifier list has six entries and shares the C's flags" {
    try std.testing.expectEqual(@as(usize, 6), qualifiers.len);
    try std.testing.expect(qualifiers[0].flag == &abi.inverse);
    try std.testing.expect(qualifiers[1].flag == &abi.inside_range);
    try std.testing.expect(qualifiers[2].flag == &abi.and_mode);
    try std.testing.expect(qualifiers[3].flag == &abi.and_mode);
    try std.testing.expect(qualifiers[4].flag == &abi.top_only);
    try std.testing.expect(qualifiers[5].flag == &abi.top_up);
}
