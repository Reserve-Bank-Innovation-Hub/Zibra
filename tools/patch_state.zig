// SPDX-License-Identifier: Apache-2.0

//! Move one generated state definition into its hand-written owner.
//!
//! Both patch tools meet the same problem: the copy of a generated unit still
//! defines a file-scope variable that a hand-written module now wants to own.
//! The copy's definition has to become a declaration, and the two definitions
//! have to agree — otherwise one variable quietly becomes two, with the
//! generated half reading a stale initial value.
//!
//! `undefine` does both in one count-checked step. It finds exactly one
//! `pub export var NAME: KIND = INIT;` in the copy, reads the `pub export var
//! NAME: ...;` definition of the same name from the owner file named by the
//! caller, compares type and initial value, and only then rewrites the copy's
//! definition as `pub extern var NAME: KIND;`. Any disagreement is an error and
//! the copy is left untouched.
//!
//! The comparison ignores layout, treats `@import("std").` and `std.` as the
//! same module, and treats `[*c]T` and `?*T` as the same pointer: the copy
//! keeps the translator's spelling and the hand-written files use whichever
//! the code around them needs.

const std = @import("std");
const assert = std.debug.assert;

/// Largest generated unit or hand-written file this step reads: 8 MiB.
pub const source_max = 8 * 1024 * 1024;

/// One generated definition whose storage lives in a hand-written file: the C
/// name and the file that defines it as `pub export var`.
pub const Owned = struct { name: []const u8, owner: []const u8 };

/// The parts of one `pub export var name: kind = init;` definition.
const Definition = struct {
    kind: []const u8,
    init: []const u8,
    end: usize,
};

/// Turns `pub export var name: kind = init;` into `pub extern var name: kind;`
/// after proving that `item.owner` defines the same name with the same type and
/// the same initial value. The storage then has one owner, and the copy reads
/// it through the C symbol exactly as another unit would.
pub fn undefine(
    io: std.Io,
    allocator: std.mem.Allocator,
    source: []const u8,
    item: Owned,
) ![]const u8 {
    assert(item.name.len > 0);
    assert(item.owner.len > 0);
    assert(source.len <= source_max);
    const head = try std.fmt.allocPrint(allocator, "pub export var {s}: ", .{item.name});
    defer allocator.free(head);
    if (std.mem.count(u8, source, head) != 1) return error.OwnedStateChanged;
    const start = std.mem.find(u8, source, head).?;
    const here = definition_at(source, start + head.len) orelse
        return error.OwnedStateMalformed;
    try require_same_definition(io, allocator, item, here);
    const replacement = try std.fmt.allocPrint(
        allocator,
        "pub extern var {s}: {s};",
        .{ item.name, here.kind },
    );
    defer allocator.free(replacement);
    const output = try std.mem.concat(allocator, u8, &.{
        source[0..start],
        replacement,
        source[here.end + 1 ..],
    });
    assert(std.mem.count(u8, output, head) == 0);
    assert(std.mem.find(u8, output, replacement) != null);
    return output;
}

/// Fails unless `owner` holds the definition the copy has.
fn require_same_definition(
    io: std.Io,
    allocator: std.mem.Allocator,
    item: Owned,
    here: Definition,
) !void {
    assert(item.owner.len > 0);
    assert(here.end > 0);
    const owner = try std.Io.Dir.cwd().readFileAlloc(
        io,
        item.owner,
        allocator,
        .limited(source_max),
    );
    const head = try std.fmt.allocPrint(allocator, "pub export var {s}: ", .{item.name});
    defer allocator.free(head);
    if (std.mem.count(u8, owner, head) != 1) return error.OwnerStateMissing;
    const start = std.mem.find(u8, owner, head).?;
    const there = definition_at(owner, start + head.len) orelse
        return error.OwnerStateMalformed;
    if (!same_text(allocator, here.kind, there.kind)) return error.OwnerTypeDiffers;
    if (!same_text(allocator, here.init, there.init)) return error.OwnerValueDiffers;
}

/// The `kind = init;` following `at`, with surrounding blanks trimmed.
fn definition_at(source: []const u8, at: usize) ?Definition {
    assert(at < source.len);
    const equals = std.mem.findPos(u8, source, at, " = ") orelse return null;
    const kind = std.mem.trim(u8, source[at..equals], " \n");
    const init_start = equals + " = ".len;
    const end = initializer_end(source, init_start) orelse return null;
    const init = std.mem.trim(u8, source[init_start..end], " \n");
    if (kind.len == 0 or init.len == 0) return null;
    return .{ .kind = kind, .init = init, .end = end };
}

/// The index of the `;` that ends an initialiser: the first one outside
/// brackets, braces and string literals.
fn initializer_end(source: []const u8, start: usize) ?usize {
    assert(start < source.len);
    var depth: usize = 0;
    var index = start;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '"', '\'' => index = quoted_end(source, index, source[index]),
            '(', '[', '{' => depth += 1,
            ')', ']', '}' => depth -= 1,
            ';' => if (depth == 0) return index,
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

/// Whether two Zig fragments say the same thing: blanks do not count,
/// `@import("std").` and `std.` name the same module, and `[*c]T` and `?*T`
/// are the same pointer (the hand-written files use whichever spelling the
/// code around them needs, the copy keeps the translator's).
fn same_text(allocator: std.mem.Allocator, left: []const u8, right: []const u8) bool {
    assert(left.len > 0);
    assert(right.len > 0);
    const a = normalise(allocator, left) catch return false;
    const b = normalise(allocator, right) catch return false;
    return std.mem.eql(u8, a, b);
}

/// `text` without blanks, `@import("std").` or a leading `std.`.
fn normalise(allocator: std.mem.Allocator, text: []const u8) ![]const u8 {
    assert(text.len <= source_max);
    var out: std.ArrayList(u8) = .empty;
    var index: usize = 0;
    while (index < text.len) : (index += 1) {
        const byte = text[index];
        if (byte == ' ' or byte == '\t' or byte == '\n' or byte == '\r') continue;
        const rest = text[index..];
        if (std.mem.startsWith(u8, rest, "@import(\"std\").")) {
            index += "@import(\"std\").".len - 1;
            continue;
        }
        const previous = if (out.items.len > 0) out.items[out.items.len - 1] else 0;
        if (std.mem.startsWith(u8, rest, "std.") and !is_name_byte(previous)) {
            index += "std.".len - 1;
            continue;
        }
        if (std.mem.startsWith(u8, rest, "[*c]")) {
            try out.appendSlice(allocator, "?*");
            index += "[*c]".len - 1;
            continue;
        }
        try out.append(allocator, byte);
    }
    assert(out.items.len <= text.len);
    return out.items;
}

/// Whether `byte` can be part of a Zig identifier.
fn is_name_byte(byte: u8) bool {
    return std.ascii.isAlphanumeric(byte) or byte == '_' or byte == '@';
}
