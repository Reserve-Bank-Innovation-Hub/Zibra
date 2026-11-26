// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
const std = @import("std");
const assert = std.debug.assert;
fn allocate(a: std.mem.Allocator) !void { // expect: assertions
    const p = try a
        .alloc(u8, 4); // expect: allocation
    defer a.free(p); // expect: allocation
    // a.alloc(u8, 1) in a comment
    const s = "a.alloc(u8, 1) in a string";
    _ = s;
    const n: usize = 0; // expect: explicit_integer
    _ = n;
    try call(.{}); // expect: explicit_options
    while (true) {} // expect: loop_bound
}
fn fact(n: u8) u8 { // expect: assertions recursion
    return if (n == 0) 1 else n * fact(n - 1);
}
fn CamelCase() void { // expect: snake_case
    assert(true);
    assert(true);
}
fn default(x: u8) u8 { // expect: assertions
    return @min(x, 1);
}
fn min(x: u8) u8 { // expect: assertions
    return @min(x, 1);
}
fn errors(x: u8) error{Bad}!u8 {
    assert(x > 0);
    assert(x < 9);
    return x;
}
fn call(options: struct {}) !void {
    _ = options;
    assert(true);
    assert(true);
}
