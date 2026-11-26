// SPDX-License-Identifier: Apache-2.0

//! One test root for the platform layer: `zig test src/platform/platform_tests.zig`
//!
//! Importing the modules here is what runs their unit tests; the tests below are
//! the cross-module ones, which need two modules at once:
//!
//! * `io` — the same file written and read through `.posix` and `.uring`, with
//!   the io_uring case skipped (not silently passed) when the probe fails;
//! * `io` + `net` + `http` — one real loopback connection carrying one real
//!   request, answered with exact bytes;
//! * `pool` — 1, 4 and 16 workers over the same 1,000 chunks, merged output
//!   compared against the single-threaded result;
//! * measurements — bytes/s for both I/O backends and chunks/s for the pool at
//!   1/4/16 threads. These print numbers; they do not assert throughput.

const std = @import("std");
const assert = std.debug.assert;

const buffer = @import("io/buffer.zig");
const io = @import("io/io.zig");
const io_posix = @import("io/io_posix.zig");
const io_uring = @import("io/io_uring.zig");
const http = @import("net/http.zig");
const net = @import("net/net.zig");
const workers = @import("workers_pool.zig");

test {
    _ = buffer;
    _ = io;
    _ = io_posix;
    _ = io_uring;
    _ = http;
    _ = net;
    _ = workers;
}

/// The pattern written to the round-trip file: every byte distinct modulo 251,
/// so a shifted or stale read is visible.
fn fill_pattern(bytes: []u8, seed: u8) void {
    assert(bytes.len > 0);
    for (bytes, 0..) |*byte, index| {
        byte.* = seed +% @as(u8, @truncate(index *% 31 +% (index >> 8)));
    }
}

fn temp_dir() std.testing.TmpDir {
    return std.testing.tmpDir(.{});
}

fn round_trip(selection: io.Selection) !void {
    var tmp = temp_dir();
    defer tmp.cleanup();
    var layer = io.Io.init(selection) catch |err| switch (err) {
        // A forced backend that the host cannot provide is a skip, not a pass.
        error.UringUnavailable,
        error.PermissionDenied,
        error.SystemOutdated,
        error.ProcessFdQuotaExceeded,
        error.SystemFdQuotaExceeded,
        error.SystemResources,
        error.MemoryMappingNotSupported,
        => return error.SkipZigTest,
        else => return err,
    };
    defer layer.deinit();

    const directory: io.File = .{ .fd = tmp.dir.handle };
    const payload = try std.testing.allocator.alloc(u8, 128 * 1024 + 3);
    defer std.testing.allocator.free(payload);
    fill_pattern(payload, 7);

    const name = if (selection == .uring) "uring.bin" else "posix.bin";
    const file = try layer.open_file(directory, name, .{
        .read = true,
        .write = true,
        .create = true,
        .truncate = true,
    });
    assert(file.is_open());
    try std.testing.expectEqual(payload.len, try layer.write(file, payload, 0));

    const read_back = try std.testing.allocator.alloc(u8, payload.len);
    defer std.testing.allocator.free(read_back);
    // Read through the fixed-capacity buffer, the way a caller streams a file.
    var read_buffer = buffer.Buffer.init();
    var total: usize = 0;
    while (total < read_back.len) {
        const n = try layer.read_into(file, &read_buffer, total);
        if (n == 0) break;
        try std.testing.expect(read_buffer.len_bytes() <= buffer.Buffer.bytes_max);
        total += n;
        @memcpy(read_back[total - n ..][0..n], read_buffer.bytes()[read_buffer.len_bytes() - n ..]);
        read_buffer.reset();
    }
    try std.testing.expectEqual(payload.len, total);
    try std.testing.expectEqualSlices(u8, payload, read_back);
    layer.close(file);
}

test "io writes and reads a 128 KiB file through posix and io_uring" {
    try round_trip(.posix);
    try round_trip(.uring);
}

test "io batches eight writes and eight reads with indexed completions" {
    var tmp = temp_dir();
    defer tmp.cleanup();
    var layer = io.Io.init(.auto) catch |err| switch (err) {
        error.PermissionDenied,
        error.SystemOutdated,
        error.SystemResources,
        => return error.SkipZigTest,
        else => return err,
    };
    defer layer.deinit();
    const directory: io.File = .{ .fd = tmp.dir.handle };

    const chunk = 4096;
    const rounds = 8;
    const storage = try std.testing.allocator.alloc(u8, chunk * rounds);
    defer std.testing.allocator.free(storage);
    fill_pattern(storage, 11);

    const file = try layer.open_file(directory, "batched.bin", .{
        .read = true,
        .write = true,
        .create = true,
        .truncate = true,
    });
    defer layer.close(file);

    var ops: [rounds]io.Op = undefined;
    var completions: [rounds]io.Completion = undefined;
    for (&ops, 0..) |*op, index| {
        op.* = .{
            .kind = .write,
            .file = file,
            .offset = index * chunk,
            .buffer = @constCast(storage[index * chunk ..][0..chunk]),
        };
    }
    try layer.execute(&ops, &completions);
    for (completions, 0..) |completion, index| {
        try std.testing.expectEqual(@as(u32, @intCast(index)), completion.index);
        switch (completion.outcome) {
            .bytes => |n| try std.testing.expectEqual(@as(usize, chunk), n),
            .failure => |errno| {
                std.debug.print("write failed errno={d}\n", .{errno});
                return error.TestUnexpectedResult;
            },
        }
    }

    var read_back: [rounds * chunk]u8 = undefined;
    for (&ops, 0..) |*op, index| {
        op.* = .{
            .kind = .read,
            .file = file,
            .offset = index * chunk,
            .buffer = read_back[index * chunk ..][0..chunk],
        };
    }
    try layer.execute(&ops, &completions);
    try std.testing.expectEqualSlices(u8, storage, &read_back);
}

test "auto picks a backend and describe names it" {
    var layer = try io.Io.init(.auto);
    defer layer.deinit();
    const name = layer.describe();
    const known = std.mem.eql(u8, name, "io_uring") or std.mem.eql(u8, name, "posix");
    try std.testing.expect(known);
    var scratch: [128]u8 = undefined;
    const choice = layer.describe_choice(&scratch);
    try std.testing.expect(std.mem.startsWith(u8, choice, name));
    // The stored choice is what was measured: the field and the name agree.
    switch (layer.backend) {
        .uring => try std.testing.expectEqualStrings("io_uring", name),
        .posix => try std.testing.expectEqualStrings("posix", name),
    }
    // A forced posix layer never claims the fast path.
    var forced = try io.Io.init(.posix);
    defer forced.deinit();
    try std.testing.expectEqualStrings("posix", forced.describe());
}

/// The web adapter's shape: a fixed route answering one request.
const TestRouter = struct {
    status: http.Status = .ok,
    body: []const u8 = "{\"backend\":\"test\"}",
    headers: [1]http.Header = .{.{ .name = "Content-Type", .value = "application/json" }},
    seen_target: []const u8 = "",

    fn handle(context: *anyopaque, request: *const http.Request) net.Response {
        const router: *TestRouter = @ptrCast(@alignCast(context));
        assert(request.method == .get);
        router.seen_target = request.target;
        return .{
            .status = router.status,
            .headers = &router.headers,
            .body = router.body,
        };
    }
};

const Client = struct {
    address: net.Address,
    request: []const u8,
    response: *[1024]u8,
    length: usize = 0,
    failure: ?anyerror = null,

    fn main(client: *Client) void {
        const connection = net.connect(client.address) catch |err| {
            client.failure = err;
            return;
        };
        var socket = connection;
        defer socket.deinit();
        socket.send_all(client.request) catch |err| {
            client.failure = err;
            return;
        };
        while (client.length < client.response.len) {
            const n = socket.receive(client.response[client.length..]) catch |err| switch (err) {
                error.ConnectionResetByPeer => return,
                else => {
                    client.failure = err;
                    return;
                },
            };
            if (n == 0) return;
            client.length += n;
        }
    }
};

/// Accept exactly one connection, answer one request, close. Returns after the
/// peer has been told the connection is over, so a client thread that is
/// waiting for the response can finish.
fn serve_one(listener: *net.Listener, router: *TestRouter) !void {
    var connection = try listener.accept();
    var head = buffer.Buffer.init();
    var response_buffer: [512]u8 = undefined;
    net.handle_http(&connection, &head, &response_buffer, TestRouter.handle, router) catch |err| {
        connection.deinit();
        return err;
    };
    connection.deinit();
}

test "the loopback listener answers one http request with exact bytes" {
    var listener = try net.Listener.init(.{ .port = 0 });
    defer listener.deinit();
    try std.testing.expect(listener.address.is_loopback());
    try std.testing.expect(listener.address.port > 0);

    var response: [1024]u8 = undefined;
    var client: Client = .{
        .address = listener.address,
        .request = "GET /status HTTP/1.1\r\nHost: 127.0.0.1\r\n\r\n",
        .response = &response,
    };
    const thread = try std.Thread.spawn(.{}, Client.main, .{&client});
    var router: TestRouter = .{};
    serve_one(&listener, &router) catch |err| {
        thread.join();
        return err;
    };
    thread.join();
    try std.testing.expectEqualStrings("/status", router.seen_target);
    if (client.failure) |err| {
        std.debug.print("client failed: {s}\n", .{@errorName(err)});
        return error.TestUnexpectedResult;
    }
    const expected = "HTTP/1.1 200 OK\r\n" ++
        "Content-Type: application/json\r\n" ++
        "Content-Length: 18\r\n" ++
        "Connection: close\r\n" ++
        "\r\n" ++
        "{\"backend\":\"test\"}";
    try std.testing.expectEqualStrings(expected, response[0..client.length]);
}

test "a malformed request on a real connection is answered 400" {
    var listener = try net.Listener.init(.{ .port = 0 });
    defer listener.deinit();

    var response: [1024]u8 = undefined;
    var client: Client = .{
        .address = listener.address,
        .request = "GET / HTTP/1.1\r\nBroken-Header\r\n\r\n",
        .response = &response,
    };
    const thread = try std.Thread.spawn(.{}, Client.main, .{&client});
    var router: TestRouter = .{};
    serve_one(&listener, &router) catch |err| {
        thread.join();
        return err;
    };
    thread.join();
    if (client.failure) |err| {
        std.debug.print("client failed: {s}\n", .{@errorName(err)});
        return error.TestUnexpectedResult;
    }
    const expected = "HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\nConnection: close\r\n\r\n";
    try std.testing.expectEqualStrings(expected, response[0..client.length]);
}

const Work = struct {
    scale: u64 = 0x9e37_79b9_7f4a_7c15,

    fn run(context: *anyopaque, first: usize, last: usize) u64 {
        const self: *Work = @ptrCast(@alignCast(context));
        var total: u64 = 0;
        var index = first;
        while (index < last) : (index += 1) {
            total +%= (index *% self.scale) ^ (total >> 7);
        }
        return total;
    }
};

/// Fills `output` chunk by chunk: the slot at each chunk's first index gets the
/// chunk's result, every other slot stays zero. Running with `threads == 1`
/// computes the reference in submission order; running with more workers must
/// produce the same array, because each result has its own fixed slot.
fn merge(threads: u16, chunk_size: usize, output: []u64) !void {
    @memset(output, 0);
    const chunks = (output.len + chunk_size - 1) / chunk_size;
    assert(chunks * chunk_size >= output.len);
    var work: Work = .{};
    if (threads == 1) {
        var chunk: usize = 0;
        while (chunk < chunks) : (chunk += 1) {
            const first = chunk * chunk_size;
            const last = @min(first + chunk_size, output.len);
            output[first] = Work.run(&work, first, last);
        }
        return;
    }
    var pool: workers.Pool = undefined;
    try pool.init(std.testing.allocator, threads, 64);
    defer pool.deinit();
    const tasks = try std.testing.allocator.alloc(workers.Task, chunks);
    defer std.testing.allocator.free(tasks);
    for (tasks, 0..) |*task, chunk| {
        const first = chunk * chunk_size;
        const last = @min(first + chunk_size, output.len);
        task.* = .{
            .index = @intCast(chunk),
            .first = first,
            .last = last,
            .run = Work.run,
            .context = &work,
            .out = &output[first],
        };
    }
    try pool.submit_range(tasks);
    try std.testing.expect(pool.pending() <= tasks.len);
    pool.wait();
    // The wait group is the completion signal: it reached zero, and every
    // chunk reported in.
    try std.testing.expectEqual(@as(u32, 0), pool.pending());
    try std.testing.expectEqual(@as(u64, chunks), pool.completed_count());
}

test "1, 4 and 16 workers merge 1000 chunks identically" {
    const chunks = 1000;
    const chunk_size = 8;
    const baseline = try std.testing.allocator.alloc(u64, chunks * chunk_size);
    defer std.testing.allocator.free(baseline);
    try merge(1, chunk_size, baseline);

    for ([_]u16{ 4, 16 }) |threads| {
        const merged = try std.testing.allocator.alloc(u64, chunks * chunk_size);
        defer std.testing.allocator.free(merged);
        @memset(merged, 0xdead_beef);
        try merge(threads, chunk_size, merged);
        try std.testing.expectEqualSlices(u64, baseline, merged);
    }
}

test "a full queue parks the producer instead of growing" {
    var pool: workers.Pool = undefined;
    try pool.init(std.testing.allocator, 4, 1);
    defer pool.deinit();
    const count = 500;
    var output = try std.testing.allocator.alloc(u64, count);
    defer std.testing.allocator.free(output);
    var work: Work = .{};
    const tasks = try std.testing.allocator.alloc(workers.Task, count);
    defer std.testing.allocator.free(tasks);
    for (tasks, 0..) |*task, index| {
        task.* = .{
            .index = @intCast(index),
            .first = index,
            .last = index + 1,
            .run = Work.run,
            .context = &work,
            .out = &output[index],
        };
    }
    try pool.submit_range(tasks);
    pool.wait();
    try std.testing.expectEqual(@as(usize, 1), pool.queue_capacity());
    try std.testing.expectEqual(@as(u64, count), pool.completed_count());
    for (output, 0..) |value, index| {
        try std.testing.expectEqual(Work.run(&work, index, index + 1), value);
    }
}

/// Monotonic nanoseconds, for the two measurement tests only. Zig 0.17 has no
/// `std.time.Timer`; the clock is read directly.
fn monotonic_ns() u64 {
    var now: std.os.linux.timespec = undefined;
    const rc = std.os.linux.clock_gettime(.MONOTONIC, &now);
    std.debug.assert(std.posix.errno(rc) == .SUCCESS);
    const seconds: u128 = @intCast(now.sec);
    return @intCast(seconds * std.time.ns_per_s + @as(u64, @intCast(now.nsec)));
}

/// A CPU-bound chunk: enough iterations that per-task scheduling is noise.
fn cpu_bound(context: *anyopaque, first: usize, last: usize) u64 {
    const work: *const Work = @ptrCast(@alignCast(context));
    var total: u64 = 0;
    var index = first;
    while (index < last) : (index += 1) {
        total +%= (index *% work.scale) ^ (total >> 7) ^ (total << 3);
    }
    return total;
}

test "measure: pool throughput at 1, 4 and 16 threads" {
    if (!workers.supported) return error.SkipZigTest;
    const chunks = 4096;
    const work_per_chunk = 20_000;
    var work: Work = .{};
    const output = try std.testing.allocator.alloc(u64, chunks);
    defer std.testing.allocator.free(output);
    const tasks = try std.testing.allocator.alloc(workers.Task, chunks);
    defer std.testing.allocator.free(tasks);
    for (tasks, 0..) |*task, index| {
        task.* = .{
            .index = @intCast(index),
            .first = index * work_per_chunk,
            .last = (index + 1) * work_per_chunk,
            .run = cpu_bound,
            .context = &work,
            .out = &output[index],
        };
    }
    const reference = try std.testing.allocator.alloc(u64, chunks);
    defer std.testing.allocator.free(reference);
    for (reference, 0..) |*slot, index| {
        slot.* = cpu_bound(&work, index * work_per_chunk, (index + 1) * work_per_chunk);
    }

    // The shipped default is one worker; `-N` adds more.
    try std.testing.expectEqual(@as(u16, 1), workers.threads_default);
    for ([_]u16{ 1, 4, 16 }) |threads| {
        var pool: workers.Pool = undefined;
        try pool.init(std.testing.allocator, threads, 128);
        defer pool.deinit();
        const started = monotonic_ns();
        try pool.submit_range(tasks);
        pool.wait();
        const elapsed = monotonic_ns() - started;
        try std.testing.expectEqualSlices(u64, reference, output);
        const per_second = @as(f64, @floatFromInt(chunks)) * @as(f64, std.time.ns_per_s) /
            @as(f64, @floatFromInt(@max(elapsed, 1)));
        std.debug.print(
            "pool -N{d}: {d} chunks in {d} ms ({d:.0} chunks/s)\n",
            .{ threads, chunks, elapsed / std.time.ns_per_ms, per_second },
        );
        @memset(output, 0);
    }
}

test "measure: posix vs io_uring on a 64 MiB write and read" {
    var tmp = temp_dir();
    defer tmp.cleanup();
    const directory: io.File = .{ .fd = tmp.dir.handle };
    const size: usize = 64 * 1024 * 1024;
    const chunk: usize = 256 * 1024;
    const payload = try std.testing.allocator.alloc(u8, chunk);
    defer std.testing.allocator.free(payload);
    fill_pattern(payload, 3);

    for ([_]io.Selection{ .posix, .uring }) |selection| {
        var layer = io.Io.init(selection) catch |err| switch (err) {
            error.PermissionDenied,
            error.SystemOutdated,
            error.SystemResources,
            error.UringUnavailable,
            error.MemoryMappingNotSupported,
            => {
                std.debug.print(
                    "measure: {s} unavailable ({s})\n",
                    .{ @tagName(selection), @errorName(err) },
                );
                continue;
            },
            else => return err,
        };
        defer layer.deinit();
        if (selection == .uring and layer.backend != .uring) continue;
        const name = if (selection == .uring) "uring-64m.bin" else "posix-64m.bin";
        const file = try layer.open_file(directory, name, .{
            .read = true,
            .write = true,
            .create = true,
            .truncate = true,
        });
        const started = monotonic_ns();
        var offset: usize = 0;
        while (offset < size) : (offset += chunk) {
            _ = try layer.write(file, payload, offset);
        }
        var read_back: [chunk]u8 = undefined;
        offset = 0;
        while (offset < size) : (offset += chunk) {
            const n = try layer.read(file, &read_back, offset);
            try std.testing.expectEqual(chunk, n);
            try std.testing.expectEqualSlices(u8, payload, &read_back);
        }
        const elapsed = monotonic_ns() - started;
        layer.close(file);
        const bytes_per_second = @as(f64, @floatFromInt(size * 2)) *
            @as(f64, std.time.ns_per_s) / @as(f64, @floatFromInt(@max(elapsed, 1)));
        const mebibytes_per_second = bytes_per_second / (1024.0 * 1024.0);
        std.debug.print(
            "io {s}: 64 MiB write + 64 MiB read in {d} ms ({d:.1} MiB/s)\n",
            .{ layer.describe(), elapsed / std.time.ns_per_ms, mebibytes_per_second },
        );
    }
}

test "measure: 4 KiB operations, one batch per submission" {
    var tmp = temp_dir();
    defer tmp.cleanup();
    const directory: io.File = .{ .fd = tmp.dir.handle };
    const op_bytes: usize = 4 * 1024;
    const ops_max: usize = 64;
    const batches: usize = 64;
    const ops_count = ops_max * batches;
    const block = try std.testing.allocator.alloc(u8, op_bytes * ops_max);
    defer std.testing.allocator.free(block);
    fill_pattern(block, 5);

    for ([_]io.Selection{ .posix, .uring }) |selection| {
        var layer = io.Io.init(selection) catch |err| switch (err) {
            error.PermissionDenied,
            error.SystemOutdated,
            error.SystemResources,
            error.UringUnavailable,
            error.MemoryMappingNotSupported,
            => continue,
            else => return err,
        };
        defer layer.deinit();
        if (selection == .uring and layer.backend != .uring) continue;
        const name = if (selection == .uring) "ops-uring.bin" else "ops-posix.bin";
        const file = try layer.open_file(directory, name, .{
            .read = true,
            .write = true,
            .create = true,
            .truncate = true,
        });
        // Each submission is one `execute` with the same 64 operations, so the
        // two backends do the same op-level work; only the syscall count per
        // submission differs.
        const ops = try std.testing.allocator.alloc(io.Op, ops_max);
        defer std.testing.allocator.free(ops);
        const completions = try std.testing.allocator.alloc(io.Completion, ops_max);
        defer std.testing.allocator.free(completions);
        const started = monotonic_ns();
        for (0..2) |phase| {
            var batch: usize = 0;
            while (batch < batches) : (batch += 1) {
                for (ops, 0..) |*op, index| {
                    const offset = (batch * ops_max + index) * op_bytes;
                    op.* = .{
                        .kind = if (phase == 0) .write else .read,
                        .file = file,
                        .offset = offset,
                        .buffer = block[index * op_bytes ..][0..op_bytes],
                    };
                }
                try layer.execute(ops, completions);
                if (phase == 1) {
                    for (completions) |completion| {
                        switch (completion.outcome) {
                            .bytes => |n| try std.testing.expectEqual(op_bytes, n),
                            .failure => |errno| {
                                std.debug.print("op failed errno={d}\n", .{errno});
                                return error.TestUnexpectedResult;
                            },
                        }
                    }
                }
            }
        }
        const elapsed = monotonic_ns() - started;
        layer.close(file);
        const total_bytes = ops_count * op_bytes * 2;
        const bytes_per_second = @as(f64, @floatFromInt(total_bytes)) *
            @as(f64, std.time.ns_per_s) / @as(f64, @floatFromInt(@max(elapsed, 1)));
        std.debug.print(
            "io {s}: {d} x {d} KiB ops each way, {d}-op batches, {d} ms ({d:.1} MiB/s)\n",
            .{
                layer.describe(),
                ops_count,
                op_bytes / 1024,
                ops_max,
                elapsed / std.time.ns_per_ms,
                bytes_per_second / (1024.0 * 1024.0),
            },
        );
        @memcpy(block[0..op_bytes], block[op_bytes..][0..op_bytes]);
    }
}
