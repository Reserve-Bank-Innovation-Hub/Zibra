// SPDX-License-Identifier: Apache-2.0

//! The C ABI and engine seams used by the hand-written Thompson-NFA unit.
//!
//! `cobra_te.c` owns the automaton but not the token, match or named-set
//! records. Those already have one declaration in `src/pattern/abi.zig`, so
//! this file reuses them. The records that belong to this unit (the NFA stack,
//! the transition table, the active-state list and the per-worker block) live
//! in `records.zig` and are re-exported here. Pointers are C pointers
//! (`[*c]`) because the unit walks the engine's linked lists and reproduces
//! the C's pointer arithmetic.

const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");
const c_stdio = @import("zibra_compat").stdio;

/// The records owned by this unit. Their layouts and size assertions live in
/// `records.zig`; the aliases keep the call sites reading `abi.<Record>`.
pub const records = @import("records.zig");
pub const FILE = records.FILE;
pub const Regex = records.Regex;
pub const Node = records.Node;
pub const NdStack = records.NdStack;
pub const OpStack = records.OpStack;
pub const Rlist = records.Rlist;
pub const Fnm = records.Fnm;
pub const Range = records.Range;
pub const Trans = records.Trans;
pub const State = records.State;
pub const List = records.List;
pub const PrimStack = records.PrimStack;
pub const Snapshot = records.Snapshot;
pub const ThreadLocal = records.ThreadLocal;
pub const TokRange = records.TokRange;
pub const Files = records.Files;
pub const FList = records.FList;

/// The records shared with the hand-written pattern units. The pattern ABI
/// belongs to the `zibra_pattern` module, so the engine imports it by module
/// name rather than by relative path; a file may belong to only one module.
pub const pattern = @import("zibra_pattern").abi;

pub const Prim = pattern.prim;
pub const Bound = pattern.bound;
pub const Match = pattern.match;
pub const Store = pattern.store;
pub const Named = pattern.named;
pub const Lextok = pattern.lextok;

/// The engine's per-worker block. C declares a pointer variable, so the
/// exported symbol is a pointer to this storage.
pub var thrl: [*c]ThreadLocal = null;

/// The position constraints. C stores 256 pointers; the engine fills them.
pub var constraints: [256][*c]Lextok = @splat(null);

comptime {
    // In a test build the fake engine in `src/pattern/engine_stubs.zig` owns
    // `thrl`; exporting here would duplicate the symbol. The production link
    // has no generated `cobra_te.zig`, so this module supplies both.
    if (!builtin.is_test) {
        @export(&thrl, .{ .name = "thrl" });
        @export(&constraints, .{ .name = "constraints" });
    }
}

/// The regular-expression cache for the current run.
pub var re_list: [*c]Rlist = null;

/// The NFA construction stack and worklist.
pub var nd_stack: [*c]NdStack = null;
pub var expand_q: [*c]NdStack = null;
pub var tokens: [*c]Node = null;
pub var rev_pol: [*c]Node = null;
pub var rev_end: [*c]Node = null;
pub var op_stack: [*c]OpStack = null;

/// The automaton states and their count.
pub var states: [*c]State = null;
pub var nr_states: c_int = 0;

/// The sequence number and token counter.
pub var seq: c_int = 1;
pub var nrtok: c_int = 1;

/// The JSON state and error count.
pub var opened: c_int = 0;
pub var closed: c_int = 0;
pub var nerrors: c_int = 0;
pub var ncalls: c_int = 0;
pub var has_positions: c_int = 0;
pub var topmode: c_int = 0;
pub var fi: c_int = 0;

/// The per-file match counts for `tgrep`.
pub var fcount: [*c]Fnm = null;

/// The target set name and the optional display filter.
pub var set_name: [256]u8 = @splat(0);
pub var pattern_filter: [*c]u8 = null;

/// The engine's own globals. These are declared, not defined: the generated
/// `cobra_prep.zig`/`cobra_json.zig`/`cobra_prim.zig` own them.
pub extern var prim: [*c]Prim;
pub extern var plst: [*c]Prim;
pub extern var cur: [*c]Prim;
pub extern var matches: [*c]Match;
pub extern var old_matches: [*c]Match;
pub extern var namedset: [*c]Named;
pub extern var nr_json: c_int;
pub extern var tcount: c_int;
pub extern var lcount: c_int;
pub extern var no_cpp: c_int;
pub extern var b_cmd: [*c]u8;
pub extern var yytext: [*c]u8;
pub extern var tokrange: [*c][*c]TokRange;
pub extern var Ncore: c_int;
pub extern var Nfiles: c_int;
pub extern var across_file_match: c_int;
pub extern var has_suppress_tags: c_int;
pub extern var verbose: c_int;
pub extern var json_format: c_int;
pub extern var gui: c_int;
pub extern var p_debug: c_int;
pub extern var preserve: c_int;
pub extern var eol: c_int;
pub extern var eof: c_int;
pub extern var stream: c_int;
pub extern var stream_lim: c_int;
pub extern var stream_margin: c_int;
pub extern var case_insensitive: c_int;
pub extern var display_mode: c_int;
pub extern var no_match: c_int;
pub extern var no_display: c_int;
pub extern var unnumbered: c_int;
pub extern var tgrep: c_int;
pub extern var p_matched: c_int;
pub extern var p_matched_set: c_int;
pub extern var cobra_texpr: [*c]u8;
pub extern var glob_te: [*c]u8;
pub extern var track_fd: [*c]FILE;
/// The C `stdout`, through the compat seam.
pub fn stdout() [*c]FILE {
    return @ptrCast(c_stdio.stdout());
}
/// The C `stderr`, through the compat seam.
pub fn stderr() [*c]FILE {
    return @ptrCast(c_stdio.stderr());
}
/// The C `stdin`, through the compat seam.
pub fn stdin() [*c]FILE {
    return @ptrCast(c_stdio.stdin());
}
pub extern var CobraDot: [64]u8;
pub extern var ShowDot: [128]u8;
pub extern var json_msg: [1024]u8;
pub extern var bvars: [1024]u8;
pub extern var C_BASE: [*c]u8;

/// The engine callbacks the unit invokes. The signatures are the generated
/// unit's, so the C ABI stays the same.
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
pub extern fn hmalloc(size: usize, ix: c_int, caller: c_int) [*c]usize;
pub extern fn do_lock(ix: c_int, caller: c_int) void;
pub extern fn do_unlock(ix: c_int, caller: c_int) void;
pub extern fn have_lock(ix: c_int) c_int;
pub extern fn start_timer(caller: c_int) void;
pub extern fn stop_timer(caller: c_int, id: c_int, what: [*c]const u8) void;
pub extern fn findset(name: [*c]const u8, complain: c_int) [*c]Named;
pub extern fn findfile(name: [*c]const u8) [*c]Files;
pub extern fn do_markups(name: [*c]const u8) c_int;
pub extern fn add_match(
    from: [*c]Prim,
    upto: [*c]Prim,
    store: [*c]Store,
    cid: c_int,
    ix: c_int,
) void;
pub extern fn add_pattern(
    name: [*c]const u8,
    message: [*c]const u8,
    from: [*c]Prim,
    upto: [*c]Prim,
    cid: c_int,
) void;
pub extern fn del_pattern(
    name: [*c]const u8,
    from: [*c]Prim,
    upto: [*c]Prim,
    cid: c_int,
) void;
pub extern fn new_named_set(name: [*c]const u8) void;
pub extern fn prune_if_zero() void;
pub extern fn show_line(
    fd: [*c]FILE,
    name: [*c]const u8,
    line: c_int,
    from: c_int,
    upto: c_int,
    mark: c_int,
) void;
pub extern fn get_bound() [*c]Bound;
pub extern fn put_bound(bound: [*c]Bound) void;
pub extern fn put_match(match: [*c]Match) void;
pub extern fn prep_eval() [*c]Lextok;
pub extern fn add_stream(at: [*c]Prim) c_int;
pub extern fn evaluate(
    token: [*c]const Prim,
    expression: [*c]const Lextok,
    local: c_int,
    ix: c_int,
) c_int;
pub extern fn matches_suppress(token: [*c]const Prim, message: [*c]const u8) c_int;
pub extern fn run_threads(worker: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn set_cnt(count: c_int) void;
pub extern fn slice_set(named: [*c]Named, constraint: [*c]const Lextok, cid: c_int) void;
pub extern fn set_string_type(value: [*c]Lextok, text: [*c]u8) void;
pub extern fn json(text: [*c]const u8) void;
pub extern fn json_match(
    name: [*c]const u8,
    te: [*c]const u8,
    message: [*c]const u8,
    from: [*c]const Prim,
    upto: [*c]const Prim,
    cid: c_int,
) void;
pub extern fn list(mode: [*c]u8, arg: [*c]u8) void;
pub extern fn reproduce(mode: c_int, name: [*c]const u8) void;
pub extern fn @"noreturn"() void;
pub extern fn find_match_str(text: [*c]u8) [*c]FList;
pub extern fn memusage() void;

/// libc. The unit formats through the same `printf` family as the C, so the
/// differential oracle sees byte-identical output.
pub extern fn fopen(path: [*c]const u8, mode: [*c]const u8) [*c]FILE;
pub extern fn fclose(fd: [*c]FILE) c_int;
pub extern fn fflush(fd: [*c]FILE) c_int;
pub extern fn fprintf(fd: [*c]FILE, format: [*c]const u8, ...) c_int;
pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn sprintf(target: [*c]u8, format: [*c]const u8, ...) c_int;
pub extern fn sscanf(source: [*c]const u8, format: [*c]const u8, ...) c_int;
pub extern fn system(command: [*c]const u8) c_int;
pub extern fn perror(message: [*c]const u8) void;
pub extern fn regcomp(regex: [*c]Regex, pattern: [*c]const u8, flags: c_int) c_int;
pub extern fn regexec(
    regex: [*c]const Regex,
    text: [*c]const u8,
    count: usize,
    matches: [*c]RegMatch,
    flags: c_int,
) c_int;
pub extern fn regfree(regex: [*c]Regex) void;
pub extern fn regerror(code: c_int, regex: [*c]const Regex, buffer: [*c]u8, size: usize) usize;
pub extern fn tolower(c: c_int) c_int;
pub extern fn isalpha(c: c_int) c_int;
pub extern fn isdigit(c: c_int) c_int;
pub extern fn isspace(c: c_int) c_int;
pub extern fn memcpy(dest: ?*anyopaque, source: ?*const anyopaque, count: usize) ?*anyopaque;
pub extern fn memset(dest: ?*anyopaque, value: c_int, count: usize) ?*anyopaque;
pub extern fn memmove(dest: ?*anyopaque, source: ?*const anyopaque, count: usize) ?*anyopaque;
pub extern fn strcmp(left: [*c]const u8, right: [*c]const u8) c_int;
pub extern fn strncmp(left: [*c]const u8, right: [*c]const u8, count: usize) c_int;
pub extern fn strcpy(dest: [*c]u8, source: [*c]const u8) [*c]u8;
pub extern fn strncpy(dest: [*c]u8, source: [*c]const u8, count: usize) [*c]u8;
pub extern fn strcat(dest: [*c]u8, source: [*c]const u8) [*c]u8;
pub extern fn strncat(dest: [*c]u8, source: [*c]const u8, count: usize) [*c]u8;
pub extern fn strchr(text: [*c]const u8, byte: c_int) [*c]u8;
pub extern fn strrchr(text: [*c]const u8, byte: c_int) [*c]u8;
pub extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
pub extern fn strlen(text: [*c]const u8) usize;
pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn snprintf(target: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;

pub const reg_extended: c_int = 1;
pub const reg_nosub: c_int = 8;

/// `REG_EXTENDED` and `REG_NOSUB` from musl's `<regex.h>`.
pub const REG_EXTENDED: c_int = 1;
pub const REG_NOSUB: c_int = 8;

/// The musl `regmatch_t` the C's `regexec` accepts. The unit always compiles
/// with `REG_NOSUB`, so the array is never read.
pub const RegMatch = extern struct {
    rm_so: c_int,
    rm_eo: c_int,
};

/// A NUL-terminated literal as a mutable C string. Several C call sites pass
/// string literals where the engine's signatures take `char *`; the literal is
/// never written, but the type has to match.
pub fn cstr(comptime s: [:0]const u8) [*c]u8 {
    assert(s.len <= 64 * 1024 * 1024);
    return @ptrCast(@constCast(s.ptr));
}

/// A NUL-terminated C string, or `(null)` when the optional pointer is null.
/// The engine's `%s` calls use this to keep the C's formatting behaviour.
pub fn opt_str(value: ?[*:0]u8) [*:0]const u8 {
    assert(value == null or @intFromPtr(value.?) != 0);
    return value orelse "(null)";
}

/// The worker's thread-local block. `thrl` is a C pointer, so this keeps the
/// index conversion in one place.
pub fn worker(ix: c_int) *ThreadLocal {
    assert(ix >= 0 and ix < Ncore);
    return @ptrCast(&thrl[@intCast(ix)]);
}

/// Returns the NUL-terminated text as a slice. The caller owns the pointer;
/// the slice is borrowed for the duration of the call.
pub fn cspan(bytes: [*c]const u8) []const u8 {
    assert(bytes != null);
    return std.mem.span(@as([*:0]const u8, @ptrCast(bytes)));
}

/// Returns a nullable C string as a borrowed slice; null is the empty slice.
pub fn text(value: [*c]u8) []const u8 {
    assert(value == null or @intFromPtr(value) != 0);
    if (value != null) return std.mem.span(@as([*:0]const u8, @ptrCast(value)));
    return "";
}

/// Compares two C strings for equality. The C used `strcmp`.
pub fn streq(left: [*c]const u8, right: [*c]const u8) bool {
    assert(left != null);
    assert(right != null);
    return strcmp(left, right) == 0;
}

/// Compares a C string with a slice.
pub fn streq_slice(left: [*c]const u8, right: []const u8) bool {
    assert(left != null);
    return std.mem.eql(u8, cspan(left), right);
}

/// Allocates one zeroed record through `emalloc`.
pub fn emalloc_obj(comptime T: type, caller: c_int) *T {
    assert(@sizeOf(T) > 0);
    const raw = emalloc(@sizeOf(T), caller) orelse @panic("emalloc failed");
    return @ptrCast(@alignCast(raw));
}

/// Allocates a zeroed array through `emalloc`.
pub fn emalloc_array(comptime T: type, count: usize, caller: c_int) [*c]T {
    assert(count > 0);
    assert(@sizeOf(T) > 0);
    const raw = emalloc(@sizeOf(T) * count, caller) orelse @panic("emalloc failed");
    return @ptrCast(@alignCast(raw));
}

/// Allocates one record through `Emalloc`: `emalloc` when the engine runs one
/// worker, `hmalloc` when it runs several. The C macro does not zero the
/// per-worker heap, so the port does not either.
pub fn alloc_obj(comptime T: type, ix: c_int, caller: c_int) *T {
    assert(@sizeOf(T) > 0);
    if (Ncore == 1) return emalloc_obj(T, caller);
    const raw = hmalloc(@sizeOf(T), ix, caller);
    return @ptrCast(@alignCast(raw));
}

/// Allocates an array through `Emalloc`, matching `alloc_obj`'s choice.
pub fn alloc_array(comptime T: type, count: usize, ix: c_int, caller: c_int) [*c]T {
    assert(count > 0);
    assert(@sizeOf(T) > 0);
    if (Ncore == 1) return emalloc_array(T, count, caller);
    const raw = hmalloc(@sizeOf(T) * count, ix, caller);
    return @ptrCast(@alignCast(raw));
}

/// Copies a C string into engine memory. The caller owns the copy; `emalloc`
/// zeroes the bytes first, so the terminator is already in place.
pub fn dupe(bytes_in: [*c]const u8, caller: c_int) [*c]u8 {
    assert(bytes_in != null);
    const bytes = cspan(bytes_in);
    const copy = emalloc_array(u8, bytes.len + 1, caller);
    @memcpy(copy[0..bytes.len], bytes);
    copy[bytes.len] = 0;
    return copy;
}

/// Zeroes a record. `emalloc` zeroes; `hmalloc` does not, so callers that need
/// a zeroed record say so explicitly.
pub fn zero(comptime T: type, value: *T) void {
    assert(@sizeOf(T) > 0);
    @memset(std.mem.asBytes(value), 0);
}
