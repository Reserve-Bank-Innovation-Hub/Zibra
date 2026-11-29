// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-rand`: the `parallel_sort` rule example.
//!
//! `reference/upstream/rules/version5/parallel_sort/rand.c` (20 lines) is a
//! Cobra rule *example*, not a Cobra program: no `cobra_main`, no token list,
//! no source file. It seeds the C library's generator from the wall clock and
//! prints `rand() % mod` `nr` times, which is what the version5 sort rules use
//! to build their inputs. The faithful port is therefore (a) a Zig program with
//! the same observable behaviour, not (b) a program that drives the engine:
//! nothing the engine does is printed, and the *sequence* is the C library's
//! own, so `srand`/`rand`/`atoi`/`time`/`printf` stay the C library's calls.
//! The differential suite's fixed-clock fixture (`src/testing/fixed_clock.zig`)
//! overrides `time` for both this program and the pinned C build, which is only
//! meaningful while both ask the C library for the clock.
//!
//! The C's `void main` leaves the exit status as whatever the last call left in
//! the return register; on x86-64 that is the last `printf`'s count (255 when
//! the writes fail) or, when the loop does not run, the low byte of `time(0)`.
//! The port states that value instead of inheriting a register, so the status
//! is the reference's whatever the compiler does (see `docs/examples.md`).
//!
//! One path is spelled differently on purpose: the C's `idiv` raises SIGFPE
//! when `mod` is zero, and the port raises SIGFPE at the same point instead of
//! Zig's checked-arithmetic panic. A `rand()` result of `INT_MIN` with
//! `mod == -1` would trap in the C too; it cannot occur, `rand()` is never
//! negative.

const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");
/// The C streams: the UCRT has no `stderr` object, so the name is the seam's.
const stdio = @import("zibra_compat").stdio;

/// The C program dies by the default action of SIGFPE; Zig's own handler would
/// print a stack trace first and abort (134 instead of the C's 136), so it is
/// turned off, exactly as `apps_entry.zig` turns it off for SIGSEGV.
pub const std_options: std.Options = .{ .enable_segfault_handler = false };

/// `argc != 3` prints this on stderr and exits 1, as the C does.
const usage = "usage: rand nr mod\n";

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn atoi(text: [*:0]const u8) c_int;
extern fn rand() c_int;
extern fn srand(seed: c_uint) void;
extern fn time(result: ?*c_long) c_long;
extern fn exit(status: c_int) noreturn;

/// The C's `main`: two decimal arguments, one number per line, on stdout.
///
/// `argv` is read through the portable iterator, because the Windows vector is
/// UTF-16; on POSIX it hands back the process's own bytes without a copy, which
/// is what `atoi` reads.
pub fn main(init: std.process.Init.Minimal) u8 {
    assert(@sizeOf(c_int) == 4);
    assert(init.args.vector.len >= 1);
    var arguments = std.process.Args.Iterator.initAllocator(init.args, //
        std.heap.c_allocator) catch usage_exit();
    defer arguments.deinit();
    // `argc != 3` is: a program name, exactly two arguments, nothing after.
    _ = arguments.next() orelse usage_exit();
    const count_text = arguments.next() orelse usage_exit();
    const modulus_text = arguments.next() orelse usage_exit();
    if (arguments.next() != null) usage_exit();
    const count = atoi(count_text.ptr);
    const modulus = atoi(modulus_text.ptr);

    const clock = time(null);
    srand(@truncate(@as(c_ulong, @bitCast(clock))));
    // The C's standing return value after `srand` is `time`'s, so a run that
    // prints nothing exits with its low byte; see the header.
    var status: u8 = @truncate(@as(c_ulong, @bitCast(clock)));
    var index: c_int = 0;
    while (index < count) : (index += 1) {
        status = print_number(modulus);
    }
    return status;
}

/// `printf("%d\n", rand() % mod)`, and its return count as the C leaves it.
fn print_number(modulus: c_int) u8 {
    assert(@sizeOf(c_uint) == @sizeOf(c_int));
    const value = rand();
    // `rand()` is `[0, RAND_MAX]`; a negative value would make `idiv` differ.
    assert(value >= 0);
    const printed = printf("%d\n", remainder(value, modulus));
    // A `c_int` and a newline is 2 to 12 bytes; a failed write answers -1.
    assert(printed == -1 or (printed >= 2 and printed <= 12));
    return @truncate(@as(c_uint, @bitCast(printed)));
}

/// `rand() % mod`: the C's truncating remainder, and its zero-divisor trap.
fn remainder(value: c_int, modulus: c_int) c_int {
    assert(value >= 0);
    // `rand() % 0` is the C's `idiv` on a zero divisor: SIGFPE, not a panic.
    if (modulus == 0) divide_by_zero();
    const result = @rem(value, modulus);
    // The remainder takes the dividend's sign and is smaller than the divisor.
    assert(result >= 0);
    if (modulus != std.math.minInt(c_int)) assert(result < @abs(modulus));
    return result;
}

/// The C's `idiv` raises SIGFPE on a zero divisor; Zig would panic instead.
fn divide_by_zero() noreturn {
    assert(@sizeOf(c_int) == 4);
    if (comptime builtin.os.tag == .windows) {
        // No POSIX signals: the UCRT reports the same fault as an exception,
        // and an abort is the closest an unexecuted target can be held to.
        std.process.abort();
    }
    std.posix.raise(std.posix.SIG.FPE) catch {};
    // A process that ignores SIGFPE would have divided in the C; the port ends
    // here rather than print a number the C never printed.
    std.process.abort();
}

/// The C's `fprintf(stderr, "usage: rand nr mod\n"); exit(1);`.
fn usage_exit() noreturn {
    assert(usage.len > 0);
    // The C's message ends on a newline; the status line is unstyled after it.
    assert(usage[usage.len - 1] == '\n');
    _ = fprintf(stdio.stderr(), usage);
    exit(1);
}
