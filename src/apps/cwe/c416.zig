// SPDX-License-Identifier: Apache-2.0

//! `cwe_416.c`: use after free.
//!
//! For every `free(p)` inside a function, the rule walks the rest of the body
//! looking for a later use of `p` on a path where `p` was not reassigned:
//! depth-first from the token after the `free` call, following `goto` targets,
//! both arms of an `if`/`else`, and the `case` clauses of a `switch`. Every
//! visited token gets mark 57, so a loop cannot revisit it and the walk always
//! terminates; a use found on a path with no `return`/`continue`/`exit` gets
//! mark 416 and remembers the freed name (`bound`).
//!
//! Three outcomes drive the walk, as in the C: `canstop` 1 means the path
//! assigned the variable or returned (nothing to report, stop), 2 means it
//! reported and every enclosing level must stop, 0 means it did neither and the
//! caller keeps exploring. `if`/`switch`/`case` each save a token per depth
//! (`v[]`/`t[]`/`r[]` in the C), which is why the C's state was one array per
//! core indexed by depth.
//!
//! Recursion replaced by explicit state: the C's `dfs_var` called itself up to
//! three times per level and `goto N` re-entered the same level with a new
//! token. The port keeps one frame per level — the C's saved tokens plus a
//! resume point — so the order of the walk, and therefore which tokens are
//! marked, is the C's. The bound is the C's own 1024 levels; exceeding it
//! panics by name instead of writing past the array, and no repository source
//! comes near it (measured in `docs/apps.md`).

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

/// Where a level resumes after a nested level returns.
const Resume = enum {
    /// `N:` — the top of the C's loop.
    start,
    /// After the `dfs_var` of an `if` condition.
    after_if_condition,
    /// After the `dfs_var` of an `if`'s else path.
    after_else_path,
    /// After the `dfs_var` of an `if`'s then path (canstop was 1).
    after_then_condition,
    /// After the `dfs_var` of a `switch` expression.
    after_switch_expression,
    /// After the `dfs_var` that skips a `switch` without a default.
    after_switch_body,
    /// After the `dfs_var` of one `case` clause.
    after_case_body,
    /// After the `dfs_var` that continues past the `switch`.
    after_case_rest,
    /// Nothing left: the level returns.
    finish,
};

/// One level of the walk: the C's locals of `dfs_var` plus the resume point.
const Frame = struct {
    /// Where this level continues once a child returns.
    next: Resume = .start,
    from: ?*abi.Prim = null,
    upto: ?*abi.Prim = null,
    /// The C's `t[depth]`, `v[depth]`, `r[depth]`.
    t: ?*abi.Prim = null,
    v: ?*abi.Prim = null,
    r: ?*abi.Prim = null,
};

/// The C's `ThreadLocal416`, one per core.
const ThreadLocal = struct {
    canstop: c_int = 0,
    olimit: ?*abi.Prim = null,
    frames: [depth_max]Frame = @splat(.{}),
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{});
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

extern fn set_links() void;

/// `cwe416_0`: links, function marks, every window, then the report.
pub fn cwe416_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    set_links();
    marks.mark_fcts();
    pool.begin("cwe_416");
    @memset(thr[0..@intCast(abi.Ncore)], .{});
    ranges.run_ranges(&cwe416_run);
    cwe416_report();
}

/// `cwe416_run`: one core's window.
fn cwe416_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe416_range(window.from, window.upto, index.*);
    return null;
}

/// `cwe416_range`: every `free(name)` of every function in the window.
fn cwe416_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    while (here != null and here.?.seq < end.seq and cursor.step(&here)) {
        const at = here orelse return;
        if (at.mark != 1) continue;
        if (!enter(&here)) continue;
        const body = here orelse token.die_like_c();
        const limit = body.jmp orelse continue;
        while (true) {
            const piece = here orelse token.die_like_c();
            if (piece.seq >= limit.seq) break;
            if (!cursor.matches(piece, "free")) {
                _ = cursor.step(&here);
                continue;
            }
            freed_argument(&here, body, limit, cid);
        }
    }
}

/// Skip to the body's `{`, as the C did, at most 100 tokens.
fn enter(here: *?*abi.Prim) bool {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    var budget: c_int = 0;
    while (!cursor.matches(here.* orelse token.die_like_c(), "{")) {
        if (budget >= 100) return false;
        budget += 1;
        _ = cursor.step(here);
    }
    return true;
}

/// `free ( ident )`: clear the marks, then walk from after the call.
fn freed_argument(here: *?*abi.Prim, body: *abi.Prim, limit: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(body) != 0);
    _ = cursor.step(here);
    const open = here.* orelse token.die_like_c();
    if (!cursor.matches(open, "(")) {
        _ = cursor.step(here);
        return;
    }
    _ = cursor.step(here);
    const name = here.* orelse token.die_like_c();
    if (!cursor.of_type(name, "ident")) {
        _ = cursor.step(here);
        return;
    }
    _ = cursor.step(here);
    const close = here.* orelse token.die_like_c();
    if (!cursor.matches(close, ")")) return;
    marks.clear(body, limit);
    const state = &thr[@intCast(cid)];
    state.canstop = 0;
    state.olimit = limit;
    search(state, name, close.nxt, limit, cid);
}

/// The walk's mutable state: one core's frames, the target, and the depth.
const Walk = struct {
    state: *ThreadLocal,
    name: *abi.Prim,
    cid: c_int,
    depth: usize,

    /// The level that is running.
    fn frame(self: *Walk) *Frame {
        assert(self.depth > 0 and self.depth <= depth_max);
        assert(@intFromPtr(self.state) != 0);
        return &self.state.frames[self.depth - 1];
    }

    /// Suspend this level at `where` and start a child at `from .. upto`.
    fn push(self: *Walk, where: Resume, from: ?*abi.Prim, upto: ?*abi.Prim) void {
        assert(self.depth > 0);
        assert(@intFromPtr(self.name) != 0);
        if (self.depth >= depth_max) too_deep();
        self.frame().next = where;
        self.state.frames[self.depth] = .{ .from = from, .upto = upto };
        self.depth += 1;
    }
};

/// `dfs_var(nm, from, upto, cid)`: the explicit-frame depth-first walk.
fn search(
    state: *ThreadLocal,
    name: *abi.Prim,
    from: ?*abi.Prim,
    upto: ?*abi.Prim,
    cid: c_int,
) void {
    assert(@intFromPtr(name) != 0);
    assert(@intFromPtr(upto) != 0);
    state.frames[0] = .{ .from = from, .upto = upto };
    var walk = Walk{ .state = state, .name = name, .cid = cid, .depth = 1 };
    while (walk.depth > 0) {
        if (!advance(&walk)) walk.depth -= 1;
    }
}

/// The bound was reached: the C wrote past `t[1023]`.
fn too_deep() noreturn {
    assert(@sizeOf(abi.Prim) == 120);
    assert(depth_max > 0);
    _ = abi.fprintf(abi.stderr(), "cwe_416: walk deeper than %d levels\n", @as(c_int, depth_max));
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

/// The C's `N:` block: the stop tests, the target test, then the statement.
fn start(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    const frame = walk.frame();
    const from = frame.from orelse return false;
    if (from.mark == 57) return false;
    const upto = frame.upto orelse return false;
    if (walk.state.canstop != 0) return false;
    from.mark = 57;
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
        frame.next = .start;
        return true;
    }
    if (cursor.matches(from, "if")) return begin_if(walk, from);
    if (cursor.matches(from, "switch")) return begin_switch(walk, from);
    return case_block(walk, from, upto, bound);
}

/// The C's `!tt` path: the next statement, or the same block if it is one.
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

/// `return`, `continue` or `exit`: nothing to report on this path.
fn is_escape(from: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(from) != 0);
    return cursor.matches(from, "return") or cursor.matches(from, "continue") or //
        cursor.matches(from, "exit");
}

/// The target test: a use of the freed name on a path that keeps it.
fn target(walk: *Walk, from: *abi.Prim) bool {
    assert(walk.depth > 0 and walk.depth <= depth_max);
    assert(@intFromPtr(from) != 0);
    const after = from.nxt orelse token.die_like_c();
    if (cursor.matches(after, ".") or cursor.matches(after, "=")) {
        walk.state.canstop = 1;
        return true;
    }
    const before = from.prv orelse token.die_like_c();
    const outer = before.prv orelse token.die_like_c();
    const structural = cursor.matches(before, ".") or cursor.matches(before, "->") or //
        cursor.matches(outer, "sizeof") or cursor.matches(outer, "get_user");
    if (structural) return false;
    const guard = for_guard(from) orelse return true;
    if (cursor.matches(guard, "for")) return false;
    from.mark = 416;
    // `!no_display`: the C allocated a `Prim` copy holding `nm`; the name
    // token itself carries the same text.
    if (abi.no_display == 0) from.bound = walk.name;
    walk.state.canstop = 2;
    return true;
}

/// The token the C compared with `for`: `b4`, or the `for` head at round 1.
fn for_guard(from: *abi.Prim) ?*abi.Prim {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(from) != 0);
    const before = from.prv orelse token.die_like_c();
    if (from.round != 1) return before;
    var at = from.nxt orelse token.die_like_c();
    while (!cursor.matches(at, ")")) at = at.nxt orelse token.die_like_c();
    const statement = at.jmp orelse return null;
    return statement.prv orelse token.die_like_c();
}

/// The `if` block: the condition, then the saved tokens for the two arms.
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

/// The `switch` block: the expression first, then the body's case clauses.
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

/// After skipping the switch: resume the scan after its closing brace.
fn after_switch_body(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    const frame = walk.frame();
    if (walk.state.canstop != 0) return false;
    const open = frame.v orelse token.die_like_c();
    const close = open.jmp orelse token.die_like_c();
    const next = close.nxt orelse token.die_like_c();
    frame.from = next;
    const upto = frame.upto orelse token.die_like_c();
    if (next.seq < upto.seq) {
        frame.next = .start;
        return true;
    }
    return case_block(walk, next, upto, next.bound);
}

/// The `case`/`default` block, and the C's final `from = from->nxt`.
fn case_block(walk: *Walk, from: *abi.Prim, upto: *abi.Prim, bound: ?*abi.Prim) bool {
    assert(bound == null or @intFromPtr(bound.?) != 0);
    assert(@intFromPtr(from) != 0);
    const frame = walk.frame();
    if (!cursor.matches(from, "case") and !cursor.matches(from, "default")) {
        frame.from = from.nxt;
        return false;
    }
    frame.t = bound;
    const next_case = bound orelse {
        frame.from = from.nxt;
        return false;
    };
    var at = from;
    while (!cursor.matches(at, ":")) at = at.nxt orelse token.die_like_c();
    const body = at.nxt orelse token.die_like_c();
    frame.from = body;
    _ = upto;
    walk.push(.after_case_body, body, next_case);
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

/// After the rest of the switch: the next clause of the same switch, if any.
fn after_case_rest(walk: *Walk) bool {
    assert(@intFromPtr(walk.state) != 0);
    assert(walk.depth > 0 and walk.depth <= depth_max);
    if (walk.state.canstop == 2) return false;
    const frame = walk.frame();
    const from = frame.from orelse token.die_like_c();
    return case_tail(walk, from);
}

/// The C's tail of the case block: the next `case` in the same switch.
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

/// `cwe416_report`: one line per mark 416, and every mark 57 cleared.
fn cwe416_report() void {
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked);
    var count: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        if (here.mark == 416) {
            if (abi.no_display != 0) {
                count += 1;
            } else if (here.bound != null) {
                const name = here.bound orelse token.die_like_c();
                _ = abi.sprintf(report.message(), "use after free of %s?", //
                    token.string(name.txt));
                if (abi.json_format != 0) {
                    report.record("cwe_416", here, &first_e);
                } else {
                    // The C's plain line appends its own "?" to the message.
                    _ = abi.printf("%s:%d: cwe_416: %s?\n", //
                        here.fnm, here.lnr, report.message_const());
                }
                here.bound = null;
            }
            here.mark = 0;
        }
        if (here.mark == 57) here.mark = 0;
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_416: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "potential heap memory use after free\n");
    }
    report.close_json(opened);
}

/// The JSON frame's predicate: `mycur->mark == 416`.
fn marked(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return at.mark == 416;
}
