pub extern fn main(c_int, [*c][*c]u8) c_int;
comptime {
    _ = @import("generated/src_app/find_taint.zig");
    _ = @import("generated/src_app/find_taint_tbl.zig");
    _ = @import("generated/src_app/find_taint_cfg.zig");
}
