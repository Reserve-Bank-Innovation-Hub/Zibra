// SPDX-License-Identifier: Apache-2.0

//! The hand-written replacement for `cobra_heap.c`.
//! Cobra's heap unit allocates for every other unit: `emalloc` for zeroed
//! blocks, `hmalloc` for per-worker blocks, the semaphore locks, the timer
//! arrays and the memory accounting. The C version grows with `malloc`/`sbrk`;
//! this version reserves one fixed arena at start-up and only hands out
//! sub-ranges. Exhaustion is a reported abort, never growth. The exported C
//! symbols and per-worker behaviour are unchanged; the parser's Bison stack is
//! outside this unit and is reported in `docs/stream10a.md`.

const std = @import("std");
const assert = std.debug.assert;
const Arena = @import("arena.zig").Arena;
const c_stdio = @import("zibra_compat").stdio;

/// Fixed arena size. This must equal `constants.heap_arena_bytes_max`
/// (`src/constants.zig`). The value is repeated here because Zig 0.17 lets a
/// file belong to only one module and `src/constants.zig` already belongs to
/// `zibra_pattern`; the single-module test tree asserts the two agree. The
/// lexer repeats its own constants for the same reason.
pub const heap_arena_bytes_max: usize = 1 << 30;

/// C's `sem_t` is opaque to this unit; only the pointer matters.
pub const sem_t = opaque {};

/// C's `struct timeval` on the supported Linux targets.
pub const timeval = extern struct {
    tv_sec: c_long,
    tv_usec: c_long,
};

/// `O_CREAT` on Linux, matching the generated unit's literal 64.
const open_create: c_int = 64;
/// C's `0666` permission literal, matching the generated unit's 438.
const mode_0666: c_int = 438;

extern var MaxMemory: c_ulong;
extern var Ncore: c_int;
extern var runtimes: c_int;
extern var verbose: c_int;


extern fn fprintf(stream: ?*anyopaque, format: [*:0]const u8, ...) c_int;
extern fn printf(format: [*:0]const u8, ...) c_int;
extern fn sprintf(target: [*:0]u8, format: [*:0]const u8, ...) c_int;
extern fn perror(message: [*:0]const u8) void;
extern fn exit(status: c_int) noreturn;
extern fn sem_open(name: [*:0]const u8, flags: c_int, ...) ?*sem_t;
extern fn sem_unlink(name: [*:0]const u8) c_int;
extern fn sem_wait(semaphore: *sem_t) c_int;
extern fn sem_post(semaphore: *sem_t) c_int;
extern fn srand(seed: c_uint) void;
extern fn rand() c_int;
extern fn time(tloc: ?*c_long) c_long;
extern fn gettimeofday(tv: [*c]timeval, tz: ?*anyopaque) c_int;

/// Format strings kept out of the calls so the calls stay within 100 columns.
const out_of_memory_format = "%d: out of memory (%lu bytes - wanted %lu more)\n";
const lock_violation_format = "error: lock violation: held by %d, unlock by %d, caller %d\n";

/// C's `(unsigned char) rand()`: the low eight bits, zero-extended to `int`.
fn random_suffix() c_int {
    assert(@sizeOf(c_int) >= @sizeOf(u8));
    assert(@bitSizeOf(c_int) >= 8);
    const byte: u8 = @bitCast(@as(i8, @truncate(rand())));
    return @intCast(byte);
}

/// The C unit's state, moved into one value so the exported wrappers stay thin.
pub const Heap = struct {
    arena: Arena,
    chunk: c_ulong = 32 * 1024 * 1024,
    heap_size: c_ulong = 32 * 1024 * 1024,
    total_used: c_ulong = 0,
    total_allocated: c_ulong = 0,
    have_mem: ?[*]u8 = null,
    have_cnt: usize = 0,
    heap: [*c][*c]usize = null,
    heapsz: [*c]c_int = null,
    sem: ?*sem_t = null,
    psem: ?*sem_t = null,
    qsem: ?*sem_t = null,
    sem_name1: [16]u8 = @splat(0),
    sem_name2: [16]u8 = @splat(0),
    sem_name3: [16]u8 = @splat(0),
    sem_created: c_int = 0,
    lock_held: c_int = -1,
    start_time: [*c]timeval = null,
    stop_time: [*c]timeval = null,
    delta_time: [*c]f64 = null,
    maxn_heap: c_int = 0,
    maxn_timers: c_int = 0,

    /// C's `e_malloc`: take a chunk from the fixed arena and slice it.
    pub fn e_malloc(self: *Heap, size: usize) ?*anyopaque {
        if (size == 0) {
            _ = fprintf(c_stdio.stderr(), "emalloc: zero size requested\n");
            return null;
        }
        comptime assert(@sizeOf(usize) == 8);
        comptime assert(@alignOf(usize) == 8);
        if (self.have_cnt < size) {
            if (self.chunk < size) self.chunk = @truncate(size);
            // `MaxMemory` is C's `unsigned long`: 64 bits here, 32 on LLP64
            // targets, so compare in `usize` after an explicit widening.
            const limit: usize = MaxMemory;
            if (limit != 0 and
                (self.total_allocated +% self.chunk) / (1024 * 1024) > limit)
            {
                _ = fprintf(c_stdio.stderr(), "cobra: exceeding max memory of %4lu MB " ++
                    "(change limit with -MaxMem N)\n", MaxMemory);
                return null;
            }
            // C's `do { sbrk(Chunk); Chunk /= 2; } while (failed && Chunk > 0)`
            // then `Chunk *= 2`: a failed chunk is retried at half size, and the
            // successful size is what the accounting records. The arena's
            // `alloc` leaves the cursor untouched on failure, so the retry is
            // the same sequence without growing the range.
            var chunk = self.chunk;
            var allocated: ?[]u8 = null;
            while (true) {
                allocated = self.arena.alloc_unchecked(@intCast(chunk), 16);
                chunk /= 2;
                if (allocated != null or chunk == 0) break;
            }
            self.chunk = chunk *% 2;
            self.total_allocated +%= self.chunk;
            self.have_cnt = @intCast(self.chunk);
            self.have_mem = if (allocated) |slice| slice.ptr else null;
        }
        if (self.have_cnt >= size) {
            const memory = self.have_mem orelse return null;
            self.have_cnt -= size;
            const words = size / @sizeOf(usize);
            self.have_mem = memory + words * @sizeOf(usize);
            return @ptrCast(memory);
        }
        return null;
    }

    /// C's `emalloc`: round to words, zero, and account.
    pub fn emalloc(self: *Heap, size_in: usize, caller: c_int) ?*anyopaque {
        assert(caller >= 0);
        assert(caller < 200);
        var size = size_in;
        const remainder = size % @sizeOf(usize);
        if (remainder > 0) size +%= @sizeOf(usize) - remainder;
        const memory = self.e_malloc(size);
        if (memory == null) {
            _ = fprintf(c_stdio.stderr(), out_of_memory_format, caller, self.total_used, size);
            verbose +%= 1;
            self.memusage();
            exit(1);
        }
        const bytes: [*]u8 = @ptrCast(memory.?);
        @memset(bytes[0..size], 0);
        // `total_used` is C's `unsigned long`; widening or truncating to it is
        // the conversion C performs on the same assignment.
        self.total_used +%= @truncate(size);
        return memory;
    }

    /// C's `hmalloc`: round to words and slice worker `ix`'s heap.
    pub fn hmalloc(self: *Heap, size_in: usize, ix: c_int, caller: c_int) [*c]usize {
        assert(ix >= 0);
        assert(ix < Ncore);
        var size = size_in;
        size +%= @sizeOf(usize) - 1;
        size /= @sizeOf(usize);
        assert(self.heap != null);
        const index: usize = @intCast(ix);
        if (self.heap[index] == null or
            @as(c_ulong, @bitCast(@as(c_long, self.heapsz[index]))) <= size)
        {
            self.lock_other(ix);
            if (self.heap_size < size *% @sizeOf(usize)) {
                const words: c_int = @bitCast(@as(c_uint, @truncate(size)));
                self.heap_size = @as(c_ulong, @bitCast(@as(c_long, words))) *% @sizeOf(usize);
            }
            self.heap[index] = @ptrCast(@alignCast(
                self.emalloc(self.heap_size *% @sizeOf(u8), caller) orelse unreachable,
            ));
            self.heapsz[index] = @bitCast(@as(c_uint, @truncate(self.heap_size / @sizeOf(usize))));
            self.unlock_other(ix);
        }
        const memory = self.heap[index];
        self.heap[index] += size;
        const before: usize = @bitCast(@as(isize, self.heapsz[index]));
        self.heapsz[index] = @bitCast(@as(c_uint, @truncate(before -% size)));
        return memory;
    }

    /// C's `efree`: the C unit deliberately does nothing.
    pub fn efree(self: *Heap, ptr: ?*anyopaque) void {
        assert(self.arena.used <= self.arena.bytes.len);
        assert(self.arena.remaining() <= self.arena.bytes.len);
        _ = ptr;
    }

    /// C's `ini_heap`: one pointer table plus one heap per worker.
    pub fn ini_heap(self: *Heap) void {
        assert(Ncore >= 0);
        assert(Ncore <= 1024);
        if (self.heap == null or Ncore > self.maxn_heap) {
            const count = @as(c_ulong, @bitCast(@as(c_long, Ncore)));
            self.heap = @ptrCast(@alignCast(
                self.emalloc(count *% @sizeOf([*c]usize), 37) orelse unreachable,
            ));
            self.heapsz = @ptrCast(@alignCast(
                self.emalloc(count *% @sizeOf(c_int), 38) orelse unreachable,
            ));
            var i: c_int = 0;
            while (i < Ncore) : (i += 1) {
                self.heap[@intCast(i)] = @ptrCast(@alignCast(
                    self.emalloc(self.heap_size *% @sizeOf(u8), 39) orelse unreachable,
                ));
                self.heapsz[@intCast(i)] = @bitCast(
                    @as(c_uint, @truncate(self.heap_size / @sizeOf(usize))),
                );
            }
            if (Ncore > self.maxn_heap) self.maxn_heap = Ncore;
        }
    }

    /// C's `ini_lock`: process-wide semaphores, multi-core only.
    pub fn ini_lock(self: *Heap) void {
        assert(self.sem_created == 0 or self.sem_created == 1);
        assert(self.sem_name1.len == 16);
        if (Ncore > 1 and self.sem_created == 0) {
            srand(@bitCast(@as(c_int, @truncate(time(null)))));
            _ = sprintf(@ptrCast(&self.sem_name1), "/C1_%d", random_suffix());
            _ = sem_unlink(@ptrCast(&self.sem_name1));
            _ = sprintf(@ptrCast(&self.sem_name2), "/C2_%d", random_suffix());
            _ = sem_unlink(@ptrCast(&self.sem_name2));
            _ = sprintf(@ptrCast(&self.sem_name3), "/C3_%d", random_suffix());
            _ = sem_unlink(@ptrCast(&self.sem_name3));
            self.sem = sem_open(@ptrCast(&self.sem_name1), open_create, mode_0666, @as(c_int, 1));
            self.psem = sem_open(@ptrCast(&self.sem_name2), open_create, mode_0666, @as(c_int, 1));
            self.qsem = sem_open(@ptrCast(&self.sem_name3), open_create, mode_0666, @as(c_int, 1));
            if (self.sem == null or self.psem == null or
                @intFromPtr(self.sem.?) == std.math.maxInt(usize) or
                @intFromPtr(self.psem.?) == std.math.maxInt(usize))
            {
                perror("sem_open");
            }
            self.sem_created = 1;
        }
    }

    /// C's `zap_sem`: unlink the named semaphores when they were created.
    pub fn zap_sem(self: *Heap) void {
        assert(self.sem_created == 0 or self.sem_created == 1);
        assert(self.sem_name1.len == 16);
        if (self.sem_created != 0) {
            _ = sem_unlink(@ptrCast(&self.sem_name1));
            _ = sem_unlink(@ptrCast(&self.sem_name2));
            _ = sem_unlink(@ptrCast(&self.sem_name3));
        }
    }

    /// C's `memusage`: print the accounting when the C unit would.
    pub fn memusage(self: *Heap) void {
        assert(self.total_used <= std.math.maxInt(c_ulong));
        assert(self.total_allocated <= std.math.maxInt(c_ulong));
        self.zap_sem();
        if (verbose == 1 or MaxMemory != 24000) {
            _ = printf("Memory used     : %4lu MB\n", self.total_used / (1024 * 1024));
            _ = printf("Memory allocated: %4lu MB\n", self.total_allocated / (1024 * 1024));
        }
    }

    /// C's `have_lock`: true when this index owns the lock.
    pub fn have_lock(self: *Heap, ix: c_int) c_int {
        assert(ix >= 0);
        assert(ix < 2 * (Ncore + 1));
        return @intFromBool(self.lock_held == ix);
    }

    /// C's `do_lock`: single-core is a no-op, multi-core takes `psem`.
    pub fn do_lock(self: *Heap, ix: c_int, caller: c_int) void {
        assert(ix >= 0);
        assert(ix < 2 * (Ncore + 1));
        if (self.lock_held == ix) {
            _ = fprintf(c_stdio.stderr(), "error: double lock by %d, caller %d\n", ix, caller);
        }
        assert(self.lock_held != ix);
        if (Ncore <= 1) return;
        if (sem_wait(self.psem orelse unreachable) != 0) {
            perror("psem_wait");
        }
        self.lock_held = ix;
    }

    /// C's `do_unlock`: release `psem` and clear the held index.
    pub fn do_unlock(self: *Heap, ix: c_int, caller: c_int) void {
        assert(ix >= 0);
        assert(ix < 2 * (Ncore + 1));
        if (Ncore <= 1) return;
        if (self.lock_held != ix) {
            _ = fprintf(c_stdio.stderr(), lock_violation_format, self.lock_held, ix, caller);
        }
        self.lock_held = -1;
        if (sem_post(self.psem orelse unreachable) != 0) {
            perror("psem_post");
        }
    }

    /// C's `lock_print`: serialise stdout across cores.
    pub fn lock_print(self: *Heap, who: c_int) void {
        assert(who >= 0);
        assert(who < 2 * (Ncore + 1));
        if (Ncore <= 1) return;
        if (sem_wait(self.sem orelse unreachable) != 0) {
            perror("sem_wait");
        }
    }

    /// C's `unlock_print`: release the stdout lock.
    pub fn unlock_print(self: *Heap, who: c_int) void {
        assert(who >= 0);
        assert(who < 2 * (Ncore + 1));
        if (Ncore <= 1) return;
        if (sem_post(self.sem orelse unreachable) != 0) {
            perror("sem_post");
        }
    }

    /// C's `lock_other`: serialise worker heap replacement.
    pub fn lock_other(self: *Heap, who: c_int) void {
        assert(who >= 0);
        assert(who < 2 * (Ncore + 1));
        if (Ncore <= 1) return;
        if (sem_wait(self.qsem orelse unreachable) != 0) {
            perror("sem_wait");
        }
    }

    /// C's `unlock_other`: release the worker heap lock.
    pub fn unlock_other(self: *Heap, who: c_int) void {
        assert(who >= 0);
        assert(who < 2 * (Ncore + 1));
        if (Ncore <= 1) return;
        if (sem_post(self.qsem orelse unreachable) != 0) {
            perror("sem_post");
        }
    }

    /// C's `ini_timers`: one start/stop/delta triple per core plus the CWE one.
    pub fn ini_timers(self: *Heap) void {
        assert(Ncore >= 0);
        assert(Ncore <= 1024);
        if (self.start_time == null or Ncore > self.maxn_timers) {
            const count = @as(c_ulong, @bitCast(@as(c_long, 2 * (Ncore + 1))));
            self.start_time = @ptrCast(@alignCast(
                self.emalloc(count *% @sizeOf(timeval), 41) orelse unreachable,
            ));
            self.stop_time = @ptrCast(@alignCast(
                self.emalloc(count *% @sizeOf(timeval), 42) orelse unreachable,
            ));
            self.delta_time = @ptrCast(@alignCast(
                self.emalloc(count *% @sizeOf(f64), 43) orelse unreachable,
            ));
            if (Ncore > self.maxn_timers) self.maxn_timers = Ncore;
        }
    }

    /// C's `start_timer`: record the wall clock for index `ix`.
    pub fn start_timer(self: *Heap, ix: c_int) void {
        assert(ix >= 0);
        assert(ix < 2 * (Ncore + 1));
        _ = gettimeofday(&self.start_time[@intCast(ix)], null);
    }

    /// C's `stop_timer`: print the elapsed time when runtimes are enabled.
    pub fn stop_timer(self: *Heap, cid: c_int, always: c_int, label: [*c]const u8) void {
        _ = always;
        _ = label;
        if (runtimes != 0) {
            assert(cid >= 0);
            assert(cid < 2 * (Ncore + 1));
            self.do_lock(cid, 1);
            _ = gettimeofday(&self.stop_time[@intCast(cid)], null);
            const index: usize = @intCast(cid);
            const seconds: c_long = self.stop_time[index].tv_sec - self.start_time[index].tv_sec;
            const micros: c_long = self.stop_time[index].tv_usec - self.start_time[index].tv_usec;
            self.delta_time[index] = @as(f64, @floatFromInt(seconds)) +
                @as(f64, @floatFromInt(micros)) / 1000000.0;
            if (Ncore > 1) {
                _ = printf("%d: ", cid);
            }
            _ = printf("(%.3g sec)\n", self.delta_time[index]);
            self.do_unlock(cid, 1);
        }
    }
};

/// The one arena the engine ever uses. It is a fixed .bss range; the cursor
/// only moves forward and no call after binding asks the OS for memory.
var arena_storage: [heap_arena_bytes_max]u8 align(16) = undefined;

/// The C unit's singleton state. The C ABI wrappers in `heap_exports.zig`
/// all use it.
pub var engine_heap: Heap = .{ .arena = .{ .bytes = arena_storage[0..], .used = 0 } };
