// SPDX-License-Identifier: Apache-2.0

//! Joining the workers' token chains into the one chain every pass walks.
//!
//! Each worker accumulates its own chain and its own file table in `Pre`.
//! `post_process` moves the file records into the global table, reports the
//! files whose brackets did not balance, and then links the chains:
//!
//!   * on a rescan (`fromscratch`) the chains are concatenated in worker order
//!     — `pre[0]`, then `pre[1]`, … — and `count` is their sum;
//!   * otherwise the new stream is appended after the chain already walked, so
//!     a `c` command's output follows the previous stream in the same order.
//!
//! The order is the C's and it is observable: every pattern match, `-tok` dump
//! and JSON record is in merge order. `-vv` prints the same diagnostics in the
//! same order, including the `(%p %p %d)` line whose addresses come from the
//! records themselves, and the sequence-number audit that only runs for a
//! multi-worker verbose run.
//!
//! A file is recorded twice when two workers saw it; the second sighting is
//! dropped (`already_there`), and a file with no tokens is reported and skipped
//! instead of being linked, which is what keeps a token-less `Files` record out
//! of the output passes.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const imbalance = @import("imbalance.zig");
const state = @import("state.zig");
const table = @import("table.zig");

const Files = abi.Files;
const Prim = abi.Prim;

/// C `post_process`: move the workers' records, then link their chains.
pub export fn post_process(arg_fromscratch: c_int) void {
    assert(arg_fromscratch == 0 or arg_fromscratch == 1);
    assert(abi.Ncore > 0);
    if (arg_fromscratch != 0) abi.Nfiles = 0;
    var c_imbalance: c_int = 0;
    var cid: c_int = 0;
    while (cid < abi.Ncore) : (cid += 1) {
        merge_worker(cid, arg_fromscratch, &c_imbalance);
    }
    assert(abi.Nfiles >= 0);
    if (abi.verbose > 1) _ = abi.printf("%d files\n", abi.Nfiles);
    if (c_imbalance != 0) imbalance.fix_imbalance();
    if (arg_fromscratch == 0) append_stream() else connect_streams();
    if (abi.verbose > 1) {
        _ = abi.printf("ready\n");
        abi.memusage();
    }
    assert(state.cur == state.prim);
}

/// One worker's file buckets: adopt each record, then clear the bucket.
fn merge_worker(cid: c_int, fromscratch: c_int, c_imbalance: *c_int) void {
    assert(cid >= 0);
    assert(c_imbalance.* >= 0);
    const record = abi.worker(cid);
    var bucket: usize = 0;
    while (bucket < abi.hash_max) : (bucket += 1) {
        var entry = abi.file_bucket(record, bucket);
        while (entry) |found| {
            const next = found.nxt;
            adopt(bucket, found, cid, fromscratch, c_imbalance);
            entry = next;
        }
        abi.set_file_bucket(record, bucket, null);
    }
    assert(abi.file_bucket(record, 0) == null);
}

/// One record: drop it when it names no token or is already recorded, else
/// link it into the global table and report its imbalance.
fn adopt(bucket: usize, found: *Files, cid: c_int, fromscratch: c_int, c_imbalance: *c_int) void {
    assert(bucket < abi.hash_max);
    assert(fromscratch == 0 or fromscratch == 1);
    const duplicate = table.already_there(@intCast(bucket), found.s);
    if (found.first_token == null or found.last_token == null or duplicate != 0) {
        if (abi.verbose > 1) {
            _ = abi.printf(
                "--%s (%p %p %d)\n",
                found.s,
                @as(?*anyopaque, @ptrCast(found.first_token)),
                @as(?*anyopaque, @ptrCast(found.last_token)),
                duplicate,
            );
        }
        if (fromscratch != 0) abi.Nfiles += 1;
        return;
    }
    table.prepend(bucket, found);
    abi.Nfiles += 1;
    if (abi.no_match != 0 or found.imbalance == 0) return;
    report_imbalance(found, cid, c_imbalance);
    assert(abi.Nfiles > 0);
}

/// The C's three warnings. The curly one honours `-v`/`-terse`; the other two
/// do not, which is the C's asymmetry and is kept.
fn report_imbalance(found: *Files, cid: c_int, c_imbalance: *c_int) void {
    assert(found.imbalance != 0);
    assert(c_imbalance.* >= 0);
    if ((found.imbalance & bit(abi.curly_index)) != 0) {
        if (abi.verbose != 0 and abi.no_display == 0) {
            if (abi.Ncore > 1) _ = abi.printf("%d: ", cid);
            _ = abi.fprintf(abi.stderr(), "warning: %s unbalanced pairs: {}\n", found.s);
        }
        c_imbalance.* += 1;
    }
    if ((found.imbalance & bit(abi.round_index)) != 0) {
        if (abi.Ncore > 1) _ = abi.printf("%d: ", cid);
        _ = abi.fprintf(abi.stderr(), "warning: %s unbalanced pairs: ()\n", found.s);
    }
    if ((found.imbalance & bit(abi.bracket_index)) != 0) {
        if (abi.Ncore > 1) _ = abi.printf("%d: ", cid);
        _ = abi.fprintf(abi.stderr(), "warning: %s unbalanced pairs: []\n", found.s);
    }
    assert(abi.Ncore >= 1);
}

/// `1 << index` in the C's `int` mask.
fn bit(index: usize) c_int {
    assert(index < abi.operator_count);
    return @as(c_int, 1) << @intCast(index);
}

/// The append half of `post_process`: the new stream follows the old chain.
fn append_stream() void {
    const first = abi.worker(0);
    abi.c_assert(
        state.prim != null and state.plst != null,
        "prim != NULL && plst != NULL",
        956,
        "post_process",
    );
    abi.c_assert(abi.head(first) != null, "pre[0].lex_prim != NULL", 957, "post_process");
    const tail = state.plst orelse abi.die_like_c();
    tail.nxt = abi.head(first);
    state.plst = abi.tail(first);
    state.count = first.lex_count;
    assert(state.plst == abi.tail(first));
}

/// The rescan half: `pre[0]`'s chain first, then each later worker's.
fn connect_streams() void {
    const first = abi.worker(0);
    state.prim = abi.head(first);
    state.cur = state.prim;
    state.plst = abi.tail(first);
    if (abi.verbose > 1) _ = abi.printf("connect\n");
    var cid: c_int = 1;
    while (state.plst != null and cid < abi.Ncore) : (cid += 1) {
        link_worker(cid);
    }
    count_streams();
    if (abi.Ncore > 1 and abi.verbose > 1) audit_sequences();
    state.cur = state.prim;
    assert(state.cur == state.prim);
}

/// Links one later worker's chain after the merged one, as the C does.
fn link_worker(cid: c_int) void {
    assert(cid >= 1);
    const record = abi.worker(cid);
    const head = abi.head(record) orelse {
        // A worker that read nothing must have no tail either.
        abi.c_assert(abi.tail(record) == null, "!Px.lex_plst", 967, "post_process");
        return;
    };
    const tail = state.plst orelse abi.die_like_c();
    if (abi.verbose > 1) _ = abi.printf("%d\t%d --> %d\n", cid, tail.seq, head.seq);
    tail.nxt = head;
    if (tail.nxt) |linked| linked.prv = tail;
    state.plst = abi.tail(record);
    assert(state.plst == abi.tail(record));
}

/// The token count over every worker, and the C's `-vv` per-worker report.
fn count_streams() void {
    state.count = 0;
    var cid: c_int = 0;
    while (cid < abi.Ncore) : (cid += 1) {
        const record = abi.worker(cid);
        state.count += record.lex_count;
        if (abi.verbose > 1) {
            _ = abi.printf("%d\t%d\t%d\n", cid, record.lex_count, state.count);
        }
    }
    assert(state.count >= 0);
}

/// The C's `-vv` audit: every `seq` equals its position in the chain.
fn audit_sequences() void {
    assert(abi.Ncore > 1);
    assert(abi.verbose > 1);
    var seen: c_int = 0;
    _ = abi.printf("checking seq nrs and counts\n");
    abi.start_timer(0);
    state.cur = state.prim;
    while (state.cur) |token| : (state.cur = token.nxt) {
        if (token.seq != seen) {
            _ = abi.printf("wrong count: %d != %d\n", token.seq, seen);
            break;
        }
        seen += 1;
    }
    abi.stop_timer(0, 0, "I");
    if (seen != state.count) _ = abi.printf("bad count %d != %d\n", seen, state.count);
    assert(seen <= state.count or state.count == 0);
}

comptime {
    // `count` counts tokens the chain holds, and `Nfiles` counts files.
    assert(@sizeOf(Prim) == 120);
    assert(@sizeOf(Files) == 48);
    assert(abi.operator_count == 3);
}
