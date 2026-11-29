// SPDX-License-Identifier: Apache-2.0

//! The engine state the lexer stands in: Cobra's per-worker `Pre` record, the
//! globals and the callbacks `cobra_lex.c` used, and nothing else.
//!
//! `cobra_lex.c` is not a self-contained unit. Every character it reads lands
//! in `Pre.lex_in`; every token it recognises is formatted into
//! `Pre.lex_out`/`Pre.lex_yytext` and handed to `process_line`
//! (`cobra_prim.c`), which builds the `Prim` records; the file name and line
//! number in `Pre` are the location every later diagnostic prints; and the
//! language it is in comes from globals the command line sets. A hand-written
//! replacement therefore has to speak that ABI exactly, and this file is where
//! the ABI is declared once.
//!
//! Why a mirrored struct instead of an import: a Zig file may belong to one
//! module only, so `src/lex/` cannot import the generated `cobra_prep.zig`
//! (it is part of the executable's module) without either duplicating the file
//! into two modules or making the generated tree a dependency of the rewritten
//! one. The mirror is the same choice `src/pattern/abi.zig` made for `Prim` and
//! `node`: the layout is written down once, with the C as the authority, and the
//! `comptime` block below pins every size and offset that can be pinned without
//! the C compiler.
//!
//! The lexer owns no state of its own. Bytes read, pushback, the text buffer,
//! the output buffer and the preprocessing flags all live in `Pre`, exactly as
//! in the C, so a rewritten `c_lex` and the retained `process_line` share one
//! record and one lifetime. Nothing here allocates.
//!
//! Callbacks are `extern`: `process_line`, `basic_prim`, `remember`,
//! `sanitycheck` and `seenbefore` are the preprocessor (`cobra_prim.c`) and
//! `cobra_prep.c` entry points the C lexer calls, and `hmalloc`/`emalloc` are
//! Cobra's heap. They are called exactly where the C calls them, so heap
//! accounting in `-vv` output stays comparable, and the diagnostics go through
//! libc's `printf`/`fprintf` so a redirected run interleaves as it always did.

const std = @import("std");
const c_stdio = @import("zibra_compat").stdio;
const assert = std.debug.assert;

/// Longest token text the engine keeps, C's `MAXYYTEXT` (`cobra_fe.h`). The
/// rewrite's own limit for the same buffer is `constants.token_text_max`; the
/// tests assert the two agree, because this module is the one the engine links
/// and `src/constants.zig` belongs to another module.
pub const text_max: usize = 2048;

/// Bytes read per `read` call, C's `NIN` (`cobra_pre.h`).
pub const input_max: usize = 8192;

/// Bytes of one formatted output line, C's `NOUT` (`cobra_pre.h`).
pub const output_max: usize = 4096;

/// Bracket families a nesting level is kept for, C's `BRACKET_b + 1`.
pub const operator_count: usize = 3;

/// Opener-stack height per family, C's `NDEPTH`; `constants.nesting_depth_max`
/// is the rewrite's name for the same number, and the tests bind them.
pub const depth_max: usize = 256;

/// Files recorded per worker, C's `NHASH`.
pub const file_hash_max: usize = 256;

/// Typedefs recorded per worker, C's `NAHASH`.
pub const typedef_hash_max: usize = 512;

/// Pushback depth, C's `char lex_pback[8]`; the C asserts `< 8` after storing.
pub const pushback_max: usize = 8;

/// The C's `EOF` as an `int`: what `nextchar` returns when the input is spent.
pub const eof: c_int = -1;

/// One `#if`/`#ifdef`/`#ifndef` level of the opener stack, C `struct Triple`.
/// Kept because `Pre.triples` is a pointer to this chain and the C recycles
/// the records through one free list.
pub const Triple = extern struct {
    lex_bracket: c_short,
    lex_curly: c_short,
    lex_roundb: c_short,
    next: ?*Triple,
};

/// One worker's lexical state, C `struct Pre` (`cobra_pre.h`), field for field.
pub const Pre = extern struct {
    /// Source file name; owned by the caller, replaced by `directive.set_line`
    /// through `hmalloc` exactly where the C copies it.
    lex_fname: [*c]u8,
    /// Token text under construction.
    lex_yytext: [text_max]u8,
    /// Last opener of each family at each level; `cobra_prim.c` maintains it.
    lex_range: [operator_count][depth_max][*c]u8,
    lex_last: [*c]u8,
    lex_plst: [*c]u8,
    lex_prim: [*c]u8,
    /// `#if` nesting restored at `#else`/`#endif`.
    triples: [*c]Triple,
    /// Files recorded for the preprocessor, by name hash.
    lex_files: [file_hash_max][*c]u8,
    /// Typedefs, by name hash; unused here, part of the layout.
    lex_tps: [typedef_hash_max][*c]u8,
    /// Descriptor the current file is read from.
    lex_yyin: c_int,
    /// Next unread byte in `lex_in`.
    lex_put: c_int,
    /// Bytes valid in `lex_in`; zero or less means end of input.
    lex_got: c_int,
    /// Tokens handed out for this worker.
    lex_count: c_int,
    /// 1-based current line.
    lex_lineno: c_int,
    /// One read buffer of source bytes.
    lex_in: [input_max]u8,
    /// One formatted line for `process_line`/`line`.
    lex_out: [output_max]u8,
    /// Which preprocessor markers (`1`..`4`) the current `#` line carried.
    lex_cpp: [8]u8,
    /// Pushed-back characters, last in first out.
    lex_pback: [8]u8,
    /// Pushback entries in use, 0..7.
    lex_pcnt: u8,
    /// Nonzero when the current file was already read.
    lex_dontcare: u8,
    /// 0 outside a directive, 1 after `#`, 2 after a directive name.
    lex_preprocessing: u8,
    /// Bracket nesting, reset by `process` between files.
    lex_bracket: c_short,
    lex_curly: c_short,
    lex_roundb: c_short,
};

comptime {
    // The C header's numbers, restated so a typo cannot slip through.
    assert(text_max == 2048);
    assert(depth_max == 256);
    assert(pushback_max == 8);
    assert(input_max > text_max);
    assert(output_max > text_max);
    assert(operator_count == 3);
    // A `Pre` pointer is what the engine's `pre` global holds; the record must
    // at least hold its own text and output buffers.
    assert(@sizeOf(Pre) >= text_max + output_max + input_max);
    assert(@offsetOf(Pre, "lex_yytext") == @sizeOf([*c]u8));
    assert(@alignOf(Pre) >= @alignOf(usize));
    assert(@sizeOf(Triple) >= 3 * @sizeOf(c_short));
    assert(report_max > text_max);
}

/// The worker table, `Pre *pre` in the C. Owned by `cobra_prim.c`.
pub extern var pre: [*c]Pre;
/// Workers in this run, `Ncore` in the C.
pub extern var Ncore: c_int;
/// Verbosity, `verbose` in the C: 1+ enables diagnostics.
pub extern var verbose: c_int;
/// Preprocessing off (`-nocpp` and its relatives).
pub extern var no_cpp: c_int;
/// Preprocessing reported on every file, `-allheaders`.
pub extern var all_headers: c_int;
/// Text-mode token dump, `Ctok` in the C.
pub extern var Ctok: c_int;
/// End-of-line tokens for every language, `-eol`.
pub extern var eol: c_int;
/// Parse `#` lines instead of running the preprocessor, `-macros`.
pub extern var parse_macros: c_int;
/// Document mode, `-html`: `/` is not a comment opener.
pub extern var html: c_int;
// The engine's standard streams; diagnostics go to `stderr` (unbuffered) and
// the text-mode dump to `stdout`, so a redirected run interleaves as it did.
/// The C `stdout`, through the compat seam.
pub fn stdout() ?*anyopaque {
    return c_stdio.stdout();
}
/// The C `stderr`, through the compat seam.
pub fn stderr() ?*anyopaque {
    return c_stdio.stderr();
}

/// The source of bytes: the C calls `read` directly in `nextchar`.
pub extern fn read(fd: c_int, buffer: [*]u8, count: usize) isize;
/// Builds the token record for one formatted line, `cobra_prim.c`.
pub extern fn process_line(buffer: [*c]u8, cid: c_int) void;
/// Builds a token record from raw text, `cobra_prim.c`; used by `t_lex`.
pub extern fn basic_prim(text: [*c]const u8, cid: c_int) void;
/// Records a completed file for the preprocessor, `cobra_prim.c`.
pub extern fn remember(name: [*c]const u8, imbalance: c_int, cid: c_int) void;
/// Clears bracket nesting at the end of a file, returns the imbalance bits.
pub extern fn sanitycheck(cid: c_int) c_int;
/// The `Files` record for a name, or null; `partial` matches a prefix.
pub extern fn seenbefore(name: [*c]const u8, partial: c_int) [*c]u8;
/// Cobra's worker heap; never returns null (it exits on exhaustion).
pub extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;
/// Cobra's global heap; never returns null.
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
/// C stdio. Diagnostics are formatted here and written with `fputs`, which
/// puts the same bytes in the same stream buffer as the C's `fprintf` and
/// keeps this module free of a variadic declaration.
pub extern fn fputs(text: [*c]const u8, stream: ?*anyopaque) c_int;

/// Writes one diagnostic to `stream`, bounded by `report_max` bytes.
pub fn report(stream: ?*anyopaque, comptime format: []const u8, args: anytype) void {
    assert(stream != null);
    var buffer: [report_max]u8 = undefined;
    const text = std.fmt.bufPrint(buffer[0 .. report_max - 1], format, args) catch blk: {
        buffer[report_max - 1] = 0;
        break :blk buffer[0 .. report_max - 1];
    };
    buffer[text.len] = 0;
    _ = fputs(@ptrCast(&buffer[0]), stream);
    assert(text.len < report_max);
}

/// Longest diagnostic this module formats.
pub const report_max: usize = 4096;

/// The state of worker `cid`.
pub fn at(cid: c_int) *Pre {
    assert(cid >= 0);
    assert(cid < Ncore);
    const worker: usize = @intCast(cid);
    assert(pre != null);
    const table: [*]Pre = @ptrCast(pre);
    return &table[worker];
}

/// True when the engine was started with the flag its map row names. The row
/// carries the engine's own symbol name, so this module never spells a
/// language: `src/lang/engine_map.zig` decides which flags exist.
pub inline fn selector_is_set(comptime selector: []const u8) bool {
    assert(selector.len > 0);
    assert(selector.len <= 64 * 1024);
    const flag = @extern(*const c_int, .{ .name = selector });
    return flag.* != 0;
}

/// A NUL-terminated C string for a Zig literal, for the `extern` calls.
pub fn c_string(comptime text: [:0]const u8) [*c]const u8 {
    assert(text.len < 1024);
    assert(text[text.len] == 0);
    return text.ptr;
}

test "engine: the mirrored record has the C's shape" {
    // Field order and the offsets that follow from it, computed from the C
    // declaration in `cobra_pre.h` so a reordering fails the build.
    try std.testing.expectEqual(@as(usize, 0), @offsetOf(Pre, "lex_fname"));
    try std.testing.expectEqual(@sizeOf([*c]u8), @offsetOf(Pre, "lex_yytext"));
    try std.testing.expectEqual(
        @sizeOf([*c]u8) + text_max,
        @offsetOf(Pre, "lex_range"),
    );
    try std.testing.expectEqual(
        @sizeOf([*c]u8) + text_max + operator_count * depth_max * @sizeOf([*c]u8),
        @offsetOf(Pre, "lex_last"),
    );
    // The three nesting counters close the record, padded to its alignment.
    const tail = @offsetOf(Pre, "lex_bracket");
    const unpadded = tail + 3 * @sizeOf(c_short);
    try std.testing.expectEqual(
        std.mem.alignForward(usize, unpadded, @alignOf(Pre)),
        @sizeOf(Pre),
    );
    try std.testing.expectEqual(
        @offsetOf(Pre, "lex_preprocessing") + 2,
        tail,
    );
}
