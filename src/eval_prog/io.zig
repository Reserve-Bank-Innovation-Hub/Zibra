// SPDX-License-Identifier: Apache-2.0

//! `open`, `close`, `unlink`, `exec`, `puts` and `gets`: the file and process
//! actions of `eval_prog`.
//!
//! `puts` redirects the evaluator's print target (`track_fd`) to the file
//! variable while it writes and restores it afterwards; it holds the worker's
//! print lock for that whole window, as the C did.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const state = @import("state.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const arith = @import("arith.zig");
const calls = @import("calls.zig");
const derive = @import("derive.zig");
const strings = @import("strings.zig");
const vars = @import("vars.zig");
const print = @import("print.zig");
const program = @import("program.zig");
const statements = @import("statements.zig");
const debug = @import("debug.zig");
const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// `open`, `close`, `unlink`, `exec`, `puts` and `gets`.
pub fn io(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.OPEN => open(d),
        context.CLOSE => close(d),
        context.UNLINK => {
            if (q.*.lft == null) {
                _ = externs.fprintf(externs.stderr(), "error: arg to 'unlink' missing\n");
                statements.fail(d);
                return true;
            }
            program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
            if (d.rv.*.rtyp != context.STR) {
                _ = externs.fprintf(externs.stderr(), "error: arg to 'unlink' must be a string\n");
                statements.fail(d);
                return true;
            }
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = @floatFromInt(externs.unlink(d.rv.*.s));
        },
        context.EXEC => {
            if (q.*.lft == null) {
                _ = externs.fprintf(externs.stderr(), "error: arg to 'exec' missing\n");
                statements.fail(d);
                return true;
            }
            program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
            if (d.rv.*.rtyp != context.STR) {
                _ = externs.fprintf(externs.stderr(), "error: arg to 'exec' must be a string\n");
                statements.fail(d);
                return true;
            }
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = @floatFromInt(externs.system(d.rv.*.s));
            if (d.rv.*.val < 0) {
                _ = externs.fprintf(externs.stderr(), "error: exec '%s' failed\n", d.rv.*.s);
                statements.fail(d);
                return true;
            }
        },
        context.PUTS => puts(d),
        context.GETS => gets(d),
        else => return false,
    }
    return true;
}
/// `open "file" "r"` — the file pointer lands in `rv->ptr`.
fn open(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    if (q.*.lft == null or q.*.rgt == null) {
        _ = externs.fprintf(externs.stderr(), "error: missing arg to open\n");
        statements.fail(d);
        return;
    }
    var name: [*c]u8 = undefined;
    if (q.*.rgt.*.typ != context.STRING) {
        program.eval_prog(d.ref_p, q.*.rgt, d.rv, d.ix);
        if (d.rv.*.rtyp != context.STR) {
            _ = externs.fprintf(externs.stderr(), "error: args to 'open' should be strings\n");
            statements.fail(d);
            return;
        }
        name = d.rv.*.s;
    } else {
        name = q.*.rgt.*.s;
    }
    const mode = q.*.lft.*.s;
    const ok = q.*.lft.*.typ == context.NAME or q.*.lft.*.typ == context.STRING;
    if (!ok or !is_open_mode(mode)) {
        guard.warn("error: the second arg to 'open' should be r, w, or a\n", .{});
        statements.fail(d);
        return;
    }
    d.rv.*.rtyp = context.PTR;
    d.rv.*.ptr = @ptrCast(@alignCast(externs.fopen(name, mode)));
    if (d.rv.*.ptr == null) {
        _ = externs.fprintf(externs.stderr(), "error: 'open %s %s' failed\n", name, mode);
        statements.fail(d);
    }
}
/// The three open modes the C accepts.
fn is_open_mode(mode: [*c]const u8) bool {
    assert(mode != null);
    return externs.strcmp(mode, "r") == 0 or externs.strcmp(mode, "w") == 0 or
        externs.strcmp(mode, "a") == 0;
}
/// `close name` — the file descriptor must be a variable.
fn close(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    if (q.*.rgt == null or q.*.rgt.*.typ != context.NAME) {
        _ = externs.fprintf(externs.stderr(), "error: arg to 'close' must be a varname\n");
        statements.fail(d);
        return;
    }
    const vn = vars.get_var(d.ref_p, q.*.rgt, d.rv, d.ix);
    if (!guard.check(vn != null, "close", "vn != NULL", q.*.rgt, d.rv, d.ix)) return;
    d.rv.*.rtyp = context.VAL;
    d.rv.*.val = @floatFromInt(externs.fclose(@ptrCast(vn.*.pm)));
    if (d.rv.*.val != 0) {
        _ = externs.fprintf(externs.stderr(), "error: close %s failed\n", q.*.rgt.*.s);
        statements.fail(d);
    }
}
/// `puts fd args...` — redirect the print target to the file variable.
fn puts(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    if (q.*.rgt == null or q.*.lft == null or q.*.rgt.*.typ != context.NAME) {
        _ = externs.fprintf(externs.stderr(), "error: bad syntax 'puts' command\n");
        statements.fail(d);
        return;
    }
    const vn = vars.get_var(d.ref_p, q.*.rgt, d.rv, ix);
    if (vn == null or vn.*.rtyp != context.PTR) {
        _ = externs.fprintf(externs.stderr(), "error: puts bad file descriptor\n");
        statements.fail(d);
        return;
    }
    if (!guard.check(
        context.has_lock[@intCast(ix)] == 0,
        "puts",
        "has_lock[ix] == 0",
        q,
        d.rv,
        ix,
    )) return;
    externs.lock_print(ix);
    context.has_lock[@intCast(ix)] = context.PUTS;
    const saved = externs.track_fd;
    externs.track_fd = @ptrCast(vn.*.pm);
    if (print.format_string(q.*.lft) != 0) {
        print.print_format(d.ref_p, q.*.lft, d.rv, ix);
    } else {
        print.print_args(d.ref_p, q.*.lft, d.rv, ix);
    }
    externs.track_fd = saved;
    context.has_lock[@intCast(ix)] = 0;
    externs.unlock_print(ix);
}
/// `gets name fd` — one line from the file into the variable's string.
fn gets(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    if (q.*.rgt == null or q.*.lft == null or q.*.rgt.*.typ != context.NAME or
        q.*.lft.*.typ != context.NAME)
    {
        _ = externs.fprintf(externs.stderr(), "error: bad syntax 'gets' command\n");
        statements.fail(d);
        return;
    }
    const vn1 = vars.get_var(d.ref_p, q.*.rgt, d.rv, d.ix);
    if (!guard.check(vn1 != null, "gets", "vn1 != NULL", q.*.rgt, d.rv, d.ix)) return;
    const vn2 = vars.get_var(d.ref_p, q.*.lft, d.rv, d.ix);
    if (!guard.check(vn2 != null, "gets", "vn2 != NULL", q.*.lft, d.rv, d.ix)) return;
    vn2.*.s = gets_line(d.ix, @ptrCast(vn1.*.pm));
    vn2.*.rtyp = context.STR;
    d.rv.*.rtyp = context.VAL;
    d.rv.*.val = 0;
}
/// The line `gets` reads: one 512-byte read, then the variable's string.
///
/// The C writes `fgets` straight into a freshly allocated 512-byte buffer for
/// the variable, and allocates one whenever the variable's current string is
/// shorter than 512 characters — that is, on every call. A program that
/// retries `gets` in a loop therefore grows the heap by 512 bytes per attempt;
/// the shipped `sieve1` waits for its channel this way and only survives
/// because the C's spin is slow enough to see the input first.
///
/// This version reads into a stack buffer and stores a string of exactly the
/// line's length. The bytes the variable ends up holding are the same, and so
/// is the 511-character truncation `fgets` applies, but a variable that
/// aliased the previous string keeps it instead of seeing it overwritten (the
/// C could not guarantee that anyway) and a retry loop allocates the line, not
/// the buffer. That keeps `sieve1` inside the heap limit without changing what
/// any program prints.
fn gets_line(ix: c_int, file: ?*externs.FILE) [*c]u8 {
    assert(ix >= 0);
    var scratch: [512]u8 = undefined;
    const line = externs.fgets(&scratch, scratch.len, file);
    if (line == null) return state.dupe("EOF", ix, 144);
    const n = externs.strlen(&scratch);
    assert(n < scratch.len);
    if (n > 0 and (scratch[n - 1] == '\n' or scratch[n - 1] == '\r')) scratch[n - 1] = 0;
    assert(externs.strlen(&scratch) < scratch.len);
    return state.dupe(&scratch, ix, 144);
}
