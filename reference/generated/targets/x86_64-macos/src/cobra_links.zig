const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __memset_chk(?*anyopaque, c_int, c_ulong, c_ulong) ?*anyopaque;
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
    pub const srget = __root.__srget;
    pub const svfscanf = __root.__svfscanf;
    pub const unlocked = __root.getc_unlocked;
    pub const line = __root.show_line;
    pub const prog = __root.prep_prog;
    pub const @"error" = __root.show_error;
    pub const @"type" = __root.what_type;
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
pub extern fn __snprintf_chk(noalias
[*c]u8, __maxlen: usize, c_int, usize,
noalias [*c]const u8, ...) c_int;
pub extern fn __vsnprintf_chk(noalias
[*c]u8, __maxlen: usize, c_int, usize,
noalias [*c]const u8, [*c]struct___va_list_tag_1)
c_int;
pub extern fn __sprintf_chk(noalias [*c]u8, c_int, usize, noalias [*c]const u8, ...) c_int;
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:307:20: warning:
// struct demoted to opaque type - has bitfield
pub const struct___darwin_fp_control = opaque {};
pub const __darwin_fp_control_t = struct___darwin_fp_control;
// intermediate/targets/x86_64-macos/src/cobra_links.c:322:20: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:362:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_float_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:397:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_avx_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:441:29: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:528:13: warning:
// struct demoted to opaque type - has bitfield
pub const struct___last_branch_record = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:537:13: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:581:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_float_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:624:29: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_avx_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:684:29: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:807:35: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:813:33: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:819:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:825:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:831:36: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:837:34: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:843:34: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:849:37: warning:
// struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:855:37: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:1235:16: warning:
// struct demoted to opaque type - has bitfield
const struct_unnamed_2 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_links.c:1239:4: warning:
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:1396:14: warning:
// unsupported type: 'void (^)(void)'
pub const atexit_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_links.c:1396:5

// intermediate/targets/x86_64-macos/src/cobra_links.c:1398:38: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const bsearch_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_links.c:1397:7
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
// intermediate/targets/x86_64-macos/src/cobra_links.c:1421:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const heapsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_links.c:1420:5
pub extern fn mergesort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) c_int;
// intermediate/targets/x86_64-macos/src/cobra_links.c:1426:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const mergesort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_links.c:1425:5
pub extern fn psort(__base: ?*anyopaque,
__nel: usize, __width: usize, __compar:
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_links.c:1432:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const psort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_links.c:1431:6
pub extern fn psort_r(__base: ?*anyopaque,
__nel: usize, __width: usize, ?*anyopaque,
__compar: ?*const fn (?*anyopaque,
?*const anyopaque, ?*const anyopaque)
callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_links.c:1438:22: warning:
// unsupported type: 'int (^)(const void *, const void *)'
pub const qsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_links.c:1437:6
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
    pub const skip_cond = __root.skip_cond;
    pub const skip_stmnt = __root.skip_stmnt;
    pub const empty_case_stmnt = __root.empty_case_stmnt;
    pub const break_links_range = __root.break_links_range;
    pub const goto_links_range = __root.goto_links_range;
    pub const else_links_range = __root.else_links_range;
    pub const switch_links_range = __root.switch_links_range;
    pub const likely_decl = __root.likely_decl;
    pub const is_it_static = __root.is_it_static;
    pub const find_in_list = __root.find_in_list;
    pub const v_new = __root.v_new;
    pub const all_uppercase = __root.all_uppercase;
    pub const add_scope = __root.add_scope;
    pub const possible_typedef = __root.possible_typedef;
    pub const find_decl = __root.find_decl;
    pub const not_prototype = __root.not_prototype;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
    pub const cond = __root.skip_cond;
    pub const stmnt = __root.skip_stmnt;
    pub const decl = __root.likely_decl;
    pub const static = __root.is_it_static;
    pub const new = __root.v_new;
    pub const uppercase = __root.all_uppercase;
    pub const typedef = __root.possible_typedef;
    pub const prototype = __root.not_prototype;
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
pub extern fn cobra_main() void;
pub extern fn cobra_tag([*c]Prim) void;
pub extern fn cobra_range([*c]Prim, [*c]Prim) void;
pub extern fn emalloc(usize, c_int) ?*anyopaque;
pub extern fn lock_print(c_int) void;
pub extern fn unlock_print(c_int) void;
pub extern fn do_lock(c_int, c_int) void;
pub extern fn do_unlock(c_int, c_int) void;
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
pub extern fn check_run() c_int;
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
pub extern fn nr_marks(c_int) c_int;
pub extern fn prep_prog([*c]FILE) c_int;
pub extern fn regex_match(c_int, [*c]const u8) c_int;
pub extern fn setexists([*c]const u8) c_int;
pub extern fn xxparse() c_int;
pub extern fn clear_range(?*anyopaque) ?*anyopaque;
pub extern fn fct_defs_range(?*anyopaque) ?*anyopaque;
pub extern fn nr_marks_range(?*anyopaque) ?*anyopaque;
pub extern fn restore_range(?*anyopaque) ?*anyopaque;
pub extern fn save_range(?*anyopaque) ?*anyopaque;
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
pub extern fn list([*c]u8, [*c]u8) void;
pub extern fn list_checkers() void;
pub extern fn list_stats() void;
pub extern fn new_array([*c]u8, c_int) void;
pub extern fn @"noreturn"() void;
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
pub extern fn reproduce(c_int, [*c]const u8) void;
pub extern fn rescan() void;
pub extern fn reset_int(c_int) void;
pub extern fn run_bup_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn set_cnt(c_int) void;
pub extern fn set_operation([*c]u8) void;
pub extern fn set_regex([*c]u8) void;
pub extern fn set_string_type([*c]Lextok, [*c]u8) void;
pub extern fn set_textmode() void;
pub extern fn set_tmpname([*c]u8, [*c]const u8, c_int) void;
pub extern fn setname([*c]u8) void;
pub extern fn show_error([*c]FILE, c_int) void;
pub extern fn slice_set([*c]Named, [*c]Lextok, c_int) void;
pub extern fn stop_threads() void;
pub extern fn undo_matches() void;
pub extern fn what_type([*c]FILE, Renum) void;
pub extern fn wrap_stats() void;
pub const struct_Lnrs = extern struct {
    nv: [*c]Prim,
    fnr: c_int,
    nxt: [*c]Lnrs,
};
pub const Lnrs = struct_Lnrs;
pub const TrackVar = struct_TrackVar;
pub const struct_TrackVar = extern struct {
    lst: [*c]Lnrs,
    t: [*c]Prim,
    cnt: c_int,
    nxt: [*c]TrackVar,
    pub const connect_gotos = __root.connect_gotos;
    pub const gotos = __root.connect_gotos;
};
pub const struct_ThreadLocal_links = extern struct {
    n: c_int,
    bad_cnt: c_int,
    good_cnt: c_int,
    breakdest: [*c]Prim,
    remem: [128][*c]Prim,
};
pub const ThreadLocal_links = struct_ThreadLocal_links;
pub var seen_goto_links: c_int = 0;
pub var seen_else_links: c_int = 0;
pub var seen_switch_links: c_int = 0;
pub var seen_break_links: c_int = 0;
pub var seen_symbols: c_int = 0;
pub var thr: [*c]ThreadLocal_links = null;
pub export var track_fd: [*c]FILE = null;
pub fn skip_cond(arg_mycur: [*c]Prim) callconv(.c) [*c]Prim {
    var mycur = arg_mycur;
    _ = &mycur;
    while (!(strcmp(mycur.*.txt, "(") == @as(c_int, 0))) {
        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
    }
    if (!(mycur.*.jmp != null)) {
        return null;
    }
    mycur = mycur.*.jmp;
    mycur =
    @ptrCast(@alignCast(if (mycur !=
    null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
    else @as(?*anyopaque, null)));
    while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
    }
    return mycur;
}
pub fn skip_stmnt(arg_mycur: [*c]Prim) callconv(.c) [*c]Prim {
var __zibra_v8769_mycur: @TypeOf(arg_mycur) = undefined;
var __zibra_v8777_t: [*c]Prim = undefined;
var __zibra_v8785_q: [*c]Prim = undefined;
var __zibra_v8792_lev: c_int = undefined;
var __zibra_pc: usize = 48;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v8769_mycur;
},
2 => {
__zibra_pc =
if (strcmp(__zibra_v8769_mycur.*.typ,
"cmnt") == @as(c_int, 0)) 3 else
1; continue :__zibra_machine;
},
3 => {
__zibra_v8769_mycur =
@ptrCast(@alignCast(if (__zibra_v8769_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v8769_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v8769_mycur =
@ptrCast(@alignCast(if (__zibra_v8769_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v8769_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 2; continue :__zibra_machine;
},
5 => {
__zibra_pc =
if (!(strcmp(__zibra_v8769_mycur.*.txt,
";") == @as(c_int, 0))) 6 else 4;
continue :__zibra_machine;
},
6 => {
__zibra_v8769_mycur =
@ptrCast(@alignCast(if (__zibra_v8769_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v8769_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
return null;
},
8 => {
__zibra_pc = if (!(__zibra_v8769_mycur != null)) 7 else 5; continue :__zibra_machine;
},
9 => {
__zibra_v8769_mycur = skip_cond(__zibra_v8769_mycur);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (true) 20 else 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (__zibra_v8792_lev == @as(c_int, 0)) 9 else 10; continue :__zibra_machine;
},
12 => {
__zibra_v8792_lev -= 1;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if (strcmp(__zibra_v8769_mycur.*.txt,
"while") == @as(c_int, 0)) 12 else
10; continue :__zibra_machine;
},
14 => {
__zibra_v8792_lev += 1;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_pc =
if (strcmp(__zibra_v8769_mycur.*.txt,
"do") == @as(c_int, 0)) 14 else 13;
continue :__zibra_machine;
},
16 => {
__zibra_pc =
if (((@as(c_int, __zibra_v8769_mycur.*.curly)
== @as(c_int, __zibra_v8785_q.*.curly))
and (@as(c_int, __zibra_v8769_mycur.*.round)
== @as(c_int, __zibra_v8785_q.*.round)))
and (@as(c_int, __zibra_v8769_mycur.*.bracket)
== @as(c_int, __zibra_v8785_q.*.bracket)))
15 else 10; continue :__zibra_machine;
},
17 => {
__zibra_v8769_mycur =
@ptrCast(@alignCast(if (__zibra_v8769_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v8769_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
return null;
},
19 => {
__zibra_pc =
if (!(__zibra_v8777_t != null) or
(__zibra_v8769_mycur.*.seq == __zibra_v8777_t.*.seq))
18 else 17; continue :__zibra_machine;
},
20 => {
__zibra_v8777_t = __zibra_v8769_mycur.*.nxt;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v8792_lev = 1;
__zibra_pc = 10; continue :__zibra_machine;
},
22 => {
__zibra_v8785_q = __zibra_v8769_mycur;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if (strcmp(__zibra_v8769_mycur.*.txt,
"do") == @as(c_int, 0)) 22 else 5;
continue :__zibra_machine;
},
24 => {
__zibra_pc = 40; continue :__zibra_machine;

},
25 => {
__zibra_v8769_mycur =
@ptrCast(@alignCast(if (__zibra_v8769_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v8769_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_pc =
if (strcmp(__zibra_v8769_mycur.*.txt,
"else") == @as(c_int, 0)) 25 else
23; continue :__zibra_machine;
},
27 => {
__zibra_pc = 40; continue :__zibra_machine;

},
28 => {
return null;
},
29 => {
__zibra_pc = if (!(__zibra_v8769_mycur != null)) 28 else 27; continue :__zibra_machine;
},
30 => {
__zibra_v8769_mycur = skip_cond(__zibra_v8769_mycur);
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_pc =
if ((((strcmp(__zibra_v8769_mycur.*.txt,
"if") == @as(c_int, 0)) or (strcmp(__zibra_v8769_mycur.*.txt,
"for") == @as(c_int, 0))) or (strcmp(__zibra_v8769_mycur.*.txt,
"switch") == @as(c_int, 0))) or (strcmp(__zibra_v8769_mycur.*.txt,
"while") == @as(c_int, 0))) 30 else
26; continue :__zibra_machine;
},
32 => {
return __zibra_v8769_mycur;
},
33 => {
__zibra_pc = 40; continue :__zibra_machine;

},
34 => {
__zibra_v8769_mycur =
@ptrCast(@alignCast(if (__zibra_v8769_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v8769_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc =
if (strcmp(__zibra_v8769_mycur.*.txt,
"else") == @as(c_int, 0)) 34 else
32; continue :__zibra_machine;
},
36 => {
__zibra_v8769_mycur =
@ptrCast(@alignCast(if (__zibra_v8769_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v8769_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v8769_mycur = __zibra_v8769_mycur.*.jmp;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
return null;
},
39 => {
__zibra_pc = if (!(__zibra_v8769_mycur.*.jmp != null)) 38 else 37; continue :__zibra_machine;
},
40 => {
__zibra_pc =
if (strcmp(__zibra_v8769_mycur.*.txt,
"{") == @as(c_int, 0)) 39 else 31;
continue :__zibra_machine;
},
41 => {
_ = &__zibra_v8792_lev;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v8792_lev = undefined;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
_ = &__zibra_v8785_q;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_v8785_q = undefined;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
_ = &__zibra_v8777_t;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v8777_t = undefined;
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
_ = &__zibra_v8769_mycur;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v8769_mycur = arg_mycur;
__zibra_pc = 47; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn empty_case_stmnt(arg_f: [*c]Prim) callconv(.c) c_int {
    var f = arg_f;
    _ = &f;
    f = f.*.nxt;
    while (strcmp(f.*.txt, ":") != @as(c_int, 0)) {
        f = f.*.nxt;
    }
    f = f.*.nxt;
    while (strcmp(f.*.typ, "cmnt") == @as(c_int, 0)) {
        f = f.*.nxt;
    }
    if (((strcmp(f.*.txt, "case")
    == @as(c_int, 0)) or (strcmp(f.*.txt,
    "default") == @as(c_int, 0))) or
    (strcmp(f.*.txt, "}") == @as(c_int,
    0))) {
        return 1;
    }
    return 0;
}
pub fn connect_gotos(arg_Gt: [*c]TrackVar, arg_Lb: [*c]TrackVar) callconv(.c) void {
    var Gt = arg_Gt;
    _ = &Gt;
    var Lb = arg_Lb;
    _ = &Lb;
    var p: [*c]TrackVar = undefined;
    _ = &p;
    var q: [*c]TrackVar = undefined;
    _ = &q;
    var lnr: [*c]Lnrs = undefined;
    _ = &lnr;
    var gnr: [*c]Lnrs = undefined;
    _ = &gnr;
    var s: [*c]Prim = undefined;
    _ = &s;
    var cmp: c_int = undefined;
    _ = &cmp;
    {
        p = Gt;
        while (p != null) : (p = p.*.nxt) {
            {
                q = Lb;
                while (q != null) : (q = q.*.nxt) {
                    cmp = strcmp(p.*.t.*.txt, q.*.t.*.txt);
                    if (cmp > @as(c_int, 0)) {
                        continue;
                    }
                    if (cmp < @as(c_int, 0)) {
                        break;
                    }
                    {
                        gnr = p.*.lst;
                        while (gnr != null) : (gnr = gnr.*.nxt) {
                            lnr = q.*.lst;
                            while (lnr != null) : (lnr = lnr.*.nxt) {
                                if (lnr.*.fnr == gnr.*.fnr) {
                                    s = gnr.*.nv.*.prv;
                                    s.*.bound = lnr.*.nv;
                                    break;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
pub fn store_var(arg_lst: [*c][*c]TrackVar,
arg_v: [*c]Prim, arg_tag: c_int,
arg_cid: c_int) callconv(.c) [*c]Lnrs
{
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var lst = arg_lst;
    _ = &lst;
    var v = arg_v;
    _ = &v;
    var tag = arg_tag;
    _ = &tag;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "store_var".*;
    };
    _ = &static_local___func__;
    var p: [*c]TrackVar = undefined;
    _ = &p;
    var n: [*c]TrackVar = undefined;
    _ = &n;
    var prv: [*c]TrackVar = null;
    _ = &prv;
    var q: [*c]Lnrs = null;
    _ = &q;
    var c: c_int = undefined;
    _ = &c;
    if (__builtin.expect(@as(c_long,
    @intFromBool(!((lst != null) and
    (v != null)))), @as(c_long, 0)) !=
    0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)),
        "cobra_links.c", 191, "lst && v");
    } else _ = @as(c_int, 0);
    do_lock(cid, 10);
    {
        p = lst.*;
        while (p != null) : ({
            prv = p;
            p = p.*.nxt;
        }) {
            if (!(p.*.t != null) or !(p.*.t.*.txt != null)) {
                continue;
            }
            c = strcmp(v.*.txt, p.*.t.*.txt);
            if ((c == @as(c_int, 0)) and (strcmp(p.*.t.*.fnm, v.*.fnm) == @as(c_int, 0))) {
                if (tag != 0) {
                    p.*.cnt |= tag;
                } else {
                    p.*.cnt += 1;
                }
                if (v.*.lnr != p.*.t.*.lnr) {
                    q = @ptrCast(@alignCast(hmalloc(@sizeOf(Lnrs), cid, 119)));
                    q.*.nxt = p.*.lst;
                    q.*.nv = v;
                    p.*.lst = q;
                }
                do_unlock(cid, 10);
                return q;
            }
            if (c < @as(c_int, 0)) {
                break;
            }
        }
    }
    n = @ptrCast(@alignCast(hmalloc(@sizeOf(TrackVar), cid, 120)));
    n.*.t = v;
    n.*.lst = @ptrCast(@alignCast(hmalloc(@sizeOf(Lnrs), cid, 120)));
    n.*.lst.*.nv = v;
    if (tag != 0) {
        n.*.cnt = tag;
    } else {
        n.*.cnt = 1;
    }
    if (prv != null) {
        n.*.nxt = prv.*.nxt;
        prv.*.nxt = n;
    } else {
        n.*.nxt = lst.*;
        lst.* = n;
    }
    do_unlock(cid, 10);
    return n.*.lst;
}
pub fn break_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
var __zibra_v9899_from: @TypeOf(arg_from) = undefined;
var __zibra_v9905_upto: @TypeOf(arg_upto) = undefined;
var __zibra_v9911_cid: @TypeOf(arg_cid) = undefined;
var __zibra_v9919_mycur: [*c]Prim = undefined;
var __zibra_v9927_b: [*c]Prim = undefined;
var __zibra_v9935_ptr: [*c]ThreadLocal_links = undefined;
var __zibra_pc: usize = 78;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
_ = printf("bad cnt: %d, good cnt %d\n", __zibra_v9935_ptr.*.bad_cnt, __zibra_v9935_ptr.*.good_cnt);
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
__zibra_pc =
if ((verbose != 0) and (__zibra_v9935_ptr.*.bad_cnt
!= 0)) 1 else 0; continue :__zibra_machine;
},
3 => {
_ = printf("cobra: internal error, nesting: n=%d\n", __zibra_v9935_ptr.*.n);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (__zibra_v9935_ptr.*.n != @as(c_int, 0)) 3 else 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (__zibra_v9919_mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(__zibra_v9919_mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        __zibra_v9919_mycur = tmp;
        break :blk tmp;
    }) != null) and (__zibra_v9919_mycur.*.seq
    <= __zibra_v9905_upto.*.seq)) 60
    else 4; continue :__zibra_machine;
},
6 => {
__zibra_v9919_mycur.*.bound = __zibra_v9935_ptr.*.breakdest;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_v9935_ptr.*.bad_cnt += 1;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v9935_ptr.*.good_cnt += 1;
__zibra_pc = 6; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if (__zibra_v9919_mycur.*.bound !=
__zibra_v9935_ptr.*.breakdest) 7
else 8; continue :__zibra_machine;
},
10 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v9919_mycur.*.bound)))
!= @as(?*anyopaque, null)) 9 else
6; continue :__zibra_machine;
},
11 => {
_ = printf("%s:%d: invalid break statement?\n",
__zibra_v9919_mycur.*.fnm, __zibra_v9919_mycur.*.lnr);
__zibra_pc = 5; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (verbose != 0) 11 else 5; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if (__zibra_v9935_ptr.*.breakdest.*.seq
!= __zibra_v9899_from.*.seq) 10 else
12; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.txt,
"break") == @as(c_int, 0)) 13 else
5; continue :__zibra_machine;
},
15 => {
__zibra_v9935_ptr.*.n += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
16 => {
__zibra_v9935_ptr.*.breakdest = __zibra_v9919_mycur.*.jmp.*.nxt;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v9935_ptr.*.remem[@bitCast(@as(isize,
@intCast(__zibra_v9935_ptr.*.n)))]
= __zibra_v9935_ptr.*.breakdest;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = 25; continue :__zibra_machine;

},
19 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.txt,
"do") == @as(c_int, 0)) 18 else 5;
continue :__zibra_machine;
},
20 => {
__zibra_pc = 41; continue :__zibra_machine;

},
21 => {
__zibra_pc =
if ((((strcmp(__zibra_v9919_mycur.*.txt,
"for") == @as(c_int, 0)) or (strcmp(__zibra_v9919_mycur.*.txt,
"while") == @as(c_int, 0))) or (strcmp(__zibra_v9919_mycur.*.txt,
"switch") == @as(c_int, 0))) or (strcmp(__zibra_v9919_mycur.*.txt,
"if") == @as(c_int, 0))) 20 else
19; continue :__zibra_machine;
},
22 => {
__zibra_pc =
if ((strcmp(__zibra_v9919_mycur.*.txt,
"{") == @as(c_int, 0)) and (__zibra_v9919_mycur.*.jmp
!= null)) 17 else 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.typ,
"cmnt") == @as(c_int, 0)) 24 else
22; continue :__zibra_machine;
},
24 => {
__zibra_v9919_mycur = __zibra_v9919_mycur.*.nxt;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v9919_mycur = __zibra_v9919_mycur.*.nxt;
__zibra_pc = 23; continue :__zibra_machine;
},
26 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.txt,
"do") == @as(c_int, 0)) 25 else 14;
continue :__zibra_machine;
},
27 => {
__zibra_v9935_ptr.*.n += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
28 => {
__zibra_v9935_ptr.*.breakdest = __zibra_v9919_mycur.*.jmp.*.nxt;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v9935_ptr.*.remem[@bitCast(@as(isize,
@intCast(__zibra_v9935_ptr.*.n)))]
= __zibra_v9935_ptr.*.breakdest;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_pc = 25; continue :__zibra_machine;

},
31 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.txt,
"do") == @as(c_int, 0)) 30 else 5;
continue :__zibra_machine;
},
32 => {
__zibra_pc = 41; continue :__zibra_machine;

},
33 => {
__zibra_pc =
if ((((strcmp(__zibra_v9919_mycur.*.txt,
"for") == @as(c_int, 0)) or (strcmp(__zibra_v9919_mycur.*.txt,
"while") == @as(c_int, 0))) or (strcmp(__zibra_v9919_mycur.*.txt,
"switch") == @as(c_int, 0))) or (strcmp(__zibra_v9919_mycur.*.txt,
"if") == @as(c_int, 0))) 32 else
31; continue :__zibra_machine;
},
34 => {
__zibra_pc =
if ((strcmp(__zibra_v9919_mycur.*.txt,
"{") == @as(c_int, 0)) and (__zibra_v9919_mycur.*.jmp
!= null)) 29 else 33; continue :__zibra_machine;
},
35 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.typ,
"cmnt") == @as(c_int, 0)) 36 else
34; continue :__zibra_machine;
},
36 => {
__zibra_v9919_mycur = __zibra_v9919_mycur.*.nxt;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v9919_mycur = __zibra_v9919_mycur.*.nxt;
__zibra_pc = 35; continue :__zibra_machine;
},
38 => {
__zibra_v9919_mycur = __zibra_v9919_mycur.*.jmp;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_pc =
if (!(strcmp(__zibra_v9919_mycur.*.txt,
"(") == @as(c_int, 0))) 40 else 38;
continue :__zibra_machine;
},
40 => {
__zibra_v9919_mycur = __zibra_v9919_mycur.*.nxt;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v9919_mycur = __zibra_v9919_mycur.*.nxt;
__zibra_pc = 39; continue :__zibra_machine;
},
42 => {
__zibra_pc =
if (((strcmp(__zibra_v9919_mycur.*.txt,
"for") == @as(c_int, 0)) or (strcmp(__zibra_v9919_mycur.*.txt,
"while") == @as(c_int, 0))) or (strcmp(__zibra_v9919_mycur.*.txt,
"switch") == @as(c_int, 0))) 41 else
26; continue :__zibra_machine;
},
43 => {
__zibra_pc =
if (strcmp(__zibra_v9927_b.*.txt,
";") == @as(c_int, 0)) 5 else 42;
continue :__zibra_machine;
},
44 => {
__zibra_v9927_b = __zibra_v9927_b.*.nxt;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_v9927_b = __zibra_v9927_b.*.jmp;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc =
if (strcmp(__zibra_v9927_b.*.txt,
"(") != @as(c_int, 0)) 47 else 45;
continue :__zibra_machine;
},
47 => {
__zibra_v9927_b = __zibra_v9927_b.*.nxt;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v9927_b = __zibra_v9919_mycur.*.nxt;
__zibra_pc = 46; continue :__zibra_machine;
},
49 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.txt,
"while") == @as(c_int, 0)) 48 else
42; continue :__zibra_machine;
},
50 => {
__zibra_pc =
if (!(strcmp(__zibra_v9919_mycur.*.typ,
"key") == @as(c_int, 0))) 5 else
49; continue :__zibra_machine;
},
51 => {
__zibra_v9935_ptr.*.remem[@as(c_int, 0)] = __zibra_v9935_ptr.*.breakdest;
__zibra_pc = 5; continue :__zibra_machine;
},
52 => {
__zibra_v9935_ptr.*.breakdest = __zibra_v9899_from;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v9935_ptr.*.n = 0;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_pc =
if (@as(c_int, __zibra_v9919_mycur.*.curly)
== @as(c_int, 0)) 53 else 5; continue
:__zibra_machine;
},
55 => {
__zibra_v9935_ptr.*.breakdest =
__zibra_v9935_ptr.*.remem[@bitCast(@as(isize,
@intCast(__zibra_v9935_ptr.*.n)))];
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v9935_ptr.*.n -= 1;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_v9935_ptr.*.breakdest = __zibra_v9899_from;
__zibra_pc = 54; continue :__zibra_machine;
},
58 => {
__zibra_pc = if (__zibra_v9935_ptr.*.n > @as(c_int, 0)) 56 else 57; continue :__zibra_machine;
},
59 => {
__zibra_pc =
if (__zibra_v9919_mycur.*.nxt ==
__zibra_v9935_ptr.*.breakdest) 58
else 54; continue :__zibra_machine;
},
60 => {
__zibra_pc =
if (strcmp(__zibra_v9919_mycur.*.txt,
"}") == @as(c_int, 0)) 59 else 50;
continue :__zibra_machine;
},
61 => {
__zibra_v9919_mycur = __zibra_v9899_from;
__zibra_pc = 5; continue :__zibra_machine;
},
62 => {
__zibra_v9935_ptr.*.good_cnt = 0;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v9935_ptr.*.bad_cnt = 0;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_v9935_ptr.*.remem[@as(c_int, 0)] = __zibra_v9899_from;
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v9935_ptr.*.breakdest = __zibra_v9899_from;
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
__zibra_v9935_ptr = &thr[@bitCast(@as(isize, @intCast(__zibra_v9911_cid)))];
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
_ = &__zibra_v9935_ptr;
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_v9935_ptr = undefined;
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
_ = &__zibra_v9927_b;
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_v9927_b = undefined;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
_ = &__zibra_v9919_mycur;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v9919_mycur = undefined;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
_ = &__zibra_v9911_cid;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v9911_cid = arg_cid;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
_ = &__zibra_v9905_upto;
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_v9905_upto = arg_upto;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
_ = &__zibra_v9899_from;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v9899_from = arg_from;
__zibra_pc = 77; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn goto_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var Goto: [*c]TrackVar = null;
    _ = &Goto;
    var Label: [*c]TrackVar = null;
    _ = &Label;
    var ln: [*c]Lnrs = undefined;
    _ = &ln;
    var ofnm: [*c]u8 = undefined;
    _ = &ofnm;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var q: [*c]Prim = undefined;
    _ = &q;
    var qq: [*c]Prim = undefined;
    _ = &qq;
    var fnr: c_int = 0;
    _ = &fnr;
    mycur = from;
    ofnm = mycur.*.fnm;
    while (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        mycur = tmp;
        break :blk tmp;
    }) != null) and (mycur.*.seq <= upto.*.seq)) {
        if (strcmp(mycur.*.fnm, ofnm) != @as(c_int, 0)) {
            connect_gotos(Goto, Label);
            Label = blk: {
                const tmp = @as([*c]TrackVar, null);
                Goto = tmp;
                break :blk tmp;
            };
            ofnm = mycur.*.fnm;
            fnr = 0;
        }
        if ((@as(c_int, mycur.*.curly)
        == @as(c_int, 0)) and (strcmp(mycur.*.txt,
        "{") == @as(c_int, 0))) {
            fnr += 1;
        }
        if (strcmp(mycur.*.txt, "goto") == @as(c_int, 0)) {
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            ln = store_var(&Goto, mycur, 0, cid);
            if (ln != null) {
                ln.*.fnr = fnr;
            }
        }
        if (strcmp(mycur.*.txt, ":") == @as(c_int, 0)) {
            q = mycur.*.prv;
            if (strcmp(q.*.typ, "ident") != @as(c_int, 0)) {
                continue;
            }
            qq = q;
            while (true) {
                q = q.*.prv;
                if (!(strcmp(q.*.typ, "cmnt") == @as(c_int, 0))) break;
            }
            if (@as(c_int, q.*.txt[@as(c_int, 1)]) == @as(c_int, '\x00')) {
                blk: {
                    switch (@as(c_int, q.*.txt[@as(c_int, 0)])) {
                        @as(c_int,
        ';'), @as(c_int, ':'), @as(c_int,
        '}'), @as(c_int, '{'), @as(c_int,
        ')') => {
                            ln = store_var(&Label, qq, 0, cid);
                            if (ln != null) {
                                ln.*.fnr = fnr;
                            }
                            break :blk;
                        },
                        else => {
                            break :blk;
                        },
                    }
                }
            }
            continue;
        }
    }
    connect_gotos(Goto, Label);
}
pub fn else_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim) callconv(.c) void {
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var q: [*c]Prim = undefined;
    _ = &q;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    mycur = from;
    while (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        mycur = tmp;
        break :blk tmp;
    }) != null) and (mycur.*.seq <= upto.*.seq)) {
        if (strcmp(mycur.*.txt, "if") == @as(c_int, 0)) {
            q = mycur;
            mycur = skip_cond(q);
            if (!(mycur != null)) {
                break;
            }
            while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
                mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            }
            if (strcmp(mycur.*.txt, "{") == @as(c_int, 0)) {
                mycur = mycur.*.jmp;
                mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            } else {
                mycur = skip_stmnt(mycur);
            }
            if (!(mycur != null)) {
                break;
            }
            if (strcmp(mycur.*.txt, "else") == @as(c_int, 0)) {
                q.*.bound = mycur.*.nxt;
            } else {
                q.*.bound = mycur;
            }
            mycur = q;
        } else if (strcmp(mycur.*.txt, "else") == @as(c_int, 0)) {
            q = mycur;
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            mycur = skip_stmnt(mycur);
            if (!(mycur != null)) {
                break;
            }
            q.*.bound = mycur;
            mycur = q;
        }
    }
}
pub fn switch_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim) callconv(.c) void {
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var q: [*c]Prim = undefined;
    _ = &q;
    var e: [*c]Prim = undefined;
    _ = &e;
    var lastcase: [*c]Prim = null;
    _ = &lastcase;
    var sawdefault: c_int = undefined;
    _ = &sawdefault;
    mycur = from;
    while (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        mycur = tmp;
        break :blk tmp;
    }) != null) and (mycur.*.seq <= upto.*.seq)) {
        if (!(strcmp(mycur.*.txt, "switch") == @as(c_int, 0))) {
            continue;
        }
        q = mycur;
        mycur = skip_cond(q);
        if (!(mycur != null) or !(strcmp(mycur.*.txt, "{") == @as(c_int, 0))) {
            continue;
        }
        e = mycur.*.jmp;
        if (!(e != null)) {
            continue;
        }
        lastcase = null;
        sawdefault = 0;
        while (mycur.*.seq < e.*.seq) {
            if (@as(c_int, mycur.*.curly) == (@as(c_int, e.*.curly) + @as(c_int, 1))) {
                if ((strcmp(mycur.*.txt,
        "case") == @as(c_int, 0)) or (strcmp(mycur.*.txt,
        "default") == @as(c_int, 0))) {
                    if (strcmp(mycur.*.txt, "default") == @as(c_int, 0)) {
                        sawdefault = 1;
                    }
                    if (empty_case_stmnt(mycur) != 0) {
                        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
                        continue;
                    }
                    if (lastcase != null) {
                        lastcase.*.bound = mycur;
                    }
                    lastcase = mycur;
                }
                if (strcmp(mycur.*.txt, "break") == @as(c_int, 0)) {
                    mycur.*.bound = e.*.nxt;
                }
            }
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
        }
        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
        while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
        }
        if (lastcase != null) {
            lastcase.*.bound = mycur;
        }
        if (!(sawdefault != 0)) {
            q.*.bound = mycur;
        }
        mycur = q;
    }
}
pub fn goto_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    goto_links_range(from, upto, i.*);
    return null;
}
pub fn else_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    else_links_range(from, upto);
    return null;
}
pub fn break_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    break_links_range(from, upto, i.*);
    return null;
}
pub fn switch_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    switch_links_range(from, upto);
    return null;
}
pub fn goto_links() callconv(.c) void {
    if (seen_goto_links != 0) {
        return;
    }
    seen_goto_links = 1;
    run_threads(goto_links_run);
}
pub fn else_links() callconv(.c) void {
    if (seen_else_links > @as(c_int, 0)) {
        return;
    }
    seen_else_links = 1;
    run_threads(else_links_run);
}
pub fn switch_links() callconv(.c) void {
    if (seen_switch_links > @as(c_int, 0)) {
        return;
    }
    seen_switch_links = 1;
    run_threads(switch_links_run);
}
pub fn break_links() callconv(.c) void {
    const static_local_lastN = struct {
        var lastN: c_int = 0;
    };
    _ = &static_local_lastN;
    if (seen_break_links != 0) {
        return;
    }
    seen_break_links = 1;
    if ((static_local_lastN.lastN < Ncore) or !(thr != null)) {
        thr =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf(ThreadLocal_links), 68)));
        static_local_lastN.lastN = Ncore;
    } else {
        _ =
        __memset_chk(@ptrCast(@alignCast(thr)),
        0, @as(c_ulong, @bitCast(@as(c_long,
        Ncore))) *% @sizeOf(ThreadLocal_links),
        __zibra_object_size(thr, 0));
    }
    run_threads(break_links_run);
}
pub const V_ref = struct_V_ref;
pub const struct_V_ref = extern struct {
    nm: [*c]Prim,
    loc: [*c]Prim,
    nxt: [*c]V_ref,
    pub const v_recycle = __root.v_recycle;
    pub const recycle = __root.v_recycle;
};
pub var counts: [4]c_int = @import("std").mem.zeroes([4]c_int);
pub var ref_free: [*c]V_ref = null;
pub var scope: [*c][*c][*c]V_ref = null;
pub var params: [*c]V_ref = null;
pub fn likely_decl(arg_x: [*c]Prim) callconv(.c) c_int {
    var x = arg_x;
    _ = &x;
    if ((x != null) and ((@as(c_int,
    x.*.txt[@as(c_int, 0)]) == @as(c_int,
    ',')) or (@as(c_int, x.*.txt[@as(c_int,
    0)]) == @as(c_int, '=')))) {
        return 0;
    }
    while ((x != null) and (@as(c_int, x.*.txt[@as(c_int, 0)]) != @as(c_int, ';'))) {
        if (((strcmp(x.*.typ, "type")
        == @as(c_int, 0)) or (@as(c_int,
        x.*.txt[@as(c_int, 0)]) == @as(c_int,
        '.'))) or (@as(c_int, x.*.txt[@as(c_int,
        0)]) == @as(c_int, '{'))) {
            return 0;
        }
        if (strcmp(x.*.txt, "=") == @as(c_int, 0)) {
            break;
        }
        x = x.*.nxt;
    }
    return 1;
}
pub fn is_it_static(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    if (@as(c_int, p.*.round) == @as(c_int, 0)) {
        while (((p != null) and (@as(c_int,
        p.*.txt[@as(c_int, 0)]) != @as(c_int,
        ';'))) and (@as(c_int, p.*.curly)
        == @as(c_int, 0))) {
            if (strcmp(p.*.txt, "static") == @as(c_int, 0)) {
                return 1;
            }
            p = p.*.prv;
        }
    }
    return 0;
}
pub fn find_in_list(arg_v: [*c]Prim,
arg_lst: [*c]V_ref, arg_s: [*c]u8,
arg_n: c_int) callconv(.c) c_int
{
    var v = arg_v;
    _ = &v;
    var lst = arg_lst;
    _ = &lst;
    var s = arg_s;
    _ = &s;
    var n = arg_n;
    _ = &n;
    var d: [*c]V_ref = undefined;
    _ = &d;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    {
        d = lst;
        while (d != null) : (d = d.*.nxt) {
            if (strcmp(v.*.txt, d.*.nm.*.txt) == @as(c_int, 0)) {
                if ((strcmp(v.*.fnm,
        d.*.loc.*.fnm) != @as(c_int, 0))
        and (is_it_static(d.*.loc) != 0))
        {
                    if (false) {
                        _ = fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level " ++
        "%d) as %s\n", v.*.fnm, v.*.lnr,
        v.*.txt, s, d.*.loc.*.fnm, d.*.loc.*.lnr,
        n, d.*.loc.*.txt);
                    }
                    continue;
                }
                if (v != d.*.nm) {
                    if (verbose != 0) {
                        _ =
        fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level %d) as %s",
        v.*.fnm, v.*.lnr, v.*.txt, s, d.*.loc.*.fnm,
        d.*.loc.*.lnr, n, d.*.loc.*.txt);
                        if (strcmp(v.*.fnm, d.*.loc.*.fnm) != @as(c_int, 0)) {
                            _ = fprintf(fd, "  (extern)");
                        }
                        _ = fprintf(fd, "\n");
                    }
                }
                v.*.bound = d.*.loc;
                return 1;
            }
        }
    }
    return 0;
}
pub fn v_recycle(arg_p: [*c]V_ref) callconv(.c) [*c]V_ref {
    var p = arg_p;
    _ = &p;
    var q: [*c]V_ref = undefined;
    _ = &q;
    if (!(p != null)) {
        return null;
    }
    {
        q = p;
        while (q != null) : (q = q.*.nxt) {
            q.*.nm = null;
            q.*.loc = null;
            if (!(q.*.nxt != null)) {
                q.*.nxt = ref_free;
                break;
            }
        }
    }
    ref_free = p;
    return null;
}
pub fn v_new(arg_v: [*c]Prim, arg_n: [*c]Prim) callconv(.c) [*c]V_ref {
    var v = arg_v;
    _ = &v;
    var n = arg_n;
    _ = &n;
    var p: [*c]V_ref = undefined;
    _ = &p;
    if (ref_free != null) {
        p = ref_free;
        ref_free = p.*.nxt;
        p.*.nxt = null;
    } else {
        p = @ptrCast(@alignCast(emalloc(@sizeOf(V_ref), 159)));
    }
    p.*.nm = v;
    p.*.loc = n;
    return blk: { const __zibra_post = p;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn all_uppercase(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var s: [*c]u8 = p.*.txt;
    _ = &s;
    var n: c_int = undefined;
    _ = &n;
    n = @bitCast(@as(c_uint, @truncate(strlen(s))));
    if (((n > @as(c_int, 2)) and
    (@as(c_int, s[@bitCast(@as(isize,
    @intCast(n - @as(c_int, 1))))]) ==
    @as(c_int, 'h'))) and (@as(c_int,
    s[@bitCast(@as(isize, @intCast(n
    - @as(c_int, 2))))]) == @as(c_int,
    '.'))) {
        return 1;
    }
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        if (islower((blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*) != 0) {
            return 0;
        }
    }
    return 1;
}
pub fn add_scope(arg_q: [*c]Prim,
arg_p: [*c]Prim, arg_level: c_int,
arg_who: c_int) callconv(.c) void
{
    var q = arg_q;
    _ = &q;
    var p = arg_p;
    _ = &p;
    var level = arg_level;
    _ = &level;
    var who = arg_who;
    _ = &who;
    var y: [*c]V_ref = undefined;
    _ = &y;
    var h: uint = undefined;
    _ = &h;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    if (all_uppercase(q) != 0) {
        return;
    }
    if ((level == @as(c_int, 0)) and (@as(c_int, p.*.round) == @as(c_int, 1))) {
        y = v_new(q, p);
        y.*.nxt = params;
        params = y;
        if (verbose != 0) {
            _ = fprintf(fd, "+Param '%s' '%s' (%d)\n", q.*.txt, p.*.txt, who);
        }
    } else if (@as(c_int, p.*.round) == @as(c_int, 0)) {
        y = v_new(q, p);
        h = hasher(q.*.txt) & @as(uint, @bitCast(@as(c_int, @as(c_int, 512) - @as(c_int, 1))));
        y.*.nxt = scope[@bitCast(@as(isize, @intCast(level)))][h];
        scope[@bitCast(@as(isize, @intCast(level)))][h] = y;
        if (verbose != 0) {
            _ =
        fprintf(fd, "%s:%d: +Scope[%d] '%s' '%s' (%d::%d %d::%d::%d)\n",
        q.*.fnm, q.*.lnr, level, q.*.txt,
        p.*.txt, p.*.curly, q.*.curly, p.*.round,
        q.*.round, who);
        }
    }
    if ((((q.*.bound != null) and
    (strcmp(q.*.bound.*.txt, "unsigned")
    != @as(c_int, 0))) and (strcmp(q.*.bound.*.txt,
    "signed") != @as(c_int, 0))) and
    (strcmp(q.*.bound.*.txt, p.*.txt)
    != @as(c_int, 0))) {
        if ((strcmp(p.*.typ, "type")
        != @as(c_int, 0)) and (strcmp(q.*.bound.*.typ,
        "void") != @as(c_int, 0))) {
            return;
        }
        if (verbose != 0) {
            _ = fprintf(fd, "%s:%d: bound on '%s' reassigned from " ++
        "'%s' (%s) to '%s' (%s)\n",
        q.*.fnm, q.*.lnr, q.*.txt, q.*.bound.*.txt,
        q.*.bound.*.typ, p.*.txt, p.*.typ);
        }
    }
    q.*.bound = p;
}
pub fn possible_typedef(arg_p: [*c]Prim, arg_level: c_int) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var level = arg_level;
    _ = &level;
    var q: [*c]Prim = p;
    _ = &q;
    if ((p.*.prv != null) and ((@as(c_int,
    p.*.prv.*.txt[@as(c_int, 0)]) ==
    @as(c_int, '*')) or (@as(c_int, p.*.prv.*.txt
    [@as(c_int, 0)]) == @as(c_int, ','))))
    {
        return;
    }
    if ((p.*.nxt != null) and ((((@as(c_int,
    p.*.nxt.*.txt[@as(c_int, 0)]) ==
    @as(c_int, ',')) or (@as(c_int, p.*.nxt.*.txt
    [@as(c_int, 0)]) == @as(c_int, '(')))
    or (@as(c_int, p.*.nxt.*.txt[@as(c_int,
    0)]) == @as(c_int, ')'))) or (@as(c_int,
    p.*.nxt.*.txt[@as(c_int, 1)]) ==
    @as(c_int, '=')))) {
        return;
    }
    {
        q = q.*.nxt;
        while (q != null) : (q = q.*.nxt) {
            if ((@as(c_int, q.*.txt
        [@as(c_int, 0)]) == @as(c_int, '*'))
        or (@as(c_int, q.*.txt[@as(c_int,
        0)]) == @as(c_int, ','))) {
                continue;
            }
            if ((@as(c_int, q.*.txt
        [@as(c_int, 0)]) == @as(c_int, ';'))
        or (strcmp(q.*.typ, "ident") != @as(c_int,
        0))) {
                break;
            }
            if (false) {
                _ =
        printf("%s:%d: ident '%s' is likely of type '%s'\n",
        p.*.fnm, p.*.lnr, q.*.txt, p.*.txt);
            }
            add_scope(q, p, level, 1);
            break;
        }
    }
}
pub fn find_decl(arg_p: [*c]Prim, arg_level: c_int) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var level = arg_level;
    _ = &level;
    var x: [*c]Prim = undefined;
    _ = &x;
    var h: uint = undefined;
    _ = &h;
    var n: c_int = undefined;
    _ = &n;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &fd;
    if ((false and (p.*.prv != null)) and (strcmp(p.*.prv.*.typ, "type") != 0)) {
        p.*.bound = p.*.prv;
        return 1;
    }
    x = p.*.nxt;
    if ((@as(c_int, x.*.txt[@as(c_int,
    0)]) == @as(c_int, '(')) or (@as(c_int,
    x.*.txt[@as(c_int, 0)]) == @as(c_int,
    ':'))) {
        return 1;
    }
    x = p.*.prv;
    if (x != null) if (((@as(c_int,
    x.*.txt[@as(c_int, 0)]) == @as(c_int,
    '.')) or (strcmp(x.*.txt, "goto")
    == @as(c_int, 0))) or (strcmp(x.*.txt,
    "->") == @as(c_int, 0))) {
        return 1;
    };
    if (((@as(c_int, p.*.round) >
    @as(c_int, 0)) and (p.*.prv != null))
    and (strcmp(p.*.prv.*.typ, "type")
    == @as(c_int, 0))) {
        return 1;
    }
    if (find_in_list(p, params, @as([*c]u8, @constCast("param ")), level) != 0) {
        counts[@as(c_int, 2)] += 1;
        return 1;
    }
    {
        n = level;
        while (n >= @as(c_int, 0)) : (n -= 1) {
            h = hasher(p.*.txt) & @as(uint, @bitCast(@as(c_int, @as(c_int, 512) - @as(c_int, 1))));
            if (find_in_list(p, scope
        [@bitCast(@as(isize, @intCast(n)))]
        [h], @as([*c]u8, @constCast("")),
        level) != 0) {
                if (n > @as(c_int, 0)) {
                    counts[@as(c_int, 0)] += 1;
                } else {
                    counts[@as(c_int, 1)] += 1;
                }
                return 1;
            }
        }
    }
    if (((((!(p.*.bound != null)
    and (strcmp(p.*.txt, "stdin") !=
    @as(c_int, 0))) and (strcmp(p.*.txt,
    "stdout") != @as(c_int, 0))) and
    (strcmp(p.*.txt, "stderr") != @as(c_int,
    0))) and (strstr(p.*.txt, "_t") ==
    @as([*c]u8, @ptrFromInt(@as(usize,
    @intCast(@as(c_int, 0))))))) and
    !(all_uppercase(p) != 0)) {
        n = @bitCast(@as(c_uint, @truncate(strlen(p.*.txt))));
        if ((n > @as(c_int, 2)) and
        (strcmp(&p.*.txt[@bitCast(@as(isize,
        @intCast(n - @as(c_int, 2))))], "_t")
        == @as(c_int, 0))) {
            return 0;
        }
        if (verbose != 0) {
            _ = fprintf(fd, "%s:%d: '%s'\t, declaration not found " ++
        "(level %d::%d)\n", p.*.fnm, p.*.lnr, p.*.txt, level, p.*.curly);
        }
        counts[@as(c_int, 3)] += 1;
    }
    return 0;
}
pub fn not_prototype(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    if (@as(c_int, p.*.round) == @as(c_int, 0)) {
        return 1;
    }
    while ((p != null) and (@as(c_int, p.*.round) > @as(c_int, 0))) {
        p = p.*.nxt;
    }
    if (((p != null) and (p.*.nxt
    != null)) and (@as(c_int, p.*.nxt.*.txt
    [@as(c_int, 0)]) == @as(c_int, ';')))
    {
        return 0;
    }
    return 1;
}
pub export fn hasher(arg_s: [*c]const u8) uint {
    var s = arg_s;
    _ = &s;
    var len: c_int = @bitCast(@as(c_uint, @truncate(strlen(s))));
    _ = &len;
    var h: u32 = @bitCast(@as(c_int, len));
    _ = &h;
    var tmp: u32 = undefined;
    _ = &tmp;
    var rem: c_int = undefined;
    _ = &rem;
    rem = len & @as(c_int, 3);
    len >>= @intCast(@as(c_int, 2));
    while (len > @as(c_int, 0)) : (len -= 1) {
        h +%= (@as(u32, @as([*c]const
        u8, @ptrCast(@alignCast(s)))[@as(c_int,
        1)]) << @intCast(@as(u32, 8))) +%
        @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))
        [@as(c_int, 0)]);
        tmp =
        (((@as(u32, @as([*c]const u8, @ptrCast(@alignCast(s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 2))))))))[@as(c_int,
        1)]) << @intCast(@as(u32, 8))) +%
        @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 2))))))))[@as(c_int,
        0)])) << @intCast(@as(u32, 11)))
        ^ h;
        h = (h << @intCast(@as(u32, 16))) ^ tmp;
        s += @as(c_ulong, 2) *% @sizeOf(u16);
        h +%= h >> @intCast(@as(u32, 11));
    }
    blk: {
        switch (rem) {
            @as(c_int, 3) => {
                h +%= (@as(u32, @as(
        [*c]const u8, @ptrCast(@alignCast(s)))
        [@as(c_int, 1)]) << @intCast(@as(u32,
        8))) +% @as(u32, @as([*c]const u8,
        @ptrCast(@alignCast(s)))[@as(c_int,
        0)]);
                h ^= h << @intCast(@as(u32, 16));
                h ^= @bitCast(@as(c_int,
        @as(c_int, @as(i8, @bitCast(s[@sizeOf(u16)])))
        << @intCast(@as(c_int, 18))));
                h +%= h >> @intCast(@as(u32, 11));
                break :blk;
            },
            @as(c_int, 2) => {
                h +%= (@as(u32, @as(
        [*c]const u8, @ptrCast(@alignCast(s)))
        [@as(c_int, 1)]) << @intCast(@as(u32,
        8))) +% @as(u32, @as([*c]const u8,
        @ptrCast(@alignCast(s)))[@as(c_int,
        0)]);
                h ^= h << @intCast(@as(u32, 11));
                h +%= h >> @intCast(@as(u32, 17));
                break :blk;
            },
            @as(c_int, 1) => {
                h +%= @bitCast(@as(c_int, @as(c_int, @as(i8, @bitCast(s.*)))));
                h ^= h << @intCast(@as(u32, 10));
                h +%= h >> @intCast(@as(u32, 1));
                break :blk;
            },
            else => {},
        }
    }
    h ^= h << @intCast(@as(u32, 3));
    h +%= h >> @intCast(@as(u32, 5));
    h ^= h << @intCast(@as(u32, 4));
    h +%= h >> @intCast(@as(u32, 17));
    h ^= h << @intCast(@as(u32, 25));
    h +%= h >> @intCast(@as(u32, 6));
    return h;
}
pub export fn var_links(arg_unused1: [*c]u8, arg_unused2: [*c]u8) void {
var __zibra_v14517_unused1: @TypeOf(arg_unused1) = undefined;
var __zibra_v14523_unused2: @TypeOf(arg_unused2) = undefined;
var __zibra_v14530_h: c_int = undefined;
var __zibra_v14537_level: c_int = undefined;
var __zibra_v14545_x: [*c]Prim = undefined;
var __zibra_pc: usize = 79;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
stop_timer(0, 1, "V2");
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
seen_symbols = 1;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
_ = printf("symbols: linked %d params, %d locals, " ++
"%d globals, %d unknown\n", counts
[@as(c_int, 2)], counts[@as(c_int,
0)], counts[@as(c_int, 1)], counts
[@as(c_int, 3)]);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (!(no_match != 0)) 3 else 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (cur != null) 54 else 4; continue :__zibra_machine;
},
6 => {
cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
possible_typedef(cur, __zibra_v14537_level);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (!(find_decl(cur, __zibra_v14537_level) != 0)) 7 else 6; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (strcmp(cur.*.typ, "ident") == @as(c_int, 0)) 8 else 6; continue :__zibra_machine;
},
10 => {
__zibra_pc =
if ((cur != null) and (@as(c_int,
cur.*.txt[@as(c_int, 0)]) != @as(c_int,
';'))) 26 else 6; continue :__zibra_machine;
},
11 => {
cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
add_scope(cur, __zibra_v14545_x, __zibra_v14537_level, 3);
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if (((((cur != null) and (strcmp(cur.*.typ,
"ident") == @as(c_int, 0))) and (cur.*.nxt
!= null)) and (@as(c_int, cur.*.nxt.*.txt
[@as(c_int, 0)]) != @as(c_int, '(')))
and (not_prototype(cur) != 0)) 12
else 11; continue :__zibra_machine;
},
14 => {
__zibra_pc = 27; continue :__zibra_machine;

},
15 => {
__zibra_pc = if (cur.*.seq != __zibra_v14545_x.*.seq) 14 else 13; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (strcmp(cur.*.typ, "type") == @as(c_int, 0)) 15 else 13; continue :__zibra_machine;
},
17 => {
__zibra_pc =
if (@as(c_int, cur.*.txt[@as(c_int,
0)]) == @as(c_int, ';')) 10 else
16; continue :__zibra_machine;
},
18 => {
__zibra_pc =
if (((cur != null) and (@as(c_int,
cur.*.txt[@as(c_int, 0)]) != @as(c_int,
','))) and (@as(c_int, cur.*.txt[@as(c_int,
0)]) != @as(c_int, ';'))) 24 else
17; continue :__zibra_machine;
},
19 => {
cur = cur.*.nxt;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v14537_level = @as(c_int, cur.*.curly) + @as(c_int, 1);
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v14537_level = cur.*.curly;
__zibra_pc = 19; continue :__zibra_machine;
},
22 => {
__zibra_pc = switch (@as(c_int, cur.*.txt[@as(c_int, 0)])) {
@as(c_int, '{') => 20,
@as(c_int, '}') => 21,
else => 19,
}; continue :__zibra_machine;
},
23 => {
_ = find_decl(cur, __zibra_v14537_level);
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc = if (strcmp(cur.*.typ, "ident") == @as(c_int, 0)) 23 else 22; continue :__zibra_machine;
},
25 => {
cur = cur.*.nxt;
__zibra_pc = 18; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (strcmp(cur.*.txt, "=") == @as(c_int, 0)) 25 else 16; continue :__zibra_machine;
},
27 => {
__zibra_v14545_x = cur;
__zibra_pc = 10; continue :__zibra_machine;
},
28 => {
__zibra_pc =
if ((@as(c_int, cur.*.round) == @as(c_int,
0)) and (likely_decl(cur.*.nxt) !=
0)) 27 else 9; continue :__zibra_machine;
},
29 => {
__zibra_pc =
if (((__zibra_v14545_x != null) and
(@as(c_int, __zibra_v14545_x.*.round)
>= @as(c_int, 1))) and (@as(c_int,
__zibra_v14545_x.*.txt[@as(c_int,
0)]) != @as(c_int, ','))) 32 else
6; continue :__zibra_machine;
},
30 => {
__zibra_v14545_x = __zibra_v14545_x.*.nxt;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
add_scope(__zibra_v14545_x, cur, __zibra_v14537_level, 2);
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc =
if (strcmp(__zibra_v14545_x.*.typ,
"ident") == @as(c_int, 0)) 31 else
30; continue :__zibra_machine;
},
33 => {
__zibra_v14545_x = cur;
__zibra_pc = 29; continue :__zibra_machine;
},
34 => {
__zibra_pc =
if ((cur.*.nxt != null) and ((@as(c_int,
cur.*.nxt.*.txt[@as(c_int, 0)]) ==
@as(c_int, ',')) or (@as(c_int, cur.*.nxt.*.txt
[@as(c_int, 0)]) == @as(c_int, '='))))
6 else 33; continue :__zibra_machine;
},
35 => {
__zibra_pc =
if ((@as(c_int, cur.*.round) == @as(c_int,
1)) and (@as(c_int, cur.*.curly)
== @as(c_int, 0))) 34 else 28; continue
:__zibra_machine;
},
36 => {
cur = cur.*.nxt;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc =
if ((strcmp(cur.*.typ, "modifier")
== @as(c_int, 0)) and (strcmp(cur.*.nxt.*.typ,
"type") == @as(c_int, 0))) 36 else
35; continue :__zibra_machine;
},
38 => {
__zibra_pc =
if (((strcmp(cur.*.typ, "type") ==
@as(c_int, 0)) or (strcmp(cur.*.typ,
"modifier") == @as(c_int, 0))) and
(@as(c_int, cur.*.bracket) == @as(c_int,
0))) 37 else 9; continue :__zibra_machine;
},
39 => {
__zibra_pc = if (__zibra_v14530_h < @as(c_int, 512)) 41 else 6; continue :__zibra_machine;
},
40 => {
__zibra_v14530_h += 1;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
scope[@bitCast(@as(isize, @intCast(__zibra_v14537_level)))]
[@bitCast(@as(isize, @intCast(__zibra_v14530_h)))]
= v_recycle(scope[@bitCast(@as(isize,
@intCast(__zibra_v14537_level)))][@bitCast(@as(isize,
@intCast(__zibra_v14530_h)))]);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v14530_h = 0;
__zibra_pc = 39; continue :__zibra_machine;
},
43 => {
return;
},
44 => {
stop_timer(0, 0, "V1");
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
_ = fprintf(__stderrp, "%s:%d: error: scope to deeply nested (max %d)\n",
cur.*.fnm, cur.*.lnr, @as(c_int,
128));
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc = if (__zibra_v14537_level >= @as(c_int, 128)) 45 else 42; continue :__zibra_machine;
},
47 => {
__zibra_v14537_level = @as(c_int, cur.*.curly) + @as(c_int, 1);
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
params = v_recycle(params);
__zibra_pc = 6; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (__zibra_v14537_level == @as(c_int, 0)) 48 else 6; continue :__zibra_machine;
},
50 => {
__zibra_v14537_level = 0;
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
_ = fprintf(__stdoutp, "%s:%d: error: bad nesting\n", cur.*.fnm, cur.*.lnr);
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_pc = if (__zibra_v14537_level < @as(c_int, 0)) 51 else 49; continue :__zibra_machine;
},
53 => {
__zibra_v14537_level = cur.*.curly;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_pc = switch (@as(c_int, cur.*.txt[@as(c_int, 0)])) {
@as(c_int, '{') => 47,
@as(c_int, '}') => 53,
else => 38,
}; continue :__zibra_machine;
},
55 => {
cur = prim;
__zibra_pc = 5; continue :__zibra_machine;
},
56 => {
_ = __memset_chk(@ptrCast(@alignCast(@as(
[*c]c_int, @ptrCast(@alignCast(&counts))))),
0, @sizeOf(@TypeOf(counts)), __zibra_object_size(&counts,
0));
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_pc = if (__zibra_v14530_h < @as(c_int, 128)) 59 else 56; continue :__zibra_machine;
},
58 => {
__zibra_v14530_h += 1;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
scope[@bitCast(@as(isize, @intCast(__zibra_v14530_h)))]
= @ptrCast(@alignCast(emalloc(@sizeOf(
[*c]V_ref) *% @as(c_ulong, 512),
116)));
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v14530_h = 0;
__zibra_pc = 57; continue :__zibra_machine;
},
61 => {
scope = @ptrCast(@alignCast(emalloc(@sizeOf([*c][*c]V_ref) *% @as(c_ulong, 128), 115)));
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_pc = if (__zibra_v14530_h < @as(c_int, 128)) 64 else 56; continue :__zibra_machine;
},
63 => {
__zibra_v14530_h += 1;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
_ = __memset_chk(@ptrCast(@alignCast(scope
[@bitCast(@as(isize, @intCast(__zibra_v14530_h)))])),
0, @sizeOf([*c]V_ref) *% @as(c_ulong,
512), __zibra_object_size(scope[@bitCast(@as(isize,
@intCast(__zibra_v14530_h)))], 0));
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v14530_h = 0;
__zibra_pc = 62; continue :__zibra_machine;
},
66 => {
__zibra_pc = if (!(scope != null)) 61 else 65; continue :__zibra_machine;
},
67 => {
__zibra_pc = 4; continue :__zibra_machine;

},
68 => {
__zibra_pc = if (seen_symbols != 0) 67 else 66; continue :__zibra_machine;
},
69 => {
start_timer(0);
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
_ = &__zibra_v14545_x;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_v14545_x = undefined;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
_ = &__zibra_v14537_level;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v14537_level = 0;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
_ = &__zibra_v14530_h;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v14530_h = undefined;
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
_ = &__zibra_v14523_unused2;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v14523_unused2 = arg_unused2;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = &__zibra_v14517_unused1;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v14517_unused1 = arg_unused1;
__zibra_pc = 78; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn clear_seen() void {
    seen_goto_links = 0;
    seen_else_links = 0;
    seen_switch_links = 0;
    seen_break_links = 0;
    seen_symbols = 0;
    counts[@as(c_int, 2)] = 0;
    counts[@as(c_int, 0)] = 0;
    counts[@as(c_int, 1)] = 0;
    counts[@as(c_int, 3)] = 0;
}
pub export fn set_links() void {
    goto_links();
    else_links();
    switch_links();
    break_links();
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
