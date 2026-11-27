// Zibra graph display removed (Apache-2.0); graph computation kept.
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
pub extern fn __snprintf_chk([*c]u8, c_ulong, c_int, c_ulong, [*c]const u8, ...) c_int;
pub extern fn __memset_chk(?*anyopaque, c_int, c_ulong, c_ulong) ?*anyopaque;
pub extern fn __strcat_chk([*c]u8, [*c]const u8, c_ulong) [*c]u8;
pub extern fn __sprintf_chk([*c]u8, c_int, c_ulong, [*c]const u8, ...) c_int;
pub extern fn __strncpy_chk([*c]u8, [*c]const u8, c_ulong, c_ulong) [*c]u8;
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
    pub const what_type = __root.what_type;
    pub const one_script = __root.one_script;
    pub const prog = __root.prog;
    pub const show_error = __root.show_error;
    pub const srget = __root.__srget;
    pub const svfscanf = __root.__svfscanf;
    pub const unlocked = __root.getc_unlocked;
    pub const line = __root.show_line;
    pub const @"type" = __root.what_type;
    pub const script = __root.one_script;
    pub const @"error" = __root.show_error;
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:312:20: warning:
// struct demoted to opaque type - has bitfield
pub const struct___darwin_fp_control = opaque {};
pub const __darwin_fp_control_t = struct___darwin_fp_control;
// intermediate/targets/x86_64-macos/src/cobra_lib.c:327:20: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:367:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_float_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:402:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_avx_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:446:29: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:533:13: warning:
// struct demoted to opaque type - has bitfield
pub const struct___last_branch_record = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:542:13: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:586:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_float_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:629:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_avx_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:689:29: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:812:35: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:818:33: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:824:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:830:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:836:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:842:34: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:848:34: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:854:37: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:860:37: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1240:16: warning:
// struct demoted to opaque type - has bitfield
const struct_unnamed_2 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1244:4: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1401:14: warning:
// unsupported type: 'void (^)(void)'
pub const atexit_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1401:5

// intermediate/targets/x86_64-macos/src/cobra_lib.c:1403:38: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const bsearch_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1402:7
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
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1426:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const heapsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1425:5
pub extern fn mergesort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) c_int;
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1431:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const mergesort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1430:5
pub extern fn psort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1437:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const psort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1436:6
pub extern fn psort_r(__base: ?*anyopaque,
__nel: usize, __width: usize, ?*anyopaque,
__compar: ?*const fn (?*anyopaque,
?*const anyopaque, ?*const anyopaque)
callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1443:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const qsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_lib.c:1442:6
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
    pub const regmark = __root.regmark;
    pub const apply = __root.apply;
    pub const r_apply = __root.r_apply;
    pub const same_level = __root.same_level;
    pub const one_up = __root.one_up;
    pub const t_chain = __root.t_chain;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const suppress = __root.matches_suppress;
    pub const level = __root.same_level;
    pub const up = __root.one_up;
    pub const chain = __root.t_chain;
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
pub extern fn json_convert([*c]const u8) c_int;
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
    pub const check_list = __root.check_list;
    pub const cnt_delta = __root.cnt_delta;
    pub const delta = __root.cnt_delta;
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
    pub const match = __root.put_match;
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
    pub const set = __root.slice_set;
};
pub const Store = struct_Store;
pub const struct_Store = extern struct {
    name: [*c]u8,
    text: [*c]u8,
    bdef: [*c]Prim,
    ref: [*c]Prim,
    aref: [*c]Prim,
    nxt: [*c]Store,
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
pub extern fn do_markups([*c]const u8) c_int;
pub extern fn is_pset([*c]const u8) c_int;
pub extern fn listfiles(c_int, [*c]const u8) c_int;
pub extern fn sanitycheck(c_int) c_int;
pub extern fn add_eof(c_int) void;
pub extern fn add_match([*c]Prim, [*c]Prim, [*c]Store, c_int, c_int) void;
pub extern fn basic_prim(s: [*c]const u8, cid: c_int) void;
pub extern fn clr_matches(c_int) void;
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
    pub const tree = __root.dump_tree;
    pub const @"type" = __root.set_string_type;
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
    pub const rev_print = __root.rev_print;
    pub const print = __root.rev_print;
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
pub extern var case_insensitive: c_int;
pub extern var echo: c_int;
pub extern var eof: c_int;
pub extern var eol: c_int;
pub extern var no_echo: c_int;
pub extern var read_stdin: c_int;
pub extern var showprog: c_int;
pub extern var solo: c_int;
pub extern var stream_override: c_int;
pub extern var lcount: c_int;
pub extern var tcount: c_int;
pub extern var tgrep: c_int;
pub extern var flist: [*c][*c]FHtab;
pub extern var cl_var: [*c]ArgList;
pub extern fn get_bound() [*c]Bound;
pub extern var track_fd: [*c]FILE;
pub extern fn find_match_str([*c]u8) [*c]FList;
pub extern fn seenbefore([*c]const u8, c_int) [*c]Files;
pub extern fn prep_eval() [*c]Lextok;
pub extern fn bound_prim([*c]const u8, c_int) [*c]Prim;
pub extern fn cp_pset([*c]u8, [*c]Lextok, c_int) [*c]Prim;
pub extern fn bound_text([*c]const u8, c_int) [*c]u8;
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
pub extern fn prep_prog([*c]FILE) c_int;
pub extern fn setexists([*c]const u8) c_int;
pub extern fn xxparse() c_int;
pub extern fn hasher([*c]const u8) uint;
pub extern fn fct_defs_range(?*anyopaque) ?*anyopaque;
pub extern fn Nthreads_set(c_int) void;
pub extern fn cfg(from_f: [*c]u8, to_f: [*c]u8) void;
pub extern fn clear_file_list() void;
pub extern fn cobra_te([*c]u8, c_int, c_int, c_int) void;
pub extern fn comments_or_source(c_int) void;
pub extern fn context([*c]u8, [*c]u8) void;
pub extern fn declarations() void;
pub extern fn do_typedefs(c_int) void;
pub extern fn dogrep([*c]const u8) void;
pub extern fn dp_help() void;
pub extern fn dump_tree([*c]Lextok, c_int) void;
pub extern fn eval_prog([*c][*c]Prim, [*c]Lextok, [*c]Rtype, c_int) void;
pub extern fn fcg(from_f: [*c]u8, to_f: [*c]u8) void;
pub extern fn fct_defs() void;
pub extern fn findfunction([*c]u8, [*c]u8) void;
pub extern fn fix_imbalance() void;
pub extern fn handle_html() void;
pub extern fn list_checkers() void;
pub extern fn list_stats() void;
pub extern fn new_array([*c]u8, c_int) void;
pub extern fn patterns_create() void;
pub extern fn patterns_delete() void;
pub extern fn patterns_display([*c]const u8) void;
pub extern fn patterns_json([*c]u8) void;
pub extern fn patterns_list([*c]u8) void;
pub extern fn patterns_rename([*c]u8) void;
pub extern fn pe_help() void;
pub extern fn put_bound([*c]Bound) void;
pub extern fn put_match([*c]Match) void;
pub extern fn report_memory_use() void;
pub extern fn rescan() void;
pub extern fn reset_int(c_int) void;
pub extern fn set_operation([*c]u8) void;
pub extern fn set_string_type([*c]Lextok, [*c]u8) void;
pub extern fn set_textmode() void;
pub extern fn set_tmpname([*c]u8, [*c]const u8, c_int) void;
pub extern fn setname([*c]u8) void;
pub extern fn slice_set([*c]Named, [*c]Lextok, c_int) void;
pub extern fn stop_threads() void;
pub extern fn undo_matches() void;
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
pub export var b_cmd: [*c]u8 = null;
pub export var CobraDot: [64]u8 = @import("std").mem.zeroes([64]u8);
pub export var FsmDot: [64]u8 = @import("std").mem.zeroes([64]u8);
pub export var ShowDot: [128]u8 = @import("std").mem.zeroes([128]u8);
pub export var ShowFsm: [128]u8 = @import("std").mem.zeroes([128]u8);
pub export var yytext: [*c]u8 = null;
pub export var global_t: [*c]u8 = null;
pub export var global_n: c_int = 0;
pub export var inside_range: c_int = 0;
pub export var inverse: c_int = 0;
pub export var and_mode: c_int = 0;
pub export var display_mode: c_int = 0;
pub export var view_mode: c_int = 0;
pub export var top_only: c_int = 0;
pub export var top_up: c_int = 0;
pub export var no_caller_info: c_int = 0;
pub var prog_fd: [*c]FILE = null;
pub var C_MAIN: [*c]const u8 = "main";
pub var CobraProg: [32]u8 = @import("std").mem.zeroes([32]u8);
pub var ScriptArg: [8][*c]u8 = @import("std").mem.zeroes([8][*c]u8);
pub var dflt: [*c]u8 = @as([*c]u8, @constCast(""));
pub var ebuf: [64]u8 = @import("std").mem.zeroes([64]u8);
pub var global_s: [*c]u8 = null;
pub var prefix: [*c]u8 = null;
pub var suffix: [*c]u8 = null;
pub var specialcase: [2048]u8 = @import("std").mem.zeroes([2048]u8);
pub var flst: [2][*c][*c]FHtab = @import("std").mem.zeroes([2][*c][*c]FHtab);
pub var h_last: [*c]History = null;
pub var cnt: c_int = 0;
pub var did_prep: c_int = 0;
pub var inscript: c_int = 0;
pub var NrArgs: c_int = 0;
pub var p_stop: c_int = 0;
pub var raw: c_int = 0;
pub var re_set: [16]c_int = @import("std").mem.zeroes([16]c_int);
pub var source: c_int = 0;
pub var nowindow: c_int = 1;
pub var clearbounds: c_int = 0;
pub var rex: [16]regex_t = @import("std").mem.zeroes([16]regex_t);
pub var scripts: [*c]Script = null;
pub var s_tail: [*c]Script = null;
pub var stack: [*c]Stack = null;
pub var free_stack: [*c]Stack = null;
pub var table: [25]Commands = [25]Commands{
    Commands{
        .cmd = @as([*c]u8, @constCast("mark")),
        .f = mark,
        .explanation = @as([*c]u8, @constCast("[q] p [p2..] mark tokens matching p " ++
        "(optionally followed by p2 etc)")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("next")),
        .f = next,
        .explanation = @as([*c]u8, @constCast("[p]      move marks forward one step, " ++
        "or to a token matching p")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("back")),
        .f = back,
        .explanation = @as([*c]u8, @constCast("[p]      move marks back one step, or " ++
        "to a token matching p")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("view")),
        .f = show_scripts,
        .explanation = @as([*c]u8, @constCast("         list names of known scripts")),
        .n = 2,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("stretch")),
        .f = stretch,
        .explanation = @as([*c]u8, @constCast("[q] p [p2] add range from current marks " ++
        "upto token matching p")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("scripts")),
        .f = show_scripts,
        .explanation = @as([*c]u8, @constCast("         list names of known scripts")),
        .n = 2,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("inspect")),
        .f = inspect,
        .explanation = @as([*c]u8, @constCast("fnm lnr  show the lexical tokens on this line")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("jump")),
        .f = jump,
        .explanation = @as([*c]u8, @constCast("         move marks to end of range, if specified")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("contains")),
        .f = contains,
        .explanation = @as([*c]u8, @constCast("[q] p [p2]  clear marked ranges not " ++
        "containing token(s)")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("extend")),
        .f = extend,
        .explanation = @as([*c]u8, @constCast("p [p2]   select those marked items " ++
        "followed by p [and p2]")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("reset")),
        .f = clear,
        .explanation = @as([*c]u8, @constCast("         clear marks and ranges")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("with")),
        .f = eval,
        .explanation = @as([*c]u8, @constCast("(expr)   same as m & (expr): select " ++
        "marks with expr non-zero")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("append")),
        .f = readf,
        .explanation = @as([*c]u8, @constCast("f.c      append f.c to data structure")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("history")),
        .f = history,
        .explanation = @as([*c]u8, @constCast("         list history of commands")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("list")),
        .f = list,
        .explanation = @as([*c]u8, @constCast("[n]      print a numbered list of marked tokens")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("display")),
        .f = display,
        .explanation = @as([*c]u8, @constCast("[n [n2]] display all or a specific " ++
        "marked item from list")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("pre")),
        .f = prep,
        .explanation = @as([*c]u8, @constCast("[n [n2]] like display, but show preprocessed code")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("symbols")),
        .f = var_links,
        .explanation = @as([*c]u8, @constCast("        link identifiers to likely " ++
        "place of declaration")),
        .n = 2,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("undo")),
        .f = undo,
        .explanation = @as([*c]u8, @constCast("         undo effect of last operation " ++
        "on marks and ranges")),
        .n = 1,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("ff")),
        .f = findfunction,
        .explanation = @as([*c]u8, @constCast("s        find the source text for function s")),
        .n = 2,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("ft")),
        .f = findtype,
        .explanation = @as([*c]u8, @constCast("s        find the source text for struct s")),
        .n = 2,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("fcg")),
        .f = fcg,
        .explanation = @as([*c]u8, @constCast("[s] [t]  print function call graph " ++
        "[from fct s] [to fct t]")),
        .n = 3,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("fcts")),
        .f = fcts,
        .explanation = @as([*c]u8, @constCast("         print list of all functions defined")),
        .n = 3,
    },
    Commands{
        .cmd = @as([*c]u8, @constCast("?")),
        .f = help,
        .explanation = @as([*c]u8, @constCast("[s]      print this list, or type help")),
        .n = 1,
    },
    Commands{
        .cmd = null,
        .f = null,
        .explanation = @as([*c]u8, @constCast("end of list")),
        .n = 0,
    },
};
pub var qual: [7]Qual = [7]Qual{
    Qual{
        .s = "no",
        .param = &inverse,
    },
    Qual{
        .s = "ir",
        .param = &inside_range,
    },
    Qual{
        .s = "and",
        .param = &and_mode,
    },
    Qual{
        .s = "&",
        .param = &and_mode,
    },
    Qual{
        .s = "top",
        .param = &top_only,
    },
    Qual{
        .s = "up",
        .param = &top_up,
    },
    Qual{
        .s = null,
        .param = null,
    },
};
pub fn fcts(arg_used1: [*c]u8, arg_unused2: [*c]u8) callconv(.c) void {
    var used1 = arg_used1;
    _ = &used1;
    var unused2 = arg_unused2;
    _ = &unused2;
    const static_local___func__ = struct {
        const __func__: [4:0]u8 = "fcts".*;
    };
    _ = &static_local___func__;
    var f: [*c]FList = undefined;
    _ = &f;
    var g: [*c]FHtab = undefined;
    _ = &g;
    var z: [*c]Prim = undefined;
    _ = &z;
    var n: c_int = undefined;
    _ = &n;
    const static_local_o_caller_info = struct {
        var o_caller_info: c_int = 0;
    };
    _ = &static_local_o_caller_info;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((no_cpp == @as(c_int,
    0)) or (no_cpp == @as(c_int, 1))))),
    @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 133, "no_cpp == 0 || no_cpp == 1");
    } else _ = @as(c_int, 0);
    flist = flst[@bitCast(@as(isize, @intCast(no_cpp)))];
    if ((used1 != null) and (strcmp(used1, "0") == @as(c_int, 0))) {
        no_caller_info = 1;
    }
    if (!(flist != null) or ((static_local_o_caller_info.o_caller_info
    == @as(c_int, 1)) and (no_caller_info
    == @as(c_int, 0)))) {
        static_local_o_caller_info.o_caller_info = no_caller_info;
        fct_defs();
        if (!(flist != null)) {
            return;
        }
        flst[@bitCast(@as(isize, @intCast(no_cpp)))] = flist;
    }
    g = flist[@as(c_int, 0)];
    {
        n = 0;
        while (n < @as(c_int, 512)) : (n += 1) {
            f = g.*.fht[@bitCast(@as(isize, @intCast(n)))];
            while (f != null) : (f = f.*.nxt) {
                cnt += 1;
                if (verbose > @as(c_int, 1)) {
                    _ =
        printf("%3d %s:%d-%d: %s\n", cnt,
        f.*.p.*.fnm, f.*.p.*.lnr, if ((f.*.q
        != null) and (f.*.q.*.jmp != null))
        f.*.q.*.jmp.*.lnr else f.*.p.*.lnr,
        f.*.detail);
                }
                z = f.*.p;
                if (z.*.jmp != null) {
                    z = z.*.jmp;
                    if (z.*.prv != null) {
                        z.*.prv.*.mark += 1;
                    } else {
                        z.*.mark += 1;
                    }
                } else {
                    z.*.mark += 1;
                }
            }
        }
    }
}
pub fn regstart(p: c_int, arg_is: [*c]u8) callconv(.c) c_int {
    @import("std").debug.assert(p >= 0);
    @import("std").debug.assert(p < 16);
    _ = &p;
    var is = arg_is;
    _ = &is;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "regstart".*;
    };
    _ = &static_local___func__;
    var s: [*c]u8 = is;
    _ = &s;
    var n: c_int = undefined;
    _ = &n;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!(((is != null) and
    (p >= @as(c_int, 0))) and (p < @as(c_int,
    16))))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 182, "is && p >= 0 && p < MAX_RE");
    } else _ = @as(c_int, 0);
    if (re_set[@bitCast(@as(isize, @intCast(p)))] != @as(c_int, 0)) {
        regfree(&rex[@bitCast(@as(isize, @intCast(p)))]);
        re_set[@bitCast(@as(isize, @intCast(p)))] = 0;
    }
    while (@as(c_int, s.*) == @as(c_int, ' ')) {
        s += 1;
    }
    n = @bitCast(@as(c_uint, @truncate(strlen(s) -% @as(usize, 1))));
    while ((n > @as(c_int, 0)) and
    (@as(c_int, s[@bitCast(@as(isize,
    @intCast(n)))]) == @as(c_int, ' ')))
    {
        s[@bitCast(@as(isize, @intCast(n)))] = '\x00';
        n -= 1;
    }
    n = regcomp(&rex[@bitCast(@as(isize, @intCast(p)))], s, @as(c_int, 4) | @as(c_int, 1));
    if (n != @as(c_int, 0)) {
        _ =
        regerror(n, &rex[@bitCast(@as(isize,
        @intCast(p)))], @ptrCast(@alignCast(&ebuf)),
        @sizeOf(@TypeOf(ebuf)));
        _ = printf("%s\n", @as([*c]u8, @ptrCast(@alignCast(&ebuf))));
        return 0;
    }
    re_set[@bitCast(@as(isize, @intCast(p)))] = 1;
    return 1;
}
pub fn regmark(arg_ref: [*c]const
Prim, arg_q: [*c]const Prim, arg_s:
[*c]const u8, p: c_int) callconv(.c)
c_int {
    @import("std").debug.assert(p >= 0);
    @import("std").debug.assert(p < 16);
    var ref = arg_ref;
    _ = &ref;
    var q = arg_q;
    _ = &q;
    var s = arg_s;
    _ = &s;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "regmark".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((p >= @as(c_int, 0))
    and (p < @as(c_int, 16))))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 209, "p >= 0 && p < MAX_RE");
    } else _ = @as(c_int, 0);
    if ((@as(c_int, s.*) == @as(c_int,
    '$')) and (@as(c_int, (s + @as(usize,
    @bitCast(@as(isize, @intCast(@as(c_int,
    1)))))).*) == @as(c_int, '$'))) {
        if ((ref.*.bound != null) and (ref.*.bound.*.seq < ref.*.seq)) {
            return @intFromBool(regexec(&rex
        [@bitCast(@as(isize, @intCast(p)))],
        ref.*.bound.*.txt, 0, null, 0) ==
        @as(c_int, 0));
        } else {
            return @intFromBool(regexec(&rex
        [@bitCast(@as(isize, @intCast(p)))],
        ref.*.txt, 0, null, 0) == @as(c_int,
        0));
        }
    }
    return @intFromBool(regexec(&rex
    [@bitCast(@as(isize, @intCast(p)))],
    q.*.txt, 0, null, 0) == @as(c_int,
    0));
}
pub fn regstop() callconv(.c) void {
    var p: c_int = undefined;
    _ = &p;
    {
        p = 0;
        while (p < @as(c_int, 16)) : (p += 1) {
            if (re_set[@bitCast(@as(isize, @intCast(p)))] != 0) {
                regfree(&rex[@bitCast(@as(isize, @intCast(p)))]);
                re_set[@bitCast(@as(isize, @intCast(p)))] = 0;
            }
        }
    }
}
pub fn apply(arg_ref: [*c]const Prim,
arg_q: [*c]const Prim, arg_s: [*c]const
u8, arg_unused: c_int) callconv(.c)
c_int {
    var ref = arg_ref;
    _ = &ref;
    var q = arg_q;
    _ = &q;
    var s = arg_s;
    _ = &s;
    var unused = arg_unused;
    _ = &unused;
    blk: {
        switch (@as(c_int, s.*)) {
            @as(c_int, '\\') => {
                s += 1;
                break :blk;
            },
            @as(c_int, '@') => {
                if (strcmp(s + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1))))), "const") == @as(c_int, 0))
        {
                    return @intFromBool(strncmp(q.*.typ, "const", 5) == @as(c_int, 0));
                }
                return @intFromBool(strcmp(q.*.typ, blk_1: {
                    const ref_2 = &s;
                    ref_2.* += 1;
                    break :blk_1 ref_2.*;
                }) == @as(c_int, 0));
            },
            @as(c_int, '$') => {
                if (@as(c_int, (s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '$')) {
                    if ((ref.*.bound != null) and (ref.*.bound.*.seq < ref.*.seq)) {
                        return @intFromBool((q
        != ref) and (strcmp(ref.*.bound.*.txt,
        q.*.txt) == @as(c_int, 0)));
                    } else {
                        return @intFromBool((q
        != ref) and (strcmp(q.*.txt, ref.*.txt)
        == @as(c_int, 0)));
                    }
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    return @intFromBool(strcmp(q.*.txt, s) == @as(c_int, 0));
}
pub fn r_apply(arg_ref: [*c]const
Prim, arg_p: [*c]const Prim, arg_s:
[*c]u8, w: c_int) callconv(.c) c_int
{
    @import("std").debug.assert(w >= 0);
    @import("std").debug.assert(w < 16);
    var ref = arg_ref;
    _ = &ref;
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &w;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "r_apply".*;
    };
    _ = &static_local___func__;
    if (!(p != null)) {
        return 0;
    }
    if (@as(c_int, s.*) == @as(c_int, '(')) {
        if (did_prep == @as(c_int, 1)) {
            return do_eval(p, 0);
        }
    }
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((w >= @as(c_int, 0))
    and (w < @as(c_int, 16))))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 271, "w >= 0 && w < MAX_RE");
    } else _ = @as(c_int, 0);
    if (((w > @as(c_int, 1)) and
    (@as(c_int, s.*) == @as(c_int, '/')))
    and (re_set[@bitCast(@as(isize, @intCast(w)))]
    == @as(c_int, 0))) {
        _ = regstart(w, s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
    }
    return @intFromBool(((@as(c_int,
    s.*) != @as(c_int, '/')) and (apply(ref,
    p, s, w) != 0)) or (((@as(c_int,
    s.*) == @as(c_int, '/')) and (re_set
    [@bitCast(@as(isize, @intCast(w)))]
    != 0)) and (regmark(ref, p, s, w)
    != 0)));
}
pub export fn reproduce(seq: c_int, arg_s: [*c]const u8) void {
    _ = &seq;
    var s = arg_s;
    _ = &s;
    var q: [*c]Prim = cur;
    _ = &q;
    var r: [*c]Prim = cur;
    _ = &r;
    var z: [*c]Prim =
    if ((cur.*.bound != null) and (cur.*.bound.*.seq
    > cur.*.seq)) cur.*.bound else cur.*.jmp;
    _ = &z;
    var i: c_int = undefined;
    _ = &i;
    var n: c_int = atoi(s) + @as(c_int, 1);
    _ = &n;
    const static_local_src = struct {
        var src: [1024]u8 = @import("std").mem.zeroes([1024]u8);
    };
    _ = &static_local_src;
    const static_local_tag = struct {
        var tag: [1024]u8 = @import("std").mem.zeroes([1024]u8);
    };
    _ = &static_local_tag;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    const static_local_totag = struct {
        var totag: [2]u8 = @import("std").mem.zeroes([2]u8);
    };
    _ = &static_local_totag;
    if (z == cur.*.bound) {
        _ =
        __strcpy_chk(@ptrCast(@alignCast(&static_local_totag.totag)),
        "-", __zibra_object_size(&static_local_totag.totag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
    } else {
        _ =
        __strcpy_chk(@ptrCast(@alignCast(&static_local_totag.totag)),
        "^", __zibra_object_size(&static_local_totag.totag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
    }
    while (true) {
        cur = if (cur != null) cur.*.prv else @as([*c]Prim, null);
        if (!((((cur != null) and
        (cur != r)) and (cur.*.lnr > (q.*.lnr
        - n))) and (strcmp(cur.*.fnm, q.*.fnm)
        == @as(c_int, 0)))) break;
    }
    if (!(cur != null)) {
        cur = prim;
    }
    r = null;
    if (cur != q) {
        cur = cur.*.nxt;
    }
    while ((((cur != null) and (cur.*.lnr
    < (q.*.lnr + n))) and !(p_stop !=
    0)) and (strcmp(cur.*.fnm, q.*.fnm)
    == @as(c_int, 0))) {
        if (!(r != null) or (r.*.lnr != cur.*.lnr)) {
            if (r != null) {
                _ = fprintf(fd, "%s\n", @as([*c]u8, @ptrCast(@alignCast(&static_local_src.src))));
                if (strchr(@ptrCast(@alignCast(&static_local_tag.tag)),
        static_local_totag.totag[@as(c_int,
        0)]) != null) {
                    _ =
        fprintf(fd, "%s\n", @as([*c]u8, @ptrCast(@alignCast(&static_local_tag.tag))));
                }
            }
            if (cobra_texpr != null) {
                _ =
        __snprintf_chk(@ptrCast(@alignCast(&static_local_src.src)),
        @sizeOf(@TypeOf(static_local_src.src)),
        0, __zibra_object_size(&static_local_src.src,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "  %3d  ", cobra_lnr());
                _ =
        __snprintf_chk(@ptrCast(@alignCast(&static_local_tag.tag)),
        @sizeOf(@TypeOf(static_local_tag.tag)),
        0, __zibra_object_size(&static_local_tag.tag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        " ");
            } else {
                if (scrub != 0) {
                    _ =
        __snprintf_chk(@ptrCast(@alignCast(&static_local_src.src)),
        @sizeOf(@TypeOf(static_local_src.src)),
        0, __zibra_object_size(&static_local_src.src,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%s:%d: %.2s  ", cobra_fnm(), cobra_lnr(),
        if ((q.*.lnr == cur.*.lnr) and (n
        > @as(c_int, 1))) @as([*c]u8, @constCast("> "))
        else @as([*c]u8, @constCast("  ")));
                    _ =
        __memset_chk(@ptrCast(@alignCast(@as(
        [*c]u8, @ptrCast(@alignCast(&static_local_tag.tag))))),
        ' ', strlen(@ptrCast(@alignCast(&static_local_src.src))),
        __zibra_object_size(&static_local_tag.tag,
        0));
                    static_local_tag.tag
        [strlen(@ptrCast(@alignCast(&static_local_src.src)))]
        = '\x00';
                } else if (unnumbered != 0) {
                    _ =
        __strcpy_chk(@ptrCast(@alignCast(&static_local_src.src)),
        "", __zibra_object_size(&static_local_src.src,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                    _ =
        __strcpy_chk(@ptrCast(@alignCast(&static_local_tag.tag)),
        "", __zibra_object_size(&static_local_tag.tag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                } else {
                    _ =
        __snprintf_chk(@ptrCast(@alignCast(&static_local_src.src)),
        @sizeOf(@TypeOf(static_local_src.src)),
        0, __zibra_object_size(&static_local_src.src,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%3d: %.2s%3d  ", seq, if ((q.*.lnr
        == cur.*.lnr) and (n > @as(c_int,
        1))) @as([*c]u8, @constCast("> "))
        else @as([*c]u8, @constCast("  ")),
        cobra_lnr());
                    _ =
        __snprintf_chk(@ptrCast(@alignCast(&static_local_tag.tag)),
        @sizeOf(@TypeOf(static_local_tag.tag)),
        0, __zibra_object_size(&static_local_tag.tag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%3d: ", seq);
                    if (!(tgrep != 0)) {
                        _ = fprintf(fd, "\n");
                    }
                    {
                        i = 5;
                        while (@as(usize,
        @bitCast(@as(c_long, i))) < strlen(@ptrCast(@alignCast(&static_local_src.src))))
        : (i += 1) {
                            static_local_tag.tag[@bitCast(@as(isize, @intCast(i)))] = ' ';
                        }
                    }
                    static_local_tag.tag[@bitCast(@as(isize, @intCast(i)))] = '\x00';
                }
            }
            r = cur;
        }
        if (((strlen(@ptrCast(@alignCast(&static_local_src.src)))
        +% strlen(cobra_txt())) +% @as(usize,
        1)) < @sizeOf(@TypeOf(static_local_src.src)))
        {
            _ =
        __strcat_chk(@ptrCast(@alignCast(&static_local_src.src)),
        cobra_txt(), __zibra_object_size(&static_local_src.src,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
            _ =
        __strcat_chk(@ptrCast(@alignCast(&static_local_src.src)),
        " ", __zibra_object_size(&static_local_src.src,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
            {
                i = 0;
                while (@as(usize, @bitCast(@as(c_long, i))) < strlen(cobra_txt())) : (i += 1) {
                    if (cur.*.mark != 0) {
                        _ =
        __strcat_chk(@ptrCast(@alignCast(&static_local_tag.tag)),
        ".", __zibra_object_size(&static_local_tag.tag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                    } else if ((cur > q) and (cur <= z)) {
                        _ =
        __strcat_chk(@ptrCast(@alignCast(&static_local_tag.tag)),
        @ptrCast(@alignCast(&static_local_totag.totag)),
        __zibra_object_size(&static_local_tag.tag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                    } else {
                        _ =
        __strcat_chk(@ptrCast(@alignCast(&static_local_tag.tag)),
        " ", __zibra_object_size(&static_local_tag.tag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                    }
                }
            }
            _ =
        __strcat_chk(@ptrCast(@alignCast(&static_local_tag.tag)),
        " ", __zibra_object_size(&static_local_tag.tag,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        }
        cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
    }
    _ = fprintf(fd, "%s\n", @as([*c]u8, @ptrCast(@alignCast(&static_local_src.src))));
    if ((strchr(@ptrCast(@alignCast(&static_local_tag.tag)),
    static_local_totag.totag[@as(c_int,
    0)]) != null) or (strchr(@ptrCast(@alignCast(&static_local_tag.tag)),
    '.') != null)) {
        _ = fprintf(fd, "%s\n", @as([*c]u8, @ptrCast(@alignCast(&static_local_tag.tag))));
    }
    cur = q;
}
pub fn same_level(arg_a: [*c]const Prim, arg_b: [*c]const Prim) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    if (strcmp(a.*.txt, "{") == @as(c_int, 0)) {
        if (strcmp(b.*.txt, "}") != @as(c_int, 0)) {
            return @intFromBool(@as(c_int, a.*.curly) == (@as(c_int, b.*.curly) - @as(c_int, 1)));
        }
        return @intFromBool(@as(c_int, a.*.curly) == @as(c_int, b.*.curly));
    }
    if (strcmp(a.*.txt, "(") == @as(c_int, 0)) {
        if (strcmp(b.*.txt, ")") != @as(c_int, 0)) {
            return @intFromBool(@as(c_int, a.*.round) == (@as(c_int, b.*.round) - @as(c_int, 1)));
        }
        return @intFromBool(@as(c_int, a.*.round) == @as(c_int, b.*.round));
    }
    if (strcmp(a.*.txt, "[") == @as(c_int, 0)) {
        if (strcmp(b.*.txt, "]") != @as(c_int, 0)) {
            return @intFromBool(@as(c_int,
        a.*.bracket) == (@as(c_int, b.*.bracket)
        - @as(c_int, 1)));
        }
        return @intFromBool(@as(c_int, a.*.bracket) == @as(c_int, b.*.bracket));
    }
    return @intFromBool(@as(c_int, a.*.curly) == @as(c_int, b.*.curly));
}
pub fn one_up(arg_a: [*c]const Prim, arg_b: [*c]const Prim) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    if (strcmp(a.*.txt, "{") == @as(c_int, 0)) {
        return @intFromBool(@as(c_int, a.*.curly) == (@as(c_int, b.*.curly) + @as(c_int, 1)));
    }
    if (strcmp(a.*.txt, "(") == @as(c_int, 0)) {
        return @intFromBool(@as(c_int, a.*.round) == (@as(c_int, b.*.round) + @as(c_int, 1)));
    }
    if (strcmp(a.*.txt, "[") == @as(c_int, 0)) {
        return @intFromBool(@as(c_int, a.*.bracket) == (@as(c_int, b.*.bracket) + @as(c_int, 1)));
    }
    return @intFromBool(@as(c_int, a.*.curly) == (@as(c_int, b.*.curly) + @as(c_int, 1)));
}
pub fn add_history(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var h: [*c]History = undefined;
    _ = &h;
    if ((h_last != null) and (strcmp(h_last.*.s, s) == @as(c_int, 0))) {
        return;
    }
    h = @ptrCast(@alignCast(emalloc(@sizeOf(History), 45)));
    h.*.s = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 46)));
    _ = __strcpy_chk(h.*.s, s, __zibra_object_size(h.*.s,
    if (@as(c_int, 2) > @as(c_int, 1))
    @as(c_int, 1) else @as(c_int, 0)));
    if (h_last != null) {
        h_last.*.nxt = h;
    }
    h.*.prv = h_last;
    h_last = h;
}
pub fn rev_print(arg_h: [*c]const History) callconv(.c) void {
    var h = arg_h;
    _ = &h;
    if (h != null) {
        rev_print(h.*.prv);
        _ = printf("%3d: %s\n", blk: {
            const ref = &cnt;
            ref.* += 1;
            break :blk ref.*;
        }, h.*.s);
    }
}
pub fn nextarg(arg_in: [*c]u8) callconv(.c) [*c]u8 {
    var in = arg_in;
    _ = &in;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "nextarg".*;
    };
    _ = &static_local___func__;
    var i: c_int = undefined;
    _ = &i;
    var n: c_int = undefined;
    _ = &n;
    if (@as(c_int, in.*) == @as(c_int, '\x00')) {
        return in;
    }
    while (!(isspace(@as(uchar, in.*)) != 0) and (@as(c_int, in.*) != @as(c_int, '\x00'))) {
        if ((@as(c_int, in.*) ==
        @as(c_int, '\\')) and (@as(c_int,
        (in + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '\x00'))) {
            in += 1;
        }
        in += 1;
    }
    while (isspace(@as(uchar, in.*)) != 0) {
        (blk: {
            const ref = &in;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).* = '\x00';
    }
    {
        i = 0;
        while (qual[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
            n = @bitCast(@as(c_uint, @truncate(strlen(qual[@bitCast(@as(isize, @intCast(i)))].s))));
            if (__builtin.expect(@as(c_long,
        @intFromBool(!(n < @as(c_int, 2048)))),
        @as(c_long, 0)) != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 481, "n < MAXYYTEXT");
            } else _ = @as(c_int, 0);
            if ((strncmp(in, qual[@bitCast(@as(isize,
        @intCast(i)))].s, @bitCast(@as(c_long,
        n))) == @as(c_int, 0)) and ((isspace(@as(uchar,
        in[@bitCast(@as(isize, @intCast(n)))]))
        != 0) or (@as(c_int, in[@bitCast(@as(isize,
        @intCast(n)))]) == @as(c_int, '\x00'))))
        {
                qual[@bitCast(@as(isize, @intCast(i)))].param.* = 1;
                return nextarg(in);
            }
        }
    }
    return in;
}
pub fn skipwhite(arg_c: [*c]const u8) callconv(.c) [*c]const u8 {
    var c = arg_c;
    _ = &c;
    while (isspace(@as(uchar, c.*)) != 0) {
        c += 1;
    }
    return c;
}
pub fn trimline(arg_buf: [*c]u8) callconv(.c) [*c]u8 {
    var buf = arg_buf;
    _ = &buf;
    var c: [*c]u8 = undefined;
    _ = &c;
    if (!(prog_fd != null)) {
        if (((((@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strchr(buf, '#');
            c = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque,
        null)) and (c > buf)) and (isspace(@as(uchar,
        (c - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) !=
        0)) or (((@as(?*anyopaque, @ptrCast(@alignCast(blk:
        {
            const tmp = strrchr(buf, '#');
            c = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque,
        null)) and (c > buf)) and (isspace(@as(uchar,
        (c - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) !=
        0))) or (@as(?*anyopaque, @ptrCast(@alignCast(blk:
        {
            const tmp = strchr(buf, '\n');
            c = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null))) {
            while (true) {
                (blk: {
                    const ref = &c;
                    const tmp = ref.*;
                    ref.* -= 1;
                    break :blk tmp;
                }).* = '\x00';
                if (!((c >= buf) and (isspace(@as(uchar, c.*)) != 0))) break;
            }
        }
    }
    return @ptrCast(@alignCast(@constCast(skipwhite(buf))));
}
pub fn backup_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "backup_range".*;
    };
    _ = &static_local___func__;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]TokRange = undefined;
    _ = &r;
    var e: c_int = undefined;
    _ = &e;
    var n: c_int = undefined;
    _ = &n;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    if (verbose == @as(c_int, 1)) {
        _ =
        printf("i=%d from %d upto %d (%p -- %p)\n",
        i.*, tokrange[@bitCast(@as(isize,
        @intCast(i.*)))].*.from.*.seq, tokrange
        [@bitCast(@as(isize, @intCast(i.*)))].*.upto.*.seq,
        @as(?*anyopaque, @ptrCast(@alignCast(tokrange
        [@bitCast(@as(isize, @intCast(i.*)))].*.from))),
        @as(?*anyopaque, @ptrCast(@alignCast(tokrange
        [@bitCast(@as(isize, @intCast(i.*)))].*.upto))));
        if (__builtin.expect(@as(c_long,
        @intFromBool(!(((i.* >= @as(c_int,
        0)) and (i.* < Ncore)) and (tokrange
        [@bitCast(@as(isize, @intCast(i.*)))]
        != null)))), @as(c_long, 0)) != 0)
        {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 533, "*i >= 0 && *i < Ncore && tokrange[*i]");
        } else _ = @as(c_int, 0);
        if (__builtin.expect(@as(c_long,
        @intFromBool(!((tokrange[@bitCast(@as(isize,
        @intCast(i.*)))].*.from != null)
        and (tokrange[@bitCast(@as(isize,
        @intCast(i.*)))].*.upto != null)))),
        @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 534, "tokrange[*i]->from && tokrange[*i]->upto");
        } else _ = @as(c_int, 0);
    }
    n = global_n;
    r = tokrange[@bitCast(@as(isize, @intCast(i.*)))];
    if (((r != null) and (r.*.from != null)) and (r.*.upto != null)) {
        e = if (r.*.upto != null) r.*.upto.*.seq else plst.*.seq;
        {
            q = r.*.from;
            while ((q != null) and (q.*.seq <= e)) : (q = q.*.nxt) {
                q.*.mset[@bitCast(@as(isize, @intCast(n)))] = @truncate(q.*.mark);
                q.*.mbnd[@bitCast(@as(isize, @intCast(n)))] = q.*.bound;
            }
        }
    }
    return null;
}
pub fn backup(arg_n: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_n >= 0);
    @import("std").debug.assert(arg_n < 4);
    var n = arg_n;
    _ = &n;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "backup".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((n >= @as(c_int, 0))
    and (n < @as(c_int, 4))))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 553, "n >= 0 && n < 4");
    } else _ = @as(c_int, 0);
    if (Ncore == @as(c_int, 1)) {
        {
            cur = prim;
            while (cur != null) : (cur = cur.*.nxt) {
                cur.*.mset[@bitCast(@as(isize, @intCast(n)))] = @truncate(cur.*.mark);
                cur.*.mbnd[@bitCast(@as(isize, @intCast(n)))] = cur.*.bound;
            }
        }
    } else {
        global_n = n;
        run_threads(backup_range);
    }
}
pub export fn save_range(arg_arg: ?*anyopaque) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var n: c_int = undefined;
    _ = &n;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    var t: [*c]u8 = global_t;
    _ = &t;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    n = global_n;
    if (@as(c_int, t.*) == @as(c_int, '|')) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if ((r.*.mark !=
        0) and !(@as(c_int, r.*.mset[@bitCast(@as(isize,
        @intCast(n)))]) != 0)) {
                    r.*.mset[@bitCast(@as(isize, @intCast(n)))] = @truncate(r.*.mark);
                    local_cnt += 1;
                    if (r.*.bound != null) {
                        r.*.mbnd[@bitCast(@as(isize, @intCast(n)))] = r.*.bound;
                    }
                }
            }
        }
    } else if (@as(c_int, t.*) == @as(c_int, '&')) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (@as(c_int, r.*.mset[@bitCast(@as(isize, @intCast(n)))]) != 0) {
                    if (!(r.*.mark != 0)) {
                        r.*.mset[@bitCast(@as(isize, @intCast(n)))] = 0;
                        r.*.mbnd[@bitCast(@as(isize, @intCast(n)))] = null;
                    } else {
                        local_cnt += 1;
                    }
                }
            }
        }
    } else if (@as(c_int, t.*) == @as(c_int, '^')) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (@as(c_int, r.*.mset[@bitCast(@as(isize, @intCast(n)))]) != 0) {
                    if (r.*.mark != 0) {
                        r.*.mset[@bitCast(@as(isize, @intCast(n)))] = 0;
                        r.*.mbnd[@bitCast(@as(isize, @intCast(n)))] = null;
                    } else {
                        local_cnt += 1;
                    }
                }
            }
        }
    } else {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                r.*.mset[@bitCast(@as(isize, @intCast(n)))] = @truncate(r.*.mark);
                r.*.mbnd[@bitCast(@as(isize, @intCast(n)))] = r.*.bound;
                if (r.*.mark != 0) {
                    local_cnt += 1;
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn save(arg_s: [*c]const u8, arg_t: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var tmp: [*c]const u8 = undefined;
    _ = &tmp;
    var n: c_int = undefined;
    _ = &n;
    if (@as(c_int, s.*) != 0) {
        blk: {
            switch (@as(c_int, s.*)) {
                @as(c_int, '&'), @as(c_int, '|'), @as(c_int, '^') => {
                    tmp = t;
                    t = s;
                    s = tmp;
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
    }
    if (!(@as(c_int, s.*) != 0) or !(isdigit(@as(uchar, s.*)) != 0)) {
        _ = printf("invalid command - save n or >n with n: 1..3\n");
        return 0;
    }
    n = atoi(s);
    if ((n < @as(c_int, 1)) or (n > @as(c_int, 3))) {
        _ = printf("invalid set - save 1..3\n");
        return 0;
    }
    global_t = @ptrCast(@alignCast(@constCast(t)));
    global_n = n;
    run_threads(save_range);
    return cnt;
}
pub export fn clear_range(arg_arg: ?*anyopaque) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "clear_range".*;
    };
    _ = &static_local___func__;
    var q: [*c]Prim = undefined;
    _ = &q;
    var z: [*c]TokRange = undefined;
    _ = &z;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    z = tokrange[@bitCast(@as(isize, @intCast(i.*)))];
    if (verbose == @as(c_int, 1)) {
        if (__builtin.expect(@as(c_long,
        @intFromBool(!(((i.* >= @as(c_int,
        0)) and (i.* < Ncore)) and (z !=
        null)))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 663, "*i >= 0 && *i < Ncore && z");
        } else _ = @as(c_int, 0);
        if (__builtin.expect(@as(c_long,
        @intFromBool(!((z.*.from != null)
        and (z.*.upto != null)))), @as(c_long,
        0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 664, "z->from && z->upto");
        } else _ = @as(c_int, 0);
        _ =
        printf("core %d: from %d upto %d (%p -- %p)\n",
        i.*, z.*.from.*.seq, z.*.upto.*.seq,
        @as(?*anyopaque, @ptrCast(@alignCast(z.*.from))),
        @as(?*anyopaque, @ptrCast(@alignCast(z.*.upto))));
    }
    {
        q = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
        while ((q != null) and (q.*.seq
        <= tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto.*.seq))
        : (q = q.*.nxt) {
            q.*.mset[@as(c_int, 0)] = @truncate(q.*.mark);
            q.*.mark = 0;
            if (clearbounds != 0) {
                q.*.mbnd[@as(c_int, 0)] = q.*.bound;
                q.*.bound = null;
            }
        }
    }
    return null;
}
pub fn clear(arg_f: [*c]u8, arg_unused: [*c]u8) callconv(.c) void {
    var f = arg_f;
    _ = &f;
    var unused = arg_unused;
    _ = &unused;
    if (strcmp(f, "all") == @as(c_int, 0)) {
        clearbounds = 1;
        clear_seen();
    }
    run_threads(clear_range);
    clr_matches(0);
    cnt = blk: {
        const tmp = @as(c_int, 0);
        clearbounds = tmp;
        break :blk tmp;
    };
}
pub export fn restore_range(arg_arg: ?*anyopaque) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var n: c_int = undefined;
    _ = &n;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    var t: [*c]u8 = global_t;
    _ = &t;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    n = global_n;
    if (@as(c_int, t.*) == @as(c_int, '|')) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (!(r.*.mark !=
        0) and (@as(c_int, r.*.mset[@bitCast(@as(isize,
        @intCast(n)))]) != 0)) {
                    r.*.mark = r.*.mset[@bitCast(@as(isize, @intCast(n)))];
                    local_cnt += 1;
                    if (r.*.mbnd[@bitCast(@as(isize, @intCast(n)))] != null) {
                        r.*.bound = r.*.mbnd[@bitCast(@as(isize, @intCast(n)))];
                    }
                }
            }
        }
    } else if (@as(c_int, t.*) == @as(c_int, '&')) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (r.*.mark != 0) {
                    if (!(@as(c_int, r.*.mset[@bitCast(@as(isize, @intCast(n)))]) != 0)) {
                        r.*.mark = 0;
                        r.*.bound = null;
                    } else {
                        local_cnt += 1;
                    }
                }
            }
        }
    } else if (@as(c_int, t.*) == @as(c_int, '^')) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (r.*.mark != 0) {
                    if (@as(c_int, r.*.mset[@bitCast(@as(isize, @intCast(n)))]) != 0) {
                        r.*.mark = 0;
                        r.*.bound = null;
                    } else {
                        local_cnt += 1;
                    }
                }
            }
        }
    } else {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                r.*.mark = r.*.mset[@bitCast(@as(isize, @intCast(n)))];
                r.*.bound = r.*.mbnd[@bitCast(@as(isize, @intCast(n)))];
                if (r.*.mark != 0) {
                    local_cnt += 1;
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn restore(arg_s: [*c]const u8, arg_t: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var tmp: [*c]const u8 = undefined;
    _ = &tmp;
    var n: c_int = undefined;
    _ = &n;
    if (@as(c_int, s.*) != 0) {
        blk: {
            switch (@as(c_int, s.*)) {
                @as(c_int, '&'), @as(c_int, '|'), @as(c_int, '^') => {
                    tmp = t;
                    t = s;
                    s = tmp;
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
    }
    if (!(@as(c_int, s.*) != 0) or !(isdigit(@as(uchar, s.*)) != 0)) {
        _ = printf("invalid command - restore n or <n with n: 1..3\n");
        return 0;
    }
    n = atoi(s);
    if ((n < @as(c_int, 1)) or (n > @as(c_int, 3))) {
        _ = printf("invalid set - restore 1..3\n");
        return 0;
    }
    global_t = @ptrCast(@alignCast(@constCast(t)));
    global_n = n;
    run_threads(restore_range);
    return cnt;
}
pub fn push_stack(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t: [*c]Stack = undefined;
    _ = &t;
    var i: c_int = undefined;
    _ = &i;
    {
        t = stack;
        while (t != null) : (t = t.*.nxt) {
            if (t.*.nm == s) {
                _ = fprintf(__stderrp, "error: script is recursive %s\n", s);
                return 0;
            }
        }
    }
    if (free_stack != null) {
        t = free_stack;
        free_stack = free_stack.*.nxt;
    } else {
        t = @ptrCast(@alignCast(emalloc(@sizeOf(Stack), 47)));
    }
    t.*.nm = s;
    t.*.nxt = stack;
    t.*.na = NrArgs;
    {
        i = 0;
        while (i < NrArgs) : (i += 1) {
            t.*.sa[@bitCast(@as(isize,
        @intCast(i)))] = ScriptArg[@bitCast(@as(isize,
        @intCast(i)))];
        }
    }
    stack = t;
    return 1;
}
pub fn pop_stack(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t: [*c]Stack = stack;
    _ = &t;
    var i: c_int = undefined;
    _ = &i;
    if (!(t != null) or (t.*.nm != s)) {
        _ =
        fprintf(__stderrp, "error: stack error %s - %s\n",
        s, if (t != null) t.*.nm else @as(
        [*c]const u8, @ptrCast(@alignCast(@as(
        [*c]u8, @constCast(""))))));
        return 0;
    }
    stack = stack.*.nxt;
    NrArgs = t.*.na;
    {
        i = 0;
        while (i < NrArgs) : (i += 1) {
            ScriptArg[@bitCast(@as(isize,
        @intCast(i)))] = t.*.sa[@bitCast(@as(isize,
        @intCast(i)))];
        }
    }
    t.*.nxt = free_stack;
    free_stack = t;
    return 1;
}
pub fn findtype_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var s: [*c]u8 = global_s;
    _ = &s;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if ((((@as(c_int, r.*.round)
        > @as(c_int, 0)) or (@as(c_int, r.*.bracket)
        > @as(c_int, 0))) or (strcmp(r.*.txt,
        "struct") != @as(c_int, 0))) or (strcmp(r.*.nxt.*.txt,
        s) != @as(c_int, 0))) {
                continue;
            }
            {
                q = r.*.nxt;
                while (q != null) : (q = q.*.nxt) {
                    if (strcmp(q.*.txt, ";") == @as(c_int, 0)) {
                        break;
                    }
                    if (strcmp(q.*.txt, "{") == @as(c_int, 0)) {
                        {
                            r = q;
                            while (r != null) : (r = r.*.nxt) {
                                r.*.mark = 1;
                                if (r == q.*.jmp) {
                                    break;
                                }
                            }
                        }
                        local_cnt += 1;
                        break;
                    }
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub export fn run_threads(arg_f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void {
    var f = arg_f;
    _ = &f;
    var i: c_int = undefined;
    _ = &i;
    if (@as(?*anyopaque, @ptrCast(@alignCast(tokrange))) == @as(?*anyopaque, null)) {
        _ = fprintf(__stderrp, "error: no tokens\n");
        return;
    }
    if (Ncore == @as(c_int, 1)) {
        i = 0;
        start_timer(0);
        _ = f.?(@ptrCast(@alignCast(&i)));
        stop_timer(0, 0, "A");
        cnt = tokrange[@as(c_int, 0)].*.param;
    } else {
        {
            i = 0;
            while (i < Ncore) : (i += 1) {
                start_timer(i);
                tokrange[@bitCast(@as(isize, @intCast(i)))].*.param = 0;
                _ =
        pthread_create(&t_id[@bitCast(@as(isize,
        @intCast(i)))], null, f, @ptrCast(@alignCast(&tokrange
        [@bitCast(@as(isize, @intCast(i)))].*.seq)));
            }
        }
        {
            i = blk: {
                const tmp = @as(c_int, 0);
                cnt = tmp;
                break :blk tmp;
            };
            while (i < Ncore) : (i += 1) {
                _ = pthread_join(t_id[@bitCast(@as(isize, @intCast(i)))], null);
                stop_timer(i, 0, "B");
                cnt += tokrange[@bitCast(@as(isize, @intCast(i)))].*.param;
            }
        }
    }
}
pub export fn run_bup_threads(arg_f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void {
    var f = arg_f;
    _ = &f;
    if (!(read_stdin != 0)) {
        if (verbose > @as(c_int, 1)) {
            _ = printf("backup\n");
        }
        backup(0);
        if (verbose > @as(c_int, 1)) {
            _ = printf("prog\n");
        }
    }
    run_threads(f);
    regstop();
    if (verbose > @as(c_int, 1)) {
        _ = printf("---\n");
    }
}
pub fn findtype(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    global_s = s;
    global_t = t;
    run_bup_threads(findtype_range);
}
pub fn browse(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    const static_local_f = struct {
        var f: [*c]Files = null;
    };
    _ = &static_local_f;
    const static_local_floc = struct {
        var floc: c_int = 1;
    };
    _ = &static_local_floc;
    const static_local_lastcall = struct {
        var lastcall: [*c]u8 = null;
    };
    _ = &static_local_lastcall;
    var n: c_int = 1;
    _ = &n;
    if (isdigit(@as(uchar, t.*)) != 0) {
        n = atoi(t);
    } else if (isdigit(@as(uchar, s.*)) != 0) {
        n = atoi(s);
        s = t;
    }
    if (strlen(s) > @as(usize, 0)) {
        static_local_f.f = seenbefore(s, 1);
        static_local_floc.floc = n;
    } else if (n > @as(c_int, 1)) {
        static_local_floc.floc = n;
    } else {
        static_local_floc.floc += 21;
    }
    if (!(static_local_f.f != null)) {
        _ = printf("no such file '%s'\n", s);
        return;
    }
    cur = static_local_f.f.*.first_token;
    if ((strlen(static_local_f.f.*.s)
    > @as(usize, 0)) and (!(static_local_lastcall.lastcall
    != null) or (strcmp(static_local_lastcall.lastcall,
    static_local_f.f.*.s) != @as(c_int,
    0)))) {
        static_local_lastcall.lastcall
        = @ptrCast(@alignCast(emalloc(strlen(static_local_f.f.*.s)
        +% @as(usize, 1), 48)));
        _ =
        __strcpy_chk(static_local_lastcall.lastcall,
        static_local_f.f.*.s, __zibra_object_size(static_local_lastcall.lastcall,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        s = static_local_f.f.*.s;
    } else if ((strlen(s) == @as(usize, 0)) or (strlen(static_local_f.f.*.s) == @as(usize, 0))) {
        s = static_local_lastcall.lastcall;
    }
    show_line(__stdoutp, s, 0, static_local_floc.floc, static_local_floc.floc + @as(c_int, 20), 1);
}
pub fn parse_args(arg_s: [*c]const u8) callconv(.c) [*c]ArgList {
    var s = arg_s;
    _ = &s;
    var a: [*c]ArgList = null;
    _ = &a;
    var t: [*c]ArgList = undefined;
    _ = &t;
    var last: [*c]ArgList = null;
    _ = &last;
    var i: c_int = undefined;
    _ = &i;
    var b: [1024]u8 = undefined;
    _ = &b;
    s = skipwhite(s);
    while (strlen(s) > @as(usize, 0)) {
        t = @ptrCast(@alignCast(emalloc(@sizeOf(ArgList), 49)));
        {
            i = 0;
            while (((isalnum(@as(uchar,
        s.*)) != 0) or (@as(c_int, s.*) ==
        @as(c_int, '_'))) and (@as(c_ulong,
        @bitCast(@as(c_long, i))) < (@sizeOf(@TypeOf(b))
        -% @as(c_ulong, 1)))) : (i += 1)
        {
                b[@bitCast(@as(isize, @intCast(i)))] = (blk: {
                    const ref = &s;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).*;
            }
        }
        b[@bitCast(@as(isize, @intCast(i)))] = '\x00';
        t.*.nm =
        @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&b)))
        +% @as(usize, 1), 50)));
        _ =
        __strcpy_chk(t.*.nm, @ptrCast(@alignCast(&b)),
        __zibra_object_size(t.*.nm, if (@as(c_int,
        2) > @as(c_int, 1)) @as(c_int, 1)
        else @as(c_int, 0)));
        if (!(a != null)) {
            a = t;
        } else {
            last.*.nxt = t;
        }
        last = t;
        s = skipwhite(s);
        if (@as(c_int, s.*) != @as(c_int, '\x00')) {
            if (@as(c_int, s.*) != @as(c_int, ',')) {
                _ = fprintf(__stderrp, "error: expecting ',' saw: '%c'\n", s.*);
                break;
            }
            s = skipwhite(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
        }
    }
    return a;
}
pub fn show_scripts(arg_unused1: [*c]u8, arg_unused2: [*c]u8) callconv(.c) void {
    var unused1 = arg_unused1;
    _ = &unused1;
    var unused2 = arg_unused2;
    _ = &unused2;
    var s: [*c]Script = undefined;
    _ = &s;
    var a: [*c]ArgList = undefined;
    _ = &a;
    var n: c_int = undefined;
    _ = &n;
    {
        s = scripts;
        while (s != null) : (s = s.*.nxt) {
            _ = printf(" %s", s.*.nm);
            n = 0;
            {
                a = s.*.arg;
                while (a != null) : (a = a.*.nxt) {
                    if ((blk: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }) > @as(c_int, 0)) {
                        _ = printf(", ");
                    } else {
                        _ = printf("(");
                    }
                    _ = printf("%s", a.*.nm);
                }
            }
            _ =
        printf("%s", if (n > @as(c_int, 0))
        @as([*c]u8, @constCast(")\n")) else
        @as([*c]u8, @constCast("\n")));
        }
    }
}
pub fn one_script(arg_fd: [*c]FILE,
arg_nm: [*c]const u8, arg_buf: [*c]u8,
sz: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_fd != null);
    @import("std").debug.assert(sz == @as(c_int, 1024));
    var fd = arg_fd;
    _ = &fd;
    var nm = arg_nm;
    _ = &nm;
    var buf = arg_buf;
    _ = &buf;
    _ = &sz;
    var s: [*c]Script = undefined;
    _ = &s;
    var x: [*c]Cmd = undefined;
    _ = &x;
    var last: [*c]Cmd = null;
    _ = &last;
    var c: [*c]u8 = undefined;
    _ = &c;
    c = strchr(nm, '(');
    if (@as(?*anyopaque, @ptrCast(@alignCast(c))) != @as(?*anyopaque, null)) {
        c.* = '\x00';
    }
    {
        s = scripts;
        while (s != null) : (s = s.*.nxt) {
            if (strcmp(s.*.nm, nm) == @as(c_int, 0)) {
                break;
            }
        }
    }
    if (!(s != null)) {
        s = @ptrCast(@alignCast(emalloc(@sizeOf(Script), 51)));
        if (!(scripts != null)) {
            scripts = blk: {
                const tmp = s;
                s_tail = tmp;
                break :blk tmp;
            };
        } else {
            s_tail.*.nxt = s;
            s_tail = s;
        }
    }
    s.*.nm = @ptrCast(@alignCast(emalloc(strlen(nm) +% @as(usize, 1), 52)));
    _ = __strcpy_chk(s.*.nm, nm,
    __zibra_object_size(s.*.nm, if (@as(c_int,
    2) > @as(c_int, 1)) @as(c_int, 1)
    else @as(c_int, 0)));
    if (@as(?*anyopaque, @ptrCast(@alignCast(c))) != @as(?*anyopaque, null)) {
        c.* = '(';
    }
    c = strchr(buf, '#');
    if ((@as(?*anyopaque, @ptrCast(@alignCast(c)))
    != @as(?*anyopaque, null)) and ((c
    == buf) or (@as(c_int, (c - @as(usize,
    @bitCast(@as(isize, @intCast(@as(c_int,
    1)))))).*) != @as(c_int, '\\'))))
    {
        c.* = '\x00';
    }
    c = strchr(buf, '(');
    if (@as(?*anyopaque, @ptrCast(@alignCast(c))) != @as(?*anyopaque, null)) {
        var d: [*c]u8 = undefined;
        _ = &d;
        d = strchr(c, ')');
        if (@as(?*anyopaque, @ptrCast(@alignCast(d))) == @as(?*anyopaque, null)) {
            _ = fprintf(__stderrp, "error: missing ')' in '%s'\n", buf);
        } else {
            d.* = '\x00';
            if (d > (c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))))) {
                s.*.arg = parse_args(c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
            }
        }
    }
    while (fgets(buf, sz, fd) != null) {
        if (strncmp(buf, "def", 3) == @as(c_int, 0)) {
            return 1;
        }
        if (strncmp(buf, "end", 3) == @as(c_int, 0)) {
            _ =
        __strcpy_chk(buf, "", __zibra_object_size(buf,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
            return 1;
        }
        c = buf;
        x = @ptrCast(@alignCast(emalloc(@sizeOf(Cmd), 53)));
        x.*.cmd = @ptrCast(@alignCast(emalloc(strlen(c) +% @as(usize, 1), 54)));
        _ =
        __strcpy_chk(x.*.cmd, c, __zibra_object_size(x.*.cmd,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        x.*.work = @ptrCast(@alignCast(emalloc(strlen(c) +% @as(usize, 1), 55)));
        _ =
        __strcpy_chk(x.*.work, "", __zibra_object_size(x.*.work,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        if (last != null) {
            last.*.nxt = x;
            last = x;
        } else {
            s.*.txt = x;
            last = x;
        }
    }
    return 0;
}
pub fn check_list(arg_lst: [*c]ArgList,
arg_c: [*c]u8, arg_s: [*c]u8, arg_len:
c_int) callconv(.c) void {
    @import("std").debug.assert(arg_len > 0);
    @import("std").debug.assert(arg_s != arg_c);
    var lst = arg_lst;
    _ = &lst;
    var c = arg_c;
    _ = &c;
    var s = arg_s;
    _ = &s;
    var len = arg_len;
    _ = &len;
    var n: [*c]ArgList = undefined;
    _ = &n;
    var cntr: c_int = len;
    _ = &cntr;
    while (strlen(c) > @as(usize, 0)) {
        {
            n = lst;
            while (n != null) : (n = n.*.nxt) {
                if (((strncmp(c,
        n.*.nm, strlen(n.*.nm)) == @as(c_int,
        0)) and !(isalnum(@as(uchar, c[strlen(n.*.nm)]))
        != 0)) and (@as(c_int, c[strlen(n.*.nm)])
        != @as(c_int, '_'))) {
                    if ((n.*.s != null) and (strlen(n.*.s) > @as(usize, 0))) {
                        _ =
        __snprintf_chk(s, @bitCast(@as(c_long,
        len)), 0, __zibra_object_size(s,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%s", n.*.s);
                        s += strlen(n.*.s);
                        {
                            const ref = &len;
                            ref.*
        = @bitCast(@as(c_uint, @truncate(@as(usize,
        @bitCast(@as(c_long, ref.*))) -%
        strlen(n.*.s))));
                        }
                    }
                    c += strlen(n.*.nm);
                    break;
                }
            }
        }
        if (!(n != null)) {
            while (true) {
                if ((blk: {
                    const ref = &cntr;
                    const tmp = ref.*;
                    ref.* -= 1;
                    break :blk tmp;
                }) <= @as(c_int, 0)) {
                    s.* = '\x00';
                    _ =
        __strcat_chk(s, c, __zibra_object_size(s,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
                    return;
                }
                (blk: {
                    const ref = &s;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).* = (blk: {
                    const ref = &c;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).*;
                if (!((isalnum(@as(uchar,
        (c - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) !=
        0) or (@as(c_int, (c - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '_'))))
        break;
            }
        }
    }
    s.* = '\x00';
}
pub fn cnt_delta(arg_lst: [*c]ArgList, arg_c: [*c]const u8, arg_len: [*c]c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_len != null);
    var lst = arg_lst;
    _ = &lst;
    var c = arg_c;
    _ = &c;
    var len = arg_len;
    _ = &len;
    var n: [*c]ArgList = undefined;
    _ = &n;
    var s: [*c]const u8 = undefined;
    _ = &s;
    var t: [*c]const u8 = undefined;
    _ = &t;
    var hit: c_int = 0;
    _ = &hit;
    {
        n = lst;
        while (n != null) : (n = n.*.nxt) {
            s = c;
            while (@as(?*anyopaque, @ptrCast(@alignCast(@constCast(blk: {
                const tmp = strstr(s, n.*.nm);
                t = tmp;
                break :blk tmp;
            })))) != @as(?*anyopaque, null)) {
                if (!(n.*.s != null)) {
                    {
                        const ref = &len.*;
                        ref.* =
        @bitCast(@as(c_uint, @truncate(@as(usize,
        @bitCast(@as(c_long, ref.*))) +%
        (@as(usize, 2) -% strlen(n.*.nm)))));
                    }
                } else {
                    {
                        const ref = &len.*;
                        ref.* =
        @bitCast(@as(c_uint, @truncate(@as(usize,
        @bitCast(@as(c_long, ref.*))) +%
        (strlen(n.*.s) -% strlen(n.*.nm)))));
                    }
                }
                s = t + strlen(n.*.nm);
                hit += 1;
            }
        }
    }
    return hit;
}
pub fn replace_args(arg_c: [*c]u8, arg_a: [*c]ArgList) callconv(.c) [*c]u8 {
    var c = arg_c;
    _ = &c;
    var a = arg_a;
    _ = &a;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "replace_args".*;
    };
    _ = &static_local___func__;
    var s: [*c]u8 = undefined;
    _ = &s;
    var t: [*c]u8 = undefined;
    _ = &t;
    var len: c_int = @bitCast(@as(c_uint, @truncate(strlen(c) +% @as(usize, 1))));
    _ = &len;
    var len2: c_int = len;
    _ = &len2;
    if ((cnt_delta(cl_var, c, &len) + cnt_delta(a, c, &len2)) == @as(c_int, 0)) {
        s =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, len))) *% @sizeOf(u8),
        56)));
        _ =
        __strcpy_chk(s, c, __zibra_object_size(s,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        return s;
    }
    if (len2 > len) {
        len = len2;
    }
    if (__builtin.expect(@as(c_long, @intFromBool(!(len > @as(c_int, 0)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 1174, "len > 0");
    } else _ = @as(c_int, 0);
    s = blk: {
        const tmp =
        @as([*c]u8, @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, len))) *% @sizeOf(u8),
        57))));
        t = tmp;
        break :blk tmp;
    };
    if (@as(?*anyopaque, @ptrCast(@alignCast(cl_var))) != @as(?*anyopaque, null)) {
        check_list(cl_var, c, s, len);
        c = s;
        s = blk: {
            const tmp =
        @as([*c]u8, @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, len))) *% @sizeOf(u8),
        58))));
            t = tmp;
            break :blk tmp;
        };
    }
    check_list(a, c, s, len);
    return t;
}
pub fn do_script(arg_fnd: [*c]u8, arg_a: [*c]u8, arg_b: [*c]u8) callconv(.c) void {
    var fnd = arg_fnd;
    _ = &fnd;
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var s: [*c]Script = undefined;
    _ = &s;
    var x: [*c]ArgList = undefined;
    _ = &x;
    var c: [*c]Cmd = undefined;
    _ = &c;
    var n: [*c]u8 = undefined;
    _ = &n;
    var f: [*c]u8 = @ptrCast(@alignCast(@constCast(skipwhite(fnd))));
    _ = &f;
    var z: [*c]u8 = undefined;
    _ = &z;
    var i: c_int = undefined;
    _ = &i;
    if (!(scripts != null)) {
        _ = printf("no such command: '%s' (no scripts defined)\n", f);
        return;
    }
    i = @bitCast(@as(c_uint, @truncate(((strlen(fnd)
    +% strlen(a)) +% strlen(b)) +% @as(usize,
    3))));
    z = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, i))) *% @sizeOf(u8), 59)));
    _ = __snprintf_chk(z, @bitCast(@as(c_long,
    i)), 0, __zibra_object_size(z, if
    (@as(c_int, 2) > @as(c_int, 1)) @as(c_int,
    1) else @as(c_int, 0)), "%s %s %s",
    f, a, b);
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strchr(z, '(');
        n = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        (blk: {
            const ref = &n;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).* = ' ';
        while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strchr(n, ',');
            f = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) {
            (blk: {
                const ref = &f;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).* = ' ';
            n = f;
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strchr(n, ')');
            n = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) {
            n.* = '\x00';
        }
    }
    f = z;
    if (!(push_stack(f) != 0)) {
        return;
    }
    n = f;
    {
        NrArgs = 0;
        while (NrArgs < @as(c_int, 8)) : (NrArgs += 1) {
            ScriptArg[@bitCast(@as(isize, @intCast(NrArgs)))] = nextarg(n);
            if (strlen(ScriptArg[@bitCast(@as(isize, @intCast(NrArgs)))]) == @as(usize, 0)) {
                break;
            }
            n = ScriptArg[@bitCast(@as(isize, @intCast(NrArgs)))];
        }
    }
    n = nextarg(n);
    if ((NrArgs >= @as(c_int, 8)) and (strlen(n) > @as(usize, 0))) {
        _ = fprintf(__stderrp, "error: max nr of script args is %d " ++
        "(ignoring: '%s')\n", @as(c_int, 8), n);
    }
    inscript += 1;
    {
        s = scripts;
        while (s != null) : (s = s.*.nxt) {
            if (strcmp(s.*.nm, f) == @as(c_int, 0)) {
                if ((echo != 0) or (verbose == @as(c_int, 1))) {
                    _ = printf(":%s\n", s.*.nm);
                }
                {
                    i = 0;
                    x = s.*.arg;
                    while (x != null) : (i += 1) {
                        x = x.*.nxt;
                    }
                }
                if (i != NrArgs) {
                    _ =
        fprintf(__stderrp, "error: '%s' takes %d arguments, saw %d\n",
        f, i, NrArgs);
                    break;
                }
                {
                    i = 0;
                    x = s.*.arg;
                    while (i < NrArgs) : (i += 1) {
                        x.*.s = ScriptArg[@bitCast(@as(isize, @intCast(i)))];
                        x = x.*.nxt;
                    }
                }
                while (x != null) : (x = x.*.nxt) {
                    x.*.s = @as([*c]u8, @constCast(""));
                }
                {
                    c = s.*.txt;
                    while (c != null) : (c = c.*.nxt) {
                        if (!(no_match != 0)) {
                            _ = printf("\t%s", c.*.cmd);
                        }
                        c.*.work = replace_args(c.*.cmd, s.*.arg);
                        _ = one_line(trimline(c.*.work));
                    }
                }
                break;
            }
        }
    }
    inscript -= 1;
    if (!(pop_stack(f) != 0)) {
        return;
    }
    if (!(s != null)) {
        _ = printf("no such command: '%s'\n", f);
    }
}
pub fn try_read(arg_s: [*c]const u8) callconv(.c) c_int {
var __zibra_v18052_s: @TypeOf(arg_s) = undefined;
var __zibra_v18060_fd: [*c]FILE = undefined;
var __zibra_v18068_c: [*c]u8 = undefined;
var __zibra_v18077_buf: [1024]u8 = undefined;
var __zibra_v18086_a: [1024]u8 = undefined;
var __zibra_v18095_b: [1024]u8 = undefined;
var __zibra_v18102_n: c_int = undefined;
var __zibra_pc: usize = 42;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return 1;
},
2 => {
_ = fclose(__zibra_v18060_fd);
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if (fgets(@ptrCast(@alignCast(&__zibra_v18077_buf)),
@bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(__zibra_v18077_buf))))),
__zibra_v18060_fd) != null) 24 else
2; continue :__zibra_machine;
},
4 => {
no_match = 1;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
no_match = 0;
__zibra_pc = 3; continue :__zibra_machine;
},
6 => {
__zibra_pc = 24; continue :__zibra_machine;

},
7 => {
__zibra_pc =
if (one_script(__zibra_v18060_fd,
@ptrCast(@alignCast(&__zibra_v18086_a)),
@ptrCast(@alignCast(&__zibra_v18077_buf)),
@bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(__zibra_v18077_buf))))))
!= 0) 6 else 3; continue :__zibra_machine;
},
8 => {
_ = printf("\n");
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
_ = printf("\trequires -n");
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_pc =
if (((__zibra_v18102_n == @as(c_int,
2)) and (strstr(@ptrCast(@alignCast(&__zibra_v18095_b)),
"-n") != null)) and !(no_cpp != 0))
9 else 8; continue :__zibra_machine;
},
11 => {
_ = printf("script '%s'", @as([*c]u8, @ptrCast(@alignCast(&__zibra_v18086_a))));
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if (!(no_match != 0) and (__zibra_v18102_n
> @as(c_int, 0))) 11 else 7; continue
:__zibra_machine;
},
13 => {
_ = __strcpy_chk(@ptrCast(@alignCast(&__zibra_v18086_a)),
"none", __zibra_object_size(&__zibra_v18086_a,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)));
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
_ = fprintf(__stderrp, "error: bad format for 'def:' '%s'\n",
@as([*c]u8, @ptrCast(@alignCast(&__zibra_v18077_buf))));
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_pc =
if ((__zibra_v18102_n <= @as(c_int,
0)) or (__zibra_v18102_n > @as(c_int,
2))) 14 else 12; continue :__zibra_machine;
},
16 => {
__zibra_v18102_n =
sscanf(__zibra_v18068_c, "%s %s",
@as([*c]u8, @ptrCast(@alignCast(&__zibra_v18086_a))),
@as([*c]u8, @ptrCast(@alignCast(&__zibra_v18095_b))));
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v18068_c =
@ptrCast(@alignCast(@constCast(skipwhite(__zibra_v18068_c
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 3)))))))));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
_ = fflush(__stdoutp);
__zibra_pc = 2; continue :__zibra_machine;
},
19 => {
__zibra_pc = if (!(one_line(__zibra_v18068_c) != 0)) 18 else 3; continue :__zibra_machine;
},
20 => {
__zibra_pc =
if (strncmp(__zibra_v18068_c, "def",
3) == @as(c_int, 0)) 17 else 19;
continue :__zibra_machine;
},
21 => {
__zibra_pc =
if (strncmp(__zibra_v18068_c, "quiet off",
strlen("quiet off")) == @as(c_int,
0)) 5 else 20; continue :__zibra_machine;
},
22 => {
__zibra_pc =
if (strncmp(__zibra_v18068_c, "quiet on",
strlen("quiet on")) == @as(c_int,
0)) 4 else 21; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (strlen(__zibra_v18068_c) == @as(usize, 0)) 3 else 22; continue :__zibra_machine;
},
24 => {
__zibra_v18068_c = trimline(@ptrCast(@alignCast(&__zibra_v18077_buf)));
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
_ = printf("reading: %s\n", __zibra_v18052_s);
__zibra_pc = 3; continue :__zibra_machine;
},
26 => {
__zibra_pc =
if (((strchr(__zibra_v18052_s, '/')
!= null) and !(no_match != 0)) and
(verbose != 0)) 25 else 3; continue
:__zibra_machine;
},
27 => {
return 0;
},
28 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(__zibra_v18052_s, "r");
        __zibra_v18060_fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) 27 else 26; continue :__zibra_machine;
},
29 => {
_ = &__zibra_v18102_n;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v18102_n = undefined;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
_ = &__zibra_v18095_b;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v18095_b = undefined;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
_ = &__zibra_v18086_a;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v18086_a = undefined;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
_ = &__zibra_v18077_buf;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v18077_buf = undefined;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
_ = &__zibra_v18068_c;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_v18068_c = undefined;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = &__zibra_v18060_fd;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v18060_fd = undefined;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
_ = &__zibra_v18052_s;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v18052_s = arg_s;
__zibra_pc = 41; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn read_scripts() callconv(.c) void {
    var buf: [*c]u8 = undefined;
    _ = &buf;
    var n: c_int = undefined;
    _ = &n;
    if (!(cobra_target != null)) {
        return;
    }
    if (try_read(cobra_target) != 0) {
        return;
    }
    n = @bitCast(@as(c_uint, @truncate((((((strlen(C_BASE)
    +% @as(usize, 1)) +% strlen(cobra_target))
    +% @as(usize, 1)) +% strlen(C_MAIN))
    +% strlen(".cobra")) +% @as(usize,
    1))));
    buf = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 60)));
    _ = __snprintf_chk(buf, @bitCast(@as(c_long,
    n)), 0, __zibra_object_size(buf,
    if (@as(c_int, 2) > @as(c_int, 1))
    @as(c_int, 1) else @as(c_int, 0)),
    "%s/%s", C_BASE, cobra_target);
    if ((@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target,
    ".cobra")))) == @as(?*anyopaque,
    null)) and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target,
    ".def")))) == @as(?*anyopaque, null))
    and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target,
    ".zibra")))) == @as(?*anyopaque,
    null))) {
        _ =
        __strcat_chk(buf, ".cobra", __zibra_object_size(buf,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
    }
    if (!(try_read(buf) != 0)) {
        _ =
        __snprintf_chk(buf, @bitCast(@as(c_long,
        n)), 0, __zibra_object_size(buf,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%s/%s/%s", C_BASE, C_MAIN, cobra_target);
        if ((@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target,
        ".cobra")))) == @as(?*anyopaque,
        null)) and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target,
        ".def")))) == @as(?*anyopaque, null))
        and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target,
        ".zibra")))) == @as(?*anyopaque,
        null))) {
            _ =
        __strcat_chk(buf, ".cobra", __zibra_object_size(buf,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
        }
        if (!(try_read(buf) != 0)) {
            _ = printf("cobra: cannot find '%s'\n", cobra_target);
        }
    }
    efree(@ptrCast(@alignCast(buf)));
}
pub fn addscriptfile(arg_bc: [*c]u8) callconv(.c) void {
    var bc = arg_bc;
    _ = &bc;
    var oprim: [*c]u8 = cobra_target;
    _ = &oprim;
    cobra_target = nextarg(bc);
    read_scripts();
    cobra_target = oprim;
}
pub fn set_default(arg_d: [*c]u8) callconv(.c) void {
    var d = arg_d;
    _ = &d;
    if (strlen(d) < @as(usize, 2048)) {
        dflt = @ptrCast(@alignCast(emalloc(strlen(d) +% @as(usize, 1), 61)));
        _ =
        __strcpy_chk(dflt, d, __zibra_object_size(dflt,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)));
    } else {
        _ = printf("default command too long: %s\n", d);
    }
}
pub fn prep_print(arg_s: [*c]u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t: [*c]u8 = undefined;
    _ = &t;
    while ((@as(c_int, s.*) != 0) and !(isspace(@as(uchar, s.*)) != 0)) {
        s += 1;
    }
    s = @ptrCast(@alignCast(@constCast(skipwhite(s))));
    if (@as(c_int, s.*) == @as(c_int, '"')) {
        t = blk: {
            const ref = &s;
            ref.* += 1;
            break :blk ref.*;
        };
        while (@as(c_int, t.*) != 0) {
            if (@as(c_int, t.*) == @as(c_int, '\\')) {
                t.* = ' ';
            }
            if (@as(c_int, (blk: {
                const ref = &t;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*) == @as(c_int, '"')) {
                break;
            }
        }
        if (@as(c_int, (t - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) != @as(c_int, '"')) {
            _ = fprintf(__stderrp, "error: missing closing double-quote\n");
            return 0;
        }
        (t - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = '\x00';
        prefix = s;
        suffix = t;
    } else {
        prefix = blk: {
            const tmp = s;
            t = tmp;
            break :blk tmp;
        };
        while ((@as(c_int, t.*) != 0) and !(isspace(@as(uchar, t.*)) != 0)) {
            t += 1;
        }
        if (isspace(@as(uchar, t.*)) != 0) {
            (blk: {
                const ref = &t;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).* = '\x00';
        }
        suffix = @ptrCast(@alignCast(@constCast(skipwhite(t))));
    }
    return 1;
}
pub const Map = struct_Map;
pub const struct_Map = extern struct {
    txt: [*c]u8,
    typ: [*c]u8,
    nxt: [*c]Map,
};
pub var remap: [256][*c]Map = @import("std").mem.zeroes([256][*c]Map);
pub fn map_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var h: c_int = undefined;
    _ = &h;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    var m: [*c]Map = undefined;
    _ = &m;
    var ptr: [*c]u8 = undefined;
    _ = &ptr;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            h = 0;
            ptr = r.*.txt;
            while (@as(c_int, ptr.*) != @as(c_int, '\x00')) {
                h += (blk: {
                    const ref = &ptr;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).*;
            }
            {
                m = remap[@bitCast(@as(isize, @intCast(h & @as(c_int, 255))))];
                while (m != null) : (m = m.*.nxt) {
                    if (strcmp(m.*.txt, r.*.txt) == @as(c_int, 0)) {
                        r.*.typ = m.*.typ;
                        local_cnt += 1;
                    }
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn load_map(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var fd: [*c]FILE = undefined;
    _ = &fd;
    var buf: [1024]u8 = undefined;
    _ = &buf;
    var a: [1024]u8 = undefined;
    _ = &a;
    var b: [1024]u8 = undefined;
    _ = &b;
    var ptr: [*c]u8 = undefined;
    _ = &ptr;
    var h: c_int = undefined;
    _ = &h;
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(s, "r");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        var formatted_file_name:
        c_int = @bitCast(@as(c_uint, @truncate((strlen(s)
        +% strlen(C_BASE)) +% @as(usize,
        2))));
        _ = &formatted_file_name;
        if (@as(c_ulong, @bitCast(@as(c_long, formatted_file_name))) < @sizeOf(@TypeOf(a))) {
            _ =
        __snprintf_chk(@ptrCast(@alignCast(&a)),
        @sizeOf(@TypeOf(a)), 0, __zibra_object_size(&a,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "%s/%s", C_BASE, s);
            fd = fopen(@ptrCast(@alignCast(&a)), "r");
        } else {
            _ = fprintf(__stderrp, "error: name too long '%s/%s'\n", C_BASE, s);
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(fd))) == @as(?*anyopaque, null)) {
            _ = fprintf(__stderrp, "error: no such file '%s'\n", s);
            return;
        }
    }
    while (fgets(@ptrCast(@alignCast(&buf)),
    @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))),
    fd) != null) {
        if (sscanf(@ptrCast(@alignCast(&buf)),
        "%s %s", @as([*c]u8, @ptrCast(@alignCast(&a))),
        @as([*c]u8, @ptrCast(@alignCast(&b))))
        != @as(c_int, 2)) {
            _ =
        fprintf(__stderrp, "error: bad map input '%s'\n",
        @as([*c]u8, @ptrCast(@alignCast(&buf))));
            break;
        }
        h = 0;
        ptr = @ptrCast(@alignCast(&a));
        while (@as(c_int, ptr.*) != @as(c_int, '\x00')) {
            h += (blk: {
                const ref = &ptr;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*;
        }
        var m: [*c]Map = @ptrCast(@alignCast(emalloc(@sizeOf(Map), 62)));
        _ = &m;
        m.*.txt =
        @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&a)))
        +% @as(usize, 1), 63)));
        _ =
        __strcpy_chk(m.*.txt, @ptrCast(@alignCast(&a)),
        __zibra_object_size(m.*.txt, if (@as(c_int,
        2) > @as(c_int, 1)) @as(c_int, 1)
        else @as(c_int, 0)));
        m.*.typ =
        @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&b)))
        +% @as(usize, 1), 64)));
        _ =
        __strcpy_chk(m.*.typ, @ptrCast(@alignCast(&b)),
        __zibra_object_size(m.*.typ, if (@as(c_int,
        2) > @as(c_int, 1)) @as(c_int, 1)
        else @as(c_int, 0)));
        m.*.nxt = remap[@bitCast(@as(isize, @intCast(h & @as(c_int, 255))))];
        remap[@bitCast(@as(isize, @intCast(h & @as(c_int, 255))))] = m;
    }
    _ = fclose(fd);
    run_threads(map_range);
}
pub fn starts_with_qualifier(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var i: c_int = undefined;
    _ = &i;
    var n: c_int = undefined;
    _ = &n;
    {
        i = 0;
        while ((s != null) and (qual[@bitCast(@as(isize, @intCast(i)))].s != null)) : (i += 1) {
            n = @bitCast(@as(c_uint, @truncate(strlen(qual[@bitCast(@as(isize, @intCast(i)))].s))));
            if ((strncmp(s, qual[@bitCast(@as(isize,
        @intCast(i)))].s, @bitCast(@as(c_long,
        n))) == @as(c_int, 0)) and (isspace(@as(uchar,
        s[@bitCast(@as(isize, @intCast(n)))]))
        != 0)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn check_for_setname(arg_s: [*c]u8) callconv(.c) [*c]u8 {
    var s = arg_s;
    _ = &s;
    var t: [*c]u8 = s;
    _ = &t;
    const static_local_NN = struct {
        var NN: c_int = 1;
    };
    _ = &static_local_NN;
    const static_local_NM = struct {
        var NM: [16]u8 = @import("std").mem.zeroes([16]u8);
    };
    _ = &static_local_NM;
    if (isalpha(@as(uchar, t.*)) != 0) {
        while (true) {
            t += 1;
            if (!((isalnum(@as(uchar, t.*)) != 0) or (@as(c_int, t.*) == @as(c_int, '_')))) break;
        }
        if (@as(c_int, t.*) == @as(c_int, ':')) {
            if ((@as(c_int, (t +
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, ' ')) or
        (@as(c_int, (t + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\t'))) {
                (blk: {
                    const ref = &t;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).* = '\x00';
                setname(s);
                return t;
            }
        }
    }
    if (!(cobra_commands != null)) {
        _ =
        __sprintf_chk(@ptrCast(@alignCast(&static_local_NM.NM)),
        0, __zibra_object_size(&static_local_NM.NM,
        if (@as(c_int, 2) > @as(c_int, 1))
        @as(c_int, 1) else @as(c_int, 0)),
        "SN%d", blk: {
            const ref = &static_local_NN.NN;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        });
        setname(@ptrCast(@alignCast(&static_local_NM.NM)));
    } else {
        setname(@as([*c]u8, @constCast("")));
    }
    return s;
}
pub fn check_qualifiers(arg_s: [*c]u8) callconv(.c) [*c]u8 {
    var s = arg_s;
    _ = &s;
    var i: c_int = undefined;
    _ = &i;
    var n: c_int = undefined;
    _ = &n;
    if (!(s != null) or (@as(c_int, s.*) == @as(c_int, '\x00'))) {
        return s;
    }
    s = @ptrCast(@alignCast(@constCast(skipwhite(s))));
    if (@as(c_int, s.*) == @as(c_int, '\\')) {
        if (starts_with_qualifier(s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))) != 0)
        {
            return s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        } else {
            return s;
        }
    }
    s = check_for_setname(s);
    {
        i = 0;
        while ((s != null) and (qual[@bitCast(@as(isize, @intCast(i)))].s != null)) : (i += 1) {
            n = @bitCast(@as(c_uint, @truncate(strlen(qual[@bitCast(@as(isize, @intCast(i)))].s))));
            if ((strncmp(s, qual[@bitCast(@as(isize,
        @intCast(i)))].s, @bitCast(@as(c_long,
        n))) == @as(c_int, 0)) and (isspace(@as(uchar,
        s[@bitCast(@as(isize, @intCast(n)))]))
        != 0)) {
                qual[@bitCast(@as(isize, @intCast(i)))].param.* = 1;
                s = check_qualifiers(s + @as(usize, @bitCast(@as(isize, @intCast(n)))));
            }
        }
    }
    if ((s != null) and ((inside_range != 0) or (top_up != 0))) {
        _ = fprintf(__stderrp, "error: no support for ir or top in this context\n");
        return null;
    }
    if (((s != null) and (and_mode != 0)) and (inverse != 0)) {
        _ = fprintf(__stderrp, "error: cannot combine & and no\n");
        return null;
    }
    return s;
}
pub fn popup_window(arg_fnm: [*c]const u8, lnr: c_int) callconv(.c) void {
    _ = arg_fnm;
    _ = lnr;
}
pub fn set_ncore(arg_n: c_int) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    if (n < @as(c_int, 1)) {
        _ = printf("ncore cannot be %d\n", n);
        return;
    }
    if (n == Ncore) {
        ctokens(0);
        return;
    }
    if (solo != 0) {
        var w: c_int = 1;
        _ = &w;
        cur = prim;
        while ((cur.*.nxt != null) and (w < n)) {
            w += 1;
            cur = cur.*.nxt;
        }
        if (cur.*.nxt != null) {
            cur.*.nxt = null;
        } else {
            while ((@as(?*anyopaque,
        @ptrCast(@alignCast(cur))) != @as(?*anyopaque,
        null)) and (w < n)) {
                cur.*.nxt = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), 0, 0)));
                cur.*.nxt.*.txt = blk: {
                    const tmp = blk_1: {
                        const tmp_2 = @as([*c]u8, @constCast(""));
                        cur.*.fnm = tmp_2;
                        break :blk_1 tmp_2;
                    };
                    cur.*.typ = tmp;
                    break :blk tmp;
                };
                cur.*.nxt.*.seq = w;
                cur.*.nxt.*.prv = cur;
                cur = cur.*.nxt;
                w += 1;
            }
        }
        plst = cur;
        cur = prim;
        count = n;
    }
    Nthreads_set(n);
    ctokens(1);
    ini_lock();
    ini_heap();
    ini_timers();
}
pub fn ps_help() callconv(.c) void {
    _ = printf("ps caption n message\t# add (or " ++
    "replace) a caption to an existing pattern set 'n'\n");
    _ = printf("ps convert n\t\t# convert a pattern set 'n' into basic token markings\n");
    _ = printf("ps create n\t\t# convert basic token markings into a pattern set named 'n'\n");
    _ = printf("ps delete n\t\t# delete pattern set 'n'\n");
    _ = printf("ps list [n]\t\t# list a specific or all pattern sets, and their membership\n");
    _ = printf("ps rename n newname\t# renames an existing pattern set n to newname\n");
    _ = printf("ps json\tn\t\t# show matches from set n in json format\n");
    _ = printf("ps n1 = n2 & n3         # define n1 as the intersection of n2 and n3\n");
    _ = printf("ps n1 = n2 + n3         # define n1 as the union of n2 and n3\n");
    _ = printf("ps n1 = n2 - n3         # define n1 as the difference of n2 and n3\n");
    _ = printf("ps n1 = n2 * n3         # matches in n2 that contain at least one match in n3\n");
    _ = printf("ps n1 = n2 m n3         # matches where the start of n3 meets the end of n2\n");
    _ = printf("ps n1 = n2 < n3         # matches in n2 that precede those in n3\n");
    _ = printf("ps n1 = n2 > n3         # matches in n2 that follow those in n3\n");
    _ = printf("ps n1 = n2 with (expr)\t# define n1 as " ++
    "the subset of n2 with only matches that comply with the token expression\n");
    _ = printf("ps n1 = n2 with \"constraint\"\t# " ++
    "define n1 as the subset of n2 with only matches that contain the string 'constraint'\n");
    _ = printf("ps help\t\t\t# print this message\n");
}
pub fn patterns_caption(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var x: [*c]Named = undefined;
    _ = &x;
    var t: [*c]u8 = s;
    _ = &t;
    while ((@as(c_int, t.*) != @as(c_int, '\x00')) and !(isspace(t.*) != 0)) {
        t += 1;
    }
    if (!(isspace(t.*) != 0)) {
        _ = fprintf(__stderrp, "error: bad format\n");
        return;
    }
    t.* = '\x00';
    x = findset(s, 0);
    if (!(x != null)) {
        if (((!(json_format != 0)
        and !(no_display != 0)) and !(no_match
        != 0)) and (verbose != 0)) {
            _ = fprintf(__stderrp, "warning: no such set '%s'\n", s);
        }
        return;
    }
    t += 1;
    if (!(x.*.msg != null) or (strlen(x.*.msg) < strlen(t))) {
        x.*.msg = @ptrCast(@alignCast(emalloc(strlen(t) +% @as(usize, 1), 100)));
    }
    _ = __strcpy_chk(x.*.msg, t,
    __zibra_object_size(x.*.msg, if (@as(c_int,
    2) > @as(c_int, 1)) @as(c_int, 1)
    else @as(c_int, 0)));
}
pub fn pre_scan(arg_bc: [*c]u8) callconv(.c) c_int {
    if (prog_fd == null and zibra_ticks_command(arg_bc) != 0) return 1;
var __zibra_v21056_bc: @TypeOf(arg_bc) = undefined;
var __zibra_v21064_a: [*c]u8 = undefined;
var __zibra_v21072_b: [*c]u8 = undefined;
var __zibra_v21314_c: [*c]u8 = undefined;
var __zibra_v21609_qtr: [*c]u8 = undefined;
var __zibra_v22659_s: [*c]u8 = undefined;
var __zibra_v22809_ma: c_int = undefined;
var __zibra_v22816_mi: c_int = undefined;
var __zibra_v22823_na: c_int = undefined;
var __zibra_v22830_nb: c_int = undefined;
var __zibra_v22837_ma2: c_int = undefined;
var __zibra_v22844_mi2: c_int = undefined;
var __zibra_v23525_p: [*c]u8 = undefined;
var __zibra_v23974_s: [*c]u8 = undefined;
var __zibra_v24054_s: [*c]u8 = undefined;
var __zibra_v24790_z: [*c]u8 = undefined;
var __zibra_pc: usize = 465;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return 2;
},
2 => {
return 1;
},
3 => {
addscriptfile(blk_1: {
                    const ref = &__zibra_v21056_bc;
                    ref.* += 1;
                    break :blk_1 ref.*;
                });
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v21056_bc -= 1;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_v21056_bc += strlen("import") -% @as(usize, 1);
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "import",
strlen("import")) == @as(c_int, 0))
5 else 1; continue :__zibra_machine;
},
7 => {
return 1;
},
8 => {
addscriptfile(blk_1: {
                    const ref = &__zibra_v21056_bc;
                    ref.* += 1;
                    break :blk_1 ref.*;
                });
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
return 1;
},
10 => {
do_script(blk_1: {
                    const ref = &__zibra_v21056_bc;
                    ref.* += 1;
                    break :blk_1 ref.*;
                }, @as([*c]u8, @constCast("")), @as([*c]u8, @constCast("")));
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
return 1;
},
12 => {
_ = printf("error\n");
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if (!(__zibra_v21314_c != null) or
(system(__zibra_v21314_c) < @as(c_int,
0))) 12 else 11; continue :__zibra_machine;
},
14 => {
_ = &__zibra_v21314_c;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v21314_c =
check_args(__zibra_v21056_bc + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1))))), C_BASE);
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
return 1;
},
17 => {
__zibra_pc = 454; continue :__zibra_machine;

},
18 => {
_ = fprintf(prog_fd, "%s\n}\n", __zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_v21064_a.* = '\x00';
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
_ = fprintf(prog_fd, "%s\n", __zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 16; continue :__zibra_machine;
},
21 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v21064_a)))
!= @as(?*anyopaque, null)) 19 else
20; continue :__zibra_machine;
},
22 => {
__zibra_v21064_a =
strstr(__zibra_v21056_bc + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1))))), "%}");
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
return 1;
},
24 => {
_ = printf("cannot create %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraProg))));
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = fopen(@ptrCast(@alignCast(&CobraProg)), "w");
                    prog_fd = tmp;
                    break :blk_1 tmp;
                }))) == @as(?*anyopaque, null)) 24 else 22; continue :__zibra_machine;
},
26 => {
__zibra_pc =
if (@as(c_int, (__zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
@as(c_int, '{')) 1 else 25; continue
:__zibra_machine;
},
27 => {
return 1;
},
28 => {
_ = save(__zibra_v21064_a, __zibra_v21072_b);
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v21064_a = __zibra_v21056_bc;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 28; continue :__zibra_machine;
},
31 => {
__zibra_pc =
if (isdigit(@as(uchar, __zibra_v21056_bc.*))
!= 0) 29 else 30; continue :__zibra_machine;
},
32 => {
__zibra_v21056_bc += 1;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_v21072_b = @as([*c]u8, @constCast("&"));
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v21056_bc += 1;
__zibra_pc = 31; continue :__zibra_machine;
},
35 => {
__zibra_v21072_b = @as([*c]u8, @constCast("|"));
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v21056_bc += 1;
__zibra_pc = 31; continue :__zibra_machine;
},
37 => {
__zibra_v21072_b = @as([*c]u8, @constCast("^"));
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 31; continue :__zibra_machine;
},
39 => {
__zibra_v21056_bc += 1;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 31; continue :__zibra_machine;
},
41 => {
__zibra_pc = switch (@as(c_int, __zibra_v21056_bc.*)) {
@as(c_int, '*'), @as(c_int, '&') => 33,
@as(c_int, '+'), @as(c_int, '|') => 35,
@as(c_int, '-'), @as(c_int, '^') => 37,
@as(c_int, '=') => 39,
else => 40,
}; continue :__zibra_machine;
},
42 => {
__zibra_v21056_bc += 1;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_v21056_bc -= 1;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_pc =
if (isspace(@as(uchar, __zibra_v21056_bc.*))
!= 0) 45 else 43; continue :__zibra_machine;
},
45 => {
__zibra_v21056_bc += 1;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v21056_bc += strlen("save") -% @as(usize, 1);
__zibra_pc = 44; continue :__zibra_machine;
},
47 => {
return 1;
},
48 => {
set_links();
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
return 1;
},
50 => {
json_import(__zibra_v21064_a, 0);
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
return 1;
},
53 => {
cur = prim;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
comments_or_source(0);
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
return 1;
},
56 => {
_ = printf("stream margin: %d lines\n", stream_margin);
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
stream_margin = atoi(__zibra_v21609_qtr);
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_v21609_qtr += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 7)))));
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                        const tmp = strstr(__zibra_v21056_bc, "margin=");
                        __zibra_v21609_qtr = tmp;
                        break :blk_1 tmp;
                    }))) != @as(?*anyopaque, null)) 58 else 55; continue :__zibra_machine;
},
60 => {
_ = printf("stream limit: %d lines\n", stream_lim);
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
stream_lim = atoi(__zibra_v21609_qtr);
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_v21609_qtr += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6)))));
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                        const tmp = strstr(__zibra_v21056_bc, "limit=");
                        __zibra_v21609_qtr = tmp;
                        break :blk_1 tmp;
                    }))) != @as(?*anyopaque, null)) 62 else 59; continue :__zibra_machine;
},
64 => {
_ = printf("mode: unrecognized setting\n");
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
set_textmode();
__zibra_pc = 63; continue :__zibra_machine;
},
66 => {
__zibra_pc =
if (strncmp(__zibra_v21609_qtr, "text",
4) != @as(c_int, 0)) 64 else 65;
continue :__zibra_machine;
},
67 => {
__zibra_v21609_qtr += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 5)))));
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                        const tmp = strstr(__zibra_v21056_bc, "mode=");
                        __zibra_v21609_qtr = tmp;
                        break :blk_1 tmp;
                    }))) != @as(?*anyopaque, null)) 67 else 63; continue :__zibra_machine;
},
69 => {
return 1;
},
70 => {
_ = printf("stream command ignored in non-streaming mode\n");
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_pc = if (!(read_stdin != 0)) 70 else 68; continue :__zibra_machine;
},
72 => {
_ = &__zibra_v21609_qtr;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v21609_qtr = undefined;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "stream",
6) == @as(c_int, 0)) 73 else 1; continue
:__zibra_machine;
},
75 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "source",
6) == @as(c_int, 0)) 54 else 74;
continue :__zibra_machine;
},
76 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "seed ",
5) == @as(c_int, 0)) 51 else 75;
continue :__zibra_machine;
},
77 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "setlinks",
strlen("setlinks")) == @as(c_int,
0)) 48 else 76; continue :__zibra_machine;
},
78 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "save ",
strlen("save ")) == @as(c_int, 0))
46 else 77; continue :__zibra_machine;
},
79 => {
return 1;
},
80 => {
_ = save(__zibra_v21064_a, __zibra_v21072_b);
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v21064_a = __zibra_v21056_bc;
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 80; continue :__zibra_machine;
},
83 => {
__zibra_pc =
if (isdigit(@as(uchar, __zibra_v21056_bc.*))
!= 0) 81 else 82; continue :__zibra_machine;
},
84 => {
__zibra_v21056_bc += 1;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_v21072_b = @as([*c]u8, @constCast("&"));
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v21056_bc += 1;
__zibra_pc = 83; continue :__zibra_machine;
},
87 => {
__zibra_v21072_b = @as([*c]u8, @constCast("|"));
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
__zibra_v21056_bc += 1;
__zibra_pc = 83; continue :__zibra_machine;
},
89 => {
__zibra_v21072_b = @as([*c]u8, @constCast("^"));
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 83; continue :__zibra_machine;
},
91 => {
__zibra_v21056_bc += 1;
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 83; continue :__zibra_machine;
},
93 => {
__zibra_pc = switch (@as(c_int, __zibra_v21056_bc.*)) {
@as(c_int, '*'), @as(c_int, '&') => 85,
@as(c_int, '+'), @as(c_int, '|') => 87,
@as(c_int, '-'), @as(c_int, '^') => 89,
@as(c_int, '=') => 91,
else => 92,
}; continue :__zibra_machine;
},
94 => {
__zibra_v21056_bc += 1;
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
return 1;
},
96 => {
_ = fprintf(__stderrp, "cannot create '%s'\n", __zibra_v21064_a);
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = fopen(__zibra_v21064_a, "w");
                    track_fd = tmp;
                    break :blk_1 tmp;
                }))) == @as(?*anyopaque, null)) 96 else 95; continue :__zibra_machine;
},
98 => {
return 1;
},
99 => {
_ = fprintf(__stderrp, "first do:  !rm %s\n", __zibra_v21064_a);
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
_ = fprintf(__stderrp, "warning: '%s' exists\n", __zibra_v21064_a);
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
track_fd = null;
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
_ = fclose(track_fd);
__zibra_pc = 101; continue :__zibra_machine;
},
103 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = fopen(__zibra_v21064_a, "r");
                    track_fd = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) 102 else 97; continue :__zibra_machine;
},
104 => {
_ = fclose(track_fd);
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(track_fd)))
!= @as(?*anyopaque, null)) 104 else
103; continue :__zibra_machine;
},
106 => {
__zibra_v21072_b.* = '\x00';
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = strchr(__zibra_v21064_a, '\t');
                    __zibra_v21072_b = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) 106 else 105; continue :__zibra_machine;
},
108 => {
__zibra_v21072_b.* = '\x00';
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = strchr(__zibra_v21064_a, ' ');
                    __zibra_v21072_b = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) 108 else 107; continue :__zibra_machine;
},
110 => {
return 1;
},
111 => {
_ = printf("usage: t[rack] start filename\n");
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
__zibra_pc = if (strlen(__zibra_v21064_a) == @as(usize, 0)) 111 else 109; continue :__zibra_machine;
},
113 => {
__zibra_v21064_a = @ptrCast(@alignCast(@constCast(skipwhite(__zibra_v21064_a + strlen("start")))));
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
return 1;
},
115 => {
_ = printf("   or: t[rack] stop\n");
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
_ = printf("usage: t[rack] start filename\n");
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_pc = if (!(__zibra_v21064_a != null)) 116 else 113; continue :__zibra_machine;
},
118 => {
__zibra_v21064_a = strstr(__zibra_v21056_bc, "start");
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
return 1;
},
120 => {
track_fd = null;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
_ = fclose(track_fd);
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
_ = fflush(track_fd);
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(track_fd)))
!= @as(?*anyopaque, null)) 122 else
119; continue :__zibra_machine;
},
124 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(__zibra_v21056_bc,
"stop")))) != @as(?*anyopaque, null))
123 else 118; continue :__zibra_machine;
},
125 => {
__zibra_pc =
if (!(isspace(@as(uchar, (__zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*)) !=
0) and (strncmp(__zibra_v21056_bc,
"track", strlen("track")) != @as(c_int,
0))) 1 else 124; continue :__zibra_machine;
},
126 => {
return 1;
},
127 => {
no_display = 1;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
no_display = 0;
__zibra_pc = 126; continue :__zibra_machine;
},
129 => {
no_display = @as(c_int, 1) - no_display;
__zibra_pc = 126; continue :__zibra_machine;
},
130 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
5)], "off") != null) 128 else 129;
continue :__zibra_machine;
},
131 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
5)], "on") != null) 127 else 130;
continue :__zibra_machine;
},
132 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "terse",
5) == @as(c_int, 0)) 131 else 125;
continue :__zibra_machine;
},
133 => {
_ = printf("usage: ps [create delete list exists [name]]\n");
__zibra_pc = 1; continue :__zibra_machine;
},
134 => {
_ = printf("usage: ps create name\n");
__zibra_pc = 1; continue :__zibra_machine;
},
135 => {
return 1;
},
136 => {
setname(@as([*c]u8, @constCast("")));
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
patterns_create();
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
setname(__zibra_v21072_b);
__zibra_pc = 137; continue :__zibra_machine;
},
139 => {
__zibra_pc =
if (@as(c_int, __zibra_v21072_b.*)
!= @as(c_int, '\x00')) 138 else 134;
continue :__zibra_machine;
},
140 => {
__zibra_v21072_b = nextarg(__zibra_v21064_a);
__zibra_pc = 139; continue :__zibra_machine;
},
141 => {
_ = printf("usage: ps delete name\n");
__zibra_pc = 1; continue :__zibra_machine;
},
142 => {
return 1;
},
143 => {
setname(@as([*c]u8, @constCast("")));
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
patterns_delete();
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
setname(__zibra_v21072_b);
__zibra_pc = 144; continue :__zibra_machine;
},
146 => {
__zibra_pc =
if (@as(c_int, __zibra_v21072_b.*)
!= @as(c_int, '\x00')) 145 else 141;
continue :__zibra_machine;
},
147 => {
__zibra_v21072_b = nextarg(__zibra_v21064_a);
__zibra_pc = 146; continue :__zibra_machine;
},
148 => {
return 1;
},
149 => {
ps_help();
__zibra_pc = 148; continue :__zibra_machine;
},
150 => {
return 1;
},
151 => {
patterns_caption(nextarg(__zibra_v21064_a));
__zibra_pc = 150; continue :__zibra_machine;
},
152 => {
return 1;
},
153 => {
patterns_json(nextarg(__zibra_v21064_a));
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
return 1;
},
155 => {
patterns_list(nextarg(__zibra_v21064_a));
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
return 1;
},
157 => {
cnt = json_convert(nextarg(__zibra_v21064_a));
__zibra_pc = 156; continue :__zibra_machine;
},
158 => {
return 1;
},
159 => {
patterns_rename(nextarg(__zibra_v21064_a));
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
return 1;
},
161 => {
return 0;
},
162 => {
_ = fprintf(__stderrp, "Stop: set '%s' does not exist or is empty\n", __zibra_v22659_s);
__zibra_pc = 161; continue :__zibra_machine;
},
163 => {
__zibra_pc = if (!(setexists(__zibra_v22659_s) != 0)) 162 else 160; continue :__zibra_machine;
},
164 => {
_ = &__zibra_v22659_s;
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
__zibra_v22659_s = nextarg(__zibra_v21064_a);
__zibra_pc = 164; continue :__zibra_machine;
},
166 => {
return 1;
},
167 => {
setname(@as([*c]u8, @constCast("")));
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
set_operation(nextarg(__zibra_v21072_b));
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
setname(__zibra_v21064_a);
__zibra_pc = 168; continue :__zibra_machine;
},
170 => {
_ = printf("usage: ps name = name [& + - * m < >] name\n");
__zibra_pc = 166; continue :__zibra_machine;
},
171 => {
__zibra_pc =
if (@as(c_int, __zibra_v21072_b.*)
== @as(c_int, '=')) 169 else 170;
continue :__zibra_machine;
},
172 => {
__zibra_pc =
if (isspace(@as(uchar, __zibra_v21072_b.*))
!= 0) 173 else 171; continue :__zibra_machine;
},
173 => {
__zibra_v21072_b += 1;
__zibra_pc = 172; continue :__zibra_machine;
},
174 => {
(blk_1: {
                            const ref = &__zibra_v21072_b;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\x00';
__zibra_pc = 172; continue :__zibra_machine;
},
175 => {
__zibra_pc =
if (!(isspace(@as(uchar, __zibra_v21072_b.*))
!= 0)) 176 else 174; continue :__zibra_machine;
},
176 => {
__zibra_v21072_b += 1;
__zibra_pc = 175; continue :__zibra_machine;
},
177 => {
__zibra_v21072_b = __zibra_v21064_a;
__zibra_pc = 175; continue :__zibra_machine;
},
178 => {
__zibra_pc =
if (@as(c_int, __zibra_v21064_a.*)
!= @as(c_int, '\x00')) 177 else 133;
continue :__zibra_machine;
},
179 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "exists",
6) == @as(c_int, 0)) 165 else 178;
continue :__zibra_machine;
},
180 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "rename",
6) == @as(c_int, 0)) 159 else 179;
continue :__zibra_machine;
},
181 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "convert",
7) == @as(c_int, 0)) 157 else 180;
continue :__zibra_machine;
},
182 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "list",
4) == @as(c_int, 0)) 155 else 181;
continue :__zibra_machine;
},
183 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "json",
4) == @as(c_int, 0)) 153 else 182;
continue :__zibra_machine;
},
184 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "caption",
7) == @as(c_int, 0)) 151 else 183;
continue :__zibra_machine;
},
185 => {
__zibra_pc =
if ((strncmp(__zibra_v21064_a, "help",
4) == @as(c_int, 0)) or (strcmp(__zibra_v21064_a,
"?") == @as(c_int, 0))) 149 else
184; continue :__zibra_machine;
},
186 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "delete",
6) == @as(c_int, 0)) 147 else 185;
continue :__zibra_machine;
},
187 => {
__zibra_pc =
if (strncmp(__zibra_v21064_a, "create",
6) == @as(c_int, 0)) 140 else 186;
continue :__zibra_machine;
},
188 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "ps ",
3) == @as(c_int, 0)) 188 else 1;
continue :__zibra_machine;
},
190 => {
return 1;
},
191 => {
cobra_te(pattern(__zibra_v21064_a), and_mode, inverse, top_only);
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
regstop();
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
__zibra_pc = if (__zibra_v21064_a != null) 192 else 190; continue :__zibra_machine;
},
194 => {
__zibra_v21064_a =
check_qualifiers(__zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 2))))));
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "pe ",
3) == @as(c_int, 0)) 194 else 189;
continue :__zibra_machine;
},
196 => {
__zibra_pc = 193; continue :__zibra_machine;

},
197 => {
__zibra_v21064_a =
check_qualifiers(__zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 3))))));
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "pat ",
4) == @as(c_int, 0)) 197 else 195;
continue :__zibra_machine;
},
199 => {
return 1;
},
200 => {
_ = printf("%d match%s\n", cnt, if
(cnt == @as(c_int, 1)) @as([*c]u8,
@constCast("")) else @as([*c]u8,
@constCast("es")));
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_pc = if (!(inscript != 0) and !(no_match != 0)) 200 else 199; continue :__zibra_machine;
},
202 => {
_ = restore(__zibra_v21064_a, __zibra_v21072_b);
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
__zibra_v21064_a = __zibra_v21056_bc;
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 202; continue :__zibra_machine;
},
205 => {
__zibra_pc =
if (isdigit(@as(uchar, __zibra_v21056_bc.*))
!= 0) 203 else 204; continue :__zibra_machine;
},
206 => {
__zibra_v21056_bc += 1;
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_v21072_b = @as([*c]u8, @constCast("&"));
__zibra_pc = 206; continue :__zibra_machine;
},
208 => {
__zibra_v21056_bc += 1;
__zibra_pc = 205; continue :__zibra_machine;
},
209 => {
__zibra_v21072_b = @as([*c]u8, @constCast("|"));
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
__zibra_v21056_bc += 1;
__zibra_pc = 205; continue :__zibra_machine;
},
211 => {
__zibra_v21072_b = @as([*c]u8, @constCast("^"));
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 205; continue :__zibra_machine;
},
213 => {
__zibra_v21056_bc += 1;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 205; continue :__zibra_machine;
},
215 => {
__zibra_pc = switch (@as(c_int, __zibra_v21056_bc.*)) {
@as(c_int, '*'), @as(c_int, '&') => 207,
@as(c_int, '+'), @as(c_int, '|') => 209,
@as(c_int, '-'), @as(c_int, '^') => 211,
@as(c_int, '=') => 213,
else => 214,
}; continue :__zibra_machine;
},
216 => {
__zibra_v21056_bc += 1;
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
return 1;
},
218 => {
runtimes = 1;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
runtimes = 0;
__zibra_pc = 217; continue :__zibra_machine;
},
220 => {
runtimes = @as(c_int, 1) - runtimes;
__zibra_pc = 217; continue :__zibra_machine;
},
221 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
5)], "off") != null) 219 else 220;
continue :__zibra_machine;
},
222 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
5)], "on") != null) 218 else 221;
continue :__zibra_machine;
},
223 => {
__zibra_v21056_bc -= 1;
__zibra_pc = 216; continue :__zibra_machine;
},
224 => {
__zibra_pc =
if (isspace(@as(uchar, __zibra_v21056_bc.*))
!= 0) 225 else 223; continue :__zibra_machine;
},
225 => {
__zibra_v21056_bc += 1;
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
__zibra_v21056_bc += strlen("restore");
__zibra_pc = 224; continue :__zibra_machine;
},
227 => {
return 1;
},
228 => {
cobra_te(unquoted(__zibra_v21064_a), and_mode, inverse, top_only);
__zibra_pc = 227; continue :__zibra_machine;
},
229 => {
__zibra_v21064_a =
check_qualifiers(__zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 3))))));
__zibra_pc = 228; continue :__zibra_machine;
},
230 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "re ",
3) == @as(c_int, 0)) 229 else 1;
continue :__zibra_machine;
},
231 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "restore",
strlen("restore")) == @as(c_int,
0)) 226 else 230; continue :__zibra_machine;
},
232 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "runtimes",
8) == @as(c_int, 0)) 222 else 231;
continue :__zibra_machine;
},
233 => {
return 1;
},
234 => {
return 0;
},
235 => {
_ = fprintf(__stderrp, "error: requires Cobra Version %d.%d -- " ++
"have %d.%d\n", __zibra_v22837_ma2, __zibra_v22844_mi2, __zibra_v22809_ma, __zibra_v22816_mi);
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
__zibra_pc =
if ((__zibra_v22809_ma < __zibra_v22837_ma2)
or ((__zibra_v22809_ma == __zibra_v22837_ma2)
and (__zibra_v22816_mi < __zibra_v22844_mi2)))
235 else 233; continue :__zibra_machine;
},
237 => {
return 1;
},
238 => {
_ = fprintf(__stderrp, "error, usage, e.g.: 'requires 3.8'\n");
__zibra_pc = 237; continue :__zibra_machine;
},
239 => {
__zibra_pc =
if ((__zibra_v22823_na != @as(c_int,
2)) or (__zibra_v22830_nb != @as(c_int,
2))) 238 else 236; continue :__zibra_machine;
},
240 => {
__zibra_v22830_nb =
sscanf(__zibra_v21056_bc, "requires %d.%d",
&__zibra_v22837_ma2, &__zibra_v22844_mi2);
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
__zibra_v22823_na =
sscanf("Version 5.4 - 13 April 2026",
"Version %d.%d", &__zibra_v22809_ma,
&__zibra_v22816_mi);
__zibra_pc = 240; continue :__zibra_machine;
},
242 => {
_ = &__zibra_v22844_mi2;
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
__zibra_v22844_mi2 = undefined;
__zibra_pc = 242; continue :__zibra_machine;
},
244 => {
_ = &__zibra_v22837_ma2;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
__zibra_v22837_ma2 = undefined;
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
_ = &__zibra_v22830_nb;
__zibra_pc = 245; continue :__zibra_machine;
},
247 => {
__zibra_v22830_nb = undefined;
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
_ = &__zibra_v22823_na;
__zibra_pc = 247; continue :__zibra_machine;
},
249 => {
__zibra_v22823_na = undefined;
__zibra_pc = 248; continue :__zibra_machine;
},
250 => {
_ = &__zibra_v22816_mi;
__zibra_pc = 249; continue :__zibra_machine;
},
251 => {
__zibra_v22816_mi = undefined;
__zibra_pc = 250; continue :__zibra_machine;
},
252 => {
_ = &__zibra_v22809_ma;
__zibra_pc = 251; continue :__zibra_machine;
},
253 => {
__zibra_v22809_ma = undefined;
__zibra_pc = 252; continue :__zibra_machine;
},
254 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "requires",
8) == @as(c_int, 0)) 253 else 232;
continue :__zibra_machine;
},
255 => {
return 1;
},
256 => {
_ = printf("%d match%s\n", cnt, if
(cnt == @as(c_int, 1)) @as([*c]u8,
@constCast("")) else @as([*c]u8,
@constCast("es")));
__zibra_pc = 255; continue :__zibra_machine;
},
257 => {
__zibra_pc = if (!(inscript != 0) and !(no_match != 0)) 256 else 255; continue :__zibra_machine;
},
258 => {
_ = restore(__zibra_v21064_a, __zibra_v21072_b);
__zibra_pc = 257; continue :__zibra_machine;
},
259 => {
__zibra_v21064_a = __zibra_v21056_bc;
__zibra_pc = 258; continue :__zibra_machine;
},
260 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 258; continue :__zibra_machine;
},
261 => {
__zibra_pc =
if (isdigit(@as(uchar, __zibra_v21056_bc.*))
!= 0) 259 else 260; continue :__zibra_machine;
},
262 => {
__zibra_v21056_bc += 1;
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_v21072_b = @as([*c]u8, @constCast("&"));
__zibra_pc = 262; continue :__zibra_machine;
},
264 => {
__zibra_v21056_bc += 1;
__zibra_pc = 261; continue :__zibra_machine;
},
265 => {
__zibra_v21072_b = @as([*c]u8, @constCast("|"));
__zibra_pc = 264; continue :__zibra_machine;
},
266 => {
__zibra_v21056_bc += 1;
__zibra_pc = 261; continue :__zibra_machine;
},
267 => {
__zibra_v21072_b = @as([*c]u8, @constCast("^"));
__zibra_pc = 266; continue :__zibra_machine;
},
268 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 261; continue :__zibra_machine;
},
269 => {
__zibra_v21056_bc += 1;
__zibra_pc = 268; continue :__zibra_machine;
},
270 => {
__zibra_v21072_b = @as([*c]u8, @constCast("="));
__zibra_pc = 261; continue :__zibra_machine;
},
271 => {
__zibra_pc = switch (@as(c_int, __zibra_v21056_bc.*)) {
@as(c_int, '*'), @as(c_int, '&') => 263,
@as(c_int, '+'), @as(c_int, '|') => 265,
@as(c_int, '-'), @as(c_int, '^') => 267,
@as(c_int, '=') => 269,
else => 270,
}; continue :__zibra_machine;
},
272 => {
__zibra_v21056_bc += 1;
__zibra_pc = 271; continue :__zibra_machine;
},
273 => {
return 1;
},
274 => {
browse(__zibra_v21064_a, __zibra_v21072_b);
__zibra_pc = 273; continue :__zibra_machine;
},
275 => {
__zibra_v21072_b = nextarg(__zibra_v21064_a);
__zibra_pc = 274; continue :__zibra_machine;
},
276 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 275; continue :__zibra_machine;
},
277 => {
__zibra_pc =
if ((strlen(__zibra_v21056_bc) >
@as(usize, 1)) and !(isspace(@as(uchar,
(__zibra_v21056_bc + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*)) !=
0)) 1 else 276; continue :__zibra_machine;
},
278 => {
return 1;
},
279 => {
popup_window(__zibra_v21064_a, atoi(__zibra_v21072_b));
__zibra_pc = 278; continue :__zibra_machine;
},
280 => {
__zibra_v21072_b = nextarg(__zibra_v21064_a);
__zibra_pc = 279; continue :__zibra_machine;
},
281 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 280; continue :__zibra_machine;
},
282 => {
__zibra_pc =
if (!(isspace(@as(uchar, (__zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*)) !=
0)) 1 else 281; continue :__zibra_machine;
},
283 => {
return 1;
},
284 => {
_ = listfiles(1, nextarg(__zibra_v21056_bc));
__zibra_pc = 283; continue :__zibra_machine;
},
285 => {
__zibra_pc =
if ((strlen(__zibra_v21056_bc) >
@as(usize, 1)) and !(isspace(@as(uchar,
(__zibra_v21056_bc + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*)) !=
0)) 1 else 284; continue :__zibra_machine;
},
286 => {
return 1;
},
287 => {
dogrep(nextarg(__zibra_v21056_bc));
__zibra_pc = 286; continue :__zibra_machine;
},
288 => {
__zibra_pc =
if (!(isspace(@as(uchar, (__zibra_v21056_bc
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*)) !=
0)) 1 else 287; continue :__zibra_machine;
},
289 => {
return 1;
},
290 => {
handle_html();
__zibra_pc = 289; continue :__zibra_machine;
},
291 => {
__zibra_pc =
if (strcmp(__zibra_v21056_bc, "html")
== @as(c_int, 0)) 290 else 1; continue
:__zibra_machine;
},
292 => {
return 1;
},
293 => {
help(blk_1: {
                            const ref = &__zibra_v23525_p;
                            ref.* += 1;
                            break :blk_1 ref.*;
                        }, @as([*c]u8, @constCast("")));
__zibra_pc = 292; continue :__zibra_machine;
},
294 => {
help(@as([*c]u8, @constCast("")), @as([*c]u8, @constCast("")));
__zibra_pc = 292; continue :__zibra_machine;
},
295 => {
__zibra_pc = if (__zibra_v23525_p != null) 293 else 294; continue :__zibra_machine;
},
296 => {
_ = &__zibra_v23525_p;
__zibra_pc = 295; continue :__zibra_machine;
},
297 => {
__zibra_v23525_p = strchr(__zibra_v21056_bc, ' ');
__zibra_pc = 296; continue :__zibra_machine;
},
298 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "help",
strlen("help")) == @as(c_int, 0))
297 else 291; continue :__zibra_machine;
},
299 => {
return 1;
},
300 => {
xchange(nextarg(__zibra_v21056_bc));
__zibra_pc = 299; continue :__zibra_machine;
},
301 => {
__zibra_pc =
if ((strncmp(__zibra_v21056_bc, "cpp",
3) == @as(c_int, 0)) and ((@as(c_int,
@as(uchar, __zibra_v21056_bc[@as(c_int,
3)])) == @as(c_int, ' ')) or (@as(c_int,
@as(uchar, __zibra_v21056_bc[@as(c_int,
3)])) == @as(c_int, '\t')))) 300
else 1; continue :__zibra_machine;
},
302 => {
return 1;
},
303 => {
cfg(nextarg(__zibra_v21056_bc), @as([*c]u8, @constCast("")));
__zibra_pc = 302; continue :__zibra_machine;
},
304 => {
clear(@as([*c]u8, @constCast("marks")), null);
__zibra_pc = 303; continue :__zibra_machine;
},
305 => {
__zibra_pc =
if ((strncmp(__zibra_v21056_bc, "cfg",
3) == @as(c_int, 0)) and ((@as(c_int,
@as(uchar, __zibra_v21056_bc[@as(c_int,
3)])) == @as(c_int, ' ')) or (@as(c_int,
@as(uchar, __zibra_v21056_bc[@as(c_int,
3)])) == @as(c_int, '\t')))) 304
else 301; continue :__zibra_machine;
},
306 => {
return 1;
},
307 => {
context(nextarg(__zibra_v21056_bc), @as([*c]u8, @constCast("")));
__zibra_pc = 306; continue :__zibra_machine;
},
308 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "context",
strlen("context")) == @as(c_int,
0)) 307 else 305; continue :__zibra_machine;
},
309 => {
return 1;
},
310 => {
cur = prim;
__zibra_pc = 309; continue :__zibra_machine;
},
311 => {
comments_or_source(1);
__zibra_pc = 310; continue :__zibra_machine;
},
312 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "comments",
strlen("comments")) == @as(c_int,
0)) 311 else 308; continue :__zibra_machine;
},
313 => {
return 1;
},
314 => {
set_default(nextarg(__zibra_v21056_bc));
__zibra_pc = 313; continue :__zibra_machine;
},
315 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "default",
strlen("default")) == @as(c_int,
0)) 314 else 1; continue :__zibra_machine;
},
316 => {
return 1;
},
317 => {
declarations();
__zibra_pc = 316; continue :__zibra_machine;
},
318 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "declarations",
strlen("declarations")) == @as(c_int,
0)) 317 else 315; continue :__zibra_machine;
},
319 => {
return 1;
},
320 => {
patterns_display(nextarg(__zibra_v21056_bc));
__zibra_pc = 319; continue :__zibra_machine;
},
321 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "dp ",
3) == @as(c_int, 0)) 320 else 318;
continue :__zibra_machine;
},
322 => {
return 1;
},
323 => {
fix_imbalance();
__zibra_pc = 322; continue :__zibra_machine;
},
324 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "fix",
strlen("fix")) == @as(c_int, 0))
323 else 1; continue :__zibra_machine;
},
325 => {
return 1;
},
326 => {
list_checkers();
__zibra_pc = 325; continue :__zibra_machine;
},
327 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "lib",
strlen("lib")) == @as(c_int, 0))
326 else 1; continue :__zibra_machine;
},
328 => {
return 1;
},
329 => {
display_mode = 1;
__zibra_pc = 328; continue :__zibra_machine;
},
330 => {
display_mode = 2;
__zibra_pc = 328; continue :__zibra_machine;
},
331 => {
display_mode = 3;
__zibra_pc = 328; continue :__zibra_machine;
},
332 => {
_ = fprintf(__stderrp, "usage: mode tok|src|pre\n");
__zibra_pc = 328; continue :__zibra_machine;
},
333 => {
__zibra_pc =
if (strncmp(__zibra_v23974_s, "pre",
3) == @as(c_int, 0)) 331 else 332;
continue :__zibra_machine;
},
334 => {
__zibra_pc =
if (strncmp(__zibra_v23974_s, "src",
3) == @as(c_int, 0)) 330 else 333;
continue :__zibra_machine;
},
335 => {
__zibra_pc =
if (strncmp(__zibra_v23974_s, "tok",
3) == @as(c_int, 0)) 329 else 334;
continue :__zibra_machine;
},
336 => {
_ = &__zibra_v23974_s;
__zibra_pc = 335; continue :__zibra_machine;
},
337 => {
__zibra_v23974_s = nextarg(__zibra_v21056_bc);
__zibra_pc = 336; continue :__zibra_machine;
},
338 => {
__zibra_pc =
if ((strncmp(__zibra_v21056_bc, "mode",
strlen("mode")) == @as(c_int, 0))
and ((@as(c_int, @as(uchar, __zibra_v21056_bc
[@as(c_int, 4)])) == @as(c_int, ' '))
or (@as(c_int, @as(uchar, __zibra_v21056_bc
[@as(c_int, 4)])) == @as(c_int, '\t'))))
337 else 1; continue :__zibra_machine;
},
339 => {
return 1;
},
340 => {
_ = printf("%d match%s\n", cnt, if
(cnt == @as(c_int, 1)) @as([*c]u8,
@constCast("")) else @as([*c]u8,
@constCast("es")));
__zibra_pc = 339; continue :__zibra_machine;
},
341 => {
__zibra_pc = if (!(inscript != 0) and !(no_match != 0)) 340 else 339; continue :__zibra_machine;
},
342 => {
load_map(nextarg(__zibra_v21056_bc));
__zibra_pc = 341; continue :__zibra_machine;
},
343 => {
__zibra_pc =
if ((strncmp(__zibra_v21056_bc, "map",
strlen("map")) == @as(c_int, 0))
and ((@as(c_int, @as(uchar, __zibra_v21056_bc
[@as(c_int, 3)])) == @as(c_int, ' '))
or (@as(c_int, @as(uchar, __zibra_v21056_bc
[@as(c_int, 3)])) == @as(c_int, '\t'))))
342 else 338; continue :__zibra_machine;
},
344 => {
return 1;
},
345 => {
nowindow = 1;
__zibra_pc = 344; continue :__zibra_machine;
},
346 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "nowindow",
strlen("nowindow")) == @as(c_int,
0)) 345 else 1; continue :__zibra_machine;
},
347 => {
return 1;
},
348 => {
set_ncore(atoi(__zibra_v24054_s));
__zibra_pc = 347; continue :__zibra_machine;
},
349 => {
__zibra_pc =
if (isdigit(@as(uchar, __zibra_v24054_s.*))
!= 0) 348 else 346; continue :__zibra_machine;
},
350 => {
_ = &__zibra_v24054_s;
__zibra_pc = 349; continue :__zibra_machine;
},
351 => {
__zibra_v24054_s = nextarg(__zibra_v21056_bc);
__zibra_pc = 350; continue :__zibra_machine;
},
352 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "ncore",
strlen("ncore")) == @as(c_int, 0))
351 else 346; continue :__zibra_machine;
},
353 => {
return 1;
},
354 => {
view_mode = 0;
__zibra_pc = 353; continue :__zibra_machine;
},
355 => {
undo(@as([*c]u8, @constCast("")), @as([*c]u8, @constCast("")));
__zibra_pc = 354; continue :__zibra_machine;
},
356 => {
_ = printf("%s %d\n", prefix, -cnt - @as(c_int, 1));
__zibra_pc = 355; continue :__zibra_machine;
},
357 => {
__zibra_pc = if (cnt < @as(c_int, 0)) 356 else 355; continue :__zibra_machine;
},
358 => {
with_eval(suffix);
__zibra_pc = 357; continue :__zibra_machine;
},
359 => {
backup(0);
__zibra_pc = 358; continue :__zibra_machine;
},
360 => {
undo(@as([*c]u8, @constCast("")), @as([*c]u8, @constCast("")));
__zibra_pc = 354; continue :__zibra_machine;
},
361 => {
_ = printf("%s %d\n", prefix, -cnt - @as(c_int, 1));
__zibra_pc = 360; continue :__zibra_machine;
},
362 => {
__zibra_pc = if (cnt < @as(c_int, 0)) 361 else 360; continue :__zibra_machine;
},
363 => {
with_eval(suffix);
__zibra_pc = 362; continue :__zibra_machine;
},
364 => {
backup(0);
__zibra_pc = 363; continue :__zibra_machine;
},
365 => {
prefix = @as([*c]u8, @constCast("value"));
__zibra_pc = 364; continue :__zibra_machine;
},
366 => {
suffix = prefix;
__zibra_pc = 365; continue :__zibra_machine;
},
367 => {
_ = __strcpy_chk(scrub_caption, prefix,
__zibra_object_size(scrub_caption,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)));
__zibra_pc = 354; continue :__zibra_machine;
},
368 => {
scrub_caption = @ptrCast(@alignCast(emalloc(strlen(prefix) +% @as(usize, 1), 65)));
__zibra_pc = 367; continue :__zibra_machine;
},
369 => {
_ = printf("%s %d\n", prefix, cnt);
__zibra_pc = 354; continue :__zibra_machine;
},
370 => {
_ = fprintf(track_fd, "%s %d\n", prefix, cnt);
__zibra_pc = 354; continue :__zibra_machine;
},
371 => {
__zibra_pc = if (!(track_fd != null)) 369 else 370; continue :__zibra_machine;
},
372 => {
__zibra_pc = if (scrub != 0) 368 else 371; continue :__zibra_machine;
},
373 => {
__zibra_pc = if (!(no_match != 0) or (cnt > @as(c_int, 0))) 372 else 354; continue :__zibra_machine;
},
374 => {
__zibra_pc =
if ((prefix != null) and (@as(c_int,
prefix.*) == @as(c_int, '('))) 366
else 373; continue :__zibra_machine;
},
375 => {
__zibra_pc =
if ((suffix != null) and (strlen(suffix)
> @as(usize, 0))) 359 else 374; continue
:__zibra_machine;
},
376 => {
view_mode = 1;
__zibra_pc = 375; continue :__zibra_machine;
},
377 => {
return 1;
},
378 => {
__zibra_pc = if (cnt == @as(c_int, 0)) 377 else 376; continue :__zibra_machine;
},
379 => {
_ = nr_marks(0);
__zibra_pc = 378; continue :__zibra_machine;
},
380 => {
__zibra_pc = if (prep_print(__zibra_v21056_bc) != 0) 379 else 353; continue :__zibra_machine;
},
381 => {
return 1;
},
382 => {
_ = printf("value: %d\n", -cnt - @as(c_int, 1));
__zibra_pc = 381; continue :__zibra_machine;
},
383 => {
__zibra_pc = if (!(no_match != 0)) 382 else 381; continue :__zibra_machine;
},
384 => {
_ = printf("%d match%s\n", cnt, if
(cnt == @as(c_int, 1)) @as([*c]u8,
@constCast("")) else @as([*c]u8,
@constCast("es")));
__zibra_pc = 381; continue :__zibra_machine;
},
385 => {
__zibra_pc = if (!(inscript != 0) and !(no_match != 0)) 384 else 381; continue :__zibra_machine;
},
386 => {
__zibra_pc = if (cnt < @as(c_int, 0)) 383 else 385; continue :__zibra_machine;
},
387 => {
reset_int(0);
__zibra_pc = 386; continue :__zibra_machine;
},
388 => {
__zibra_pc = if (cnt == -@as(c_int, 1)) 387 else 386; continue :__zibra_machine;
},
389 => {
with_eval(__zibra_v21056_bc);
__zibra_pc = 388; continue :__zibra_machine;
},
390 => {
and_mode = 1;
__zibra_pc = 389; continue :__zibra_machine;
},
391 => {
__zibra_pc =
if ((@as(c_int, __zibra_v21056_bc.*)
!= 0) and !(isspace(@as(uchar, __zibra_v21056_bc.*))
!= 0)) 392 else 390; continue :__zibra_machine;
},
392 => {
__zibra_v21056_bc += 1;
__zibra_pc = 391; continue :__zibra_machine;
},
393 => {
__zibra_pc =
if ((strncmp(__zibra_v21056_bc, "w",
1) == @as(c_int, 0)) or (strncmp(__zibra_v21056_bc,
"eval", strlen("eval")) == @as(c_int,
0))) 391 else 1; continue :__zibra_machine;
},
394 => {
return 1;
},
395 => {
nowindow = 0;
__zibra_pc = 394; continue :__zibra_machine;
},
396 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "window",
strlen("window")) == @as(c_int, 0))
395 else 393; continue :__zibra_machine;
},
397 => {
return 1;
},
398 => {
inverse = 0;
__zibra_pc = 397; continue :__zibra_machine;
},
399 => {
mark(__zibra_v21064_a, __zibra_v21072_b);
__zibra_pc = 398; continue :__zibra_machine;
},
400 => {
inverse = 1;
__zibra_pc = 399; continue :__zibra_machine;
},
401 => {
__zibra_v21072_b = nextarg(__zibra_v21064_a);
__zibra_pc = 400; continue :__zibra_machine;
},
402 => {
__zibra_v21064_a = nextarg(__zibra_v21056_bc);
__zibra_pc = 401; continue :__zibra_machine;
},
403 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "unmark",
strlen("unmark")) == @as(c_int, 0))
402 else 1; continue :__zibra_machine;
},
404 => {
return 0;
},
405 => {
__zibra_pc =
if ((strcmp(__zibra_v21056_bc, "quit")
== @as(c_int, 0)) or (strcmp(__zibra_v21056_bc,
"q") == @as(c_int, 0))) 404 else
1; continue :__zibra_machine;
},
406 => {
return 1;
},
407 => {
no_match = 1;
__zibra_pc = 406; continue :__zibra_machine;
},
408 => {
no_match = 0;
__zibra_pc = 406; continue :__zibra_machine;
},
409 => {
no_match = @as(c_int, 1) - no_match;
__zibra_pc = 406; continue :__zibra_machine;
},
410 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
5)], "off") != null) 408 else 409;
continue :__zibra_machine;
},
411 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
5)], "on") != null) 407 else 410;
continue :__zibra_machine;
},
412 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "quiet",
strlen("quiet")) == @as(c_int, 0))
411 else 405; continue :__zibra_machine;
},
413 => {
return 1;
},
414 => {
verbose += 1;
__zibra_pc = 413; continue :__zibra_machine;
},
415 => {
verbose -= 1;
__zibra_pc = 413; continue :__zibra_machine;
},
416 => {
__zibra_pc = if (verbose > @as(c_int, 0)) 415 else 413; continue :__zibra_machine;
},
417 => {
_ = printf("usage: verbose [on|off]\n");
__zibra_pc = 413; continue :__zibra_machine;
},
418 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
7)], "off") != null) 416 else 417;
continue :__zibra_machine;
},
419 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
7)], "on") != null) 414 else 418;
continue :__zibra_machine;
},
420 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "verbose",
strlen("verbose")) == @as(c_int,
0)) 419 else 1; continue :__zibra_machine;
},
421 => {
return 1;
},
422 => {
json(__zibra_v24790_z);
__zibra_pc = 421; continue :__zibra_machine;
},
423 => {
return 1;
},
424 => {
patterns_json(__zibra_v24790_z);
__zibra_pc = 423; continue :__zibra_machine;
},
425 => {
__zibra_pc =
if (!(strchr(__zibra_v24790_z, ' ')
!= null) and (findset(__zibra_v24790_z,
0) != null)) 424 else 422; continue
:__zibra_machine;
},
426 => {
_ = &__zibra_v24790_z;
__zibra_pc = 425; continue :__zibra_machine;
},
427 => {
__zibra_v24790_z =
(__zibra_v21056_bc + strlen("json "))
+ @as(usize, @bitCast(@as(isize,
@intCast(json_plus))));
__zibra_pc = 426; continue :__zibra_machine;
},
428 => {
json(" ");
__zibra_pc = 421; continue :__zibra_machine;
},
429 => {
__zibra_pc =
if (strlen(__zibra_v21056_bc) > strlen("json "))
427 else 428; continue :__zibra_machine;
},
430 => {
__zibra_pc = if (cnt > @as(c_int, 0)) 429 else 421; continue :__zibra_machine;
},
431 => {
json_plus = @intFromBool(@as(c_int, __zibra_v21056_bc[@as(c_int, 4)]) == @as(c_int, '+'));
__zibra_pc = 430; continue :__zibra_machine;
},
432 => {
_ = nr_marks(0);
__zibra_pc = 431; continue :__zibra_machine;
},
433 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "json",
4) == @as(c_int, 0)) 432 else 1;
continue :__zibra_machine;
},
434 => {
return 1;
},
435 => {
json_plus = blk_1: {
                            const tmp = @as(c_int, 0);
                            json_format = tmp;
                            break :blk_1 tmp;
                        };
__zibra_pc = 434; continue :__zibra_machine;
},
436 => {
json_plus = blk_1: {
                            const tmp = @as(c_int, 1);
                            json_format = tmp;
                            break :blk_1 tmp;
                        };
__zibra_pc = 434; continue :__zibra_machine;
},
437 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
11)], "off") != null) 435 else 436;
continue :__zibra_machine;
},
438 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "json_plus",
strlen("json_plus")) == @as(c_int,
0)) 437 else 433; continue :__zibra_machine;
},
439 => {
return 1;
},
440 => {
json_format = 0;
__zibra_pc = 439; continue :__zibra_machine;
},
441 => {
json_format = 1;
__zibra_pc = 439; continue :__zibra_machine;
},
442 => {
__zibra_pc =
if (strstr(&__zibra_v21056_bc[@as(c_int,
11)], "off") != null) 440 else 441;
continue :__zibra_machine;
},
443 => {
__zibra_pc =
if (strncmp(__zibra_v21056_bc, "json_format",
strlen("json_format")) == @as(c_int,
0)) 442 else 438; continue :__zibra_machine;
},
444 => {
__zibra_pc = switch (@as(c_int, __zibra_v21056_bc.*)) {
@as(c_int, 'i') => 6,
@as(c_int, '.') => 8,
@as(c_int, ':') => 10,
@as(c_int, '!') => 15,
@as(c_int, '%') => 26,
@as(c_int, 's') => 78,
@as(c_int, '>') => 94,
@as(c_int, 't') => 132,
@as(c_int, 'p') => 198,
@as(c_int, 'r') => 254,
@as(c_int, '<') => 272,
@as(c_int, 'B') => 277,
@as(c_int, 'V') => 282,
@as(c_int, 'F') => 285,
@as(c_int, 'G') => 288,
@as(c_int, 'h') => 298,
@as(c_int, 'c') => 312,
@as(c_int, 'd') => 321,
@as(c_int, 'f') => 324,
@as(c_int, 'l') => 327,
@as(c_int, 'm') => 343,
@as(c_int, 'n') => 352,
@as(c_int, '=') => 380,
@as(c_int, 'e'), @as(c_int, 'w') => 396,
@as(c_int, 'u') => 403,
@as(c_int, 'q') => 412,
@as(c_int, 'v') => 420,
@as(c_int, 'j') => 443,
else => 1,
}; continue :__zibra_machine;
},
445 => {
return 1;
},
446 => {
_ = printf("wrote: %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraProg))));
__zibra_pc = 445; continue :__zibra_machine;
},
447 => {
__zibra_pc = if ((preserve != 0) and !(showprog != 0)) 446 else 445; continue :__zibra_machine;
},
448 => {
prog_fd = null;
__zibra_pc = 447; continue :__zibra_machine;
},
449 => {
_ = fclose(prog_fd);
__zibra_pc = 448; continue :__zibra_machine;
},
450 => {
prog(prog_fd);
__zibra_pc = 449; continue :__zibra_machine;
},
451 => {
return 1;
},
452 => {
_ = printf("cannot open %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraProg))));
__zibra_pc = 451; continue :__zibra_machine;
},
453 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = fopen(@ptrCast(@alignCast(&CobraProg)), "r");
                prog_fd = tmp;
                break :blk tmp;
            }))) == @as(?*anyopaque, null)) 452 else 450; continue :__zibra_machine;
},
454 => {
_ = fclose(prog_fd);
__zibra_pc = 453; continue :__zibra_machine;
},
455 => {
_ = fprintf(prog_fd, "%s\n", __zibra_v21056_bc);
__zibra_pc = 454; continue :__zibra_machine;
},
456 => {
__zibra_v21064_a.* = ' ';
__zibra_pc = 455; continue :__zibra_machine;
},
457 => {
_ = fprintf(prog_fd, "%s\n", __zibra_v21056_bc);
__zibra_pc = 445; continue :__zibra_machine;
},
458 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(__zibra_v21056_bc, "%}");
            __zibra_v21064_a = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 456 else 457; continue :__zibra_machine;
},
459 => {
__zibra_pc = if (prog_fd != null) 458 else 444; continue :__zibra_machine;
},
460 => {
_ = &__zibra_v21072_b;
__zibra_pc = 459; continue :__zibra_machine;
},
461 => {
__zibra_v21072_b = undefined;
__zibra_pc = 460; continue :__zibra_machine;
},
462 => {
_ = &__zibra_v21064_a;
__zibra_pc = 461; continue :__zibra_machine;
},
463 => {
__zibra_v21064_a = undefined;
__zibra_pc = 462; continue :__zibra_machine;
},
464 => {
_ = &__zibra_v21056_bc;
__zibra_pc = 463; continue :__zibra_machine;
},
465 => {
__zibra_v21056_bc = arg_bc;
__zibra_pc = 464; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn one_command(arg_bc: [*c]u8) callconv(.c) c_int {
var __zibra_v24864_bc: @TypeOf(arg_bc) = undefined;
var __zibra_v24872_a: [*c]u8 = undefined;
var __zibra_v24880_b: [*c]u8 = undefined;
var __zibra_v24887_i: c_int = undefined;
var __zibra_v24894_n: c_int = undefined;
const __zibra_v24900_static_local_dfd = struct {
        var dfd: c_int = 0;
    };
const __zibra_v24909_static_local_s = struct {
        var s: [16]u8 = @import("std").mem.zeroes([16]u8);
    };
var __zibra_v25496_xx: c_int = undefined;
var __zibra_v25509_yy: c_int = undefined;
var __zibra_v25714_ob: [*c]u8 = undefined;
var __zibra_v25722_oy: [*c]u8 = undefined;
var __zibra_pc: usize = 88;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return 1;
},
2 => {
do_script(__zibra_v24864_bc, __zibra_v24872_a, __zibra_v24880_b);
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if (!(table[@bitCast(@as(isize, @intCast(__zibra_v24887_i)))].cmd
!= null) and (__zibra_v24894_n >
@as(c_int, 0))) 2 else 1; continue
:__zibra_machine;
},
4 => {
__zibra_pc =
if ((__zibra_v24894_n > @as(c_int,
0)) and (table[@bitCast(@as(isize,
@intCast(__zibra_v24887_i)))].cmd
!= null)) 35 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v24887_i += 1;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
_ = printf("%d match%s\n", cnt, if
(cnt == @as(c_int, 1)) @as([*c]u8,
@constCast("")) else @as([*c]u8,
@constCast("es")));
__zibra_pc = 3; continue :__zibra_machine;
},
7 => {
__zibra_pc =
if (((((((((((@as(c_int, __zibra_v24864_bc.*)
!= @as(c_int, 'a')) and (@as(c_int,
__zibra_v24864_bc.*) != @as(c_int,
'd'))) and (@as(c_int, __zibra_v24864_bc.*)
!= @as(c_int, 'h'))) and (@as(c_int,
__zibra_v24864_bc.*) != @as(c_int,
'i'))) and (@as(c_int, __zibra_v24864_bc.*)
!= @as(c_int, 'l'))) and (@as(c_int,
__zibra_v24864_bc.*) != @as(c_int,
'p'))) and ((@as(c_int, __zibra_v24864_bc.*)
!= @as(c_int, 'r')) or ((strncmp(__zibra_v24864_bc,
"re", 2) == @as(c_int, 0)) and (strncmp(__zibra_v24864_bc,
"reset", 5) != @as(c_int, 0)))))
and (@as(c_int, __zibra_v24864_bc.*)
!= @as(c_int, '?'))) and (@as(c_int,
__zibra_v24864_bc.*) != @as(c_int,
'>'))) and !(inscript != 0)) and
!(no_match != 0)) 6 else 3; continue
:__zibra_machine;
},
8 => {
table[@bitCast(@as(isize, @intCast(__zibra_v24887_i)))].f.?(__zibra_v24872_a, __zibra_v24880_b);
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
yytext = __zibra_v25722_oy;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
b_cmd = __zibra_v25714_ob;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
did_prep = 1;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
did_prep = -@as(c_int, 1);
__zibra_pc = 10; continue :__zibra_machine;
},
13 => {
__zibra_pc = if (prep_eval() != null) 11 else 12; continue :__zibra_machine;
},
14 => {
b_cmd = blk: {
                            const tmp = @as([*c]u8, @ptrCast(@alignCast(&specialcase)));
                            yytext = tmp;
                            break :blk tmp;
                        };
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
_ = &__zibra_v25722_oy;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v25722_oy = yytext;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = &__zibra_v25714_ob;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v25714_ob = b_cmd;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_v24880_b.* = '\x00';
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v24872_a = @ptrCast(@alignCast(&specialcase));
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
_ = __snprintf_chk(@ptrCast(@alignCast(&specialcase)),
@sizeOf(@TypeOf(specialcase)), 0,
__zibra_object_size(&specialcase,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)),
"%s %s)", __zibra_v24872_a, __zibra_v24880_b);
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v24880_b[@bitCast(@as(isize, @intCast(__zibra_v25496_xx - @as(c_int, 1))))] = ' ';
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if ((((__zibra_v25496_xx > @as(c_int,
2)) and (@as(c_int, __zibra_v24872_a.*)
== @as(c_int, '('))) and (@as(c_int,
__zibra_v24880_b[@bitCast(@as(isize,
@intCast(__zibra_v25496_xx - @as(c_int,
1))))]) == @as(c_int, ')'))) and
((strlen(__zibra_v24872_a) +% @as(usize,
@bitCast(@as(c_long, __zibra_v25496_xx))))
< @as(usize, @bitCast(@as(c_long,
@as(c_int, 2048) - @as(c_int, 2))))))
22 else 8; continue :__zibra_machine;
},
24 => {
__zibra_pc = 21; continue :__zibra_machine;

},
25 => {
__zibra_v24872_a[@bitCast(@as(isize, @intCast(__zibra_v25509_yy - @as(c_int, 1))))] = '\x00';
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_pc =
if ((((__zibra_v25496_xx == @as(c_int,
0)) and (__zibra_v25509_yy > @as(c_int,
2))) and (@as(c_int, __zibra_v24872_a.*)
== @as(c_int, '('))) and (@as(c_int,
__zibra_v24872_a[@bitCast(@as(isize,
@intCast(__zibra_v25509_yy - @as(c_int,
1))))]) == @as(c_int, ')'))) 25 else
23; continue :__zibra_machine;
},
27 => {
_ = &__zibra_v25509_yy;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_v25509_yy = @bitCast(@as(c_uint, @truncate(strlen(__zibra_v24872_a))));
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
_ = &__zibra_v25496_xx;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v25496_xx = @bitCast(@as(c_uint, @truncate(strlen(__zibra_v24880_b))));
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_pc =
if ((strcmp(__zibra_v24864_bc, "scripts")
== @as(c_int, 0)) and (strcmp(table
[@bitCast(@as(isize, @intCast(__zibra_v24887_i)))].cmd,
"stretch") == @as(c_int, 0))) 5 else
30; continue :__zibra_machine;
},
32 => {
_ = fprintf(__stderrp, " at least %d chars\n",
table[@bitCast(@as(isize, @intCast(__zibra_v24887_i)))].n);
__zibra_pc = 3; continue :__zibra_machine;
},
33 => {
_ = fprintf(__stderrp, "error: ambiguous, need");
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_pc =
if (__zibra_v24894_n < table[@bitCast(@as(isize,
@intCast(__zibra_v24887_i)))].n)
33 else 31; continue :__zibra_machine;
},
35 => {
__zibra_pc =
if (strncmp(__zibra_v24864_bc, table
[@bitCast(@as(isize, @intCast(__zibra_v24887_i)))].cmd,
@bitCast(@as(c_long, __zibra_v24894_n)))
== @as(c_int, 0)) 34 else 5; continue
:__zibra_machine;
},
36 => {
__zibra_v24887_i = 0;
__zibra_pc = 4; continue :__zibra_machine;
},
37 => {
return 1;
},
38 => {
_ = printf("can have only one expression per command\n");
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_pc =
if ((@as(c_int, __zibra_v24872_a.*)
== @as(c_int, '(')) and (@as(c_int,
__zibra_v24880_b.*) == @as(c_int,
'('))) 38 else 36; continue :__zibra_machine;
},
40 => {
__zibra_v24894_n = @bitCast(@as(c_uint, @truncate(strlen(__zibra_v24864_bc))));
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v24880_b = nextarg(__zibra_v24872_a);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v24872_a = nextarg(__zibra_v24864_bc);
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
return 0;
},
44 => {
return 1;
},
45 => {
__zibra_pc = switch (pre_scan(__zibra_v24864_bc)) {
@as(c_int, 0) => 43,
@as(c_int, 1) => 44,
else => 42,
}; continue :__zibra_machine;
},
46 => {
return 1;
},
47 => {
__zibra_v24900_static_local_dfd.dfd = 0;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
_ = close(__zibra_v24900_static_local_dfd.dfd);
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
perror("write");
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_pc =
if (@as(usize, @bitCast(@as(c_long,
write(__zibra_v24900_static_local_dfd.dfd,
@ptrCast(@alignCast(__zibra_v24864_bc)),
strlen(__zibra_v24864_bc))))) !=
strlen(__zibra_v24864_bc)) 49 else
46; continue :__zibra_machine;
},
51 => {
_ = __strcat_chk(__zibra_v24864_bc,
"\n", __zibra_object_size(__zibra_v24864_bc,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)));
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
return 1;
},
53 => {
_ = fprintf(__stderrp, "error: cannot create tmp file for script definition\n");
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_pc = if ((blk: {
            const tmp = mkstemp(@ptrCast(@alignCast(&__zibra_v24909_static_local_s.s)));
            __zibra_v24900_static_local_dfd.dfd = tmp;
            break :blk tmp;
        }) < @as(c_int, 0)) 53 else 51; continue :__zibra_machine;
},
55 => {
_ = __strcpy_chk(@ptrCast(@alignCast(&__zibra_v24909_static_local_s.s)),
"/tmp/_c_XXXXXX", __zibra_object_size(&__zibra_v24909_static_local_s.s,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)));
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_pc =
if ((strncmp(__zibra_v24864_bc, "def",
3) == @as(c_int, 0)) and ((@as(c_int,
__zibra_v24864_bc[@as(c_int, 3)])
== @as(c_int, ' ')) or (@as(c_int,
__zibra_v24864_bc[@as(c_int, 3)])
== @as(c_int, '\t')))) 55 else 45;
continue :__zibra_machine;
},
57 => {
return 1;
},
58 => {
_ = unlink(@ptrCast(@alignCast(&__zibra_v24909_static_local_s.s)));
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
_ = try_read(@ptrCast(@alignCast(&__zibra_v24909_static_local_s.s)));
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v24900_static_local_dfd.dfd = 0;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
_ = close(__zibra_v24900_static_local_dfd.dfd);
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_pc =
if (strncmp(__zibra_v24864_bc, "end",
3) == @as(c_int, 0)) 61 else 57;
continue :__zibra_machine;
},
63 => {
return 1;
},
64 => {
__zibra_v24900_static_local_dfd.dfd = 0;
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
_ = close(__zibra_v24900_static_local_dfd.dfd);
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
perror("write");
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_pc =
if (@as(usize, @bitCast(@as(c_long,
write(__zibra_v24900_static_local_dfd.dfd,
@ptrCast(@alignCast(__zibra_v24864_bc)),
strlen(__zibra_v24864_bc))))) !=
strlen(__zibra_v24864_bc)) 66 else
62; continue :__zibra_machine;
},
68 => {
_ = __strcat_chk(__zibra_v24864_bc,
"\n", __zibra_object_size(__zibra_v24864_bc,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)));
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
__zibra_pc =
if (__zibra_v24900_static_local_dfd.dfd
!= @as(c_int, 0)) 68 else 56; continue
:__zibra_machine;
},
70 => {
did_prep = blk: {
        const tmp = @as(c_int, 0);
        cnt = tmp;
        break :blk tmp;
    };
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
prefix = blk: {
        const tmp = @as([*c]u8, null);
        suffix = tmp;
        break :blk tmp;
    };
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
and_mode = blk: {
            const tmp = blk_1: {
                const tmp_2 = @as(c_int, 0);
                top_up = tmp_2;
                break :blk_1 tmp_2;
            };
            top_only = tmp;
            break :blk tmp;
        };
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
inverse = blk: {
            const tmp = @as(c_int, 0);
            inside_range = tmp;
            break :blk tmp;
        };
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_pc =
if ((strcmp(__zibra_v24864_bc, "%{")
!= @as(c_int, 0)) and !(prog_fd !=
null)) 73 else 71; continue :__zibra_machine;
},
75 => {
_ = __strncpy_chk(__zibra_v24864_bc,
dflt, 2048, __zibra_object_size(__zibra_v24864_bc,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)));
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_pc =
if ((strlen(__zibra_v24864_bc) ==
@as(usize, 0)) and (strlen(dflt)
> @as(usize, 0))) 75 else 74; continue
:__zibra_machine;
},
77 => {
_ = &__zibra_v24909_static_local_s;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = &__zibra_v24900_static_local_dfd;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
_ = &__zibra_v24894_n;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_v24894_n = undefined;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
_ = &__zibra_v24887_i;
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_v24887_i = undefined;
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
_ = &__zibra_v24880_b;
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_v24880_b = undefined;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
_ = &__zibra_v24872_a;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v24872_a = undefined;
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
_ = &__zibra_v24864_bc;
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
__zibra_v24864_bc = arg_bc;
__zibra_pc = 87; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn one_line(arg_buf: [*c]u8) callconv(.c) c_int {
    var buf = arg_buf;
    _ = &buf;
    var r: [*c]u8 = undefined;
    _ = &r;
    var z: [*c]u8 = undefined;
    _ = &z;
    if (verbose > @as(c_int, 1)) {
        _ = printf("one_line: '%s'\n", buf);
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strchr(buf, '\n');
        r = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        r.* = '\x00';
    }
    b_cmd = @ptrCast(@alignCast(@constCast(skipwhite(buf))));
    if (!(prog_fd != null)) {
        if (((@as(c_int, b_cmd.*)
        != @as(c_int, '!')) and (@as(?*anyopaque,
        @ptrCast(@alignCast(blk: {
            const tmp = strchr(b_cmd, '#');
            r = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque,
        null))) and ((r == b_cmd) or (@as(c_int,
        (r - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '\\')))) {
            z = strstr(b_cmd, "%{");
            if (!(z != null) or (z > r)) {
                r.* = '\x00';
            }
        }
        if (strcmp(b_cmd, "%{") != @as(c_int, 0)) {
            add_history(b_cmd);
        }
    }
    while (true) {
        r = b_cmd;
        if ((@as(c_int, r.*) == @as(c_int, '!')) or (prog_fd != null)) {
            r = null;
        } else {
            var ep: [*c]u8 = null;
            _ = &ep;
            var sp: [*c]u8 = strstr(r, "%{");
            _ = &sp;
            if (sp != null) {
                ep = strstr(sp, "%}");
            }
            while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = strchr(r, ';');
                r = tmp;
                break :blk tmp;
            }))) != @as(?*anyopaque, null)) {
                if (((sp != null) and (r > sp)) and (!(ep != null) or (r < ep))) {
                    r += 1;
                    continue;
                }
                if (@as(c_int, (r
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\\')) {
                    {
                        z = r - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
                        while (@as(c_int, z.*) != 0) : (z += 1) {
                            z.* = (z + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*;
                        }
                    }
                } else {
                    (blk: {
                        const ref = &r;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = '\x00';
                    r = @ptrCast(@alignCast(@constCast(skipwhite(r))));
                    break;
                }
            }
        }
        if (verbose > @as(c_int, 1)) {
            _ =
        printf("one_command: '%s' -- '%s'\n",
        b_cmd, if (r != null) r else @as([*c]u8,
        @constCast("")));
        }
        if (!(one_command(b_cmd) != 0)) {
            return 0;
        }
        _ = fflush(__stdoutp);
        b_cmd = r;
        if (!((r != null) and (strlen(r) > @as(usize, 0)))) break;
    }
    return 1;
}
pub export fn list(arg_s: [*c]u8, arg_t: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var lstfnm: [*c]u8 = null;
    _ = &lstfnm;
    var lstlnr: c_int = 0;
    _ = &lstlnr;
    var hit: c_int = 0;
    _ = &hit;
    var n: c_int = 0;
    _ = &n;
    var tlnr: c_int = 0;
    _ = &tlnr;
    var lastn: c_int = -@as(c_int, 1);
    _ = &lastn;
    var plus: c_int = 0;
    _ = &plus;
    var lcnt: c_int = 0;
    _ = &lcnt;
    var c: [*c]u8 = undefined;
    _ = &c;
    var lastfnm: [*c]u8 = @as([*c]u8, @constCast(""));
    _ = &lastfnm;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    if (strcmp(s, "*") != @as(c_int, 0)) {
        if (strchr(s, '-') != null) {} else {
            n = if (s.* != 0) atoi(s) else @as(c_int, 0);
        }
    }
    if (@as(c_int, t.*) != 0) {
        if (@as(c_int, t.*) == @as(c_int, '+')) {
            plus += 1;
            t += 1;
        }
        tlnr = atoi(t);
        if (!(raw != 0) and !(source != 0)) {
            _ = fprintf(__stderrp, "error: usage list [n]\n");
            return;
        }
    }
    if (no_display != 0) {
        return;
    }
    {
        cur = prim;
        while (!(p_stop != 0) and
        (cur != null)) : (cur = if (cur !=
        null) cur.*.nxt else @as([*c]Prim,
        null)) {
            if (!(cur.*.mark != 0)) {
                lstfnm = null;
                continue;
            }
            if ((cobra_lnr() == lastn) and (strcmp(lastfnm, cobra_bfnm()) == @as(c_int, 0))) {
                continue;
            }
            lastfnm = cobra_bfnm();
            lastn = cobra_lnr();
            lcnt += 1;
            if ((n != @as(c_int, 0)) and (lcnt != n)) {
                continue;
            }
            if (!(scrub != 0) and
        (!(lstfnm != null) or (strcmp(lstfnm,
        cobra_bfnm()) != @as(c_int, 0))))
        {
                if (!(unnumbered != 0) and !(raw != 0)) {
                    if (Nfiles > @as(c_int, 1)) {
                        _ = fprintf(fd, "%s:", cobra_bfnm());
                    }
                    _ = fprintf(fd, "%d", lastn);
                    if (cur.*.bound != null) {
                        var z: [*c]u8 = strrchr(cur.*.bound.*.fnm, '/');
                        _ = &z;
                        z =
        if (z != null) z + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1))))) else cur.*.bound.*.fnm;
                        if (!(((tgrep
        != 0) and (lastn == cur.*.bound.*.lnr))
        and (strcmp(cobra_bfnm(), z) == @as(c_int,
        0)))) {
                            _ = fprintf(fd, "<->%s:%d\n", z, cur.*.bound.*.lnr);
                        }
                    } else {
                        _ = fprintf(fd, ":\n");
                    }
                }
                lstfnm = cobra_bfnm();
                hit = 0;
            }
            if (raw != 0) {
                reproduce(lcnt, if (t.* != 0) t else @as([*c]u8, @constCast("0")));
            }
            if ((!(scrub != 0) and
        (hit != 0)) and ((tlnr > @as(c_int,
        0)) or ((lstlnr + @as(c_int, 1))
        != cobra_lnr()))) {
                if ((verbose != 0) and !(gui != 0)) {
                    _ = fprintf(fd, "\n");
                }
            } else {
                hit += 1;
            }
            lstlnr = cobra_lnr();
            if (raw != 0) {
                continue;
            }
            if ((((source != 0) and
        (cur != null)) and (strlen(cur.*.fnm)
        > @as(usize, 0))) and (strcmp(cur.*.fnm,
        "stdin") != @as(c_int, 0))) {
                if (tlnr < @as(c_int, 0)) {
                    show_line(fd, cobra_fnm(), lcnt, lastn + tlnr, lastn, lastn);
                } else if (plus != 0) {
                    show_line(fd, cobra_fnm(), lcnt, lastn, lastn + tlnr, lastn);
                } else {
                    show_line(fd, cobra_fnm(), lcnt, lastn - tlnr, lastn + tlnr, lastn);
                }
                if (((n != @as(c_int, 0)) and !(nowindow != 0)) and !(cobra_texpr != null)) {
                    popup_window(cobra_fnm(), cobra_lnr());
                }
            } else {
                if (scrub != 0) {
                    _ = fprintf(fd, "%s:%d: ", cobra_fnm(), cobra_lnr());
                } else {
                    if (!(cobra_texpr != null) and !(unnumbered != 0)) {
                        _ = fprintf(fd, "%3d: ", lcnt);
                    }
                    if (gui != 0) {
                        _ = fprintf(fd, "%s:%05d:  ", cobra_fnm(), cobra_lnr());
                    }
                }
                if (count < @as(c_int, 500000)) {
                    c = fct_which(cur);
                    if (((!(scrub
        != 0) and (c != null)) and !(cobra_texpr
        != null)) and !(unnumbered != 0))
        {
                        if (strcmp(c, "global") == @as(c_int, 0)) {
                            _ = printf("  ");
                        }
                        if (!(tgrep != 0)) {
                            _ =
        fprintf(fd, "%12s%s:\t", c, if (strcmp(c,
        "global") != 0) @as([*c]u8, @constCast("()"))
        else @as([*c]u8, @constCast("")));
                        }
                    }
                }
                if (scrub != 0) {
                    _ = fprintf(fd, "'%s'\n", cobra_txt());
                } else {
                    if (!(cobra_texpr != null) and !(unnumbered != 0)) {
                        _ = fprintf(fd, " %5d", cobra_lnr());
                    }
                    _ = fprintf(fd, " \t%s", cobra_txt());
                    if (cobra_texpr != null) {
                        var q: [*c]Prim = cur.*.nxt;
                        _ = &q;
                        while (((q != null) and (q.*.mark != 0)) and (q.*.lnr == cur.*.lnr)) {
                            _ = fprintf(fd, " %s", q.*.txt);
                            q = q.*.nxt;
                        }
                    }
                    _ = fprintf(fd, "\n");
                }
            }
            if (n != @as(c_int, 0)) {
                break;
            }
        }
    }
    p_stop = 0;
}
pub fn display(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    source = 1;
    list(s, t);
    source = 0;
}
pub fn prep(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    raw = 1;
    list(s, t);
    raw = 0;
}
pub fn undo_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var of: [*c]Prim = undefined;
    _ = &of;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var om: c_int = undefined;
    _ = &om;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            om = r.*.mark;
            r.*.mark = r.*.mset[@as(c_int, 0)];
            r.*.mset[@as(c_int, 0)] = @truncate(om);
            of = r.*.bound;
            r.*.bound = r.*.mbnd[@as(c_int, 0)];
            r.*.mbnd[@as(c_int, 0)] = of;
            if (r.*.mark != 0) {
                local_cnt += 1;
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn undo(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if ((@as(c_int, s.*) != 0) or (@as(c_int, t.*) != 0)) {
        _ = fprintf(__stderrp, "warning: undo takes no arguments\n");
    }
    run_threads(undo_range);
    undo_matches();
}
pub fn preamble(arg_s: [*c]u8, arg_n: c_int) callconv(.c) [*c]u8 {
    @import("std").debug.assert(arg_n >= 0);
    @import("std").debug.assert(arg_n <= 1);
    var s = arg_s;
    _ = &s;
    var n = arg_n;
    _ = &n;
    const static_local_warned = struct {
        var warned: c_int = 0;
    };
    _ = &static_local_warned;
    if (@as(c_int, s.*) == @as(c_int, '/')) {
        _ = regstart(n, s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
    } else if (strcmp(s, "@cmnt") == @as(c_int, 0)) {
        if (no_cpp == @as(c_int, 0)) {
            if (!((static_local_warned.warned & @as(c_int, 1)) != 0)) {
                static_local_warned.warned |= 1;
                _ = fprintf(__stderrp, "error: -cpp removed @cmnt tokens\n");
            }
        } else if (is_comments_or_source() == SRC) {
            if (!((static_local_warned.warned & @as(c_int, 2)) != 0)) {
                static_local_warned.warned |= 2;
                _ = fprintf(__stderrp, "error: to see @cmnt tokens, use the " ++
        "'comments' command first\n");
            }
        }
    }
    return s;
}
pub export fn nr_marks_range(arg_arg: ?*anyopaque) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    var n: c_int = global_n;
    _ = &n;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    if ((@as(?*anyopaque, @ptrCast(@alignCast(from)))
    == @as(?*anyopaque, null)) or (@as(?*anyopaque,
    @ptrCast(@alignCast(upto))) == @as(?*anyopaque,
    null))) {
        return null;
    }
    if (n == @as(c_int, 0)) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (r.*.mark != 0) {
                    local_cnt += 1;
                }
            }
        }
    } else {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (@as(c_int, r.*.mset[@bitCast(@as(isize, @intCast(n)))]) != 0) {
                    local_cnt += 1;
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn contains_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var stop: [*c]Prim = undefined;
    _ = &stop;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var s: [*c]u8 = global_s;
    _ = &s;
    var t: [*c]u8 = global_t;
    _ = &t;
    var found: c_int = undefined;
    _ = &found;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if (r.*.mark <= @as(c_int, 0)) {
                continue;
            }
            r.*.mark = 0;
            if (!(r.*.jmp != null) and !(r.*.bound != null)) {
                continue;
            }
            stop = if ((r.*.bound != null) and (r.*.bound.*.seq > r.*.seq)) r.*.bound else r.*.jmp;
            if (!(stop != null)) {
                continue;
            }
            found = 0;
            {
                q = r.*.nxt;
                while ((q != null) and (q.*.seq < stop.*.seq)) : (q = q.*.nxt) {
                    if (((top_up
        != 0) and (one_up(r, q) != 0)) or
        (!(top_up != 0) and (!(top_only !=
        0) or (same_level(r, q) != 0))))
        {
                        if ((r_apply(r,
        q, s, 0) != 0) and (!(@as(c_int,
        t.*) != 0) or (r_apply(r, q.*.nxt,
        t, 1) != 0))) {
                            found = 1;
                            if ((and_mode != 0) and !(inverse != 0)) {
                                local_cnt += 1;
                                q.*.mark = -@as(c_int, 1);
                            }
                            if (!(and_mode != 0)) {
                                break;
                            }
                        }
                    }
                }
            }
            if (((found != 0) and !(inverse != 0)) or (!(found != 0) and (inverse != 0))) {
                if (!(and_mode != 0) or (inverse != 0)) {
                    local_cnt += 1;
                    r.*.mark += 1;
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    if (((and_mode != 0) and !(inverse != 0)) and (local_cnt > @as(c_int, 0))) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (r.*.mark < @as(c_int, 0)) {
                    r.*.mark = -r.*.mark;
                }
            }
        }
    }
    return null;
}
pub fn contains(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if (inside_range != 0) {
        _ = fprintf(__stderrp, "error: c[ontains]: unsupported qualifier\n");
        return;
    }
    if ((python != 0) and (top_only != 0)) {
        _ = fprintf(__stderrp, "error: the qualifier 'top' is not supported in python mode\n");
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(__stderrp, "error: invalid query -- missing pattern\n");
        return;
    }
    global_s = preamble(s, 0);
    global_t = preamble(t, 1);
    run_bup_threads(contains_range);
}
pub fn extend_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var s: [*c]u8 = global_s;
    _ = &s;
    var t: [*c]u8 = global_t;
    _ = &t;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if (!(r.*.mark != 0)) {
                continue;
            }
            r.*.mark = 0;
            q = r;
            r = r.*.nxt;
            if (!(r != null)) {
                break;
            }
            if (r_apply(r, r, s, 0) != 0) {
                if ((@as(c_int, t.*) != 0) and !(r_apply(q, r.*.nxt, t, 1) != 0)) {
                    continue;
                }
                local_cnt += 1;
                q.*.mark += 1;
            }
            r = r.*.prv;
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn extend(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if (((((inverse != 0) or (top_only
    != 0)) or (top_up != 0)) or (inside_range
    != 0)) or (and_mode != 0)) {
        _ = fprintf(__stderrp, "error: e[xtend] does not support qualifiers\n");
        return;
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = printf("invalid query - extend\n");
        return;
    }
    global_s = preamble(s, 0);
    global_t = preamble(t, 1);
    run_bup_threads(extend_range);
}
pub fn stretch_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var s: [*c]u8 = global_s;
    _ = &s;
    var t: [*c]u8 = global_t;
    _ = &t;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if (!(r.*.mark != 0)) {
                continue;
            }
            {
                q = r.*.nxt;
                while (q != null) : (q = q.*.nxt) {
                    if ((inside_range != 0) and (@as(c_int, q.*.curly) == @as(c_int, 0))) {
                        q = null;
                        break;
                    }
                    if (((top_up
        != 0) and (one_up(r, q) != 0)) or
        (!(top_up != 0) and (!(top_only !=
        0) or (same_level(r, q) != 0))))
        {
                        if ((r_apply(r,
        q, s, 0) != 0) and (!(@as(c_int,
        t.*) != 0) or (r_apply(r, q.*.nxt,
        t, 1) != 0))) {
                            local_cnt += 1;
                            r.*.bound = q;
                            q.*.bound = r;
                            if (false) {
                                _ = printf("%s:%d -> %s:%d\n", r.*.fnm, r.*.lnr, q.*.fnm, q.*.lnr);
                            }
                            break;
                        }
                    }
                }
            }
            if (!(q != null)) {
                r.*.mark = 0;
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn stretch(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if ((inverse != 0) or (and_mode != 0)) {
        _ = fprintf(__stderrp, "error: s[tretch]: unsupported qualifier\n");
        return;
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(__stderrp, "invalid query - s[tretch] (missing arg)\n");
        return;
    }
    global_s = preamble(s, 0);
    global_t = preamble(t, 1);
    run_bup_threads(stretch_range);
}
pub fn t_chain(arg_ref: [*c]const
Prim, arg_p: [*c]const Prim, arg_s:
[*c]u8, w: c_int) callconv(.c) c_int
{
    @import("std").debug.assert(w >= 0);
    @import("std").debug.assert(w < 16);
    var ref = arg_ref;
    _ = &ref;
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &w;
    var t: [*c]u8 = undefined;
    _ = &t;
    var mb: [1024]u8 = undefined;
    _ = &mb;
    var rv: c_int = undefined;
    _ = &rv;
    _ = __strcpy_chk(@ptrCast(@alignCast(&mb)),
    s, __zibra_object_size(&mb, if (@as(c_int,
    2) > @as(c_int, 1)) @as(c_int, 1)
    else @as(c_int, 0)));
    t = nextarg(@ptrCast(@alignCast(&mb)));
    rv = r_apply(ref, p, @ptrCast(@alignCast(&mb)), w);
    if ((rv != @as(c_int, 0)) and (@as(c_int, t.*) != @as(c_int, '\x00'))) {
        rv = t_chain(ref, p.*.nxt, t, w + @as(c_int, 1));
    }
    return rv;
}
pub fn mark_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var stop: [*c]Prim = undefined;
    _ = &stop;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var s: [*c]u8 = global_s;
    _ = &s;
    var t: [*c]u8 = global_t;
    _ = &t;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    if (inside_range != 0) {
        if (and_mode != 0) {
            {
                r = upto;
                while ((r != null) and (r.*.seq >= from.*.seq)) : (r = r.*.prv) {
                    if (!(r.*.mark != 0)) {
                        continue;
                    }
                    if ((r.*.bound != null) and (r.*.bound.*.seq > r.*.seq)) {
                        stop = r.*.bound;
                    } else {
                        stop = r.*.jmp;
                    }
                    if (!(stop != null)) {
                        break;
                    }
                    {
                        q = r.*.nxt;
                        while ((q != null) and (q.*.seq < stop.*.seq)) : (q = q.*.nxt) {
                            if (!(q.*.mark != 0)) {
                                continue;
                            }
                            if (!(r_apply(r,
        q, s, 0) != 0) or ((@as(c_int, t.*)
        != 0) and !(t_chain(r, q.*.nxt, t,
        1) != 0))) {
                                q.*.mark = 0;
                            } else {
                                local_cnt += 1;
                            }
                        }
                    }
                }
            }
        } else {
            {
                r = upto;
                while ((r != null) and (r.*.seq >= from.*.seq)) : (r = r.*.prv) {
                    if (!(r.*.mark != 0)) {
                        continue;
                    }
                    if ((r.*.bound != null) and (r.*.bound.*.seq > r.*.seq)) {
                        stop = r.*.bound;
                    } else {
                        stop = r.*.jmp;
                    }
                    if (!(stop != null)) {
                        break;
                    }
                    r.*.mark = 0;
                    {
                        q = r.*.nxt;
                        while ((q != null) and (q.*.seq < stop.*.seq)) : (q = q.*.nxt) {
                            if (r_apply(r, q, s, 0) != 0) {
                                if ((@as(c_int, t.*) != 0) and !(t_chain(r, q.*.nxt, t, 1) != 0)) {
                                    continue;
                                }
                                local_cnt += 1;
                                q.*.mark = 1;
                            }
                        }
                    }
                }
            }
        }
    } else {
        if (and_mode != 0) {
            {
                r = from;
                while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                    if (!(r.*.mark != 0)) {
                        continue;
                    }
                    if (!(r_apply(r,
        r, s, 0) != 0) or ((@as(c_int, t.*)
        != 0) and !(t_chain(r, r.*.nxt, t,
        1) != 0))) {
                        r.*.mark = 0;
                    } else {
                        local_cnt += 1;
                    }
                }
            }
        } else {
            {
                r = from;
                while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                    if ((r_apply(r,
        r, s, 0) != 0) and (((inverse !=
        0) and (r.*.mark != 0)) or (!(inverse
        != 0) and !(r.*.mark != 0)))) {
                        if (!((@as(c_int, t.*) != 0) and !(t_chain(r, r.*.nxt, t, 1) != 0))) {
                            if (inverse != 0) {
                                r.*.mark = 0;
                            } else {
                                r.*.mark = 1;
                            }
                        }
                    }
                    if (r.*.mark != 0) {
                        local_cnt += 1;
                    }
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn mark(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if ((top_only != 0) or (top_up != 0)) {
        _ = fprintf(__stderrp, "error: m[ark] does not support qualifiers top or up\n");
        return;
    }
    if (inverse != 0) {
        if (inside_range != 0) {
            _ = fprintf(__stderrp, "error: m[ark]: cannot combine 'not' and 'ir'\n");
            return;
        }
        if (and_mode != 0) {
            _ = fprintf(__stderrp, "error: m[ark]: cannot combine 'not' and '&'\n");
            return;
        }
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(__stderrp, "invalid query - mark '%s' - '%s'\n", s, t);
        return;
    }
    regstop();
    global_s = preamble(s, 0);
    global_t = preamble(t, 1);
    run_bup_threads(mark_range);
}
pub fn inspect_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    var lnr: c_int = undefined;
    _ = &lnr;
    var a: c_int = undefined;
    _ = &a;
    var b: c_int = undefined;
    _ = &b;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    lnr = atoi(global_t);
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if ((strcmp(r.*.fnm, global_s) == @as(c_int, 0)) and (r.*.lnr == lnr)) {
                a = @bitCast(@as(c_uint, @truncate(strlen(r.*.txt))));
                b = @bitCast(@as(c_uint, @truncate(strlen(r.*.typ))));
                _ = printf("%s ", r.*.txt);
                while ((blk: {
                    const ref = &a;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }) < b) {
                    _ = printf(" ");
                }
                local_cnt = 1;
            }
        }
    }
    if (!(local_cnt != 0)) {
        return null;
    }
    _ = printf("\n");
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if ((strcmp(r.*.fnm, global_s) == @as(c_int, 0)) and (r.*.lnr == lnr)) {
                a = @bitCast(@as(c_uint, @truncate(strlen(r.*.txt))));
                b = @bitCast(@as(c_uint, @truncate(strlen(r.*.typ))));
                _ = printf("%s ", r.*.typ);
                while ((blk: {
                    const ref = &b;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }) < a) {
                    _ = printf(" ");
                }
                local_cnt += 1;
            }
        }
    }
    _ = printf("\n");
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = 0;
    return null;
}
pub fn inspect(arg_fnm: [*c]u8, arg_lnr: [*c]u8) callconv(.c) void {
    var fnm = arg_fnm;
    _ = &fnm;
    var lnr = arg_lnr;
    _ = &lnr;
    if (((inverse != 0) or (inside_range != 0)) or (and_mode != 0)) {
        _ = fprintf(__stderrp, "error: i[nspect] does not take qualifiers\n");
        return;
    }
    if (!(@as(c_int, fnm.*) != 0) or !(@as(c_int, lnr.*) != 0)) {
        _ = fprintf(__stderrp, "invalid query -- i[nspect] fnm lnr\n");
        return;
    }
    global_s = preamble(fnm, 0);
    global_t = preamble(lnr, 1);
    run_bup_threads(inspect_range);
}
pub fn jump_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = null;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var dest: [*c]Prim = undefined;
    _ = &dest;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if (!(r.*.mark != 0)) {
                continue;
            }
            dest = if ((r.*.bound != null) and (r.*.bound.*.seq > r.*.seq)) r.*.bound else r.*.jmp;
            if ((dest != null) and
        (@as(c_int, r.*.mset[@as(c_int, 0)])
        == @as(c_int, @as(c_short, @truncate(r.*.mark)))))
        {
                q = dest;
            } else if ((r.*.jmp !=
        null) and (@as(c_int, r.*.mset[@as(c_int,
        0)]) == @as(c_int, @as(c_short, @truncate(r.*.mark)))))
        {
                q = r.*.jmp;
            } else {
                continue;
            }
            q.*.mark = r.*.mark;
            r.*.mark = 0;
            local_cnt += 1;
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn jump(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if ((@as(c_int, s.*) != 0) or (@as(c_int, t.*) != 0)) {
        _ = printf("invalid query - j[ump] (redundant args)\n");
        return;
    }
    run_bup_threads(jump_range);
}
pub fn next_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var s: [*c]u8 = global_s;
    _ = &s;
    var t: [*c]u8 = global_t;
    _ = &t;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = upto;
        while ((r != null) and (r.*.seq >= from.*.seq)) : (r = r.*.prv) {
            if (!(r.*.mark != 0)) {
                continue;
            }
            r.*.mark = 0;
            if (@as(c_int, s.*) != 0) {
                {
                    q = r;
                    while (q != null) : (q = q.*.nxt) {
                        if ((r_apply(r,
        q, s, 0) != 0) and (!(@as(c_int,
        t.*) != 0) or (r_apply(r, q.*.nxt,
        t, 1) != 0))) {
                            local_cnt += 1;
                            q.*.mark = 1;
                            break;
                        }
                    }
                }
            } else {
                if (r.*.nxt != null) {
                    r.*.nxt.*.mark = 1;
                    local_cnt += 1;
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn next(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if (((((inverse != 0) or (top_only
    != 0)) or (top_up != 0)) or (inside_range
    != 0)) or (and_mode != 0)) {
        _ = fprintf(__stderrp, "error: n[ext] does not support qualifiers\n");
        return;
    }
    global_s = preamble(s, 0);
    global_t = preamble(t, 1);
    run_bup_threads(next_range);
}
pub fn back_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var s: [*c]u8 = global_s;
    _ = &s;
    var t: [*c]u8 = global_t;
    _ = &t;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            if (!(r.*.mark != 0)) {
                continue;
            }
            r.*.mark = 0;
            if (@as(c_int, s.*) != 0) {
                {
                    q = r.*.prv;
                    while ((q != null) and (q.*.seq >= prim.*.seq)) : (q = q.*.prv) {
                        if ((r_apply(r,
        q, s, 0) != 0) and (!(@as(c_int,
        t.*) != 0) or (r_apply(r, q.*.nxt,
        t, 1) != 0))) {
                            q.*.mark = 1;
                            local_cnt += 1;
                            break;
                        }
                    }
                }
            } else {
                if (r.*.prv != null) {
                    r.*.prv.*.mark = 1;
                    local_cnt += 1;
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn back(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    if (((((inverse != 0) or (top_only
    != 0)) or (top_up != 0)) or (inside_range
    != 0)) or (and_mode != 0)) {
        _ = fprintf(__stderrp, "error: b[ack] does not support qualifiers\n");
        return;
    }
    global_s = preamble(s, 0);
    global_t = preamble(t, 1);
    run_bup_threads(back_range);
}
pub fn readf(arg_s: [*c]u8, arg_t: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var as: [*c]u8 = undefined;
    _ = &as;
    if (!(@as(c_int, s.*) != 0) or (@as(c_int, t.*) != 0)) {
        _ = printf("invalid command - append f.c\n");
        return;
    }
    ini_pre(0);
    as = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 66)));
    _ = __strcpy_chk(as, s, __zibra_object_size(as,
    if (@as(c_int, 2) > @as(c_int, 1))
    @as(c_int, 1) else @as(c_int, 0)));
    if (add_file(as, 0, 1) != 0) {
        do_typedefs(0);
        if ((gui != 0) and !(prim != null)) {
            post_process(1);
        } else {
            post_process(0);
        }
        strip_comments_and_renumber(0);
        if (html != 0) {
            handle_html();
        }
        ctokens(1);
        if (gui != 0) {
            _ = printf("opened file %s\n", s);
        }
    }
}
pub fn history(arg_unused1: [*c]u8, arg_unused2: [*c]u8) callconv(.c) void {
    var unused1 = arg_unused1;
    _ = &unused1;
    var unused2 = arg_unused2;
    _ = &unused2;
    cnt = 0;
    rev_print(h_last);
}
pub fn prog_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var j: c_int = 0;
    _ = &j;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    if (upto != null) {
        r = from;
        while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
            j = exec_prog(&r, i.*);
            if (stream == @as(c_int, 1)) {
                if ((r.*.seq + @as(c_int, 100)) > upto.*.seq) {
                    var place: [*c]Prim = r;
                    _ = &place;
                    if (add_stream(r) != 0) {
                        r = place;
                        upto = plst;
                    } else {
                        stream = 0;
                        if (verbose != 0) {
                            _ = printf("exhausted input\n");
                        }
                    }
                }
            }
            if (j == -@as(c_int, 2)) {
                continue;
            }
            if (j == -@as(c_int, 1)) {
                break;
            }
            local_cnt += j;
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    if (verbose > @as(c_int, 1)) {
        _ = printf("cpu%d\n", i.*);
        _ = fflush(__stdoutp);
    }
    wrap_stats();
    list_stats();
    return null;
}
pub fn prog(arg_fd: [*c]FILE) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    if (prep_prog(fd) != 0) {
        if (stream == @as(c_int, 1)) {
            const static_local_script_nr = struct {
                var script_nr: c_int = 0;
            };
            _ = &static_local_script_nr;
            const static_local_first_has_stop = struct {
                var first_has_stop: c_int = -@as(c_int, 1);
            };
            _ = &static_local_first_has_stop;
            static_local_script_nr.script_nr += 1;
            if (static_local_script_nr.script_nr == @as(c_int, 1)) {
                while (add_stream(null) != 0) {
                    if ((plst != null) and (plst.*.seq > stream_lim)) {
                        break;
                    }
                }
                static_local_first_has_stop.first_has_stop = has_stop();
            }
            if ((static_local_script_nr.script_nr
        > @as(c_int, 1)) and (static_local_first_has_stop.first_has_stop
        == @as(c_int, 0))) {
                _ = fprintf(__stderrp, "error: saw multiple scripts (can only stream one)\n");
                _ = fprintf(__stderrp, "error: and initial script does not end with STOP\n");
            }
            if (verbose != 0) {
                _ = printf("cobra: running script #%d\n", static_local_script_nr.script_nr);
            }
        }
        run_bup_threads(prog_range);
        if (verbose > @as(c_int, 1)) {
            _ = printf("\n");
        }
    }
}
pub fn eval_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = @ptrCast(@alignCast(arg));
    _ = &i;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var upto: [*c]Prim = undefined;
    _ = &upto;
    var local_cnt: c_int = 0;
    _ = &local_cnt;
    var x: c_int = undefined;
    _ = &x;
    from = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
    upto = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto;
    if (and_mode != 0) {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (!(r.*.mark != 0)) {
                    continue;
                }
                r.*.mark = 0;
                if ((blk: {
                    const tmp = do_eval(r, 0);
                    x = tmp;
                    break :blk tmp;
                }) != @as(c_int, 0)) {
                    r.*.mark = 1;
                    local_cnt += 1;
                    if (prefix != null) {
                        _ = printf("%s:%d\t%s %d\n", r.*.fnm, r.*.lnr, prefix, x);
                    }
                }
            }
        }
    } else {
        {
            r = from;
            while ((r != null) and (r.*.seq <= upto.*.seq)) : (r = r.*.nxt) {
                if (view_mode != 0) {
                    if (!(r.*.mark != 0)) {
                        continue;
                    }
                    x = do_eval(r, 0);
                    _ =
        printf("%s:%d\t%s %d\n", r.*.fnm,
        r.*.lnr, if (prefix != null) prefix
        else @as([*c]u8, @constCast("")),
        x);
                    continue;
                }
                if (r.*.mark != 0) {
                    continue;
                }
                if ((blk: {
                    const tmp = do_eval(r, 0);
                    x = tmp;
                    break :blk tmp;
                }) != @as(c_int, 0)) {
                    r.*.mark = 1;
                    local_cnt += 1;
                    if (prefix != null) {
                        _ = printf("%s:%d\t%s %d\n", r.*.fnm, r.*.lnr, prefix, x);
                    }
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.param = local_cnt;
    return null;
}
pub fn eval(arg_s: [*c]u8, arg_unused: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var unused = arg_unused;
    _ = &unused;
    var ob: [*c]u8 = b_cmd;
    _ = &ob;
    var oy: [*c]u8 = yytext;
    _ = &oy;
    if ((((inverse != 0) or (top_only != 0)) or (top_up != 0)) or (inside_range != 0)) {
        _ = fprintf(__stderrp, "error: w[ith]/eval does not support qualifiers\n");
        return;
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(__stderrp, "error: w[ith]/eval missing argument\n");
        return;
    }
    b_cmd = blk: {
        const tmp = s;
        yytext = tmp;
        break :blk tmp;
    };
    if (prep_eval() != null) {
        if (!(strchr(s, '.') != null)) {
            cnt = -(do_eval(null, 0) + @as(c_int, 1));
        } else if (strstr(s, "size") != null) {
            _ = fprintf(__stderrp, "error: dot equation contains size()\n");
        } else {
            run_bup_threads(eval_range);
        }
    }
    b_cmd = ob;
    yytext = oy;
}
pub fn with_eval(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "with_eval".*;
    };
    _ = &static_local___func__;
    while (isspace(@as(uchar, s.*)) != 0) {
        s += 1;
    }
    if (verbose == @as(c_int, 1)) {
        _ = printf("eval: '%s'\n", s);
    }
    if (@as(c_int, s.*) == @as(c_int, '(')) {
        var ln: c_int = @bitCast(@as(c_uint, @truncate(strlen(s) -% @as(usize, 1))));
        _ = &ln;
        if (__builtin.expect(@as(c_long,
        @intFromBool(!(ln < (@as(c_int, 2048)
        - @as(c_int, 2))))), @as(c_long,
        0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 3572, "ln < MAXYYTEXT-2");
        } else _ = @as(c_int, 0);
        if (@as(c_int, s[@bitCast(@as(isize, @intCast(ln)))]) != @as(c_int, ')')) {
            _ = fprintf(__stderrp, "error: missing ) at end of '%s'\n", s);
            return;
        }
        s[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &ln;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            })))
        ] = ' ';
        s[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &ln;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            })))
        ] = ')';
        s[@bitCast(@as(isize, @intCast(ln)))] = '\x00';
    }
    eval(s, null);
}
pub fn help(arg_s: [*c]u8, arg_unused: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var unused = arg_unused;
    _ = &unused;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = 0;
    _ = &j;
    if (strcmp(s, "ps") == @as(c_int, 0)) {
        ps_help();
        return;
    }
    if (strcmp(s, "dp") == @as(c_int, 0)) {
        dp_help();
        return;
    }
    if (strcmp(s, "pe") == @as(c_int, 0)) {
        pe_help();
        return;
    }
    _ = printf("Command Summary\n");
    _ = printf("q is a qualifier (see below), s, t, and f are strings\n");
    _ = printf("p and p2 are strings or expressions matching the text of a token\n");
    _ = printf("short-hand / full-text / arguments / explanation\n");
    {
        i = 0;
        while (table[@bitCast(@as(isize, @intCast(i)))].cmd != null) : (i += 1) {
            if (table[@bitCast(@as(isize, @intCast(i)))].n > @as(c_int, 1)) {
                continue;
            }
            if (!(@as(c_int, s.*)
        != 0) or (strstr(table[@bitCast(@as(isize,
        @intCast(i)))].cmd, s) != null))
        {
                _ =
        printf(" %c  %8s  %s\n", table[@bitCast(@as(isize,
        @intCast(i)))].cmd[@as(c_int, 0)],
        table[@bitCast(@as(isize, @intCast(i)))].cmd,
        table[@bitCast(@as(isize, @intCast(i)))].explanation);
                j += 1;
            }
        }
    }
    if (@as(c_int, s.*) != 0) {
        if (j != 0) {
            return;
        }
    }
    help_summary();
}
fn help_summary() void {
    help_summary_part_1();
    help_summary_part_2();
    help_summary_part_3();
    help_summary_part_4();
    help_summary_part_5();
    help_summary_part_6();
    help_summary_part_7();
}
fn help_summary_part_1() void {
    _ = printf(" %c  %8s  %s\n",
    @as(c_int, 'q'), @as([*c]u8, @constCast("quit")),
    @as([*c]u8, @constCast("         end cobra session")));
    _ = printf("\n");
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast(">n")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        save marks and ranges in set n: 1..3")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast(">=n")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        same as >n")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("<n")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        restore marks and ranges from set n: 1..3")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("<=n")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        same as <n")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("<|n")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        or <+n, add marks and ranges "
    ++
    "from set n (union)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("<&n")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        or <*n, keep only marks and "
    ++
    "ranges also in set n (intersect)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("<^n")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        or <-n, keep only marks and "
    ++
    "ranges not in set n (subtract)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast(": s")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        execute the script named s (cf "
    ++
    "cmdline arg -f)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast(". f")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        same as 'import f'")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("import f")),
    @as(c_int, ' '), @as([*c]u8, @constCast("        load and execute commands from "
    ++
    "file f (cf cmdline arg -f)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("! c")), @as(c_int,
    ' '), @as([*c]u8, @constCast("        execute command(s) c in a "
    ++
    "background shell")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("%{  ...  %}")),
    @as(c_int, ' '), @as([*c]u8, @constCast("     execute an inline Cobra program")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("def ... end")),
    @as(c_int, ' '), @as([*c]u8, @constCast("     define a named script")));
    _ = printf("\nAdditional commands that cannot be abbreviated:\n");
}
fn help_summary_part_2() void {
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("cfg")), @as(c_int,
    ' '), @as([*c]u8, @constCast("fct         show control-flow graph for "
    ++
    "function fct (cf fcg)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("comments")),
    @as(c_int, ' '), @as([*c]u8, @constCast("            switch to the comments "
    ++
    "token sequence (cf source)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("context")),
    @as(c_int, ' '), @as([*c]u8, @constCast("fct         show callers and callees of "
    ++
    "function fct")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("cpp")), @as(c_int,
    ' '), @as([*c]u8, @constCast("off|on    disable/re-enable preprocessing")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("default")),
    @as(c_int, ' '), @as([*c]u8, @constCast("c         set c as the default command "
    ++
    "on empty line (eg 'default !date'")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("fcts")),
    @as(c_int, ' '), @as([*c]u8, @constCast("          mark all fct definitions")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("fcg")), @as(c_int,
    ' '), @as([*c]u8, @constCast("[f|*] [g] show fct call graph [from fct "
    ++
    "f] [to fct g]")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("ff")), @as(c_int,
    ' '), @as([*c]u8, @constCast("fct         find and display function fct")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("ft")), @as(c_int,
    ' '), @as([*c]u8, @constCast("t         mark the definition of structure type t")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("json")),
    @as(c_int, ' '), @as([*c]u8, @constCast("[msg]     print results of a pattern "
    ++
    "search (pe) in json format")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("ncore")),
    @as(c_int, ' '), @as([*c]u8, @constCast("n         set the number of cores to use to n")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("quiet")),
    @as(c_int, ' '), @as([*c]u8, @constCast("on|off    more/less verbose in script executions")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("save")),
    @as(c_int, ' '), @as([*c]u8, @constCast("n         alternative syntax for: >n")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("re")), @as(c_int,
    ' '), @as([*c]u8, @constCast("expr      match a token expression (cf "
    ++
    "commandline option -e expr)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("pat")), @as(c_int,
    ' '), @as([*c]u8, @constCast("[Name:] pattern   match a pattern "
    ++
    "(optionally stored in set 'Name')")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("pe")), @as(c_int,
    ' '), @as([*c]u8, @constCast("[Name:] pattern   same as pat or "
    ++
    "pattern (pe=pattern expression)")));
}
fn help_summary_part_3() void {
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("pe")), @as(c_int,
    ' '), @as([*c]u8, @constCast("A: B [+-&] C pe set union, difference, "
    ++
    "or intersection of B and C, stored in A")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("restore")),
    @as(c_int, ' '), @as([*c]u8, @constCast("n         alternative syntax for: <n")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("seed")),
    @as(c_int, ' '), @as([*c]u8, @constCast("fnm       seed markings by reading JSON "
    ++
    "formatted Cobra output file fnm")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("setlinks")),
    @as(c_int, ' '), @as([*c]u8, @constCast("          set .bound field for "
    ++
    "if/else/switch/case/break stmnts")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("source")),
    @as(c_int, ' '), @as([*c]u8, @constCast("            switch to the source code "
    ++
    "token sequence (cf comments)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("stream")),
    @as(c_int, ' '), @as([*c]u8, @constCast("[mode=text] [limit=N] [margin=N] when "
    ++
    "streaming input from stdin")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("terse")),
    @as(c_int, ' '), @as([*c]u8, @constCast("on|off    enable/disable display of "
    ++
    "details with d/l/p")));
_ = printf("  %8s  %c %s\n", @as([*c]u8,
@constCast("ticks")), @as(c_int,
' '), @as([*c]u8, @constCast("on|off    lone ticks as tokens (Zibra extension)")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("track")),
    @as(c_int, ' '), @as([*c]u8, @constCast("start fnm|stop temporarily divert all "
    ++
    "output to fnm")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("unmark")),
    @as(c_int, ' '), @as([*c]u8, @constCast("p [p2]    alternative syntax for: mark no p [p2]")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("verbose")),
    @as(c_int, ' '), @as([*c]u8, @constCast("on|off    increas/decrease verbosity")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("view")),
    @as(c_int, ' '), @as([*c]u8, @constCast("          list known command script "
    ++
    "names (also 'scripts')")));
    _ = printf("  %8s  %c %s\n",
    @as([*c]u8, @constCast("=")), @as(c_int,
    ' '), @as([*c]u8, @constCast("[string [(expr)]    print nr of "
    ++
    "matches, with optional string/expr")));
    _ = printf("\nFile Browsing\n");
    _ = printf("  B file.c\t\tbrowse file.c, starting at line 1\n");
    _ = printf("  B file.c N\t\tbrowse file.c, starting at line N\n");
    _ = printf("  B N\t\t\tcontinue browsing, moving to line N\n");
}
fn help_summary_part_4() void {
    _ = printf("  B\t\t\tcontinue browsing, advancing 20 lines\n");
    _ = printf("  V file [N]\t\tview the file with a popup tcl/tk window\n");
    _ = printf("  F\t\t\tlist all currently open files\n");
    _ = printf("  F name\t\tprint the full name of filenames containing name\n");
    _ = printf("  G expr\t\tgrep -e \"expr\" in the source of all current files\n");
    _ = printf("\nQualifiers\n");
    _ = printf("  in the above list [q] refers to an option qualifier, see below\n");
    _ = printf("  p, and p2 can be strings or regular expressions\n");
    _ = printf("  regular expressions must start with a forward slash '/'\n");
    _ = printf("  n, n1, and n2 are integer numbers, and s is a string\n");
    _ = printf("  qualifiers [q] can be:\n");
    _ = printf("    no  -- to find non-matches (supported in: contains and mark)\n");
    _ = printf("    ir  -- restrict to matching in ranges (supported in: mark, stretch)\n");
    _ = printf("    &   -- (or 'and') restrict to marks that also match a new pattern (mark)\n");
    _ = printf("    top -- restrict to matching at same " ++
    "nesting level as mark (contains, stretch)\n");
    _ = printf("    up  -- restrict to matching one " ++
    "nesting level up as mark (contains, stretch)\n");
}
fn help_summary_part_5() void {
    _ = printf("\nToken Patterns\n");
    _ = printf("  token-names can be identifiers, operators, keywords, or tokens\n");
    _ = printf("\nToken Types\n");
    _ = printf("  names starting with @ are considered typenames, with the following meaning:\n");
    _ = printf("    @cpp (preprocessor directive)\n");
    _ = printf("    @modifier  (long, short, signed, unsigned)\n");
    _ = printf("    @qualifier (const, volatile)\n");
    _ = printf("    @storage   (static, extern, register, auto)\n");
    _ = printf("    @type      (int, char, float, double, void)\n");
    _ = printf("    @ident (identifier), @chr, @str " ++
    "(string), @key (C keyword), @oper (operator)\n");
    _ = printf("    @const (or more specific: " ++
    "@const_int, @const_hex, @const_oct, const_flt, const_bin),\n");
    _ = printf("    @cmnt (see Comment Handling below)\n");
    _ = printf("  struct, union, and enum are categorized as @key (i.e., keywords)\n");
    _ = printf("  commands can be separated by newlines or semi-colons\n");
    _ = printf("\nComment Handling\n");
    _ = printf("  Comments (counting as white-space) " ++
    "are removed from the main token sequence, but\n");
}
fn help_summary_part_6() void {
    _ = printf("  preserved in a separate token sequence. You can switch to that token seqience\n");
    _ = printf("  with the 'comments' command, and " ++
    "switch back to the main sequence with the 'source'\n");
    _ = printf("  command\n");
    _ = printf("  (unless -cpp preprocessing is defined, which removes all comments\n");
    _ = printf("  or when reading streaming input from " ++
    "stdin, which leaves all comments in place\n");
    _ = printf("  all comment tokens keep their filename and linenumber attributes\n");
    _ = printf("  the comment tokens also contain a " ++
    ".bound field that points to the sucessor token in\n");
    _ = printf("  the original source text (which could of course still be another comment)\n");
    _ = printf("  if starting cobra without the -cpp flag and you later enable preprocessing\n");
    _ = printf("  with a 'cpp on' command, the separate " ++
    "token stream is preserved and remains accessible\n");
    _ = printf("\nExpressions\n");
    _ = printf("  expressions are boolean clauses enclosed in round braces\n");
    _ = printf("  e.g.: mark (a <= b && (.lnr < 100 || .fnm == cobra_lib.c))\n");
    _ = printf("  the usual arithmetic and boolean operators can be used.\n");
    _ = printf("  operands can be constants or .len, .curly, .round, .bracket, .fct or .fnm\n");
    _ = printf("\nSpecial Symbols\n");
}
fn help_summary_part_7() void {
    _ = printf("  the symbol $$ refers to the text of the current token,\n");
    _ = printf("  which can be useful with mark ir in scripts\n");
}

pub fn ctokens(arg_talk: c_int) callconv(.c) void {
    var talk = arg_talk;
    _ = &talk;
    if (((((talk != 0) and !(no_match
    != 0)) and !(cobra_commands != null))
    and !(cobra_target != null)) and
    !(cobra_texpr != null)) {
        _ =
        printf("%d core%s, %d files, %d tokens\n",
        Ncore, if (Ncore > @as(c_int, 1))
        @as([*c]u8, @constCast("s")) else
        @as([*c]u8, @constCast("")), Nfiles,
        count);
    }
    set_ranges(prim, plst, 3);
}
pub fn ihandler(arg_unused: c_int) callconv(.c) void {
    var unused = arg_unused;
    _ = &unused;
    p_stop += 1;
    stop_threads();
    _ = printf("\ninterrupt\n: ");
    _ = fflush(__stdoutp);
}
pub fn done() callconv(.c) void {
    if (!(preserve != 0)) {
        _ = unlink(@ptrCast(@alignCast(&CobraProg)));
        _ = unlink(@ptrCast(@alignCast(&CobraDot)));
        _ = unlink(@ptrCast(@alignCast(&FsmDot)));
        clear_file_list();
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(track_fd))) != @as(?*anyopaque, null)) {
        _ = fclose(track_fd);
    }
    memusage();
}
pub fn cleanup(arg_unused: c_int) callconv(.c) void {
    var unused = arg_unused;
    _ = &unused;
    _ = printf("interrupted\n");
    done();
    exit(1);
}
pub export fn check_run() c_int {
    return try_read(".cobra_run");
}
pub export fn set_cnt(n: c_int) void {
    _ = &n;
    cnt = n;
}
pub export fn show_error(arg_fd: [*c]FILE, arg_p_lnr: c_int) void {
    var fd = arg_fd;
    _ = &fd;
    var p_lnr = arg_p_lnr;
    _ = &p_lnr;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "show_error".*;
    };
    _ = &static_local___func__;
    var buf: [2048]u8 = undefined;
    _ = &buf;
    var lns: c_int = 0;
    _ = &lns;
    if (__builtin.expect(@as(c_long, @intFromBool(!(prog_fd != null))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 3812, "prog_fd");
    } else _ = @as(c_int, 0);
    rewind(prog_fd);
    while (fgets(@ptrCast(@alignCast(&buf)),
    @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))),
    prog_fd) != null) {
        lns += 1;
        _ =
        fprintf(fd, "%c%2d %s", if (lns ==
        p_lnr) @as(c_int, '>') else @as(c_int,
        ' '), lns, @as([*c]u8, @ptrCast(@alignCast(&buf))));
    }
}
pub export fn set_regex(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    if (re_set[@as(c_int, 0)] != 0) {
        _ = fprintf(__stderrp, "error: too many regular expressions in eval (%s)\n", s);
        return;
    }
    _ = regstart(0, s);
}
pub export fn regex_match(n: c_int, arg_s: [*c]const u8) c_int {
    @import("std").debug.assert(n >= 0);
    @import("std").debug.assert(n < 16);
    _ = &n;
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "regex_match".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((n >= @as(c_int, 0))
    and (n < @as(c_int, 16))))), @as(c_long,
    0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_lib.c", 3836, "n >= 0 && n < MAX_RE");
    } else _ = @as(c_int, 0);
    if (!(re_set[@bitCast(@as(isize, @intCast(n)))] != 0)) {
        return 0;
    }
    return regexec(&rex[@bitCast(@as(isize, @intCast(n)))], s, 0, null, 0);
}
pub export fn nr_marks(n: c_int) c_int {
    _ = &n;
    if ((n >= @as(c_int, 0)) and (n <= @as(c_int, 3))) {
        global_n = n;
        run_threads(nr_marks_range);
        return cnt;
    }
    _ = printf("expr: invalid query - size 1..3\n");
    return -@as(c_int, 1);
}
pub const tcflag_t = c_ulong;
pub const cc_t = u8;
pub const speed_t = c_ulong;
pub const struct_termios = extern struct {
    c_iflag: tcflag_t,
    c_oflag: tcflag_t,
    c_cflag: tcflag_t,
    c_lflag: tcflag_t,
    c_cc: [20]cc_t,
    c_ispeed: speed_t,
    c_ospeed: speed_t,
    pub const cfgetispeed = __root.cfgetispeed;
    pub const cfgetospeed = __root.cfgetospeed;
    pub const cfsetispeed = __root.cfsetispeed;
    pub const cfsetospeed = __root.cfsetospeed;
    pub const cfmakeraw = __root.cfmakeraw;
    pub const cfsetspeed = __root.cfsetspeed;
};
pub extern fn cfgetispeed([*c]const struct_termios) speed_t;
pub extern fn cfgetospeed([*c]const struct_termios) speed_t;
pub extern fn cfsetispeed([*c]struct_termios, speed_t) c_int;
pub extern fn cfsetospeed([*c]struct_termios, speed_t) c_int;
pub extern fn tcgetattr(c_int, [*c]struct_termios) c_int;
pub extern fn tcsetattr(c_int, c_int, [*c]const struct_termios) c_int;
pub extern fn tcdrain(c_int) c_int;
pub extern fn tcflow(c_int, c_int) c_int;
pub extern fn tcflush(c_int, c_int) c_int;
pub extern fn tcsendbreak(c_int, c_int) c_int;
pub extern fn cfmakeraw([*c]struct_termios) void;
pub extern fn cfsetspeed([*c]struct_termios, speed_t) c_int;
pub const struct_winsize = extern struct {
    ws_row: c_ushort,
    ws_col: c_ushort,
    ws_xpixel: c_ushort,
    ws_ypixel: c_ushort,
};
pub extern fn tcgetsid(c_int) pid_t;
pub var n_tio: struct_termios = @import("std").mem.zeroes(struct_termios);
pub fn re_enable() callconv(.c) void {
    n_tio.c_lflag |= @bitCast(@as(c_long, @as(c_int, 256) | @as(c_int, 8)));
    n_tio.c_iflag &= @bitCast(@as(c_long, ~@as(c_int, 128)));
    _ = tcsetattr(0, 0, &n_tio);
    if (system("stty sane") < @as(c_int, 0)) {
        _ = fprintf(__stderrp, "cobra: could not reset stty\n");
    }
}
pub export fn @"noreturn"() void {
    _ = fprintf(__stderrp, "cobra: fatal error\n");
    re_enable();
    exit(1);
}
pub export fn cobra_main() void {
var __zibra_v34340_ch: c_int = undefined;
var __zibra_v34347_i: c_int = undefined;
var __zibra_v34354_n: c_int = undefined;
var __zibra_v34361_m: c_int = undefined;
var __zibra_v34369_h_ptr: [*c]History = undefined;
var __zibra_v34378_buf: [2048]u8 = undefined;
var __zibra_pc: usize = 124;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
done();
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
re_enable();
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc = if (!(gui != 0)) 2 else 1; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (true) 73 else 3; continue :__zibra_machine;
},
5 => {
p_stop = 0;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_v34369_h_ptr = null;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc =
if (!(one_line(trimline(@ptrCast(@alignCast(&__zibra_v34378_buf))))
!= 0)) 3 else 6; continue :__zibra_machine;
},
8 => {
__zibra_pc =
if (!(fgets(@ptrCast(@alignCast(&__zibra_v34378_buf)),
@bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(__zibra_v34378_buf))))),
__stdinp) != null)) 3 else 7; continue
:__zibra_machine;
},
9 => {
_ = fflush(__stdoutp);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
_ = printf("Ready: \n");
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (true) 68 else 7; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if (!(((__zibra_v34340_ch != @as(c_int,
'\n')) and (@as(c_ulong, @bitCast(@as(c_long,
__zibra_v34354_n))) < @sizeOf(@TypeOf(__zibra_v34378_buf))))
and (p_stop < @as(c_int, 10)))) 7
else 11; continue :__zibra_machine;
},
13 => {
__zibra_pc = if (__zibra_v34347_i < __zibra_v34361_m) 15 else 12; continue :__zibra_machine;
},
14 => {
__zibra_v34347_i += 1;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
_ = putchar(8);
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v34347_i = 0;
__zibra_pc = 13; continue :__zibra_machine;
},
17 => {
__zibra_pc = if (__zibra_v34347_i < __zibra_v34361_m) 19 else 16; continue :__zibra_machine;
},
18 => {
__zibra_v34347_i += 1;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
_ = putchar(' ');
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v34347_i = 0;
__zibra_pc = 17; continue :__zibra_machine;
},
21 => {
_ = printf("%c%s %s", @as(c_int,
13), if (prog_fd != null) @as([*c]u8,
@constCast("")) else @as([*c]u8,
@constCast(":")), @as([*c]u8, @ptrCast(@alignCast(&__zibra_v34378_buf))));
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v34361_m = 1;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v34378_buf[
                                    @bitCast(@as(isize, @intCast(blk_1: {
                                        const ref = &__zibra_v34354_n;
                                        ref.* -= 1;
                                        break :blk_1 ref.*;
                                    })))
                                ] = '\x00';
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc = if (__zibra_v34354_n > @as(c_int, 0)) 23 else 21; continue :__zibra_machine;
},
25 => {
__zibra_v34378_buf[
                                @bitCast(@as(isize, @intCast(blk_1: {
                                    const ref = &__zibra_v34354_n;
                                    ref.* -= 1;
                                    break :blk_1 ref.*;
                                })))
                            ] = '\x00';
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
_ = __memset_chk(@ptrCast(@alignCast(@as(
[*c]u8, @ptrCast(@alignCast(&__zibra_v34378_buf))))),
0, @sizeOf(@TypeOf(__zibra_v34378_buf)),
__zibra_object_size(&__zibra_v34378_buf,
0));
__zibra_pc = 21; continue :__zibra_machine;
},
27 => {
__zibra_v34361_m =
@bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&__zibra_v34378_buf))))));
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_v34354_n = 0;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v34354_n += 1;
__zibra_pc = 21; continue :__zibra_machine;
},
30 => {
__zibra_pc = if (__zibra_v34354_n > @as(c_int, 0)) 29 else 21; continue :__zibra_machine;
},
31 => {
__zibra_pc =
if ((__zibra_v34354_n >= @as(c_int,
0)) and (@as(c_int, __zibra_v34378_buf
[@bitCast(@as(isize, @intCast(__zibra_v34354_n)))])
!= @as(c_int, ' '))) 32 else 30;
continue :__zibra_machine;
},
32 => {
__zibra_v34378_buf[
                                    @bitCast(@as(isize, @intCast(blk_1: {
                                        const ref = &__zibra_v34354_n;
                                        const tmp = ref.*;
                                        ref.* -= 1;
                                        break :blk_1 tmp;
                                    })))
                                ] = '\x00';
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_v34361_m =
@bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&__zibra_v34378_buf))))));
__zibra_pc = 31; continue :__zibra_machine;
},
34 => {
__zibra_v34378_buf[
                                @bitCast(@as(isize, @intCast(blk_1: {
                                    const ref = &__zibra_v34354_n;
                                    ref.* -= 1;
                                    break :blk_1 ref.*;
                                })))
                            ] = '\x00';
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_v34354_n =
@bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&__zibra_v34378_buf))))));
__zibra_pc = 21; continue :__zibra_machine;
},
36 => {
_ = __snprintf_chk(@ptrCast(@alignCast(&__zibra_v34378_buf)),
@sizeOf(@TypeOf(__zibra_v34378_buf)),
0, __zibra_object_size(&__zibra_v34378_buf,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)),
"%s", __zibra_v34369_h_ptr.*.s);
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
_ = __memset_chk(@ptrCast(@alignCast(@as(
[*c]u8, @ptrCast(@alignCast(&__zibra_v34378_buf))))),
0, @sizeOf(@TypeOf(__zibra_v34378_buf)),
__zibra_object_size(&__zibra_v34378_buf,
0));
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_v34361_m =
@bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&__zibra_v34378_buf))))));
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_pc =
if ((__zibra_v34369_h_ptr != null)
and (strlen(__zibra_v34369_h_ptr.*.s)
< @sizeOf(@TypeOf(__zibra_v34378_buf))))
38 else 11; continue :__zibra_machine;
},
40 => {
__zibra_v34369_h_ptr = __zibra_v34369_h_ptr.*.prv;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v34369_h_ptr = h_last;
__zibra_pc = 39; continue :__zibra_machine;
},
42 => {
__zibra_pc = if (!(__zibra_v34369_h_ptr != null)) 41 else 39; continue :__zibra_machine;
},
43 => {
__zibra_pc =
if ((__zibra_v34369_h_ptr != null)
and (__zibra_v34369_h_ptr.*.prv !=
null)) 40 else 42; continue :__zibra_machine;
},
44 => {
__zibra_v34369_h_ptr = __zibra_v34369_h_ptr.*.nxt;
__zibra_pc = 39; continue :__zibra_machine;
},
45 => {
__zibra_pc = 21; continue :__zibra_machine;

},
46 => {
__zibra_v34369_h_ptr = null;
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
_ = __memset_chk(@ptrCast(@alignCast(@as(
[*c]u8, @ptrCast(@alignCast(&__zibra_v34378_buf))))),
0, @sizeOf(@TypeOf(__zibra_v34378_buf)),
__zibra_object_size(&__zibra_v34378_buf,
0));
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v34361_m =
@bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&__zibra_v34378_buf))))));
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_v34354_n = 0;
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_pc = if (__zibra_v34369_h_ptr.*.nxt != null) 44 else 49; continue :__zibra_machine;
},
51 => {
__zibra_pc = if (__zibra_v34369_h_ptr != null) 50 else 39; continue :__zibra_machine;
},
52 => {
__zibra_pc = 24; continue :__zibra_machine;

},
53 => {
__zibra_pc = switch (fgetc(__stdinp)) {
@as(c_int, 65) => 43,
@as(c_int, 66) => 51,
@as(c_int, 67) => 11,
@as(c_int, 68) => 52,
else => 39,
}; continue :__zibra_machine;
},
54 => {
__zibra_pc = if (fgetc(__stdinp) != @as(c_int, 91)) 11 else 53; continue :__zibra_machine;
},
55 => {
__zibra_v34378_buf[
                                @bitCast(@as(isize, @intCast(blk_1: {
                                    const ref = &__zibra_v34354_n;
                                    ref.* -= 1;
                                    break :blk_1 ref.*;
                                })))
                            ] = '\x00';
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_pc = 12; continue :__zibra_machine;

},
57 => {
_ = putchar(__zibra_v34340_ch);
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_pc = if (!(no_echo != 0)) 57 else 56; continue :__zibra_machine;
},
59 => {
__zibra_pc = 3; continue :__zibra_machine;

},
60 => {
__zibra_pc = 12; continue :__zibra_machine;

},
61 => {
_ = putchar(__zibra_v34340_ch);
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_pc = if (!(no_echo != 0)) 61 else 60; continue :__zibra_machine;
},
63 => {
__zibra_pc = switch (__zibra_v34340_ch) {
@as(c_int, 127), @as(c_int, 8) => 25,
@as(c_int, 21) => 28,
@as(c_int, 23) => 34,
@as(c_int, 27) => 55,
-@as(c_int, 1) => 59,
else => 62,
}; continue :__zibra_machine;
},
64 => {
__zibra_v34378_buf[
                    @bitCast(@as(isize, @intCast(blk: {
                        const ref = &__zibra_v34354_n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    })))
                ] = @bitCast(@as(i8, @truncate(__zibra_v34340_ch)));
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
_ = signal(2, ihandler);
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
__zibra_v34340_ch = fgetc(__stdinp);
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
_ = signal(2, @ptrFromInt(@as(usize, @intCast(@as(c_int, 1)))));
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_v34361_m = 0;
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
_ = __memset_chk(@ptrCast(@alignCast(@as(
[*c]u8, @ptrCast(@alignCast(&__zibra_v34378_buf))))),
0, @sizeOf(@TypeOf(__zibra_v34378_buf)),
__zibra_object_size(&__zibra_v34378_buf,
0));
__zibra_pc = 11; continue :__zibra_machine;
},
70 => {
__zibra_v34354_n = 0;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
_ = printf("%c: ", @as(c_int, 13));
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_pc = if (!(prog_fd != null) and !(no_echo != 0)) 71 else 70; continue :__zibra_machine;
},
73 => {
__zibra_pc = if (gui != 0) 10 else 72; continue :__zibra_machine;
},
74 => {
_ = atexit(re_enable);
__zibra_pc = 4; continue :__zibra_machine;
},
75 => {
_ = signal(2, ihandler);
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
_ = tcsetattr(0, 0, &n_tio);
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
n_tio.c_lflag |= @bitCast(@as(c_long, @as(c_int, 128)));
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
n_tio.c_lflag &= @bitCast(@as(c_long, ~@as(c_int, 256) & ~@as(c_int, 8)));
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
_ = tcgetattr(0, &n_tio);
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_pc = if (!(gui != 0)) 79 else 4; continue :__zibra_machine;
},
81 => {
return;
},
82 => {
done();
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
_ = one_line(trimline(@ptrCast(@alignCast(&__zibra_v34378_buf))));
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
_ = __strcpy_chk(@ptrCast(@alignCast(&__zibra_v34378_buf)),
cobra_commands, __zibra_object_size(&__zibra_v34378_buf,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)));
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
_ = printf("execute cobra commands\n");
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_pc = if (verbose > @as(c_int, 1)) 85 else 84; continue :__zibra_machine;
},
87 => {
return;
},
88 => {
done();
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
_ = printf("cobra: command too long (max %d chars)\n",
@as(c_int, @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(__zibra_v34378_buf)))))));
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_pc =
if (strlen(cobra_commands) >= @sizeOf(@TypeOf(__zibra_v34378_buf)))
89 else 86; continue :__zibra_machine;
},
91 => {
__zibra_pc = if (cobra_commands != null) 90 else 80; continue :__zibra_machine;
},
92 => {
return;
},
93 => {
done();
__zibra_pc = 92; continue :__zibra_machine;
},
94 => {
__zibra_pc = if (!(cobra_commands != null)) 93 else 91; continue :__zibra_machine;
},
95 => {
read_scripts();
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
no_match = 1;
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
__zibra_pc = if (cobra_target != null) 96 else 91; continue :__zibra_machine;
},
98 => {
return;
},
99 => {
done();
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
cobra_te(cobra_texpr, 0, 0, 0);
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_pc = if (cobra_texpr != null) 100 else 97; continue :__zibra_machine;
},
102 => {
yytext = @ptrCast(@alignCast(emalloc(@as(c_ulong, 2048) *% @sizeOf(u8), 67)));
__zibra_pc = 101; continue :__zibra_machine;
},
103 => {
_ = __snprintf_chk(@ptrCast(@alignCast(&ShowFsm)),
@sizeOf(@TypeOf(ShowFsm)), 0, __zibra_object_size(&ShowFsm,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)),
"%s %s%s &", @as([*c]u8, @constCast("dot -Tx11")),
C_TMP, @as([*c]u8, @ptrCast(@alignCast(&FsmDot))));
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
_ = __snprintf_chk(@ptrCast(@alignCast(&ShowDot)),
@sizeOf(@TypeOf(ShowDot)), 0, __zibra_object_size(&ShowDot,
if (@as(c_int, 2) > @as(c_int, 1))
@as(c_int, 1) else @as(c_int, 0)),
"%s %s%s &", @as([*c]u8, @constCast("dot -Tx11")),
C_TMP, @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
_ = signal(2, cleanup);
__zibra_pc = 104; continue :__zibra_machine;
},
106 => {
set_tmpname(@ptrCast(@alignCast(&FsmDot)),
"cobra_fsm", @bitCast(@as(c_uint,
@truncate(@sizeOf(@TypeOf(FsmDot))))));
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
set_tmpname(@ptrCast(@alignCast(&CobraDot)),
"cobra_dot", @bitCast(@as(c_uint,
@truncate(@sizeOf(@TypeOf(CobraDot))))));
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
set_tmpname(@ptrCast(@alignCast(&CobraProg)),
"cobra_prg", @bitCast(@as(c_uint,
@truncate(@sizeOf(@TypeOf(CobraProg))))));
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
return;
},
110 => {
_ = printf("cobra: cannot specify both -f and -expr or -pattern\n");
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_pc =
if ((cobra_target != null) and (cobra_texpr
!= null)) 110 else 108; continue
:__zibra_machine;
},
112 => {
ctokens(1);
__zibra_pc = 111; continue :__zibra_machine;
},
113 => {
_ = &__zibra_v34378_buf;
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
__zibra_v34378_buf = undefined;
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
_ = &__zibra_v34369_h_ptr;
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
__zibra_v34369_h_ptr = null;
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
_ = &__zibra_v34361_m;
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
__zibra_v34361_m = undefined;
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
_ = &__zibra_v34354_n;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v34354_n = undefined;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
_ = &__zibra_v34347_i;
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
__zibra_v34347_i = undefined;
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
_ = &__zibra_v34340_ch;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
__zibra_v34340_ch = undefined;
__zibra_pc = 123; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn xchange(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    const static_local_o_prim = struct {
        var o_prim: [*c]Prim = null;
    };
    _ = &static_local_o_prim;
    const static_local_o_plst = struct {
        var o_plst: [*c]Prim = null;
    };
    _ = &static_local_o_plst;
    const static_local_tmp = struct {
        var tmp: [*c]Prim = null;
    };
    _ = &static_local_tmp;
    const static_local_o_count = struct {
        var o_count: c_int = 0;
    };
    _ = &static_local_o_count;
    const static_local_o_tmp = struct {
        var o_tmp: c_int = 0;
    };
    _ = &static_local_o_tmp;
    if (is_comments_or_source() == CMNT) {
        _ = fprintf(__stderrp, "warning: switching back to source stream\n");
        comments_or_source(0);
        cur = prim;
    }
    if (s != null) {
        if (strcmp(s, "off") == @as(c_int, 0)) {
            if (no_cpp != 0) {
                return;
            }
        } else if (strcmp(s, "on") == @as(c_int, 0)) {
            if (!(no_cpp != 0)) {
                return;
            }
        } else {
            _ =
        printf("%s flag '%s' (expecting on or off)\n",
        if (strlen(s) > @as(usize, 0)) @as(
        [*c]u8, @constCast("unrecognized"))
        else @as([*c]u8, @constCast("missing")),
        s);
            return;
        }
    } else {
        _ = printf("missing flag, expecting on or off\n");
        return;
    }
    if ((no_cpp != 0) and (no_cpp_sticks != 0)) {
        const static_local_warned = struct {
            var warned: c_int = 0;
        };
        _ = &static_local_warned;
        if (!(static_local_warned.warned != 0)) {
            _ = fprintf(__stderrp, "error: cpp was disabled on the command-line\n");
            static_local_warned.warned = 1;
        }
        return;
    }
    no_cpp = @as(c_int, 1) - no_cpp;
    if (!(no_match != 0)) {
        _ =
        printf("preprocessing: %s\n", if
        (no_cpp != 0) @as([*c]u8, @constCast("disabled"))
        else @as([*c]u8, @constCast("enabled")));
    }
    if (!(static_local_o_prim.o_prim != null) or !(static_local_o_plst.o_plst != null)) {
        var oncore: c_int = Ncore;
        _ = &oncore;
        static_local_o_prim.o_prim = prim;
        static_local_o_plst.o_plst = plst;
        static_local_o_count.o_count = count;
        prim = blk: {
            const tmp = @as([*c]Prim, null);
            plst = tmp;
            break :blk tmp;
        };
        count = 0;
        if (Ncore > @as(c_int, 1)) {
            set_ncore(1);
        }
        rescan();
        if (oncore != Ncore) {
            set_ncore(oncore);
        }
    } else {
        static_local_tmp.tmp = static_local_o_prim.o_prim;
        static_local_o_prim.o_prim = prim;
        prim = static_local_tmp.tmp;
        static_local_tmp.tmp = static_local_o_plst.o_plst;
        static_local_o_plst.o_plst = plst;
        plst = static_local_tmp.tmp;
        static_local_o_tmp.o_tmp = count;
        count = static_local_o_count.o_count;
        static_local_o_count.o_count = static_local_o_tmp.o_tmp;
    }
    ctokens(1);
    fct_defs();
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
pub const termios = struct_termios;
pub const winsize = struct_winsize;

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

// Zibra extension (Apache-2.0), added by tools/extend.zig; not part of Cobra.
extern var zibra_lex_ticks: c_int;
extern fn zibra_relex_input() void;

/// `ticks on|off`: returns 1 when the command is `ticks`, after applying it.
fn zibra_ticks_command(bc: [*c]u8) c_int {
    const zstd = @import("std");
    const line = zstd.mem.sliceTo(bc, 0);
    const name = "ticks";
    if (!zstd.mem.startsWith(u8, line, name)) return 0;
    const rest = line[name.len..];
    if (rest.len > 0 and rest[0] != ' ' and rest[0] != '\t') return 0;
    const flag = zstd.mem.trim(u8, rest, " \t");
    const on = zstd.mem.eql(u8, flag, "on");
    if (!on and !zstd.mem.eql(u8, flag, "off")) {
        const problem: [*c]u8 = @constCast(if (flag.len > 0) "unrecognized" else "missing");
        const length: c_int = @intCast(flag.len);
        _ = printf("%s flag '%.*s' (expecting on or off)\n", problem, length, flag.ptr);
        return 1;
    }
    const wanted: c_int = @intFromBool(on);
    if (zibra_lex_ticks == wanted) return 1;
    zibra_lex_ticks = wanted;
    if (no_match == 0) {
        const state: [*c]u8 = @constCast(if (wanted == 1) "on" else "off");
        _ = printf("ticks: %s\n", state);
    }
    zibra_relex();
    return 1;
}

/// Re-reads the input with the changed lexer setting. Like `cpp on|off`, it
/// reads on one core; cobra_prep repeats the processing of a first read.
fn zibra_relex() void {
    const cores = Ncore;
    if (Ncore > 1) set_ncore(1);
    zibra_relex_input();
    if (cores != Ncore) set_ncore(cores);
    cur = prim;
    ctokens(1);
}
