pub const packages = struct {
    pub const @"../aro" = struct {
        pub const build_root = "../aro";
        pub const build_zig = @import("../aro");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
};

pub const root_deps: []const struct { []const u8, []const u8 } = &.{
    .{ "aro", "../aro" },
};
