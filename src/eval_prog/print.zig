// SPDX-License-Identifier: Apache-2.0

//! `print`, `puts` and the formatted forms: `print_args`, `format_string`,
//! `addargs` and `print_format`.
//!
//! `print a b c;` is a chain of `ARG` nodes. Without a `%` specifier each
//! argument is evaluated and written with its own rule: a value prints as an
//! integer when it is integral and with two decimals otherwise, a token
//! reference as `<%p>`, a string with backslash pairs collapsed unless they
//! are inside quotes. With a `%d`/`%s`/`%f` specifier in the first string, the
//! arguments are bound to the specifiers in order, `%4.2f` widths included,
//! and a surplus argument is reported with the C's count.
//!
//! The first string of a formatted print is `STRING` only when the print is
//! written as `print "%s %d" a b`; `format_string` stops at the first `ARG`
//! node that is not a string. That test and the flattening in `addargs` both
//! allocate from the engine heap (`addargs` one 16-byte record per argument)
//! and both run under the caller's `lock_print`, because the flattened list
//! and the argument count are process-wide statics in the C and remain so
//! here.
//!
//! A `%d` given a token reference prints the pointer as an integer and a `%f`
//! given one prints it as a double — those C conversions are preserved,
//! including the `(long) rv->ptr` argument that the format then reads back at
//! the specifier's width.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const walk = @import("walk.zig");
const externs = @import("externs.zig");
const state = @import("state.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const derive = @import("derive.zig");
const program = @import("program.zig");
const debug = @import("debug.zig");
const strings = @import("strings.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// `MAXSTR`: the largest string the quote-aware printer walks byte by byte.
const max_str: usize = state.max_str;

/// C `format_string`: true when the argument chain starts with a string that
/// contains a `%d`, `%s` or `%f` specifier.
pub export fn format_string(q_in: Lextok) c_int {
    var q = q_in;
    var rounds: usize = 0;
    while (q != null and q.*.typ == context.ARG) {
        rounds += 1;
        q = q.*.lft;
    }
    assert(rounds < walk.frames_max);
    if (q == null or q.*.typ != context.STRING) return 0;
    var s: usize = 0;
    while (q.*.s[s] != 0) : (s += 1) {
        if (q.*.s[s] != '%') continue;
        s += 1;
        while (externs.isdigit(q.*.s[s]) != 0 or q.*.s[s] == '.') s += 1;
        if (q.*.s[s] == 'd' or q.*.s[s] == 's' or q.*.s[s] == 'f') return 1;
    }
    return 0;
}

/// C `addargs`: flatten the `ARG` chain into `argfrst`/`arglast`.
pub export fn addargs(q: Lextok) void {
    assert(q != null);
    var steps = Frames.begin();
    defer steps.finish();
    steps.push(q);
    while (steps.pop()) |node| {
        if (node == null) continue;
        if (node.*.typ == context.ARG) {
            steps.push(node.*.rgt);
            steps.push(node.*.lft);
            continue;
        }
        state.argcnt += 1;
        const raw = externs.emalloc(@sizeOf(state.ArgLst), 150) orelse
            @panic("eval: out of memory");
        const entry: *state.ArgLst = @ptrCast(@alignCast(raw));
        entry.* = .{ .e = node, .nxt = null };
        if (state.arglast != null) {
            state.arglast.*.nxt = entry;
            state.arglast = entry;
        } else {
            state.argfrst = entry;
            state.arglast = entry;
        }
    }
}

/// The bounded stack the print walks use to flatten the chain.
const Frames = walk.stack(Lextok);

/// C `print_args`: write the argument chain in the plain (unformatted) mode.
pub export fn print_args(ref_p: [*c][*c]Prim, q_in: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(rv != null);
    assert(ix >= 0 and ix < externs.Ncore);
    const tfd: ?*externs.FILE = if (externs.track_fd != null)
        externs.track_fd
    else
        externs.stdout();
    // The chain is a spine of `ARG` nodes on the left plus one operator node;
    // the C recursed on both children, so the walk is an explicit stack.
    var steps = Frames.begin();
    defer steps.finish();
    steps.push(q_in);
    while (steps.pop()) |q| {
        if (q == null) continue;
        if (q.*.typ == context.ARG) { // only the list node recurses
            steps.push(q.*.rgt);
            steps.push(q.*.lft);
            continue;
        }
        if (print_one(ref_p, q, rv, ix, tfd)) continue;
        // Not one of the typed nodes: evaluate it and print the result. Only
        // `ARG` nodes recurse, and those were consumed above.
        program.eval_prog(ref_p, q, rv, ix);
        print_value(tfd, rv, q);
    }
}

/// One non-`ARG` node of a print: true when it was written and must not be
/// descended into.
fn print_one(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    tfd: ?*externs.FILE,
) bool {
    assert(q != null);
    assert(tfd != null);
    if (print_value_conversion(ref_p, q, rv, ix, tfd)) return true;
    if (print_binding_conversion(ref_p, q, rv, ix, tfd)) return true;
    if (print_string_conversion(ref_p, q, rv, ix, tfd)) return true;
    return print_terminal(ref_p, q, rv, ix, tfd);
}

/// The value-converting actions of a print: `marks`, `toint`, `size`, `sum`,
/// `retrieve`, `substr`, `split`, `gsub`, the string comparisons.
fn print_value_conversion(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    tfd: ?*externs.FILE,
) bool {
    assert(q != null);
    assert(tfd != null);
    switch (q.*.typ) {
        context.MARKS => {
            program.eval_prog(ref_p, q.*.lft, rv, ix);
            if (!guard.check(
                rv.*.rtyp == context.VAL,
                "marks",
                "rv->rtyp == VAL",
                q.*.lft,
                rv,
                ix,
            )) return true;
            rv.*.val = @floatFromInt(value.nr_marks_int(guard.to_int(rv.*.val), ix));
            _ = externs.fprintf(tfd, "%d", guard.to_int(rv.*.val));
            return true;
        },
        context.INT => {
            program.eval_prog(ref_p, q.*.lft, rv, ix);
            if (!guard.check(
                rv.*.rtyp == context.STR,
                "toint",
                "rv->rtyp == STR",
                q.*.lft,
                rv,
                ix,
            )) return true;
            rv.*.val = @floatCast(externs.round(externs.atof(rv.*.s)));
            _ = externs.fprintf(tfd, "%d", guard.to_int(rv.*.val));
            return true;
        },
        context.FLOAT => {
            program.eval_prog(ref_p, q.*.lft, rv, ix);
            if (!guard.check(
                rv.*.rtyp == context.STR,
                "tofloat",
                "rv->rtyp == STR",
                q.*.lft,
                rv,
                ix,
            )) return true;
            rv.*.val = @floatCast(externs.atof(rv.*.s));
            _ = externs.fprintf(tfd, "%f", @as(f64, rv.*.val));
            return true;
        },
        context.SIZE => {
            const size: c_int = if (q.*.rgt != null) externs.array_sz(q.*.rgt.*.s, ix) else 0;
            _ = externs.fprintf(tfd, "%d", size);
            return true;
        },
        else => return false,
    }
}

/// The actions that need a variable binding rather than a plain value.
fn print_binding_conversion(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    tfd: ?*externs.FILE,
) bool {
    assert(q != null);
    assert(tfd != null);
    switch (q.*.typ) {
        context.DISAMBIGUATE => {
            const n = @import("vars.zig").get_var(ref_p, q.*.rgt, rv, ix);
            if (!guard.check(
                rv.*.rtyp == context.STR,
                "disambiguate",
                "rv->rtyp == STR",
                q.*.rgt,
                rv,
                ix,
            )) return true;
            _ = externs.fprintf(tfd, "%s", strings.disambiguate(n.*.s, ix));
            return true;
        },
        context.RETRIEVE => {
            program.eval_prog(ref_p, q.*.lft, rv, ix);
            if (!guard.check(
                rv.*.rtyp == context.VAL,
                "retrieve",
                "rv->rtyp == VAL",
                q.*.lft,
                rv,
                ix,
            )) return true;
            const element = externs.array_ix(q.*.rgt.*.s, guard.to_int(rv.*.val), ix);
            _ = externs.fprintf(tfd, "%s", element);
            return true;
        },
        else => return false,
    }
}

/// The string-converting actions of a print.
fn print_string_conversion(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    tfd: ?*externs.FILE,
) bool {
    assert(q != null);
    assert(tfd != null);
    switch (q.*.typ) {
        context.SUBSTR => {
            strings.substr(ref_p, q, rv, ix);
            _ = externs.fprintf(tfd, "%s", rv.*.s);
            return true;
        },
        context.SPLIT => {
            strings.split(ref_p, q, rv, ix);
            _ = externs.fprintf(tfd, "%s", rv.*.s);
            return true;
        },
        context.GSUB => {
            strings.gsub(ref_p, q, rv, ix);
            _ = externs.fprintf(tfd, "%s", rv.*.s);
            return true;
        },
        context.STRSTR => {
            strings.do_strstr(ref_p, q, rv, ix);
            _ = externs.fprintf(tfd, "%d", guard.to_int(rv.*.val));
            return true;
        },
        context.STRRSTR => {
            strings.do_strrstr(ref_p, q, rv, ix);
            _ = externs.fprintf(tfd, "%d", guard.to_int(rv.*.val));
            return true;
        },
        context.STRCMP => {
            strings.do_strcmp(ref_p, q, rv, ix);
            _ = externs.fprintf(tfd, "%d", guard.to_int(rv.*.val));
            return true;
        },
        else => return false,
    }
}

/// The terminal actions of a print: `strlen`, a name, and everything the
/// trailing type switch writes.
fn print_terminal(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    tfd: ?*externs.FILE,
) bool {
    assert(q != null);
    assert(tfd != null);
    switch (q.*.typ) {
        context.STRLEN => {
            program.eval_prog(ref_p, q.*.lft, rv, ix);
            if (!guard.check(
                rv.*.rtyp == context.STR,
                "strlen",
                "rv->rtyp == STR",
                q.*.lft,
                rv,
                ix,
            )) return true;
            rv.*.rtyp = context.VAL;
            rv.*.val = @floatFromInt(externs.strlen(rv.*.s));
            print_value(tfd, rv, q);
            return true;
        },
        context.NAME => {
            if (q.*.rgt != null) {
                program.eval_prog(ref_p, q.*.rgt, rv, ix);
            } else {
                program.eval_prog(ref_p, q, rv, ix);
            }
            print_value(tfd, rv, q);
            return true;
        },
        else => return false,
    }
}

/// The C's trailing type switch: one value, one pointer or one string.
fn print_value(tfd: ?*externs.FILE, rv: [*c]Rtype, q: Lextok) void {
    assert(tfd != null);
    assert(q != null);
    switch (rv.*.rtyp) {
        context.VAL => {
            const truncated = guard.to_int(rv.*.val);
            if (@as(f32, @floatFromInt(truncated)) == rv.*.val) {
                _ = externs.fprintf(tfd, "%d", truncated);
            } else {
                _ = externs.fprintf(tfd, "%.2f", @as(f64, rv.*.val));
            }
        },
        context.PTR => _ = externs.fprintf(tfd, "%p", @as(?*anyopaque, @ptrCast(rv.*.ptr))),
        context.STR => print_string(tfd, rv.*.s),
        else => {},
    }
}

/// A string with its backslash pairs collapsed unless it is inside quotes.
fn print_string(tfd: ?*externs.FILE, s: [*c]u8) void {
    assert(tfd != null);
    if (s == null or externs.strchr(s, '\\') == null) {
        _ = externs.fprintf(tfd, "%s", s);
        return;
    }
    if (s[1] == 0) { // a single backslash character
        _ = externs.fprintf(tfd, "\\");
        return;
    }
    var in_single: bool = false;
    var in_double: bool = false;
    var index: usize = 0;
    while (s[index] != 0) : (index += 1) {
        if (index == 0 or s[index - 1] != '\\') {
            if (s[index] == '"') {
                in_double = !in_double;
            } else if (s[index] == '\'') {
                in_single = !in_single;
            }
        }
        if (in_single or in_double or s[index] != '\\' or s[index + 1] == '\\') {
            _ = externs.fprintf(tfd, "%c", s[index]);
            if (s[index] == '\\') index += 1;
        }
    }
}

/// C `print_format`: write the argument chain through the string's specifiers.
pub export fn print_format(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    assert(ix >= 0 and ix < externs.Ncore);
    const tfd: ?*externs.FILE = if (externs.track_fd != null)
        externs.track_fd
    else
        externs.stdout();
    state.arglast = null;
    state.argfrst = null;
    state.argcnt = 0;
    addargs(q);
    guard.c_assert(
        state.argcnt > 1 and state.argfrst != null and state.argfrst.*.e != null and
            state.argfrst.*.e.*.typ == context.STRING,
        "argcnt > 1 && argfrst->e && argfrst->e->typ == STRING",
        2596,
        "print_format",
    );
    const s = state.argfrst.*.e.*.s;
    var w: [*c]state.ArgLst = state.argfrst.*.nxt;
    var index: usize = 0;
    while (s[index] != 0) : (index += 1) {
        if (s[index] == '%' and w != null) {
            const spec = format_specifier(s, &index);
            if (spec.bad_dot) {
                _ = externs.fprintf(externs.stderr(), "error: format, unexpected '.'\n");
                externs.show_error(externs.stderr(), q.*.lnr);
                return;
            }
            if (write_specifier(ref_p, tfd, spec, w, rv, ix)) {
                w = w.*.nxt;
                state.argcnt -= 1;
                index += 1; // past the conversion character
                continue;
            }
        }
        if (s[index] != 0) _ = externs.fprintf(tfd, "%c", s[index]);
    }
    if (w != null) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: %d too many arguments for format\n",
            state.argcnt - 1,
        );
        externs.show_error(externs.stderr(), q.*.lnr);
    }
}

/// One `%[width][.precision]` conversion specifier, as a finished format.
const Spec = struct {
    text: [64]u8 = undefined,
    len: usize = 0,
    conversion: u8 = 0,
    /// Set when a `.` was not followed by a digit.
    bad_dot: bool = false,
};

/// Parses the specifier at `s[index]` (which is `%`) and advances `index` past
/// its width and precision digits.
fn format_specifier(s: [*c]u8, index: *usize) Spec {
    assert(index.* < max_str);
    assert(s[index.*] == '%');
    var spec = Spec{};
    var minwidth: c_int = 0;
    var precision: c_int = 0;
    if (externs.isdigit(s[index.* + 1]) != 0) {
        minwidth = externs.atoi(s + index.* + 1);
        while (externs.isdigit(s[index.* + 1]) != 0) index.* += 1;
    }
    if (s[index.* + 1] == '.') {
        index.* += 1;
        if (externs.isdigit(s[index.* + 1]) == 0) {
            spec.bad_dot = true;
            return spec;
        }
        precision = externs.atoi(s + index.* + 1);
        while (externs.isdigit(s[index.* + 1]) != 0) index.* += 1;
    }
    if (minwidth != 0 and precision != 0) {
        spec.len = @intCast(externs.sprintf(&spec.text, "%%%d.%d", minwidth, precision));
    } else if (minwidth != 0) {
        spec.len = @intCast(externs.sprintf(&spec.text, "%%%d", minwidth));
    } else if (precision != 0) {
        spec.len = @intCast(externs.sprintf(&spec.text, "%%.%d", precision));
    } else {
        _ = externs.strcpy(&spec.text, "%");
        spec.len = 1;
    }
    spec.conversion = s[index.* + 1];
    assert(spec.len < spec.text.len);
    _ = externs.strcat(&spec.text, switch (spec.conversion) {
        'd' => "d",
        's' => "s",
        'f' => "f",
        else => "",
    });
    return spec;
}

/// Writes one argument through one specifier; false when the conversion is not
/// one the C knows, in which case the caller prints the `%` as text.
fn write_specifier(
    ref_p: [*c][*c]Prim,
    tfd: ?*externs.FILE,
    spec: Spec,
    w: [*c]state.ArgLst,
    rv: [*c]Rtype,
    ix: c_int,
) bool {
    assert(w != null);
    assert(spec.len < spec.text.len);
    switch (spec.conversion) {
        'd' => {
            program.eval_prog(ref_p, w.*.e, rv, ix);
            _ = externs.fprintf(tfd, &spec.text, integer_argument(rv));
            return true;
        },
        's' => {
            derive.convert2string(ref_p, w.*.e, rv, ix);
            _ = externs.fprintf(tfd, &spec.text, rv.*.s);
            return true;
        },
        'f' => {
            program.eval_prog(ref_p, w.*.e, rv, ix);
            _ = externs.fprintf(tfd, &spec.text, float_argument(rv));
            return true;
        },
        else => return false,
    }
}

/// The C's `%d` argument: a value as `int`, a string as `atoi`, a token
/// reference as `long` (the C casts it and lets the specifier read it back).
fn integer_argument(rv: [*c]const Rtype) c_long {
    assert(rv != null);
    return switch (rv.*.rtyp) {
        context.VAL => @intCast(guard.to_int(rv.*.val)),
        context.STR => @intCast(externs.atoi(rv.*.s)),
        context.PTR => @intCast(@intFromPtr(rv.*.ptr)),
        else => 0,
    };
}

/// The C's `%f` argument: a `double`, from a value, a string or a reference.
fn float_argument(rv: [*c]const Rtype) f64 {
    assert(rv != null);
    return switch (rv.*.rtyp) {
        context.VAL => @floatCast(rv.*.val),
        context.STR => externs.atof(rv.*.s),
        context.PTR => @floatFromInt(@as(c_long, @intCast(@intFromPtr(rv.*.ptr)))),
        else => 0,
    };
}
