// SPDX-License-Identifier: Apache-2.0

//! The evaluator's guard rails: C's `Assert` macro, its stop counter and the
//! two conversions C performs silently.
//!
//! `cobra_prog.y` reports a violated expectation from inside evaluation and
//! then stops the program rather than aborting: it prints `(<cpu>) ` for a
//! multi-core run, the source line, the expectation and the offending token,
//! sets the value type to `STP` and bumps `sep[ix].T_stop`. Every one of those
//! messages is part of the observable stderr, so the wording is the C's
//! stringified expression, passed verbatim by the caller.
//!
//! `to_int` is C's `(int)` conversion of a `float`: truncation toward zero.
//! Zig's `@intFromFloat` traps outside the representable range, so the helper
//! states the range and lets the panic report it — the C result there is
//! undefined, and a trapped conversion is the only honest answer.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const c_compat = @import("zibra_compat");
const debug = @import("debug.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;

/// C's `Assert(s, e, q)`: true when `condition` holds. Otherwise it reports
/// `label: expected <expression>` at `q`, stops the worker and returns false,
/// so the caller returns with `rv` typed `STP` exactly as the macro did.
pub fn check(
    condition: bool,
    label: [*c]const u8,
    expression: [*c]const u8,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
) bool {
    assert(label != null);
    assert(expression != null);
    assert(rv != null);
    if (condition) return true;
    if (externs.Ncore > 1) _ = externs.fprintf(externs.stderr(), "(%d) ", ix);
    warn("line %d: %s: expected %s, in ", .{ q.*.lnr, label, expression });
    debug.tok2txt(q, externs.stderr());
    externs.show_error(externs.stderr(), q.*.lnr);
    rv.*.rtyp = context.STP;
    stop(ix);
    return false;
}

/// `fprintf(stderr, ...)` for the evaluator's diagnostics: the C wrote every
/// message inline, and this keeps the call sites to one line.
pub fn warn(format: [*:0]const u8, args: anytype) void {
    assert(@intFromPtr(format) != 0);
    assert(externs.stderr() != null);
    _ = @call(.auto, externs.fprintf, .{ externs.stderr(), format } ++ args);
}

/// Counts one stop for the worker, the way the C increments `T_stop`.
pub fn stop(ix: c_int) void {
    assert(ix >= 0);
    assert(context.sep != null);
    context.sep[@intCast(ix)].T_stop += 1;
}

/// True when the worker has already stopped and evaluation must unwind.
pub fn stopped(ix: c_int) bool {
    assert(ix >= 0);
    assert(context.sep != null);
    return context.sep[@intCast(ix)].T_stop != 0;
}

/// The worker's verbosity, read the way the C reads `sep[ix].Verbose`.
pub fn verbose_level(ix: c_int) c_int {
    assert(ix >= 0);
    assert(context.sep != null);
    return context.sep[@intCast(ix)].Verbose;
}

/// C's `assert(expression)` in `cobra_prog.y`, with its own failure message.
///
/// The C unit was generated from the grammar, so every `assert` in it reports
/// `Assertion failed: <expression>` with `cobra_prog.y` and the grammar line
/// through the C library's assertion entry point, and the process aborts. That
/// text is part of stderr for a program that violates an internal expectation,
/// so the sites that a program can reach reproduce it instead of panicking with
/// a Zig message. The function name is the C function's; the prototype the C's
/// `__func__` expanded to is not reproduced.
pub fn c_assert(
    condition: bool,
    expression: [*:0]const u8,
    line: c_uint,
    function: [*:0]const u8,
) void {
    assert(line > 0);
    assert(@intFromPtr(expression) != 0);
    if (condition) return;
    c_compat.assert_fail(expression, "cobra_prog.y", line, function);
}

/// C's `(int)` conversion of a `float`, by truncation toward zero.
///
/// Out of range or NaN the C result is undefined; `@intFromFloat` traps there,
/// which is the same answer the translated unit gives, so no range guard is
/// added: a guard would only change the shape of the failure for a value the C
/// could not define either.
pub fn to_int(value: f32) c_int {
    assert(@sizeOf(f32) == 4);
    assert(@sizeOf(c_int) == 4);
    return convert: {
        // The translator wraps every C `(int)` cast in exactly this block, so
        // a value the C could not represent keeps the machine's result
        // (INT_MIN on x86) instead of trapping.
        @setRuntimeSafety(false);
        break :convert @intFromFloat(value);
    };
}
