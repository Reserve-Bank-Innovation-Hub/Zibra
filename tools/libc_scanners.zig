// SPDX-License-Identifier: Apache-2.0

//! Defines the translated engine's hot C string primitives instead of linking
//! them from the C runtime.
//!
//! Every translated unit declares the same six C library functions as externs:
//! `strcmp`, `strncmp`, `strlen`, `strchr`, `strstr` and `strncpy`. The
//! profiled engine run spends most of its instructions in the runtime copies
//! of those functions, so this pass replaces each declaration with a definition
//! of the identical signature that forwards to a vectorised, page-safe
//! implementation. The implementation is `libc_scanners_impl.zig`, embedded
//! verbatim into every unit as `zibra_libc`, so no build-graph wiring changes:
//! the translated unit stays a self-contained Zig file.
//!
//! The pass is shape-checked. A unit either declares exactly the six
//! declarations once each — and then all six are replaced and the helper is
//! appended once — or it declares none of them and is returned byte-identical.
//! Anything in between, a duplicate, or a unit that already carries the helper
//! is an error, so a translation change fails regeneration instead of silently
//! dropping a definition.
const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const implementation = @import("libc_scanners_impl.zig");

/// The implementation text embedded into every scanned unit, verbatim.
const embedded = @embedFile("libc_scanners_impl.zig");

/// The embedded primitives under their C names, for the tests below.
const primitives = struct {
    const strlen = implementation.zb_strlen;
    const strcmp = implementation.zb_strcmp;
    const strncmp = implementation.zb_strncmp;
    const strchr = implementation.zb_strchr;
    const strstr = implementation.zb_strstr;
    const strncpy = implementation.zb_strncpy;
};

/// One C string primitive: every declaration spelling the translated headers
/// produce, and the definition that replaces it.
const Scanner = struct {
    name: []const u8,
    /// The helper in the injected container that does the work.
    helper: []const u8,
    /// Exact declaration text per header family, including its newline: the
    /// pinned musl headers, the Darwin headers and the MinGW headers.
    declarations: []const []const u8,
    /// The replacement: the same parameter types in the same order and the
    /// same result type, with parameter names of this pass's own.
    definition: []const u8,
    /// The replacement for a `noalias` spelling, which keeps the qualifier:
    /// `restrict` is part of the caller's contract in those headers.
    aliased: ?[]const u8 = null,
};

/// The exact declaration text translate-c emits for one C prototype.
fn translated(name: []const u8, params: []const u8, result: []const u8) []const u8 {
    return std.fmt.comptimePrint("pub extern fn {s}({s}) {s};\n", .{ name, params, result });
}

/// The definition text that replaces it; the signature is unchanged. The
/// parameter names carry the helper's `zb_` prefix, because a translated unit
/// declares globals with short C names and Zig rejects a shadowing parameter.
fn definition(
    name: []const u8,
    callee: []const u8,
    params: []const u8,
    args: []const u8,
    result: []const u8,
) []const u8 {
    return std.fmt.comptimePrint(
        "pub fn {s}({s}) {s} {{\n    return zibra_libc.{s}({s});\n}}\n",
        .{ name, params, result, callee, args },
    );
}

/// The three header families name their parameters differently; the types are
/// identical. `musl` has no parameter names at all, `darwin` prefixes `__` and
/// `mingw` prefixes `_`, and only the musl and MinGW `strncpy` are `restrict`.
const families = struct {
    const musl = "[*c]const u8, [*c]const u8";
    const darwin = "__s1: [*c]const u8, __s2: [*c]const u8";
    const mingw = "_Str1: [*c]const u8, _Str2: [*c]const u8";
};

/// The six primitives, in the order they appear in the translated header block.
const scanners = [_]Scanner{
    .{
        .name = "strcmp",
        .helper = "zb_strcmp",
        .declarations = &.{
            translated("strcmp", families.musl, "c_int"),
            translated("strcmp", families.darwin, "c_int"),
            translated("strcmp", families.mingw, "c_int"),
        },
        .definition = definition(
            "strcmp",
            "zb_strcmp",
            "zb_a: [*c]const u8, zb_b: [*c]const u8",
            "zb_a, zb_b",
            "c_int",
        ),
    },
    .{
        .name = "strncmp",
        .helper = "zb_strncmp",
        .declarations = &.{
            translated("strncmp", families.musl ++ ", usize", "c_int"),
            translated("strncmp", "__s1: [*c]const u8, __s2: [*c]const u8, __n: usize", "c_int"),
            translated(
                "strncmp",
                "_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize",
                "c_int",
            ),
        },
        .definition = definition(
            "strncmp",
            "zb_strncmp",
            "zb_a: [*c]const u8, zb_b: [*c]const u8, zb_n: usize",
            "zb_a, zb_b, zb_n",
            "c_int",
        ),
    },
    .{
        .name = "strchr",
        .helper = "zb_strchr",
        .declarations = &.{
            translated("strchr", "[*c]const u8, c_int", "[*c]u8"),
            translated("strchr", "__s: [*c]const u8, __c: c_int", "[*c]u8"),
            translated("strchr", "_Str: [*c]const u8, _Val: c_int", "[*c]u8"),
        },
        .definition = definition(
            "strchr",
            "zb_strchr",
            "zb_s: [*c]const u8, zb_c: c_int",
            "zb_s, zb_c",
            "[*c]u8",
        ),
    },
    .{
        .name = "strstr",
        .helper = "zb_strstr",
        .declarations = &.{
            translated("strstr", families.musl, "[*c]u8"),
            translated("strstr", "__big: [*c]const u8, __little: [*c]const u8", "[*c]u8"),
            translated("strstr", "_Str: [*c]const u8, _SubStr: [*c]const u8", "[*c]u8"),
        },
        .definition = definition(
            "strstr",
            "zb_strstr",
            "zb_haystack: [*c]const u8, zb_needle: [*c]const u8",
            "zb_haystack, zb_needle",
            "[*c]u8",
        ),
    },
    .{
        .name = "strlen",
        .helper = "zb_strlen",
        .declarations = &.{
            translated("strlen", "[*c]const u8", "usize"),
            translated("strlen", "__s: [*c]const u8", "usize"),
            translated("strlen", "_Str: [*c]const u8", "usize"),
        },
        .definition = definition("strlen", "zb_strlen", "zb_s: [*c]const u8", "zb_s", "usize"),
    },
    .{
        .name = "strncpy",
        .helper = "zb_strncpy",
        .declarations = &.{
            translated("strncpy", "noalias [*c]u8, noalias [*c]const u8, usize", "[*c]u8"),
            translated("strncpy", "__dst: [*c]u8, __src: [*c]const u8, __n: usize", "[*c]u8"),
            translated(
                "strncpy",
                "noalias _Dest: [*c]u8, noalias _Source: [*c]const u8, _Count: usize",
                "[*c]u8",
            ),
        },
        .definition = definition(
            "strncpy",
            "zb_strncpy",
            "zb_dest: [*c]u8, zb_src: [*c]const u8, zb_n: usize",
            "zb_dest, zb_src, zb_n",
            "[*c]u8",
        ),
        .aliased = definition(
            "strncpy",
            "zb_strncpy",
            "noalias zb_dest: [*c]u8, noalias zb_src: [*c]const u8, zb_n: usize",
            "zb_dest, zb_src, zb_n",
            "[*c]u8",
        ),
    },
};

/// True when `needle` occurs in `haystack`: a plain scan, cheap at comptime.
fn contains(haystack: []const u8, needle: []const u8) bool {
    if (needle.len > haystack.len) return false;
    var i: usize = 0;
    while (i + needle.len <= haystack.len) : (i += 1) {
        if (std.mem.eql(u8, haystack[i .. i + needle.len], needle)) return true;
    }
    return false;
}

/// The text between the parentheses of a prototype.
fn parametersOf(proto: []const u8) []const u8 {
    const open = std.mem.findScalar(u8, proto, '(') orelse return "";
    const close = std.mem.findScalarPos(u8, proto, open, ')') orelse return "";
    return proto[open + 1 .. close];
}

/// The result type of a prototype: after the parameters, before `;` or `{`.
fn resultOf(proto: []const u8) []const u8 {
    const close = std.mem.findScalar(u8, proto, ')') orelse return "";
    const rest = proto[close + 1 ..];
    const semicolon = std.mem.findScalar(u8, rest, ';') orelse rest.len;
    const brace = std.mem.findScalar(u8, rest, '{') orelse rest.len;
    return std.mem.trim(u8, rest[0..@min(semicolon, brace)], " ");
}

/// One parameter without its name and without a leading `noalias`.
fn parameterType(item: []const u8) []const u8 {
    var text = std.mem.trim(u8, item, " ");
    if (std.mem.findScalar(u8, text, ':')) |colon| {
        text = std.mem.trim(u8, text[colon + 1 ..], " ");
    }
    if (std.mem.startsWith(u8, text, "noalias ")) text = text["noalias ".len..];
    return text;
}

/// True when two prototype parameter lists carry the same types in the same
/// order, ignoring parameter names and the `noalias` qualifier.
fn sameParameters(left: []const u8, right: []const u8) bool {
    var a = std.mem.splitScalar(u8, left, ',');
    var b = std.mem.splitScalar(u8, right, ',');
    while (true) {
        const x = a.next();
        const y = b.next();
        if (x == null or y == null) return x == null and y == null;
        if (!std.mem.eql(u8, parameterType(x.?), parameterType(y.?))) return false;
    }
}

/// The definition that replaces `declaration`.
fn definitionFor(scanner: Scanner, prototype: []const u8) []const u8 {
    if (scanner.aliased) |aliased| {
        if (contains(parametersOf(prototype), "noalias ")) return aliased;
    }
    return scanner.definition;
}

/// Every replacement keeps the declaration's exact signature, names each
/// forwarded argument and forwards exactly once. Checked at compile time so a
/// table edit cannot produce a unit that does not build.
fn validateScanner(scanner: Scanner) void {
    assert(scanner.declarations.len >= 1);
    for (scanner.declarations) |prototype| {
        assert(std.mem.startsWith(u8, prototype, "pub extern fn " ++ scanner.name ++ "("));
        assert(std.mem.endsWith(u8, prototype, ";\n"));
        const replacement = definitionFor(scanner, prototype);
        assert(std.mem.startsWith(u8, replacement, "pub fn " ++ scanner.name ++ "("));
        assert(std.mem.endsWith(u8, replacement, ";\n}\n"));
        assert(contains(replacement, "zibra_libc." ++ scanner.helper ++ "("));
        assert(sameParameters(parametersOf(prototype), parametersOf(replacement)));
        assert(std.mem.eql(u8, resultOf(prototype), resultOf(replacement)));
        // Each definition must also name the parameters it forwards.
        var forwarded = parametersOf(replacement);
        while (std.mem.findScalar(u8, forwarded, ',')) |comma| forwarded = forwarded[comma + 1 ..];
        assert(forwarded.len > 0);
    }
}

comptime {
    @setEvalBranchQuota(20_000);
    for (scanners) |scanner| validateScanner(scanner);
}

/// Marks the injected helper and detects a second application of this pass.
const helper_marker = "const zibra_libc = struct {";

/// The helper block appended to every scanned unit: the implementation wrapped
/// in one container so the primitives never join the unit's own namespace.
const helper = "\n" ++
    "// Zibra vectorised C string primitives (Apache-2.0); generated, do not edit.\n" ++
    "// Source: tools/libc_scanners_impl.zig, injected by tools/libc_scanners.zig.\n" ++
    helper_marker ++ "\n" ++
    embedded ++
    "};\n";

/// One replacement: the exact declaration found in the unit and the definition
/// that takes its place.
const Anchor = struct { declaration: []const u8, definition: []const u8 };

/// Finds the single translated declaration of `scanner` in `input`, whichever
/// header family produced it. Two spellings at once is a shape this pass will
/// not guess about.
fn find(scanner: Scanner, input: []const u8) !?Anchor {
    var found: ?Anchor = null;
    for (scanner.declarations) |prototype| {
        switch (std.mem.count(u8, input, prototype)) {
            0 => continue,
            1 => {
                if (found != null) return error.LibcScannerDeclarationRepeated;
                found = .{
                    .declaration = prototype,
                    .definition = definitionFor(scanner, prototype),
                };
            },
            else => return error.LibcScannerDeclarationRepeated,
        }
    }
    return found;
}

/// Replaces the six extern declarations in `input` with definitions that
/// forward to the embedded helper and appends the helper once. A unit that
/// declares none of the six is returned as-is, and the caller keeps ownership
/// of `input`.
pub fn replace(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    // The marker means this pass already ran on the unit, or a manual edit
    // produced a shape this pass cannot reason about: never inject twice.
    if (std.mem.find(u8, input, helper_marker) != null) return error.LibcScannerAlreadyInjected;
    // The helper's `zb_` namespace must be free: it is what keeps its locals
    // and parameters from shadowing a translated global of the same unit.
    if (std.mem.find(u8, input, "zb_") != null) return error.LibcScannerHelperNameTaken;
    var anchors: [scanners.len]?Anchor = @splat(null);
    var declared: usize = 0;
    for (scanners, 0..) |scanner, index| {
        anchors[index] = try find(scanner, input);
        declared += @intFromBool(anchors[index] != null);
    }
    if (declared == 0) return input;
    // A unit that lost one declaration must fail, not shrink its header.
    if (declared != scanners.len) return error.LibcScannerDeclarationSetChanged;
    var grown: usize = input.len + helper.len;
    var shrunk: usize = 0;
    var output = try allocator.dupe(u8, input);
    for (anchors) |anchor| {
        const found = anchor.?;
        grown += found.definition.len;
        shrunk += found.declaration.len;
        const replaced = try std.mem.replaceOwned(
            u8,
            allocator,
            output,
            found.declaration,
            found.definition,
        );
        allocator.free(output);
        output = replaced;
    }
    const with_helper = try std.mem.concat(allocator, u8, &.{ output, helper });
    allocator.free(output);
    // The replacement is exact: one definition each, no declaration left, and
    // exactly one helper, appended after the original text.
    for (anchors) |anchor| {
        const found = anchor.?;
        assert(std.mem.count(u8, with_helper, found.definition) == 1);
        assert(std.mem.count(u8, with_helper, found.declaration) == 0);
    }
    assert(std.mem.count(u8, with_helper, helper_marker) == 1);
    assert(std.mem.endsWith(u8, with_helper, helper));
    assert(grown >= shrunk);
    assert(with_helper.len == grown - shrunk);
    return with_helper;
}

/// A translated unit with the six declarations and one call site.
const fixture =
    \\const __root = @This();
    \\pub extern fn memcpy(noalias ?*anyopaque, noalias ?*const anyopaque, usize) ?*anyopaque;
    \\pub extern fn strncpy(noalias [*c]u8, noalias [*c]const u8, usize) [*c]u8;
    \\pub extern fn strcmp([*c]const u8, [*c]const u8) c_int;
    \\pub extern fn strncmp([*c]const u8, [*c]const u8, usize) c_int;
    \\pub extern fn strchr([*c]const u8, c_int) [*c]u8;
    \\pub extern fn strstr([*c]const u8, [*c]const u8) [*c]u8;
    \\pub extern fn strlen([*c]const u8) usize;
    \\pub fn same(a: [*c]const u8, b: [*c]const u8) bool {
    \\    return strcmp(a, b) == 0;
    \\}
    \\
;

/// Parses `source` to prove the emitted unit is still valid Zig.
fn expectParses(allocator: std.mem.Allocator, source: []const u8) !void {
    assert(source.len <= 64 * 1024 * 1024);
    const terminated = try allocator.dupeSentinel(u8, source, 0);
    defer allocator.free(terminated);
    var tree = try std.zig.Ast.parse(allocator, terminated, .{});
    defer tree.deinit(allocator);
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
}

test "replace defines the six primitives and appends the helper once" {
    const allocator = std.testing.allocator;
    const out = try replace(allocator, fixture, "src/cobra_lib.c");
    defer allocator.free(out);
    for (scanners) |scanner| {
        for (scanner.declarations) |prototype| {
            try std.testing.expectEqual(@as(usize, 0), std.mem.count(u8, out, prototype));
        }
        const replacement = definitionFor(scanner, scanner.declarations[0]);
        try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, replacement));
    }
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, helper_marker));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, embedded));
    // Only the declarations changed: the rest of the unit is byte-identical.
    const head = std.mem.find(u8, fixture, "pub fn same").?;
    const at = std.mem.find(u8, out, "pub fn same").?;
    try std.testing.expect(std.mem.startsWith(u8, out, "const __root = @This();\n"));
    try std.testing.expectEqualStrings(fixture[head..], out[at .. at + fixture.len - head]);
    // The helper follows the whole unit, and each call site still compiles.
    try std.testing.expect(std.mem.endsWith(u8, out, helper));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, "return strcmp(a, b) == 0;"));
    try expectParses(allocator, out);
}

// The Darwin headers name every parameter and their `strncpy` is not
// `restrict`; the definition must follow what the declaration actually says.
const darwin_fixture =
    \\pub extern fn strncpy(__dst: [*c]u8, __src: [*c]const u8, __n: usize) [*c]u8;
    \\pub extern fn strcmp(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
    \\pub extern fn strncmp(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize) c_int;
    \\pub extern fn strchr(__s: [*c]const u8, __c: c_int) [*c]u8;
    \\pub extern fn strstr(__big: [*c]const u8, __little: [*c]const u8) [*c]u8;
    \\pub extern fn strlen(__s: [*c]const u8) usize;
    \\
;

// The MinGW headers name every parameter and keep `restrict` on `strncpy`.
const mingw_fixture =
    \\pub extern fn strncpy(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8, _Count: usize) [*c]u8;
    \\pub extern fn strcmp(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
    \\pub extern fn strncmp(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
    \\pub extern fn strchr(_Str: [*c]const u8, _Val: c_int) [*c]u8;
    \\pub extern fn strstr(_Str: [*c]const u8, _SubStr: [*c]const u8) [*c]u8;
    \\pub extern fn strlen(_Str: [*c]const u8) usize;
    \\
;

test "replace handles the Darwin and MinGW declaration spellings" {
    const allocator = std.testing.allocator;
    const darwin = try replace(allocator, darwin_fixture, "src/cobra_lib.c");
    defer allocator.free(darwin);
    for (scanners) |scanner| {
        const replacement = definitionFor(scanner, scanner.declarations[1]);
        try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, darwin, replacement));
    }
    // Darwin's `strncpy` has no `restrict`, so the plain definition is used.
    try std.testing.expectEqual(
        @as(usize, 0),
        std.mem.count(u8, darwin, "pub fn strncpy(noalias zb_dest"),
    );
    try expectParses(allocator, darwin);
    // The MinGW spelling is the one Windows units carry.
    const mingw = try replace(allocator, mingw_fixture, "src/cobra_lib.c");
    defer allocator.free(mingw);
    for (scanners) |scanner| {
        const replacement = definitionFor(scanner, scanner.declarations[2]);
        try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, mingw, replacement));
    }
    try std.testing.expectEqual(
        @as(usize, 1),
        std.mem.count(u8, mingw, "pub fn strncpy(noalias zb_dest"),
    );
    try expectParses(allocator, mingw);
}

test "replace returns units that declare none of the six byte-identical" {
    const allocator = std.testing.allocator;
    const other = "pub extern fn memcpy(noalias ?*anyopaque, " ++
        "noalias ?*const anyopaque, usize) ?*anyopaque;\n";
    const out = try replace(allocator, other, "src/cobra_heap.c");
    // Unchanged units are returned as-is; the caller keeps ownership.
    try std.testing.expectEqual(@intFromPtr(other.ptr), @intFromPtr(out.ptr));
    try std.testing.expectEqualSlices(u8, other, out);
}

test "replace rejects every shape change" {
    const allocator = std.testing.allocator;
    try std.testing.expectError(error.LibcScannerDeclarationSetChanged, replace(allocator,
        \\pub extern fn strcmp([*c]const u8, [*c]const u8) c_int;
        \\pub extern fn strlen([*c]const u8) usize;
        \\
    , "src/cobra_lib.c"));
    try std.testing.expectError(error.LibcScannerDeclarationRepeated, replace(
        allocator,
        fixture ++ "pub extern fn strlen([*c]const u8) usize;\n",
        "src/cobra_lib.c",
    ));
    const once = try replace(allocator, fixture, "src/cobra_lib.c");
    defer allocator.free(once);
    try std.testing.expectError(error.LibcScannerAlreadyInjected, replace(
        allocator,
        once,
        "src/cobra_lib.c",
    ));
    // Two spellings of one primitive in the same unit is a shape change too.
    const mixed = try std.mem.concat(allocator, u8, &.{
        darwin_fixture,
        "pub extern fn strcmp([*c]const u8, [*c]const u8) c_int;\n",
    });
    defer allocator.free(mixed);
    try std.testing.expectError(error.LibcScannerDeclarationRepeated, replace(
        allocator,
        mixed,
        "src/cobra_lib.c",
    ));
    const taken = try std.mem.concat(allocator, u8, &.{
        fixture,
        "pub var zb_prefix: usize = 1;\n",
    });
    defer allocator.free(taken);
    try std.testing.expectError(error.LibcScannerHelperNameTaken, replace(
        allocator,
        taken,
        "src/cobra_lib.c",
    ));
    const helper_only = try std.mem.concat(allocator, u8, &.{ "const x = 1;\n", helper });
    defer allocator.free(helper_only);
    try std.testing.expectError(error.LibcScannerAlreadyInjected, replace(
        allocator,
        helper_only,
        "src/cobra_lib.c",
    ));
}

test "the embedded helper is the implementation module, wrapped once" {
    try std.testing.expectEqualStrings(@embedFile("libc_scanners_impl.zig"), embedded);
    try std.testing.expect(std.mem.startsWith(u8, helper, "\n"));
    try std.testing.expect(std.mem.endsWith(u8, helper, "};\n"));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, helper, helper_marker));
    const names = [_][]const u8{ "strlen", "strcmp", "strncmp", "strchr", "strstr", "strncpy" };
    inline for (names) |name| {
        try std.testing.expect(std.mem.find(u8, helper, "pub fn zb_" ++ name ++ "(") != null);
    }
    // The emitted block is a complete Zig container, and it is formatted.
    try expectParses(std.testing.allocator, helper_marker ++ "\n" ++ embedded ++ "};\n");
}

// The reference implementations below are plain scalar C semantics written
// directly from the C standard; they are the oracle for the vectorised code.

/// The index of the terminating NUL in a C string slice.
fn refLength(s: []const u8) usize {
    for (s, 0..) |byte, index| {
        if (byte == 0) return index;
    }
    unreachable;
}

/// `strcmp`, returning -1, 0 or 1 like the runtime shim it replaces.
fn refCompare(a: []const u8, b: []const u8) c_int {
    var i: usize = 0;
    while (true) : (i += 1) {
        if (a[i] != b[i]) return if (a[i] < b[i]) -1 else 1;
        if (a[i] == 0) return 0;
    }
}

/// `strncmp` over at most `n` bytes.
fn refCompareN(a: []const u8, b: []const u8, n: usize) c_int {
    var i: usize = 0;
    while (i < n) : (i += 1) {
        if (a[i] != b[i]) return if (a[i] < b[i]) -1 else 1;
        if (a[i] == 0) return 0;
    }
    return 0;
}

/// `strchr`, with the low byte of `c` as the target.
fn refChr(s: []const u8, c: c_int) ?usize {
    const target: u8 = @truncate(@as(c_uint, @bitCast(c)));
    var i: usize = 0;
    while (true) : (i += 1) {
        if (s[i] == target) return i;
        if (s[i] == 0) return null;
    }
}

/// `strstr`, honouring the empty needle.
fn refStr(haystack: []const u8, needle: []const u8) ?usize {
    const len = refLength(needle);
    if (len == 0) return 0;
    var i: usize = 0;
    while (haystack[i] != 0) : (i += 1) {
        var k: usize = 0;
        while (k < len) : (k += 1) {
            const byte = haystack[i + k];
            if (byte != needle[k]) break;
            // A terminator cannot equal a non-zero needle byte, so a match here
            // is genuine; the loop runs to `len` only for a real match.
        }
        if (k == len) return i;
    }
    return null;
}

/// `strncpy` into `dest[0..n]`.
fn refCopy(dest: []u8, src: []const u8, n: usize) void {
    var i: usize = 0;
    while (i < n) : (i += 1) {
        dest[i] = src[i];
        if (src[i] == 0) {
            @memset(dest[i + 1 .. n], 0);
            return;
        }
    }
}

/// Slack for the reference implementations, which may read past a terminator.
const slack = 256;

/// A C empty string: one terminator byte, so the reference can read it.
const empty_string = [_]u8{0};

/// A needle that the placement fixtures never contain; high bytes as in C.
const absent_string = [_]u8{ 0xfe, 0xfd, 0xfe, 0 };

/// Fills `buffer` with a random C string and returns it with its terminator.
fn makeString(
    random: std.Random,
    buffer: []u8,
    max_len: usize,
    narrow: bool,
) []u8 {
    assert(buffer.len >= max_len + 1);
    const len = random.uintAtMost(usize, max_len);
    for (buffer[0..len]) |*byte| {
        // Narrow alphabets produce repeated prefixes; the wide one includes
        // bytes above 0x7f so signed comparison bugs would show.
        byte.* = if (narrow) 'a' + random.uintAtMost(u8, 3) else 1 + random.uintAtMost(u8, 254);
    }
    buffer[len] = 0;
    return buffer[0 .. len + 1];
}

/// The offset a primitive's returned pointer has inside the string it searched.
fn offsetOf(found: [*c]u8, base: []const u8) ?usize {
    if (found == null) return null;
    const at = @intFromPtr(found);
    const start = @intFromPtr(base.ptr);
    assert(at >= start and at <= start + base.len);
    return at - start;
}

/// Compares `strlen`, `strcmp` and `strncmp` on the page-placed strings
/// `a_page`/`b_page` with the reference on their private copies `a`/`b`.
/// `n` runs over 0 (compares equal), 1, the length and two lengths past it.
fn checkCompare(
    a_page: []const u8,
    a: []const u8,
    b_page: []const u8,
    b: []const u8,
) !void {
    const impl = primitives;
    try std.testing.expectEqual(refLength(a), impl.strlen(a_page.ptr));
    try std.testing.expectEqual(refLength(b), impl.strlen(b_page.ptr));
    try std.testing.expectEqual(refCompare(a, b), impl.strcmp(a_page.ptr, b_page.ptr));
    try std.testing.expectEqual(refCompare(b, a), impl.strcmp(b_page.ptr, a_page.ptr));
    const len = refLength(a);
    for ([_]usize{ 0, 1, len, len + 1, len + 17 }) |n| {
        try std.testing.expectEqual(
            refCompareN(a, b, n),
            impl.strncmp(a_page.ptr, b_page.ptr, n),
        );
        try std.testing.expectEqual(
            refCompareN(b, a, n),
            impl.strncmp(b_page.ptr, a_page.ptr, n),
        );
    }
}

/// Compares `strchr` on `page` with the reference on its copy `a`.
fn checkChr(page: []const u8, a: []const u8, codes: []const c_int) !void {
    const impl = primitives;
    for (codes) |code| {
        try std.testing.expectEqual(refChr(a, code), offsetOf(impl.strchr(page.ptr, code), page));
    }
}

/// Compares `strstr` on `page` with the reference on its copy `a`; each needle
/// is given twice, once placed on the page and once copied for the reference.
fn checkStr(page: []const u8, a: []const u8, needles: []const [2][]const u8) !void {
    const impl = primitives;
    for (needles) |needle| {
        const want = refStr(a, needle[1]);
        const got = offsetOf(impl.strstr(page.ptr, needle[0].ptr), page);
        try std.testing.expectEqual(want, got);
    }
}

/// Compares `strncpy` from `page` with the reference from its copy `a` over
/// `counts` byte counts, including padding and a zero count.
fn checkCopy(page: []const u8, a: []const u8, counts: []const usize) !void {
    const impl = primitives;
    for (counts) |n| {
        var want: [slack]u8 = undefined;
        var got: [slack]u8 = undefined;
        @memset(&want, 0x5a);
        @memset(&got, 0x5a);
        refCopy(&want, a, n);
        const returned = impl.strncpy(&got, page.ptr, n);
        try std.testing.expectEqual(@intFromPtr(&got), @intFromPtr(returned));
        try std.testing.expectEqualSlices(u8, &want, &got);
    }
}

/// Checks all six primitives for one pair of page-placed strings. The oracle
/// runs on copies so its own reads past a terminator never touch a protected
/// page; the primitives run on the page itself.
fn checkPlacement(a_page: []const u8, b_page: []const u8, dest: []u8) !void {
    var a_copy: [slack]u8 = undefined;
    var b_copy: [slack]u8 = undefined;
    @memcpy(a_copy[0..a_page.len], a_page);
    @memcpy(b_copy[0..b_page.len], b_page);
    const a = a_copy[0..a_page.len];
    const b = b_copy[0..b_page.len];
    const len = refLength(a);
    try checkCompare(a_page, a, b_page, b);
    try checkChr(a_page, a, &[_]c_int{ 0, a[0], a[len -| 1], 'q' });
    try checkStr(a_page, a, &[_][2][]const u8{
        .{ &empty_string, &empty_string },
        .{ a_page, a },
        .{ b_page, b },
        .{ &absent_string, &absent_string },
    });
    try checkCopy(a_page, a, &[_]usize{ 0, 1, 7, len, len + 1, dest.len });
}

// The primitives agree with the scalar reference on random input, including
// empty strings, equal and prefix strings, high bytes, `n = 0`, terminator
// searches, padding and needles longer than the haystack.
test "randomised equivalence with the scalar C reference" {
    var prng = std.Random.DefaultPrng.init(0x5ca99e45c0ffee11);
    const random = prng.random();
    var a_buffer: [slack]u8 = undefined;
    var b_buffer: [slack]u8 = undefined;
    var cases: usize = 0;
    while (cases < 12_000) : (cases += 1) {
        const narrow = cases % 3 == 0;
        const a = makeString(random, &a_buffer, 40, narrow);
        var b = makeString(random, &b_buffer, 40, narrow);
        switch (cases % 6) {
            0 => {
                // Equal strings.
                @memcpy(b_buffer[0..a.len], a);
                b = b_buffer[0..a.len];
            },
            1 => {
                // `b` is a prefix of `a`.
                const prefix = random.uintAtMost(usize, refLength(a));
                @memcpy(b_buffer[0..prefix], a[0..prefix]);
                b_buffer[prefix] = 0;
                b = b_buffer[0 .. prefix + 1];
            },
            2 => {
                // `a`, terminator included, is embedded late in `b`.
                const at = random.uintAtMost(usize, 20);
                @memcpy(b_buffer[at .. at + a.len], a);
                b = b_buffer[0 .. at + a.len];
            },
            else => {},
        }
        const len = refLength(a);
        try checkCompare(a, a, b, b);
        const codes = [_]c_int{ 0, 0x100, 0x1ff, -1, a[0], if (narrow) 'z' else 0xff };
        try checkChr(a, a, &codes);
        try checkStr(a, a, &[_][2][]const u8{
            .{ &empty_string, &empty_string },
            .{ a, a },
            .{ b, b },
            .{ &absent_string, &absent_string },
        });
        try checkCopy(a, a, &[_]usize{ 0, 1, 7, len, len + 1, len + 8 });
    }
}

/// Writes `length` patterned bytes and a NUL at `start`, returning the string.
fn writeString(region: []u8, start: usize, length: usize, base: u8) []const u8 {
    for (region[start .. start + length], 0..) |*byte, index| {
        byte.* = base +% @as(u8, @intCast(index % 5));
    }
    region[start + length] = 0;
    return region[start .. start + length + 1];
}

// The primitives keep their results and never read past the page that holds
// a string's terminator. The second mapped page denies all access, so a
// 16-byte load at the wrong time would fault instead of returning.
test "no primitive reads past the page that holds the terminator" {
    if (builtin.os.tag != .linux) return error.SkipZigTest;
    const page_size = 4096;
    const region = try std.posix.mmap(
        null,
        2 * page_size,
        .{ .READ = true, .WRITE = true },
        .{ .TYPE = .PRIVATE, .ANONYMOUS = true },
        -1,
        0,
    );
    defer std.posix.munmap(region);
    // PROT_NONE for every access to the page after the strings.
    try std.testing.expectEqual(
        @as(usize, 0),
        std.os.linux.mprotect(region.ptr + page_size, page_size, .{}),
    );
    try std.testing.expectEqual(@as(usize, 0), @intFromPtr(region.ptr) % page_size);
    const dest = region[1024..1224];
    var length: usize = 0;
    while (length <= 64) : (length += 1) {
        const tail = page_size - length - 1;
        // `a` at the page end, then `b` at the page end: the tail operand is
        // always within the last 16 bytes, so the vector path must back off.
        @memset(region[0..page_size], 0);
        const b_middle = writeString(region, 256, length, 'b');
        try checkPlacement(writeString(region, tail, length, 'a'), b_middle, dest);
        @memset(region[0..page_size], 0);
        const a_middle = writeString(region, 256, length, 'b');
        try checkPlacement(a_middle, writeString(region, tail, length, 'a'), dest);
        // `a` at the page start: a 16-byte load is always safe there, so this
        // runs the vector path and not only the scalar fallback.
        @memset(region[0..page_size], 0);
        const d_middle = writeString(region, 256, length, 'd');
        try checkPlacement(writeString(region, 0, length, 'c'), d_middle, dest);
    }
}
