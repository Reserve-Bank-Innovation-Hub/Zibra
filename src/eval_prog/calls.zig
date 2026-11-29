// SPDX-License-Identifier: Apache-2.0

//! Function calls, the comma counts that guard them, and the `save`/`restore`
//! range hooks: `cpush`, `cpop`, `unwind_stack`, `bad_param_counts`,
//! `count_commas`, `ref_at_type`, `save_int`, `restore_int` and `fcts_int`.
//!
//! A call frame is the parser's record (`src/parse/context.zig`, filled by
//! `push_context` for blocks and by `cpush` here for functions) and the
//! parameter bindings live in the parser's variable table. `cpush` is the C's
//! exact order of work: warn once about recursion, refuse past 512 nested
//! calls, take a frame from the free list, count parameters, and only then
//! bind them — so a program that runs out of stack depth has not created the
//! frame whose parameters it never bound.
//!
//! `bad_param_counts` walks both trees to count `,` nodes. The C recursion is
//! an explicit bounded stack here. The lock around the count is kept because
//! the counter is a single process-wide variable, exactly as the C had it.
//!
//! `save_int`/`restore_int` allocate nothing: they set the two globals the
//! array unit's range callbacks read, call the callback with the address of
//! their own `ix`, and return the resulting mark count. The C's `sprintf` of
//! the value into a local that is never read is dropped; it had no effect.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const walk = @import("walk.zig");
const externs = @import("externs.zig");
const state = @import("state.zig");
const guard = @import("guard.zig");
const debug = @import("debug.zig");
const vars = @import("vars.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;
const Cstack = context.Cstack;

/// The stack the comma walk uses.
const Frames = walk.stack(Lextok);

/// `NAHASH`: the buckets of the function table `fcts_int` sweeps.
const hash_buckets: usize = 512;

/// C's `static int warned`: the recursion warning is printed once per process.
var warned: bool = false;

comptime {
    assert(context.max_call_stack == 512);
    assert(hash_buckets == 512);
}

/// C `cpush`: enter a function call and bind its parameters.
pub export fn cpush(
    ref_p: [*c][*c]Prim,
    s: [*c]const u8,
    formals: Lextok,
    actuals: Lextok,
    ra: Lextok,
    ix: c_int,
) void {
    assert(s != null);
    assert(ix >= 0 and ix < externs.Ncore);
    var frame: [*c]Cstack = context.cstack[@intCast(ix)];
    while (frame != null) : (frame = frame.*.nxt) {
        if (externs.strcmp(frame.*.nm, s) == 0) {
            if (!warned and guard.verbose_level(ix) > 1) {
                _ = externs.printf(
                    "line %d: warning: recursive call of %s()\n",
                    if (actuals != null) actuals.*.lnr else 0,
                    s,
                );
                warned = true;
            }
            break;
        }
    }
    if (context.Cdepth[@intCast(ix)] >= @as(c_int, @intCast(context.max_call_stack))) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: max stackdepth of %d exceeded\n",
            @as(c_int, @intCast(context.max_call_stack)),
        );
        guard.stop(ix);
        return;
    }
    if (context.c_free[@intCast(ix)] != null) {
        frame = context.c_free[@intCast(ix)];
        context.c_free[@intCast(ix)] = context.c_free[@intCast(ix)].*.nxt;
    } else {
        const raw = externs.hmalloc(@sizeOf(Cstack), ix, 139);
        assert(raw != null);
        frame = @ptrCast(@alignCast(raw));
        frame.* = std.mem.zeroes(Cstack);
    }
    if (bad_param_counts(s, formals, actuals, ix) != 0) {
        guard.stop(ix);
        return;
    }
    frame.*.nm = s;
    frame.*.ra = ra;
    frame.*.formals = formals;
    frame.*.actuals = actuals;
    frame.*.nxt = context.cstack[@intCast(ix)];
    context.cstack[@intCast(ix)] = frame;
    context.Cdepth[@intCast(ix)] += 1;
    vars.set_actuals(ref_p, s, formals, actuals, ix);
    assert(context.cstack[@intCast(ix)] == frame);
}

/// C `cpop`: leave the innermost frame (or the one named `s`) and return to
/// its caller.
pub export fn cpop(s: [*c]const u8, ix: c_int) Lextok {
    assert(ix >= 0 and ix < externs.Ncore);
    if (context.cstack[@intCast(ix)] != null and
        (s == null or externs.strcmp(context.cstack[@intCast(ix)].*.nm, s) == 0))
    {
        const frame = context.cstack[@intCast(ix)];
        context.cstack[@intCast(ix)] = context.cstack[@intCast(ix)].*.nxt;
        frame.*.nxt = context.c_free[@intCast(ix)];
        context.c_free[@intCast(ix)] = frame;
        context.Cdepth[@intCast(ix)] -= 1;
        externs.rm_aname("", 0, ix); // all non-array variables are out of scope
        return frame.*.ra;
    }
    _ = externs.fprintf(
        externs.stderr(),
        "error(%d): cannot happen: POP %s fails\n",
        ix,
        @as([*c]const u8, if (s != null) s else ""),
    );
    return null;
}

/// C `unwind_stack`: pop every frame, as `return`/`Stop` do after a failure.
pub export fn unwind_stack(ix: c_int) void {
    assert(ix >= 0 and ix < externs.Ncore);
    while (context.cstack[@intCast(ix)] != null) _ = cpop(null, ix);
}

/// C `count_commas`: add the number of `,` nodes below `p` to `ncommas`.
pub export fn count_commas(p: Lextok) void {
    var steps = Frames.begin();
    defer steps.finish();
    steps.push(p);
    while (steps.pop()) |node| {
        if (node == null) continue;
        if (node.*.typ == ',') state.ncommas += 1;
        steps.push(node.*.rgt);
        steps.push(node.*.lft);
    }
}

/// C `bad_param_counts`: compare the formal and actual parameter counts.
pub export fn bad_param_counts(
    s: [*c]const u8,
    formals: Lextok,
    actuals: Lextok,
    ix: c_int,
) c_int {
    assert(s != null);
    assert(ix >= 0);
    externs.lock_print(ix);
    state.ncommas = 0;
    count_commas(formals);
    const nf = state.ncommas;
    state.ncommas = 0;
    count_commas(actuals);
    const na = state.ncommas;
    externs.unlock_print(ix);
    if (na != nf) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: too %s parameters in fct call of %s()\n",
            if (na > nf) @as([*c]const u8, "many") else @as([*c]const u8, "few"),
            s,
        );
        externs.show_error(externs.stderr(), actuals.*.lnr);
    }
    return @intFromBool(na != nf);
}

/// C `ref_at_type`: the `@` test — a token type, or one of the five modes.
pub export fn ref_at_type(p: [*c]Prim, s: [*c]const u8) c_int {
    assert(s != null);
    assert(@intFromPtr(s) != 0);
    if (externs.strcmp(s, "no") == 0) return externs.inverse;
    if (externs.strcmp(s, "ir") == 0) return externs.inside_range;
    if (externs.strcmp(s, "and") == 0) return externs.and_mode;
    if (externs.strcmp(s, "top") == 0) return externs.top_only;
    if (externs.strcmp(s, "up") == 0) return externs.top_up;
    if (p == null) return 0;
    if (externs.strcmp(s, "const") == 0) {
        return @intFromBool(externs.strncmp(p.*.typ, "const", 5) == 0);
    }
    return @intFromBool(externs.strcmp(p.*.typ, s) == 0);
}

/// C `save_int`: hand the range `a` and mode `b` to the array unit.
pub export fn save_int(a: c_int, b: [*c]u8, rv: [*c]Rtype, ix_in: c_int) c_int {
    assert(b != null);
    assert(rv != null);
    var ix = ix_in;
    if (is_range_mode(b)) {
        externs.global_n = a;
        externs.global_t = b;
        _ = externs.save_range(@ptrCast(&ix));
        return externs.tokrange[@intCast(ix)].param;
    }
    rv.*.rtyp = context.STP;
    _ = externs.printf("usage: save(n, \"\" or \"|\" or \"&\" or \"^\"\n");
    return 0;
}

/// C `restore_int`: the `restore` counterpart of `save_int`.
pub export fn restore_int(a: c_int, b: [*c]u8, rv: [*c]Rtype, ix_in: c_int) c_int {
    assert(b != null);
    assert(rv != null);
    var ix = ix_in;
    if (is_range_mode(b)) {
        externs.global_n = a;
        externs.global_t = b;
        _ = externs.restore_range(@ptrCast(&ix));
        return externs.tokrange[@intCast(ix)].param;
    }
    rv.*.rtyp = context.STP;
    _ = externs.printf("usage: restore(n, \"\" or \"|\" or \"&\" or \"^\"\n");
    return 0;
}

/// The four modes `save`/`restore` accept: the empty string and `|`, `&`, `^`.
fn is_range_mode(b: [*c]u8) bool {
    assert(b != null);
    if (externs.strcmp(b, "|") == 0) return true;
    if (externs.strcmp(b, "&") == 0) return true;
    if (externs.strcmp(b, "^") == 0) return true;
    return externs.strlen(b) == 0;
}

/// C `fcts_int`: mark every function definition that exists before the
/// current position, once per worker.
pub export fn fcts_int(ix_in: c_int) void {
    assert(ix_in >= 0);
    assert(externs.Ncore > 0);
    var ix = ix_in;
    const abi = @import("zibra_pattern").abi;
    if (externs.flist == null) {
        const size = @as(usize, @intCast(externs.Ncore)) * @sizeOf([*c]abi.f_htab);
        externs.flist = @ptrCast(@alignCast(externs.emalloc(size, 83) orelse
            @panic("eval: out of memory")));
        _ = externs.fct_defs_range(@ptrCast(&ix));
    }
    const tables: [*c][*c]abi.f_htab = @ptrCast(@alignCast(externs.flist));
    assert(tables[@intCast(ix)] != null);
    const table = tables[@intCast(ix)].?;
    var n: usize = 0;
    while (n < hash_buckets) : (n += 1) {
        const bucket = table.*.fht.?[n] orelse @panic("eval: empty function table bucket");
        var z: *abi.prim = bucket.p orelse @panic("eval: function table row without a token");
        if (z.jmp) |jump| {
            z = jump;
            if (z.prv) |previous| {
                previous.mark += 1;
            } else {
                z.mark += 1;
            }
        } else {
            z.mark += 1;
        }
    }
}
