// SPDX-License-Identifier: Apache-2.0

//! Delete the C prelude and `zb_*` scaffolding a patched copy no longer uses.
//!
//! A generated unit carries three things besides its translated code: the
//! libc prelude translate-c emits (`strlen` and friends as Zig bodies, plus the
//! math comparators the header macros expand to), the `zb_*` string helpers
//! `tools/libc_scanners.zig` injects as the `zibra_libc` container, and the
//! generator's own `__zibra_*` tail helpers. Once every translated body that
//! called them is a delegation wrapper into a hand-written module, they are
//! dead weight: `zibra` defines its own primitives in the module that needs
//! them, and a copy that still defines `strlen` would be a second source of
//! truth for a C function.
//!
//! `drop` proves the set empty before it writes anything:
//!
//!   1. each shim's definition is located by an exact marker at a line start,
//!      and must occur exactly once — a renamed or reformatted declaration
//!      fails the step instead of leaving the shim behind;
//!   2. every occurrence of the name outside the definitions being removed is
//!      counted. A surviving body that still calls a shim is an error, so the
//!      build stops here with the name and the copy instead of producing a unit
//!      that links against nothing;
//!   3. only then are the definitions spliced out, and the output is checked
//!      once more for the names.
//!
//! The step is idempotent: a shim whose marker is absent is skipped, provided
//! the name is also absent from the file. Comments and string literals are
//! blanked before a name is searched for, so a token spelling such as `"strcmp"`
//! in a keyword table is not a reference.

const std = @import("std");
const assert = std.debug.assert;

/// Largest generated copy this step reads: 8 MiB.
const source_max = 8 * 1024 * 1024;

/// Most shims one copy may drop. `all` lists 34.
pub const shim_max = 48;

/// One deletable declaration and the exact text its definition starts with.
pub const Shim = struct {
    /// The C name, used for the reference check and the assertions.
    name: []const u8,
    /// The bytes the definition starts with, at the start of a line.
    marker: []const u8,
};

/// The libc prelude wrappers translate-c emits for the six primitives, in the
/// order the headers declare them.
pub const primitives = [_]Shim{
    .{ .name = "strncpy", .marker = "pub fn strncpy(" },
    .{ .name = "strcmp", .marker = "pub fn strcmp(" },
    .{ .name = "strncmp", .marker = "pub fn strncmp(" },
    .{ .name = "strchr", .marker = "pub fn strchr(" },
    .{ .name = "strstr", .marker = "pub fn strstr(" },
    .{ .name = "strlen", .marker = "pub fn strlen(" },
};

/// The `<ctype.h>` macro expansion translate-c turns into a function.
pub const ctype = [_]Shim{
    .{ .name = "__isspace", .marker = "pub fn __isspace(" },
};

/// The `zibra_libc` container: the vectorised string helpers
/// `tools/libc_scanners.zig` appends to every unit that declares the six
/// primitives. Dropping the container drops every `zb_*` helper with it; the
/// names are listed so a helper that escaped the container still fails here.
pub const scanners = [_]Shim{
    .{ .name = "zibra_libc", .marker = "const zibra_libc = struct {" },
};

/// Every `zb_*` helper the container defines. Only `scanners` is spliced; these
/// names are asserted absent afterwards.
pub const scanner_helpers = [_][]const u8{
    "zb_builtin", "zb_std",           "zb_assert", "zb_lanes",   "zb_vec",    "zb_page_size",
    "zb_vector",  "zb_zero",          "zb_room",   "zb_load",    "zb_zeros",  "zb_match",
    "zb_first",   "zb_compare_block", "zb_order",  "zb_matches", "zb_strlen", "zb_strncmp",
    "zb_strcmp",  "zb_strchr",        "zb_strstr", "zb_strncpy",
};

/// The `<math.h>` scaffolding `cobra_prog.y` alone pulls in: the bit-cast
/// helpers the comparison macros lower to, the comparisons themselves, and the
/// generator's shift/remainder tail helpers.
pub const floating = [_]Shim{
    .{ .name = "float_bits", .marker = "pub fn float_bits(" },
    .{ .name = "double_bits", .marker = "pub fn double_bits(" },
    .{ .name = "__islessf", .marker = "pub fn __islessf(" },
    .{ .name = "__isless", .marker = "pub fn __isless(" },
    .{ .name = "__islessl", .marker = "pub fn __islessl(" },
    .{ .name = "__islessequalf", .marker = "pub fn __islessequalf(" },
    .{ .name = "__islessequal", .marker = "pub fn __islessequal(" },
    .{ .name = "__islessequall", .marker = "pub fn __islessequall(" },
    .{ .name = "__islessgreaterf", .marker = "pub fn __islessgreaterf(" },
    .{ .name = "__islessgreater", .marker = "pub fn __islessgreater(" },
    .{ .name = "__islessgreaterl", .marker = "pub fn __islessgreaterl(" },
    .{ .name = "__isgreaterf", .marker = "pub fn __isgreaterf(" },
    .{ .name = "__isgreater", .marker = "pub fn __isgreater(" },
    .{ .name = "__isgreaterl", .marker = "pub fn __isgreaterl(" },
    .{ .name = "__isgreaterequalf", .marker = "pub fn __isgreaterequalf(" },
    .{ .name = "__isgreaterequal", .marker = "pub fn __isgreaterequal(" },
    .{ .name = "__isgreaterequall", .marker = "pub fn __isgreaterequall(" },
    .{ .name = "__zibra_shift_count", .marker = "fn __zibra_shift_count(" },
    .{ .name = "__zibra_signed_remainder", .marker = "fn __zibra_signed_remainder(" },
};

/// Module-local data tables nothing reads. `cobra_prog.y`'s `key[]` and
/// `ops[]` are owned by the hand-written `src/parse/lexer_tables.zig`, and the
/// library's four response buffers have no reader left once its handlers are
/// declarations; a table that is read again fails the same reference check as a
/// function.
pub const tables = [_]Shim{
    .{ .name = "key", .marker = "pub var key:" },
    .{ .name = "ops", .marker = "pub var ops:" },
    .{ .name = "ebuf", .marker = "pub var ebuf:" },
    .{ .name = "flst", .marker = "pub var flst:" },
    .{ .name = "qual", .marker = "pub var qual:" },
    .{ .name = "remap", .marker = "pub var remap:" },
};

/// Everything a copy may drop. A group a given copy does not carry is skipped
/// without a write, so all three patch tools pass the same list and a unit that
/// grows one of these declarations cannot slip past.
pub const all = primitives ++ ctype ++ scanners ++ floating ++ tables;

/// One definition to remove.
const Span = struct { start: usize, end: usize };

/// Removes every shim in `shims` from `source`, or fails without a result.
///
/// `source` is the copy a patch tool has just rewritten; `shims` names the
/// declarations that copy must no longer define. A shim that is still called
/// from a surviving body, a marker that occurs twice, and a name that appears
/// without a definition are all errors.
pub fn drop(
    allocator: std.mem.Allocator,
    source: []const u8,
    shims: []const Shim,
) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    assert(shims.len <= shim_max);
    // Names are searched for in a blanked copy of the text, so a comment or a
    // token spelling in a string literal is never mistaken for a call.
    const code = try blank(allocator, source);
    var found: [shim_max]Span = undefined;
    const count = try locate(source, code, shims, &found);
    assert(count <= shims.len and count <= shim_max);
    const output = try splice(allocator, source, found[0..count]);
    assert(output.len <= source.len);
    // Postcondition: no listed name survives as a definition or a reference,
    // and the `zb_*` helpers went with the container that held them.
    const trimmed = try blank(allocator, output);
    for (shims) |shim| assert(!mentions(trimmed, shim.name));
    for (scanner_helpers) |helper| assert(!mentions(trimmed, helper));
    return output;
}

/// Writes the span of every shim definition into `found` and returns how many
/// there are. A shim the copy does not define is skipped, provided the name is
/// not mentioned anywhere either: that is what makes a second run a no-op.
fn locate(
    source: []const u8,
    code: []const u8,
    shims: []const Shim,
    found: *[shim_max]Span,
) !usize {
    assert(code.len == source.len);
    assert(shims.len <= shim_max);
    var count: usize = 0;
    for (shims) |shim| {
        assert(shim.name.len > 0);
        assert(shim.marker.len > 0);
        const marker_hits = std.mem.count(u8, source, shim.marker);
        if (marker_hits == 0) {
            if (mentions(code, shim.name)) return error.ShimReferenceWithoutDefinition;
            continue;
        }
        if (marker_hits != 1) return error.ShimMarkerDuplicated;
        const at = std.mem.find(u8, source, shim.marker).?;
        if (at != 0 and source[at - 1] != '\n') return error.ShimMarkerNotAtLineStart;
        const end = item_end(source, at) orelse return error.ShimDefinitionMalformed;
        assert(end > at);
        found[count] = .{ .start = comment_start(source, at), .end = end };
        count += 1;
    }
    // A surviving body that calls a shim is the one thing this step exists to
    // catch: it would leave the copy referring to a name nothing defines.
    for (shims) |shim| {
        var from: usize = 0;
        while (std.mem.findPos(u8, code, from, shim.name)) |at| {
            from = at + 1;
            if (!identifier_at(code, at, shim.name.len)) continue;
            if (within(found[0..count], at)) continue;
            std.debug.print("shim {s} is still referenced at byte {d}\n", .{ shim.name, at });
            return error.ShimStillReferenced;
        }
    }
    return count;
}

/// `source` without the spans: the whole shim set, or nothing.
fn splice(allocator: std.mem.Allocator, source: []const u8, spans: []Span) ![]const u8 {
    assert(source.len > 0);
    assert(spans.len <= shim_max);
    // The spans are sorted by descending start and each splice only shrinks the
    // text after the spans still to come, so every earlier offset stays valid.
    std.mem.sort(Span, spans, {}, span_before);
    var output: []const u8 = source;
    var removed: usize = 0;
    for (spans) |span| {
        assert(span.start < span.end);
        assert(span.end <= output.len);
        output = try std.mem.concat(allocator, u8, &.{ output[0..span.start], output[span.end..] });
        removed += span.end - span.start;
    }
    assert(output.len + removed == source.len);
    assert(spans.len == 0 or output.len < source.len);
    return output;
}

/// Descending order, so the last definition is spliced first.
fn span_before(_: void, left: Span, right: Span) bool {
    assert(left.end <= source_max);
    assert(right.end <= source_max);
    return left.start > right.start;
}

/// Whether `spans` covers `at`.
fn within(spans: []const Span, at: usize) bool {
    for (spans) |span| {
        assert(span.start < span.end);
        if (span.start <= at and at < span.end) return true;
    }
    return false;
}

/// Whether `name` occurs in `code` spelled exactly, borders not part of a name.
fn identifier_at(code: []const u8, at: usize, length: usize) bool {
    assert(at + length <= code.len);
    assert(length > 0);
    const before_is_name = at > 0 and is_name_byte(code[at - 1]);
    const after = at + length;
    const after_is_name = after < code.len and is_name_byte(code[after]);
    return !before_is_name and !after_is_name;
}

/// Whether `text` mentions `name` anywhere.
fn mentions(text: []const u8, name: []const u8) bool {
    assert(name.len > 0);
    var from: usize = 0;
    while (std.mem.findPos(u8, text, from, name)) |found| {
        from = found + 1;
        if (identifier_at(text, found, name.len)) return true;
    }
    return false;
}

/// Whether `byte` can be part of a Zig identifier.
fn is_name_byte(byte: u8) bool {
    return std.ascii.isAlphanumeric(byte) or byte == '_' or byte == '@';
}

/// The start of the run of `//` comment lines directly above `at`, or `at`.
///
/// `tools/libc_scanners.zig` writes two comment lines above the container it
/// injects; they describe nothing else, so they go with it. A blank line ends
/// the run, which keeps a comment that belongs to the previous declaration.
fn comment_start(source: []const u8, at: usize) usize {
    assert(at < source.len);
    assert(at == 0 or source[at - 1] == '\n');
    var start = at;
    while (start > 0) {
        const previous_end = start - 1;
        const previous_start = if (std.mem.findScalarLast(u8, source[0..previous_end], '\n')) |nl|
            nl + 1
        else
            0;
        const line = source[previous_start..previous_end];
        if (!std.mem.startsWith(u8, line, "//")) break;
        start = previous_start;
    }
    assert(start <= at);
    return start;
}

/// The byte just past the declaration that starts at `at`: its terminating `;`,
/// or its body's closing `}` with the `;` that may follow it.
///
/// A declaration either ends at the first `;` at its own level (`pub var ebuf:
/// [64]u8 = ...;`) or opens one block whose closing brace ends it (`pub fn
/// strlen(...) usize { ... }`). Both shapes are read outside string literals,
/// character literals, `//` comments and `\\` multiline strings, so a `;` or
/// `{` inside a token spelling does not end the item early.
fn item_end(source: []const u8, at: usize) ?usize {
    assert(at < source.len);
    var index = at;
    var line_start = at == 0 or source[at - 1] == '\n';
    while (index < source.len) : (index += 1) {
        const byte = source[index];
        if (byte == '\n') {
            line_start = true;
            continue;
        }
        if (line_start and (byte == ' ' or byte == '\t')) continue;
        if (line_start and byte == '\\' and index + 1 < source.len and source[index + 1] == '\\') {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        line_start = false;
        if (byte == '/' and index + 1 < source.len and source[index + 1] == '/') {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        if (byte == '"' or byte == '\'') {
            index = quoted_end(source, index, byte);
            continue;
        }
        switch (byte) {
            ';' => return line_after(source, index + 1),
            '{' => {
                const close = body_close(source, index) orelse return null;
                var end = close + 1;
                if (end < source.len and source[end] == ';') end += 1;
                return line_after(source, end);
            },
            else => {},
        }
    }
    return null;
}

/// `at`, plus the newline that ends its line: a removed declaration takes its
/// whole line with it, so the copy has no hole where the shim was.
fn line_after(source: []const u8, at: usize) usize {
    assert(at <= source.len);
    if (at < source.len and source[at] == '\n') return at + 1;
    return at;
}

/// The index of the `}` closing the block opened at `open`, skipping string
/// literals, character literals, `//` comments and `\\` multiline strings.
fn body_close(source: []const u8, open: usize) ?usize {
    assert(open < source.len);
    assert(source[open] == '{');
    var depth: usize = 0;
    var index = open;
    var line_start = open == 0 or source[open - 1] == '\n';
    while (index < source.len) : (index += 1) {
        const byte = source[index];
        if (byte == '\n') {
            line_start = true;
            continue;
        }
        if (line_start and (byte == ' ' or byte == '\t')) continue;
        if (line_start and byte == '\\' and index + 1 < source.len and source[index + 1] == '\\') {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        line_start = false;
        if (byte == '/' and index + 1 < source.len and source[index + 1] == '/') {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        if (byte == '"' or byte == '\'') {
            index = quoted_end(source, index, byte);
            continue;
        }
        switch (byte) {
            '{' => depth += 1,
            '}' => {
                depth -= 1;
                if (depth == 0) return index;
            },
            else => {},
        }
    }
    return null;
}

/// The index of the quote that closes the literal opened at `start`.
fn quoted_end(source: []const u8, start: usize, quote: u8) usize {
    assert(start < source.len);
    assert(source[start] == quote);
    var index = start + 1;
    while (index < source.len) : (index += 1) {
        if (source[index] == '\\') {
            index += 1;
            continue;
        }
        if (source[index] == quote) return index;
    }
    return source.len - 1;
}

/// `source` with every comment and literal replaced by blanks, same length.
///
/// A name search runs on this text so a token spelling (`"strcmp"` in a keyword
/// table) or a comment is not mistaken for a call.
fn blank(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    const out = try allocator.dupe(u8, source);
    var index: usize = 0;
    var line_start = true;
    while (index < source.len) : (index += 1) {
        const byte = out[index];
        if (byte == '\n') {
            line_start = true;
            continue;
        }
        if (line_start and (byte == ' ' or byte == '\t')) continue;
        if (line_start and byte == '\\' and index + 1 < source.len and source[index + 1] == '\\') {
            while (index < source.len and out[index] != '\n') : (index += 1) out[index] = ' ';
            continue;
        }
        line_start = false;
        if (byte == '/' and index + 1 < source.len and out[index + 1] == '/') {
            while (index < source.len and out[index] != '\n') : (index += 1) out[index] = ' ';
            continue;
        }
        if (byte == '"' or byte == '\'') {
            const close = quoted_end(out, index, byte);
            for (out[index .. close + 1]) |*cell| cell.* = ' ';
            index = close;
        }
    }
    assert(out.len == source.len);
    return out;
}

const unit = "const __root = @This();\n" ++
    "pub extern fn strcpy(noalias [*c]u8, noalias [*c]const u8) [*c]u8;\n" ++
    "pub fn strlen(zb_s: [*c]const u8) usize {\n" ++
    "    return zibra_libc.zb_strlen(zb_s);\n" ++
    "}\n" ++
    "pub fn strcmp(zb_a: [*c]const u8, zb_b: [*c]const u8) c_int {\n" ++
    "    return zibra_libc.zb_strcmp(zb_a, zb_b);\n" ++
    "}\n" ++
    "pub extern fn strtok(noalias [*c]u8, noalias [*c]const u8) [*c]u8;\n" ++
    "pub var ebuf: [64]u8 = @import(\"std\").mem.zeroes([64]u8);\n" ++
    "// Zibra vectorised C string primitives (Apache-2.0); generated, do not edit.\n" ++
    "// Source: tools/libc_scanners_impl.zig, injected by tools/libc_scanners.zig.\n" ++
    "const zibra_libc = struct {\n" ++
    "    pub fn zb_strlen(zb_s: [*c]const u8) usize {\n" ++
    "        _ = zb_s;\n" ++
    "        return 0;\n" ++
    "    }\n" ++
    "};\n" ++
    "\n" ++
    "pub export fn process() callconv(.c) void {\n" ++
    "    // strlen is not called here.\n" ++
    "    _ = @import(\"zibra_driver\").process.process();\n" ++
    "}\n";

test "the prelude and the scanner container are removed, the rest is kept" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const output = try drop(allocator, unit, &all);
    try std.testing.expect(std.mem.find(u8, output, "fn strlen(") == null);
    try std.testing.expect(std.mem.find(u8, output, "zb_strlen") == null);
    try std.testing.expect(std.mem.find(u8, output, "Zibra vectorised") == null);
    // A declaration without a body ends at its `;`, and the next one survives.
    try std.testing.expect(std.mem.find(u8, output, "pub var ebuf") == null);
    try std.testing.expect(std.mem.find(u8, output, "pub extern fn strcpy(") != null);
    try std.testing.expect(std.mem.find(u8, output, "pub extern fn strtok(") != null);
    try std.testing.expect(std.mem.find(u8, output, "pub export fn process(") != null);
    for (scanner_helpers) |helper| try std.testing.expect(!mentions(output, helper));
    // Idempotent: the second run has nothing to remove and changes nothing.
    const again = try drop(allocator, output, &all);
    try std.testing.expectEqualStrings(output, again);
}

test "a surviving call to a shim fails the step and names it" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const lhs = "@as([*c]const u8, @constCast(\"a\"))";
    const rhs = "@as([*c]const u8, @constCast(\"b\"))";
    const caller = unit ++
        "pub export fn matches() callconv(.c) c_int {\n" ++
        "    return strcmp(" ++ lhs ++ ", " ++ rhs ++ ");\n" ++
        "}\n";
    try std.testing.expectError(error.ShimStillReferenced, drop(allocator, caller, &all));
}

test "a token spelling in a string is not a reference" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const table = unit ++
        "pub var spellings = [_][*c]u8{ @constCast(\"strcmp\"), @constCast(\"strlen\") };\n";
    const output = try drop(allocator, table, &all);
    try std.testing.expect(std.mem.find(u8, output, "strcmp\"") != null);
    try std.testing.expect(std.mem.find(u8, output, "fn strcmp(") == null);
}

test "a duplicated marker and an escaped name both fail" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const twice = unit ++
        "pub fn strlen(zb_s: [*c]const u8) usize {\n    _ = zb_s;\n    return 1;\n}\n";
    try std.testing.expectError(error.ShimMarkerDuplicated, drop(allocator, twice, &all));
    const call_only = "pub fn other() void {\n    _ = zb_strlen(" ++
        "@as([*c]const u8, undefined));\n}\n";
    const helper = comptime [_]Shim{.{ .name = "zb_strlen", .marker = "pub fn zb_strlen(" }};
    try std.testing.expectError(
        error.ShimReferenceWithoutDefinition,
        drop(allocator, call_only, &helper),
    );
    const indented = "const a = 1; " ++
        "pub fn strlen(s: [*c]const u8) usize { _ = s; return 0; }\n";
    try std.testing.expectError(error.ShimMarkerNotAtLineStart, drop(allocator, indented, &all));
}
