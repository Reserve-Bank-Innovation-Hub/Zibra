// SPDX-License-Identifier: Apache-2.0

//! The pattern and expression matchers of the command layer.
//!
//! `apply` decides whether one token matches one pattern word: a plain word
//! compares token text, `@name` compares the token type, `$$` compares the
//! token `ref` is bound to, and `\/` escapes the first character. `regmark`
//! runs a compiled POSIX regular expression instead. `r_apply` chooses between
//! them and, for an `(expr)` operand, calls the evaluator. `same_level` and
//! `one_up` check whether a candidate sits at, or one level above, the nesting
//! level of the reference token. `reproduce` prints the source around the
//! current token with the mark tags the engine uses.
//!
//! The compiled expressions (`rex`, `re_set`) live in `state.zig` because
//! `set_regex` shares them. `regstart` trims trailing spaces by writing into
//! the caller's buffer, exactly as the C does; an empty pattern keeps the C's
//! `strlen(s) - 1` wrap, which the loop guard makes a no-op. `reproduce` keeps
//! the C's static line buffers in module scope and is split into helpers so no
//! function approaches the line limit.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");

/// The C's `ebuf[64]` for `regerror` text.
var error_text: [64]u8 = std.mem.zeroes([64]u8);

/// `reproduce`'s line and tag buffers, `1024` bytes each in the C.
var source_line: [1024]u8 = std.mem.zeroes([1024]u8);
var tag_line: [1024]u8 = std.mem.zeroes([1024]u8);

/// `reproduce`'s tag for tokens inside (`-`) or at (`^`) the match.
var span_tag: [2]u8 = std.mem.zeroes([2]u8);

/// `regcomp` flags of the C: `REG_NOSUB | REG_EXTENDED` (1 | 8).
const reg_flags: c_int = 8 | 1;

/// The output-format globals `reproduce` reads, owned by other units.
extern var track_fd: [*c]abi.FILE;
extern var scrub: c_int;
extern var unnumbered: c_int;
extern var tgrep: c_int;
extern var cobra_texpr: [*c]u8;

/// `regstart`: compiles `is` into slot `p`, freeing the previous expression.
pub fn regstart(p: c_int, is: [*c]u8) c_int {
    assert(p >= 0 and p < abi.max_re);
    assert(is != null);
    const slot: usize = @intCast(p);
    if (state.re_set[slot] != 0) {
        abi.regfree(&state.rex[slot]);
        state.re_set[slot] = 0;
    }
    var s = is;
    while (s[0] == ' ') s += 1;
    var n: c_int = @intCast(abi.strlen(s) -% 1);
    while (n > 0 and s[@intCast(n)] == ' ') {
        s[@intCast(n)] = 0;
        n -= 1;
    }
    const status = abi.regcomp(&state.rex[slot], s, reg_flags);
    if (status != 0) {
        _ = abi.regerror(status, &state.rex[slot], @ptrCast(&error_text), error_text.len);
        _ = abi.printf("%s\n", @as([*c]const u8, @ptrCast(&error_text)));
        return 0;
    }
    state.re_set[slot] = 1;
    assert(state.re_set[slot] == 1);
    return 1;
}

/// `regmark`: true when slot `p`'s expression matches the token (or the token
/// `ref` is bound to, for `$$`).
pub fn regmark(
    ref: [*c]const prim.Prim,
    q: [*c]const prim.Prim,
    s: [*c]const u8,
    p: c_int,
) c_int {
    assert(p >= 0 and p < abi.max_re);
    assert(ref != null and q != null and s != null);
    const slot: usize = @intCast(p);
    if (s[0] == '$' and (s + 1)[0] == '$') {
        if (ref.*.bound != null and ref.*.bound.?.seq < ref.*.seq) {
            const text = ref.*.bound.?.txt;
            return @intFromBool(abi.regexec(&state.rex[slot], text, 0, null, 0) == 0);
        }
        return @intFromBool(abi.regexec(&state.rex[slot], ref.*.txt, 0, null, 0) == 0);
    }
    return @intFromBool(abi.regexec(&state.rex[slot], q.*.txt, 0, null, 0) == 0);
}

/// `regstop`: frees every compiled expression. Called at the end of a search.
pub export fn regstop() callconv(.c) void {
    var p: usize = 0;
    while (p < abi.max_re) : (p += 1) {
        if (state.re_set[p] != 0) {
            abi.regfree(&state.rex[p]);
            state.re_set[p] = 0;
        }
    }
    assert(abi.max_re == 16);
}

/// `apply`: matches one pattern word against one token.
pub fn apply(
    ref: [*c]const prim.Prim,
    q: [*c]const prim.Prim,
    s: [*c]const u8,
    unused: c_int,
) c_int {
    assert(ref != null and q != null and s != null);
    assert(unused >= 0 or unused < 0);
    var word = s;
    switch (word[0]) {
        '\\' => {
            // Only the first character is escaped, e.g. `\/` or `\\@`.
            word += 1;
        },
        '@' => {
            if (abi.strcmp(word + 1, "const") == 0) {
                return @intFromBool(abi.strncmp(q.*.typ, "const", 5) == 0);
            }
            word += 1;
            return @intFromBool(abi.strcmp(q.*.typ, word) == 0);
        },
        '$' => {
            if ((word + 1)[0] == '$') {
                if (ref.*.bound != null and ref.*.bound.?.seq < ref.*.seq) {
                    return @intFromBool(q != ref and
                        abi.strcmp(ref.*.bound.?.txt, q.*.txt) == 0);
                }
                return @intFromBool(q != ref and abi.strcmp(q.*.txt, ref.*.txt) == 0);
            }
        },
        else => {},
    }
    return @intFromBool(abi.strcmp(q.*.txt, word) == 0);
}

/// `r_apply`: the C's choice between the evaluator, `apply` and `regmark`.
/// Slot `w` compiles its expression lazily on first use, as the C does.
pub fn r_apply(
    ref: [*c]const prim.Prim,
    p: [*c]const prim.Prim,
    s: [*c]u8,
    w: c_int,
) c_int {
    assert(s != null);
    assert(w >= 0 and w < abi.max_re);
    if (p == null) return 0;
    if (s[0] == '(' and state.did_prep == 1) {
        return prim.do_eval(p, 0);
    }
    const slot: usize = @intCast(w);
    if (w > 1 and s[0] == '/' and state.re_set[slot] == 0) {
        _ = regstart(w, s + 1);
    }
    if (s[0] != '/' and apply(ref, p, s, w) != 0) return 1;
    if (s[0] == '/' and state.re_set[slot] != 0) return regmark(ref, p, s, w);
    return 0;
}

/// `same_level`: is `a` at the same nesting level as `b`, treating an opener
/// as one level outside its own group.
pub fn same_level(a: [*c]const prim.Prim, b: [*c]const prim.Prim) c_int {
    assert(a != null and b != null);
    assert(@offsetOf(prim.Prim, "curly") == 36);
    if (abi.strcmp(a.*.txt, "{") == 0) {
        if (abi.strcmp(b.*.txt, "}") != 0) return @intFromBool(a.*.curly == b.*.curly - 1);
        return @intFromBool(a.*.curly == b.*.curly);
    }
    if (abi.strcmp(a.*.txt, "(") == 0) {
        if (abi.strcmp(b.*.txt, ")") != 0) return @intFromBool(a.*.round == b.*.round - 1);
        return @intFromBool(a.*.round == b.*.round);
    }
    if (abi.strcmp(a.*.txt, "[") == 0) {
        if (abi.strcmp(b.*.txt, "]") != 0) return @intFromBool(a.*.bracket == b.*.bracket - 1);
        return @intFromBool(a.*.bracket == b.*.bracket);
    }
    return @intFromBool(a.*.curly == b.*.curly);
}

/// `one_up`: is `a` one nesting level above `b`?
pub fn one_up(a: [*c]const prim.Prim, b: [*c]const prim.Prim) c_int {
    assert(a != null and b != null);
    assert(@offsetOf(prim.Prim, "bracket") == 40);
    assert(@offsetOf(prim.Prim, "round") == 38);
    if (abi.strcmp(a.*.txt, "{") == 0) return @intFromBool(a.*.curly == b.*.curly + 1);
    if (abi.strcmp(a.*.txt, "(") == 0) return @intFromBool(a.*.round == b.*.round + 1);
    if (abi.strcmp(a.*.txt, "[") == 0) return @intFromBool(a.*.bracket == b.*.bracket + 1);
    return @intFromBool(a.*.curly == b.*.curly + 1);
}

/// `set_regex`: arms slot 0 for an expression evaluated in `eval`.
pub export fn set_regex(s: [*c]u8) callconv(.c) void {
    assert(s != null);
    assert(abi.max_re > 0);
    if (state.re_set[0] != 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: too many regular expressions in eval (%s)\n",
            s,
        );
        return;
    }
    _ = regstart(0, s);
}

/// `regex_match`: `regexec` against slot `n`, or 0 when it is not armed.
pub export fn regex_match(n: c_int, s: [*c]const u8) callconv(.c) c_int {
    assert(n >= 0 and n < abi.max_re);
    assert(s != null);
    const slot: usize = @intCast(n);
    if (state.re_set[slot] == 0) return 0;
    return abi.regexec(&state.rex[slot], s, 0, null, 0);
}

/// `reproduce`: prints the source lines around the current token, with an
/// underline of the marked tokens and their bound span.
pub export fn reproduce(seq: c_int, s: [*c]const u8) callconv(.c) void {
    assert(s != null);
    const q = prim.cur;
    assert(q != null);
    const stop = if (q.*.bound != null and q.*.bound.?.seq > q.*.seq) q.*.bound else q.*.jmp;
    const span: c_int = abi.atoi(s) + 1;
    const fd: [*c]abi.FILE = if (track_fd != null) track_fd else abi.stdout();
    if (stop == q.*.bound) {
        _ = abi.strcpy(@ptrCast(&span_tag), "-");
    } else {
        _ = abi.strcpy(@ptrCast(&span_tag), "^");
    }
    rewind_to_start(q, span);
    var last: [*c]prim.Prim = null;
    if (prim.cur != q) prim.cur = prim.cur.*.nxt;
    while (prim.cur != null and prim.cur.*.lnr < q.*.lnr + span and
        state.p_stop == 0 and abi.strcmp(prim.cur.*.fnm, q.*.fnm) == 0)
    {
        if (last == null or last.*.lnr != prim.cur.*.lnr) {
            if (last != null) flush_line(fd);
            start_line(fd, seq, q, span);
            last = prim.cur;
        }
        append_token(q, stop);
        prim.cur = prim.cur.*.nxt;
    }
    _ = abi.fprintf(fd, "%s\n", @as([*c]const u8, @ptrCast(&source_line)));
    if (abi.strchr(@ptrCast(&tag_line), span_tag[0]) != null or
        abi.strchr(@ptrCast(&tag_line), '.') != null)
    {
        _ = abi.fprintf(fd, "%s\n", @as([*c]const u8, @ptrCast(&tag_line)));
    }
    prim.cur = q;
    assert(prim.cur == q);
}

/// Walks `cur` back to the first token of the first line `span` lines above
/// `q`, stopping at the file start or at `q` itself.
fn rewind_to_start(q: [*c]prim.Prim, span: c_int) void {
    assert(q != null);
    assert(span >= 1);
    const start = prim.cur;
    while (true) {
        prim.cur = if (prim.cur != null) prim.cur.*.prv else null;
        if (prim.cur == null or prim.cur == start) break;
        if (!(prim.cur.*.lnr > q.*.lnr - span)) break;
        if (abi.strcmp(prim.cur.*.fnm, q.*.fnm) != 0) break;
    }
    if (prim.cur == null) prim.cur = prim.prim;
}

/// Prints the completed line and, when it carries the span tag, its marks.
fn flush_line(fd: [*c]abi.FILE) void {
    assert(fd != null);
    assert(source_line.len == 1024);
    _ = abi.fprintf(fd, "%s\n", @as([*c]const u8, @ptrCast(&source_line)));
    if (abi.strchr(@ptrCast(&tag_line), span_tag[0]) != null) {
        _ = abi.fprintf(fd, "%s\n", @as([*c]const u8, @ptrCast(&tag_line)));
    }
}

/// Starts a new line buffer in the selected format: expression output, scrub
/// prefix, unnumbered text, or the numbered form with its tag line.
fn start_line(fd: [*c]abi.FILE, seq: c_int, q: [*c]prim.Prim, span: c_int) void {
    assert(fd != null);
    assert(q != null);
    if (cobra_texpr != null) {
        _ = abi.snprintf(@ptrCast(&source_line), source_line.len, "  %3d  ", prim.cobra_lnr());
        _ = abi.snprintf(@ptrCast(&tag_line), tag_line.len, " ");
        return;
    }
    if (scrub != 0) {
        _ = abi.snprintf(
            @ptrCast(&source_line),
            source_line.len,
            "%s:%d: %.2s  ",
            prim.cobra_fnm(),
            prim.cobra_lnr(),
            marker(q, span),
        );
        const width = abi.strlen(@ptrCast(&source_line));
        _ = abi.memset(@ptrCast(&tag_line), ' ', width);
        tag_line[width] = 0;
        return;
    }
    if (unnumbered != 0) {
        _ = abi.strcpy(@ptrCast(&source_line), "");
        _ = abi.strcpy(@ptrCast(&tag_line), "");
        return;
    }
    _ = abi.snprintf(
        @ptrCast(&source_line),
        source_line.len,
        "%3d: %.2s%3d  ",
        seq,
        marker(q, span),
        prim.cobra_lnr(),
    );
    _ = abi.snprintf(@ptrCast(&tag_line), tag_line.len, "%3d: ", seq);
    if (tgrep == 0) _ = abi.fprintf(fd, "\n");
    var i: usize = 5;
    while (i < abi.strlen(@ptrCast(&source_line))) : (i += 1) tag_line[i] = ' ';
    tag_line[i] = 0;
}

/// The two-byte "> " pointer printed next to the matched line.
fn marker(q: [*c]prim.Prim, span: c_int) [*c]const u8 {
    assert(q != null);
    assert(span >= 1);
    if (q.*.lnr == prim.cur.*.lnr and span > 1) {
        return @as([*c]const u8, "> ");
    }
    return @as([*c]const u8, "  ");
}

/// Appends one token and its tag to the line buffers, truncating silently when
/// the next token would not fit, as the C does.
fn append_token(q: [*c]prim.Prim, stop: [*c]prim.Prim) void {
    assert(q != null);
    assert(source_line.len == tag_line.len);
    const text = prim.cobra_txt();
    const width = abi.strlen(text);
    if (abi.strlen(@ptrCast(&source_line)) + width + 1 >= source_line.len) return;
    _ = abi.strcat(@ptrCast(&source_line), text);
    _ = abi.strcat(@ptrCast(&source_line), " ");
    var i: usize = 0;
    while (i < width) : (i += 1) {
        if (prim.cur.*.mark != 0) {
            _ = abi.strcat(@ptrCast(&tag_line), ".");
        } else if (@intFromPtr(prim.cur) > @intFromPtr(q) and
            @intFromPtr(prim.cur) <= @intFromPtr(stop))
        {
            _ = abi.strcat(@ptrCast(&tag_line), @as([*c]const u8, @ptrCast(&span_tag)));
        } else {
            _ = abi.strcat(@ptrCast(&tag_line), " ");
        }
    }
    _ = abi.strcat(@ptrCast(&tag_line), " ");
}
