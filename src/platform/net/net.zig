// SPDX-License-Identifier: Apache-2.0

//! The only network surface Zibra ships: a local listener for the web UI.
//!
//! Policy, from `docs/perf/io-and-networking.md`:
//!
//! * **Loopback by default.** `Bind.host` starts at `.loopback`; a non-loopback
//!   address must be requested twice (`host = .any` *and* `allow_remote = true`)
//!   so a stray configuration value cannot publish the UI.
//! * **Every connection is bounded.** `timeout_ms` is set on the socket
//!   (`SO_RCVTIMEO`/`SO_SNDTIMEO`), so a stalled client costs one parked
//!   `accept`/`recv` and then a `408`, never a spin; `request_bytes_max` and
//!   `response_bytes_max` are the byte ceilings.
//! * **No outbound traffic** from the analysis engine. `connect` exists for the
//!   tests that exercise the listener and for local tooling; the engine never
//!   calls it.
//!
//! The control flow stays ours: `serve` parks in `accept` for at most one
//! timeout, re-checks a running flag, and hands each connection to a handler
//! that runs on the accepting thread. There is no event loop reacting to every
//! descriptor and no `yield` loop.
//!
//! Sockets are plain blocking Linux syscalls (`std.os.linux`), which keeps this
//! module independent of the I/O backend: whether the engine reads files
//! through io_uring or `read`, the listener is the same. On a non-Linux host
//! `Listener.init` returns `error.UnsupportedPlatform`; a Winsock backend is a
//! separate file, as the design note lays out.

const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const posix = std.posix;

const buffer = @import("../io/buffer.zig");
const http = @import("http.zig");

const linux = std.os.linux;

/// Socket calls are implemented for Linux here; other hosts need their own
/// backend file rather than a pretend fallback.
pub const supported = builtin.os.tag == .linux;

/// Wait for one accept, read or write. Long enough for a browser to render the
/// page, short enough that a dead client cannot hold a descriptor for a minute.
pub const timeout_ms: u16 = 5_000;

/// Largest request head accepted, in bytes. The same ceiling `http.parse`
/// uses, so the reader and the parser cannot disagree.
pub const request_bytes_max: usize = http.bytes_max;

/// Largest response body the listener will send back.
pub const response_bytes_max: usize = 8 * 1024 * 1024;

/// Listening backlog: enough for a browser's parallel asset requests to queue
/// without dropping, small enough for the kernel to keep in one allocation.
pub const backlog: u31 = 32;

pub const Error = error{
    Timeout,
    ConnectionResetByPeer,
    ConnectionRefused,
    ConnectionAborted,
    AddressInUse,
    AddressNotAvailable,
    AccessDenied,
    TooManyOpenFiles,
    SystemResources,
    BrokenPipe,
    NotConnected,
    InvalidArgument,
    HeaderTooLarge,
    MessageTooLarge,
    UnsupportedPlatform,
    Unexpected,
};

/// Which address to bind. Nothing else is reachable from Zibra.
pub const Host = enum { loopback, any };

/// What to bind. `port = 0` asks the kernel for a free port, which the
/// listener then reports in `Listener.address`.
pub const Bind = struct {
    host: Host = .loopback,
    port: u16 = 0,
    /// Required for `host = .any`: two explicit choices, not one default.
    allow_remote: bool = false,
};

/// An IPv4 address and port. IPv4 only: the web UI is local and this is the
/// shape the browser's loopback name resolves to.
pub const Address = struct {
    host: [4]u8 = .{ 127, 0, 0, 1 },
    port: u16 = 0,

    pub fn loopback(port: u16) Address {
        const address: Address = .{ .host = .{ 127, 0, 0, 1 }, .port = port };
        assert(address.host[0] == 127);
        assert(address.port == port);
        return address;
    }

    pub fn any(port: u16) Address {
        const address: Address = .{ .host = .{ 0, 0, 0, 0 }, .port = port };
        assert(address.host[0] == 0);
        assert(address.port == port);
        return address;
    }

    pub fn is_loopback(address: Address) bool {
        const wire = address.to_sockaddr();
        assert(wire.family == posix.AF.INET);
        assert(Address.from_sockaddr(wire).eql(address));
        return address.host[0] == 127;
    }

    pub fn eql(a: Address, b: Address) bool {
        assert(a.to_sockaddr().family == posix.AF.INET);
        assert(b.to_sockaddr().family == posix.AF.INET);
        return std.mem.eql(u8, &a.host, &b.host) and a.port == b.port;
    }

    /// `127.0.0.1:8080`, for `-verbose` output and for the tests.
    pub fn render(address: Address, scratch: []u8) []const u8 {
        assert(address.to_sockaddr().family == posix.AF.INET);
        return std.fmt.bufPrint(
            scratch,
            "{d}.{d}.{d}.{d}:{d}",
            .{ address.host[0], address.host[1], address.host[2], address.host[3], address.port },
        ) catch "0.0.0.0:0";
    }

    /// `posix.sockaddr.in` stores the address as four bytes in network order, so
    /// the u32 field is the *native* reading of those bytes; the port field is a
    /// u16 in network order. Both conversions are byte reinterpretations.
    fn to_sockaddr(address: Address) posix.sockaddr.in {
        return .{
            .family = posix.AF.INET,
            .port = std.mem.nativeToBig(u16, address.port),
            .addr = @bitCast(address.host),
        };
    }

    fn from_sockaddr(address: posix.sockaddr.in) Address {
        return .{
            .host = @bitCast(address.addr),
            .port = std.mem.bigToNative(u16, address.port),
        };
    }
};

/// A bound, listening socket. Owns its descriptor.
pub const Listener = struct {
    fd: posix.fd_t,
    /// The address actually bound, including the port when `Bind.port` was 0.
    address: Address,

    pub fn init(options: Bind) Error!Listener {
        if (!supported) return error.UnsupportedPlatform;
        // Two explicit choices before the UI leaves the loopback interface.
        if (options.host == .any and !options.allow_remote) return error.AccessDenied;
        const domain: u32 = posix.AF.INET;
        const socket_type: u32 = posix.SOCK.STREAM | posix.SOCK.CLOEXEC;
        const fd = try socket(domain, socket_type);
        errdefer _ = posix.system.close(fd);
        try set_option(fd, posix.SO.REUSEADDR, 1);
        try set_timeout(fd, posix.SO.RCVTIMEO, timeout_ms);
        const address: Address = switch (options.host) {
            .loopback => .loopback(options.port),
            .any => .any(options.port),
        };
        var sockaddr = address.to_sockaddr();
        switch (posix.errno(linux.bind(fd, @ptrCast(&sockaddr), @sizeOf(posix.sockaddr.in)))) {
            .SUCCESS => {},
            .ADDRINUSE => return error.AddressInUse,
            .ADDRNOTAVAIL => return error.AddressNotAvailable,
            .ACCES => return error.AccessDenied,
            else => |errno| return map_errno(errno),
        }
        switch (posix.errno(linux.listen(fd, backlog))) {
            .SUCCESS => {},
            else => |errno| return map_errno(errno),
        }
        const bound = try bound_address(fd);
        assert(bound.port > 0);
        return .{ .fd = fd, .address = bound };
    }

    pub fn deinit(listener: *Listener) void {
        assert(listener.fd >= 0);
        _ = posix.system.close(listener.fd);
        listener.fd = -1;
    }

    /// Parks until a client arrives or one `timeout_ms` expires. A timeout is
    /// `error.Timeout`, which the accept loop uses to re-check its flag; it is
    /// not an error the caller must log.
    pub fn accept(listener: *Listener) Error!Connection {
        assert(listener.fd >= 0);
        var peer: posix.sockaddr.in = undefined;
        var length: posix.socklen_t = @sizeOf(posix.sockaddr.in);
        while (true) {
            const rc = linux.accept4(
                listener.fd,
                @ptrCast(&peer),
                &length,
                posix.SOCK.CLOEXEC,
            );
            switch (posix.errno(rc)) {
                .SUCCESS => {
                    const fd: posix.fd_t = @intCast(rc);
                    assert(fd >= 0);
                    try set_timeout(fd, posix.SO.RCVTIMEO, timeout_ms);
                    try set_timeout(fd, posix.SO.SNDTIMEO, timeout_ms);
                    const address = Address.from_sockaddr(peer);
                    assert(!address.eql(listener.address) or address.port != 0);
                    return .{ .fd = fd, .peer = address };
                },
                .INTR => continue,
                .AGAIN => return error.Timeout,
                .CONNABORTED => return error.ConnectionAborted,
                .MFILE, .NFILE => return error.TooManyOpenFiles,
                else => |errno| return map_errno(errno),
            }
        }
    }
};

/// One accepted connection. Blocking reads and writes, each bounded by the
/// socket timeout and by the caller's buffer.
pub const Connection = struct {
    fd: posix.fd_t,
    peer: Address,

    pub fn deinit(connection: *Connection) void {
        assert(connection.fd >= 0);
        _ = linux.shutdown(connection.fd, posix.SHUT.RDWR);
        _ = posix.system.close(connection.fd);
        connection.fd = -1;
    }

    /// One `recv`. Returns 0 when the peer closed; never blocks past the
    /// socket timeout, which is reported as `error.Timeout`.
    pub fn receive(connection: *Connection, target: []u8) Error!usize {
        assert(connection.fd >= 0);
        assert(target.len > 0);
        while (true) {
            const rc = linux.recvfrom(connection.fd, target.ptr, target.len, 0, null, null);
            switch (posix.errno(rc)) {
                .SUCCESS => {
                    assert(rc <= target.len);
                    return @intCast(rc);
                },
                .INTR => continue,
                .AGAIN => return error.Timeout,
                .CONNRESET => return error.ConnectionResetByPeer,
                .NOTCONN => return error.NotConnected,
                else => |errno| return map_errno(errno),
            }
        }
    }

    /// Writes all of `bytes`, looping over partial writes.
    pub fn send_all(connection: *Connection, bytes: []const u8) Error!void {
        assert(connection.fd >= 0);
        if (bytes.len > response_bytes_max) return error.MessageTooLarge;
        var sent: usize = 0;
        while (sent < bytes.len) {
            const rc = linux.sendto(connection.fd, bytes[sent..].ptr, bytes.len - sent, 0, null, 0);
            switch (posix.errno(rc)) {
                .SUCCESS => {
                    if (rc == 0) return error.ConnectionResetByPeer;
                    sent += rc;
                },
                .INTR => continue,
                .AGAIN => return error.Timeout,
                .PIPE => return error.BrokenPipe,
                .CONNRESET => return error.ConnectionResetByPeer,
                else => |errno| return map_errno(errno),
            }
        }
        assert(sent == bytes.len);
    }

    /// Reads until the end of the header block (`\r\n\r\n`) or until `head` is
    /// full, which is the byte ceiling. Returns the number of bytes read.
    pub fn receive_head(connection: *Connection, head: *buffer.Buffer) Error!usize {
        assert(head.len_bytes() <= head.capacity());
        head.reset();
        while (true) {
            if (head.is_full()) return error.HeaderTooLarge;
            const n = try connection.receive(head.bytes_free());
            if (n == 0) return error.ConnectionResetByPeer;
            head.advance(n);
            if (std.mem.indexOf(u8, head.bytes(), "\r\n\r\n") != null) return head.len_bytes();
        }
    }
};

/// A response the web adapter decides on. Held for the length of one write.
pub const Response = struct {
    status: http.Status,
    headers: []const http.Header = &.{},
    body: []const u8 = "",
};

pub const HttpHandler = *const fn (
    context: *anyopaque,
    request: *const http.Request,
) Response;

/// Serves one HTTP/1.1 request on `connection`: reads the head into `head`,
/// parses it, and writes the handler's response. Malformed input is answered
/// with the parser's status; keep-alive is off, so the caller closes after.
pub fn handle_http(
    connection: *Connection,
    head: *buffer.Buffer,
    response_buffer: []u8,
    handler: HttpHandler,
    context: *anyopaque,
) Error!void {
    assert(response_buffer.len > 0);
    assert(head.capacity() <= request_bytes_max);
    _ = connection.receive_head(head) catch |err| switch (err) {
        error.HeaderTooLarge => return respond(connection, response_buffer, .{
            .status = .headers_too_large,
        }),
        error.Timeout => return respond(connection, response_buffer, .{
            .status = .request_timeout,
        }),
        else => return err,
    };
    var storage: http.Storage = .{};
    const response: Response = switch (http.parse(head.bytes(), &storage)) {
        .request => |request| handler(context, &request),
        .rejected => |status| .{ .status = status },
    };
    return respond(connection, response_buffer, response);
}

fn respond(
    connection: *Connection,
    response_buffer: []u8,
    response: Response,
) Error!void {
    assert(response.status.code() >= 100);
    const rendered = http.render(response_buffer, response.status, response.headers, response.body);
    const bytes = rendered catch
        return respond(connection, response_buffer, .{ .status = .internal_server_error });
    try connection.send_all(bytes);
}

/// The accept loop: park for one connection, let the handler finish it, then
/// re-check `running`. Bounded by the timeout, so a shutdown request is seen
/// within `timeout_ms` without the listener thread spinning.
pub const Server = struct {
    context: *anyopaque,
    handle: *const fn (context: *anyopaque, connection: *Connection) void,

    pub fn serve(
        server: Server,
        listener: *Listener,
        running: *const std.atomic.Value(bool),
    ) Error!void {
        assert(listener.fd >= 0);
        while (running.load(.acquire)) {
            var connection = listener.accept() catch |err| switch (err) {
                error.Timeout, error.ConnectionAborted => continue,
                else => return err,
            };
            defer connection.deinit();
            server.handle(server.context, &connection);
        }
    }
};

/// Dials `address`. Used by the listener's tests and by local tooling; the
/// analysis engine has no outbound networking.
pub fn connect(address: Address) Error!Connection {
    assert(address.to_sockaddr().family == posix.AF.INET);
    if (!supported) return error.UnsupportedPlatform;
    const fd = try socket(posix.AF.INET, posix.SOCK.STREAM | posix.SOCK.CLOEXEC);
    errdefer _ = posix.system.close(fd);
    try set_timeout(fd, posix.SO.RCVTIMEO, timeout_ms);
    try set_timeout(fd, posix.SO.SNDTIMEO, timeout_ms);
    var sockaddr = address.to_sockaddr();
    while (true) {
        switch (posix.errno(linux.connect(fd, @ptrCast(&sockaddr), @sizeOf(posix.sockaddr.in)))) {
            .SUCCESS => return .{ .fd = fd, .peer = address },
            .INTR => continue,
            .CONNREFUSED => return error.ConnectionRefused,
            .ACCES => return error.AccessDenied,
            .MFILE, .NFILE => return error.TooManyOpenFiles,
            else => |errno| return map_errno(errno),
        }
    }
}

fn socket(domain: u32, socket_type: u32) Error!posix.fd_t {
    const rc = linux.socket(domain, socket_type, 0);
    switch (posix.errno(rc)) {
        .SUCCESS => {
            const fd: posix.fd_t = @intCast(rc);
            assert(fd >= 0);
            return fd;
        },
        .MFILE, .NFILE => return error.TooManyOpenFiles,
        .NOMEM, .NOBUFS => return error.SystemResources,
        else => |errno| return map_errno(errno),
    }
}

fn set_option(fd: posix.fd_t, option: u32, value: c_int) Error!void {
    const bytes = std.mem.toBytes(value);
    const rc = linux.setsockopt(fd, posix.SOL.SOCKET, option, &bytes, bytes.len);
    switch (posix.errno(rc)) {
        .SUCCESS => {},
        else => |errno| return map_errno(errno),
    }
}

fn set_timeout(fd: posix.fd_t, option: u32, milliseconds: u16) Error!void {
    assert(milliseconds > 0);
    const value = posix.timeval{
        .sec = milliseconds / 1000,
        .usec = @as(i64, milliseconds % 1000) * 1000,
    };
    const bytes = std.mem.toBytes(value);
    const rc = linux.setsockopt(fd, posix.SOL.SOCKET, option, &bytes, bytes.len);
    switch (posix.errno(rc)) {
        .SUCCESS => {},
        else => |errno| return map_errno(errno),
    }
}

fn bound_address(fd: posix.fd_t) Error!Address {
    var sockaddr: posix.sockaddr.in = undefined;
    var length: posix.socklen_t = @sizeOf(posix.sockaddr.in);
    switch (posix.errno(linux.getsockname(fd, @ptrCast(&sockaddr), &length))) {
        .SUCCESS => {},
        else => |errno| return map_errno(errno),
    }
    return Address.from_sockaddr(sockaddr);
}

fn map_errno(errno: posix.E) Error {
    return switch (errno) {
        .AGAIN => error.Timeout,
        .CONNRESET => error.ConnectionResetByPeer,
        .CONNREFUSED => error.ConnectionRefused,
        .CONNABORTED => error.ConnectionAborted,
        .ADDRINUSE => error.AddressInUse,
        .ADDRNOTAVAIL => error.AddressNotAvailable,
        .ACCES, .PERM => error.AccessDenied,
        .MFILE, .NFILE => error.TooManyOpenFiles,
        .NOMEM, .NOBUFS => error.SystemResources,
        .PIPE => error.BrokenPipe,
        .NOTCONN => error.NotConnected,
        .INVAL => error.InvalidArgument,
        .NOSYS, .OPNOTSUPP => error.UnsupportedPlatform,
        else => error.Unexpected,
    };
}

test "an address renders as host:port and knows whether it is loopback" {
    var scratch: [32]u8 = undefined;
    try std.testing.expectEqualStrings("127.0.0.1:8080", Address.loopback(8080).render(&scratch));
    try std.testing.expectEqualStrings("0.0.0.0:80", Address.any(80).render(&scratch));
    try std.testing.expect(Address.loopback(1).is_loopback());
    try std.testing.expect(!Address.any(1).is_loopback());
    try std.testing.expect(Address.loopback(1).eql(.{ .host = .{ 127, 0, 0, 1 }, .port = 1 }));
    // The sockaddr conversion round-trips the bytes and the port.
    const original = Address{ .host = .{ 192, 168, 0, 7 }, .port = 65535 };
    const round_trip = Address.from_sockaddr(original.to_sockaddr());
    try std.testing.expect(original.eql(round_trip));
}

test "a remote bind needs two explicit choices" {
    try std.testing.expectError(error.AccessDenied, Listener.init(.{ .host = .any, .port = 0 }));
    try std.testing.expectError(
        error.AccessDenied,
        Listener.init(.{ .host = .any, .port = 0, .allow_remote = false }),
    );
    // The default is loopback, and nothing else.
    const defaults: Bind = .{};
    try std.testing.expectEqual(Host.loopback, defaults.host);
    try std.testing.expect(!defaults.allow_remote);
}
