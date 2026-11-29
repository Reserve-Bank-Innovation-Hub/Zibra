// SPDX-License-Identifier: Apache-2.0

//! The statement machine: `eval_prog`, the driver C wrote as one 958-line
//! switch with `goto next`.
//!
//! The C evaluates one node per iteration: it resets `rv` to `VAL 0`, prints
//! the `-debug 2` trace line, runs the node's action, and then decides whether
//! to continue with another node (`goto next`), with the node's FSM successor
//! (`q->a` for the statement kinds the linker chain), or to stop. That
//! decision is the *tail* of the switch and it is what makes the machine
//! iterative rather than recursive: a `CALL` jumps into the function body
//! whose `RETURN` pops back to the caller's continuation.
//!
//! Here the same walk is `eval_prog`'s loop over a `Driver`: it holds the node,
//! the cursor, the value and the two flags a node's action can set
//! (`restart` for `goto next`, `next_is_successor` for the tail). The actions
//! themselves are grouped by subject in `statements.zig` and
//! `operators.zig`; each answers whether it handled the node, so the switch
//! that would have been one function is six small ones.
//!
//! The loop bound is the program itself: every iteration either consumes the
//! statement chain or jumps along the FSM, and the C had the same shape with
//! `goto`. Nothing here allocates.
//!
//! `sep[ix].Nest` counts the open evaluations (the recursion depth in the C)
//! and drives the indentation of the `-debug 2` trace; `nest` mirrors it for
//! `doindent`. Both are updated exactly where the C updated them.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const program_operators = @import("operators.zig");
const statements = @import("statements.zig");
const control = @import("control.zig");
const io = @import("io.zig");
const sets = @import("sets.zig");
const misc = @import("misc.zig");
const lists = @import("lists.zig");
const debug = @import("debug.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// The mutable state of one `eval_prog` run.
pub const Driver = struct {
    ref_p: [*c][*c]Prim,
    rv: [*c]Rtype,
    ix: c_int,
    /// The node being evaluated.
    q: Lextok = null,
    /// The token the node is evaluated against (`*ref_p`).
    p: [*c]Prim = null,
    /// Set by a node whose action continues at another node.
    restart: bool = false,

    /// Re-reads the cursor after a node that could have moved it.
    pub fn sync(self: *Driver) void {
        assert(self.ref_p != null);
        self.p = self.ref_p.*;
    }
};

/// C `eval_prog`: evaluate `q` against the cursor `ref_p` points at, and stop
/// when the worker has stopped or the path ends.
pub export fn eval_prog(
    ref_p: [*c][*c]Prim,
    q_in: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
) void {
    assert(rv != null);
    assert(ix >= 0 and ix < externs.Ncore);
    assert(context.sep != null);
    context.sep[@intCast(ix)].Nest += 1;
    var driver = Driver{ .ref_p = ref_p, .rv = rv, .ix = ix, .q = q_in };
    while (true) {
        if (driver.q == null or guard.stopped(ix)) {
            finish(&driver);
            return;
        }
        driver.sync();
        // The C sets the two fields each node may overwrite; `s` and `ptr`
        // keep their previous contents and are only read when the tag says so.
        rv.*.rtyp = context.VAL; // default type
        rv.*.val = 0; // default value
        context.p_lnr = driver.q.*.lnr;
        trace_verbose(&driver);
        if (context.sep[@intCast(ix)].P_debug == 2) trace_debug(&driver);
        driver.restart = false;
        dispatch(&driver);
        if (driver.restart) continue;
        tail(&driver);
    }
}

/// The `-v -v -v` trace line: the node, its worker cursor and its spelling.
fn trace_verbose(driver: *const Driver) void {
    assert(driver.q != null);
    if (guard.verbose_level(driver.ix) <= 2) return;
    externs.lock_other(driver.ix);
    _ = externs.fprintf(
        externs.stderr(),
        "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
        driver.ix,
        driver.p.*.seq,
        driver.p.*.lnr,
        driver.q.*.typ,
    );
    debug.tok2txt(driver.q, externs.stdout());
    _ = externs.fflush(externs.stdout());
    externs.unlock_other(driver.ix);
}

/// The `-debug 2` trace line: tags, cursor and the node's own text.
fn trace_debug(driver: *const Driver) void {
    assert(driver.q != null);
    value.doindent();
    _ = externs.printf(
        "%d | %d | %d ::%d:'%s:%d: %s:%s'\t",
        driver.q.*.tag,
        if (driver.q.*.a != null) driver.q.*.a.*.tag else 0,
        if (driver.q.*.b != null) driver.q.*.b.*.tag else 0,
        driver.p.*.seq,
        driver.p.*.fnm,
        driver.p.*.lnr,
        driver.p.*.typ,
        driver.p.*.txt,
    );
    debug.tok2txt(driver.q, externs.stdout());
}

/// The C's `next:` block: the only exit of the machine.
fn finish(driver: *const Driver) void {
    assert(driver.rv != null);
    const ix = driver.ix;
    if (context.sep[@intCast(ix)].P_debug == 2) {
        context.nest = context.sep[@intCast(ix)].Nest;
        value.doindent();
        const which: [*c]const u8 = if (driver.q == null) "path ends" else "stopped";
        _ = externs.printf("--%s\n", which);
    }
    context.sep[@intCast(ix)].Nest -= 1;
    if (driver.rv.*.rtyp == context.UNDEF) {
        driver.rv.*.rtyp = context.VAL;
        driver.rv.*.val = 0;
    }
}

/// Runs the action of the current node.
fn dispatch(driver: *Driver) void {
    assert(driver.q != null);
    if (program_operators.operators(driver)) return;
    if (program_operators.tokens(driver)) return;
    if (statements.value_ops(driver)) return;
    if (io.io(driver)) return;
    if (control.control(driver)) return;
    if (sets.sets(driver)) return;
    if (misc.misc(driver)) return;
    if (lists.lists(driver)) return;
    statements.unexpected(driver);
}

/// The C's post-switch block: which node, if any, is evaluated next.
fn tail(driver: *Driver) void {
    assert(driver.rv != null);
    const q = driver.q;
    if (driver.rv.*.rtyp == context.STP or driver.rv.*.rtyp == context.PRCD or q == null) {
        driver.q = null;
    } else if (chains(statements.is_chained(q.*.typ))) {
        driver.q = q.*.a;
    } else {
        // A `CALL` keeps its node; every other type ends the walk.
        driver.q = if (q.*.typ == context.CALL) q else null;
    }
    if (context.sep[@intCast(driver.ix)].P_debug == 2) trace_end(driver);
}

/// True when the C's tail assigns `q = q->a` for this node type.
fn chains(decision: statements.Chain) bool {
    assert(decision != .stop or decision == .stop);
    return decision == .chain;
}

/// The `-debug 2` tail line: the result and its string form.
fn trace_end(driver: *const Driver) void {
    value.doindent();
    _ = externs.printf("--end eval_prog rv: '");
    value.what_type(externs.stdout(), driver.rv.*.rtyp);
    _ = externs.printf(
        "' val %f --> str: %s\n",
        @as(f64, driver.rv.*.val),
        @as([*c]const u8, if (driver.rv.*.rtyp == context.STR) driver.rv.*.s else ""),
    );
}
