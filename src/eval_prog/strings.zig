// SPDX-License-Identifier: Apache-2.0

//! String operators and pattern matching: `split`, `gsub`, `substr`,
//! `strstr`/`strrstr`/`strcmp`, `disambiguate`, `~`/`^` matching against the
//! current token, the `@`/`/` reference prefixes used by `with`, and the
//! compiled-regex cache behind them.
//!
//! Every operator evaluates its arguments in the C's order and stops with
//! `STP` on a type error after printing the same line, because a program can
//! survive the error (`if` on the result) and the diagnostics are compared
//! byte for byte. The array and pattern units own the actual work: `do_split`
//! writes the fields into an array, `cp_pset` produces match lists, and
//! `prog_regmatch` consults POSIX `regcomp`/`regexec`.
//!
//! `gsub` reproduces a C quirk: it sizes the result as
//! `strlen(c) + count * (strlen(b) - strlen(a)) + 1` in `size_t`, so a shorter
//! replacement underflows to a huge size. The pinned C then corrupts the heap;
//! here the size is still what the C computes, and the heap's own abort is the
//! failure mode.
//!
//! The regex cache is a process-wide free list (`re_lst`/`re_free`) with no
//! lock, exactly as the C had it. Compiled expressions are only ever appended
//! from `prep_prog`'s single thread before evaluation starts.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const state = @import("state.zig");
const guard = @import("guard.zig");
const program = @import("program.zig");
const debug = @import("debug.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// C `split`: split `q->lft` on the one-character string `q->s` into the array
/// named by `q->rgt`, and return the number of fields.
pub export fn split(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var a: Rtype = std.mem.zeroes(Rtype);
    var b: Rtype = std.mem.zeroes(Rtype);
    var c: Rtype = std.mem.zeroes(Rtype);
    if (externs.strlen(q.*.s) != 1) {
        guard.warn("error: split argument '%s' is not a single character\n", .{q.*.s});
        rv.*.rtyp = context.STP;
        return;
    }
    guard.c_assert(q.*.lft != null and q.*.rgt != null, "q->lft && q->rgt", 2124, "split");
    program.eval_prog(ref_p, q.*.lft, &a, ix);
    program.eval_prog(ref_p, q.*.rgt, &b, ix);
    if (a.rtyp != context.STR) {
        _ = externs.fprintf(externs.stderr(), "error: 1st arg of split is not a string\n");
        rv.*.rtyp = context.STP;
        return;
    }
    if (q.*.rgt.*.typ != context.NAME) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: 2nd arg of split is not a name %d, but %d\n",
            context.NAME,
            q.*.rgt.*.typ,
        );
        rv.*.rtyp = context.STP;
        return;
    }
    rv.*.val = @floatFromInt(externs.do_split(a.s, q.*.rgt.*.s, q.*.s, &c, ix));
    rv.*.rtyp = context.VAL;
}

/// C `gsub`: replace every occurrence of `q->lft->lft` in `q->rgt` by
/// `q->lft->rgt`.
pub export fn gsub(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var a: Rtype = std.mem.zeroes(Rtype);
    var b: Rtype = std.mem.zeroes(Rtype);
    var c: Rtype = std.mem.zeroes(Rtype);
    guard.c_assert(
        q.*.lft != null and q.*.lft.*.lft != null and q.*.lft.*.rgt != null and q.*.rgt != null,
        "q->lft && q->lft->lft && q->lft->rgt && q->rgt",
        2152,
        "gsub",
    );
    program.eval_prog(ref_p, q.*.lft.*.lft, &a, ix);
    if (a.rtyp != context.STR or externs.strlen(a.s) == 0) {
        _ = externs.fprintf(externs.stderr(), "error: 1st arg of gsub is not a string, or empty\n");
        rv.*.rtyp = context.STP;
        return;
    }
    program.eval_prog(ref_p, q.*.lft.*.rgt, &b, ix);
    if (b.rtyp != context.STR) {
        _ = externs.fprintf(externs.stderr(), "error: 2nd arg of gsub is not a string\n");
        rv.*.rtyp = context.STP;
        return;
    }
    program.eval_prog(ref_p, q.*.rgt, &c, ix);
    if (b.rtyp != context.STR or externs.strlen(c.s) == 0) {
        _ = externs.fprintf(externs.stderr(), "error: 3rd arg of gsub is not a string\n");
        rv.*.rtyp = context.STP;
        return;
    }
    rv.*.rtyp = context.STR;
    var cnt: usize = 0;
    var p = c.s;
    while (externs.strstr(p, a.s)) |hit| {
        cnt += 1;
        p = hit + externs.strlen(a.s);
    }
    if (cnt == 0) {
        rv.*.s = c.s;
        return;
    }
    // The C computes this size in `size_t`, so a shorter replacement wraps
    // and the sum wraps back: `gsub("aa", "", "aaaaab")` asks for 3 bytes.
    const shrink = externs.strlen(b.s) -% externs.strlen(a.s);
    rv.*.s = state.bytes(externs.strlen(c.s) +% (cnt *% shrink) +% 1, ix, 140);
    p = c.s;
    while (externs.strlen(p) > 0) {
        const hit = externs.strstr(p, a.s) orelse break;
        const saved = hit[0];
        hit[0] = 0;
        _ = externs.strcat(rv.*.s, p);
        _ = externs.strcat(rv.*.s, b.s);
        hit[0] = saved;
        p = hit + externs.strlen(a.s);
    }
    if (externs.strlen(p) > 0) _ = externs.strcat(rv.*.s, p);
    assert(rv.*.rtyp == context.STR);
}

/// C `strrstr`: the last occurrence of `needle` in `haystack`.
pub export fn strrstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8 {
    assert(haystack != null);
    assert(needle != null);
    var last: [*c]u8 = null;
    var p: [*c]u8 = externs.strstr(haystack, needle);
    while (p != null) : (p = externs.strstr(p, needle)) {
        last = p;
        p += 1;
    }
    return last;
}

/// C `do_common`: the shared body of `strstr` and `strrstr`; `which` selects
/// the direction and is one of the two token numbers.
pub export fn do_common(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    which: c_int,
    ix: c_int,
) void {
    assert(q != null);
    assert(which == context.STRSTR or which == context.STRRSTR);
    var a: Rtype = std.mem.zeroes(Rtype);
    if (q.*.s == null or externs.strlen(q.*.s) == 0) {
        const name: [*c]const u8 = if (which == context.STRSTR) "strstr" else "strrstr";
        _ = externs.fprintf(externs.stderr(), "error: %s bad argument '%s'\n", name, q.*.s);
        rv.*.rtyp = context.STP;
        return;
    }
    guard.c_assert(q.*.lft != null and q.*.rgt == null, "q->lft && !q->rgt", 2222, "do_common");
    program.eval_prog(ref_p, q.*.lft, &a, ix);
    if (a.rtyp != context.STR) {
        _ = externs.fprintf(externs.stderr(), "error: 1st arg of str[r]chr is not a string\n");
        rv.*.rtyp = context.STP;
        return;
    }
    const found = if (which == context.STRSTR)
        externs.strstr(a.s, q.*.s)
    else
        strrstr(a.s, q.*.s);
    if (found == null) {
        rv.*.val = 0;
    } else {
        rv.*.val = @floatFromInt(1 + @as(c_int, @intCast(@intFromPtr(found) - @intFromPtr(a.s))));
    }
    rv.*.rtyp = context.VAL;
}

/// C `do_strstr`: the one-based index of `q->s` in `q->lft`.
pub export fn do_strstr(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    do_common(ref_p, q, rv, context.STRSTR, ix);
}

/// C `do_strrstr`: the one-based index of the last occurrence.
pub export fn do_strrstr(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    do_common(ref_p, q, rv, context.STRRSTR, ix);
}

/// C `do_strcmp`: `strcmp` of the two string arguments as a value.
pub export fn do_strcmp(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var a: Rtype = std.mem.zeroes(Rtype);
    var b: Rtype = std.mem.zeroes(Rtype);
    guard.c_assert(q.*.lft != null and q.*.rgt != null, "q->lft && q->rgt", 2260, "do_strcmp");
    program.eval_prog(ref_p, q.*.lft, &a, ix);
    if (a.rtyp != context.STR) {
        _ = externs.fprintf(externs.stderr(), "error: 1st arg of strcmp is not a string\n");
        externs.show_error(externs.stderr(), q.*.lnr);
        guard.stop(ix);
        rv.*.rtyp = context.STP;
        return;
    }
    program.eval_prog(ref_p, q.*.rgt, &b, ix);
    if (b.rtyp != context.STR) {
        _ = externs.fprintf(externs.stderr(), "error: 2nd arg of strcmp is not a string\n");
        externs.show_error(externs.stderr(), q.*.lnr);
        guard.stop(ix);
        rv.*.rtyp = context.STP;
        return;
    }
    rv.*.rtyp = context.VAL;
    rv.*.val = @floatFromInt(externs.strcmp(a.s, b.s));
}

/// C `substr`: `q->lft[start .. start+len]` as a new string.
pub export fn substr(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    var a: Rtype = std.mem.zeroes(Rtype);
    var b: Rtype = std.mem.zeroes(Rtype);
    var c: Rtype = std.mem.zeroes(Rtype);
    guard.c_assert(q.*.lft != null and q.*.rgt != null, "q->lft && q->rgt", 2288, "substr");
    guard.c_assert(
        q.*.rgt.*.lft != null and q.*.rgt.*.rgt != null,
        "q->rgt->lft && q->rgt->rgt",
        2289,
        "substr",
    );
    program.eval_prog(ref_p, q.*.lft, &a, ix);
    program.eval_prog(ref_p, q.*.rgt.*.lft, &b, ix);
    program.eval_prog(ref_p, q.*.rgt.*.rgt, &c, ix);
    rv.*.rtyp = context.STR;
    rv.*.s = @constCast("?");
    if (a.rtyp != context.STR) {
        _ = externs.fprintf(externs.stderr(), "error: 1st arg of substr is not a string\n");
        rv.*.rtyp = context.STP;
        return;
    }
    if (b.rtyp != context.VAL or c.rtyp != context.VAL) {
        _ = externs.fprintf(externs.stderr(), "error: 2nd or 3rd arg of substr is not a value\n");
        rv.*.rtyp = context.STP;
        return;
    }
    if (@as(f32, @floatFromInt(@as(c_int, @intCast(externs.strlen(a.s))))) <= b.val) {
        rv.*.s = @constCast("");
        return;
    }
    const want: c_int = guard.to_int(c.val);
    assert(want >= 0);
    rv.*.s = state.bytes(@intCast(want + 1), ix, 132); // substr
    _ = externs.strncpy(rv.*.s, &a.s[@intCast(guard.to_int(b.val))], @intCast(want));
}

/// C `disambiguate`: fold a name the way rule M2-10-1 compares it.
pub export fn disambiguate(s: [*c]const u8, ix: c_int) [*c]u8 {
    assert(ix >= 0);
    assert(s != null or s == null);
    if (s == null or s[0] == 0) return @constCast("");
    const origin = s;
    const out = state.bytes(externs.strlen(s) + 1, ix, 69);
    var m: usize = 0;
    var index: usize = 0;
    while (s[index] != 0) : (index += 1) {
        out[m] = @truncate(@as(c_uint, @bitCast(externs.tolower(s[index]))));
        switch (s[index]) {
            '_' => m -%= 1,
            'O', 'o' => out[m] = '0',
            'I', 'l' => out[m] = '1',
            'S' => out[m] = '5',
            'Z' => out[m] = '2',
            'B' => out[m] = '8',
            'r' => if (s[index + 1] == 'n') {
                out[m] = 'm';
                index += 1;
            },
            else => {},
        }
        m += 1;
    }
    out[m] = 0;
    if (externs.verbose != 0) {
        _ = externs.printf("disambiguate: '%s' -> '%s'\n", origin, out);
    }
    return out;
}

/// C `match_anywhere`: `~expr` counts occurrences of a string in the token.
pub export fn match_anywhere(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q != null);
    assert(rv != null);
    if (q.*.rgt.*.typ == context.NAME) {
        rv.*.val = 0;
        var y: [*c]const u8 = if (p != null) p.*.txt else "";
        while (externs.strstr(y, q.*.rgt.*.s)) |hit| {
            rv.*.val += 1;
            y = hit + 1;
        }
        return;
    }
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    switch (rv.*.rtyp) {
        context.STR => {
            rv.*.rtyp = context.VAL;
            rv.*.val = 0;
            var y: [*c]const u8 = if (p != null) p.*.txt else "";
            while (externs.strstr(y, rv.*.s)) |hit| {
                rv.*.val += 1;
                y = hit + 1;
            }
        },
        context.VAL => rv.*.val = @floatFromInt(~guard.to_int(rv.*.val)),
        else => {
            assert(ix >= 0 and ix < externs.Ncore);
            _ = externs.printf("bad arg to ~, saw: ");
            debug.tok2txt(q.*.rgt, externs.stdout());
            _ = externs.printf("\n");
            guard.stop(ix);
            rv.*.rtyp = context.STP;
        },
    }
}

/// C `match_at_start`: `^expr` tests whether the token starts with a string.
pub export fn match_at_start(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q != null);
    assert(rv != null);
    if (q.*.rgt.*.typ == context.NAME) {
        rv.*.val = 0;
        const text: [*c]const u8 = if (p != null) p.*.txt else "";
        if (externs.strncmp(text, q.*.rgt.*.s, externs.strlen(q.*.rgt.*.s)) == 0) rv.*.val = 1;
        return;
    }
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == context.STR) {
        rv.*.rtyp = context.VAL;
        rv.*.val = 0;
        const text: [*c]const u8 = if (p != null) p.*.txt else "";
        if (externs.strncmp(text, rv.*.s, externs.strlen(rv.*.s)) == 0) rv.*.val = 1;
    } else {
        rv.*.rtyp = context.STP;
        _ = externs.printf("bad arg to ^, saw: ");
        debug.tok2txt(q.*.rgt, externs.stdout());
        _ = externs.printf("\n");
        assert(ix >= 0 and ix < externs.Ncore);
        guard.stop(ix);
    }
}

/// C `set_pre`: the prefix a `with` clause matches against — the token's text
/// (or type) when there is no expression, otherwise the expression's string.
pub fn set_pre(ref_p: [*c][*c]Prim, t: Lextok, ix: c_int, txt: c_int) [*c]u8 {
    assert(t != null);
    guard.c_assert(
        t.*.rgt != null and t.*.rgt.*.typ == context.STRING,
        "t->rgt && t->rgt->typ == STRING",
        4083,
        "set_pre",
    );
    const w: [*c]Prim = ref_p.*;
    var tmp: Rtype = std.mem.zeroes(Rtype);
    if (t.*.lft == null) {
        if (w == null) return @constCast("");
        return if (txt != 0) w.*.txt else w.*.typ;
    }
    program.eval_prog(ref_p, t.*.lft, &tmp, ix);
    guard.c_assert(tmp.rtyp == context.STR, "tmp.rtyp == STR", 4091, "set_pre");
    const copy = state.bytes(externs.strlen(tmp.s) + 1, ix, 140); // set_pre
    _ = externs.strcpy(copy, tmp.s);
    return copy;
}

/// C `re_matches`: the `with` test. A `@` prefix compares token types, a `/`
/// prefix is a POSIX regular expression, and a plain prefix (or a leading
/// backslash) compares strings.
pub export fn re_matches(ref_p: [*c][*c]Prim, t: Lextok, cid: c_int) c_int {
    assert(t != null);
    assert(t.*.rgt != null);
    var rr: Rtype = std.mem.zeroes(Rtype);
    var isre: c_int = 0;
    var istxt: c_int = 1;
    var node = t;
    // The C builds a two-node stand-in when the right side is an expression:
    // `tt.lft = t->lft; tt.rgt = &nt; nt = STRING rr.s`.
    var nt: context.Lextok = std.mem.zeroes(context.Lextok);
    var tt: context.Lextok = std.mem.zeroes(context.Lextok);
    if (t.*.rgt.*.typ != context.STRING) {
        program.eval_prog(ref_p, t.*.rgt, &rr, cid);
        if (rr.rtyp != context.STR) {
            _ = externs.fprintf(externs.stderr(), "match: 2nd arg must be a string\n");
            return 0;
        }
        tt.lft = t.*.lft;
        tt.rgt = &nt;
        nt.typ = context.STRING;
        nt.s = rr.s;
        node = &tt;
    }
    var s = node.*.rgt.*.s;
    if (s[0] == '\\') {
        s += 1;
    } else if (s[0] == '/') {
        s += 1;
        isre += 1;
    } else if (s[0] == '@') {
        s += 1;
        istxt = 0;
    }
    externs.do_lock(cid, 7); // re_matches (cobra_prog.y)
    const v = set_pre(ref_p, node, cid, istxt);
    const rv: c_int = if (isre != 0)
        prog_regmatch(v, s)
    else if (istxt == 0 and externs.strcmp(v, "const") == 0)
        @intFromBool(externs.strncmp(v, "const", 5) == 0)
    else
        @intFromBool(externs.strcmp(v, s) == 0);
    externs.do_unlock(cid, 7);
    return rv;
}

/// C `prog_regstart`: compile `s` into the regex cache, or report the error.
fn prog_regstart(s: [*c]const u8) c_int {
    assert(s != null);
    assert(@intFromPtr(s) != 0);
    var r: [*c]context.REX = undefined;
    if (state.re_free != null) {
        r = state.re_free;
        state.re_free = r.*.nxt;
    } else {
        r = @ptrCast(@alignCast(externs.emalloc(@sizeOf(context.REX), 82) orelse
            @panic("eval: out of memory")));
        r.*.rexpr = @ptrCast(@alignCast(externs.emalloc(@sizeOf(externs.regex_t), 82) orelse
            @panic("eval: out of memory")));
        r.*.s = null;
        r.*.nxt = null;
    }
    const regex: [*c]externs.regex_t = @ptrCast(@alignCast(r.*.rexpr));
    const n = externs.regcomp(regex, s, externs.REG_NOSUB | externs.REG_EXTENDED);
    if (n != 0) {
        var ebuf: [64]u8 = undefined;
        _ = externs.regerror(n, regex, &ebuf, ebuf.len);
        _ = externs.printf("%s\n", &ebuf);
        return 0;
    }
    r.*.s = state.bytes(externs.strlen(s) + 1, 0, 82);
    _ = externs.strcpy(r.*.s, s);
    r.*.nxt = state.re_lst;
    state.re_lst = r;
    return 1;
}

/// C `prog_regmatch`: match `q` against the cached expression for `s`.
pub export fn prog_regmatch(q: [*c]const u8, s: [*c]const u8) c_int {
    assert(q != null);
    assert(s != null);
    var t: [*c]context.REX = state.re_lst;
    while (t != null) : (t = t.*.nxt) {
        if (externs.strcmp(t.*.s, s) == 0) break;
    }
    if (t == null) {
        if (prog_regstart(s) == 0) return 0;
        t = state.re_lst;
    }
    const regex: [*c]const externs.regex_t = @ptrCast(@alignCast(t.*.rexpr));
    return @intFromBool(externs.regexec(regex, q, 0, null, 0) == 0);
}
