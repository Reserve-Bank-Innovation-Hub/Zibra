// SPDX-License-Identifier: Apache-2.0

//! Narrow lowering of TRE's single private one-bit field. The surrounding
//! Win64 struct retains its size/alignment; writes retain C's modulo-two rule.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;

const preserve_return_declaration = "extern int __zibra_preserve_return(void);\n";

pub fn prepare(allocator: Allocator, input: []const u8, unit: []const u8) ![]const u8 {
    if (!std.mem.eql(u8, unit, "regcomp")) return input;
    const declaration = "unsigned int minimal:1;";
    const store = "iter->minimal = minimal;";
    const return_before_label = "return 0;\n error_exit:";
    if (std.mem.count(u8, input, declaration) != 1 or std.mem.count(u8, input, store) != 1)
        return error.TreIterationBitFieldChanged;
    if (std.mem.count(u8, input, return_before_label) != 1) return error.TreErrorExitChanged;
    const widened = try std.mem.replaceOwned(
        u8,
        allocator,
        input,
        declaration,
        "unsigned int minimal;",
    );
    const masked = try std.mem.replaceOwned(
        u8,
        allocator,
        widened,
        store,
        "iter->minimal = ((unsigned int)minimal & 1u);",
    );
    // Replacing goto/labels by calls otherwise makes this error path appear
    // unreachable to translate-c. Preserve it until the actual edges are
    // restored by lower.zig, then make the predicate unconditionally true.
    const guarded_return = "if (__zibra_preserve_return()) return 0;\n error_exit:";
    const preserved = try std.mem.replaceOwned(
        u8,
        allocator,
        masked,
        return_before_label,
        guarded_return,
    );
    assert(std.mem.indexOf(u8, preserved, declaration) == null);
    assert(std.mem.indexOf(u8, preserved, guarded_return) != null);
    return std.mem.concat(allocator, u8, &.{ preserve_return_declaration, preserved });
}

pub fn fix(allocator: Allocator, input: []const u8, unit: []const u8) ![]const u8 {
    if (!std.mem.eql(u8, unit, "regcomp")) return input;
    const declaration = "pub extern fn __zibra_preserve_return() c_int;";
    const body = "inline fn __zibra_preserve_return() c_int { return 1; }";
    if (std.mem.count(u8, input, declaration) != 1) return error.TreReturnMarkerChanged;
    const output = try std.mem.replaceOwned(u8, allocator, input, declaration, body);
    assert(output.len == input.len - declaration.len + body.len);
    assert(std.mem.indexOf(u8, output, declaration) == null);
    return output;
}
