// SPDX-License-Identifier: Apache-2.0

//! Test-only clock for unchanged random-generator bodies.
extern fn getenv([*:0]const u8) ?[*:0]const u8;
extern fn strtol([*:0]const u8, ?*?[*:0]u8, c_int) c_long;
pub export fn time(result: ?*c_long) c_long {
    const fixed: c_long = if (getenv("ZIBRA_TEST_EPOCH")) |value|
        strtol(value, null, 10)
    else
        1700000000;
    if (result) |pointer| pointer.* = fixed;
    return fixed;
}
