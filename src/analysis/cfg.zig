// SPDX-License-Identifier: Apache-2.0
//! Control-flow graph writer, replacing `cobra_cfg.c`.
//!
//! The C builds a DOT graph from the token links that `cobra_links.c` installs
//! on `if`/`for`/`while`/`do`/`switch` statements. This module keeps the same
//! walk, the same diagnostics and the same DOT text; the only structural change
//! is that the C's `goto`/`break` inside its `Expect` macro is expressed as a
//! boolean return that the caller breaks on.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;
const fcg = @import("fcg.zig");

extern var cur: ?*abi.prim;
extern var CobraDot: [64]u8;
extern var ShowDot: [128]u8;
extern var preserve: c_int;

extern fn cobra_bfnm() [*c]u8;
extern fn cobra_lnr() c_int;
extern fn cobra_txt() [*c]u8;
extern fn cobra_rewind() c_int;
extern fn @"noreturn"() void;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn fopen(path: [*c]const u8, mode: [*c]const u8) ?*anyopaque;
extern fn fclose(stream: ?*anyopaque) c_int;
extern fn system(command: [*c]const u8) c_int;
extern fn perror(text: [*c]const u8) void;
extern fn unlink(path: [*c]const u8) c_int;
extern fn sleep(seconds: c_uint) c_uint;
extern fn strchr(text: [*c]const u8, byte: c_int) [*c]u8;
extern fn strcmp(left: [*c]const u8, right: [*c]const u8) c_int;
extern fn strlen(text: [*c]const u8) usize;
extern fn strcat(dest: [*c]u8, source: [*c]const u8) [*c]u8;
extern fn strcpy(dest: [*c]u8, source: [*c]const u8) [*c]u8;
extern fn snprintf(buffer: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;

var rval: c_int = 0;
var nr_edges: c_int = 0;
var nr_nodes: c_int = 0;
var fd_cg: ?*anyopaque = null;

fn text_is(token: ?*const abi.prim, text: []const u8) bool {
    assert(text.len > 0);
    assert(token != null);
    const value: [*c]const u8 = if (token.?.txt) |bytes| @ptrCast(bytes) else null;
    return strcmp(value, text.ptr) == 0;
}

fn match(text: []const u8) bool {
    assert(text.len > 0);
    assert(cur != null);
    return text_is(cur, text);
}

/// The C `Expect` macro: advance and report the first mismatch. A false result
/// is the macro's `break`; the caller must leave its loop.
fn expect(text: []const u8) bool {
    assert(text.len > 0);
    assert(cur != null);
    cur = cur.?.nxt;
    // The C's `Expect` dereferences `cur` without a null check. `text_is`
    // asserts instead, so a malformed token chain panics in safe mode rather
    // than reading address zero.
    if (!text_is(cur, text)) {
        _ = printf("%s:%d: expected '%s', saw '%s'\n", cobra_bfnm(), cobra_lnr() - 1,
            text.ptr, cobra_txt());
        rval = 0;
        return false;
    }
    return true;
}

fn pointer_after(left: ?*const abi.prim, right: ?*const abi.prim) bool {
    assert(left != null);
    assert(right != null);
    return @intFromPtr(left.?) > @intFromPtr(right.?);
}

fn node(token: ?*abi.prim) c_int {
    assert(true);
    if (token == null) return 0;
    if (token.?.mark == 0) {
        token.?.mark = 1;
        nr_nodes += 1;
    }
    return token.?.seq;
}

fn edge(from: c_int, to: c_int, label: []const u8) void {
    if (from == to) return;
    const shown: []const u8 = if (strchr(label.ptr, '"') != null) "--" else label;
    _ = fprintf(fd_cg, "\tN%d -> N%d [label=\"%s\"];\n", from, to, @as([*c]const u8, shown.ptr));
    nr_edges += 1;
}

fn compound_check(anchor: ?*const abi.prim) bool {
    assert(true);
    rval = 1;
    if (anchor == null or anchor.?.jmp == null) return false;
    cur = @constCast(anchor.?);
    while (rval != 0 and cur != null and cur.?.seq <= anchor.?.jmp.?.seq) :
        (cur = cur.?.nxt)
    {
        if (match("if") or match("for") or match("switch")) {
            if (!expect("(")) break;
            cur = cur.?.jmp;
            if (!expect("{")) break;
        }
        if (match("while") and cur.?.nxt != null and cur.?.nxt.?.jmp != null and
            cur.?.nxt.?.jmp.?.nxt != null and
            (text_is(cur.?.nxt.?.jmp.?.nxt, ";") or
                text_is(cur.?.nxt.?.jmp.?.nxt, "}")))
        {
            cur = cur.?.prv.?.prv;
            if (!expect("}")) break;
            cur = cur.?.nxt;
            if (!expect("(")) break;
            cur = cur.?.jmp;
        }
        if (match("while") and pointer_after(cur, anchor) and cur.?.prv != null and
            (text_is(cur.?.prv, ";") or text_is(cur.?.prv, ")") or
                text_is(cur.?.prv, "{") or text_is(cur.?.prv, "}")))
        {
            if (!expect("(")) break;
            cur = cur.?.jmp;
            if (!expect("{")) break;
        }
        if (match("else") or match("do")) {
            if (!expect("{")) break;
        }
    }
    _ = cobra_rewind();
    return rval != 0;
}

fn clear(buffer: []u8) void {
    assert(buffer.len > 0);
    @memset(buffer, 0);
}

/// Writes one DOT node label in the C's `\tN%d [label="%s"];` form.
fn emit_label(id: c_int, text: [*c]const u8) void {
    assert(fd_cg != null);
    assert(text != null);
    _ = fprintf(fd_cg, "\tN%d [label=\"%s\"];\n", id, text);
}

/// Emits the `if` statement at the current token, including its `else`
/// branch, and returns the start of the block that follows it. A null result
/// is the C `Expect` macro's `break`: the caller abandons the whole walk.
fn graph_if(scb: c_int) ?c_int {
    assert(scb >= 0);
    assert(cur != null);
    if (!expect("(")) return null;
    var cond: [256]u8 = undefined;
    var str: [256]u8 = undefined;
    clear(cond[0..]);
    var ln: c_int = 0;
    var q = cur.?.nxt;
    while (q.?.seq < cur.?.jmp.?.seq) : (q = q.?.nxt) {
        ln += @intCast(strlen(q.?.txt));
        if (ln < cond.len) _ = strcat(@ptrCast(&cond), q.?.txt);
    }
    var at: usize = 0;
    while (cond[at] != 0) : (at += 1) {
        if (cond[at] == '"') cond[at] = '\'';
    }
    cur = cur.?.jmp;
    cur = cur.?.nxt;
    const ssb = node(cur);
    clear(str[0..]);
    _ = snprintf(@ptrCast(&str), str.len, "%.32s:%d: if", cobra_bfnm(), cur.?.lnr - 1);
    emit_label(scb, @ptrCast(&str));
    emit_label(ssb, @ptrCast(&cond));
    edge(scb, ssb, "");
    const esb = block();
    emit_label(esb, ".");
    cur = cur.?.nxt;
    if (match("else")) {
        cur = cur.?.nxt;
        const essb = block();
        edge(essb, esb, "{else}");
    } else {
        cur = cur.?.prv;
        _ = node(cur);
        edge(ssb, esb, "else");
    }
    return esb;
}

/// Emits the `for`/`switch`/`while` statement at the current token and returns
/// the start of the block that follows it. A null result is the C `Expect`
/// macro's `break`: the caller abandons the whole walk.
fn graph_loop(scb: c_int) ?c_int {
    assert(scb >= 0);
    assert(cur != null);
    var typ: [128]u8 = undefined;
    var str: [256]u8 = undefined;
    clear(typ[0..]);
    if (strlen(cur.?.txt) < typ.len) {
        _ = snprintf(@ptrCast(&typ), typ.len, "%s", cur.?.txt);
    } else {
        _ = strcpy(@ptrCast(&typ), "--");
    }
    if (!expect("(")) return null;
    cur = cur.?.jmp;
    cur = cur.?.nxt;
    if (!match("{")) return scb;
    const ssb = node(cur);
    clear(str[0..]);
    _ = snprintf(@ptrCast(&str), str.len, "ln %d: %.32s", cur.?.lnr - 1,
        @as([*c]const u8, @ptrCast(&typ)));
    emit_label(scb, @ptrCast(&typ));
    emit_label(ssb, ".");
    edge(scb, ssb, @ptrCast(&str));
    return block();
}

/// Emits the `do` statement at the current token and returns the start of the
/// block that follows it. A null result is the C `Expect` macro's `break`: the
/// caller abandons the whole walk.
fn graph_do(scb: c_int) ?c_int {
    assert(scb >= 0);
    assert(cur != null);
    var str: [256]u8 = undefined;
    if (!expect("{")) return null;
    const ssb = node(cur);
    clear(str[0..]);
    _ = snprintf(@ptrCast(&str), str.len, "ln %d: do", cur.?.lnr - 1);
    emit_label(scb, "do");
    emit_label(ssb, ".");
    edge(scb, ssb, @ptrCast(&str));
    return block();
}

/// Emits one straight-line run of tokens up to the next compound statement and
/// returns the node that run ends on. `upto` bounds the run.
fn graph_plain(scb: c_int, upto: ?*abi.prim) c_int {
    assert(scb >= 0);
    assert(upto != null);
    var typ: [128]u8 = undefined;
    var str: [256]u8 = undefined;
    clear(typ[0..]);
    _ = snprintf(@ptrCast(&typ), typ.len, "(ln %d-", cur.?.lnr - 1);
    while (true) {
        cur = cur.?.nxt;
        if (cur == null or !pointer_after(upto, cur) or match("if") or
            match("for") or match("switch") or match("while") or
            match("do"))
        {
            break;
        }
    }
    cur = cur.?.prv;
    const ssb = node(cur);
    emit_label(ssb, ".");
    clear(str[0..]);
    _ = snprintf(@ptrCast(&str), str.len, "%.32s-%d)", @as([*c]const u8, @ptrCast(&typ)),
        if (cur) |token| token.lnr - 1 else 0);
    edge(scb, ssb, @ptrCast(&str));
    return ssb;
}

fn graph(from: ?*abi.prim, upto: ?*abi.prim) void {
    assert(from != null);
    assert(upto != null);
    assert(fd_cg != null);
    var scb = node(from);
    const ecb = node(upto);

    cur = from;
    while (cur != null and cur.?.seq < upto.?.seq) {
        body: {
            if (match("if")) {
                if (graph_if(scb)) |next| scb = next else break;
                break :body;
            }
            if (match("for") or match("switch") or match("while")) {
                if (graph_loop(scb)) |next| scb = next else break;
                break :body;
            }
            if (match("do")) {
                if (graph_do(scb)) |next| scb = next else break;
                break :body;
            }
            scb = graph_plain(scb, upto);
        }
        cur = cur.?.nxt;
    }
    emit_label(ecb, "end");
    edge(scb, ecb, " ");
    cur = upto;
}

fn block() c_int {
    assert(true);
    if (!match("{")) {
        _ = printf("%s:%d: expected {, saw %s\n", cobra_bfnm(), cobra_lnr() - 1,
            if (cur) |token| token.txt else "?");
        @"noreturn"();
    }
    graph(cur, cur.?.jmp);
    return node(cur);
}

/// Exported `cfg`: write the control-flow graph for one function name.
pub export fn cfg(name: [*c]u8, unused: [*c]u8) void {
    assert(name != null);
    _ = unused;
    nr_edges = 0;
    nr_nodes = 0;
    if (fcg.flist == null) fcg.fct_defs();
    const found = fcg.find_match_str(name);
    if (found == null) {
        _ = printf("error: function '%s' not found\n", name);
        return;
    }
    if (compound_check(found.?.q)) {
        cur = @constCast(found.?.q);
        fd_cg = fopen(@ptrCast(&CobraDot), "a");
        if (fd_cg == null) {
            _ = printf("cannot create '%s'\n", @as([*c]const u8, @ptrCast(&CobraDot)));
            return;
        }
        _ = fprintf(fd_cg, "digraph cfg {\n");
        _ = block();
        _ = printf("edges %d, nodes %d, cyclomatic complexity %d\n", nr_edges,
            nr_nodes, nr_edges - nr_nodes + 2);
        _ = fprintf(fd_cg, "}\n");
        _ = fclose(fd_cg);
        if (nr_nodes > 0 and nr_edges > 0 and preserve == 0) {
            if (system(@ptrCast(&ShowDot)) < 0) perror(@ptrCast(&ShowDot));
        }
        _ = sleep(2);
        _ = unlink(@ptrCast(&CobraDot));
    } else {
        _ = printf("error: not all compound statements are enclosed in curly braces\n");
    }
}
