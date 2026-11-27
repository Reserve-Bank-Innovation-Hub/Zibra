// SPDX-License-Identifier: Apache-2.0

//! The one I/O interface every caller uses.
//!
//! Nothing outside `src/platform/io/` branches on the host. `init` selects a
//! backend exactly once (io_uring when the kernel allows it, `read`/`write`
//! otherwise), stores the choice in the returned `Io`, and `describe()` reports
//! it for `-verbose` output. Every call afterwards is a dispatch on that stored
//! field; there is no per-call detection and no allocation.
//!
//! Two shapes are offered:
//!
//! * single operations (`read`, `write`) for one buffer;
//! * batches (`submit`, then `wait`) for the data plane, where many operations
//!   are queued and their completions are read back in bounded batches. Batch
//!   completions are indexed by submission order (`Completion.index`), so the
//!   caller's merge is independent of the order the kernel finished them in.
//!
//! Bounds: a batch holds at most `queue_depth_max` operations, matching the
//! ring depth, and the synchronous fallback stores its completions in a
//! fixed array of that size. Exhaustion is `error.QueueFull`, never growth.
//!
//! The file descriptor carries no ownership: `close` is explicit, mirroring the
//! underlying POSIX shape, so an error path can always name the descriptor it
//! leaves open.

const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");
const posix = std.posix;

const buffer = @import("buffer.zig");
const io_posix = @import("io_posix.zig");
const io_uring = @import("io_uring.zig");

/// Operations in one batch. The ring is created with this depth, so a batch
/// never needs to be split across submissions.
pub const queue_depth_max: usize = 1024;

/// Ring depth requested at startup: a power of two, small enough to cost three
/// pages of ring memory, large enough that a directory scan is one submission.
pub const queue_depth_default: u32 = 256;

/// What the caller asked for. `.auto` is the shipped default; `.posix` exists
/// so the fallback is exercised by a test and by `-io=posix` rather than
/// rotting; `.uring` forces the fast path and fails loudly when it is absent.
pub const Selection = enum { auto, uring, posix };

/// What `init` actually chose. Stored once.
pub const Backend = enum { uring, posix };

/// An open file descriptor. The I/O layer borrows it; the caller closes it.
pub const File = struct {
    fd: posix.fd_t = -1,

    /// Open relative to the working directory, POSIX `AT_FDCWD`.
    pub const cwd: File = .{ .fd = posix.AT.FDCWD };
    pub const stdin: File = .{ .fd = posix.STDIN_FILENO };
    pub const stdout: File = .{ .fd = posix.STDOUT_FILENO };
    pub const stderr: File = .{ .fd = posix.STDERR_FILENO };

    pub fn is_open(file: File) bool {
        assert(file.fd >= -1 or file.fd == posix.AT.FDCWD);
        return file.fd >= 0;
    }

    pub fn handle(file: File) posix.fd_t {
        assert(file.is_open());
        return file.fd;
    }

    /// Same as `handle`; named for the batch path, which consumes the value
    /// once and must not keep the descriptor.
    pub fn take(file: File) posix.fd_t {
        assert(file.fd >= 0);
        assert(file.is_open());
        return file.handle();
    }

    pub fn eql(a: File, b: File) bool {
        assert(a.fd >= -1 or a.fd == posix.AT.FDCWD);
        assert(b.fd >= -1 or b.fd == posix.AT.FDCWD);
        return a.fd == b.fd;
    }
};

pub const Kind = enum { read, write };

/// One queued operation. `offset` null means "the descriptor's current
/// position" (sockets, pipes, stdio); a value selects `pread`/`pwrite`.
pub const Op = struct {
    kind: Kind,
    file: File,
    offset: ?u64 = null,
    /// For `.read` the buffer is written; for `.write` it is only read. One
    /// mutable slice type serves both directions, so a write caller casts.
    buffer: []u8,
};

/// A completion's payload: bytes transferred, or the raw errno the kernel
/// reported (positive, as `errno` numbers are). Zero bytes is end of file,
/// which is a success, not a failure. The fallback's shape is reused verbatim
/// so both backends fill the same type.
pub const Outcome = io_posix.Outcome;

pub const Completion = struct {
    /// Position of the operation in the batch it was submitted with.
    index: u32,
    outcome: Outcome,
};

pub const OpenOptions = io_posix.OpenOptions;

pub const Error = io_uring.Error || error{
    QueueFull,
    /// A forced backend is not available on this host.
    UringUnavailable,
};

pub const InitError = Error;

pub const Io = struct {
    /// What was requested; kept so diagnostics can say "auto fell back".
    selection: Selection,
    /// What was chosen. Never changes after `init`.
    backend: Backend,
    /// Present exactly when `backend == .uring`.
    uring: ?io_uring.Uring = null,
    /// Why `.auto` did not get io_uring, for `-verbose`; null when it did or
    /// when the caller forced `.posix`.
    fallback: ?io_uring.Unavailable = null,
    /// Completions of the synchronous backend, produced by `submit`.
    synchronous: [queue_depth_max]Completion = undefined,
    /// Operations submitted and not yet collected by `wait`.
    submitted: usize = 0,

    /// Probes the host once and freezes the choice. `.auto` falls back to
    /// `read`/`write` on EPERM, ENOSYS, EMFILE, ENOMEM or a failed mmap;
    /// `.uring` reports the error instead, so a benchmark that asks for the
    /// fast path never silently measures the fallback.
    pub fn init(selection: Selection) InitError!Io {
        assert(@backingInt(selection) <= @backingInt(Selection.posix));
        assert(queue_depth_default >= io_uring.entries_min);
        assert(queue_depth_default <= io_uring.entries_max);
        switch (selection) {
            .posix => return .{ .selection = selection, .backend = .posix },
            .uring => {
                const ring = io_uring.Uring.init(queue_depth_default) catch |err| return err;
                return .{ .selection = selection, .backend = .uring, .uring = ring };
            },
            .auto => {
                // Probe with the smallest depth this configuration needs, once.
                const probe = io_uring.probe(queue_depth_default);
                switch (probe) {
                    .unavailable => |why| return .{
                        .selection = selection,
                        .backend = .posix,
                        .fallback = why,
                    },
                    .available => {},
                }
                const ring = io_uring.Uring.init(queue_depth_default) catch |err| return .{
                    .selection = selection,
                    .backend = .posix,
                    .fallback = .{ .reason = io_uring.reason_for(err), .errno = 0 },
                };
                return .{ .selection = selection, .backend = .uring, .uring = ring };
            },
        }
    }

    pub fn deinit(self: *Io) void {
        assert((self.backend == .uring) == (self.uring != null));
        assert(self.submitted <= queue_depth_max);
        if (self.uring) |*ring| ring.deinit();
        self.uring = null;
    }

    /// The backend name for `-verbose`, the web status line and benchmarks.
    pub fn describe(self: *const Io) []const u8 {
        assert(self.selection != .posix or self.backend == .posix);
        assert(self.uring == null or self.backend == .uring);
        return describe_backend(self.backend);
    }

    pub fn describe_backend(backend: Backend) []const u8 {
        const text = switch (backend) {
            .uring => io_uring.name,
            .posix => io_posix.name,
        };
        assert(text.len > 0);
        assert(text.len <= "io_uring".len);
        return text;
    }

    /// One line naming the choice and, when `.auto` fell back, the reason.
    pub fn describe_choice(self: *const Io, scratch: []u8) []const u8 {
        assert(self.selection != .posix or self.backend == .posix);
        if (self.fallback) |why| {
            return std.fmt.bufPrint(
                scratch,
                "{s} ({s} unavailable: {s})",
                .{ self.describe(), describe_backend(.uring), why.describe() },
            ) catch self.describe();
        }
        return self.describe();
    }

    /// Reads once into `buffer`, up to `buffer.len` bytes; 0 is end of file.
    pub fn read(self: *Io, file: File, target: []u8, offset: ?u64) Error!usize {
        assert(file.is_open());
        assert(target.len <= buffer.bytes_max_limit);
        if (offset) |o| assert(o <= @as(u64, std.math.maxInt(posix.off_t)));
        assert(self.submitted == 0);
        var ops = [_]Op{.{ .kind = .read, .file = file, .offset = offset, .buffer = target }};
        var completions: [1]Completion = undefined;
        try self.execute(&ops, &completions);
        return payload(completions[0].outcome);
    }

    /// Writes all of `bytes`, completing partial writes in bounded batches.
    pub fn write(self: *Io, file: File, bytes: []const u8, offset: ?u64) Error!usize {
        var written: usize = 0;
        while (written < bytes.len) {
            const rest = bytes[written..];
            const chunk = rest[0..@min(rest.len, 1 << 20)];
            var ops = [_]Op{.{
                .kind = .write,
                .file = file,
                .offset = if (offset) |o| o + written else null,
                .buffer = @constCast(chunk),
            }};
            var completions: [1]Completion = undefined;
            try self.execute(&ops, &completions);
            const n = try payload(completions[0].outcome);
            if (n == 0) return error.InputOutput; // a write that makes no progress
            written += n;
        }
        assert(written == bytes.len);
        return written;
    }

    /// Reads into a fixed-capacity buffer, appending to its current contents.
    /// Returns 0 at end of file or when the buffer is full.
    pub fn read_into(
        self: *Io,
        file: File,
        target: *buffer.Buffer,
        offset: ?u64,
    ) Error!usize {
        assert(target.len_bytes() <= target.capacity());
        const free = target.bytes_free();
        if (free.len == 0) return 0;
        const n = try self.read(file, free, offset);
        target.advance(n);
        assert(n <= free.len);
        return n;
    }

    /// Queues `ops` for execution; `wait` collects the completions. Bounded by
    /// `queue_depth_max`, and one batch must be collected before the next is
    /// submitted (`error.QueueFull` otherwise).
    pub fn submit(self: *Io, ops: []const Op) Error!void {
        assert(self.submitted == 0);
        if (ops.len == 0) return;
        if (ops.len > queue_depth_max) return error.QueueFull;
        switch (self.backend) {
            .uring => {
                const ring = &(self.uring orelse return error.UringUnavailable);
                for (ops, 0..) |op, index| {
                    // A batch longer than the ring depth is split inside
                    // `queue`, which submits the staged SQEs when they fill.
                    try ring.queue(op, @intCast(index));
                }
                try ring.flush();
            },
            .posix => {
                // No queue exists here, so the fallback executes immediately and
                // stores the outcomes; `wait` then hands them back in order.
                for (ops, 0..) |op, index| {
                    const outcome: Outcome = switch (op.kind) {
                        .read => io_posix.read_outcome(op.file.take(), op.offset, op.buffer),
                        .write => io_posix.write_outcome(op.file.take(), op.offset, op.buffer),
                    };
                    self.synchronous[index] = .{ .index = @intCast(index), .outcome = outcome };
                }
            },
        }
        self.submitted = ops.len;
        assert(self.submitted <= queue_depth_max);
    }

    /// Collects every completion of the last `submit`, parking when none is
    /// ready yet. Returns the number of completions written to `completions`,
    /// which equals the number submitted.
    pub fn wait(self: *Io, completions: []Completion) Error!usize {
        const pending = self.submitted;
        if (pending > completions.len) return error.QueueFull;
        switch (self.backend) {
            .uring => {
                const ring = &(self.uring orelse return error.UringUnavailable);
                var collected: usize = 0;
                while (collected < pending) {
                    // Bounded batch: never ask the kernel for more than fits.
                    const batch = completions[collected..pending];
                    const n = try ring.collect(batch, .wait);
                    if (n == 0) return error.UnexpectedCompletion;
                    collected += n;
                    self.submitted -= n;
                }
                assert(self.submitted == 0);
            },
            .posix => {
                @memcpy(completions[0..pending], self.synchronous[0..pending]);
                self.submitted = 0;
            },
        }
        assert(self.submitted == 0);
        return pending;
    }

    /// `submit` then `wait`: the common case, one round trip per batch.
    pub fn execute(self: *Io, ops: []const Op, completions: []Completion) Error!void {
        assert(ops.len == completions.len);
        assert(ops.len <= queue_depth_max);
        try self.submit(ops);
        const count = try self.wait(completions);
        assert(count == ops.len);
    }

    /// Opens `path` relative to `directory` with `O_CLOEXEC` on both backends.
    pub fn open_file(
        self: *Io,
        directory: File,
        path: []const u8,
        options: OpenOptions,
    ) Error!File {
        assert(self.submitted == 0);
        assert(path.len > 0);
        if (self.backend == .uring) {
            const ring = &(self.uring orelse return error.UringUnavailable);
            const fd = try ring.open(directory.take(), path, options);
            const file: File = .{ .fd = fd };
            assert(file.is_open());
            return file;
        }
        const fd = try io_posix.open(directory.take(), path, options);
        const file: File = .{ .fd = fd };
        assert(file.is_open());
        return file;
    }

    /// Closes a descriptor opened by `open_file`. Not retried versus `EINTR`:
    /// POSIX leaves the descriptor state unspecified after an interrupted close.
    pub fn close(self: *Io, file: File) void {
        assert(self.submitted == 0);
        if (file.is_open()) io_posix.close(file.fd);
    }
};

fn payload(outcome: Outcome) Error!usize {
    return switch (outcome) {
        .bytes => |n| n,
        .failure => |errno| error_from_errno(errno),
    };
}

pub fn error_from_errno(errno: i32) Error {
    assert(errno > 0);
    const value = (std.enums.fromInt(posix.E, errno) orelse return error.Unexpected);
    return io_posix.map_errno(value);
}

test "forcing posix selects the fallback and names it" {
    var io = try Io.init(.posix);
    defer io.deinit();
    try std.testing.expectEqual(Selection.posix, io.selection);
    try std.testing.expectEqual(Backend.posix, io.backend);
    try std.testing.expectEqualStrings("posix", io.describe());
    try std.testing.expect(io.uring == null);
    try std.testing.expect(io.fallback == null);
}

test "auto always names the backend it picked" {
    var io = try Io.init(.auto);
    defer io.deinit();
    const name = io.describe();
    const expected_uring = std.mem.eql(u8, name, "io_uring");
    const expected_posix = std.mem.eql(u8, name, "posix");
    try std.testing.expect(expected_uring or expected_posix);
    var scratch: [128]u8 = undefined;
    const choice = io.describe_choice(&scratch);
    try std.testing.expect(std.mem.startsWith(u8, choice, name));
    if (io.backend == .posix) try std.testing.expect(io.fallback != null);
}

test "errno values map to handled errors" {
    const again: i32 = @backingInt(posix.E.AGAIN);
    const access: i32 = @backingInt(posix.E.ACCES);
    try std.testing.expectError(error.WouldBlock, payload(.{ .failure = again }));
    try std.testing.expectError(error.AccessDenied, payload(.{ .failure = access }));
    try std.testing.expectEqual(@as(usize, 0), try payload(.{ .bytes = 0 }));
    try std.testing.expectEqual(error.Unexpected, error_from_errno(0x7fff_fffe));
}
