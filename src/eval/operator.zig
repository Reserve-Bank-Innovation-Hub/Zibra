// SPDX-License-Identifier: Apache-2.0

//! Field comparisons and the dotted, bound and regular-expression matches.
//!
//! A constraint such as `m & (.lnr > 100)` is parsed into a tree whose leaves
//! are token fields; this module turns one comparison node into a boolean.  It
//! is the `field_cmp`/`dot_match`/`bound_reference`/`do_bound` group from
//! `cobra_eval.c`, kept together because they share one convention: like
//! `strcmp`, **0 means the comparison holds** and non-zero means it fails.
//! `evaluate.zig` converts that convention to a C boolean at the call site.
//!
//! Bound variables (`:x`, `:x.curly`) name a token stored per thread slot, and
//! the C code gives the reference record in `bound_prim`.  The dotted-field
//! form is written with a dot inside the stored name, so both `dot_match` and
//! `bound_reference` temporarily split that string at the dot.  `dot_match`
//! does not restore it: the truncation is visible to the next evaluation, and
//! that is the reference behaviour the replay corpus records.
//!
//! Everything here is pure C ABI: pointers are borrowed for the duration of the
//! call, and none of the functions allocates.

const std = @import("std");
const assert = std.debug.assert;
const value = @import("value.zig");

const Prim = value.Prim;
const Lextok = value.Lextok;

/// How two values are ordered; the arm of C's `numeric_cmp` macro to use.
const Compare = enum {
    equal,
    not_equal,
    greater,
    less,
    greater_equal,
    less_equal,
};

/// The diagnostic spelling of a comparison, as C's `#op` produced it.
fn compare_name(kind: Compare) [*c]const u8 {
    return switch (kind) {
        .equal => "==",
        .not_equal => "!=",
        .greater => ">",
        .less => "<",
        .greater_equal => ">=",
        .less_equal => "<=",
    };
}

/// Applies `kind` to two integers in `field_cmp`'s convention: 0 when the
/// comparison holds, 1 when it does not.
fn compare_values(kind: Compare, left: c_int, right: c_int) c_int {
    const holds = switch (kind) {
        .equal => left == right,
        .not_equal => left != right,
        .greater => left > right,
        .less => left < right,
        .greater_equal => left >= right,
        .less_equal => left <= right,
    };
    return @intFromBool(!holds);
}

/// Reports a non-integer field used with a numeric operator, the C macro's
/// `default` arm, and marks the comparison as unhandled.
fn invalid_numeric(kind: Compare, found: *bool) c_int {
    assert(found.* == true);
    _ = value.fprintf(value.stderr(), "error: invalid use of %s in constraint\n",
        compare_name(kind));
    found.* = false;
    return 1;
}

/// Compares one integer field of `q` with the same field of `r`.  Sets
/// `found` false when `e` names a field with no integer value.
fn numeric_cmp(
    kind: Compare,
    q: [*c]const Prim,
    r: [*c]const Prim,
    e: c_int,
    found: *bool,
) c_int {
    assert(q != null);
    assert(r != null);
    found.* = true;
    return switch (e) {
        value.lnr_t => compare_values(kind, q.*.lnr, r.*.lnr),
        value.seq_t => compare_values(kind, q.*.seq, r.*.seq),
        value.mark_t => compare_values(kind, q.*.mark, r.*.mark),
        value.curly_t => compare_values(kind, @as(c_int, q.*.curly), @as(c_int, r.*.curly)),
        value.round_t => compare_values(kind, @as(c_int, q.*.round), @as(c_int, r.*.round)),
        value.bracket_t => compare_values(kind, @as(c_int, q.*.bracket), @as(c_int, r.*.bracket)),
        value.len_t => compare_values(kind, @as(c_int, q.*.len), @as(c_int, r.*.len)),
        value.txt_t => compare_values(kind, value.atoi(q.*.txt), value.atoi(r.*.txt)),
        else => invalid_numeric(kind, found),
    };
}

/// Whether two `Prim` pointers are the same address; C compared `q->nxt == r`.
fn same_prim(field: ?*const Prim, other: [*c]const Prim) c_int {
    assert(other != null);
    if (field == null) return 1;
    return @intFromBool(@intFromPtr(field.?) != @intFromPtr(other));
}

/// The equality fields that are compared as strings or as identity.  Returns
/// null when `e` is an integer field, which `numeric_cmp` then handles.
fn identity_cmp(q: [*c]const Prim, r: [*c]const Prim, e: c_int) ?c_int {
    assert(q != null);
    assert(r != null);
    return switch (e) {
        value.fnm_t => value.strcmp(value.cstr(q.*.fnm), value.cstr(r.*.fnm)),
        value.typ_t => value.strcmp(value.cstr(q.*.typ), value.cstr(r.*.typ)),
        value.txt_t => value.strcmp(value.cstr(q.*.txt), value.cstr(r.*.txt)),
        value.fct_t => value.strcmp(value.fct_which(q), value.fct_which(r)),
        value.nxt_t => same_prim(q.*.nxt, r),
        value.prv_t => same_prim(q.*.prv, r),
        value.bound_t => same_prim(q.*.bound, r),
        value.jmp_t => same_prim(q.*.jmp, r),
        else => null,
    };
}

/// C `field_cmp`: compares field `e` of `q` with field `e` of `r` for operator
/// `op`.  A missing token on either side fails the comparison.
pub fn field_cmp(op: c_int, q: [*c]const Prim, r: [*c]const Prim, e: c_int) c_int {
    assert(op != 0);
    assert(e >= 0);
    if (q == null or r == null) return 1;

    if (op == value.EQ or op == value.NE) {
        if (identity_cmp(q, r, e)) |result| return result;
        const kind: Compare = if (op == value.EQ) .equal else .not_equal;
        var found = false;
        const result = numeric_cmp(kind, q, r, e, &found);
        if (found) return result;
    } else if (relation(op)) |kind| {
        var found = false;
        const result = numeric_cmp(kind, q, r, e, &found);
        if (found) return result;
    }
    _ = value.fprintf(value.stderr(), "error: invalid operator (%d) in constraint\n", op);
    return 1;
}

/// The ordering comparison an operator token names, or null for the operators
/// that `field_cmp` handles through `identity_cmp`.
fn relation(op: c_int) ?Compare {
    assert(op != 0);
    return switch (op) {
        value.GT => .greater,
        value.LT => .less,
        value.GE => .greater_equal,
        value.LE => .less_equal,
        else => null,
    };
}

/// Splits `text` at its first dot, the C `*a = '\0'` of `dot_match`.  Returns
/// the dot position so the caller can read the field name after it.
fn cut_at_dot(text: [*c]u8) ?[*c]u8 {
    assert(text != null);
    const dot = value.strchr(text, '.');
    if (dot == null) return null;
    dot[0] = 0;
    return dot;
}

/// Records the bound-variable side of a comparison: `:x.curly` yields the
/// referenced token and the field number, `:x` yields the referenced token.
/// The dotted name is truncated at the dot, exactly as the C left it.
fn bound_side(
    node: [*c]const Lextok,
    ix: c_int,
    e: *c_int,
    origin: *[*c]Prim,
) void {
    assert(node != null);
    assert(node.*.rgt != null);
    if (cut_at_dot(node.*.rgt.*.s)) |dot| {
        origin.* = value.bound_prim(node.*.rgt.*.s, ix);
        if (origin.* != null) e.* = value.field_type(dot + 1);
    } else if (node.*.rgt.*.typ == value.NAME) {
        origin.* = value.bound_prim(node.*.rgt.*.s, ix);
    }
}

/// The sides of a dotted comparison: the field number to compare when both
/// sides name token fields (`e`), the referenced token (`r`), and the field
/// numbers of the left and right dotted names.
const Sides = struct {
    e: c_int,
    r: [*c]Prim,
    le: c_int,
    re: c_int,
};

/// Resolves `field_type` for both dotted sides and for the bound-variable
/// origin, including the C's non-restoring truncation of `:x.field` names.
/// Returns null after reporting a name that is not a field.
fn resolve_sides(lft: [*c]const Lextok, rgt: [*c]const Lextok, ix: c_int) ?Sides {
    assert(lft != null);
    assert(rgt != null);
    var sides = Sides{ .e = 0, .r = null, .le = 0, .re = 0 };
    if (lft.*.typ == value.DOT) {
        sides.le = value.field_type(lft.*.s);
        if (sides.le == 0) {
            _ = value.fprintf(value.stderr(), "bad field type '%s'\n", lft.*.s);
            return null;
        }
    }
    if (rgt.*.typ == value.DOT) {
        sides.re = value.field_type(rgt.*.s);
        if (sides.re == 0) {
            _ = value.fprintf(value.stderr(), "bad field type '%s'\n", rgt.*.s);
            return null;
        }
    }

    if (lft.*.typ == value.COLON) {
        if (rgt.*.typ == value.COLON) {
            sides.e = 0;
        } else if (rgt.*.typ == value.DOT) {
            sides.r = value.bound_prim(lft.*.rgt.*.s, ix);
            sides.e = sides.re;
        }
        if (lft.*.rgt != null) bound_side(lft, ix, &sides.e, &sides.r);
    } else if (rgt.*.typ == value.COLON) {
        if (lft.*.typ == value.DOT) {
            sides.r = value.bound_prim(rgt.*.rgt.*.s, ix);
            sides.e = sides.le;
        } else if (rgt.*.rgt != null and rgt.*.rgt.*.typ == value.NAME) {
            sides.r = value.bound_prim(rgt.*.rgt.*.s, ix);
        }
    }

    if (rgt.*.typ == value.COLON and rgt.*.rgt != null) {
        if (cut_at_dot(rgt.*.rgt.*.s)) |dot| {
            sides.r = value.bound_prim(rgt.*.rgt.*.s, ix);
            if (sides.r != null) sides.e = value.field_type(dot + 1);
        }
    }
    return sides;
}

/// Compares two token strings: dotted fields, bound text, a name or a regular
/// expression.  Exactly one regular expression is expected; it is matched
/// against the other side.
fn text_match(
    q: [*c]const Prim,
    lft: [*c]const Lextok,
    rgt: [*c]const Lextok,
    sides: Sides,
    ix: c_int,
) c_int {
    assert(lft != null);
    assert(rgt != null);
    var a: [*c]u8 = null;
    var b: [*c]u8 = null;
    switch (lft.*.typ) {
        value.DOT => a = value.dot_derive(q, sides.le),
        value.COLON => a = value.bound_text(lft.*.rgt.*.s, ix),
        else => a = lft.*.s,
    }
    switch (rgt.*.typ) {
        value.DOT => b = value.dot_derive(q, sides.re),
        value.COLON => b = value.bound_text(rgt.*.rgt.*.s, ix),
        value.REGEX => return value.regex_match(0, a),
        else => b = rgt.*.s,
    }
    if (lft.*.typ == value.REGEX) return value.regex_match(0, b);
    if (a == null or b == null) return -1;
    return value.strcmp(a, b);
}

/// C `dot_match`: compares a bound variable, a dotted field, a name or a
/// regular expression against the current token `q`.  The token `ix` selects
/// the thread's bindings.
pub fn dot_match(
    q: [*c]const Prim,
    op: c_int,
    lft: [*c]const Lextok,
    rgt: [*c]const Lextok,
    ix: c_int,
) c_int {
    assert(ix >= 0);
    assert(ix < value.Ncore);
    assert(lft != null);
    assert(rgt != null);
    const sides = resolve_sides(lft, rgt, ix) orelse return -1;
    if (sides.e != 0) return field_cmp(op, q, sides.r, sides.e);
    return text_match(q, lft, rgt, sides, ix);
}

/// C `bound_reference`: the integer value of `:x.field`, with the name split
/// at the dot and restored so the next evaluation can read it again.
pub fn bound_reference(text: [*c]u8, ix: c_int) c_int {
    assert(ix >= 0);
    assert(ix < value.Ncore);
    assert(text != null);

    const dot = value.strchr(text, '.');
    if (dot == null) return 0;
    dot[0] = 0;
    const reference = value.bound_prim(text, ix);
    dot[0] = '.';
    if (reference == null) return 0;

    const e = value.field_type(dot + 1);
    return switch (e) {
        value.lnr_t => reference.*.lnr,
        value.seq_t => reference.*.seq,
        value.mark_t => reference.*.mark,
        value.round_t => @as(c_int, reference.*.round),
        value.bracket_t => @as(c_int, reference.*.bracket),
        value.len_t => @as(c_int, reference.*.len),
        value.curly_t => @as(c_int, reference.*.curly),
        else => bad_bound_field(text),
    };
}

/// The diagnostic for a non-integer field of a bound variable; `-1` fails the
/// comparison and is also a possible integer value, which is the C behaviour.
fn bad_bound_field(text: [*c]const u8) c_int {
    assert(text != null);
    _ = value.fprintf(
        value.stderr(),
        "error: bad field (non-int) of bound var in constraint (%s)\n",
        text,
    );
    return -1;
}

/// C `do_bound`: evaluates a comparison with a bound variable.  Outside a
/// token-evaluation call there are no bindings, so every comparison is false.
pub fn do_bound(
    q: [*c]const Prim,
    node: [*c]const Lextok,
    op: c_int,
    te_call: c_int,
    ix: c_int,
) c_int {
    assert(node != null);
    assert(node.*.lft != null);
    assert(node.*.rgt != null);
    if (te_call == 0) return 0;
    return switch (op) {
        value.LT, value.LE, value.GT, value.GE => dot_match(q, op, node.*.lft, node.*.rgt, ix),
        value.EQ => @intFromBool(dot_match(q, op, node.*.lft, node.*.rgt, ix) == 0),
        value.NE => @intFromBool(dot_match(q, op, node.*.lft, node.*.rgt, ix) != 0),
        else => 0,
    };
}
