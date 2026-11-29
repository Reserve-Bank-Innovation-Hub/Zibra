// SPDX-License-Identifier: Apache-2.0

//! The `-html` pass: tag names, nesting, and the links `handle_html` adds.
//!
//! After the token stream is built, `handle_html` marks every recognised tag
//! identifier as `"tag"`, links each `<` with its `>`, comments with `"cmnt"`,
//! and pairs the opening and closing identifiers of non-nesting tags through
//! `.bound`. Nesting tags (`<b>`, `<table>`, …) are paired through a stack so
//! that a close tag matches its innermost opener; an out-of-order close is
//! reported exactly as the C reported it.
//!
//! The three name tables are the C's, kept in `tag_tables.zig` for the unit
//! that owns them: `istagname` relies on their order — it stops scanning as
//! soon as a table entry sorts after the candidate — so the order and the
//! spellings are behaviour, not formatting. `tstack`/`tstack_free` are the C's
//! free list of stack nodes; nodes are recycled rather than freed because
//! `emalloc` cannot free.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pattern = @import("zibra_pattern").abi;

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;

const tag_tables = @import("tag_tables.zig");

/// `Tname`, `Selfclosing` and `NestingTags`, as pointers so the scans below do
/// not copy a table. The storage is exported by `tag_tables.zig` and the
/// patched copy of the translated unit reads the same symbols.
const Tname = &tag_tables.Tname;
const Selfclosing = &tag_tables.Selfclosing;
const NestingTags = &tag_tables.NestingTags;

/// One entry of the C's `struct T_Stack`: an opener waiting for its close.
pub const T_Stack = extern struct {
    p: ?*Prim,
    nxt: ?*T_Stack,
};
/// The open-tag stack, newest first, and the stack's free list. The C keeps
/// both at file scope; the patched copy declares them `extern`.
pub export var tstack: ?*T_Stack = null;
pub export var tstack_free: ?*T_Stack = null;
/// The token list's head, `cobra_prim.c`'s `prim`.
pub extern var prim: ?*Prim;

/// `#define ISOPEN 1`
const ISOPEN: c_int = 1;
/// `#define ISCLOSE 2`
const ISCLOSE: c_int = 2;

/// `istagname`: the table index, or -1 when `s` is not a tag name.
pub fn istagname(s: [*c]const u8) c_int {
    assert(tag_tables.Tname.len == 126);
    assert(Tname[tag_tables.Tname.len - 1] == null);
    if (s == null) return -1;
    var index: usize = 0;
    while (Tname[index] != null and Tname[index][0] <= s[0]) : (index += 1) {
        if (abi.strcasecmp(Tname[index], s) == 0) return @intCast(index);
    }
    return -1;
}

/// `is_nesting`: true for the tags the C pairs through the stack.
pub fn is_nesting(s: [*c]const u8) c_int {
    assert(tag_tables.NestingTags.len == 14);
    assert(NestingTags[tag_tables.NestingTags.len - 1] == null);
    if (s == null) return 0;
    var index: usize = 0;
    while (NestingTags[index] != null) : (index += 1) {
        if (abi.strcasecmp(s, NestingTags[index]) == 0) return 1;
    }
    return 0;
}

/// `is_selfclosing`: true for tags that never take a closing tag.
pub fn is_selfclosing(s: [*c]const u8) c_int {
    assert(tag_tables.Selfclosing.len == 13);
    assert(Selfclosing[tag_tables.Selfclosing.len - 1] == null);
    if (s == null) return 0;
    var index: usize = 0;
    while (Selfclosing[index] != null) : (index += 1) {
        if (abi.strcasecmp(s, Selfclosing[index]) == 0) return 1;
    }
    return 0;
}

/// `istag_field`: `ISOPEN` for `<name`, `ISCLOSE` for `</ name`, else 0.
pub fn istag_field(p: ?*anyopaque) c_int {
    assert(@sizeOf(T_Stack) == 2 * @sizeOf(usize));
    assert(tag_tables.Tname.len == 126);
    if (p == null) return 0;
    const token: *Prim = @ptrCast(@alignCast(p.?));
    if (abi.strcmp(token.txt, "<") != 0 or token.nxt == null) return 0;
    const name = token.nxt.?;
    if (abi.isalpha(name.txt.?[0]) != 0 and istagname(name.txt) >= 0) return ISOPEN;
    if (abi.strcmp(name.txt, "/") == 0 and name.nxt != null) {
        const close = name.nxt.?;
        if (abi.isalpha(close.txt.?[0]) != 0 and istagname(close.txt) >= 0) return ISCLOSE;
    }
    return 0;
}

/// `find_next`: the first token whose text is `s`.
pub fn find_next(q: ?*anyopaque, s: [*c]const u8) ?*Prim {
    assert(s != null);
    var current: ?*Prim = @ptrCast(@alignCast(q));
    while (current) |token| : (current = token.nxt) {
        if (token.txt != null and abi.strcmp(token.txt, s) == 0) return token;
    }
    return null;
}

/// `find_end`: the `>` of a `-- >` comment, marking the span as `"cmnt"`.
pub fn find_end(q: ?*anyopaque) ?*Prim {
    assert(@sizeOf(T_Stack) == 2 * @sizeOf(usize));
    assert(@sizeOf(Prim) >= 4 * @sizeOf(usize));
    const origin: ?*Prim = @ptrCast(@alignCast(q));
    var current = origin;
    var result: ?*Prim = null;
    while (current) |token| {
        if (token.txt != null and abi.strcmp(token.txt, "--") == 0) {
            if (token.nxt != null and token.nxt.?.txt != null and
                abi.strcmp(token.nxt.?.txt, ">") == 0)
            {
                result = token.nxt;
                break;
            }
        }
        current = token.nxt;
    }
    if (result) |end| {
        var mark = origin;
        while (mark != null and mark.?.seq <= end.seq) : (mark = mark.?.nxt) {
            mark.?.typ = @constCast("cmnt");
        }
    }
    return result;
}

/// `find_close_tag`: pair an opening identifier with its closing one.
pub fn find_close_tag(q: ?*anyopaque, tn: c_int) ?*Prim {
    assert(tag_tables.Tname.len == 126);
    assert(tag_tables.NestingTags.len == 14);
    if (tn < 0 or q == null) return null;
    const opening: *Prim = @ptrCast(@alignCast(q.?));
    var current = opening.nxt;
    var tag_closed = false;
    if (opening.prv != null) {
        while (current) |token| {
            if (abi.strcmp(token.fnm, opening.fnm) != 0) break;
            if (abi.strcmp(token.typ, "cmnt") == 0) {
                current = token.nxt;
                continue;
            }
            if (!tag_closed and abi.strcmp(token.txt, ">") == 0 and
                opening.prv.?.jmp == null)
            {
                tag_closed = true;
                opening.prv.?.jmp = token;
                token.jmp = opening.prv;
                current = token.nxt;
                continue;
            }
            const name = if (token.txt) |text| istagname(text) else -1;
            if (name < 0) {
                current = token.nxt;
                continue;
            }
            if (is_nesting(token.txt) != 0) {
                if (token.bound) |bound| {
                    if (bound.seq > token.seq) {
                        current = bound.nxt;
                        continue;
                    }
                }
                current = token.nxt;
                continue;
            }
            if (tn != name) {
                current = token.nxt;
                continue;
            }
            switch (classify_pair(token)) {
                .skip => {
                    current = token.nxt;
                    continue;
                },
                .stop => break,
                .link => {
                    const before = token.prv.?;
                    const after = token.nxt.?;
                    if (before.prv.?.jmp == null) {
                        before.prv.?.jmp = after;
                        after.jmp = before.prv;
                    }
                    opening.typ = @constCast("tag");
                    opening.bound = token;
                    token.typ = @constCast("tag");
                    token.bound = opening;
                    return token;
                },
            }
        }
    }
    opening.typ = @constCast("tag");
    return null;
}

/// What the C's middle of `find_close_tag` does with a candidate tag: skip it,
/// stop scanning (an immediate `<name>` is an implicit close), or link it.
const Pair = enum { skip, stop, link };

/// Classifies `token` against its neighbours as the C's `b`/`f` tests do.
fn classify_pair(token: *Prim) Pair {
    assert(token.txt != null);
    assert(token.nxt != null);
    const before = token.prv orelse return .skip;
    const after = token.nxt.?;
    if (before.txt == null or after.txt == null) return .skip;
    if (abi.strcmp(after.txt, ">") != 0) return .skip;
    if (abi.strcmp(before.txt, "<") == 0) return .stop;
    if (abi.strcmp(before.txt, "/") != 0 or before.prv == null) return .skip;
    if (before.prv.?.txt == null) return .skip;
    if (abi.strcmp(before.prv.?.txt, "<") != 0) return .skip;
    return .link;
}

/// `push_tstack`: push an opener, reusing a free node when there is one.
pub fn push_tstack(p: ?*anyopaque) void {
    assert(p != null);
    const target: *Prim = @ptrCast(@alignCast(p.?));
    var node: *T_Stack = undefined;
    if (tstack_free) |free| {
        node = free;
        tstack_free = free.nxt;
    } else {
        node = @ptrCast(@alignCast(abi.emalloc(@sizeOf(T_Stack), 3).?));
    }
    node.p = target;
    node.nxt = tstack;
    tstack = node;
}

/// `pop_tstack`: the opener matching `p`, or null after reporting a mismatch.
pub fn pop_tstack(p: ?*anyopaque) ?*Prim {
    assert(p != null);
    const token: *Prim = @ptrCast(@alignCast(p.?));
    if (tstack == null) {
        _ = abi.fprintf(abi.stderr(), "%s:%d: tstack error (%s)\n", token.fnm, token.lnr,
            token.txt);
        return null;
    }
    const top = tstack.?;
    if (abi.strcmp(top.p.?.txt, token.txt) != 0) {
        if (top.nxt != null and abi.strcmp(top.nxt.?.p.?.txt, token.txt) == 0) {
            _ = abi.fprintf(
                abi.stderr(),
                "%s:%d: tag </%s> is out of order, expected </%s>\n",
                token.fnm,
                token.lnr,
                token.txt,
                top.p.?.txt,
            );
            const second = top.nxt.?;
            const matched = second.p;
            top.nxt = second.nxt;
            second.nxt = tstack_free;
            tstack_free = second;
            return matched;
        }
        _ = abi.fprintf(
            abi.stderr(),
            "%s:%d: expected </%s> matching line %d saw </%s>\n",
            token.fnm,
            token.lnr,
            top.p.?.txt,
            token.lnr,
            token.txt,
        );
        return null;
    }
    const matched = top.p;
    tstack = top.nxt;
    top.nxt = tstack_free;
    tstack_free = top;
    return matched;
}

/// `clear_stack`: move every open node to the free list.
pub fn clear_stack() void {
    while (tstack) |top| {
        tstack = top.nxt;
        top.nxt = tstack_free;
        tstack_free = top;
    }
}

/// `warn_stack`: report the tags still open at the end of a file.
pub fn warn_stack(fnm: [*c]const u8) void {
    assert(fnm != null);
    if (tstack == null) return;
    _ = abi.fprintf(abi.stderr(), "%s: error: unclosed tags at end of file:", fnm);
    var node = tstack;
    while (node) |top| : (node = top.nxt) {
        _ = abi.fprintf(abi.stderr(), " <%s> (ln %d)", top.p.?.txt, top.p.?.lnr);
    }
    _ = abi.fprintf(abi.stderr(), "\n");
}

/// `set_jmp`: link a `<` with the `>` that closes it.
pub fn set_jmp(p: ?*anyopaque) void {
    assert(p != null);
    const opening: *Prim = @ptrCast(@alignCast(p.?));
    assert(opening.txt != null);
    var current: ?*Prim = opening;
    while (current != null and abi.strcmp(current.?.txt, ">") != 0) {
        current = current.?.nxt;
    }
    if (current) |close| {
        opening.jmp = close;
        close.jmp = opening;
    }
}

/// `handle_html`: both passes over the token list.
pub fn handle_html() void {
    clear_stack();
    if (prim == null) return;
    first_pass();
    second_pass();
}

/// The C's first pass: `<`/`>` links, comments, and stack-paired nesting tags.
fn first_pass() void {
    assert(prim != null);
    var prm: ?*Prim = prim;
    var ptr = prim;
    while (ptr) |p| : (ptr = p.nxt) {
        const previous = prm.?;
        if (abi.strcmp(previous.fnm, p.fnm) != 0) {
            warn_stack(previous.fnm);
            clear_stack();
            prm = p;
        }
        const tag = istag_field(p);
        const identifier = switch (tag) {
            ISOPEN => p.nxt,
            ISCLOSE => p.nxt.?.nxt,
            else => {
                handle_doctype(p);
                continue;
            },
        };
        const name = identifier orelse continue;
        if (is_nesting(name.txt) == 0) continue;
        if (tag == ISOPEN) {
            push_tstack(name);
            name.typ = @constCast("tag");
            set_jmp(p);
        } else if (pop_tstack(name)) |opener| {
            name.typ = @constCast("tag");
            name.bound = opener;
            opener.bound = name;
        }
    }
    if (prm) |last| warn_stack(last.fnm);
}

/// `<!DOCTYPE` and `<!-- ... -->` at a `<` that is not a tag field.
fn handle_doctype(p: *Prim) void {
    assert(p.txt != null);
    const comment = p.nxt orelse return;
    if (abi.strcmp(comment.txt, "!") != 0 or comment.nxt == null) return;
    const word = comment.nxt.?;
    if (abi.strcmp(word.txt, "DOCTYPE") == 0) {
        p.typ = @constCast("tag");
        p.jmp = find_next(word, ">");
    } else if (abi.strcmp(word.txt, "--") == 0) {
        p.typ = @constCast("cmnt");
        p.jmp = find_end(word);
    }
    if (p.jmp) |link| link.jmp = p;
}

/// The C's second pass: pair non-nesting tags, skipping nestables and comments.
fn second_pass() void {
    assert(prim != null);
    var ptr = prim;
    while (ptr) |p| : (ptr = p.nxt) {
        const tag = istag_field(p);
        const identifier = switch (tag) {
            ISOPEN => p.nxt,
            ISCLOSE => p.nxt.?.nxt,
            else => continue,
        };
        const name = identifier orelse continue;
        if (is_selfclosing(name.txt) != 0) continue;
        if (tag == ISOPEN) _ = find_close_tag(name, istagname(name.txt));
    }
}
