// SPDX-License-Identifier: Apache-2.0

//! The JSON report frame every CWE rule opens and closes.
//!
//! Each rule's report has the same three steps: walk the token list looking for
//! its own mark (printing `[` and remembering that it printed one), then walk
//! it again printing one line per marked token, then print `]`. The second walk
//! starts where the first one stopped, which is why the C let `mycur` run off
//! the end of the list in the first loop and reused it in the second.
//!
//! The plain form is `printf("%s:%d: <rule>: %s\n", fnm, lnr, json_msg)`: the
//! *full* file name the token carries, not the base name, so the line names the
//! file the same way `zibra` itself does. The JSON form is a record written by
//! the engine's `json_match`, whose `first` argument suppresses the leading
//! comma; the first record of the whole program has `first == 1`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// `if (json_format && !no_display)`: find the first marked token and print
/// `[\n`. `at` is left on that token, or null when none matches.
pub fn open_json(at: *?*abi.Prim, comptime marked: fn (*abi.Prim) bool) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(at.* == null or @intFromPtr(at.*.?) != 0);
    if (abi.json_format == 0 or abi.no_display != 0) return false;
    while (at.*) |here| : (at.* = here.nxt) {
        if (!marked(here)) continue;
        _ = abi.printf("[\n");
        return true;
    }
    return false;
}

/// `if (at_least_one) printf("\n]\n")`: the record list's closing bracket.
pub fn close_json(opened: bool) void {
    assert(abi.json_msg.len == 1024);
    // `open_json` only reports `true` after it printed a `[` in JSON form.
    assert(!opened or abi.json_format != 0);
    if (!opened) return;
    _ = abi.printf("\n]\n");
}

/// The JSON record for one token, with the rule's message.
pub fn record(rule: []const u8, at: *abi.Prim, first: *c_int) void {
    assert(rule.len > 0 and rule.len < 32);
    assert(@intFromPtr(at) != 0);
    assert(first.* == 0 or first.* == 1);
    abi.json_match("", rule.ptr, @ptrCast(&abi.json_msg), at, null, first.*);
    first.* = 0;
}

/// The plain report line for one token.
///
/// `prefix` is everything the C wrote between `"%s:%d: "` and `"%s\n"`, and it
/// differs per rule (`"cwe_468: "`, `"cwe_197a, "`, `"cwe_120_3 "`), so the
/// caller passes it rather than a rule name; `json_msg` follows it.
pub fn line(prefix: []const u8, at: *abi.Prim) void {
    assert(prefix.len > 0 and prefix.len < 32);
    assert(@intFromPtr(at) != 0);
    _ = abi.printf("%s:%d: %s%s\n", at.fnm, at.lnr, prefix.ptr, message_const());
}

/// The message buffer, as the C strings that `printf` and `json_match` take.
pub fn message() [*c]u8 {
    assert(@sizeOf(u8) == 1);
    assert(abi.json_msg.len == 1024);
    return @ptrCast(&abi.json_msg);
}

/// The message buffer as a constant string.
pub fn message_const() [*c]const u8 {
    assert(@sizeOf(u8) == 1);
    assert(abi.json_msg.len == 1024);
    return @ptrCast(&abi.json_msg);
}
