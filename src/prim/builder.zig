// SPDX-License-Identifier: Apache-2.0

//! Building one token: the record, its text, and the worker's chain.
//!
//! `new_prim` is where every token in the engine is born: `process_line`
//! (`line.zig`), the lexer's `basic_prim` and the repair passes all end here.
//! It takes a text and an optional class, records the position the worker's
//! `Pre` is at (`seq`, `lnr`, `fnm` and the three nesting levels), links the
//! record after the worker's tail, and returns 0 only when the file is a
//! system header the user did not ask for.
//!
//! Two allocation paths exist because `-stream 1` reuses records:
//! `recycle_token` (`tokens.zig`) pushes spent records onto `free_tokens`,
//! bucketed by their text length, and `new_prim` pops from the bucket that
//! matches the new text. A popped record keeps its text buffer when it is big
//! enough — that is the whole point of the bucket — and a fresh one is
//! allocated with the C's caller ids (128 for the record, 127/144 for the
//! text, 129 for the class) so the heap's accounting is unchanged. The recycled
//! record is zeroed first, so no stale link can leak into the chain.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const buckets = @import("buckets.zig");
const heap = @import("heap.zig");
const state = @import("state.zig");

const Prim = abi.Prim;
const Pre = abi.Pre;

/// The recycle lists, C `static Prim *free_tokens[NBUCKETS]`: bucket 0 holds
/// records whose text is empty or longer than the largest bucket.
pub var free_tokens: [abi.bucket_count]?*Prim = @splat(null);

/// C `basic_prim`: a token with no class, from raw text.
pub export fn basic_prim(arg_s: [*c]const u8, arg_cid: c_int) void {
    assert(arg_s != null);
    assert(arg_cid >= 0);
    assert(arg_cid < abi.Ncore);
    _ = new_prim(arg_s, null, arg_cid);
}

/// C `new_prim`: the record for `s`, classed `t`, at worker `cid`'s position.
///
/// Returns 0 when the file under construction is a system header and
/// `-allheaders` was not given: the token is not part of the chain at all.
pub fn new_prim(arg_s: [*c]const u8, arg_t: [*c]const u8, cid: c_int) c_int {
    abi.c_assert(cid >= 0 and cid < abi.Ncore, "cid >= 0 && cid < Ncore", 487, "new_prim");
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    const record = abi.worker(cid);
    if (skip_header(record)) return 0;
    const length: c_int = if (arg_s != null)
        @bitCast(@as(c_uint, @truncate(abi.strlen(arg_s))))
    else
        0;
    assert(length >= 0);
    const bucket = buckets.bucket_for(length);
    const token = if (abi.stream == 1 and free_tokens[bucket] != null)
        reuse(arg_s, length, bucket, cid)
    else
        fresh(arg_s, length, cid);
    place(token, record);
    token.typ = if (arg_t != null)
        heap.dupe(arg_t, cid, 129)
    else
        abi.empty_string();
    attach(record, token);
    return 1;
}

/// C's header test: a `/usr/` name that does not start with `./` is skipped.
fn skip_header(record: *Pre) bool {
    assert(record.lex_count >= 0);
    if (abi.all_headers != 0) return false;
    if (abi.strstr(record.lex_fname, abi.header_prefix) == null) return false;
    const local = abi.strncmp(record.lex_fname, "./", 2) == 0;
    assert(abi.header_prefix.len == 5);
    return !local;
}

/// A spent record from the recycle list, refilled with `s`.
fn reuse(arg_s: [*c]const u8, length: c_int, bucket: usize, cid: c_int) *Prim {
    assert(bucket < abi.bucket_count);
    assert(cid >= 0);
    const token = free_tokens[bucket] orelse unreachable;
    free_tokens[bucket] = token.nxt;
    state.tfree += 1;
    if (token.len > 0 and token.len >= length) {
        // The buffer is big enough: overwrite it in place.
        const text: [*c]u8 = token.txt orelse abi.die_like_c();
        abi.c_assert(
            abi.strlen(text) == abi.as_ulong(token.len),
            "p->txt && strlen(p->txt) == (ulong) p->len",
            508,
            "new_prim",
        );
        _ = abi.strcpy(text, arg_s);
    } else if (length > 0) {
        token.txt = heap.dupe(arg_s, cid, 127);
    } else {
        token.txt = abi.empty_string();
    }
    token.len = @truncate(length);
    token.nxt = null;
    assert(token.nxt == null);
    return token;
}

/// A record from the worker's heap, filled with `s`.
fn fresh(arg_s: [*c]const u8, length: c_int, cid: c_int) *Prim {
    assert(length >= 0);
    assert(cid >= 0);
    const token = heap.block(Prim, @sizeOf(Prim), cid, 128);
    token.len = @truncate(length);
    state.tnew += 1;
    if (length > 0) {
        token.txt = heap.dupe(arg_s, cid, 144);
    } else {
        token.txt = abi.empty_string();
    }
    return token;
}

/// C `new_prim`'s position block: the counters the token inherits, in order.
fn place(token: *Prim, record: *Pre) void {
    assert(record.lex_count >= 0);
    assert(record.lex_lineno >= 0);
    token.seq = record.lex_count;
    token.lnr = record.lex_lineno;
    token.fnm = @ptrCast(record.lex_fname);
    token.jmp = null;
    token.bound = null;
    token.curly = record.lex_curly;
    token.round = record.lex_roundb;
    token.bracket = record.lex_bracket;
    record.lex_count += 1;
    assert(token.seq < record.lex_count);
}

/// C `new_prim`'s list half: link the token after the worker's tail.
fn attach(record: *Pre, token: *Prim) void {
    assert(token.nxt == null);
    if (abi.tail(record)) |last| {
        last.nxt = token;
        token.prv = last;
    } else {
        abi.set_head(record, token);
    }
    abi.set_tail(record, token);
    assert(abi.tail(record) == token);
}

comptime {
    // The bucket count is the C's `NBUCKETS`, and `len` is a `short`.
    assert(abi.bucket_count == 128);
    assert(@sizeOf(c_short) == 2);
    assert(@offsetOf(Prim, "len") == 42);
    assert(@offsetOf(Prim, "nxt") == 48);
}
