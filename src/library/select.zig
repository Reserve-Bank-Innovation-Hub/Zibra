// SPDX-License-Identifier: Apache-2.0

//! The selection commands: the ones that set, save, restore and move marks.
//!
//! Each command validates its arguments, prepares the pattern words through
//! `preamble` (which compiles a `/regex` and warns about `@cmnt`), and hands the
//! work to `ranges.zig` through `run_bup_threads`. The C's argument checks,
//! their exact text and the order of the writes are preserved.
//!
//! `push_stack`/`pop_stack` guard named-script recursion; they share the script
//! argument state with `script.zig` through `state.zig`. `chain` is the C's
//! `t_chain`: it applies a sequence of pattern words to successive tokens, and
//! is a loop here instead of a recursive call.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const args = @import("args.zig");
const regex = @import("regex.zig");
const ranges = @import("ranges.zig");

/// The token stream selector: `CMNT = 1`, `SRC = 2` in cobra_fe.h.
const src_stream: c_int = 2;

/// `preamble`'s one-time warning bits.
var warned: c_int = 0;

/// `preamble`: compiles `/regex` slot `n` and warns once per `@cmnt` problem.
pub fn preamble(s: [*c]u8, n: c_int) [*c]u8 {
    assert(s != null);
    assert(n >= 0 and n < abi.max_re);
    if (s[0] == '/') {
        _ = regex.regstart(n, s + 1);
    } else if (abi.strcmp(s, "@cmnt") == 0) {
        if (abi.no_cpp == 0) {
            if ((warned & 1) == 0) {
                warned |= 1;
                _ = abi.fprintf(abi.stderr(), "error: -cpp removed @cmnt tokens\n");
            }
        } else if (abi.is_comments_or_source() == src_stream) {
            if ((warned & 2) == 0) {
                warned |= 2;
                _ = abi.fprintf(
                    abi.stderr(),
                    "error: to see @cmnt tokens, use the 'comments' command first\n",
                );
            }
        }
    }
    assert(s != null);
    return s;
}

/// The end of `r`'s span: its forward bound when there is one, else its `jmp`.
pub fn span_end(r: *prim.Prim) ?*prim.Prim {
    assert(@intFromPtr(r) != 0);
    if (r.bound != null and r.bound.?.seq > r.seq) return r.bound;
    return r.jmp;
}

/// `t_chain`: applies `s`'s words to `p`, `p->nxt`, ... left to right. The C
/// recurses once per word; this walks the words in a loop.
pub fn chain(
    ref: [*c]const prim.Prim,
    p: [*c]const prim.Prim,
    s: [*c]u8,
    w: c_int,
) bool {
    assert(s != null);
    assert(w >= 0 and w < abi.max_re);
    var buffer: [1024]u8 = undefined;
    _ = abi.strcpy(@ptrCast(&buffer), s);
    var token = p;
    var slot = w;
    var rest: [*c]u8 = @ptrCast(&buffer);
    while (true) {
        const following = args.nextarg(rest);
        if (regex.r_apply(ref, token, rest, slot) == 0) return false;
        if (following[0] == 0) return true;
        token = if (token != null) token.*.nxt else null;
        rest = following;
        slot += 1;
        assert(slot < abi.max_re);
    }
}

/// `backup(n)`: copies the current marks into set `n`, serially on one core.
pub export fn backup(n: c_int) callconv(.c) void {
    assert(n >= 0 and n < 4);
    if (prim.Ncore == 1) {
        var cursor = prim.prim;
        while (cursor != null) : (cursor = cursor.*.nxt) {
            cursor.*.mset[@intCast(n)] = @intCast(cursor.*.mark);
            cursor.*.mbnd[@intCast(n)] = cursor.*.bound;
        }
        return;
    }
    prim.global_n = n;
    prim.run_threads(ranges.backup_range);
}

/// `run_bup_threads`: backup, run the worker over every core, free regexes.
pub export fn run_bup_threads(
    f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque,
) callconv(.c) void {
    assert(f != null);
    if (prim.read_stdin == 0) {
        if (abi.verbose > 1) _ = abi.printf("backup\n");
        backup(0);
        if (abi.verbose > 1) _ = abi.printf("prog\n");
    }
    prim.run_threads(f);
    regex.regstop();
    if (abi.verbose > 1) _ = abi.printf("---\n");
}

/// `save`: the `>n` command; stores the marks under the operator in `t`.
pub export fn save(s: [*c]const u8, t: [*c]const u8) callconv(.c) c_int {
    assert(s != null and t != null);
    assert(@sizeOf(c_int) == 4);
    var number = s;
    var operator = t;
    if (number[0] != 0 and (number[0] == '&' or number[0] == '|' or number[0] == '^')) {
        const swap = operator;
        operator = number;
        number = swap;
    }
    if (number[0] == 0 or abi.isdigit(number[0]) == 0) {
        _ = abi.printf("invalid command - save n or >n with n: 1..3\n");
        return 0;
    }
    const n = abi.atoi(number);
    if (n < 1 or n > 3) {
        _ = abi.printf("invalid set - save 1..3\n");
        return 0;
    }
    prim.global_t = @constCast(operator);
    prim.global_n = n;
    prim.run_threads(ranges.save_range);
    return state.cnt;
}

/// `restore`: the `<n` command; applies stored set `n` to the current marks.
pub export fn restore(s: [*c]const u8, t: [*c]const u8) callconv(.c) c_int {
    assert(s != null and t != null);
    assert(@sizeOf(c_int) == 4);
    var number = s;
    var operator = t;
    if (number[0] != 0 and (number[0] == '&' or number[0] == '|' or number[0] == '^')) {
        const swap = operator;
        operator = number;
        number = swap;
    }
    if (number[0] == 0 or abi.isdigit(number[0]) == 0) {
        _ = abi.printf("invalid command - restore n or <n with n: 1..3\n");
        return 0;
    }
    const n = abi.atoi(number);
    if (n < 1 or n > 3) {
        _ = abi.printf("invalid set - restore 1..3\n");
        return 0;
    }
    prim.global_t = @constCast(operator);
    prim.global_n = n;
    prim.run_threads(ranges.restore_range);
    return state.cnt;
}

/// `clear`: the `reset` command; clears every mark, keeping the undo record.
pub export fn clear(f: [*c]u8, unused: [*c]u8) callconv(.c) void {
    assert(f != null);
    _ = unused;
    if (abi.strcmp(f, "all") == 0) {
        state.clearbounds = 1;
        prim.clear_seen();
    }
    prim.run_threads(ranges.clear_range);
    prim.clr_matches(0);
    state.cnt = 0;
    state.clearbounds = 0;
    assert(state.cnt == 0);
}

/// `push_stack`: guards against a script calling itself; records its arguments.
pub export fn push_stack(s: [*c]const u8) callconv(.c) c_int {
    assert(s != null);
    assert(state.NrArgs >= 0 and state.NrArgs <= abi.max_script_args);
    var entry = state.stack;
    while (entry != null) : (entry = entry.*.nxt) {
        if (entry.*.nm == s) {
            _ = abi.fprintf(abi.stderr(), "error: script is recursive %s\n", s);
            return 0;
        }
    }
    if (state.free_stack != null) {
        entry = state.free_stack;
        state.free_stack = state.free_stack.*.nxt;
    } else {
        entry = @ptrCast(@alignCast(abi.emalloc(@sizeOf(abi.Stack), 47)));
    }
    assert(entry != null);
    entry.*.nm = s;
    entry.*.nxt = state.stack;
    entry.*.na = state.NrArgs;
    var i: usize = 0;
    while (i < @as(usize, @intCast(state.NrArgs))) : (i += 1) {
        entry.*.sa[i] = state.ScriptArg[i];
    }
    state.stack = entry;
    return 1;
}

/// `pop_stack`: restores the caller's arguments and frees the frame.
pub export fn pop_stack(s: [*c]const u8) callconv(.c) c_int {
    assert(s != null);
    assert(@sizeOf(abi.Stack) == 88);
    const entry = state.stack;
    if (entry == null or entry.*.nm != s) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: stack error %s - %s\n",
            s,
            if (entry != null) entry.*.nm else @as([*c]const u8, ""),
        );
        return 0;
    }
    state.stack = entry.*.nxt;
    state.NrArgs = entry.*.na;
    var i: usize = 0;
    while (i < @as(usize, @intCast(state.NrArgs))) : (i += 1) {
        state.ScriptArg[i] = entry.*.sa[i];
    }
    entry.*.nxt = state.free_stack;
    state.free_stack = entry;
    return 1;
}

/// `findtype`: the `ft` command; marks the definition of `struct s`.
pub export fn findtype(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    state.global_s = s;
    prim.global_t = t;
    run_bup_threads(ranges.findtype_range);
}

/// `undo`: swaps the current marks with the undo record.
pub export fn undo(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (s[0] != 0 or t[0] != 0) {
        _ = abi.fprintf(abi.stderr(), "warning: undo takes no arguments\n");
    }
    prim.run_threads(ranges.undo_range);
    prim.undo_matches();
}

/// `contains`: keeps the marked ranges that contain a match for `s`/`t`.
pub export fn contains(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (abi.inside_range != 0) {
        _ = abi.fprintf(abi.stderr(), "error: c[ontains]: unsupported qualifier\n");
        return;
    }
    if (abi.python != 0 and abi.top_only != 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: the qualifier 'top' is not supported in python mode\n",
        );
    }
    if (s[0] == 0) {
        _ = abi.fprintf(abi.stderr(), "error: invalid query -- missing pattern\n");
        return;
    }
    state.global_s = preamble(s, 0);
    prim.global_t = preamble(t, 1);
    run_bup_threads(ranges.contains_range);
}

/// `extend`: keeps marked tokens followed by a match for `s`/`t`.
pub export fn extend(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (abi.inverse != 0 or abi.top_only != 0 or abi.top_up != 0 or
        abi.inside_range != 0 or abi.and_mode != 0)
    {
        _ = abi.fprintf(abi.stderr(), "error: e[xtend] does not support qualifiers\n");
        return;
    }
    if (s[0] == 0) {
        _ = abi.printf("invalid query - extend\n");
        return;
    }
    state.global_s = preamble(s, 0);
    prim.global_t = preamble(t, 1);
    run_bup_threads(ranges.extend_range);
}

/// `stretch`: extends each mark to the first following match for `s`/`t`.
pub export fn stretch(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (abi.inverse != 0 or abi.and_mode != 0) {
        _ = abi.fprintf(abi.stderr(), "error: s[tretch]: unsupported qualifier\n");
        return;
    }
    if (s[0] == 0) {
        _ = abi.fprintf(abi.stderr(), "invalid query - s[tretch] (missing arg)\n");
        return;
    }
    state.global_s = preamble(s, 0);
    prim.global_t = preamble(t, 1);
    run_bup_threads(ranges.stretch_range);
}

/// `mark`: the `m` command.
pub export fn mark(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (abi.top_only != 0 or abi.top_up != 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: m[ark] does not support qualifiers top or up\n",
        );
        return;
    }
    if (abi.inverse != 0) {
        if (abi.inside_range != 0) {
            _ = abi.fprintf(abi.stderr(), "error: m[ark]: cannot combine 'not' and 'ir'\n");
            return;
        }
        if (abi.and_mode != 0) {
            _ = abi.fprintf(abi.stderr(), "error: m[ark]: cannot combine 'not' and '&'\n");
            return;
        }
    }
    if (s[0] == 0) {
        _ = abi.fprintf(abi.stderr(), "invalid query - mark '%s' - '%s'\n", s, t);
        return;
    }
    regex.regstop();
    state.global_s = preamble(s, 0);
    prim.global_t = preamble(t, 1);
    run_bup_threads(ranges.mark_range);
}

/// `inspect`: prints the tokens on `fnm:lnr`.
pub export fn inspect(fnm: [*c]u8, lnr: [*c]u8) callconv(.c) void {
    assert(fnm != null and lnr != null);
    if (abi.inverse != 0 or abi.inside_range != 0 or abi.and_mode != 0) {
        _ = abi.fprintf(abi.stderr(), "error: i[nspect] does not take qualifiers\n");
        return;
    }
    if (fnm[0] == 0 or lnr[0] == 0) {
        _ = abi.fprintf(abi.stderr(), "invalid query -- i[nspect] fnm lnr\n");
        return;
    }
    state.global_s = preamble(fnm, 0);
    prim.global_t = preamble(lnr, 1);
    run_bup_threads(ranges.inspect_range);
}

/// `jump`: moves each mark to the end of its range.
pub export fn jump(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (s[0] != 0 or t[0] != 0) {
        _ = abi.printf("invalid query - j[ump] (redundant args)\n");
        return;
    }
    run_bup_threads(ranges.jump_range);
}

/// `next`: moves each mark forward one token, or to the next match.
pub export fn next(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (abi.inverse != 0 or abi.top_only != 0 or abi.top_up != 0 or
        abi.inside_range != 0 or abi.and_mode != 0)
    {
        _ = abi.fprintf(abi.stderr(), "error: n[ext] does not support qualifiers\n");
        return;
    }
    state.global_s = preamble(s, 0);
    prim.global_t = preamble(t, 1);
    run_bup_threads(ranges.next_range);
}

/// `back`: moves each mark back one token, or to the previous match.
pub export fn back(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    if (abi.inverse != 0 or abi.top_only != 0 or abi.top_up != 0 or
        abi.inside_range != 0 or abi.and_mode != 0)
    {
        _ = abi.fprintf(abi.stderr(), "error: b[ack] does not support qualifiers\n");
        return;
    }
    state.global_s = preamble(s, 0);
    prim.global_t = preamble(t, 1);
    run_bup_threads(ranges.back_range);
}

/// `eval`: the `with`/`eval` command; marks tokens the expression accepts.
pub export fn eval(s: [*c]u8, unused: [*c]u8) callconv(.c) void {
    assert(s != null);
    _ = unused;
    const saved_command = abi.b_cmd;
    const saved_text = abi.yytext;
    if (abi.inverse != 0 or abi.top_only != 0 or abi.top_up != 0 or
        abi.inside_range != 0)
    {
        _ = abi.fprintf(abi.stderr(), "error: w[ith]/eval does not support qualifiers\n");
        return;
    }
    if (s[0] == 0) {
        _ = abi.fprintf(abi.stderr(), "error: w[ith]/eval missing argument\n");
        return;
    }
    abi.b_cmd = s;
    abi.yytext = s;
    if (abi.prep_eval() != null) {
        if (abi.strchr(s, '.') == null) {
            state.cnt = -(prim.do_eval(null, 0) + 1);
        } else if (abi.strstr(s, "size") != null) {
            _ = abi.fprintf(abi.stderr(), "error: dot equation contains size()\n");
        } else {
            run_bup_threads(ranges.eval_range);
        }
    }
    abi.b_cmd = saved_command;
    abi.yytext = saved_text;
    assert(abi.b_cmd == saved_command);
}

/// `with_eval`: the `with` command; balances a trailing `(` before `eval`.
pub export fn with_eval(s: [*c]u8) callconv(.c) void {
    assert(s != null);
    assert(abi.max_yytext > 2);
    var text = s;
    while (abi.is_space(text[0])) text += 1;
    if (abi.verbose == 1) _ = abi.printf("eval: '%s'\n", text);
    if (text[0] == '(') {
        var length = abi.strlen(text) - 1;
        assert(length < abi.max_yytext - 2);
        if (text[length] != ')') {
            _ = abi.fprintf(abi.stderr(), "error: missing ) at end of '%s'\n", text);
            return;
        }
        text[length] = ' ';
        length += 1;
        text[length] = ')';
        length += 1;
        text[length] = 0;
    }
    eval(text, null);
}

/// `nr_marks`: the `=` query; counts the marks in set `n`.
pub export fn nr_marks(n: c_int) callconv(.c) c_int {
    assert(n >= -1);
    if (n >= 0 and n <= 3) {
        prim.global_n = n;
        prim.run_threads(ranges.nr_marks_range);
        return state.cnt;
    }
    _ = abi.printf("expr: invalid query - size 1..3\n");
    return -1;
}
