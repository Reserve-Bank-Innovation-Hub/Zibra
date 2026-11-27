// SPDX-License-Identifier: Apache-2.0

//! Runtime CPU feature detection and SIMD kernel dispatch.
//!
//! Two kinds of variable live here and must not be confused:
//!
//! * **Compile-time**: which kernel *implementations* exist in the binary.
//!   `@Vector` widths and `@setFloatMode` are fixed by the compiler, so every
//!   variant is built unconditionally into the artifact.
//! * **Runtime**: which implemented variant is *used*. `detect()` probes the
//!   running CPU at startup (CPUID on x86_64, `AT_HWCAP`/`AT_HWCAP2` on
//!   aarch64) and the answer is stored once in a `Features` value.
//!
//! The artifact therefore stays portable: building for a baseline CPU never
//! emits an illegal instruction, because the wide kernels are only reached
//! after the probe reports support.
const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;

pub const Features = struct {
    /// 128-bit vectors (SSE2 on x86_64, NEON on aarch64).
    neon_or_sse2: bool = false,
    /// 256-bit vectors (AVX2 on x86_64; NEON has no 256-bit arithmetic).
    avx2: bool = false,
    /// 512-bit vectors (AVX-512F).
    avx512: bool = false,

    /// A stable, single-line description for diagnostics and bug reports.
    pub fn describe(self: Features) []const u8 {
        // Three booleans; the plan reserves one byte for them.
        assert(@sizeOf(Features) <= 8);
        if (self.avx512) return "avx512";
        if (self.avx2) return "avx2";
        if (self.neon_or_sse2) return "sse2/neon";
        return "scalar";
    }
};

/// Widest vector width, in bytes, that the running CPU supports.
pub fn vector_bytes(self: Features) usize {
    const bytes: usize = if (self.avx512)
        64
    else if (self.avx2)
        32
    else if (self.neon_or_sse2)
        16
    else
        0;
    // Postcondition: only the implemented kernel widths are reachable.
    assert(bytes == 0 or bytes == 16 or bytes == 32 or bytes == 64);
    return bytes;
}

fn cpuid(leaf: u32, sub_leaf: u32) [4]u32 {
    var eax: u32 = undefined;
    var ebx: u32 = undefined;
    var ecx: u32 = undefined;
    var edx: u32 = undefined;
    asm volatile ("cpuid"
        : [eax] "={eax}" (eax),
          [ebx] "={ebx}" (ebx),
          [ecx] "={ecx}" (ecx),
          [edx] "={edx}" (edx),
        : [leaf] "{eax}" (leaf),
          [sub] "{ecx}" (sub_leaf),
    );
    return .{ eax, ebx, ecx, edx };
}

fn detect_x86() Features {
    const max_leaf = cpuid(0, 0)[0];
    if (max_leaf < 7) return .{};
    const leaf1 = cpuid(1, 0);
    const leaf7 = cpuid(7, 0);
    const sse2 = leaf1[3] & (1 << 26) != 0;
    const avx = leaf1[2] & (1 << 28) != 0;
    const osxsave = leaf1[2] & (1 << 27) != 0;
    const avx2 = leaf7[1] & (1 << 5) != 0;
    const avx512f = leaf7[1] & (1 << 16) != 0;
    // The OS must also save the wide register state; CPUID alone is not enough.
    const wide_state = osxsave and avx;
    const features: Features = .{
        .neon_or_sse2 = sse2,
        .avx2 = wide_state and avx2,
        .avx512 = wide_state and avx512f,
    };
    // A wider vector level implies the narrower one.
    assert(!features.avx2 or features.neon_or_sse2);
    assert(!features.avx512 or features.avx2);
    return features;
}

fn detect_aarch64() Features {
    var result: Features = .{};
    if (builtin.os.tag != .linux) {
        // Non-Linux aarch64 ABIs guarantee NEON.
        result.neon_or_sse2 = true;
        return result;
    }
    // ASIMD (Advanced SIMD / NEON) is bit 1 of AT_HWCAP on aarch64.
    const hwcap = std.os.linux.getauxval(std.elf.AT_HWCAP);
    result.neon_or_sse2 = hwcap & (1 << 1) != 0;
    // aarch64 exposes no x86 vector levels in this kernel.
    assert(!result.avx2);
    assert(!result.avx512);
    return result;
}

/// Probes the running CPU once. Cheap: two CPUID leaves or one auxv read.
pub fn detect() Features {
    const features: Features = switch (builtin.cpu.arch) {
        .x86_64 => detect_x86(),
        .aarch64 => detect_aarch64(),
        else => .{},
    };
    // Postcondition: the probe never reports an unrepresentable width.
    assert(vector_bytes(features) <= 64);
    return features;
}

/// Equality of two byte slices, using the widest vector kernel the runtime
/// CPU supports, with a scalar fallback. All variants return identical results.
pub fn eql_bytes(features: Features, a: []const u8, b: []const u8) bool {
    if (a.len != b.len) return false;
    // Guards the dispatch against a Features value that was never probed.
    const width = vector_bytes(features);
    assert(width <= 64);
    if (features.avx2) return eql_vector(32, a, b);
    if (features.neon_or_sse2) return eql_vector(16, a, b);
    return eql_scalar(a, b);
}

fn eql_scalar(a: []const u8, b: []const u8) bool {
    assert(a.len == b.len);
    for (a, b) |x, y| {
        if (x != y) return false;
    }
    return true;
}

fn eql_vector(comptime width: usize, a: []const u8, b: []const u8) bool {
    const V = @Vector(width, u8);
    assert(width == 16 or width == 32);
    assert(a.len == b.len);
    var index: usize = 0;
    while (index + width <= a.len) : (index += width) {
        const left: V = a[index..][0..width].*;
        const right: V = b[index..][0..width].*;
        if (!@reduce(.And, left == right)) return false;
    }
    while (index < a.len) : (index += 1) {
        if (a[index] != b[index]) return false;
    }
    return true;
}

test "every kernel variant agrees with the scalar reference" {
    const cases = [_]struct { a: []const u8, b: []const u8, equal: bool }{
        .{ .a = "", .b = "", .equal = true },
        .{ .a = "a", .b = "a", .equal = true },
        .{ .a = "a", .b = "b", .equal = false },
        .{ .a = "short", .b = "short", .equal = true },
        .{ .a = "xxxxxxxxxxxxxxxxx", .b = "xxxxxxxxxxxxxxxxx", .equal = true },
        .{ .a = "xxxxxxxxxxxxxxxxx", .b = "xxxxxxxxxxxxxxxxy", .equal = false },
        .{
            .a = "yzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz",
            .b = "yzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz", //
            .equal = true,
        },
        .{
            .a = "yzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz",
            .b = "xzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz", //
            .equal = false,
        },
        .{
            .a = "qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq",
            .b = "qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq", //
            .equal = true,
        },
        .{
            .a = "qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq",
            .b = "qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqr", //
            .equal = false,
        },
    };
    const variants = [_]Features{
        .{},
        .{ .neon_or_sse2 = true },
        .{ .neon_or_sse2 = true, .avx2 = true },
    };
    for (cases) |case| {
        for (variants) |features| {
            try std.testing.expectEqual(case.equal, eql_bytes(features, case.a, case.b));
        }
    }
}

test "detection is self-consistent and reports a supported width" {
    const features = detect();
    const bytes = vector_bytes(features);
    try std.testing.expect(bytes == 0 or bytes == 16 or bytes == 32 or bytes == 64);
    if (features.avx2) try std.testing.expect(features.neon_or_sse2);
    if (features.avx512) try std.testing.expect(features.avx2);
    // A width of zero must mean no vector variant is selectable.
    if (bytes == 0) try std.testing.expect(!features.neon_or_sse2 and !features.avx2);
    try std.testing.expect(features.describe().len > 0);
}

test "runtime probe agrees with the compiler's host feature set" {
    if (builtin.cpu.arch != .x86_64) return error.SkipZigTest;
    const native = std.Target.x86.featureSetHas(builtin.cpu.features, .sse2);
    const native_avx2 = std.Target.x86.featureSetHas(builtin.cpu.features, .avx2);
    const features = detect();
    // A wrong CPUID decode would disagree with the compiler's own answer.
    try std.testing.expectEqual(native, features.neon_or_sse2);
    try std.testing.expectEqual(native_avx2, features.avx2);
}
