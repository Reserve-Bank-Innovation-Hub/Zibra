// SPDX-License-Identifier: Apache-2.0

//! The token-retabling map: `map`, `load_map` and its worker.
//!
//! `load_map` reads a two-column file (`pattern type` per line) into a
//! 256-bucket hash table keyed by the sum of the pattern's bytes, then runs
//! `map_range` over every core to retype the tokens whose text the table names.
//! The C keeps the buckets in a file-static array; the rewrite keeps them in
//! `state.zig` so the worker and the loader share one table.
//!
//! The file itself is caller data: a missing file falls back to the rules
//! directory, a malformed line stops the read after the C's error, and the map
//! is applied only after the file is closed.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");

/// The line buffer `load_map` fills from the file, 1024 bytes in the C.
const line_max: usize = 1024;

extern var C_BASE: [*c]const u8;

/// `map_range`: retypes the tokens whose text has a map entry.
pub fn map_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const cid: [*c]c_int = @ptrCast(@alignCast(arg));
    assert(cid.* >= 0 and cid.* < prim.Ncore);
    const range = prim.tokrange[@intCast(cid.*)];
    assert(range != null);
    var count: c_int = 0;
    var r = range.*.from;
    if (range.*.upto == null) {
        range.*.param = 0;
        return null;
    }
    const stop = range.*.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        var hash: c_int = 0;
        var cursor: [*c]const u8 = r.?.txt;
        while (cursor[0] != 0) : (cursor += 1) hash +%= cursor[0];
        const entry = lookup(hash, r.?.txt);
        if (entry == null) continue;
        r.?.typ = entry.?.typ;
        count += 1;
    }
    range.*.param = count;
    return null;
}

/// The bucket walk of `map_range`: the entry whose text equals `text`.
fn lookup(hash: c_int, text: ?[*:0]u8) ?*abi.Map {
    assert(@intFromPtr(text) != 0);
    assert(text != null);
    assert(abi.max_map_buckets == 256);
    var entry = state.remap[@intCast(hash & 255)];
    while (entry != null) : (entry = entry.*.nxt) {
        if (abi.strcmp(@ptrCast(entry.*.txt), @ptrCast(text)) == 0) return entry;
    }
    return null;
}

/// `load_map`: reads `pattern type` lines into the map, then applies it.
pub export fn load_map(path: [*c]u8) callconv(.c) void {
    assert(path != null);
    assert(line_max <= 4096);
    var fd = abi.fopen(path, "r");
    if (fd == null) {
        fd = open_from_base(path);
        if (fd == null) {
            _ = abi.fprintf(abi.stderr(), "error: no such file '%s'\n", path);
            return;
        }
    }
    read_entries(fd);
    _ = abi.fclose(fd);
    prim.run_threads(map_range);
}

/// The `C_BASE` fallback of `load_map`; prints the C's name-too-long error.
fn open_from_base(path: [*c]u8) [*c]abi.FILE {
    assert(path != null);
    assert(C_BASE != null);
    var buf: [line_max]u8 = undefined;
    if (abi.strlen(path) + abi.strlen(C_BASE) + 1 >= buf.len) {
        _ = abi.fprintf(abi.stderr(), "error: name too long '%s/%s'\n", C_BASE, path);
        return null;
    }
    _ = abi.snprintf(@ptrCast(&buf), buf.len, "%s/%s", C_BASE, path);
    return abi.fopen(@ptrCast(&buf), "r");
}

/// The line loop of `load_map`: parse two fields, hash, insert.
fn read_entries(fd: [*c]abi.FILE) void {
    assert(fd != null);
    assert(line_max == 1024);
    var buf: [line_max]u8 = undefined;
    var pattern: [line_max]u8 = undefined;
    var kind: [line_max]u8 = undefined;
    while (abi.fgets(@ptrCast(&buf), line_max, fd) != null) {
        const fields = abi.sscanf(
            @ptrCast(&buf),
            "%s %s",
            @as([*c]u8, @ptrCast(&pattern)),
            @as([*c]u8, @ptrCast(&kind)),
        );
        if (fields != 2) {
            const line: [*c]const u8 = @ptrCast(&buf);
            _ = abi.fprintf(abi.stderr(), "error: bad map input '%s'\n", line);
            break;
        }
        insert(@ptrCast(&pattern), @ptrCast(&kind));
    }
}

/// One `load_map` insert: copy both fields and push onto the bucket.
fn insert(pattern: [*c]const u8, kind: [*c]const u8) void {
    assert(@sizeOf(abi.Map) == 24);
    assert(pattern != null and kind != null);
    var hash: c_int = 0;
    var cursor = pattern;
    while (cursor[0] != 0) : (cursor += 1) hash +%= cursor[0];
    const raw = abi.emalloc(@sizeOf(abi.Map), 62);
    const entry: *abi.Map = @ptrCast(@alignCast(raw));
    assert(@intFromPtr(entry) != 0);
    entry.txt = @ptrCast(@alignCast(abi.emalloc(abi.strlen(pattern) + 1, 63)));
    _ = abi.strcpy(entry.txt, pattern);
    entry.typ = @ptrCast(@alignCast(abi.emalloc(abi.strlen(kind) + 1, 64)));
    _ = abi.strcpy(entry.typ, kind);
    const bucket: usize = @intCast(hash & 255);
    entry.nxt = state.remap[bucket];
    state.remap[bucket] = entry;
}
