// SPDX-License-Identifier: Apache-2.0

//! The `-python` pass: indentation becomes block ranges.
//!
//! Python has no braces; the C reads indentation from the preprocessor
//! stream, marks each different level, and links a block's first `IND` token
//! to the first token at the same or lower level (`end_of_block`). Empty
//! lines, the `EOL` markers (unless `-eol` was given) and the indented
//! fragments are then dropped, the links move forward to the `:` that ends
//! the block header, and both streams are renumbered.
//!
//! The C's `goto A` restarts the removal loop from the head of the list
//! whenever the head itself is removed; that is a loop here, not a jump or a
//! recursion: the list is walked once and a removed head is re-read.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pattern = @import("zibra_pattern").abi;

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;

/// The token list's head, `cobra_prim.c`'s `prim`.
pub extern var prim: ?*Prim;
/// The comment stream's head, built by `strip_comments_and_renumber`.
pub extern var cmnt_head: ?*Prim;
/// Tokens handed out so far; the C renumbers from zero here.
pub extern var count: c_int;

/// `spaces_only`: true when `s` is nothing but spaces and quotes.
pub fn spaces_only(s: [*c]const u8) c_int {
    assert(s != null);
    var index: usize = 0;
    while (s[index] != 0) : (index += 1) {
        if (s[index] != ' ' and s[index] != '"') return 0;
    }
    return 1;
}

/// `end_of_block`: link `ptr` to the first token at its level or lower.
pub fn end_of_block(ptr: ?*anyopaque) void {
    assert(ptr != null);
    const token: *Prim = @ptrCast(@alignCast(ptr.?));
    assert(token.txt != null);
    var q = token.nxt;
    while (q) |field| : (q = field.nxt) {
        if (field.mark == 0) continue;
        if (field.mark <= token.mark) return;
        break;
    }
    if (q == null) return;
    while (q) |field| : (q = field.nxt) {
        if (abi.strcmp(field.txt, "EOF") == 0) break;
        if (field.mark <= token.mark and (field.mark > 0 or is_word(field.txt, "IND"))) {
            token.jmp = field;
            if (field.jmp == null) field.jmp = token;
            break;
        }
    }
    if (q) |field| {
        if (is_word(field.txt, "EOF")) {
            token.jmp = field;
            if (field.jmp == null) field.jmp = token;
        }
    }
}

/// `handle_python`: the C's five passes over the token list.
pub fn handle_python() void {
    if (prim == null) return;
    mark_indents();
    var ptr = prim;
    while (ptr) |token| : (ptr = token.nxt) {
        if (token.mark > 0) end_of_block(token);
    }
    ptr = prim;
    while (ptr) |token| : (ptr = token.nxt) {
        if (token.mark > 0) {
            token.len = @intCast(token.mark);
            token.mark = 0;
            token.txt = @constCast("IND");
        }
    }
    drop_markers();
    move_block_links();
    renumber();
}

/// The C's first loop: remove empty lines, then mark the indented fragments.
fn mark_indents() void {
    assert(prim != null);
    var ptr = prim;
    while (ptr) |token| : (ptr = token.nxt) {
        if (abi.strcmp(token.typ, "cpp") != 0 or !is_word(token.txt, "EOL")) continue;
        var next = token.nxt.?;
        while (is_cpp(next) and spaces_only(next.txt) != 0 and next.nxt != null and
            is_cpp(next.nxt.?) and is_word(next.nxt.?.txt, "EOL"))
        {
            next = next.nxt.?.nxt.?;
        }
        if (next != token.nxt.?) {
            token.nxt = next;
            next.prv = token;
        }
        if (abi.strcmp(next.typ, "cpp") != 0 or spaces_only(next.txt) == 0 or
            next.len < 2)
        {
            continue;
        }
        if (next.len == 2 and next.nxt != null and is_word(next.nxt.?.txt, "EOL")) {
            next.txt = @constCast("IND");
            continue;
        }
        next.mark = next.len - 1;
    }
}

/// `drop_markers`: remove indented empty lines and `EOL`s unless `-eol`.
fn drop_markers() void {
    var cursor = prim;
    while (cursor) |ptr| {
        var step = ptr;
        if (is_word(ptr.txt, "IND") and ptr.len >= 2 and ptr.nxt != null and
            is_word(ptr.nxt.?.txt, "EOL"))
        {
            if (ptr == prim) {
                prim = ptr.nxt.?.nxt;
                if (prim) |head| head.prv = null;
                cursor = prim;
                continue;
            }
            assert(ptr.prv != null);
            const before = ptr.prv.?;
            before.nxt = ptr.nxt.?.nxt;
            if (before.nxt) |after| after.prv = before;
            step = before;
        }
        if (abi.eol == 0 and is_word(step.txt, "EOL")) {
            if (step == prim) {
                prim = step.nxt;
                if (prim) |head| head.prv = null;
                cursor = prim;
                continue;
            }
            assert(step.prv != null);
            const before = step.prv.?;
            before.nxt = step.nxt;
            if (step.nxt) |after| after.prv = before;
            step = before;
        }
        cursor = step.nxt;
    }
}

/// The C's "move the start of each block forward to the first `:`" loop.
fn move_block_links() void {
    var ptr = prim;
    while (ptr) |token| : (ptr = token.nxt) {
        if (!is_word(token.txt, "IND") or abi.strcmp(token.typ, "cpp") != 0) continue;
        const target = token.jmp;
        if (target == null) continue;
        var scan: ?*Prim = token;
        while (scan) |field| : (scan = field.nxt) {
            if (is_word(field.txt, ":")) {
                field.jmp = target;
                break;
            }
        }
        token.jmp = null;
    }
}

/// Renumbers source and comment tokens from zero and reports the counts.
fn renumber() void {
    assert(abi.no_match >= 0);
    count = 0;
    var ptr = prim;
    while (ptr) |token| : (ptr = token.nxt) {
        count += 1;
        token.seq = count;
    }
    var tnr: c_int = 0;
    var comment = cmnt_head;
    while (comment) |token| : (comment = token.nxt) {
        tnr += 1;
        token.seq = tnr;
    }
    if (abi.no_match == 0) {
        _ = abi.printf("python: %5d src tokens\n", count);
        _ = abi.printf("python: %5d cmnt tokens\n", tnr);
    }
}

/// `is_word`: the C's `strcmp(text, word) == 0` on a token's text.
fn is_word(text: ?[*:0]u8, word: [*c]const u8) bool {
    assert(word != null);
    return text != null and abi.strcmp(text, word) == 0;
}

/// `strcmp(token->typ, "cpp") == 0`.
fn is_cpp(token: *Prim) bool {
    assert(token.typ != null);
    return abi.strcmp(token.typ, "cpp") == 0;
}
