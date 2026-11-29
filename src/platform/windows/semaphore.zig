// SPDX-License-Identifier: Apache-2.0

//! Named semaphore operations used by Cobra. A namespace file owns the count;
//! per-instance Windows mutex/event objects provide cross-process exclusion and
//! wakeups. Unlink renames the namespace file before deleting it, so existing
//! mappings remain valid while the original name can immediately be reused.
//! The namespace follows the user's Windows temporary-directory permissions.
const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");
const H = *anyopaque;
const invalid: H = @ptrFromInt(std.math.maxInt(usize));
const forever: u32 = 0xffffffff;
const magic: u64 = 0x31534d4553415242;
const max_value: i32 = 0x7fffffff;
const Shared = extern struct { magic: u64, count: i32, reserved: u32, id: [16]u8 };
const Instance = struct {
    slot: ?*anyopaque,
    file: H,
    mapping: H,
    shared: *Shared,
    mutex: H,
    event: H,
};
const Sem = ?*?*anyopaque;
const Path = struct { bytes: [512:0]u16 = @splat(0), len: usize = 0 };
const Overlapped = extern struct {
    internal: usize = 0,
    internal_high: usize = 0,
    offset: u64 = 0,
    event: ?H = null,
};
extern "c" fn _errno() *c_int;
extern "kernel32" fn GetLastError() callconv(.c) u32;
extern "kernel32" fn GetTempPathW(u32, [*]u16) callconv(.c) u32;
extern "kernel32" fn CreateDirectoryW([*:0]const u16, ?*anyopaque) callconv(.c) c_int;
extern "kernel32" fn CreateFileW(
    [*:0]const u16,
    u32,
    u32,
    ?*anyopaque,
    u32,
    u32,
    ?H,
) callconv(.c) H;
extern "kernel32" fn GetFileSizeEx(H, *i64) callconv(.c) c_int;
extern "kernel32" fn SetFilePointerEx(H, i64, ?*i64, u32) callconv(.c) c_int;
extern "kernel32" fn SetEndOfFile(H) callconv(.c) c_int;
extern "kernel32" fn LockFileEx(H, u32, u32, u32, u32, *Overlapped) callconv(.c) c_int;
extern "kernel32" fn CreateFileMappingW(
    H,
    ?*anyopaque,
    u32,
    u32,
    u32,
    ?[*:0]const u16,
) callconv(.c) ?H;
extern "kernel32" fn MapViewOfFile(H, u32, u32, u32, usize) callconv(.c) ?*anyopaque;
extern "kernel32" fn UnmapViewOfFile(*const anyopaque) callconv(.c) c_int;
extern "kernel32" fn MoveFileExW([*:0]const u16, [*:0]const u16, u32) callconv(.c) c_int;
extern "kernel32" fn DeleteFileW([*:0]const u16) callconv(.c) c_int;
extern "kernel32" fn CloseHandle(H) callconv(.c) c_int;
extern "kernel32" fn CreateMutexW(?*anyopaque, c_int, [*:0]const u16) callconv(.c) ?H;
extern "kernel32" fn ReleaseMutex(H) callconv(.c) c_int;
extern "kernel32" fn CreateEventW(?*anyopaque, c_int, c_int, [*:0]const u16) callconv(.c) ?H;
extern "kernel32" fn SetEvent(H) callconv(.c) c_int;
extern "kernel32" fn ResetEvent(H) callconv(.c) c_int;
extern "kernel32" fn WaitForSingleObject(H, u32) callconv(.c) u32;
extern "advapi32" fn SystemFunction036(*anyopaque, u32) callconv(.c) u8;

comptime {
    if (builtin.os.tag == .windows) {
        @export(&open, .{ .name = "__zibra_sem_open" });
        @export(&close, .{ .name = "__zibra_sem_close" });
        @export(&unlink, .{ .name = "__zibra_sem_unlink" });
        @export(&wait, .{ .name = "__zibra_sem_wait" });
        @export(&try_wait, .{ .name = "__zibra_sem_trywait" });
        @export(&post, .{ .name = "__zibra_sem_post" });
        @export(&get_value, .{ .name = "__zibra_sem_getvalue" });
    }
}

/// Closes a handle when ownership has not been transferred.
fn close_if(keep: bool, handle: H) void {
    assert(handle != invalid);
    assert(@intFromPtr(handle) != 0);
    if (!keep) _ = CloseHandle(handle);
}

/// Unmaps a view when ownership has not been transferred.
fn unmap_if(keep: bool, view: *Shared) void {
    assert(@intFromPtr(view) != 0);
    assert(view.magic == magic or !keep);
    if (!keep) _ = UnmapViewOfFile(view);
}

/// Deletes a freshly created path when the file handle was not kept.
fn delete_if(fresh: bool, keep: bool, path: *const Path) void {
    assert(path.len < path.bytes.len);
    assert(path.bytes[path.len] == 0);
    if (fresh and !keep) _ = DeleteFileW(&path.bytes);
}

/// The two ways shared-state initialization can fail during open.
const InitError = error{ RandomFailed, BadMagic };

/// Initializes a fresh shared segment or validates an existing one.
fn init_shared(shared: *Shared, fresh: bool, value: c_uint) InitError!void {
    assert(@intFromPtr(shared) != 0);
    assert(value <= max_value);
    if (!fresh) {
        if (shared.magic != magic) return error.BadMagic;
        return;
    }
    var id: [16]u8 = undefined;
    if (SystemFunction036(&id, id.len) == 0) return error.RandomFailed;
    shared.* = .{ .magic = magic, .count = @intCast(value), .reserved = 0, .id = id };
}

fn open(name: ?[*:0]const u8, flags: c_int, mode: u16, value: c_uint) callconv(.c) Sem {
    assert(name != null);
    assert(value <= max_value);
    // This private ABI follows the pinned MinGW mode_t (unsigned short) and
    // four-argument prototype. Cobra requests 0666. Windows applies its own
    // inherited file ACL; unsupported POSIX permission requests fail explicitly.
    if (flags & ~@as(c_int, 0x100 | 0x400) != 0) return fail_open(22);
    if (flags & 0x100 != 0 and (value > max_value or mode != 0o666)) return fail_open(22);
    const path = namespace_path(name) catch return null;
    const namespace_guard = namespace_lock(&path) orelse return null;
    defer _ = CloseHandle(namespace_guard);
    const disposition: u32 = if (flags & 0x100 != 0) 4 else 3;
    const file = CreateFileW(&path.bytes, 0xc0000000, 7, null, disposition, 0x80, null);
    if (file == invalid) return fail_open(errno_from_windows(GetLastError()));
    var keep_file = false;
    defer close_if(keep_file, file);
    const existed = GetLastError() == 183;
    if (flags & 0x100 != 0 and flags & 0x400 != 0 and existed) return fail_open(17);
    var size: i64 = 0;
    if (GetFileSizeEx(file, &size) == 0) return fail_open(errno_from_windows(GetLastError()));
    const fresh = flags & 0x100 != 0 and !existed;
    defer delete_if(fresh, keep_file, &path);
    if (fresh) {
        if (SetFilePointerEx(file, @sizeOf(Shared), null, 0) == 0 or SetEndOfFile(file) == 0)
            return fail_open(errno_from_windows(GetLastError()));
    } else if (size != @sizeOf(Shared)) return fail_open(22);
    const mapping = CreateFileMappingW(file, null, 4, 0, @sizeOf(Shared), null) orelse
        return fail_open(errno_from_windows(GetLastError()));
    var keep_mapping = false;
    defer close_if(keep_mapping, mapping);
    const view = MapViewOfFile(mapping, 6, 0, 0, @sizeOf(Shared)) orelse
        return fail_open(errno_from_windows(GetLastError()));
    var keep_view = false;
    const shared: *Shared = @ptrCast(@alignCast(view));
    defer unmap_if(keep_view, shared);
    init_shared(shared, fresh, value) catch |err|
        return fail_open(if (err == error.RandomFailed) 5 else 22);
    const mutex_name = object_name("Global\\ZibraSemMutex-", &shared.id);
    const mutex = CreateMutexW(null, 0, &mutex_name.bytes) orelse
        return fail_open(errno_from_windows(GetLastError()));
    var keep_mutex = false;
    defer close_if(keep_mutex, mutex);
    if (!lock(mutex)) return null;
    defer _ = ReleaseMutex(mutex);
    if (shared.count < 0) return fail_open(22);
    const event_name = object_name("Global\\ZibraSemEvent-", &shared.id);
    const event = CreateEventW(null, 1, @intFromBool(shared.count > 0), &event_name.bytes) orelse
        return fail_open(errno_from_windows(GetLastError()));
    var keep_event = false;
    defer close_if(keep_event, event);
    const instance = std.heap.c_allocator.create(Instance) catch return fail_open(12);
    instance.* = .{
        .slot = instance,
        .file = file,
        .mapping = mapping,
        .shared = shared,
        .mutex = mutex,
        .event = event,
    };
    keep_file = true;
    keep_mapping = true;
    keep_view = true;
    keep_mutex = true;
    keep_event = true;
    return &instance.slot;
}

fn close(sem: Sem) callconv(.c) c_int {
    assert(sem != null);
    const instance = decode(sem) orelse return -1;
    assert(@intFromPtr(instance) != 0);
    const ok = UnmapViewOfFile(instance.shared) != 0;
    const map_ok = CloseHandle(instance.mapping) != 0;
    const file_ok = CloseHandle(instance.file) != 0;
    const mutex_ok = CloseHandle(instance.mutex) != 0;
    const event_ok = CloseHandle(instance.event) != 0;
    instance.slot = null;
    std.heap.c_allocator.destroy(instance);
    if (!(ok and map_ok and file_ok and mutex_ok and event_ok)) return fail(5);
    return 0;
}

fn unlink(name: ?[*:0]const u8) callconv(.c) c_int {
    assert(name != null);
    assert(@sizeOf(Path) == 520);
    const path = namespace_path(name) catch return -1;
    const namespace_guard = namespace_lock(&path) orelse return -1;
    defer _ = CloseHandle(namespace_guard);
    var id: [16]u8 = undefined;
    if (SystemFunction036(&id, id.len) == 0) return fail(5);
    var tombstone = path;
    append_ascii(&tombstone, ".unlinked-") catch return fail(36);
    append_hex(&tombstone, &id) catch return fail(36);
    // FILE_SHARE_DELETE on every open permits rename while an old mapping is
    // live. Distinct instance IDs keep old and new waiters entirely separate.
    if (MoveFileExW(&path.bytes, &tombstone.bytes, 8) == 0)
        return fail(errno_from_windows(GetLastError()));
    if (DeleteFileW(&tombstone.bytes) == 0) return fail(errno_from_windows(GetLastError()));
    return 0;
}

fn wait(sem: Sem) callconv(.c) c_int {
    assert(sem != null);
    assert(@sizeOf(Shared) == 32);
    return take(sem, false);
}
fn try_wait(sem: Sem) callconv(.c) c_int {
    assert(sem != null);
    assert(@sizeOf(Shared) == 32);
    return take(sem, true);
}
fn take(sem: Sem, nonblocking: bool) c_int {
    assert(sem != null);
    assert(@sizeOf(Shared) == 32);
    const instance = decode(sem) orelse return -1;
    while (true) {
        if (!lock(instance.mutex)) return -1;
        const consumed = consume(&instance.shared.count);
        const updated = if (instance.shared.count == 0)
            ResetEvent(instance.event)
        else
            SetEvent(instance.event);
        const released = ReleaseMutex(instance.mutex);
        if (updated == 0 or released == 0) return fail(5);
        if (consumed) return 0;
        if (nonblocking) return fail(11);
        if (WaitForSingleObject(instance.event, forever) != 0)
            return fail(errno_from_windows(GetLastError()));
    }
}

fn post(sem: Sem) callconv(.c) c_int {
    assert(sem != null);
    assert(@sizeOf(Shared) == 32);
    const instance = decode(sem) orelse return -1;
    if (!lock(instance.mutex)) return -1;
    defer _ = ReleaseMutex(instance.mutex);
    if (!increment(&instance.shared.count)) return fail(132); // EOVERFLOW
    if (SetEvent(instance.event) == 0) return fail(errno_from_windows(GetLastError()));
    return 0;
}
fn get_value(sem: Sem, destination: ?*c_int) callconv(.c) c_int {
    assert(sem != null);
    assert(destination != null);
    const output = destination orelse return fail(22);
    const instance = decode(sem) orelse return -1;
    if (!lock(instance.mutex)) return -1;
    defer _ = ReleaseMutex(instance.mutex);
    output.* = instance.shared.count;
    return 0;
}

fn decode(sem: Sem) ?*Instance {
    assert(sem != null);
    assert(@alignOf(Instance) >= @alignOf(usize));
    const slot = sem orelse {
        _ = fail(22);
        return null;
    };
    const raw = slot.* orelse {
        _ = fail(22);
        return null;
    };
    return @ptrCast(@alignCast(raw));
}
fn lock(mutex: H) bool {
    assert(mutex != invalid);
    assert(@intFromPtr(mutex) != 0);
    const result = WaitForSingleObject(mutex, forever);
    // An abandoned mutex still grants ownership; every waiter reconstructs
    // the event state from the shared count before releasing it.
    if (result == 0 or result == 128) return true;
    _ = fail(errno_from_windows(GetLastError()));
    return false;
}
fn namespace_path(name: ?[*:0]const u8) !Path {
    assert(name != null);
    assert(@sizeOf(Path) == 520);
    const raw = name orelse {
        _ = fail(22);
        return error.InvalidName;
    };
    const value = std.mem.span(raw);
    if (!valid_name(value)) {
        _ = fail(22);
        return error.InvalidName;
    }
    var path: Path = .{};
    const length = GetTempPathW(@intCast(path.bytes.len), &path.bytes);
    if (length == 0) {
        _ = fail(errno_from_windows(GetLastError()));
        return error.TempPath;
    }
    if (length >= path.bytes.len) {
        _ = fail(36);
        return error.TempPathTooLong;
    }
    path.len = length;
    append_ascii(&path, "zibra-posix-semaphores-v1") catch {
        _ = fail(36);
        return error.TempPathTooLong;
    };
    if (CreateDirectoryW(&path.bytes, null) == 0 and GetLastError() != 183) {
        _ = fail(errno_from_windows(GetLastError()));
        return error.NamespaceDirectory;
    }
    var hash: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(value, &hash, .{});
    append_ascii(&path, "\\") catch {
        _ = fail(36);
        return error.TempPathTooLong;
    };
    append_hex(&path, &hash) catch {
        _ = fail(36);
        return error.TempPathTooLong;
    };
    return path;
}
fn namespace_lock(path: *const Path) ?H {
    assert(path.len < path.bytes.len);
    assert(path.bytes[path.len] == 0);
    var lock_path = path.*;
    append_ascii(&lock_path, ".lock") catch {
        _ = fail(36);
        return null;
    };
    const file = CreateFileW(&lock_path.bytes, 0xc0000000, 3, null, 4, 0x80, null);
    if (file == invalid) {
        _ = fail(errno_from_windows(GetLastError()));
        return null;
    }
    var overlapped: Overlapped = .{};
    // A file lock also handles case/alias spellings of the temp directory.
    // Closing the guard releases this byte-range lock, including after crashes.
    if (LockFileEx(file, 2, 0, 1, 0, &overlapped) == 0) {
        const number = errno_from_windows(GetLastError());
        _ = CloseHandle(file);
        _ = fail(number);
        return null;
    }
    return file;
}
fn object_name(prefix: []const u8, id: []const u8) Path {
    assert(prefix.len > 0);
    assert(id.len > 0);
    var name: Path = .{};
    append_ascii(&name, prefix) catch unreachable;
    append_hex(&name, id) catch unreachable;
    return name;
}
fn append_ascii(path: *Path, bytes: []const u8) !void {
    assert(path.len <= path.bytes.len);
    assert(bytes.len <= path.bytes.len);
    if (path.len + bytes.len >= path.bytes.len) return error.PathTooLong;
    for (bytes) |byte| {
        path.bytes[path.len] = byte;
        path.len += 1;
    }
    path.bytes[path.len] = 0;
}
fn append_hex(path: *Path, bytes: []const u8) !void {
    assert(path.len <= path.bytes.len);
    assert(bytes.len <= 255);
    const digits = "0123456789abcdef";
    for (bytes) |byte| try append_ascii(path, &.{ digits[byte >> 4], digits[byte & 15] });
}
fn valid_name(name: []const u8) bool {
    assert(name.len <= 64 * 1024 * 1024);
    assert(name.len <= 512);
    return name.len >= 2 and name.len <= 255 and name[0] == '/' and
        std.mem.findScalar(u8, name[1..], '/') == null;
}
fn consume(count: *i32) bool {
    assert(count.* >= 0);
    assert(@intFromPtr(count) != 0);
    if (count.* == 0) return false;
    count.* -= 1;
    return true;
}
fn increment(count: *i32) bool {
    assert(count.* >= 0);
    assert(@intFromPtr(count) != 0);
    if (count.* == max_value) return false;
    count.* += 1;
    return true;
}
fn errno_from_windows(code: u32) c_int {
    assert(code <= 0xffff);
    const result: c_int = switch (code) {
        2, 3 => 2,
        5 => 13,
        6 => 22,
        8, 14 => 12,
        80, 183 => 17,
        206 => 36,
        else => 5,
    };
    assert(result > 0);
    return result;
}
fn fail(number: c_int) c_int {
    assert(number > 0);
    // `_errno` returns the CRT's per-thread slot, which the declaration types
    // as non-null: only the value written through it can be checked.
    assert(@sizeOf(c_int) == 4);
    _errno().* = number;
    assert(_errno().* == number);
    return -1;
}
fn fail_open(number: c_int) Sem {
    assert(number > 0);
    _ = fail(number);
    assert(_errno().* == number);
    return null;
}

test "semaphore count boundaries, names, and instance identities" {
    var count: i32 = 1;
    try std.testing.expect(consume(&count));
    try std.testing.expect(!consume(&count));
    try std.testing.expect(increment(&count));
    try std.testing.expectEqual(@as(i32, 1), count);
    count = max_value;
    try std.testing.expect(!increment(&count));
    try std.testing.expectEqual(max_value, count);
    for ([_][]const u8{ "/C1_0", "/C2_255", "/x" }) |name| try std.testing.expect(valid_name(name));
    for ([_][]const u8{ "", "/", "x", "/x/y" }) |name| try std.testing.expect(!valid_name(name));
    const first = object_name("Global\\ZibraSemEvent-", &.{ 0, 0x7f });
    const second = object_name("Global\\ZibraSemEvent-", &.{ 0, 0xff });
    try std.testing.expect(!std.mem.eql(
        u16,
        first.bytes[0..first.len],
        second.bytes[0..second.len],
    ));
    try std.testing.expectEqual(@as(usize, 32), @sizeOf(Shared));
    try std.testing.expectEqual(@as(c_int, 17), errno_from_windows(183));
}
