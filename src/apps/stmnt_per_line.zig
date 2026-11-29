// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-stmnt_per_line`: statements per line, by histogram.
//!
//! This is the one auxiliary program with no engine behind it. The C
//! (`src_app/stmnt_per_line.c`, 54 lines) opens each argument as a text file,
//! counts the `;` characters on every line as `fgets` returns it, and prints
//! `statements<TAB>lines<TAB>file:first-line` for every count that occurred.
//!
//! Three differences from `cobra_main` checkers are worth stating:
//!
//!   * It owns its `main`, so it does not run the engine's option loop: an
//!     argument that is not a readable file is skipped, options included.
//!   * Lines are read by the C library's `fgets` into the same 4096-byte
//!     buffer, so a line longer than 4095 bytes is counted in pieces exactly as
//!     the C counted it.
//!   * The C `malloc`s a copy of the file name for each count it records; the
//!     port borrows the argument instead. Nothing writes to `argv`, and the
//!     strings outlive the report, so there is no observable difference and no
//!     allocation at all.
//!
//! A line with 256 or more semicolons trips the C's `assert(cnt < NRMAX)`; the
//! port calls the same `__assert_fail` with the same file, line and function so
//! the message and the SIGABRT status are the reference's.

const std = @import("std");
const assert = std.debug.assert;

/// `NRMAX`: one histogram bucket per statement count, 0–255.
const buckets: usize = 256;
/// `char buf[4096]`: `fgets` stops at 4095 bytes plus the terminator.
const buffer_bytes: usize = 4096;

/// The histogram: how many lines carried `index` semicolons.
var counts: [buckets]c_int = @splat(0);
/// The file each count was first seen in; borrowed from `argv`.
var location: [buckets]?[*:0]const u8 = @splat(null);
/// The line each count was first seen on.
var line_numbers: [buckets]c_int = @splat(0);

extern fn fopen(path: [*c]const u8, mode: [*c]const u8) ?*anyopaque;
extern fn fgets(buffer: [*c]u8, size: c_int, stream: ?*anyopaque) [*c]u8;
extern fn fclose(stream: ?*anyopaque) c_int;
extern fn printf(format: [*c]const u8, ...) c_int;
/// The C library's assertion exit, spelled by the compat seam: `__assert_fail`
/// on ELF, `__assert_rtn` on Darwin, the UCRT's own line on Windows.
const c_assert_fail = @import("zibra_compat").assert_fail;

/// The process entry: one histogram over every readable argument.
pub fn main(init: std.process.Init.Minimal) !void {
    assert(buckets == 256);
    assert(init.args.vector.len >= 1);
    const argv = process_argv(init.args);
    var index: usize = 1;
    while (index < init.args.vector.len) : (index += 1) read_file(argv[index]);
    report();
}

/// The process's own `argv`; see `apps_entry.zig` for why it is not copied.
fn process_argv(args: std.process.Args) [*c][*c]u8 {
    const vector = args.vector;
    if (@TypeOf(vector) != []const [*:0]const u8) {
        @compileError("stmnt_per_line needs a POSIX argv; Windows runs the translated unit");
    }
    assert(vector.len >= 1);
    const raw: [*]const ?[*:0]const u8 = @ptrCast(vector.ptr);
    assert(raw[vector.len] == null);
    return @ptrCast(@constCast(vector.ptr));
}

/// One argument: open it, count the semicolons of every line, close it.
fn read_file(path: [*c]const u8) void {
    assert(path != null);
    assert(buckets == 256);
    const handle = fopen(path, "r") orelse return;
    var buffer: [buffer_bytes]u8 = undefined;
    var line: c_int = 0;
    while (fgets(&buffer, @intCast(buffer.len), handle) != null) {
        line += 1;
        record(semicolons(&buffer), path, line);
    }
    _ = fclose(handle);
}

/// `while (*p) if (*p++ == ';') cnt++` over the line `fgets` just read.
fn semicolons(buffer: []const u8) usize {
    assert(buffer.len == buffer_bytes);
    assert(@sizeOf(u8) == 1);
    const text = std.mem.sliceTo(buffer, 0);
    var total: usize = 0;
    for (text) |byte| {
        if (byte == ';') total += 1;
    }
    return total;
}

/// `assert(cnt < NRMAX); counts[cnt]++; …` for one line.
fn record(count: usize, path: [*c]const u8, line: c_int) void {
    assert(path != null);
    assert(line >= 1);
    if (count >= buckets) {
        // The C's assert, with its own expression, file, line and function.
        c_assert_fail("cnt < NRMAX", "reference/upstream/src_app/stmnt_per_line.c", 37, "main");
    }
    const slot: usize = count;
    assert(slot < buckets);
    counts[slot] += 1;
    if (location[slot] == null) {
        location[slot] = @ptrCast(path);
        line_numbers[slot] = line;
    }
}

/// `for (i = 0; i < NRMAX; i++) if (counts[i]) printf(…)`.
fn report() void {
    assert(counts.len == buckets);
    assert(location.len == buckets);
    var slot: usize = 0;
    while (slot < buckets) : (slot += 1) {
        if (counts[slot] == 0) continue;
        const name = location[slot] orelse @panic("stmnt_per_line: count without a file");
        _ = printf("%d\t%d\t%s:%d\n", @as(c_int, @intCast(slot)), counts[slot], name, //
            @as(c_int, line_numbers[slot]));
    }
}
