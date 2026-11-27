const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __strcpy_chk([*c]u8, [*c]const u8, c_ulong) [*c]u8;
extern fn @"llvm.objectsize.i64.p0"(?*const anyopaque, bool, bool, bool) callconv(.auto) usize;
inline fn __zibra_object_size(pointer: anytype, comptime mode: c_int) c_ulong {
    if (@TypeOf(pointer) == @TypeOf(null)) return if ((mode & 2) != 0) 0 else ~@as(c_ulong, 0);
    if ((mode & 1) != 0) {
        const info = @typeInfo(@TypeOf(pointer));
        if (info == .pointer and info.pointer.size == .one) return @sizeOf(info.pointer.child);
    }
    return @"llvm.objectsize.i64.p0"(@ptrCast(pointer), (mode & 2) != 0, true, false);
}
inline fn __zibra_object_size_offset(pointer:
anytype, comptime offset: usize,
comptime mode: c_int) c_ulong {
    const info = @typeInfo(@TypeOf(pointer)).pointer;
    const child = @typeInfo(info.child);
    const stride =
    if (info.size == .one and child ==
    .array) @sizeOf(child.array.child)
    else @sizeOf(info.child);
    const bytes = offset * stride;
    if ((mode & 1) != 0 and info.size
    == .one and child == .array) return
    @sizeOf(info.child) -| bytes;
    return @"llvm.objectsize.i64.p0"(@as(
    [*]const u8, @ptrCast(pointer)) +
    bytes, (mode & 2) != 0, true, false);
}
inline fn __zibra_object_size_index(container:
anytype, comptime __zibra_element_index:
usize, comptime mode: c_int) c_ulong
{
    const child = @typeInfo(@typeInfo(@TypeOf(container)).pointer.child);
    if (child == .pointer) return
    __zibra_object_size_offset(container.*,
    __zibra_element_index, mode);
    return __zibra_object_size_offset(container, __zibra_element_index, mode);
}
pub extern fn __memcpy_chk(?*anyopaque, ?*const anyopaque, c_ulong, c_ulong) ?*anyopaque;
pub extern fn __strncpy_chk([*c]u8, [*c]const u8, c_ulong, c_ulong) [*c]u8;
pub extern fn __strncat_chk([*c]u8, [*c]const u8, c_ulong, c_ulong) [*c]u8;
pub extern fn __sprintf_chk([*c]u8, c_int, c_ulong, [*c]const u8, ...) c_int;
pub extern fn __memset_chk(?*anyopaque, c_int, c_ulong, c_ulong) ?*anyopaque;
pub extern fn __snprintf_chk([*c]u8, c_ulong, c_int, c_ulong, [*c]const u8, ...) c_int;
pub extern fn __strcat_chk([*c]u8, [*c]const u8, c_ulong) [*c]u8;
pub const __int8_t = i8;
pub const __uint8_t = u8;
pub const __int16_t = c_short;
pub const __uint16_t = c_ushort;
pub const __int32_t = c_int;
pub const __uint32_t = c_uint;
pub const __int64_t = c_longlong;
pub const __uint64_t = c_ulonglong;
pub const __darwin_intptr_t = c_long;
pub const __darwin_natural_t = c_uint;
pub const __darwin_ct_rune_t = c_int;
pub const __mbstate_t = extern union {
    __mbstate8: [128]u8,
    _mbstateL: c_longlong,
};
pub const __darwin_mbstate_t = __mbstate_t;
pub const __darwin_ptrdiff_t = c_long;
pub const __darwin_size_t = c_ulong;
pub const struct___va_list_tag_1 = extern struct {
    unnamed_0: c_uint,
    unnamed_1: c_uint,
    unnamed_2: ?*anyopaque,
    unnamed_3: ?*anyopaque,
};
pub const __builtin_va_list = [1]struct___va_list_tag_1;
pub const __darwin_va_list = __builtin_va_list;
pub const __darwin_wchar_t = c_int;
pub const __darwin_rune_t = __darwin_wchar_t;
pub const __darwin_wint_t = c_int;
pub const __darwin_clock_t = c_ulong;
pub const __darwin_socklen_t = __uint32_t;
pub const __darwin_ssize_t = c_long;
pub const __darwin_time_t = c_long;
pub const __darwin_blkcnt_t = __int64_t;
pub const __darwin_blksize_t = __int32_t;
pub const __darwin_dev_t = __int32_t;
pub const __darwin_fsblkcnt_t = c_uint;
pub const __darwin_fsfilcnt_t = c_uint;
pub const __darwin_gid_t = __uint32_t;
pub const __darwin_id_t = __uint32_t;
pub const __darwin_ino64_t = __uint64_t;
pub const __darwin_ino_t = __darwin_ino64_t;
pub const __darwin_mach_port_name_t = __darwin_natural_t;
pub const __darwin_mach_port_t = __darwin_mach_port_name_t;
pub const __darwin_mode_t = __uint16_t;
pub const __darwin_off_t = __int64_t;
pub const __darwin_pid_t = __int32_t;
pub const __darwin_sigset_t = __uint32_t;
pub const __darwin_suseconds_t = __int32_t;
pub const __darwin_uid_t = __uint32_t;
pub const __darwin_useconds_t = __uint32_t;
pub const __darwin_uuid_t = [16]u8;
pub const __darwin_uuid_string_t = [37]u8;
pub const struct___darwin_pthread_handler_rec = extern struct {
    __routine: ?*const fn (?*anyopaque) callconv(.c) void,
    __arg: ?*anyopaque,
    __next: [*c]struct___darwin_pthread_handler_rec,
};
pub const struct__opaque_pthread_attr_t = extern struct {
    __sig: c_long,
    __opaque: [56]u8,
    pub const pthread_attr_set_qos_class_np = __root.pthread_attr_set_qos_class_np;
    pub const pthread_attr_get_qos_class_np = __root.pthread_attr_get_qos_class_np;
    pub const pthread_attr_destroy = __root.pthread_attr_destroy;
    pub const pthread_attr_getdetachstate = __root.pthread_attr_getdetachstate;
    pub const pthread_attr_getguardsize = __root.pthread_attr_getguardsize;
    pub const pthread_attr_getinheritsched = __root.pthread_attr_getinheritsched;
    pub const pthread_attr_getschedparam = __root.pthread_attr_getschedparam;
    pub const pthread_attr_getschedpolicy = __root.pthread_attr_getschedpolicy;
    pub const pthread_attr_getscope = __root.pthread_attr_getscope;
    pub const pthread_attr_getstack = __root.pthread_attr_getstack;
    pub const pthread_attr_getstackaddr = __root.pthread_attr_getstackaddr;
    pub const pthread_attr_getstacksize = __root.pthread_attr_getstacksize;
    pub const pthread_attr_init = __root.pthread_attr_init;
    pub const pthread_attr_setdetachstate = __root.pthread_attr_setdetachstate;
    pub const pthread_attr_setguardsize = __root.pthread_attr_setguardsize;
    pub const pthread_attr_setinheritsched = __root.pthread_attr_setinheritsched;
    pub const pthread_attr_setschedparam = __root.pthread_attr_setschedparam;
    pub const pthread_attr_setschedpolicy = __root.pthread_attr_setschedpolicy;
    pub const pthread_attr_setscope = __root.pthread_attr_setscope;
    pub const pthread_attr_setstack = __root.pthread_attr_setstack;
    pub const pthread_attr_setstackaddr = __root.pthread_attr_setstackaddr;
    pub const pthread_attr_setstacksize = __root.pthread_attr_setstacksize;
    pub const np = __root.pthread_attr_set_qos_class_np;
    pub const destroy = __root.pthread_attr_destroy;
    pub const getdetachstate = __root.pthread_attr_getdetachstate;
    pub const getguardsize = __root.pthread_attr_getguardsize;
    pub const getinheritsched = __root.pthread_attr_getinheritsched;
    pub const getschedparam = __root.pthread_attr_getschedparam;
    pub const getschedpolicy = __root.pthread_attr_getschedpolicy;
    pub const getscope = __root.pthread_attr_getscope;
    pub const getstack = __root.pthread_attr_getstack;
    pub const getstackaddr = __root.pthread_attr_getstackaddr;
    pub const getstacksize = __root.pthread_attr_getstacksize;
    pub const init = __root.pthread_attr_init;
    pub const setdetachstate = __root.pthread_attr_setdetachstate;
    pub const setguardsize = __root.pthread_attr_setguardsize;
    pub const setinheritsched = __root.pthread_attr_setinheritsched;
    pub const setschedparam = __root.pthread_attr_setschedparam;
    pub const setschedpolicy = __root.pthread_attr_setschedpolicy;
    pub const setscope = __root.pthread_attr_setscope;
    pub const setstack = __root.pthread_attr_setstack;
    pub const setstackaddr = __root.pthread_attr_setstackaddr;
    pub const setstacksize = __root.pthread_attr_setstacksize;
};
pub const struct__opaque_pthread_cond_t = extern struct {
    __sig: c_long,
    __opaque: [40]u8,
    pub const pthread_cond_broadcast = __root.pthread_cond_broadcast;
    pub const pthread_cond_destroy = __root.pthread_cond_destroy;
    pub const pthread_cond_init = __root.pthread_cond_init;
    pub const pthread_cond_signal = __root.pthread_cond_signal;
    pub const pthread_cond_timedwait = __root.pthread_cond_timedwait;
    pub const pthread_cond_wait = __root.pthread_cond_wait;
    pub const pthread_cond_signal_thread_np = __root.pthread_cond_signal_thread_np;
    pub const pthread_cond_timedwait_relative_np = __root.pthread_cond_timedwait_relative_np;
    pub const broadcast = __root.pthread_cond_broadcast;
    pub const destroy = __root.pthread_cond_destroy;
    pub const init = __root.pthread_cond_init;
    pub const timedwait = __root.pthread_cond_timedwait;
    pub const np = __root.pthread_cond_signal_thread_np;
};
pub const struct__opaque_pthread_condattr_t = extern struct {
    __sig: c_long,
    __opaque: [8]u8,
    pub const pthread_condattr_destroy = __root.pthread_condattr_destroy;
    pub const pthread_condattr_init = __root.pthread_condattr_init;
    pub const pthread_condattr_getpshared = __root.pthread_condattr_getpshared;
    pub const pthread_condattr_setpshared = __root.pthread_condattr_setpshared;
    pub const destroy = __root.pthread_condattr_destroy;
    pub const init = __root.pthread_condattr_init;
    pub const getpshared = __root.pthread_condattr_getpshared;
    pub const setpshared = __root.pthread_condattr_setpshared;
};
pub const struct__opaque_pthread_mutex_t = extern struct {
    __sig: c_long,
    __opaque: [56]u8,
    pub const pthread_mutex_destroy = __root.pthread_mutex_destroy;
    pub const pthread_mutex_getprioceiling = __root.pthread_mutex_getprioceiling;
    pub const pthread_mutex_init = __root.pthread_mutex_init;
    pub const pthread_mutex_lock = __root.pthread_mutex_lock;
    pub const pthread_mutex_setprioceiling = __root.pthread_mutex_setprioceiling;
    pub const pthread_mutex_trylock = __root.pthread_mutex_trylock;
    pub const pthread_mutex_unlock = __root.pthread_mutex_unlock;
    pub const destroy = __root.pthread_mutex_destroy;
    pub const getprioceiling = __root.pthread_mutex_getprioceiling;
    pub const init = __root.pthread_mutex_init;
    pub const lock = __root.pthread_mutex_lock;
    pub const setprioceiling = __root.pthread_mutex_setprioceiling;
    pub const trylock = __root.pthread_mutex_trylock;
    pub const unlock = __root.pthread_mutex_unlock;
};
pub const struct__opaque_pthread_mutexattr_t = extern struct {
    __sig: c_long,
    __opaque: [8]u8,
    pub const pthread_mutexattr_destroy = __root.pthread_mutexattr_destroy;
    pub const pthread_mutexattr_getprioceiling = __root.pthread_mutexattr_getprioceiling;
    pub const pthread_mutexattr_getprotocol = __root.pthread_mutexattr_getprotocol;
    pub const pthread_mutexattr_getpshared = __root.pthread_mutexattr_getpshared;
    pub const pthread_mutexattr_gettype = __root.pthread_mutexattr_gettype;
    pub const pthread_mutexattr_getpolicy_np = __root.pthread_mutexattr_getpolicy_np;
    pub const pthread_mutexattr_init = __root.pthread_mutexattr_init;
    pub const pthread_mutexattr_setprioceiling = __root.pthread_mutexattr_setprioceiling;
    pub const pthread_mutexattr_setprotocol = __root.pthread_mutexattr_setprotocol;
    pub const pthread_mutexattr_setpshared = __root.pthread_mutexattr_setpshared;
    pub const pthread_mutexattr_settype = __root.pthread_mutexattr_settype;
    pub const pthread_mutexattr_setpolicy_np = __root.pthread_mutexattr_setpolicy_np;
    pub const destroy = __root.pthread_mutexattr_destroy;
    pub const getprioceiling = __root.pthread_mutexattr_getprioceiling;
    pub const getprotocol = __root.pthread_mutexattr_getprotocol;
    pub const getpshared = __root.pthread_mutexattr_getpshared;
    pub const gettype = __root.pthread_mutexattr_gettype;
    pub const np = __root.pthread_mutexattr_getpolicy_np;
    pub const init = __root.pthread_mutexattr_init;
    pub const setprioceiling = __root.pthread_mutexattr_setprioceiling;
    pub const setprotocol = __root.pthread_mutexattr_setprotocol;
    pub const setpshared = __root.pthread_mutexattr_setpshared;
    pub const settype = __root.pthread_mutexattr_settype;
};
pub const struct__opaque_pthread_once_t = extern struct {
    __sig: c_long,
    __opaque: [8]u8,
    pub const pthread_once = __root.pthread_once;
    pub const once = __root.pthread_once;
};
pub const struct__opaque_pthread_rwlock_t = extern struct {
    __sig: c_long,
    __opaque: [192]u8,
    pub const pthread_rwlock_destroy = __root.pthread_rwlock_destroy;
    pub const pthread_rwlock_init = __root.pthread_rwlock_init;
    pub const pthread_rwlock_rdlock = __root.pthread_rwlock_rdlock;
    pub const pthread_rwlock_tryrdlock = __root.pthread_rwlock_tryrdlock;
    pub const pthread_rwlock_trywrlock = __root.pthread_rwlock_trywrlock;
    pub const pthread_rwlock_wrlock = __root.pthread_rwlock_wrlock;
    pub const pthread_rwlock_unlock = __root.pthread_rwlock_unlock;
    pub const destroy = __root.pthread_rwlock_destroy;
    pub const init = __root.pthread_rwlock_init;
    pub const rdlock = __root.pthread_rwlock_rdlock;
    pub const tryrdlock = __root.pthread_rwlock_tryrdlock;
    pub const trywrlock = __root.pthread_rwlock_trywrlock;
    pub const wrlock = __root.pthread_rwlock_wrlock;
    pub const unlock = __root.pthread_rwlock_unlock;
};
pub const struct__opaque_pthread_rwlockattr_t = extern struct {
    __sig: c_long,
    __opaque: [16]u8,
    pub const pthread_rwlockattr_destroy = __root.pthread_rwlockattr_destroy;
    pub const pthread_rwlockattr_getpshared = __root.pthread_rwlockattr_getpshared;
    pub const pthread_rwlockattr_init = __root.pthread_rwlockattr_init;
    pub const pthread_rwlockattr_setpshared = __root.pthread_rwlockattr_setpshared;
    pub const destroy = __root.pthread_rwlockattr_destroy;
    pub const getpshared = __root.pthread_rwlockattr_getpshared;
    pub const init = __root.pthread_rwlockattr_init;
    pub const setpshared = __root.pthread_rwlockattr_setpshared;
};
pub const struct__opaque_pthread_t = extern struct {
    __sig: c_long,
    __cleanup_stack: [*c]struct___darwin_pthread_handler_rec,
    __opaque: [8176]u8,
    pub const pthread_kill = __root.pthread_kill;
    pub const pthread_get_qos_class_np = __root.pthread_get_qos_class_np;
    pub const pthread_override_qos_class_start_np = __root.pthread_override_qos_class_start_np;
    pub const pthread_cancel = __root.pthread_cancel;
    pub const pthread_detach = __root.pthread_detach;
    pub const pthread_equal = __root.pthread_equal;
    pub const pthread_getschedparam = __root.pthread_getschedparam;
    pub const pthread_join = __root.pthread_join;
    pub const pthread_setschedparam = __root.pthread_setschedparam;
    pub const pthread_threadid_np = __root.pthread_threadid_np;
    pub const pthread_getname_np = __root.pthread_getname_np;
    pub const pthread_mach_thread_np = __root.pthread_mach_thread_np;
    pub const pthread_get_stacksize_np = __root.pthread_get_stacksize_np;
    pub const pthread_get_stackaddr_np = __root.pthread_get_stackaddr_np;
    pub const np = __root.pthread_get_qos_class_np;
    pub const cancel = __root.pthread_cancel;
    pub const detach = __root.pthread_detach;
    pub const equal = __root.pthread_equal;
    pub const getschedparam = __root.pthread_getschedparam;
    pub const join = __root.pthread_join;
    pub const setschedparam = __root.pthread_setschedparam;
};
pub const __darwin_pthread_attr_t = struct__opaque_pthread_attr_t;
pub const __darwin_pthread_cond_t = struct__opaque_pthread_cond_t;
pub const __darwin_pthread_condattr_t = struct__opaque_pthread_condattr_t;
pub const __darwin_pthread_key_t = c_ulong;
pub const __darwin_pthread_mutex_t = struct__opaque_pthread_mutex_t;
pub const __darwin_pthread_mutexattr_t = struct__opaque_pthread_mutexattr_t;
pub const __darwin_pthread_once_t = struct__opaque_pthread_once_t;
pub const __darwin_pthread_rwlock_t = struct__opaque_pthread_rwlock_t;
pub const __darwin_pthread_rwlockattr_t = struct__opaque_pthread_rwlockattr_t;
pub const __darwin_pthread_t = [*c]struct__opaque_pthread_t;
pub const __darwin_nl_item = c_int;
pub const __darwin_wctrans_t = c_int;
pub const __darwin_wctype_t = __uint32_t;
pub const u_int8_t = u8;
pub const u_int16_t = c_ushort;
pub const u_int32_t = c_uint;
pub const u_int64_t = c_ulonglong;
pub const register_t = i64;
pub const user_addr_t = u_int64_t;
pub const user_size_t = u_int64_t;
pub const user_ssize_t = i64;
pub const user_long_t = i64;
pub const user_ulong_t = u_int64_t;
pub const user_time_t = i64;
pub const user_off_t = i64;
pub const syscall_arg_t = u_int64_t;
pub const va_list = __darwin_va_list;
pub extern fn renameat(c_int, [*c]const u8, c_int, [*c]const u8) c_int;
pub extern fn renamex_np([*c]const u8, [*c]const u8, c_uint) c_int;
pub extern fn renameatx_np(c_int, [*c]const u8, c_int, [*c]const u8, c_uint) c_int;
pub extern fn printf(noalias [*c]const u8, ...) c_int;
pub const fpos_t = __darwin_off_t;
pub const struct___sbuf = extern struct {
    _base: [*c]u8,
    _size: c_int,
};
pub const struct___sFILEX = opaque {};
pub const struct___sFILE = extern struct {
    _p: [*c]u8,
    _r: c_int,
    _w: c_int,
    _flags: c_short,
    _file: c_short,
    _bf: struct___sbuf,
    _lbfsize: c_int,
    _cookie: ?*anyopaque,
    _close: ?*const fn (?*anyopaque) callconv(.c) c_int,
    _read: ?*const fn (?*anyopaque, [*c]u8, __n: c_int) callconv(.c) c_int,
    _seek: ?*const fn (?*anyopaque, fpos_t, c_int) callconv(.c) fpos_t,
    _write: ?*const fn (?*anyopaque, [*c]const u8, __n: c_int) callconv(.c) c_int,
    _ub: struct___sbuf,
    _extra: ?*struct___sFILEX,
    _ur: c_int,
    _ubuf: [3]u8,
    _nbuf: [1]u8,
    _lb: struct___sbuf,
    _blksize: c_int,
    _offset: fpos_t,
    pub const clearerr = __root.clearerr;
    pub const fclose = __root.fclose;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const fflush = __root.fflush;
    pub const fgetc = __root.fgetc;
    pub const fgetpos = __root.fgetpos;
    pub const fprintf = __root.fprintf;
    pub const fscanf = __root.fscanf;
    pub const fseek = __root.fseek;
    pub const fsetpos = __root.fsetpos;
    pub const ftell = __root.ftell;
    pub const getc = __root.getc;
    pub const rewind = __root.rewind;
    pub const setbuf = __root.setbuf;
    pub const setvbuf = __root.setvbuf;
    pub const vfprintf = __root.vfprintf;
    pub const fileno = __root.fileno;
    pub const pclose = __root.pclose;
    pub const __srget = __root.__srget;
    pub const __svfscanf = __root.__svfscanf;
    pub const flockfile = __root.flockfile;
    pub const ftrylockfile = __root.ftrylockfile;
    pub const funlockfile = __root.funlockfile;
    pub const getc_unlocked = __root.getc_unlocked;
    pub const getw = __root.getw;
    pub const fseeko = __root.fseeko;
    pub const ftello = __root.ftello;
    pub const vfscanf = __root.vfscanf;
    pub const fgetln = __root.fgetln;
    pub const fpurge = __root.fpurge;
    pub const setbuffer = __root.setbuffer;
    pub const setlinebuf = __root.setlinebuf;
    pub const show_line = __root.show_line;
    pub const prep_prog = __root.prep_prog;
    pub const show_error = __root.show_error;
    pub const what_type = __root.what_type;
    pub const show_transition = __root.show_transition;
    pub const show_state = __root.show_state;
    pub const set_report = __root.set_report;
    pub const srget = __root.__srget;
    pub const svfscanf = __root.__svfscanf;
    pub const unlocked = __root.getc_unlocked;
    pub const line = __root.show_line;
    pub const prog = __root.prep_prog;
    pub const @"error" = __root.show_error;
    pub const @"type" = __root.what_type;
    pub const transition = __root.show_transition;
    pub const state = __root.show_state;
    pub const report = __root.set_report;
};
pub const FILE = struct___sFILE;
pub extern var __stdinp: [*c]FILE;
pub extern var __stdoutp: [*c]FILE;
pub extern var __stderrp: [*c]FILE;
pub extern fn clearerr([*c]FILE) void;
pub extern fn fclose([*c]FILE) c_int;
pub extern fn feof([*c]FILE) c_int;
pub extern fn ferror([*c]FILE) c_int;
pub extern fn fflush([*c]FILE) c_int;
pub extern fn fgetc([*c]FILE) c_int;
pub extern fn fgetpos(noalias [*c]FILE, [*c]fpos_t) c_int;
pub extern fn fgets(noalias [*c]u8, __size: c_int, [*c]FILE) [*c]u8;
pub extern fn fopen(noalias __filename: [*c]const u8, noalias __mode: [*c]const u8) [*c]FILE;
pub extern fn fprintf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn fputc(c_int, [*c]FILE) c_int;
pub extern fn fputs(noalias [*c]const u8, noalias [*c]FILE) c_int;
pub extern fn fread(noalias __ptr:
?*anyopaque, __size: usize, __nitems:
usize, noalias __stream: [*c]FILE)
usize;
pub extern fn freopen(noalias [*c]const u8, noalias [*c]const u8, noalias [*c]FILE) [*c]FILE;
pub extern fn fscanf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn fseek([*c]FILE, c_long, c_int) c_int;
pub extern fn fsetpos([*c]FILE, [*c]const fpos_t) c_int;
pub extern fn ftell([*c]FILE) c_long;
pub extern fn fwrite(noalias __ptr:
?*const anyopaque, __size: usize,
__nitems: usize, noalias __stream:
[*c]FILE) usize;
pub extern fn getc([*c]FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn gets([*c]u8) [*c]u8;
pub extern fn perror([*c]const u8) void;
pub extern fn putc(c_int, [*c]FILE) c_int;
pub extern fn putchar(c_int) c_int;
pub extern fn puts([*c]const u8) c_int;
pub extern fn remove([*c]const u8) c_int;
pub extern fn rename(__old: [*c]const u8, __new: [*c]const u8) c_int;
pub extern fn rewind([*c]FILE) void;
pub extern fn scanf(noalias [*c]const u8, ...) c_int;
pub extern fn setbuf(noalias [*c]FILE, noalias [*c]u8) void;
pub extern fn setvbuf(noalias [*c]FILE, noalias [*c]u8, c_int, __size: usize) c_int;
pub extern fn sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias [*c]const u8, noalias [*c]const u8, ...) c_int;
pub extern fn tmpfile() [*c]FILE;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn ungetc(c_int, [*c]FILE) c_int;
pub extern fn vfprintf(noalias [*c]FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vprintf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsprintf(noalias [*c]u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn ctermid([*c]u8) [*c]u8;
pub extern fn fdopen(c_int, [*c]const u8) [*c]FILE;
pub extern fn fileno([*c]FILE) c_int;
pub extern fn pclose([*c]FILE) c_int;
pub extern fn popen([*c]const u8, [*c]const u8) [*c]FILE;
pub extern fn __srget([*c]FILE) c_int;
pub extern fn __svfscanf([*c]FILE, [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn __swbuf(c_int, [*c]FILE) c_int;
pub inline fn __sputc(arg__c: c_int, arg__p: [*c]FILE) c_int {
    var _c = arg__c;
    _ = &_c;
    var _p = arg__p;
    _ = &_p;
    if (((blk: {
        const ref = &_p.*._w;
        ref.* -= 1;
        break :blk ref.*;
    }) >= @as(c_int, 0)) or ((_p.*._w
    >= _p.*._lbfsize) and (@as(c_int,
    @as(u8, @bitCast(@as(i8, @truncate(_c)))))
    != @as(c_int, '\n')))) return blk:
    {
        const tmp = @as(u8, @bitCast(@as(i8, @truncate(_c))));
        (blk_1: {
            const ref = &_p.*._p;
            const tmp_2 = ref.*;
            ref.* += 1;
            break :blk_1 tmp_2;
        }).* = tmp;
        break :blk tmp;
    } else return __swbuf(_c, _p);
}
pub extern fn flockfile([*c]FILE) void;
pub extern fn ftrylockfile([*c]FILE) c_int;
pub extern fn funlockfile([*c]FILE) void;
pub extern fn getc_unlocked([*c]FILE) c_int;
pub extern fn getchar_unlocked() c_int;
pub extern fn putc_unlocked(c_int, [*c]FILE) c_int;
pub extern fn putchar_unlocked(c_int) c_int;
pub extern fn getw([*c]FILE) c_int;
pub extern fn putw(c_int, [*c]FILE) c_int;
pub extern fn tempnam(__dir: [*c]const u8, __prefix: [*c]const u8) [*c]u8;
pub const off_t = __darwin_off_t;
pub extern fn fseeko(__stream: [*c]FILE, __offset: off_t, __whence: c_int) c_int;
pub extern fn ftello(__stream: [*c]FILE) off_t;
pub extern fn snprintf(noalias __str:
[*c]u8, __size: usize, noalias __format:
[*c]const u8, ...) c_int;
pub extern fn vfscanf(noalias __stream:
[*c]FILE, noalias __format: [*c]const
u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vscanf(noalias __format: [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsnprintf(noalias __str:
[*c]u8, __size: usize, noalias __format:
[*c]const u8, [*c]struct___va_list_tag_1)
c_int;
pub extern fn vsscanf(noalias __str:
[*c]const u8, noalias __format: [*c]const
u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn dprintf(c_int, noalias [*c]const u8, ...) c_int;
pub extern fn vdprintf(c_int, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn getdelim(noalias __linep:
[*c][*c]u8, noalias __linecapp: [*c]usize,
__delimiter: c_int, noalias __stream:
[*c]FILE) isize;
pub extern fn getline(noalias __linep:
[*c][*c]u8, noalias __linecapp: [*c]usize,
noalias __stream: [*c]FILE) isize;
pub extern fn fmemopen(noalias __buf:
?*anyopaque, __size: usize, noalias
__mode: [*c]const u8) [*c]FILE;
pub extern fn open_memstream(__bufp: [*c][*c]u8, __sizep: [*c]usize) [*c]FILE;
pub extern const sys_nerr: c_int;
pub const sys_errlist: [*c]const [*c]const u8 = @extern([*c]const [*c]const u8, .{
    .name = "sys_errlist",
});
pub extern fn asprintf(noalias [*c][*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn ctermid_r([*c]u8) [*c]u8;
pub extern fn fgetln([*c]FILE, __len: [*c]usize) [*c]u8;
pub extern fn fmtcheck([*c]const u8, [*c]const u8) [*c]const u8;
pub extern fn fpurge([*c]FILE) c_int;
pub extern fn setbuffer([*c]FILE, [*c]u8, __size: c_int) void;
pub extern fn setlinebuf([*c]FILE) c_int;
pub extern fn vasprintf(noalias [*c][*c]u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn funopen(?*const anyopaque,
?*const fn (?*anyopaque, [*c]u8,
__n: c_int) callconv(.c) c_int, ?*const
fn (?*anyopaque, [*c]const u8, __n:
c_int) callconv(.c) c_int, ?*const
fn (?*anyopaque, fpos_t, c_int) callconv(.c)
fpos_t, ?*const fn (?*anyopaque)
callconv(.c) c_int) [*c]FILE;
pub extern fn __vsnprintf_chk(noalias
[*c]u8, __maxlen: usize, c_int, usize,
noalias [*c]const u8, [*c]struct___va_list_tag_1)
c_int;
pub extern fn __vsprintf_chk(noalias
[*c]u8, c_int, usize, noalias [*c]const
u8, [*c]struct___va_list_tag_1) c_int;
pub const P_ALL: c_int = 0;
pub const P_PID: c_int = 1;
pub const P_PGID: c_int = 2;
pub const idtype_t = c_uint;
pub const pid_t = __darwin_pid_t;
pub const id_t = __darwin_id_t;
pub const sig_atomic_t = c_int;
pub const struct___darwin_i386_thread_state = extern struct {
    __eax: c_uint,
    __ebx: c_uint,
    __ecx: c_uint,
    __edx: c_uint,
    __edi: c_uint,
    __esi: c_uint,
    __ebp: c_uint,
    __esp: c_uint,
    __ss: c_uint,
    __eflags: c_uint,
    __eip: c_uint,
    __cs: c_uint,
    __ds: c_uint,
    __es: c_uint,
    __fs: c_uint,
    __gs: c_uint,
};
// intermediate/targets/x86_64-macos/src/cobra_te.c:314:20: warning:
// struct demoted to opaque type - has bitfield
pub const struct___darwin_fp_control = opaque {};
pub const __darwin_fp_control_t = struct___darwin_fp_control;
// intermediate/targets/x86_64-macos/src/cobra_te.c:329:20: warning:
// struct demoted to opaque type - has bitfield
pub const struct___darwin_fp_status = opaque {};
pub const __darwin_fp_status_t = struct___darwin_fp_status;
pub const struct___darwin_mmst_reg = extern struct {
    __mmst_reg: [10]u8,
    __mmst_rsrv: [6]u8,
};
pub const struct___darwin_xmm_reg = extern struct {
    __xmm_reg: [16]u8,
};
pub const struct___darwin_ymm_reg = extern struct {
    __ymm_reg: [32]u8,
};
pub const struct___darwin_zmm_reg = extern struct {
    __zmm_reg: [64]u8,
};
pub const struct___darwin_opmask_reg = extern struct {
    __opmask_reg: [8]u8,
};
// intermediate/targets/x86_64-macos/src/cobra_te.c:369:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_float_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:404:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_avx_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:448:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_avx512_state = opaque {};
pub const struct___darwin_i386_exception_state = extern struct {
    __trapno: __uint16_t,
    __cpu: __uint16_t,
    __err: __uint32_t,
    __faultvaddr: __uint32_t,
};
pub const struct___darwin_x86_debug_state32 = extern struct {
    __dr0: c_uint,
    __dr1: c_uint,
    __dr2: c_uint,
    __dr3: c_uint,
    __dr4: c_uint,
    __dr5: c_uint,
    __dr6: c_uint,
    __dr7: c_uint,
};
pub const struct___x86_instruction_state = extern struct {
    __insn_stream_valid_bytes: c_int,
    __insn_offset: c_int,
    __out_of_synch: c_int,
    __insn_bytes: [2380]__uint8_t,
    __insn_cacheline: [64]__uint8_t,
};
// intermediate/targets/x86_64-macos/src/cobra_te.c:535:13: warning:
// struct demoted to opaque type - has bitfield
pub const struct___last_branch_record = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:544:13: warning:
// struct demoted to opaque type - has bitfield
pub const struct___last_branch_state = opaque {};
pub const struct___x86_pagein_state = extern struct {
    __pagein_error: c_int,
};
pub const struct___darwin_x86_thread_state64 = extern struct {
    __rax: __uint64_t,
    __rbx: __uint64_t,
    __rcx: __uint64_t,
    __rdx: __uint64_t,
    __rdi: __uint64_t,
    __rsi: __uint64_t,
    __rbp: __uint64_t,
    __rsp: __uint64_t,
    __r8: __uint64_t,
    __r9: __uint64_t,
    __r10: __uint64_t,
    __r11: __uint64_t,
    __r12: __uint64_t,
    __r13: __uint64_t,
    __r14: __uint64_t,
    __r15: __uint64_t,
    __rip: __uint64_t,
    __rflags: __uint64_t,
    __cs: __uint64_t,
    __fs: __uint64_t,
    __gs: __uint64_t,
};
pub const struct___darwin_x86_thread_full_state64 = extern struct {
    __ss64: struct___darwin_x86_thread_state64,
    __ds: __uint64_t,
    __es: __uint64_t,
    __ss: __uint64_t,
    __gsbase: __uint64_t,
};
// intermediate/targets/x86_64-macos/src/cobra_te.c:588:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_float_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:631:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_avx_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:691:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_avx512_state64 = opaque {};
pub const struct___darwin_x86_exception_state64 = extern struct {
    __trapno: __uint16_t,
    __cpu: __uint16_t,
    __err: __uint32_t,
    __faultvaddr: __uint64_t,
};
pub const struct___darwin_x86_debug_state64 = extern struct {
    __dr0: __uint64_t,
    __dr1: __uint64_t,
    __dr2: __uint64_t,
    __dr3: __uint64_t,
    __dr4: __uint64_t,
    __dr5: __uint64_t,
    __dr6: __uint64_t,
    __dr7: __uint64_t,
};
pub const struct___darwin_x86_cpmu_state64 = extern struct {
    __ctrs: [16]__uint64_t,
};
// intermediate/targets/x86_64-macos/src/cobra_te.c:814:35: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:820:33: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:826:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:832:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:838:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:844:34: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:850:34: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:856:37: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:862:37: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_64_full = opaque {};
pub const mcontext_t = ?*struct___darwin_mcontext64;
pub const pthread_attr_t = __darwin_pthread_attr_t;
pub const struct___darwin_sigaltstack = extern struct {
    ss_sp: ?*anyopaque,
    ss_size: __darwin_size_t,
    ss_flags: c_int,
    pub const sigaltstack = __root.sigaltstack;
};
pub const stack_t = struct___darwin_sigaltstack;
pub const struct___darwin_ucontext = extern struct {
    uc_onstack: c_int,
    uc_sigmask: __darwin_sigset_t,
    uc_stack: struct___darwin_sigaltstack,
    uc_link: [*c]struct___darwin_ucontext,
    uc_mcsize: __darwin_size_t,
    uc_mcontext: ?*struct___darwin_mcontext64,
};
pub const ucontext_t = struct___darwin_ucontext;
pub const sigset_t = __darwin_sigset_t;
pub const uid_t = __darwin_uid_t;
pub const union_sigval = extern union {
    sival_int: c_int,
    sival_ptr: ?*anyopaque,
};
pub const struct_sigevent = extern struct {
    sigev_notify: c_int,
    sigev_signo: c_int,
    sigev_value: union_sigval,
    sigev_notify_function: ?*const fn (union_sigval) callconv(.c) void,
    sigev_notify_attributes: [*c]pthread_attr_t,
};
pub const struct___siginfo = extern struct {
    si_signo: c_int,
    si_errno: c_int,
    si_code: c_int,
    si_pid: pid_t,
    si_uid: uid_t,
    si_status: c_int,
    si_addr: ?*anyopaque,
    si_value: union_sigval,
    si_band: c_long,
    __pad: [7]c_ulong,
};
pub const siginfo_t = struct___siginfo;
pub const union___sigaction_u = extern union {
    __sa_handler: ?*const fn (c_int) callconv(.c) void,
    __sa_sigaction: ?*const fn (c_int, [*c]struct___siginfo, ?*anyopaque) callconv(.c) void,
};
pub const struct___sigaction = extern struct {
    __sigaction_u: union___sigaction_u,
    sa_tramp: ?*const fn (?*anyopaque, c_int, c_int, [*c]siginfo_t, ?*anyopaque) callconv(.c) void,
    sa_mask: sigset_t,
    sa_flags: c_int,
};
pub const struct_sigaction = extern struct {
    __sigaction_u: union___sigaction_u,
    sa_mask: sigset_t,
    sa_flags: c_int,
};
pub const sig_t = ?*const fn (c_int) callconv(.c) void;
pub const struct_sigvec = extern struct {
    sv_handler: ?*const fn (c_int) callconv(.c) void,
    sv_mask: c_int,
    sv_flags: c_int,
};
pub const struct_sigstack = extern struct {
    ss_sp: [*c]u8,
    ss_onstack: c_int,
};
pub extern fn signal(c_int, ?*align(1)
const fn (c_int) callconv(.c) void)
?*align(1) const fn (c_int) callconv(.c)
void;
pub const int_least8_t = i8;
pub const int_least16_t = i16;
pub const int_least32_t = i32;
pub const int_least64_t = i64;
pub const uint_least8_t = u8;
pub const uint_least16_t = u16;
pub const uint_least32_t = u32;
pub const uint_least64_t = u64;
pub const int_fast8_t = i8;
pub const int_fast16_t = i16;
pub const int_fast32_t = i32;
pub const int_fast64_t = i64;
pub const uint_fast8_t = u8;
pub const uint_fast16_t = u16;
pub const uint_fast32_t = u32;
pub const uint_fast64_t = u64;
pub const intmax_t = c_long;
pub const uintmax_t = c_ulong;
pub const struct_timeval = extern struct {
    tv_sec: __darwin_time_t,
    tv_usec: __darwin_suseconds_t,
};
pub const rlim_t = __uint64_t;
pub const struct_rusage = extern struct {
    ru_utime: struct_timeval,
    ru_stime: struct_timeval,
    ru_maxrss: c_long,
    ru_ixrss: c_long,
    ru_idrss: c_long,
    ru_isrss: c_long,
    ru_minflt: c_long,
    ru_majflt: c_long,
    ru_nswap: c_long,
    ru_inblock: c_long,
    ru_oublock: c_long,
    ru_msgsnd: c_long,
    ru_msgrcv: c_long,
    ru_nsignals: c_long,
    ru_nvcsw: c_long,
    ru_nivcsw: c_long,
};
pub const rusage_info_t = ?*anyopaque;
pub const struct_rusage_info_v0 = extern struct {
    ri_uuid: [16]u8,
    ri_user_time: u64,
    ri_system_time: u64,
    ri_pkg_idle_wkups: u64,
    ri_interrupt_wkups: u64,
    ri_pageins: u64,
    ri_wired_size: u64,
    ri_resident_size: u64,
    ri_phys_footprint: u64,
    ri_proc_start_abstime: u64,
    ri_proc_exit_abstime: u64,
};
pub const struct_rusage_info_v1 = extern struct {
    ri_uuid: [16]u8,
    ri_user_time: u64,
    ri_system_time: u64,
    ri_pkg_idle_wkups: u64,
    ri_interrupt_wkups: u64,
    ri_pageins: u64,
    ri_wired_size: u64,
    ri_resident_size: u64,
    ri_phys_footprint: u64,
    ri_proc_start_abstime: u64,
    ri_proc_exit_abstime: u64,
    ri_child_user_time: u64,
    ri_child_system_time: u64,
    ri_child_pkg_idle_wkups: u64,
    ri_child_interrupt_wkups: u64,
    ri_child_pageins: u64,
    ri_child_elapsed_abstime: u64,
};
pub const struct_rusage_info_v2 = extern struct {
    ri_uuid: [16]u8,
    ri_user_time: u64,
    ri_system_time: u64,
    ri_pkg_idle_wkups: u64,
    ri_interrupt_wkups: u64,
    ri_pageins: u64,
    ri_wired_size: u64,
    ri_resident_size: u64,
    ri_phys_footprint: u64,
    ri_proc_start_abstime: u64,
    ri_proc_exit_abstime: u64,
    ri_child_user_time: u64,
    ri_child_system_time: u64,
    ri_child_pkg_idle_wkups: u64,
    ri_child_interrupt_wkups: u64,
    ri_child_pageins: u64,
    ri_child_elapsed_abstime: u64,
    ri_diskio_bytesread: u64,
    ri_diskio_byteswritten: u64,
};
pub const struct_rusage_info_v3 = extern struct {
    ri_uuid: [16]u8,
    ri_user_time: u64,
    ri_system_time: u64,
    ri_pkg_idle_wkups: u64,
    ri_interrupt_wkups: u64,
    ri_pageins: u64,
    ri_wired_size: u64,
    ri_resident_size: u64,
    ri_phys_footprint: u64,
    ri_proc_start_abstime: u64,
    ri_proc_exit_abstime: u64,
    ri_child_user_time: u64,
    ri_child_system_time: u64,
    ri_child_pkg_idle_wkups: u64,
    ri_child_interrupt_wkups: u64,
    ri_child_pageins: u64,
    ri_child_elapsed_abstime: u64,
    ri_diskio_bytesread: u64,
    ri_diskio_byteswritten: u64,
    ri_cpu_time_qos_default: u64,
    ri_cpu_time_qos_maintenance: u64,
    ri_cpu_time_qos_background: u64,
    ri_cpu_time_qos_utility: u64,
    ri_cpu_time_qos_legacy: u64,
    ri_cpu_time_qos_user_initiated: u64,
    ri_cpu_time_qos_user_interactive: u64,
    ri_billed_system_time: u64,
    ri_serviced_system_time: u64,
};
pub const struct_rusage_info_v4 = extern struct {
    ri_uuid: [16]u8,
    ri_user_time: u64,
    ri_system_time: u64,
    ri_pkg_idle_wkups: u64,
    ri_interrupt_wkups: u64,
    ri_pageins: u64,
    ri_wired_size: u64,
    ri_resident_size: u64,
    ri_phys_footprint: u64,
    ri_proc_start_abstime: u64,
    ri_proc_exit_abstime: u64,
    ri_child_user_time: u64,
    ri_child_system_time: u64,
    ri_child_pkg_idle_wkups: u64,
    ri_child_interrupt_wkups: u64,
    ri_child_pageins: u64,
    ri_child_elapsed_abstime: u64,
    ri_diskio_bytesread: u64,
    ri_diskio_byteswritten: u64,
    ri_cpu_time_qos_default: u64,
    ri_cpu_time_qos_maintenance: u64,
    ri_cpu_time_qos_background: u64,
    ri_cpu_time_qos_utility: u64,
    ri_cpu_time_qos_legacy: u64,
    ri_cpu_time_qos_user_initiated: u64,
    ri_cpu_time_qos_user_interactive: u64,
    ri_billed_system_time: u64,
    ri_serviced_system_time: u64,
    ri_logical_writes: u64,
    ri_lifetime_max_phys_footprint: u64,
    ri_instructions: u64,
    ri_cycles: u64,
    ri_billed_energy: u64,
    ri_serviced_energy: u64,
    ri_interval_max_phys_footprint: u64,
    ri_runnable_time: u64,
};
pub const struct_rusage_info_v5 = extern struct {
    ri_uuid: [16]u8,
    ri_user_time: u64,
    ri_system_time: u64,
    ri_pkg_idle_wkups: u64,
    ri_interrupt_wkups: u64,
    ri_pageins: u64,
    ri_wired_size: u64,
    ri_resident_size: u64,
    ri_phys_footprint: u64,
    ri_proc_start_abstime: u64,
    ri_proc_exit_abstime: u64,
    ri_child_user_time: u64,
    ri_child_system_time: u64,
    ri_child_pkg_idle_wkups: u64,
    ri_child_interrupt_wkups: u64,
    ri_child_pageins: u64,
    ri_child_elapsed_abstime: u64,
    ri_diskio_bytesread: u64,
    ri_diskio_byteswritten: u64,
    ri_cpu_time_qos_default: u64,
    ri_cpu_time_qos_maintenance: u64,
    ri_cpu_time_qos_background: u64,
    ri_cpu_time_qos_utility: u64,
    ri_cpu_time_qos_legacy: u64,
    ri_cpu_time_qos_user_initiated: u64,
    ri_cpu_time_qos_user_interactive: u64,
    ri_billed_system_time: u64,
    ri_serviced_system_time: u64,
    ri_logical_writes: u64,
    ri_lifetime_max_phys_footprint: u64,
    ri_instructions: u64,
    ri_cycles: u64,
    ri_billed_energy: u64,
    ri_serviced_energy: u64,
    ri_interval_max_phys_footprint: u64,
    ri_runnable_time: u64,
    ri_flags: u64,
};
pub const struct_rusage_info_v6 = extern struct {
    ri_uuid: [16]u8,
    ri_user_time: u64,
    ri_system_time: u64,
    ri_pkg_idle_wkups: u64,
    ri_interrupt_wkups: u64,
    ri_pageins: u64,
    ri_wired_size: u64,
    ri_resident_size: u64,
    ri_phys_footprint: u64,
    ri_proc_start_abstime: u64,
    ri_proc_exit_abstime: u64,
    ri_child_user_time: u64,
    ri_child_system_time: u64,
    ri_child_pkg_idle_wkups: u64,
    ri_child_interrupt_wkups: u64,
    ri_child_pageins: u64,
    ri_child_elapsed_abstime: u64,
    ri_diskio_bytesread: u64,
    ri_diskio_byteswritten: u64,
    ri_cpu_time_qos_default: u64,
    ri_cpu_time_qos_maintenance: u64,
    ri_cpu_time_qos_background: u64,
    ri_cpu_time_qos_utility: u64,
    ri_cpu_time_qos_legacy: u64,
    ri_cpu_time_qos_user_initiated: u64,
    ri_cpu_time_qos_user_interactive: u64,
    ri_billed_system_time: u64,
    ri_serviced_system_time: u64,
    ri_logical_writes: u64,
    ri_lifetime_max_phys_footprint: u64,
    ri_instructions: u64,
    ri_cycles: u64,
    ri_billed_energy: u64,
    ri_serviced_energy: u64,
    ri_interval_max_phys_footprint: u64,
    ri_runnable_time: u64,
    ri_flags: u64,
    ri_user_ptime: u64,
    ri_system_ptime: u64,
    ri_pinstructions: u64,
    ri_pcycles: u64,
    ri_energy_nj: u64,
    ri_penergy_nj: u64,
    ri_secure_time_in_system: u64,
    ri_secure_ptime_in_system: u64,
    ri_neural_footprint: u64,
    ri_lifetime_max_neural_footprint: u64,
    ri_interval_max_neural_footprint: u64,
    ri_conclave_footprint: u64,
    ri_page_wait_time_mach: u64,
    ri_page_cache_hits: u64,
    ri_reserved: [6]u64,
};
pub const rusage_info_current = struct_rusage_info_v6;
pub const struct_rlimit = extern struct {
    rlim_cur: rlim_t,
    rlim_max: rlim_t,
};
pub const struct_proc_rlimit_control_wakeupmon = extern struct {
    wm_flags: u32,
    wm_rate: i32,
};
pub extern fn getpriority(c_int, id_t) c_int;
pub extern fn getiopolicy_np(c_int, c_int) c_int;
pub extern fn getrlimit(c_int, [*c]struct_rlimit) c_int;
pub extern fn getrusage(c_int, [*c]struct_rusage) c_int;
pub extern fn setpriority(c_int, id_t, c_int) c_int;
pub extern fn setiopolicy_np(c_int, c_int, c_int) c_int;
pub extern fn setrlimit(c_int, [*c]const struct_rlimit) c_int;
pub fn os_swap_int16(arg__data: __uint16_t) callconv(.c) __uint16_t {
    var _data = arg__data;
    _ = &_data;
    return @bitCast(@as(c_short,
    @truncate((@as(c_int, _data) << @intCast(@as(c_int,
    8))) | (@as(c_int, _data) >> @intCast(@as(c_int,
    8))))));
}
pub fn os_swap_int32(arg__data: __uint32_t) callconv(.c) __uint32_t {
    var _data = arg__data;
    _ = &_data;
    return @byteSwap(@as(__uint32_t, _data));
}
pub fn os_swap_int64(arg__data: __uint64_t) callconv(.c) __uint64_t {
    var _data = arg__data;
    _ = &_data;
    return @byteSwap(@as(c_ulong, @truncate(_data)));
}
// intermediate/targets/x86_64-macos/src/cobra_te.c:1242:16: warning:
// struct demoted to opaque type - has bitfield
const struct_unnamed_2 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_te.c:1246:4: warning:
// union demoted to opaque type - has opaque field
pub const union_wait = opaque {};
pub extern fn wait([*c]c_int) pid_t;
pub extern fn waitpid(pid_t, [*c]c_int, c_int) pid_t;
pub extern fn waitid(idtype_t, id_t, [*c]siginfo_t, c_int) c_int;
pub extern fn wait3([*c]c_int, c_int, [*c]struct_rusage) pid_t;
pub extern fn wait4(pid_t, [*c]c_int, c_int, [*c]struct_rusage) pid_t;
pub extern fn alloca(__size: usize) ?*anyopaque;
pub const ct_rune_t = __darwin_ct_rune_t;
pub const rune_t = __darwin_rune_t;
pub const wchar_t = __darwin_wchar_t;
pub const div_t = extern struct {
    quot: c_int,
    rem: c_int,
};
pub const ldiv_t = extern struct {
    quot: c_long,
    rem: c_long,
};
pub const lldiv_t = extern struct {
    quot: c_longlong,
    rem: c_longlong,
};
pub extern var __mb_cur_max: c_int;
pub const malloc_type_id_t = c_ulonglong;
pub extern fn malloc_type_malloc(size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_calloc(count: usize, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_free(ptr: ?*anyopaque, type_id: malloc_type_id_t) void;
pub extern fn malloc_type_realloc(ptr:
?*anyopaque, size: usize, type_id:
malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_valloc(size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_aligned_alloc(alignment:
usize, size: usize, type_id: malloc_type_id_t)
?*anyopaque;
pub extern fn malloc_type_posix_memalign(memptr:
[*c]?*anyopaque, alignment: usize,
size: usize, type_id: malloc_type_id_t)
c_int;
pub const struct__malloc_zone_t = opaque {
    pub const malloc_type_zone_malloc = __root.malloc_type_zone_malloc;
    pub const malloc_type_zone_calloc = __root.malloc_type_zone_calloc;
    pub const malloc_type_zone_free = __root.malloc_type_zone_free;
    pub const malloc_type_zone_realloc = __root.malloc_type_zone_realloc;
    pub const malloc_type_zone_valloc = __root.malloc_type_zone_valloc;
    pub const malloc_type_zone_memalign = __root.malloc_type_zone_memalign;
    pub const memalign = __root.malloc_type_zone_memalign;
};
pub const malloc_zone_t = struct__malloc_zone_t;
pub extern fn malloc_type_zone_malloc(zone:
?*malloc_zone_t, size: usize, type_id:
malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_zone_calloc(zone:
?*malloc_zone_t, count: usize, size:
usize, type_id: malloc_type_id_t)
?*anyopaque;
pub extern fn malloc_type_zone_free(zone:
?*malloc_zone_t, ptr: ?*anyopaque,
type_id: malloc_type_id_t) void;
pub extern fn malloc_type_zone_realloc(zone:
?*malloc_zone_t, ptr: ?*anyopaque,
size: usize, type_id: malloc_type_id_t)
?*anyopaque;
pub extern fn malloc_type_zone_valloc(zone:
?*malloc_zone_t, size: usize, type_id:
malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_zone_memalign(zone:
?*malloc_zone_t, alignment: usize,
size: usize, type_id: malloc_type_id_t)
?*anyopaque;
pub extern fn malloc(__size: usize) ?*anyopaque;
pub extern fn calloc(__count: usize, __size: usize) ?*anyopaque;
pub extern fn free(?*anyopaque) void;
pub extern fn realloc(__ptr: ?*anyopaque, __size: usize) ?*anyopaque;
pub extern fn reallocf(__ptr: ?*anyopaque, __size: usize) ?*anyopaque;
pub extern fn valloc(__size: usize) ?*anyopaque;
pub extern fn aligned_alloc(__alignment: usize, __size: usize) ?*anyopaque;
pub extern fn posix_memalign(__memptr: [*c]?*anyopaque, __alignment: usize, __size: usize) c_int;
pub extern fn abort() noreturn;
pub extern fn abs(c_int) c_int;
pub extern fn atexit(?*const fn () callconv(.c) void) c_int;
pub extern fn at_quick_exit(?*const fn () callconv(.c) void) c_int;
pub extern fn atof([*c]const u8) f64;
pub extern fn atoi([*c]const u8) c_int;
pub extern fn atol([*c]const u8) c_long;
pub extern fn atoll([*c]const u8) c_longlong;
pub extern fn bsearch(__key: ?*const
anyopaque, __base: ?*const anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) ?*anyopaque;
pub extern fn div(c_int, c_int) div_t;
pub extern fn exit(c_int) noreturn;
pub extern fn getenv([*c]const u8) [*c]u8;
pub extern fn labs(c_long) c_long;
pub extern fn ldiv(c_long, c_long) ldiv_t;
pub extern fn llabs(c_longlong) c_longlong;
pub extern fn lldiv(c_longlong, c_longlong) lldiv_t;
pub extern fn mblen(__s: [*c]const u8, __n: usize) c_int;
pub extern fn mbstowcs(noalias [*c]wchar_t, noalias [*c]const u8, __n: usize) usize;
pub extern fn mbtowc(noalias [*c]wchar_t, noalias [*c]const u8, __n: usize) c_int;
pub extern fn qsort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) void;
pub extern fn quick_exit(c_int) noreturn;
pub extern fn rand() c_int;
pub extern fn srand(c_uint) void;
pub extern fn strtod([*c]const u8, [*c][*c]u8) f64;
pub extern fn strtof([*c]const u8, [*c][*c]u8) f32;
pub extern fn strtol(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_long;
pub extern fn strtold([*c]const u8, [*c][*c]u8) c_longdouble;
pub extern fn strtoll(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_longlong;
pub extern fn strtoul(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_ulong;
pub extern fn strtoull(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_ulonglong;
pub extern fn system([*c]const u8) c_int;
pub extern fn wcstombs(noalias [*c]u8, noalias [*c]const wchar_t, __n: usize) usize;
pub extern fn wctomb([*c]u8, wchar_t) c_int;
pub extern fn _Exit(c_int) noreturn;
pub extern fn a64l([*c]const u8) c_long;
pub extern fn drand48() f64;
pub extern fn ecvt(f64, c_int, noalias [*c]c_int, noalias [*c]c_int) [*c]u8;
pub extern fn erand48([*c]c_ushort) f64;
pub extern fn fcvt(f64, c_int, noalias [*c]c_int, noalias [*c]c_int) [*c]u8;
pub extern fn gcvt(f64, c_int, [*c]u8) [*c]u8;
pub extern fn getsubopt([*c][*c]u8, [*c]const [*c]u8, [*c][*c]u8) c_int;
pub extern fn grantpt(c_int) c_int;
pub extern fn initstate(c_uint, [*c]u8, __size: usize) [*c]u8;
pub extern fn jrand48([*c]c_ushort) c_long;
pub extern fn l64a(c_long) [*c]u8;
pub extern fn lcong48([*c]c_ushort) void;
pub extern fn lrand48() c_long;
pub extern fn mktemp([*c]u8) [*c]u8;
pub extern fn mkstemp([*c]u8) c_int;
pub extern fn mrand48() c_long;
pub extern fn nrand48([*c]c_ushort) c_long;
pub extern fn posix_openpt(c_int) c_int;
pub extern fn ptsname(c_int) [*c]u8;
pub extern fn ptsname_r(fildes: c_int, buffer: [*c]u8, buflen: usize) c_int;
pub extern fn putenv([*c]u8) c_int;
pub extern fn random() c_long;
pub extern fn rand_r([*c]c_uint) c_int;
pub extern fn @"realpath$DARWIN_EXTSN"(noalias [*c]const u8, noalias [*c]u8) [*c]u8;
pub extern fn seed48([*c]c_ushort) [*c]c_ushort;
pub extern fn setenv(__name: [*c]const u8, __value: [*c]const u8, __overwrite: c_int) c_int;
pub extern fn setkey([*c]const u8) void;
pub extern fn setstate([*c]const u8) [*c]u8;
pub extern fn srand48(c_long) void;
pub extern fn srandom(c_uint) void;
pub extern fn unlockpt(c_int) c_int;
pub extern fn unsetenv([*c]const u8) c_int;
pub const dev_t = __darwin_dev_t;
pub const mode_t = __darwin_mode_t;
pub extern fn arc4random() u32;
pub extern fn arc4random_addrandom([*c]u8, __datlen: c_int) void;
pub extern fn arc4random_buf(__buf: ?*anyopaque, __nbytes: usize) void;
pub extern fn arc4random_stir() void;
pub extern fn arc4random_uniform(__upper_bound: u32) u32;
// intermediate/targets/x86_64-macos/src/cobra_te.c:1403:14: warning:
// unsupported type: 'void (^)(void)'
pub const atexit_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_te.c:1403:5

// intermediate/targets/x86_64-macos/src/cobra_te.c:1405:38: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const bsearch_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_te.c:1404:7
pub extern fn cgetcap([*c]u8, [*c]const u8, c_int) [*c]u8;
pub extern fn cgetclose() c_int;
pub extern fn cgetent([*c][*c]u8, [*c][*c]u8, [*c]const u8) c_int;
pub extern fn cgetfirst([*c][*c]u8, [*c][*c]u8) c_int;
pub extern fn cgetmatch([*c]const u8, [*c]const u8) c_int;
pub extern fn cgetnext([*c][*c]u8, [*c][*c]u8) c_int;
pub extern fn cgetnum([*c]u8, [*c]const u8, [*c]c_long) c_int;
pub extern fn cgetset([*c]const u8) c_int;
pub extern fn cgetstr([*c]u8, [*c]const u8, [*c][*c]u8) c_int;
pub extern fn cgetustr([*c]u8, [*c]const u8, [*c][*c]u8) c_int;
pub extern fn @"daemon$1050"(c_int, c_int) c_int;
pub extern fn devname(dev_t, mode_t) [*c]u8;
pub extern fn devname_r(dev_t, mode_t, buf: [*c]u8, len: c_int) [*c]u8;
pub extern fn getbsize([*c]c_int, [*c]c_long) [*c]u8;
pub extern fn getloadavg([*c]f64, __nelem: c_int) c_int;
pub extern fn getprogname() [*c]const u8;
pub extern fn setprogname([*c]const u8) void;
pub extern fn heapsort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) c_int;
// intermediate/targets/x86_64-macos/src/cobra_te.c:1428:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const heapsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_te.c:1427:5
pub extern fn mergesort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) c_int;
// intermediate/targets/x86_64-macos/src/cobra_te.c:1433:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const mergesort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_te.c:1432:5
pub extern fn psort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_te.c:1439:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const psort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_te.c:1438:6
pub extern fn psort_r(__base: ?*anyopaque,
__nel: usize, __width: usize, ?*anyopaque,
__compar: ?*const fn (?*anyopaque,
?*const anyopaque, ?*const anyopaque)
callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_te.c:1445:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const qsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_te.c:1444:6
pub extern fn qsort_r(__base: ?*anyopaque,
__nel: usize, __width: usize, ?*anyopaque,
__compar: ?*const fn (?*anyopaque,
?*const anyopaque, ?*const anyopaque)
callconv(.c) c_int) void;
pub extern fn radixsort(__base: [*c]
[*c]const u8, __nel: c_int, __table:
[*c]const u8, __endbyte: c_uint)
c_int;
pub extern fn rpmatch([*c]const u8) c_int;
pub extern fn sradixsort(__base:
[*c][*c]const u8, __nel: c_int, __table:
[*c]const u8, __endbyte: c_uint)
c_int;
pub extern fn sranddev() void;
pub extern fn srandomdev() void;
pub extern fn strtonum(__numstr:
[*c]const u8, __minval: c_longlong,
__maxval: c_longlong, __errstrp:
[*c][*c]const u8) c_longlong;
pub extern fn strtoq(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_longlong;
pub extern fn strtouq(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_ulonglong;
pub extern var suboptarg: [*c]u8;
pub extern fn memchr(__s: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn memcmp(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn memcpy(__dst: ?*anyopaque, __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn memmove(__dst: ?*anyopaque, __src: ?*const anyopaque, __len: usize) ?*anyopaque;
pub extern fn memset(__b: ?*anyopaque, __c: c_int, __len: usize) ?*anyopaque;
pub extern fn strcat(__s1: [*c]u8, __s2: [*c]const u8) [*c]u8;
pub fn strchr(zb_s: [*c]const u8, zb_c: c_int) [*c]u8 {
    return zibra_libc.zb_strchr(zb_s, zb_c);
}
pub fn strcmp(zb_a: [*c]const u8, zb_b: [*c]const u8) c_int {
    return zibra_libc.zb_strcmp(zb_a, zb_b);
}
pub extern fn strcoll(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strcpy(__dst: [*c]u8, __src: [*c]const u8) [*c]u8;
pub extern fn strcspn(__s: [*c]const u8, __charset: [*c]const u8) usize;
pub extern fn strerror(__errnum: c_int) [*c]u8;
pub fn strlen(zb_s: [*c]const u8) usize {
    return zibra_libc.zb_strlen(zb_s);
}
pub extern fn strncat(__s1: [*c]u8, __s2: [*c]const u8, __n: usize) [*c]u8;
pub fn strncmp(zb_a: [*c]const u8, zb_b: [*c]const u8, zb_n: usize) c_int {
    return zibra_libc.zb_strncmp(zb_a, zb_b, zb_n);
}
pub fn strncpy(zb_dest: [*c]u8, zb_src: [*c]const u8, zb_n: usize) [*c]u8 {
    return zibra_libc.zb_strncpy(zb_dest, zb_src, zb_n);
}
pub extern fn strpbrk(__s: [*c]const u8, __charset: [*c]const u8) [*c]u8;
pub extern fn strrchr(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strspn(__s: [*c]const u8, __charset: [*c]const u8) usize;
pub fn strstr(zb_haystack: [*c]const u8, zb_needle: [*c]const u8) [*c]u8 {
    return zibra_libc.zb_strstr(zb_haystack, zb_needle);
}
pub extern fn strtok(__str: [*c]u8, __sep: [*c]const u8) [*c]u8;
pub extern fn strxfrm(__s1: [*c]u8, __s2: [*c]const u8, __n: usize) usize;
pub extern fn strtok_r(__str: [*c]u8, __sep: [*c]const u8, __lasts: [*c][*c]u8) [*c]u8;
pub extern fn strerror_r(__errnum: c_int, __strerrbuf: [*c]u8, __buflen: usize) c_int;
pub extern fn strdup(__s1: [*c]const u8) [*c]u8;
pub extern fn memccpy(__dst: ?*anyopaque,
__src: ?*const anyopaque, __c: c_int,
__n: usize) ?*anyopaque;
pub extern fn stpcpy(__dst: [*c]u8, __src: [*c]const u8) [*c]u8;
pub extern fn stpncpy(__dst: [*c]u8, __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strndup(__s1: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strnlen(__s1: [*c]const u8, __n: usize) usize;
pub extern fn strsignal(__sig: c_int) [*c]u8;
pub extern fn memmem(__big: ?*const
anyopaque, __big_len: usize, __little:
?*const anyopaque, __little_len:
usize) ?*anyopaque;
pub extern fn memset_pattern4(__b: ?*anyopaque, __pattern4: ?*const anyopaque, __len: usize) void;
pub extern fn memset_pattern8(__b: ?*anyopaque, __pattern8: ?*const anyopaque, __len: usize) void;
pub extern fn memset_pattern16(__b: ?*anyopaque, __pattern16: ?*const anyopaque, __len: usize) void;
pub extern fn strcasestr(__big: [*c]const u8, __little: [*c]const u8) [*c]u8;
pub extern fn strchrnul(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strnstr(__big: [*c]const u8, __little: [*c]const u8, __len: usize) [*c]u8;
pub extern fn strlcat(__dst: [*c]u8, __source: [*c]const u8, __size: usize) usize;
pub extern fn strlcpy(__dst: [*c]u8, __source: [*c]const u8, __size: usize) usize;
pub extern fn strmode(__mode: c_int, __bp: [*c]u8) void;
pub extern fn strsep(__stringp: [*c][*c]u8, __delim: [*c]const u8) [*c]u8;
pub extern fn swab(noalias ?*const anyopaque, noalias ?*anyopaque, __len: isize) void;
pub extern fn timingsafe_bcmp(__b1: ?*const anyopaque, __b2: ?*const anyopaque, __len: usize) c_int;
pub extern fn strsignal_r(__sig: c_int, __strsignalbuf: [*c]u8, __buflen: usize) c_int;
pub extern fn bcmp(?*const anyopaque, ?*const anyopaque, __n: usize) c_int;
pub extern fn bcopy(?*const anyopaque, ?*anyopaque, __n: usize) void;
pub extern fn bzero(?*anyopaque, __n: usize) void;
pub extern fn index([*c]const u8, c_int) [*c]u8;
pub extern fn rindex([*c]const u8, c_int) [*c]u8;
pub extern fn ffs(c_int) c_int;
pub extern fn strcasecmp([*c]const u8, [*c]const u8) c_int;
pub extern fn strncasecmp([*c]const u8, [*c]const u8, usize) c_int;
pub extern fn ffsl(c_long) c_int;
pub extern fn ffsll(c_longlong) c_int;
pub extern fn fls(c_int) c_int;
pub extern fn flsl(c_long) c_int;
pub extern fn flsll(c_longlong) c_int;
pub const pthread_t = __darwin_pthread_t;
pub extern const sys_signame: [32][*c]const u8;
pub extern const sys_siglist: [32][*c]const u8;
pub extern fn raise(c_int) c_int;
pub extern fn bsd_signal(c_int, ?*const
fn (c_int) callconv(.c) void) ?*const
fn (c_int) callconv(.c) void;
pub extern fn kill(pid_t, c_int) c_int;
pub extern fn killpg(pid_t, c_int) c_int;
pub extern fn pthread_kill(pthread_t, c_int) c_int;
pub extern fn pthread_sigmask(c_int, [*c]const sigset_t, [*c]sigset_t) c_int;
pub extern fn sigaction(c_int, noalias
[*c]const struct_sigaction, noalias
[*c]struct_sigaction) c_int;
pub extern fn sigaddset([*c]sigset_t, c_int) c_int;
pub extern fn sigaltstack(noalias [*c]const stack_t, noalias [*c]stack_t) c_int;
pub extern fn sigdelset([*c]sigset_t, c_int) c_int;
pub extern fn sigemptyset([*c]sigset_t) c_int;
pub extern fn sigfillset([*c]sigset_t) c_int;
pub extern fn sighold(c_int) c_int;
pub extern fn sigignore(c_int) c_int;
pub extern fn siginterrupt(c_int, c_int) c_int;
pub extern fn sigismember([*c]const sigset_t, c_int) c_int;
pub extern fn sigpause(c_int) c_int;
pub extern fn sigpending([*c]sigset_t) c_int;
pub extern fn sigprocmask(c_int, noalias [*c]const sigset_t, noalias [*c]sigset_t) c_int;
pub extern fn sigrelse(c_int) c_int;
pub extern fn sigset(c_int, ?*const
fn (c_int) callconv(.c) void) ?*const
fn (c_int) callconv(.c) void;
pub extern fn sigsuspend([*c]const sigset_t) c_int;
pub extern fn sigwait(noalias [*c]const sigset_t, noalias [*c]c_int) c_int;
pub extern fn psignal(c_int, [*c]const u8) void;
pub extern fn sigblock(c_int) c_int;
pub extern fn sigsetmask(c_int) c_int;
pub extern fn sigvec(c_int, [*c]struct_sigvec, [*c]struct_sigvec) c_int;
pub inline fn __sigbits(arg___signo: c_int) c_uint {
    var __signo = arg___signo;
    _ = &__signo;
    if ((__signo == @as(c_int, 0))
    or (__signo > @as(c_int, 32))) return
    @bitCast(@as(c_int, @as(c_int, 0)));
    return @as(c_uint, 1) << @intCast(@as(c_uint, @bitCast(@as(c_int, __signo - @as(c_int, 1)))));
}
pub const wint_t = __darwin_wint_t;
pub const _RuneEntry = extern struct {
    __min: __darwin_rune_t,
    __max: __darwin_rune_t,
    __map: __darwin_rune_t,
    __types: [*c]__uint32_t,
};
pub const _RuneRange = extern struct {
    __nranges: c_int,
    __ranges: [*c]_RuneEntry,
};
pub const _RuneCharClass = extern struct {
    __name: [14]u8,
    __mask: __uint32_t,
};
pub const _RuneLocale = extern struct {
    __magic: [8]u8,
    __encoding: [32]u8,
    __sgetrune: ?*const fn (__string:
    [*c]const u8, __n: __darwin_size_t,
    [*c][*c]const u8) callconv(.c) __darwin_rune_t,
    __sputrune: ?*const fn (__darwin_rune_t,
    __string: [*c]u8, __n: __darwin_size_t,
    [*c][*c]u8) callconv(.c) c_int,
    __invalid_rune: __darwin_rune_t,
    __runetype: [256]__uint32_t,
    __maplower: [256]__darwin_rune_t,
    __mapupper: [256]__darwin_rune_t,
    __runetype_ext: _RuneRange,
    __maplower_ext: _RuneRange,
    __mapupper_ext: _RuneRange,
    __variable: ?*anyopaque,
    __variable_len: c_int,
    __ncharclasses: c_int,
    __charclasses: [*c]_RuneCharClass,
};
pub extern var _DefaultRuneLocale: _RuneLocale;
pub extern var _CurrentRuneLocale: [*c]_RuneLocale;
pub extern fn ___runetype(__darwin_ct_rune_t) c_ulong;
pub extern fn ___tolower(__darwin_ct_rune_t) __darwin_ct_rune_t;
pub extern fn ___toupper(__darwin_ct_rune_t) __darwin_ct_rune_t;
pub fn isascii(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return @intFromBool((_c & ~@as(c_int, 127)) == @as(c_int, 0));
}
pub extern fn __maskrune(__darwin_ct_rune_t, c_ulong) c_int;
pub fn __istype(arg__c: __darwin_ct_rune_t, arg__f: c_ulong) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    var _f = arg__f;
    _ = &_f;
    return if (isascii(_c) != 0)
    @intFromBool(!!((@as(c_ulong, _DefaultRuneLocale.__runetype
    [@bitCast(@as(isize, @intCast(_c)))])
    & _f) != 0)) else @intFromBool(!!(__maskrune(_c,
    _f) != 0));
}
pub fn __isctype(arg__c: __darwin_ct_rune_t, arg__f: c_ulong) callconv(.c) __darwin_ct_rune_t {
    var _c = arg__c;
    _ = &_c;
    var _f = arg__f;
    _ = &_f;
    return if ((_c < @as(c_int, 0))
    or (_c >= (@as(c_int, 1) << @intCast(@as(c_int,
    8))))) @as(c_int, 0) else @intFromBool(!!((@as(c_ulong,
    _DefaultRuneLocale.__runetype[@bitCast(@as(isize,
    @intCast(_c)))]) & _f) != 0));
}
pub extern fn __toupper(__darwin_ct_rune_t) __darwin_ct_rune_t;
pub extern fn __tolower(__darwin_ct_rune_t) __darwin_ct_rune_t;
pub fn __wcwidth(arg__c: __darwin_ct_rune_t) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    var _x: c_uint = undefined;
    _ = &_x;
    if (_c == @as(c_int, 0)) return @as(c_int, 0);
    _x = @bitCast(@as(c_int, __maskrune(_c,
    @bitCast(@as(c_long, @as(c_long,
    3758096384) | @as(c_long, 262144))))));
    if ((@as(c_long, _x) & @as(c_long,
    3758096384)) != @as(c_long, 0)) return
    @truncate((@as(c_long, _x) & @as(c_long,
    3758096384)) >> @intCast(@as(c_long,
    30)));
    return if ((@as(c_long, _x) &
    @as(c_long, 262144)) != @as(c_long,
    0)) @as(c_int, 1) else -@as(c_int,
    1);
}
pub fn isalnum(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, @bitCast(@as(c_long, @as(c_long, 256) | @as(c_long, 1024))));
}
pub fn isalpha(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 256);
}
pub fn isblank(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 131072);
}
pub fn iscntrl(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 512);
}
pub fn isdigit(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __isctype(_c, 1024);
}
pub fn isgraph(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 2048);
}
pub fn islower(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 4096);
}
pub fn isprint(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 262144);
}
pub fn ispunct(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 8192);
}
pub fn isspace(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 16384);
}
pub fn isupper(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 32768);
}
pub fn isxdigit(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __isctype(_c, 65536);
}
pub fn toascii(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return _c & @as(c_int, 127);
}
pub fn tolower(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __tolower(_c);
}
pub fn toupper(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __toupper(_c);
}
pub fn digittoint(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __maskrune(_c, 15);
}
pub fn ishexnumber(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 65536);
}
pub fn isideogram(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 524288);
}
pub fn isnumber(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 1024);
}
pub fn isphonogram(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 2097152);
}
pub fn isrune(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 4294967280);
}
pub fn isspecial(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return __istype(_c, 1048576);
}
pub const struct_accessx_descriptor = extern struct {
    ad_name_offset: c_uint,
    ad_flags: c_int,
    ad_pad: [2]c_int,
    pub const accessx_np = __root.accessx_np;
    pub const np = __root.accessx_np;
};
pub extern fn getattrlistbulk(c_int, ?*anyopaque, ?*anyopaque, usize, u64) c_int;
pub extern fn getattrlistat(c_int, [*c]const u8, ?*anyopaque, ?*anyopaque, usize, c_ulong) c_int;
pub extern fn setattrlistat(c_int, [*c]const u8, ?*anyopaque, ?*anyopaque, usize, u32) c_int;
pub extern fn freadlink(c_int, noalias [*c]u8, usize) isize;
pub const gid_t = __darwin_gid_t;
pub extern fn faccessat(c_int, [*c]const u8, c_int, c_int) c_int;
pub extern fn fchownat(c_int, [*c]const u8, uid_t, gid_t, c_int) c_int;
pub extern fn linkat(c_int, [*c]const u8, c_int, [*c]const u8, c_int) c_int;
pub extern fn readlinkat(c_int, [*c]const u8, [*c]u8, usize) isize;
pub extern fn symlinkat([*c]const u8, c_int, [*c]const u8) c_int;
pub extern fn unlinkat(c_int, [*c]const u8, c_int) c_int;
pub extern fn dup3(c_int, c_int, c_int) c_int;
pub extern fn pipe2([*c]c_int, c_int) c_int;
pub const useconds_t = __darwin_useconds_t;
pub extern fn _exit(c_int) noreturn;
pub extern fn access([*c]const u8, c_int) c_int;
pub extern fn alarm(c_uint) c_uint;
pub extern fn chdir([*c]const u8) c_int;
pub extern fn chown([*c]const u8, uid_t, gid_t) c_int;
pub extern fn close(c_int) c_int;
pub extern fn dup(c_int) c_int;
pub extern fn dup2(c_int, c_int) c_int;
pub extern fn execl(__path: [*c]const u8, __arg0: [*c]const u8, ...) c_int;
pub extern fn execle(__path: [*c]const u8, __arg0: [*c]const u8, ...) c_int;
pub extern fn execlp(__file: [*c]const u8, __arg0: [*c]const u8, ...) c_int;
pub extern fn execv(__path: [*c]const u8, __argv: [*c]const [*c]u8) c_int;
pub extern fn execve(__file: [*c]const
u8, __argv: [*c]const [*c]u8, __envp:
[*c]const [*c]u8) c_int;
pub extern fn execvp(__file: [*c]const u8, __argv: [*c]const [*c]u8) c_int;
pub extern fn fork() pid_t;
pub extern fn fpathconf(c_int, c_int) c_long;
pub extern fn getcwd([*c]u8, __size: usize) [*c]u8;
pub extern fn getegid() gid_t;
pub extern fn geteuid() uid_t;
pub extern fn getgid() gid_t;
pub extern fn getgroups(__gidsetsize: c_int, [*c]gid_t) c_int;
pub extern fn getlogin() [*c]u8;
pub extern fn getpgrp() pid_t;
pub extern fn getpid() pid_t;
pub extern fn getppid() pid_t;
pub extern fn getuid() uid_t;
pub extern fn isatty(c_int) c_int;
pub extern fn link([*c]const u8, [*c]const u8) c_int;
pub extern fn lseek(c_int, off_t, c_int) off_t;
pub extern fn pathconf([*c]const u8, c_int) c_long;
pub extern fn pause() c_int;
pub extern fn pipe([*c]c_int) c_int;
pub extern fn read(c_int, ?*anyopaque, __nbyte: usize) isize;
pub extern fn rmdir([*c]const u8) c_int;
pub extern fn setgid(gid_t) c_int;
pub extern fn setpgid(pid_t, pid_t) c_int;
pub extern fn setsid() pid_t;
pub extern fn setuid(uid_t) c_int;
pub extern fn sleep(c_uint) c_uint;
pub extern fn sysconf(c_int) c_long;
pub extern fn tcgetpgrp(c_int) pid_t;
pub extern fn tcsetpgrp(c_int, pid_t) c_int;
pub extern fn ttyname(c_int) [*c]u8;
pub extern fn ttyname_r(c_int, [*c]u8, __len: usize) c_int;
pub extern fn unlink([*c]const u8) c_int;
pub extern fn write(__fd: c_int, __buf: ?*const anyopaque, __nbyte: usize) isize;
pub extern fn confstr(c_int, [*c]u8, __len: usize) usize;
pub extern fn getopt(__argc: c_int, [*c]const [*c]u8, [*c]const u8) c_int;
pub extern var optarg: [*c]u8;
pub extern var optind: c_int;
pub extern var opterr: c_int;
pub extern var optopt: c_int;
pub extern fn brk(?*const anyopaque) ?*anyopaque;
pub extern fn chroot([*c]const u8) c_int;
pub extern fn crypt([*c]const u8, [*c]const u8) [*c]u8;
pub extern fn encrypt([*c]u8, c_int) void;
pub extern fn fchdir(c_int) c_int;
pub extern fn gethostid() c_long;
pub extern fn getpgid(pid_t) pid_t;
pub extern fn getsid(pid_t) pid_t;
pub extern fn getdtablesize() c_int;
pub extern fn getpagesize() c_int;
pub extern fn getpass([*c]const u8) [*c]u8;
pub extern fn getwd([*c]u8) [*c]u8;
pub extern fn lchown([*c]const u8, uid_t, gid_t) c_int;
pub extern fn lockf(c_int, c_int, off_t) c_int;
pub extern fn nice(c_int) c_int;
pub extern fn pread(__fd: c_int, __buf: ?*anyopaque, __nbyte: usize, __offset: off_t) isize;
pub extern fn pwrite(__fd: c_int, __buf: ?*const anyopaque, __nbyte: usize, __offset: off_t) isize;
pub extern fn sbrk(c_int) ?*anyopaque;
pub extern fn setpgrp() pid_t;
pub extern fn setregid(gid_t, gid_t) c_int;
pub extern fn setreuid(uid_t, uid_t) c_int;
pub extern fn sync() void;
pub extern fn truncate([*c]const u8, off_t) c_int;
pub extern fn ualarm(useconds_t, useconds_t) useconds_t;
pub extern fn usleep(useconds_t) c_int;
pub extern fn vfork() pid_t;
pub extern fn fsync(c_int) c_int;
pub extern fn ftruncate(c_int, off_t) c_int;
pub extern fn getlogin_r([*c]u8, __namelen: usize) c_int;
pub extern fn fchown(c_int, uid_t, gid_t) c_int;
pub extern fn gethostname([*c]u8, __namelen: usize) c_int;
pub extern fn readlink(noalias [*c]const u8, noalias [*c]u8, __bufsize: usize) isize;
pub extern fn setegid(gid_t) c_int;
pub extern fn seteuid(uid_t) c_int;
pub extern fn symlink([*c]const u8, [*c]const u8) c_int;
pub const struct_fd_set = extern struct {
    fds_bits: [32]__int32_t,
};
pub const fd_set = struct_fd_set;
pub extern fn __darwin_check_fd_set_overflow(c_int, ?*const anyopaque, c_int) c_int;
pub inline fn __darwin_check_fd_set(arg__a: c_int, arg__b: ?*const anyopaque) c_int {
    var _a = arg__a;
    _ = &_a;
    var _b = arg__b;
    _ = &_b;
    if (@as(usize, @intCast(@intFromPtr(&__darwin_check_fd_set_overflow)))
    != @as(usize, @bitCast(@as(c_long,
    @as(c_int, 0))))) {
        return __darwin_check_fd_set_overflow(_a, _b, 0);
    } else {
        return 1;
    }
}
pub inline fn __darwin_fd_isset(arg__fd: c_int, arg__p: [*c]const struct_fd_set) c_int {
    var _fd = arg__fd;
    _ = &_fd;
    var _p = arg__p;
    _ = &_p;
    if (__darwin_check_fd_set(_fd, @ptrCast(@alignCast(_p))) != 0) {
        return _p.*.fds_bits[@as(c_ulong,
        @bitCast(@as(c_long, _fd))) / (@sizeOf(__int32_t)
        *% @as(c_ulong, 8))] & @as(__int32_t,
        @bitCast(@as(c_uint, @truncate(@as(c_ulong,
        @bitCast(@as(c_long, @as(c_int, 1))))
        << @intCast(@as(c_ulong, @bitCast(@as(c_long,
        _fd))) % (@sizeOf(__int32_t) *% @as(c_ulong,
        8)))))));
    }
    return 0;
}
pub inline fn __darwin_fd_set(arg__fd: c_int, _p: [*c]struct_fd_set) void {
    var _fd = arg__fd;
    _ = &_fd;
    _ = &_p;
    if (__darwin_check_fd_set(_fd, @ptrCast(@alignCast(_p))) != 0) {
        _p.*.fds_bits[@as(c_ulong,
        @bitCast(@as(c_long, _fd))) / (@sizeOf(__int32_t)
        *% @as(c_ulong, 8))] |= @as(__int32_t,
        @bitCast(@as(c_uint, @truncate(@as(c_ulong,
        @bitCast(@as(c_long, @as(c_int, 1))))
        << @intCast(@as(c_ulong, @bitCast(@as(c_long,
        _fd))) % (@sizeOf(__int32_t) *% @as(c_ulong,
        8)))))));
    }
}
pub inline fn __darwin_fd_clr(arg__fd: c_int, _p: [*c]struct_fd_set) void {
    var _fd = arg__fd;
    _ = &_fd;
    _ = &_p;
    if (__darwin_check_fd_set(_fd, @ptrCast(@alignCast(_p))) != 0) {
        _p.*.fds_bits[@as(c_ulong,
        @bitCast(@as(c_long, _fd))) / (@sizeOf(__int32_t)
        *% @as(c_ulong, 8))] &= ~@as(__int32_t,
        @bitCast(@as(c_uint, @truncate(@as(c_ulong,
        @bitCast(@as(c_long, @as(c_int, 1))))
        << @intCast(@as(c_ulong, @bitCast(@as(c_long,
        _fd))) % (@sizeOf(__int32_t) *% @as(c_ulong,
        8)))))));
    }
}
pub const struct_timespec = extern struct {
    tv_sec: __darwin_time_t,
    tv_nsec: c_long,
    pub const nanosleep = __root.nanosleep;
    pub const timespec_get = __root.timespec_get;
    pub const get = __root.timespec_get;
};
pub const time_t = __darwin_time_t;
pub const suseconds_t = __darwin_suseconds_t;
pub extern fn @"pselect$1050"(c_int,
noalias [*c]fd_set, noalias [*c]fd_set,
noalias [*c]fd_set, noalias [*c]const
struct_timespec, noalias [*c]const
sigset_t) c_int;
pub extern fn @"select$1050"(c_int,
noalias [*c]fd_set, noalias [*c]fd_set,
noalias [*c]fd_set, noalias [*c]struct_timeval)
c_int;
pub const uuid_t = __darwin_uuid_t;
pub extern fn accessx_np([*c]const struct_accessx_descriptor, __sz: usize, [*c]c_int, uid_t) c_int;
pub extern fn acct([*c]const u8) c_int;
pub extern fn add_profil([*c]u8, __bufsiz: usize, c_ulong, c_uint) c_int;
pub extern fn endusershell() void;
pub extern fn execvP(__file: [*c]const
u8, __searchpath: [*c]const u8, __argv:
[*c]const [*c]u8) c_int;
pub extern fn fflagstostr(c_ulong) [*c]u8;
pub extern fn getdomainname([*c]u8, __namelen: c_int) c_int;
pub extern fn getgrouplist([*c]const u8, c_int, [*c]c_int, __ngroups: [*c]c_int) c_int;
pub extern fn gethostuuid([*c]u8, [*c]const struct_timespec) c_int;
pub extern fn getmode(?*const anyopaque, mode_t) mode_t;
pub extern fn getpeereid(c_int, [*c]uid_t, [*c]gid_t) c_int;
pub extern fn getsgroups_np([*c]c_int, [*c]u8) c_int;
pub extern fn getusershell() [*c]u8;
pub extern fn getwgroups_np([*c]c_int, [*c]u8) c_int;
pub extern fn initgroups([*c]const u8, c_int) c_int;
pub extern fn issetugid() c_int;
pub extern fn mkdtemp([*c]u8) [*c]u8;
pub extern fn mknod([*c]const u8, mode_t, dev_t) c_int;
pub extern fn mkpath_np(path: [*c]const u8, omode: mode_t) c_int;
pub extern fn mkpathat_np(dfd: c_int, path: [*c]const u8, omode: mode_t) c_int;
pub extern fn mkstemps([*c]u8, c_int) c_int;
pub extern fn mkostemp(path: [*c]u8, oflags: c_int) c_int;
pub extern fn mkostemps(path: [*c]u8, slen: c_int, oflags: c_int) c_int;
pub extern fn mkstemp_dprotected_np(path: [*c]u8, dpclass: c_int, dpflags: c_int) c_int;
pub extern fn mkdtempat_np(dfd: c_int, path: [*c]u8) [*c]u8;
pub extern fn mkstempsat_np(dfd: c_int, path: [*c]u8, slen: c_int) c_int;
pub extern fn mkostempsat_np(dfd: c_int, path: [*c]u8, slen: c_int, oflags: c_int) c_int;
pub extern fn nfssvc(c_int, ?*anyopaque) c_int;
pub extern fn profil([*c]u8, __bufsiz: usize, c_ulong, c_uint) c_int;
pub extern fn pthread_setugid_np(uid_t, gid_t) c_int;
pub extern fn pthread_getugid_np([*c]uid_t, [*c]gid_t) c_int;
pub extern fn reboot(c_int) c_int;
pub extern fn revoke([*c]const u8) c_int;
pub extern fn rcmd([*c][*c]u8, c_int, [*c]const u8, [*c]const u8, [*c]const u8, [*c]c_int) c_int;
pub extern fn rcmd_af([*c][*c]u8,
c_int, [*c]const u8, [*c]const u8,
[*c]const u8, [*c]c_int, c_int) c_int;
pub extern fn rresvport([*c]c_int) c_int;
pub extern fn rresvport_af([*c]c_int, c_int) c_int;
pub extern fn iruserok(c_ulong, c_int, [*c]const u8, [*c]const u8) c_int;
pub extern fn iruserok_sa(?*const anyopaque, c_int, c_int, [*c]const u8, [*c]const u8) c_int;
pub extern fn ruserok([*c]const u8, c_int, [*c]const u8, [*c]const u8) c_int;
pub extern fn setdomainname([*c]const u8, __namelen: c_int) c_int;
pub extern fn setgroups(c_int, [*c]const gid_t) c_int;
pub extern fn sethostid(c_long) void;
pub extern fn sethostname([*c]const u8, __namelen: c_int) c_int;
pub extern fn setlogin([*c]const u8) c_int;
pub extern fn setmode([*c]const u8) ?*anyopaque;
pub extern fn setrgid(gid_t) c_int;
pub extern fn setruid(uid_t) c_int;
pub extern fn setsgroups_np(c_int, [*c]const u8) c_int;
pub extern fn setusershell() void;
pub extern fn setwgroups_np(c_int, [*c]const u8) c_int;
pub extern fn strtofflags([*c][*c]u8, [*c]c_ulong, [*c]c_ulong) c_int;
pub extern fn swapon([*c]const u8) c_int;
pub extern fn ttyslot() c_int;
pub extern fn undelete([*c]const u8) c_int;
pub extern fn unwhiteout([*c]const u8) c_int;
pub extern fn syscall(c_int, ...) c_int;
pub extern fn fgetattrlist(c_int, ?*anyopaque, ?*anyopaque, __attrBufSize: usize, c_uint) c_int;
pub extern fn fsetattrlist(c_int, ?*anyopaque, ?*anyopaque, __attrBufSize: usize, c_uint) c_int;
pub extern fn getattrlist([*c]const
u8, ?*anyopaque, ?*anyopaque, __attrBufSize:
usize, c_uint) c_int;
pub extern fn setattrlist([*c]const
u8, ?*anyopaque, ?*anyopaque, __attrBufSize:
usize, c_uint) c_int;
pub extern fn exchangedata([*c]const u8, [*c]const u8, c_uint) c_int;
pub extern fn getdirentriesattr(c_int,
?*anyopaque, ?*anyopaque, __attrBufSize:
usize, [*c]c_uint, [*c]c_uint, [*c]c_uint,
c_uint) c_int;
pub const struct_fssearchblock = opaque {};
pub const struct_searchstate = opaque {};
pub extern fn searchfs([*c]const
u8, ?*struct_fssearchblock, [*c]c_ulong,
c_uint, c_uint, ?*struct_searchstate)
c_int;
pub extern fn fsctl([*c]const u8, c_ulong, ?*anyopaque, c_uint) c_int;
pub extern fn ffsctl(c_int, c_ulong, ?*anyopaque, c_uint) c_int;
pub extern fn fsync_volume_np(c_int, c_int) c_int;
pub extern fn sync_volume_np([*c]const u8, c_int) c_int;
pub extern var optreset: c_int;
pub extern fn __assert_rtn([*c]const u8, [*c]const u8, c_int, [*c]const u8) noreturn;
pub const struct_sched_param = extern struct {
    sched_priority: c_int,
    __opaque: [4]u8,
};
pub extern fn sched_yield() c_int;
pub extern fn sched_get_priority_min(c_int) c_int;
pub extern fn sched_get_priority_max(c_int) c_int;
pub const clock_t = __darwin_clock_t;
pub const struct_tm = extern struct {
    tm_sec: c_int,
    tm_min: c_int,
    tm_hour: c_int,
    tm_mday: c_int,
    tm_mon: c_int,
    tm_year: c_int,
    tm_wday: c_int,
    tm_yday: c_int,
    tm_isdst: c_int,
    tm_gmtoff: c_long,
    tm_zone: [*c]u8,
    pub const asctime = __root.asctime;
    pub const mktime = __root.mktime;
    pub const asctime_r = __root.asctime_r;
    pub const timelocal = __root.timelocal;
    pub const timegm = __root.timegm;
    pub const r = __root.asctime_r;
};
pub const tzname: [*c][*c]u8 = @extern([*c][*c]u8, .{
    .name = "tzname",
});
pub extern var getdate_err: c_int;
pub extern var timezone: c_long;
pub extern var daylight: c_int;
pub extern fn asctime([*c]const struct_tm) [*c]u8;
pub extern fn clock() clock_t;
pub extern fn ctime([*c]const time_t) [*c]u8;
pub extern fn difftime(time_t, time_t) f64;
pub extern fn getdate([*c]const u8) [*c]struct_tm;
pub extern fn gmtime([*c]const time_t) [*c]struct_tm;
pub extern fn localtime([*c]const time_t) [*c]struct_tm;
pub extern fn mktime([*c]struct_tm) time_t;
pub extern fn strftime(noalias [*c]u8,
__maxsize: usize, noalias [*c]const
u8, noalias [*c]const struct_tm)
usize;
pub extern fn strptime(noalias [*c]const u8, noalias [*c]const u8, noalias [*c]struct_tm) [*c]u8;
pub extern fn time([*c]time_t) time_t;
pub extern fn tzset() void;
pub extern fn asctime_r(noalias [*c]const struct_tm, noalias [*c]u8) [*c]u8;
pub extern fn ctime_r([*c]const time_t, [*c]u8) [*c]u8;
pub extern fn gmtime_r(noalias [*c]const time_t, noalias [*c]struct_tm) [*c]struct_tm;
pub extern fn localtime_r(noalias [*c]const time_t, noalias [*c]struct_tm) [*c]struct_tm;
pub extern fn posix2time(time_t) time_t;
pub extern fn tzsetwall() void;
pub extern fn time2posix(time_t) time_t;
pub extern fn timelocal([*c]struct_tm) time_t;
pub extern fn timegm([*c]struct_tm) time_t;
pub extern fn nanosleep(__rqtp: [*c]const struct_timespec, __rmtp: [*c]struct_timespec) c_int;
pub const _CLOCK_REALTIME: c_int = 0;
pub const _CLOCK_MONOTONIC: c_int = 6;
pub const _CLOCK_MONOTONIC_RAW: c_int = 4;
pub const _CLOCK_MONOTONIC_RAW_APPROX: c_int = 5;
pub const _CLOCK_UPTIME_RAW: c_int = 8;
pub const _CLOCK_UPTIME_RAW_APPROX: c_int = 9;
pub const _CLOCK_PROCESS_CPUTIME_ID: c_int = 12;
pub const _CLOCK_THREAD_CPUTIME_ID: c_int = 16;
pub const clockid_t = c_uint;
pub extern fn clock_getres(__clock_id: clockid_t, __res: [*c]struct_timespec) c_int;
pub extern fn clock_gettime(__clock_id: clockid_t, __tp: [*c]struct_timespec) c_int;
pub extern fn clock_gettime_nsec_np(__clock_id: clockid_t) __uint64_t;
pub extern fn clock_settime(__clock_id: clockid_t, __tp: [*c]const struct_timespec) c_int;
pub extern fn timespec_get(ts: [*c]struct_timespec, base: c_int) c_int;
pub const pthread_cond_t = __darwin_pthread_cond_t;
pub const pthread_condattr_t = __darwin_pthread_condattr_t;
pub const pthread_key_t = __darwin_pthread_key_t;
pub const pthread_mutex_t = __darwin_pthread_mutex_t;
pub const pthread_mutexattr_t = __darwin_pthread_mutexattr_t;
pub const pthread_once_t = __darwin_pthread_once_t;
pub const pthread_rwlock_t = __darwin_pthread_rwlock_t;
pub const pthread_rwlockattr_t = __darwin_pthread_rwlockattr_t;
pub const QOS_CLASS_USER_INTERACTIVE: c_int = 33;
pub const QOS_CLASS_USER_INITIATED: c_int = 25;
pub const QOS_CLASS_DEFAULT: c_int = 21;
pub const QOS_CLASS_UTILITY: c_int = 17;
pub const QOS_CLASS_BACKGROUND: c_int = 9;
pub const QOS_CLASS_UNSPECIFIED: c_int = 0;
const enum_unnamed_3 = c_uint;
pub const qos_class_t = c_uint;
pub extern fn qos_class_self() qos_class_t;
pub extern fn qos_class_main() qos_class_t;
pub extern fn pthread_attr_set_qos_class_np(__attr:
[*c]pthread_attr_t, __qos_class:
qos_class_t, __relative_priority:
c_int) c_int;
pub extern fn pthread_attr_get_qos_class_np(noalias
__attr: [*c]pthread_attr_t, __qos_class:
[*c]qos_class_t, __relative_priority:
[*c]c_int) c_int;
pub extern fn pthread_set_qos_class_self_np(__qos_class:
qos_class_t, __relative_priority:
c_int) c_int;
pub extern fn pthread_get_qos_class_np(__pthread:
pthread_t, __qos_class: [*c]qos_class_t,
__relative_priority: [*c]c_int) c_int;
pub const struct_pthread_override_s = opaque {
    pub const pthread_override_qos_class_end_np = __root.pthread_override_qos_class_end_np;
    pub const np = __root.pthread_override_qos_class_end_np;
};
pub const pthread_override_t = ?*struct_pthread_override_s;
pub extern fn pthread_override_qos_class_start_np(__pthread:
pthread_t, __qos_class: qos_class_t,
__relative_priority: c_int) pthread_override_t;
pub extern fn pthread_override_qos_class_end_np(__override: pthread_override_t) c_int;
pub const mach_port_t = __darwin_mach_port_t;
pub extern fn pthread_atfork(?*const
fn () callconv(.c) void, ?*const
fn () callconv(.c) void, ?*const
fn () callconv(.c) void) c_int;
pub extern fn pthread_attr_destroy([*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_getdetachstate([*c]const pthread_attr_t, [*c]c_int) c_int;
pub extern fn pthread_attr_getguardsize(noalias [*c]const pthread_attr_t, noalias [*c]usize) c_int;
pub extern fn pthread_attr_getinheritsched(noalias
[*c]const pthread_attr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_attr_getschedparam(noalias
[*c]const pthread_attr_t, noalias
[*c]struct_sched_param) c_int;
pub extern fn pthread_attr_getschedpolicy(noalias
[*c]const pthread_attr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_attr_getscope(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_getstack(noalias
[*c]const pthread_attr_t, [*c]?*anyopaque,
noalias [*c]usize) c_int;
pub extern fn pthread_attr_getstackaddr(noalias [*c]const pthread_attr_t, [*c]?*anyopaque) c_int;
pub extern fn pthread_attr_getstacksize(noalias [*c]const pthread_attr_t, noalias [*c]usize) c_int;
pub extern fn pthread_attr_init([*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_setdetachstate([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_setguardsize([*c]pthread_attr_t, usize) c_int;
pub extern fn pthread_attr_setinheritsched([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_setschedparam(noalias
[*c]pthread_attr_t, noalias [*c]const
struct_sched_param) c_int;
pub extern fn pthread_attr_setschedpolicy([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_setscope([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_setstack([*c]pthread_attr_t, ?*anyopaque, usize) c_int;
pub extern fn pthread_attr_setstackaddr([*c]pthread_attr_t, ?*anyopaque) c_int;
pub extern fn pthread_attr_setstacksize([*c]pthread_attr_t, usize) c_int;
pub extern fn pthread_cancel(pthread_t) c_int;
pub extern fn pthread_cond_broadcast([*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_destroy([*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_init(noalias [*c]pthread_cond_t, [*c]const pthread_condattr_t) c_int;
pub extern fn pthread_cond_signal([*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_timedwait(noalias
[*c]pthread_cond_t, noalias [*c]pthread_mutex_t,
[*c]const struct_timespec) c_int;
pub extern fn pthread_cond_wait(noalias [*c]pthread_cond_t, noalias [*c]pthread_mutex_t) c_int;
pub extern fn pthread_condattr_destroy([*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_init([*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_getpshared(noalias
[*c]const pthread_condattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_condattr_setpshared([*c]pthread_condattr_t, c_int) c_int;
pub extern fn pthread_create([*c][*c]struct__opaque_pthread_t,
[*c]const pthread_attr_t, ?*const
fn (?*anyopaque) callconv(.c) ?*anyopaque,
?*anyopaque) c_int;
pub extern fn pthread_detach(pthread_t) c_int;
pub extern fn pthread_equal([*c]struct__opaque_pthread_t, [*c]struct__opaque_pthread_t) c_int;
pub extern fn pthread_exit(?*anyopaque) noreturn;
pub extern fn pthread_getconcurrency() c_int;
pub extern fn pthread_getschedparam(pthread_t, [*c]c_int, [*c]struct_sched_param) c_int;
pub extern fn pthread_getspecific(pthread_key_t) ?*anyopaque;
pub extern fn pthread_join(pthread_t, [*c]?*anyopaque) c_int;
pub extern fn pthread_key_create([*c]pthread_key_t,
?*const fn (?*anyopaque) callconv(.c)
void) c_int;
pub extern fn pthread_key_delete(pthread_key_t) c_int;
pub extern fn pthread_mutex_destroy([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_getprioceiling(noalias
[*c]const pthread_mutex_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutex_init(noalias [*c]pthread_mutex_t, [*c]const pthread_mutexattr_t) c_int;
pub extern fn pthread_mutex_lock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_setprioceiling(noalias
[*c]pthread_mutex_t, c_int, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutex_trylock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_unlock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutexattr_destroy([*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_getprioceiling(noalias
[*c]const pthread_mutexattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_getprotocol(noalias
[*c]const pthread_mutexattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_getpshared(noalias
[*c]const pthread_mutexattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_gettype(noalias
[*c]const pthread_mutexattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_getpolicy_np(noalias
[*c]const pthread_mutexattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_init([*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_setprioceiling([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setprotocol([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setpshared([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_settype([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setpolicy_np([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_once([*c]pthread_once_t, ?*const fn () callconv(.c) void) c_int;
pub extern fn pthread_rwlock_destroy([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_init(noalias
[*c]pthread_rwlock_t, [*c]const pthread_rwlockattr_t)
c_int;
pub extern fn pthread_rwlock_rdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_tryrdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_trywrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_wrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_unlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlockattr_destroy([*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_getpshared(noalias
[*c]const pthread_rwlockattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_rwlockattr_init([*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_setpshared([*c]pthread_rwlockattr_t, c_int) c_int;
pub extern fn pthread_self() pthread_t;
pub extern fn pthread_setcancelstate(c_int, [*c]c_int) c_int;
pub extern fn pthread_setcanceltype(c_int, [*c]c_int) c_int;
pub extern fn pthread_setconcurrency(c_int) c_int;
pub extern fn pthread_setschedparam(pthread_t, c_int, [*c]const struct_sched_param) c_int;
pub extern fn pthread_setspecific(pthread_key_t, ?*const anyopaque) c_int;
pub extern fn pthread_testcancel() void;
pub extern fn pthread_is_threaded_np() c_int;
pub extern fn pthread_threadid_np([*c]struct__opaque_pthread_t, [*c]__uint64_t) c_int;
pub extern fn pthread_getname_np(pthread_t, [*c]u8, usize) c_int;
pub extern fn pthread_setname_np([*c]const u8) c_int;
pub extern fn pthread_main_np() c_int;
pub extern fn pthread_mach_thread_np(pthread_t) mach_port_t;
pub extern fn pthread_get_stacksize_np(pthread_t) usize;
pub extern fn pthread_get_stackaddr_np(pthread_t) ?*anyopaque;
pub extern fn pthread_cond_signal_thread_np([*c]pthread_cond_t, [*c]struct__opaque_pthread_t) c_int;
pub extern fn pthread_cond_timedwait_relative_np(
[*c]pthread_cond_t, [*c]pthread_mutex_t,
[*c]const struct_timespec) c_int;
pub extern fn pthread_create_suspended_np(
[*c][*c]struct__opaque_pthread_t,
[*c]const pthread_attr_t, ?*const
fn (?*anyopaque) callconv(.c) ?*anyopaque,
?*anyopaque) c_int;
pub extern fn pthread_from_mach_thread_np(mach_port_t) [*c]struct__opaque_pthread_t;
pub extern fn pthread_yield_np() void;
pub extern fn pthread_jit_write_protect_np(enabled: c_int) void;
pub extern fn pthread_jit_write_protect_supported_np() c_int;
pub const pthread_jit_write_callback_t = ?*const fn (ctx: ?*anyopaque) callconv(.c) c_int;
pub extern fn pthread_jit_write_with_callback_np(callback:
?*const fn (ctx: ?*anyopaque) callconv(.c)
c_int, ctx: ?*anyopaque) c_int;
pub extern fn pthread_jit_write_freeze_callbacks_np() void;
pub extern fn pthread_cpu_number_np(cpu_number_out: [*c]usize) c_int;
pub const Prim = struct_Prim;
pub const struct_Prim = extern struct {
    fnm: [*c]u8,
    typ: [*c]u8,
    txt: [*c]u8,
    lnr: c_int,
    seq: c_int,
    mark: c_int,
    curly: c_short,
    round: c_short,
    bracket: c_short,
    len: c_short,
    nxt: [*c]Prim,
    prv: [*c]Prim,
    mset: [4]c_short,
    mbnd: [4][*c]Prim,
    bound: [*c]Prim,
    jmp: [*c]Prim,
    pub const cobra_tag = __root.cobra_tag;
    pub const cobra_range = __root.cobra_range;
    pub const add_match = __root.add_match;
    pub const recycle_token = __root.recycle_token;
    pub const set_ranges = __root.set_ranges;
    pub const fct_which = __root.fct_which;
    pub const add_stream = __root.add_stream;
    pub const do_eval = __root.do_eval;
    pub const evaluate = __root.evaluate;
    pub const matches_suppress = __root.matches_suppress;
    pub const clear_bounds = __root.clear_bounds;
    pub const pe_search_range = __root.pe_search_range;
    pub const pe_search = __root.pe_search;
    pub const tag = __root.cobra_tag;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
    pub const bounds = __root.clear_bounds;
    pub const search = __root.pe_search;
};
pub const struct_TokRange = extern struct {
    seq: c_int,
    param: c_int,
    from: [*c]Prim,
    upto: [*c]Prim,
};
pub const TokRange = struct_TokRange;
pub const uchar = u8;
pub extern var cur: [*c]Prim;
pub extern var plst: [*c]Prim;
pub extern var prim: [*c]Prim;
pub extern var cobra_commands: [*c]u8;
pub extern var cobra_target: [*c]u8;
pub extern var cobra_texpr: [*c]u8;
pub extern var json_msg: [1024]u8;
pub extern fn json([*c]const u8) void;
pub extern fn json_match([*c]const
u8, [*c]const u8, [*c]const u8, [*c]const
Prim, [*c]const Prim, c_int) void;
pub extern fn add_pattern([*c]const u8, [*c]const u8, [*c]Prim, [*c]Prim, c_int) void;
pub extern fn del_pattern([*c]const u8, [*c]Prim, [*c]Prim, c_int) void;
pub extern fn cobra_bfnm() [*c]u8;
pub extern fn cobra_fnm() [*c]u8;
pub extern fn cobra_txt() [*c]u8;
pub extern fn cobra_typ() [*c]u8;
pub extern fn cobra_lnr() c_int;
pub extern fn cobra_nxt() c_int;
pub extern fn cobra_prv() c_int;
pub extern fn cobra_rewind() c_int;
pub extern fn cobra_main() void;
pub extern fn cobra_tag([*c]Prim) void;
pub extern fn cobra_range([*c]Prim, [*c]Prim) void;
pub extern fn emalloc(usize, c_int) ?*anyopaque;
pub extern fn lock_print(c_int) void;
pub extern fn unlock_print(c_int) void;
pub extern fn do_lock(c_int, c_int) void;
pub extern fn do_unlock(c_int, c_int) void;
pub extern fn clear_seen() void;
pub extern fn set_links() void;
pub extern fn ini_timers() void;
pub extern fn start_timer(c_int) void;
pub extern fn stop_timer(c_int, c_int, [*c]const u8) void;
pub extern fn hmalloc(usize, c_int, c_int) [*c]usize;
pub extern var ada: c_int;
pub extern var count: c_int;
pub extern var cplusplus: c_int;
pub extern var java: c_int;
pub extern var json_format: c_int;
pub extern var json_plus: c_int;
pub extern var Ncore: c_int;
pub extern var Nfiles: c_int;
pub extern var no_cpp: c_int;
pub extern var no_headers: c_int;
pub extern var no_match: c_int;
pub extern var no_display: c_int;
pub extern var p_debug: c_int;
pub extern var verbose: c_int;
pub extern var with_comments: c_int;
pub extern var runtimes: c_int;
pub extern var progname: [*c]u8;
pub extern var backend: [*c]u8;
pub const ArgList = struct_ArgList;
pub const struct_ArgList = extern struct {
    s: [*c]u8,
    nm: [*c]u8,
    nxt: [*c]ArgList,
};
pub const Files = struct_Files;
pub const struct_Files = extern struct {
    imbalance: c_int,
    s: [*c]u8,
    pp: [*c]u8,
    first_token: [*c]Prim,
    last_token: [*c]Prim,
    nxt: [*c]Files,
};
pub const Stack = struct_Stack;
pub const struct_Stack = extern struct {
    nm: [*c]const u8,
    na: c_int,
    sa: [8][*c]u8,
    nxt: [*c]Stack,
};
pub const Typedef = struct_Typedef;
pub const struct_Typedef = extern struct {
    level: c_int,
    lst: [*c]Stack,
    up: [*c]Typedef,
};
pub const struct_Bound = extern struct {
    bdef: [*c]Prim,
    ref: [*c]Prim,
    aref: [*c]Prim,
    nxt: [*c]Bound,
    pub const put_bound = __root.put_bound;
    pub const clone_bound = __root.clone_bound;
    pub const bound = __root.put_bound;
};
pub const Bound = struct_Bound;
pub const Match = struct_Match;
pub const struct_Match = extern struct {
    msg: [*c]u8,
    from: [*c]Prim,
    upto: [*c]Prim,
    bind: [*c]Bound,
    nxt: [*c]Match,
    pub const put_match = __root.put_match;
    pub const free_m = __root.free_m;
    pub const set_union = __root.set_union;
    pub const has_element = __root.has_element;
    pub const set_difference = __root.set_difference;
    pub const a_contains_b = __root.a_contains_b;
    pub const a_meets_b = __root.a_meets_b;
    pub const a_precedes_b = __root.a_precedes_b;
    pub const a_overlaps_b = __root.a_overlaps_b;
    pub const set_during = __root.set_during;
    pub const set_meets = __root.set_meets;
    pub const set_precedes = __root.set_precedes;
    pub const set_overlaps = __root.set_overlaps;
    pub const match = __root.put_match;
    pub const m = __root.free_m;
    pub const @"union" = __root.set_union;
    pub const element = __root.has_element;
    pub const difference = __root.set_difference;
    pub const b = __root.a_contains_b;
    pub const during = __root.set_during;
    pub const meets = __root.set_meets;
    pub const precedes = __root.set_precedes;
    pub const overlaps = __root.set_overlaps;
};
pub const Named = struct_Named;
pub const struct_Named = extern struct {
    nm: [*c]u8,
    msg: [*c]u8,
    cloned: [*c]Prim,
    m: [*c]Match,
    nxt: [*c]Named,
    constraint: c_int,
    pub const slice_set = __root.slice_set;
    pub const patterns_show = __root.patterns_show;
    pub const patterns_reversed = __root.patterns_reversed;
    pub const reverse_delete = __root.reverse_delete;
    pub const pattern_matched = __root.pattern_matched;
    pub const clone_set = __root.clone_set;
    pub const set = __root.slice_set;
    pub const show = __root.patterns_show;
    pub const reversed = __root.patterns_reversed;
    pub const delete = __root.reverse_delete;
    pub const matched = __root.pattern_matched;
};
pub const Store = struct_Store;
pub const struct_Store = extern struct {
    name: [*c]u8,
    text: [*c]u8,
    bdef: [*c]Prim,
    ref: [*c]Prim,
    aref: [*c]Prim,
    nxt: [*c]Store,
    pub const get_store = __root.get_store;
    pub const mk_active = __root.mk_active;
    pub const is_accepting = __root.is_accepting;
    pub const store = __root.get_store;
    pub const active = __root.mk_active;
    pub const accepting = __root.is_accepting;
};
pub const CMNT: c_int = 1;
pub const SRC: c_int = 2;
pub const enum_TokenStream = c_uint;
pub extern var namedset: [*c]Named;
pub extern var t_id: [*c]pthread_t;
pub extern var C_BASE: [*c]u8;
pub extern var glob_te: [*c]u8;
pub extern var scrub_caption: [*c]u8;
pub extern var bvars: [1024]u8;
pub extern var Ctok: c_int;
pub extern var all_headers: c_int;
pub extern var gui: c_int;
pub extern var html: c_int;
pub extern var no_cpp_sticks: c_int;
pub extern var nr_json: c_int;
pub extern var p_matched: c_int;
pub extern var parse_macros: c_int;
pub extern var preserve: c_int;
pub extern var python: c_int;
pub extern var scrub: c_int;
pub extern var stream: c_int;
pub extern var stream_lim: c_int;
pub extern var stream_margin: c_int;
pub extern var unnumbered: c_int;
pub extern fn findfile([*c]const u8) [*c]Files;
pub extern fn findset([*c]const u8, c_int) [*c]Named;
pub extern fn add_file([*c]u8, c_int, c_int) c_int;
pub extern fn c_lex(c_int) c_int;
pub extern fn check_run() c_int;
pub extern fn do_markups([*c]const u8) c_int;
pub extern fn listfiles(c_int, [*c]const u8) c_int;
pub extern fn sanitycheck(c_int) c_int;
pub extern fn add_eof(c_int) void;
pub extern fn add_match([*c]Prim, [*c]Prim, [*c]Store, c_int, c_int) void;
pub extern fn basic_prim(s: [*c]const u8, cid: c_int) void;
pub extern fn efree(?*anyopaque) void;
pub extern fn ini_heap() void;
pub extern fn ini_lock() void;
pub extern fn ini_par() void;
pub extern fn ini_pre(c_int) void;
pub extern fn json_import([*c]const u8, c_int) void;
pub extern fn lock_other(c_int) void;
pub extern fn memusage() void;
pub extern fn new_named_set([*c]const u8) void;
pub extern fn post_process(c_int) void;
pub extern fn prep_pre() void;
pub extern fn prune_if_zero() void;
pub extern fn recycle_token([*c]Prim, [*c]Prim) void;
pub extern fn remember([*c]const u8, c_int, c_int) void;
pub extern fn set_ranges([*c]Prim, [*c]Prim, c_int) void;
pub extern fn show_line([*c]FILE, [*c]const u8, c_int, c_int, c_int, c_int) void;
pub extern fn strip_comments_and_renumber(c_int) void;
pub extern fn t_lex(c_int) void;
pub extern fn unlock_other(c_int) void;
pub const uint = c_uint;
pub const ulong = c_ulong;
pub const Cmd = struct_Cmd;
pub const struct_Cmd = extern struct {
    cmd: [*c]u8,
    work: [*c]u8,
    nxt: [*c]Cmd,
};
pub const struct_Commands = extern struct {
    cmd: [*c]u8,
    f: ?*const fn ([*c]u8, [*c]u8) callconv(.c) void,
    explanation: [*c]u8,
    n: c_int,
};
pub const Commands = struct_Commands;
pub const FList = struct_FList;
pub const struct_FList = extern struct {
    visited: c_int,
    marked: c_int,
    nm: [*c]u8,
    ns: [*c]u8,
    detail: [*c]u8,
    p: [*c]Prim,
    q: [*c]const Prim,
    matched: [*c]FList,
    calls: [*c]FList,
    nxt: [*c]FList,
};
pub const struct_FHtab = extern struct {
    fht: [*c][*c]FList,
};
pub const FHtab = struct_FHtab;
pub const Function = struct_Function;
pub const struct_Lextok = extern struct {
    typ: c_int,
    val: c_int,
    lnr: c_int,
    tag: c_ushort,
    visit: c_ushort,
    s: [*c]u8,
    a: [*c]Lextok,
    b: [*c]Lextok,
    c: [*c]Lextok,
    core: [*c]Lextok,
    f: [*c]Function,
    lft: [*c]Lextok,
    rgt: [*c]Lextok,
    pub const dump_tree = __root.dump_tree;
    pub const set_string_type = __root.set_string_type;
    pub const clone_all = __root.clone_all;
    pub const tree = __root.dump_tree;
    pub const @"type" = __root.set_string_type;
    pub const all = __root.clone_all;
};
pub const Lextok = struct_Lextok;
pub const struct_Function = extern struct {
    nm: [*c]Lextok,
    formal: [*c]Lextok,
    body: [*c]Lextok,
    has_fsm: c_int,
    nxt: [*c]Function,
};
pub const History = struct_History;
pub const struct_History = extern struct {
    s: [*c]u8,
    nxt: [*c]History,
    prv: [*c]History,
};
pub const struct_Qual = extern struct {
    s: [*c]const u8,
    param: [*c]c_int,
};
pub const Qual = struct_Qual;
pub const Script = struct_Script;
pub const struct_Script = extern struct {
    nm: [*c]u8,
    arg: [*c]ArgList,
    txt: [*c]Cmd,
    nxt: [*c]Script,
};
pub const Lexptr = [*c]Lextok;
pub const UNDEF: c_int = 0;
pub const VAL: c_int = 1;
pub const STR: c_int = 2;
pub const PTR: c_int = 3;
pub const STP: c_int = 4;
pub const PRCD: c_int = 5;
pub const enum_Renum = c_uint;
pub const Renum = enum_Renum;
pub const struct_Rtype = extern struct {
    rtyp: Renum,
    val: f32,
    s: [*c]u8,
    ptr: [*c]Prim,
};
pub const Rtype = struct_Rtype;
pub const struct_Separate = extern struct {
    Verbose: c_int,
    P_debug: c_int,
    Nest: c_int,
    T_stop: c_int,
    spacer: [4096]u8,
};
pub const Separate = struct_Separate;
pub extern var tokrange: [*c][*c]TokRange;
pub extern var C_TMP: [*c]u8;
pub extern var b_cmd: [*c]u8;
pub extern var global_t: [*c]u8;
pub extern var yytext: [*c]u8;
pub extern var CobraDot: [64]u8;
pub extern var FsmDot: [64]u8;
pub extern var ShowDot: [128]u8;
pub extern var ShowFsm: [128]u8;
pub extern var and_mode: c_int;
pub extern var case_insensitive: c_int;
pub extern var display_mode: c_int;
pub extern var echo: c_int;
pub extern var eof: c_int;
pub extern var eol: c_int;
pub extern var global_n: c_int;
pub extern var inside_range: c_int;
pub extern var inverse: c_int;
pub extern var no_caller_info: c_int;
pub extern var no_echo: c_int;
pub extern var read_stdin: c_int;
pub extern var showprog: c_int;
pub extern var solo: c_int;
pub extern var stream_override: c_int;
pub extern var lcount: c_int;
pub extern var tcount: c_int;
pub extern var tgrep: c_int;
pub extern var top_only: c_int;
pub extern var top_up: c_int;
pub extern var view_mode: c_int;
pub extern var flist: [*c][*c]FHtab;
pub extern var cl_var: [*c]ArgList;
pub extern fn get_bound() [*c]Bound;
pub extern var track_fd: [*c]FILE;
pub extern fn find_match_str([*c]u8) [*c]FList;
pub extern fn seenbefore([*c]const u8, c_int) [*c]Files;
pub extern fn prep_eval() [*c]Lextok;
pub extern fn check_args([*c]u8, [*c]const u8) [*c]u8;
pub extern fn fct_which([*c]const Prim) [*c]u8;
pub extern fn pattern([*c]u8) [*c]u8;
pub extern fn unquoted([*c]u8) [*c]u8;
pub extern fn add_stream([*c]Prim) c_int;
pub extern fn do_eval([*c]const Prim, c_int) c_int;
pub extern fn do_split([*c]u8, [*c]const u8, [*c]const u8, [*c]Rtype, c_int) c_int;
pub extern fn evaluate([*c]const Prim, [*c]const Lextok, c_int, c_int) c_int;
pub extern fn exec_prog([*c][*c]Prim, c_int) c_int;
pub extern fn has_stop() c_int;
pub extern fn have_lock(c_int) c_int;
pub extern fn is_comments_or_source() c_int;
pub extern fn matches_suppress([*c]const Prim, [*c]const u8) c_int;
pub extern fn nr_marks(c_int) c_int;
pub extern fn prep_prog([*c]FILE) c_int;
pub extern fn regex_match(c_int, [*c]const u8) c_int;
pub extern fn setexists([*c]const u8) c_int;
pub extern fn xxparse() c_int;
pub extern fn hasher([*c]const u8) uint;
pub extern fn clear_range(?*anyopaque) ?*anyopaque;
pub extern fn fct_defs_range(?*anyopaque) ?*anyopaque;
pub extern fn nr_marks_range(?*anyopaque) ?*anyopaque;
pub extern fn restore_range(?*anyopaque) ?*anyopaque;
pub extern fn save_range(?*anyopaque) ?*anyopaque;
pub extern fn Nthreads_set(c_int) void;
pub extern fn cfg(from_f: [*c]u8, to_f: [*c]u8) void;
pub extern fn clear_file_list() void;
pub extern fn comments_or_source(c_int) void;
pub extern fn context([*c]u8, [*c]u8) void;
pub extern fn declarations() void;
pub extern fn do_typedefs(c_int) void;
pub extern fn dogrep([*c]const u8) void;
pub extern fn dump_tree([*c]Lextok, c_int) void;
pub extern fn eval_prog([*c][*c]Prim, [*c]Lextok, [*c]Rtype, c_int) void;
pub extern fn fcg(from_f: [*c]u8, to_f: [*c]u8) void;
pub extern fn fct_defs() void;
pub extern fn findfunction([*c]u8, [*c]u8) void;
pub extern fn fix_imbalance() void;
pub extern fn handle_html() void;
pub extern fn list([*c]u8, [*c]u8) void;
pub extern fn list_checkers() void;
pub extern fn list_stats() void;
pub extern fn new_array([*c]u8, c_int) void;
pub extern fn @"noreturn"() void;
pub extern fn put_bound([*c]Bound) void;
pub extern fn put_match([*c]Match) void;
pub extern fn report_memory_use() void;
pub extern fn reproduce(c_int, [*c]const u8) void;
pub extern fn rescan() void;
pub extern fn reset_int(c_int) void;
pub extern fn run_bup_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn set_cnt(c_int) void;
pub extern fn set_regex([*c]u8) void;
pub extern fn set_string_type([*c]Lextok, [*c]u8) void;
pub extern fn set_textmode() void;
pub extern fn set_tmpname([*c]u8, [*c]const u8, c_int) void;
pub extern fn show_error([*c]FILE, c_int) void;
pub extern fn slice_set([*c]Named, [*c]Lextok, c_int) void;
pub extern fn stop_threads() void;
pub extern fn var_links([*c]u8, [*c]u8) void;
pub extern fn what_type([*c]FILE, Renum) void;
pub extern fn wrap_stats() void;
pub const regoff_t = __darwin_off_t;
pub const struct_re_guts_4 = opaque {};
pub const regex_t = extern struct {
    re_magic: c_int,
    re_nsub: usize,
    re_endp: [*c]const u8,
    re_g: ?*struct_re_guts_4,
    pub const regcomp = __root.regcomp;
    pub const regexec = __root.regexec;
    pub const regfree = __root.regfree;
    pub const regncomp = __root.regncomp;
    pub const regnexec = __root.regnexec;
    pub const regwcomp = __root.regwcomp;
    pub const regwexec = __root.regwexec;
    pub const regwncomp = __root.regwncomp;
    pub const regwnexec = __root.regwnexec;
};
pub const regmatch_t = extern struct {
    rm_so: regoff_t,
    rm_eo: regoff_t,
};
pub extern fn regcomp(noalias [*c]regex_t, noalias [*c]const u8, c_int) c_int;
pub extern fn regerror(c_int, noalias
[*c]const regex_t, noalias [*c]u8,
__errbuf_size: usize) usize;
pub extern fn regexec(noalias [*c]const
regex_t, noalias [*c]const u8, __nmatch:
usize, noalias __pmatch: [*c]regmatch_t,
c_int) c_int;
pub extern fn regfree([*c]regex_t) void;
pub extern fn regncomp(noalias [*c]regex_t, noalias [*c]const u8, __len: usize, c_int) c_int;
pub extern fn regnexec(noalias [*c]const
regex_t, noalias [*c]const u8, __len:
usize, __nmatch: usize, noalias __pmatch:
[*c]regmatch_t, c_int) c_int;
pub extern fn regwcomp(noalias [*c]regex_t, noalias [*c]const wchar_t, c_int) c_int;
pub extern fn regwexec(noalias [*c]const
regex_t, noalias [*c]const wchar_t,
__nmatch: usize, noalias __pmatch:
[*c]regmatch_t, c_int) c_int;
pub extern fn regwncomp(noalias [*c]regex_t, noalias [*c]const wchar_t, __len: usize, c_int) c_int;
pub extern fn regwnexec(noalias [*c]const
regex_t, noalias [*c]const wchar_t,
__len: usize, __nmatch: usize, noalias
__pmatch: [*c]regmatch_t, c_int)
c_int;
pub const Range = struct_Range;
pub const struct_Range = extern struct {
    pat: [*c]u8,
    @"or": [*c]Range,
};
pub const PrimStack = struct_PrimStack;
pub const struct_PrimStack = extern struct {
    t: [*c]Prim,
    type: uint,
    i_state: uint,
    nxt: [*c]PrimStack,
    pub const move2free = __root.move2free;
};
pub const struct_Snapshot = extern struct {
    n: c_int,
    p: [*c]PrimStack,
};
pub const Snapshot = struct_Snapshot;
pub const Trans = struct_Trans;
pub const struct_Trans = extern struct {
    match: c_int,
    dest: c_int,
    cond: c_int,
    pat: [*c]u8,
    saveas: [*c]u8,
    recall: [*c]u8,
    @"or": [*c]Range,
    t: [*c]regex_t,
    nxt: [*c]Trans,
};
pub const State = struct_State;
pub const struct_State = extern struct {
    seq: c_int,
    accept: c_int,
    bindings: [*c][*c]Store,
    trans: [*c]Trans,
    nxt: [*c]State,
    pub const saveas = __root.saveas;
    pub const recall = __root.recall;
};
pub const List = struct_List;
pub const struct_List = extern struct {
    s: [*c]State,
    nxt: [*c]List,
};
pub const struct_ThreadLocal_te = extern struct {
    fullmatch: c_int,
    current: c_int,
    curstates: [3][*c]List,
    freelist: [*c]List,
    free_state: [*c]State,
    free_stored: [*c]Store,
    e_bindings: [*c]Store,
    prim_free: [*c]PrimStack,
    prim_stack: [*c]PrimStack,
    snap_pop: [*c][*c]Snapshot,
    snapshot: [*c][*c]Snapshot,
    tcur: [*c]Prim,
    q_now: [*c]Prim,
    t_matches: [*c]Match,
};
pub const ThreadLocal_te = struct_ThreadLocal_te;
pub extern var matches: [*c]Match;
pub extern var old_matches: [*c]Match;
pub extern var across_file_match: c_int;
pub extern var has_suppress_tags: c_int;
pub extern fn clear_bounds([*c]Prim) void;
pub const Nd_Stack = struct_Nd_Stack;
pub const struct_Node = extern struct {
    type: c_int,
    tok: [*c]u8,
    nxt: [*c]Node,
    succ: [*c]Nd_Stack,
    pub const mk_el = __root.mk_el;
    pub const strip_backslash = __root.strip_backslash;
    pub const push_node = __root.push_node;
    pub const clone_node = __root.clone_node;
    pub const el = __root.mk_el;
    pub const backslash = __root.strip_backslash;
    pub const node = __root.push_node;
};
pub const Node = struct_Node;
pub const struct_Nd_Stack = extern struct {
    seq: c_int,
    cloned: c_int,
    visited: c_int,
    n: [*c]Node,
    cond: c_int,
    lft: [*c]Nd_Stack,
    rgt: [*c]Nd_Stack,
    nxt: [*c]Nd_Stack,
    pend: [*c]Nd_Stack,
    pub const merge_constraint = __root.merge_constraint;
    pub const check_constraints = __root.check_constraints;
    pub const to_expand = __root.to_expand;
    pub const push = __root.push;
    pub const push_or = __root.push_or;
    pub const clear_visit = __root.clear_visit;
    pub const loop_back = __root.loop_back;
    pub const push_star = __root.push_star;
    pub const prep_transitions = __root.prep_transitions;
    pub const prep_state = __root.prep_state;
    pub const prep_initial = __root.prep_initial;
    pub const clone_nd_stack = __root.clone_nd_stack;
    pub const constraint = __root.merge_constraint;
    pub const expand = __root.to_expand;
    pub const @"or" = __root.push_or;
    pub const visit = __root.clear_visit;
    pub const back = __root.loop_back;
    pub const star = __root.push_star;
    pub const transitions = __root.prep_transitions;
    pub const state = __root.prep_state;
    pub const initial = __root.prep_initial;
    pub const stack = __root.clone_nd_stack;
};
pub const Op_Stack = struct_Op_Stack;
pub const struct_Op_Stack = extern struct {
    op: c_int,
    lst: [*c]Op_Stack,
};
pub const Rlst = struct_Rlst;
pub const struct_Rlst = extern struct {
    s: [*c]u8,
    trex: [*c]regex_t,
    nxt: [*c]Rlst,
};
pub const struct_Fnm = extern struct {
    s: [*c]u8,
    n: c_int,
};
pub const Fnm = struct_Fnm;
pub export var thrl: [*c]ThreadLocal_te = null;
pub export var constraints: [256][*c]Lextok = @import("std").mem.zeroes([256][*c]Lextok);
pub var Fcount: [*c]Fnm = null;
pub var nd_stack: [*c]Nd_Stack = null;
pub var expand_q: [*c]Nd_Stack = null;
pub var tokens: [*c]Node = null;
pub var rev_pol: [*c]Node = null;
pub var rev_end: [*c]Node = null;
pub var op_stack: [*c]Op_Stack = null;
pub var states: [*c]State = null;
pub var re_list: [*c]Rlst = null;
pub var SetName: [256]u8 = @import("std").mem.zeroes([256]u8);
pub var pattern_filter: [*c]u8 = null;
pub var nr_states: c_int = 0;
pub var nrtok: c_int = 1;
pub var opened: c_int = 0;
pub var closed: c_int = 0;
pub var Seq: c_int = 1;
pub var ncalls: c_int = 0;
pub var nerrors: c_int = 0;
pub var has_positions: c_int = 0;
pub var Topmode: c_int = 0;
pub var fi: c_int = 0;
pub fn reinit_te() callconv(.c) void {
    var i: c_int = undefined;
    _ = &i;
    var ix: c_int = undefined;
    _ = &ix;
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            {
                i = 0;
                while (i < @as(c_int, 3)) : (i += 1) {
                    free_list(i, ix);
                }
            }
            thrl[@bitCast(@as(isize, @intCast(ix)))].current = 0;
        }
    }
    nd_stack = null;
    expand_q = null;
    tokens = null;
    rev_pol = null;
    rev_end = null;
    op_stack = null;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            thrl[@bitCast(@as(isize, @intCast(i)))].q_now = null;
        }
    }
    states = null;
    nr_states = 0;
    nrtok = 1;
    Seq = 1;
    clr_matches(1);
    old_matches = matches;
    matches = null;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            thrl[@bitCast(@as(isize, @intCast(i)))].tcur = prim;
        }
    }
}
pub fn list_states(arg_tag: [*c]u8, arg_n: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_n >= 0);
    @import("std").debug.assert(arg_n < @as(c_int, 3));
    var tag = arg_tag;
    _ = &tag;
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    var c: [*c]List = undefined;
    _ = &c;
    var t: [*c]Trans = undefined;
    _ = &t;
    _ = printf("%s", tag);
    {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(n)))];
        while (c != null) : (c = c.*.nxt) {
            if (c.*.s != null) {
                {
                    t = c.*.s.*.trans;
                    while (t != null) : (t = t.*.nxt) {
                        _ =
        printf("%d->%d%s%s ", c.*.s.*.seq,
        t.*.dest, if (c.*.s.*.bindings[@bitCast(@as(isize,
        @intCast(ix)))] != null) @as([*c]u8,
        @constCast("*")) else @as([*c]u8,
        @constCast(" ")), if (c.*.s.*.accept
        != 0) @as([*c]u8, @constCast("+"))
        else @as([*c]u8, @constCast(" ")));
                        _ = printf("[m=%d, p=%s] ", t.*.match, t.*.pat);
                        if (t.*.nxt != null) {
                            _ = printf("\n%s", tag);
                        }
                    }
                }
                if (c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] != null) {
                    var bnd: [*c]Store = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                    _ = &bnd;
                    while (bnd != null) {
                        _ = printf("<%s::%s> ", bnd.*.name, bnd.*.text);
                        bnd = bnd.*.nxt;
                    }
                }
                if (c.*.nxt != null) {
                    _ = printf("\n%s", tag);
                }
            }
        }
    }
    _ = printf("\n");
}
pub fn te_error(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    _ = fprintf(__stderrp, "error: %s...\n", s);
    if (cobra_texpr != null) {
        stop_timer(0, 0, "te");
        @"noreturn"();
    }
    nerrors += 1;
}
pub fn te_regstart(arg_s: [*c]const u8, unusedcaller: c_int, ix: c_int) callconv(.c) [*c]regex_t {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var s = arg_s;
    _ = &s;
    _ = &unusedcaller;
    _ = &ix;
    const static_local_r = struct {
        var r: [*c]Rlst = null;
    };
    _ = &static_local_r;
    var n: c_int = undefined;
    _ = &n;
    var mylock: c_int = 0;
    _ = &mylock;
    if (!(have_lock(ix) != 0)) {
        do_lock(ix, 8);
        mylock = 1;
    }
    {
        static_local_r.r = re_list;
        while (static_local_r.r != null) : (static_local_r.r = static_local_r.r.*.nxt) {
            if (strcmp(static_local_r.r.*.s, s) == @as(c_int, 0)) {
                if (mylock != 0) {
                    do_unlock(ix, 8);
                }
                return static_local_r.r.*.trex;
            }
        }
    }
    static_local_r.r = @ptrCast(@alignCast(emalloc(@sizeOf(Rlst), 90)));
    static_local_r.r.*.trex = @ptrCast(@alignCast(emalloc(@sizeOf(regex_t), 90)));
    static_local_r.r.*.s = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 110)));
    _ = __strcpy_chk(static_local_r.r.*.s,
    s, __zibra_object_size(static_local_r.r.*.s,
    if (@as(c_int, 2) > @as(c_int, 1))
    @as(c_int, 1) else @as(c_int, 0)));
    n = regcomp(static_local_r.r.*.trex, s, @as(c_int, 4) | @as(c_int, 1));
    if (n != @as(c_int, 0)) {
        const static_local_ebuf = struct {
            var ebuf: [128]u8 = @import("std").mem.zeroes([128]u8);
        };
        _ = &static_local_ebuf;
        _ =
        regerror(n, static_local_r.r.*.trex,
        @ptrCast(@alignCast(&static_local_ebuf.ebuf)),
        @sizeOf(@TypeOf(static_local_ebuf.ebuf)));
        _ = fprintf(__stderrp, "error: regcomp on input '%s' returned: %d\n", s, n);
        if (mylock != 0) {
            do_unlock(ix, 8);
        }
        te_error(@ptrCast(@alignCast(&static_local_ebuf.ebuf)));
        return null;
    }
    static_local_r.r.*.nxt = re_list;
    re_list = static_local_r.r;
    if (mylock != 0) {
        do_unlock(ix, 8);
    }
    return static_local_r.r.*.trex;
}
pub fn te_regstop() callconv(.c) void {
    do_lock(0, 9);
    while (re_list != null) {
        regfree(re_list.*.trex);
        re_list = re_list.*.nxt;
    }
    do_unlock(0, 9);
}
pub fn show_transition(arg_fd: [*c]FILE,
arg_from: [*c]Nd_Stack, arg_to: [*c]Nd_Stack)
callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var from = arg_from;
    _ = &from;
    var to = arg_to;
    _ = &to;
    if (to != null) {
        if (((to.*.n != null) and
        (to.*.n.*.tok != null)) and (strlen(to.*.n.*.tok)
        == @as(usize, 0))) {
            show_transition(fd, from, to.*.n.*.succ);
        } else {
            _ = fprintf(fd, "\tN%d -> N%d;\n", from.*.seq, to.*.seq);
            show_state(fd, to);
        }
    } else {
        _ = fprintf(fd, "\tN%d -> accept;\n", from.*.seq);
    }
}
pub fn show_state(arg_fd: [*c]FILE, arg_now: [*c]Nd_Stack) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var now = arg_now;
    _ = &now;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "show_state".*;
    };
    _ = &static_local___func__;
    if (!(now != null) or ((now.*.visited & @as(c_int, 1)) != 0)) {
        return;
    }
    now.*.visited |= 1;
    if (now.*.n != null) {
        if (__builtin.expect(@as(c_long,
        @intFromBool(!(now.*.n.*.tok != null))),
        @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 282, "now->n->tok");
        } else _ = @as(c_int, 0);
        _ =
        fprintf(fd, "\tN%d [label=\"%s (%d)\" shape=box];\n",
        now.*.seq, now.*.n.*.tok, now.*.seq);
        show_transition(fd, now, now.*.n.*.succ);
    } else {
        if (__builtin.expect(@as(c_long,
        @intFromBool(!(now.*.lft != null))),
        @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 287, "now->lft");
        } else _ = @as(c_int, 0);
        _ = fprintf(fd, "\tN%d [label=\"choice (%d)\" shape=circle];\n", now.*.seq, now.*.seq);
        show_transition(fd, now, now.*.lft);
        show_transition(fd, now, now.*.rgt);
    }
}
pub fn merge_constraint(arg_from: [*c]Nd_Stack, arg_to: [*c]Nd_Stack) callconv(.c) c_int {
var __zibra_v10235_from: @TypeOf(arg_from) = undefined;
var __zibra_v10241_to: @TypeOf(arg_to) = undefined;
var __zibra_v10248_rv: c_int = undefined;
var __zibra_pc: usize = 34;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return check_constraints(__zibra_v10241_to);
},
2 => {
__zibra_v10241_to = __zibra_v10241_to.*.n.*.succ;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v10235_from.*.n.*.succ = __zibra_v10241_to.*.n.*.succ;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v10235_from.*.lft.*.cond = __zibra_v10235_from.*.cond;
__zibra_pc = 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (__zibra_v10235_from.*.lft != null) 4 else 2; continue :__zibra_machine;
},
6 => {
__zibra_v10235_from.*.rgt = __zibra_v10241_to.*.n.*.succ;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
_ = fprintf(__stderrp, "lft: %d, rgt: %d -- to: %d\n",
if (__zibra_v10235_from.*.lft !=
null) __zibra_v10235_from.*.lft.*.seq
else -@as(c_int, 1), if (__zibra_v10235_from.*.rgt
!= null) __zibra_v10235_from.*.rgt.*.seq
else -@as(c_int, 1), __zibra_v10241_to.*.seq);
__zibra_pc = 2; continue :__zibra_machine;
},
8 => {
_ = fprintf(__stderrp, "warning: state %d has no node " ++
"associated with it\n", __zibra_v10235_from.*.seq);
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if ((__zibra_v10235_from.*.rgt !=
null) and (__zibra_v10235_from.*.rgt.*.seq
== __zibra_v10241_to.*.seq)) 6 else
8; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (__zibra_v10235_from.*.n != null) 3 else 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = 2; continue :__zibra_machine;

},
12 => {
__zibra_pc = if (verbose == @as(c_int, 2)) 11 else 10; continue :__zibra_machine;
},
13 => {
_ = fprintf(__stderrp, "error: cannot handle the <%d> that follows '%s'\n",
__zibra_v10235_from.*.cond, if (__zibra_v10235_from.*.n
!= null) __zibra_v10235_from.*.n.*.tok
else @as([*c]u8, @constCast("?")));
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc = if (false) 13 else 12; continue :__zibra_machine;
},
15 => {
return 0;
},
16 => {
__zibra_v10235_from.*.cond = 0;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = fprintf(__stderrp, "error: undefined constraint %d %s %s\n",
__zibra_v10235_from.*.cond, if (__zibra_v10241_to.*.n.*.succ
!= null) @as([*c]u8, @constCast(""))
else @as([*c]u8, @constCast("(bad position for <n>)")),
if (__zibra_v10235_from.*.n != null)
@as([*c]u8, @constCast("")) else
@as([*c]u8, @constCast("(.*)")));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (!(__zibra_v10241_to.*.n.*.succ != null)) 14 else 17; continue :__zibra_machine;
},
19 => {
__zibra_pc =
if ((((__zibra_v10235_from.*.cond
< @as(c_int, 0)) or (__zibra_v10235_from.*.cond
> @as(c_int, 256))) or !(constraints
[@bitCast(@as(isize, @intCast(__zibra_v10235_from.*.cond)))]
!= null)) or !(__zibra_v10241_to.*.n.*.succ
!= null)) 18 else 12; continue :__zibra_machine;
},
20 => {
_ = printf("S%d -> S%d (-> S%d) :: %s -- attach " ++
"constraint <%d>\n", __zibra_v10235_from.*.seq,
__zibra_v10241_to.*.seq, if (__zibra_v10241_to.*.n.*.succ
!= null) __zibra_v10241_to.*.n.*.succ.*.seq
else -@as(c_int, 1), __zibra_v10241_to.*.n.*.tok,
__zibra_v10235_from.*.cond);
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_pc = if (verbose != 0) 20 else 19; continue :__zibra_machine;
},
22 => {
__zibra_v10235_from.*.cond =
atoi(__zibra_v10241_to.*.n.*.tok
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if ((@as(c_int, __zibra_v10241_to.*.n.*.tok.*)
== @as(c_int, '<')) and (isdigit((__zibra_v10241_to.*.n.*.tok
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
0)) 22 else 1; continue :__zibra_machine;
},
24 => {
return merge_constraint(__zibra_v10235_from, __zibra_v10241_to.*.n.*.succ);
},
25 => {
__zibra_pc =
if (strlen(__zibra_v10241_to.*.n.*.tok)
== @as(usize, 0)) 24 else 23; continue
:__zibra_machine;
},
26 => {
__zibra_pc =
if ((__zibra_v10241_to.*.n != null)
and (__zibra_v10241_to.*.n.*.tok
!= null)) 25 else 1; continue :__zibra_machine;
},
27 => {
return __zibra_v10248_rv;
},
28 => {
__zibra_pc = if (!(__zibra_v10241_to != null)) 27 else 26; continue :__zibra_machine;
},
29 => {
_ = &__zibra_v10248_rv;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v10248_rv = 1;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
_ = &__zibra_v10241_to;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v10241_to = arg_to;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
_ = &__zibra_v10235_from;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v10235_from = arg_from;
__zibra_pc = 33; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn check_constraints(arg_now: [*c]Nd_Stack) callconv(.c) c_int {
    var now = arg_now;
    _ = &now;
    var rv: c_int = 1;
    _ = &rv;
    if (!(now != null) or ((now.*.visited & @as(c_int, 8)) != 0)) {
        return rv;
    }
    now.*.visited |= 8;
    if (now.*.n != null) {
        rv = merge_constraint(now, now.*.n.*.succ);
    } else {
        rv =
        @intFromBool((merge_constraint(now,
        now.*.lft) != 0) and (merge_constraint(now,
        now.*.rgt) != 0));
    }
    return rv;
}
pub fn show_fsm() callconv(.c) void {
    var fd: [*c]FILE = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
    _ = &fd;
    if (!(fd != null)) {
        _ =
        fprintf(__stderrp, "cannot create '%s'\n",
        @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        return;
    }
    _ = fprintf(fd, "digraph re {\n");
    _ = fprintf(fd, "\tnode [margin=0 fontsize=8];\n");
    _ = fprintf(fd, "\tstart [shape=plaintext];\n");
    _ = fprintf(fd, "\taccept [shape=doublecircle label=\"accept (%d)\"];\n", Seq + @as(c_int, 1));
    _ = fprintf(fd, "\tstart -> N%d;\n", nd_stack.*.seq);
    show_state(fd, nd_stack);
    _ = fprintf(fd, "}\n");
    _ = fclose(fd);
    if ((preserve != 0) and !(json_format != 0)) {
        _ = printf("wrote '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
    }
    if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {
        perror(@ptrCast(@alignCast(&ShowDot)));
    }
}
pub fn to_expand(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if ((t != null) and !((t.*.visited & @as(c_int, 4)) != 0)) {
        t.*.pend = expand_q;
        expand_q = t;
    }
}
pub fn add_token(arg_s: [*c]u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var n: [*c]Node = undefined;
    _ = &n;
    if (false and (strcmp(s, "^") == @as(c_int, 0))) {
        te_error("invalid use of ^");
    }
    {
        n = tokens;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.type > @as(c_int, 513)) and (strcmp(n.*.tok, s) == @as(c_int, 0))) {
                return n.*.type;
            }
        }
    }
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Node), 91)));
    n.*.type = @as(c_int, 513) + (blk: {
        const ref = &nrtok;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    n.*.tok = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 91)));
    _ = __strcpy_chk(n.*.tok, s,
    __zibra_object_size(n.*.tok, if (@as(c_int,
    2) > @as(c_int, 1)) @as(c_int, 1)
    else @as(c_int, 0)));
    n.*.nxt = tokens;
    tokens = n;
    return n.*.type;
}
pub fn nnode(arg_op: c_int, arg_s: [*c]u8) callconv(.c) void {
    var op = arg_op;
    _ = &op;
    var s = arg_s;
    _ = &s;
    var t: [*c]Node = undefined;
    _ = &t;
    t = @ptrCast(@alignCast(emalloc(@sizeOf(Node), 92)));
    t.*.type = op;
    if (s != null) {
        t.*.tok = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 92)));
        _ =
        __strcpy_chk(t.*.tok, s, __zibra_object_size(t.*.tok,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
    }
    if (!(rev_end != null)) {
        rev_pol = blk: {
            const tmp = t;
            rev_end = tmp;
            break :blk tmp;
        };
    } else {
        rev_end.*.nxt = t;
        rev_end = t;
    }
}
pub fn emit_operator(arg_op: c_int) callconv(.c) void {
    var op = arg_op;
    _ = &op;
    nnode(op, null);
}
pub fn emit_operand(arg_n: c_int, arg_s: [*c]u8) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    nnode(n, s);
}
pub fn show_re() callconv(.c) void {
    var t: [*c]Node = undefined;
    _ = &t;
    {
        t = rev_pol;
        while (t != null) : (t = t.*.nxt) {
            if (t.*.tok != null) {
                _ = printf("%s ", t.*.tok);
            } else if (t.*.type != @as(c_int, 512)) {
                _ = printf("%c ", t.*.type);
            } else {
                _ = printf(". ");
            }
        }
    }
    _ = printf("\n");
}
pub fn higher_precedence(arg_a: c_int, arg_b: c_int) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    blk: {
        switch (a) {
            @as(c_int, '(') => {
                break :blk;
            },
            @as(c_int, ')') => {
                return 1;
            },
            @as(c_int, '*'), @as(c_int, '+'), @as(c_int, '?') => {
                return @intFromBool((b == @as(c_int, 512)) or (b == @as(c_int, '|')));
            },
            @as(c_int, 512) => {
                return @intFromBool(b == @as(c_int, '|'));
            },
            @as(c_int, '|') => {
                break :blk;
            },
            else => {
                te_error("cannot happen, precedence");
                break :blk;
            },
        }
    }
    return 0;
}
pub fn is_metasymbol(arg_b: u8) callconv(.c) c_int {
    var b = arg_b;
    _ = &b;
    blk: {
        switch (@as(c_int, b)) {
            @as(c_int, '('), @as(c_int,
        ')'), @as(c_int, '*'), @as(c_int,
        '+'), @as(c_int, '?'), @as(c_int,
        '|'), @as(c_int, '.') => {
                return 1;
            },
            else => {
                break :blk;
            },
        }
    }
    return 0;
}
pub fn new_operand(arg_s: [*c]u8) callconv(.c) [*c]u8 {
    var s = arg_s;
    _ = &s;
    var tmp: u8 = undefined;
    _ = &tmp;
    var b: [*c]u8 = s;
    _ = &b;
    if (@as(c_int, s.*) == @as(c_int, '.')) {
        b += 1;
    } else {
        if ((@as(c_int, b.*) == @as(c_int,
        '[')) or ((@as(c_int, b.*) == @as(c_int,
        '^')) and (@as(c_int, (b + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '['))))
        {
            while ((@as(c_int, b.*)
        != @as(c_int, ']')) and (@as(c_int,
        b.*) != @as(c_int, '\x00'))) {
                if (@as(c_int, b.*) == @as(c_int, '\\')) {
                    b += 1;
                }
                b += 1;
            }
            if (@as(c_int, b.*) == @as(c_int, '\x00')) {
                te_error("missing ]");
            }
            b += 1;
        } else while (((@as(c_int,
        b.*) != @as(c_int, '\x00')) and (@as(c_int,
        b.*) != @as(c_int, ' '))) and (@as(c_int,
        b.*) != @as(c_int, '\t'))) {
            if (!(is_metasymbol(b.*) != 0)) {
                if (@as(c_int, b.*) == @as(c_int, '\\')) {
                    b += 1;
                }
                b += 1;
            } else {
                break;
            }
        }
    }
    tmp = b.*;
    b.* = '\x00';
    emit_operand(add_token(s), s);
    b.* = tmp;
    return blk: {
        const ref = &b;
        ref.* -= 1;
        break :blk ref.*;
    };
}
pub fn new_operator(arg_s: c_int) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "new_operator".*;
    };
    _ = &static_local___func__;
    var e: [*c]Op_Stack = undefined;
    _ = &e;
    if (s == @as(c_int, ')')) {
        while ((op_stack != null) and (op_stack.*.op != @as(c_int, '('))) {
            emit_operator(op_stack.*.op);
            op_stack = op_stack.*.lst;
        }
        if (op_stack != null) {
            if (__builtin.expect(@as(c_long,
        @intFromBool(!(op_stack.*.op == @as(c_int,
        '(')))), @as(c_long, 0)) != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 588, "op_stack->op == '('");
            } else _ = @as(c_int, 0);
            op_stack = op_stack.*.lst;
        }
    } else {
        e = @ptrCast(@alignCast(emalloc(@sizeOf(Op_Stack), 93)));
        e.*.op = s;
        while ((op_stack != null) and (higher_precedence(op_stack.*.op, s) != 0)) {
            emit_operator(op_stack.*.op);
            op_stack = op_stack.*.lst;
        }
        if (!(op_stack != null)) {
            op_stack = e;
        } else {
            e.*.lst = op_stack;
            op_stack = e;
        }
    }
}
pub fn soe(arg_s: [*c]u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    s += 1;
    while ((@as(c_int, s.*) == @as(c_int, ' ')) or (@as(c_int, s.*) == @as(c_int, '\t'))) {
        s += 1;
    }
    return @intFromBool(!((((((@as(c_int,
    s.*) == @as(c_int, '\x00')) or (@as(c_int,
    s.*) == @as(c_int, '*'))) or (@as(c_int,
    s.*) == @as(c_int, '+'))) or (@as(c_int,
    s.*) == @as(c_int, '?'))) or (@as(c_int,
    s.*) == @as(c_int, '|'))) or (@as(c_int,
    s.*) == @as(c_int, ')'))));
}
pub fn reverse_polish(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
        blk: {
            switch (@as(c_int, s.*)) {
                @as(c_int, '('), @as(c_int, '|') => {
                    new_operator(s.*);
                    break :blk;
                },
                @as(c_int, '*') => {
                    while (@as(c_int,
        (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '*')) {
                        s += 1;
                    }
                    new_operator(s.*);
                    if (soe(s) != 0) {
                        new_operator(512);
                    }
                    break :blk;
                },
                @as(c_int, '+'), @as(c_int, '?'), @as(c_int, ')') => {
                    new_operator(s.*);
                    if (soe(s) != 0) {
                        new_operator(512);
                    }
                    break :blk;
                },
                @as(c_int, ' '), @as(c_int, '\t') => {
                    break :blk;
                },
                else => {
                    s = new_operand(s);
                    if (soe(s) != 0) {
                        new_operator(512);
                    }
                    break :blk;
                },
            }
        }
    }
    while (op_stack != null) {
        emit_operator(op_stack.*.op);
        op_stack = op_stack.*.lst;
    }
}
pub fn mk_el(arg_n: [*c]Node, arg_caller: [*c]u8) callconv(.c) [*c]Nd_Stack {
    var n = arg_n;
    _ = &n;
    var caller = arg_caller;
    _ = &caller;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    t = @ptrCast(@alignCast(emalloc(@sizeOf(Nd_Stack), 94)));
    t.*.seq = blk: {
        const ref = &Seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    };
    t.*.n = n;
    if (verbose > @as(c_int, 1)) {
        _ =
        printf("---mk_el %d -- tok '%s' typ %d (%s)\n",
        t.*.seq, if (t.*.n != null) t.*.n.*.tok
        else @as([*c]u8, @constCast("---")),
        if (t.*.n != null) t.*.n.*.type else
        @as(c_int, 0), caller);
    }
    return blk: { const __zibra_post = t;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn push(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    t.*.nxt = nd_stack;
    nd_stack = t;
    if (verbose > @as(c_int, 1)) {
        _ =
        printf("\tpush (%s)\t<seq %d succ %d, r %d, l %d>\n",
        if (t.*.n != null) t.*.n.*.tok else
        @as([*c]u8, @constCast("---")), t.*.seq,
        if ((t.*.n != null) and (t.*.n.*.succ
        != null)) t.*.n.*.succ.*.seq else
        @as(c_int, 0), if (t.*.rgt != null)
        t.*.rgt.*.seq else @as(c_int, 0),
        if (t.*.lft != null) t.*.lft.*.seq
        else @as(c_int, 0));
    }
}
pub fn strip_backslash(arg_n: [*c]Node) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var q: [*c]u8 = undefined;
    _ = &q;
    var p: [*c]u8 = n.*.tok;
    _ = &p;
    if (@as(c_int, p.*) != @as(c_int, '/')) while (p != null) {
        q = blk: {
            const ref = &p;
            ref.* += 1;
            break :blk ref.*;
        };
        if ((@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(q, "\\+");
            p = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) or (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(q, "\\*");
            p = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null))) {
            _ =
        __strcpy_chk(p, p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1))))), __zibra_object_size(p,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        }
    };
}
pub fn push_node(arg_n: [*c]Node) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    strip_backslash(n);
    t = mk_el(n, @as([*c]u8, @constCast("push_node")));
    push(t);
}
pub fn pop() callconv(.c) [*c]Nd_Stack {
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    if (!(nd_stack != null)) {
        te_error("cannot happen, nd_stack (did you forget to escape meta-symbols?)");
    }
    t = nd_stack;
    nd_stack = nd_stack.*.nxt;
    t.*.nxt = null;
    if ((verbose > @as(c_int, 1)) and (t.*.n != null)) {
        _ =
        printf("\tpop (%s) <seq %d succ %d>\n",
        t.*.n.*.tok, t.*.seq, if (t.*.n.*.succ
        != null) t.*.n.*.succ.*.seq else
        @as(c_int, 0));
    }
    return t;
}
pub fn push_or(arg_a: [*c]Nd_Stack, arg_b: [*c]Nd_Stack) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    t = mk_el(null, @as([*c]u8, @constCast("push_or")));
    t.*.lft = a;
    t.*.rgt = b;
    push(t);
}
pub fn clear_visit(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if (t != null) {
        if (verbose > @as(c_int, 1)) {
            _ = printf("---clear-visit %d\n", t.*.seq);
        }
        t.*.visited = 0;
        clear_visit(t.*.lft);
        clear_visit(t.*.rgt);
    }
}
pub fn loop_back(arg_a: [*c]Nd_Stack, arg_t: [*c]Nd_Stack, arg_caller: c_int) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var t = arg_t;
    _ = &t;
    var caller = arg_caller;
    _ = &caller;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "loop_back".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(a)))
    != @as(?*anyopaque, null)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 803, "a != NULL");
    } else _ = @as(c_int, 0);
    if (verbose > @as(c_int, 1)) {
        _ = printf("---connect %d '%s' (succ %d) -> %d " ++
        "(succ %d) <caller %d>\n",
        a.*.seq, if (a.*.n != null) a.*.n.*.tok
        else @as([*c]u8, @constCast("")),
        if ((a.*.n != null) and (a.*.n.*.succ
        != null)) a.*.n.*.succ.*.seq else
        @as(c_int, 0), if (t != null) t.*.seq
        else @as(c_int, 0), if ((t.*.n !=
        null) and (t.*.n.*.succ != null))
        t.*.n.*.succ.*.seq else @as(c_int,
        0), caller);
    }
    if ((a.*.visited & @as(c_int, 2)) != 0) {
        if (verbose > @as(c_int, 1)) {
            _ = printf("!\t%d previously visited!\n", a.*.seq);
        }
        return;
    }
    a.*.visited |= 2;
    if (a.*.n != null) {
        if (!(a.*.n.*.succ != null)) {
            a.*.n.*.succ = t;
            if (verbose > @as(c_int, 1)) {
                _ = printf("=\t%d successor is now %d\n", a.*.seq, t.*.seq);
            }
        } else {
            var z: c_int = a.*.seq;
            _ = &z;
            if (verbose > @as(c_int, 1)) {
                _ = printf(">\t%d has successor %d, find tail\n", z, a.*.n.*.succ.*.seq);
            }
            var cntr: c_int = 0;
            _ = &cntr;
            while (((a != null) and ((a.*.rgt != null) or (a.*.n != null))) and ((blk: {
                const ref = &cntr;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }) < @as(c_int, 100))) {
                if (a.*.rgt != null) {
                    a = a.*.rgt;
                } else if ((a.*.n != null) and (a.*.n.*.succ != null)) {
                    a = a.*.n.*.succ;
                } else if (a.*.n != null) {
                    if (a.*.seq != t.*.seq) {
                        a.*.n.*.succ = t;
                    }
                    return;
                } else if (a.*.seq == z) {
                    _ = fprintf(__stderrp, "error: loopback cycle on S%d\n", z);
                    return;
                }
            }
            if (!(a != null) or (cntr >= @as(c_int, 100))) {
                _ = fprintf(__stderrp, "error: cannot find end of chain, fsm " ++
        "incomplete (%d)\n", cntr);
                return;
            }
        }
    } else {
        if (__builtin.expect(@as(c_long,
        @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(a.*.lft)))
        != @as(?*anyopaque, null)))), @as(c_long,
        0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 861, "a->lft != NULL");
        } else _ = @as(c_int, 0);
        if (verbose > @as(c_int, 1)) {
            _ = printf("Cnode -- loopback lft\n");
        }
        loop_back(a.*.lft, t, 2);
        if (verbose > @as(c_int, 1)) {
            _ = printf("Cnode -- return from loopback lft\n");
        }
        if (!(a.*.rgt != null)) {
            a.*.rgt = t;
            if (verbose > @as(c_int, 1)) {
                _ =
        printf("Cnode\t-- %d attached to rgt of %d\n",
        if (t != null) t.*.seq else -@as(c_int,
        1), a.*.seq);
            }
        } else {
            if (a.*.rgt.*.seq == t.*.seq) {
                if (verbose > @as(c_int, 1)) {
                    _ = printf("Cnode -- %d rgt already set correctly to %d\n", a.*.seq, t.*.seq);
                }
                return;
            }
            if (verbose > @as(c_int, 1)) {
                _ = printf("Cnode -- loopback rgt\n");
            }
            if (verbose > @as(c_int, 1)) {
                _ = printf("Cnode\t-- %d rgt already set to %d, " ++
        "loopback rgt (wanted %d %p)\n",
        a.*.seq, a.*.rgt.*.seq, t.*.seq,
        @as(?*anyopaque, @ptrCast(@alignCast(a.*.rgt.*.pend))));
            }
            loop_back(a.*.rgt, t, 3);
            if (verbose > @as(c_int, 1)) {
                _ = printf("Cnode -- return from loopback rgt\n");
            }
            if (verbose > @as(c_int, 1)) {
                _ = printf("\tCnode -- return from loopback rgt\n");
            }
        }
    }
}
pub fn push_star(arg_a: [*c]Nd_Stack) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    clear_visit(a);
    t = mk_el(null, @as([*c]u8, @constCast("push_star")));
    loop_back(a, t, 4);
    t.*.lft = a;
    t.*.rgt = null;
    push(t);
}
pub fn epsilon() callconv(.c) [*c]Nd_Stack {
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    t = mk_el(@ptrCast(@alignCast(emalloc(@sizeOf(Node), 95))), @as([*c]u8, @constCast("epsilon")));
    t.*.n.*.type = add_token(@as([*c]u8, @constCast("epsilon")));
    t.*.n.*.tok = @as([*c]u8, @constCast(""));
    return blk: { const __zibra_post = t;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn prep_transitions(arg_t: [*c]Nd_Stack, arg_src: c_int, arg_special: c_int) callconv(.c) void {
var __zibra_v13465_t: @TypeOf(arg_t) = undefined;
var __zibra_v13471_src: @TypeOf(arg_src) = undefined;
var __zibra_v13477_special: @TypeOf(arg_special) = undefined;
var __zibra_v13485_s: [*c]u8 = undefined;
var __zibra_v13492_dst: c_int = undefined;
var __zibra_v13499_match: c_int = undefined;
var __zibra_pc: usize = 42;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
to_expand(__zibra_v13465_t.*.n.*.succ);
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
mk_trans(__zibra_v13471_src, 1, null, __zibra_v13492_dst, __zibra_v13465_t.*.cond);
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
mk_trans(__zibra_v13471_src, __zibra_v13499_match,
__zibra_v13485_s, __zibra_v13492_dst,
__zibra_v13465_t.*.cond);
__zibra_pc = 1; continue :__zibra_machine;
},
4 => {
__zibra_pc =
if (strcmp(__zibra_v13485_s, ".")
== @as(c_int, 0)) 2 else 3; continue
:__zibra_machine;
},
5 => {
__zibra_v13492_dst = __zibra_v13477_special;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc = if (__zibra_v13477_special != 0) 5 else 4; continue :__zibra_machine;
},
7 => {
__zibra_v13492_dst =
if (__zibra_v13465_t.*.n.*.succ !=
null) __zibra_v13465_t.*.n.*.succ.*.seq
else Seq + @as(c_int, 1);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v13485_s += 1;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if ((@as(c_int, __zibra_v13485_s.*)
== @as(c_int, '\\')) and (@as(c_int,
(__zibra_v13485_s + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
@as(c_int, '"'))) 8 else 7; continue
:__zibra_machine;
},
10 => {
te_error("cannot negate '.'");
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v13499_match = 0;
__zibra_pc = 9; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if (@as(c_int, __zibra_v13485_s.*)
== @as(c_int, '.')) 10 else 11; continue
:__zibra_machine;
},
13 => {
__zibra_v13485_s += 1;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if (@as(c_int, __zibra_v13485_s.*)
== @as(c_int, '^')) 13 else 9; continue
:__zibra_machine;
},
15 => {
@"noreturn"();
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
memusage();
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = fprintf(__stderrp, "cobra: bad expression\n");
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (!(__zibra_v13485_s != null)) 17 else 14; continue :__zibra_machine;
},
19 => {
__zibra_v13485_s = __zibra_v13465_t.*.n.*.tok;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = 30; continue :__zibra_machine;

},
21 => {
__zibra_v13465_t = __zibra_v13465_t.*.rgt;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
mk_trans(__zibra_v13471_src, 0, null, Seq + @as(c_int, 1), __zibra_v13465_t.*.cond);
__zibra_pc = 0; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (__zibra_v13465_t.*.rgt != null) 21 else 22; continue :__zibra_machine;
},
24 => {
__zibra_v13477_special = 0;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
prep_transitions(__zibra_v13465_t.*.lft, __zibra_v13471_src, __zibra_v13477_special);
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v13477_special = __zibra_v13471_src;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = printf("Cnode Pair S%d S%d\n", __zibra_v13465_t.*.seq, __zibra_v13465_t.*.lft.*.seq);
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_pc = if (verbose > @as(c_int, 1)) 27 else 26; continue :__zibra_machine;
},
29 => {
__zibra_pc =
if ((__zibra_v13465_t.*.lft != null)
and (__zibra_v13465_t.*.lft.*.lft
!= null)) 28 else 25; continue :__zibra_machine;
},
30 => {
__zibra_pc = if (__zibra_v13465_t.*.n != null) 19 else 29; continue :__zibra_machine;
},
31 => {
_ = &__zibra_v13499_match;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v13499_match = 1;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
_ = &__zibra_v13492_dst;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v13492_dst = undefined;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
_ = &__zibra_v13485_s;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v13485_s = undefined;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
_ = &__zibra_v13477_special;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_v13477_special = arg_special;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = &__zibra_v13471_src;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v13471_src = arg_src;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
_ = &__zibra_v13465_t;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v13465_t = arg_t;
__zibra_pc = 41; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn prep_state(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "prep_state".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long, @intFromBool(!(t != null))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_te.c", 994, "t");
    } else _ = @as(c_int, 0);
    if ((t.*.visited & @as(c_int, 4)) != 0) {
        return;
    }
    t.*.visited |= 4;
    prep_transitions(t, t.*.seq, 0);
}
pub fn prep_initial(arg_t: [*c]Nd_Stack, arg_into: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into < @as(c_int, 3));
    var t = arg_t;
    _ = &t;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "prep_initial".*;
    };
    _ = &static_local___func__;
    var idone: c_int = 0;
    _ = &idone;
    if (__builtin.expect(@as(c_long, @intFromBool(!!(t.*.n != null))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1006, "!t->n");
    } else _ = @as(c_int, 0);
    if (t.*.lft.*.n != null) {
        mk_active(null, null, t.*.seq, t.*.seq, into, ix);
        idone += 1;
    } else {
        prep_initial(t.*.lft, into, ix);
    }
    if (t.*.rgt != null) {
        if (t.*.rgt.*.n != null) {
            if (!(idone != 0)) {
                mk_active(null, null, t.*.seq, t.*.seq, into, ix);
            }
        } else {
            prep_initial(t.*.rgt, into, ix);
        }
    } else {
        mk_active(null, null, Seq + @as(c_int, 1), Seq + @as(c_int, 1), into, ix);
    }
}
pub fn clone_node(arg_t: [*c]Node) callconv(.c) [*c]Node {
    var t = arg_t;
    _ = &t;
    var e: [*c]Node = undefined;
    _ = &e;
    if (!(t != null)) {
        return null;
    }
    e = @ptrCast(@alignCast(emalloc(@sizeOf(Node), 96)));
    e.*.type = t.*.type;
    e.*.tok = t.*.tok;
    e.*.succ = clone_nd_stack(t.*.succ);
    return e;
}
pub fn clone_nd_stack(arg_t: [*c]Nd_Stack) callconv(.c) [*c]Nd_Stack {
    var t = arg_t;
    _ = &t;
    var n: [*c]Nd_Stack = undefined;
    _ = &n;
    if (!(t != null)) {
        return null;
    }
    if (verbose != 0) {
        _ = printf("---clone stack (creating seq %d)\n", Seq);
    }
    if (t.*.cloned != 0) {
        return t;
    }
    t.*.cloned += 1;
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Nd_Stack), 97)));
    n.*.seq = blk: {
        const ref = &Seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    };
    n.*.n = clone_node(t.*.n);
    n.*.lft = clone_nd_stack(t.*.lft);
    n.*.rgt = clone_nd_stack(t.*.rgt);
    return n;
}
pub fn thompson(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var re: [*c]Node = undefined;
    _ = &re;
    var re_nxt: [*c]Node = undefined;
    _ = &re_nxt;
    var a: [*c]Nd_Stack = undefined;
    _ = &a;
    var b: [*c]Nd_Stack = undefined;
    _ = &b;
    reverse_polish(s);
    if (verbose > @as(c_int, 2)) {
        show_re();
        return;
    }
    {
        re = rev_pol;
        while (re != null) : (re = re_nxt) {
            re_nxt = re.*.nxt;
            re.*.nxt = null;
            if (verbose > @as(c_int, 1)) {
                blk: {
                    switch (re.*.type) {
                        @as(c_int, '*'), @as(c_int, '+'), @as(c_int, '?'), @as(c_int, '|') => {
                            _ = printf("<'%c'>\n", re.*.type);
                            break :blk;
                        },
                        @as(c_int, 512) => {
                            _ = printf("<'CONCAT'>\n");
                            break :blk;
                        },
                        else => {
                            break :blk;
                        },
                    }
                }
            }
            blk: {
                switch (re.*.type) {
                    @as(c_int, '|') => {
                        a = pop();
                        b = pop();
                        push_or(a, b);
                        break :blk;
                    },
                    @as(c_int, '*') => {
                        a = pop();
                        push_star(a);
                        break :blk;
                    },
                    @as(c_int, '+') => {
                        a = pop();
                        b = clone_nd_stack(a);
                        push_star(b);
                        b = pop();
                        clear_visit(a);
                        loop_back(a, b, 5);
                        push(a);
                        break :blk;
                    },
                    @as(c_int, '?') => {
                        a = pop();
                        push_or(a, epsilon());
                        break :blk;
                    },
                    @as(c_int, 512) => {
                        a = pop();
                        b = pop();
                        clear_visit(b);
                        loop_back(b, a, 6);
                        push(b);
                        break :blk;
                    },
                    else => {
                        push_node(re);
                        break :blk;
                    },
                }
            }
        }
    }
}
pub fn mk_fsa() callconv(.c) void {
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "mk_fsa".*;
    };
    _ = &static_local___func__;
    var p: [*c]Nd_Stack = undefined;
    _ = &p;
    var cnt: c_int = 0;
    _ = &cnt;
    var ix: c_int = undefined;
    _ = &ix;
    mk_states(Seq + @as(c_int, 1));
    to_expand(nd_stack);
    while (expand_q != null) {
        p = expand_q;
        if (((p.*.pend != null) and
        (p.*.seq == p.*.pend.*.seq)) and
        (p.*.pend.*.visited == @as(c_int,
        4))) {
            expand_q = null;
            if (verbose != 0) {
                _ = printf("===>glitch in the matrix S%d\n", p.*.seq);
            }
            p.*.pend.*.visited &= ~@as(c_int, 4);
            prep_state(p.*.pend);
            break;
        }
        expand_q = p.*.pend;
        prep_state(p);
        cnt += 1;
        if (__builtin.expect(@as(c_long,
        @intFromBool(!(cnt < @as(c_int, 10000)))),
        @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1160, "cnt < 10000");
        } else _ = @as(c_int, 0);
    }
    if (nd_stack.*.n != null) {
        {
            ix = 0;
            while (ix < Ncore) : (ix += 1) {
                mk_active(null, null, 1, 1, 0, ix);
            }
        }
    } else {
        {
            ix = 0;
            while (ix < Ncore) : (ix += 1) {
                prep_initial(nd_stack, 0, ix);
            }
        }
    }
}
pub fn mk_states(arg_nr: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_nr > 0);
    @import("std").debug.assert(arg_nr == Seq + @as(c_int, 1));
    var nr = arg_nr;
    _ = &nr;
    var i: c_int = undefined;
    _ = &i;
    var ix: c_int = undefined;
    _ = &ix;
    nr_states = nr;
    states =
    @ptrCast(@alignCast(emalloc(@sizeOf(State)
    *% @as(c_ulong, @bitCast(@as(c_long,
    nr + @as(c_int, 1)))), 98)));
    states[@bitCast(@as(isize, @intCast(nr)))].accept = 1;
    {
        i = 0;
        while (i <= nr) : (i += 1) {
            states[@bitCast(@as(isize, @intCast(i)))].seq = i;
            states[@bitCast(@as(isize,
        @intCast(i)))].bindings = @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf([*c]Store), 98)));
        }
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot = @ptrCast(@alignCast(emalloc(@sizeOf(
        [*c]Snapshot) *% @as(c_ulong, @bitCast(@as(c_long,
        nr + @as(c_int, 1)))), 98)));
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snap_pop = @ptrCast(@alignCast(emalloc(@sizeOf(
        [*c]Snapshot) *% @as(c_ulong, @bitCast(@as(c_long,
        nr + @as(c_int, 1)))), 98)));
            {
                i = 0;
                while (i < (nr + @as(c_int, 1))) : (i += 1) {
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(i)))] = @ptrCast(@alignCast(emalloc(@sizeOf(Snapshot),
        98)));
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snap_pop[@bitCast(@as(isize,
        @intCast(i)))] = @ptrCast(@alignCast(emalloc(@sizeOf(Snapshot),
        98)));
                }
            }
        }
    }
}
pub fn copy_snapshot(arg_from: c_int, arg_into: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_from >= 0);
    @import("std").debug.assert(arg_from <= Seq + @as(c_int, 1));
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into <= Seq + @as(c_int, 1));
    var from = arg_from;
    _ = &from;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [13:0]u8 = "copy_snapshot".*;
    };
    _ = &static_local___func__;
    if (from == into) {
        return;
    }
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((from >= @as(c_int,
    0)) and (from <= (Seq + @as(c_int,
    1)))))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1202, "from >= 0 && from <= Seq+1");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((into >= @as(c_int,
    0)) and (into <= (Seq + @as(c_int,
    1)))))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1203, "into >= 0 && into <= Seq+1");
    } else _ = @as(c_int, 0);
    _ = __memcpy_chk(@ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snapshot
    [@bitCast(@as(isize, @intCast(into)))])),
    @ptrCast(@alignCast(thrl[@bitCast(@as(isize,
    @intCast(ix)))].snapshot[@bitCast(@as(isize,
    @intCast(from)))])), @sizeOf(Snapshot),
    __zibra_object_size(thrl[@bitCast(@as(isize,
    @intCast(ix)))].snapshot[@bitCast(@as(isize,
    @intCast(into)))], 0));
}
pub fn new_range(arg_s: [*c]u8, arg_r: [*c]Range) callconv(.c) [*c]Range {
    var s = arg_s;
    _ = &s;
    var r = arg_r;
    _ = &r;
    var n: [*c]Range = undefined;
    _ = &n;
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Range), 99)));
    n.*.pat = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 99)));
    _ = __strcpy_chk(n.*.pat, s,
    __zibra_object_size(n.*.pat, if (@as(c_int,
    2) > @as(c_int, 1)) @as(c_int, 1)
    else @as(c_int, 0)));
    n.*.@"or" = r;
    {
        var q: [*c]u8 = s;
        _ = &q;
        while (@as(c_int, q.*) != @as(c_int, '\x00')) {
            if (((@as(c_int, q.*)
        == @as(c_int, ':')) and (isalpha(@as(uchar,
        (q - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) !=
        0)) and ((isalpha(@as(uchar, (q +
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*)) != 0) or (@as(c_int,
        (q + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '@')))) {
                _ = fprintf(__stderrp, "error: cannot use bound var defs inside a [ ... ] range\n");
                nerrors += 1;
            }
            q += 1;
        }
    }
    return blk: { const __zibra_post = n;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn range(arg_s: [*c]u8) callconv(.c) [*c]Range {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "range".*;
    };
    _ = &static_local___func__;
    var r: [*c]Range = null;
    _ = &r;
    var a: [*c]u8 = undefined;
    _ = &a;
    var b: [*c]u8 = undefined;
    _ = &b;
    var c: u8 = undefined;
    _ = &c;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(@as(c_int, s.*) ==
    @as(c_int, '[')))), @as(c_long, 0))
    != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1242, "*s == '['");
    } else _ = @as(c_int, 0);
    {
        b = s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        while (true) : (b += 1) {
            while ((@as(c_int, b.*) == @as(c_int, ' ')) or (@as(c_int, b.*) == @as(c_int, '\t'))) {
                b += 1;
            }
            a = b;
            while ((((@as(c_int,
        b.*) != @as(c_int, ' ')) and (@as(c_int,
        b.*) != @as(c_int, '\t'))) and (@as(c_int,
        b.*) != @as(c_int, ']'))) and (@as(c_int,
        b.*) != @as(c_int, '\x00'))) {
                b += 1;
            }
            if (b > a) {
                c = b.*;
                b.* = '\x00';
                r = new_range(a, r);
                (blk: {
                    const ref = &b;
                    const tmp = ref.*;
                    ref.* -= 1;
                    break :blk tmp;
                }).* = c;
            } else {
                break;
            }
        }
    }
    return r;
}
pub fn mk_trans(arg_src: c_int, arg_match:
c_int, arg_pat: [*c]u8, arg_dest:
c_int, arg_cond: c_int) callconv(.c)
void {
    @import("std").debug.assert(arg_src >= 0);
    @import("std").debug.assert(arg_src < nr_states);
    var src = arg_src;
    _ = &src;
    var match = arg_match;
    _ = &match;
    var pat = arg_pat;
    _ = &pat;
    var dest = arg_dest;
    _ = &dest;
    var cond = arg_cond;
    _ = &cond;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "mk_trans".*;
    };
    _ = &static_local___func__;
    var t: [*c]Trans = undefined;
    _ = &t;
    var b: [*c]u8 = undefined;
    _ = &b;
    var g: [*c]u8 = undefined;
    _ = &g;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((src >= @as(c_int,
    0)) and (src < nr_states)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1272, "src >= 0 && src < nr_states");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(states)))
    != @as(?*anyopaque, null)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1273, "states != NULL");
    } else _ = @as(c_int, 0);
    t = @ptrCast(@alignCast(emalloc(@sizeOf(Trans), 100)));
    if (((pat != null) and (@as(c_int,
    pat.*) != @as(c_int, '['))) and (@as(?*anyopaque,
    @ptrCast(@alignCast(blk: {
        const tmp = strchr(pat, ':');
        b = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null))) {
        if ((b > pat) and (@as(c_int,
        (b - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\\'))) {
            var n: c_int = @bitCast(@as(c_uint, @truncate(strlen(pat) +% @as(usize, 1))));
            _ = &n;
            g =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, n))) *% @sizeOf(u8),
        101)));
            (b - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = '\x00';
            _ =
        __strncpy_chk(g, pat, @bitCast(@as(c_long,
        n)), __zibra_object_size(g, if (@as(c_int,
        2) > @as(c_int, 1)) @as(c_int, 1)
        else @as(c_int, 0)));
            _ =
        __strncat_chk(g, b, @bitCast(@as(c_long,
        n)), __zibra_object_size(g, if (@as(c_int,
        2) > @as(c_int, 1)) @as(c_int, 1)
        else @as(c_int, 0)));
            pat = g;
        } else if (@as(c_int, (b
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '\x00')) {
            if (b == pat) {
                pat = b + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
                t.*.recall = pat;
            } else {
                (blk: {
                    const ref = &b;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).* = '\x00';
                t.*.saveas = pat;
                pat = b;
            }
        }
    }
    if (((pat != null) and (@as(c_int,
    pat.*) == @as(c_int, '/'))) and (strlen(pat)
    > @as(usize, 1))) {
        t.*.t = te_regstart(pat + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), 1, 0);
        if (!(t.*.t != null)) {
            return;
        }
    }
    if ((pat != @as([*c]u8, @ptrFromInt(@as(usize,
    @intCast(@as(c_int, 0)))))) and (strcmp(pat,
    "|\\|") == @as(c_int, 0))) {
        _ =
        __strcpy_chk(pat, "||", __zibra_object_size(pat,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
    }
    t.*.cond = cond;
    t.*.match = match;
    t.*.pat = pat;
    t.*.dest = dest;
    t.*.nxt = states[@bitCast(@as(isize, @intCast(src)))].trans;
    states[@bitCast(@as(isize, @intCast(src)))].trans = t;
    if ((pat != null) and (@as(c_int, pat.*) == @as(c_int, '['))) {
        t.*.@"or" = range(pat);
    }
    if (verbose > @as(c_int, 1)) {
        _ =
        printf("N%d - %s%s -> N%d;\n", src,
        if (match != 0) @as([*c]u8, @constCast(""))
        else @as([*c]u8, @constCast("!")),
        if (pat != null) pat else @as([*c]u8,
        @constCast("-nil-")), dest);
    }
}
pub fn get_store(arg_n: [*c]Store, arg_ix: c_int) callconv(.c) [*c]Store {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    var b: [*c]Store = undefined;
    _ = &b;
    if (thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored != null) {
        b = thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored;
        thrl[@bitCast(@as(isize,
        @intCast(ix)))].free_stored = thrl
        [@bitCast(@as(isize, @intCast(ix)))].free_stored.*.nxt;
        b.*.bdef = null;
        b.*.ref = null;
        b.*.aref = null;
    } else {
        b =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(Store),
        102) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(Store),
        ix, 102))))));
    }
    if (n != null) {
        b.*.name = n.*.name;
        b.*.text = n.*.text;
        b.*.bdef = n.*.bdef;
        b.*.ref = n.*.ref;
        b.*.aref = n.*.aref;
    }
    return blk: { const __zibra_post = b;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub export fn bound_prim(arg_s: [*c]const u8, arg_ix: c_int) [*c]Prim {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "bound_prim".*;
    };
    _ = &static_local___func__;
    var b: [*c]Store = undefined;
    _ = &b;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((ix >= @as(c_int,
    0)) and (ix < Ncore)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1361, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (thrl != null) {
        b = thrl[@bitCast(@as(isize, @intCast(ix)))].e_bindings;
        while (b != null) : (b = b.*.nxt) {
            if (strcmp(s, b.*.name) == @as(c_int, 0)) {
                return b.*.bdef;
            }
        }
    }
    return null;
}
pub export fn bound_text(arg_s: [*c]const u8, arg_ix: c_int) [*c]u8 {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "bound_text".*;
    };
    _ = &static_local___func__;
    var b: [*c]Store = undefined;
    _ = &b;
    if (__builtin.expect(@as(c_long, @intFromBool(!(thrl != null))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1374, "thrl");
    } else _ = @as(c_int, 0);
    {
        b = thrl[@bitCast(@as(isize, @intCast(ix)))].e_bindings;
        while (b != null) : (b = b.*.nxt) {
            if (strcmp(s, b.*.name) == @as(c_int, 0)) {
                return b.*.text;
            }
        }
    }
    return @as([*c]u8, @constCast(""));
}
pub fn leave_state(arg_src: c_int, arg_into: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into < @as(c_int, 3));
    var src = arg_src;
    _ = &src;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "leave_state".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    var lc: [*c]List = null;
    _ = &lc;
    var b: [*c]Store = undefined;
    _ = &b;
    var nxt_b: [*c]Store = undefined;
    _ = &nxt_b;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(states)))
    != @as(?*anyopaque, null)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1387, "states != NULL");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((into >= @as(c_int,
    0)) and (into < @as(c_int, 3))))),
    @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1388, "into >= 0 && into < 3");
    } else _ = @as(c_int, 0);
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(into)))];
        while (c != null) : ({
            lc = c;
            c = c.*.nxt;
        }) {
            if (__builtin.expect(@as(c_long,
        @intFromBool(!(c.*.s != null))),
        @as(c_long, 0)) != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1391, "c->s");
            } else _ = @as(c_int, 0);
            if (c.*.s.*.seq != src) {
                continue;
            }
            {
                b = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = nxt_b) {
                    nxt_b = b.*.nxt;
                    b.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored;
                    thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored = b;
                }
            }
            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = null;
            if (c.*.s != (&states[@bitCast(@as(isize, @intCast(c.*.s.*.seq)))])) {
                c.*.s.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_state;
                thrl[@bitCast(@as(isize, @intCast(ix)))].free_state = c.*.s;
            }
            c.*.s = null;
            if (lc != null) {
                lc.*.nxt = c.*.nxt;
            } else {
                thrl[@bitCast(@as(isize,
        @intCast(ix)))].curstates[@bitCast(@as(isize,
        @intCast(into)))] = c.*.nxt;
            }
            c.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].freelist;
            thrl[@bitCast(@as(isize, @intCast(ix)))].freelist = c;
            break;
        }
    }
}
pub fn mk_active(arg_bnd: [*c]Store,
arg_new: [*c]Store, arg_orig: c_int,
arg_src: c_int, arg_into: c_int,
arg_ix: c_int) callconv(.c) void
{
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_orig >= 0);
    @import("std").debug.assert(arg_orig <= nr_states);
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into < @as(c_int, 3));
    var bnd = arg_bnd;
    _ = &bnd;
    var new = arg_new;
    _ = &new;
    var orig = arg_orig;
    _ = &orig;
    var src = arg_src;
    _ = &src;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "mk_active".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    var b: [*c]Store = undefined;
    _ = &b;
    var n: [*c]Store = undefined;
    _ = &n;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((orig >= @as(c_int,
    0)) and (orig <= nr_states)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1432, "orig >= 0 && orig <= nr_states");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((src >= @as(c_int,
    0)) and (src <= nr_states)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1433, "src >= 0 && src <= nr_states");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(states)))
    != @as(?*anyopaque, null)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1434, "states != NULL");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((into >= @as(c_int,
    0)) and (into < @as(c_int, 3))))),
    @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1435, "into >= 0 && into < 3");
    } else _ = @as(c_int, 0);
    copy_snapshot(orig, src, ix);
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(into)))];
        while (c != null) : (c = c.*.nxt) {
            if (__builtin.expect(@as(c_long,
        @intFromBool(!(c.*.s != null))),
        @as(c_long, 0)) != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1440, "c->s");
            } else _ = @as(c_int, 0);
            if (c.*.s.*.seq == src) {
                if (!(bnd != null) and !(new != null)) {
                    return;
                }
                if (new != null) {
                    {
                        n = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                        while (n != null) : (n = n.*.nxt) {
                            if ((strcmp(new.*.name,
        n.*.name) == @as(c_int, 0)) and (strcmp(new.*.text,
        n.*.text) == @as(c_int, 0))) {
                                break;
                            }
                        }
                    }
                    if (!(n != null)) {
                        var x: [*c]Store = get_store(new, ix);
                        _ = &x;
                        x.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                        c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = x;
                    }
                }
                {
                    b = bnd;
                    while (b != null) : (b = b.*.nxt) {
                        {
                            n = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                            while (n != null) : (n = n.*.nxt) {
                                if
        ((strcmp(b.*.name, n.*.name) == @as(c_int,
        0)) and (strcmp(b.*.text, n.*.text)
        == @as(c_int, 0))) {
                                    break;
                                }
                            }
                        }
                        if (!(n != null)) {
                            var x: [*c]Store = get_store(b, ix);
                            _ = &x;
                            x.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = x;
                        }
                    }
                }
                return;
            }
        }
    }
    if (thrl[@bitCast(@as(isize, @intCast(ix)))].freelist != null) {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].freelist;
        thrl[@bitCast(@as(isize,
        @intCast(ix)))].freelist = thrl[@bitCast(@as(isize,
        @intCast(ix)))].freelist.*.nxt;
        c.*.nxt = null;
    } else {
        c =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(List),
        103) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(List),
        ix, 103))))));
    }
    if (!(bnd != null) and !(new != null)) {
        c.*.s = &states[@bitCast(@as(isize, @intCast(src)))];
    } else {
        var ns: [*c]State = undefined;
        _ = &ns;
        if (thrl[@bitCast(@as(isize, @intCast(ix)))].free_state != null) {
            c.*.s = thrl[@bitCast(@as(isize, @intCast(ix)))].free_state;
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].free_state = thrl[@bitCast(@as(isize,
        @intCast(ix)))].free_state.*.nxt;
            c.*.s.*.nxt = null;
        } else {
            c.*.s =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(State),
        104) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(State),
        ix, 104))))));
            c.*.s.*.bindings =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf([*c]Store), 104) else @as(?*anyopaque,
        @ptrCast(@alignCast(hmalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf([*c]Store), ix, 104))))));
        }
        ns = &states[@bitCast(@as(isize, @intCast(src)))];
        c.*.s.*.seq = ns.*.seq;
        c.*.s.*.accept = ns.*.accept;
        c.*.s.*.trans = ns.*.trans;
        c.*.s.*.nxt = ns.*.nxt;
        c.*.s.*.bindings[@bitCast(@as(isize,
        @intCast(ix)))] = ns.*.bindings[@bitCast(@as(isize,
        @intCast(ix)))];
        if (new != null) {
            n = get_store(new, ix);
            n.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = n;
        }
        {
            b = bnd;
            while (b != null) : (b = b.*.nxt) {
                n = get_store(b, ix);
                n.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = n;
            }
        }
    }
    c.*.nxt =
    thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
    [@bitCast(@as(isize, @intCast(into)))];
    thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(into)))] = c;
    if (verbose != 0) {
        list_states(@as([*c]u8, @constCast("\t\t\t")), into, ix);
    }
}
pub fn copy_list(arg_src: c_int, arg_ix: c_int, arg_dst: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_src >= 0);
    @import("std").debug.assert(arg_dst >= 0);
    @import("std").debug.assert(arg_dst < @as(c_int, 3));
    var src = arg_src;
    _ = &src;
    var ix = arg_ix;
    _ = &ix;
    var dst = arg_dst;
    _ = &dst;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "copy_list".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((src >= @as(c_int,
    0)) and (src < @as(c_int, 3))))),
    @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1528, "src >= 0 && src < 3");
    } else _ = @as(c_int, 0);
    {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(src)))];
        while (c != null) : (c = c.*.nxt) {
            mk_active(c.*.s.*.bindings
        [@bitCast(@as(isize, @intCast(ix)))],
        null, c.*.s.*.seq, c.*.s.*.seq, dst,
        ix);
        }
    }
}
pub fn free_list(arg_n: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_n >= 0);
    @import("std").debug.assert(arg_n < @as(c_int, 3));
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "free_list".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    var nxt_s: [*c]List = undefined;
    _ = &nxt_s;
    var b: [*c]Store = undefined;
    _ = &b;
    var nxt_b: [*c]Store = undefined;
    _ = &nxt_b;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((n >= @as(c_int, 0))
    and (n < @as(c_int, 3))))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1539, "n >= 0 && n < 3");
    } else _ = @as(c_int, 0);
    {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(n)))];
        while (c != null) : (c = nxt_s) {
            nxt_s = c.*.nxt;
            c.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].freelist;
            thrl[@bitCast(@as(isize, @intCast(ix)))].freelist = c;
            {
                b = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = nxt_b) {
                    nxt_b = b.*.nxt;
                    b.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored;
                    thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored = b;
                }
            }
            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = null;
            if ((states != null)
        and (c.*.s != (&states[@bitCast(@as(isize,
        @intCast(c.*.s.*.seq)))]))) {
                c.*.s.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_state;
                thrl[@bitCast(@as(isize, @intCast(ix)))].free_state = c.*.s;
            }
            c.*.s = null;
        }
    }
    thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(n)))] = null;
}
pub fn is_accepting(arg_b: [*c]Store, arg_s: c_int, arg_ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_s >= 0);
    var b = arg_b;
    _ = &b;
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    if (states[@bitCast(@as(isize, @intCast(s)))].accept != 0) {
        add_match(thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur, thrl[@bitCast(@as(isize,
        @intCast(ix)))].q_now, b, 1, ix);
        if (verbose != 0) {
            _ =
        printf("%s:%d..", thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur.*.fnm, thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur.*.lnr);
            if (strcmp(thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur.*.fnm, thrl[@bitCast(@as(isize,
        @intCast(ix)))].q_now.*.fnm) != @as(c_int,
        0)) {
                _ = printf("%s:", thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.fnm);
            }
            _ =
        printf("%d: matches (state %d) bindings: %p\n",
        thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.lnr,
        s, @as(?*anyopaque, @ptrCast(@alignCast(b))));
        }
        free_list(@as(c_int, 1) - thrl[@bitCast(@as(isize, @intCast(ix)))].current, ix);
        copy_list(2, ix, @as(c_int, 1) - thrl[@bitCast(@as(isize, @intCast(ix)))].current);
        thrl[@bitCast(@as(isize, @intCast(ix)))].fullmatch = 1;
        return 1;
    }
    return 0;
}
pub fn saveas(arg_s: [*c]State, arg_name:
[*c]u8, arg_text: [*c]u8, arg_ix:
c_int) callconv(.c) [*c]Store {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var name = arg_name;
    _ = &name;
    var text = arg_text;
    _ = &text;
    var ix = arg_ix;
    _ = &ix;
    var b: [*c]Store = undefined;
    _ = &b;
    {
        b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
        while (b != null) : (b = b.*.nxt) {
            if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                return null;
            }
        }
    }
    b = get_store(null, ix);
    b.*.name = name;
    b.*.text = text;
    b.*.bdef = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
    b.*.nxt = null;
    return b;
}
pub fn recall(arg_s: [*c]State, arg_t:
[*c]Trans, arg_text: [*c]u8, arg_ix:
c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var text = arg_text;
    _ = &text;
    var ix = arg_ix;
    _ = &ix;
    var b: [*c]Store = undefined;
    _ = &b;
    var c: [*c]Store = undefined;
    _ = &c;
    var name: [*c]u8 = t.*.recall;
    _ = &name;
    if (t.*.match != 0) {
        {
            b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
            while (b != null) : (b = b.*.nxt) {
                if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                    b.*.ref = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
                    thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.bound = b.*.aref;
                    b.*.aref = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
                    if (verbose != 0) {
                        _ = printf(">> matching var %s : %s\n", name, text);
                        _ = printf(">> other bindings:\t");
                        {
                            c = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                            while (c != null) : (c = c.*.nxt) {
                                if (c != b) {
                                    _ = printf("%s :: %s ", c.*.name, c.*.text);
                                }
                            }
                        }
                        _ = printf("<<\n");
                    }
                    return 1;
                }
            }
        }
        return 0;
    } else {
        var matched: c_int = 0;
        _ = &matched;
        var not_matched: c_int = 0;
        _ = &not_matched;
        {
            b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
            while (b != null) : (b = b.*.nxt) {
                if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                    matched += 1;
                } else {
                    not_matched += 1;
                }
            }
        }
        if ((matched > @as(c_int, 0)) and (not_matched > @as(c_int, 0))) {
            c = null;
            {
                b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = b.*.nxt) {
                    if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                        if (c != null) {
                            c.*.nxt = b.*.nxt;
                        } else {
                            s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = b.*.nxt;
                        }
                        if ((blk: {
                            const ref = &matched;
                            ref.* -= 1;
                            break :blk ref.*;
                        }) <= @as(c_int, 0)) {
                            break;
                        }
                    } else {
                        c = b;
                    }
                }
            }
        }
        return @intFromBool(not_matched > @as(c_int, 0));
    }
    return undefined;
}
pub fn move2free(arg_n: [*c]PrimStack, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    if (n != null) {
        var m: [*c]PrimStack = n;
        _ = &m;
        while (m.*.nxt != null) {
            m = m.*.nxt;
        }
        m.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free;
        thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free = n;
    }
}
pub fn clr_stacks(arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "clr_stacks".*;
    };
    _ = &static_local___func__;
    move2free(thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack, ix);
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack = null;
    var c: [*c]List = undefined;
    _ = &c;
    var d: c_int = undefined;
    _ = &d;
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            d = c.*.s.*.seq;
            if (__builtin.expect(@as(c_long,
        @intFromBool(!((d >= @as(c_int, 0))
        and (d <= Seq)))), @as(c_long, 0))
        != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1689, "d >= 0 && d <= Seq");
            } else _ = @as(c_int, 0);
            if (__builtin.expect(@as(c_long,
        @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].snapshot
        [@bitCast(@as(isize, @intCast(d)))])))
        != @as(?*anyopaque, null)))), @as(c_long,
        0)) != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1690, "thrl[ix].snapshot[d] != NULL");
            } else _ = @as(c_int, 0);
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.p = null;
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.n = 0;
        }
    }
}
pub fn get_prim(arg_ix: c_int) callconv(.c) [*c]PrimStack {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    var n: [*c]PrimStack = undefined;
    _ = &n;
    if (thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free != null) {
        n = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free;
        n.*.type = blk: {
            const tmp = @as(uint, 0);
            n.*.i_state = tmp;
            break :blk tmp;
        };
        thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_free = thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_free.*.nxt;
    } else {
        n =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(PrimStack),
        109) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(PrimStack),
        ix, 109))))));
    }
    n.*.t = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
    return blk: { const __zibra_post = n;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn mark_prim(arg_d: c_int, arg_m: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_d >= 0);
    @import("std").debug.assert(arg_d <= Seq);
    var d = arg_d;
    _ = &d;
    var m = arg_m;
    _ = &m;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "mark_prim".*;
    };
    _ = &static_local___func__;
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack.*.type |= @bitCast(@as(c_int, m));
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((d >= @as(c_int, 0))
    and (d <= Seq)))), @as(c_long, 0))
    != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1718, "d >= 0 && d <= Seq");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snapshot
    [@bitCast(@as(isize, @intCast(d)))].*.p)))
    != @as(?*anyopaque, null)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1719, "thrl[ix].snapshot[d]->p != NULL");
    } else _ = @as(c_int, 0);
    thrl[@bitCast(@as(isize, @intCast(ix)))].snapshot
    [@bitCast(@as(isize, @intCast(d)))].*.p.*.type
    |= @bitCast(@as(c_int, m));
}
pub fn check_match(arg_d: c_int, arg_m: c_int, arg_old: c_int, arg_ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_d >= 0);
    @import("std").debug.assert(arg_d <= Seq);
    var d = arg_d;
    _ = &d;
    var m = arg_m;
    _ = &m;
    var old = arg_old;
    _ = &old;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "check_match".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((d >= @as(c_int, 0))
    and (d <= Seq)))), @as(c_long, 0))
    != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1727, "d >= 0 && d <= Seq");
    } else _ = @as(c_int, 0);
    if (@as(?*anyopaque, @ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snap_pop
    [@bitCast(@as(isize, @intCast(d)))].*.p)))
    == @as(?*anyopaque, null)) {
        if (verbose != 0) {
            _ = fprintf(__stderrp, "assert fails: snap_pop[d]->p == NULL\n");
        }
        return old;
    }
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snap_pop
    [@bitCast(@as(isize, @intCast(d)))].*.p)))
    != @as(?*anyopaque, null)))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1736, "thrl[ix].snap_pop[d]->p != NULL");
    } else _ = @as(c_int, 0);
    if (@intFromBool((thrl[@bitCast(@as(isize,
    @intCast(ix)))].snap_pop[@bitCast(@as(isize,
    @intCast(d)))].*.p.*.type & @as(uint,
    @bitCast(@as(c_int, m)))) == @as(uint,
    @bitCast(@as(c_int, m)))) != @intFromBool(old
    == @as(c_int, 0))) {
        if (verbose != 0) {
            _ = printf("\n%s:%d: MATCH  new: %s <%d>  old: %s " ++
        "<%d>  -- %d %d --)\n", thrl
        [@bitCast(@as(isize, @intCast(ix)))].q_now.*.fnm,
        thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.lnr,
        if ((thrl[@bitCast(@as(isize, @intCast(ix)))].snap_pop
        [@bitCast(@as(isize, @intCast(d)))].*.p.*.type
        & @as(uint, @bitCast(@as(c_int, m))))
        != 0) @as([*c]u8, @constCast("match "))
        else @as([*c]u8, @constCast("mismatch")),
        thrl[@bitCast(@as(isize, @intCast(ix)))].snap_pop
        [@bitCast(@as(isize, @intCast(d)))].*.p.*.type,
        if (old != 0) @as([*c]u8, @constCast("mismatch"))
        else @as([*c]u8, @constCast("match")),
        thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free.*.i_state,
        d, @as(c_int, 1) << @intCast(d));
        }
        return @intFromBool(!((thrl
        [@bitCast(@as(isize, @intCast(ix)))].snap_pop
        [@bitCast(@as(isize, @intCast(d)))].*.p.*.type
        & @as(uint, @bitCast(@as(c_int, m))))
        != 0));
    }
    return old;
}
pub fn push_prim(arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "push_prim".*;
    };
    _ = &static_local___func__;
    var n: [*c]PrimStack = undefined;
    _ = &n;
    var c: [*c]List = undefined;
    _ = &c;
    var d: c_int = undefined;
    _ = &d;
    n = get_prim(ix);
    n.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack;
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack = n;
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            if (!(c.*.s != null)) {
                _ = fprintf(__stderrp, "push_prim: error\n");
            } else {
                d = c.*.s.*.seq;
                if (__builtin.expect(@as(c_long,
        @intFromBool(!((d >= @as(c_int, 0))
        and (d <= Seq)))), @as(c_long, 0))
        != 0) {
                    __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1769, "d >= 0 && d <= Seq");
                } else _ = @as(c_int, 0);
                n = get_prim(ix);
                n.*.nxt =
        thrl[@bitCast(@as(isize, @intCast(ix)))].snapshot
        [@bitCast(@as(isize, @intCast(d)))].*.p;
                thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.p = n;
                thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.n += 1;
                if (verbose != 0) {
                    _ = printf("Push_prim %s >>> %d\n", n.*.t.*.txt, d);
                }
            }
        }
    }
}
pub fn pop_prim(arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "pop_prim".*;
    };
    _ = &static_local___func__;
    var n: [*c]PrimStack = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack;
    _ = &n;
    var c: [*c]List = undefined;
    _ = &c;
    if (!(n != null)) {
        return;
    }
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack = n.*.nxt;
    n.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free;
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free = n;
    var d: c_int = undefined;
    _ = &d;
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            if (!(c.*.s != null)) {
                _ = fprintf(__stderrp, "pop_prim:%d: error\n", ix);
            } else {
                d = c.*.s.*.seq;
                if (__builtin.expect(@as(c_long,
        @intFromBool(!((d >= @as(c_int, 0))
        and (d <= Seq)))), @as(c_long, 0))
        != 0) {
                    __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 1799, "d >= 0 && d <= Seq");
                } else _ = @as(c_int, 0);
                n =
        thrl[@bitCast(@as(isize, @intCast(ix)))].snapshot
        [@bitCast(@as(isize, @intCast(d)))].*.p;
                if (n != null) {
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.p = n.*.nxt;
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snap_pop[@bitCast(@as(isize,
        @intCast(d)))].*.p = n;
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.n -= 1;
                    if (verbose != 0) {
                        _ = printf("Pop_prim %s <<< %d\n", n.*.t.*.txt, d);
                    }
                } else if (false) {
                    _ = printf("bad Pop:%d: state %d\n", ix, d);
                }
            }
        }
    }
}
pub fn check_level(arg_ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    var rv: c_int = 0;
    _ = &rv;
    blk: {
        switch (@as(c_int, thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.txt[@as(c_int, 0)])) {
            @as(c_int, '}'), @as(c_int, ')'), @as(c_int, ']') => {
                if (!(thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_stack != null)
        or !(thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack.*.t
        != null)) {
                    break :blk;
                }
                if (thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_stack.*.t.*.jmp
        == thrl[@bitCast(@as(isize, @intCast(ix)))].q_now)
        {
                    rv = 2;
                } else {
                    rv = 1;
                }
                pop_prim(ix);
                break :blk;
            },
            @as(c_int, '{'), @as(c_int, '('), @as(c_int, '[') => {
                push_prim(ix);
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    return rv;
}
pub export fn clr_matches(arg_which: c_int) void {
    var which = arg_which;
    _ = &which;
    var m: [*c]Match = undefined;
    _ = &m;
    var nm: [*c]Match = undefined;
    _ = &nm;
    m = if (which == @as(c_int, 0)) matches else old_matches;
    while (m != null) : (m = nm) {
        nm = m.*.nxt;
        put_match(m);
    }
    if (which == @as(c_int, 0)) {
        matches = null;
    } else {
        old_matches = null;
    }
}
pub fn free_m(arg_m: [*c]Match) callconv(.c) [*c]Match {
    var m = arg_m;
    _ = &m;
    var nm: [*c]Match = undefined;
    _ = &nm;
    nm = m.*.nxt;
    put_match(m);
    return nm;
}
pub fn modify_match() callconv(.c) void {
var __zibra_v21105_m: [*c]Match = undefined;
var __zibra_v21113_prv: [*c]Match = undefined;
var __zibra_v21121_q: [*c]Prim = undefined;
var __zibra_pc: usize = 20;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_pc = if (__zibra_v21105_m != null) 12 else 0; continue :__zibra_machine;
},
2 => {
__zibra_v21105_m = __zibra_v21105_m.*.nxt;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v21113_prv = __zibra_v21105_m;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc =
if ((__zibra_v21121_q != null) and
(__zibra_v21121_q.*.seq <= __zibra_v21105_m.*.upto.*.seq))
10 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v21121_q = __zibra_v21121_q.*.nxt;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc = 14; continue :__zibra_machine;

},
7 => {
matches = free_m(__zibra_v21105_m);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v21113_prv.*.nxt = free_m(__zibra_v21105_m);
__zibra_pc = 6; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (!(__zibra_v21113_prv != null)) 7 else 8; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (__zibra_v21121_q.*.mark != 0) 5 else 9; continue :__zibra_machine;
},
11 => {
__zibra_v21121_q = __zibra_v21105_m.*.from;
__zibra_pc = 4; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if (!(__zibra_v21105_m.*.from !=
null) or !(__zibra_v21105_m.*.upto
!= null)) 3 else 11; continue :__zibra_machine;
},
13 => {
__zibra_v21105_m = matches;
__zibra_pc = 1; continue :__zibra_machine;
},
14 => {
__zibra_v21113_prv = null;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
_ = &__zibra_v21121_q;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v21121_q = undefined;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = &__zibra_v21113_prv;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v21113_prv = undefined;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
_ = &__zibra_v21105_m;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v21105_m = undefined;
__zibra_pc = 19; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn patterns_show(arg_q: [*c]Named, arg_cnt: c_int) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var cnt = arg_cnt;
    _ = &cnt;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    var r: [*c]Match = undefined;
    _ = &r;
    var sz: c_int = 0;
    _ = &sz;
    if (!(q != null)) {
        return;
    }
    {
        r = q.*.m;
        while (r != null) : (r = r.*.nxt) {
            sz += 1;
        }
    }
    if (!(gui != 0)) {
        if (cnt >= @as(c_int, 0)) {
            _ = fprintf(fd, "%3d: ", cnt);
        }
        _ = fprintf(fd, "%s, %d patterns", q.*.nm, sz);
    }
    if ((q.*.msg != null) and (strlen(q.*.msg) > @as(usize, 0))) {
        if (gui != 0) {
            _ = fprintf(fd, "%d title %s = %s", cnt, q.*.nm, q.*.msg);
        } else {
            _ = fprintf(fd, " :: %s", q.*.msg);
        }
    }
    _ = fprintf(fd, "\n");
}
pub fn patterns_reversed(arg_q: [*c]Named, arg_cnt: c_int) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var cnt = arg_cnt;
    _ = &cnt;
    if (!(q != null)) {
        return cnt;
    }
    cnt = patterns_reversed(q.*.nxt, cnt);
    patterns_show(q, cnt);
    return cnt + @as(c_int, 1);
}
pub fn reverse_delete(arg_q: [*c]Named) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var r: [*c]Match = undefined;
    _ = &r;
    if (q != null) {
        reverse_delete(q.*.nxt);
        r = q.*.m;
        while (r != null) {
            r = free_m(r);
        }
    }
}
pub fn set_report(arg_fd: [*c]FILE, arg_n: c_int, arg_s: [*c]const u8) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    _ = fprintf(fd, "%d pattern%s stored in set %s\n",
    n, if (n == @as(c_int, 1)) @as([*c]u8,
    @constCast("")) else @as([*c]u8,
    @constCast("s")), s);
}
pub fn matches2marks(arg_doclear: c_int) callconv(.c) c_int {
    var doclear = arg_doclear;
    _ = &doclear;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Prim = undefined;
    _ = &p;
    var loc_cnt: c_int = undefined;
    _ = &loc_cnt;
    loc_cnt = 0;
    {
        m = matches;
        while (m != null) : (m = m.*.nxt) {
            p = m.*.from;
            if (p != null) {
                p.*.bound = m.*.upto;
                if (!(p.*.mark != 0)) {
                    loc_cnt += 1;
                }
                p.*.mark |= 2;
                while (p != null) : (p = p.*.nxt) {
                    if (!(p.*.mark != 0)) {
                        loc_cnt += 1;
                    }
                    p.*.mark |= 1;
                    if (p == m.*.upto) {
                        p.*.mark |= 8;
                        break;
                    }
                }
            }
        }
    }
    if (doclear != 0) {
        clr_matches(0);
    }
    return loc_cnt;
}
pub fn preserve_matches() callconv(.c) c_int {
    var p: c_int = undefined;
    _ = &p;
    if (!(matches != null)) {
        return 0;
    }
    p = do_markups(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&SetName))))));
    if ((strlen(@ptrCast(@alignCast(&SetName))) > @as(usize, 0)) and (p > @as(c_int, 0))) {
        new_named_set(@ptrCast(@alignCast(&SetName)));
        matches = null;
        if (gui != 0) {} else if
        ((!(json_format != 0) and !(no_match
        != 0)) and !(no_display != 0)) {
            set_report(__stdoutp, p, @ptrCast(@alignCast(&SetName)));
        }
        return p;
    }
    return matches2marks(1);
}
pub fn tp_desc(arg_t: [*c]u8) callconv(.c) [*c]u8 {
    var t = arg_t;
    _ = &t;
    if ((t != null) and (@as(c_int, t.*) != @as(c_int, '\x00'))) {
        return t;
    }
    return @as([*c]u8, @constCast(" "));
}
pub fn show_curstate(arg_rx: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var rx = arg_rx;
    _ = &rx;
    var ix = arg_ix;
    _ = &ix;
    var c: [*c]List = undefined;
    _ = &c;
    var p: [*c]PrimStack = undefined;
    _ = &p;
    var b: [*c]Store = undefined;
    _ = &b;
    _ = printf("%d/%d %d :: %s :: %s :: ",
    thrl[@bitCast(@as(isize, @intCast(ix)))].tcur.*.lnr,
    thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.lnr,
    rx, thrl[@bitCast(@as(isize, @intCast(ix)))].tcur.*.txt,
    thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.txt);
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            var s: [*c]State = c.*.s;
            _ = &s;
            _ =
        printf("S%d%s | ", s.*.seq, if (s.*.accept
        != 0) @as([*c]u8, @constCast("*"))
        else @as([*c]u8, @constCast("")));
            {
                b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = b.*.nxt) {
                    _ = printf("<%s::%s> ", b.*.name, b.*.text);
                }
            }
        }
    }
    {
        p = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack;
        while (p != null) : (p = p.*.nxt) {
            _ =
        printf("%s... ", if (p.*.t != null)
        p.*.t.*.txt else @as([*c]u8, @constCast("?...")));
        }
    }
    _ = printf("\n");
}
pub fn pattern_matched(arg_curset:
[*c]Named, arg_which: c_int, arg_N:
c_int, arg_M: c_int) callconv(.c)
void {
    var curset = arg_curset;
    _ = &curset;
    var which = arg_which;
    _ = &which;
    var N = arg_N;
    _ = &N;
    var M = arg_M;
    _ = &M;
    var m: [*c]Match = undefined;
    _ = &m;
    var r: c_int = undefined;
    _ = &r;
    var n: c_int = 0;
    _ = &n;
    var p: c_int = 0;
    _ = &p;
    var a: c_int = undefined;
    _ = &a;
    var b: c_int = undefined;
    _ = &b;
    var first_entry: c_int = 1;
    _ = &first_entry;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    var t: [*c]u8 = undefined;
    _ = &t;
    var notsamefile: c_int = 0;
    _ = &notsamefile;
    var ttag: c_int = 0;
    _ = &ttag;
    if (verbose != 0) {
        _ =
        fprintf(__stderrp, "genmatch>%s\n",
        if (curset != null) curset.*.nm else
        @as([*c]u8, @constCast("??")));
    }
    {
        m = matches;
        while (m != null) : (m = m.*.nxt) {
            if (!(m.*.from != null) or !(m.*.upto != null)) {
                continue;
            }
            if ((@as(?*anyopaque,
        @ptrCast(@alignCast(pattern_filter)))
        != @as(?*anyopaque, null)) and (strcmp(pattern_filter,
        m.*.from.*.fnm) != @as(c_int, 0)))
        {
                continue;
            }
            if ((has_suppress_tags != 0) and (matches_suppress(m.*.from, m.*.msg) != 0)) {
                if (verbose != 0) {
                    _ =
        fprintf(__stderrp, "%s:%d: warning suppressed by tag match\n",
        m.*.from.*.fnm, m.*.from.*.lnr);
                }
                continue;
            }
            if (m.*.from.*.seq > m.*.upto.*.seq) {
                var tmp: [*c]Prim = m.*.from;
                _ = &tmp;
                m.*.from = m.*.upto;
                m.*.upto = tmp;
            }
            if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                r = m.*.upto.*.lnr - m.*.from.*.lnr;
            } else {
                var tmp: [*c]Prim = undefined;
                _ = &tmp;
                notsamefile = 1;
                var ln: c_int = m.*.from.*.lnr;
                _ = &ln;
                r = 1;
                {
                    tmp = m.*.from;
                    while ((tmp != null) and (tmp.*.seq <= m.*.upto.*.seq)) : (tmp = tmp.*.nxt) {
                        if (tmp.*.lnr != ln) {
                            ln = tmp.*.lnr;
                            r += 1;
                        }
                    }
                }
            }
            if (N >= @as(c_int, 0)) {
                if (M < @as(c_int, 0)) {
                    if ((r < which) or (r > N)) {
                        continue;
                    }
                } else {
                    if ((r < N) or (r > M)) {
                        continue;
                    }
                }
            }
            n += 1;
            if ((((N < @as(c_int,
        0)) or (M > @as(c_int, 0))) and (which
        != @as(c_int, 0))) and (n != which))
        {
                continue;
            }
            if ((gui != 0) and (pattern_filter != null)) {
                _ =
        fprintf(fd, "tagged %d %d %d %s\n",
        m.*.from.*.lnr, m.*.upto.*.lnr, r,
        curset.*.nm);
                continue;
            }
            p += 1;
            if (json_format != 0) {
                if (m.*.msg != null) {
                    _ =
        __strncpy_chk(@ptrCast(@alignCast(&json_msg)),
        m.*.msg, @sizeOf(@TypeOf(json_msg))
        -% @as(c_ulong, 1), __zibra_object_size(&json_msg,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                } else if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                    _ =
        __sprintf_chk(@ptrCast(@alignCast(&json_msg)),
        0, __zibra_object_size(&json_msg,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "lines %d..%d", m.*.from.*.lnr, m.*.upto.*.lnr);
                } else {
                    _ =
        __sprintf_chk(@ptrCast(@alignCast(&json_msg)),
        0, __zibra_object_size(&json_msg,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%s:%d..%s:%d", m.*.from.*.fnm, m.*.from.*.lnr,
        m.*.upto.*.fnm, m.*.upto.*.lnr);
                }
                _ =
        __memset_chk(@ptrCast(@alignCast(@as(
        [*c]u8, @ptrCast(@alignCast(&bvars))))),
        0, @sizeOf(@TypeOf(bvars)), __zibra_object_size(&bvars,
        0));
                if (m.*.bind != null) {
                    var u: [*c]Bound = m.*.bind;
                    _ = &u;
                    while (u != null) {
                        var vb: [512]u8 = undefined;
                        _ = &vb;
                        _ =
        __memset_chk(@ptrCast(@alignCast(@as(
        [*c]u8, @ptrCast(@alignCast(&vb))))),
        0, @sizeOf(@TypeOf(vb)), __zibra_object_size(&vb,
        0));
                        if (((u.*.bdef
        != null) and (u.*.ref != null)) and
        (strcmp(u.*.bdef.*.txt, u.*.ref.*.txt)
        == @as(c_int, 0))) {
                            _ =
        __snprintf_chk(@ptrCast(@alignCast(&vb)),
        @sizeOf(@TypeOf(vb)), 0, __zibra_object_size(&vb,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%s (ln %d..%d)", u.*.bdef.*.txt,
        u.*.bdef.*.lnr, u.*.ref.*.lnr);
                            if (((strlen(@ptrCast(@alignCast(&bvars)))
        +% strlen(@ptrCast(@alignCast(&vb))))
        +% @as(usize, 3)) < @sizeOf(@TypeOf(bvars)))
        {
                                if (@as(c_int, bvars[@as(c_int, 0)]) != @as(c_int, '\x00')) {
                                
           _ = __strcat_chk(@ptrCast(@alignCast(&bvars)),
        ", ", __zibra_object_size(&bvars,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                                }
                                _
        = __strcat_chk(@ptrCast(@alignCast(&bvars)),
        @ptrCast(@alignCast(&vb)), __zibra_object_size(&bvars,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                            }
                        }
                        u = u.*.nxt;
                    }
                }
                t = if (curset.*.msg != null) curset.*.msg else curset.*.nm;
                if (!(opened != 0)) {
                    _ = fprintf(fd, "[\n");
                    opened = 1;
                    first_entry = 1;
                    closed = 0;
                } else if (closed != 0) {
                    _ = fprintf(fd, ",[\n");
                    opened = 1;
                    first_entry = 1;
                    closed = 0;
                }
                json_match(curset.*.nm,
        t, @ptrCast(@alignCast(&json_msg)),
        m.*.from, m.*.upto, first_entry);
                first_entry = 0;
            } else {
                if ((p == @as(c_int, 1)) and (curset.*.msg != null)) {
                    _ =
        fprintf(fd, "%s=== %s ===\n", if
        (gui != 0) @as([*c]u8, @constCast("\n"))
        else @as([*c]u8, @constCast("")),
        curset.*.msg);
                }
                if (((p > @as(c_int, 1)) and !(unnumbered != 0)) and !(tgrep != 0)) {
                    _ = fprintf(fd, "\n");
                }
                if (!(unnumbered != 0)) {
                    _ = fprintf(fd, "%d: ", n);
                    if (Nfiles > @as(c_int, 1)) {
                        _ =
        fprintf(fd, "%s:", if (m.*.from !=
        null) m.*.from.*.fnm else @as([*c]u8,
        @constCast("?")));
                    }
                    _ = fprintf(fd, "%d", if (m.*.from != null) m.*.from.*.lnr else @as(c_int, 0));
                    if ((((m.*.from
        != null) and (m.*.upto != null))
        and (m.*.from.*.lnr != m.*.upto.*.lnr))
        or (notsamefile != 0)) {
                        _ =
        fprintf(fd, "..%s%d", if (notsamefile
        != 0) @as([*c]u8, @constCast("*"))
        else @as([*c]u8, @constCast("")),
        if (m.*.upto != null) m.*.upto.*.lnr
        else @as(c_int, 0));
                    }
                    if (r > @as(c_int, 0)) {
                        _ = fprintf(fd, " (%d lines)\n", r);
                    }
                } else {}
                if (m.*.bind != null) {
                    var q: [*c]Bound = undefined;
                    _ = &q;
                    var heading: c_int = 0;
                    _ = &heading;
                    ttag = 0;
                    if (m.*.bind.*.bdef != null) {
                        heading += 1;
                        _ = fprintf(fd, "\tbound variable matches:");
                        _ =
        fprintf(fd, " %s: (ln %d)", m.*.bind.*.bdef.*.txt,
        m.*.bind.*.bdef.*.lnr);
                        if (m.*.bind.*.ref != null) {
                            _ =
        fprintf(fd, " :%s (ln %d)", m.*.bind.*.ref.*.txt,
        m.*.bind.*.ref.*.lnr);
                            ttag = m.*.bind.*.ref.*.lnr;
                            if (m.*.bind.*.aref.*.bound != null) {
                                var g: [*c]Prim = undefined;
                                _ = &g;
                                _ = fprintf(fd, " [also: ");
                                {
                                    g = m.*.bind.*.aref.*.bound;
                                    while (g != null) : (g = g.*.bound) {
                                
               _ = fprintf(fd, "ln %d%s",
        g.*.lnr, if (g.*.bound != null) @as(
        [*c]u8, @constCast(", ")) else @as(
        [*c]u8, @constCast("")));
                                    }
                                }
                                _ = fprintf(fd, "]");
                            }
                        }
                        _ = fprintf(fd, "\n");
                    }
                    {
                        q = m.*.bind.*.nxt;
                        while (q != null) : (q = q.*.nxt) {
                            if (q.*.nxt == q) {
                                q.*.nxt = null;
                                _ = fprintf(__stderrp, "internal error: pattern_matched\n");
                            }
                            if (!(q.*.bdef != null) or !(q.*.ref != null)) {
                                continue;
                            }
                            if (!(heading != 0)) {
                                heading += 1;
                                _ = fprintf(fd, "\tbound variable matches:");
                            }
                            _ = fprintf(fd, ", %s: (ln %d)", q.*.bdef.*.txt, q.*.bdef.*.lnr);
                            _ = fprintf(fd, ", :%s (ln %d)", q.*.ref.*.txt, q.*.ref.*.lnr);
                            _ = fprintf(fd, "\n");
                        }
                    }
                }
                if (!(tgrep != 0) and ((unnumbered != 0) or (r == @as(c_int, 0)))) {
                    _ = fprintf(fd, "\n");
                }
                a = m.*.from.*.lnr;
                b = m.*.upto.*.lnr;
                if ((no_display != 0) and (r > @as(c_int, 5))) {
                    if (gui != 0) {
                        show_line(fd, m.*.from.*.fnm, 0, a, a + @as(c_int, 2), 0);
                        _ = fprintf(fd, "...\n");
                        show_line(fd, m.*.upto.*.fnm, 0, b - @as(c_int, 2), b, 0);
                    } else {
                        show_line(fd, m.*.from.*.fnm, 0, a, a + @as(c_int, 1), 0);
                        _ = fprintf(fd, "...\n");
                        if (notsamefile != 0) {
                            var bnm: [*c]u8 = strrchr(m.*.upto.*.fnm, '/');
                            _ = &bnm;
                            _ = fprintf(fd, "%s", if (bnm != null) bnm else m.*.upto.*.fnm);
                        }
                        show_line(fd, m.*.upto.*.fnm, 0, b - @as(c_int, 1), b, 0);
                    }
                } else {
                    if ((r == @as(c_int, 0)) and (gui != 0)) {
                        var omark: c_int = m.*.from.*.mark;
                        _ = &omark;
                        m.*.from.*.mark = 1;
                        blk: {
                            switch (display_mode) {
                                @as(c_int, 1) => {
                                    list(@as([*c]u8, @constCast("0")), @as([*c]u8, @constCast("")));
                                    break :blk;
                                },
                                @as(c_int, 3) => {
                                    reproduce(n, "0");
                                    break :blk;
                                },
                                else => {
                                
           show_line(fd, m.*.from.*.fnm,
        0, a - @as(c_int, 5), a + @as(c_int,
        5), a);
                                    break :blk;
                                },
                            }
                        }
                        m.*.from.*.mark = omark;
                    } else {
                        if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                            var req: c_int = 0;
                            _ = &req;
                            if (((tgrep != 0) and !(unnumbered != 0)) and (a == b)) {
                                unnumbered = blk: {
                                    const tmp = @as(c_int, 1);
                                    req = tmp;
                                    break :blk tmp;
                                };
                            }
                            show_line(fd, m.*.from.*.fnm, 0, a, b, ttag);
                            if (req != 0) {
                                unnumbered = blk: {
                                    const tmp = @as(c_int, 0);
                                    req = tmp;
                                    break :blk tmp;
                                };
                            }
                        } else {
                            show_line(fd,
        m.*.from.*.fnm, 0, a - @as(c_int,
        1), a + @as(c_int, 5), a);
                            _ = fprintf(fd, " ...");
                            if (notsamefile != 0) {
                                var bnm: [*c]u8 = strrchr(m.*.upto.*.fnm, '/');
                                _ = &bnm;
                                _ = fprintf(fd, "%s", if (bnm != null) bnm else m.*.upto.*.fnm);
                            }
                            _ = fprintf(fd, "\n");
                            show_line(fd,
        m.*.upto.*.fnm, 0, b - @as(c_int,
        5), b + @as(c_int, 1), a);
                        }
                    }
                }
            }
            if ((which != @as(c_int, 0)) and (n == which)) {
                break;
            }
        }
    }
    if ((opened != 0) and (p > @as(c_int, 0))) {
        _ = fprintf(fd, "]\n");
        closed = 1;
    }
    if ((!(gui != 0) and !(no_display != 0)) and !(tgrep != 0)) {
        _ =
        fprintf(fd, "\n%d pattern%s\n", p,
        if (p != @as(c_int, 1)) @as([*c]u8,
        @constCast("s")) else @as([*c]u8,
        @constCast("")));
    }
    _ = fflush(fd);
}
pub fn pattern_full(arg_which: c_int, arg_N: c_int, arg_M: c_int) callconv(.c) void {
    var which = arg_which;
    _ = &which;
    var N = arg_N;
    _ = &N;
    var M = arg_M;
    _ = &M;
    var p: [*c]Prim = undefined;
    _ = &p;
    var r: c_int = 0;
    _ = &r;
    var n: c_int = 0;
    _ = &n;
    var k: c_int = undefined;
    _ = &k;
    var lst: c_int = undefined;
    _ = &lst;
    var bv: c_int = 0;
    _ = &bv;
    var hits: c_int = 0;
    _ = &hits;
    var total: c_int = 0;
    _ = &total;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    var ttcur: [*c]Prim = undefined;
    _ = &ttcur;
    {
        ttcur = prim;
        while (ttcur != null) : (ttcur = if (ttcur != null) ttcur.*.nxt else @as([*c]Prim, null)) {
            if (!((ttcur.*.mark & @as(c_int, 2)) != 0)) {
                continue;
            }
            if (!(ttcur.*.bound != null)) {
                _ = fprintf(fd, "%s:%d: bound not set, skipping\n", ttcur.*.fnm, ttcur.*.lnr);
                continue;
            }
            if ((@as(?*anyopaque,
        @ptrCast(@alignCast(pattern_filter)))
        != @as(?*anyopaque, null)) and (strcmp(pattern_filter,
        ttcur.*.fnm) != @as(c_int, 0))) {
                continue;
            }
            total += 1;
            if (N >= @as(c_int, 0)) {
                k = ttcur.*.lnr;
                {
                    p = ttcur;
                    r = 1;
                    while (p != null) : (p = p.*.nxt) {
                        if (p.*.lnr != k) {
                            k = p.*.lnr;
                            r += 1;
                        }
                        if (p == ttcur.*.bound) {
                            break;
                        }
                    }
                }
                if (M < @as(c_int, 0)) {
                    if ((r < which) or (r > N)) {
                        continue;
                    }
                } else {
                    if ((r < N) or (r > M)) {
                        continue;
                    }
                }
            }
            n += 1;
            if ((((N < @as(c_int,
        0)) or (M > @as(c_int, 0))) and (which
        != @as(c_int, 0))) and (n != which))
        {
                continue;
            }
            hits += 1;
            lst = ttcur.*.lnr;
            _ = fprintf(fd, "%s:%d..", ttcur.*.fnm, lst);
            if (strcmp(ttcur.*.fnm, ttcur.*.bound.*.fnm) != @as(c_int, 0)) {
                _ = fprintf(fd, "%s:", ttcur.*.bound.*.fnm);
            }
            _ = fprintf(fd, "%d", ttcur.*.bound.*.lnr);
            if (r > @as(c_int, 0)) {
                _ = fprintf(fd, " (%d lines)\n", r);
            } else {
                _ = fprintf(fd, "\n");
            }
            {
                p = ttcur;
                while (p != null) : (p = p.*.nxt) {
                    if ((p.*.mark & @as(c_int, 4)) != 0) {
                        _ = fprintf(fd, "bound var '%s', line %d\n", p.*.txt, p.*.lnr);
                        bv = p.*.lnr;
                    }
                    if (p == ttcur.*.bound) {
                        break;
                    }
                }
            }
            if ((no_display != 0) and ((ttcur.*.bound.*.lnr + @as(c_int, 4)) > lst)) {
                show_line(fd, ttcur.*.fnm, 0, lst, lst + @as(c_int, 1), bv);
                _ = fprintf(fd, "...\n");
                show_line(fd, ttcur.*.fnm,
        0, ttcur.*.bound.*.lnr - @as(c_int,
        1), ttcur.*.bound.*.lnr, bv);
            } else {
                show_line(fd, ttcur.*.fnm, 0, lst, ttcur.*.bound.*.lnr, bv);
            }
            if (((which != @as(c_int, 0)) and (N < @as(c_int, 0))) and (M < @as(c_int, 0))) {
                break;
            }
        }
    }
    if ((which == @as(c_int, 0)) or (M < @as(c_int, 0))) {
        _ = fprintf(fd, "%d of %d patterns printed\n", hits, total);
    }
}
pub fn dp_usage(arg_s: [*c]const u8, arg_nr: c_int) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var nr = arg_nr;
    _ = &nr;
    _ = printf("dp: unrecognized option '%s'", s);
    if (nr != 0) {
        _ = printf(" (nr=%d)", nr);
    }
    _ = printf("\n");
    dp_help();
}
pub fn dp_all(arg_a: c_int, arg_b: c_int, arg_c: c_int) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var c = arg_c;
    _ = &c;
    var pm: [*c]Match = matches;
    _ = &pm;
    var x: [*c]Named = undefined;
    _ = &x;
    {
        x = namedset;
        while (x != null) : (x = x.*.nxt) {
            matches = x.*.m;
            if (matches != null) {
                pattern_matched(x, a, b, c);
            }
        }
    }
    matches = pm;
}
pub fn strip_escapes(arg_c: [*c]u8) callconv(.c) void {
    var c = arg_c;
    _ = &c;
    while (@as(c_int, c.*) != @as(c_int, '\x00')) {
        if (@as(c_int, c.*) == @as(c_int, '\\')) {
            c.* = ' ';
            if (((@as(c_int, (c +
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '|')) and
        (@as(c_int, (c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 2)))))).*) ==
        @as(c_int, '\\'))) and (@as(c_int,
        (c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 3)))))).*) ==
        @as(c_int, '|'))) {
                (c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = '|';
                (c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))).* = '|';
                (c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 3)))))).* = ' ';
            }
        }
        c += 1;
    }
}
pub fn parse_constraint(arg_c: [*c]u8) callconv(.c) [*c]Lextok {
    var c = arg_c;
    _ = &c;
    var ob: [*c]u8 = b_cmd;
    _ = &ob;
    var oy: [*c]u8 = yytext;
    _ = &oy;
    var rv: [*c]Lextok = null;
    _ = &rv;
    strip_escapes(c);
    b_cmd = blk: {
        const tmp = c;
        yytext = tmp;
        break :blk tmp;
    };
    rv = prep_eval();
    b_cmd = ob;
    yytext = oy;
    return rv;
}
pub fn store_constraint(arg_n: c_int, arg_p: [*c]Lextok) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var p = arg_p;
    _ = &p;
    if ((n < @as(c_int, 0)) or (n >= @as(c_int, 256))) {
        _ = fprintf(__stderrp, "error: constraint %d out of range (max %d)\n", n, @as(c_int, 256));
        return;
    }
    if ((((((constraints[@bitCast(@as(isize,
    @intCast(n)))] != null) and (p !=
    constraints[@bitCast(@as(isize, @intCast(n)))]))
    and (verbose != 0)) and !(json_format
    != 0)) and !(no_match != 0)) and
    !(no_display != 0)) {
        _ = fprintf(__stderrp, "warning: constraint %d redefined\n", n);
    }
    constraints[@bitCast(@as(isize, @intCast(n)))] = p;
}
pub fn is_brace(t: u8) callconv(.c) c_int {
    _ = &t;
    blk: {
        switch (@as(c_int, t)) {
            @as(c_int, '{'), @as(c_int,
        '}'), @as(c_int, '('), @as(c_int,
        ')'), @as(c_int, '['), @as(c_int,
        ']') => {
                return 1;
            },
            else => {
                break :blk;
            },
        }
    }
    return 0;
}
pub fn get_positions(arg_t: [*c]u8) callconv(.c) c_int {
    var t = arg_t;
    _ = &t;
    var n: c_int = undefined;
    _ = &n;
    while (@as(c_int, t.*) != @as(c_int, '\x00')) {
        if (((@as(c_int, t.*) ==
        @as(c_int, '<')) or (@as(c_int, t.*)
        == @as(c_int, '@'))) and (isdigit((t
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) {
            if ((@as(c_int, t.*)
        == @as(c_int, '@')) and (is_brace((t
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) {
                t += 1;
                continue;
            }
            n = atoi(t + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
            if ((n >= @as(c_int, 256)) or (n < @as(c_int, 0))) {
                _ = printf("error: bad position or constraint nr %d\n", n);
                return -@as(c_int, 1);
            }
            break;
        }
        t += 1;
    }
    return @intFromBool(@as(c_int, t.*) == @as(c_int, '<'));
}
pub fn get_constraints(arg_t: [*c]u8) callconv(.c) [*c]u8 {
    var t = arg_t;
    _ = &t;
    var s: [*c]u8 = undefined;
    _ = &s;
    var r: [*c]u8 = undefined;
    _ = &r;
    var v: [*c]u8 = undefined;
    _ = &v;
    var c: [*c]u8 = undefined;
    _ = &c;
    var d: [*c]u8 = undefined;
    _ = &d;
    var nr: c_int = undefined;
    _ = &nr;
    var nest: c_int = undefined;
    _ = &nest;
    var p: [*c]Lextok = undefined;
    _ = &p;
    {
        s = t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (((@as(c_int, s.*)
        == @as(c_int, '@')) and (isdigit((s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) and !(is_brace((s - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) != 0)) {
                break;
            }
        }
    }
    if (@as(c_int, s.*) == @as(c_int, '\x00')) {
        {
            nr = 0;
            while (nr < @as(c_int, 256)) : (nr += 1) {
                constraints[@bitCast(@as(isize, @intCast(nr)))] = null;
            }
        }
        return t;
    }
    v = blk: {
        const tmp = @as([*c]u8, @ptrCast(@alignCast(emalloc(strlen(t) +% @as(usize, 1), 110))));
        r = tmp;
        break :blk tmp;
    };
    {
        s = t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (((@as(c_int, s.*)
        != @as(c_int, '@')) or (is_brace((s
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) or !(isdigit((s + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) != 0)) {
                (blk: {
                    const ref = &v;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).* = s.*;
            } else {
                s += 1;
                nr = atoi(s);
                while ((isdigit(s.*)
        != 0) or ((@as(c_int, s.*) == @as(c_int,
        ' ')) or (@as(c_int, s.*) == @as(c_int,
        '\t')))) {
                    s += 1;
                }
                if (@as(c_int, s.*) == @as(c_int, '\\')) {
                    s += 1;
                }
                if ((@as(c_int, s.*) != @as(c_int, '(')) or !(strchr(s, ')') != null)) {
                    _ = fprintf(__stderrp, "error: missing '(...)' after @%d, saw '%c'\n", nr, s.*);
                    r = null;
                    break;
                }
                c = blk: {
                    const tmp =
        @as([*c]u8, @ptrCast(@alignCast(emalloc(strlen(s)
        +% @as(usize, 1), 110))));
                    d = tmp;
                    break :blk tmp;
                };
                nest = 0;
                while ((@as(c_int,
        s.*) != @as(c_int, '\x00')) and ((@as(c_int,
        s.*) != @as(c_int, ')')) or (nest
        > @as(c_int, 1)))) {
                    if (@as(c_int, s.*) == @as(c_int, '(')) {
                        nest += 1;
                    } else if (@as(c_int, s.*) == @as(c_int, ')')) {
                        nest -= 1;
                    }
                    (blk: {
                        const ref = &d;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = (blk: {
                        const ref = &s;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*;
                }
                if (@as(c_int, (d
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\\')) {
                    (d - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = ')';
                } else {
                    (blk: {
                        const ref = &d;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = ')';
                }
                d.* = '\x00';
                _ = fflush(__stdoutp);
                (d - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = '\x00';
                p = parse_constraint(c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                if (p != null) {
                    store_constraint(nr, p);
                    if (verbose > @as(c_int, 1)) {
                        _ =
        printf("constraint %d = '%s' -- parses: %p\n",
        nr, c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1))))), @as(?*anyopaque,
        @ptrCast(@alignCast(p))));
                    }
                } else {
                    if (verbose != 0) {
                        _ =
        fprintf(__stderrp, "constraint %d (%s) fails to parse\n",
        nr, c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1))))));
                    }
                    r = null;
                    break;
                }
            }
        }
    }
    return r;
}
pub fn clone_bound(arg_b: [*c]Bound) callconv(.c) [*c]Bound {
    var b = arg_b;
    _ = &b;
    var r: [*c]Bound = undefined;
    _ = &r;
    var n: [*c]Bound = undefined;
    _ = &n;
    var cloned: [*c]Bound = null;
    _ = &cloned;
    {
        r = b;
        while (r != null) : (r = r.*.nxt) {
            n = get_bound();
            n.*.bdef = r.*.bdef;
            n.*.ref = r.*.ref;
            n.*.aref = r.*.aref;
            n.*.nxt = cloned;
            cloned = n;
        }
    }
    return cloned;
}
pub fn set_union(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
var __zibra_v26004_a: @TypeOf(arg_a) = undefined;
var __zibra_v26010_b: @TypeOf(arg_b) = undefined;
var __zibra_v26018_m: [*c]Match = undefined;
var __zibra_v26026_p: [*c]Match = undefined;
var __zibra_v26034_q: [*c]Match = undefined;
var __zibra_v26042_n: [*c]Named = undefined;
var __zibra_v26050_om: [*c]Match = undefined;
var __zibra_v26057_cnt: c_int = undefined;
var __zibra_pc: usize = 37;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
_ = printf("%d matches stored in %s\n",
__zibra_v26057_cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
set_report(__stdoutp, __zibra_v26057_cnt, @ptrCast(@alignCast(&SetName)));
__zibra_pc = 0; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if ((!(json_format != 0) and !(no_match
!= 0)) and !(no_display != 0)) 2
else 0; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (gui != 0) 1 else 3; continue :__zibra_machine;
},
5 => {
matches = __zibra_v26050_om;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc = 18; continue :__zibra_machine;

},
7 => {
__zibra_v26034_q = __zibra_v26010_b;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (__zibra_v26034_q == __zibra_v26004_a) 7 else 5; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (__zibra_v26018_m != null) 17 else 8; continue :__zibra_machine;
},
10 => {
__zibra_v26018_m = __zibra_v26018_m.*.nxt;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v26057_cnt += 1;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_v26042_n.*.m = __zibra_v26026_p;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_v26026_p.*.nxt = __zibra_v26042_n.*.m;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v26026_p.*.bind = clone_bound(__zibra_v26018_m.*.bind);
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v26026_p.*.upto = __zibra_v26018_m.*.upto;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v26026_p.*.from = __zibra_v26018_m.*.from;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v26026_p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v26018_m = __zibra_v26034_q;
__zibra_pc = 9; continue :__zibra_machine;
},
19 => {
__zibra_v26042_n = namedset;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
new_named_set(@ptrCast(@alignCast(&SetName)));
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
matches = null;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
_ = &__zibra_v26057_cnt;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v26057_cnt = 0;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
_ = &__zibra_v26050_om;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v26050_om = matches;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
_ = &__zibra_v26042_n;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_v26042_n = undefined;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
_ = &__zibra_v26034_q;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v26034_q = __zibra_v26004_a;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
_ = &__zibra_v26026_p;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_v26026_p = undefined;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
_ = &__zibra_v26018_m;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_v26018_m = undefined;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
_ = &__zibra_v26010_b;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_v26010_b = arg_b;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
_ = &__zibra_v26004_a;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v26004_a = arg_a;
__zibra_pc = 36; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn has_element(arg_b: [*c]Match, arg_m: [*c]Match) callconv(.c) c_int {
    var b = arg_b;
    _ = &b;
    var m = arg_m;
    _ = &m;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.from == m.*.from) and (n.*.upto == m.*.upto)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn set_difference(arg_a: [*c]Match, arg_b: [*c]Match, arg_how: c_int) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var how = arg_how;
    _ = &how;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var n: [*c]Named = undefined;
    _ = &n;
    var om: [*c]Match = matches;
    _ = &om;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (has_element(b, m) == how) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d matches stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(__stderrp, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn copy_set(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "copy_set".*;
    };
    _ = &static_local___func__;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var n: [*c]Named = undefined;
    _ = &n;
    var x: [*c]Named = undefined;
    _ = &x;
    var om: [*c]Match = matches;
    _ = &om;
    var cnt: c_int = 0;
    _ = &cnt;
    x = findset(s, 0);
    if (__builtin.expect(@as(c_long, @intFromBool(!(x != null))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_te.c", 2764, "x");
    } else _ = @as(c_int, 0);
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    matches = om;
    n = namedset;
    n.*.msg = x.*.msg;
    {
        m = x.*.m;
        while (m != null) : (m = m.*.nxt) {
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(__stderrp, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn a_contains_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.from >= a.*.from) and (n.*.upto <= a.*.upto)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn a_meets_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    var p: [*c]Prim = undefined;
    _ = &p;
    if (!(a.*.upto != null)) {
        return 0;
    }
    p = a.*.upto.*.nxt;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if (n.*.from == p) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn a_precedes_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.upto != null) and (n.*.upto < a.*.from)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn a_overlaps_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if (((a.*.from < n.*.from) and (a.*.upto >= n.*.from)) and (a.*.upto <= n.*.upto)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn set_during(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_contains_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(__stderrp, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn set_meets(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_meets_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(__stderrp, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn set_precedes(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_precedes_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(__stderrp, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn set_overlaps(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_overlaps_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(__stderrp, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn strip_quotes(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    if ((@as(c_int, s.*) == @as(c_int, '"')) or (@as(c_int, s.*) == @as(c_int, '\''))) {
        _ =
        __memcpy_chk(@ptrCast(@alignCast(s)),
        @ptrCast(@alignCast(s + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1))))))), strlen(s), __zibra_object_size(s,
        0));
    }
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        if ((@as(c_int, s.*) == @as(c_int, '"')) or (@as(c_int, s.*) == @as(c_int, '\''))) {
            if (@as(c_int, (s + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '\x00'))
        {
                s.* = '\x00';
                break;
            } else {
                s.* = ' ';
            }
        }
        s += 1;
    }
}
pub fn new_subset(arg_s: [*c]const u8, arg_lst: [*c]Prim) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var lst = arg_lst;
    _ = &lst;
    var nm: [*c]Prim = undefined;
    _ = &nm;
    {
        nm = lst;
        while (nm != null) : (nm = nm.*.nxt) {
            add_pattern(s, "subset", nm.*.jmp, nm.*.bound, 0);
        }
    }
}
pub fn set_slice(arg_Target: [*c]const
u8, arg_Source: [*c]const u8, arg_Constraint:
[*c]u8) callconv(.c) void {
    var Target = arg_Target;
    _ = &Target;
    var Source = arg_Source;
    _ = &Source;
    var Constraint = arg_Constraint;
    _ = &Constraint;
    var c: Lextok = undefined;
    _ = &c;
    var d: [*c]Lextok = undefined;
    _ = &d;
    var x: [*c]Named = undefined;
    _ = &x;
    x = findset(Source, 1);
    if (!(x != null)) {
        return;
    }
    while ((@as(c_int, Constraint.*)
    == @as(c_int, ' ')) or (@as(c_int,
    Constraint.*) == @as(c_int, '\t')))
    {
        Constraint += 1;
    }
    if (@as(c_int, Constraint.*) == @as(c_int, '(')) {
        d = parse_constraint(Constraint);
    } else {
        set_string_type(&c, Constraint);
        d = &c;
    }
    clone_set(x, d);
    slice_set(x, d, 1);
    new_subset(Target, x.*.cloned);
}
pub fn clone_set(arg_x: [*c]Named, arg_constraint: [*c]Lextok) callconv(.c) void {
    var x = arg_x;
    _ = &x;
    var constraint = arg_constraint;
    _ = &constraint;
    var q: [*c]Prim = null;
    _ = &q;
    var y: [*c]Match = undefined;
    _ = &y;
    var r: [*c]Prim = undefined;
    _ = &r;
    var b: [*c]Bound = undefined;
    _ = &b;
    var n: c_int = undefined;
    _ = &n;
    if (((x.*.cloned != null) and
    (@as(?*anyopaque, @ptrCast(@alignCast(constraint)))
    == @as(?*anyopaque, null))) and (x.*.constraint
    == @as(c_int, 0))) {
        return;
    }
    {
        y = x.*.m;
        while (y != null) : (y = y.*.nxt) {
            r = @ptrCast(@alignCast(emalloc(@sizeOf(Prim), 144)));
            r.*.txt = @as([*c]u8, @constCast("Pattern"));
            r.*.typ = x.*.nm;
            r.*.fnm = if (y.*.from != null) y.*.from.*.fnm else @as([*c]u8, @constCast("fnm"));
            r.*.lnr = if (y.*.from != null) y.*.from.*.lnr else @as(c_int, 0);
            r.*.seq = blk: {
                const ref = &Seq;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            };
            r.*.jmp = y.*.from;
            r.*.bound = y.*.upto;
            if (y.*.bind != null) {
                n = 0;
                {
                    b = y.*.bind;
                    while ((b != null) and (n < @as(c_int, 4))) : (b = b.*.nxt) {
                        if ((b.*.bdef != null) and (b.*.ref != null)) {
                            r.*.mbnd[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &n;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ] = b.*.bdef;
                            r.*.mbnd[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &n;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ] = b.*.ref;
                        }
                        if (b == b.*.nxt) {
                            b.*.nxt = null;
                            _ = fprintf(__stderrp, "internal error: clone_set\n");
                        }
                    }
                }
            }
            r.*.nxt = q;
            if (q != null) {
                q.*.prv = r;
            }
            q = r;
        }
    }
    x.*.cloned = q;
    x.*.constraint =
    @intFromBool(@as(?*anyopaque, @ptrCast(@alignCast(constraint)))
    != @as(?*anyopaque, null));
}
pub fn clone_all(arg_constraint: [*c]Lextok, arg_ix: c_int) callconv(.c) [*c]Prim {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var constraint = arg_constraint;
    _ = &constraint;
    var ix = arg_ix;
    _ = &ix;
    var x: [*c]Named = undefined;
    _ = &x;
    var t: [*c]Prim = undefined;
    _ = &t;
    var h: [*c]Prim = null;
    _ = &h;
    {
        x = namedset;
        while (x != null) : (x = x.*.nxt) {
            clone_set(x, constraint);
            if (x.*.cloned != null) {
                if (h != null) {
                    t = x.*.cloned;
                    while (t.*.nxt != null) {
                        t = t.*.nxt;
                    }
                    t.*.nxt = h;
                }
                h = x.*.cloned;
                x.*.cloned = null;
            }
        }
    }
    if (!(h != null)) {
        h = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 143)));
        h.*.seq = 0;
    }
    return h;
}
pub fn pe_search_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var ix = arg_ix;
    _ = &ix;
    pe_search(from, upto, ix);
}
pub fn pe_search_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    pe_search_range(from, upto, i.*);
    return null;
}
pub fn pe_search(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
var __zibra_v28680_from: @TypeOf(arg_from) = undefined;
var __zibra_v28686_upto: @TypeOf(arg_upto) = undefined;
var __zibra_v28692_ix: @TypeOf(arg_ix) = undefined;
const __zibra_v28698_static_local___func__ = struct {
        const __func__: [9:0]u8 = "pe_search".*;
    };
var __zibra_v28713_c: [*c]List = undefined;
var __zibra_v28721_t: [*c]Trans = undefined;
var __zibra_v28729_s: [*c]State = undefined;
var __zibra_v28736_dummy: Trans = undefined;
var __zibra_v28744_m: [*c]u8 = undefined;
var __zibra_v28752_p: [*c]u8 = undefined;
var __zibra_v28759_anychange: c_int = undefined;
var __zibra_v28766_mustbreak: c_int = undefined;
var __zibra_v28773_rx: c_int = undefined;
var __zibra_v28780_tmx: c_int = undefined;
var __zibra_v31884_b: [*c]Store = undefined;
var __zibra_v31414_nr: c_int = undefined;
var __zibra_v30648_r: [*c]Range = undefined;
var __zibra_v30764_z: [*c]regex_t = undefined;
var __zibra_v31122_z: [*c]regex_t = undefined;
var __zibra_v30372_mismatch: c_int = undefined;
var __zibra_v29841_mismatch: c_int = undefined;
var __zibra_v28953_place: [*c]Prim = undefined;
var __zibra_pc: usize = 284;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_pc =
if ((thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur
!= null) and (thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].tcur.*.seq
<= __zibra_v28686_upto.*.seq)) 255
else 0; continue :__zibra_machine;
},
2 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur
= thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur.*.nxt;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if (thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now
!= null) 243 else 2; continue :__zibra_machine;
},
4 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now
= thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.nxt;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].fullmatch = 0;
__zibra_pc = 2; continue :__zibra_machine;
},
6 => {
__zibra_pc =
if (thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].fullmatch
!= 0) 5 else 4; continue :__zibra_machine;
},
7 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].current
= @as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].current;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (__zibra_v28759_anychange != 0) 7 else 2; continue :__zibra_machine;
},
9 => {
free_list(thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].current, __zibra_v28692_ix);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_v28766_mustbreak = 0;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (__zibra_v28713_c != null) 233 else 10; continue :__zibra_machine;
},
12 => {
__zibra_v28713_c = __zibra_v28713_c.*.nxt;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc = if (__zibra_v28721_t != null) 226 else 12; continue :__zibra_machine;
},
14 => {
__zibra_v28721_t = __zibra_v28721_t.*.nxt;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v28766_mustbreak = 0;
__zibra_pc = 12; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (__zibra_v28766_mustbreak != 0) 15 else 14; continue :__zibra_machine;
},
17 => {
__zibra_pc = 10; continue :__zibra_machine;

},
18 => {
_ = printf("\t\tgoto L (%d -> %d) anychange: %d\n",
__zibra_v28729_s.*.seq, __zibra_v28721_t.*.dest,
__zibra_v28759_anychange);
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_pc = if (verbose != 0) 18 else 17; continue :__zibra_machine;
},
20 => {
__zibra_pc =
if (is_accepting(__zibra_v28729_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))],
__zibra_v28721_t.*.dest, __zibra_v28692_ix)
!= 0) 19 else 16; continue :__zibra_machine;
},
21 => {
__zibra_v28759_anychange = 1;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
mk_active(__zibra_v28729_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))],
__zibra_v31884_b, __zibra_v28729_s.*.seq,
__zibra_v28721_t.*.dest, @as(c_int,
1) - thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].current,
__zibra_v28692_ix);
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
_ = printf("==%s:%d: New Binding: %s -> %s (%p)\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.fnm,
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.lnr,
__zibra_v28721_t.*.saveas, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt,
@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v31884_b))));
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc = if (verbose != 0) 23 else 22; continue :__zibra_machine;
},
25 => {
__zibra_v31884_b =
saveas(__zibra_v28729_s, __zibra_v28721_t.*.saveas,
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt,
__zibra_v28692_ix);
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
_ = &__zibra_v31884_b;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_v31884_b = undefined;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
mk_active(__zibra_v28729_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))],
null, __zibra_v28729_s.*.seq, __zibra_v28721_t.*.dest,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].current,
__zibra_v28692_ix);
__zibra_pc = 21; continue :__zibra_machine;
},
29 => {
__zibra_pc = if (__zibra_v28721_t.*.saveas != null) 27 else 28; continue :__zibra_machine;
},
30 => {
leave_state(__zibra_v28713_c.*.s.*.seq,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].current,
__zibra_v28692_ix);
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_v28766_mustbreak = 1;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc = if (__zibra_v28773_rx == @as(c_int, 2)) 31 else 29; continue :__zibra_machine;
},
33 => {
_ = printf("accepted\n");
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_pc = if (verbose != 0) 33 else 32; continue :__zibra_machine;
},
35 => {
_ = printf("rejected..\n");
__zibra_pc = 14; continue :__zibra_machine;
},
36 => {
__zibra_pc = if (verbose != 0) 35 else 14; continue :__zibra_machine;
},
37 => {
__zibra_pc =
if (!((thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_free.*.type
& @as(uint, 2)) != 0)) 36 else 34;
continue :__zibra_machine;
},
38 => {
__assert_rtn(@ptrCast(@alignCast(&__zibra_v28698_static_local___func__.__func__)),
"cobra_te.c", 3617, "thrl[ix].prim_free");
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = @as(c_int, 0);
__zibra_pc = 37; continue :__zibra_machine;
},
40 => {
__zibra_pc =
if (__builtin.expect(@as(c_long,
@intFromBool(!(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_free
!= null))), @as(c_long, 0)) != 0)
38 else 39; continue :__zibra_machine;
},
41 => {
_ = printf("\texplicit match of '%s' :: ", __zibra_v28744_m);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_pc = if (verbose != 0) 41 else 40; continue :__zibra_machine;
},
43 => {
__zibra_pc = if (__zibra_v28773_rx != 0) 42 else 29; continue :__zibra_machine;
},
44 => {
mark_prim(__zibra_v28713_c.*.s.*.seq, 2, __zibra_v28692_ix);
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__assert_rtn(@ptrCast(@alignCast(&__zibra_v28698_static_local___func__.__func__)),
"cobra_te.c", 3608, "thrl[ix].prim_stack");
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
_ = @as(c_int, 0);
__zibra_pc = 44; continue :__zibra_machine;
},
47 => {
__zibra_pc =
if (__builtin.expect(@as(c_long,
@intFromBool(!(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_stack
!= null))), @as(c_long, 0)) != 0)
45 else 46; continue :__zibra_machine;
},
48 => {
_ = printf("\texplicit match of %s\n", __zibra_v28744_m);
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (verbose != 0) 48 else 47; continue :__zibra_machine;
},
50 => {
__zibra_pc =
if (((@as(c_int, __zibra_v28744_m.*)
== @as(c_int, '{')) or (@as(c_int,
__zibra_v28744_m.*) == @as(c_int,
'('))) or (@as(c_int, __zibra_v28744_m.*)
== @as(c_int, '['))) 49 else 43;
continue :__zibra_machine;
},
51 => {
__zibra_pc = if (__zibra_v28721_t.*.match != 0) 50 else 29; continue :__zibra_machine;
},
52 => {
__zibra_pc =
if (@as(c_int, (__zibra_v28744_m
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) ==
@as(c_int, '\x00')) 51 else 29; continue
:__zibra_machine;
},
53 => {
__zibra_pc =
if (__zibra_v28721_t.*.match != @intFromBool(__zibra_v28780_tmx
!= @as(c_int, 0))) 52 else 16; continue
:__zibra_machine;
},
54 => {
__zibra_v28780_tmx = regexec(__zibra_v28721_t.*.t, __zibra_v28744_m, 0, null, 0);
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_v28780_tmx =
strcmp(__zibra_v28744_m, __zibra_v28752_p
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 53; continue :__zibra_machine;
},
56 => {
__zibra_v28780_tmx = strncmp(__zibra_v28744_m, "const", 5);
__zibra_pc = 53; continue :__zibra_machine;
},
57 => {
__zibra_v28780_tmx = strcmp(__zibra_v28744_m, __zibra_v28752_p);
__zibra_pc = 53; continue :__zibra_machine;
},
58 => {
__zibra_pc =
if ((@as(c_int, __zibra_v28721_t.*.pat.*)
== @as(c_int, '@')) and (strcmp(__zibra_v28752_p,
"const") == @as(c_int, 0))) 56 else
57; continue :__zibra_machine;
},
59 => {
__zibra_pc =
if (@as(c_int, __zibra_v28752_p.*)
== @as(c_int, '\\')) 55 else 58;
continue :__zibra_machine;
},
60 => {
__zibra_pc =
if ((@as(c_int, __zibra_v28752_p.*)
== @as(c_int, '/')) and (strlen(__zibra_v28752_p)
> @as(usize, 1))) 54 else 59; continue
:__zibra_machine;
},
61 => {
__zibra_v28752_p =
__zibra_v28721_t.*.pat + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1)))));
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_v28744_m = tp_desc(thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.typ);
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v28752_p = @as([*c]u8, @constCast("{"));
__zibra_pc = 60; continue :__zibra_machine;
},
64 => {
__zibra_pc =
if (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.curly)
== __zibra_v31414_nr) 63 else 60;
continue :__zibra_machine;
},
65 => {
__zibra_v28752_p = @as([*c]u8, @constCast("("));
__zibra_pc = 60; continue :__zibra_machine;
},
66 => {
__zibra_pc =
if (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.round)
== __zibra_v31414_nr) 65 else 60;
continue :__zibra_machine;
},
67 => {
__zibra_v28752_p = @as([*c]u8, @constCast("["));
__zibra_pc = 60; continue :__zibra_machine;
},
68 => {
__zibra_pc =
if (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.bracket)
== __zibra_v31414_nr) 67 else 60;
continue :__zibra_machine;
},
69 => {
__zibra_pc = switch (@as(c_int, __zibra_v28752_p[@as(c_int, 0)])) {
@as(c_int, '{') => 64,
@as(c_int, '(') => 66,
@as(c_int, '[') => 68,
else => 60,
}; continue :__zibra_machine;
},
70 => {
_ = &__zibra_v31414_nr;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_v31414_nr = atoi(&__zibra_v28752_p[@as(c_int, 2)]);
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_pc =
if ((@as(c_int, __zibra_v28752_p[@as(c_int,
1)]) == @as(c_int, '@')) and (isdigit(__zibra_v28752_p
[@as(c_int, 2)]) != 0)) 71 else 60;
continue :__zibra_machine;
},
73 => {
__zibra_v28752_p = __zibra_v28721_t.*.pat;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v28744_m = thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_pc =
if (@as(c_int, __zibra_v28721_t.*.pat.*)
== @as(c_int, '@')) 62 else 74; continue
:__zibra_machine;
},
76 => {
__zibra_pc = if (__zibra_v30648_r != null) 109 else 14; continue :__zibra_machine;
},
77 => {
__zibra_v30648_r = __zibra_v30648_r.*.@"or";
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_pc = 29; continue :__zibra_machine;

},
79 => {
_ = printf(" matched\n");
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_pc = if (verbose != 0) 79 else 78; continue :__zibra_machine;
},
81 => {
_ = printf(" not matched\n");
__zibra_pc = 77; continue :__zibra_machine;
},
82 => {
__zibra_pc = if (verbose != 0) 81 else 77; continue :__zibra_machine;
},
83 => {
__zibra_pc =
if (recall(__zibra_v28713_c.*.s,
&__zibra_v28736_dummy, __zibra_v28744_m,
__zibra_v28692_ix) != 0) 80 else
82; continue :__zibra_machine;
},
84 => {
_ = printf("\tbound var ref '%s' vs '%s'\n", __zibra_v28752_p, __zibra_v28744_m);
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_pc = if (verbose != 0) 84 else 83; continue :__zibra_machine;
},
86 => {
__zibra_v28736_dummy.recall =
__zibra_v28752_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
__zibra_pc = 29; continue :__zibra_machine;

},
88 => {
__zibra_pc =
if (strcmp(__zibra_v28744_m, __zibra_v28752_p)
== @as(c_int, 0)) 87 else 77; continue
:__zibra_machine;
},
89 => {
__zibra_pc =
if ((@as(c_int, __zibra_v28752_p.*)
== @as(c_int, ':')) and (@as(c_int,
(__zibra_v28752_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
@as(c_int, '\x00'))) 86 else 88;
continue :__zibra_machine;
},
90 => {
__zibra_pc = 29; continue :__zibra_machine;

},
91 => {
_ = printf("regex matches -> accept\n");
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
__zibra_pc = if (verbose != 0) 91 else 90; continue :__zibra_machine;
},
93 => {
__zibra_pc = if (__zibra_v28780_tmx == @as(c_int, 0)) 92 else 89; continue :__zibra_machine;
},
94 => {
__zibra_v28780_tmx =
if (__zibra_v30764_z != null) regexec(__zibra_v30764_z,
__zibra_v28744_m, 0, null, 0) else
@as(c_int, 0);
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
_ = &__zibra_v30764_z;
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
__zibra_v30764_z =
te_regstart(__zibra_v28752_p + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1))))), 2, __zibra_v28692_ix);
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
__zibra_v28780_tmx =
strcmp(__zibra_v28744_m, __zibra_v28752_p
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 93; continue :__zibra_machine;
},
98 => {
__zibra_v28780_tmx = strncmp(__zibra_v28744_m, "const", 5);
__zibra_pc = 93; continue :__zibra_machine;
},
99 => {
__zibra_v28780_tmx = strcmp(__zibra_v28744_m, __zibra_v28752_p);
__zibra_pc = 93; continue :__zibra_machine;
},
100 => {
__zibra_pc =
if ((@as(c_int, __zibra_v30648_r.*.pat.*)
== @as(c_int, '@')) and (strcmp(__zibra_v28752_p,
"const") == @as(c_int, 0))) 98 else
99; continue :__zibra_machine;
},
101 => {
__zibra_pc =
if (@as(c_int, __zibra_v28752_p.*)
== @as(c_int, '\\')) 97 else 100;
continue :__zibra_machine;
},
102 => {
__zibra_pc =
if ((@as(c_int, __zibra_v28752_p.*)
== @as(c_int, '/')) and (strlen(__zibra_v28752_p)
> @as(usize, 1))) 96 else 101; continue
:__zibra_machine;
},
103 => {
__zibra_v28752_p =
__zibra_v30648_r.*.pat + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1)))));
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v28744_m = tp_desc(thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.typ);
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_pc = 29; continue :__zibra_machine;

},
106 => {
__zibra_pc =
if (strcmp(__zibra_v28752_p, ".")
== @as(c_int, 0)) 105 else 102; continue
:__zibra_machine;
},
107 => {
__zibra_v28752_p = __zibra_v30648_r.*.pat;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_v28744_m = thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt;
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
__zibra_pc =
if (@as(c_int, __zibra_v30648_r.*.pat.*)
== @as(c_int, '@')) 104 else 108;
continue :__zibra_machine;
},
110 => {
__zibra_v30648_r = __zibra_v28721_t.*.@"or";
__zibra_pc = 76; continue :__zibra_machine;
},
111 => {
__zibra_pc = 29; continue :__zibra_machine;

},
112 => {
__zibra_pc = if (__zibra_v30648_r != null) 14 else 111; continue :__zibra_machine;
},
113 => {
__zibra_pc = if (__zibra_v30648_r != null) 140 else 112; continue :__zibra_machine;
},
114 => {
__zibra_v30648_r = __zibra_v30648_r.*.@"or";
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
__zibra_pc =
if ((strcmp(__zibra_v28744_m, __zibra_v28752_p)
== @as(c_int, 0)) or ((strcmp(__zibra_v28752_p,
"const") == @as(c_int, 0)) and (strncmp(__zibra_v28744_m,
"const", 5) == @as(c_int, 0)))) 112
else 114; continue :__zibra_machine;
},
116 => {
__zibra_v28752_p =
__zibra_v30648_r.*.pat + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1)))));
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_v28744_m = tp_desc(thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.typ);
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
_ = printf(" matching\n");
__zibra_pc = 114; continue :__zibra_machine;
},
119 => {
__zibra_pc = if (verbose != 0) 118 else 114; continue :__zibra_machine;
},
120 => {
_ = printf(" not matching\n");
__zibra_pc = 112; continue :__zibra_machine;
},
121 => {
__zibra_pc = if (verbose != 0) 120 else 112; continue :__zibra_machine;
},
122 => {
__zibra_pc =
if (recall(__zibra_v28713_c.*.s,
&__zibra_v28736_dummy, __zibra_v28744_m,
__zibra_v28692_ix) != 0) 119 else
121; continue :__zibra_machine;
},
123 => {
_ = printf("\tbound var ^'%s' vs '%s'\t", __zibra_v28752_p, __zibra_v28744_m);
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
__zibra_pc = if (verbose != 0) 123 else 122; continue :__zibra_machine;
},
125 => {
__zibra_v28736_dummy.recall =
__zibra_v28752_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
__zibra_pc =
if (strcmp(__zibra_v28744_m, __zibra_v28752_p)
== @as(c_int, 0)) 112 else 114; continue
:__zibra_machine;
},
127 => {
__zibra_pc =
if ((@as(c_int, __zibra_v28752_p.*)
== @as(c_int, ':')) and (@as(c_int,
(__zibra_v28752_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
@as(c_int, '\x00'))) 125 else 126;
continue :__zibra_machine;
},
128 => {
_ = printf("regex matches -> reject\n");
__zibra_pc = 112; continue :__zibra_machine;
},
129 => {
__zibra_pc = if (verbose != 0) 128 else 112; continue :__zibra_machine;
},
130 => {
__zibra_pc = if (__zibra_v28780_tmx == @as(c_int, 0)) 129 else 127; continue :__zibra_machine;
},
131 => {
__zibra_v28780_tmx =
if (__zibra_v31122_z != null) regexec(__zibra_v31122_z,
__zibra_v28744_m, 0, null, 0) else
@as(c_int, 0);
__zibra_pc = 130; continue :__zibra_machine;
},
132 => {
_ = &__zibra_v31122_z;
__zibra_pc = 131; continue :__zibra_machine;
},
133 => {
__zibra_v31122_z =
te_regstart(__zibra_v28752_p + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1))))), 3, __zibra_v28692_ix);
__zibra_pc = 132; continue :__zibra_machine;
},
134 => {
__zibra_v28780_tmx =
strcmp(__zibra_v28744_m, __zibra_v28752_p
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 130; continue :__zibra_machine;
},
135 => {
__zibra_v28780_tmx = strcmp(__zibra_v28744_m, __zibra_v28752_p);
__zibra_pc = 130; continue :__zibra_machine;
},
136 => {
__zibra_pc =
if (@as(c_int, __zibra_v28752_p.*)
== @as(c_int, '\\')) 134 else 135;
continue :__zibra_machine;
},
137 => {
__zibra_pc =
if ((@as(c_int, __zibra_v28752_p.*)
== @as(c_int, '/')) and (strlen(__zibra_v28752_p)
> @as(usize, 1))) 133 else 136; continue
:__zibra_machine;
},
138 => {
__zibra_v28752_p = __zibra_v30648_r.*.pat;
__zibra_pc = 137; continue :__zibra_machine;
},
139 => {
__zibra_v28744_m = thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt;
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_pc =
if (@as(c_int, __zibra_v30648_r.*.pat.*)
== @as(c_int, '@')) 117 else 139;
continue :__zibra_machine;
},
141 => {
__zibra_v30648_r = __zibra_v28721_t.*.@"or";
__zibra_pc = 113; continue :__zibra_machine;
},
142 => {
__zibra_pc = if (__zibra_v28721_t.*.match != 0) 110 else 141; continue :__zibra_machine;
},
143 => {
_ = &__zibra_v30648_r;
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
__zibra_v30648_r = undefined;
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_pc = if (__zibra_v28721_t.*.@"or" != null) 144 else 75; continue :__zibra_machine;
},
146 => {
__zibra_pc = 10; continue :__zibra_machine;

},
147 => {
__zibra_pc =
if (is_accepting(__zibra_v28729_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))],
__zibra_v28721_t.*.dest, __zibra_v28692_ix)
!= 0) 146 else 14; continue :__zibra_machine;
},
148 => {
__zibra_v28759_anychange = 1;
__zibra_pc = 147; continue :__zibra_machine;
},
149 => {
mk_active(__zibra_v28729_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))],
null, __zibra_v28729_s.*.seq, __zibra_v28721_t.*.dest,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].current,
__zibra_v28692_ix);
__zibra_pc = 148; continue :__zibra_machine;
},
150 => {
_ = printf("accepted (%d)\n", thrl
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_free.*.type);
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
__zibra_pc = if (verbose != 0) 150 else 149; continue :__zibra_machine;
},
152 => {
_ = printf("rejected.\n");
__zibra_pc = 14; continue :__zibra_machine;
},
153 => {
__zibra_pc = if (verbose != 0) 152 else 14; continue :__zibra_machine;
},
154 => {
__zibra_pc =
if (!((thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_free.*.type
& @as(uint, 1)) != 0) or (__zibra_v30372_mismatch
!= 0)) 153 else 151; continue :__zibra_machine;
},
155 => {
__zibra_v30372_mismatch =
check_match(__zibra_v28729_s.*.seq,
1, __zibra_v30372_mismatch, __zibra_v28692_ix);
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
__zibra_v30372_mismatch =
@intFromBool(!((thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_free.*.i_state
& @as(uint, @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v28729_s.*.seq)))))
!= 0));
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
__zibra_v30372_mismatch =
@intFromBool(@as(ulong, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_free.*.i_state)
!= @as(ulong, @bitCast(@as(c_long,
__zibra_v28729_s.*.seq))));
__zibra_pc = 155; continue :__zibra_machine;
},
158 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
156 else 157; continue :__zibra_machine;
},
159 => {
__assert_rtn(@ptrCast(@alignCast(&__zibra_v28698_static_local___func__.__func__)),
"cobra_te.c", 3400, "thrl[ix].prim_free");
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
_ = @as(c_int, 0);
__zibra_pc = 158; continue :__zibra_machine;
},
161 => {
__zibra_pc =
if (__builtin.expect(@as(c_long,
@intFromBool(!(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_free
!= null))), @as(c_long, 0)) != 0)
159 else 160; continue :__zibra_machine;
},
162 => {
_ = printf("\timplicit ^ MATCH of '%s' :: ",
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt);
__zibra_pc = 161; continue :__zibra_machine;
},
163 => {
__zibra_pc = if (verbose != 0) 162 else 161; continue :__zibra_machine;
},
164 => {
_ = &__zibra_v30372_mismatch;
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
__zibra_v30372_mismatch = undefined;
__zibra_pc = 164; continue :__zibra_machine;
},
166 => {
__zibra_pc =
if (!(__zibra_v28721_t.*.match !=
0) and (__zibra_v28773_rx != 0))
165 else 149; continue :__zibra_machine;
},
167 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_stack.*.i_state
|= @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v28729_s.*.seq)));
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_stack.*.i_state
= @bitCast(@as(c_int, __zibra_v28729_s.*.seq));
__zibra_pc = 166; continue :__zibra_machine;
},
169 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
167 else 168; continue :__zibra_machine;
},
170 => {
mark_prim(__zibra_v28713_c.*.s.*.seq, 1, __zibra_v28692_ix);
__zibra_pc = 169; continue :__zibra_machine;
},
171 => {
__assert_rtn(@ptrCast(@alignCast(&__zibra_v28698_static_local___func__.__func__)),
"cobra_te.c", 3385, "thrl[ix].prim_stack");
__zibra_pc = 170; continue :__zibra_machine;
},
172 => {
_ = @as(c_int, 0);
__zibra_pc = 170; continue :__zibra_machine;
},
173 => {
__zibra_pc =
if (__builtin.expect(@as(c_long,
@intFromBool(!(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_stack
!= null))), @as(c_long, 0)) != 0)
171 else 172; continue :__zibra_machine;
},
174 => {
_ = printf("\timplicit ^ match of %s\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt);
__zibra_pc = 173; continue :__zibra_machine;
},
175 => {
__zibra_pc = if (verbose != 0) 174 else 173; continue :__zibra_machine;
},
176 => {
__zibra_pc =
if (!(__zibra_v28721_t.*.match !=
0) and (((@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '{'))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '(')))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '['))))
175 else 166; continue :__zibra_machine;
},
177 => {
__zibra_pc =
if (recall(__zibra_v28713_c.*.s,
__zibra_v28721_t, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt,
__zibra_v28692_ix) != 0) 176 else
14; continue :__zibra_machine;
},
178 => {
__zibra_pc = if (__zibra_v28721_t.*.recall != null) 177 else 145; continue :__zibra_machine;
},
179 => {
__zibra_pc = 10; continue :__zibra_machine;

},
180 => {
__zibra_pc =
if (is_accepting(__zibra_v28729_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))],
__zibra_v28721_t.*.dest, __zibra_v28692_ix)
!= 0) 179 else 14; continue :__zibra_machine;
},
181 => {
__zibra_v28759_anychange = 1;
__zibra_pc = 180; continue :__zibra_machine;
},
182 => {
mk_active(__zibra_v28729_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))],
null, __zibra_v28729_s.*.seq, __zibra_v28721_t.*.dest,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].current,
__zibra_v28692_ix);
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now
= thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.prv;
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
_ = fprintf(__stderrp, "%s:%d: re error for . (s%d->s%d) <%p>\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur.*.fnm,
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur.*.lnr,
__zibra_v28729_s.*.seq, __zibra_v28721_t.*.dest,
@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v28721_t.*.nxt))));
__zibra_pc = 12; continue :__zibra_machine;
},
185 => {
__zibra_pc =
if (thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.prv
!= null) 183 else 184; continue :__zibra_machine;
},
186 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_stack.*.i_state
|= @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v28729_s.*.seq)));
__zibra_pc = 182; continue :__zibra_machine;
},
187 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_stack.*.i_state
= @bitCast(@as(c_int, __zibra_v28729_s.*.seq));
__zibra_pc = 182; continue :__zibra_machine;
},
188 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
186 else 187; continue :__zibra_machine;
},
189 => {
mark_prim(__zibra_v28713_c.*.s.*.seq, 1, __zibra_v28692_ix);
__zibra_pc = 188; continue :__zibra_machine;
},
190 => {
__assert_rtn(@ptrCast(@alignCast(&__zibra_v28698_static_local___func__.__func__)),
"cobra_te.c", 3317, "thrl[ix].prim_stack");
__zibra_pc = 189; continue :__zibra_machine;
},
191 => {
_ = @as(c_int, 0);
__zibra_pc = 189; continue :__zibra_machine;
},
192 => {
__zibra_pc =
if (__builtin.expect(@as(c_long,
@intFromBool(!(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_stack
!= null))), @as(c_long, 0)) != 0)
190 else 191; continue :__zibra_machine;
},
193 => {
_ = printf("\timplicit . match of %s\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt);
__zibra_pc = 192; continue :__zibra_machine;
},
194 => {
__zibra_pc = if (verbose != 0) 193 else 192; continue :__zibra_machine;
},
195 => {
_ = printf("rejected [%d %d %d]\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_free.*.type,
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_free.*.i_state,
__zibra_v28729_s.*.seq);
__zibra_pc = 14; continue :__zibra_machine;
},
196 => {
__zibra_pc = if (verbose != 0) 195 else 14; continue :__zibra_machine;
},
197 => {
_ = printf("accepted (%d)\n", thrl
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_free.*.type);
__zibra_pc = 182; continue :__zibra_machine;
},
198 => {
__zibra_pc = if (verbose != 0) 197 else 182; continue :__zibra_machine;
},
199 => {
__zibra_pc =
if (!((thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].prim_free.*.type
& @as(uint, 1)) != 0) or (__zibra_v29841_mismatch
!= 0)) 196 else 198; continue :__zibra_machine;
},
200 => {
__zibra_v29841_mismatch =
check_match(__zibra_v28729_s.*.seq,
1, __zibra_v29841_mismatch, __zibra_v28692_ix);
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_v29841_mismatch =
@intFromBool(!((thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_free.*.i_state
& @as(uint, @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v28729_s.*.seq)))))
!= 0));
__zibra_pc = 200; continue :__zibra_machine;
},
202 => {
__zibra_v29841_mismatch =
@intFromBool(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_free.*.i_state
!= @as(uint, @bitCast(@as(c_int,
__zibra_v28729_s.*.seq))));
__zibra_pc = 200; continue :__zibra_machine;
},
203 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
201 else 202; continue :__zibra_machine;
},
204 => {
__assert_rtn(@ptrCast(@alignCast(&__zibra_v28698_static_local___func__.__func__)),
"cobra_te.c", 3331, "thrl[ix].prim_free");
__zibra_pc = 203; continue :__zibra_machine;
},
205 => {
_ = @as(c_int, 0);
__zibra_pc = 203; continue :__zibra_machine;
},
206 => {
__zibra_pc =
if (__builtin.expect(@as(c_long,
@intFromBool(!(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].prim_free
!= null))), @as(c_long, 0)) != 0)
204 else 205; continue :__zibra_machine;
},
207 => {
_ = printf("\timplicit . match of '%s' :: ",
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt);
__zibra_pc = 206; continue :__zibra_machine;
},
208 => {
__zibra_pc = if (verbose != 0) 207 else 206; continue :__zibra_machine;
},
209 => {
_ = &__zibra_v29841_mismatch;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
__zibra_v29841_mismatch = undefined;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
__zibra_pc = if (__zibra_v28773_rx != 0) 210 else 182; continue :__zibra_machine;
},
212 => {
__zibra_pc =
if (((@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '{'))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '(')))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '[')))
194 else 211; continue :__zibra_machine;
},
213 => {
__zibra_pc = if (!(__zibra_v28721_t.*.match != 0)) 185 else 212; continue :__zibra_machine;
},
214 => {
__zibra_pc = if (!(__zibra_v28721_t.*.pat != null)) 213 else 178; continue :__zibra_machine;
},
215 => {
_ = printf("\tconstraint %d fails (S%d -> S%d) <%s>\n",
__zibra_v28721_t.*.cond, __zibra_v28729_s.*.seq,
__zibra_v28721_t.*.dest, thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt);
__zibra_pc = 14; continue :__zibra_machine;
},
216 => {
__zibra_pc = if (verbose != 0) 215 else 14; continue :__zibra_machine;
},
217 => {
_ = printf("\t%s:%d: '%s' constraint %d holds (%d) " ++
"(S%d -> S%d)\n", thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.fnm,
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.lnr,
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.txt,
__zibra_v28721_t.*.cond, (if (thrl
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.jmp
!= null) thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.jmp.*.lnr
else @as(c_int, 0)) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.lnr,
__zibra_v28729_s.*.seq, __zibra_v28721_t.*.dest);
__zibra_pc = 214; continue :__zibra_machine;
},
218 => {
__zibra_pc = if (verbose != 0) 217 else 214; continue :__zibra_machine;
},
219 => {
__zibra_pc =
if (!(evaluate(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now,
constraints[@bitCast(@as(isize, @intCast(__zibra_v28721_t.*.cond)))],
1, __zibra_v28692_ix) != 0)) 216
else 218; continue :__zibra_machine;
},
220 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].e_bindings
= __zibra_v28729_s.*.bindings[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))];
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_pc =
if ((has_positions != 0) and (__zibra_v28721_t.*.cond
!= 0)) 220 else 214; continue :__zibra_machine;
},
222 => {
_ = printf(" <constraint %d>\n", __zibra_v28721_t.*.cond);
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
_ = printf("\n");
__zibra_pc = 221; continue :__zibra_machine;
},
224 => {
__zibra_pc = if (__zibra_v28721_t.*.cond != 0) 222 else 223; continue :__zibra_machine;
},
225 => {
_ = printf("\tcheck %d->%d\t%s, pat: '%s',  %s,  " ++
"%s\t:: nxt S%d", __zibra_v28729_s.*.seq,
__zibra_v28721_t.*.dest, if (__zibra_v28721_t.*.match
!= 0) @as([*c]u8, @constCast("match"))
else @as([*c]u8, @constCast("-nomatch-")),
if (__zibra_v28721_t.*.pat != null)
__zibra_v28721_t.*.pat else @as([*c]u8,
@constCast(" -nopat- ")), if (__zibra_v28721_t.*.recall
!= null) @as([*c]u8, @constCast("recall"))
else @as([*c]u8, @constCast("-norecall-")),
if (__zibra_v28721_t.*.@"or" != null)
@as([*c]u8, @constCast("or")) else
@as([*c]u8, @constCast("no_or")),
if ((__zibra_v28713_c.*.nxt != null)
and (__zibra_v28713_c.*.nxt.*.s !=
null)) __zibra_v28713_c.*.nxt.*.s.*.seq
else -@as(c_int, 1));
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
__zibra_pc = if (verbose != 0) 225 else 221; continue :__zibra_machine;
},
227 => {
__zibra_v28721_t = __zibra_v28729_s.*.trans;
__zibra_pc = 13; continue :__zibra_machine;
},
228 => {
_ = printf("S%d: constraint does not hold\n", __zibra_v28729_s.*.seq);
__zibra_pc = 12; continue :__zibra_machine;
},
229 => {
__zibra_pc = if (verbose != 0) 228 else 12; continue :__zibra_machine;
},
230 => {
__zibra_pc =
if (!(evaluate(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now,
constraints[@bitCast(@as(isize, @intCast(__zibra_v28729_s.*.seq)))],
1, __zibra_v28692_ix) != 0)) 229
else 227; continue :__zibra_machine;
},
231 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].e_bindings
= __zibra_v28729_s.*.bindings[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))];
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
__zibra_pc =
if ((!(has_positions != 0) and (__zibra_v28729_s.*.seq
< @as(c_int, 256))) and (constraints
[@bitCast(@as(isize, @intCast(__zibra_v28729_s.*.seq)))]
!= null)) 231 else 227; continue
:__zibra_machine;
},
233 => {
__zibra_v28729_s = __zibra_v28713_c.*.s;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
__zibra_v28713_c =
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].curstates
[@bitCast(@as(isize, @intCast(thrl
[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].current)))];
__zibra_pc = 11; continue :__zibra_machine;
},
235 => {
show_curstate(__zibra_v28773_rx, __zibra_v28692_ix);
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
__zibra_pc = if (verbose != 0) 235 else 234; continue :__zibra_machine;
},
237 => {
__zibra_v28773_rx = check_level(__zibra_v28692_ix);
__zibra_pc = 236; continue :__zibra_machine;
},
238 => {
__zibra_v28773_rx = 0;
__zibra_pc = 236; continue :__zibra_machine;
},
239 => {
__zibra_pc =
if (@as(c_int, (thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].q_now.*.txt
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) ==
@as(c_int, '\x00')) 237 else 238;
continue :__zibra_machine;
},
240 => {
__zibra_v28759_anychange = 0;
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
_ = printf("stop match attempt at file boundary\n");
__zibra_pc = 2; continue :__zibra_machine;
},
242 => {
__zibra_pc = if (verbose != 0) 241 else 2; continue :__zibra_machine;
},
243 => {
__zibra_pc =
if (!(across_file_match != 0) and
(thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now.*.fnm
!= thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur.*.fnm))
242 else 240; continue :__zibra_machine;
},
244 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].q_now
= thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur;
__zibra_pc = 3; continue :__zibra_machine;
},
245 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur = __zibra_v28953_place;
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
stream = 2;
__zibra_pc = 244; continue :__zibra_machine;
},
247 => {
__zibra_pc =
if (add_stream(thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].tcur)
!= 0) 245 else 246; continue :__zibra_machine;
},
248 => {
_ = &__zibra_v28953_place;
__zibra_pc = 247; continue :__zibra_machine;
},
249 => {
__zibra_v28953_place = thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur;
__zibra_pc = 248; continue :__zibra_machine;
},
250 => {
__zibra_pc =
if ((stream == @as(c_int, 1)) and
((thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur.*.seq
+ @as(c_int, 100)) > plst.*.seq))
249 else 244; continue :__zibra_machine;
},
251 => {
clr_stacks(__zibra_v28692_ix);
__zibra_pc = 250; continue :__zibra_machine;
},
252 => {
copy_list(2, __zibra_v28692_ix, thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].current);
__zibra_pc = 251; continue :__zibra_machine;
},
253 => {
free_list(@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].current,
__zibra_v28692_ix);
__zibra_pc = 252; continue :__zibra_machine;
},
254 => {
free_list(thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].current, __zibra_v28692_ix);
__zibra_pc = 253; continue :__zibra_machine;
},
255 => {
__zibra_pc =
if ((Topmode != 0) and (thrl[@bitCast(@as(isize,
@intCast(__zibra_v28692_ix)))].tcur.*.mark
== @as(c_int, 0))) 2 else 254; continue
:__zibra_machine;
},
256 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v28692_ix)))].tcur = __zibra_v28680_from;
__zibra_pc = 1; continue :__zibra_machine;
},
257 => {
_ = __memset_chk(@ptrCast(@alignCast(&__zibra_v28736_dummy)),
0, @sizeOf(Trans), __zibra_object_size(&__zibra_v28736_dummy,
0));
__zibra_pc = 256; continue :__zibra_machine;
},
258 => {
_ = &__zibra_v28780_tmx;
__zibra_pc = 257; continue :__zibra_machine;
},
259 => {
__zibra_v28780_tmx = undefined;
__zibra_pc = 258; continue :__zibra_machine;
},
260 => {
_ = &__zibra_v28773_rx;
__zibra_pc = 259; continue :__zibra_machine;
},
261 => {
__zibra_v28773_rx = undefined;
__zibra_pc = 260; continue :__zibra_machine;
},
262 => {
_ = &__zibra_v28766_mustbreak;
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_v28766_mustbreak = 0;
__zibra_pc = 262; continue :__zibra_machine;
},
264 => {
_ = &__zibra_v28759_anychange;
__zibra_pc = 263; continue :__zibra_machine;
},
265 => {
__zibra_v28759_anychange = 0;
__zibra_pc = 264; continue :__zibra_machine;
},
266 => {
_ = &__zibra_v28752_p;
__zibra_pc = 265; continue :__zibra_machine;
},
267 => {
__zibra_v28752_p = undefined;
__zibra_pc = 266; continue :__zibra_machine;
},
268 => {
_ = &__zibra_v28744_m;
__zibra_pc = 267; continue :__zibra_machine;
},
269 => {
__zibra_v28744_m = undefined;
__zibra_pc = 268; continue :__zibra_machine;
},
270 => {
_ = &__zibra_v28736_dummy;
__zibra_pc = 269; continue :__zibra_machine;
},
271 => {
__zibra_v28736_dummy = undefined;
__zibra_pc = 270; continue :__zibra_machine;
},
272 => {
_ = &__zibra_v28729_s;
__zibra_pc = 271; continue :__zibra_machine;
},
273 => {
__zibra_v28729_s = undefined;
__zibra_pc = 272; continue :__zibra_machine;
},
274 => {
_ = &__zibra_v28721_t;
__zibra_pc = 273; continue :__zibra_machine;
},
275 => {
__zibra_v28721_t = undefined;
__zibra_pc = 274; continue :__zibra_machine;
},
276 => {
_ = &__zibra_v28713_c;
__zibra_pc = 275; continue :__zibra_machine;
},
277 => {
__zibra_v28713_c = undefined;
__zibra_pc = 276; continue :__zibra_machine;
},
278 => {
_ = &__zibra_v28698_static_local___func__;
__zibra_pc = 277; continue :__zibra_machine;
},
279 => {
_ = &__zibra_v28692_ix;
__zibra_pc = 278; continue :__zibra_machine;
},
280 => {
__zibra_v28692_ix = arg_ix;
__zibra_pc = 279; continue :__zibra_machine;
},
281 => {
_ = &__zibra_v28686_upto;
__zibra_pc = 280; continue :__zibra_machine;
},
282 => {
__zibra_v28686_upto = arg_upto;
__zibra_pc = 281; continue :__zibra_machine;
},
283 => {
_ = &__zibra_v28680_from;
__zibra_pc = 282; continue :__zibra_machine;
},
284 => {
__zibra_v28680_from = arg_from;
__zibra_pc = 283; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn json_convert(arg_s: [*c]const u8) c_int {
    var s = arg_s;
    _ = &s;
    var ns: [*c]Named = undefined;
    _ = &ns;
    var m: [*c]Match = undefined;
    _ = &m;
    var n: c_int = 0;
    _ = &n;
    ns = findset(s, 1);
    if ((ns != null) and (ns.*.m != null)) {
        m = matches;
        matches = ns.*.m;
        _ = do_markups(s);
        n = matches2marks(0);
        matches = m;
    }
    return n;
}
pub export fn undo_matches() void {
    var tmp: [*c]Match = undefined;
    _ = &tmp;
    tmp = matches;
    matches = old_matches;
    old_matches = tmp;
}
pub export fn patterns_create() void {
    var om: [*c]Match = matches;
    _ = &om;
    var p: [*c]Match = undefined;
    _ = &p;
    var w: [*c]Prim = undefined;
    _ = &w;
    var p_cnt: c_int = 0;
    _ = &p_cnt;
    var m_cnt: c_int = 0;
    _ = &m_cnt;
    matches = null;
    {
        w = prim;
        while (w != null) : (w = if (w != null) w.*.nxt else w) {
            if (w.*.mark == @as(c_int, 0)) {
                continue;
            }
            m_cnt += 1;
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = w;
            while ((w != null) and (w.*.mark != 0)) {
                w = w.*.nxt;
                m_cnt += 1;
            }
            p.*.upto = if ((w != null) and (w.*.prv != null)) w.*.prv else plst;
            p.*.nxt = matches;
            matches = p;
            p_cnt += 1;
        }
    }
    if (p_cnt > @as(c_int, 0)) {
        new_named_set(@ptrCast(@alignCast(&SetName)));
    }
    matches = om;
    if (gui != 0) {
        _ =
        printf("%d matches stored in %s (patterns_create)\n",
        p_cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else {
        if ((verbose != 0) or ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0))) {
            _ =
        printf("%d marks -> %d patterns stored in %s\n",
        m_cnt, p_cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
        }
    }
}
pub export fn patterns_json(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var q: [*c]Named = undefined;
    _ = &q;
    var m: [*c]Match = undefined;
    _ = &m;
    var t: [*c]u8 = undefined;
    _ = &t;
    var first_entry: c_int = 1;
    _ = &first_entry;
    q = findset(s, 0);
    if (!(q != null)) {
        if ((!(json_format != 0) and !(no_display != 0)) and !(no_match != 0)) {
            _ = fprintf(__stderrp, "pattern set '%s' not found\n", s);
        }
        return;
    }
    {
        m = q.*.m;
        while (m != null) : (m = m.*.nxt) {
            if ((has_suppress_tags != 0) and (matches_suppress(m.*.from, m.*.msg) != 0)) {
                if (verbose != 0) {
                    _ =
        fprintf(__stderrp, "%s:%d: warning suppressed by tag match\n",
        m.*.from.*.fnm, m.*.from.*.lnr);
                }
                continue;
            }
            if (m.*.msg != null) {
                _ =
        __strncpy_chk(@ptrCast(@alignCast(&json_msg)),
        m.*.msg, @sizeOf(@TypeOf(json_msg))
        -% @as(c_ulong, 1), __zibra_object_size(&json_msg,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
            } else if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                _ =
        __sprintf_chk(@ptrCast(@alignCast(&json_msg)),
        0, __zibra_object_size(&json_msg,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "lines %d..%d", m.*.from.*.lnr, m.*.upto.*.lnr);
            } else {
                _ =
        __sprintf_chk(@ptrCast(@alignCast(&json_msg)),
        0, __zibra_object_size(&json_msg,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%s:%d..%s:%d", m.*.from.*.fnm, m.*.from.*.lnr,
        m.*.upto.*.fnm, m.*.upto.*.lnr);
            }
            t = if (q.*.msg != null) q.*.msg else q.*.nm;
            json_match(s, t, @ptrCast(@alignCast(&json_msg)), m.*.from, m.*.upto, first_entry);
            first_entry = 0;
        }
    }
}
pub export fn patterns_list(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    if (strlen(s) > @as(usize, 0)) {
        patterns_show(findset(s, 1), -@as(c_int, 1));
    } else {
        _ = patterns_reversed(namedset, 1);
    }
}
pub export fn patterns_rename(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var q: [*c]Named = undefined;
    _ = &q;
    var p: [*c]u8 = s;
    _ = &p;
    if (!(s != null)) {
        _ = fprintf(__stderrp, "usage: ps rename A B\n");
        return;
    }
    while ((@as(c_int, p.*) != @as(c_int, ' ')) and (@as(c_int, p.*) != @as(c_int, '\x00'))) {
        p += 1;
    }
    if (@as(c_int, p.*) == @as(c_int, ' ')) {
        p.* = '\x00';
        p += 1;
    } else {
        _ = fprintf(__stderrp, "usage: ps rename A B\n");
        return;
    }
    q = findset(s, 1);
    if (q != null) {
        if (strlen(p) > strlen(s)) {
            q.*.nm = @ptrCast(@alignCast(emalloc(strlen(p) +% @as(usize, 1), 145)));
        }
        _ =
        __strcpy_chk(q.*.nm, p, __zibra_object_size(q.*.nm,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
    }
}
pub export fn patterns_delete() void {
    var q: [*c]Named = undefined;
    _ = &q;
    var pq: [*c]Named = null;
    _ = &pq;
    var r: [*c]Match = undefined;
    _ = &r;
    if ((strcmp(@ptrCast(@alignCast(&SetName)),
    "*") == @as(c_int, 0)) or (strcmp(@ptrCast(@alignCast(&SetName)),
    "all") == @as(c_int, 0))) {
        reverse_delete(namedset);
        namedset = null;
        return;
    }
    {
        q = namedset;
        while (q != null) : ({
            pq = q;
            q = q.*.nxt;
        }) {
            if ((strcmp(q.*.nm, @ptrCast(@alignCast(&SetName)))
        == @as(c_int, 0)) and (strlen(@ptrCast(@alignCast(&SetName)))
        == strlen(q.*.nm))) {
                if (pq != null) {
                    pq.*.nxt = q.*.nxt;
                } else {
                    namedset = q.*.nxt;
                }
                q.*.nxt = null;
                r = q.*.m;
                while (r != null) {
                    r = free_m(r);
                }
                if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
                    _ =
        printf("pattern set '%s' deleted\n",
        @as([*c]u8, @ptrCast(@alignCast(&SetName))));
                }
                return;
            }
        }
    }
    if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        _ =
        fprintf(__stderrp, "pattern set '%s' not found\n",
        @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    }
}
pub export fn dp_help() void {
    _ = printf("dp *\t\t\t# display all results from all current pattern sets\n");
    _ = printf("dp setname\t\t# display all results of one specific pattern set\n");
    _ = printf("dp [setname *] n\t\t# display only the n-th match\n");
    _ = printf("dp [setname *] N M\t# display only matches from N to M lines long\n");
    _ = printf("dp [setname *] n N M\t# display only " ++
    "the n-th match within the given length range\n");
    _ = printf("dp filter file.c\t# restrict output of dp commands to matches in file.c\n");
    _ = printf("dp filter off\t\t# remove filter from dp output\n");
    _ = printf("dp help\t\t\t# print this message\n");
    _ = printf("when used in 'terse' mode dp prints " ++
    "only the first and last 2 lines of each multi-line match\n");
}
pub export fn patterns_display(arg_te: [*c]const u8) void {
    var te = arg_te;
    _ = &te;
    var j: c_int = 0;
    _ = &j;
    var nr: c_int = undefined;
    _ = &nr;
    var a: c_int = undefined;
    _ = &a;
    var b: c_int = undefined;
    _ = &b;
    var c: c_int = undefined;
    _ = &c;
    var ns: [*c]Named = undefined;
    _ = &ns;
    var pm: [*c]Match = matches;
    _ = &pm;
    var nm: [512]u8 = undefined;
    _ = &nm;
    while ((@as(c_int, te[@bitCast(@as(isize,
    @intCast(j)))]) == @as(c_int, ' '))
    or (@as(c_int, te[@bitCast(@as(isize,
    @intCast(j)))]) == @as(c_int, '\t')))
    {
        j += 1;
    }
    if ((strncmp(te, "help", strlen("help"))
    == @as(c_int, 0)) or (strcmp(te,
    "?") == @as(c_int, 0))) {
        dp_help();
        return;
    }
    if (strncmp(te, "filter", strlen("filter")) == @as(c_int, 0)) {
        var tfd: [*c]FILE = undefined;
        _ = &tfd;
        var k: c_int =
        @bitCast(@as(c_uint, @truncate(@as(usize,
        @bitCast(@as(c_long, j))) +% strlen("filter"))));
        _ = &k;
        nr =
        sscanf(&te[@bitCast(@as(isize, @intCast(k)))],
        "%s", @as([*c]u8, @ptrCast(@alignCast(&nm))));
        if (nr != @as(c_int, 1)) {
            _ = fprintf(__stderrp, "usage: dp filter filename.c\n");
            return;
        }
        if (strcmp(@ptrCast(@alignCast(&nm)), "off") == @as(c_int, 0)) {
            pattern_filter = null;
            return;
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = fopen(@ptrCast(@alignCast(&nm)), "r");
            tfd = tmp;
            break :blk tmp;
        }))) == @as(?*anyopaque, null)) {
            _ =
        fprintf(__stderrp, "error: no such file '%s'\n",
        @as([*c]u8, @ptrCast(@alignCast(&nm))));
            return;
        }
        _ = fclose(tfd);
        pattern_filter =
        @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&nm)))
        +% @as(usize, 1), 143)));
        _ =
        __strcpy_chk(pattern_filter, @ptrCast(@alignCast(&nm)),
        __zibra_object_size(pattern_filter,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        return;
    }
    if (((isalpha(@as(uchar, te[@bitCast(@as(isize,
    @intCast(j)))])) != 0) or (@as(c_int,
    te[@bitCast(@as(isize, @intCast(j)))])
    == @as(c_int, '*'))) or (@as(c_int,
    te[@bitCast(@as(isize, @intCast(j)))])
    == @as(c_int, '_'))) {
        a = blk: {
            const tmp = blk_1: {
                const tmp_2 = @as(c_int, 0);
                c = tmp_2;
                break :blk_1 tmp_2;
            };
            b = tmp;
            break :blk tmp;
        };
        nr =
        sscanf(&te[@bitCast(@as(isize, @intCast(j)))],
        "%s %d %d %d", @as([*c]u8, @ptrCast(@alignCast(&nm))),
        &a, &b, &c);
        blk: {
            switch (nr) {
                @as(c_int, 1) => {
                    a = 0;
                    b = -@as(c_int, 1);
                    c = -@as(c_int, 1);
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                @as(c_int, 2) => {
                    b = -@as(c_int, 1);
                    c = -@as(c_int, 1);
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                @as(c_int, 3) => {
                    c = -@as(c_int, 1);
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                @as(c_int, 4) => {
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                else => {
                    dp_usage(&te[@bitCast(@as(isize, @intCast(j)))], nr);
                    break :blk;
                },
            }
        }
    } else if (isdigit(te[@bitCast(@as(isize, @intCast(j)))]) != 0) {
        nr = sscanf(&te[@bitCast(@as(isize, @intCast(j)))], "%d %d %d", &a, &b, &c);
        blk: {
            switch (nr) {
                @as(c_int, 1) => {
                    b = -@as(c_int, 1);
                    c = -@as(c_int, 1);
                    pattern_full(a, b, c);
                    break :blk;
                },
                @as(c_int, 2) => {
                    c = -@as(c_int, 1);
                    pattern_full(a, b, c);
                    break :blk;
                },
                @as(c_int, 3) => {
                    pattern_full(a, b, c);
                    break :blk;
                },
                else => {
                    dp_usage(&te[@bitCast(@as(isize, @intCast(j)))], nr);
                    break :blk;
                },
            }
        }
    } else if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '\x00')) {
        pattern_full(0, -@as(c_int, 1), -@as(c_int, 1));
    } else {
        dp_usage(&te[@bitCast(@as(isize, @intCast(j)))], 0);
    }
}
pub export fn setname(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    _ = __strncpy_chk(@ptrCast(@alignCast(&SetName)),
    s, @sizeOf(@TypeOf(SetName)) -% @as(c_ulong,
    1), __zibra_object_size(&SetName,
    if (@as(c_int, 2) > @as(c_int, 1))
    @as(c_int, 1) else @as(c_int, 0)));
}
pub export fn set_operation(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var nr: c_int = undefined;
    _ = &nr;
    var name1: [512]u8 = undefined;
    _ = &name1;
    var name2: [512]u8 = undefined;
    _ = &name2;
    var op: u8 = undefined;
    _ = &op;
    var x: [*c]u8 = undefined;
    _ = &x;
    var ns1: [*c]Named = undefined;
    _ = &ns1;
    var ns2: [*c]Named = undefined;
    _ = &ns2;
    var m1: [*c]Match = undefined;
    _ = &m1;
    var m2: [*c]Match = undefined;
    _ = &m2;
    if (strlen(@ptrCast(@alignCast(&SetName))) == @as(usize, 0)) {
        _ = printf("no target set name define\n");
        return;
    }
    x = strchr(s, '(');
    if (@as(?*anyopaque, @ptrCast(@alignCast(x))) != @as(?*anyopaque, null)) {
        _ =
        __strcpy_chk(@ptrCast(@alignCast(&name2)),
        x, __zibra_object_size(&name2, if
        (@as(c_int, 2) > @as(c_int, 1)) @as(c_int,
        1) else @as(c_int, 0)));
    }
    strip_quotes(@ptrCast(@alignCast(&SetName)));
    strip_quotes(s);
    while (isspace(@as(uchar, s.*)) != 0) {
        s += 1;
    }
    if (!(isalpha(@as(uchar, s.*)) != 0)) {
        _ = printf("bad setname '%s'\n", s);
        return;
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(s, " with ")))) != @as(?*anyopaque, null)) {
        if (x != null) {
            nr = sscanf(s, "%s with", @as([*c]u8, @ptrCast(@alignCast(&name1))));
            nr += 1;
        } else {
            nr =
        sscanf(s, "%s with %s", @as([*c]u8,
        @ptrCast(@alignCast(&name1))), @as(
        [*c]u8, @ptrCast(@alignCast(&name2))));
        }
        if (nr != @as(c_int, 2)) {
            _ = printf("error: usage: ps A = B with [\"string\" or (expr)]\n");
            return;
        }
        set_slice(@ptrCast(@alignCast(&SetName)),
        @ptrCast(@alignCast(&name1)), @ptrCast(@alignCast(&name2)));
        return;
    }
    nr = sscanf(s, "%s %c %s", @as(
    [*c]u8, @ptrCast(@alignCast(&name1))),
    &op, @as([*c]u8, @ptrCast(@alignCast(&name2))));
    if (((nr != @as(c_int, 3)) or
    !(isalpha(@as(uchar, name1[@as(c_int,
    0)])) != 0)) or !(isalpha(@as(uchar,
    name2[@as(c_int, 0)])) != 0)) {
        _ = printf("error: undefined set operation '%s'\n", s);
        return;
    }
    ns1 = findset(@ptrCast(@alignCast(&name1)), 0);
    ns2 = findset(@ptrCast(@alignCast(&name2)), 0);
    m1 = if (ns1 != null) ns1.*.m else @as([*c]Match, null);
    m2 = if (ns2 != null) ns2.*.m else @as([*c]Match, null);
    blk: {
        switch (@as(c_int, op)) {
            @as(c_int, '+'), @as(c_int, '|') => {
                if (!(m1 != null) or !(m2 != null)) {
                    if (m1 != null) {
                        copy_set(@ptrCast(@alignCast(&name1)));
                    } else if (m2 != null) {
                        copy_set(@ptrCast(@alignCast(&name2)));
                    }
                    break :blk;
                }
                set_union(m1, m2);
                break :blk;
            },
            @as(c_int, '\\'), @as(c_int, '-'), @as(c_int, '^') => {
                if (!(m1 != null)) {
                    break :blk;
                }
                if (!(m2 != null)) {
                    copy_set(@ptrCast(@alignCast(&name1)));
                    break :blk;
                }
                set_difference(m1, m2, 1);
                break :blk;
            },
            @as(c_int, '&') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_difference(m1, m2, 0);
                break :blk;
            },
            @as(c_int, 'd'), @as(c_int, '*') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_during(m1, m2);
                break :blk;
            },
            @as(c_int, 'm') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_meets(m1, m2);
                break :blk;
            },
            @as(c_int, '<') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_precedes(m1, m2);
                break :blk;
            },
            @as(c_int, '>') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_precedes(m2, m1);
                break :blk;
            },
            @as(c_int, '(') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_overlaps(m1, m2);
                break :blk;
            },
            @as(c_int, ')') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_overlaps(m2, m1);
                break :blk;
            },
            else => {
                _ = printf("unrecognized set operation '%c'\n", op);
                break :blk;
            },
        }
    }
    return;
}
pub export fn is_pset(arg_s: [*c]const u8) c_int {
    var s = arg_s;
    _ = &s;
    var x: [*c]Named = undefined;
    _ = &x;
    x = findset(s, 0);
    return @intFromBool(@as(?*anyopaque, @ptrCast(@alignCast(x))) != @as(?*anyopaque, null));
}
pub export fn cp_pset(arg_s: [*c]u8, arg_constraint: [*c]Lextok, arg_ix: c_int) [*c]Prim {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var constraint = arg_constraint;
    _ = &constraint;
    var ix = arg_ix;
    _ = &ix;
    var x: [*c]Named = undefined;
    _ = &x;
    if (!(s != null)) {
        if (verbose != 0) {
            _ = fprintf(__stderrp, "no set reference given\n");
        }
        return null;
    }
    if (strcmp(s, "*") == @as(c_int, 0)) {
        return clone_all(constraint, ix);
    }
    x = findset(s, 0);
    if (!(x != null) or !(x.*.m != null)) {
        if (verbose != 0) {
            _ = fprintf(__stderrp, "warning: cp_pset: no such (or empty) set '%s'\n", s);
        }
        return null;
    }
    clone_set(x, constraint);
    slice_set(x, constraint, 0);
    return x.*.cloned;
}
pub export fn pe_help() void {
    _ = printf("pe [&] [setname:] pattern_expr [constraint]*\n");
    _ = printf(" where pattern_expr is a regex on token names, optionally\n");
    _ = printf(" containing name bindings and/or position references\n");
    _ = printf(" position_reference: < [0-9]+ >\n");
    _ = printf(" constraint        : @ [0-9]+ ( token_expr )\n");
    _ = printf(" the token_expr in a constraint is as defined in the query language\n");
    _ = printf(" but it can also contain bound variable references\n");
}
pub fn map_to_lowercase() callconv(.c) void {
    var r: [*c]Prim = undefined;
    _ = &r;
    var s: [*c]u8 = undefined;
    _ = &s;
    {
        r = prim;
        while ((r != null) and (r != plst)) : (r = r.*.nxt) {
            {
                s = r.*.txt;
                while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
                    s.* = @bitCast(@as(i8, @truncate(tolower(s.*))));
                }
            }
        }
    }
}
pub export fn cobra_te(arg_te: [*c]u8, arg_and: c_int, arg_inv: c_int, arg_topmode: c_int) void {
    var te = arg_te;
    _ = &te;
    var @"and" = arg_and;
    _ = &@"and";
    var inv = arg_inv;
    _ = &inv;
    var topmode = arg_topmode;
    _ = &topmode;
    var p: [*c]u8 = undefined;
    _ = &p;
    var ix: c_int = undefined;
    _ = &ix;
    var n_cnt: c_int = undefined;
    _ = &n_cnt;
    const static_local_lastN = struct {
        var lastN: c_int = 0;
    };
    _ = &static_local_lastN;
    if (inv != 0) {
        _ = printf("the qualifier 'no' is not supported for pattern searches\n");
        return;
    }
    if (!(te != null)) {
        return;
    }
    if (((strcmp(te, "help") == @as(c_int,
    0)) or (strcmp(te, "?") == @as(c_int,
    0))) or (strcmp(te, "\\?") == @as(c_int,
    0))) {
        pe_help();
        return;
    }
    has_positions = get_positions(te);
    if (has_positions < @as(c_int, 0)) {
        return;
    }
    if ((static_local_lastN.lastN < Ncore) or !(thrl != null)) {
        thrl =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf(ThreadLocal_te), 69)));
        static_local_lastN.lastN = Ncore;
    } else {
        _ =
        __memset_chk(@ptrCast(@alignCast(thrl)),
        0, @as(c_ulong, @bitCast(@as(c_long,
        Ncore))) *% @sizeOf(ThreadLocal_te),
        __zibra_object_size(thrl, 0));
    }
    te = get_constraints(te);
    if (!(te != null)) {
        return;
    }
    start_timer(0);
    glob_te = te;
    {
        p = te;
        while (@as(c_int, p.*) != @as(c_int, '\x00')) : (p += 1) {
            if (@as(c_int, p.*) == @as(c_int, '^')) {
                var q: [*c]u8 = undefined;
                _ = &q;
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '.')) {
                    _ = fprintf(__stderrp, "error: cannot negate '.'\n");
                    return;
                }
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '(')) {
                    _ = fprintf(__stderrp, "error: cannot negated a ( ... ) grouping\n");
                    return;
                }
                q = p + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
                while (isalpha(@as(uchar, q.*)) != 0) {
                    q += 1;
                }
                if ((q != (p + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1))))))) and (@as(c_int, q.*) ==
        @as(c_int, ':'))) {
                    _ = fprintf(__stderrp, "error: cannot negate a bound var definition\n");
                    return;
                }
            }
            if ((@as(c_int, p.*)
        == @as(c_int, ':')) and (isalpha(@as(uchar,
        (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) !=
        0)) {
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '^')) {
                    _ = fprintf(__stderrp, "error: cannot bind a negation\n");
                    return;
                }
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '[')) {
                    _ = fprintf(__stderrp, "error: cannot bind to a [ ... ] range\n");
                    return;
                }
            }
            if ((@as(c_int, p.*)
        != @as(c_int, ':')) or (p <= (te
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))))) {
                continue;
            }
            if (((((@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '@')) and (@as(c_int,
        (p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, ' '))) and (@as(c_int,
        (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, ' '))) and (@as(c_int,
        (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '^'))) and (@as(c_int,
        (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '['))) {
                _ = fprintf(__stderrp, "warning: is a space missing before : in " ++
        "'%c:%c'?\n", (p - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*, (p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*);
            }
            if (((@as(c_int, (p +
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        2)))))).*) == @as(c_int, ',')) and
        (@as(c_int, (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, ' '))) and (isalpha((p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) {
                _ = fprintf(__stderrp, "warning: is a space missing before , in " ++
        "'%c:%c,'?\n", (p - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*, (p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*);
            }
        }
    }
    if (!(eol != 0) and (strstr(te, "EOL") != null)) {
        var q1: [*c]u8 = strstr(te, "define");
        _ = &q1;
        var q2: [*c]u8 = strstr(te, "EOL");
        _ = &q2;
        if (!(no_cpp != 0)) {
            _ = fprintf(__stderrp, "error: -cpp removes preprocessing directives\n");
            _ = fprintf(__stderrp, "       cannot check '%s'\n", te);
            return;
        }
        if (!(q1 != null)) {
            _ = fprintf(__stderrp, "error: expression requires -eol flag\n");
            return;
        }
        if (q1 > q2) {
            _ = fprintf(__stderrp, "error: define should precede EOL marker\n");
            _ = fprintf(__stderrp, "       cannot check '%s'\n", te);
            return;
        }
    }
    if (!(eof != 0) and (strstr(te, "EOF") != null)) {
        _ = fprintf(__stderrp, "error: use of EOF requires -eof cmdln arg\n");
        return;
    }
    if ((blk: {
        const ref = &ncalls;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    }) > @as(c_int, 0)) {
        reinit_te();
        nerrors = 0;
    }
    if (verbose != 0) {
        _ = printf("IN: '%s'\n", te);
    }
    thompson(te);
    if (!(nd_stack != null) or (nerrors > @as(c_int, 0))) {
        te_regstop();
        stop_timer(0, 0, "te");
        return;
    }
    if (nd_stack.*.nxt != null) {
        var q: [*c]Nd_Stack = nd_stack;
        _ = &q;
        if (verbose != 0) {
            while (q != null) {
                _ = fprintf(__stderrp, "\tseq %d\n", q.*.seq);
                _ = fprintf(__stderrp, "\tvis %d\n", q.*.visited);
                _ =
        fprintf(__stderrp, "\tn   %s\n",
        if (q.*.n != null) q.*.n.*.tok else
        @as([*c]u8, @constCast("--")));
                _ =
        fprintf(__stderrp, "\tlft %p\n",
        @as(?*anyopaque, @ptrCast(@alignCast(q.*.lft))));
                _ =
        fprintf(__stderrp, "\trgt %p\n",
        @as(?*anyopaque, @ptrCast(@alignCast(q.*.rgt))));
                _ =
        fprintf(__stderrp, "\tpnd %p\n",
        @as(?*anyopaque, @ptrCast(@alignCast(q.*.pend))));
                _ = fprintf(__stderrp, "---\n");
                q = q.*.nxt;
            }
        }
        _ = fprintf(__stderrp, "cobra: error in expression\n");
        @"noreturn"();
    }
    if (has_positions != 0) {
        if (!(check_constraints(nd_stack) != 0)) {
            return;
        }
    }
    if (p_debug != 0) {
        show_fsm();
        stop_timer(0, 0, "te");
        return;
    }
    mk_fsa();
    if (nerrors > @as(c_int, 0)) {
        return;
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            copy_list(thrl[@bitCast(@as(isize, @intCast(ix)))].current, ix, 2);
        }
    }
    if (stream == @as(c_int, 1)) {
        while (add_stream(null) != 0) {
            if ((plst != null) and (plst.*.seq > stream_lim)) {
                break;
            }
        }
    }
    prune_if_zero();
    Topmode = topmode;
    if (case_insensitive == @as(c_int, 1)) {
        case_insensitive += 1;
        map_to_lowercase();
    }
    p_matched = 0;
    if (Ncore > @as(c_int, 1)) {
        run_threads(pe_search_run);
    } else {
        pe_search(prim, plst, 0);
    }
    te_regstop();
    if (((tgrep != 0) and ((tcount != 0) or (lcount != 0))) and !(Fcount != null)) {
        if (!(Fcount != null)) {
            Fcount =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Nfiles))) *%
        @sizeOf(Fnm), 100)));
        } else {
            _ =
        __memset_chk(@ptrCast(@alignCast(Fcount)),
        0, @as(c_ulong, @bitCast(@as(c_long,
        Nfiles))) *% @sizeOf(Fnm), __zibra_object_size(Fcount,
        0));
        }
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            var m: [*c]Match = undefined;
            _ = &m;
            var om: [*c]Match = undefined;
            _ = &om;
            {
                m = thrl[@bitCast(@as(isize, @intCast(ix)))].t_matches;
                while (m != null) : (m = om) {
                    om = m.*.nxt;
                    m.*.nxt = matches;
                    matches = m;
                    if ((tgrep != 0) and ((tcount != 0) or (lcount != 0))) {
                        {
                            fi = 0;
                            while (fi < Nfiles) : (fi += 1) {
                                if (Fcount[@bitCast(@as(isize, @intCast(fi)))].s != null) {
                                
           if (strcmp(Fcount[@bitCast(@as(isize,
        @intCast(fi)))].s, m.*.from.*.fnm)
        == @as(c_int, 0)) {
                                        Fcount[@bitCast(@as(isize, @intCast(fi)))].n += 1;
                                        break;
                                    }
                                    continue;
                                }
                                Fcount[@bitCast(@as(isize, @intCast(fi)))].s = m.*.from.*.fnm;
                                Fcount[@bitCast(@as(isize, @intCast(fi)))].n = 1;
                                break;
                            }
                        }
                    }
                }
            }
        }
    }
    if (!(cobra_texpr != null)) {
        if (@"and" != 0) {
            modify_match();
        }
        n_cnt = preserve_matches();
        set_cnt(n_cnt);
        if (n_cnt != 0) {
            if (json_format != 0) {
                if (!(no_display != 0) and !(no_match != 0)) {
                    json(te);
                }
                clr_matches(0);
            } else if ((!(no_display != 0) and (no_match != 0)) and !(tgrep != 0)) {
                _ =
        printf("%d token%s marked (%d pattern%s)\n",
        n_cnt, if (n_cnt == @as(c_int, 1))
        @as([*c]u8, @constCast("")) else
        @as([*c]u8, @constCast("s")), p_matched,
        if (p_matched == @as(c_int, 1)) @as(
        [*c]u8, @constCast("")) else @as([*c]u8,
        @constCast("s")));
            }
            if ((tgrep != 0) and (tcount != 0)) {
                {
                    fi = 0;
                    while (fi < Nfiles) : (fi += 1) {
                        if (Fcount[@bitCast(@as(isize, @intCast(fi)))].s != null) {
                            _ =
        printf("%s:%d\n", Fcount[@bitCast(@as(isize,
        @intCast(fi)))].s, Fcount[@bitCast(@as(isize,
        @intCast(fi)))].n);
                        }
                    }
                }
            } else if ((tgrep != 0) and (lcount != 0)) {
                {
                    fi = 0;
                    while (fi < Nfiles) : (fi += 1) {
                        if (Fcount[@bitCast(@as(isize, @intCast(fi)))].s != null) {
                            _ = printf("%s\n", Fcount[@bitCast(@as(isize, @intCast(fi)))].s);
                        }
                    }
                }
            }
        }
    } else if (stream <= @as(c_int, 0)) {
        if (preserve_matches() > @as(c_int, 0)) {
            if (json_format != 0) {
                json(te);
            } else {
                pattern_full(0, -@as(c_int, 1), -@as(c_int, 1));
            }
        } else {
            if (json_format != 0) {
                if (nr_json > @as(c_int, 0)) {
                    _ = printf("]\n");
                    closed = 1;
                }
            } else if (!(no_display != 0) and !(no_match != 0)) {
                _ = printf("0 patterns matched\n");
            }
        }
    } else {
        if (json_format != 0) {
            if (nr_json > @as(c_int, 0)) {
                _ = printf("]\n");
                closed = 1;
            }
        } else if (!(no_display != 0) and !(no_match != 0)) {
            _ =
        printf("%d pattern%s matched\n",
        p_matched, if (p_matched == @as(c_int,
        1)) @as([*c]u8, @constCast("")) else
        @as([*c]u8, @constCast("s")));
        }
    }
    stop_timer(0, 0, "te");
}

pub const __VERSION__ = "Aro 0.0.0";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_NO_THREADS__ = @as(c_int, 1);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 4);
pub const __GNUC_MINOR__ = @as(c_int, 2);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 1);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_CLANG__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const TARGET_OS_WIN32 = @as(c_int, 0);
pub const TARGET_OS_WINDOWS = @as(c_int, 0);
pub const TARGET_OS_LINUX = @as(c_int, 0);
pub const TARGET_OS_UNIX = @as(c_int, 0);
pub const TARGET_OS_MAC = @as(c_int, 1);
pub const TARGET_OS_OSX = @as(c_int, 1);
pub const TARGET_OS_IPHONE = @as(c_int, 0);
pub const TARGET_OS_IOS = @as(c_int, 0);
pub const TARGET_OS_TV = @as(c_int, 0);
pub const TARGET_OS_WATCH = @as(c_int, 0);
pub const TARGET_OS_VISION = @as(c_int, 0);
pub const TARGET_OS_DRIVERKIT = @as(c_int, 0);
pub const TARGET_OS_MACCATALYST = @as(c_int, 0);
pub const TARGET_OS_SIMULATOR = @as(c_int, 0);
pub const TARGET_OS_EMBEDDED = @as(c_int, 0);
pub const TARGET_OS_NANO = @as(c_int, 0);
pub const TARGET_IPHONE_SIMULATOR = @as(c_int, 0);
pub const TARGET_OS_UIKITFORMAC = @as(c_int, 0);
pub const TARGET_OS_UEFI = @as(c_int, 0);
pub const __APPLE__ = @as(c_int, 1);
pub const __APPLE_CC__ = @as(c_int, 6000);
pub const __ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__
= __helpers.promote_int_literal(c_int,
150000, .decimal);
pub const __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__
= __helpers.promote_int_literal(c_int,
150000, .decimal);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined " ++
"identifier `address_space`");
// <builtin>:51:9
pub const __seg_fs = @compileError("unable to translate macro: undefined " ++
"identifier `address_space`");
// <builtin>:52:9
pub const __LAHF_SAHF__ = @as(c_int, 1);
pub const __FXSR__ = @as(c_int, 1);
pub const __SSSE3__ = @as(c_int, 1);
pub const __SSE3__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __MACH__ = @as(c_int, 1);
pub const __nonnull = @compileError("unable to translate C expr: unexpected token '_Nonnull'");
// <builtin>:71:9
pub const __null_unspecified = @compileError("unable to translate C expr: unexpected " ++
"token '_Null_unspecified'");
// <builtin>:72:9
pub const __nullable = @compileError("unable to translate C expr: unexpected token '_Nullable'");
// <builtin>:73:9
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WINT_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const intmax_c_suffix = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:138:9
pub const __INTMAX_C = __helpers.l_suffix;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined " ++
"identifier `UL`");
// <builtin>:141:9
pub const __UINTMAX_C = __helpers.ul_suffix;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_int;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn int8_c(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn int16_c(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn int32_c(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_longlong;
pub const __INT64_FMTd__ = "lld";
pub const __INT64_FMTi__ = "lli";
pub const int64_c_suffix = @compileError("unable to translate macro: undefined identifier `LL`");
// <builtin>:167:9
pub const __INT64_C = __helpers.ll_suffix;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn uint8_c(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn uint16_c(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined " ++
"identifier `U`");
// <builtin>:192:9
pub const __UINT32_C = __helpers.u_suffix;
pub const __UINT32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulonglong;
pub const __UINT64_FMTo__ = "llo";
pub const __UINT64_FMTu__ = "llu";
pub const __UINT64_FMTx__ = "llx";
pub const __UINT64_FMTX__ = "llX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined " ++
"identifier `ULL`");
// <builtin>:201:9
pub const __UINT64_C = __helpers.ull_suffix;
pub const __UINT64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __INT64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_longlong;
pub const __INT_LEAST64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "lld";
pub const INT_LEAST64_FMTi__ = "lli";
pub const __UINT_LEAST64_TYPE__ = c_ulonglong;
pub const __UINT_LEAST64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const UINT_LEAST64_FMTo__ = "llo";
pub const UINT_LEAST64_FMTu__ = "llu";
pub const UINT_LEAST64_FMTx__ = "llx";
pub const UINT_LEAST64_FMTX__ = "llX";
pub const __INT_FAST64_TYPE__ = c_longlong;
pub const __INT_FAST64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "lld";
pub const INT_FAST64_FMTi__ = "lli";
pub const __UINT_FAST64_TYPE__ = c_ulonglong;
pub const __UINT_FAST64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const UINT_FAST64_FMTo__ = "llo";
pub const UINT_FAST64_FMTu__ = "llu";
pub const UINT_FAST64_FMTx__ = "llx";
pub const UINT_FAST64_FMTX__ = "llX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const __pic__ = @as(c_int, 2);
pub const __PIC__ = @as(c_int, 2);
pub const __BLOCKS__ = @as(c_int, 1);
pub const __darwin_pthread_handler_rec = struct___darwin_pthread_handler_rec;
pub const _opaque_pthread_attr_t = struct__opaque_pthread_attr_t;
pub const _opaque_pthread_cond_t = struct__opaque_pthread_cond_t;
pub const _opaque_pthread_condattr_t = struct__opaque_pthread_condattr_t;
pub const _opaque_pthread_mutex_t = struct__opaque_pthread_mutex_t;
pub const _opaque_pthread_mutexattr_t = struct__opaque_pthread_mutexattr_t;
pub const _opaque_pthread_once_t = struct__opaque_pthread_once_t;
pub const _opaque_pthread_rwlock_t = struct__opaque_pthread_rwlock_t;
pub const _opaque_pthread_rwlockattr_t = struct__opaque_pthread_rwlockattr_t;
pub const _opaque_pthread_t = struct__opaque_pthread_t;
pub const __sbuf = struct___sbuf;
pub const __sFILEX = struct___sFILEX;
pub const __sFILE = struct___sFILE;
pub const __darwin_i386_thread_state = struct___darwin_i386_thread_state;
pub const __darwin_fp_control = struct___darwin_fp_control;
pub const __darwin_fp_status = struct___darwin_fp_status;
pub const __darwin_mmst_reg = struct___darwin_mmst_reg;
pub const __darwin_xmm_reg = struct___darwin_xmm_reg;
pub const __darwin_ymm_reg = struct___darwin_ymm_reg;
pub const __darwin_zmm_reg = struct___darwin_zmm_reg;
pub const __darwin_opmask_reg = struct___darwin_opmask_reg;
pub const __darwin_i386_float_state = struct___darwin_i386_float_state;
pub const __darwin_i386_avx_state = struct___darwin_i386_avx_state;
pub const __darwin_i386_avx512_state = struct___darwin_i386_avx512_state;
pub const __darwin_i386_exception_state = struct___darwin_i386_exception_state;
pub const __darwin_x86_debug_state32 = struct___darwin_x86_debug_state32;
pub const __x86_instruction_state = struct___x86_instruction_state;
pub const __last_branch_record = struct___last_branch_record;
pub const __last_branch_state = struct___last_branch_state;
pub const __x86_pagein_state = struct___x86_pagein_state;
pub const __darwin_x86_thread_state64 = struct___darwin_x86_thread_state64;
pub const __darwin_x86_thread_full_state64 = struct___darwin_x86_thread_full_state64;
pub const __darwin_x86_float_state64 = struct___darwin_x86_float_state64;
pub const __darwin_x86_avx_state64 = struct___darwin_x86_avx_state64;
pub const __darwin_x86_avx512_state64 = struct___darwin_x86_avx512_state64;
pub const __darwin_x86_exception_state64 = struct___darwin_x86_exception_state64;
pub const __darwin_x86_debug_state64 = struct___darwin_x86_debug_state64;
pub const __darwin_x86_cpmu_state64 = struct___darwin_x86_cpmu_state64;
pub const __darwin_mcontext32 = struct___darwin_mcontext32;
pub const __darwin_mcontext_avx32 = struct___darwin_mcontext_avx32;
pub const __darwin_mcontext_avx512_32 = struct___darwin_mcontext_avx512_32;
pub const __darwin_mcontext64 = struct___darwin_mcontext64;
pub const __darwin_mcontext64_full = struct___darwin_mcontext64_full;
pub const __darwin_mcontext_avx64 = struct___darwin_mcontext_avx64;
pub const __darwin_mcontext_avx64_full = struct___darwin_mcontext_avx64_full;
pub const __darwin_mcontext_avx512_64 = struct___darwin_mcontext_avx512_64;
pub const __darwin_mcontext_avx512_64_full = struct___darwin_mcontext_avx512_64_full;
pub const __darwin_sigaltstack = struct___darwin_sigaltstack;
pub const __darwin_ucontext = struct___darwin_ucontext;
pub const sigval = union_sigval;
pub const sigevent = struct_sigevent;
pub const __siginfo = struct___siginfo;
pub const __sigaction_u = union___sigaction_u;
pub const __sigaction = struct___sigaction;
pub const sigstack = struct_sigstack;
pub const timeval = struct_timeval;
pub const rusage = struct_rusage;
pub const rusage_info_v0 = struct_rusage_info_v0;
pub const rusage_info_v1 = struct_rusage_info_v1;
pub const rusage_info_v2 = struct_rusage_info_v2;
pub const rusage_info_v3 = struct_rusage_info_v3;
pub const rusage_info_v4 = struct_rusage_info_v4;
pub const rusage_info_v5 = struct_rusage_info_v5;
pub const rusage_info_v6 = struct_rusage_info_v6;
pub const rlimit = struct_rlimit;
pub const proc_rlimit_control_wakeupmon = struct_proc_rlimit_control_wakeupmon;
pub const _malloc_zone_t = struct__malloc_zone_t;
pub const accessx_descriptor = struct_accessx_descriptor;
pub const timespec = struct_timespec;
pub const fssearchblock = struct_fssearchblock;
pub const searchstate = struct_searchstate;
pub const sched_param = struct_sched_param;
pub const tm = struct_tm;
pub const pthread_override_s = struct_pthread_override_s;
pub const TokenStream = enum_TokenStream;

pub const realpath = @"realpath$DARWIN_EXTSN";

pub const daemon = @"daemon$1050";

pub const pselect = @"pselect$1050";

pub const select = @"select$1050";

// Zibra vectorised C string primitives (Apache-2.0); generated, do not edit.
// Source: tools/libc_scanners_impl.zig, injected by tools/libc_scanners.zig.
const zibra_libc = struct {
// SPDX-License-Identifier: Apache-2.0

// Zibra's vectorised C string primitives. `tools/libc_scanners.zig` embeds this
// file verbatim into every translated unit that declares the six C functions,
// wrapped in the `zibra_libc` container that opens just above it. Read this
// file as that container's body: no imports beyond `std` and `builtin`, and no
// test blocks, because every scanned unit carries this text verbatim.
//
// Every name here carries a `zb_` prefix. A translated unit declares globals
// with short C names (`stop`, `n`, `c`, ...), and Zig rejects a local or a
// parameter that shadows a declaration of an enclosing container, so the
// helpers keep a namespace the C source cannot occupy.
//
// Page safety: a 16-byte vector load starts at `zb_p + zb_i` only when all 16
// bytes lie in the 4096-byte page that contains `zb_p + zb_i`. The guard uses
// 4096 rather than the host page size, so a target with 16 KiB pages is
// covered too. A load that cannot be issued as a vector goes through the
// scalar path, which reads exactly up to the terminating NUL, as C permits.
//
// Semantics are the C semantics: bytes compare as unsigned char, `n == 0`
// compares equal, `strncpy` pads with zeros up to `n`, `strchr(s, 0)` finds the
// terminator and `strstr` with an empty needle returns the haystack. The C
// entry points assert non-null arguments; a null pointer is a caller bug, not
// a case to define. Lengths are not bounded here: a size_t is valid at any
// value, and an assert that fires on valid input would change behaviour.
const zb_builtin = @import("builtin");
const zb_std = @import("std");
const zb_assert = zb_std.debug.assert;
const assert = zb_std.debug.assert;

/// Bytes per vector load.
const zb_lanes = 16;
/// Vector type used for every block operation.
const zb_vec = @Vector(zb_lanes, u8);
/// Granularity of the load guard, independent of the host page size.
const zb_page_size = 4096;
/// Vector paths are compiled for x86-64 only; every other target is scalar.
const zb_vector = zb_builtin.cpu.arch == .x86_64;
/// A block of 16 zero bytes.
const zb_zero: zb_vec = @splat(0);

/// Bytes available from `zb_address` to the end of its 4096-byte page.
inline fn zb_room(zb_address: usize) usize {
    return zb_page_size - (zb_address & (zb_page_size - 1));
}

/// `zb_p[zb_i..zb_i+16]` as a vector, or null when that would cross a 4096-byte
/// page. This is exactly `room >= 16 and zb_i + 16 <= room` with `room`
/// measured once at `zb_p`.
inline fn zb_load(zb_p: [*]const u8, zb_i: usize) ?zb_vec {
    if (comptime !zb_vector) return null;
    if (zb_room(@intFromPtr(zb_p) + zb_i) < zb_lanes) return null;
    return zb_p[zb_i..][0..zb_lanes].*;
}

/// Bit `k` is set when byte `k` of the block is zero.
inline fn zb_zeros(zb_v: zb_vec) u16 {
    return @bitCast(zb_v == zb_zero);
}

/// Bit `k` is set when byte `k` of the block at `zb_i` is `zb_a` or `zb_b`, or
/// null when the block cannot be loaded inside one 4096-byte page.
inline fn zb_match(zb_p: [*]const u8, zb_i: usize, zb_a: u8, zb_b: u8) ?u16 {
    const zb_v = zb_load(zb_p, zb_i) orelse return null;
    const zb_hits: @Vector(zb_lanes, bool) =
        (zb_v == @as(zb_vec, @splat(zb_a))) | (zb_v == @as(zb_vec, @splat(zb_b)));
    return @bitCast(zb_hits);
}

/// Offset of the first byte where `zb_a` and `zb_b` differ or terminate, or
/// `zb_lanes` when the blocks are equal and neither holds a terminator.
inline fn zb_first(zb_a: zb_vec, zb_b: zb_vec) usize {
    const zb_differing: @Vector(zb_lanes, bool) = zb_a != zb_b;
    const zb_ended: @Vector(zb_lanes, bool) = (zb_a == zb_zero) | (zb_b == zb_zero);
    const zb_stop: u16 = @bitCast(zb_differing | zb_ended);
    return if (zb_stop == 0) zb_lanes else @ctz(zb_stop);
}

/// Offset in the block at `zb_i` where `zb_x` and `zb_y` first differ or
/// terminate, within the `zb_n - zb_i` bytes the caller allows; null when no
/// vector compare applies because a load would cross a page or the block does
/// not fit.
inline fn zb_compare_block(zb_x: [*]const u8, zb_y: [*]const u8, zb_i: usize, zb_n: usize) ?usize {
    if (comptime !zb_vector) return null;
    if (zb_n - zb_i < zb_lanes) return null;
    const zb_vx = zb_load(zb_x, zb_i) orelse return null;
    const zb_vy = zb_load(zb_y, zb_i) orelse return null;
    return zb_first(zb_vx, zb_vy);
}

/// The C comparison result of two unsigned bytes: -1, 0 or 1.
inline fn zb_order(zb_a: u8, zb_b: u8) c_int {
    if (zb_a < zb_b) return -1;
    if (zb_a > zb_b) return 1;
    return 0;
}

/// The C `strlen`: the number of bytes before the terminating NUL.
pub fn zb_strlen(zb_s: [*c]const u8) usize {
    assert(zb_s != null);
    const zb_p: [*]const u8 = @ptrCast(zb_s);
    var zb_i: usize = 0;
    while (true) {
        if (zb_load(zb_p, zb_i)) |zb_v| {
            const zb_mask = zb_zeros(zb_v);
            if (zb_mask != 0) return zb_i + @as(usize, @ctz(zb_mask));
            zb_i += zb_lanes;
        } else {
            if (zb_p[zb_i] == 0) return zb_i;
            zb_i += 1;
        }
    }
}

/// The C `strncmp`: at most `zb_n` bytes, unsigned comparison, 0 when equal,
/// including when `zb_n == 0`.
pub fn zb_strncmp(zb_a: [*c]const u8, zb_b: [*c]const u8, zb_n: usize) c_int {
    assert(zb_a != null);
    assert(zb_b != null);
    const zb_x: [*]const u8 = @ptrCast(zb_a);
    const zb_y: [*]const u8 = @ptrCast(zb_b);
    var zb_i: usize = 0;
    while (zb_i < zb_n) {
        // The block resolves at its first difference or terminator, so one
        // vector compare covers the whole block.
        if (zb_compare_block(zb_x, zb_y, zb_i, zb_n)) |zb_stop| {
            if (zb_stop == zb_lanes) {
                zb_i += zb_lanes;
                continue;
            }
            return zb_order(zb_x[zb_i + zb_stop], zb_y[zb_i + zb_stop]);
        }
        const zb_cx = zb_x[zb_i];
        const zb_cy = zb_y[zb_i];
        if (zb_cx != zb_cy) return zb_order(zb_cx, zb_cy);
        if (zb_cx == 0) return 0;
        zb_i += 1;
    }
    return 0;
}

/// The C `strcmp`: compares two C strings as unsigned bytes. Like the Zig
/// runtime shim it replaced, the result is exactly -1, 0 or 1.
pub fn zb_strcmp(zb_a: [*c]const u8, zb_b: [*c]const u8) c_int {
    assert(zb_a != null);
    assert(zb_b != null);
    return zb_strncmp(zb_a, zb_b, zb_std.math.maxInt(usize));
}

/// The C `strchr`: the first byte equal to `zb_c` (its low byte, so `0` finds
/// the terminating NUL) or null.
pub fn zb_strchr(zb_s: [*c]const u8, zb_c: c_int) [*c]u8 {
    assert(zb_s != null);
    const zb_p: [*]const u8 = @ptrCast(zb_s);
    const zb_target: u8 = @truncate(@as(c_uint, @bitCast(zb_c)));
    var zb_i: usize = 0;
    while (true) {
        if (zb_match(zb_p, zb_i, zb_target, 0)) |zb_mask| {
            if (zb_mask == 0) {
                zb_i += zb_lanes;
                continue;
            }
            const zb_k = @as(usize, @ctz(zb_mask));
            return if (zb_p[zb_i + zb_k] == zb_target) @constCast(&zb_p[zb_i + zb_k]) else null;
        }
        const zb_byte = zb_p[zb_i];
        if (zb_byte == zb_target) return @constCast(&zb_p[zb_i]);
        if (zb_byte == 0) return null;
        zb_i += 1;
    }
}

/// True when `zb_hay[zb_at..zb_at+zb_len]` holds the `zb_len` non-zero bytes of
/// `zb_pin`, whose first byte the caller already matched. Reading stops at the
/// first mismatch, so it never passes the haystack's terminator.
fn zb_matches(zb_hay: [*]const u8, zb_pin: [*]const u8, zb_at: usize, zb_len: usize) bool {
    zb_assert(zb_len >= 1);
    var zb_k: usize = 1;
    while (zb_k < zb_len) : (zb_k += 1) {
        if (zb_hay[zb_at + zb_k] != zb_pin[zb_k]) return false;
    }
    return true;
}

/// The C `strstr`: the first occurrence of `zb_pin` in `zb_hay`, or null. An
/// empty needle returns the haystack, as in C.
pub fn zb_strstr(zb_hay_c: [*c]const u8, zb_pin_c: [*c]const u8) [*c]u8 {
    assert(zb_hay_c != null);
    assert(zb_pin_c != null);
    const zb_hay: [*]const u8 = @ptrCast(zb_hay_c);
    const zb_pin: [*]const u8 = @ptrCast(zb_pin_c);
    const zb_first_byte = zb_pin[0];
    if (zb_first_byte == 0) return @constCast(zb_hay_c);
    const zb_len = zb_strlen(zb_pin_c);
    var zb_i: usize = 0;
    while (true) {
        // Skip to the next candidate first byte, stopping at the terminator.
        if (zb_match(zb_hay, zb_i, zb_first_byte, 0)) |zb_mask| {
            if (zb_mask == 0) {
                zb_i += zb_lanes;
                continue;
            }
            const zb_k = @as(usize, @ctz(zb_mask));
            if (zb_hay[zb_i + zb_k] == 0) return null;
            if (zb_matches(zb_hay, zb_pin, zb_i + zb_k, zb_len)) {
                return @constCast(&zb_hay[zb_i + zb_k]);
            }
            zb_i += zb_k + 1;
            continue;
        }
        const zb_byte = zb_hay[zb_i];
        if (zb_byte == 0) return null;
        if (zb_byte == zb_first_byte and zb_matches(zb_hay, zb_pin, zb_i, zb_len)) {
            return @constCast(&zb_hay[zb_i]);
        }
        zb_i += 1;
    }
}

/// The C `strncpy`: copies at most `zb_n` bytes of `zb_src` and zero-fills the
/// rest of `zb_dest[0..zb_n]` when `zb_src` ends first. No terminator is
/// written when `zb_src` is at least `zb_n` bytes long.
pub fn zb_strncpy(zb_dest: [*c]u8, zb_src: [*c]const u8, zb_n: usize) [*c]u8 {
    assert(zb_dest != null);
    assert(zb_src != null);
    const zb_d: [*]u8 = @ptrCast(zb_dest);
    const zb_s: [*]const u8 = @ptrCast(zb_src);
    var zb_i: usize = 0;
    while (zb_i < zb_n) {
        // A page-safe block without a terminator copies whole; the matching
        // store stays inside the caller's `zb_n` bytes.
        if (zb_n - zb_i >= zb_lanes) {
            if (zb_load(zb_s, zb_i)) |zb_v| {
                if (zb_zeros(zb_v) == 0) {
                    zb_d[zb_i..][0..zb_lanes].* = zb_v;
                    zb_i += zb_lanes;
                    continue;
                }
            }
        }
        const zb_byte = zb_s[zb_i];
        zb_d[zb_i] = zb_byte;
        zb_i += 1;
        if (zb_byte == 0) {
            @memset(zb_d[zb_i..zb_n], 0);
            break;
        }
    }
    return zb_dest;
}
};
