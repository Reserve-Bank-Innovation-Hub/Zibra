// SPDX-License-Identifier: Apache-2.0

//! `cwe_457.c`: use of an uninitialised variable.
//!
//! For every local declaration in a function body that has no initialiser, the
//! rule walks the body depth-first from the token after the declared name,
//! looking for a use on a path that does not assign it first — the same shape
//! as `cwe_416`, with a different target test and two more Linux-isms:
//!
//!   * an `&x`, a cast, a `,` at round 0, `*x`, `x.`, `x =` and a `get_user`
//!     wrapper all count as "initialised" (`canstop` 1);
//!   * a use inside `get_user(…)`, `spin_lock…`, `volatile`, `for_each…` or
//!     `FOR_EACH…` is skipped, and so is one inside a `for` increment or a
//!     declaration's type position.
//!
//! A found use gets `mset[2] = 457` — not `mark`, which the walk itself uses —
//! and the single-core report reads that field from the global cursor, exactly
//! as the C did.
//!
//! Two differences from `cwe_416` are kept because they change the answers:
//! the `switch` block returns instead of falling through to the `case` block,
//! and a `case` body starts *on* the `:` token rather than after it.
//!
//! Recursion is replaced by explicit frames like `cwe_416`'s, with the C's 1024
//! levels as the bound and a named panic on overflow.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const marks = @import("marks.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// The C's 1024 slots per saved array, kept as the frame bound.
pub const depth_max: usize = 1024;

/// The uninitialised mark: `mset[2]`, not `mark`.
pub const uninit: c_int = 457;

/// Where a level resumes after a nested level returns.
const Resume = enum {
    start,
    after_if_condition,
    after_else_path,
    after_then_condition,
    after_switch_expression,
    after_switch_body,
    after_case_body,
    after_case_rest,
    finish,
};

/// One level of the walk: the C's `dfs_457` locals plus the resume point.
const Frame = struct {
    next: Resume = .start,
    from: ?*abi.Prim = null,
    upto: ?*abi.Prim = null,
    t: ?*abi.Prim = null,
    v: ?*abi.Prim = null,
    r: ?*abi.Prim = null,
};

/// The C's `ThreadLocal457`, one per core.
const ThreadLocal = struct {
    canstop: c_int = 0,
    sawgoto: c_int = 0,
    olimit: ?*abi.Prim = null,
    frames: [depth_max]Frame = @splat(.{}),
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{});
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

extern fn set_links() void;

/// `cwe457_0`: links, function marks, every window, then the single-core report.
pub fn cwe457_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    set_links();
    marks.mark_fcts();
    pool.begin("cwe_457");
    @memset(thr[0..@intCast(abi.Ncore)], .{});
    ranges.run_ranges(&cwe457_run);
    report_457();
}

/// `cwe457_run`: one core's window.
fn cwe457_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe457_range(window.from, window.upto, index.*);
    return null;
}

/// `cwe457_range`: every declaration of every function in the window.
fn cwe457_range(from: ?*abi.Prim, upto: ?*abi.Prim, cpu_id: c_int) void {
    assert(from == null or @intFromPtr(from.?) != 0);
    assert(cpu_id >= 0 and cpu_id < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (at.mark != 1) continue;
        cursor.skip_to(&here, "{");
        const body = here orelse token.die_like_c();
        const limit = body.jmp orelse continue;
        const state = &thr[@intCast(cpu_id)];
        state.canstop = 0;
        marks.clear(body, limit);
        declarations(&here, body, limit, cpu_id);
        here = limit;
    }
}

/// Walk one function body: each declaration's identifiers, one walk each.
fn declarations(here: *?*abi.Prim, body: *abi.Prim, limit: *abi.Prim, cpu_id: c_int) void {
    assert(@intFromPtr(body) != 0);
    assert(cpu_id >= 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= limit.seq) return;
        if (cursor.of_type(at, "cpp")) {
            skip_directive(here);
            continue;
        }
        if (!cursor.of_type(at, "type")) {
            _ = cursor.step(here);
            continue;
        }
        if (!local_declaration(here)) continue;
        declaration_names(here, body, limit, cpu_id);
        _ = cursor.step(here);
    }
}

/// A `#define` or `#include` line inside the body: skip to its `EOL`.
fn skip_directive(here: *?*abi.Prim) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    while (here.* != null and !cursor.matches(here.*.?, "EOL")) _ = cursor.step(here);
    _ = cursor.step(here);
}

/// `static`/`extern` declarations are not function-local; others are.
fn local_declaration(here: *?*abi.Prim) bool {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    const at = here.* orelse token.die_like_c();
    var before = at.prv orelse token.die_like_c();
    if (cursor.matches(before, "signed") or cursor.matches(before, "unsigned")) {
        before = before.prv orelse token.die_like_c();
    }
    if (cursor.matches(before, "static") or cursor.matches(before, "extern")) {
        _ = cursor.step(here);
        return false;
    }
    _ = cursor.step(here);
    while (cursor.matches(here.* orelse token.die_like_c(), "*")) _ = cursor.step(here);
    return true;
}

/// The identifiers of one declaration, each searched from this point on.
fn declaration_names(here: *?*abi.Prim, body: *abi.Prim, limit: *abi.Prim, cpu_id: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(body) != 0);
    assert(cpu_id >= 0);
    while (true) {
        const name = here.* orelse token.die_like_c();
        if (!cursor.of_type(name, "ident") or name.round != 0 or name.curly != 1) return;
        const yacc = std.mem.startsWith(u8, token.text_of(name), "yy");
        if (!yacc) {
            _ = cursor.step(here);
            const after = here.* orelse token.die_like_c();
            const initialised = cursor.matches(after, "=") or cursor.matches(after, "[") or //
                cursor.matches(after, "(");
            if (!initialised) walk_declaration(body, name, limit, cpu_id);
        }
        here.* = name;
        skip_declarator(here);
        const comma = here.* orelse token.die_like_c();
        if (!cursor.matches(comma, ",")) return;
        _ = cursor.step(here);
        while (cursor.matches(here.* orelse token.die_like_c(), "*")) _ = cursor.step(here);
    }
}

/// `L:` — to the next `,` or `;` of this declaration.
fn skip_declarator(here: *?*abi.Prim) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (cursor.matches(at, ",") or cursor.matches(at, ";")) return;
        _ = cursor.step(here);
    }
}

/// One declaration's search: reset the per-core flags and run the walk.
fn walk_declaration(body: *abi.Prim, name: *abi.Prim, limit: *abi.Prim, cpu_id: c_int) void {
    assert(@intFromPtr(body) != 0);
    assert(@intFromPtr(name) != 0);
    assert(cpu_id >= 0);
    const state = &thr[@intCast(cpu_id)];
    state.canstop = 0;
    state.sawgoto = 0;
    state.olimit = limit;
    marks.clear(body, limit);
    search(state, name, name.nxt, limit, cpu_id);
}

/// The walk's mutable state.
const Walk = struct {
    state: *ThreadLocal,
    name: *abi.Prim,
    depth: usize,

    fn frame(self: *Walk) *Frame {
        assert(self.depth > 0 and self.depth <= depth_max);
        assert(@intFromPtr(self.state) != 0);
        return &self.state.frames[self.depth - 1];
    }

    fn push(self: *Walk, where: Resume, from: ?*abi.Prim, upto: ?*abi.Prim) void {
        assert(self.depth > 0);
        assert(@intFromPtr(self.name) != 0);
        if (self.depth >= depth_max) too_deep();
        self.frame().next = where;
        self.state.frames[self.depth] = .{ .from = from, .upto = upto };
        self.depth += 1;
    }
};

/// `dfs_457(nm, from, upto, cpu_id)`: the explicit-frame depth-first walk.
fn search(
    state: *ThreadLocal,
    name: *abi.Prim,
    from: ?*abi.Prim,
    upto: ?*abi.Prim,
    cpu_id: c_int,
) void {
    assert(@intFromPtr(name) != 0);
    assert(@intFromPtr(upto) != 0);
    assert(cpu_id >= 0);
    state.frames[0] = .{ .from = from, .upto = upto };
    var walk = Walk{ .state = state, .name = name, .depth = 1 };
    while (walk.depth > 0) {
        if (!advance(&walk)) walk.depth -= 1;
    }
}

/// The bound was reached: the C wrote past `t[1023]`.
fn too_deep() noreturn {
    assert(@sizeOf(abi.Prim) == 120);
    assert(depth_max > 0);
    _ = abi.fprintf(abi.stderr(), "cwe_457: walk deeper than %d levels\n", @as(c_int, depth_max));
    abi.exit(1);
}

/// Runs one step of the current level; false means the level returns.
fn advance(walk: *Walk) bool {
    assert(walk.depth > 0 and walk.depth <= depth_max);
    assert(walk.depth > 0);
    return switch (walk.frame().next) {
        .start => start(walk),
        .after_if_condition => after_if_condition(walk),
        .after_else_path => after_else_path(walk),
        .after_then_condition => after_then_condition(walk),
        .after_switch_expression => after_switch_expression(walk),
        .after_switch_body => after_switch_body(walk),
        .after_case_body => after_case_body(walk),
        .after_case_rest => after_case_rest(walk),
        .finish => false,
    };
}

/// The C's `N:` block.
fn start(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    const frame = walk.frame();
    const from = frame.from orelse return false;
    const upto = frame.upto orelse return false;
    if (walk.state.canstop != 0) return false;
    if (from.curly == 0) return false;
    if (from.mark == 57) return false;
    from.mark = 57;
    if (cursor.of_type(from, "cpp")) return directive(walk, from, upto);
    if (cursor.same_text(from, walk.name)) {
        if (target(walk, from)) return false;
    }
    if (is_escape(from)) {
        walk.state.canstop = 1;
        return false;
    }
    frame.t = from.bound;
    const bound = from.bound orelse return next_statement(walk, upto);
    if (cursor.matches(from, "goto")) {
        frame.from = from.bound;
        frame.upto = walk.state.olimit;
        walk.state.sawgoto = 1;
        frame.next = .start;
        return true;
    }
    if (cursor.matches(from, "if")) return begin_if(walk, from);
    if (cursor.matches(from, "switch")) return begin_switch(walk, from);
    return case_block(walk, from, bound);
}

/// A macro line met by the walk: mark its tokens 57 and continue past it.
fn directive(walk: *Walk, from: *abi.Prim, upto: *abi.Prim) bool {
    assert(walk.depth > 0 and walk.depth <= depth_max);
    assert(@intFromPtr(from) != 0);
    var at = from;
    while (!cursor.matches(at, "EOL")) {
        at = at.nxt orelse token.die_like_c();
        at.mark = 57;
    }
    const next = at.nxt orelse return false;
    const frame = walk.frame();
    frame.from = next;
    _ = upto;
    frame.next = .start;
    return true;
}

/// The C's `!tt` path.
fn next_statement(walk: *Walk, upto: *abi.Prim) bool {
    assert(@intFromPtr(upto) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    const frame = walk.frame();
    frame.from = frame.from.?.nxt;
    const next = frame.from orelse return false;
    if (next.seq >= upto.seq) return false;
    frame.next = .start;
    return true;
}

/// `return`, `continue` or `exit`.
fn is_escape(from: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(from) != 0);
    return cursor.matches(from, "return") or cursor.matches(from, "continue") or //
        cursor.matches(from, "exit");
}

/// The target test: a use the walk must report, or one it treats as initialised.
fn target(walk: *Walk, from: *abi.Prim) bool {
    assert(walk.depth > 0 and walk.depth <= depth_max);
    assert(@intFromPtr(from) != 0);
    const before = from.prv orelse token.die_like_c();
    const after = from.nxt orelse token.die_like_c();
    if (addressed(before, after, from)) {
        walk.state.canstop = 1;
        return true;
    }
    if (from.round >= 1 and wrapped(from)) {
        walk.state.canstop = 1;
        return true;
    }
    if (structural(before)) return false;
    const guard = for_guard(from) orelse return true;
    if (cursor.matches(guard, "for") or cursor.of_type(guard, "type")) return false;
    from.mset[2] = uninit;
    walk.state.canstop = 2;
    return true;
}

/// `&x`, a cast, a `,` at round 0, `*x`, `x.`, `x =`: initialised.
fn addressed(before: *abi.Prim, after: *abi.Prim, from: *abi.Prim) bool {
    assert(@intFromPtr(before) != 0);
    assert(@intFromPtr(after) != 0);
    if (cursor.matches(before, "&") or cursor.matches(before, ")")) return true;
    if (cursor.of_type(before, "type")) return true;
    if (cursor.matches(before, ",") and from.round == 0) return true;
    return cursor.matches(after, "*") or cursor.matches(after, ".") or //
        cursor.matches(after, "=");
}

/// The Linux-isms: `get_user`, `spin_lock`, `volatile`, `for_each`.
fn wrapped(from: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(from) != 0);
    var at = from.prv orelse token.die_like_c();
    while (at.round > 0) {
        if (cursor.matches(at, "(")) {
            at = at.prv orelse token.die_like_c();
            if (contains(token.text_of(at), "get_user")) return true;
        } else {
            at = at.prv orelse token.die_like_c();
        }
    }
    at = at.prv orelse token.die_like_c();
    const text = token.text_of(at);
    return contains(text, "get_user") or contains(text, "spin_lock") or //
        cursor.matches(at, "volatile") or contains(text, "for_each") or //
        contains(text, "FOR_EACH");
}

/// `strstr(text, needle) != NULL`.
fn contains(text: []const u8, needle: []const u8) bool {
    assert(needle.len > 0);
    assert(needle.len < 64);
    return std.mem.indexOf(u8, text, needle) != null;
}

/// `b4` is `.`, `->`, or `b44` is `sizeof`/`get_user…`: a field or an eval.
fn structural(before: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(before) != 0);
    if (cursor.matches(before, ".") or cursor.matches(before, "->")) return true;
    const outer = before.prv orelse token.die_like_c();
    if (cursor.matches(outer, "sizeof")) return true;
    return contains(token.text_of(outer), "get_user");
}

/// The token the C compared with `for`: `b4`, or the `for` head at round 1.
fn for_guard(from: *abi.Prim) ?*abi.Prim {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(from) != 0);
    var before = from.prv orelse token.die_like_c();
    if (from.round != 1) return before;
    var at = from.nxt orelse token.die_like_c();
    while (!cursor.matches(at, ")")) at = at.nxt orelse token.die_like_c();
    const statement = at.jmp orelse return null;
    before = statement.prv orelse token.die_like_c();
    return before;
}

/// The `if` block.
fn begin_if(walk: *Walk, from: *abi.Prim) bool {
    assert(walk.depth > 0 and walk.depth <= depth_max);
    assert(@intFromPtr(from) != 0);
    const frame = walk.frame();
    const open = from.nxt orelse token.die_like_c();
    if (!cursor.matches(open, "(")) {
        frame.from = open;
        frame.next = .start;
        return true;
    }
    frame.v = open;
    const close = open.jmp orelse return false;
    walk.push(.after_if_condition, open, close);
    return true;
}

/// The `switch` block.
fn begin_switch(walk: *Walk, from: *abi.Prim) bool {
    assert(walk.depth > 0 and walk.depth <= depth_max);
    assert(@intFromPtr(from) != 0);
    const frame = walk.frame();
    const open = from.nxt orelse token.die_like_c();
    frame.v = open;
    walk.push(.after_switch_expression, open, open.jmp);
    return true;
}

/// After the condition walk: the then path or the else path.
fn after_if_condition(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    if (walk.state.canstop != 0) return false;
    const frame = walk.frame();
    const from = frame.from orelse token.die_like_c();
    frame.t = from.bound;
    const body = from.bound orelse token.die_like_c();
    const previous = body.prv orelse token.die_like_c();
    frame.r = previous;
    if (cursor.matches(previous, "else")) {
        walk.push(.after_else_path, from.bound, frame.upto);
    } else {
        walk.push(.finish, from.bound, frame.upto);
    }
    return true;
}

/// After the else path: the then path, or the `canstop == 1` re-exploration.
fn after_else_path(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    const frame = walk.frame();
    if (walk.state.canstop == 0) {
        const from = frame.from orelse token.die_like_c();
        walk.push(.finish, from, from.bound);
        return true;
    }
    if (walk.state.canstop != 1) return false;
    walk.state.canstop = 0;
    const open = frame.v orelse token.die_like_c();
    const close = open.jmp orelse return false;
    var then_start = close.nxt orelse token.die_like_c();
    while (cursor.of_type(then_start, "cmnt")) {
        then_start = then_start.nxt orelse token.die_like_c();
    }
    if (cursor.matches(then_start, "{")) {
        const end = then_start.jmp orelse return false;
        walk.push(.after_then_condition, then_start, end);
    } else {
        walk.push(.after_then_condition, then_start, then_start.nxt);
    }
    return true;
}

/// After the then path: continue after the else clause when nothing was found.
fn after_then_condition(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    if (walk.state.canstop != 0) return false;
    const frame = walk.frame();
    const previous = frame.r orelse token.die_like_c();
    const rest = previous.bound orelse return false;
    walk.push(.finish, rest, frame.upto);
    return true;
}

/// After the switch expression: skip the switch when it has no default.
fn after_switch_expression(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    if (walk.state.canstop != 0) return false;
    const frame = walk.frame();
    const from = frame.from orelse token.die_like_c();
    frame.t = from.bound;
    const skip = from.bound orelse return after_switch_body(walk);
    walk.push(.after_switch_body, skip, frame.upto);
    return true;
}

/// After skipping the switch: carry on after its closing brace, or return.
fn after_switch_body(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    const frame = walk.frame();
    if (walk.state.canstop != 0) return false;
    const open = frame.v orelse token.die_like_c();
    const close = open.jmp orelse return false;
    const next = close.nxt orelse return false;
    const upto = frame.upto orelse token.die_like_c();
    if (next.seq >= upto.seq) return false;
    frame.from = next;
    frame.next = .start;
    return true;
}

/// The `case`/`default` block, and the C's final `from = from->nxt`.
fn case_block(walk: *Walk, from: *abi.Prim, bound: ?*abi.Prim) bool {
    assert(bound == null or @intFromPtr(bound.?) != 0);
    assert(@intFromPtr(from) != 0);
    const frame = walk.frame();
    if (!cursor.matches(from, "case") and !cursor.matches(from, "default")) {
        frame.from = from.nxt;
        return false;
    }
    frame.t = bound;
    // The C asserted `tt` here and would abort on a null; the port names it.
    const next_case = bound orelse token.die_like_c();
    var at = from;
    while (!cursor.matches(at, ":")) at = at.nxt orelse token.die_like_c();
    frame.from = at;
    walk.push(.after_case_body, at, next_case);
    return true;
}

/// After one case clause: the rest of the switch, then the next clause.
fn after_case_body(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    if (walk.state.canstop == 2) return false;
    const frame = walk.frame();
    const from = frame.from orelse token.die_like_c();
    if (walk.state.canstop != 0) return case_tail(walk, from);
    const wanted = from.curly - 1;
    var at = from;
    while (!(at.curly == wanted and cursor.matches(at, "}"))) {
        at = at.nxt orelse token.die_like_c();
    }
    const rest = at.nxt orelse token.die_like_c();
    walk.push(.after_case_rest, rest, frame.upto);
    return true;
}

/// After the rest of the switch: the next clause, unless a `goto` was seen.
fn after_case_rest(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    if (walk.state.canstop == 2) return false;
    const frame = walk.frame();
    const from = frame.from orelse token.die_like_c();
    return case_tail(walk, from);
}

/// The C's tail of the case block.
fn case_tail(walk: *Walk, from: *abi.Prim) bool {
    assert(walk.depth > 0 and walk.depth <= depth_max);
    assert(@intFromPtr(from) != 0);
    const frame = walk.frame();
    const next_case = frame.t orelse token.die_like_c();
    if (next_case.curly == from.curly) {
        frame.from = next_case.prv orelse token.die_like_c();
        walk.state.canstop = 0;
        const upto = frame.upto orelse token.die_like_c();
        if (frame.from.?.seq < upto.seq) {
            frame.next = .start;
            return true;
        }
    }
    frame.from = from.nxt;
    return false;
}

/// `report_457`: the single-core pass over `mset[2]`, from the global cursor.
///
/// Unlike the other reports this one opens its `[` lazily, at the first record
/// it prints, and closes on whether it printed any: the C's `first_one`.
fn report_457() void {
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    var count: c_int = 0;
    var first_one = true;
    while (cursor.step(&at)) {
        const here = at orelse return;
        if (here.mset[2] != uninit) continue;
        if (abi.no_display == 0) {
            if (abi.json_format != 0 and first_one) {
                first_one = false;
                _ = abi.printf("[\n");
            }
            _ = abi.sprintf(report.message(), "uninitialized var %s?", token.string(here.txt));
            if (abi.json_format != 0) {
                report.record("cwe_457", here, &first_e);
            } else {
                report.line("cwe_457: ", here);
            }
        }
        here.mset[2] = 0;
        count += 1;
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_457: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "potentially uninitialized variable\n");
    }
    if (!first_one) _ = abi.printf("\n]\n");
}
