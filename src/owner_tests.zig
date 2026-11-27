// SPDX-License-Identifier: Apache-2.0

//! Contract tests for ownership: the interning table and the token path.
//!
//! Covers the two properties the table exists for (equal bytes intern to one
//! slice, and exhaustion is a handled error, never a crash or a rehash), the
//! arena and length bounds, and the production path through
//! `token_pool.acquire_interned`, including that a failed intern hands the
//! token slot back. Gate: run through `src/zibra.zig` (`zig build test-src`).

const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

const constants = @import("constants.zig");
const owner = @import("owner.zig");
const string_map = @import("stdx/string_map.zig");
const token_pool = @import("token/token_pool.zig");
const types = @import("types.zig");

/// Small table: two names of eight bytes at most, sixteen arena bytes.
const SmallTable = string_map.string_map_type(2, 16, 8);

/// One production-sized table, declared once like the engine's.
var production_names: owner.NameTable = .{};

test "owner: interning the same name twice yields the same slice" {
    var table: SmallTable = .{};
    const first = try table.intern("ident");
    const second = try table.intern("ident");
    try testing.expectEqual(first.ptr, second.ptr);
    try testing.expectEqualStrings("ident", second);
    try testing.expectEqual(@as(usize, 1), table.count());
    // A different name gets a different slot, and the first is untouched.
    const other = try table.intern("oper");
    try testing.expect(other.ptr != first.ptr);
    try testing.expectEqualStrings("ident", first);
    try testing.expectEqual(@as(usize, 2), table.count());
    try testing.expect(table.home != 0);
}

test "owner: lookup finds interned names and misses strangers" {
    var table: SmallTable = .{};
    const key = try table.intern("key");
    try testing.expectEqual(key.ptr, table.lookup("key").?.ptr);
    try testing.expectEqual(@as(?[]const u8, null), table.lookup("ke"));
    try testing.expectEqual(@as(?[]const u8, null), table.lookup("keys"));
    // Over-long names are not looked up (and never truncated to a hit).
    try testing.expectEqual(@as(?[]const u8, null), table.lookup("keyboard"));
    try testing.expect(table.owns(key));
    try testing.expect(!table.owns("key"));
}

test "owner: capacity exhaustion is a handled error" {
    var table: SmallTable = .{};
    const first = try table.intern("aa");
    const second = try table.intern("bb");
    assert(first.len == 2 and second.len == 2);
    // The table is full: a new name is an error, not a crash or a grown table.
    try testing.expectError(error.TableFull, table.intern("cc"));
    // Everything already interned is still readable, and re-interning is a hit
    // rather than an exhaustion error.
    try testing.expectEqual(first.ptr, table.lookup("aa").?.ptr);
    try testing.expectEqual(second.ptr, (try table.intern("bb")).ptr);
    try testing.expectEqual(@as(usize, 2), table.count());
    try testing.expectEqual(table.capacity(), table.count());
}

test "owner: an over-long name is refused, never truncated" {
    var table: SmallTable = .{};
    try testing.expectError(error.NameTooLong, table.intern("123456789"));
    try testing.expectEqual(@as(usize, 0), table.count());
    try testing.expectEqual(@as(?[]const u8, null), table.lookup("12345678"));
    try testing.expectEqualStrings("12345678", try table.intern("12345678"));
}

test "owner: an exhausted arena is a handled error" {
    const ArenaTable = string_map.string_map_type(4, 8, 8);
    var table: ArenaTable = .{};
    _ = try table.intern("abcd");
    _ = try table.intern("efgh");
    try testing.expectEqual(@as(usize, 0), table.bytes_available());
    try testing.expectError(error.OutOfBytes, table.intern("ij"));
    try testing.expectEqual(@as(usize, 2), table.count());
    // A hit needs no arena bytes, so a full arena still deduplicates.
    try testing.expectEqualStrings("abcd", try table.intern("abcd"));
}

test "owner: interned class and file name come from the table, text does not" {
    const token = try owner.intern_token(&production_names, "int", "type", "a.c", 3, 7);
    try testing.expectEqualStrings("int", token.text);
    try testing.expectEqualStrings("type", token.class);
    try testing.expectEqualStrings("a.c", token.filename.?);
    try testing.expectEqual(@as(i32, 3), token.line);
    try testing.expectEqual(@as(i32, 7), token.sequence);
    token.validate();
    // `class` and `filename` are the table's slices...
    try testing.expect(owner.holds(&production_names, token.class));
    try testing.expect(owner.holds(&production_names, token.filename.?));
    try testing.expect(production_names.owns(token.class));
    // ...while `text` borrows the caller's buffer, which is not in the table.
    try testing.expect(!production_names.owns(token.text));
    // A second token with the same class shares the same slice.
    const twin = try owner.intern_token(&production_names, "int", "type", "a.c", 4, 8);
    try testing.expectEqual(token.class.ptr, twin.class.ptr);
    try testing.expectEqual(token.filename.?.ptr, twin.filename.?.ptr);
}

test "owner: a null file name stays null and a long path fits the table" {
    const token = try owner.intern_token(&production_names, "x", "ident", null, 1, 0);
    try testing.expectEqual(@as(?[]const u8, null), token.filename);
    var path: [constants.path_max]u8 = @splat('p');
    const deep = try owner.intern_token(&production_names, "x", "ident", &path, 1, 1);
    try testing.expectEqual(@as(usize, constants.path_max), deep.filename.?.len);
    try testing.expect(production_names.owns(deep.filename.?));
    deep.validate();
}

test "owner: a failed intern hands the token slot back to the pool" {
    const Pool = token_pool.token_pool_type(2);
    var pool: Pool = .{};
    var over_long: [constants.path_max + 1]u8 = @splat('q');
    const before = pool.available();
    try testing.expectError(error.NameTooLong, pool.acquire_interned(
        &production_names,
        "x",
        "ident",
        &over_long,
        1,
        0,
    ));
    try testing.expectEqual(before, pool.available());
    const token = (try pool.acquire_interned(
        &production_names,
        "x",
        "ident",
        "b.c",
        1,
        0,
    )).?;
    try testing.expectEqual(before - 1, pool.available());
    try testing.expect(owner.holds(&production_names, token.class));
    pool.release(token);
    try testing.expectEqual(before, pool.available());
}

test "owner: the production table is sized from constants.zig" {
    try testing.expectEqual(constants.name_count_max, owner.NameTable.count_max_of);
    try testing.expectEqual(constants.name_bytes_max, owner.NameTable.bytes_max_of);
    try testing.expectEqual(constants.path_max, owner.NameTable.length_max_of);
    try testing.expect(@sizeOf(owner.NameTable) >= constants.name_bytes_max);
    // Every open file's full path, twice, plus the class names beside them.
    try testing.expect(constants.name_bytes_max >= 2 * constants.file_count_max *
        constants.path_max);
    try testing.expectEqual(constants.name_count_max, production_names.capacity());
}
