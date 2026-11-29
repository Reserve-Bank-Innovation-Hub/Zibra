// SPDX-License-Identifier: Apache-2.0

//! The file table: one hash bucket per name, shared by every pass.
//!
//! Two tables answer the same question — "have I seen this file?" — at two
//! moments. While the workers read, each worker records its own files in
//! `Pre.lex_files` (`remember`, `seenbefore`), so a token can be attributed to
//! the file it came from. After the streams merge, `post_process` moves those
//! records into the one global table here, and every later pass (`findfile`,
//! `listfiles`, `$ARGS` expansion, the JSON writer) reads that one.
//!
//! The table is a fixed array of `NHASH` chains: it allocates nothing of its
//! own, and the records come from the engine heap exactly where the C allocated
//! them (caller ids 130 and 72). The bucket is `hash.zig`'s `fhash`, including
//! its unsigned wrap on bytes above 0x7f, because the bucket a name lands in is
//! observable through `get_file`'s walk order.
//!
//! `get_file` is also the reader the project's checkers call
//! (`src/testing/thread_trace.zig`), so it stays exported here.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const heap = @import("heap.zig");

const Files = abi.Files;
const Prim = abi.Prim;

/// The post-parse table, C `static Files *files[NHASH]`.
pub var files: [abi.hash_max]?*Files = @splat(null);
/// The record `get_file` is walking, C `static Files *frr`.
pub var frr: ?*Files = null;
/// The bucket index `get_file` last looked at, C `static int nfh = -1`.
pub var nfh: c_int = abi.no_bucket;

/// The bucket `index` of the post-parse table.
pub fn bucket(index: usize) ?*Files {
    assert(index < abi.hash_max);
    assert(files.len == abi.hash_max);
    return files[index];
}

/// Puts `entry` at the head of bucket `index`, the C's `files[i] = r`.
pub fn prepend(index: usize, entry: *Files) void {
    assert(index < abi.hash_max);
    assert(entry.s != null);
    entry.nxt = files[index];
    files[index] = entry;
    assert(files[index] == entry);
}

/// C `seen_one`: the record for `name` in bucket `n`; `partial` matches a
/// substring of the name, otherwise the whole of it, over one worker.
pub fn seen_one(n: c_int, name: [*c]const u8, partial: c_int) ?*Files {
    abi.c_assert(
        n >= 0 and n < @as(c_int, abi.hash_max),
        "n >= 0 && n < NHASH",
        422,
        "seen_one",
    );
    assert(name != null);
    assert(n < @as(c_int, abi.hash_max));
    assert(name != null);
    const index: usize = @intCast(n);
    if (partial != 0) {
        var entry = files[index];
        while (entry) |found| : (entry = found.nxt) {
            if (abi.strstr(found.s, name) != null) return found;
        }
        return null;
    }
    var core: c_int = 0;
    while (core < abi.Ncore) : (core += 1) {
        var entry = abi.file_bucket(abi.worker(core), index);
        while (entry) |found| : (entry = found.nxt) {
            if (abi.same(found.s, name)) return found;
        }
    }
    return null;
}

/// C `seenbefore`: the `Files` record for `name`, or null.
pub export fn seenbefore(arg_s: [*c]const u8, arg_partial: c_int) [*c]Files {
    assert(arg_s != null);
    assert(arg_partial == 0 or arg_partial == 1);
    if (arg_partial != 0) {
        var n: c_int = 0;
        while (n < @as(c_int, abi.hash_max)) : (n += 1) {
            if (seen_one(n, arg_s, 1)) |found| return @ptrCast(found);
        }
        return null;
    }
    const found = seen_one(@intCast(abi.hash_bucket(arg_s)), arg_s, 0);
    assert(found == null or found.?.s != null);
    return @ptrCast(found);
}

/// C `already_there`: true when `name` is already in bucket `n`.
pub fn already_there(n: c_int, name: [*c]const u8) c_int {
    abi.c_assert(
        n >= 0 and n < @as(c_int, abi.hash_max),
        "n >= 0 && n < NHASH",
        882,
        "already_there",
    );
    assert(name != null);
    assert(n < @as(c_int, abi.hash_max));
    assert(name != null);
    var entry = files[@intCast(n)];
    while (entry) |found| : (entry = found.nxt) {
        if (abi.same(found.s, name)) return 1;
    }
    return 0;
}

/// C `remember`: record `name` for worker `cid` with its preprocessing words.
pub export fn remember(arg_s: [*c]const u8, arg_imbalance: c_int, arg_cid: c_int) void {
    abi.c_assert(
        arg_cid >= 0 and arg_cid < abi.Ncore,
        "cid >= 0 && cid < Ncore",
        671,
        "remember",
    );
    assert(arg_s != null);
    assert(arg_cid >= 0);
    const record = abi.worker(arg_cid);
    const index = abi.hash_bucket(arg_s);
    const words = abi.get_preproc(arg_cid);
    assert(words != null);
    var entry = abi.file_bucket(record, index);
    while (entry) |found| : (entry = found.nxt) {
        if (abi.same(found.s, arg_s)) return;
    }
    const files_record = heap.block(Files, @sizeOf(Files), arg_cid, 130);
    files_record.s = heap.dupe(arg_s, arg_cid, 130);
    files_record.pp = heap.dupe(words, arg_cid, 130);
    files_record.last_token = abi.tail(record);
    files_record.imbalance = arg_imbalance;
    files_record.first_token = if (abi.previous_tail(record)) |last|
        last.nxt
    else
        abi.head(record);
    abi.set_previous_tail(record, abi.tail(record));
    files_record.nxt = abi.file_bucket(record, index);
    abi.c_assert(index < abi.hash_max, "n < NHASH", 695, "remember");
    assert(index < abi.hash_max);
    abi.set_file_bucket(record, index, files_record);
    assert(abi.file_bucket(record, index) == files_record);
}

/// C `findfile`: the record for an exact name, hashed.
pub export fn findfile(arg_s: [*c]const u8) [*c]Files {
    assert(arg_s != null);
    const index = abi.hash_bucket(arg_s);
    assert(index < abi.hash_max);
    var entry = files[index];
    while (entry) |found| : (entry = found.nxt) {
        if (abi.same(found.s, arg_s)) return @ptrCast(found);
    }
    return null;
}

/// C `clr_files`: empty the post-parse table and its file counter.
pub export fn clr_files() void {
    assert(files.len == abi.hash_max);
    abi.Nfiles = 0;
    for (&files) |*slot| slot.* = null;
    assert(files[0] == null);
}

/// C `reset_fp`: forget where `get_file` was, for the next scan.
pub fn reset_fp() void {
    assert(abi.no_bucket == -1);
    frr = null;
    nfh = abi.no_bucket;
    assert(nfh == abi.no_bucket);
}

/// C `get_file`: the next file name recorded in the post-parse table.
pub export fn get_file(arg_cid: c_int) [*c]u8 {
    assert(arg_cid >= 0);
    assert(arg_cid < abi.Ncore);
    if (frr == null or frr.?.nxt == null) {
        return next_bucket(arg_cid);
    }
    const next = frr.?.nxt orelse return null;
    frr = next;
    install_words(next, arg_cid);
    assert(next.s != null);
    return next.s;
}

/// The C's `while (++nfh < NHASH)`: the first name in the buckets after `nfh`.
///
/// The C keeps incrementing `nfh` on every later call, past `NHASH`, and answers
/// null each time; saturating at `NHASH` keeps that answer without the C's
/// eventual signed overflow.
fn next_bucket(cid: c_int) [*c]u8 {
    assert(cid >= 0);
    assert(nfh >= abi.no_bucket);
    while (true) {
        if (nfh >= @as(c_int, abi.hash_max) - 1) {
            nfh = @as(c_int, abi.hash_max);
            return null;
        }
        nfh += 1;
        const found = files[@intCast(nfh)] orelse continue;
        frr = found;
        install_words(found, cid);
        assert(found.s != null);
        return found.s;
    }
}

/// C's `if (f->pp && strlen(f->pp) > 1) set_preproc(f->pp, cid)`.
fn install_words(entry: *Files, cid: c_int) void {
    assert(cid >= 0);
    assert(entry.s != null);
    const words = entry.pp orelse return;
    if (abi.strlen(words) > 1) {
        abi.set_preproc(@ptrCast(words), cid);
    }
    assert(entry.s != null);
}

comptime {
    // The record the table chains, and the sentinel `nfh` starts from.
    assert(abi.no_bucket < 0);
    assert(@sizeOf(Files) == 48);
    assert(@offsetOf(Files, "first_token") == 24);
    assert(@offsetOf(Prim, "seq") == 28);
}
