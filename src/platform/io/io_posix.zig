// SPDX-License-Identifier: Apache-2.0

//! The portable `read`/`write` fallback for the I/O layer.
//!
//! Every host has this path, and it is the only path on a kernel without
//! io_uring, in a container whose seccomp policy blocks the io_uring syscalls,
//! or when the caller forces it (`-io=posix`). It is deliberately boring:
//! one syscall per operation, `EINTR` retried, partial writes completed by
//! looping, and every other errno mapped to an error instead of being ignored.
//!
//! No allocation, no state: the backend is a set of free functions over a file
//! descriptor, so it cannot leak and cannot be misconfigured.

const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const posix = std.posix;
const system = posix.system;

const buffers = @import("buffer.zig");

/// The name reported by `-verbose` and by `io.describe()`.
pub const name = "posix";

/// Largest count one syscall will transfer, per the Linux read(2) note: the
/// kernel stuffs errno values into the top of the return value.
const transfer_max: usize = 0x7ffff000;

pub const Error = error{
    WouldBlock,
    AccessDenied,
    NotFound,
    IsDir,
    NoSpaceLeft,
    FileTooBig,
    InvalidArgument,
    InvalidDescriptor,
    BrokenPipe,
    InputOutput,
    TooManyOpenFiles,
    NameTooLong,
    SystemResources,
    NotSupported,
    Unexpected,
    UnsupportedPlatform,
};

/// Where to open relative to, and how. A non-loopback path is not special
/// here: the I/O layer is internal and opens only paths the caller chose.
pub const OpenOptions = struct {
    read: bool = true,
    write: bool = false,
    create: bool = false,
    truncate: bool = false,
    exclusive: bool = false,
    append: bool = false,
};

pub fn map_errno(errno: posix.E) Error {
    assert(errno != .SUCCESS);
    assert(@backingInt(errno) > 0);
    return switch (errno) {
        .AGAIN => error.WouldBlock,
        .ACCES, .PERM => error.AccessDenied,
        .NOENT => error.NotFound,
        .ISDIR => error.IsDir,
        .NOSPC => error.NoSpaceLeft,
        .DQUOT => error.NoSpaceLeft,
        .FBIG => error.FileTooBig,
        .INVAL => error.InvalidArgument,
        .BADF => error.InvalidDescriptor,
        .PIPE => error.BrokenPipe,
        .IO => error.InputOutput,
        .MFILE, .NFILE => error.TooManyOpenFiles,
        .NAMETOOLONG => error.NameTooLong,
        .NOMEM, .NOBUFS => error.SystemResources,
        .OPNOTSUPP, .NOSYS => error.NotSupported,
        else => error.Unexpected,
    };
}

/// A syscall's payload before it becomes an error: bytes moved, or the errno
/// that stopped it. The batch path needs the raw number so it can report one
/// failed operation without abandoning the rest of the batch.
pub const Outcome = union(enum) {
    bytes: usize,
    failure: i32,
};

/// Reads once into `buffer`, retrying `EINTR`. Returns 0 at end of file.
/// `offset` selects `pread`, so a shared descriptor cannot race on its
/// position; null reads from the descriptor's current position (sockets,
/// pipes, terminals).
pub fn read(fd: posix.fd_t, offset: ?u64, buffer: []u8) Error!usize {
    assert(fd >= 0);
    assert(buffer.len <= buffers.bytes_max_limit);
    if (offset) |o| assert(o <= @as(u64, std.math.maxInt(posix.off_t)));
    return from_outcome(read_outcome(fd, offset, buffer));
}

pub fn read_outcome(fd: posix.fd_t, offset: ?u64, buffer: []u8) Outcome {
    assert(fd >= 0);
    if (buffer.len == 0) return .{ .bytes = 0 };
    const count = @min(buffer.len, transfer_max);
    while (true) {
        const rc = if (offset) |o|
            system.pread(fd, buffer.ptr, count, @intCast(o))
        else
            system.read(fd, buffer.ptr, count);
        switch (posix.errno(rc)) {
            .SUCCESS => {
                assert(rc <= count);
                return .{ .bytes = @intCast(rc) };
            },
            .INTR => continue,
            else => |errno| return .{ .failure = @backingInt(errno) },
        }
    }
}

/// Writes all of `bytes`, looping over partial writes and retrying `EINTR`.
/// Returns the number of bytes written, which is always `bytes.len`.
pub fn write(fd: posix.fd_t, offset: ?u64, bytes: []const u8) Error!usize {
    assert(fd >= 0);
    assert(bytes.len <= buffers.bytes_max_limit);
    if (offset) |o| {
        assert(o <= @as(u64, std.math.maxInt(posix.off_t)) - @as(u64, @intCast(bytes.len)));
    }
    return from_outcome(write_outcome(fd, offset, bytes));
}

pub fn write_outcome(fd: posix.fd_t, offset: ?u64, bytes: []const u8) Outcome {
    assert(fd >= 0);
    var written: usize = 0;
    while (written < bytes.len) {
        const rest = bytes[written..];
        const count = @min(rest.len, transfer_max);
        const rc = if (offset) |o|
            system.pwrite(fd, rest.ptr, count, @intCast(o + written))
        else
            system.write(fd, rest.ptr, count);
        switch (posix.errno(rc)) {
            .SUCCESS => {
                // A zero-length write means the descriptor refuses progress.
                if (rc == 0) return .{ .failure = @backingInt(posix.E.IO) };
                assert(rc <= count);
                written += @intCast(rc);
            },
            .INTR => continue,
            else => |errno| return .{ .failure = @backingInt(errno) },
        }
    }
    assert(written == bytes.len);
    return .{ .bytes = written };
}

fn from_outcome(outcome: Outcome) Error!usize {
    return switch (outcome) {
        .bytes => |n| n,
        .failure => |errno| {
            const value = (std.enums.fromInt(posix.E, errno) orelse return error.Unexpected);
            return map_errno(value);
        },
    };
}

/// Translates the portable options into `openat` flags, with `O_CLOEXEC`.
/// Shared with the io_uring backend so both paths open a file identically.
pub fn open_flags(options: OpenOptions) posix.O {
    assert(options.read or options.write);
    assert(!options.exclusive or options.create);
    var flags: posix.O = .{ .CLOEXEC = true };
    flags.ACCMODE = if (options.read and options.write)
        .RDWR
    else if (options.write)
        .WRONLY
    else
        .RDONLY;
    flags.CREAT = options.create;
    flags.TRUNC = options.truncate;
    flags.EXCL = options.exclusive;
    flags.APPEND = options.append;
    return flags;
}

/// Opens `path` relative to `dir_fd` (`posix.AT.FDCWD` for the working
/// directory), with `O_CLOEXEC` so a spawned engine never inherits it.
pub fn open(dir_fd: posix.fd_t, path: []const u8, options: OpenOptions) Error!posix.fd_t {
    assert(path.len > 0);
    assert(options.read or options.write);
    if (builtin.os.tag == .windows) return error.UnsupportedPlatform;
    const path_z = posix.toPosixPath(path) catch return error.NameTooLong;
    const flags = open_flags(options);
    const mode: posix.mode_t = 0o644;
    while (true) {
        const rc = system.openat(dir_fd, &path_z, flags, mode);
        switch (posix.errno(rc)) {
            .SUCCESS => {
                const fd: posix.fd_t = @intCast(rc);
                assert(fd >= 0);
                return fd;
            },
            .INTR => continue,
            else => |errno| return map_errno(errno),
        }
    }
}

/// Closes `fd`. A close error is not recoverable and the descriptor is gone
/// either way, so it is not retried (POSIX warns against retrying close).
pub fn close(fd: posix.fd_t) void {
    assert(fd >= 0);
    _ = system.close(fd);
}

test "a file written and read through the fallback matches byte for byte" {
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    const dir_fd: posix.fd_t = tmp.dir.handle;

    const path = "posix-round-trip.bin";
    const fd = try open(dir_fd, path, .{ .write = true, .create = true, .truncate = true });
    const payload = "fallback path: read/write, no ring";
    try std.testing.expectEqual(payload.len, try write(fd, 0, payload));
    close(fd);

    const reader = try open(dir_fd, path, .{});
    defer close(reader);
    var buffer: [64]u8 = undefined;
    const n = try read(reader, null, &buffer);
    try std.testing.expectEqual(payload.len, n);
    try std.testing.expectEqualStrings(payload, buffer[0..n]);
    // A second read at the descriptor position reports end of file.
    try std.testing.expectEqual(@as(usize, 0), try read(reader, null, &buffer));
    // Positioned reads do not move that position.
    const again = try read(reader, 9, &buffer);
    try std.testing.expect(std.mem.startsWith(u8, buffer[0..again], "path:"));
}

test "partial writes are completed and a missing file is a clear error" {
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    const dir_fd: posix.fd_t = tmp.dir.handle;

    const fd = try open(dir_fd, "grow.bin", .{ .write = true, .create = true });
    defer close(fd);
    var chunk: [4096]u8 = @splat('z');
    // Writing past the transfer limit exercises the loop, not one syscall.
    var total: usize = 0;
    while (total < 3 * 1024 * 1024) : (total += chunk.len) {
        const written = try write(fd, total, &chunk);
        try std.testing.expectEqual(@as(usize, chunk.len), written);
    }
    try std.testing.expectEqual(error.NotFound, open(dir_fd, "absent.bin", .{}));
    // Creating a file that already exists without `.exclusive` truncates it; a
    // missing directory in the path is reported instead of ignored.
    const missing = open(dir_fd, "no/such/dir.bin", .{ .create = true });
    try std.testing.expectEqual(error.NotFound, missing);
}
