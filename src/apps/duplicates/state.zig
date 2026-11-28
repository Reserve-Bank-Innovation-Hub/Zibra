// SPDX-License-Identifier: Apache-2.0

//! The tables and counters `zibra-duplicates` shares between its two halves.
//!
//! The C keeps all of its state in file-scope variables and heap nodes
//! (`Fragment`, `RefList`, `CRef`). The port reserves flat arrays for those
//! nodes at start-up and links them by index, so the walks cannot allocate, a
//! full table is a named panic, and the C's insertion orders — newest first in
//! a bucket, sorted `cref` list — are unchanged.
//!
//! The bucket array keeps the C's own size and element width
//! (`Fragment *frag[1 << 26]`, eight bytes each, 512 MiB), because that
//! allocation is what `-MaxMem` measures: refusing a smaller table would let a
//! run succeed where the C stops with `cobra: exceeding max memory`. The index
//! is `u64` for the same reason — the C stores pointers there.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const limits = @import("zibra_checkers").limits;

/// A node index into one of the reserved pools.
pub const NodeIndex = u64;

/// The C's null pointer, as an index. Zero rather than `maxInt` because the
/// bucket table comes from `emalloc`, which clears it: a cleared bucket is
/// empty, and the first node is index 1.
pub const no_node: NodeIndex = 0;

/// `MinLength` (`--MinLength=n`): the shortest duplicate reported.
pub var min_length: c_int = 100;
/// `GapLimit` (`--GapLimit=n`): the longest gap a patch may span.
pub var gap_limit: c_int = 25;
/// `Detail`: print the matching text.
pub var detail: c_int = 0;
/// `Patches`: report differences in one location instead of whole matches.
pub var patches: c_int = 0;
/// `MultiClones=n`: report fragments that occur at least n times.
pub var multiclones: c_int = 0;
/// `ShowOnly=n`: print only the n-th finding.
pub var showonly: c_int = 0;
/// How many matches and patches were reported.
pub var dup_count: c_int = 0;
pub var patch_count: c_int = 0;
/// The largest number of references one fragment accumulated.
pub var max_refs: c_int = 0;

/// The `word[N]` ring `hashword` walks. Borrowed token texts; null when the
/// C's `emalloc` for it was refused.
pub var words: ?[*][*c]const u8 = null;
/// `frag[H_SIZE]`: the bucket heads.
pub var fragments: ?[*]NodeIndex = null;

/// `RefList`: one reference to the end of a matched fragment.
pub const RefList = extern struct {
    at: ?*token.Prim = null,
    next: NodeIndex = no_node,
};

/// `Fragment`: one hash value and the fragments that produced it.
pub const Fragment = extern struct {
    /// Number of matches, not counting the base reference.
    count: c_int = 0,
    /// `val >> H_BITS`: the bits the bucket index does not name.
    remainder: u64 = 0,
    /// Head of the reference list.
    refs: NodeIndex = no_node,
    next: NodeIndex = no_node,
};

/// `CRef`: a fragment of the file that repeats (the `--MultiClones` list).
pub const CRef = extern struct {
    from: ?*token.Prim = null,
    upto: ?*token.Prim = null,
    count: c_int = 0,
    /// Borrowed from `from.fnm`; compared, never written.
    fnm: ?[*:0]u8 = null,
    next: NodeIndex = no_node,
};

/// The reserved node arrays, one per C `emalloc` site.
pub var ref_pool: ?[*]RefList = null;
pub var fragment_pool: ?[*]Fragment = null;
pub var cref_pool: ?[*]CRef = null;
/// How many of each are in use.
pub var ref_used: NodeIndex = 0;
pub var fragment_used: NodeIndex = 0;
pub var cref_used: NodeIndex = 0;

/// The `cref` list's head.
pub var cref_list: NodeIndex = no_node;

comptime {
    assert(@sizeOf(RefList) == 16);
    assert(@sizeOf(Fragment) == 32);
    assert(@sizeOf(CRef) == 40);
}

/// The capacity of each pool: one node per token, the most the walks can need.
pub fn pool_capacity() NodeIndex {
    assert(limits.fragment_buckets > 0);
    assert(token.tnew >= 0);
    return @intCast(token.tnew);
}

/// `overlaps(from1, upto1, from2, upto2)` on token `seq` numbers.
pub fn overlaps(from1: c_int, upto1: c_int, from2: c_int, upto2: c_int) bool {
    assert(from1 <= upto1);
    assert(from2 <= upto2);
    return from2 <= upto1 and upto2 >= from1;
}

/// Takes the next reference node, panicking by name when the pool is full.
pub fn new_ref() NodeIndex {
    assert(pool_capacity() > 0);
    assert(ref_used <= pool_capacity());
    if (ref_used >= pool_capacity()) @panic("duplicates: more fragment references than tokens");
    ref_used += 1;
    return ref_used;
}

/// Takes the next fragment node.
pub fn new_fragment() NodeIndex {
    assert(pool_capacity() > 0);
    assert(fragment_used <= pool_capacity());
    if (fragment_used >= pool_capacity()) @panic("duplicates: more fragments than tokens");
    fragment_used += 1;
    return fragment_used;
}

/// Takes the next `cref` node.
pub fn new_cref() NodeIndex {
    assert(pool_capacity() > 0);
    assert(cref_used <= pool_capacity());
    if (cref_used >= pool_capacity()) @panic("duplicates: more refs than tokens");
    cref_used += 1;
    return cref_used;
}
