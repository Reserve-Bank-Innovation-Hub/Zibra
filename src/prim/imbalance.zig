// SPDX-License-Identifier: Apache-2.0

//! Repairing unbalanced `{}` in a file whose brace levels went wrong.
//!
//! `sanitycheck` reports an imbalance when a file ends with a non-zero curly
//! depth, and `post_process` then calls `fix_imbalance`. The damage is a
//! function body whose `{` was recorded at a level a later `}` already used, so
//! the pair that should point at each other does not. The repair re-derives the
//! `curly` levels and the `{}` links from the first such token onwards, and
//! repeats the pass while it finds more: the C allows ten passes (measured as
//! three on a 15M-line tree) and warns when it runs out.
//!
//! Two details are the C's and are not tidied up:
//!
//!   * the opener chain (`jmptbl`) is *file-scope* and is not reset between
//!     files, so a pass inherits the openers the previous file left; the chain
//!     is popped by `}` and pushed by `{` exactly as the C does it;
//!   * `rebind_curly` does reset the chain, and its openers go into the arena
//!     with the C's caller ids (70 for the rebind, 71 for the search), so the
//!     `-MaxMem` accounting is unchanged.
//!
//! `try_fix` recognises a function body by shape (`type`/`*`, an `ident`, `(`
//! with a `jmp`, then `{`), which is why a brace inside a declarator is what
//! triggers the repair and nothing else does.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const table = @import("table.zig");

const Prim = abi.Prim;

/// C `struct JumpTbl`: one opener waiting for its closer.
const JumpTbl = extern struct {
    b: ?*Prim,
    nxt: ?*JumpTbl,
};

/// C `static JumpTbl *jmptbl`: the pending openers, shared across files.
var jmptbl: ?*JumpTbl = null;

/// C `fix_imbalance`: repair every file the imbalance bits flagged.
pub export fn fix_imbalance() void {
    assert(abi.no_match == 0 or abi.no_match == 1);
    var repaired: c_int = 0;
    var passes: c_int = 10;
    while (true) {
        repaired = 0;
        for (&table.files) |slot| {
            var entry = slot;
            while (entry) |found| : (entry = found.nxt) {
                if (found.imbalance == 0) continue;
                repaired += repair_file(found);
            }
        }
        if (repaired != 0 and abi.verbose != 0 and abi.no_display == 0) {
            _ = abi.printf("%d files fixed\n", repaired);
        }
        if (repaired <= 0) break;
        const before = passes;
        passes -= 1;
        if (before <= 0) break;
    }
    if (passes <= 0 and repaired > 0 and abi.no_display == 0) {
        _ = abi.fprintf(abi.stderr(), "warning: not all {} imbalances were patched\n");
        _ = abi.fprintf(abi.stderr(), "         run 'fix' for another pass\n");
    }
    if (abi.verbose != 0 and abi.no_display == 0) _ = abi.printf("done\n");
    assert(repaired >= 0);
}

/// One file's repair attempt: the C's verbose report, then `try_fix`.
fn repair_file(found: *abi.Files) c_int {
    assert(found.s != null);
    const first = found.first_token orelse abi.die_like_c();
    const last = found.last_token orelse abi.die_like_c();
    if (abi.verbose != 0) {
        _ = abi.printf("%d\t%s\t%d\t%d\n", found.imbalance, found.s, first.seq, last.seq);
    }
    const changed = try_fix(first, last);
    assert(changed == 0 or changed == 1);
    return changed;
}

/// C `try_fix`: rebuild the `{}` links of one file, once.
pub fn try_fix(from: *Prim, upto: *Prim) c_int {
    assert(from.seq <= upto.seq);
    assert(from != upto or from.seq == upto.seq);
    var changes_made: c_int = 0;
    var cursor: ?*Prim = from;
    while (cursor) |token| : (cursor = token.nxt) {
        if (token.seq > upto.seq) break;
        if (abi.same(abi.text_of(token), "{")) push(token);
        if (abi.same(abi.text_of(token), "}")) jmptbl = if (jmptbl) |node| node.nxt else null;
        if (!abi.same(abi.typ_of(token), "type") and !abi.same(abi.text_of(token), "*")) {
            continue;
        }
        if (!balance_from(token, upto)) continue;
        changes_made = 1;
        break;
    }
    assert(changes_made == 0 or changes_made == 1);
    return changes_made;
}

/// The C's declarator test from one `type`/`*` token; true when it repaired
/// the file, which ends the search.
fn balance_from(token: *Prim, upto: *Prim) bool {
    assert(token.seq <= upto.seq);
    var scan: ?*Prim = token.nxt;
    while (scan != null and abi.same(abi.text_of(scan.?), "*")) scan = scan.?.nxt;
    const identifier = scan orelse abi.die_like_c();
    if (!abi.same(abi.typ_of(identifier), "ident")) return false;
    const paren = identifier.nxt orelse abi.die_like_c();
    if (!abi.same(abi.text_of(paren), "(") or paren.jmp == null) return false;
    const brace = paren.jmp.?.nxt orelse abi.die_like_c();
    if (!abi.same(abi.text_of(brace), "{")) return false;
    if (token.curly == 0) return false;
    // The C's `if (0)` debug print is not reproduced: it cannot run.
    while (jmptbl) |node| {
        if (node.b) |opener| opener.jmp = opener;
        jmptbl = node.nxt;
    }
    rebind_curly(token, upto);
    assert(token.jmp == null or token.curly >= 0);
    return true;
}

/// Pushes one opener onto the pending chain, from the arena in caller 71.
fn push(token: *Prim) void {
    assert(token.seq >= 0);
    assert(@sizeOf(JumpTbl) == 16);
    const memory = abi.emalloc(@sizeOf(JumpTbl), 71) orelse unreachable;
    const node: *JumpTbl = @ptrCast(@alignCast(memory));
    node.b = token;
    node.nxt = jmptbl;
    jmptbl = node;
    assert(jmptbl.? == node);
}

/// C `rebind_curly`: re-derive `curly` levels and `{}` links over one file.
pub fn rebind_curly(from: *Prim, upto: *Prim) void {
    assert(from.seq <= upto.seq);
    jmptbl = null;
    var level: c_int = 0;
    var cursor: ?*Prim = from;
    while (cursor) |token| : (cursor = token.nxt) {
        if (token.seq > upto.seq) break;
        token.curly = @truncate(level);
        if (abi.same(abi.text_of(token), "{")) {
            level += 1;
            push(token);
        }
        if (!abi.same(abi.text_of(token), "}")) continue;
        level = if (level > 0) level - 1 else 0;
        token.curly = @truncate(level);
        if (jmptbl) |node| {
            if (node.b) |opener| {
                opener.jmp = token;
                token.jmp = opener;
            }
            jmptbl = node.nxt;
        }
    }
    assert(jmptbl == null or jmptbl.?.b != null);
}

comptime {
    // The chain node is two pointers, as the C declares it.
    assert(@sizeOf(JumpTbl) == 2 * @sizeOf(usize));
    assert(@offsetOf(JumpTbl, "nxt") == @sizeOf(usize));
    assert(@offsetOf(Prim, "curly") == 36);
}
