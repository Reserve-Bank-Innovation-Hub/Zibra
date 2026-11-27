// SPDX-License-Identifier: Apache-2.0

//! The same executable driver links either the original regex C or translated
//! Zig objects. Every observation is printed without normalizing match spans.
const Regex = extern struct {
    re_nsub: usize = 0,
    opaque_data: ?*anyopaque = null,
    padding: [4]?*anyopaque = @splat(null),
    nsub2: usize = 0,
    padding2: u8 = 0,
};
const Match = extern struct { start: isize = -99, end: isize = -99 };
extern "c" fn printf([*:0]const u8, ...) c_int;
extern "c" fn atoi([*:0]const u8) c_int;
extern fn regcomp(*Regex, [*:0]const u8, c_int) c_int;
extern fn regexec(*const Regex, [*:0]const u8, usize, [*]Match, c_int) c_int;
extern fn regfree(*Regex) void;
extern fn regerror(c_int, *const Regex, [*]u8, usize) usize;

pub export fn main(argc: c_int, argv: [*][*:0]u8) c_int {
    if (argc != 5) return 2;
    var regex: Regex = .{};
    const compiled = regcomp(&regex, argv[1], atoi(argv[3]));
    _ = printf("compile=%d\n", compiled);
    var message: [256]u8 = @splat(0);
    const length = regerror(compiled, &regex, &message, message.len);
    _ = printf("message=%s size=%zu\n", @as([*:0]const u8, @ptrCast(&message)), length);
    if (compiled != 0) return 0;
    defer regfree(&regex);
    var matches: [8]Match = @splat(.{});
    const result = regexec(&regex, argv[2], matches.len, &matches, atoi(argv[4]));
    _ = printf("execute=%d groups=%zu\n", result, regex.re_nsub);
    if (result == 0) for (matches, 0..) |match, i| {
        _ = printf("%zu:%lld:%lld\n", i, @as(c_longlong, match.start), @as(c_longlong, match.end));
    };
    return 0;
}
