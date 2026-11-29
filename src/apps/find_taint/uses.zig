// SPDX-License-Identifier: Apache-2.0

//! `find_taint.c`'s third look: what a marked value is used for.
//!
//! `check_uses(v)` walks the whole token list and, for every marked token that
//! is an argument (`round > 0`) and does not yet carry the bit `v`, walks back
//! to the function name it is passed to. That name decides everything else:
//! a configured *target* (`fopen`) makes the argument a warning, a configured
//! *propagator* (`strcpy`) marks its other arguments, and the `printf` family
//! is checked for a `%n` conversion that lines up with the marked argument.
//!
//! The `%n` check is the C's: it counts conversion specifiers from the format
//! string (a `%%` does not count), subtracts the extra arguments `sprintf` and
//! `snprintf` put before the format, and warns when the marked argument's
//! number is a `%n`. It is deliberately the C's arithmetic, including its
//! `correction` for `snprintf`'s size argument.
//!
//! Two paths dereference without a test because the C did: the function name
//! before an argument at the head of the list, and `start_args`'s `(` for a
//! configured name that is not a call. Both die on SIGSEGV in the port.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");
const cfg = @import("cfg.zig");
const marks = @import("marks.zig");
const propagate = @import("propagate.zig");

const Prim = engine.Prim;
const token = engine.token;

/// `handle_targets(q)`: warn when a marked value reaches a configured target.
pub fn handle_targets(q_in: [*c]Prim) c_int {
    assert(engine.Ncore >= 1);
    assert(cfg.targets == 4);
    var cnt: c_int = 0;
    const q = engine.ptr(q_in) orelse return 0;
    var entry = cfg.entries(cfg.targets);
    while (entry != null) : (entry = entry.*.nxt) {
        if (engine.strcmp(entry.*.nm, q.txt) != 0) continue;
        const opener = cfg.start_args(q) orelse token.die_like_c();
        const open = engine.ptr(opener) orelse token.die_like_c();
        const close = open.jmp orelse token.die_like_c();
        const picked = cfg.pick_arg(open, close, entry.*.from);
        const arg = engine.ptr(picked) orelse token.die_like_c();
        if (arg.mark & (state.external_source | state.derived_from_external) == 0) continue;
        cnt += report_target(arg);
        state.nfopen += 1;
    }
    return cnt;
}

/// One tainted target argument; the warning is skipped in `-terse` mode but
/// the call is still counted.
fn report_target(arg: *Prim) c_int {
    assert(@intFromPtr(arg) != 0);
    assert(state.target == 2);
    // no `-terse` argument was given
    if (engine.verbose == 0 and engine.no_display != 0 and engine.no_match != 0) return 0;
    state.warnings += 1;
    if (engine.json_format != 0) {
        _ = engine.sprintf(
            &engine.json_msg,
            "contents of '%s' in fopen() possibly tainted",
            arg.txt,
        );
        engine.json_match("", "find_taint", @ptrCast(&engine.json_msg), arg, null, state.first_e);
        state.first_e = 0;
        return 1;
    }
    _ = engine.printf(" %3d: %s:%d: warning: ", state.warnings, arg.fnm, arg.lnr);
    _ = engine.printf("contents of '%s' in fopen() possibly tainted", arg.txt);
    marks.what_mark(engine.stdout(), ": ", @bitCast(arg.mark));
    _ = engine.printf("\n");
    return 1;
}

/// `percent_n_check(a, q, nr_commas)`: `%n` in the format string of a
/// `printf`-family call with a corruptable argument.
fn percent_n_check(a: [*c]const u8, q: *Prim, nr_commas: c_int) void {
    assert(a != null);
    assert(nr_commas >= 0);
    var w = q.nxt orelse token.die_like_c(); // (
    w = w.nxt orelse token.die_like_c(); // the format string for printf
    var correction: c_int = 0;
    if (state.is_type(w, "ident")) { // sprintf/fprintf/snprintf
        w = w.nxt orelse token.die_like_c(); // skip ,
        w = w.nxt orelse token.die_like_c(); // the format string
        correction = 1; // remember the extra arg
    }
    if (state.is_text(q, "snprintf")) { // target is %n check here
        correction = 2; // account for size arg
        while (!state.is_text(w, ",")) w = w.nxt orelse token.die_like_c();
        w = w.nxt orelse token.die_like_c();
    }
    scan_conversions(a, q, w, nr_commas, correction);
}

/// The conversion-specifier walk of `percent_n_check`.
fn scan_conversions(
    a: [*c]const u8,
    q: *Prim,
    w: *Prim,
    nr_commas: c_int,
    correction: c_int,
) void {
    assert(@intFromPtr(q) != 0);
    assert(@intFromPtr(w) != 0);
    assert(correction >= 0 and correction <= 2);
    var qtr: [*c]const u8 = w.txt orelse token.die_like_c();
    var nr: c_int = 1;
    assert(@intFromPtr(qtr) != 0);
    while (true) : (nr += 1) {
        while (qtr[0] != 0 and qtr[0] != '%') qtr += 1;
        if (qtr[0] == 0 or qtr[1] == 0) break; // checked all
        qtr += 1; // char following %
        switch (qtr[0]) {
            'n' => {
                // the nr-th format conversion is %n: is it the marked one?
                if (nr != nr_commas - correction) continue;
                state.warnings += 1;
                warn_percent_n(a, q);
            },
            '%' => nr -= 1, // ignore %%
            else => {},
        }
    }
}

/// The `%n` warning, plain or JSON.
fn warn_percent_n(a: [*c]const u8, q: *Prim) void {
    assert(a != null);
    assert(@intFromPtr(q) != 0);
    if (engine.json_format != 0) {
        _ = engine.sprintf(
            &engine.json_msg,
            "%s() uses '%%n' with corruptable arg '%s'",
            q.txt,
            a,
        );
        engine.json_match("", "find_taint", @ptrCast(&engine.json_msg), q, null, state.first_e);
        state.first_e = 0;
        return;
    }
    _ = engine.printf(" %3d: %s:%d: warning: %s() ", state.warnings, q.fnm, q.lnr, q.txt);
    _ = engine.printf("uses '%%n' with corruptable arg '%s'\n", a);
}

/// `check_uses(v)`: the marked arguments of every call in the list.
pub fn check_uses(v: c_int) void {
    assert(v != 0);
    assert(engine.Ncore >= 1);
    var cnt: c_int = 0;
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (current.round == 0 or current.mark == 0 or (current.mark & v) != 0) continue;
        if (engine.verbose > 1) {
            _ = engine.fprintf(
                engine.stderr(),
                "%s:%d: Check Uses, mark %d, txt %s round: %d\n",
                current.fnm,
                current.lnr,
                v,
                current.txt,
                current.round,
            );
        }
        const call = back_to_call(current, v);
        if (cfg.to_ignore(call.name.txt orelse token.die_like_c()) != 0) continue;
        cnt += handle_targets(call.name);
        cnt += propagate.handle_propagators(call.name);
        if (engine.strstr(call.name.txt, "printf") != null) {
            percent_n_check(current.txt orelse token.die_like_c(), call.name, call.commas);
        }
    }
    if (engine.verbose != 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "%d of the potential targets used in suspicious calls (+%d)\n",
            cnt,
            v,
        );
    }
}

/// The call a marked argument belongs to: its name token and the number of
/// commas before the argument at the same bracket level.
const Call = struct { name: *Prim, commas: c_int };

/// The C's walk back to the function name (`q = q->prv` twice).
fn back_to_call(current: *Prim, v: c_int) Call {
    assert(@intFromPtr(current) != 0);
    assert(current.round > 0);
    var r: ?*Prim = current;
    var commas: c_int = 0;
    while (r != null and @as(c_int, r.?.round) >= @as(c_int, current.round)) {
        if (@as(c_int, r.?.round) == @as(c_int, current.round) and state.is_text(r.?, ",")) {
            commas += 1;
        }
        r = r.?.prv;
    }
    const last = r orelse token.die_like_c();
    const name = last.prv orelse token.die_like_c();
    if (engine.verbose > 1) {
        _ = engine.fprintf(
            engine.stderr(),
            "\t\tfctname? '%s' round %d nrcommas %d (v=%d cm %d)\n",
            name.txt,
            name.round,
            commas,
            v,
            current.mark,
        );
    }
    assert(commas >= 0);
    return .{ .name = name, .commas = commas };
}
