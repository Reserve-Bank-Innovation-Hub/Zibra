// SPDX-License-Identifier: Apache-2.0

//! Parse-tree construction for the inline-program grammar.
//!
//! These are the C actions that build a `Lextok` tree: `new_lex`, the loop
//! builders (`mk_for`, `mk_foreach`, `mk_foreach_token_in_pattern`), the
//! label/scope helpers and the diagnostic printer. The evaluator walks the
//! tree these functions produce, so the child order and the tag sequence are
//! part of the contract.
//!
//! The C source is `reference/upstream/src/cobra_prog.y` lines 679-1840.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const vars = @import("vars.zig");
const lexer = @import("lexer.zig");
const c_stdio = @import("zibra_compat").stdio;

pub const Lexptr = c.Lexptr;
pub const Prim = c.Prim;

extern var Ncore: c_int;
extern var verbose: c_int;
extern var no_match: c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn snprintf(buf: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
extern fn strncpy(dst: [*c]u8, src: [*c]const u8, n: usize) [*c]u8;
extern fn is_pset(name: [*c]const u8) c_int;
extern var yytext: [*c]u8;

/// C `isprint` for a token number, as the translated unit computes it.
///
/// The translator lowered `isprint(c)` to `(unsigned)(c - 32) < 95`, which is
/// the C locale's printable-ASCII test and is defined for every `int`. libc's
/// `isprint` is not: a token number above 255 (UMIN and friends are 377)
/// indexes past the range the C standard allows, and the glibc table read
/// there happens to answer "printable", which printed `'y'` for UMIN. Keeping
/// the translator's predicate keeps the diagnostic bytes identical.
fn is_ascii_printable(typ: c_int) bool {
    assert(typ >= -1);
    return @as(c_uint, @bitCast(typ)) -% 32 < 95;
}

/// C `new_lex`: allocate a node and set its four bookkeeping fields.
pub export fn new_lex(tp: c_int, lft: Lexptr, rgt: Lexptr) Lexptr {
    assert(tp >= 0);
    const raw = emalloc(@sizeOf(c.Lextok), 73) orelse @panic("parse: out of memory");
    const node: Lexptr = @ptrCast(@alignCast(raw));
    node.* = std.mem.zeroes(c.Lextok);
    node.*.typ = tp;
    node.*.lft = lft;
    node.*.rgt = rgt;
    node.*.lnr = c.p_lnr;
    node.*.tag = @truncate(@as(c_uint, @bitCast(c.p_seq)));
    c.p_seq += 1;
    return node;
}

/// C `set_break`: create the shared `break` and `continue` stubs.
pub fn set_break() void {
    c.break_out = new_lex(c.SKIP, null, null);
    c.break_nm = new_lex(c.NAME, null, null);
    const raw = emalloc(8, 74) orelse @panic("parse: out of memory");
    c.break_nm.*.s = @ptrCast(@alignCast(raw));
    _ = snprintf(c.break_nm.*.s, 8, "_L%d_", c.v_cnt);
    mk_lab(c.break_nm, c.break_out);
}

/// C `add_return`: append a return to a function body.
pub fn add_return(p: Lexptr) Lexptr {
    assert(p != null);
    if (p.*.rgt == null) return p;
    if (p.*.typ == '=') {
        const ret = new_lex(c.RETURN, null, null);
        return new_lex(';', p, ret);
    }
    if (p.*.rgt.*.typ == ';') {
        p.*.rgt = add_return(p.*.rgt);
        return p;
    }
    if (p.*.rgt.*.typ != c.RETURN) {
        const stub = new_lex(c.RETURN, null, null);
        p.*.rgt = new_lex(';', p.*.rgt, stub);
    }
    return p;
}

/// C `replace_break`: rewrite `break` nodes to a goto of the loop exit.
pub fn replace_break(b: Lexptr, out: Lexptr) void {
    assert(b == null or @intFromPtr(b) != 0);
    assert(out == null or @intFromPtr(out) != 0);
    if (b == null) return;
    if (b.*.typ == c.BREAK) {
        b.*.typ = c.GOTO;
        b.*.lft = out;
    }
    replace_break(b.*.lft, out);
    if (b.*.typ != c.WHILE) replace_break(b.*.rgt, out);
}

/// C `replace_continue`: rewrite `continue` nodes to a loop-continue stub.
pub fn replace_continue(b: Lexptr, stub: Lexptr) void {
    assert(b == null or @intFromPtr(b) != 0);
    assert(stub == null or @intFromPtr(stub) != 0);
    if (b == null) return;
    if (b.*.typ == c.CONTINUE) {
        b.*.typ = ';';
        b.*.lft = stub.*.lft;
        b.*.rgt = stub.*.rgt;
    }
    replace_continue(b.*.lft, stub);
    replace_continue(b.*.rgt, stub);
}

var foreach_token_seq: c_int = 0;

/// C `mk_foreach_token_in_pattern`: expand a foreach over a pattern set.
pub fn mk_foreach_token_in_pattern(nm: Lexptr, p: Lexptr, body: Lexptr, out: Lexptr) Lexptr {
    assert(nm != null and p != null and body != null and out != null);
    const jmp = new_lex(c.JMP, null, null);
    const from = new_lex('.', p, jmp);
    const bound = new_lex(c.BOUND, null, null);
    const upto = new_lex('.', p, bound);
    const temp = new_lex(c.NAME, null, null);
    temp.*.s = @ptrCast(@constCast("temp"));
    const init1 = new_lex('=', temp, upto);
    const init2 = new_lex('=', nm, from);
    const seq1 = new_lex('.', nm, new_lex(c.SEQ, null, null));
    const seq2 = new_lex('.', temp, new_lex(c.SEQ, null, null));
    const seq3 = new_lex('.', from, new_lex(c.SEQ, null, null));
    const nxt = new_lex('.', nm, new_lex(c.NXT, null, null));
    const cond = new_lex(c.LE, seq1, seq2);
    const incr = new_lex('=', nm, nxt);
    const loop = new_lex(c.NAME, null, null);
    const raw = emalloc(8, 74) orelse @panic("parse: out of memory");
    loop.*.s = @ptrCast(@alignCast(raw));
    _ = snprintf(loop.*.s, 8, "_%d@_", foreach_token_seq);
    foreach_token_seq += 1;
    const gt = new_lex(c.GOTO, loop, null);
    const s1 = new_lex(';', body, incr);
    const s2 = new_lex(';', s1, gt);
    const whl = new_lex(c.WHILE, cond, s2);
    mk_lab(loop, whl);
    const both = new_lex(';', init2, whl);
    const prep = new_lex(';', init1, both);
    const c_nxt = new_lex('.', nm, new_lex(c.NXT, null, null));
    const c_incr = new_lex('=', nm, c_nxt);
    const c_gt = new_lex(c.GOTO, loop, null);
    const c_continue = new_lex(';', c_incr, c_gt);
    replace_continue(body, c_continue);
    const zero = new_lex(c.NR, null, null);
    const brk = new_lex(c.GOTO, out, null);
    const cc = new_lex(c.EQ, seq3, zero);
    const ff = new_lex(c.IF, cc, brk);
    return new_lex(';', ff, prep);
}

var foreach_seq: c_int = 0;

/// C `mk_foreach`: expand a foreach over a named set.
pub fn mk_foreach(opt_type_in: Lexptr, nm: Lexptr, p: Lexptr, body: Lexptr, out: Lexptr) Lexptr {
    var opt_type = opt_type_in;
    if (opt_type != null) {
        assert(opt_type.*.typ == c.NAME);
        if (strcmp(opt_type.*.s, "token") == 0) {
            opt_type = null;
        } else if (strcmp(opt_type.*.s, "pattern") == 0) {
            // keep the type
        } else if (strcmp(opt_type.*.s, "index") == 0 or
            strcmp(opt_type.*.s, "element") == 0)
        {
            return mk_for(nm, p, body, out);
        } else {
            _ = fprintf(c_stdio.stderr(), "error: usage: foreach [pattern token index] (...)\n");
            return new_lex(c.STOP, null, null);
        }
    }
    if (p == null or p.*.s == null) {
        _ = fprintf(c_stdio.stderr(), "foreach: bad format: missing name\n");
        return new_lex(c.STOP, null, null);
    }
    replace_break(body, out);
    const is_set = is_pset(p.*.s);
    if (is_set == 0 and opt_type == null) {
        if (p.*.typ == c.NAME) return mk_foreach_token_in_pattern(nm, p, body, out);
        _ = fprintf(c_stdio.stderr(), "error: unexpected type '%d' of '%s'\n", p.*.typ, p.*.s);
        return new_lex(c.STOP, null, null);
    }
    const zero = new_lex(c.NR, null, null);
    const a1 = new_lex(c.CP_PSET, p, null);
    const a2 = new_lex('=', nm, a1);
    const seq = new_lex('.', nm, new_lex(c.SEQ, null, null));
    const nxt = new_lex('.', nm, new_lex(c.NXT, null, null));
    const cond = new_lex(c.GT, seq, zero);
    const asgn = new_lex('=', nm, nxt);
    const loop = new_lex(c.NAME, null, null);
    const raw = emalloc(8, 74) orelse @panic("parse: out of memory");
    loop.*.s = @ptrCast(@alignCast(raw));
    _ = snprintf(loop.*.s, 8, "_@%d@_", foreach_seq);
    foreach_seq += 1;
    const gt = new_lex(c.GOTO, loop, null);
    const s1 = new_lex(';', body, asgn);
    const s2 = new_lex(';', s1, gt);
    const whl = new_lex(c.WHILE, cond, s2);
    mk_lab(loop, whl);
    const both = new_lex(';', a2, whl);
    const c_nxt = new_lex('.', nm, new_lex(c.NXT, null, null));
    const c_incr = new_lex('=', nm, c_nxt);
    const c_gt = new_lex(c.GOTO, loop, null);
    const c_continue = new_lex(';', c_incr, c_gt);
    replace_continue(body, c_continue);
    return both;
}

var for_seq: c_int = 0;

/// C `mk_for`: expand a `for name in array` loop.
pub fn mk_for(nm: Lexptr, ar: Lexptr, body: Lexptr, out: Lexptr) Lexptr {
    assert(nm != null and ar != null and body != null and out != null);
    const one = new_lex(c.NR, null, null);
    one.*.val = 1;
    const zero = new_lex(c.NR, null, null);
    replace_break(body, out);
    _ = vars.mk_var(nm.*.s, c.STR, 0);
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        const vn = vars.mk_var("__tmp__", c.PTR, ix);
        if (vn != null) vn.*.rtyp = c.PTR;
    }
    const tt = new_lex(c.NAME, null, null);
    tt.*.s = @ptrCast(@constCast("__tmp__"));
    const mrk = new_lex('.', tt, new_lex(c.MARK, null, null));
    const seq = new_lex('.', tt, new_lex(c.SEQ, null, null));
    const txt = new_lex('.', tt, new_lex(c.TXT, null, null));
    const asgn1 = new_lex('=', seq, new_lex(c.SIZE, null, ar));
    const asgn2 = new_lex('=', mrk, zero);
    const asgn3 = new_lex('=', nm, txt);
    const cond = new_lex(c.LT, mrk, seq);
    const incr = new_lex('=', mrk, new_lex('+', mrk, one));
    const setv = new_lex('=', txt, new_lex(c.RETRIEVE, mrk, ar));
    const loop = new_lex(c.NAME, null, null);
    const raw = emalloc(8, 74) orelse @panic("parse: out of memory");
    loop.*.s = @ptrCast(@alignCast(raw));
    _ = snprintf(loop.*.s, 8, "_@%d_", for_seq);
    for_seq += 1;
    const gt = new_lex(c.GOTO, loop, null);
    const s1 = new_lex(';', body, gt);
    const s2 = new_lex(';', incr, s1);
    const s3 = new_lex(';', asgn3, s2);
    const s4 = new_lex(';', setv, s3);
    const whl = new_lex(c.WHILE, cond, s4);
    mk_lab(loop, whl);
    const s5 = new_lex(';', asgn2, whl);
    const c_skp = new_lex(c.SKIP, null, null);
    const c_gt = new_lex(c.GOTO, loop, null);
    const c_continue = new_lex(';', c_skp, c_gt);
    replace_continue(body, c_continue);
    return new_lex(';', asgn1, s5);
}

/// C `check_global`: refuse a nested function definition.
pub fn check_global(nm: Lexptr) void {
    assert(nm == null or @intFromPtr(nm) != 0);
    if (nm != null and c.in_fct_def != null) {
        _ = fprintf(c_stdio.stderr(), "fct def %s is nested in fct def %s\n", nm.*.s,
            c.in_fct_def.*.s);
        yyerror("nested function definition");
    }
    c.in_fct_def = nm;
}

/// C `mk_lab`: register a label in the current scope.
pub fn mk_lab(t: Lexptr, p: Lexptr) void {
    assert(t != null and p != null);
    var lab: [*c]c.Var_nm = c.lab_lst;
    while (lab != null) : (lab = lab.*.nxt) {
        if (strcmp(lab.*.nm, t.*.s) == 0) {
            if (no_match == 0) {
                const op: Lexptr = @ptrCast(@alignCast(lab.*.pm));
                if (p != null and op != null and op.*.lnr != p.*.lnr) {
                    _ = fprintf(c_stdio.stderr(), "line %d: warning: label '%s' redefined\n",
                        p.*.lnr, t.*.s);
                }
            }
            if (lab.*.pm != @as([*c]Prim, @ptrCast(p))) {
                lab.*.pm = @ptrCast(p);
                lab.*.cdepth = c.Cdepth[0];
            }
            return;
        }
    }
    const raw = emalloc(@sizeOf(c.Var_nm), 75) orelse @panic("parse: out of memory");
    const fresh: [*c]c.Var_nm = @ptrCast(@alignCast(raw));
    fresh.* = std.mem.zeroes(c.Var_nm);
    fresh.*.nm = t.*.s;
    fresh.*.pm = @ptrCast(p);
    fresh.*.s = if (c.in_fct_def != null) c.in_fct_def.*.s else @ptrCast(@constCast("global"));
    fresh.*.cdepth = c.Cdepth[0];
    fresh.*.nxt = c.lab_lst;
    c.lab_lst = fresh;
}

/// C `find_label`: look up a label in the current scope.
pub export fn find_label(s: [*c]u8) Lexptr {
    const scp: [*c]u8 = if (c.in_fct_def != null)
        c.in_fct_def.*.s
    else
        @ptrCast(@constCast("global"));
    var lab: [*c]c.Var_nm = c.lab_lst;
    while (lab != null) : (lab = lab.*.nxt) {
        if (strcmp(lab.*.nm, s) == 0) {
            assert(lab.*.s != null);
            if (strcmp(lab.*.s, scp) == 0) return @ptrCast(@alignCast(lab.*.pm));
        }
    }
    _ = fprintf(c_stdio.stderr(), "error: label '%s' undefined in current scope (%s)\n", s, scp);
    return null;
}

/// C `add_fct`: register a defined function.
pub fn add_fct(t: Lexptr) void {
    assert(t.*.lft != null and t.*.rgt != null);
    const raw = emalloc(@sizeOf(c.Function), 80) orelse @panic("parse: out of memory");
    const f: [*c]c.Function = @ptrCast(@alignCast(raw));
    f.* = std.mem.zeroes(c.Function);
    f.*.nm = t.*.lft.*.lft;
    f.*.formal = t.*.lft.*.rgt;
    f.*.body = t.*.rgt;
    f.*.nxt = c.functions;
    c.functions = f;
}

/// C `yyerror`: the grammar's error hook. It writes to stdout, exactly as the
/// C does, and bumps the stop counter in the current separator.
pub fn yyerror(msg: [*c]const u8) void {
    assert(msg != null);
    _ = printf("line %d: %s ", c.p_lnr, msg);
    if (c.tok_lval != null) {
        if (c.tok == -1) {
            _ = printf("near EOF\n");
        } else {
            tok2txt(c.tok_lval, c_stdio.stdout());
        }
    } else {
        _ = printf("near '%s'\n", yytext);
    }
    if (c.sep != null) c.sep[0].T_stop += 1;
}

/// C `tok2txt`: render a token for diagnostics.
pub fn tok2txt(t: Lexptr, x: ?*anyopaque) void {
    assert(t == null or @intFromPtr(t) != 0);
    assert(x == null or @intFromPtr(x) != 0);
    if (t == null or x == null) return;
    if (x != c_stdio.stdout() and x != c_stdio.stderr()) {
        _ = fprintf(x, "N%d:%d: ", t.*.tag, t.*.lnr);
    }
    var i: usize = 0;
    var key_hit = false;
    while (i < lexer.keywords.len) : (i += 1) {
        if (t.*.typ == lexer.keywords[i].t) {
            _ = fprintf(x, "%s", lexer.keywords[i].s);
            key_hit = true;
            break;
        }
    }
    if (t.*.s == null) t.*.s = @ptrCast(@constCast("?"));
    if (t.*.typ == c.NAME or t.*.typ == c.STRING) {
        var buf: [1024]u8 = undefined;
        _ = strncpy(&buf, t.*.s, buf.len - 1);
        buf[buf.len - 1] = 0;
        var q: usize = 0;
        while (buf[q] != 0) : (q += 1) {
            if (buf[q] == '\n') buf[q] = ' ';
        }
        _ = fprintf(x, " %s", &buf);
    } else if (t.*.typ == c.NR) {
        _ = fprintf(x, " %d", t.*.val);
    } else if (t.*.typ == c.CALL) {
        _ = fprintf(x, "  %s()", t.*.lft.*.s);
    } else if (!key_hit) {
        var op: usize = 0;
        var op_hit = false;
        while (op < lexer.operators.len) : (op += 1) {
            if (t.*.typ == lexer.operators[op].t) {
                _ = fprintf(x, "%s", lexer.operators[op].s);
                op_hit = true;
                break;
            }
        }
        if (!op_hit) {
            if (is_ascii_printable(t.*.typ)) {
                if ((t.*.typ == '#' or t.*.typ == '@') and
                    t.*.rgt != null and t.*.rgt.*.s != null)
                {
                    _ = fprintf(x, "%s", t.*.rgt.*.s);
                } else {
                    _ = fprintf(x, "'%c'", t.*.typ);
                }
            } else {
                _ = fprintf(x, "%d", t.*.typ);
            }
        }
    }
    if (x == c_stdio.stdout() or x == c_stdio.stderr()) _ = fprintf(x, "\n");
}
