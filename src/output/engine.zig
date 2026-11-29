// SPDX-License-Identifier: Apache-2.0

//! The C ABI and engine symbols the JSON output unit needs.
//!
//! `cobra_json.c` is a leaf of the translated engine: it reads tokens, match
//! records and named sets, and it writes through libc's `FILE` interface.  The
//! hand-written replacement keeps the same C symbols, so this module restates
//! the handful of records and globals the C file used.  Nothing here is
//! exported; the exported seam lives in `state.zig` and the four unit modules.
//!
//! The token, match, bound and named records are owned by `src/pattern/abi.zig`
//! so the pattern units and this unit cannot drift apart.  `Files` is the one
//! record the pattern units never needed, and it is added there rather than
//! copied here.
//!
//! The C source is the authority for every type and name below.  The pointer
//! fields are `[*c]` where the C hands us a raw pointer, because the original
//! code deliberately dereferences null in a few places (documented in the
//! module that reproduces each one).

const std = @import("std");
const c_stdio = @import("zibra_compat").stdio;
const assert = std.debug.assert;

/// The ABI records are owned by the pattern module and re-exported from its
/// root, so this unit and the pattern units cannot disagree about the layout.
pub const abi = @import("zibra_pattern").abi;

/// The C `FILE` the generated prelude translates as a one-byte extern struct.
/// The unit only passes pointers back to libc; it never inspects the struct,
/// and the C source never does either.  The one-byte body keeps `[*c]FILE`
/// legal without claiming a layout the unit does not read.
pub const FILE = extern struct {
    __x: u8,
};

/// The C records used by the output unit.  `prim` is the token type; the
/// global variable of the same name is declared below and is referred to as
/// `engine.prim`.
pub const Files = abi.files;
pub const Prim = abi.prim;
pub const Bound = abi.bound;
pub const Match = abi.match;
pub const Named = abi.named;

// The C library surface.  The generated unit declares the same functions with
// the same calling convention; the linker resolves them to libc.
pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn fprintf(stream: [*c]FILE, format: [*c]const u8, ...) c_int;
pub extern fn sprintf(target: [*c]u8, format: [*c]const u8, ...) c_int;
pub extern fn snprintf(target: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
pub extern fn sscanf(source: [*c]const u8, format: [*c]const u8, ...) c_int;
pub extern fn fopen(path: [*c]const u8, mode: [*c]const u8) [*c]FILE;
pub extern fn fclose(stream: [*c]FILE) c_int;
pub extern fn fgets(buffer: [*c]u8, size: c_int, stream: [*c]FILE) [*c]u8;
pub extern fn strcpy(dest: [*c]u8, src: [*c]const u8) [*c]u8;
pub extern fn strncpy(dest: [*c]u8, src: [*c]const u8, n: usize) [*c]u8;
pub extern fn strcat(dest: [*c]u8, src: [*c]const u8) [*c]u8;
pub extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
pub extern fn strlen(text: [*c]const u8) usize;
pub extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
pub extern fn strchr(text: [*c]const u8, needle: c_int) [*c]u8;
pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn isdigit(value: c_int) c_int;
pub extern fn memset(dest: ?*anyopaque, value: c_int, count: usize) ?*anyopaque;

// The engine's own C surface.  These are provided by the translated units and
// by `src/pattern/match.zig`.
pub extern fn findfile(name: [*c]const u8) [*c]Files;
pub extern fn add_pattern(
    tp: [*c]const u8,
    msg: [*c]const u8,
    from: [*c]Prim,
    upto: [*c]Prim,
    ix: c_int,
) void;
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
pub extern fn do_lock(ix: c_int, caller: c_int) void;
pub extern fn do_unlock(ix: c_int, caller: c_int) void;

// Globals owned by other translated units.  The C names are the ABI; the
// generated prelude declares them in the same order.
pub extern var Ncore: c_int;
pub extern var verbose: c_int;
pub extern var gui: c_int;
pub extern var no_display: c_int;
pub extern var no_match: c_int;
pub extern var no_cpp: c_int;
pub extern var scrub: c_int;
pub extern var tgrep: c_int;
pub extern var tcount: c_int;
pub extern var lcount: c_int;
pub extern var prim: [*c]Prim;
pub extern var track_fd: [*c]FILE;
/// The C `stdout`, through the compat seam.
pub fn stdout() [*c]FILE {
    return @ptrCast(c_stdio.stdout());
}
/// The C `stderr`, through the compat seam.
pub fn stderr() [*c]FILE {
    return @ptrCast(c_stdio.stderr());
}

/// Converts a nullable NUL-terminated string to the C pointer type libc's
/// `%s` and `strcmp` want.  Null stays null, exactly as the C passes it.
pub inline fn c_text(text: ?[*:0]u8) [*c]const u8 {
    assert(@sizeOf(@TypeOf(text)) == @sizeOf([*c]const u8));
    assert(@alignOf(@TypeOf(text)) == @alignOf([*c]const u8));
    return if (text) |bytes| @ptrCast(bytes) else null;
}
