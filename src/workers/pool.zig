// SPDX-License-Identifier: Apache-2.0

//! A bounded worker pool for range-shaped work.
//!
//! The shape comes from `docs/perf/parallel-programming.md`:
//!
//! * **Signal, don't spin.** Workers park on an empty queue and the producer
//!   parks on a full one; both are futex waits, so an idle pool costs no CPU.
//!   There is no `yield` loop and no `while (!flag) {}`.
//! * **Batch before locking.** A producer hands over as many ranges as fit in
//!   one critical section; the lock is held only for registration, never while
//!   a task runs.
//! * **Wait group, not N joins.** Every submitted range increments one counter;
//!   the worker that finishes the last range wakes the waiter. `wait` counts
//!   down to zero exactly once.
//! * **Merge in submission order.** Each `Task` carries the slot its result is
//!   written to (`out`, indexed by `Task.index`), so the merged output does not
//!   depend on which worker finished first or how many workers exist.
//! * **Bounded everything.** `threads <= constants.core_count_max`, queue
//!   capacity fixed at init, results written in place. Nothing allocates after
//!   `init`; a full queue blocks the producer instead of growing.
//!
//! Why hand-rolled futexes: Zig 0.17's `std.Io.Mutex`/`std.Io.Condition` take a
//! `std.Io` instance, and a worker pool deliberately has no I/O executor. The
//! primitives below are the minimum that replaces that: one private `FUTEX_WAIT`
//! and one private `FUTEX_WAKE` on a `u32` word each. They are Linux-only; on
//! another host `init` returns `error.UnsupportedPlatform` rather than silently
//! spinning.

const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const posix = std.posix;

const linux = std.os.linux;

/// The shipped default: one worker, so output and speed match a single-threaded
/// run unless `-N` asks for more.
pub const threads_default: u16 = 1;

/// Ranges in flight at once. A few hundred is enough to keep every worker busy
/// while keeping the critical section rare; the ceiling bounds the allocation.
pub const queue_capacity_default: u16 = 256;
pub const queue_capacity_max: u16 = 8192;

/// `-N` may ask for up to this many workers. This is the value of
/// `constants.core_count_max` (1024), repeated as a literal because a file
/// reached through `src/platform/platform_tests.zig` may not import
/// `src/constants.zig` (Zig's module-path rule); `platform_tests.zig` asserts
/// the two agree when the tree is wired together.
pub const threads_max: u16 = 1024;

pub const supported = builtin.os.tag == .linux;

pub const Error = error{
    ThreadsOutOfRange,
    QueueCapacityOutOfRange,
    QueueFull,
    Shutdown,
    UnsupportedPlatform,
} || std.Thread.SpawnError || std.mem.Allocator.Error;

/// One unit of work: a half-open range `[first, last)` and where its result
/// goes. `run` must be free of shared state; it sees only its own range and the
/// context the caller chose, which is how per-worker arrays stay per-worker.
pub const Task = struct {
    /// Position in the merged output; the worker writes `out[index]`'s slot.
    index: u32,
    first: usize,
    last: usize,
    run: *const fn (context: *anyopaque, first: usize, last: usize) u64,
    context: *anyopaque,
    /// Where the worker stores the result. Points at the caller's output array,
    /// so merging is the array itself: submission order, not completion order.
    out: *u64,
};

/// Worker threads parking on a bounded queue of `Task`s.
pub const Pool = struct {
    gpa: std.mem.Allocator,
    threads: []std.Thread,
    /// Ring buffer of ranges; `head` is the next range to run, `len` how many
    /// are waiting. Capacity is fixed by `init`.
    queue: []Task,
    head: usize = 0,
    len: usize = 0,
    state: State = .running,
    mutex: Mutex = .{},
    not_empty: Condition = .{},
    not_full: Condition = .{},
    wait_group: WaitGroup = .{},
    completed: std.atomic.Value(u64) = .init(0),

    const State = enum { running, shutdown };

    /// Initializes `pool` in place and starts `threads` workers over a queue of
    /// `ranges_max` ranges. Both are bounds the caller states; neither grows
    /// later. The pool is initialized through a pointer because its workers keep
    /// it for as long as they run: a pool returned by value would move and the
    /// workers would hold a pointer to a dead copy.
    pub fn init(pool: *Pool, gpa: std.mem.Allocator, threads: u16, ranges_max: u16) Error!void {
        assert(threads_max == 1024);
        if (!supported) return error.UnsupportedPlatform;
        if (threads == 0) return error.ThreadsOutOfRange;
        if (threads > threads_max) return error.ThreadsOutOfRange;
        if (ranges_max == 0) return error.QueueCapacityOutOfRange;
        if (ranges_max > queue_capacity_max) return error.QueueCapacityOutOfRange;

        const queue = try gpa.alloc(Task, ranges_max);
        errdefer gpa.free(queue);
        const handles = try gpa.alloc(std.Thread, threads);
        errdefer gpa.free(handles);

        pool.* = .{
            .gpa = gpa,
            .threads = handles,
            .queue = queue,
        };
        // Spawn one at a time; on failure, stop the ones already running so the
        // error path owns nothing.
        var started: usize = 0;
        errdefer {
            pool.stop_workers();
            for (handles[0..started]) |handle| handle.join();
        }
        while (started < handles.len) : (started += 1) {
            handles[started] = try std.Thread.spawn(.{}, worker_main, .{pool});
        }
        assert(pool.threads.len == threads);
        assert(pool.queue.len == ranges_max);
    }

    pub fn deinit(pool: *Pool) void {
        assert(pool.started_workers());
        pool.stop_workers();
        for (pool.threads) |handle| handle.join();
        // Idle workers have parked on the futex; the join above proves they
        // left before the storage goes away.
        const queue = pool.queue;
        const threads = pool.threads;
        pool.queue = &.{};
        pool.threads = &.{};
        pool.gpa.free(queue);
        pool.gpa.free(threads);
    }

    fn started_workers(pool: *const Pool) bool {
        return pool.threads.len > 0 and pool.state == .running;
    }

    pub fn thread_count(pool: *const Pool) u16 {
        assert(pool.threads.len > 0);
        assert(pool.threads.len <= threads_max);
        return @intCast(pool.threads.len);
    }

    pub fn queue_capacity(pool: *const Pool) usize {
        assert(pool.queue.len > 0);
        assert(pool.queue.len <= queue_capacity_max);
        return pool.queue.len;
    }

    /// Ranges submitted and not yet finished. Reads the wait group, so it
    /// counts work in the queue and work running.
    pub fn pending(pool: *const Pool) u32 {
        assert(pool.queue.len > 0);
        assert(pool.threads.len > 0);
        return pool.wait_group.count();
    }

    pub fn completed_count(pool: *const Pool) u64 {
        assert(pool.queue.len > 0);
        assert(pool.threads.len > 0);
        return pool.completed.load(.acquire);
    }

    /// Hands over `tasks`, blocking while the queue is full. The ranges are
    /// registered and the wait-group counter is raised inside one critical
    /// section, before any worker can see them.
    pub fn submit(pool: *Pool, task: Task) Error!void {
        assert(task.first <= task.last);
        assert(pool.queue.len > 0);
        assert(pool.threads.len > 0);
        try pool.submit_range(&[_]Task{task});
    }

    pub fn submit_range(pool: *Pool, tasks: []const Task) Error!void {
        var submitted: usize = 0;
        while (submitted < tasks.len) {
            pool.mutex.lock();
            if (pool.state == .shutdown) {
                pool.mutex.unlock();
                return error.Shutdown;
            }
            // Batch: as many ranges as fit, then one wakeup set for all of them.
            const room = @min(pool.queue.len - pool.len, tasks.len - submitted);
            var index: usize = 0;
            while (index < room) : (index += 1) {
                const tail = (pool.head + pool.len) % pool.queue.len;
                pool.queue[tail] = tasks[submitted + index];
                pool.len += 1;
            }
            submitted += room;
            if (room > 0) {
                pool.wait_group.add(@intCast(room));
                assert(pool.len <= pool.queue.len);
                pool.not_empty.signal_n(@intCast(@min(room, pool.threads.len)));
            }
            pool.mutex.unlock();
            if (submitted < tasks.len) pool.await_room();
        }
        assert(submitted == tasks.len);
    }

    fn await_room(pool: *Pool) void {
        pool.mutex.lock();
        // Park on the queue rather than retrying: the worker that frees a slot
        // signals `not_full` inside its own critical section.
        while (pool.len == pool.queue.len and pool.state == .running) {
            pool.not_full.wait(&pool.mutex);
        }
        pool.mutex.unlock();
    }

    /// The wait group: returns when every submitted range has finished. The
    /// merged results are complete at that point, in submission order.
    pub fn wait(pool: *Pool) void {
        assert(pool.queue.len > 0);
        pool.wait_group.wait();
        assert(pool.pending() == 0);
    }

    fn stop_workers(pool: *Pool) void {
        pool.mutex.lock();
        pool.state = .shutdown;
        // Wake every parked worker: chained wakeups would be slower here, and
        // this happens once per process.
        pool.not_empty.broadcast();
        pool.not_full.broadcast();
        pool.mutex.unlock();
    }

    fn worker_main(pool: *Pool) void {
        assert(pool.queue.len > 0);
        while (true) {
            pool.mutex.lock();
            while (pool.len == 0 and pool.state == .running) pool.not_empty.wait(&pool.mutex);
            if (pool.len == 0) {
                // Shutdown with nothing left: the workers drain first, so a
                // clean shutdown never drops a submitted range.
                pool.mutex.unlock();
                return;
            }
            const task = pool.queue[pool.head];
            pool.head = (pool.head + 1) % pool.queue.len;
            pool.len -= 1;
            // Registration is over; the run happens outside the lock.
            pool.not_full.signal();
            pool.mutex.unlock();

            const result = task.run(task.context, task.first, task.last);
            task.out.* = result;
            _ = pool.completed.fetchAdd(1, .monotonic);
            pool.wait_group.done();
        }
    }
};

/// A countdown that parks its waiter: `add` before publishing work, `done` per
/// finished unit, `wait` returns when the count is zero. The counter is the
/// futex word, so a completion costs one atomic decrement and the last one adds
/// one futex wake.
pub const WaitGroup = struct {
    pending: std.atomic.Value(u32) = .init(0),

    pub fn add(group: *WaitGroup, units: u32) void {
        assert(units > 0);
        const previous = group.pending.fetchAdd(units, .acq_rel);
        assert(previous <= std.math.maxInt(u32) - units);
    }

    pub fn done(group: *WaitGroup) void {
        const previous = group.pending.fetchSub(1, .acq_rel);
        assert(previous > 0);
        // Wake every waiter, so the pool's `wait` and an observer both see it.
        if (previous == 1) futex_wake(&group.pending, std.math.maxInt(u32));
    }

    pub fn wait(group: *WaitGroup) void {
        assert(@intFromPtr(group) % @alignOf(WaitGroup) == 0);
        assert(@intFromPtr(&group.pending) % @alignOf(std.atomic.Value(u32)) == 0);
        while (true) {
            const outstanding = group.pending.load(.acquire);
            if (outstanding == 0) return;
            futex_wait(&group.pending, outstanding);
        }
    }

    pub fn count(group: *const WaitGroup) u32 {
        assert(@intFromPtr(group) % @alignOf(WaitGroup) == 0);
        assert(@intFromPtr(&group.pending) % @alignOf(std.atomic.Value(u32)) == 0);
        return group.pending.load(.acquire);
    }
};

/// A futex mutex with three states, so `unlock` wakes exactly one waiter and
/// only when one exists.
pub const Mutex = struct {
    state: std.atomic.Value(u32) = .init(@backingInt(State.unlocked)),

    const State = enum(u32) { unlocked, locked_once, contended };

    pub fn lock(mutex: *Mutex) void {
        assert(@intFromPtr(mutex) % @alignOf(Mutex) == 0);
        assert(@intFromPtr(&mutex.state) % @alignOf(std.atomic.Value(u32)) == 0);
        if (mutex.state.cmpxchgStrong(
            @backingInt(State.unlocked),
            @backingInt(State.locked_once),
            .acquire,
            .monotonic,
        ) == null) return;
        // Slow path: announce contention, then park. The swap retry is what
        // makes a lost wakeup impossible: a waiter re-checks the word after
        // every park.
        while (mutex.state.swap(@backingInt(State.contended), .acquire) !=
            @backingInt(State.unlocked))
        {
            futex_wait(&mutex.state, @backingInt(State.contended));
        }
    }

    pub fn unlock(mutex: *Mutex) void {
        assert(@intFromPtr(mutex) % @alignOf(Mutex) == 0);
        assert(@intFromPtr(&mutex.state) % @alignOf(std.atomic.Value(u32)) == 0);
        switch (mutex.state.swap(@backingInt(State.unlocked), .release)) {
            @backingInt(State.unlocked) => unreachable, // unlocked twice
            @backingInt(State.locked_once) => {},
            else => futex_wake(&mutex.state, 1),
        }
    }
};

/// A condition variable over a condition counter: `waiting` registers a
/// sleeper, `signals` holds owed wakeups. A signaler checks `waiting` before
/// touching `signals`, so signalling an empty condition costs one load.
pub const Condition = struct {
    waiting: std.atomic.Value(u32) = .init(0),
    signals: std.atomic.Value(u32) = .init(0),

    pub fn wait(condition: *Condition, mutex: *Mutex) void {
        _ = condition.waiting.fetchAdd(1, .seq_cst);
        mutex.unlock();
        while (true) {
            const owed = condition.signals.load(.seq_cst);
            if (owed == 0) {
                futex_wait(&condition.signals, 0);
                continue;
            }
            // Consume one wakeup; a racing waiter may have taken it first.
            if (condition.signals.cmpxchgStrong(owed, owed - 1, .seq_cst, .seq_cst) == null) break;
        }
        mutex.lock();
        _ = condition.waiting.fetchSub(1, .seq_cst);
        assert(condition.waiting.load(.seq_cst) < std.math.maxInt(u32));
    }

    pub fn signal(condition: *Condition) void {
        assert(@intFromPtr(condition) % @alignOf(Condition) == 0);
        assert(@intFromPtr(&condition.signals) % @alignOf(std.atomic.Value(u32)) == 0);
        condition.signal_n(1);
    }

    pub fn signal_n(condition: *Condition, count: u32) void {
        assert(@intFromPtr(condition) % @alignOf(Condition) == 0);
        assert(@intFromPtr(&condition.signals) % @alignOf(std.atomic.Value(u32)) == 0);
        if (count == 0) return;
        if (condition.waiting.load(.seq_cst) == 0) return; // nobody to wake
        _ = condition.signals.fetchAdd(count, .seq_cst);
        futex_wake(&condition.signals, count);
    }

    pub fn broadcast(condition: *Condition) void {
        assert(@intFromPtr(condition) % @alignOf(Condition) == 0);
        assert(@intFromPtr(&condition.signals) % @alignOf(std.atomic.Value(u32)) == 0);
        const count = condition.waiting.load(.seq_cst);
        if (count == 0) return;
        _ = condition.signals.fetchAdd(count, .seq_cst);
        futex_wake(&condition.signals, count);
    }
};

fn futex_wait(word: *const std.atomic.Value(u32), expected: u32) void {
    assert(supported);
    const rc = linux.futex_4arg(@ptrCast(word), .{ .cmd = .WAIT, .private = true }, expected, null);
    switch (posix.errno(rc)) {
        // Woken, value already changed, or a signal interrupted the park.
        .SUCCESS, .AGAIN, .INTR => {},
        else => unreachable, // a private futex wait cannot otherwise fail
    }
}

fn futex_wake(word: *const std.atomic.Value(u32), count: u32) void {
    assert(supported);
    assert(count > 0);
    const rc = linux.futex_3arg(@ptrCast(word), .{ .cmd = .WAKE, .private = true }, count);
    switch (posix.errno(rc)) {
        .SUCCESS, .INVAL, .AGAIN => {},
        else => unreachable,
    }
}

test "the wait group counts down to zero and parks its waiter" {
    if (!supported) return error.SkipZigTest;
    var group: WaitGroup = .{};
    try std.testing.expectEqual(@as(u32, 0), group.count());
    group.add(3);
    try std.testing.expectEqual(@as(u32, 3), group.count());
    group.done();
    group.done();
    try std.testing.expectEqual(@as(u32, 1), group.count());
    // `wait` on a nonzero count would park, so the test finishes it first.
    group.done();
    group.wait();
    try std.testing.expectEqual(@as(u32, 0), group.count());
}

test "a mutex and condition hand a value between two threads" {
    if (!supported) return error.SkipZigTest;
    const Shared = struct {
        mutex: Mutex = .{},
        condition: Condition = .{},
        value: u64 = 0,
        fn publish(self: *@This()) void {
            self.mutex.lock();
            self.value = 42;
            self.condition.signal();
            self.mutex.unlock();
        }
        fn await(self: *@This()) u64 {
            self.mutex.lock();
            while (self.value == 0) self.condition.wait(&self.mutex);
            const value = self.value;
            self.mutex.unlock();
            return value;
        }
    };
    var shared: Shared = .{};
    const thread = try std.Thread.spawn(.{}, Shared.publish, .{&shared});
    defer thread.join();
    try std.testing.expectEqual(@as(u64, 42), shared.await());
}

fn cpu_time_ns() u64 {
    var usage: linux.rusage = undefined;
    const rc = linux.getrusage(0, &usage); // 0 == RUSAGE_SELF
    assert(posix.errno(rc) == .SUCCESS);
    const user = @as(i128, usage.utime.sec) * std.time.ns_per_s +
        @as(i128, usage.utime.usec) * 1000;
    const system = @as(i128, usage.stime.sec) * std.time.ns_per_s +
        @as(i128, usage.stime.usec) * 1000;
    return @intCast(user + system);
}

fn wall_time_ns() u64 {
    var now: linux.timespec = undefined;
    const rc = linux.clock_gettime(.MONOTONIC, &now);
    assert(posix.errno(rc) == .SUCCESS);
    return @intCast(@as(i128, now.sec) * std.time.ns_per_s + @as(i128, now.nsec));
}

fn sleep_ms(milliseconds: u64) void {
    const request = linux.timespec{
        .sec = @intCast(milliseconds / 1000),
        .nsec = @intCast((milliseconds % 1000) * std.time.ns_per_ms),
    };
    const rc = linux.nanosleep(&request, null);
    assert(posix.errno(rc) == .SUCCESS or posix.errno(rc) == .INTR);
}

fn square_sum(context: *anyopaque, first: usize, last: usize) u64 {
    const scale = @as(*const u64, @ptrCast(@alignCast(context))).*;
    var total: u64 = 0;
    for (first..last) |index| {
        total +%= (index *% scale) ^ (index >> 3);
    }
    return total;
}

test "one worker runs a range and stores the result at its index" {
    if (!supported) return error.SkipZigTest;
    var pool: Pool = undefined;
    try pool.init(std.testing.allocator, threads_default, 8);
    defer pool.deinit();
    try std.testing.expectEqual(threads_default, pool.thread_count());
    try std.testing.expectEqual(@as(usize, 8), pool.queue_capacity());

    var scale: u64 = 3;
    var result: u64 = 0;
    try pool.submit(.{
        .index = 0,
        .first = 0,
        .last = 10,
        .run = square_sum,
        .context = &scale,
        .out = &result,
    });
    try std.testing.expect(pool.pending() == 1);
    pool.wait();
    try std.testing.expectEqual(@as(u32, 0), pool.pending());
    try std.testing.expectEqual(square_sum(&scale, 0, 10), result);
    try std.testing.expectEqual(@as(u64, 1), pool.completed_count());
}

test "the queue bounds threads and capacity" {
    if (!supported) return error.SkipZigTest;
    var rejected: Pool = undefined;
    try std.testing.expectError(
        error.ThreadsOutOfRange,
        rejected.init(std.testing.allocator, 0, 4),
    );
    try std.testing.expectError(
        error.ThreadsOutOfRange,
        rejected.init(std.testing.allocator, threads_max + 1, 4),
    );
    try std.testing.expectError(
        error.QueueCapacityOutOfRange,
        rejected.init(std.testing.allocator, 1, 0),
    );
    try std.testing.expectError(
        error.QueueCapacityOutOfRange,
        rejected.init(std.testing.allocator, 1, queue_capacity_max + 1),
    );
    // A pool of 16 threads is within the documented ceiling and joins cleanly.
    var pool: Pool = undefined;
    try pool.init(std.testing.allocator, 16, 4);
    defer pool.deinit();
    try std.testing.expectEqual(@as(u16, 16), pool.thread_count());
}

test "an idle pool spends no measurable CPU" {
    if (!supported) return error.SkipZigTest;
    var pool: Pool = undefined;
    try pool.init(std.testing.allocator, 16, 64);
    defer pool.deinit();
    // Wake every worker once so the measurement is of parked workers, not of
    // threads that have not started yet.
    var scale: u64 = 1;
    var output: [64]u64 = undefined;
    var tasks: [64]Task = undefined;
    for (&tasks, 0..) |*task, index| {
        task.* = .{
            .index = @intCast(index),
            .first = index,
            .last = index + 1,
            .run = square_sum,
            .context = &scale,
            .out = &output[index],
        };
    }
    try pool.submit_range(&tasks);
    pool.wait();

    const cpu_before = cpu_time_ns();
    const wall_before = wall_time_ns();
    sleep_ms(100);
    const wall_idle_ns = wall_time_ns() - wall_before;
    const cpu_idle_ns = cpu_time_ns() - cpu_before;
    const per_second = @as(f64, @floatFromInt(cpu_idle_ns)) * 100.0 /
        @as(f64, @floatFromInt(@max(wall_idle_ns, 1)));
    std.debug.print(
        "idle pool: 16 workers, wall {d} ms, cpu {d} ms ({d:.2}% of one core)\n",
        .{ wall_idle_ns / std.time.ns_per_ms, cpu_idle_ns / std.time.ns_per_ms, per_second },
    );
    // A spinning pool of 16 threads would burn ~16 cores; parked threads burn
    // essentially nothing. The bound is loose on purpose (scheduler noise).
    try std.testing.expect(cpu_idle_ns < wall_idle_ns / 2);
}
