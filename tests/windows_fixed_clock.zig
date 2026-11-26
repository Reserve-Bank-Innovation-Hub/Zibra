// SPDX-License-Identifier: Apache-2.0

//! Test-only replacement for both direct and dllimport Win64 CRT clock calls.
extern "c" fn getenv([*:0]const u8) ?[*:0]const u8;
extern "c" fn strtol([*:0]const u8, ?*?[*:0]u8, c_int) c_long;
pub export fn _time64(result: ?*i64) i64 {
    const value: i64 = if (getenv("ZIBRA_TEST_EPOCH")) |epoch|
        strtol(epoch, null, 10)
    else
        1700000000;
    if (result) |destination| destination.* = value;
    return value;
}
pub export var __imp__time64: *const fn (?*i64) callconv(.c) i64 = &_time64;
