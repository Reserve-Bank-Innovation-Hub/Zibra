// SPDX-License-Identifier: Apache-2.0

//! Focused tests for the command layer's line scanner and history.
//!
//! The library unit declares the engine's globals and `emalloc` as `extern`,
//! because in the engine build the generated copy and the hand-written heap own
//! them. This root is not linked with either, so it defines the same symbols
//! here: the five qualifier flags, the two text pointers, `verbose`, `no_match`
//! and an `emalloc` served from a fixed buffer. Nothing else is stubbed; the
//! dispatch tests live in the differential suite, where the whole engine runs.
//!
//! Tests cover the parts with real logic: `skipwhite`, `nextarg`'s qualifier
//! and escape handling, `trimline`'s comment rules, and `add_history`'s
//! duplicate suppression and links.

const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const args = @import("library/args.zig");
const history = @import("library/history.zig");
const state = @import("library/state.zig");

/// The qualifier flags the library's table points at.
pub export var inverse: c_int = 0;
pub export var inside_range: c_int = 0;
pub export var and_mode: c_int = 0;
pub export var top_only: c_int = 0;
pub export var top_up: c_int = 0;
pub export var verbose: c_int = 0;
pub export var no_match: c_int = 0;
pub export var b_cmd: [*c]u8 = null;
pub export var yytext: [*c]u8 = null;

/// Fixed heap for the history records; the tests never exhaust it.
var heap: [64 * 1024]u8 align(16) = undefined;
var heap_used: usize = 0;

/// The engine's `emalloc`, served from `heap` and zeroed like the C's.
pub export fn emalloc(size: usize, caller: c_int) ?*anyopaque {
    assert(caller >= 0);
    assert(size > 0);
    const start = (heap_used + 15) & ~@as(usize, 15);
    if (start + size > heap.len) return null;
    heap_used = start + size;
    @memset(heap[start..heap_used], 0);
    return @ptrCast(&heap[start]);
}

/// A NUL-terminated view of a C string the scanner produced.
fn str(pointer: [*c]u8) []const u8 {
    assert(pointer != null);
    return std.mem.span(@as([*:0]u8, @ptrCast(pointer)));
}

fn clear_flags() void {
    inverse = 0;
    inside_range = 0;
    and_mode = 0;
    top_only = 0;
    top_up = 0;
}

test "skipwhite stops at the first non-whitespace byte" {
    var line = "  \t\n x".*;
    const rest = args.skipwhite(&line);
    try testing.expectEqual(@as(u8, 'x'), rest[0]);
    var none = "".*;
    try testing.expectEqual(@as(u8, 0), args.skipwhite(&none)[0]);
}

test "nextarg consumes one token and returns the rest of the line" {
    clear_flags();
    // `nextarg` terminates the token it consumes (and the whitespace after it)
    // and returns a pointer to what follows. `one_command` calls it twice on
    // "mark foo bar", which leaves "mark\0foo\0bar" and the two arguments.
    var line = "mark foo bar".*;
    const after_command = args.nextarg(&line);
    try testing.expectEqualStrings("foo bar", str(after_command));
    const second = args.nextarg(after_command);
    try testing.expectEqualStrings("bar", str(second));
    try testing.expectEqualStrings("foo", str(after_command));
    const third = args.nextarg(second);
    try testing.expectEqual(@as(u8, 0), third[0]);
}

test "nextarg consumes qualifiers that follow the command" {
    clear_flags();
    var line = "mark no top foo".*;
    const rest = args.nextarg(&line);
    try testing.expectEqualStrings("foo", str(rest));
    try testing.expectEqual(@as(c_int, 1), inverse);
    try testing.expectEqual(@as(c_int, 1), top_only);
    try testing.expectEqual(@as(c_int, 0), inside_range);
    try testing.expectEqual(@as(c_int, 0), and_mode);
    try testing.expectEqual(@as(c_int, 0), top_up);
    clear_flags();
}

test "nextarg keeps a backslash-escaped space inside one argument" {
    clear_flags();
    var line = "mark a\\ b c".*;
    const after_command = args.nextarg(&line);
    try testing.expectEqualStrings("a\\ b c", str(after_command));
    const rest = args.nextarg(after_command);
    try testing.expectEqualStrings("c", str(rest));
    // The escaped space did not terminate `a\ b`; the following space did.
    try testing.expectEqualStrings("a\\ b", line[5..9]);
    try testing.expectEqual(@as(u8, 0), line[9]);
}

test "nextarg does not treat a qualifier prefix as a qualifier" {
    clear_flags();
    // "not" starts with "no" but is not followed by whitespace or the end, so
    // it stays part of the argument and no flag is set.
    var line = "mark not x".*;
    const rest = args.nextarg(&line);
    try testing.expectEqualStrings("not x", str(rest));
    try testing.expectEqual(@as(c_int, 0), inverse);
}

test "trimline strips a whitespace-preceded comment" {
    var line = "mark foo   # a comment\n".*;
    state.prog_fd = null;
    const rest = args.trimline(&line);
    try testing.expectEqualStrings("mark foo", str(rest));
}

test "trimline keeps a hash that follows a non-space" {
    var line = "mark a#b\n".*;
    state.prog_fd = null;
    const rest = args.trimline(&line);
    try testing.expectEqualStrings("mark a#b", str(rest));
}

test "trimline strips a newline even without a comment" {
    var line = "next  \n".*;
    state.prog_fd = null;
    const rest = args.trimline(&line);
    try testing.expectEqualStrings("next", str(rest));
}

test "add_history skips a repeated line and links new ones" {
    state.h_last = null;
    history.add_history("first");
    const first = state.h_last;
    try testing.expect(first != null);
    history.add_history("first");
    try testing.expect(state.h_last == first);
    history.add_history("second");
    try testing.expect(state.h_last != first);
    try testing.expectEqualStrings("second", str(state.h_last.*.s));
    try testing.expect(state.h_last.*.prv == first);
    try testing.expect(first.*.nxt == state.h_last);
    state.h_last = null;
}

test "the moved state starts at the C's initial values" {
    try testing.expectEqual(@as(c_int, 0), state.cnt);
    try testing.expectEqual(@as(c_int, 0), state.did_prep);
    try testing.expectEqual(@as(c_int, 0), state.inscript);
    try testing.expect(state.prog_fd == null);
    try testing.expect(state.scripts == null);
    try testing.expectEqual(@as(u8, 0), state.specialcase[0]);
}
