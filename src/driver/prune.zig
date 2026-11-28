// SPDX-License-Identifier: Apache-2.0

//! `-prune`: drop the tokens between `#if 0` and its `#endif`.
//!
//! The C removes whole fragments, not just the `#if`/`#endif` pair: from the
//! `#if` through the `EOL` after `#endif`, provided the `#endif` belongs to
//! the same file and no other `#` directive intervenes. `static int pruned`
//! makes the pass run once per process, because `cobra_main` can ask for it
//! after the interactive loop too. Like the C, the walk skips one token after
//! a head fragment is removed, which is why the cursor is advanced by hand.
//!
//! The pass is a no-op in streaming mode (`-stream`), where the fragments are
//! not all in memory.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pattern = @import("zibra_pattern").abi;

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;

/// The token list's head; the pass rewrites it when it prunes the first token.
pub extern var prim: ?*Prim;

/// `static int pruned`: the pass is idempotent across interactive calls.
var pruned: c_int = 0;

/// `prune_if_zero`: remove the `#if 0 … #endif` fragments once.
pub fn prune_if_zero() void {
    if (pruned != 0) return;
    if (abi.verbose != 0) _ = abi.printf("Prune If Zero\n");
    var count: c_int = 0;
    var fragments: c_int = 0;
    if (abi.stream == 0) prune_all(&count, &fragments);
    pruned += 1;
    if (abi.verbose != 0) {
        _ = abi.printf(
            "prune: removed %d tokens in %d fragments between #if 0 and #endif\n",
            count,
            fragments,
        );
    }
}

/// The C's `for (q = prim; q; q = q->nxt)` with its two unlink paths.
fn prune_all(count: *c_int, fragments: *c_int) void {
    assert(count.* == 0);
    var cursor = prim;
    while (cursor) |token| {
        var next = token.nxt;
        if (opens_zero_block(token)) {
            var removed: c_int = 0;
            if (fragment_end(token, &removed)) |end| {
                count.* += removed;
                fragments.* += 1;
                if (abi.verbose != 0) {
                    _ = abi.printf("%s:%d: prune %d tokens\n", token.fnm, token.lnr, removed);
                }
                next = unlink_fragment(token, end);
            }
        }
        cursor = next;
    }
}

/// The C's condition: `q` is a `#if` whose next token is `0`.
fn opens_zero_block(q: *Prim) bool {
    assert(q.txt != null);
    if (abi.strcmp(q.txt, "#if") != 0 or q.nxt == null) return false;
    return abi.strcmp(q.nxt.?.txt, "0") == 0;
}

/// Finds the `EOL` after the matching `#endif` and counts the removed tokens.
fn fragment_end(first: *Prim, removed: *c_int) ?*Prim {
    assert(first.txt != null);
    var end: ?*Prim = first;
    removed.* = 0;
    while (true) {
        end = end.?.nxt;
        removed.* += 1;
        if (end == null or end.?.txt.?[0] == '#') break;
    }
    const directive = end orelse return null;
    if (abi.strcmp(directive.txt, "#endif") != 0) return null;
    if (abi.strcmp(directive.fnm, first.fnm) != 0) return null;
    const eol = directive.nxt orelse return null;
    if (abi.strcmp(eol.txt, "EOL") != 0) return null;
    return eol;
}

/// The C's two unlink cases; returns the cursor step the C would take next.
fn unlink_fragment(first: *Prim, last: *Prim) ?*Prim {
    assert(first != last);
    const after = last.nxt;
    if (first == prim) {
        prim = after;
        return if (after) |token| token.nxt else null;
    }
    if (first.prv) |before| {
        before.nxt = after;
        if (after) |token| token.prv = before;
        return after;
    }
    return first.nxt;
}
