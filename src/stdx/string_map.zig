// SPDX-License-Identifier: Apache-2.0

//! A fixed-capacity interned string table: equal bytes are stored once.
//!
//! Cobra copies a token's class with `hmalloc`+`strcpy` (`new_prim`,
//! `cobra_prim.c`) and leaves the file name pointing into the shared `Files`
//! registry. Tiger Style forbids allocation after startup, so the rewrite keeps
//! one table of names, sized from `constants.zig`, and hands out slices into
//! it: the same bytes always yield the same slice, so a token stores a pointer
//! to shared text instead of a copy per token, and two equal names compare
//! equal by pointer as well as by value.
//!
//! Trade-offs, stated so the design can be rejected from here:
//!
//!   * Open addressing with linear probing over `count_max` cells, no
//!     deletion (a name is interned once and lives for the run), so there are
//!     no tombstones and `count_max` distinct names always fit.
//!   * Names are packed into one arena of `bytes_max` bytes with per-slot
//!     offset and length: the slot count and the byte budget are independent,
//!     so 64 long file paths cannot starve hundreds of short class names. A
//!     single name is bounded by `length_max`; longer is `error.NameTooLong`,
//!     never a truncation.
//!   * Exhaustion is `error.TableFull` or `error.OutOfBytes`, never a crash
//!     and never a rehash: both capacities come from `constants.zig` and are a
//!     startup decision.
//!   * Slices handed out point into the table's own arena, so the table must
//!     keep its address for the whole run. `intern` locks the address on the
//!     first call and asserts it on every later call, which turns an accidental
//!     copy of the table into a panic instead of two divergent name sets.
//!   * Not thread-safe and not shared between workers: one table per run, with
//!     pointer equality meaningful only within that table.
//!
//! Every loop is bounded: the probe count by `count_max`, the copy by
//! `length_max`, the arena by `bytes_max`.

const std = @import("std");
const assert = std.debug.assert;

/// A table of at most `count_max` distinct names, `bytes_max` bytes in total,
/// each at most `length_max` bytes.
pub fn string_map_type(
    comptime count_max: usize,
    comptime bytes_max: usize,
    comptime length_max: usize,
) type {
    assert(count_max > 0);
    assert(count_max < std.math.maxInt(u32));
    assert(bytes_max > 0);
    assert(bytes_max <= std.math.maxInt(u32));
    assert(length_max > 0);
    assert(length_max <= std.math.maxInt(u16));
    assert(length_max <= bytes_max);
    return struct {
        const Self = @This();

        /// Handled failures: the name is too long, no slot is free, or the
        /// arena is full.
        pub const Error = error{ NameTooLong, TableFull, OutOfBytes };

        /// Distinct names the table can hold.
        pub const count_max_of: usize = count_max;
        /// Bytes the table can store across all names.
        pub const bytes_max_of: usize = bytes_max;
        /// Longest single name the table stores.
        pub const length_max_of: usize = length_max;

        /// Bytes of every interned name, packed in intern order.
        arena: [bytes_max]u8 = @splat(0),
        /// Where each slot's name starts in `arena`.
        offsets: [count_max]u32 = @splat(0),
        /// Length of each slot's name.
        lengths: [count_max]u16 = @splat(0),
        /// Open-addressed index: slot number plus one, 0 when the probe cell
        /// has never been used.
        slots: [count_max]u32 = @splat(0),
        /// Slots in use; also the next slot to fill.
        used: usize = 0,
        /// Arena bytes in use.
        bytes_used: usize = 0,
        /// Address of the table, locked by the first `intern` (`0` = unlocked).
        home: usize = 0,

        /// A hit and its probe cell, or the first free cell when the name is
        /// absent. When the table is full and the name absent, `slot` is null
        /// and `position` is meaningless.
        const Location = struct { position: usize, slot: ?usize };

        /// Interned names, monotonic within one run.
        pub fn count(map: *const Self) usize {
            assert(map.used <= count_max);
            assert(map.home == 0 or map.home == @intFromPtr(map));
            return map.used;
        }

        /// Distinct names the table can hold.
        pub fn capacity(map: *const Self) usize {
            _ = map;
            assert(count_max > 0);
            assert(length_max <= bytes_max);
            return count_max;
        }

        /// Arena bytes still free.
        pub fn bytes_available(map: *const Self) usize {
            assert(map.bytes_used <= bytes_max);
            assert(map.used <= count_max);
            return bytes_max - map.bytes_used;
        }

        /// The interned slice for `name`, or null when it was never interned.
        pub fn lookup(map: *const Self, name: []const u8) ?[]const u8 {
            assert(map.used <= count_max);
            assert(map.home == 0 or map.home == @intFromPtr(map));
            if (name.len > length_max) return null;
            const found = map.find(name);
            const slot = found.slot orelse return null;
            return map.name_at(slot);
        }

        /// The canonical slice for `name`, copying the bytes on first use.
        pub fn intern(map: *Self, name: []const u8) Error![]const u8 {
            if (name.len > length_max) return Error.NameTooLong;
            assert(map.used <= count_max);
            const found = map.find(name);
            if (found.slot) |slot| return map.name_at(slot);
            if (map.used == count_max) return Error.TableFull;
            if (name.len > map.bytes_available()) return Error.OutOfBytes;
            map.lock_address();
            const slot = map.used;
            const start = map.bytes_used;
            @memcpy(map.arena[start..][0..name.len], name);
            map.offsets[slot] = @intCast(start);
            map.lengths[slot] = @intCast(name.len);
            map.bytes_used += name.len;
            map.slots[found.position] = @intCast(slot + 1);
            map.used += 1;
            const owned = map.name_at(slot);
            assert(owned.len == name.len);
            assert(std.mem.eql(u8, owned, name));
            return owned;
        }

        /// The slice stored in `slot`, which lives as long as the table.
        pub fn name_at(map: *const Self, slot: usize) []const u8 {
            assert(slot < map.used);
            assert(map.used <= count_max);
            const start = map.offsets[slot];
            const length = map.lengths[slot];
            assert(@as(usize, length) <= length_max);
            return map.arena[start..][0..length];
        }

        /// True when non-empty `bytes` points inside this table's used arena,
        /// i.e. the slice is one this table handed out.
        pub fn owns(map: *const Self, bytes: []const u8) bool {
            assert(map.bytes_used <= bytes_max);
            if (bytes.len == 0) return false;
            const base = @intFromPtr(&map.arena[0]);
            const end = base + map.bytes_used;
            const start = @intFromPtr(bytes.ptr);
            assert(end >= base);
            return start >= base and start + bytes.len <= end;
        }

        /// Probes at most `count_max` cells; a full table with an absent name
        /// returns a null slot.
        fn find(map: *const Self, name: []const u8) Location {
            assert(name.len <= length_max);
            assert(map.used <= count_max);
            const start = std.hash.Wyhash.hash(0x7a, name) % count_max;
            var probes: usize = 0;
            while (probes < count_max) : (probes += 1) {
                const position = (start + probes) % count_max;
                const cell = map.slots[position];
                if (cell == 0) return .{ .position = position, .slot = null };
                const slot = cell - 1;
                assert(slot < map.used);
                if (map.lengths[slot] == name.len and
                    std.mem.eql(u8, map.name_at(slot), name))
                {
                    return .{ .position = position, .slot = slot };
                }
            }
            // Every probe cell was occupied, so every slot is in use.
            assert(map.used == count_max);
            return .{ .position = 0, .slot = null };
        }

        /// Locks the table's address on the first interned name; a copy made
        /// afterwards fails the assertion rather than splitting the name set.
        fn lock_address(map: *Self) void {
            const address = @intFromPtr(map);
            assert(address != 0);
            if (map.home == 0) map.home = address;
            assert(map.home == address);
        }
    };
}
