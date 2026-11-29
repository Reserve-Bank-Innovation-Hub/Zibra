const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __zibra_goto([*c]const u8) void;
pub extern fn __zibra_label([*c]const u8) void;
pub extern fn __strncpy_chk([*c]u8, [*c]const u8, c_ulong, c_ulong) [*c]u8;
pub extern fn __zibra_object_size(?*const anyopaque, c_int) c_ulong;
pub extern fn __strcpy_chk([*c]u8, [*c]const u8, c_ulong) [*c]u8;
pub extern fn __snprintf_chk([*c]u8, c_ulong, c_int, c_ulong, [*c]const u8, ...) c_int;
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
pub extern fn fread(noalias __ptr: ?*anyopaque, __size: usize, __nitems: usize, noalias __stream: [*c]FILE) usize;
pub extern fn freopen(noalias [*c]const u8, noalias [*c]const u8, noalias [*c]FILE) [*c]FILE;
pub extern fn fscanf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn fseek([*c]FILE, c_long, c_int) c_int;
pub extern fn fsetpos([*c]FILE, [*c]const fpos_t) c_int;
pub extern fn ftell([*c]FILE) c_long;
pub extern fn fwrite(noalias __ptr: ?*const anyopaque, __size: usize, __nitems: usize, noalias __stream: [*c]FILE) usize;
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
    }) >= @as(c_int, 0)) or ((_p.*._w >= _p.*._lbfsize) and (@as(c_int, @as(u8, @bitCast(@as(i8, @truncate(_c))))) != @as(c_int, '\n')))) return blk: {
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
pub extern fn snprintf(noalias __str: [*c]u8, __size: usize, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vfscanf(noalias __stream: [*c]FILE, noalias __format: [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vscanf(noalias __format: [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsnprintf(noalias __str: [*c]u8, __size: usize, noalias __format: [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsscanf(noalias __str: [*c]const u8, noalias __format: [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn dprintf(c_int, noalias [*c]const u8, ...) c_int;
pub extern fn vdprintf(c_int, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn getdelim(noalias __linep: [*c][*c]u8, noalias __linecapp: [*c]usize, __delimiter: c_int, noalias __stream: [*c]FILE) isize;
pub extern fn getline(noalias __linep: [*c][*c]u8, noalias __linecapp: [*c]usize, noalias __stream: [*c]FILE) isize;
pub extern fn fmemopen(noalias __buf: ?*anyopaque, __size: usize, noalias __mode: [*c]const u8) [*c]FILE;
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
pub extern fn funopen(?*const anyopaque, ?*const fn (?*anyopaque, [*c]u8, __n: c_int) callconv(.c) c_int, ?*const fn (?*anyopaque, [*c]const u8, __n: c_int) callconv(.c) c_int, ?*const fn (?*anyopaque, fpos_t, c_int) callconv(.c) fpos_t, ?*const fn (?*anyopaque) callconv(.c) c_int) [*c]FILE;
pub extern fn __vsnprintf_chk(noalias [*c]u8, __maxlen: usize, c_int, usize, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn __sprintf_chk(noalias [*c]u8, c_int, usize, noalias [*c]const u8, ...) c_int;
pub extern fn __vsprintf_chk(noalias [*c]u8, c_int, usize, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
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
// intermediate/targets/x86_64-macos/src/cobra_eval.c:310:20: warning: struct demoted to opaque type - has bitfield
pub const struct___darwin_fp_control = opaque {};
pub const __darwin_fp_control_t = struct___darwin_fp_control;
// intermediate/targets/x86_64-macos/src/cobra_eval.c:325:20: warning: struct demoted to opaque type - has bitfield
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
// intermediate/targets/x86_64-macos/src/cobra_eval.c:365:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_float_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:400:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_avx_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:444:29: warning: struct demoted to opaque type - has opaque field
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
// intermediate/targets/x86_64-macos/src/cobra_eval.c:531:13: warning: struct demoted to opaque type - has bitfield
pub const struct___last_branch_record = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:540:13: warning: struct demoted to opaque type - has bitfield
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
// intermediate/targets/x86_64-macos/src/cobra_eval.c:584:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_float_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:627:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_avx_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:687:29: warning: struct demoted to opaque type - has opaque field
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
// intermediate/targets/x86_64-macos/src/cobra_eval.c:810:35: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:816:33: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:822:36: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:828:36: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:834:36: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:840:34: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:846:34: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:852:37: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:858:37: warning: struct demoted to opaque type - has opaque field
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
pub extern fn signal(c_int, ?*const fn (c_int) callconv(.c) void) ?*const fn (c_int) callconv(.c) void;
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
pub fn _OSSwapInt16(arg__data: __uint16_t) callconv(.c) __uint16_t {
    var _data = arg__data;
    _ = &_data;
    return @bitCast(@as(c_short, @truncate((@as(c_int, _data) << @intCast(@as(c_int, 8))) | (@as(c_int, _data) >> @intCast(@as(c_int, 8))))));
}
pub fn _OSSwapInt32(arg__data: __uint32_t) callconv(.c) __uint32_t {
    var _data = arg__data;
    _ = &_data;
    return @byteSwap(@as(__uint32_t, _data));
}
pub fn _OSSwapInt64(arg__data: __uint64_t) callconv(.c) __uint64_t {
    var _data = arg__data;
    _ = &_data;
    return @byteSwap(@as(c_ulong, @truncate(_data)));
}
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1238:16: warning: struct demoted to opaque type - has bitfield
const struct_unnamed_2 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1242:4: warning: union demoted to opaque type - has opaque field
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
pub extern fn malloc_type_realloc(ptr: ?*anyopaque, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_valloc(size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_aligned_alloc(alignment: usize, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_posix_memalign(memptr: [*c]?*anyopaque, alignment: usize, size: usize, type_id: malloc_type_id_t) c_int;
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
pub extern fn malloc_type_zone_malloc(zone: ?*malloc_zone_t, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_zone_calloc(zone: ?*malloc_zone_t, count: usize, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_zone_free(zone: ?*malloc_zone_t, ptr: ?*anyopaque, type_id: malloc_type_id_t) void;
pub extern fn malloc_type_zone_realloc(zone: ?*malloc_zone_t, ptr: ?*anyopaque, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_zone_valloc(zone: ?*malloc_zone_t, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
pub extern fn malloc_type_zone_memalign(zone: ?*malloc_zone_t, alignment: usize, size: usize, type_id: malloc_type_id_t) ?*anyopaque;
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
pub extern fn bsearch(__key: ?*const anyopaque, __base: ?*const anyopaque, __nel: usize, __width: usize, __compar: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) ?*anyopaque;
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
pub extern fn qsort(__base: ?*anyopaque, __nel: usize, __width: usize, __compar: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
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
pub extern fn realpath(noalias [*c]const u8, noalias [*c]u8) [*c]u8;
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
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1399:14: warning: unsupported type: 'void (^)(void)'
pub const atexit_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1399:5

// intermediate/targets/x86_64-macos/src/cobra_eval.c:1401:38: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const bsearch_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1400:7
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
pub extern fn daemon(c_int, c_int) c_int;
pub extern fn devname(dev_t, mode_t) [*c]u8;
pub extern fn devname_r(dev_t, mode_t, buf: [*c]u8, len: c_int) [*c]u8;
pub extern fn getbsize([*c]c_int, [*c]c_long) [*c]u8;
pub extern fn getloadavg([*c]f64, __nelem: c_int) c_int;
pub extern fn getprogname() [*c]const u8;
pub extern fn setprogname([*c]const u8) void;
pub extern fn heapsort(__base: ?*anyopaque, __nel: usize, __width: usize, __compar: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) c_int;
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1424:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const heapsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1423:5
pub extern fn mergesort(__base: ?*anyopaque, __nel: usize, __width: usize, __compar: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) c_int;
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1429:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const mergesort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1428:5
pub extern fn psort(__base: ?*anyopaque, __nel: usize, __width: usize, __compar: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1435:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const psort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1434:6
pub extern fn psort_r(__base: ?*anyopaque, __nel: usize, __width: usize, ?*anyopaque, __compar: ?*const fn (?*anyopaque, ?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1441:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const qsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_eval.c:1440:6
pub extern fn qsort_r(__base: ?*anyopaque, __nel: usize, __width: usize, ?*anyopaque, __compar: ?*const fn (?*anyopaque, ?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
pub extern fn radixsort(__base: [*c][*c]const u8, __nel: c_int, __table: [*c]const u8, __endbyte: c_uint) c_int;
pub extern fn rpmatch([*c]const u8) c_int;
pub extern fn sradixsort(__base: [*c][*c]const u8, __nel: c_int, __table: [*c]const u8, __endbyte: c_uint) c_int;
pub extern fn sranddev() void;
pub extern fn srandomdev() void;
pub extern fn strtonum(__numstr: [*c]const u8, __minval: c_longlong, __maxval: c_longlong, __errstrp: [*c][*c]const u8) c_longlong;
pub extern fn strtoq(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_longlong;
pub extern fn strtouq(__str: [*c]const u8, __endptr: [*c][*c]u8, __base: c_int) c_ulonglong;
pub extern var suboptarg: [*c]u8;
pub extern fn memchr(__s: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn memcmp(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn memcpy(__dst: ?*anyopaque, __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn memmove(__dst: ?*anyopaque, __src: ?*const anyopaque, __len: usize) ?*anyopaque;
pub extern fn memset(__b: ?*anyopaque, __c: c_int, __len: usize) ?*anyopaque;
pub extern fn strcat(__s1: [*c]u8, __s2: [*c]const u8) [*c]u8;
pub extern fn strchr(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strcmp(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strcoll(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strcpy(__dst: [*c]u8, __src: [*c]const u8) [*c]u8;
pub extern fn strcspn(__s: [*c]const u8, __charset: [*c]const u8) usize;
pub extern fn strerror(__errnum: c_int) [*c]u8;
pub extern fn strlen(__s: [*c]const u8) usize;
pub extern fn strncat(__s1: [*c]u8, __s2: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strncmp(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize) c_int;
pub extern fn strncpy(__dst: [*c]u8, __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strpbrk(__s: [*c]const u8, __charset: [*c]const u8) [*c]u8;
pub extern fn strrchr(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strspn(__s: [*c]const u8, __charset: [*c]const u8) usize;
pub extern fn strstr(__big: [*c]const u8, __little: [*c]const u8) [*c]u8;
pub extern fn strtok(__str: [*c]u8, __sep: [*c]const u8) [*c]u8;
pub extern fn strxfrm(__s1: [*c]u8, __s2: [*c]const u8, __n: usize) usize;
pub extern fn strtok_r(__str: [*c]u8, __sep: [*c]const u8, __lasts: [*c][*c]u8) [*c]u8;
pub extern fn strerror_r(__errnum: c_int, __strerrbuf: [*c]u8, __buflen: usize) c_int;
pub extern fn strdup(__s1: [*c]const u8) [*c]u8;
pub extern fn memccpy(__dst: ?*anyopaque, __src: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn stpcpy(__dst: [*c]u8, __src: [*c]const u8) [*c]u8;
pub extern fn stpncpy(__dst: [*c]u8, __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strndup(__s1: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strnlen(__s1: [*c]const u8, __n: usize) usize;
pub extern fn strsignal(__sig: c_int) [*c]u8;
pub extern fn memmem(__big: ?*const anyopaque, __big_len: usize, __little: ?*const anyopaque, __little_len: usize) ?*anyopaque;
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
pub extern fn bsd_signal(c_int, ?*const fn (c_int) callconv(.c) void) ?*const fn (c_int) callconv(.c) void;
pub extern fn kill(pid_t, c_int) c_int;
pub extern fn killpg(pid_t, c_int) c_int;
pub extern fn pthread_kill(pthread_t, c_int) c_int;
pub extern fn pthread_sigmask(c_int, [*c]const sigset_t, [*c]sigset_t) c_int;
pub extern fn sigaction(c_int, noalias [*c]const struct_sigaction, noalias [*c]struct_sigaction) c_int;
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
pub extern fn sigset(c_int, ?*const fn (c_int) callconv(.c) void) ?*const fn (c_int) callconv(.c) void;
pub extern fn sigsuspend([*c]const sigset_t) c_int;
pub extern fn sigwait(noalias [*c]const sigset_t, noalias [*c]c_int) c_int;
pub extern fn psignal(c_int, [*c]const u8) void;
pub extern fn sigblock(c_int) c_int;
pub extern fn sigsetmask(c_int) c_int;
pub extern fn sigvec(c_int, [*c]struct_sigvec, [*c]struct_sigvec) c_int;
pub inline fn __sigbits(arg___signo: c_int) c_uint {
    var __signo = arg___signo;
    _ = &__signo;
    if ((__signo == @as(c_int, 0)) or (__signo > @as(c_int, 32))) return @bitCast(@as(c_int, @as(c_int, 0)));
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
    __sgetrune: ?*const fn (__string: [*c]const u8, __n: __darwin_size_t, [*c][*c]const u8) callconv(.c) __darwin_rune_t,
    __sputrune: ?*const fn (__darwin_rune_t, __string: [*c]u8, __n: __darwin_size_t, [*c][*c]u8) callconv(.c) c_int,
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
    return if (isascii(_c) != 0) @intFromBool(!!((@as(c_ulong, _DefaultRuneLocale.__runetype[@bitCast(@as(isize, @intCast(_c)))]) & _f) != 0)) else @intFromBool(!!(__maskrune(_c, _f) != 0));
}
pub fn __isctype(arg__c: __darwin_ct_rune_t, arg__f: c_ulong) callconv(.c) __darwin_ct_rune_t {
    var _c = arg__c;
    _ = &_c;
    var _f = arg__f;
    _ = &_f;
    return if ((_c < @as(c_int, 0)) or (_c >= (@as(c_int, 1) << @intCast(@as(c_int, 8))))) @as(c_int, 0) else @intFromBool(!!((@as(c_ulong, _DefaultRuneLocale.__runetype[@bitCast(@as(isize, @intCast(_c)))]) & _f) != 0));
}
pub extern fn __toupper(__darwin_ct_rune_t) __darwin_ct_rune_t;
pub extern fn __tolower(__darwin_ct_rune_t) __darwin_ct_rune_t;
pub fn __wcwidth(arg__c: __darwin_ct_rune_t) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    var _x: c_uint = undefined;
    _ = &_x;
    if (_c == @as(c_int, 0)) return @as(c_int, 0);
    _x = @bitCast(@as(c_int, __maskrune(_c, @bitCast(@as(c_long, @as(c_long, 3758096384) | @as(c_long, 262144))))));
    if ((@as(c_long, _x) & @as(c_long, 3758096384)) != @as(c_long, 0)) return @truncate((@as(c_long, _x) & @as(c_long, 3758096384)) >> @intCast(@as(c_long, 30)));
    return if ((@as(c_long, _x) & @as(c_long, 262144)) != @as(c_long, 0)) @as(c_int, 1) else -@as(c_int, 1);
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
pub extern fn execve(__file: [*c]const u8, __argv: [*c]const [*c]u8, __envp: [*c]const [*c]u8) c_int;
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
    if (@as(usize, @intCast(@intFromPtr(&__darwin_check_fd_set_overflow))) != @as(usize, @bitCast(@as(c_long, @as(c_int, 0))))) {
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
        return _p.*.fds_bits[@as(c_ulong, @bitCast(@as(c_long, _fd))) / (@sizeOf(__int32_t) *% @as(c_ulong, 8))] & @as(__int32_t, @bitCast(@as(c_uint, @truncate(@as(c_ulong, @bitCast(@as(c_long, @as(c_int, 1)))) << @intCast(@as(c_ulong, @bitCast(@as(c_long, _fd))) % (@sizeOf(__int32_t) *% @as(c_ulong, 8)))))));
    }
    return 0;
}
pub inline fn __darwin_fd_set(arg__fd: c_int, _p: [*c]struct_fd_set) void {
    var _fd = arg__fd;
    _ = &_fd;
    _ = &_p;
    if (__darwin_check_fd_set(_fd, @ptrCast(@alignCast(_p))) != 0) {
        _p.*.fds_bits[@as(c_ulong, @bitCast(@as(c_long, _fd))) / (@sizeOf(__int32_t) *% @as(c_ulong, 8))] |= @as(__int32_t, @bitCast(@as(c_uint, @truncate(@as(c_ulong, @bitCast(@as(c_long, @as(c_int, 1)))) << @intCast(@as(c_ulong, @bitCast(@as(c_long, _fd))) % (@sizeOf(__int32_t) *% @as(c_ulong, 8)))))));
    }
}
pub inline fn __darwin_fd_clr(arg__fd: c_int, _p: [*c]struct_fd_set) void {
    var _fd = arg__fd;
    _ = &_fd;
    _ = &_p;
    if (__darwin_check_fd_set(_fd, @ptrCast(@alignCast(_p))) != 0) {
        _p.*.fds_bits[@as(c_ulong, @bitCast(@as(c_long, _fd))) / (@sizeOf(__int32_t) *% @as(c_ulong, 8))] &= ~@as(__int32_t, @bitCast(@as(c_uint, @truncate(@as(c_ulong, @bitCast(@as(c_long, @as(c_int, 1)))) << @intCast(@as(c_ulong, @bitCast(@as(c_long, _fd))) % (@sizeOf(__int32_t) *% @as(c_ulong, 8)))))));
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
pub extern fn pselect(c_int, noalias [*c]fd_set, noalias [*c]fd_set, noalias [*c]fd_set, noalias [*c]const struct_timespec, noalias [*c]const sigset_t) c_int;
pub extern fn select(c_int, noalias [*c]fd_set, noalias [*c]fd_set, noalias [*c]fd_set, noalias [*c]struct_timeval) c_int;
pub const uuid_t = __darwin_uuid_t;
pub extern fn accessx_np([*c]const struct_accessx_descriptor, __sz: usize, [*c]c_int, uid_t) c_int;
pub extern fn acct([*c]const u8) c_int;
pub extern fn add_profil([*c]u8, __bufsiz: usize, c_ulong, c_uint) c_int;
pub extern fn endusershell() void;
pub extern fn execvP(__file: [*c]const u8, __searchpath: [*c]const u8, __argv: [*c]const [*c]u8) c_int;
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
pub extern fn rcmd_af([*c][*c]u8, c_int, [*c]const u8, [*c]const u8, [*c]const u8, [*c]c_int, c_int) c_int;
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
pub extern fn getattrlist([*c]const u8, ?*anyopaque, ?*anyopaque, __attrBufSize: usize, c_uint) c_int;
pub extern fn setattrlist([*c]const u8, ?*anyopaque, ?*anyopaque, __attrBufSize: usize, c_uint) c_int;
pub extern fn exchangedata([*c]const u8, [*c]const u8, c_uint) c_int;
pub extern fn getdirentriesattr(c_int, ?*anyopaque, ?*anyopaque, __attrBufSize: usize, [*c]c_uint, [*c]c_uint, [*c]c_uint, c_uint) c_int;
pub const struct_fssearchblock = opaque {};
pub const struct_searchstate = opaque {};
pub extern fn searchfs([*c]const u8, ?*struct_fssearchblock, [*c]c_ulong, c_uint, c_uint, ?*struct_searchstate) c_int;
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
pub extern fn strftime(noalias [*c]u8, __maxsize: usize, noalias [*c]const u8, noalias [*c]const struct_tm) usize;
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
pub extern fn pthread_attr_set_qos_class_np(__attr: [*c]pthread_attr_t, __qos_class: qos_class_t, __relative_priority: c_int) c_int;
pub extern fn pthread_attr_get_qos_class_np(noalias __attr: [*c]pthread_attr_t, __qos_class: [*c]qos_class_t, __relative_priority: [*c]c_int) c_int;
pub extern fn pthread_set_qos_class_self_np(__qos_class: qos_class_t, __relative_priority: c_int) c_int;
pub extern fn pthread_get_qos_class_np(__pthread: pthread_t, __qos_class: [*c]qos_class_t, __relative_priority: [*c]c_int) c_int;
pub const struct_pthread_override_s = opaque {
    pub const pthread_override_qos_class_end_np = __root.pthread_override_qos_class_end_np;
    pub const np = __root.pthread_override_qos_class_end_np;
};
pub const pthread_override_t = ?*struct_pthread_override_s;
pub extern fn pthread_override_qos_class_start_np(__pthread: pthread_t, __qos_class: qos_class_t, __relative_priority: c_int) pthread_override_t;
pub extern fn pthread_override_qos_class_end_np(__override: pthread_override_t) c_int;
pub const mach_port_t = __darwin_mach_port_t;
pub extern fn pthread_atfork(?*const fn () callconv(.c) void, ?*const fn () callconv(.c) void, ?*const fn () callconv(.c) void) c_int;
pub extern fn pthread_attr_destroy([*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_getdetachstate([*c]const pthread_attr_t, [*c]c_int) c_int;
pub extern fn pthread_attr_getguardsize(noalias [*c]const pthread_attr_t, noalias [*c]usize) c_int;
pub extern fn pthread_attr_getinheritsched(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_getschedparam(noalias [*c]const pthread_attr_t, noalias [*c]struct_sched_param) c_int;
pub extern fn pthread_attr_getschedpolicy(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_getscope(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_getstack(noalias [*c]const pthread_attr_t, [*c]?*anyopaque, noalias [*c]usize) c_int;
pub extern fn pthread_attr_getstackaddr(noalias [*c]const pthread_attr_t, [*c]?*anyopaque) c_int;
pub extern fn pthread_attr_getstacksize(noalias [*c]const pthread_attr_t, noalias [*c]usize) c_int;
pub extern fn pthread_attr_init([*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_setdetachstate([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_setguardsize([*c]pthread_attr_t, usize) c_int;
pub extern fn pthread_attr_setinheritsched([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_setschedparam(noalias [*c]pthread_attr_t, noalias [*c]const struct_sched_param) c_int;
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
pub extern fn pthread_cond_timedwait(noalias [*c]pthread_cond_t, noalias [*c]pthread_mutex_t, [*c]const struct_timespec) c_int;
pub extern fn pthread_cond_wait(noalias [*c]pthread_cond_t, noalias [*c]pthread_mutex_t) c_int;
pub extern fn pthread_condattr_destroy([*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_init([*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_getpshared(noalias [*c]const pthread_condattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_condattr_setpshared([*c]pthread_condattr_t, c_int) c_int;
pub extern fn pthread_create([*c][*c]struct__opaque_pthread_t, [*c]const pthread_attr_t, ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque, ?*anyopaque) c_int;
pub extern fn pthread_detach(pthread_t) c_int;
pub extern fn pthread_equal([*c]struct__opaque_pthread_t, [*c]struct__opaque_pthread_t) c_int;
pub extern fn pthread_exit(?*anyopaque) noreturn;
pub extern fn pthread_getconcurrency() c_int;
pub extern fn pthread_getschedparam(pthread_t, [*c]c_int, [*c]struct_sched_param) c_int;
pub extern fn pthread_getspecific(pthread_key_t) ?*anyopaque;
pub extern fn pthread_join(pthread_t, [*c]?*anyopaque) c_int;
pub extern fn pthread_key_create([*c]pthread_key_t, ?*const fn (?*anyopaque) callconv(.c) void) c_int;
pub extern fn pthread_key_delete(pthread_key_t) c_int;
pub extern fn pthread_mutex_destroy([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_getprioceiling(noalias [*c]const pthread_mutex_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutex_init(noalias [*c]pthread_mutex_t, [*c]const pthread_mutexattr_t) c_int;
pub extern fn pthread_mutex_lock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_setprioceiling(noalias [*c]pthread_mutex_t, c_int, noalias [*c]c_int) c_int;
pub extern fn pthread_mutex_trylock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_unlock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutexattr_destroy([*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_getprioceiling(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_getprotocol(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_getpshared(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_gettype(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_getpolicy_np(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_init([*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_setprioceiling([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setprotocol([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setpshared([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_settype([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setpolicy_np([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_once([*c]pthread_once_t, ?*const fn () callconv(.c) void) c_int;
pub extern fn pthread_rwlock_destroy([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_init(noalias [*c]pthread_rwlock_t, [*c]const pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlock_rdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_tryrdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_trywrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_wrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_unlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlockattr_destroy([*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_getpshared(noalias [*c]const pthread_rwlockattr_t, noalias [*c]c_int) c_int;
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
pub extern fn pthread_cond_timedwait_relative_np([*c]pthread_cond_t, [*c]pthread_mutex_t, [*c]const struct_timespec) c_int;
pub extern fn pthread_create_suspended_np([*c][*c]struct__opaque_pthread_t, [*c]const pthread_attr_t, ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque, ?*anyopaque) c_int;
pub extern fn pthread_from_mach_thread_np(mach_port_t) [*c]struct__opaque_pthread_t;
pub extern fn pthread_yield_np() void;
pub extern fn pthread_jit_write_protect_np(enabled: c_int) void;
pub extern fn pthread_jit_write_protect_supported_np() c_int;
pub const pthread_jit_write_callback_t = ?*const fn (ctx: ?*anyopaque) callconv(.c) c_int;
pub extern fn pthread_jit_write_with_callback_np(callback: ?*const fn (ctx: ?*anyopaque) callconv(.c) c_int, ctx: ?*anyopaque) c_int;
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
    pub const matches_suppress = __root.matches_suppress;
    pub const lookup = __root.lookup;
    pub const dot_derive = __root.dot_derive;
    pub const dot_match = __root.dot_match;
    pub const do_bound = __root.do_bound;
    pub const evaluate = __root.evaluate;
    pub const do_eval = __root.do_eval;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const suppress = __root.matches_suppress;
    pub const derive = __root.dot_derive;
    pub const eval = __root.do_eval;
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
pub extern fn json_match([*c]const u8, [*c]const u8, [*c]const u8, [*c]const Prim, [*c]const Prim, c_int) void;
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
pub extern var track_fd: [*c]FILE;
pub extern fn find_match_str([*c]u8) [*c]FList;
pub extern fn seenbefore([*c]const u8, c_int) [*c]Files;
pub extern fn bound_prim([*c]const u8, c_int) [*c]Prim;
pub extern fn cp_pset([*c]u8, [*c]Lextok, c_int) [*c]Prim;
pub extern fn bound_text([*c]const u8, c_int) [*c]u8;
pub extern fn check_args([*c]u8, [*c]const u8) [*c]u8;
pub extern fn fct_which([*c]const Prim) [*c]u8;
pub extern fn pattern([*c]u8) [*c]u8;
pub extern fn unquoted([*c]u8) [*c]u8;
pub extern fn add_stream([*c]Prim) c_int;
pub extern fn do_split([*c]u8, [*c]const u8, [*c]const u8, [*c]Rtype, c_int) c_int;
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
pub extern fn var_links([*c]u8, [*c]u8) void;
pub extern fn what_type([*c]FILE, Renum) void;
pub extern fn wrap_stats() void;
pub var e_tree: [*c]Lextok = null;
pub var last_tok: c_int = 0;
pub var parse_error: c_int = 0;
pub const YYEMPTY: c_int = -2;
pub const YYEOF: c_int = 0;
pub const YYerror: c_int = 256;
pub const YYUNDEF: c_int = 257;
pub const SIZE: c_int = 258;
pub const NR: c_int = 259;
pub const NAME: c_int = 260;
pub const EOE: c_int = 261;
pub const REGEX: c_int = 262;
pub const OR: c_int = 263;
pub const AND: c_int = 264;
pub const EQ: c_int = 265;
pub const NE: c_int = 266;
pub const GT: c_int = 267;
pub const LT: c_int = 268;
pub const GE: c_int = 269;
pub const LE: c_int = 270;
pub const UMIN: c_int = 271;
pub const enum_yytokentype = c_int;
pub const yytoken_kind_t = enum_yytokentype;
pub const YYSYMBOL_YYEMPTY: c_int = -2;
pub const YYSYMBOL_YYEOF: c_int = 0;
pub const YYSYMBOL_YYerror: c_int = 1;
pub const YYSYMBOL_YYUNDEF: c_int = 2;
pub const YYSYMBOL_SIZE: c_int = 3;
pub const YYSYMBOL_NR: c_int = 4;
pub const YYSYMBOL_NAME: c_int = 5;
pub const YYSYMBOL_EOE: c_int = 6;
pub const YYSYMBOL_REGEX: c_int = 7;
pub const YYSYMBOL_OR: c_int = 8;
pub const YYSYMBOL_AND: c_int = 9;
pub const YYSYMBOL_EQ: c_int = 10;
pub const YYSYMBOL_NE: c_int = 11;
pub const YYSYMBOL_GT: c_int = 12;
pub const YYSYMBOL_LT: c_int = 13;
pub const YYSYMBOL_GE: c_int = 14;
pub const YYSYMBOL_LE: c_int = 15;
pub const YYSYMBOL_16_: c_int = 16;
pub const YYSYMBOL_17_: c_int = 17;
pub const YYSYMBOL_18_: c_int = 18;
pub const YYSYMBOL_19_: c_int = 19;
pub const YYSYMBOL_20_: c_int = 20;
pub const YYSYMBOL_21_: c_int = 21;
pub const YYSYMBOL_22_: c_int = 22;
pub const YYSYMBOL_23_: c_int = 23;
pub const YYSYMBOL_UMIN: c_int = 24;
pub const YYSYMBOL_25_: c_int = 25;
pub const YYSYMBOL_26_: c_int = 26;
pub const YYSYMBOL_27_: c_int = 27;
pub const YYSYMBOL_YYACCEPT: c_int = 28;
pub const YYSYMBOL_form: c_int = 29;
pub const YYSYMBOL_expr: c_int = 30;
pub const enum_yysymbol_kind_t = c_int;
pub const yysymbol_kind_t = enum_yysymbol_kind_t;
pub const yytype_int8 = i8;
pub const yytype_int16 = c_short;
pub const yytype_uint8 = u8;
pub const yytype_uint16 = c_ushort;
pub const yy_state_t = yytype_int8;
pub const yy_state_fast_t = c_int;
pub const union_yyalloc = extern union {
    yyss_alloc: yy_state_t,
    yyvs_alloc: Lexptr,
};
pub const yytranslate: [272]yytype_int8 = [272]yytype_int8{
    0,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    23,
    2,
    2,
    2,
    20,
    2,
    2,
    26,
    27,
    18,
    16,
    2,
    17,
    21,
    19,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    25,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    22,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    24,
};
pub const yypact: [52]yytype_int8 = [52]yytype_int8{
    28,
    8,
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    28,
    @truncate(-@as(c_int, 1)),
    28,
    28,
    6,
    28,
    1,
    67,
    @truncate(-@as(c_int, 11)),
    9,
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    47,
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    28,
    28,
    28,
    28,
    28,
    28,
    28,
    28,
    28,
    28,
    28,
    28,
    28,
    19,
    @truncate(-@as(c_int, 11)),
    79,
    90,
    24,
    24,
    @truncate(-@as(c_int, 10)),
    @truncate(-@as(c_int, 10)),
    @truncate(-@as(c_int, 10)),
    @truncate(-@as(c_int, 10)),
    @truncate(-@as(c_int, 4)),
    @truncate(-@as(c_int, 4)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
};
pub const yydefact: [52]yytype_int8 = [52]yytype_int8{
    0,
    0,
    19,
    17,
    18,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    20,
    0,
    23,
    25,
    24,
    22,
    26,
    0,
    1,
    2,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    3,
    15,
    16,
    13,
    14,
    9,
    11,
    10,
    12,
    4,
    5,
    6,
    7,
    8,
    21,
};
pub const yypgoto: [3]yytype_int8 = [3]yytype_int8{
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 11)),
    @truncate(-@as(c_int, 5)),
};
pub const yydefgoto: [3]yytype_int8 = [3]yytype_int8{
    0,
    11,
    12,
};
pub const yytable: [111]yytype_int8 = [111]yytype_int8{
    15,
    21,
    17,
    18,
    16,
    20,
    31,
    32,
    33,
    34,
    35,
    19,
    13,
    36,
    33,
    34,
    35,
    0,
    38,
    39,
    40,
    41,
    42,
    43,
    44,
    45,
    46,
    47,
    48,
    49,
    50,
    1,
    2,
    3,
    14,
    4,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    5,
    51,
    0,
    0,
    6,
    7,
    8,
    0,
    9,
    10,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    0,
    0,
    0,
    0,
    0,
    22,
    37,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
};
pub const yycheck: [111]yytype_int8 = [111]yytype_int8{
    5,
    0,
    7,
    8,
    5,
    10,
    16,
    17,
    18,
    19,
    20,
    5,
    4,
    4,
    18,
    19,
    20,
    @truncate(-@as(c_int, 1)),
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    3,
    4,
    5,
    26,
    7,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    17,
    27,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    21,
    22,
    23,
    @truncate(-@as(c_int, 1)),
    25,
    26,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    6,
    27,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
};
pub const yystos: [52]yytype_int8 = [52]yytype_int8{
    0,
    3,
    4,
    5,
    7,
    17,
    21,
    22,
    23,
    25,
    26,
    29,
    30,
    4,
    26,
    30,
    5,
    30,
    30,
    5,
    30,
    0,
    6,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    4,
    27,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    27,
};
pub const yyr1: [27]yytype_int8 = [27]yytype_int8{
    0,
    28,
    29,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
    30,
};
pub const yyr2: [27]yytype_int8 = [27]yytype_int8{
    0,
    2,
    2,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    1,
    1,
    1,
    2,
    4,
    2,
    2,
    2,
    2,
    2,
};
pub const YYENOMEM: c_int = -2;
const enum_unnamed_4 = c_int;
pub fn yydestruct(arg_yymsg: [*c]const u8, arg_yykind: yysymbol_kind_t, arg_yyvaluep: [*c]Lexptr) callconv(.c) void {
    var yymsg = arg_yymsg;
    _ = &yymsg;
    var yykind = arg_yykind;
    _ = &yykind;
    var yyvaluep = arg_yyvaluep;
    _ = &yyvaluep;
    _ = &yyvaluep;
    if (!(yymsg != null)) {
        yymsg = "Deleting";
    }
    _ = &yykind;
}
pub export var yychar: c_int = 0;
pub export var yylval: Lexptr = null;
pub export var yynerrs: c_int = 0;
pub export fn yyparse() c_int {
    var yystate: yy_state_fast_t = 0;
    _ = &yystate;
    var yyerrstatus: c_int = 0;
    _ = &yyerrstatus;
    var yystacksize: c_long = 200;
    _ = &yystacksize;
    var yyssa: [200]yy_state_t = undefined;
    _ = &yyssa;
    var yyss: [*c]yy_state_t = @ptrCast(@alignCast(&yyssa));
    _ = &yyss;
    var yyssp: [*c]yy_state_t = yyss;
    _ = &yyssp;
    var yyvsa: [200]Lexptr = undefined;
    _ = &yyvsa;
    var yyvs: [*c]Lexptr = @ptrCast(@alignCast(&yyvsa));
    _ = &yyvs;
    var yyvsp: [*c]Lexptr = yyvs;
    _ = &yyvsp;
    var yyn: c_int = undefined;
    _ = &yyn;
    var yyresult: c_int = undefined;
    _ = &yyresult;
    var yytoken: yysymbol_kind_t = YYSYMBOL_YYEMPTY;
    _ = &yytoken;
    var yyval: Lexptr = undefined;
    _ = &yyval;
    var yylen: c_int = 0;
    _ = &yylen;
    _ = @as(c_int, 0);
    yychar = -@as(c_int, 2);
    __zibra_goto("yysetstate");
    __zibra_label("yynewstate");
    yyssp += 1;
    __zibra_label("yysetstate");
    _ = @as(c_int, 0);
    _ = false and ((@as(c_int, 0) <= yystate) and (yystate < @as(c_int, 52)));
    yyssp.* = @as(yy_state_t, @truncate(yystate));
    if (((yyss + @as(usize, @bitCast(@as(isize, @intCast(yystacksize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))) <= yyssp) {
        var yysize: c_long = @divExact(@as(c_long, @bitCast(@intFromPtr(yyssp) -% @intFromPtr(yyss))), @sizeOf(yy_state_t)) + @as(c_long, 1);
        _ = &yysize;
        if (@as(c_long, 32000) <= yystacksize) {
            __zibra_goto("yyexhaustedlab");
        }
        yystacksize *= 2;
        if (@as(c_long, 32000) < yystacksize) {
            yystacksize = 32000;
        }
        {
            var yyss1: [*c]yy_state_t = yyss;
            _ = &yyss1;
            var yyptr: [*c]union_yyalloc = @as([*c]union_yyalloc, @ptrCast(@alignCast(malloc(@as(c_ulong, @bitCast(@as(c_long, (yystacksize * (@as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(yy_state_t))))) + @as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(Lexptr))))))) + (@as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(union_yyalloc))))) - @as(c_long, 1)))))))));
            _ = &yyptr;
            if (!(yyptr != null)) {
                __zibra_goto("yyexhaustedlab");
            }
            while (true) {
                var yynewbytes: c_long = undefined;
                _ = &yynewbytes;
                _ = __builtin.memcpy(@as(?*anyopaque, @ptrCast(@alignCast(&yyptr.*.yyss_alloc))), @as(?*const anyopaque, @ptrCast(@alignCast(yyss))), @as(c_ulong, @bitCast(@as(c_long, yysize))) *% @sizeOf(@TypeOf(yyss.*)));
                yyss = &yyptr.*.yyss_alloc;
                yynewbytes = (yystacksize * @as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(@TypeOf(yyss.*))))))) + (@as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(union_yyalloc))))) - @as(c_long, 1));
                yyptr += @as(usize, @bitCast(@as(isize, @intCast(@divTrunc(yynewbytes, @as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(@TypeOf(yyptr.*)))))))))));
                if (!false) break;
            }
            while (true) {
                var yynewbytes: c_long = undefined;
                _ = &yynewbytes;
                _ = __builtin.memcpy(@as(?*anyopaque, @ptrCast(@alignCast(&yyptr.*.yyvs_alloc))), @as(?*const anyopaque, @ptrCast(@alignCast(yyvs))), @as(c_ulong, @bitCast(@as(c_long, yysize))) *% @sizeOf(@TypeOf(yyvs.*)));
                yyvs = &yyptr.*.yyvs_alloc;
                yynewbytes = (yystacksize * @as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(@TypeOf(yyvs.*))))))) + (@as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(union_yyalloc))))) - @as(c_long, 1));
                yyptr += @as(usize, @bitCast(@as(isize, @intCast(@divTrunc(yynewbytes, @as(c_long, @bitCast(@as(c_ulong, @truncate(@sizeOf(@TypeOf(yyptr.*)))))))))));
                if (!false) break;
            }
            if (yyss1 != @as([*c]yy_state_t, @ptrCast(@alignCast(&yyssa)))) {
                efree(@ptrCast(@alignCast(yyss1)));
            }
        }
        yyssp = (yyss + @as(usize, @bitCast(@as(isize, @intCast(yysize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yyvsp = (yyvs + @as(usize, @bitCast(@as(isize, @intCast(yysize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        _ = @as(c_int, 0);
        if (((yyss + @as(usize, @bitCast(@as(isize, @intCast(yystacksize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))) <= yyssp) {
            __zibra_goto("yyabortlab");
        }
    }
    if (yystate == @as(c_int, 21)) {
        __zibra_goto("yyacceptlab");
    }
    __zibra_goto("yybackup");
    __zibra_label("yybackup");
    yyn = yypact[@bitCast(@as(isize, @intCast(yystate)))];
    if (yyn == -@as(c_int, 11)) {
        __zibra_goto("yydefault");
    }
    if (yychar == -@as(c_int, 2)) {
        _ = @as(c_int, 0);
        yychar = yylex();
    }
    if (yychar <= @as(c_int, 0)) {
        yychar = 0;
        yytoken = YYSYMBOL_YYEOF;
        _ = @as(c_int, 0);
    } else if (yychar == @as(c_int, 256)) {
        yychar = 257;
        yytoken = YYSYMBOL_YYerror;
        __zibra_goto("yyerrlab1");
    } else {
        yytoken = if ((@as(c_int, 0) <= yychar) and (yychar <= @as(c_int, 271))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(yychar)))]) else YYSYMBOL_YYUNDEF;
    }
    yyn += yytoken;
    if (((yyn < @as(c_int, 0)) or (@as(c_int, 110) < yyn)) or (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyn)))]) != yytoken)) {
        __zibra_goto("yydefault");
    }
    yyn = yytable[@bitCast(@as(isize, @intCast(yyn)))];
    if (yyn <= @as(c_int, 0)) {
        if (false) {
            __zibra_goto("yyerrlab");
        }
        yyn = -yyn;
        __zibra_goto("yyreduce");
    }
    if (yyerrstatus != 0) {
        yyerrstatus -= 1;
    }
    yystate = yyn;
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yylval;
    yychar = -@as(c_int, 2);
    __zibra_goto("yynewstate");
    __zibra_label("yydefault");
    yyn = yydefact[@bitCast(@as(isize, @intCast(yystate)))];
    if (yyn == @as(c_int, 0)) {
        __zibra_goto("yyerrlab");
    }
    __zibra_goto("yyreduce");
    __zibra_label("yyreduce");
    yylen = yyr2[@bitCast(@as(isize, @intCast(yyn)))];
    yyval = yyvsp[@bitCast(@as(isize, @intCast(@as(c_int, 1) - yylen)))];
    blk: {
        switch (yyn) {
            @as(c_int, 2) => {
                {
                    e_tree = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    return 1;
                }
            },
            @as(c_int, 3) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 4) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 5) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 6) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 7) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 8) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 9) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 10) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 11) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 12) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 13) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 14) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 15) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 16) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 17) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 18) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                    set_regex(yyvsp[@as(c_int, 0)].*.s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                }
                break :blk;
            },
            @as(c_int, 19) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 20) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 21) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 22) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 23) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 24) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 25) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.s = yyvsp[@as(c_int, 0)].*.s;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 26) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yylen = 0;
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yyval;
    {
        const yylhs: c_int = @as(c_int, yyr1[@bitCast(@as(isize, @intCast(yyn)))]) - @as(c_int, 28);
        _ = &yylhs;
        const yyi: c_int = @as(c_int, yypgoto[@bitCast(@as(isize, @intCast(yylhs)))]) + @as(c_int, yyssp.*);
        _ = &yyi;
        yystate = if (((@as(c_int, 0) <= yyi) and (yyi <= @as(c_int, 110))) and (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyi)))]) == @as(c_int, yyssp.*))) @as(c_int, yytable[@bitCast(@as(isize, @intCast(yyi)))]) else @as(c_int, yydefgoto[@bitCast(@as(isize, @intCast(yylhs)))]);
    }
    __zibra_goto("yynewstate");
    __zibra_label("yyerrlab");
    yytoken = if (yychar == -@as(c_int, 2)) YYSYMBOL_YYEMPTY else if ((@as(c_int, 0) <= yychar) and (yychar <= @as(c_int, 271))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(yychar)))]) else YYSYMBOL_YYUNDEF;
    if (!(yyerrstatus != 0)) {
        yynerrs += 1;
        yyerror("syntax error");
    }
    if (yyerrstatus == @as(c_int, 3)) {
        if (yychar <= @as(c_int, 0)) {
            if (yychar == @as(c_int, 0)) {
                __zibra_goto("yyabortlab");
            }
        } else {
            yydestruct("Error: discarding", yytoken, &yylval);
            yychar = -@as(c_int, 2);
        }
    }
    __zibra_goto("yyerrlab1");
    __zibra_label("yyerrorlab");
    if (false) {
        __zibra_goto("yyerrorlab");
    }
    yynerrs += 1;
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yylen = 0;
    yystate = yyssp.*;
    __zibra_goto("yyerrlab1");
    __zibra_label("yyerrlab1");
    yyerrstatus = 3;
    while (true) {
        yyn = yypact[@bitCast(@as(isize, @intCast(yystate)))];
        if (!(yyn == -@as(c_int, 11))) {
            yyn += YYSYMBOL_YYerror;
            if (((@as(c_int, 0) <= yyn) and (yyn <= @as(c_int, 110))) and (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyn)))]) == YYSYMBOL_YYerror)) {
                yyn = yytable[@bitCast(@as(isize, @intCast(yyn)))];
                if (@as(c_int, 0) < yyn) break;
            }
        }
        if (yyssp == yyss) {
            __zibra_goto("yyabortlab");
        }
        yydestruct("Error: popping", @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(yystate)))]), yyvsp);
        yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yystate = yyssp.*;
    }
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yylval;
    yystate = yyn;
    __zibra_goto("yynewstate");
    __zibra_label("yyacceptlab");
    yyresult = 0;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyabortlab");
    yyresult = 1;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyexhaustedlab");
    yyerror("memory exhausted");
    yyresult = 2;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyreturnlab");
    if (yychar != -@as(c_int, 2)) {
        yytoken = if ((@as(c_int, 0) <= yychar) and (yychar <= @as(c_int, 271))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(yychar)))]) else YYSYMBOL_YYUNDEF;
        yydestruct("Cleanup: discarding lookahead", yytoken, &yylval);
    }
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    while (yyssp != yyss) {
        yydestruct("Cleanup: popping", @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(@as(c_int, yyssp.*))))]), yyvsp);
        yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
    }
    if (yyss != @as([*c]yy_state_t, @ptrCast(@alignCast(&yyssa)))) {
        efree(@ptrCast(@alignCast(yyss)));
    }
    return yyresult;
}
pub var iscan: c_int = 0;
pub fn isregexp(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t: [*c]const u8 = s;
    _ = &t;
    while ((@as(c_int, s.*) != @as(c_int, '\x00')) and !(isspace(@as(uchar, s.*)) != 0)) {
        s += 1;
    }
    return @truncate(@divExact(@as(c_long, @bitCast(@intFromPtr(s) -% @intFromPtr(t))), @sizeOf(u8)));
}
pub fn eval_lex() callconv(.c) c_int {
    var p: c_int = undefined;
    _ = &p;
    yylval = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 10)));
    while (isspace(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) {
        iscan += 1;
    }
    yylval.*.s = @constCast("");
    yylval.*.typ = b_cmd[@bitCast(@as(isize, @intCast(iscan)))];
    blk: {
        switch (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) {
            @as(c_int, '/') => {
                if (((last_tok == @as(c_int, 265)) or (last_tok == @as(c_int, 266))) and ((blk_1: {
                    const tmp = isregexp(&b_cmd[@bitCast(@as(isize, @intCast(iscan)))]);
                    p = tmp;
                    break :blk_1 tmp;
                }) > @as(c_int, 0))) {
                    yylval.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, p + @as(c_int, 1)))) *% @sizeOf(u8), 11)));
                    _ = __strncpy_chk(yylval.*.s, &b_cmd[@bitCast(@as(isize, @intCast(iscan)))], @bitCast(@as(c_long, p + @as(c_int, 1))), __zibra_object_size(@ptrCast(@alignCast(yylval.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                    yylval.*.typ = 262;
                    iscan += p;
                    return 262;
                }
                return b_cmd[
                    @bitCast(@as(isize, @intCast(blk_1: {
                        const ref = &iscan;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    })))
                ];
            },
            @as(c_int, '*'), @as(c_int, '+'), @as(c_int, '-'), @as(c_int, '%'), @as(c_int, '.'), @as(c_int, '('), @as(c_int, ')'), @as(c_int, ':') => {
                return b_cmd[
                    @bitCast(@as(isize, @intCast(blk_1: {
                        const ref = &iscan;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    })))
                ];
            },
            @as(c_int, '\\') => {
                iscan += 1;
                if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) == @as(c_int, '|')) {
                    if ((@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 1))))]) == @as(c_int, '\\')) and (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 2))))]) == @as(c_int, '|'))) {
                        iscan += 3;
                        yylval.*.typ = 263;
                        return 263;
                    }
                }
                yylval.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, 2) *% @sizeOf(u8), 12)));
                yylval.*.s[@as(c_int, 0)] = b_cmd[
                    @bitCast(@as(isize, @intCast(blk_1: {
                        const ref = &iscan;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    })))
                ];
                yylval.*.typ = 260;
                return 260;
            },
            @as(c_int, '{'), @as(c_int, '}'), @as(c_int, '['), @as(c_int, ']') => {
                yylval.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, 2) *% @sizeOf(u8), 12)));
                yylval.*.s[@as(c_int, 0)] = b_cmd[
                    @bitCast(@as(isize, @intCast(blk_1: {
                        const ref = &iscan;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    })))
                ];
                yylval.*.typ = 260;
                return 260;
            },
            @as(c_int, '"') => {
                p = blk_1: {
                    const ref = &iscan;
                    ref.* += 1;
                    break :blk_1 ref.*;
                };
                while (((@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) != @as(c_int, '"')) and (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) != @as(c_int, '\x00'))) and (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) != @as(c_int, '\n'))) {
                    if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) == @as(c_int, '\\')) {
                        iscan += 1;
                    }
                    iscan += 1;
                }
                if ((@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) == @as(c_int, '\x00')) or (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) == @as(c_int, '\n'))) {
                    yylval.*.typ = 261;
                    return 261;
                }
                b_cmd[@bitCast(@as(isize, @intCast(iscan)))] = '\x00';
                yylval.*.s = @ptrCast(@alignCast(emalloc(strlen(&b_cmd[@bitCast(@as(isize, @intCast(p)))]) +% @as(usize, 1), 13)));
                _ = __strcpy_chk(yylval.*.s, &b_cmd[@bitCast(@as(isize, @intCast(p)))], __zibra_object_size(@ptrCast(@alignCast(yylval.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                b_cmd[
                    @bitCast(@as(isize, @intCast(blk_1: {
                        const ref = &iscan;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    })))
                ] = '"';
                yylval.*.typ = 260;
                return 260;
            },
            @as(c_int, '\n'), @as(c_int, '\x00') => {
                yylval.*.typ = 261;
                return 261;
            },
            @as(c_int, '|') => {
                if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 1))))]) == @as(c_int, '|')) {
                    iscan += 2;
                    yylval.*.typ = 263;
                    return 263;
                } else {
                    iscan += 1;
                    yylval.*.typ = '|';
                    return '|';
                }
                break :blk;
            },
            @as(c_int, '&') => {
                if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 1))))]) == @as(c_int, '&')) {
                    iscan += 2;
                    yylval.*.typ = 264;
                    return 264;
                } else {
                    iscan += 1;
                    yylval.*.typ = '&';
                    return '&';
                }
                break :blk;
            },
            @as(c_int, '=') => {
                if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 1))))]) == @as(c_int, '=')) {
                    iscan += 2;
                    yylval.*.typ = 265;
                    return 265;
                } else {
                    iscan += 1;
                    yylval.*.typ = '=';
                    return '=';
                }
                break :blk;
            },
            @as(c_int, '!') => {
                if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 1))))]) == @as(c_int, '=')) {
                    iscan += 2;
                    yylval.*.typ = 266;
                    return 266;
                } else {
                    iscan += 1;
                    yylval.*.typ = '!';
                    return '!';
                }
                break :blk;
            },
            @as(c_int, '>') => {
                if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 1))))]) == @as(c_int, '=')) {
                    iscan += 2;
                    yylval.*.typ = 269;
                    return 269;
                } else {
                    iscan += 1;
                    yylval.*.typ = 267;
                    return 267;
                }
                break :blk;
            },
            @as(c_int, '<') => {
                if (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan + @as(c_int, 1))))]) == @as(c_int, '=')) {
                    iscan += 2;
                    yylval.*.typ = 270;
                    return 270;
                } else {
                    iscan += 1;
                    yylval.*.typ = 268;
                    return 268;
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    if (isdigit(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) {
        while (isdigit(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) {
            yylval.*.val *= 10;
            yylval.*.val += @as(c_int, b_cmd[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &iscan;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ]) - @as(c_int, '0');
        }
        yylval.*.typ = 259;
        return 259;
    }
    if (strncmp(&b_cmd[@bitCast(@as(isize, @intCast(iscan)))], "size", strlen("size")) == @as(c_int, 0)) {
        iscan += @bitCast(@as(c_uint, @truncate(strlen("size"))));
        yylval.*.typ = 258;
        return 258;
    }
    if ((isalpha(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) or (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) == @as(c_int, '_'))) {
        p = iscan;
        while (((((isalpha(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) and !(isspace(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0)) or (isdigit(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0)) or (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) == @as(c_int, '_'))) or (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))]) == @as(c_int, '.'))) {
            iscan += 1;
        }
        yylval.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, (iscan - p) + @as(c_int, 1)))) *% @sizeOf(u8), 14)));
        _ = __strncpy_chk(yylval.*.s, &b_cmd[@bitCast(@as(isize, @intCast(p)))], @bitCast(@as(c_long, iscan - p)), __zibra_object_size(@ptrCast(@alignCast(yylval.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
        yylval.*.typ = 260;
        return 260;
    }
    _ = printf("expr: cannot parse: '%s'\n", &b_cmd[@bitCast(@as(isize, @intCast(iscan)))]);
    return '?';
}
pub fn yyerror(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var i: c_int = undefined;
    _ = &i;
    _ = printf("expr: %s\n%s\n", s, yytext);
    {
        i = 0;
        while (i < iscan) : (i += 1) {
            _ = printf(" ");
        }
    }
    _ = printf("^\n<%d>", yytext[@bitCast(@as(isize, @intCast(iscan)))]);
    iscan = 0;
    parse_error += 1;
}
pub fn lookup(arg_q: [*c]const Prim, arg_s: [*c]const u8) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "lookup".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long, @intFromBool(!((q != null) and (s != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_eval.y", 238, "q && s");
    } else _ = @as(c_int, 0);
    if (strcmp(s, "lnr") == @as(c_int, 0)) {
        return q.*.lnr;
    }
    if (strcmp(s, "curly") == @as(c_int, 0)) {
        return q.*.curly;
    }
    if (strcmp(s, "round") == @as(c_int, 0)) {
        return q.*.round;
    }
    if (strcmp(s, "bracket") == @as(c_int, 0)) {
        return q.*.bracket;
    }
    if (strcmp(s, "len") == @as(c_int, 0)) {
        return q.*.len;
    }
    if (strcmp(s, "seq") == @as(c_int, 0)) {
        return q.*.seq;
    }
    if (strcmp(s, "mark") == @as(c_int, 0)) {
        return q.*.mark;
    }
    if (strcmp(s, "range") == @as(c_int, 0)) {
        if ((q.*.bound != null) or (q.*.jmp != null)) {
            var dest: [*c]Prim = if (q.*.bound != null) q.*.bound else q.*.jmp;
            _ = &dest;
            if (strcmp(dest.*.fnm, q.*.fnm) == @as(c_int, 0)) {
                return dest.*.lnr - q.*.lnr;
            }
        }
        return 0;
    }
    _ = printf("expr: unknown symbol .%s\n", s);
    return 0;
}
pub fn tokenname(arg_n: c_int) callconv(.c) [*c]const u8 {
    var n = arg_n;
    _ = &n;
    const static_local_c_tmp = struct {
        var c_tmp: [8]u8 = @import("std").mem.zeroes([8]u8);
    };
    _ = &static_local_c_tmp;
    {
        switch (n) {
            @as(c_int, 258) => {
                return "SIZE";
            },
            @as(c_int, 259) => {
                return "NR";
            },
            @as(c_int, 260) => {
                return "NAME";
            },
            @as(c_int, 261) => {
                return "EOE";
            },
            @as(c_int, 263) => {
                return "||";
            },
            @as(c_int, 264) => {
                return "&&";
            },
            @as(c_int, 266) => {
                return "!=";
            },
            @as(c_int, 265) => {
                return "==";
            },
            @as(c_int, 270) => {
                return "<=";
            },
            @as(c_int, 269) => {
                return ">=";
            },
            @as(c_int, 268) => {
                return "<";
            },
            @as(c_int, 267) => {
                return ">";
            },
            @as(c_int, 271) => {
                return "-";
            },
            @as(c_int, 262) => {
                return "RE";
            },
            else => {},
        }
    }
    _ = __snprintf_chk(@ptrCast(@alignCast(&static_local_c_tmp.c_tmp)), @sizeOf(@TypeOf(static_local_c_tmp.c_tmp)), 0, __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&static_local_c_tmp.c_tmp))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%c", n);
    return @ptrCast(@alignCast(&static_local_c_tmp.c_tmp));
}
pub const fnm_t: c_int = 1;
pub const typ_t: c_int = 2;
pub const txt_t: c_int = 3;
pub const fct_t: c_int = 4;
pub const lnr_t: c_int = 10;
pub const seq_t: c_int = 11;
pub const mark_t: c_int = 12;
pub const curly_t: c_int = 13;
pub const round_t: c_int = 14;
pub const bracket_t: c_int = 15;
pub const len_t: c_int = 16;
pub const nxt_t: c_int = 20;
pub const prv_t: c_int = 21;
pub const bound_t: c_int = 22;
pub const jmp_t: c_int = 23;
const enum_unnamed_5 = c_uint;
pub fn dot_derive(arg_q: [*c]const Prim, arg_e: c_int) callconv(.c) [*c]u8 {
    var q = arg_q;
    _ = &q;
    var e = arg_e;
    _ = &e;
    blk: {
        switch (e) {
            fnm_t => {
                return q.*.fnm;
            },
            txt_t => {
                return q.*.txt;
            },
            typ_t => {
                return q.*.typ;
            },
            fct_t => {
                return fct_which(q);
            },
            else => {
                break :blk;
            },
        }
    }
    return q.*.txt;
}
pub fn field_cmp(op: c_int, arg_q: [*c]const Prim, arg_r: [*c]const Prim, arg_e: c_int) callconv(.c) c_int {
    _ = &op;
    var q = arg_q;
    _ = &q;
    var r = arg_r;
    _ = &r;
    var e = arg_e;
    _ = &e;
    if (!(q != null) or !(r != null)) {
        return 1;
    }
    blk: {
        switch (op) {
            @as(c_int, 265), @as(c_int, 266) => {
                blk_1: {
                    switch (e) {
                        fnm_t => {
                            return strcmp(q.*.fnm, r.*.fnm);
                        },
                        typ_t => {
                            return strcmp(q.*.typ, r.*.typ);
                        },
                        txt_t => {
                            return strcmp(q.*.txt, r.*.txt);
                        },
                        fct_t => {
                            return strcmp(fct_which(q), fct_which(r));
                        },
                        nxt_t => {
                            return if (q.*.nxt == r) @as(c_int, 0) else @as(c_int, 1);
                        },
                        prv_t => {
                            return if (q.*.prv == r) @as(c_int, 0) else @as(c_int, 1);
                        },
                        bound_t => {
                            return if (q.*.bound == r) @as(c_int, 0) else @as(c_int, 1);
                        },
                        jmp_t => {
                            return if (q.*.jmp == r) @as(c_int, 0) else @as(c_int, 1);
                        },
                        lnr_t, seq_t, mark_t, curly_t, round_t, bracket_t, len_t => {
                            if (op == @as(c_int, 265)) {
                                blk_2: {
                                    switch (e) {
                                        lnr_t => {
                                            return if (q.*.lnr == r.*.lnr) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        seq_t => {
                                            return if (q.*.seq == r.*.seq) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        mark_t => {
                                            return if (q.*.mark == r.*.mark) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        curly_t => {
                                            return if (@as(c_int, q.*.curly) == @as(c_int, r.*.curly)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        round_t => {
                                            return if (@as(c_int, q.*.round) == @as(c_int, r.*.round)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        bracket_t => {
                                            return if (@as(c_int, q.*.bracket) == @as(c_int, r.*.bracket)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        len_t => {
                                            return if (@as(c_int, q.*.len) == @as(c_int, r.*.len)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        txt_t => {
                                            return if (atoi(q.*.txt) == atoi(r.*.txt)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        else => {
                                            _ = fprintf(__stderrp, "error: invalid use of %s in constraint\n", @constCast("=="));
                                            break :blk_2;
                                        },
                                    }
                                }
                            } else {
                                blk_2: {
                                    switch (e) {
                                        lnr_t => {
                                            return if (q.*.lnr != r.*.lnr) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        seq_t => {
                                            return if (q.*.seq != r.*.seq) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        mark_t => {
                                            return if (q.*.mark != r.*.mark) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        curly_t => {
                                            return if (@as(c_int, q.*.curly) != @as(c_int, r.*.curly)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        round_t => {
                                            return if (@as(c_int, q.*.round) != @as(c_int, r.*.round)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        bracket_t => {
                                            return if (@as(c_int, q.*.bracket) != @as(c_int, r.*.bracket)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        len_t => {
                                            return if (@as(c_int, q.*.len) != @as(c_int, r.*.len)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        txt_t => {
                                            return if (atoi(q.*.txt) != atoi(r.*.txt)) @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        else => {
                                            _ = fprintf(__stderrp, "error: invalid use of %s in constraint\n", @constCast("!="));
                                            break :blk_2;
                                        },
                                    }
                                }
                            }
                            break :blk_1;
                        },
                        else => {
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            @as(c_int, 267) => {
                blk_1: {
                    switch (e) {
                        lnr_t => {
                            return if (q.*.lnr > r.*.lnr) @as(c_int, 0) else @as(c_int, 1);
                        },
                        seq_t => {
                            return if (q.*.seq > r.*.seq) @as(c_int, 0) else @as(c_int, 1);
                        },
                        mark_t => {
                            return if (q.*.mark > r.*.mark) @as(c_int, 0) else @as(c_int, 1);
                        },
                        curly_t => {
                            return if (@as(c_int, q.*.curly) > @as(c_int, r.*.curly)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        round_t => {
                            return if (@as(c_int, q.*.round) > @as(c_int, r.*.round)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        bracket_t => {
                            return if (@as(c_int, q.*.bracket) > @as(c_int, r.*.bracket)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        len_t => {
                            return if (@as(c_int, q.*.len) > @as(c_int, r.*.len)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        txt_t => {
                            return if (atoi(q.*.txt) > atoi(r.*.txt)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ = fprintf(__stderrp, "error: invalid use of %s in constraint\n", @constCast(">"));
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            @as(c_int, 268) => {
                blk_1: {
                    switch (e) {
                        lnr_t => {
                            return if (q.*.lnr < r.*.lnr) @as(c_int, 0) else @as(c_int, 1);
                        },
                        seq_t => {
                            return if (q.*.seq < r.*.seq) @as(c_int, 0) else @as(c_int, 1);
                        },
                        mark_t => {
                            return if (q.*.mark < r.*.mark) @as(c_int, 0) else @as(c_int, 1);
                        },
                        curly_t => {
                            return if (@as(c_int, q.*.curly) < @as(c_int, r.*.curly)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        round_t => {
                            return if (@as(c_int, q.*.round) < @as(c_int, r.*.round)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        bracket_t => {
                            return if (@as(c_int, q.*.bracket) < @as(c_int, r.*.bracket)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        len_t => {
                            return if (@as(c_int, q.*.len) < @as(c_int, r.*.len)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        txt_t => {
                            return if (atoi(q.*.txt) < atoi(r.*.txt)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ = fprintf(__stderrp, "error: invalid use of %s in constraint\n", @constCast("<"));
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            @as(c_int, 269) => {
                blk_1: {
                    switch (e) {
                        lnr_t => {
                            return if (q.*.lnr >= r.*.lnr) @as(c_int, 0) else @as(c_int, 1);
                        },
                        seq_t => {
                            return if (q.*.seq >= r.*.seq) @as(c_int, 0) else @as(c_int, 1);
                        },
                        mark_t => {
                            return if (q.*.mark >= r.*.mark) @as(c_int, 0) else @as(c_int, 1);
                        },
                        curly_t => {
                            return if (@as(c_int, q.*.curly) >= @as(c_int, r.*.curly)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        round_t => {
                            return if (@as(c_int, q.*.round) >= @as(c_int, r.*.round)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        bracket_t => {
                            return if (@as(c_int, q.*.bracket) >= @as(c_int, r.*.bracket)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        len_t => {
                            return if (@as(c_int, q.*.len) >= @as(c_int, r.*.len)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        txt_t => {
                            return if (atoi(q.*.txt) >= atoi(r.*.txt)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ = fprintf(__stderrp, "error: invalid use of %s in constraint\n", @constCast(">="));
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            @as(c_int, 270) => {
                blk_1: {
                    switch (e) {
                        lnr_t => {
                            return if (q.*.lnr <= r.*.lnr) @as(c_int, 0) else @as(c_int, 1);
                        },
                        seq_t => {
                            return if (q.*.seq <= r.*.seq) @as(c_int, 0) else @as(c_int, 1);
                        },
                        mark_t => {
                            return if (q.*.mark <= r.*.mark) @as(c_int, 0) else @as(c_int, 1);
                        },
                        curly_t => {
                            return if (@as(c_int, q.*.curly) <= @as(c_int, r.*.curly)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        round_t => {
                            return if (@as(c_int, q.*.round) <= @as(c_int, r.*.round)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        bracket_t => {
                            return if (@as(c_int, q.*.bracket) <= @as(c_int, r.*.bracket)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        len_t => {
                            return if (@as(c_int, q.*.len) <= @as(c_int, r.*.len)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        txt_t => {
                            return if (atoi(q.*.txt) <= atoi(r.*.txt)) @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ = fprintf(__stderrp, "error: invalid use of %s in constraint\n", @constCast("<="));
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    _ = fprintf(__stderrp, "error: invalid operator (%d) in constraint\n", op);
    return 1;
}
pub fn field_type(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    blk: {
        switch (@as(c_int, s[@as(c_int, 0)])) {
            @as(c_int, 'b') => {
                if (strcmp(s, "bound") == @as(c_int, 0)) {
                    return bound_t;
                }
                return if (strcmp(s, "bracket") == @as(c_int, 0)) bracket_t else @as(c_int, 0);
            },
            @as(c_int, 'c') => {
                return if (strcmp(s, "curly") == @as(c_int, 0)) curly_t else @as(c_int, 0);
            },
            @as(c_int, 'f') => {
                if (strcmp(s, "fct") == @as(c_int, 0)) {
                    return fct_t;
                }
                return if (strcmp(s, "fnm") == @as(c_int, 0)) fnm_t else @as(c_int, 0);
            },
            @as(c_int, 'j') => {
                return if (strcmp(s, "jmp") == @as(c_int, 0)) jmp_t else @as(c_int, 0);
            },
            @as(c_int, 'l') => {
                if (strcmp(s, "len") == @as(c_int, 0)) {
                    return len_t;
                }
                return if (strcmp(s, "lnr") == @as(c_int, 0)) lnr_t else @as(c_int, 0);
            },
            @as(c_int, 'm') => {
                return if (strcmp(s, "mark") == @as(c_int, 0)) mark_t else @as(c_int, 0);
            },
            @as(c_int, 'n') => {
                return if (strcmp(s, "nxt") == @as(c_int, 0)) nxt_t else @as(c_int, 0);
            },
            @as(c_int, 'p') => {
                return if (strcmp(s, "prv") == @as(c_int, 0)) prv_t else @as(c_int, 0);
            },
            @as(c_int, 'r') => {
                return if (strcmp(s, "round") == @as(c_int, 0)) round_t else @as(c_int, 0);
            },
            @as(c_int, 's') => {
                return if (strcmp(s, "seq") == @as(c_int, 0)) seq_t else @as(c_int, 0);
            },
            @as(c_int, 't') => {
                if (strcmp(s, "txt") == @as(c_int, 0)) {
                    return txt_t;
                }
                return if (strncmp(s, "typ", 3) == @as(c_int, 0)) typ_t else @as(c_int, 0);
            },
            else => {
                break :blk;
            },
        }
    }
    return 0;
}
pub fn dot_match(arg_q: [*c]const Prim, op: c_int, arg_lft: [*c]Lextok, arg_rgt: [*c]Lextok, arg_ix: c_int) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    _ = &op;
    var lft = arg_lft;
    _ = &lft;
    var rgt = arg_rgt;
    _ = &rgt;
    var ix = arg_ix;
    _ = &ix;
    var a: [*c]u8 = null;
    _ = &a;
    var b: [*c]u8 = null;
    _ = &b;
    var r: [*c]Prim = null;
    _ = &r;
    var e: c_int = 0;
    _ = &e;
    var le: c_int = 0;
    _ = &le;
    var re: c_int = 0;
    _ = &re;
    if (lft.*.typ == @as(c_int, '.')) {
        le = field_type(lft.*.s);
        if (!(le != 0)) {
            _ = fprintf(__stderrp, "bad field type '%s'\n", lft.*.s);
            return -@as(c_int, 1);
        }
    }
    if (rgt.*.typ == @as(c_int, '.')) {
        re = field_type(rgt.*.s);
        if (!(re != 0)) {
            _ = fprintf(__stderrp, "bad field type '%s'\n", rgt.*.s);
            return -@as(c_int, 1);
        }
    }
    if (lft.*.typ == @as(c_int, ':')) {
        if (rgt.*.typ == @as(c_int, ':')) {
            e = 0;
        } else if (rgt.*.typ == @as(c_int, '.')) {
            r = bound_prim(lft.*.rgt.*.s, ix);
            e = re;
        }
        if ((lft.*.rgt != null) and ((blk: {
            const tmp = strchr(lft.*.rgt.*.s, '.');
            a = tmp;
            break :blk tmp;
        }) != null)) {
            a.* = '\x00';
            r = bound_prim(lft.*.rgt.*.s, ix);
            if (r != null) {
                e = field_type(a + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
            }
        } else if ((lft.*.rgt != null) and (lft.*.rgt.*.typ == @as(c_int, 260))) {
            r = bound_prim(lft.*.rgt.*.s, ix);
        }
    } else if (rgt.*.typ == @as(c_int, ':')) {
        if (lft.*.typ == @as(c_int, '.')) {
            r = bound_prim(rgt.*.rgt.*.s, ix);
            e = le;
        } else if ((rgt.*.rgt != null) and (rgt.*.rgt.*.typ == @as(c_int, 260))) {
            r = bound_prim(rgt.*.rgt.*.s, ix);
        }
    }
    if (((rgt.*.typ == @as(c_int, ':')) and (rgt.*.rgt != null)) and ((blk: {
        const tmp = strchr(rgt.*.rgt.*.s, '.');
        a = tmp;
        break :blk tmp;
    }) != null)) {
        a.* = '\x00';
        r = bound_prim(rgt.*.rgt.*.s, ix);
        if (r != null) {
            e = field_type(a + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
        }
    }
    if (e != 0) {
        return field_cmp(op, q, r, e);
    }
    blk: {
        switch (lft.*.typ) {
            @as(c_int, '.') => {
                a = dot_derive(q, le);
                break :blk;
            },
            @as(c_int, ':') => {
                a = bound_text(lft.*.rgt.*.s, ix);
                break :blk;
            },
            @as(c_int, 262) => {
                a = rgt.*.s;
                a = lft.*.s;
                break :blk;
            },
            else => {
                a = lft.*.s;
                break :blk;
            },
        }
    }
    blk: {
        switch (rgt.*.typ) {
            @as(c_int, '.') => {
                b = dot_derive(q, re);
                break :blk;
            },
            @as(c_int, ':') => {
                b = bound_text(rgt.*.rgt.*.s, ix);
                break :blk;
            },
            @as(c_int, 262) => {
                return regex_match(0, a);
            },
            else => {
                b = rgt.*.s;
                break :blk;
            },
        }
    }
    if (lft.*.typ == @as(c_int, 262)) {
        return regex_match(0, b);
    }
    if (!(a != null) or !(b != null)) {
        return -@as(c_int, 1);
    }
    return strcmp(a, b);
}
pub fn yylex() callconv(.c) c_int {
    var n: c_int = eval_lex();
    _ = &n;
    if (false) {
        _ = printf("yylex: %s <%d>", tokenname(n), n);
        if ((n == @as(c_int, 260)) or (n == @as(c_int, 262))) {
            _ = printf(" = '%s'", yylval.*.s);
        }
        _ = printf("\n");
    }
    last_tok = n;
    return n;
}
pub fn do_bound(arg_q: [*c]const Prim, arg_n: [*c]const Lextok, op: c_int, te_call: c_int, arg_ix: c_int) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var n = arg_n;
    _ = &n;
    _ = &op;
    _ = &te_call;
    var ix = arg_ix;
    _ = &ix;
    if (te_call != 0) {
        blk: {
            switch (op) {
                @as(c_int, 268), @as(c_int, 270), @as(c_int, 267), @as(c_int, 269) => {
                    return dot_match(q, op, n.*.lft, n.*.rgt, ix);
                },
                @as(c_int, 265) => {
                    return @intFromBool(dot_match(q, 265, n.*.lft, n.*.rgt, ix) == @as(c_int, 0));
                },
                @as(c_int, 266) => {
                    return @intFromBool(dot_match(q, 266, n.*.lft, n.*.rgt, ix) != @as(c_int, 0));
                },
                else => {
                    break :blk;
                },
            }
        }
    }
    return 0;
}
pub fn bound_reference(arg_s: [*c]u8, arg_ix: c_int) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    var r: [*c]Prim = undefined;
    _ = &r;
    var p: [*c]u8 = undefined;
    _ = &p;
    var e: c_int = -@as(c_int, 1);
    _ = &e;
    p = strchr(s, '.');
    if (p != null) {
        p.* = '\x00';
        r = bound_prim(s, ix);
        p += 1;
        if (r != null) {
            e = field_type(p);
            if (false) {
                _ = printf("%s:%d: '%s' Bound variable reference :%s . %s -- type %d --> %d\n", r.*.fnm, r.*.lnr, r.*.txt, s, p, e, r.*.curly);
            }
            p -= 1;
            p.* = '.';
            {
                switch (e) {
                    lnr_t => {
                        return r.*.lnr;
                    },
                    seq_t => {
                        return r.*.seq;
                    },
                    mark_t => {
                        return r.*.mark;
                    },
                    round_t => {
                        return r.*.round;
                    },
                    bracket_t => {
                        return r.*.bracket;
                    },
                    len_t => {
                        return r.*.len;
                    },
                    curly_t => {
                        return r.*.curly;
                    },
                    else => {
                        _ = fprintf(__stderrp, "error: bad field (non-int) of bound var in constraint (%s)\n", s);
                        return -@as(c_int, 1);
                    },
                }
            }
        }
        p -= 1;
        p.* = '.';
    }
    return 0;
}
pub export fn evaluate(arg_q: [*c]const Prim, arg_n: [*c]const Lextok, arg_te_call: c_int, arg_ix: c_int) c_int {
    var q = arg_q;
    _ = &q;
    var n = arg_n;
    _ = &n;
    var te_call = arg_te_call;
    _ = &te_call;
    var ix = arg_ix;
    _ = &ix;
    var rval: c_int = 0;
    _ = &rval;
    if (n != null) {
        blk: {
            switch (n.*.typ) {
                @as(c_int, '+') => {
                    rval = evaluate(q, n.*.lft, te_call, ix) + evaluate(q, n.*.rgt, te_call, ix);
                    break :blk;
                },
                @as(c_int, '!') => {
                    rval = @intFromBool(!(evaluate(q, n.*.rgt, te_call, ix) != 0));
                    break :blk;
                },
                @as(c_int, '-') => {
                    if (n.*.lft != null) {
                        rval = evaluate(q, n.*.lft, te_call, ix) - evaluate(q, n.*.rgt, te_call, ix);
                    } else {
                        rval = -evaluate(q, n.*.rgt, te_call, ix);
                    }
                    break :blk;
                },
                @as(c_int, '*') => {
                    rval = evaluate(q, n.*.lft, te_call, ix) * evaluate(q, n.*.rgt, te_call, ix);
                    break :blk;
                },
                @as(c_int, '/') => {
                    rval = evaluate(q, n.*.rgt, te_call, ix);
                    if (rval == @as(c_int, 0)) {
                        _ = fprintf(__stderrp, "error: divsion by zero\n");
                    } else {
                        rval = @divTrunc(evaluate(q, n.*.lft, te_call, ix), rval);
                    }
                    break :blk;
                },
                @as(c_int, '%') => {
                    rval = evaluate(q, n.*.rgt, te_call, ix);
                    if (rval == @as(c_int, 0)) {
                        _ = fprintf(__stderrp, "error: modulo of zero\n");
                    } else {
                        rval = __helpers.signed_remainder(evaluate(q, n.*.lft, te_call, ix), rval);
                    }
                    break :blk;
                },
                @as(c_int, 263) => {
                    rval = @intFromBool((evaluate(q, n.*.lft, te_call, ix) != 0) or (evaluate(q, n.*.rgt, te_call, ix) != 0));
                    break :blk;
                },
                @as(c_int, 264) => {
                    rval = @intFromBool((evaluate(q, n.*.lft, te_call, ix) != 0) and (evaluate(q, n.*.rgt, te_call, ix) != 0));
                    break :blk;
                },
                @as(c_int, 265) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = do_bound(q, n, 265, te_call, ix);
                        break :blk;
                    }
                    if ((((n.*.rgt.*.typ == @as(c_int, 260)) or (n.*.rgt.*.typ == @as(c_int, 262))) or (n.*.lft.*.typ == @as(c_int, 260))) or (n.*.lft.*.typ == @as(c_int, 262))) {
                        rval = @intFromBool(dot_match(q, 265, n.*.lft, n.*.rgt, ix) == @as(c_int, 0));
                    } else {
                        rval = @intFromBool(evaluate(q, n.*.lft, te_call, ix) == evaluate(q, n.*.rgt, te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 266) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = do_bound(q, n, 266, te_call, ix);
                        break :blk;
                    }
                    if ((((n.*.rgt.*.typ == @as(c_int, 260)) or (n.*.rgt.*.typ == @as(c_int, 262))) or (n.*.lft.*.typ == @as(c_int, 260))) or (n.*.lft.*.typ == @as(c_int, 262))) {
                        rval = @intFromBool(dot_match(q, 266, n.*.lft, n.*.rgt, ix) != @as(c_int, 0));
                    } else {
                        rval = @intFromBool(evaluate(q, n.*.lft, te_call, ix) != evaluate(q, n.*.rgt, te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 267) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = @intFromBool(dot_match(q, n.*.typ, n.*.lft, n.*.rgt, ix) == @as(c_int, 0));
                    } else {
                        rval = @intFromBool(evaluate(q, n.*.lft, te_call, ix) > evaluate(q, n.*.rgt, te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 268) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = @intFromBool(dot_match(q, n.*.typ, n.*.lft, n.*.rgt, ix) == @as(c_int, 0));
                    } else {
                        rval = @intFromBool(evaluate(q, n.*.lft, te_call, ix) < evaluate(q, n.*.rgt, te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 269) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = @intFromBool(dot_match(q, n.*.typ, n.*.lft, n.*.rgt, ix) == @as(c_int, 0));
                    } else {
                        rval = @intFromBool(evaluate(q, n.*.lft, te_call, ix) >= evaluate(q, n.*.rgt, te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 270) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = @intFromBool(dot_match(q, n.*.typ, n.*.lft, n.*.rgt, ix) == @as(c_int, 0));
                    } else {
                        rval = @intFromBool(evaluate(q, n.*.lft, te_call, ix) <= evaluate(q, n.*.rgt, te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, '.') => {
                    if ((!(n.*.s != null) and (n.*.rgt != null)) and (n.*.rgt.*.s != null)) {
                        rval = lookup(q, n.*.rgt.*.s);
                    } else {
                        rval = lookup(q, n.*.s);
                    }
                    break :blk;
                },
                @as(c_int, 259) => {
                    rval = n.*.val;
                    break :blk;
                },
                @as(c_int, 258) => {
                    rval = nr_marks(n.*.rgt.*.val);
                    break :blk;
                },
                @as(c_int, ':') => {
                    if (((n.*.rgt != null) and (n.*.rgt.*.s != null)) and (@as(?*anyopaque, @ptrCast(@alignCast(strchr(n.*.rgt.*.s, '.')))) != @as(?*anyopaque, null))) {
                        rval = bound_reference(n.*.rgt.*.s, ix);
                    } else {
                        _ = fprintf(__stderrp, "%s:%d (%s) invalid use of ':', expect int, saw string (%s %s)\n", q.*.fnm, q.*.lnr, q.*.txt, if (n.*.lft != null) n.*.lft.*.s else @constCast(""), if (n.*.rgt != null) n.*.rgt.*.s else @constCast(""));
                    }
                    break :blk;
                },
                else => {
                    _ = fprintf(__stderrp, "expr: unknown type %d\n", n.*.typ);
                    break :blk;
                },
            }
        }
    }
    return rval;
}
pub export fn prep_eval() [*c]Lextok {
    var rval: [*c]Lextok = null;
    _ = &rval;
    parse_error = 0;
    iscan = 0;
    if (yyparse() != 0) {
        rval = e_tree;
    }
    iscan = 0;
    return rval;
}
pub export fn do_eval(arg_q: [*c]const Prim, ix: c_int) c_int {
    var q = arg_q;
    _ = &q;
    _ = &ix;
    if (parse_error != 0) {
        return 0;
    }
    return evaluate(q, e_tree, 0, ix);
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
pub const __ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__ = __helpers.promote_int_literal(c_int, 150000, .decimal);
pub const __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__ = __helpers.promote_int_literal(c_int, 150000, .decimal);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:51:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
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
pub const __null_unspecified = @compileError("unable to translate C expr: unexpected token '_Null_unspecified'");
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
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:138:9
pub const __INTMAX_C = __helpers.l_suffix;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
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
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_longlong;
pub const __INT64_FMTd__ = "lld";
pub const __INT64_FMTi__ = "lli";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `LL`");
// <builtin>:167:9
pub const __INT64_C = __helpers.ll_suffix;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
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
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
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
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:192:9
pub const __UINT32_C = __helpers.u_suffix;
pub const __UINT32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulonglong;
pub const __UINT64_FMTo__ = "llo";
pub const __UINT64_FMTu__ = "llu";
pub const __UINT64_FMTx__ = "llx";
pub const __UINT64_FMTX__ = "llX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `ULL`");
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
pub const yytokentype = enum_yytokentype;
pub const yyalloc = union_yyalloc;
