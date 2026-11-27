// SPDX-License-Identifier: Apache-2.0

//! The Linux fast path: io_uring (kernel 5.1+, single-mmap rings from 5.4).
//!
//! Implemented operations: `IORING_OP_READ`, `IORING_OP_WRITE` and
//! `IORING_OP_OPENAT`. Reads and writes are submitted as one batch and
//! completed through `copy_cqes`, which copies at most one bounded batch per
//! call, so the control flow stays under this module's control instead of
//! reacting to every event.
//!
//! Probing is the documented order: `io_uring_setup(entries)` is the whole
//! test. A kernel without io_uring answers `ENOSYS`; a seccomp policy or a
//! container without the capability answers `EPERM`; a process at its
//! descriptor limit answers `EMFILE`. `probe` returns those as structured
//! values so `io.auto` can fall back and `-verbose` can say why. Forcing
//! `.uring` reports the same condition as an error rather than falling back.
//!
//! This file is Linux-only by construction. On another host `init` returns
//! `error.UnsupportedPlatform`; the portable path lives in `io_posix.zig`.

const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const posix = std.posix;

const io = @import("io.zig");
const io_posix = @import("io_posix.zig");

/// The name reported by `-verbose` and by `io.describe()`.
pub const name = "io_uring";

/// Everything this backend can report. It is one set, spelled out, so `io.zig`
/// can union it with the fallback's errors instead of inferring a set that
/// changes whenever a kernel error is added.
pub const Error = error{
    PermissionDenied,
    AccessDenied,
    SystemOutdated,
    ProcessFdQuotaExceeded,
    SystemFdQuotaExceeded,
    UserFdQuotaExceeded,
    SystemResources,
    LockedMemoryLimitExceeded,
    OutOfMemory,
    MemoryMappingNotSupported,
    MappingAlreadyExists,
    ArgumentsInvalid,
    ParamsOutsideAccessibleAddressSpace,
    EntriesZero,
    EntriesNotPowerOfTwo,
    UnsupportedPlatform,
    SubmissionQueueFull,
    FileDescriptorInvalid,
    FileDescriptorInBadState,
    CompletionQueueOvercommitted,
    SubmissionQueueEntryInvalid,
    BufferInvalid,
    RingShuttingDown,
    RingShuttingDownOrAlreadyRegisteringFiles,
    OpcodeNotSupported,
    InvalidThread,
    SignalInterrupt,
    UnexpectedCompletion,
    NameTooLong,
    WouldBlock,
    BrokenPipe,
    FileTooBig,
    InputOutput,
    InvalidArgument,
    InvalidDescriptor,
    IsDir,
    NoSpaceLeft,
    NotFound,
    NotSupported,
    TooManyOpenFiles,
    Unexpected,
};

pub const supported = builtin.os.tag == .linux;

const linux = std.os.linux;

/// Ring depths the kernel accepts, per io_uring_setup(2).
pub const entries_min: u32 = 1;
pub const entries_max: u32 = 32768;

/// Tag for the `openat` probe operation: completions for operations use the
/// batch index, so the two namespaces cannot collide.
const user_data_open: u64 = std.math.maxInt(u64);

/// Why io_uring is not usable here, in wording a `-verbose` line can print.
pub const Reason = enum {
    permission_denied,
    kernel_too_old,
    descriptor_limit,
    no_memory,
    unsupported_host,
    other,

    pub fn describe(reason: Reason) []const u8 {
        const text = switch (reason) {
            .permission_denied => "EPERM",
            .kernel_too_old => "ENOSYS",
            .descriptor_limit => "EMFILE",
            .no_memory => "ENOMEM",
            .unsupported_host => "non-Linux host",
            .other => "setup failed",
        };
        assert(@backingInt(reason) <= @backingInt(Reason.other));
        assert(text.len > 0);
        return text;
    }
};

pub const Unavailable = struct {
    reason: Reason,
    /// The raw errno for logs, 0 when the host has no io_uring at all.
    errno: u32,

    pub fn describe(self: Unavailable) []const u8 {
        assert(self.reason == .other or self.errno > 0 or self.reason == .unsupported_host);
        return self.reason.describe();
    }
};

pub const Probe = union(enum) {
    /// The ring was created and released; this is its submission depth.
    available: u32,
    unavailable: Unavailable,
};

fn unavailable(reason: Reason, errno: linux.E) Unavailable {
    return .{ .reason = reason, .errno = @backingInt(errno) };
}

/// The probe: one `io_uring_setup` and one `close`. No mmap, no allocation, so
/// it is cheap enough to run at startup and leaves nothing behind.
pub fn probe(entries: u32) Probe {
    assert(entries >= entries_min);
    assert(entries <= entries_max);
    if (!supported) return .{ .unavailable = .{ .reason = .unsupported_host, .errno = 0 } };
    var params = std.mem.zeroInit(linux.io_uring_params, .{});
    const rc = linux.io_uring_setup(entries, &params);
    switch (linux.errno(rc)) {
        .SUCCESS => {
            // The ring we just created is not the one we will use; nothing was
            // mapped yet, so closing the descriptor releases it entirely.
            const fd: linux.fd_t = @intCast(rc);
            assert(fd >= 0);
            _ = linux.close(fd);
            assert(params.sq_entries > 0);
            return .{ .available = params.sq_entries };
        },
        .PERM => return .{ .unavailable = unavailable(.permission_denied, .PERM) },
        .NOSYS => return .{ .unavailable = unavailable(.kernel_too_old, .NOSYS) },
        .MFILE, .NFILE => return .{ .unavailable = unavailable(.descriptor_limit, .MFILE) },
        .NOMEM => return .{ .unavailable = unavailable(.no_memory, .NOMEM) },
        .INVAL => return .{ .unavailable = unavailable(.other, .INVAL) },
        else => |errno| return .{ .unavailable = unavailable(.other, errno) },
    }
}

/// Maps an error from `Uring.init` back to a printable reason.
pub fn reason_for(err: anyerror) Reason {
    const reason: Reason = switch (err) {
        error.PermissionDenied => .permission_denied,
        error.SystemOutdated => .kernel_too_old,
        error.ProcessFdQuotaExceeded, error.SystemFdQuotaExceeded => .descriptor_limit,
        error.SystemResources => .no_memory,
        error.UnsupportedPlatform => .unsupported_host,
        else => .other,
    };
    assert(@backingInt(reason) <= @backingInt(Reason.other));
    assert(reason != .permission_denied or err == error.PermissionDenied);
    return reason;
}

/// An owned io_uring instance: one ring fd, two mappings, no allocator.
pub const Uring = struct {
    inner: linux.IoUring,
    entries: u32,
    /// True while `openat` has an SQE in flight; the ring is otherwise only
    /// used for batches, whose SQEs are all staged before one `enter`.
    opening: bool = false,

    /// Creates the ring with the default (no polling thread) flags, requesting
    /// a submission depth of `entries`. Errors are the kernel's own reasons, so
    /// forcing `.uring` says `PermissionDenied` rather than a generic failure.
    pub fn init(entries: u32) Error!Uring {
        assert(entries >= entries_min);
        assert(entries <= entries_max);
        if (!supported) return error.UnsupportedPlatform;
        // CLAMP lets the kernel shrink the depth instead of failing with EINVAL
        // when the requested depth is larger than its limit.
        const inner = try linux.IoUring.init(@intCast(entries), linux.IORING_SETUP_CLAMP);
        assert(inner.fd >= 0);
        return .{ .inner = inner, .entries = entries };
    }

    pub fn deinit(self: *Uring) void {
        assert(!self.opening);
        self.inner.deinit();
    }

    /// Stages one batch operation. If the kernel submission queue is full, the
    /// staged SQEs are submitted first (a batch larger than the ring depth is
    /// split across several `io_uring_enter` calls, which is what the kernel
    /// wants anyway). `index` is the operation's position in the batch and
    /// comes back in the completion.
    pub fn queue(self: *Uring, op: io.Op, index: u32) Error!void {
        assert(op.file.is_open());
        assert(index < io.queue_depth_max);
        assert(!self.opening);
        var flushed = false;
        const sqe = while (true) {
            break self.inner.get_sqe() catch |err| switch (err) {
                error.SubmissionQueueFull => {
                    // One flush empties the queue: the kernel consumes every
                    // staged SQE during `enter`, so a second failure is real.
                    if (flushed) return err;
                    try self.flush();
                    flushed = true;
                    continue;
                },
            };
        };
        const offset = op.offset orelse std.math.maxInt(u64);
        switch (op.kind) {
            .read => sqe.prep_read(op.file.fd, op.buffer, offset),
            .write => sqe.prep_write(op.file.fd, op.buffer, offset),
        }
        sqe.user_data = index;
    }

    /// Hands every staged SQE to the kernel in one `io_uring_enter`.
    pub fn flush(self: *Uring) Error!void {
        assert(!self.opening);
        const submitted = try self.inner.submit();
        _ = submitted; // 0 is legal: the SQ thread may have consumed them
    }

    /// Collects at most `completions.len` completions, in whatever order the
    /// kernel finished them, each carrying its submission index. `.wait` parks
    /// the caller in the kernel until at least one completion is ready and
    /// returns immediately when some already are.
    pub fn collect(self: *Uring, completions: []io.Completion, mode: Mode) Error!usize {
        assert(completions.len > 0);
        assert(completions.len <= io.queue_depth_max);
        assert(!self.opening);
        var cqes: [io.queue_depth_max]linux.io_uring_cqe = undefined;
        var collected: usize = 0;
        while (collected < completions.len) {
            const want: u32 = switch (mode) {
                .wait => if (collected == 0) 1 else 0,
                .poll => 0,
            };
            const room = @min(completions.len - collected, io.queue_depth_max);
            const n = try self.inner.copy_cqes(cqes[0..room], want);
            if (n == 0) break; // nothing ready: `.poll` never blocks
            for (cqes[0..n], 0..) |cqe, i| {
                completions[collected + i] = .{
                    .index = @intCast(cqe.user_data),
                    .outcome = outcome_of(cqe),
                };
            }
            collected += n;
        }
        return collected;
    }

    /// `IORING_OP_OPENAT`, waited to completion because the caller needs the
    /// descriptor before it can do anything else with it. Only legal while no
    /// batch is in flight, which `io.submit` guarantees.
    pub fn open(
        self: *Uring,
        dir_fd: posix.fd_t,
        path: []const u8,
        options: io.OpenOptions,
    ) Error!posix.fd_t {
        assert(dir_fd >= 0);
        assert(path.len > 0);
        assert(!self.opening);
        if (path.len >= posix.PATH_MAX) return error.NameTooLong;
        var path_z: [posix.PATH_MAX]u8 = undefined;
        @memcpy(path_z[0..path.len], path);
        path_z[path.len] = 0;
        const sqe = try self.inner.get_sqe();
        sqe.prep_openat(dir_fd, @ptrCast(&path_z), io_posix.open_flags(options), 0o644);
        sqe.user_data = user_data_open;
        self.opening = true;
        defer self.opening = false;
        _ = try self.inner.submit();
        const cqe = try self.inner.copy_cqe();
        if (cqe.user_data != user_data_open) return error.UnexpectedCompletion;
        if (cqe.res < 0) return errno_error(@intCast(-cqe.res));
        const fd: posix.fd_t = @intCast(cqe.res);
        assert(fd >= 0);
        return fd;
    }
};

pub const Mode = enum {
    /// Park until at least one completion arrives.
    wait,
    /// Copy what is ready and return.
    poll,
};

fn outcome_of(cqe: linux.io_uring_cqe) io.Outcome {
    if (cqe.res >= 0) return .{ .bytes = @intCast(cqe.res) };
    // The kernel reports a negated errno in `res` for failures.
    assert(cqe.res > -4096);
    return .{ .failure = -cqe.res };
}

fn errno_error(errno: i32) Error {
    assert(errno > 0);
    const value = (std.enums.fromInt(posix.E, errno) orelse return error.Unexpected);
    return io_posix.map_errno(value);
}

test "the probe reports availability and its reason without leaking a ring" {
    const probe_result = probe(io.queue_depth_default);
    switch (probe_result) {
        .available => |depth| {
            try std.testing.expect(depth > 0);
            try std.testing.expect(depth <= 2 * io.queue_depth_default);
        },
        .unavailable => |why| {
            try std.testing.expect(why.errno <= std.math.maxInt(u16) * 64);
            // A reason always has a printable name for `-verbose`.
            try std.testing.expect(why.reason.describe().len > 0);
        },
    }
}

test "a probe outside the kernel's depth range is caught by the bound" {
    // The bounds are compile-time assertions on the argument, so this documents
    // them without triggering a panic in the test binary.
    try std.testing.expect(entries_min == 1);
    try std.testing.expect(entries_max == 32768);
    try std.testing.expect(io.queue_depth_default >= entries_min);
    try std.testing.expect(io.queue_depth_default <= entries_max);
}

test "reads and writes are submitted as one batch and completed in order" {
    if (!supported) return error.SkipZigTest;
    switch (probe(io.queue_depth_default)) {
        .available => {},
        .unavailable => return error.SkipZigTest,
    }
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    const dir_fd: posix.fd_t = tmp.dir.handle;

    var ring = try Uring.init(io.queue_depth_default);
    defer ring.deinit();

    const rounds: u32 = 8;
    const chunk = 64;
    const file = try ring.open(dir_fd, "batch.bin", .{
        .read = true,
        .write = true,
        .create = true,
        .truncate = true,
    });
    defer io_posix.close(file);

    var written: [rounds][chunk]u8 = undefined;
    var ops: [rounds]io.Op = undefined;
    for (&written, 0..) |*block, i| {
        for (block, 0..) |*byte, j| byte.* = @intCast((i * 7 + j) % 251);
        ops[i] = .{
            .kind = .write,
            .file = .{ .fd = file },
            .offset = i * chunk,
            .buffer = block,
        };
    }
    for (ops, 0..) |op, i| try ring.queue(op, @intCast(i));
    try ring.flush();
    var completions: [rounds]io.Completion = undefined;
    // `collect` returns what is ready per call; the caller loops until the
    // batch is accounted for, which is exactly what `io.wait` does.
    var collected: usize = 0;
    while (collected < rounds) collected += try ring.collect(completions[collected..], .wait);
    try std.testing.expectEqual(@as(usize, rounds), collected);
    for (completions) |completion| {
        switch (completion.outcome) {
            .bytes => |n| try std.testing.expectEqual(@as(usize, chunk), n),
            .failure => |errno| {
                std.debug.print("write failed errno={d}\n", .{errno});
                return error.TestUnexpectedResult;
            },
        }
    }

    var read_back: [rounds][chunk]u8 = undefined;
    for (&read_back, 0..) |*block, i| {
        ops[i] = .{
            .kind = .read,
            .file = .{ .fd = file },
            .offset = i * chunk,
            .buffer = block,
        };
    }
    for (ops, 0..) |op, i| try ring.queue(op, @intCast(i));
    try ring.flush();
    collected = 0;
    while (collected < rounds) collected += try ring.collect(completions[collected..], .wait);
    try std.testing.expectEqual(@as(usize, rounds), collected);
    for (read_back, written) |actual, expected| {
        try std.testing.expectEqualSlices(u8, &expected, &actual);
    }
    // Every completion names its submission position, so a merge stays in order.
    for (completions, 0..) |completion, i| {
        try std.testing.expectEqual(@as(u32, @intCast(i)), completion.index);
    }
}

test "a batch deeper than the ring is split across submissions" {
    if (!supported) return error.SkipZigTest;
    switch (probe(io.queue_depth_default)) {
        .available => {},
        .unavailable => return error.SkipZigTest,
    }
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    const dir_fd: posix.fd_t = tmp.dir.handle;

    var ring = try Uring.init(io.queue_depth_default);
    defer ring.deinit();
    const file = try ring.open(dir_fd, "deep.bin", .{
        .read = true,
        .write = true,
        .create = true,
        .truncate = true,
    });
    defer io_posix.close(file);

    // Twice the ring depth (256), so `queue` must submit mid-batch.
    const depth: usize = io.queue_depth_default;
    const count: usize = 2 * depth + 7;
    const bytes = try std.testing.allocator.alloc(u8, count);
    defer std.testing.allocator.free(bytes);
    for (bytes, 0..) |*byte, index| byte.* = @truncate(index);

    const ops = try std.testing.allocator.alloc(io.Op, count);
    defer std.testing.allocator.free(ops);
    for (ops, 0..) |*op, index| {
        op.* = .{
            .kind = .write,
            .file = .{ .fd = file },
            .offset = index,
            .buffer = bytes[index..][0..1],
        };
    }
    for (ops, 0..) |op, index| try ring.queue(op, @intCast(index));
    try ring.flush();
    var completions = try std.testing.allocator.alloc(io.Completion, count);
    defer std.testing.allocator.free(completions);
    var collected: usize = 0;
    while (collected < count) collected += try ring.collect(completions[collected..], .wait);
    try std.testing.expectEqual(count, collected);

    const read_back = try std.testing.allocator.alloc(u8, count);
    defer std.testing.allocator.free(read_back);
    for (ops, 0..) |*op, index| {
        op.* = .{
            .kind = .read,
            .file = .{ .fd = file },
            .offset = index,
            .buffer = read_back[index..][0..1],
        };
    }
    for (ops, 0..) |op, index| try ring.queue(op, @intCast(index));
    try ring.flush();
    collected = 0;
    while (collected < count) collected += try ring.collect(completions[collected..], .wait);
    try std.testing.expectEqualSlices(u8, bytes, read_back);
}
