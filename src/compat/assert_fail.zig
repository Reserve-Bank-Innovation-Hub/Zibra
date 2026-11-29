// SPDX-License-Identifier: Apache-2.0

//! The C library's "assertion failed" exit, named once per target.
//!
//! The pinned C is compiled with `-UNDEBUG`, so every one of its `assert`s is
//! live and its text is part of the observable stderr: the process names the
//! expression, the file, the line and the function, then aborts. The
//! hand-written units reproduce each inherited check with the C's own four
//! values, so a violated expectation prints the reference's message rather than
//! a Zig panic. Each C library spells the entry point differently:
//!
//! * ELF: `__assert_fail(expression, file, line, function)`, which prints
//!   `program: file:line: function: Assertion \`expression' failed.` and aborts.
//! * Darwin: libSystem exports no `__assert_fail`; it has
//!   `__assert_rtn(function, file, line, expression)` — the same four values in
//!   another order — so the Darwin reference's text is still reproduced.
//! * Windows: the UCRT exports neither. The pinned C's `assert` reaches
//!   mingw-w64's `_assert`, which prints `Assertion failed: expression, file
//!   file, line line` on `stderr` and calls `abort()`. The Windows branch below
//!   prints that same line on the same stream and aborts the same way; the
//!   function name has no field in that message, which is why it is dropped.
//!
//! This is the only place the engine names an assertion entry point beyond the
//! declaration the generated copies still carry (they declare it and never call
//! it). No assertion message from a Windows or Darwin binary has been observed:
//! no such binary was run on this host.

const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");
const stdio = @import("stdio.zig");

extern "c" fn abort() noreturn;
extern "c" fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern "c" fn fflush(stream: ?*anyopaque) c_int;

/// ELF's entry point: expression, file, line, function.
extern fn __assert_fail(
    expression: [*c]const u8,
    file: [*c]const u8,
    line: c_uint, //
    function: [*c]const u8,
) noreturn;

/// Darwin's entry point: the same four values, function first.
extern fn __assert_rtn(
    function: [*c]const u8,
    file: [*c]const u8,
    line: c_int, //
    expression: [*c]const u8,
) noreturn;

/// Reports the failed check `expression` at `file`:`line` in `function`, then
/// ends the process the way the C reference does on this target.
pub fn fail(
    expression: [*c]const u8,
    file: [*c]const u8,
    line: c_uint,
    function: [*c]const u8,
) noreturn {
    assert(expression != null and expression[0] != 0);
    assert(file != null and file[0] != 0);
    assert(function != null and function[0] != 0);
    assert(line > 0);
    if (comptime builtin.os.tag == .windows)
        windows_fail(expression, file, line, function)
    else if (comptime builtin.os.tag == .macos)
        darwin_fail(expression, file, line, function)
    else
        elf_fail(expression, file, line, function);
}

/// Glibc's and musl's `__assert_fail`, with the caller's own four values.
fn elf_fail(
    expression: [*c]const u8,
    file: [*c]const u8,
    line: c_uint,
    function: [*c]const u8,
) noreturn {
    assert(expression[0] != 0);
    assert(line > 0);
    __assert_fail(expression, file, line, function);
}

/// libSystem's `__assert_rtn`, which takes the function before the file.
fn darwin_fail(
    expression: [*c]const u8,
    file: [*c]const u8,
    line: c_uint,
    function: [*c]const u8,
) noreturn {
    assert(expression[0] != 0);
    assert(line > 0);
    __assert_rtn(function, file, @intCast(line), expression);
}

/// The UCRT has no assertion entry point, so the reference's own line is
/// printed here: one flushable line on `stderr`, then `abort()`.
fn windows_fail(
    expression: [*c]const u8,
    file: [*c]const u8,
    line: c_uint,
    function: [*c]const u8,
) noreturn {
    assert(expression[0] != 0);
    assert(line > 0);
    _ = function; // UCRT's message names no function.
    const stream = stdio.stderr();
    _ = fprintf(stream, "Assertion failed: %s, file %s, line %d\n", expression, file, @as(
        c_int,
        @intCast(line),
    ));
    _ = fflush(stream);
    abort();
}
