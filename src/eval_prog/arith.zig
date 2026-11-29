// SPDX-License-Identifier: Apache-2.0

//! Arithmetic and string arithmetic: `+`, `-`, `*`, `/`, `%`, `**`, the bit
//! operators, `&&`/`||`, `++`/`--`, `sum`, `hash`, the cumulative array hash,
//! and the two hashes themselves (`hash3`, `hash2_cum`).
//!
//! Two rules decide most of the observable behaviour:
//!
//! * the operands are `float`s (`C_FLOAT`), but `| & ^ << >>` first truncate
//!   both sides to `int` and keep an `int` result;
//! * a string operand is converted only when it starts with a digit, so `"12"`
//!   adds as 12 and `"x"` reports `expected tmp.rtyp == VAL` and stops the
//!   worker through the `Assert` macro — with the C's exact wording.
//!
//! `+` concatenates two strings through the per-worker string table `r_str`,
//! which reuses a buffer of the exact resulting length when one was freed
//! earlier at that length. The table is process-wide (the C declared it
//! static); the reuse only ever replaces an allocation of the same size, so
//! sharing it between workers changes no output.
//!
//! `hash3` and `hash2_cum` reproduce the C's 64-bit mixing exactly, including
//! `hash2_cum`'s two function statics: the separator between two elements is
//! the first character of the *previous* element, so a cumulative hash depends
//! on the order of calls. That state is module-level here for the same reason
//! the C declared it static.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const state = @import("state.zig");
const vars = @import("vars.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const derive = @import("derive.zig");
const program = @import("program.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;
const Var_nm = context.Var_nm;

/// `hash2_cum`'s running state: the C's `static uint64_t h` and `static char t`.
var cumulative_h: u64 = 0;
var cumulative_t: c_char = 0;

/// C `hash2_cum`: the cumulative hash of an array's elements, element by
/// element; `seq` is 0 for the first element.
pub export fn hash2_cum(s: [*c]const u8, seq: c_int) c_ulong {
    assert(s != null);
    assert(seq >= 0);
    var index: usize = 0;
    if (seq == 0) {
        cumulative_t = @bitCast(s[0]);
        index = 1;
        cumulative_h = 0x88888EEF ^ (@as(u64, 0x88888EEF) << 31);
    } else {
        cumulative_h ^= ((cumulative_h << 7) ^ (cumulative_h >> 57)) +% ' ';
    }
    while (s[index] != 0) : (index += 1) {
        cumulative_h ^= ((cumulative_h << 7) ^ (cumulative_h >> 57)) +% s[index];
    }
    const mixed = ((cumulative_h << 7) ^ (cumulative_h >> 57)) ^
        @as(u64, @bitCast(@as(i64, cumulative_t)));
    comptime assert(@sizeOf(c_ulong) == 8 or @sizeOf(c_ulong) == 4);
    if (comptime @sizeOf(c_ulong) == 8) return @bitCast(mixed);
    // On an LLP64 target C's `unsigned long` is 32 bits, and so is this hash.
    return @truncate(mixed);
}

/// C `hash3`: the single-string 64-bit hash `hash` returns.
pub export fn hash3(s: [*c]const u8) c_ulong {
    assert(s != null);
    comptime assert(@sizeOf(c_ulong) == 8 or @sizeOf(c_ulong) == 4);
    var h: u64 = 0x88888EEF ^ (@as(u64, 0x88888EEF) << 31);
    const t: c_char = @bitCast(s[0]);
    var index: usize = 1;
    while (s[index] != 0) : (index += 1) {
        h ^= ((h << 7) ^ (h >> 57)) +% s[index];
    }
    const hashed = ((h << 7) ^ (h >> 57)) ^ @as(u64, @bitCast(@as(i64, t)));
    if (comptime @sizeOf(c_ulong) == 8) return @bitCast(hashed);
    return @truncate(hashed);
}

/// C `plus`: `+` on two values or two strings.
pub export fn plus(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var tmp: Rtype = std.mem.zeroes(Rtype);
    assert(ix >= 0 and ix < externs.Ncore);
    program.eval_prog(ref_p, q.*.lft, &tmp, ix);
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    if (tmp.rtyp == context.STP or rv.*.rtyp == context.STP) return;
    if (tmp.rtyp == context.UNDEF) {
        tmp.rtyp = context.VAL;
        tmp.val = 0;
    }
    if (rv.*.rtyp == context.UNDEF) {
        rv.*.rtyp = context.VAL;
        rv.*.val = 0;
    }
    if (tmp.rtyp == context.VAL and rv.*.rtyp == context.STR) {
        value.str2val(rv);
    } else if (tmp.rtyp == context.STR and rv.*.rtyp == context.VAL) {
        value.val2str(rv, ix);
    }
    if (!guard.check(
        tmp.rtyp == rv.*.rtyp,
        "plus1",
        "tmp.rtyp == rv->rtyp",
        q.*.lft,
        rv,
        ix,
    )) return;
    if (!guard.check(
        tmp.rtyp == context.VAL or tmp.rtyp == context.STR,
        "plus2",
        "tmp.rtyp == VAL || tmp.rtyp == STR",
        q.*.rgt,
        rv,
        ix,
    )) return;
    if (tmp.rtyp == context.VAL) {
        rv.*.val = tmp.val + rv.*.val;
    } else if (tmp.rtyp == context.STR) {
        rv.*.s = concat(tmp.s, rv.*.s, ix);
    } else {
        _ = externs.fprintf(externs.stderr(), "line %d: error: invalid addition attempt\n",
            q.*.lnr);
        rv.*.rtyp = context.STP;
        guard.stop(ix);
    }
}

/// The string arm of `plus`, with the exact-length buffer reuse.
fn concat(left: [*c]u8, right: [*c]u8, ix: c_int) [*c]u8 {
    assert(left != null);
    assert(right != null);
    const n = externs.strlen(left) + externs.strlen(right) + 1;
    var out: [*c]u8 = undefined;
    if (n < state.max_str and state.r_str[n] != null) {
        const entry = state.r_str[n];
        out = entry.*.s;
        guard.c_assert(externs.strlen(out) == n - 1, "strlen(s) == n-1", 2884, "plus");
        state.r_str[n] = entry.*.nxt;
        entry.*.nxt = state.r_free;
        state.r_free = entry;
    } else {
        out = state.bytes(n, ix, 134); // plus
    }
    _ = externs.snprintf(out, n, "%s%s", left, right);
    return out;
}

/// C `Binexp`: `**` as `pow` of two values.
pub export fn binexp(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var tmp: Rtype = std.mem.zeroes(Rtype);
    program.eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (tmp.rtyp == context.STP) return;
    value.str2val(&tmp);
    if (tmp.rtyp != context.VAL) report_binop(q, "**", &tmp);
    if (!guard.check(tmp.rtyp == context.VAL, "Binexp", "tmp.rtyp == VAL", q.*.lft, rv, ix)) return;
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == context.STP) return;
    value.str2val(rv);
    if (!guard.check(
        rv.*.rtyp == context.VAL,
        "Binexp",
        "rv->rtyp == VAL",
        q.*.rgt,
        rv,
        ix,
    )) return;
    rv.*.val = @floatCast(externs.pow(@floatCast(tmp.val), @floatCast(rv.*.val)));
}

/// The diagnostic the C printed when a binary operand was not a number.
fn report_binop(q: Lextok, operator: [*:0]const u8, seen: *Rtype) void {
    assert(q != null);
    assert(seen.rtyp != context.VAL);
    _ = externs.printf("%d binop='\tlft: ", q.*.lnr);
    @import("debug.zig").tok2txt(q.*.lft, externs.stdout());
    _ = externs.printf(" \t'%s'\trgt: ", operator);
    @import("debug.zig").tok2txt(q.*.rgt, externs.stdout());
}

/// How one binary operator treats its operands; the C had four macros.
const BinClass = enum {
    /// `+ -` style float operators: convert strings, then `float op float`.
    float_op,
    /// `| & ^ << >>`: convert strings, then `int op int`.
    int_op,
    /// `/`: no string conversion, `float / float`, divisor must be non-zero.
    divide,
    /// `%`: no string conversion, `int % int`, divisor must be non-zero.
    remainder,
};

/// One binary operator, selected by token number.
pub fn binary(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int, operator: c_int) void {
    assert(q != null);
    assert(rv != null);
    const class = class_of(operator);
    var tmp: Rtype = std.mem.zeroes(Rtype);
    program.eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (tmp.rtyp == context.STP) return;
    const converts = class == .float_op or class == .int_op;
    if (converts) {
        value.str2val(&tmp);
        if (tmp.rtyp != context.VAL) report_binop(q, operator_name(operator), &tmp);
    } else if (tmp.rtyp != context.VAL) {
        _ = externs.printf("rbinop='%s'\t", operator_name(operator));
    }
    const first_label: [*c]const u8 = if (converts) "binop1" else "rbinop1";
    if (!guard.check(
        tmp.rtyp == context.VAL,
        first_label,
        "tmp.rtyp == VAL",
        q.*.lft,
        rv,
        ix,
    )) return;
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == context.STP) return;
    if (converts) {
        value.str2val(rv);
        if (!guard.check(
            rv.*.rtyp == context.VAL,
            "binop2",
            "rv->rtyp == VAL",
            q.*.rgt,
            rv,
            ix,
        )) return;
    } else if (!guard.check(
        rv.*.rtyp == context.VAL and rv.*.val != 0,
        "rbinop2",
        "rv->rtyp == VAL && rv->val != 0",
        q.*.rgt,
        rv,
        ix,
    )) return;
    rv.*.val = apply(class, operator, tmp.val, rv.*.val);
}

/// The macro a token compiles to in the C.
fn class_of(operator: c_int) BinClass {
    return switch (operator) {
        context.B_OR, context.B_AND, context.B_XOR, context.LSH, context.RSH => .int_op,
        '/' => .divide,
        '%' => .remainder,
        else => .float_op,
    };
}

/// The spelling used in the diagnostic, as the C macro stringified it.
fn operator_name(operator: c_int) [*:0]const u8 {
    return switch (operator) {
        context.B_OR => "|",
        context.B_AND => "&",
        context.B_XOR => "^",
        context.LSH => "<<",
        context.RSH => ">>",
        context.GT => ">",
        context.LT => "<",
        context.GE => ">=",
        context.LE => "<=",
        context.EXP => "**",
        '-' => "-",
        '*' => "*",
        '/' => "/",
        '%' => "%",
        else => "?",
    };
}

/// Applies one operator with the C's widths: `int` for the bit operators and
/// the remainder, `float` for everything else.
fn apply(class: BinClass, operator: c_int, left: f32, right: f32) f32 {
    assert(right == right);
    // The C guards the divisor before it divides; a zero divisor never reaches
    // this point for `/` or `%`.
    if (class == .divide or class == .remainder) assert(right != 0);
    return switch (class) {
        .float_op => switch (operator) {
            context.GT => flag(left > right),
            context.LT => flag(left < right),
            context.GE => flag(left >= right),
            context.LE => flag(left <= right),
            '-' => left - right,
            '*' => left * right,
            else => unreachable,
        },
        .int_op => switch (operator) {
            context.B_OR => @floatFromInt(guard.to_int(left) | guard.to_int(right)),
            context.B_AND => @floatFromInt(guard.to_int(left) & guard.to_int(right)),
            context.B_XOR => @floatFromInt(guard.to_int(left) ^ guard.to_int(right)),
            context.LSH => shift(left, right, true),
            context.RSH => shift(left, right, false),
            else => unreachable,
        },
        .divide => left / right,
        .remainder => @floatFromInt(@rem(guard.to_int(left), guard.to_int(right))),
    };
}

/// C's `<<` and `>>` on two `int`s: the count is taken modulo the width by
/// the machine, so the count is truncated to five bits as x86 does.
fn shift(left: f32, right: f32, left_shift: bool) f32 {
    const count: u5 = @truncate(@as(u32, @bitCast(guard.to_int(right))));
    const operand = guard.to_int(left);
    return @floatFromInt(if (left_shift) operand << count else operand >> count);
}

/// A C truth value as the float the interpreter stores.
fn flag(held: bool) f32 {
    return @floatFromInt(@intFromBool(held));
}

/// C `do_and`: `&&` with the C's short circuit, and the array-element case
/// that turns a token reference into its mark.
pub export fn do_and(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var tmp: Rtype = std.mem.zeroes(Rtype);
    assert(ix >= 0 and ix < externs.Ncore);
    program.eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (!guard.check(tmp.rtyp == context.VAL, "lhs &&", "tmp.rtyp == VAL", q.*.lft, rv, ix)) return;
    if (tmp.val == 0) {
        rv.*.val = 0; // shortcut
        return;
    }
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == context.PTR and rv.*.ptr != null and q.*.rgt.*.typ == '[') {
        rv.*.val = @floatFromInt(rv.*.ptr.*.mark);
        rv.*.rtyp = context.VAL;
    }
    _ = guard.check(rv.*.rtyp == context.VAL, "rhs &&", "rv->rtyp == VAL", q.*.rgt, rv, ix);
}

/// C `do_or`: `||` with the C's short circuit.
pub export fn do_or(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var tmp: Rtype = std.mem.zeroes(Rtype);
    assert(ix >= 0 and ix < externs.Ncore);
    program.eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (!guard.check(tmp.rtyp == context.VAL, "OR1", "tmp.rtyp == VAL", q.*.lft, rv, ix)) return;
    if (tmp.val != 0) {
        rv.*.val = 1; // shortcut
        return;
    }
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    _ = guard.check(rv.*.rtyp == context.VAL, "OR2", "rv->rtyp == VAL", q.*.rgt, rv, ix);
}

/// C `do_incr_decr`: `++` and `--` on an array element, a variable or a field.
pub export fn do_incr_decr(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q != null);
    assert(rv != null);
    assert(ix >= 0 and ix < externs.Ncore);
    const lhs = q.*.lft;
    const rhs = q.*.rgt;
    if (lhs.*.typ == '[') {
        incr_array(ref_p, q, rv, ix);
        return;
    }
    if (lhs.*.typ != '.' or lhs.*.rgt == null or lhs.*.rgt.*.typ != context.MARK or rhs != null) {
        incr_variable(ref_p, q, rv, ix);
        return;
    }
    program.eval_prog(ref_p, lhs, rv, ix);
    if (rv.*.rtyp == context.UNDEF) {
        rv.*.rtyp = context.VAL;
        rv.*.val = 0;
    }
    if (!guard.check(rv.*.rtyp == context.VAL, "INCR/DECR", "rv->rtyp == VAL", lhs, rv, ix)) return;
    if (q.*.typ == context.INCR) {
        rv.*.val += 1;
    } else if (q.*.typ == context.DECR) {
        rv.*.val -= 1;
    }
    if (lhs.*.lft != null) {
        incr_field(ref_p, q, rv, ix);
        return;
    }
    if (p != null) p.*.mark = guard.to_int(rv.*.val);
}

/// The `name[index]++` arm.
fn incr_array(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q.*.lft != null);
    const lhs = q.*.lft;
    if (!guard.check(
        lhs.*.lft != null and lhs.*.lft.*.typ == context.NAME,
        "++/--",
        "LHS->lft && (LHS->lft->typ == NAME)",
        lhs.*.lft,
        rv,
        ix,
    )) return;
    var tmp: Rtype = std.mem.zeroes(Rtype);
    tmp.s = derive.derive_string(ref_p, lhs.*.rgt, ix, null);
    tmp.rtyp = context.STR;
    if (lhs.*.core != null) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: invalid incr/decr of %s[%s] ^ expr\n",
            lhs.*.lft.*.s,
            tmp.s,
        );
        rv.*.rtyp = context.STP;
        externs.show_error(externs.stderr(), q.*.lnr);
        return;
    }
    if (externs.incr_aname_el(lhs.*.lft, &tmp, q.*.typ, rv, ix) == 0) {
        _ = externs.fprintf(externs.stderr(), "error: unexpected array type: expected value\n");
        externs.show_error(externs.stderr(), q.*.lnr);
        rv.*.rtyp = context.STP;
    }
}

/// The `name++` / `name--` arm: the variable must already hold a value.
fn incr_variable(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q.*.lft != null);
    const lhs = q.*.lft;
    if (lhs.*.typ == context.NAME) {
        const n = vars_get(ref_p, lhs, rv, ix);
        if (n.*.rtyp == context.UNDEF) n.*.rtyp = context.VAL;
        if (n.*.rtyp == context.STR and externs.isdigit(n.*.s[0]) != 0) {
            n.*.rtyp = context.VAL;
            n.*.v = @floatCast(externs.atof(n.*.s));
        }
        if (n.*.rtyp == context.VAL) {
            if (q.*.typ == context.INCR) {
                rv.*.val = n.*.v + 1;
            } else if (q.*.typ == context.DECR) {
                rv.*.val = n.*.v - 1;
            }
            n.*.v = rv.*.val;
            return;
        }
        guard.warn("line %d: error: invalid use of ++ or --, with lhs: ", .{lhs.*.lnr});
        @import("debug.zig").tok2txt(lhs, externs.stdout());
        _ = externs.fprintf(externs.stderr(), "\tunexpected type: ");
        value.what_type(externs.stderr(), n.*.rtyp);
        _ = externs.fprintf(externs.stderr(), "\n");
    } else {
        guard.warn("line %d: error: invalid use of ++ or -- with lhs: ", .{lhs.*.lnr});
        @import("debug.zig").tok2txt(lhs, externs.stderr());
    }
    rv.*.rtyp = context.STP;
}

/// The `q.mark++` arm, after the value was incremented.
fn incr_field(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    const lhs = q.*.lft;
    assert(lhs != null and lhs.*.lft != null);
    const oval = guard.to_int(rv.*.val); // the value to be assigned
    const n = vars.get_var(ref_p, lhs.*.lft, rv, ix);
    if (n == null) {
        rv.*.rtyp = context.STP;
        return;
    }
    if (n.*.rtyp == context.UNDEF) {
        rv.*.rtyp = context.PTR;
        n.*.rtyp = context.PTR;
    }
    if (rv.*.rtyp == context.VAL) {
        n.*.v = @floatFromInt(oval);
        return;
    }
    if (rv.*.rtyp == context.PTR) {
        if (n.*.pm != null) {
            n.*.pm.*.mark = oval;
            return;
        }
        _ = externs.fprintf(
            externs.stderr(),
            "line %d: error: incr/decr of invalid ref '%s.%s'\n",
            lhs.*.lnr,
            lhs.*.lft.*.s,
            lhs.*.rgt.*.s,
        );
    } else {
        _ = externs.fprintf(externs.stderr(), "line %d: error: unexpected type '", lhs.*.lnr);
        value.what_type(externs.stderr(), rv.*.rtyp);
        guard.warn("' in incr/decr '%s.%s'\n", .{ lhs.*.lft.*.s, lhs.*.rgt.*.s });
    }
    rv.*.rtyp = context.STP;
    guard.stop(ix);
}

/// `get_var`, imported here so the two arms above read the same as the C.
fn vars_get(ref_p: [*c][*c]Prim, lhs: Lextok, rv: [*c]Rtype, ix: c_int) [*c]Var_nm {
    assert(lhs != null);
    assert(lhs.*.typ == context.NAME);
    return @import("vars.zig").get_var(ref_p, lhs, rv, ix);
}

/// C `sum_var`: the sum of a variable's value over all workers.
pub export fn sum_var(s: [*c]const u8) c_int {
    assert(s != null);
    assert(externs.Ncore >= 0);
    const h2 = @import("zibra_parse").vars.hash2(s);
    var sum: c_int = 0;
    var i: c_int = 0;
    while (i < externs.Ncore) : (i += 1) {
        var n: [*c]Var_nm = context.v_names[@intCast(i)];
        while (n != null) : (n = n.*.nxt) {
            if (n.*.h2 > h2) break;
            if (n.*.h2 == h2 and externs.strcmp(n.*.nm, s) == 0) sum += summand(n);
        }
    }
    return sum;
}

/// One variable's contribution to `sum_var`.
fn summand(n: [*c]const Var_nm) c_int {
    assert(n != null);
    assert(n.*.nm != null);
    return switch (n.*.rtyp) {
        context.VAL => guard.to_int(n.*.v),
        context.STR => if (externs.isdigit(n.*.s[0]) != 0)
            guard.to_int(@floatCast(externs.atof(n.*.s)))
        else if (externs.strlen(n.*.s) > 0)
            1
        else
            0,
        context.PTR => @intFromBool(n.*.pm != null and n.*.pm.*.lnr > 0),
        else => 0,
    };
}

/// C `do_sum`: `sum name` or `sum name[index]`.
pub export fn do_sum(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) c_int {
    assert(q != null);
    assert(rv != null);
    rv.*.rtyp = context.VAL;
    if (q.*.typ == context.NAME) return sum_var(q.*.s);
    if (q.*.typ == '[') {
        const s = derive.derive_string(ref_p, q.*.rgt, ix, null);
        return externs.array_sum_el(q.*.lft.*.s, s);
    }
    _ = externs.fprintf(externs.stderr(), "%d: bad arg for sum, saw: ", q.*.lnr);
    @import("debug.zig").tok2txt(q, externs.stderr());
    externs.show_error(externs.stderr(), q.*.lnr);
    rv.*.rtyp = context.STP;
    return 0;
}

/// C `get_cumulative`: the cumulative hash over an array's elements.
pub export fn get_cumulative(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    with_start: c_int,
    ix: c_int,
) c_int {
    assert(q != null);
    assert(q.*.lft != null);
    const na = externs.array_sz(q.*.lft.*.s, ix);
    if (na <= 0) return 1; // not an array
    var nb: c_int = 0;
    if (with_start != 0) {
        program.eval_prog(ref_p, q.*.rgt, rv, ix);
        if (rv.*.rtyp == context.STR and externs.isdigit(rv.*.s[0]) != 0) {
            rv.*.val = @floatFromInt(externs.atoi(rv.*.s));
        } else if (rv.*.rtyp != context.VAL) {
            return 2; // no start value given
        }
        const sv = guard.to_int(rv.*.val);
        nb = na - sv - 1;
        rv.*.s = externs.array_ix(q.*.lft.*.s, nb, ix);
        rv.*.rtyp = context.STR;
        guard.c_assert(nb >= 0 and nb < na, "nb >= 0 && nb < na", 4414, "get_cumulative");
    }
    externs.eval_aname(ref_p, q, rv, ix);
    guard.c_assert(rv.*.rtyp == context.STR, "rv->rtyp == STR", 4423, "get_cumulative");
    var cumulative = hash2_cum(rv.*.s, 0);
    var cntr: c_int = 1;
    while (cntr < na) : (cntr += 1) {
        nb = if (nb == 0) na - 1 else nb - 1;
        rv.*.s = externs.array_ix(q.*.lft.*.s, nb, ix);
        rv.*.rtyp = context.STR;
        externs.eval_aname(ref_p, q, rv, ix);
        guard.c_assert(rv.*.rtyp == context.STR, "rv->rtyp == STR", 4431, "get_cumulative");
        cumulative = hash2_cum(rv.*.s, cntr);
    }
    rv.*.val = @floatFromInt(cumulative);
    rv.*.rtyp = context.VAL;
    return 0;
}

/// C `name_to_set`: `#name` — the named token set, or the variable's set name.
pub export fn name_to_set(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(q.*.lft != null);
    const n = q.*.lft;
    switch (n.*.typ) {
        context.STRING => {
            rv.*.ptr = externs.cp_pset(n.*.s, q.*.rgt, ix);
            rv.*.rtyp = context.PTR;
        },
        context.NAME => {
            rv.*.ptr = externs.cp_pset(n.*.s, q.*.rgt, ix);
            if (rv.*.ptr == null) {
                const v = vars.get_var(ref_p, n, rv, ix);
                if (rv.*.rtyp == context.STR) rv.*.ptr = externs.cp_pset(v.*.s, q.*.rgt, ix);
                if (externs.verbose != 0 and rv.*.ptr == null) {
                    _ = externs.fprintf(
                        externs.stderr(),
                        "warning: no such set '%s'\n",
                        if (v != null and v.*.s != null) v.*.s else n.*.s,
                    );
                }
            }
            rv.*.rtyp = context.PTR;
        },
        else => {
            guard.warn("error: pset arg is not a name, variable, or string'\n", .{});
            rv.*.ptr = null;
            rv.*.rtyp = context.STP;
            externs.show_error(externs.stderr(), q.*.lnr);
            @import("calls.zig").unwind_stack(ix);
            guard.stop(ix);
        },
    }
}

/// C `convert_list2set`: turn a list variable into a named set.
pub export fn convert_list2set(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(rv != null);
    assert(ix >= 0);
    if (q == null or q.*.lft == null or q.*.rgt == null or
        q.*.rgt.*.typ != context.STRING or q.*.lft.*.typ != context.NAME)
    {
        _ = externs.fprintf(externs.stderr(), "error: usage list2set listname \"setname\"\n");
        if (q != null) externs.show_error(externs.stderr(), q.*.lnr);
        // The C assigns the token number `STOP`, not the value type `STP`.
        rv.*.rtyp = context.STOP;
        return;
    }
    const lst = vars.get_var(ref_p, q.*.lft, rv, ix);
    if (lst == null or lst.*.pm == null or lst.*.rtyp != context.PTR) {
        _ = externs.fprintf(externs.stderr(), "error: no list '%s'\n", q.*.lft.*.s);
        externs.show_error(externs.stderr(), q.*.lnr);
        rv.*.rtyp = context.STOP;
        return;
    }
    var nm: [*c]Prim = lst.*.pm;
    while (nm != null) : (nm = nm.*.nxt) {
        externs.add_pattern(q.*.rgt.*.s, "list2set", nm.*.jmp, nm.*.bound, ix);
    }
}
