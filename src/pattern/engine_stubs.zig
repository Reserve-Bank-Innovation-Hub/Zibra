// SPDX-License-Identifier: Apache-2.0

//! A fake engine for the `src/pattern` unit tests.
//!
//! `list.zig` and `match.zig` keep the C contract, which means they call into
//! the rest of Cobra: the heap (`emalloc`/`hmalloc`), the worker locks, the
//! automaton's bound pool, the named-set table, the JSON writer and libc's
//! `fprintf`/`sprintf`. The differential suite drives the real engine instead;
//! these tests need a stand-in that is small enough to reason about and precise
//! enough to assert on, so this file provides the same symbols with an
//! implementation that:
//!
//! * allocates from a fixed buffer — `emalloc` zeroes like Cobra's `e_malloc`,
//!   and `hmalloc` fills with `0xAA` so a missing `memset` in the unit under
//!   test shows up as `0xAAAAAAAA` in a field;
//! * records every allocation (size and caller tag), so a test can prove which
//!   heap a record came from;
//! * formats `%d` and `%s` into capture buffers instead of writing to a real
//!   `FILE`, so the streaming output can be compared byte for byte;
//! * refuses to nest a worker lock, so a unit that re-enters its own lock fails
//!   the test instead of hanging;
//! * recycles bounds exactly like `cobra_json.c`, so a binding that is returned
//!   and then reused is visible as the same address.
//!
//! It is test-only: nothing in `main.zig` imports it, and it is reached through
//! the test imports in `src/zibra.zig`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Workers the tests may address. Each test takes its own index because the
/// list unit's free chains are per worker and deliberately survive a reset.
pub const workers = 40;

/// The engine globals `list.zig` and `match.zig` read.
pub export var Ncore: c_int = workers;
pub export var verbose: c_int = 0;
pub export var Cdepth: [*c]c_int = null;
pub export var stream: c_int = 0;
pub export var json_format: c_int = 0;
pub export var nr_json: c_int = 0;
pub export var p_matched: c_int = 0;
pub export var matches: ?*abi.match = null;
pub export var namedset: ?*abi.named = null;
pub export var thrl: [*c]abi.thread_local = null;
pub export var track_fd: [*c]u8 = null;
pub export var glob_te: [*c]u8 = null;
pub export var json_msg: [1024]u8 = @splat(0);
pub export var bvars: [1024]u8 = @splat(0);

var stdout_marker: u8 = 0;
var stderr_marker: u8 = 0;
var track_marker: u8 = 0;
pub export var stdout: [*c]u8 = null;
pub export var stderr: [*c]u8 = null;

/// The call-depth vector `array.zig` reads, one integer per worker.
var depths: [workers]c_int = @splat(0);

/// `rm_var` calls the array unit falls back to; the array tests assert that a
/// missing array name reaches it, and that an existing one does not.
pub var rm_var_calls: usize = 0;

/// `hasher`, copied from `cobra_links.c` so the unit's hash chains are the
/// arrays' own and not an accident of the fake.
pub export fn hasher(text: [*c]const u8) callconv(.c) c_uint {
    assert(text != null);
    const bytes = std.mem.span(@as([*:0]const u8, @ptrCast(text)));
    var h: u32 = @intCast(bytes.len);
    var len = bytes.len >> 2;
    var at: usize = 0;
    while (len > 0) : (len -= 1) {
        h +%= get16(bytes, at);
        const tmp = (get16(bytes, at + 2) << 11) ^ h;
        h = (h << 16) ^ tmp;
        at += 4;
        h +%= h >> 11;
    }
    switch (bytes.len & 3) {
        3 => {
            h +%= get16(bytes, at);
            h ^= h << 16;
            h ^= @as(u32, bytes[at + 2]) << 18;
            h +%= h >> 11;
        },
        2 => {
            h +%= get16(bytes, at);
            h ^= h << 11;
            h +%= h >> 17;
        },
        1 => {
            h +%= bytes[at];
            h ^= h << 10;
            h +%= h >> 1;
        },
        else => {},
    }
    h ^= h << 3;
    h +%= h >> 5;
    h ^= h << 4;
    h +%= h >> 17;
    h ^= h << 25;
    h +%= h >> 6;
    return h;
}

fn get16(bytes: []const u8, at: usize) u32 {
    assert(at + 1 < bytes.len);
    return (@as(u32, bytes[at + 1]) << 8) + bytes[at];
}

/// The C `derive_string` for the tests: an index expression with a literal text
/// copies it through the scratch buffer and returns it, which is the only shape
/// the array unit needs for `rm_aname_el`'s index.
pub export fn derive_string(
    ref_p: [*c][*c]abi.prim,
    t: [*c]abi.lextok,
    ix: c_int,
    scratch: [*c]const u8,
) callconv(.c) [*c]u8 {
    _ = ref_p;
    assert(ix >= 0 and ix < workers);
    assert(scratch != null);
    if (t == null or t.*.s == null) return @constCast("");
    const text = std.mem.span(@as([*:0]const u8, @ptrCast(t.*.s)));
    const buffer: [*]u8 = @ptrCast(@constCast(scratch));
    assert(text.len + 1 <= 512);
    @memcpy(buffer[0..text.len], text);
    buffer[text.len] = 0;
    return @ptrCast(buffer);
}

/// The C `eval_prog` for the tests: a qualifier node carries its value in
/// `val`, so `array_unify`'s and `eval_aname`'s `core` path can be exercised.
pub export fn eval_prog(
    ref_p: [*c][*c]abi.prim,
    q: [*c]abi.lextok,
    rv: [*c]abi.rtype,
    ix: c_int,
) callconv(.c) void {
    _ = ref_p;
    assert(q != null and rv != null);
    assert(ix >= 0 and ix < workers);
    rv.*.rtyp = 1; // VAL
    rv.*.val = @floatFromInt(q.*.val);
}

/// C `rm_var`: the array unit calls it when a name is not an array.
pub export fn rm_var(s: [*c]const u8, one: c_int, ix: c_int) callconv(.c) void {
    _ = s;
    _ = one;
    assert(ix >= 0 and ix < workers);
    rm_var_calls += 1;
}

/// A capture buffer, written by the fake `printf`/`fprintf`.
const capture = struct {
    text: [4096]u8 = @splat(0),
    len: usize = 0,

    fn clear(buffer: *@This()) void {
        buffer.len = 0;
        buffer.text[0] = 0;
    }

    fn append(buffer: *@This(), bytes: []const u8) void {
        assert(buffer.len + bytes.len <= buffer.text.len);
        @memcpy(buffer.text[buffer.len..][0..bytes.len], bytes);
        buffer.len += bytes.len;
        buffer.text[buffer.len] = 0;
    }

    fn slice(buffer: *const @This()) []const u8 {
        return buffer.text[0..buffer.len];
    }
};

var stdout_capture: capture = .{};
var stderr_capture: capture = .{};
var track_capture: capture = .{};

pub fn stdout_text() []const u8 {
    return stdout_capture.slice();
}

pub fn stderr_text() []const u8 {
    return stderr_capture.slice();
}

pub fn track_text() []const u8 {
    return track_capture.slice();
}

/// One record of an `emalloc`/`hmalloc` call; `worker` is -1 for the global
/// heap.
const allocation = struct {
    size: usize,
    caller: c_int,
    worker: c_int,
};

var log: [256]allocation = undefined;
var log_len: usize = 0;

pub fn allocations() []const allocation {
    return log[0..log_len];
}

/// The fake heap. It is never rewound: `list.zig` keeps list headers, names and
/// free chains across tests, and those live here, so a reset that reused the
/// buffer would hand the unit memory that its own state now points into. The
/// array unit's `ini_arrays` reserves a production-sized worker block, hence
/// the larger budget than the list/match tests need.
var heap: [1 << 26]u8 align(16) = undefined;
var heap_used: usize = 0;

fn allocate(size: usize, caller: c_int, worker: c_int, zeroed: bool) ?*anyopaque {
    assert(size > 0);
    assert(log_len < log.len);
    const start = (heap_used + 15) & ~@as(usize, 15);
    assert(start + size <= heap.len);
    heap_used = start + size;
    const block = heap[start..heap_used];
    @memset(block, if (zeroed) 0 else 0xAA);
    log[log_len] = .{ .size = size, .caller = caller, .worker = worker };
    log_len += 1;
    return @ptrCast(&heap[start]);
}

pub export fn emalloc(size: usize, caller: c_int) callconv(.c) ?*anyopaque {
    return allocate(size, caller, -1, true);
}

pub export fn hmalloc(size: usize, ix: c_int, caller: c_int) callconv(.c) ?*anyopaque {
    assert(ix >= 0 and ix < workers);
    return allocate(size, caller, ix, false);
}

/// Worker locks: `do_lock` on a worker that is already held is the deadlock the
/// C semaphores would produce, so the fake makes it an assertion failure.
var locked: [workers]bool = @splat(false);
pub var locks_taken: usize = 0;
pub var unlocks_taken: usize = 0;

pub export fn have_lock(ix: c_int) callconv(.c) c_int {
    assert(ix >= 0 and ix < workers);
    return @intFromBool(locked[@intCast(ix)]);
}

pub export fn do_lock(ix: c_int, caller: c_int) callconv(.c) void {
    _ = caller;
    assert(ix >= 0 and ix < workers);
    assert(!locked[@intCast(ix)]);
    locked[@intCast(ix)] = true;
    locks_taken += 1;
}

pub export fn do_unlock(ix: c_int, caller: c_int) callconv(.c) void {
    _ = caller;
    assert(ix >= 0 and ix < workers);
    assert(locked[@intCast(ix)]);
    locked[@intCast(ix)] = false;
    unlocks_taken += 1;
}

pub fn worker_held(ix: c_int) bool {
    assert(ix >= 0 and ix < workers);
    return locked[@intCast(ix)];
}

/// The automaton's bound pool, recycled like `cobra_json.c` does.
var bound_storage: [64]abi.bound = undefined;
var bound_used: usize = 0;
var bound_free: [*c]abi.bound = null;
pub var bounds_acquired: usize = 0;
pub var bounds_released: usize = 0;
pub var bounds_cleared: usize = 0;

pub export fn get_bound() callconv(.c) [*c]abi.bound {
    bounds_acquired += 1;
    if (bound_free != null) {
        const reused = bound_free;
        bound_free = reused.*.nxt;
        return reused;
    }
    assert(bound_used < bound_storage.len);
    defer bound_used += 1;
    return &bound_storage[bound_used];
}

pub export fn put_bound(element: [*c]abi.bound) callconv(.c) void {
    assert(element != null);
    element.*.bdef = null;
    element.*.ref = null;
    element.*.aref = null;
    element.*.nxt = bound_free;
    bound_free = element;
    bounds_released += 1;
}

/// C's `clear_bounds`, iterative: the C recurses down the `bound` chain, which
/// is the same sequence of stores in the same order.
pub export fn clear_bounds(element: [*c]abi.prim) callconv(.c) void {
    var item: [*c]abi.prim = element;
    while (item != null) {
        const next = item.*.bound;
        item.*.bound = null;
        item = next;
        bounds_cleared += 1;
    }
}

/// The named-set table, pushed at the head like `new_named_set`.
var set_storage: [16]abi.named = undefined;
var set_names: [16][64]u8 = undefined;
var set_used: usize = 0;

pub export fn new_named_set(name: [*c]const u8) callconv(.c) void {
    assert(name != null);
    assert(set_used < set_storage.len);
    const set = &set_storage[set_used];
    set.* = std.mem.zeroes(abi.named);
    const text = std.mem.span(name);
    assert(text.len < set_names[set_used].len);
    @memcpy(set_names[set_used][0..text.len], text);
    set_names[set_used][text.len] = 0;
    set.nm = @ptrCast(&set_names[set_used]);
    set.m = matches;
    set.nxt = namedset;
    namedset = set;
    set_used += 1;
}

pub export fn findset(name: [*c]const u8, complain: c_int) callconv(.c) [*c]abi.named {
    _ = complain;
    assert(name != null);
    const wanted = std.mem.span(name);
    var entry: [*c]abi.named = namedset;
    while (entry != null) : (entry = entry.*.nxt) {
        const stored = entry.*.nm orelse @panic("stub: set without a name");
        if (std.mem.eql(u8, std.mem.span(stored), wanted)) return entry;
    }
    return null;
}

/// One `json_match` call, with its message copied out of `json_msg`.
pub const json_call = struct {
    name: [16]u8 = @splat(0),
    mode: [16]u8 = @splat(0),
    message: [256]u8 = @splat(0),
    from: ?*abi.prim = null,
    upto: ?*abi.prim = null,
    flag: c_int = 0,
};

var json_log: [8]json_call = @splat(.{});
var json_len: usize = 0;

pub fn json_calls() []const json_call {
    return json_log[0..json_len];
}

fn copy_field(target: []u8, source: [*c]const u8) void {
    if (source == null) return;
    const bytes = std.mem.span(source);
    assert(bytes.len <= target.len);
    @memcpy(target[0..bytes.len], bytes);
}

pub export fn json_match(
    name: [*c]const u8,
    mode: [*c]const u8,
    message: [*c]const u8,
    from: [*c]const abi.prim,
    upto: [*c]const abi.prim,
    flag: c_int,
) callconv(.c) void {
    assert(json_len < json_log.len);
    const call = &json_log[json_len];
    call.* = .{};
    copy_field(call.name[0..], name);
    copy_field(call.mode[0..], mode);
    copy_field(call.message[0..], message);
    call.from = @constCast(from);
    call.upto = @constCast(upto);
    call.flag = flag;
    json_len += 1;
}

fn write_decimal(out: []u8, at: usize, value: c_int) usize {
    var buffer: [16]u8 = undefined;
    const text = std.fmt.bufPrint(&buffer, "{d}", .{value}) catch unreachable;
    assert(at + text.len <= out.len);
    @memcpy(out[at..][0..text.len], text);
    return text.len;
}

fn write_text(out: []u8, at: usize, value: [*c]const u8) usize {
    const text = std.mem.span(value);
    assert(at + text.len <= out.len);
    @memcpy(out[at..][0..text.len], text);
    return text.len;
}

/// A `printf` for the two conversions the pattern units use (`%d`, `%s`). Any
/// other conversion is a test bug, not a silent truncation.
fn format_into(out: []u8, format: [*c]const u8, args: *std.builtin.VaList) usize {
    assert(format != null);
    const text = std.mem.span(format);
    var at: usize = 0;
    var index: usize = 0;
    while (index < text.len) {
        if (text[index] == '%' and index + 1 < text.len) {
            switch (text[index + 1]) {
                'd' => {
                    at += write_decimal(out, at, @cVaArg(args, c_int));
                    index += 2;
                    continue;
                },
                's' => {
                    at += write_text(out, at, @cVaArg(args, [*c]const u8));
                    index += 2;
                    continue;
                },
                else => @panic("stub: unsupported conversion"),
            }
        }
        assert(at < out.len);
        out[at] = text[index];
        at += 1;
        index += 1;
    }
    return at;
}

pub export fn sprintf(target: [*c]u8, format: [*c]const u8, ...) callconv(.c) c_int {
    var args = @cVaStart();
    defer @cVaEnd(&args);
    assert(target != null);
    const written = format_into(target[0..1024], format, &args);
    target[written] = 0;
    return @intCast(written);
}

fn capture_for(stream_out: [*c]u8) *capture {
    if (stream_out == stdout) return &stdout_capture;
    if (stream_out == stderr) return &stderr_capture;
    if (stream_out == track_fd) return &track_capture;
    @panic("stub: unknown stream");
}

pub export fn fprintf(stream_out: [*c]u8, format: [*c]const u8, ...) callconv(.c) c_int {
    var args = @cVaStart();
    defer @cVaEnd(&args);
    var scratch: [1024]u8 = undefined;
    const written = format_into(scratch[0..], format, &args);
    capture_for(stream_out).append(scratch[0..written]);
    return @intCast(written);
}

pub export fn printf(format: [*c]const u8, ...) callconv(.c) c_int {
    var args = @cVaStart();
    defer @cVaEnd(&args);
    var scratch: [1024]u8 = undefined;
    const written = format_into(scratch[0..], format, &args);
    stdout_capture.append(scratch[0..written]);
    return @intCast(written);
}

/// Returns the fake engine to its start-up state. The list unit's own chains
/// and statistics are *not* reset: each test addresses its own worker index, so
/// its lists and free chains start empty without a reset hook in production
/// code.
pub fn reset() void {
    log_len = 0;
    stdout_capture.clear();
    stderr_capture.clear();
    track_capture.clear();
    stdout = @ptrCast(&stdout_marker);
    stderr = @ptrCast(&stderr_marker);
    track_fd = null;
    verbose = 0;
    stream = 0;
    json_format = 0;
    nr_json = 0;
    p_matched = 0;
    matches = null;
    namedset = null;
    thrl = null;
    glob_te = null;
    @memset(json_msg[0..], 0);
    @memset(bvars[0..], 0);
    set_used = 0;
    json_len = 0;
    bound_used = 0;
    bound_free = null;
    bounds_acquired = 0;
    bounds_released = 0;
    bounds_cleared = 0;
    locked = @splat(false);
    locks_taken = 0;
    unlocks_taken = 0;
    depths = @splat(0);
    Cdepth = &depths[0];
    rm_var_calls = 0;
}

test "the fake heap zeroes emalloc and poisons hmalloc" {
    reset();
    assert(workers == 40);
    const zeroed: [*]u8 = @ptrCast(emalloc(8, 1) orelse unreachable);
    const fresh: [*]u8 = @ptrCast(hmalloc(8, 0, 2) orelse unreachable);
    try std.testing.expectEqualSlices(u8, &std.mem.zeroes([8]u8), zeroed[0..8]);
    for (fresh[0..8]) |byte| try std.testing.expectEqual(@as(u8, 0xAA), byte);
    try std.testing.expectEqual(@as(usize, 2), allocations().len);
    try std.testing.expectEqual(@as(c_int, 2), allocations()[1].caller);
}

test "the fake formatter covers the conversions the units use" {
    reset();
    var target: [64]u8 = @splat(0);
    const written = sprintf(&target, "lines %d..%d", @as(c_int, 3), @as(c_int, 9));
    try std.testing.expectEqual(@as(c_int, 10), written);
    try std.testing.expectEqualStrings("lines 3..9", std.mem.sliceTo(&target, 0));
    const named_written = sprintf(&target, "%s:%d", @as([*c]const u8, "a.c"), @as(c_int, 7));
    try std.testing.expectEqualStrings("a.c:7", target[0..@intCast(named_written)]);
}
