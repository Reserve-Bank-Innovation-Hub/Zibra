// SPDX-License-Identifier: Apache-2.0

//! The operator and value nodes of `eval_prog`: arithmetic, comparisons, the
//! dotted field reads, `print`, `name`, `++`/`--` and `=`.
//!
//! Two C details are load-bearing and reproduced deliberately:
//!
//! * `.` with no base and a right child *re-enters the machine on the child*
//!   (`goto next`), which skips the tail decision, so `print .txt` continues
//!   from the field node as if it were the statement;
//! * `print` owns the worker's print lock while it writes and restores
//!   `has_lock` only when it took the lock itself (`puts` keeps it), which is
//!   what makes a `puts` inside a `print` argument list not deadlock.
//!
//! After `=` the cursor may have moved, so the driver re-reads `*ref_p`
//! exactly as the C did (`p = *ref_p`), and the token the rest of the
//! statement sees is the new one.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const arith = @import("arith.zig");
const strings = @import("strings.zig");
const token = @import("token.zig");
const assign = @import("assign.zig");
const derive = @import("derive.zig");
const print = @import("print.zig");
const vars = @import("vars.zig");
const program = @import("program.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// The binary, unary and compare operators.
pub fn operators(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    switch (q.*.typ) {
        context.OR => arith.do_or(d.ref_p, q, d.rv, ix),
        context.AND => arith.do_and(d.ref_p, q, d.rv, ix),
        context.EXP => arith.binexp(d.ref_p, q, d.rv, ix),
        context.B_OR,
        context.B_AND,
        context.B_XOR,
        context.LSH,
        context.RSH,
        context.GT,
        context.LT,
        context.GE,
        context.LE,
        '-',
        '*',
        '/',
        '%',
        => arith.binary(d.ref_p, q, d.rv, ix, q.*.typ),
        '+' => arith.plus(d.ref_p, q, d.rv, ix),
        context.UMIN => {
            unary(d.ref_p, q, d.rv, ix, false);
            return true;
        },
        '!' => {
            unary(d.ref_p, q, d.rv, ix, true);
            return true;
        },
        '~' => {
            strings.match_anywhere(d.ref_p, q, d.rv, ix, d.p);
        },
        '^' => {
            strings.match_at_start(d.ref_p, q, d.rv, ix, d.p);
        },
        context.RANGE => {
            _ = range(d);
        },
        context.EQ, context.NE => {
            var tmp: Rtype = std.mem.zeroes(Rtype);
            program.eval_prog(d.ref_p, q.*.lft, &tmp, ix);
            program.eval_prog(d.ref_p, q.*.rgt, d.rv, ix);
            @import("compare.zig").eval_eq(@intFromBool(q.*.typ == context.EQ), &tmp, d.rv);
        },
        else => return false,
    }
    return true;
}

/// C `unop(-)` and `unop(!)`: one operand, converted to a value.
fn unary(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int, negate: bool) void {
    assert(q != null);
    assert(rv != null);
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    value.str2val(rv);
    if (!guard.check(rv.*.rtyp == context.VAL, "unop", "rv->rtyp == VAL", q.*.rgt, rv, ix)) return;
    if (negate) {
        rv.*.val = @floatFromInt(@intFromBool(rv.*.val == 0));
    } else {
        rv.*.val = -rv.*.val;
    }
}

/// `range`: the distance in lines between the current token and its bound.
fn range(d: *program.Driver) bool {
    assert(d.q != null);
    const p = d.p;
    const rv = d.rv;
    if (p != null and token.jump(p) != null and token.bound(p) != null and
        token.bound(p).*.seq >= token.jump(p).*.seq and token.jump(p).*.seq > 0 and
        externs.strcmp(token.jump(p).*.fnm, token.bound(p).*.fnm) == 0 and
        externs.strcmp(p.*.txt, "Pattern") == 0)
    {
        rv.*.val = @floatFromInt(token.bound(p).*.lnr - token.jump(p).*.lnr);
        return true;
    }
    if (p != null and (token.bound(p) != null or token.jump(p) != null)) {
        const other: [*c]Prim = if (token.bound(p) != null) token.bound(p) else token.jump(p);
        if (externs.strcmp(other.*.fnm, p.*.fnm) == 0) {
            rv.*.val = @floatFromInt(other.*.lnr - p.*.lnr);
            return true;
        }
    }
    rv.*.val = 0;
    return true;
}

/// The nodes that read or print a value: `.`, `print`, `name`, `++`/`--`, `=`
/// and the field tokens.
pub fn tokens(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.NR => d.rv.*.val = @floatFromInt(q.*.val),
        context.TRUE => d.rv.*.val = 1,
        context.FALSE => d.rv.*.val = 0,
        '#' => d.rv.*.val = @floatFromInt(@intFromBool(
            externs.strcmp(if (d.p != null) d.p.*.txt else "", q.*.rgt.*.s) == 0,
        )),
        '@' => d.rv.*.val = @floatFromInt(@import("calls.zig").ref_at_type(d.p, q.*.rgt.*.s)),
        context.CPU => d.rv.*.val = @floatFromInt(d.ix),
        context.N_CORE => d.rv.*.val = @floatFromInt(externs.Ncore),
        context.BEGIN, context.END, context.FIRST_T, context.LAST_T => set_token_ref(d, q.*.typ),
        context.TERSE => d.rv.*.val = @floatFromInt(externs.no_display),
        context.VERBOSE => d.rv.*.val = @floatFromInt(guard.verbose_level(d.ix)),
        context.STRING => {
            d.rv.*.rtyp = context.STR;
            d.rv.*.s = q.*.s;
        },
        ',' => {
            d.rv.*.rtyp = context.STR;
            d.rv.*.s = derive.derive_string(d.ref_p, q, d.ix, null);
        },
        context.FCT,
        context.FNM,
        context.TYP,
        context.TXT,
        context.JMP,
        context.BOUND,
        context.MBND_D,
        context.MBND_R,
        context.NXT,
        context.PRV,
        context.ROUND,
        context.BRACKET,
        context.CURLY,
        context.LEN,
        context.LNR,
        context.MARK,
        context.SEQ,
        => assign.get_field(d.p, q, d.rv),
        '.' => {
            dot(d);
            return true;
        },
        context.PRINT => {
            do_print(d);
            return true;
        },
        context.NAME => {
            name(d);
            return true;
        },
        context.INCR, context.DECR => arith.do_incr_decr(d.ref_p, q, d.rv, d.ix, d.p),
        '=' => {
            assign.do_assignment(d.ref_p, q, d.rv, d.ix, d.p);
            d.sync();
            return true;
        },
        else => return false,
    }
    return true;
}

/// `Begin`, `End`, `First`, `Last`: the four cursor extremes.
fn set_token_ref(d: *program.Driver, typ: c_int) void {
    assert(d.rv != null);
    d.rv.*.rtyp = context.PTR;
    d.rv.*.ptr = switch (typ) {
        context.BEGIN => externs.tokrange[@intCast(d.ix)].from,
        context.END => externs.tokrange[@intCast(d.ix)].upto,
        context.FIRST_T => externs.prim,
        context.LAST_T => externs.plst,
        else => unreachable,
    };
}

/// `.` in the C: a bare field chain continues the machine, else `do_dot`.
fn dot(d: *program.Driver) void {
    assert(d.q != null);
    if (d.q.*.lft == null and d.q.*.rgt != null) {
        d.q = d.q.*.rgt;
        if (d.q.*.typ == '.') {
            assign.dot_chain(d.p, d.q, d.rv, d.ix); // Prim *p, dotexpr q
        } else {
            d.restart = true; // avoid recursion
        }
        return;
    }
    assign.do_dot(d.ref_p, d.q, d.rv, d.ix, d.p);
}

/// `name`: read the binding's value of whichever type it holds.
fn name(d: *program.Driver) void {
    assert(d.q != null);
    const n = vars.get_var(d.ref_p, d.q, d.rv, d.ix);
    switch (d.rv.*.rtyp) {
        context.VAL => d.rv.*.val = n.*.v,
        context.STR => d.rv.*.s = n.*.s,
        context.PTR => d.rv.*.ptr = n.*.pm,
        else => {},
    }
}

/// `print`: write the arguments under the print lock.
fn do_print(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    if (!guard.check(
        context.has_lock[@intCast(ix)] != context.PRINT,
        "puts",
        "has_lock[ix] != PRINT",
        q,
        d.rv,
        ix,
    )) return;
    if (context.has_lock[@intCast(ix)] != context.PUTS) { // we do not already own the lock
        externs.lock_print(ix); // do not call lock twice in the same process
        context.has_lock[@intCast(ix)] = context.PRINT;
    }
    if (print.format_string(q.*.lft) != 0) {
        print.print_format(d.ref_p, q.*.lft, d.rv, ix);
    } else {
        print.print_args(d.ref_p, q.*.lft, d.rv, ix);
    }
    _ = externs.fflush(externs.stdout());
    if (context.has_lock[@intCast(ix)] != context.PUTS) {
        context.has_lock[@intCast(ix)] = 0;
        externs.unlock_print(ix);
    }
}
