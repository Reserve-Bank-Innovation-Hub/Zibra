pub extern fn main(c_int, [*c][*c]u8) c_int;
comptime {
    _ = @import("generated/src_app/scope_check.zig");
}
