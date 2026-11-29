// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-cfg`: the control-flow graph of one function, as DOT.
//!
//! The C (`src_app/cfg.c`, 173 lines) first runs `compound_check` — every
//! `if`/`for`/`switch` must be followed by `( … ) {` and every `else`/`do` by
//! `{` — then walks the function and prints one DOT edge per basic block,
//! numbering the blocks by the `seq` of the token that starts them.
//!
//! The C's `graph()` and `block()` call each other: one C frame per nested
//! block, unbounded. Tiger Style replaces recursion with explicit bounded
//! state, so the walk keeps its suspended `graph()` frames in one fixed array
//! here, the way `src/te/automaton.zig` keeps its clone frames and
//! `src/parse/stack.zig` its tree frames. The capacity is `max_frames` and
//! exhaustion is a named panic, never a silently truncated graph.
//!
//! Everything else is the C's: blocks are compared by token *address*
//! (`cur < upto`, `cur->lnr`, `seq`), `edge` prints a label as `--` when it
//! contains a quote, `no_match` silences the DOT text but not the counters, and
//! a null link inside the walk dies the way the C's read-through-null does.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn exit(status: c_int) noreturn;
extern fn strchr(text: [*c]const u8, byte: c_int) [*c]u8;
extern var no_match: c_int;
/// `-f`: the function whose graph is printed.
extern var cobra_target: [*c]u8;
/// `cobra_rewind()`, the engine's cursor reset.
extern fn cobra_rewind() c_int;

/// `compound_check`'s verdict; 0 once a shape did not match.
var rval: c_int = 0;
/// Edges and nodes counted for the summary line.
var nr_edges: c_int = 0;
var nr_nodes: c_int = 0;

/// Suspended `graph()` frames a walk may keep. A frame is pushed once per
/// nested `{` block, so this is the block nesting depth. The C recurses with a
/// ~100-byte frame on an 8 MiB stack and dies near 80k levels; 65,536 frames of
/// 40 bytes sit in `.bss` and cover every input the C could survive, and one it
/// could not panics by name instead of overflowing the machine stack.
const max_frames: usize = 1 << 16;

/// Where a suspended frame resumes once its child block has been walked.
const Stage = enum { scan, after_if, after_else, after_loop, after_do };

/// One suspended `graph(from, upto)` invocation.
const Frame = struct {
    upto: *token.Prim,
    scb: c_int,
    ecb: c_int,
    ssb: c_int = 0,
    esb: c_int = 0,
    essb: c_int = 0,
    /// The child block's `{` token, which the C keeps as `cur` across the call.
    brace: ?*token.Prim = null,
    stage: Stage = .scan,
};

var frames: [max_frames]Frame = undefined;
var depth: usize = 0;

/// `cobra_main`: validate the shapes, print the graph, then the summary.
pub fn run() void {
    assert(max_frames >= 1024);
    assert(@sizeOf(Frame) <= 64);
    if (cobra_target == null) {
        _ = fprintf(c_stdio.stderr(), "usage: cfg -f fctname file.c\n");
        exit(1);
    }
    if (compound_check()) find_and_graph();
    _ = fprintf(c_stdio.stderr(), "edges %d, nodes %d, cyclomatic complexity %d\n", //
        nr_edges, nr_nodes, nr_edges - nr_nodes + 2);
}

/// The second loop of `cobra_main`: the first `-f` definition, its graph.
fn find_and_graph() void {
    assert(cobra_target != null);
    while (token.at()) |current| : (token.next()) {
        if (!token.of_type("ident")) continue;
        if (!token.eql(cobra_target, token.string(current.txt) orelse "")) continue;
        // The C's `EXPECT("(")` reports a mismatch but then follows the link
        // of whatever token the cursor is on, so the failure is not a skip.
        _ = expect("(");
        token.cur = (token.at() orelse token.die_like_c()).jmp;
        token.next();
        if (!token.matches("{")) continue;
        if (no_match == 0) _ = printf("digraph cfg {\n");
        block_begin();
        if (no_match == 0) _ = printf("}\n");
        return;
    }
}

/// `compound_check`: every compound statement must carry its parentheses and
/// brace. Leaves the cursor at the head, as `cobra_rewind` does.
fn compound_check() bool {
    assert(@sizeOf(token.Prim) == 120);
    rval = 1;
    token.rewind();
    while (token.at()) |_| : (token.next()) {
        if (token.matches("if") or token.matches("for") or token.matches("switch")) {
            _ = expect("(");
            token.cur = (token.at() orelse token.die_like_c()).jmp;
            _ = expect("{");
        }
        if (token.matches("else") or token.matches("do")) _ = expect("{");
    }
    _ = cobra_rewind();
    return rval != 0;
}

/// The C's `EXPECT(x)`: advance, then report a mismatch and clear `rval`.
fn expect(want: [*:0]const u8) bool {
    assert(std.mem.len(want) > 0);
    token.next();
    if (token.eql(token.text(), want)) return true;
    _ = printf("%s:%d: expected '%s', saw '%s'\n", token.base_name(), //
        @as(c_int, token.line()) - 1, want, token.text());
    rval = 0;
    return false;
}

/// `node(p)`: the block number of `p`, counting it once.
fn node(which: *token.Prim) c_int {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(token.Prim, "mark") == 32);
    if (which.mark == 0) {
        which.mark = 1;
        nr_nodes += 1;
    }
    return which.seq;
}

/// `edge(a, b, s)`: one DOT edge unless it would be a self-loop.
fn edge(from: c_int, to: c_int, label: [*:0]const u8) void {
    assert(std.mem.len(label) > 0);
    assert(@sizeOf(c_int) == 4);
    if (from == to) return;
    if (no_match == 0) {
        const shown: [*c]const u8 = if (strchr(label, '"') != null) "--" else label;
        _ = printf("\t%d -> %d [label=\"%s\"];\n", from, to, shown);
    }
    nr_edges += 1;
}

/// `block()`: the C's `{` check, then walk the block and return its number.
fn block_begin() void {
    assert(token.at() != null);
    assert(@offsetOf(token.Prim, "jmp") == 112);
    if (!token.matches("{")) {
        _ = fprintf(c_stdio.stderr(), "%s:%d: expected {, saw %s\n", token.base_name(), //
            @as(c_int, token.line()) - 1, token.text());
        exit(1);
    }
    const brace = token.at().?;
    graph(brace, brace.jmp orelse token.die_like_c());
    // `return node(cur)`: `graph` leaves the cursor on the closing brace.
    _ = node(token.at() orelse token.die_like_c());
}

/// `graph(from, upto)`: run the frames until the outermost one finishes.
fn graph(from: *token.Prim, upto: *token.Prim) void {
    assert(@intFromPtr(from) != 0);
    assert(depth == 0);
    push(.{ .upto = upto, .scb = node(from), .ecb = node(upto) });
    while (depth > 0) step();
}

/// `block()`'s `graph(cur, cur->jmp)`: a child frame numbered the way the C's
/// `graph` numbers its own bounds (`node(from)` then `node(upto)`).
fn push_child(brace: *token.Prim) void {
    assert(@intFromPtr(brace) != 0);
    assert(depth < max_frames);
    const closing = brace.jmp orelse token.die_like_c();
    push(.{ .upto = closing, .scb = node(brace), .ecb = node(closing) });
}

fn push(frame: Frame) void {
    assert(depth < max_frames);
    assert(@sizeOf(Frame) <= 64);
    frames[depth] = frame;
    depth += 1;
}

/// One step of the innermost frame.
fn step() void {
    assert(depth > 0);
    assert(frames.len == max_frames);
    const frame = &frames[depth - 1];
    switch (frame.stage) {
        .scan => scan(frame),
        .after_if => after_if(frame),
        .after_else => after_else(frame),
        .after_loop => after_loop(frame),
        .after_do => after_do(frame),
    }
}

/// The `for (cur = from; cur && cur < upto; NEXT)` body, first visit.
fn scan(frame: *Frame) void {
    assert(depth > 0);
    assert(@intFromPtr(frame.upto) != 0);
    if (!before_upto(frame)) {
        edge(frame.scb, frame.ecb, "+");
        token.cur = frame.upto;
        depth -= 1;
        return;
    }
    if (token.matches("if")) {
        begin_if(frame);
        return;
    }
    if (token.matches("for") or token.matches("switch") or token.matches("while")) {
        begin_loop(frame);
        return;
    }
    if (token.matches("do")) {
        begin_do(frame);
        return;
    }
    plain(frame);
    advance(frame);
}

/// `cur && cur < upto` on token addresses, as the C compares them.
fn before_upto(frame: *const Frame) bool {
    assert(@intFromPtr(frame.upto) != 0);
    assert(@sizeOf(?*token.Prim) == 8);
    const current = token.at() orelse return false;
    return @intFromPtr(current) < @intFromPtr(frame.upto);
}

/// The loop increment: `NEXT`, then the next iteration's scan.
fn advance(frame: *Frame) void {
    assert(depth > 0);
    assert(@intFromPtr(frame.upto) != 0);
    token.next();
    frame.stage = .scan;
}

/// The `if` branch up to the then-block's `block()` call.
fn begin_if(frame: *Frame) void {
    assert(frame.stage == .scan);
    _ = expect("(");
    token.cur = (token.at() orelse token.die_like_c()).jmp;
    token.next();
    // `ssb = node(cur)`: with no `{` the C reads `p->mark` through null.
    const brace = token.at() orelse token.die_like_c();
    frame.ssb = node(brace);
    var label: [32]u8 = undefined;
    const text = std.mem.printSentinel(&label, "if #{d}", .{brace.lnr - 1}, 0) catch unreachable;
    edge(frame.scb, frame.ssb, text);
    frame.brace = brace;
    frame.stage = .after_if;
    push_child(brace);
}

/// After the then-block: `esb = block()`, then the `else` branch or its absence.
fn after_if(frame: *Frame) void {
    assert(frame.stage == .after_if);
    assert(frame.brace != null);
    // `block()` returns `node(cur)` after its walk, i.e. the closing brace.
    frame.esb = node(token.at() orelse token.die_like_c());
    token.next();
    if (token.matches("else")) {
        token.next();
        const else_brace = token.at() orelse token.die_like_c();
        frame.stage = .after_else;
        push_child(else_brace);
        return;
    }
    token.prev();
    const at = token.at() orelse token.die_like_c();
    frame.essb = node(at);
    edge(frame.ssb, frame.esb, "skip");
    frame.scb = frame.esb;
    advance(frame);
}

/// After an `else` block: tie it to the same endpoint, then continue.
fn after_else(frame: *Frame) void {
    assert(frame.stage == .after_else);
    assert(@intFromPtr(frame.upto) != 0);
    frame.essb = node(token.at() orelse token.die_like_c());
    edge(frame.essb, frame.esb, "{e}");
    frame.scb = frame.esb;
    advance(frame);
}

/// The `for`/`switch`/`while` branch up to its body's `block()` call.
fn begin_loop(frame: *Frame) void {
    assert(frame.stage == .scan);
    const keyword = token.at() orelse token.die_like_c();
    _ = expect("(");
    token.cur = (token.at() orelse token.die_like_c()).jmp;
    token.next();
    if (!token.matches("{")) {
        // `else: do { … } while (…);` — no block to walk.
        advance(frame);
        return;
    }
    const brace = token.at() orelse token.die_like_c();
    frame.ssb = node(brace);
    var label: [32]u8 = undefined;
    const text = std.mem.printSentinel(&label, "{s} #{d}", .{
        token.text_of(keyword),
        brace.lnr - 1,
    }, 0) catch unreachable;
    edge(frame.scb, frame.ssb, text);
    frame.brace = brace;
    frame.stage = .after_loop;
    push_child(brace);
}

/// After a loop body: the body's end becomes the new block start.
fn after_loop(frame: *Frame) void {
    assert(frame.stage == .after_loop);
    assert(frame.brace != null);
    frame.esb = node(token.at() orelse token.die_like_c());
    frame.scb = frame.esb;
    advance(frame);
}

/// The `do { … } while (…);` branch up to its body's `block()` call.
fn begin_do(frame: *Frame) void {
    assert(frame.stage == .scan);
    _ = expect("{");
    const brace = token.at() orelse token.die_like_c();
    frame.ssb = node(brace);
    var label: [32]u8 = undefined;
    const text = std.mem.printSentinel(&label, "do #{d}", .{brace.lnr - 1}, 0) catch unreachable;
    edge(frame.scb, frame.ssb, text);
    frame.brace = brace;
    frame.stage = .after_do;
    push_child(brace);
}

/// After a `do` body: the body's end becomes the new block start.
fn after_do(frame: *Frame) void {
    assert(frame.stage == .after_do);
    assert(frame.brace != null);
    frame.esb = node(token.at() orelse token.die_like_c());
    frame.scb = frame.esb;
    advance(frame);
}

/// The plain-statement run: one edge from the block start to the token before
/// the next compound statement.
fn plain(frame: *Frame) void {
    assert(frame.stage == .scan);
    assert(token.at() != null);
    const first = token.at() orelse token.die_like_c();
    var label: [32]u8 = undefined;
    const head = std.mem.printSentinel(&label, "#{d}", .{first.lnr - 1}, 0) catch unreachable;
    skip_to_compound(frame);
    token.prev();
    const at = token.at() orelse token.die_like_c();
    frame.ssb = node(at);
    var text_buffer: [128]u8 = undefined;
    const text = std.mem.printSentinel(&text_buffer, "{s} ... #{d}", .{
        head,
        at.lnr - 1,
    }, 0) catch unreachable;
    edge(frame.scb, frame.ssb, text);
    frame.scb = frame.ssb;
}

/// The C's `do { NEXT; } while (cur && cur < upto && !MATCH(keyword) …)`.
fn skip_to_compound(frame: *const Frame) void {
    assert(@intFromPtr(frame.upto) != 0);
    assert(token.at() != null);
    while (true) {
        token.next();
        if (!before_upto(frame)) return;
        if (token.matches("if") or token.matches("for") or token.matches("switch") or
            token.matches("while") or token.matches("do")) return;
    }
}
