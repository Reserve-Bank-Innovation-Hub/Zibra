fn __zibra_main_name(name: [*c]const u8) [*c]u8 {
    const std = @import("std");
    const base = std.fs.path.basenameWindows(std.mem.span(name));
    if (std.mem.eql(u8, base, "zibra")
    or std.ascii.eqlIgnoreCase(base,
    "zibra.exe")) return @constCast(name);
    return strstr(name, "cobra");
}
extern "c" fn strstr([*c]const u8, [*c]const u8) [*c]u8;
pub fn main() !void {
    const std = @import("std");
    for ([_][*:0]const u8{"zibra", "zibra.exe", "C:\\Tools\\zibra.exe", "D:/Tools/ZIBRA.EXE", "cobra.exe"}) |name|
        try std.testing.expect(__zibra_main_name(name) != null);
    for ([_][*:0]const u8{"zibra-cfg.exe", "zibra.exe.old", "C:\\zibra.exe\\binop.exe", "other.exe"}) |name|
        try std.testing.expect(__zibra_main_name(name) == null);
}