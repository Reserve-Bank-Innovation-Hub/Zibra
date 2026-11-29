// SPDX-License-Identifier: Apache-2.0

//! The symbols `find_taint` reaches outside its own three units.
//!
//! `find_taint.h` was the family's interface to the engine: the C library, the
//! heap (`emalloc`, `hmalloc`), the locks, the timers, the JSON writer and the
//! engine's option globals. The three `src_app/find_taint*.c` files could call
//! all of it as ordinary `extern` declarations; the port keeps exactly that
//! shape, in one file, so a module's dependencies are visible in its imports
//! rather than scattered as declarations.
//!
//! Nothing here owns state: every variable is the engine's storage, exported
//! by the patched `cobra_prep` copy or by `cobra_prim`, and every function is
//! the C library or a hand-written engine unit. The only exception is
//! `show_bindings`, which is `find_taint.c`'s own and reaches the port through
//! its patched copy.

const std = @import("std");
const c_stdio = @import("zibra_compat").stdio;
const assert = std.debug.assert;

/// `FILE` as the C library declares it: one opaque byte, exactly the shape the
/// translator gives it, because a C pointer to an opaque type is not indexable.
pub const File = extern struct { opaque_byte: u8 };

/// The C `stdin`, through the compat seam.
pub fn stdin() [*c]File {
    return @ptrCast(c_stdio.stdin());
}
/// The C `stdout`, through the compat seam.
pub fn stdout() [*c]File {
    return @ptrCast(c_stdio.stdout());
}
/// The C `stderr`, through the compat seam.
pub fn stderr() [*c]File {
    return @ptrCast(c_stdio.stderr());
}

pub extern fn fprintf(stream: [*c]File, format: [*c]const u8, ...) c_int;
pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn sprintf(buffer: [*c]u8, format: [*c]const u8, ...) c_int;
pub extern fn sscanf(buffer: [*c]const u8, format: [*c]const u8, ...) c_int;
pub extern fn snprintf(buffer: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
pub extern fn fopen(name: [*c]const u8, mode: [*c]const u8) [*c]File;
pub extern fn fclose(stream: [*c]File) c_int;
pub extern fn fgets(buffer: [*c]u8, size: c_int, stream: [*c]File) [*c]u8;
pub extern fn fgetc(stream: [*c]File) c_int;
pub extern fn fseek(stream: [*c]File, offset: c_long, whence: c_int) c_int;
pub extern fn tmpfile() [*c]File;

pub extern fn strcmp(left: [*c]const u8, right: [*c]const u8) c_int;
pub extern fn strncmp(left: [*c]const u8, right: [*c]const u8, n: usize) c_int;
pub extern fn strlen(text: [*c]const u8) usize;
pub extern fn strcpy(destination: [*c]u8, source: [*c]const u8) [*c]u8;
pub extern fn strcat(destination: [*c]u8, source: [*c]const u8) [*c]u8;
pub extern fn strncat(destination: [*c]u8, source: [*c]const u8, n: usize) [*c]u8;
pub extern fn strchr(text: [*c]const u8, byte: c_int) [*c]u8;
pub extern fn strstr(text: [*c]const u8, needle: [*c]const u8) [*c]u8;
pub extern fn abs(value: c_int) c_int;
pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn isdigit(byte: c_int) c_int;
pub extern fn exit(status: c_int) noreturn;

/// `SEEK_SET`, as `stdio.h` gives it.
pub const seek_set: c_int = 0;
/// `EOF`, as `stdio.h` gives it.
pub const eof: c_int = -1;

pub const pthread_t = usize;
pub extern fn pthread_create(
    thread: *pthread_t,
    attributes: ?*const anyopaque,
    start: *const fn (?*anyopaque) callconv(.c) ?*anyopaque,
    argument: ?*anyopaque,
) c_int;
pub extern fn pthread_join(thread: pthread_t, result: ?*?*anyopaque) c_int;

/// The engine's heap. `emalloc` is the global area, `hmalloc` a worker's.
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
pub extern fn hmalloc(size: usize, worker: c_int, caller: c_int) ?*anyopaque;

/// The engine's one semaphore, held while a worker writes diagnostics.
pub extern fn do_lock(worker: c_int, caller: c_int) void;
pub extern fn do_unlock(worker: c_int, caller: c_int) void;

/// The worker timers (`cobra_heap.c`); they print only with `-runtimes`.
pub extern fn ini_timers() void;
pub extern fn start_timer(worker: c_int) void;
pub extern fn stop_timer(worker: c_int, unused: c_int, label: [*c]const u8) void;

/// The JSON writer (`cobra_json.c`).
pub extern fn json_match(
    setname: [*c]const u8,
    te: [*c]const u8,
    message: [*c]const u8, //
    from: [*c]const Prim,
    upto: [*c]const Prim,
    first: c_int,
) void;

/// `show_bindings` is `find_taint.c`'s; this is the patched copy's export.
pub extern fn show_bindings(
    tag: [*c]const u8,
    left: [*c]const Prim,
    right: [*c]const Prim,
    worker: c_int,
) void;

/// The engine's globals the family reads and writes.
pub extern var Ncore: c_int;
pub extern var verbose: c_int;
pub extern var json_format: c_int;
pub extern var json_plus: c_int;
pub extern var json_msg: [1024]u8;
pub extern var no_display: c_int;
pub extern var no_match: c_int;
pub extern var backend: [*c]u8;
pub extern var p_debug: c_int;
pub extern var cplusplus: c_int;
/// `cobra_links.c`'s trace stream: the C set it to `stdout` and never used it.
pub extern var track_fd: ?*anyopaque;

/// `struct TokRange` and the per-worker windows `set_multi` fills.
pub const TokRange = extern struct {
    seq: c_int,
    param: c_int,
    from: [*c]Prim,
    upto: [*c]Prim,
};
pub extern var tokrange: [*c][*c]TokRange;
pub extern var t_id: [*c]pthread_t;
/// The last token of the list and the number of tokens in it.
pub extern var plst: [*c]Prim;
pub extern var count: c_int;
/// `$C_BASE`: the rules directory the taint configuration is derived from.
pub extern var C_BASE: [*c]u8;

/// The cursor's own unit: `prim`, `plst`, `count` and the token.
pub const token = @import("zibra_checkers").token;
pub const Prim = token.Prim;

/// The C's `Prim *` as this port passes it: possibly null, like the C's.
pub fn prim_of(value: [*c]const Prim) ?*const Prim {
    assert(@sizeOf([*c]const Prim) == @sizeOf(usize));
    assert(@sizeOf(?*const Prim) == @sizeOf(usize));
    return @ptrCast(value);
}

/// A C `TokRange *` as an optional Zig pointer; null stays null.
pub fn ptr_range(value: [*c]TokRange) ?*TokRange {
    assert(@sizeOf([*c]TokRange) == 8);
    assert(@sizeOf(?*TokRange) == 8);
    return @ptrCast(value);
}

/// A writable C `Prim *` as an optional Zig pointer; null stays null.
pub fn ptr(value: [*c]Prim) ?*Prim {
    assert(@sizeOf([*c]Prim) == @sizeOf(?*Prim));
    assert(@sizeOf(?*Prim) == 8);
    return @ptrCast(value);
}
