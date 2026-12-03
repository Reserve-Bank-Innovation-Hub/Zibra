// SPDX-License-Identifier: Apache-2.0

//! The shunting-yard half of Thompson's construction: pattern text to the
//! reverse-polish node list and the construction stack.
//!
//! `cobra_te.c` parses one pattern operand at a time. `new_operand` temporarily
//! writes a NUL into the caller's pattern text to isolate the operand and the
//! caller restores the byte afterwards; the C relies on that mutation and this
//! port reproduces it. The automaton half lives in `automaton.zig`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const errors = @import("errors.zig");

/// The C's `CONCAT` operator code.
pub const op_concat: c_int = 512;

/// The C's `OPERAND` base; token types are `OPERAND + nrtok++`.
pub const op_operand: c_int = 513;

/// The C's `MAX_CONSTRAINT`.
pub const max_constraint: c_int = 256;

/// The C's `is_blank`.
pub fn is_blank(byte: u8) bool {
    assert(byte <= 255);
    return byte == ' ' or byte == '\t';
}

/// The C's `is_metasymbol`.
pub fn is_metasymbol(byte: u8) bool {
    assert(byte <= 255);
    return switch (byte) {
        '(', ')', '*', '+', '?', '|', '.' => true,
        else => false,
    };
}

/// A stable empty string for the C's `""` token text.
fn empty_text() [*c]u8 {
    const empty: [1]u8 = .{0};
    return @constCast(&empty);
}

/// The C's `add_token`: intern a token's text and return its type number.
pub fn add_token(text: [*c]u8) c_int {
    assert(text != null);
    var node = abi.tokens;
    while (node != null) : (node = node.*.nxt) {
        if (node.*.type > op_operand and abi.strcmp(node.*.tok, text) == 0) return node.*.type;
    }
    const fresh = abi.emalloc_obj(abi.Node, 69);
    fresh.type = op_operand + abi.nrtok;
    abi.nrtok += 1;
    fresh.tok = abi.dupe(text, 69);
    fresh.nxt = abi.tokens;
    abi.tokens = fresh;
    return fresh.type;
}

/// The C's `nnode`: append one node to the reverse-polish list.
pub fn nnode(op: c_int, text: [*c]u8) void {
    assert(op >= 0);
    assert(text == null or @intFromPtr(text) != 0);
    const node = abi.emalloc_obj(abi.Node, 70);
    node.type = op;
    if (text != null) node.tok = abi.dupe(text, 70);
    if (abi.rev_pol == null) {
        abi.rev_pol = node;
        abi.rev_end = node;
    } else {
        abi.rev_end.*.nxt = node;
        abi.rev_end = node;
    }
}

/// The C's `emit_operator`.
pub fn emit_operator(op: c_int) void {
    assert(op >= 0);
    nnode(op, null);
}

/// The C's `emit_operand`.
pub fn emit_operand(op: c_int, text: [*c]u8) void {
    assert(op >= 0);
    assert(text != null);
    nnode(op, text);
}

/// The C's `show_re`: the verbose reverse-polish dump.
pub fn show_re() void {
    var node = abi.rev_pol;
    while (node != null) : (node = node.*.nxt) {
        if (node.*.tok != null) {
            _ = abi.printf("%s ", node.*.tok);
        } else if (node.*.type != op_concat) {
            _ = abi.printf("%c ", node.*.type);
        } else {
            _ = abi.printf(". ");
        }
    }
    _ = abi.printf("\n");
}

/// The C's `higher_precedence`: does the left operator bind tighter?
pub fn higher_precedence(left: c_int, right: c_int) bool {
    assert(left >= 0);
    assert(right >= 0);
    return switch (left) {
        '(' => false,
        ')' => true,
        '*' => right == op_concat or right == '|',
        '+' => right == op_concat or right == '|',
        '?' => right == op_concat or right == '|',
        else => blk: {
            if (left == op_concat) break :blk right == '|';
            errors.te_error("cannot happen, precedence");
            break :blk false;
        },
    };
}

/// The C's `soe`: is this the start of a new regular-expression fragment?
pub fn soe(text: [*c]u8) bool {
    assert(text != null);
    var p = text + 1;
    while (p[0] == ' ' or p[0] == '\t') p += 1;
    return !(p[0] == 0 or p[0] == '*' or p[0] == '+' or p[0] == '?' or p[0] == '|' or p[0] == ')');
}

/// The C's `new_operand`: isolate one operand and intern its text.
pub fn new_operand(text: [*c]u8) [*c]u8 {
    assert(text != null);
    var b = text;
    if (b[0] == '.') {
        b += 1;
    } else if (b[0] == '[' or (b[0] == '^' and b[1] == '[')) {
        while (b[0] != ']' and b[0] != 0) {
            if (b[0] == '\\') b += 1;
            b += 1;
        }
        if (b[0] == 0) errors.te_error("missing ]");
        b += 1;
    } else {
        while (b[0] != 0 and b[0] != ' ' and b[0] != '\t') {
            if (!is_metasymbol(b[0])) {
                if (b[0] == '\\') b += 1;
                b += 1;
            } else break;
        }
    }
    const tmp = b[0];
    b[0] = 0;
    emit_operand(add_token(text), text);
    b[0] = tmp;
    b -= 1;
    return b;
}

/// The C's `new_operator`: push or reduce one operator on the shunting yard.
pub fn new_operator(op: c_int) void {
    assert(op >= 0);
    if (op == ')') {
        while (abi.op_stack != null and abi.op_stack.*.op != '(') {
            emit_operator(abi.op_stack.*.op);
            abi.op_stack = abi.op_stack.*.lst;
        }
        if (abi.op_stack != null) abi.op_stack = abi.op_stack.*.lst;
        return;
    }
    const e = abi.emalloc_obj(abi.OpStack, 71);
    e.op = op;
    while (abi.op_stack != null and higher_precedence(abi.op_stack.*.op, op)) {
        emit_operator(abi.op_stack.*.op);
        abi.op_stack = abi.op_stack.*.lst;
    }
    if (abi.op_stack == null) {
        abi.op_stack = e;
    } else {
        e.lst = abi.op_stack;
        abi.op_stack = e;
    }
}

/// The C's `reverse_polish`: shunting-yard to the reverse-polish list.
pub fn reverse_polish(text: [*c]u8) void {
    assert(text != null);
    var s = text;
    while (s[0] != 0) {
        switch (s[0]) {
            '(', '|' => new_operator(s[0]),
            '*' => {
                while (s[1] == '*') s += 1;
                new_operator(s[0]);
                if (soe(s)) new_operator(op_concat);
            },
            '+', '?', ')' => {
                new_operator(s[0]);
                if (soe(s)) new_operator(op_concat);
            },
            ' ', '\t' => {},
            else => {
                s = new_operand(s);
                if (soe(s)) new_operator(op_concat);
            },
        }
        s += 1;
    }
    while (abi.op_stack != null) {
        emit_operator(abi.op_stack.*.op);
        abi.op_stack = abi.op_stack.*.lst;
    }
}

/// The C's `mk_el`: allocate one NFA stack element.
pub fn mk_el(n: [*c]abi.Node, caller: [*c]const u8) [*c]abi.NdStack {
    assert(caller != null);
    assert(n == null or @intFromPtr(n) != 0);
    const t = abi.emalloc_obj(abi.NdStack, 72);
    t.seq = abi.seq;
    abi.seq += 1;
    t.n = n;
    if (abi.verbose > 1) {
        _ = abi.printf(
            "---mk_el %d -- tok '%s' typ %d (%s)\n",
            t.seq,
            if (t.*.n != null) t.*.n.*.tok else abi.cstr("---"),
            if (t.*.n != null) t.*.n.*.type else 0,
            caller,
        );
    }
    return t;
}

/// The C's `push`: push an element onto the construction stack.
pub fn push(t: [*c]abi.NdStack) void {
    assert(t != null);
    t.*.nxt = abi.nd_stack;
    abi.nd_stack = t;
    if (abi.verbose > 1) {
        _ = abi.printf("---push %d\n", t.*.seq);
    }
}

/// The C's `strip_backslash`: remove `\+` and `\*` from a token's text.
pub fn strip_backslash(n: [*c]abi.Node) void {
    assert(n != null);
    const tok = n.*.tok;
    if (tok == null or tok[0] == '/') return;
    var p = tok;
    while (p != null) {
        p += 1;
        const q = p;
        var found = abi.strstr(q, "\\+");
        if (found == null) found = abi.strstr(q, "\\*");
        p = found;
        if (p != null) _ = abi.strcpy(p, p + 1);
    }
}

/// The C's `push_node`: strip escapes and push a leaf node.
pub fn push_node(n: [*c]abi.Node) void {
    assert(n != null);
    strip_backslash(n);
    push(mk_el(n, "push_node"));
}

/// The C's `pop`: pop the construction stack.
pub fn pop() [*c]abi.NdStack {
    if (abi.nd_stack == null) {
        // Same text as `cobra_te.c`'s `pop`, which names the likely cause: an
        // unescaped meta-symbol in the user's pattern.
        errors.te_error("cannot happen, nd_stack (did you forget to escape meta-symbols?)");
        return null;
    }
    const t = abi.nd_stack;
    abi.nd_stack = abi.nd_stack.*.nxt;
    t.*.nxt = null;
    if (abi.verbose > 1 and t.*.n != null) {
        _ = abi.printf("---pop %d\n", t.*.seq);
    }
    return t;
}

/// The C's `push_or`: push a choice node with two branches.
pub fn push_or(a: [*c]abi.NdStack, b: [*c]abi.NdStack) void {
    assert(a == null or @intFromPtr(a) != 0);
    assert(b == null or @intFromPtr(b) != 0);
    const t = mk_el(null, "push_or");
    t.*.lft = a;
    t.*.rgt = b;
    push(t);
}

/// The C's `epsilon`: build an epsilon node.
pub fn epsilon() [*c]abi.NdStack {
    const n = abi.emalloc_obj(abi.Node, 73);
    n.type = add_token(abi.cstr("epsilon"));
    n.tok = empty_text();
    return mk_el(n, "epsilon");
}
