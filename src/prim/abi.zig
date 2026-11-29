// SPDX-License-Identifier: Apache-2.0

//! The C ABI the hand-written preprocessor layer stands on.
//!
//! `cobra_prim.c` turns the preprocessor's output lines into the token chain
//! every later pass walks: one `Prim` per token, one `Files` per source file,
//! and one `Pre` per worker that the builder reads and advances. The logic
//! lives in the other files of `src/prim/`; this one names what they touch,
//! with the defining unit's types, so rewriting one file cannot change a layout
//! another unit reads.
//!
//! The records are borrowed, not redefined: `Prim` and `Files` are
//! `src/pattern/abi.zig`'s (checked against the C offsets there) and `Pre` is
//! `src/lex/engine.zig`'s. The lexer stores the token pointers inside `Pre` as
//! `[*c]u8` because it never dereferences them; the accessors at the bottom of
//! this file are the one place that reinterprets them, each with the record's
//! alignment checked.
//!
//! The engine globals named here belong to other units (`Ncore`, `verbose`, the
//! option flags, the heap, the driver's file and preprocessing calls). They are
//! declared `extern` exactly once in this module so a second definition cannot
//! appear, and they are called where the C called them, including the C's
//! caller ids for `hmalloc`/`emalloc`, so `-MaxMem` accounting is unchanged.
//! The capacities are `limits.zig`'s, the hash is `hash.zig`'s and the two C
//! conversions are `sizes.zig`'s; the names at the end re-export them so a
//! caller imports one file.

const std = @import("std");
const assert = std.debug.assert;

const pattern = @import("zibra_pattern");
const engine = @import("zibra_lex").engine;
const limits = @import("limits.zig");
const hash = @import("hash.zig");
const sizes = @import("sizes.zig");
const strings = @import("text.zig");
const c_stdio = @import("zibra_compat").stdio;

/// `struct Prim` (`cobra_prim.h`): one token of the chain.
pub const Prim = pattern.abi.prim;
/// `struct Files` (`cobra_fe.h`): one source file's token span.
pub const Files = pattern.abi.files;
/// `struct Pre` (`cobra_pre.h`): one worker's lexical state.
pub const Pre = engine.Pre;

pub const hash_max = limits.hash_max;
pub const depth_max = limits.depth_max;
pub const operator_count = limits.operator_count;
pub const curly_index = limits.curly_index;
pub const round_index = limits.round_index;
pub const bracket_index = limits.bracket_index;
pub const bucket_count = limits.bucket_count;
pub const command_max = limits.command_max;
pub const field_max = limits.field_max;
pub const header_prefix = limits.header_prefix;
pub const char_bytes = limits.char_bytes;
pub const no_bucket = limits.no_bucket;

/// C `fhash(s)&(NHASH-1)`.
pub const hash_bucket = hash.bucket_of;
/// C `fhash`.
pub const fhash = hash.fhash;
/// C's `n += (size_t) x` on an `int`.
pub const add_size = sizes.add_size;
/// C's `n -= (size_t) x` on an `int`.
pub const sub_size = sizes.sub_size;
/// C's `(ulong) n`.
pub const as_ulong = sizes.as_ulong;

// --- engine globals owned by other units ----------------------------------

/// Workers in this run, from the command line.
pub extern var Ncore: c_int;
/// Files recorded by `remember`; a diagnostic counter and the `$ARGS` guard.
pub extern var Nfiles: c_int;
/// Verbosity, 1+ enables the preprocessor's own diagnostics.
pub extern var verbose: c_int;
/// `-nocpp` and its relatives: the preprocessor is bypassed.
pub extern var no_cpp: c_int;
/// `-allheaders`: do not skip files under `HEADER`.
pub extern var all_headers: c_int;
/// `-headers off`: drop everything named `.h`.
pub extern var no_headers: c_int;
/// `-nomatch`: suppress the imbalance warnings and the `{}` repair.
pub extern var no_match: c_int;
/// `-terse`: suppress the `{}` repair reports.
pub extern var no_display: c_int;
/// Source came from stdin (no file arguments), so `cobra_bfnm` says `stdin`.
pub extern var read_stdin: c_int;
/// Token text dump (`-tok`): every line is echoed instead of tokenised.
pub extern var Ctok: c_int;
/// `-stream`: `1` recycles tokens, other values keep every record.
pub extern var stream: c_int;
/// `-margin`: how many recent tokens `recycle_token` keeps alive.
pub extern var stream_margin: c_int;

// The layer's diagnostic stream, as `FILE *`.
/// The C `stderr`, through the compat seam.
pub fn stderr() ?*anyopaque {
    return c_stdio.stderr();
}

// --- engine entry points owned by other units ----------------------------

/// The worker heap; never returns null (it reports and exits).
pub extern fn hmalloc(size: usize, cid: c_int, caller: c_int) ?*anyopaque;
/// The global heap; never returns null (it reports and exits).
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
/// The whole engine's `-vv` memory report.
pub extern fn memusage() void;
/// Allocates the per-worker `Pre` table and starts the worker threads.
pub extern fn ini_par() void;
/// Allocates the engine heap (it prints when `verbose > 1`).
pub extern fn ini_heap() void;
/// Resets worker `cid`'s `Pre` record before a rescan.
pub extern fn ini_pre(cid: c_int) void;
/// Reads every worker's file list in parallel.
pub extern fn par_scan() void;
/// Worker `cid`'s `-D`/`-I`/`-U` words, as the C keeps them.
pub extern fn get_preproc(cid: c_int) [*c]u8;
/// Installs worker `cid`'s preprocessing words.
pub extern fn set_preproc(text: [*c]u8, cid: c_int) void;
/// Cuts the `-D`/`-I`/`-U` words off a file line and returns the name.
pub extern fn strip_directives(line: [*c]u8, cid: c_int) [*c]u8;
pub extern fn start_timer(cid: c_int) void;
pub extern fn stop_timer(cid: c_int, print: c_int, tag: [*c]const u8) void;

// --- libc -----------------------------------------------------------------

pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
pub extern fn snprintf(buffer: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
pub extern fn sscanf(source: [*c]const u8, format: [*c]const u8, ...) c_int;
pub extern fn system(command: [*c]const u8) c_int;
pub extern fn memset(block: ?*anyopaque, byte: c_int, count: usize) ?*anyopaque;
pub extern fn strcpy(destination: [*c]u8, source: [*c]const u8) [*c]u8;
pub extern fn strcat(destination: [*c]u8, source: [*c]const u8) [*c]u8;
pub extern fn strrchr(text: [*c]const u8, symbol: c_int) [*c]u8;

// The six primitives the layer runs per token come from `text.zig`, the
// engine's page-safe vector scanners (`tools/libc_scanners_impl.zig`), not
// from the byte-at-a-time libc shims: the cost is measured in `docs/prim.md`.
/// C `strlen`.
pub const strlen = strings.length;
/// C `strcmp`, whose answer every call site compares against 0.
pub const strcmp = strings.compare;
/// C `strncmp`.
pub const strncmp = strings.compare_n;
/// C `strchr`.
pub const strchr = strings.find_byte;
/// C `strstr`.
pub const strstr = strings.find;
/// C `strncpy`, whose zero fill `process_line` and `check_args` rely on.
pub const strncpy = strings.copy;

// --- the C's asserts, its crash, and its string idioms --------------------

/// The C library's assertion exit, spelled by the compat seam: `__assert_fail`
/// on ELF, `__assert_rtn` on Darwin, the UCRT's own line on Windows.
const c_assert_fail = @import("zibra_compat").assert_fail;

/// The C source every `c_assert` below reports, spelled as the C build spells
/// it, so a firing check prints the same line the reference prints.
pub const c_file: [:0]const u8 = "reference/upstream/src/cobra_prim.c";

/// C's `assert(expression)` at `line` in `function`.
///
/// The C units are compiled with `-UNDEBUG`, so its asserts are live and their
/// text is part of stderr: the process aborts with `SIGABRT` after printing
/// `file:line: function: Assertion \`expression' failed.`. Every assert this
/// unit inherited from the C is spelled with its own position, so a violated
/// expectation produces the reference's bytes rather than a Zig panic.
pub fn c_assert(
    condition: bool,
    comptime expression: [:0]const u8,
    comptime line: c_uint,
    comptime function: [:0]const u8,
) void {
    assert(expression.len > 0);
    assert(line > 0);
    if (condition) return;
    assert(function.len > 0);
    c_assert_fail(expression.ptr, c_file.ptr, line, function.ptr);
}

/// `SIGSEGV` as `signal.h` gives it.
const sigsegv: c_int = 11;

extern fn raise(signal: c_int) c_int;

/// Ends the process the way the C's read through a null pointer does.
///
/// A few C expressions dereference a link without testing it (`cobra_range`'s
/// last token, `fix_imbalance`'s token chain). Reproducing the crash as the
/// same signal keeps the exit status comparable where a Zig panic's would not
/// be.
pub fn die_like_c() noreturn {
    assert(sigsegv == 11);
    _ = raise(sigsegv);
    assert(sigsegv > 0);
    @panic("SIGSEGV did not terminate the process");
}

/// A writable view of the empty string, the C's `""` stored into a `char *`.
pub fn empty_string() [*c]u8 {
    assert(@sizeOf(u8) == 1);
    return @constCast("");
}

/// True when `text` starts with `prefix`, as the C's `strncmp` decides it.
pub fn starts_with(text: [*c]const u8, comptime prefix: []const u8) bool {
    assert(prefix.len > 0);
    assert(prefix.len < 64);
    return strncmp(text, prefix.ptr, prefix.len) == 0;
}

/// C equality of two NUL-terminated strings.
pub fn same(left: [*c]const u8, right: [*c]const u8) bool {
    assert(left != null);
    assert(right != null);
    return strcmp(left, right) == 0;
}

/// A token's text as a C string. The C stores `""` for a token with no text;
/// a null field is read as that same empty string rather than a crash.
pub fn text_of(token: *const Prim) [*c]const u8 {
    assert(@offsetOf(Prim, "txt") == 16);
    return token.txt orelse empty_string();
}

/// A token's class as a C string, with the same empty-string rule.
pub fn typ_of(token: *const Prim) [*c]const u8 {
    assert(@offsetOf(Prim, "typ") == 8);
    return token.typ orelse empty_string();
}

// --- the worker record's token fields -------------------------------------

/// Worker `cid`'s record, the C's `Px`.
pub fn worker(cid: c_int) *Pre {
    assert(cid >= 0);
    assert(cid < Ncore);
    return engine.at(cid);
}

/// C `Px.lex_plst`: the last token of `cid`'s chain.
pub fn tail(record: *Pre) ?*Prim {
    assert(record.lex_count >= 0);
    assert(@sizeOf([*c]u8) == @sizeOf(?*Prim));
    return @ptrCast(@alignCast(record.lex_plst));
}

pub fn set_tail(record: *Pre, token: ?*Prim) void {
    assert(record.lex_count >= 0);
    assert(token == null or token.?.seq >= 0);
    record.lex_plst = @ptrCast(token);
}

/// C `Px.lex_prim`: the first token of `cid`'s chain.
pub fn head(record: *Pre) ?*Prim {
    assert(record.lex_count >= 0);
    assert(@sizeOf([*c]u8) == @sizeOf(?*Prim));
    return @ptrCast(@alignCast(record.lex_prim));
}

pub fn set_head(record: *Pre, token: ?*Prim) void {
    assert(record.lex_count >= 0);
    assert(token == null or token.?.prv == null);
    record.lex_prim = @ptrCast(token);
}

/// C `Px.lex_last`: the token the previous file ended on.
pub fn previous_tail(record: *Pre) ?*Prim {
    assert(record.lex_count >= 0);
    assert(@sizeOf([*c]u8) == @sizeOf(?*Prim));
    return @ptrCast(@alignCast(record.lex_last));
}

pub fn set_previous_tail(record: *Pre, token: ?*Prim) void {
    assert(record.lex_count >= 0);
    assert(token == null or record.lex_plst != null);
    record.lex_last = @ptrCast(token);
}

/// C `Px.lex_range[family][level]`: the last opener at a nesting level.
pub fn opener(record: *Pre, family: usize, level: usize) ?*Prim {
    assert(family < operator_count);
    assert(level < depth_max);
    return @ptrCast(@alignCast(record.lex_range[family][level]));
}

pub fn set_opener(record: *Pre, family: usize, level: usize, token: ?*Prim) void {
    assert(family < operator_count);
    assert(level < depth_max);
    record.lex_range[family][level] = @ptrCast(token);
}

/// C `Px.lex_files[bucket]`: the first file recorded in one hash bucket.
pub fn file_bucket(record: *Pre, bucket: usize) ?*Files {
    assert(bucket < hash_max);
    assert(@sizeOf([*c]u8) == @sizeOf(?*Files));
    return @ptrCast(@alignCast(record.lex_files[bucket]));
}

pub fn set_file_bucket(record: *Pre, bucket: usize, entry: ?*Files) void {
    assert(bucket < hash_max);
    assert(entry == null or entry.?.s != null);
    record.lex_files[bucket] = @ptrCast(entry);
}
