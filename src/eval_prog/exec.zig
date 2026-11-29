// SPDX-License-Identifier: Apache-2.0

//! The evaluator's C entry points: `exec_prog`, `prep_prog`, `streamable`,
//! `stop_threads`, `has_stop`, `has_stop_cmd`, `tok_prog2eval`,
//! `convert_prog2eval` and `slice_set`.
//!
//! `prep_prog` is where the parser and the evaluator meet: it sets the input
//! stream, calls the hand-written parser (`xxparse`), builds the variable pool
//! and the block stack, renders the AST when asked to (`-preserve`,
//! `-debug 3`), rewrites `while` into `if2`, links the control flow, and
//! renders the FSM (`-debug 4`). The order of those steps is the C's, since
//! each one marks the tree the next one relies on.
//!
//! `exec_prog` runs one worker's tree and maps the result: `STP` is −1,
//! `PRCD` is −2, anything else is the value. `showprog` writes the program
//! graph once, opens it, and exits — which is the C's own behaviour, not an
//! error.
//!
//! `streamable` and `has_stop_cmd` walk the tree with `visit` bits as their
//! "already walked" marks. Both were recursive in the C; both are explicit
//! bounded stacks here, and `has_stop_cmd` keeps the C's `visit & 128` mark
//! and its first-node line number.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const walk = @import("walk.zig");
const parse_fsm = @import("zibra_parse").fsm;
const parse_passes = @import("zibra_parse").passes;
const parse_vars = @import("zibra_parse").vars;
const externs = @import("externs.zig");
const guard = @import("guard.zig");
const program = @import("program.zig");
const debug = @import("debug.zig");
const statements = @import("statements.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;
const FILE = context.File;

/// The stack the two tree walks use.
const Frames = walk.stack(Lextok);

/// C `exec_prog`: evaluate one worker's tree and return its status.
pub export fn exec_prog(q: [*c][*c]Prim, ix: c_int) c_int {
    assert(ix >= 0 and ix < externs.Ncore);
    assert(context.sep != null);
    var rv: Rtype = std.mem.zeroes(Rtype);
    context.sep[@intCast(ix)].T_stop = 0;
    if (externs.showprog == 1 and ix == 0) show_program();
    guard.c_assert(
        context.my_tree != null and context.my_tree[@intCast(ix)] != null,
        "my_tree != NULL && my_tree[ix] != NULL",
        5925,
        "exec_prog",
    );
    program.eval_prog(q, context.my_tree[@intCast(ix)], &rv, ix);
    if (context.sep[@intCast(ix)].P_debug == 2) _ = externs.printf("===%d\n", rv.rtyp);
    return switch (rv.rtyp) {
        context.STP => -1,
        context.PRCD => -2,
        else => guard.to_int(rv.val),
    };
}

/// The `showprog` arm: write the program graph, show it, and exit.
fn show_program() void {
    assert(externs.showprog == 1);
    const fd = externs.fopen(&externs.CobraDot, "a");
    if (fd == null) {
        _ = externs.fprintf(externs.stderr(), "cannot create '%s'\n", &externs.CobraDot);
        return;
    }
    _ = externs.fprintf(fd, "digraph prog {\n");
    _ = externs.fprintf(fd, "node [margin=0 fontsize=8];\n");
    _ = externs.fprintf(fd, "start [shape=plaintext];\n");
    _ = externs.fprintf(fd, "start -> N%p;\n", @as(?*anyopaque, @ptrCast(context.p_tree)));
    parse_passes.clr_marks(context.p_tree);
    debug.dump_graph(fd, context.p_tree, @constCast("U"));
    _ = externs.fprintf(fd, "}\n");
    _ = externs.fclose(fd);
    if (externs.json_format == 0) _ = externs.printf("wrote '%s'\n", &externs.CobraDot);
    if (externs.system(&externs.ShowDot) < 0) externs.perror(&externs.ShowDot);
    externs.exit(0);
}

/// C `streamable`: false when the program reads `.jmp` or `.prv`.
pub export fn streamable(t_in: Lextok) c_int {
    assert(externs.Ncore > 0);
    var steps = Frames.begin();
    defer steps.finish();
    steps.push(t_in);
    while (steps.pop()) |t| {
        if (externs.stream_override != 0 or t == null or (t.*.visit & 4) != 0) continue;
        t.*.visit |= 4;
        switch (t.*.typ) {
            context.PRV, context.JMP, context.N_CORE => {
                _ = externs.fprintf(
                    externs.stderr(),
                    "script contains .jmp or .prv and is therefore not streamable:\n",
                );
                externs.show_error(externs.stderr(), t.*.lnr);
                return 0;
            },
            context.CALL => {
                steps.push(t.*.c);
                steps.push(t.*.lft);
                steps.push(t.*.rgt);
            },
            else => {
                steps.push(t.*.lft);
                steps.push(t.*.rgt);
            },
        }
    }
    return 1;
}

/// C `prep_prog`: parse the program, prepare the tree, and report success.
pub export fn prep_prog(nfd: ?*FILE) c_int {
    assert(externs.Ncore > 0);
    var uniq: c_int = 0; // parse time only
    context.set_pfd(@ptrCast(nfd));
    context.n_blocks = 1;
    context.p_lnr = 1;
    context.v_cnt = 0;
    parse_vars.ini_vars();
    context.sep[0].T_stop = 0;
    if (@import("zibra_parse").xxparse() == 0 or context.sep[0].T_stop != 0) {
        _ = externs.fprintf(externs.stderr(), "[%d]\n", context.sep[0].T_stop);
        externs.show_error(externs.stderr(), context.p_lnr);
        return 0;
    }
    parse_vars.mk_varpool();
    context.none.fnm = @constCast("");
    context.none.typ = @constCast("");
    context.none.txt = @constCast("");
    parse_vars.ini_blocks();
    if (externs.showprog == 0 and (externs.preserve != 0 or
        context.sep[0].P_debug == 3))
    {
        dump_ast_file(&uniq);
    }
    context.p_tree = parse_passes.fix_while(context.p_tree); // visit |= 1
    parse_fsm.mk_fsm(context.p_tree, 0); // visit |= 2
    parse_passes.opt_fsm(context.p_tree); // visit |= 8
    var ix: c_int = 0;
    while (ix < externs.Ncore) : (ix += 1) context.my_tree[@intCast(ix)] = context.p_tree;
    if (externs.stream == 1 and streamable(context.p_tree) == 0) return 0;
    if (externs.showprog == 0 and (externs.preserve != 0 or
        context.sep[0].P_debug == 4))
    {
        dump_fsm_file(&uniq);
    }
    return 1;
}

/// The `-preserve`/`-debug 3` AST dump of `prep_prog`.
fn dump_ast_file(uniq: *c_int) void {
    const x = externs.fopen(&externs.CobraDot, "a");
    if (x == null) {
        _ = externs.printf("cannot create '%s'\n", &externs.CobraDot);
        return;
    }
    _ = externs.fprintf(x, "digraph X%d {\n", uniq.*);
    uniq.* += 1;
    debug.draw_ast(context.p_tree, x);
    _ = externs.fprintf(x, "}\n");
    _ = externs.fclose(x);
    if (externs.preserve != 0) _ = externs.printf("wrote: %s\n", &externs.CobraDot);
    if (context.sep[0].P_debug == 3 and externs.system(&externs.ShowDot) < 0) {
        externs.perror(&externs.ShowDot);
    }
    _ = externs.sleep(1);
}

/// The `-preserve`/`-debug 4` FSM dump of `prep_prog`.
fn dump_fsm_file(uniq: *c_int) void {
    const x = externs.fopen(&externs.FsmDot, "a");
    if (x == null) {
        _ = externs.printf("cannot create '%s'\n", &externs.FsmDot);
        return;
    }
    _ = externs.fprintf(x, "digraph X%d {\n", uniq.*);
    uniq.* += 1;
    debug.draw_fsm(context.p_tree, x); // visit |= 4
    _ = externs.fprintf(x, "}\n");
    _ = externs.fclose(x);
    if (externs.preserve != 0) _ = externs.printf("wrote: %s\n", &externs.FsmDot);
    if (context.sep[0].P_debug == 4 and externs.system(&externs.ShowFsm) < 0) {
        externs.perror("ShowFsm");
    }
    _ = externs.sleep(1); // in case there is more than one
    externs.exit(0); // version 5.0
}

/// C `stop_threads`: make every worker stop at its next statement.
pub export fn stop_threads() void {
    assert(externs.Ncore > 0);
    var i: c_int = 0;
    while (i < externs.Ncore) : (i += 1) context.sep[@intCast(i)].T_stop += 1;
}

/// C `has_stop_cmd`: the line number of the first `Stop`, or zero.
pub export fn has_stop_cmd(p_in: Lextok) c_int {
    var steps = Frames.begin();
    defer steps.finish();
    steps.push(p_in);
    while (steps.pop()) |p| {
        if (p == null or (p.*.visit & 128) != 0) continue;
        p.*.visit |= 128;
        if (p.*.typ == context.STOP) return p.*.lnr + 1;
        steps.push(p.*.c);
        steps.push(p.*.b);
        steps.push(p.*.a);
        steps.push(p.*.rgt);
        steps.push(p.*.lft);
    }
    return 0;
}

/// C `has_stop`: whether the parsed program contains a `Stop`.
pub export fn has_stop() c_int {
    assert(externs.Ncore > 0);
    return has_stop_cmd(context.p_tree);
}

/// C `tok_prog2eval`: translate a token number to `cobra_eval.y`'s numbering.
pub export fn tok_prog2eval(t_in: c_int) c_int {
    return switch (t_in) {
        context.SIZE => 258,
        context.NR => 259,
        context.NAME => 260,
        context.OR => 263,
        context.AND => 264,
        context.EQ => 265,
        context.NE => 266,
        context.GT => 267,
        context.LT => 268,
        context.GE => 269,
        context.LE => 270,
        else => t_in,
    };
}

/// C `convert_prog2eval`: the same translation over a whole tree, in place.
pub export fn convert_prog2eval(p_in: Lextok) void {
    var steps = Frames.begin();
    defer steps.finish();
    steps.push(p_in);
    while (steps.pop()) |p| {
        if (p == null) continue;
        p.*.typ = tok_prog2eval(p.*.typ);
        steps.push(p.*.rgt);
        steps.push(p.*.lft);
    }
}

/// C `slice_set`: keep the matches of a `pset` that satisfy its constraint.
pub export fn slice_set(x_in: [*c]context.Named, constraint: Lextok, commandline: c_int) void {
    if (constraint == null or x_in == null or x_in.*.cloned == null) return;
    var last_p: [*c]Prim = null;
    var p: [*c]Prim = x_in.*.cloned;
    while (p != null) : (p = p.*.nxt) {
        var irv: Rtype = std.mem.zeroes(Rtype);
        irv.rtyp = context.VAL;
        if (constraint.*.typ == context.STRING) {
            keeps_text(p, constraint.*.s, &irv);
        } else if (commandline != 0) {
            keeps_constraint(p, constraint, &irv);
        } else {
            keeps_program(p, constraint, &irv);
        }
        if (irv.rtyp != context.VAL) {
            _ = externs.fprintf(externs.stderr(), "pset %s: bad constraint\n", x_in.*.nm);
            break;
        }
        if (irv.val == 0) { // delete from the list
            if (last_p == null) {
                x_in.*.cloned = x_in.*.cloned.?.nxt;
                if (x_in.*.cloned) |head| head.prv = null;
            } else {
                last_p.*.nxt = p.*.nxt;
                if (p.*.nxt) |after| after.prv = @ptrCast(last_p);
            }
            continue; // last_p stays where it was
        }
        last_p = p;
    }
}

/// `ps = A with "string"`: does any token in the match read `text`?
fn keeps_text(p: [*c]Prim, text: [*c]const u8, irv: *Rtype) void {
    assert(p != null);
    assert(text != null);
    irv.val = 0;
    var s: [*c]Prim = p.*.jmp;
    const stop: [*c]Prim = p.*.bound;
    while (s.*.seq <= stop.*.seq) : (s = s.*.nxt) {
        if (externs.strcmp(s.*.txt, text) == 0) {
            irv.val = 1;
            return;
        }
    }
}

/// `ps = A with (constraint)` on the command line: `evaluate` per token.
fn keeps_constraint(p: [*c]Prim, constraint: Lextok, irv: *Rtype) void {
    assert(p != null);
    assert(constraint != null);
    convert_prog2eval(constraint);
    var s: [*c]Prim = p.*.jmp;
    const stop: [*c]Prim = p.*.bound;
    while (s.*.seq <= stop.*.seq) : (s = s.*.nxt) {
        irv.val = @floatFromInt(externs.evaluate(s, constraint, 0, 0));
        if (irv.val != 0) return;
    }
}

/// `pset(A) with (constraint)`: one inline evaluation per token; any positive
/// result keeps the match.
fn keeps_program(p: [*c]Prim, constraint: Lextok, irv: *Rtype) void {
    assert(p != null);
    assert(constraint != null);
    var s: [*c]Prim = p.*.jmp;
    const stop: [*c]Prim = p.*.bound;
    while (s.*.seq <= stop.*.seq) : (s = s.*.nxt) {
        program.eval_prog(&s, constraint, irv, 0); // pset(A) with (constraint)
        if (irv.val > 0) return;
    }
}
