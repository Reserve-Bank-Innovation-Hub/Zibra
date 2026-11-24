//! Narrow lowering of TRE's single private one-bit field. The surrounding
//! Win64 struct retains its size/alignment; writes retain C's modulo-two rule.
const std = @import("std");

pub fn prepare(a: std.mem.Allocator, input: []const u8, unit: []const u8) ![]const u8 {
    if (!std.mem.eql(u8, unit, "regcomp")) return input;
    const declaration = "unsigned int minimal:1;";
    const store = "iter->minimal = minimal;";
    const return_before_label = "return 0;\n error_exit:";
    if (std.mem.count(u8, input, declaration) != 1 or std.mem.count(u8, input, store) != 1)
        return error.TreIterationBitFieldChanged;
    if (std.mem.count(u8, input, return_before_label) != 1) return error.TreErrorExitChanged;
    const widened = try std.mem.replaceOwned(u8, a, input, declaration, "unsigned int minimal;");
    const masked = try std.mem.replaceOwned(u8, a, widened, store, "iter->minimal = ((unsigned int)minimal & 1u);");
    // Replacing goto/labels by calls otherwise makes this error path appear
    // unreachable to translate-c. Preserve it until the actual edges are
    // restored by lower.zig, then make the predicate unconditionally true.
    const preserved = try std.mem.replaceOwned(u8, a, masked, return_before_label, "if (__zibra_preserve_return()) return 0;\n error_exit:");
    return std.mem.concat(a, u8, &.{ "extern int __zibra_preserve_return(void);\n", preserved });
}

pub fn fix(a: std.mem.Allocator, input: []const u8, unit: []const u8) ![]const u8 {
    if (!std.mem.eql(u8, unit, "regcomp")) return input;
    const declaration = "pub extern fn __zibra_preserve_return() c_int;";
    if (std.mem.count(u8, input, declaration) != 1) return error.TreReturnMarkerChanged;
    return std.mem.replaceOwned(u8, a, input, declaration, "inline fn __zibra_preserve_return() c_int { return 1; }");
}
