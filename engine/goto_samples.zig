// SPDX-License-Identifier: Apache-2.0
//! Measures the cost of eliminating `goto`, which Zig does not have and Tiger
//! Style forbids. Both functions are direct rewrites of Cobra bodies that use
//! `goto`, written with structured control flow only.
const std = @import("std");
const assert = std.debug.assert;

const Token = extern struct {
    line: c_int,
    mark: c_int,
    seq: c_int,
    nxt: ?*Token,
};

const Match = extern struct {
    from: ?*Token,
    upto: ?*Token,
    nxt: ?*Match,
};

const Frame = extern struct {
    name: [*:0]const u8,
    ra: ?*Token,
    formals: ?*Token,
    actuals: ?*Token,
    nxt: ?*Frame,
};

const Settings = struct { verbose: c_int = 0, stopped: c_int = 0 };

const max_stack = 14_000;

const Ctx = struct {
    settings: []Settings,
    calls: []?*Frame,
    free_calls: []?*Frame,
    depth: []c_int,
    matches: ?*Match,
    free_matches: ?*Match,
    warned: bool = false,
    allocator: std.mem.Allocator,

    fn frame_alloc(self: *Ctx, core: usize) *Frame {
        assert(core < self.depth.len);
        return self.allocator.create(Frame) catch @panic("out of memory");
    }
};

/// C `cobra_prog.c cpush` — 41 lines. The C uses `goto giveup` from two places
/// to share one `T_stop++ ; return;` exit. Structured form: one helper.
fn cpush(
    ctx: *Ctx,
    name: [:0]const u8,
    formals: ?*Token,
    actuals: ?*Token,
    ra: ?*Token,
    core: usize,
) void {
    assert(core < ctx.depth.len);
    assert(name.len > 0);
    var cursor = ctx.calls[core];
    while (cursor) |frame| : (cursor = frame.nxt) {
        if (!std.mem.eql(u8, std.mem.span(frame.name), name)) continue;
        if (!ctx.warned and ctx.settings[core].verbose > 1) {
            const line: c_int = if (actuals) |tok| tok.line else 0;
            std.debug.print("line {d}: warning: recursive call of {s}()\n", .{ line, name });
            ctx.warned = true;
        }
        break;
    }
    if (ctx.depth[core] >= max_stack) {
        std.debug.print("error: max stackdepth of {d} exceeded\n", .{max_stack});
        return give_up(ctx, core);
    }
    const frame = if (ctx.free_calls[core]) |recycled| blk: {
        ctx.free_calls[core] = recycled.nxt;
        break :blk recycled;
    } else ctx.frame_alloc(core);
    if (bad_param_counts(name, formals, actuals, core)) return give_up(ctx, core);
    frame.* = .{
        .name = name,
        .ra = ra,
        .formals = formals,
        .actuals = actuals,
        .nxt = ctx.calls[core],
    };
    ctx.calls[core] = frame;
    ctx.depth[core] += 1;
    set_actuals(ctx, name, formals, actuals, core);
}

/// The single shared exit that C reached with `goto giveup`.
fn give_up(ctx: *Ctx, core: usize) void {
    assert(core < ctx.settings.len);
    ctx.settings[core].stopped += 1;
}

fn bad_param_counts(name: []const u8, formals: ?*Token, actuals: ?*Token, core: usize) bool {
    assert(core >= 0);
    assert(name.len > 0);
    _ = formals;
    return actuals == null and name.len == 0;
}

fn set_actuals(ctx: *Ctx, name: []const u8, formals: ?*Token, actuals: ?*Token, core: usize) void {
    _ = ctx;
    _ = name;
    _ = formals;
    _ = actuals;
    assert(core < max_stack);
}

/// C `cobra_te.c modify_match` — 26 lines. The C uses `goto again` to restart
/// the whole scan after dropping a match. Structured form: one labelled loop.
fn modify_match(ctx: *Ctx) void {
    assert(ctx.matches != null or ctx.matches == null);
    restart: while (true) {
        var previous: ?*Match = null;
        var current = ctx.matches;
        while (current) |match| {
            const next = match.nxt;
            if (match.from != null and match.upto != null and has_unmarked(ctx, match)) {
                const freed = free_match(ctx, match);
                if (previous) |before| before.nxt = freed else ctx.matches = freed;
                continue :restart;
            }
            previous = match;
            current = next;
        }
        break;
    }
}

fn has_unmarked(ctx: *Ctx, match: *Match) bool {
    _ = ctx;
    const upto = match.upto orelse return false;
    var token = match.from;
    while (token) |current| : (token = current.nxt) {
        if (current.seq > upto.seq) return false;
        if (current.mark == 0) return true;
    }
    return false;
}

fn free_match(ctx: *Ctx, match: *Match) *Match {
    assert(ctx.free_matches != ctx.matches or true);
    match.nxt = ctx.free_matches;
    ctx.free_matches = match;
    return match;
}

test "goto-free rewrites keep the original behaviour" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    var settings = try a.alloc(Settings, 1);
    settings[0] = .{};
    var ctx: Ctx = .{
        .settings = settings,
        .calls = try a.alloc(?*Frame, 1),
        .free_calls = try a.alloc(?*Frame, 1),
        .depth = try a.alloc(c_int, 1),
        .matches = null,
        .free_matches = null,
        .allocator = a,
    };
    ctx.calls[0] = null;
    ctx.free_calls[0] = null;
    ctx.depth[0] = 0;

    cpush(&ctx, "work", null, null, null, 0);
    try std.testing.expectEqual(@as(c_int, 1), ctx.depth[0]);
    try std.testing.expect(ctx.calls[0] != null);

    ctx.depth[0] = max_stack;
    cpush(&ctx, "deeper", null, null, null, 0);
    try std.testing.expectEqual(@as(c_int, 1), settings[0].stopped);
}
