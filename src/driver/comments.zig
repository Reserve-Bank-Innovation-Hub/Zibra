// SPDX-License-Identifier: Apache-2.0

//! The comment stream: split out of the source tokens, and switched back in.
//!
//! `strip_comments_and_renumber` moves every `"cmnt"` token to a second list
//! (the C keeps both ends), leaves a `.bound` link to the source position it
//! came from, and renumbers both lists from zero. The per-file `first_token`/
//! `last_token` markers are refreshed as it walks, so `list` and the range
//! commands see the same spans the C gave them.
//!
//! `comments_or_source` switches the engine's `prim`/`plst` between the two
//! streams and recomputes the token ranges; `is_comments_or_source` says which
//! one is current. `matches_suppress` is the checker API: a warning is
//! suppressed when a comment on the same line carries `@suppress <tag>`.
//!
//! The C's `@suppress` scan temporarily writes a NUL over a space in a comment
//! and restores it; that is kept, because the comment text is shared with the
//! source stream through `.bound`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pattern = @import("zibra_pattern").abi;
const ranges = @import("addfile.zig");

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;

/// `struct Files` from cobra_fe.h: one input file's token span.
pub const Files = extern struct {
    imbalance: c_int,
    s: [*c]u8,
    pp: [*c]u8,
    first_token: ?*Prim,
    last_token: ?*Prim,
    nxt: ?*Files,
};

/// `extern Files *findfile(const char *)`.
pub extern fn findfile(name: [*c]const u8) [*c]Files;

/// The token list's head and tail.
pub extern var prim: ?*Prim;
pub extern var plst: ?*Prim;
/// The comment list, and the saved source list `comments_or_source` swaps in.
/// The C keeps all four at file scope and the patched copy of the translated
/// unit reads them through these same symbols, so the definitions are here.
pub export var cmnt_head: ?*Prim = null;
pub export var cmnt_tail: ?*Prim = null;
pub export var s_prim: ?*Prim = null;
pub export var s_plst: ?*Prim = null;

/// `CMNT` and `SRC` from cobra_fe.h: which stream is current.
const CMNT: c_int = 1;
const SRC: c_int = 2;

/// `strip_comments_and_renumber`: the C's split, renumber and range reset.
pub fn strip_comments_and_renumber(reset_ranges: c_int) void {
    assert(reset_ranges == 0 or reset_ranges == 1);
    assert(CMNT != SRC);
    var scnt: c_int = 0;
    var stripped: c_int = 0;
    var last: ?*Prim = null;
    var ptr = prim;
    while (ptr) |token| {
        const next = token.nxt;
        if (abi.strcmp(token.typ, "cmnt") != 0) {
            last = token;
            ptr = next;
            continue;
        }
        if (abi.strstr(token.txt, "@suppress ") != null) abi.has_suppress_tags = 1;
        stripped += 1;
        unlink(token, &last, next);
        token.bound = next;
        token.nxt = null;
        token.prv = null;
        if (cmnt_tail) |tail| {
            tail.nxt = token;
            token.prv = tail;
            cmnt_tail = token;
        } else {
            cmnt_head = token;
            cmnt_tail = token;
        }
        ptr = next;
    }
    if (abi.verbose > 1) _ = abi.printf("%d comments stripped\n", stripped);
    if (prim) |head| renumber_source(head, &scnt);
    var ccnt: c_int = 0;
    var comment = cmnt_head;
    while (comment) |token| : (comment = token.nxt) {
        token.seq = ccnt;
        ccnt += 1;
        if (token.nxt) |next| {
            if (next.prv != token) next.prv = token;
        }
    }
    if (reset_ranges != 0) ranges.set_ranges(prim, plst, 1);
    if (abi.verbose != 0) {
        _ = abi.printf("%d source tokens and %d comments\n", scnt, ccnt);
    }
}

/// Removes one comment token from the source list, the C's `!lst`/`else` pair.
fn unlink(token: *Prim, last: *?*Prim, next: ?*Prim) void {
    assert(token.typ != null);
    assert(abi.strcmp(token.typ, "cmnt") == 0);
    if (last.* == null) {
        prim = next;
        if (next) |head| head.prv = null;
    } else {
        last.*.?.nxt = next;
        if (token.prv) |previous| last.* = previous;
        if (next) |after| after.prv = last.*;
    }
    if (plst == token) {
        plst = token.prv;
        plst.?.nxt = null;
    }
}

/// The C's renumbering walk, including the per-file span markers.
fn renumber_source(head: *Prim, count: *c_int) void {
    assert(head.fnm != null);
    assert(count.* == 0);
    var name = head.fnm;
    var entry = findfile(name);
    if (entry != null) entry.*.first_token = head;
    var ptr: ?*Prim = head;
    while (ptr) |token| : (ptr = token.nxt) {
        token.seq = count.*;
        count.* += 1;
        if (abi.strcmp(name, token.fnm) != 0) {
            if (entry != null and token.prv != null) entry.*.last_token = token.prv;
            name = token.fnm;
            entry = findfile(name);
            if (entry != null) entry.*.first_token = token;
        }
        if (token.nxt) |next| {
            if (next.prv != token) next.prv = token;
        }
    }
}

/// `is_comments_or_source`: `CMNT` while the comment stream is current.
pub fn is_comments_or_source() c_int {
    assert(abi.stdout() != null);
    return if (s_prim) |_| CMNT else SRC;
}

/// `comments_or_source`: switch `prim`/`plst` between source and comments.
pub fn comments_or_source(to_comments: c_int) void {
    assert(to_comments == 0 or to_comments == 1);
    assert(CMNT != SRC);
    if (s_prim == null and cmnt_head == null) {
        if (prim != null and plst != null) {
            s_prim = prim;
            s_plst = plst;
        } else {
            _ = abi.fprintf(abi.stderr(), "error: no tokens defined\n");
            return;
        }
    }
    if (to_comments != 0) {
        if (s_prim != null) return;
        s_prim = prim;
        s_plst = plst;
        prim = cmnt_head;
        plst = cmnt_tail;
    } else {
        if (s_prim == null) return;
        prim = s_prim;
        plst = s_plst;
        s_prim = null;
        s_plst = null;
    }
    ranges.set_ranges(prim, plst, 2);
}

/// `matches_suppress`: does a same-line comment suppress a warning for `s`?
pub fn matches_suppress(r: ?*anyopaque, s: [*c]const u8) c_int {
    assert(@sizeOf(Prim) >= 4 * @sizeOf(usize));
    assert(CMNT != SRC);
    if (r == null or s == null) return 0;
    const token: *Prim = @ptrCast(@alignCast(r.?));
    var comment = cmnt_head;
    while (comment) |q| : (comment = q.nxt) {
        if (q.lnr != token.lnr or abi.strcmp(q.fnm, token.fnm) != 0) continue;
        var field = abi.strstr(q.txt, "@suppress ");
        if (field == null) continue;
        field += abi.strlen("@suppress ");
        while (field[0] == ' ') field += 1;
        if (suppressed(s, field)) return 1;
    }
    return 0;
}

/// The tag walk of `matches_suppress`, one word of the `@suppress` comment.
fn suppressed(s: [*c]const u8, start: [*c]u8) bool {
    assert(s != null);
    assert(start != null);
    var word = start;
    while (abi.strlen(word) > 0) {
        const space = abi.strchr(word, ' ');
        if (space != null) space.* = 0;
        if (abi.strstr(s, word) != null) {
            if (space) |cut| cut.* = ' ';
            return true;
        }
        if (space == null) break;
        word += abi.strlen(word) + 1;
        space.* = ' ';
    }
    return false;
}
