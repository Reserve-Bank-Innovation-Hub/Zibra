const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __zibra_goto([*c]const u8) void;
pub extern fn __zibra_label([*c]const u8) void;
pub extern fn __zibra_inf() f64;
pub extern fn __zibra_fabsl(c_longdouble) c_longdouble;
pub extern fn __zibra_infl() c_longdouble;
pub extern fn __snprintf_chk([*c]u8, c_ulong, c_int, c_ulong, [*c]const u8, ...) c_int;
pub extern fn __zibra_object_size(?*const anyopaque, c_int) c_ulong;
pub extern fn __memset_chk(?*anyopaque, c_int, c_ulong, c_ulong) ?*anyopaque;
pub extern fn __strcpy_chk([*c]u8, [*c]const u8, c_ulong) [*c]u8;
pub extern fn __strncpy_chk([*c]u8, [*c]const u8, c_ulong, c_ulong) [*c]u8;
pub extern fn __strcat_chk([*c]u8, [*c]const u8, c_ulong) [*c]u8;
pub extern fn __sprintf_chk([*c]u8, c_int, c_ulong, [*c]const u8, ...) c_int;
pub extern fn __memcpy_chk(?*anyopaque, ?*const anyopaque, c_ulong, c_ulong) ?*anyopaque;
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
    pub const show_error = __root.show_error;
    pub const yy_symbol_value_print = __root.yy_symbol_value_print;
    pub const yy_symbol_print = __root.yy_symbol_print;
    pub const dump_graph = __root.dump_graph;
    pub const what_type = __root.what_type;
    pub const prep_prog = __root.prep_prog;
    pub const srget = __root.__srget;
    pub const svfscanf = __root.__svfscanf;
    pub const unlocked = __root.getc_unlocked;
    pub const line = __root.show_line;
    pub const @"error" = __root.show_error;
    pub const print = __root.yy_symbol_value_print;
    pub const graph = __root.dump_graph;
    pub const @"type" = __root.what_type;
    pub const prog = __root.prep_prog;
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:317:20: warning: struct demoted to opaque type - has bitfield
pub const struct___darwin_fp_control = opaque {};
pub const __darwin_fp_control_t = struct___darwin_fp_control;
// intermediate/targets/x86_64-macos/src/cobra_prog.c:332:20: warning: struct demoted to opaque type - has bitfield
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:372:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_float_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:407:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_i386_avx_state = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:451:29: warning: struct demoted to opaque type - has opaque field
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:538:13: warning: struct demoted to opaque type - has bitfield
pub const struct___last_branch_record = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:547:13: warning: struct demoted to opaque type - has bitfield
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:591:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_float_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:634:29: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_x86_avx_state64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:694:29: warning: struct demoted to opaque type - has opaque field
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:817:35: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:823:33: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:829:36: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_32 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:835:36: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:841:36: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:847:34: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:853:34: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx64_full = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:859:37: warning: struct demoted to opaque type - has opaque field
pub const struct___darwin_mcontext_avx512_64 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:865:37: warning: struct demoted to opaque type - has opaque field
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1245:16: warning: struct demoted to opaque type - has bitfield
const struct_unnamed_2 = opaque {};
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1249:4: warning: union demoted to opaque type - has opaque field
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1406:14: warning: unsupported type: 'void (^)(void)'
pub const atexit_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1406:5

// intermediate/targets/x86_64-macos/src/cobra_prog.c:1408:38: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const bsearch_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1407:7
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
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1431:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const heapsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1430:5
pub extern fn mergesort(__base: ?*anyopaque, __nel: usize, __width: usize, __compar: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) c_int;
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1436:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const mergesort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1435:5
pub extern fn psort(__base: ?*anyopaque, __nel: usize, __width: usize, __compar: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1442:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const psort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1441:6
pub extern fn psort_r(__base: ?*anyopaque, __nel: usize, __width: usize, ?*anyopaque, __compar: ?*const fn (?*anyopaque, ?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1448:22: warning: unsupported type: 'int (^)(const void *, const void *)'
pub const qsort_b = @compileError("unable to resolve prototype of function");
// intermediate/targets/x86_64-macos/src/cobra_prog.c:1447:6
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
    pub const do_eval = __root.do_eval;
    pub const evaluate = __root.evaluate;
    pub const matches_suppress = __root.matches_suppress;
    pub const release_el = __root.release_el;
    pub const get_field = __root.get_field;
    pub const ref_at_type = __root.ref_at_type;
    pub const dot_chain = __root.dot_chain;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
    pub const el = __root.release_el;
    pub const field = __root.get_field;
    pub const @"type" = __root.ref_at_type;
    pub const chain = __root.dot_chain;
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
    pub const incr_aname_el = __root.incr_aname_el;
    pub const array_unify = __root.array_unify;
    pub const set_aname = __root.set_aname;
    pub const add_return = __root.add_return;
    pub const replace_break = __root.replace_break;
    pub const replace_continue = __root.replace_continue;
    pub const mk_foreach_token_in_pattern = __root.mk_foreach_token_in_pattern;
    pub const mk_foreach = __root.mk_foreach;
    pub const mk_for = __root.mk_for;
    pub const check_global = __root.check_global;
    pub const mk_lab = __root.mk_lab;
    pub const fixstr = __root.fixstr;
    pub const tok2txt = __root.tok2txt;
    pub const draw_ast = __root.draw_ast;
    pub const opt_fsm = __root.opt_fsm;
    pub const draw_fsm = __root.draw_fsm;
    pub const fix_while = __root.fix_while;
    pub const add_fct = __root.add_fct;
    pub const find_fct = __root.find_fct;
    pub const mk_fsm = __root.mk_fsm;
    pub const set_var = __root.set_var;
    pub const format_string = __root.format_string;
    pub const addargs = __root.addargs;
    pub const push_context = __root.push_context;
    pub const count_commas = __root.count_commas;
    pub const new_global = __root.new_global;
    pub const handle_global = __root.handle_global;
    pub const set_string_type = __root.set_string_type;
    pub const convert_prog2eval = __root.convert_prog2eval;
    pub const dup_tree = __root.dup_tree;
    pub const clr_marks = __root.clr_marks;
    pub const streamable = __root.streamable;
    pub const has_stop_cmd = __root.has_stop_cmd;
    pub const tree = __root.dump_tree;
    pub const el = __root.incr_aname_el;
    pub const unify = __root.array_unify;
    pub const aname = __root.set_aname;
    pub const @"return" = __root.add_return;
    pub const @"break" = __root.replace_break;
    pub const @"continue" = __root.replace_continue;
    pub const foreach = __root.mk_foreach;
    pub const @"for" = __root.mk_for;
    pub const global = __root.check_global;
    pub const lab = __root.mk_lab;
    pub const ast = __root.draw_ast;
    pub const fsm = __root.opt_fsm;
    pub const @"while" = __root.fix_while;
    pub const fct = __root.add_fct;
    pub const @"var" = __root.set_var;
    pub const commas = __root.count_commas;
    pub const @"type" = __root.set_string_type;
    pub const prog2eval = __root.convert_prog2eval;
    pub const marks = __root.clr_marks;
    pub const cmd = __root.has_stop_cmd;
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
    pub const str2val = __root.str2val;
    pub const val2str = __root.val2str;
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
pub extern fn have_lock(c_int) c_int;
pub extern fn is_comments_or_source() c_int;
pub extern fn matches_suppress([*c]const Prim, [*c]const u8) c_int;
pub extern fn nr_marks(c_int) c_int;
pub extern fn regex_match(c_int, [*c]const u8) c_int;
pub extern fn setexists([*c]const u8) c_int;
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
pub extern fn run_bup_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn set_cnt(c_int) void;
pub extern fn set_operation([*c]u8) void;
pub extern fn set_regex([*c]u8) void;
pub extern fn set_textmode() void;
pub extern fn set_tmpname([*c]u8, [*c]const u8, c_int) void;
pub extern fn setname([*c]u8) void;
pub extern fn show_error([*c]FILE, c_int) void;
pub extern fn undo_matches() void;
pub extern fn var_links([*c]u8, [*c]u8) void;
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
pub extern fn regerror(c_int, noalias [*c]const regex_t, noalias [*c]u8, __errbuf_size: usize) usize;
pub extern fn regexec(noalias [*c]const regex_t, noalias [*c]const u8, __nmatch: usize, noalias __pmatch: [*c]regmatch_t, c_int) c_int;
pub extern fn regfree([*c]regex_t) void;
pub extern fn regncomp(noalias [*c]regex_t, noalias [*c]const u8, __len: usize, c_int) c_int;
pub extern fn regnexec(noalias [*c]const regex_t, noalias [*c]const u8, __len: usize, __nmatch: usize, noalias __pmatch: [*c]regmatch_t, c_int) c_int;
pub extern fn regwcomp(noalias [*c]regex_t, noalias [*c]const wchar_t, c_int) c_int;
pub extern fn regwexec(noalias [*c]const regex_t, noalias [*c]const wchar_t, __nmatch: usize, noalias __pmatch: [*c]regmatch_t, c_int) c_int;
pub extern fn regwncomp(noalias [*c]regex_t, noalias [*c]const wchar_t, __len: usize, c_int) c_int;
pub extern fn regwnexec(noalias [*c]const regex_t, noalias [*c]const wchar_t, __len: usize, __nmatch: usize, noalias __pmatch: [*c]regmatch_t, c_int) c_int;
pub const float_t = f32;
pub const double_t = f64;
pub extern fn __math_errhandling() c_int;
pub extern fn __fpclassifyf(f32) c_int;
pub extern fn __fpclassifyd(f64) c_int;
pub extern fn __fpclassifyl(c_longdouble) c_int;
pub inline fn __inline_isfinitef(arg___x: f32) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool((__x == __x) and (@abs(@as(f32, __x)) != __builtin.inff()));
}
pub inline fn __inline_isfinited(arg___x: f64) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool((__x == __x) and (@abs(@as(f64, __x)) != __zibra_inf()));
}
pub inline fn __inline_isfinitel(arg___x: c_longdouble) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool((__x == __x) and (__zibra_fabsl(__x) != __zibra_infl()));
}
pub inline fn __inline_isinff(arg___x: f32) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool(@abs(@as(f32, __x)) == __builtin.inff());
}
pub inline fn __inline_isinfd(arg___x: f64) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool(@abs(@as(f64, __x)) == __zibra_inf());
}
pub inline fn __inline_isinfl(arg___x: c_longdouble) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool(__zibra_fabsl(__x) == __zibra_infl());
}
pub inline fn __inline_isnanf(arg___x: f32) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool(__x != __x);
}
pub inline fn __inline_isnand(arg___x: f64) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool(__x != __x);
}
pub inline fn __inline_isnanl(arg___x: c_longdouble) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool(__x != __x);
}
pub inline fn __inline_signbitf(arg___x: f32) c_int {
    var __x = arg___x;
    _ = &__x;
    const union_unnamed_5 = extern union {
        __f: f32,
        __u: c_uint,
    };
    _ = &union_unnamed_5;
    var __u: union_unnamed_5 = undefined;
    _ = &__u;
    __u.__f = __x;
    return @bitCast(@as(c_uint, @truncate(__u.__u >> @intCast(@as(c_uint, 31)))));
}
pub inline fn __inline_signbitd(arg___x: f64) c_int {
    var __x = arg___x;
    _ = &__x;
    const union_unnamed_6 = extern union {
        __f: f64,
        __u: c_ulonglong,
    };
    _ = &union_unnamed_6;
    var __u: union_unnamed_6 = undefined;
    _ = &__u;
    __u.__f = __x;
    return @bitCast(@as(c_uint, @truncate(__u.__u >> @intCast(@as(c_ulonglong, 63)))));
}
pub inline fn __inline_signbitl(arg___x: c_longdouble) c_int {
    var __x = arg___x;
    _ = &__x;
    const struct_unnamed_8 = extern struct {
        __m: c_ulonglong,
        __sexp: c_ushort,
    };
    _ = &struct_unnamed_8;
    const union_unnamed_7 = extern union {
        __ld: c_longdouble,
        __p: struct_unnamed_8,
    };
    _ = &union_unnamed_7;
    var __u: union_unnamed_7 = undefined;
    _ = &__u;
    __u.__ld = __x;
    return @as(c_int, __u.__p.__sexp) >> @intCast(@as(c_int, 15));
}
pub inline fn __inline_isnormalf(arg___x: f32) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool((__inline_isfinitef(__x) != 0) and (@abs(@as(f32, __x)) >= @as(f32, 0.0)));
}
pub inline fn __inline_isnormald(arg___x: f64) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool((__inline_isfinited(__x) != 0) and (@abs(@as(f64, __x)) >= @as(f64, 0.000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022250738585072014)));
}
pub inline fn __inline_isnormall(arg___x: c_longdouble) c_int {
    var __x = arg___x;
    _ = &__x;
    return @intFromBool((__inline_isfinitel(__x) != 0) and (__zibra_fabsl(__x) >= @as(c_longdouble, 0.0)));
}
pub extern fn acosf(f32) f32;
pub extern fn acos(f64) f64;
pub extern fn acosl(c_longdouble) c_longdouble;
pub extern fn asinf(f32) f32;
pub extern fn asin(f64) f64;
pub extern fn asinl(c_longdouble) c_longdouble;
pub extern fn atanf(f32) f32;
pub extern fn atan(f64) f64;
pub extern fn atanl(c_longdouble) c_longdouble;
pub extern fn atan2f(f32, f32) f32;
pub extern fn atan2(f64, f64) f64;
pub extern fn atan2l(c_longdouble, c_longdouble) c_longdouble;
pub extern fn cosf(f32) f32;
pub extern fn cos(f64) f64;
pub extern fn cosl(c_longdouble) c_longdouble;
pub extern fn sinf(f32) f32;
pub extern fn sin(f64) f64;
pub extern fn sinl(c_longdouble) c_longdouble;
pub extern fn tanf(f32) f32;
pub extern fn tan(f64) f64;
pub extern fn tanl(c_longdouble) c_longdouble;
pub extern fn acoshf(f32) f32;
pub extern fn acosh(f64) f64;
pub extern fn acoshl(c_longdouble) c_longdouble;
pub extern fn asinhf(f32) f32;
pub extern fn asinh(f64) f64;
pub extern fn asinhl(c_longdouble) c_longdouble;
pub extern fn atanhf(f32) f32;
pub extern fn atanh(f64) f64;
pub extern fn atanhl(c_longdouble) c_longdouble;
pub extern fn coshf(f32) f32;
pub extern fn cosh(f64) f64;
pub extern fn coshl(c_longdouble) c_longdouble;
pub extern fn sinhf(f32) f32;
pub extern fn sinh(f64) f64;
pub extern fn sinhl(c_longdouble) c_longdouble;
pub extern fn tanhf(f32) f32;
pub extern fn tanh(f64) f64;
pub extern fn tanhl(c_longdouble) c_longdouble;
pub extern fn expf(f32) f32;
pub extern fn exp(f64) f64;
pub extern fn expl(c_longdouble) c_longdouble;
pub extern fn exp2f(f32) f32;
pub extern fn exp2(f64) f64;
pub extern fn exp2l(c_longdouble) c_longdouble;
pub extern fn expm1f(f32) f32;
pub extern fn expm1(f64) f64;
pub extern fn expm1l(c_longdouble) c_longdouble;
pub extern fn logf(f32) f32;
pub extern fn log(f64) f64;
pub extern fn logl(c_longdouble) c_longdouble;
pub extern fn log10f(f32) f32;
pub extern fn log10(f64) f64;
pub extern fn log10l(c_longdouble) c_longdouble;
pub extern fn log2f(f32) f32;
pub extern fn log2(f64) f64;
pub extern fn log2l(c_longdouble) c_longdouble;
pub extern fn log1pf(f32) f32;
pub extern fn log1p(f64) f64;
pub extern fn log1pl(c_longdouble) c_longdouble;
pub extern fn logbf(f32) f32;
pub extern fn logb(f64) f64;
pub extern fn logbl(c_longdouble) c_longdouble;
pub extern fn modff(f32, [*c]f32) f32;
pub extern fn modf(f64, [*c]f64) f64;
pub extern fn modfl(c_longdouble, [*c]c_longdouble) c_longdouble;
pub extern fn ldexpf(f32, c_int) f32;
pub extern fn ldexp(f64, c_int) f64;
pub extern fn ldexpl(c_longdouble, c_int) c_longdouble;
pub extern fn frexpf(f32, [*c]c_int) f32;
pub extern fn frexp(f64, [*c]c_int) f64;
pub extern fn frexpl(c_longdouble, [*c]c_int) c_longdouble;
pub extern fn ilogbf(f32) c_int;
pub extern fn ilogb(f64) c_int;
pub extern fn ilogbl(c_longdouble) c_int;
pub extern fn scalbnf(f32, c_int) f32;
pub extern fn scalbn(f64, c_int) f64;
pub extern fn scalbnl(c_longdouble, c_int) c_longdouble;
pub extern fn scalblnf(f32, c_long) f32;
pub extern fn scalbln(f64, c_long) f64;
pub extern fn scalblnl(c_longdouble, c_long) c_longdouble;
pub extern fn fabsf(f32) f32;
pub extern fn fabs(f64) f64;
pub extern fn fabsl(c_longdouble) c_longdouble;
pub extern fn cbrtf(f32) f32;
pub extern fn cbrt(f64) f64;
pub extern fn cbrtl(c_longdouble) c_longdouble;
pub extern fn hypotf(f32, f32) f32;
pub extern fn hypot(f64, f64) f64;
pub extern fn hypotl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn powf(f32, f32) f32;
pub extern fn pow(f64, f64) f64;
pub extern fn powl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn sqrtf(f32) f32;
pub extern fn sqrt(f64) f64;
pub extern fn sqrtl(c_longdouble) c_longdouble;
pub extern fn erff(f32) f32;
pub extern fn erf(f64) f64;
pub extern fn erfl(c_longdouble) c_longdouble;
pub extern fn erfcf(f32) f32;
pub extern fn erfc(f64) f64;
pub extern fn erfcl(c_longdouble) c_longdouble;
pub extern fn lgammaf(f32) f32;
pub extern fn lgamma(f64) f64;
pub extern fn lgammal(c_longdouble) c_longdouble;
pub extern fn tgammaf(f32) f32;
pub extern fn tgamma(f64) f64;
pub extern fn tgammal(c_longdouble) c_longdouble;
pub extern fn ceilf(f32) f32;
pub extern fn ceil(f64) f64;
pub extern fn ceill(c_longdouble) c_longdouble;
pub extern fn floorf(f32) f32;
pub extern fn floor(f64) f64;
pub extern fn floorl(c_longdouble) c_longdouble;
pub extern fn nearbyintf(f32) f32;
pub extern fn nearbyint(f64) f64;
pub extern fn nearbyintl(c_longdouble) c_longdouble;
pub extern fn rintf(f32) f32;
pub extern fn rint(f64) f64;
pub extern fn rintl(c_longdouble) c_longdouble;
pub extern fn lrintf(f32) c_long;
pub extern fn lrint(f64) c_long;
pub extern fn lrintl(c_longdouble) c_long;
pub extern fn roundf(f32) f32;
pub extern fn round(f64) f64;
pub extern fn roundl(c_longdouble) c_longdouble;
pub extern fn lroundf(f32) c_long;
pub extern fn lround(f64) c_long;
pub extern fn lroundl(c_longdouble) c_long;
pub extern fn llrintf(f32) c_longlong;
pub extern fn llrint(f64) c_longlong;
pub extern fn llrintl(c_longdouble) c_longlong;
pub extern fn llroundf(f32) c_longlong;
pub extern fn llround(f64) c_longlong;
pub extern fn llroundl(c_longdouble) c_longlong;
pub extern fn truncf(f32) f32;
pub extern fn trunc(f64) f64;
pub extern fn truncl(c_longdouble) c_longdouble;
pub extern fn fmodf(f32, f32) f32;
pub extern fn fmod(f64, f64) f64;
pub extern fn fmodl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn remainderf(f32, f32) f32;
pub extern fn remainder(f64, f64) f64;
pub extern fn remainderl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn remquof(f32, f32, [*c]c_int) f32;
pub extern fn remquo(f64, f64, [*c]c_int) f64;
pub extern fn remquol(c_longdouble, c_longdouble, [*c]c_int) c_longdouble;
pub extern fn copysignf(f32, f32) f32;
pub extern fn copysign(f64, f64) f64;
pub extern fn copysignl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn nanf([*c]const u8) f32;
pub extern fn nan([*c]const u8) f64;
pub extern fn nanl([*c]const u8) c_longdouble;
pub extern fn nextafterf(f32, f32) f32;
pub extern fn nextafter(f64, f64) f64;
pub extern fn nextafterl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn nexttoward(f64, c_longdouble) f64;
pub extern fn nexttowardf(f32, c_longdouble) f32;
pub extern fn nexttowardl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn fdimf(f32, f32) f32;
pub extern fn fdim(f64, f64) f64;
pub extern fn fdiml(c_longdouble, c_longdouble) c_longdouble;
pub extern fn fmaxf(f32, f32) f32;
pub extern fn fmax(f64, f64) f64;
pub extern fn fmaxl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn fminf(f32, f32) f32;
pub extern fn fmin(f64, f64) f64;
pub extern fn fminl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn fmaf(f32, f32, f32) f32;
pub extern fn fma(f64, f64, f64) f64;
pub extern fn fmal(c_longdouble, c_longdouble, c_longdouble) c_longdouble;
pub extern fn __inff() f32;
pub extern fn __inf() f64;
pub extern fn __infl() c_longdouble;
pub extern fn __nan() f32;
pub extern fn __exp10f(f32) f32;
pub extern fn __exp10(f64) f64;
pub extern fn __cospif(f32) f32;
pub extern fn __cospi(f64) f64;
pub extern fn __sinpif(f32) f32;
pub extern fn __sinpi(f64) f64;
pub extern fn __tanpif(f32) f32;
pub extern fn __tanpi(f64) f64;
pub extern fn __fabsf16(f16) f16;
pub extern fn __hypotf16(f16, f16) f16;
pub extern fn __sqrtf16(f16) f16;
pub extern fn __ceilf16(f16) f16;
pub extern fn __floorf16(f16) f16;
pub extern fn __rintf16(f16) f16;
pub extern fn __roundf16(f16) f16;
pub extern fn __truncf16(f16) f16;
pub extern fn __copysignf16(f16, f16) f16;
pub extern fn __nextafterf16(f16, f16) f16;
pub extern fn __fmaxf16(f16, f16) f16;
pub extern fn __fminf16(f16, f16) f16;
pub extern fn __fmaf16(f16, f16, f16) f16;
pub const struct___float2 = extern struct {
    __sinval: f32,
    __cosval: f32,
};
pub const struct___double2 = extern struct {
    __sinval: f64,
    __cosval: f64,
};
pub extern fn __sincosf_stret(f32) struct___float2;
pub extern fn __sincos_stret(f64) struct___double2;
pub extern fn __sincospif_stret(f32) struct___float2;
pub extern fn __sincospi_stret(f64) struct___double2;
pub inline fn __sincosf(arg___x: f32, arg___sinp: [*c]f32, arg___cosp: [*c]f32) void {
    var __x = arg___x;
    _ = &__x;
    var __sinp = arg___sinp;
    _ = &__sinp;
    var __cosp = arg___cosp;
    _ = &__cosp;
    const __stret: struct___float2 = __sincosf_stret(__x);
    _ = &__stret;
    __sinp.* = __stret.__sinval;
    __cosp.* = __stret.__cosval;
}
pub inline fn __sincos(arg___x: f64, arg___sinp: [*c]f64, arg___cosp: [*c]f64) void {
    var __x = arg___x;
    _ = &__x;
    var __sinp = arg___sinp;
    _ = &__sinp;
    var __cosp = arg___cosp;
    _ = &__cosp;
    const __stret: struct___double2 = __sincos_stret(__x);
    _ = &__stret;
    __sinp.* = __stret.__sinval;
    __cosp.* = __stret.__cosval;
}
pub inline fn __sincospif(arg___x: f32, arg___sinp: [*c]f32, arg___cosp: [*c]f32) void {
    var __x = arg___x;
    _ = &__x;
    var __sinp = arg___sinp;
    _ = &__sinp;
    var __cosp = arg___cosp;
    _ = &__cosp;
    const __stret: struct___float2 = __sincospif_stret(__x);
    _ = &__stret;
    __sinp.* = __stret.__sinval;
    __cosp.* = __stret.__cosval;
}
pub inline fn __sincospi(arg___x: f64, arg___sinp: [*c]f64, arg___cosp: [*c]f64) void {
    var __x = arg___x;
    _ = &__x;
    var __sinp = arg___sinp;
    _ = &__sinp;
    var __cosp = arg___cosp;
    _ = &__cosp;
    const __stret: struct___double2 = __sincospi_stret(__x);
    _ = &__stret;
    __sinp.* = __stret.__sinval;
    __cosp.* = __stret.__cosval;
}
pub extern fn j0(f64) f64;
pub extern fn j1(f64) f64;
pub extern fn jn(c_int, f64) f64;
pub extern fn y0(f64) f64;
pub extern fn y1(f64) f64;
pub extern fn yn(c_int, f64) f64;
pub extern fn scalb(f64, f64) f64;
pub extern var signgam: c_int;
pub extern fn rinttol(f64) c_long;
pub extern fn roundtol(f64) c_long;
pub extern fn drem(f64, f64) f64;
pub extern fn finite(f64) c_int;
pub extern fn gamma(f64) f64;
pub extern fn significand(f64) f64;
pub const struct_exception = extern struct {
    type: c_int,
    name: [*c]u8,
    arg1: f64,
    arg2: f64,
    retval: f64,
};
pub extern fn array_ix(a: [*c]const u8, idx: c_int, ix: c_int) [*c]u8;
pub extern fn incr_aname_el(p: [*c]Lextok, ts: [*c]Rtype, tp: c_int, rv: [*c]Rtype, ix: c_int) c_int;
pub extern fn array_sum_el(a: [*c]const u8, e: [*c]const u8) c_int;
pub extern fn array_sz(a: [*c]const u8, ix: c_int) c_int;
pub extern fn is_aname(a: [*c]const u8, ix: c_int) c_int;
pub extern fn array_unify(qin: [*c]Lextok, cid: c_int) void;
pub extern fn eval_aname(ref_p: [*c][*c]Prim, q: [*c]Lextok, ts: [*c]Rtype, ix: c_int) void;
pub extern fn ini_arrays() void;
pub extern fn prepopulate(k: c_int, ix: c_int) void;
pub extern fn rm_aname(a: [*c]const u8, one: c_int, ix: c_int) void;
pub extern fn rm_aname_el(ref_p: [*c][*c]Prim, t: [*c]Lextok, ix: c_int) void;
pub extern fn set_aname(p: [*c]const Lextok, ts: [*c]Rtype, rv: [*c]Rtype, ix: c_int) void;
pub const TList = struct_TList;
pub const struct_TList = extern struct {
    nm: [*c]u8,
    head: [*c]Prim,
    tail: [*c]Prim,
    len: c_int,
    nxt: [*c]TList,
};
pub extern fn top([*c]const u8, c_int) [*c]Prim;
pub extern fn bot([*c]const u8, c_int) [*c]Prim;
pub extern fn obtain_el(c_int) [*c]Prim;
pub extern fn pop_top([*c]const u8, c_int) void;
pub extern fn pop_bot([*c]const u8, c_int) void;
pub extern fn add_top([*c]const u8, [*c]Prim, c_int) void;
pub extern fn add_bot([*c]const u8, [*c]Prim, c_int) void;
pub extern fn unlist([*c]const u8, c_int) void;
pub extern fn ini_lists() void;
pub extern fn release_el([*c]Prim, c_int) void;
pub extern fn llength([*c]const u8, c_int) c_int;
pub const Block = struct_Block;
pub const struct_Block = extern struct {
    btyp: c_int,
    enter: [*c]Lextok,
    leave: [*c]Lextok,
    nxt: [*c]Block,
    pub const bfree = __root.bfree;
};
pub const Cstack = struct_Cstack;
pub const struct_Cstack = extern struct {
    nm: [*c]const u8,
    formals: [*c]Lextok,
    actuals: [*c]Lextok,
    ra: [*c]Lextok,
    nxt: [*c]Cstack,
};
pub const Var_nm = struct_Var_nm;
pub const struct_Var_nm = extern struct {
    rtyp: Renum,
    h2: ulong,
    nm: [*c]const u8,
    pm: [*c]Prim,
    s: [*c]u8,
    v: f32,
    cdepth: c_int,
    nxt: [*c]Var_nm,
    pub const bad_ref = __root.bad_ref;
    pub const ref = __root.bad_ref;
};
pub const REX = struct_REX;
pub const struct_REX = extern struct {
    rexpr: [*c]regex_t,
    s: [*c]u8,
    nxt: [*c]REX,
};
pub var nr_tbl: [10][*c]u8 = [10][*c]u8{
    @constCast("0"),
    @constCast("1"),
    @constCast("2"),
    @constCast("3"),
    @constCast("4"),
    @constCast("5"),
    @constCast("6"),
    @constCast("7"),
    @constCast("8"),
    @constCast("9"),
};
pub var re_lst: [*c]REX = null;
pub var re_free: [*c]REX = null;
pub var block: [*c][*c]Block = null;
pub var b_free: [*c][*c]Block = null;
pub var cstack: [*c][*c]Cstack = null;
pub var c_free: [*c][*c]Cstack = null;
pub var v_names: [*c][*c]Var_nm = null;
pub var v_free: [*c][*c]Var_nm = null;
pub var functions: [*c]Function = null;
pub var none: Prim = @import("std").mem.zeroes(Prim);
pub var p_tree: [*c]Lextok = null;
pub var break_out: [*c]Lextok = null;
pub var break_nm: [*c]Lextok = null;
pub var in_fct_def: [*c]Lextok = null;
pub var my_tree: [*c][*c]Lextok = null;
pub var sep: [*c]Separate = null;
pub var lab_lst: [*c]Var_nm = null;
pub var has_lock: [*c]c_int = null;
pub var nest: c_int = 0;
pub var p_lnr: c_int = 1;
pub var p_seq: c_int = 1;
pub var n_blocks: c_int = 0;
pub var a_cnt: c_int = 0;
pub var v_cnt: c_int = 0;
pub var t_stop: [*c]c_int = null;
pub export var Cdepth: [*c]c_int = null;
pub const YYEMPTY: c_int = -2;
pub const YYEOF: c_int = 0;
pub const YYerror: c_int = 256;
pub const YYUNDEF: c_int = 257;
pub const NR: c_int = 258;
pub const STRING: c_int = 259;
pub const NAME: c_int = 260;
pub const IF: c_int = 261;
pub const IF2: c_int = 262;
pub const ELSE: c_int = 263;
pub const ELIF: c_int = 264;
pub const WHILE: c_int = 265;
pub const FOR: c_int = 266;
pub const FOREACH: c_int = 267;
pub const IN: c_int = 268;
pub const PRINT: c_int = 269;
pub const ARG: c_int = 270;
pub const SKIP: c_int = 271;
pub const GOTO: c_int = 272;
pub const BREAK: c_int = 273;
pub const CONTINUE: c_int = 274;
pub const STOP: c_int = 275;
pub const NEXT_T: c_int = 276;
pub const BEGIN: c_int = 277;
pub const END: c_int = 278;
pub const SIZE: c_int = 279;
pub const RETRIEVE: c_int = 280;
pub const FUNCTION: c_int = 281;
pub const CALL: c_int = 282;
pub const ROUND: c_int = 283;
pub const BRACKET: c_int = 284;
pub const CURLY: c_int = 285;
pub const LEN: c_int = 286;
pub const MARK: c_int = 287;
pub const SEQ: c_int = 288;
pub const LNR: c_int = 289;
pub const RANGE: c_int = 290;
pub const FNM: c_int = 291;
pub const FCT: c_int = 292;
pub const ITOSTR: c_int = 293;
pub const ATOI: c_int = 294;
pub const BOUND: c_int = 295;
pub const MBND_D: c_int = 296;
pub const MBND_R: c_int = 297;
pub const NXT: c_int = 298;
pub const PRV: c_int = 299;
pub const JMP: c_int = 300;
pub const UNSET: c_int = 301;
pub const RETURN: c_int = 302;
pub const RE_MATCH: c_int = 303;
pub const FIRST_T: c_int = 304;
pub const LAST_T: c_int = 305;
pub const TXT: c_int = 306;
pub const TYP: c_int = 307;
pub const NEWTOK: c_int = 308;
pub const SUBSTR: c_int = 309;
pub const GSUB: c_int = 310;
pub const INT: c_int = 311;
pub const FLOAT: c_int = 312;
pub const SPLIT: c_int = 313;
pub const SET_RANGES: c_int = 314;
pub const CPU: c_int = 315;
pub const N_CORE: c_int = 316;
pub const SUM: c_int = 317;
pub const STRLEN: c_int = 318;
pub const STRCMP: c_int = 319;
pub const STRSTR: c_int = 320;
pub const STRRSTR: c_int = 321;
pub const A_UNIFY: c_int = 322;
pub const LOCK: c_int = 323;
pub const UNLOCK: c_int = 324;
pub const ASSERT: c_int = 325;
pub const TERSE: c_int = 326;
pub const TRUE: c_int = 327;
pub const FALSE: c_int = 328;
pub const VERBOSE: c_int = 329;
pub const FCTS: c_int = 330;
pub const MARKS: c_int = 331;
pub const SAVE: c_int = 332;
pub const RESTORE: c_int = 333;
pub const RESET: c_int = 334;
pub const SRC_LN: c_int = 335;
pub const SRC_NM: c_int = 336;
pub const HASH: c_int = 337;
pub const HASHARRAY: c_int = 338;
pub const ADD_PATTERN: c_int = 339;
pub const DEL_PATTERN: c_int = 340;
pub const IS_PATTERN: c_int = 341;
pub const CP_PSET: c_int = 342;
pub const ADD_TOP: c_int = 343;
pub const ADD_BOT: c_int = 344;
pub const POP_TOP: c_int = 345;
pub const POP_BOT: c_int = 346;
pub const TOP: c_int = 347;
pub const BOT: c_int = 348;
pub const OBTAIN_EL: c_int = 349;
pub const RELEASE_EL: c_int = 350;
pub const UNLIST: c_int = 351;
pub const LLENGTH: c_int = 352;
pub const GLOBAL: c_int = 353;
pub const LIST2SET: c_int = 354;
pub const DISAMBIGUATE: c_int = 355;
pub const WITH: c_int = 356;
pub const OPEN: c_int = 357;
pub const CLOSE: c_int = 358;
pub const GETS: c_int = 359;
pub const PUTS: c_int = 360;
pub const UNLINK: c_int = 361;
pub const EXEC: c_int = 362;
pub const OR: c_int = 363;
pub const AND: c_int = 364;
pub const B_OR: c_int = 365;
pub const B_AND: c_int = 366;
pub const B_XOR: c_int = 367;
pub const EQ: c_int = 368;
pub const NE: c_int = 369;
pub const GT: c_int = 370;
pub const LT: c_int = 371;
pub const GE: c_int = 372;
pub const LE: c_int = 373;
pub const LSH: c_int = 374;
pub const RSH: c_int = 375;
pub const EXP: c_int = 376;
pub const UMIN: c_int = 377;
pub const INCR: c_int = 378;
pub const DECR: c_int = 379;
pub const enum_yytokentype = c_int;
pub const yytoken_kind_t = enum_yytokentype;
pub const YYSYMBOL_YYEMPTY: c_int = -2;
pub const YYSYMBOL_YYEOF: c_int = 0;
pub const YYSYMBOL_YYerror: c_int = 1;
pub const YYSYMBOL_YYUNDEF: c_int = 2;
pub const YYSYMBOL_NR: c_int = 3;
pub const YYSYMBOL_STRING: c_int = 4;
pub const YYSYMBOL_NAME: c_int = 5;
pub const YYSYMBOL_IF: c_int = 6;
pub const YYSYMBOL_IF2: c_int = 7;
pub const YYSYMBOL_ELSE: c_int = 8;
pub const YYSYMBOL_ELIF: c_int = 9;
pub const YYSYMBOL_WHILE: c_int = 10;
pub const YYSYMBOL_FOR: c_int = 11;
pub const YYSYMBOL_FOREACH: c_int = 12;
pub const YYSYMBOL_IN: c_int = 13;
pub const YYSYMBOL_PRINT: c_int = 14;
pub const YYSYMBOL_ARG: c_int = 15;
pub const YYSYMBOL_SKIP: c_int = 16;
pub const YYSYMBOL_GOTO: c_int = 17;
pub const YYSYMBOL_BREAK: c_int = 18;
pub const YYSYMBOL_CONTINUE: c_int = 19;
pub const YYSYMBOL_STOP: c_int = 20;
pub const YYSYMBOL_NEXT_T: c_int = 21;
pub const YYSYMBOL_BEGIN: c_int = 22;
pub const YYSYMBOL_END: c_int = 23;
pub const YYSYMBOL_SIZE: c_int = 24;
pub const YYSYMBOL_RETRIEVE: c_int = 25;
pub const YYSYMBOL_FUNCTION: c_int = 26;
pub const YYSYMBOL_CALL: c_int = 27;
pub const YYSYMBOL_ROUND: c_int = 28;
pub const YYSYMBOL_BRACKET: c_int = 29;
pub const YYSYMBOL_CURLY: c_int = 30;
pub const YYSYMBOL_LEN: c_int = 31;
pub const YYSYMBOL_MARK: c_int = 32;
pub const YYSYMBOL_SEQ: c_int = 33;
pub const YYSYMBOL_LNR: c_int = 34;
pub const YYSYMBOL_RANGE: c_int = 35;
pub const YYSYMBOL_FNM: c_int = 36;
pub const YYSYMBOL_FCT: c_int = 37;
pub const YYSYMBOL_ITOSTR: c_int = 38;
pub const YYSYMBOL_ATOI: c_int = 39;
pub const YYSYMBOL_BOUND: c_int = 40;
pub const YYSYMBOL_MBND_D: c_int = 41;
pub const YYSYMBOL_MBND_R: c_int = 42;
pub const YYSYMBOL_NXT: c_int = 43;
pub const YYSYMBOL_PRV: c_int = 44;
pub const YYSYMBOL_JMP: c_int = 45;
pub const YYSYMBOL_UNSET: c_int = 46;
pub const YYSYMBOL_RETURN: c_int = 47;
pub const YYSYMBOL_RE_MATCH: c_int = 48;
pub const YYSYMBOL_FIRST_T: c_int = 49;
pub const YYSYMBOL_LAST_T: c_int = 50;
pub const YYSYMBOL_TXT: c_int = 51;
pub const YYSYMBOL_TYP: c_int = 52;
pub const YYSYMBOL_NEWTOK: c_int = 53;
pub const YYSYMBOL_SUBSTR: c_int = 54;
pub const YYSYMBOL_GSUB: c_int = 55;
pub const YYSYMBOL_INT: c_int = 56;
pub const YYSYMBOL_FLOAT: c_int = 57;
pub const YYSYMBOL_SPLIT: c_int = 58;
pub const YYSYMBOL_SET_RANGES: c_int = 59;
pub const YYSYMBOL_CPU: c_int = 60;
pub const YYSYMBOL_N_CORE: c_int = 61;
pub const YYSYMBOL_SUM: c_int = 62;
pub const YYSYMBOL_STRLEN: c_int = 63;
pub const YYSYMBOL_STRCMP: c_int = 64;
pub const YYSYMBOL_STRSTR: c_int = 65;
pub const YYSYMBOL_STRRSTR: c_int = 66;
pub const YYSYMBOL_A_UNIFY: c_int = 67;
pub const YYSYMBOL_LOCK: c_int = 68;
pub const YYSYMBOL_UNLOCK: c_int = 69;
pub const YYSYMBOL_ASSERT: c_int = 70;
pub const YYSYMBOL_TERSE: c_int = 71;
pub const YYSYMBOL_TRUE: c_int = 72;
pub const YYSYMBOL_FALSE: c_int = 73;
pub const YYSYMBOL_VERBOSE: c_int = 74;
pub const YYSYMBOL_FCTS: c_int = 75;
pub const YYSYMBOL_MARKS: c_int = 76;
pub const YYSYMBOL_SAVE: c_int = 77;
pub const YYSYMBOL_RESTORE: c_int = 78;
pub const YYSYMBOL_RESET: c_int = 79;
pub const YYSYMBOL_SRC_LN: c_int = 80;
pub const YYSYMBOL_SRC_NM: c_int = 81;
pub const YYSYMBOL_HASH: c_int = 82;
pub const YYSYMBOL_HASHARRAY: c_int = 83;
pub const YYSYMBOL_ADD_PATTERN: c_int = 84;
pub const YYSYMBOL_DEL_PATTERN: c_int = 85;
pub const YYSYMBOL_IS_PATTERN: c_int = 86;
pub const YYSYMBOL_CP_PSET: c_int = 87;
pub const YYSYMBOL_ADD_TOP: c_int = 88;
pub const YYSYMBOL_ADD_BOT: c_int = 89;
pub const YYSYMBOL_POP_TOP: c_int = 90;
pub const YYSYMBOL_POP_BOT: c_int = 91;
pub const YYSYMBOL_TOP: c_int = 92;
pub const YYSYMBOL_BOT: c_int = 93;
pub const YYSYMBOL_OBTAIN_EL: c_int = 94;
pub const YYSYMBOL_RELEASE_EL: c_int = 95;
pub const YYSYMBOL_UNLIST: c_int = 96;
pub const YYSYMBOL_LLENGTH: c_int = 97;
pub const YYSYMBOL_GLOBAL: c_int = 98;
pub const YYSYMBOL_LIST2SET: c_int = 99;
pub const YYSYMBOL_DISAMBIGUATE: c_int = 100;
pub const YYSYMBOL_WITH: c_int = 101;
pub const YYSYMBOL_OPEN: c_int = 102;
pub const YYSYMBOL_CLOSE: c_int = 103;
pub const YYSYMBOL_GETS: c_int = 104;
pub const YYSYMBOL_PUTS: c_int = 105;
pub const YYSYMBOL_UNLINK: c_int = 106;
pub const YYSYMBOL_EXEC: c_int = 107;
pub const YYSYMBOL_108_: c_int = 108;
pub const YYSYMBOL_OR: c_int = 109;
pub const YYSYMBOL_AND: c_int = 110;
pub const YYSYMBOL_B_OR: c_int = 111;
pub const YYSYMBOL_B_AND: c_int = 112;
pub const YYSYMBOL_B_XOR: c_int = 113;
pub const YYSYMBOL_EQ: c_int = 114;
pub const YYSYMBOL_NE: c_int = 115;
pub const YYSYMBOL_GT: c_int = 116;
pub const YYSYMBOL_LT: c_int = 117;
pub const YYSYMBOL_GE: c_int = 118;
pub const YYSYMBOL_LE: c_int = 119;
pub const YYSYMBOL_LSH: c_int = 120;
pub const YYSYMBOL_RSH: c_int = 121;
pub const YYSYMBOL_EXP: c_int = 122;
pub const YYSYMBOL_123_: c_int = 123;
pub const YYSYMBOL_124_: c_int = 124;
pub const YYSYMBOL_125_: c_int = 125;
pub const YYSYMBOL_126_: c_int = 126;
pub const YYSYMBOL_127_: c_int = 127;
pub const YYSYMBOL_128_: c_int = 128;
pub const YYSYMBOL_129_: c_int = 129;
pub const YYSYMBOL_130_: c_int = 130;
pub const YYSYMBOL_UMIN: c_int = 131;
pub const YYSYMBOL_132_: c_int = 132;
pub const YYSYMBOL_INCR: c_int = 133;
pub const YYSYMBOL_DECR: c_int = 134;
pub const YYSYMBOL_135_: c_int = 135;
pub const YYSYMBOL_136_: c_int = 136;
pub const YYSYMBOL_137_: c_int = 137;
pub const YYSYMBOL_138_: c_int = 138;
pub const YYSYMBOL_139_: c_int = 139;
pub const YYSYMBOL_140_: c_int = 140;
pub const YYSYMBOL_141_: c_int = 141;
pub const YYSYMBOL_142_: c_int = 142;
pub const YYSYMBOL_143_: c_int = 143;
pub const YYSYMBOL_144_: c_int = 144;
pub const YYSYMBOL_145_: c_int = 145;
pub const YYSYMBOL_YYACCEPT: c_int = 146;
pub const YYSYMBOL_all: c_int = 147;
pub const YYSYMBOL_c_prog: c_int = 148;
pub const YYSYMBOL_prog: c_int = 149;
pub const YYSYMBOL_cmpnd_stmnt: c_int = 150;
pub const YYSYMBOL_stmnt: c_int = 151;
pub const YYSYMBOL_152_1: c_int = 152;
pub const YYSYMBOL_opt_type: c_int = 153;
pub const YYSYMBOL_b_stmnt: c_int = 154;
pub const YYSYMBOL_src_ln: c_int = 155;
pub const YYSYMBOL_t_ref: c_int = 156;
pub const YYSYMBOL_params: c_int = 157;
pub const YYSYMBOL_actuals: c_int = 158;
pub const YYSYMBOL_glob_nm: c_int = 159;
pub const YYSYMBOL_glob_list: c_int = 160;
pub const YYSYMBOL_par_list: c_int = 161;
pub const YYSYMBOL_optelse: c_int = 162;
pub const YYSYMBOL_args: c_int = 163;
pub const YYSYMBOL_b_name: c_int = 164;
pub const YYSYMBOL_expr: c_int = 165;
pub const YYSYMBOL_n_or_s: c_int = 166;
pub const YYSYMBOL_optcond: c_int = 167;
pub const YYSYMBOL_s_ref: c_int = 168;
pub const YYSYMBOL_p_ref: c_int = 169;
pub const YYSYMBOL_p_lhs: c_int = 170;
pub const YYSYMBOL_opt_dot: c_int = 171;
pub const YYSYMBOL_e_list: c_int = 172;
pub const YYSYMBOL_fld: c_int = 173;
pub const enum_yysymbol_kind_t = c_int;
pub const yysymbol_kind_t = enum_yysymbol_kind_t;
pub const yytype_int8 = i8;
pub const yytype_int16 = c_short;
pub const yytype_uint8 = u8;
pub const yytype_uint16 = c_ushort;
pub const yy_state_t = yytype_int16;
pub const yy_state_fast_t = c_int;
pub const union_yyalloc = extern union {
    yyss_alloc: yy_state_t,
    yyvs_alloc: Lexptr,
};
pub const yytranslate: [380]yytype_uint8 = [380]yytype_uint8{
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
    129,
    2,
    145,
    2,
    127,
    2,
    2,
    138,
    139,
    125,
    123,
    142,
    124,
    135,
    126,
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
    140,
    141,
    2,
    108,
    2,
    2,
    132,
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
    143,
    2,
    144,
    130,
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
    136,
    2,
    137,
    128,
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
    16,
    17,
    18,
    19,
    20,
    21,
    22,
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
    36,
    37,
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
    51,
    52,
    53,
    54,
    55,
    56,
    57,
    58,
    59,
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    67,
    68,
    69,
    70,
    71,
    72,
    73,
    74,
    75,
    76,
    77,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    85,
    86,
    87,
    88,
    89,
    90,
    91,
    92,
    93,
    94,
    95,
    96,
    97,
    98,
    99,
    100,
    101,
    102,
    103,
    104,
    105,
    106,
    107,
    109,
    110,
    111,
    112,
    113,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    131,
    133,
    134,
};
pub const yyrline: [188]yytype_int16 = [188]yytype_int16{
    0,
    167,
    167,
    169,
    171,
    172,
    180,
    185,
    191,
    192,
    198,
    202,
    202,
    220,
    221,
    223,
    224,
    226,
    227,
    228,
    229,
    234,
    235,
    236,
    237,
    242,
    243,
    244,
    245,
    246,
    247,
    248,
    249,
    250,
    251,
    252,
    253,
    254,
    255,
    256,
    257,
    259,
    264,
    270,
    271,
    272,
    273,
    274,
    275,
    277,
    278,
    279,
    280,
    281,
    283,
    284,
    285,
    286,
    287,
    288,
    290,
    291,
    293,
    294,
    295,
    296,
    297,
    299,
    300,
    302,
    303,
    306,
    307,
    309,
    310,
    313,
    314,
    317,
    318,
    319,
    322,
    323,
    326,
    327,
    330,
    331,
    332,
    333,
    334,
    335,
    336,
    337,
    338,
    339,
    340,
    341,
    342,
    343,
    344,
    345,
    346,
    347,
    348,
    349,
    350,
    351,
    352,
    353,
    354,
    355,
    356,
    357,
    358,
    359,
    365,
    367,
    368,
    369,
    370,
    371,
    372,
    373,
    374,
    375,
    376,
    377,
    378,
    379,
    380,
    381,
    382,
    383,
    384,
    385,
    386,
    387,
    388,
    389,
    390,
    391,
    392,
    393,
    394,
    395,
    396,
    397,
    398,
    399,
    400,
    401,
    402,
    403,
    405,
    406,
    408,
    409,
    410,
    412,
    413,
    415,
    416,
    417,
    418,
    420,
    429,
    430,
    442,
    443,
    455,
    456,
    458,
    459,
    460,
    461,
    462,
    463,
    464,
    465,
    466,
    467,
    468,
    469,
    470,
    471,
    472,
    473,
    474,
    475,
};
pub const yytname: [175][*c]const u8 = [175][*c]const u8{
    "\"end of file\"",
    "error",
    "\"invalid token\"",
    "NR",
    "STRING",
    "NAME",
    "IF",
    "IF2",
    "ELSE",
    "ELIF",
    "WHILE",
    "FOR",
    "FOREACH",
    "IN",
    "PRINT",
    "ARG",
    "SKIP",
    "GOTO",
    "BREAK",
    "CONTINUE",
    "STOP",
    "NEXT_T",
    "BEGIN",
    "END",
    "SIZE",
    "RETRIEVE",
    "FUNCTION",
    "CALL",
    "ROUND",
    "BRACKET",
    "CURLY",
    "LEN",
    "MARK",
    "SEQ",
    "LNR",
    "RANGE",
    "FNM",
    "FCT",
    "ITOSTR",
    "ATOI",
    "BOUND",
    "MBND_D",
    "MBND_R",
    "NXT",
    "PRV",
    "JMP",
    "UNSET",
    "RETURN",
    "RE_MATCH",
    "FIRST_T",
    "LAST_T",
    "TXT",
    "TYP",
    "NEWTOK",
    "SUBSTR",
    "GSUB",
    "INT",
    "FLOAT",
    "SPLIT",
    "SET_RANGES",
    "CPU",
    "N_CORE",
    "SUM",
    "STRLEN",
    "STRCMP",
    "STRSTR",
    "STRRSTR",
    "A_UNIFY",
    "LOCK",
    "UNLOCK",
    "ASSERT",
    "TERSE",
    "TRUE",
    "FALSE",
    "VERBOSE",
    "FCTS",
    "MARKS",
    "SAVE",
    "RESTORE",
    "RESET",
    "SRC_LN",
    "SRC_NM",
    "HASH",
    "HASHARRAY",
    "ADD_PATTERN",
    "DEL_PATTERN",
    "IS_PATTERN",
    "CP_PSET",
    "ADD_TOP",
    "ADD_BOT",
    "POP_TOP",
    "POP_BOT",
    "TOP",
    "BOT",
    "OBTAIN_EL",
    "RELEASE_EL",
    "UNLIST",
    "LLENGTH",
    "GLOBAL",
    "LIST2SET",
    "DISAMBIGUATE",
    "WITH",
    "OPEN",
    "CLOSE",
    "GETS",
    "PUTS",
    "UNLINK",
    "EXEC",
    "'='",
    "OR",
    "AND",
    "B_OR",
    "B_AND",
    "B_XOR",
    "EQ",
    "NE",
    "GT",
    "LT",
    "GE",
    "LE",
    "LSH",
    "RSH",
    "EXP",
    "'+'",
    "'-'",
    "'*'",
    "'/'",
    "'%'",
    "'~'",
    "'!'",
    "'^'",
    "UMIN",
    "'@'",
    "INCR",
    "DECR",
    "'.'",
    "'{'",
    "'}'",
    "'('",
    "')'",
    "':'",
    "';'",
    "','",
    "'['",
    "']'",
    "'#'",
    "$accept",
    "all",
    "c_prog",
    "prog",
    "cmpnd_stmnt",
    "stmnt",
    "$@1",
    "opt_type",
    "b_stmnt",
    "src_ln",
    "t_ref",
    "params",
    "actuals",
    "glob_nm",
    "glob_list",
    "par_list",
    "optelse",
    "args",
    "b_name",
    "expr",
    "n_or_s",
    "optcond",
    "s_ref",
    "p_ref",
    "p_lhs",
    "opt_dot",
    "e_list",
    "fld",
    null,
};
pub fn yysymbol_name(arg_yysymbol: yysymbol_kind_t) callconv(.c) [*c]const u8 {
    var yysymbol = arg_yysymbol;
    _ = &yysymbol;
    return yytname[@bitCast(@as(isize, @intCast(yysymbol)))];
}
pub const yypact: [465]yytype_int16 = [465]yytype_int16{
    @truncate(-@as(c_int, 115)),
    830,
    54,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 28)),
    @truncate(-@as(c_int, 73)),
    @truncate(-@as(c_int, 52)),
    @truncate(-@as(c_int, 33)),
    90,
    737,
    101,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    104,
    113,
    737,
    @truncate(-@as(c_int, 18)),
    @truncate(-@as(c_int, 17)),
    @truncate(-@as(c_int, 15)),
    @truncate(-@as(c_int, 14)),
    @truncate(-@as(c_int, 10)),
    @truncate(-@as(c_int, 7)),
    @truncate(-@as(c_int, 5)),
    @truncate(-@as(c_int, 3)),
    7,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    12,
    13,
    15,
    16,
    18,
    19,
    21,
    22,
    124,
    23,
    134,
    135,
    144,
    737,
    737,
    460,
    25,
    @truncate(-@as(c_int, 328)),
    830,
    26,
    28,
    29,
    @truncate(-@as(c_int, 88)),
    @truncate(-@as(c_int, 328)),
    737,
    830,
    737,
    737,
    737,
    147,
    @truncate(-@as(c_int, 328)),
    30,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 94)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    31,
    32,
    33,
    34,
    43,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    53,
    57,
    58,
    59,
    62,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    63,
    64,
    65,
    66,
    67,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    88,
    89,
    96,
    111,
    112,
    114,
    115,
    117,
    118,
    119,
    737,
    737,
    737,
    737,
    737,
    14,
    737,
    158,
    737,
    @truncate(-@as(c_int, 104)),
    1853,
    40,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    120,
    85,
    1853,
    737,
    385,
    127,
    142,
    737,
    143,
    737,
    737,
    154,
    503,
    503,
    254,
    287,
    291,
    292,
    737,
    297,
    174,
    @truncate(-@as(c_int, 328)),
    176,
    737,
    @truncate(-@as(c_int, 328)),
    315,
    737,
    1853,
    1853,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    29,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    460,
    @truncate(-@as(c_int, 328)),
    620,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    182,
    1853,
    180,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 112)),
    @truncate(-@as(c_int, 42)),
    1177,
    310,
    320,
    737,
    322,
    323,
    737,
    737,
    1,
    737,
    737,
    737,
    737,
    737,
    11,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    503,
    503,
    327,
    330,
    197,
    332,
    333,
    121,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1203,
    @truncate(-@as(c_int, 328)),
    1853,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    460,
    334,
    737,
    153,
    @truncate(-@as(c_int, 116)),
    @truncate(-@as(c_int, 328)),
    1229,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1255,
    @truncate(-@as(c_int, 328)),
    189,
    256,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1853,
    198,
    199,
    201,
    202,
    206,
    207,
    1281,
    208,
    204,
    124,
    829,
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    858,
    29,
    211,
    1853,
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    @truncate(-@as(c_int, 115)),
    345,
    338,
    214,
    215,
    213,
    1307,
    1333,
    220,
    217,
    219,
    887,
    916,
    1359,
    1385,
    945,
    223,
    1411,
    974,
    1003,
    1032,
    1437,
    1463,
    1061,
    224,
    245,
    246,
    248,
    @truncate(-@as(c_int, 328)),
    252,
    253,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1874,
    1891,
    492,
    492,
    607,
    607,
    164,
    164,
    164,
    164,
    @truncate(-@as(c_int, 87)),
    @truncate(-@as(c_int, 87)),
    @truncate(-@as(c_int, 66)),
    17,
    17,
    263,
    263,
    263,
    263,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 89)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 55)),
    737,
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    737,
    2,
    2,
    737,
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    390,
    737,
    @truncate(-@as(c_int, 328)),
    257,
    1853,
    387,
    @truncate(-@as(c_int, 328)),
    258,
    394,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    737,
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    37,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    396,
    397,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    301,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    398,
    @truncate(-@as(c_int, 328)),
    1489,
    1515,
    1541,
    1567,
    269,
    460,
    264,
    @truncate(-@as(c_int, 328)),
    270,
    1593,
    1619,
    266,
    1090,
    @truncate(-@as(c_int, 328)),
    5,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    272,
    1645,
    1671,
    1119,
    1148,
    271,
    275,
    1697,
    276,
    277,
    1723,
    0,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    460,
    @truncate(-@as(c_int, 328)),
    2,
    2,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    737,
    412,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    279,
    280,
    1749,
    @truncate(-@as(c_int, 328)),
    1775,
    1801,
    281,
    1827,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
};
pub const yydefact: [465]yytype_uint8 = [465]yytype_uint8{
    0,
    0,
    0,
    2,
    82,
    0,
    0,
    0,
    15,
    0,
    0,
    56,
    57,
    59,
    58,
    0,
    0,
    55,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    60,
    61,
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
    0,
    164,
    0,
    8,
    4,
    0,
    0,
    166,
    0,
    1,
    69,
    0,
    0,
    0,
    0,
    0,
    16,
    0,
    149,
    108,
    82,
    159,
    160,
    0,
    0,
    0,
    0,
    0,
    161,
    162,
    0,
    0,
    0,
    0,
    0,
    145,
    148,
    0,
    0,
    0,
    0,
    0,
    146,
    150,
    151,
    147,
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
    0,
    0,
    0,
    0,
    23,
    166,
    80,
    143,
    144,
    22,
    0,
    25,
    54,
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
    0,
    0,
    0,
    71,
    73,
    21,
    0,
    51,
    0,
    0,
    52,
    53,
    184,
    173,
    174,
    178,
    180,
    185,
    179,
    183,
    176,
    175,
    170,
    171,
    172,
    181,
    182,
    177,
    186,
    187,
    166,
    3,
    5,
    14,
    0,
    0,
    163,
    0,
    34,
    35,
    0,
    168,
    70,
    13,
    0,
    0,
    0,
    0,
    0,
    69,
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
    105,
    106,
    104,
    107,
    138,
    139,
    0,
    140,
    81,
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
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    67,
    0,
    0,
    82,
    40,
    0,
    31,
    32,
    0,
    27,
    0,
    0,
    28,
    158,
    157,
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
    50,
    49,
    165,
    0,
    166,
    0,
    17,
    33,
    0,
    83,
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
    82,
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
    0,
    0,
    0,
    0,
    126,
    0,
    0,
    153,
    152,
    114,
    84,
    141,
    91,
    92,
    98,
    99,
    89,
    90,
    85,
    87,
    86,
    88,
    102,
    103,
    100,
    93,
    94,
    95,
    96,
    97,
    101,
    142,
    75,
    0,
    68,
    0,
    0,
    38,
    0,
    39,
    19,
    0,
    0,
    0,
    0,
    0,
    0,
    44,
    45,
    43,
    46,
    72,
    74,
    0,
    0,
    167,
    0,
    169,
    77,
    7,
    0,
    0,
    137,
    129,
    0,
    134,
    135,
    133,
    0,
    0,
    0,
    121,
    122,
    0,
    130,
    128,
    0,
    0,
    0,
    127,
    110,
    0,
    112,
    154,
    124,
    125,
    123,
    136,
    11,
    0,
    24,
    0,
    0,
    0,
    0,
    64,
    66,
    0,
    62,
    0,
    0,
    0,
    0,
    0,
    18,
    0,
    6,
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
    109,
    0,
    76,
    36,
    37,
    29,
    30,
    0,
    65,
    0,
    0,
    47,
    48,
    26,
    0,
    78,
    79,
    9,
    0,
    131,
    132,
    0,
    0,
    0,
    115,
    119,
    118,
    120,
    111,
    156,
    0,
    12,
    63,
    0,
    0,
    0,
    10,
    0,
    0,
    0,
    0,
    41,
    42,
    20,
    113,
    117,
    116,
    155,
};
pub const yypgoto: [28]yytype_int16 = [28]yytype_int16{
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 270)),
    374,
    24,
    371,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 327)),
    @truncate(-@as(c_int, 328)),
    249,
    167,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    293,
    8,
    @truncate(-@as(c_int, 9)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 97)),
    @truncate(-@as(c_int, 323)),
    9,
    @truncate(-@as(c_int, 147)),
    @truncate(-@as(c_int, 43)),
    @truncate(-@as(c_int, 164)),
};
pub const yydefgoto: [28]yytype_int16 = [28]yytype_int16{
    0,
    2,
    3,
    45,
    46,
    47,
    418,
    60,
    48,
    49,
    394,
    330,
    170,
    134,
    135,
    331,
    403,
    107,
    108,
    171,
    306,
    417,
    251,
    110,
    111,
    166,
    172,
    160,
};
pub const yytable: [2022]yytype_int16 = [2022]yytype_int16{
    109,
    266,
    355,
    356,
    446,
    281,
    282,
    392,
    115,
    50,
    51,
    5,
    174,
    264,
    396,
    6,
    282,
    395,
    395,
    210,
    167,
    1,
    179,
    334,
    64,
    65,
    335,
    55,
    215,
    252,
    270,
    165,
    271,
    140,
    141,
    228,
    229,
    230,
    231,
    232,
    233,
    410,
    411,
    234,
    179,
    168,
    169,
    175,
    176,
    55,
    385,
    71,
    72,
    386,
    52,
    50,
    51,
    229,
    230,
    231,
    232,
    233,
    50,
    51,
    234,
    56,
    211,
    216,
    217,
    218,
    219,
    328,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    57,
    270,
    234,
    387,
    205,
    206,
    207,
    208,
    209,
    59,
    212,
    272,
    214,
    450,
    451,
    297,
    298,
    395,
    395,
    58,
    112,
    238,
    241,
    113,
    53,
    244,
    54,
    246,
    247,
    55,
    250,
    250,
    114,
    352,
    116,
    117,
    257,
    118,
    119,
    304,
    305,
    261,
    120,
    133,
    109,
    121,
    432,
    122,
    434,
    123,
    44,
    393,
    447,
    137,
    138,
    1,
    231,
    232,
    233,
    124,
    44,
    234,
    448,
    139,
    125,
    126,
    177,
    127,
    128,
    265,
    129,
    130,
    268,
    131,
    132,
    136,
    161,
    213,
    165,
    453,
    164,
    163,
    178,
    180,
    181,
    182,
    183,
    279,
    280,
    235,
    284,
    285,
    286,
    287,
    288,
    184,
    290,
    291,
    292,
    293,
    294,
    295,
    296,
    250,
    250,
    185,
    50,
    283,
    332,
    186,
    187,
    188,
    50,
    289,
    189,
    190,
    191,
    192,
    193,
    194,
    308,
    309,
    310,
    311,
    312,
    313,
    314,
    315,
    316,
    317,
    318,
    319,
    320,
    321,
    322,
    323,
    324,
    325,
    326,
    327,
    195,
    196,
    237,
    425,
    216,
    217,
    218,
    219,
    197,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    198,
    199,
    234,
    200,
    201,
    214,
    202,
    203,
    204,
    236,
    253,
    449,
    354,
    216,
    217,
    218,
    219,
    242,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    243,
    245,
    234,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    254,
    248,
    234,
    333,
    255,
    256,
    216,
    217,
    218,
    219,
    258,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    259,
    260,
    234,
    262,
    269,
    270,
    274,
    388,
    275,
    389,
    277,
    278,
    390,
    391,
    338,
    299,
    397,
    398,
    300,
    301,
    302,
    303,
    329,
    340,
    341,
    400,
    342,
    343,
    344,
    345,
    347,
    348,
    353,
    357,
    358,
    406,
    359,
    360,
    361,
    407,
    408,
    409,
    364,
    55,
    365,
    371,
    379,
    412,
    216,
    217,
    218,
    219,
    415,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    380,
    381,
    234,
    382,
    61,
    62,
    239,
    383,
    384,
    234,
    399,
    402,
    401,
    404,
    339,
    405,
    413,
    414,
    416,
    419,
    424,
    430,
    426,
    64,
    65,
    66,
    67,
    435,
    427,
    440,
    441,
    443,
    444,
    456,
    458,
    459,
    463,
    162,
    452,
    68,
    69,
    173,
    433,
    349,
    276,
    454,
    455,
    0,
    263,
    70,
    71,
    72,
    0,
    0,
    457,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    0,
    0,
    98,
    0,
    99,
    142,
    143,
    144,
    145,
    146,
    147,
    148,
    149,
    150,
    151,
    0,
    0,
    152,
    153,
    154,
    155,
    156,
    157,
    61,
    62,
    63,
    100,
    0,
    158,
    159,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    240,
    64,
    65,
    66,
    67,
    0,
    106,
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
    68,
    69,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    70,
    71,
    72,
    0,
    0,
    0,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    0,
    0,
    98,
    0,
    99,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    61,
    62,
    63,
    0,
    100,
    249,
    0,
    0,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    64,
    65,
    66,
    67,
    0,
    0,
    106,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    68,
    69,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    70,
    71,
    72,
    0,
    0,
    267,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    0,
    0,
    98,
    0,
    99,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    61,
    62,
    63,
    0,
    100,
    0,
    0,
    0,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    64,
    65,
    66,
    67,
    0,
    0,
    106,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    68,
    69,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    70,
    71,
    72,
    0,
    0,
    0,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    4,
    5,
    98,
    0,
    99,
    6,
    7,
    8,
    0,
    9,
    0,
    0,
    10,
    11,
    12,
    13,
    14,
    0,
    0,
    0,
    0,
    15,
    0,
    0,
    0,
    0,
    100,
    0,
    0,
    0,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    16,
    17,
    0,
    0,
    0,
    0,
    106,
    0,
    0,
    0,
    0,
    0,
    0,
    18,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    19,
    20,
    21,
    22,
    0,
    0,
    0,
    0,
    23,
    0,
    24,
    25,
    26,
    27,
    28,
    0,
    0,
    29,
    30,
    0,
    0,
    31,
    32,
    33,
    34,
    0,
    0,
    0,
    35,
    36,
    0,
    37,
    38,
    0,
    0,
    0,
    39,
    40,
    41,
    42,
    43,
    216,
    217,
    218,
    219,
    0,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    44,
    0,
    216,
    217,
    218,
    219,
    350,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    351,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    366,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    367,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    370,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    373,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    374,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    375,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    378,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    431,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    438,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    439,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    273,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    307,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    336,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    337,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    346,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    362,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    363,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    368,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    369,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    372,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    376,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    377,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    420,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    421,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    422,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    423,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    428,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    429,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    436,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    437,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    442,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    445,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    460,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    461,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    462,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    464,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    217,
    218,
    219,
    0,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    218,
    219,
    234,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
};
pub const yycheck: [2022]yytype_int16 = [2022]yytype_int16{
    9,
    165,
    272,
    273,
    4,
    4,
    5,
    5,
    17,
    1,
    1,
    6,
    55,
    160,
    341,
    10,
    5,
    340,
    341,
    5,
    108,
    136,
    138,
    139,
    22,
    23,
    142,
    143,
    132,
    126,
    142,
    135,
    144,
    42,
    43,
    122,
    123,
    124,
    125,
    126,
    127,
    4,
    5,
    130,
    138,
    133,
    134,
    56,
    57,
    143,
    139,
    49,
    50,
    142,
    0,
    47,
    47,
    123,
    124,
    125,
    126,
    127,
    54,
    54,
    130,
    138,
    52,
    109,
    110,
    111,
    112,
    235,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    138,
    142,
    130,
    144,
    99,
    100,
    101,
    102,
    103,
    5,
    105,
    139,
    107,
    426,
    427,
    198,
    199,
    426,
    427,
    138,
    5,
    116,
    117,
    5,
    138,
    120,
    140,
    122,
    123,
    143,
    125,
    126,
    5,
    266,
    138,
    138,
    131,
    138,
    138,
    4,
    5,
    136,
    138,
    5,
    139,
    138,
    402,
    138,
    404,
    138,
    135,
    135,
    138,
    5,
    5,
    136,
    125,
    126,
    127,
    138,
    135,
    130,
    418,
    5,
    138,
    138,
    5,
    138,
    138,
    164,
    138,
    138,
    167,
    138,
    138,
    138,
    137,
    5,
    135,
    435,
    138,
    141,
    138,
    138,
    138,
    138,
    138,
    182,
    183,
    135,
    185,
    186,
    187,
    188,
    189,
    138,
    191,
    192,
    193,
    194,
    195,
    196,
    197,
    198,
    199,
    138,
    184,
    184,
    237,
    138,
    138,
    138,
    190,
    190,
    138,
    138,
    138,
    138,
    138,
    138,
    215,
    216,
    217,
    218,
    219,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    234,
    138,
    138,
    143,
    393,
    109,
    110,
    111,
    112,
    138,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    138,
    138,
    130,
    138,
    138,
    263,
    138,
    138,
    138,
    138,
    5,
    424,
    270,
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    139,
    139,
    130,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    5,
    139,
    130,
    142,
    5,
    5,
    109,
    110,
    111,
    112,
    5,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    143,
    142,
    130,
    5,
    139,
    142,
    13,
    333,
    5,
    335,
    5,
    5,
    338,
    339,
    142,
    5,
    342,
    343,
    5,
    139,
    5,
    5,
    5,
    142,
    142,
    351,
    142,
    142,
    139,
    139,
    139,
    144,
    138,
    5,
    13,
    361,
    139,
    139,
    142,
    365,
    366,
    367,
    139,
    143,
    142,
    139,
    139,
    373,
    109,
    110,
    111,
    112,
    378,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    139,
    139,
    130,
    139,
    3,
    4,
    5,
    139,
    139,
    130,
    4,
    8,
    139,
    139,
    142,
    5,
    4,
    4,
    101,
    5,
    135,
    139,
    142,
    22,
    23,
    24,
    25,
    139,
    142,
    142,
    139,
    139,
    139,
    5,
    139,
    139,
    139,
    47,
    431,
    38,
    39,
    54,
    402,
    260,
    179,
    438,
    439,
    @truncate(-@as(c_int, 1)),
    139,
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    447,
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    100,
    @truncate(-@as(c_int, 1)),
    102,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    40,
    41,
    42,
    43,
    44,
    45,
    3,
    4,
    5,
    124,
    @truncate(-@as(c_int, 1)),
    51,
    52,
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    139,
    22,
    23,
    24,
    25,
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    38,
    39,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    100,
    @truncate(-@as(c_int, 1)),
    102,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    3,
    4,
    5,
    @truncate(-@as(c_int, 1)),
    124,
    125,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    22,
    23,
    24,
    25,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    38,
    39,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    53,
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    100,
    @truncate(-@as(c_int, 1)),
    102,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    3,
    4,
    5,
    @truncate(-@as(c_int, 1)),
    124,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    22,
    23,
    24,
    25,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    38,
    39,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    5,
    6,
    100,
    @truncate(-@as(c_int, 1)),
    102,
    10,
    11,
    12,
    @truncate(-@as(c_int, 1)),
    14,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    17,
    18,
    19,
    20,
    21,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    26,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    124,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    46,
    47,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    59,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    67,
    68,
    69,
    70,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    75,
    @truncate(-@as(c_int, 1)),
    77,
    78,
    79,
    80,
    81,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    84,
    85,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    88,
    89,
    90,
    91,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    95,
    96,
    @truncate(-@as(c_int, 1)),
    98,
    99,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    103,
    104,
    105,
    106,
    107,
    109,
    110,
    111,
    112,
    @truncate(-@as(c_int, 1)),
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    110,
    111,
    112,
    @truncate(-@as(c_int, 1)),
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    111,
    112,
    130,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
};
pub const yystos: [465]yytype_uint8 = [465]yytype_uint8{
    0,
    136,
    147,
    148,
    5,
    6,
    10,
    11,
    12,
    14,
    17,
    18,
    19,
    20,
    21,
    26,
    46,
    47,
    59,
    67,
    68,
    69,
    70,
    75,
    77,
    78,
    79,
    80,
    81,
    84,
    85,
    88,
    89,
    90,
    91,
    95,
    96,
    98,
    99,
    103,
    104,
    105,
    106,
    107,
    135,
    149,
    150,
    151,
    154,
    155,
    164,
    170,
    0,
    138,
    140,
    143,
    138,
    138,
    138,
    5,
    153,
    3,
    4,
    5,
    22,
    23,
    24,
    25,
    38,
    39,
    48,
    49,
    50,
    54,
    55,
    56,
    57,
    58,
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    71,
    72,
    73,
    74,
    76,
    82,
    83,
    86,
    87,
    92,
    93,
    94,
    97,
    100,
    102,
    124,
    128,
    129,
    130,
    132,
    138,
    145,
    163,
    164,
    165,
    169,
    170,
    5,
    5,
    5,
    165,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    5,
    159,
    160,
    138,
    5,
    5,
    5,
    165,
    165,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    40,
    41,
    42,
    43,
    44,
    45,
    51,
    52,
    173,
    137,
    149,
    141,
    138,
    135,
    171,
    108,
    133,
    134,
    158,
    165,
    172,
    151,
    172,
    165,
    165,
    5,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    165,
    165,
    165,
    165,
    165,
    5,
    52,
    165,
    5,
    165,
    132,
    109,
    110,
    111,
    112,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    130,
    135,
    138,
    143,
    165,
    5,
    139,
    165,
    139,
    139,
    165,
    139,
    165,
    165,
    139,
    125,
    165,
    168,
    168,
    5,
    5,
    5,
    5,
    165,
    5,
    143,
    142,
    165,
    5,
    163,
    171,
    165,
    173,
    53,
    165,
    139,
    142,
    144,
    139,
    139,
    13,
    5,
    158,
    5,
    5,
    165,
    165,
    4,
    5,
    170,
    165,
    165,
    165,
    165,
    165,
    170,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    168,
    168,
    5,
    5,
    139,
    5,
    5,
    4,
    5,
    166,
    139,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    173,
    5,
    157,
    161,
    172,
    142,
    139,
    142,
    139,
    139,
    142,
    142,
    142,
    142,
    142,
    142,
    139,
    139,
    139,
    139,
    144,
    159,
    142,
    142,
    171,
    138,
    165,
    148,
    148,
    5,
    13,
    139,
    139,
    142,
    139,
    139,
    139,
    142,
    142,
    142,
    139,
    139,
    142,
    139,
    139,
    142,
    142,
    142,
    139,
    139,
    142,
    139,
    139,
    139,
    139,
    139,
    139,
    139,
    142,
    144,
    165,
    165,
    165,
    165,
    5,
    135,
    156,
    169,
    156,
    165,
    165,
    4,
    165,
    139,
    8,
    162,
    139,
    5,
    165,
    165,
    165,
    165,
    4,
    5,
    165,
    4,
    4,
    165,
    101,
    167,
    152,
    5,
    139,
    139,
    139,
    139,
    135,
    173,
    142,
    142,
    139,
    139,
    139,
    142,
    148,
    150,
    148,
    139,
    139,
    139,
    142,
    142,
    142,
    139,
    139,
    139,
    139,
    139,
    4,
    138,
    148,
    173,
    156,
    156,
    165,
    148,
    165,
    165,
    5,
    165,
    139,
    139,
    139,
    139,
    139,
    139,
    139,
};
pub const yyr1: [188]yytype_uint8 = [188]yytype_uint8{
    0,
    146,
    147,
    148,
    149,
    149,
    150,
    150,
    151,
    151,
    151,
    152,
    151,
    151,
    151,
    153,
    153,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    155,
    155,
    156,
    156,
    156,
    156,
    156,
    157,
    157,
    158,
    158,
    159,
    159,
    160,
    160,
    161,
    161,
    162,
    162,
    162,
    163,
    163,
    164,
    164,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    166,
    166,
    167,
    167,
    167,
    168,
    168,
    169,
    169,
    169,
    169,
    170,
    170,
    170,
    171,
    171,
    172,
    172,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
};
pub const yyr2: [188]yytype_int8 = [188]yytype_int8{
    0,
    2,
    1,
    3,
    1,
    2,
    6,
    5,
    1,
    7,
    8,
    0,
    7,
    3,
    2,
    0,
    1,
    3,
    5,
    4,
    8,
    2,
    2,
    2,
    5,
    2,
    6,
    3,
    3,
    6,
    6,
    3,
    3,
    4,
    2,
    2,
    6,
    6,
    4,
    4,
    3,
    8,
    8,
    4,
    4,
    4,
    4,
    6,
    6,
    3,
    3,
    2,
    2,
    2,
    2,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    3,
    1,
    2,
    1,
    0,
    1,
    0,
    1,
    1,
    3,
    1,
    3,
    1,
    3,
    0,
    2,
    2,
    1,
    2,
    1,
    4,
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
    3,
    3,
    3,
    3,
    3,
    3,
    2,
    2,
    2,
    2,
    1,
    5,
    4,
    6,
    4,
    8,
    3,
    6,
    8,
    8,
    6,
    6,
    6,
    4,
    4,
    4,
    4,
    4,
    3,
    4,
    4,
    4,
    4,
    6,
    6,
    4,
    4,
    4,
    4,
    4,
    2,
    2,
    2,
    3,
    3,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    0,
    4,
    2,
    1,
    1,
    1,
    1,
    1,
    1,
    2,
    1,
    3,
    0,
    3,
    1,
    3,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
};
pub const YYENOMEM: c_int = -2;
const enum_unnamed_9 = c_int;
pub fn yy_symbol_value_print(arg_yyo: [*c]FILE, arg_yykind: yysymbol_kind_t, yyvaluep: [*c]const Lexptr) callconv(.c) void {
    var yyo = arg_yyo;
    _ = &yyo;
    var yykind = arg_yykind;
    _ = &yykind;
    _ = &yyvaluep;
    var yyoutput: [*c]FILE = yyo;
    _ = &yyoutput;
    _ = &yyoutput;
    if (!(yyvaluep != null)) return;
    _ = &yykind;
}
pub fn yy_symbol_print(arg_yyo: [*c]FILE, arg_yykind: yysymbol_kind_t, yyvaluep: [*c]const Lexptr) callconv(.c) void {
    var yyo = arg_yyo;
    _ = &yyo;
    var yykind = arg_yykind;
    _ = &yykind;
    _ = &yyvaluep;
    _ = fprintf(yyo, "%s %s (", if (yykind < @as(c_int, 146)) @constCast("token") else @constCast("nterm"), yysymbol_name(yykind));
    yy_symbol_value_print(yyo, yykind, yyvaluep);
    _ = fprintf(yyo, ")");
}
pub fn yy_stack_print(arg_yybottom: [*c]yy_state_t, arg_yytop: [*c]yy_state_t) callconv(.c) void {
    var yybottom = arg_yybottom;
    _ = &yybottom;
    var yytop = arg_yytop;
    _ = &yytop;
    _ = fprintf(__stderrp, "Stack now");
    while (yybottom <= yytop) : (yybottom += 1) {
        var yybot: c_int = yybottom.*;
        _ = &yybot;
        _ = fprintf(__stderrp, " %d", yybot);
    }
    _ = fprintf(__stderrp, "\n");
}
pub fn yy_reduce_print(arg_yyssp: [*c]yy_state_t, arg_yyvsp: [*c]Lexptr, arg_yyrule: c_int) callconv(.c) void {
    var yyssp = arg_yyssp;
    _ = &yyssp;
    var yyvsp = arg_yyvsp;
    _ = &yyvsp;
    var yyrule = arg_yyrule;
    _ = &yyrule;
    var yylno: c_int = yyrline[@bitCast(@as(isize, @intCast(yyrule)))];
    _ = &yylno;
    var yynrhs: c_int = yyr2[@bitCast(@as(isize, @intCast(yyrule)))];
    _ = &yynrhs;
    var yyi: c_int = undefined;
    _ = &yyi;
    _ = fprintf(__stderrp, "Reducing stack by rule %d (line %d):\n", yyrule - @as(c_int, 1), yylno);
    {
        yyi = 0;
        while (yyi < yynrhs) : (yyi += 1) {
            _ = fprintf(__stderrp, "   $%d = ", yyi + @as(c_int, 1));
            yy_symbol_print(__stderrp, @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(@as(c_int, yyssp[@bitCast(@as(isize, @intCast((yyi + @as(c_int, 1)) - yynrhs)))]))))]), &yyvsp[@bitCast(@as(isize, @intCast((yyi + @as(c_int, 1)) - yynrhs)))]);
            _ = fprintf(__stderrp, "\n");
        }
    }
}
pub export var xxdebug: c_int = 0;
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
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__stderrp, "%s ", yymsg);
            yy_symbol_print(__stderrp, yykind, yyvaluep);
            _ = fprintf(__stderrp, "\n");
        }
        if (!false) break;
    }
    _ = &yykind;
}
pub export var xxchar: c_int = 0;
pub export var xxlval: Lexptr = null;
pub export var xxnerrs: c_int = 0;
pub export fn xxparse() c_int {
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
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__stderrp, "Starting parse\n");
        }
        if (!false) break;
    }
    xxchar = -@as(c_int, 2);
    __zibra_goto("yysetstate");
    __zibra_label("yynewstate");
    yyssp += 1;
    __zibra_label("yysetstate");
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__stderrp, "Entering state %d\n", yystate);
        }
        if (!false) break;
    }
    _ = false and ((@as(c_int, 0) <= yystate) and (yystate < @as(c_int, 465)));
    yyssp.* = @as(yy_state_t, @truncate(yystate));
    while (true) {
        if (xxdebug != 0) {
            yy_stack_print(yyss, yyssp);
        }
        if (!false) break;
    }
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
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__stderrp, "Stack size increased to %ld\n", yystacksize);
            }
            if (!false) break;
        }
        if (((yyss + @as(usize, @bitCast(@as(isize, @intCast(yystacksize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))) <= yyssp) {
            __zibra_goto("yyabortlab");
        }
    }
    if (yystate == @as(c_int, 52)) {
        __zibra_goto("yyacceptlab");
    }
    __zibra_goto("yybackup");
    __zibra_label("yybackup");
    yyn = yypact[@bitCast(@as(isize, @intCast(yystate)))];
    if (yyn == -@as(c_int, 328)) {
        __zibra_goto("yydefault");
    }
    if (xxchar == -@as(c_int, 2)) {
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__stderrp, "Reading a token\n");
            }
            if (!false) break;
        }
        xxchar = xxlex();
    }
    if (xxchar <= @as(c_int, 0)) {
        xxchar = 0;
        yytoken = YYSYMBOL_YYEOF;
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__stderrp, "Now at end of input.\n");
            }
            if (!false) break;
        }
    } else if (xxchar == @as(c_int, 256)) {
        xxchar = 257;
        yytoken = YYSYMBOL_YYerror;
        __zibra_goto("yyerrlab1");
    } else {
        yytoken = if ((@as(c_int, 0) <= xxchar) and (xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(xxchar)))]) else YYSYMBOL_YYUNDEF;
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__stderrp, "%s ", @constCast("Next token is"));
                yy_symbol_print(__stderrp, yytoken, &xxlval);
                _ = fprintf(__stderrp, "\n");
            }
            if (!false) break;
        }
    }
    yyn += yytoken;
    if (((yyn < @as(c_int, 0)) or (@as(c_int, 2021) < yyn)) or (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyn)))]) != yytoken)) {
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
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__stderrp, "%s ", @constCast("Shifting"));
            yy_symbol_print(__stderrp, yytoken, &xxlval);
            _ = fprintf(__stderrp, "\n");
        }
        if (!false) break;
    }
    yystate = yyn;
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = xxlval;
    xxchar = -@as(c_int, 2);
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
    while (true) {
        if (xxdebug != 0) {
            yy_reduce_print(yyssp, yyvsp, yyn);
        }
        if (!false) break;
    }
    blk: {
        switch (yyn) {
            @as(c_int, 2) => {
                {
                    p_tree = yyvsp[@as(c_int, 0)];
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
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 5) => {
                {
                    yyval = new_lex(';', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                    n_blocks += 1;
                    if ((yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ == @as(c_int, 282)) or (yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ == @as(c_int, 281))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.c = yyvsp[@as(c_int, 0)];
                    }
                }
                break :blk;
            },
            @as(c_int, 6) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lnr = p_lnr;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 7) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.rgt = yyvsp[@as(c_int, 0)];
                    n_blocks += 1;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                }
                break :blk;
            },
            @as(c_int, 8) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 9) => {
                {
                    n_blocks += 1;
                    v_cnt += 1;
                    a_cnt += 1;
                    set_break();
                    yyval = new_lex(';', mk_for(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))], yyvsp[@as(c_int, 0)], break_nm), break_out);
                }
                break :blk;
            },
            @as(c_int, 10) => {
                {
                    n_blocks += 1;
                    v_cnt += 1;
                    set_break();
                    yyval = new_lex(';', mk_foreach(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))], yyvsp[@as(c_int, 0)], break_nm), break_out);
                }
                break :blk;
            },
            @as(c_int, 11) => {
                {
                    check_global(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                }
                break :blk;
            },
            @as(c_int, 12) => {
                {
                    in_fct_def = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.lft = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                    if ((!(yyvsp[@as(c_int, 0)].*.rgt != null) or !(yyvsp[@as(c_int, 0)].*.rgt.*.typ != 0)) and (yyvsp[@as(c_int, 0)].*.typ != @as(c_int, 302))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.rgt = new_lex(';', yyvsp[@as(c_int, 0)], new_lex(302, null, null));
                    } else {
                        if (yyvsp[@as(c_int, 0)].*.typ != @as(c_int, 265)) {
                            yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.rgt = add_return(yyvsp[@as(c_int, 0)]);
                        } else {
                            yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.rgt = yyvsp[@as(c_int, 0)];
                        }
                    }
                    add_fct(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))]);
                    n_blocks += 1;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))];
                }
                break :blk;
            },
            @as(c_int, 13) => {
                {
                    v_cnt += 1;
                    mk_lab(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))], yyvsp[@as(c_int, 0)]);
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 15) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 16) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 17) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 18) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 19) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 20) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 21) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    handle_global(yyvsp[@as(c_int, 0)]);
                }
                break :blk;
            },
            @as(c_int, 22) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 23) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 24) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                }
                break :blk;
            },
            @as(c_int, 25) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 26) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 27) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 28) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 29) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 30) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 31) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 32) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 33) => {
                {
                    yyval = new_lex(282, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                }
                break :blk;
            },
            @as(c_int, 34) => {
                {
                    yyvsp[@as(c_int, 0)].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 35) => {
                {
                    yyvsp[@as(c_int, 0)].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 36) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 37) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 38) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 39) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = null;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 40) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = null;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 41) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 42) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 43) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 44) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 45) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 46) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 47) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 48) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 49) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 50) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 51) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 52) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 53) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 54) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 63) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 65) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 67) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 69) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 72) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 74) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval.*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 76) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval.*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@as(c_int, 0)];
                    v_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 77) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 78) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 79) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 81) => {
                {
                    yyval = new_lex(270, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                }
                break :blk;
            },
            @as(c_int, 82) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                    v_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 83) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    a_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 84) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 85) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 86) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 87) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 88) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 89) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 90) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 91) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 92) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 93) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 94) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 95) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 96) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 97) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 98) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 99) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 100) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 101) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ = 367;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 102) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 103) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 104) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 105) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ = 377;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 106) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 107) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 108) => {
                {
                    fixstr(yyvsp[@as(c_int, 0)]);
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 109) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                }
                break :blk;
            },
            @as(c_int, 110) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 111) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyval.*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 112) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 113) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 114) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 115) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.s = @constCast(",");
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 116) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.s = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.s;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 117) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 118) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.s = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.s;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 119) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 120) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.s = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.s;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 121) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 122) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 123) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 124) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 125) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 126) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 127) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 128) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 129) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 130) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 131) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 132) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 133) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 134) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 135) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 136) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 137) => {
                {
                    yyval = new_lex(282, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                }
                break :blk;
            },
            @as(c_int, 138) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 139) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 140) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 141) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.core = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 142) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    v_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 154) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 155) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 156) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 158) => {
                {
                    yyval = new_lex(260, null, null);
                    yyval.*.s = @constCast("*");
                }
                break :blk;
            },
            @as(c_int, 163) => {
                {
                    if (yyvsp[@as(c_int, 0)] == @as(Lexptr, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    } else {
                        if (yyvsp[@as(c_int, 0)].*.lft == @as([*c]Lextok, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                            yyval = new_lex('.', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)].*.rgt);
                        } else {
                            yyval = new_lex('.', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                        }
                    }
                }
                break :blk;
            },
            @as(c_int, 164) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 165) => {
                {
                    if (yyvsp[@as(c_int, 0)] == @as(Lexptr, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    } else {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = new_lex('.', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    }
                }
                break :blk;
            },
            @as(c_int, 166) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 167) => {
                {
                    if (yyvsp[@as(c_int, 0)] == @as(Lexptr, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    } else {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@as(c_int, 0)];
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    }
                }
                break :blk;
            },
            @as(c_int, 169) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval.*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__stderrp, "%s ", @constCast("-> $$ ="));
            yy_symbol_print(__stderrp, @as(yysymbol_kind_t, yyr1[@bitCast(@as(isize, @intCast(yyn)))]), &yyval);
            _ = fprintf(__stderrp, "\n");
        }
        if (!false) break;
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
        const yylhs: c_int = @as(c_int, yyr1[@bitCast(@as(isize, @intCast(yyn)))]) - @as(c_int, 146);
        _ = &yylhs;
        const yyi: c_int = @as(c_int, yypgoto[@bitCast(@as(isize, @intCast(yylhs)))]) + @as(c_int, yyssp.*);
        _ = &yyi;
        yystate = if (((@as(c_int, 0) <= yyi) and (yyi <= @as(c_int, 2021))) and (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyi)))]) == @as(c_int, yyssp.*))) @as(c_int, yytable[@bitCast(@as(isize, @intCast(yyi)))]) else @as(c_int, yydefgoto[@bitCast(@as(isize, @intCast(yylhs)))]);
    }
    __zibra_goto("yynewstate");
    __zibra_label("yyerrlab");
    yytoken = if (xxchar == -@as(c_int, 2)) YYSYMBOL_YYEMPTY else if ((@as(c_int, 0) <= xxchar) and (xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(xxchar)))]) else YYSYMBOL_YYUNDEF;
    if (!(yyerrstatus != 0)) {
        xxnerrs += 1;
        xxerror("syntax error");
    }
    if (yyerrstatus == @as(c_int, 3)) {
        if (xxchar <= @as(c_int, 0)) {
            if (xxchar == @as(c_int, 0)) {
                __zibra_goto("yyabortlab");
            }
        } else {
            yydestruct("Error: discarding", yytoken, &xxlval);
            xxchar = -@as(c_int, 2);
        }
    }
    __zibra_goto("yyerrlab1");
    __zibra_label("yyerrorlab");
    if (false) {
        __zibra_goto("yyerrorlab");
    }
    xxnerrs += 1;
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yylen = 0;
    while (true) {
        if (xxdebug != 0) {
            yy_stack_print(yyss, yyssp);
        }
        if (!false) break;
    }
    yystate = yyssp.*;
    __zibra_goto("yyerrlab1");
    __zibra_label("yyerrlab1");
    yyerrstatus = 3;
    while (true) {
        yyn = yypact[@bitCast(@as(isize, @intCast(yystate)))];
        if (!(yyn == -@as(c_int, 328))) {
            yyn += YYSYMBOL_YYerror;
            if (((@as(c_int, 0) <= yyn) and (yyn <= @as(c_int, 2021))) and (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyn)))]) == YYSYMBOL_YYerror)) {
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
        while (true) {
            if (xxdebug != 0) {
                yy_stack_print(yyss, yyssp);
            }
            if (!false) break;
        }
    }
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = xxlval;
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__stderrp, "%s ", @constCast("Shifting"));
            yy_symbol_print(__stderrp, @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(yyn)))]), yyvsp);
            _ = fprintf(__stderrp, "\n");
        }
        if (!false) break;
    }
    yystate = yyn;
    __zibra_goto("yynewstate");
    __zibra_label("yyacceptlab");
    yyresult = 0;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyabortlab");
    yyresult = 1;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyexhaustedlab");
    xxerror("memory exhausted");
    yyresult = 2;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyreturnlab");
    if (xxchar != -@as(c_int, 2)) {
        yytoken = if ((@as(c_int, 0) <= xxchar) and (xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(xxchar)))]) else YYSYMBOL_YYUNDEF;
        yydestruct("Cleanup: discarding lookahead", yytoken, &xxlval);
    }
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    while (true) {
        if (xxdebug != 0) {
            yy_stack_print(yyss, yyssp);
        }
        if (!false) break;
    }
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
pub var pfd: [*c]FILE = null;
pub const struct_Keywords = extern struct {
    s: [*c]u8,
    t: c_int,
};
pub var key: [116]struct_Keywords = [116]struct_Keywords{
    struct_Keywords{
        .s = @constCast("open"),
        .t = 357,
    },
    struct_Keywords{
        .s = @constCast("gets"),
        .t = 359,
    },
    struct_Keywords{
        .s = @constCast("puts"),
        .t = 360,
    },
    struct_Keywords{
        .s = @constCast("close"),
        .t = 358,
    },
    struct_Keywords{
        .s = @constCast("unlink"),
        .t = 361,
    },
    struct_Keywords{
        .s = @constCast("a_unify"),
        .t = 322,
    },
    struct_Keywords{
        .s = @constCast("add_pattern"),
        .t = 339,
    },
    struct_Keywords{
        .s = @constCast("assert"),
        .t = 325,
    },
    struct_Keywords{
        .s = @constCast("atoi"),
        .t = 294,
    },
    struct_Keywords{
        .s = @constCast("Begin"),
        .t = 277,
    },
    struct_Keywords{
        .s = @constCast("bound"),
        .t = 295,
    },
    struct_Keywords{
        .s = @constCast("bracket"),
        .t = 284,
    },
    struct_Keywords{
        .s = @constCast("break"),
        .t = 273,
    },
    struct_Keywords{
        .s = @constCast("continue"),
        .t = 274,
    },
    struct_Keywords{
        .s = @constCast("core"),
        .t = 315,
    },
    struct_Keywords{
        .s = @constCast("cpu"),
        .t = 315,
    },
    struct_Keywords{
        .s = @constCast("curly"),
        .t = 285,
    },
    struct_Keywords{
        .s = @constCast("del_pattern"),
        .t = 340,
    },
    struct_Keywords{
        .s = @constCast("disambiguate"),
        .t = 355,
    },
    struct_Keywords{
        .s = @constCast("elif"),
        .t = 264,
    },
    struct_Keywords{
        .s = @constCast("else"),
        .t = 263,
    },
    struct_Keywords{
        .s = @constCast("End"),
        .t = 278,
    },
    struct_Keywords{
        .s = @constCast("exec"),
        .t = 362,
    },
    struct_Keywords{
        .s = @constCast("false"),
        .t = 328,
    },
    struct_Keywords{
        .s = @constCast("fct"),
        .t = 292,
    },
    struct_Keywords{
        .s = @constCast("fcts"),
        .t = 330,
    },
    struct_Keywords{
        .s = @constCast("first_t"),
        .t = 304,
    },
    struct_Keywords{
        .s = @constCast("fnm"),
        .t = 291,
    },
    struct_Keywords{
        .s = @constCast("for"),
        .t = 266,
    },
    struct_Keywords{
        .s = @constCast("foreach"),
        .t = 267,
    },
    struct_Keywords{
        .s = @constCast("function"),
        .t = 281,
    },
    struct_Keywords{
        .s = @constCast("global"),
        .t = 353,
    },
    struct_Keywords{
        .s = @constCast("goto"),
        .t = 272,
    },
    struct_Keywords{
        .s = @constCast("gsub"),
        .t = 310,
    },
    struct_Keywords{
        .s = @constCast("hash"),
        .t = 337,
    },
    struct_Keywords{
        .s = @constCast("hasharray"),
        .t = 338,
    },
    struct_Keywords{
        .s = @constCast("if"),
        .t = 261,
    },
    struct_Keywords{
        .s = @constCast("in"),
        .t = 268,
    },
    struct_Keywords{
        .s = @constCast("is_pattern"),
        .t = 341,
    },
    struct_Keywords{
        .s = @constCast("itostr"),
        .t = 293,
    },
    struct_Keywords{
        .s = @constCast("jmp"),
        .t = 300,
    },
    struct_Keywords{
        .s = @constCast("last_t"),
        .t = 305,
    },
    struct_Keywords{
        .s = @constCast("len"),
        .t = 286,
    },
    struct_Keywords{
        .s = @constCast("list2set"),
        .t = 354,
    },
    struct_Keywords{
        .s = @constCast("list_add_top"),
        .t = 343,
    },
    struct_Keywords{
        .s = @constCast("list_push"),
        .t = 343,
    },
    struct_Keywords{
        .s = @constCast("list_add_bot"),
        .t = 344,
    },
    struct_Keywords{
        .s = @constCast("list_append"),
        .t = 344,
    },
    struct_Keywords{
        .s = @constCast("list_del_top"),
        .t = 345,
    },
    struct_Keywords{
        .s = @constCast("list_pop"),
        .t = 345,
    },
    struct_Keywords{
        .s = @constCast("list_del_bot"),
        .t = 346,
    },
    struct_Keywords{
        .s = @constCast("list_chop"),
        .t = 346,
    },
    struct_Keywords{
        .s = @constCast("list_get_top"),
        .t = 347,
    },
    struct_Keywords{
        .s = @constCast("list_top"),
        .t = 347,
    },
    struct_Keywords{
        .s = @constCast("list_get_bot"),
        .t = 348,
    },
    struct_Keywords{
        .s = @constCast("list_bot"),
        .t = 348,
    },
    struct_Keywords{
        .s = @constCast("list_new_tok"),
        .t = 349,
    },
    struct_Keywords{
        .s = @constCast("list_tok"),
        .t = 349,
    },
    struct_Keywords{
        .s = @constCast("list_rel_tok"),
        .t = 350,
    },
    struct_Keywords{
        .s = @constCast("list_tok_rel"),
        .t = 350,
    },
    struct_Keywords{
        .s = @constCast("list_rel"),
        .t = 351,
    },
    struct_Keywords{
        .s = @constCast("list_len"),
        .t = 352,
    },
    struct_Keywords{
        .s = @constCast("lnr"),
        .t = 289,
    },
    struct_Keywords{
        .s = @constCast("lock"),
        .t = 323,
    },
    struct_Keywords{
        .s = @constCast("marks"),
        .t = 331,
    },
    struct_Keywords{
        .s = @constCast("mark"),
        .t = 287,
    },
    struct_Keywords{
        .s = @constCast("match"),
        .t = 303,
    },
    struct_Keywords{
        .s = @constCast("ncore"),
        .t = 316,
    },
    struct_Keywords{
        .s = @constCast("ncpu"),
        .t = 316,
    },
    struct_Keywords{
        .s = @constCast("newtok"),
        .t = 308,
    },
    struct_Keywords{
        .s = @constCast("Next"),
        .t = 276,
    },
    struct_Keywords{
        .s = @constCast("nxt"),
        .t = 298,
    },
    struct_Keywords{
        .s = @constCast("p_start"),
        .t = 300,
    },
    struct_Keywords{
        .s = @constCast("p_end"),
        .t = 295,
    },
    struct_Keywords{
        .s = @constCast("p_bdef"),
        .t = 296,
    },
    struct_Keywords{
        .s = @constCast("p_bref"),
        .t = 297,
    },
    struct_Keywords{
        .s = @constCast("pattern_exists"),
        .t = 341,
    },
    struct_Keywords{
        .s = @constCast("print"),
        .t = 269,
    },
    struct_Keywords{
        .s = @constCast("prv"),
        .t = 299,
    },
    struct_Keywords{
        .s = @constCast("pset"),
        .t = 342,
    },
    struct_Keywords{
        .s = @constCast("range"),
        .t = 290,
    },
    struct_Keywords{
        .s = @constCast("reset"),
        .t = 334,
    },
    struct_Keywords{
        .s = @constCast("restore"),
        .t = 333,
    },
    struct_Keywords{
        .s = @constCast("retrieve"),
        .t = 280,
    },
    struct_Keywords{
        .s = @constCast("return"),
        .t = 302,
    },
    struct_Keywords{
        .s = @constCast("round"),
        .t = 283,
    },
    struct_Keywords{
        .s = @constCast("save"),
        .t = 332,
    },
    struct_Keywords{
        .s = @constCast("seq"),
        .t = 288,
    },
    struct_Keywords{
        .s = @constCast("set_ranges"),
        .t = 314,
    },
    struct_Keywords{
        .s = @constCast("size"),
        .t = 279,
    },
    struct_Keywords{
        .s = @constCast("split"),
        .t = 313,
    },
    struct_Keywords{
        .s = @constCast("src_ln"),
        .t = 335,
    },
    struct_Keywords{
        .s = @constCast("src_nm"),
        .t = 336,
    },
    struct_Keywords{
        .s = @constCast("Stop"),
        .t = 275,
    },
    struct_Keywords{
        .s = @constCast("strchr"),
        .t = 320,
    },
    struct_Keywords{
        .s = @constCast("strstr"),
        .t = 320,
    },
    struct_Keywords{
        .s = @constCast("strcmp"),
        .t = 319,
    },
    struct_Keywords{
        .s = @constCast("strrchr"),
        .t = 321,
    },
    struct_Keywords{
        .s = @constCast("strrstr"),
        .t = 321,
    },
    struct_Keywords{
        .s = @constCast("strlen"),
        .t = 318,
    },
    struct_Keywords{
        .s = @constCast("substr"),
        .t = 309,
    },
    struct_Keywords{
        .s = @constCast("sum"),
        .t = 317,
    },
    struct_Keywords{
        .s = @constCast("terse"),
        .t = 326,
    },
    struct_Keywords{
        .s = @constCast("tofloat"),
        .t = 312,
    },
    struct_Keywords{
        .s = @constCast("toint"),
        .t = 311,
    },
    struct_Keywords{
        .s = @constCast("tostr"),
        .t = 293,
    },
    struct_Keywords{
        .s = @constCast("true"),
        .t = 327,
    },
    struct_Keywords{
        .s = @constCast("txt"),
        .t = 306,
    },
    struct_Keywords{
        .s = @constCast("type"),
        .t = 307,
    },
    struct_Keywords{
        .s = @constCast("typ"),
        .t = 307,
    },
    struct_Keywords{
        .s = @constCast("unlock"),
        .t = 324,
    },
    struct_Keywords{
        .s = @constCast("unset"),
        .t = 301,
    },
    struct_Keywords{
        .s = @constCast("verbose"),
        .t = 329,
    },
    struct_Keywords{
        .s = @constCast("while"),
        .t = 265,
    },
    struct_Keywords{
        .s = @constCast("with"),
        .t = 356,
    },
    struct_Keywords{
        .s = null,
        .t = 0,
    },
};
pub var ops: [20]struct_Keywords = [20]struct_Keywords{
    struct_Keywords{
        .s = @constCast("&&"),
        .t = 364,
    },
    struct_Keywords{
        .s = @constCast("=="),
        .t = 368,
    },
    struct_Keywords{
        .s = @constCast(">="),
        .t = 372,
    },
    struct_Keywords{
        .s = @constCast(">"),
        .t = 370,
    },
    struct_Keywords{
        .s = @constCast("<="),
        .t = 373,
    },
    struct_Keywords{
        .s = @constCast("<"),
        .t = 371,
    },
    struct_Keywords{
        .s = @constCast("!="),
        .t = 369,
    },
    struct_Keywords{
        .s = @constCast("||"),
        .t = 363,
    },
    struct_Keywords{
        .s = @constCast("**"),
        .t = 376,
    },
    struct_Keywords{
        .s = @constCast("|"),
        .t = 365,
    },
    struct_Keywords{
        .s = @constCast("&"),
        .t = 366,
    },
    struct_Keywords{
        .s = @constCast("^"),
        .t = 367,
    },
    struct_Keywords{
        .s = @constCast("++"),
        .t = 378,
    },
    struct_Keywords{
        .s = @constCast("--"),
        .t = 379,
    },
    struct_Keywords{
        .s = @constCast(">>"),
        .t = 375,
    },
    struct_Keywords{
        .s = @constCast("<<"),
        .t = 374,
    },
    struct_Keywords{
        .s = @constCast("@call"),
        .t = 282,
    },
    struct_Keywords{
        .s = @constCast("skip"),
        .t = 271,
    },
    struct_Keywords{
        .s = @constCast("arg"),
        .t = 270,
    },
    struct_Keywords{
        .s = null,
        .t = 0,
    },
};
pub fn hash2_cum(arg_s: [*c]const u8, seq: c_int) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    _ = &seq;
    const static_local_h = struct {
        var h: u64 = 0;
    };
    _ = &static_local_h;
    const static_local_t = struct {
        var t: u8 = 0;
    };
    _ = &static_local_t;
    if (seq == @as(c_int, 0)) {
        static_local_t.t = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        static_local_h.h = @bitCast(@as(c_longlong, @as(c_long, 2290650863) ^ (@as(c_long, 2290650863) << @intCast(@as(c_long, 31)))));
    } else {
        static_local_h.h ^= ((static_local_h.h << @intCast(@as(u64, 7))) ^ (static_local_h.h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, ' ');
    }
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        static_local_h.h ^= ((static_local_h.h << @intCast(@as(u64, 7))) ^ (static_local_h.h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, @bitCast(@as(c_longlong, @as(c_int, (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*))));
    }
    return @truncate(((static_local_h.h << @intCast(@as(u64, 7))) ^ (static_local_h.h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong, @as(c_int, static_local_t.t)))));
}
pub fn hash3(arg_s: [*c]const u8) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    if (@sizeOf(ulong) == @as(c_ulong, 8)) {
        var h: u64 = @bitCast(@as(c_longlong, @as(c_long, 2290650863) ^ (@as(c_long, 2290650863) << @intCast(@as(c_long, 31)))));
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, @bitCast(@as(c_longlong, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return @truncate(((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong, @as(c_int, t)))));
    } else {
        var h: ulong = 2290650863;
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(ulong, 8))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 24))))))) +% @as(ulong, @bitCast(@as(c_long, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return ((h << @intCast(@as(ulong, 7))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 25))))))) ^ @as(ulong, @bitCast(@as(c_long, @as(c_int, t))));
    }
    return undefined;
}
pub fn hash2(arg_s: [*c]const u8) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    if (@sizeOf(ulong) == @as(c_ulong, 8)) {
        var h: u64 = @bitCast(@as(c_longlong, @as(c_long, 2290650863) ^ (@as(c_long, 2290650863) << @intCast(@as(c_long, 31)))));
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, @bitCast(@as(c_longlong, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return @truncate(((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong, @as(c_int, t)))));
    } else {
        var h: ulong = 2290650863;
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(ulong, 8))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 24))))))) +% @as(ulong, @bitCast(@as(c_long, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return ((h << @intCast(@as(ulong, 7))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 25))))))) ^ @as(ulong, @bitCast(@as(c_long, @as(c_int, t))));
    }
    return undefined;
}
pub fn set_break() callconv(.c) void {
    break_out = new_lex(271, null, null);
    break_nm = new_lex(260, null, null);
    break_nm.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, 8) *% @sizeOf(u8), 74)));
    _ = __snprintf_chk(break_nm.*.s, 8, 0, __zibra_object_size(@ptrCast(@alignCast(break_nm.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "_L%d_", v_cnt);
    mk_lab(break_nm, break_out);
}
pub fn add_return(arg_p: [*c]Lextok) callconv(.c) [*c]Lextok {
    var p = arg_p;
    _ = &p;
    var e: [*c]Lextok = undefined;
    _ = &e;
    if (!(p.*.rgt != null)) {
        return p;
    }
    if (p.*.typ == @as(c_int, '=')) {
        e = new_lex(302, null, null);
        return new_lex(';', p, e);
    }
    if (p.*.rgt.*.typ == @as(c_int, ';')) {
        p.*.rgt = add_return(p.*.rgt);
    } else if (p.*.rgt.*.typ != @as(c_int, 302)) {
        e = new_lex(302, null, null);
        p.*.rgt = new_lex(';', p.*.rgt, e);
    }
    return p;
}
pub fn new_lex(arg_tp: c_int, arg_lft: [*c]Lextok, arg_rgt: [*c]Lextok) callconv(.c) [*c]Lextok {
    var tp = arg_tp;
    _ = &tp;
    var lft = arg_lft;
    _ = &lft;
    var rgt = arg_rgt;
    _ = &rgt;
    var p: [*c]Lextok = undefined;
    _ = &p;
    p = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 73)));
    p.*.typ = tp;
    p.*.lft = lft;
    p.*.rgt = rgt;
    p.*.lnr = p_lnr;
    p.*.tag = @bitCast(@as(c_short, @truncate(blk: {
        const ref = &p_seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    })));
    return p;
}
pub fn replace_break(arg_b: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var out = arg_out;
    _ = &out;
    if (!(b != null)) {
        return;
    }
    if (b.*.typ == @as(c_int, 273)) {
        b.*.typ = 272;
        b.*.lft = out;
    }
    replace_break(b.*.lft, out);
    if (b.*.typ != @as(c_int, 265)) {
        replace_break(b.*.rgt, out);
    }
}
pub fn replace_continue(arg_b: [*c]Lextok, arg_stub: [*c]Lextok) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var stub = arg_stub;
    _ = &stub;
    if (!(b != null)) {
        return;
    }
    if (b.*.typ == @as(c_int, 274)) {
        b.*.typ = ';';
        b.*.lft = stub.*.lft;
        b.*.rgt = stub.*.rgt;
    }
    replace_continue(b.*.lft, stub);
    replace_continue(b.*.rgt, stub);
}
pub fn mk_foreach_token_in_pattern(arg_nm: [*c]Lextok, arg_p: [*c]Lextok, arg_body: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) [*c]Lextok {
    var nm = arg_nm;
    _ = &nm;
    var p = arg_p;
    _ = &p;
    var body = arg_body;
    _ = &body;
    var out = arg_out;
    _ = &out;
    const static_local_ln = struct {
        var ln: c_int = 0;
    };
    _ = &static_local_ln;
    var from: [*c]Lextok = new_lex('.', p, new_lex(300, null, null));
    _ = &from;
    var upto: [*c]Lextok = new_lex('.', p, new_lex(295, null, null));
    _ = &upto;
    var temp: [*c]Lextok = new_lex(260, null, null);
    _ = &temp;
    temp.*.s = @constCast("temp");
    var init1: [*c]Lextok = new_lex('=', temp, upto);
    _ = &init1;
    var init2: [*c]Lextok = new_lex('=', nm, from);
    _ = &init2;
    var seq1: [*c]Lextok = new_lex('.', nm, new_lex(288, null, null));
    _ = &seq1;
    var seq2: [*c]Lextok = new_lex('.', temp, new_lex(288, null, null));
    _ = &seq2;
    var seq3: [*c]Lextok = new_lex('.', from, new_lex(288, null, null));
    _ = &seq3;
    var nxt: [*c]Lextok = new_lex('.', nm, new_lex(298, null, null));
    _ = &nxt;
    var cond: [*c]Lextok = new_lex(373, seq1, seq2);
    _ = &cond;
    var incr: [*c]Lextok = new_lex('=', nm, nxt);
    _ = &incr;
    var loop: [*c]Lextok = new_lex(260, null, null);
    _ = &loop;
    loop.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, 8) *% @sizeOf(u8), 74)));
    _ = __snprintf_chk(loop.*.s, 8, 0, __zibra_object_size(@ptrCast(@alignCast(loop.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "_%d@_", blk: {
        const ref = &static_local_ln.ln;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    var gt: [*c]Lextok = new_lex(272, loop, null);
    _ = &gt;
    var s1: [*c]Lextok = new_lex(';', body, incr);
    _ = &s1;
    var s2: [*c]Lextok = new_lex(';', s1, gt);
    _ = &s2;
    var whl: [*c]Lextok = new_lex(265, cond, s2);
    _ = &whl;
    mk_lab(loop, whl);
    var both: [*c]Lextok = new_lex(';', init2, whl);
    _ = &both;
    var prep: [*c]Lextok = new_lex(';', init1, both);
    _ = &prep;
    var c_nxt: [*c]Lextok = new_lex('.', nm, new_lex(298, null, null));
    _ = &c_nxt;
    var c_incr: [*c]Lextok = new_lex('=', nm, c_nxt);
    _ = &c_incr;
    var c_gt: [*c]Lextok = new_lex(272, loop, null);
    _ = &c_gt;
    var c_continue: [*c]Lextok = new_lex(';', c_incr, c_gt);
    _ = &c_continue;
    replace_continue(body, c_continue);
    var zero: [*c]Lextok = new_lex(258, null, null);
    _ = &zero;
    var brk_1: [*c]Lextok = new_lex(272, out, null);
    _ = &brk_1;
    var cc: [*c]Lextok = new_lex(368, seq3, zero);
    _ = &cc;
    var ff: [*c]Lextok = new_lex(261, cc, brk_1);
    _ = &ff;
    var top_2: [*c]Lextok = new_lex(';', ff, prep);
    _ = &top_2;
    return top_2;
}
pub fn mk_foreach(arg_opt_type: [*c]Lextok, arg_nm: [*c]Lextok, arg_p: [*c]Lextok, arg_body: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) [*c]Lextok {
    var opt_type = arg_opt_type;
    _ = &opt_type;
    var nm = arg_nm;
    _ = &nm;
    var p = arg_p;
    _ = &p;
    var body = arg_body;
    _ = &body;
    var out = arg_out;
    _ = &out;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "mk_foreach".*;
    };
    _ = &static_local___func__;
    var whl: [*c]Lextok = undefined;
    _ = &whl;
    var seq: [*c]Lextok = undefined;
    _ = &seq;
    var cond: [*c]Lextok = undefined;
    _ = &cond;
    var asgn: [*c]Lextok = undefined;
    _ = &asgn;
    var nxt: [*c]Lextok = undefined;
    _ = &nxt;
    var zero: [*c]Lextok = undefined;
    _ = &zero;
    var loop: [*c]Lextok = undefined;
    _ = &loop;
    var s1: [*c]Lextok = undefined;
    _ = &s1;
    var s2: [*c]Lextok = undefined;
    _ = &s2;
    var gt: [*c]Lextok = undefined;
    _ = &gt;
    const static_local_ln = struct {
        var ln: c_int = 0;
    };
    _ = &static_local_ln;
    var is_set: c_int = undefined;
    _ = &is_set;
    if (opt_type != null) {
        if (__builtin.expect(@as(c_long, @intFromBool(!(opt_type.*.typ == @as(c_int, 260)))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 820, "opt_type->typ == NAME");
        } else _ = @as(c_int, 0);
        if (strcmp(opt_type.*.s, "token") == @as(c_int, 0)) {
            opt_type = null;
        } else if (strcmp(opt_type.*.s, "pattern") == @as(c_int, 0)) {} else if ((strcmp(opt_type.*.s, "index") == @as(c_int, 0)) or (strcmp(opt_type.*.s, "element") == @as(c_int, 0))) {
            if (true) {
                return mk_for(nm, p, body, out);
            } else {
                _ = fprintf(__stderrp, "error: foreach %s (...) should be: for (...)\n", opt_type.*.s);
                return new_lex(275, null, null);
            }
        } else {
            _ = fprintf(__stderrp, "error: usage: foreach [pattern token index] (...)\n");
            return new_lex(275, null, null);
        }
    }
    if (!(p != null) or !(p.*.s != null)) {
        _ = fprintf(__stderrp, "foreach: bad format: missing name\n");
        return new_lex(275, null, null);
    }
    replace_break(body, out);
    is_set = is_pset(p.*.s);
    if (!(is_set != 0) and !(opt_type != null)) {
        if (p.*.typ == @as(c_int, 260)) {
            return mk_foreach_token_in_pattern(nm, p, body, out);
        }
        _ = fprintf(__stderrp, "error: unexpected type '%d' of '%s'\n", p.*.typ, p.*.s);
        return new_lex(275, null, null);
    }
    zero = new_lex(258, null, null);
    var a1: [*c]Lextok = new_lex(342, p, null);
    _ = &a1;
    var a2: [*c]Lextok = new_lex('=', nm, a1);
    _ = &a2;
    seq = new_lex('.', nm, new_lex(288, null, null));
    nxt = new_lex('.', nm, new_lex(298, null, null));
    cond = new_lex(370, seq, zero);
    asgn = new_lex('=', nm, nxt);
    loop = new_lex(260, null, null);
    loop.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, 8) *% @sizeOf(u8), 74)));
    _ = __snprintf_chk(loop.*.s, 8, 0, __zibra_object_size(@ptrCast(@alignCast(loop.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "_@%d@_", blk: {
        const ref = &static_local_ln.ln;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    gt = new_lex(272, loop, null);
    s1 = new_lex(';', body, asgn);
    s2 = new_lex(';', s1, gt);
    whl = new_lex(265, cond, s2);
    mk_lab(loop, whl);
    var both: [*c]Lextok = new_lex(';', a2, whl);
    _ = &both;
    var c_nxt: [*c]Lextok = new_lex('.', nm, new_lex(298, null, null));
    _ = &c_nxt;
    var c_incr: [*c]Lextok = new_lex('=', nm, c_nxt);
    _ = &c_incr;
    var c_gt: [*c]Lextok = new_lex(272, loop, null);
    _ = &c_gt;
    var c_continue: [*c]Lextok = new_lex(';', c_incr, c_gt);
    _ = &c_continue;
    replace_continue(body, c_continue);
    return both;
}
pub fn mk_for(arg_nm: [*c]Lextok, arg_ar: [*c]Lextok, arg_body: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) [*c]Lextok {
    var nm = arg_nm;
    _ = &nm;
    var ar = arg_ar;
    _ = &ar;
    var body = arg_body;
    _ = &body;
    var out = arg_out;
    _ = &out;
    var mrk: [*c]Lextok = undefined;
    _ = &mrk;
    var seq: [*c]Lextok = undefined;
    _ = &seq;
    var asgn1: [*c]Lextok = undefined;
    _ = &asgn1;
    var asgn2: [*c]Lextok = undefined;
    _ = &asgn2;
    var loop: [*c]Lextok = undefined;
    _ = &loop;
    var cond: [*c]Lextok = undefined;
    _ = &cond;
    var whl: [*c]Lextok = undefined;
    _ = &whl;
    var txt: [*c]Lextok = undefined;
    _ = &txt;
    var setv: [*c]Lextok = undefined;
    _ = &setv;
    var one: [*c]Lextok = undefined;
    _ = &one;
    var incr: [*c]Lextok = undefined;
    _ = &incr;
    var zero: [*c]Lextok = undefined;
    _ = &zero;
    var s1: [*c]Lextok = undefined;
    _ = &s1;
    var s2: [*c]Lextok = undefined;
    _ = &s2;
    var s3: [*c]Lextok = undefined;
    _ = &s3;
    var s4: [*c]Lextok = undefined;
    _ = &s4;
    var gt: [*c]Lextok = undefined;
    _ = &gt;
    var tt: [*c]Lextok = undefined;
    _ = &tt;
    var asgn3: [*c]Lextok = undefined;
    _ = &asgn3;
    var c_gt: [*c]Lextok = undefined;
    _ = &c_gt;
    var c_skp: [*c]Lextok = undefined;
    _ = &c_skp;
    var c_continue: [*c]Lextok = undefined;
    _ = &c_continue;
    const static_local_ln = struct {
        var ln: c_int = 0;
    };
    _ = &static_local_ln;
    var ix: c_int = 0;
    _ = &ix;
    one = new_lex(258, null, null);
    one.*.val = 1;
    zero = new_lex(258, null, null);
    replace_break(body, out);
    _ = mk_var(nm.*.s, STR, ix);
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            var vn: [*c]Var_nm = mk_var("__tmp__", PTR, ix);
            _ = &vn;
            if (vn != null) {
                vn.*.rtyp = PTR;
            }
        }
    }
    tt = new_lex(260, null, null);
    tt.*.s = @constCast("__tmp__");
    mrk = new_lex('.', tt, new_lex(287, null, null));
    seq = new_lex('.', tt, new_lex(288, null, null));
    txt = new_lex('.', tt, new_lex(306, null, null));
    asgn1 = new_lex('=', seq, new_lex(279, null, ar));
    asgn2 = new_lex('=', mrk, zero);
    asgn3 = new_lex('=', nm, txt);
    cond = new_lex(371, mrk, seq);
    incr = new_lex('=', mrk, new_lex('+', mrk, one));
    setv = new_lex('=', txt, new_lex(280, mrk, ar));
    loop = new_lex(260, null, null);
    loop.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulong, 8) *% @sizeOf(u8), 74)));
    _ = __snprintf_chk(loop.*.s, 8, 0, __zibra_object_size(@ptrCast(@alignCast(loop.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "_@%d_", blk: {
        const ref = &static_local_ln.ln;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    gt = new_lex(272, loop, null);
    s1 = new_lex(';', body, gt);
    s2 = new_lex(';', incr, s1);
    s3 = new_lex(';', asgn3, s2);
    s4 = new_lex(';', setv, s3);
    whl = new_lex(265, cond, s4);
    mk_lab(loop, whl);
    s4 = new_lex(';', asgn2, whl);
    c_skp = new_lex(271, null, null);
    c_gt = new_lex(272, loop, null);
    c_continue = new_lex(';', c_skp, c_gt);
    replace_continue(body, c_continue);
    return new_lex(';', asgn1, s4);
}
pub fn check_global(arg_nm: [*c]Lextok) callconv(.c) void {
    var nm = arg_nm;
    _ = &nm;
    if ((nm != null) and (@as(?*anyopaque, @ptrCast(@alignCast(in_fct_def))) != @as(?*anyopaque, null))) {
        _ = fprintf(__stderrp, "fct def %s is nested in fct def %s\n", nm.*.s, in_fct_def.*.s);
        xxerror("nested function definition");
    }
    in_fct_def = nm;
}
pub fn mk_lab(arg_t: [*c]Lextok, arg_p: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var p = arg_p;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "mk_lab".*;
    };
    _ = &static_local___func__;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    if (__builtin.expect(@as(c_long, @intFromBool(!(p != null))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 991, "p");
    } else _ = @as(c_int, 0);
    {
        n = lab_lst;
        while (n != null) : (n = n.*.nxt) {
            if (strcmp(n.*.nm, t.*.s) == @as(c_int, 0)) {
                if (!(no_match != 0)) {
                    var op: [*c]Lextok = @ptrCast(@alignCast(n.*.pm));
                    _ = &op;
                    if (((p != null) and (op != null)) and (op.*.lnr != p.*.lnr)) {
                        _ = fprintf(__stderrp, "line %d: warning: label '%s' redefined\n", p.*.lnr, t.*.s);
                    }
                }
                if (n.*.pm != @as([*c]Prim, @ptrCast(@alignCast(p)))) {
                    n.*.pm = @ptrCast(@alignCast(p));
                    n.*.cdepth = Cdepth[@as(c_int, 0)];
                }
                return;
            }
        }
    }
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Var_nm), 75)));
    n.*.nm = t.*.s;
    n.*.pm = @ptrCast(@alignCast(p));
    n.*.s = if (in_fct_def != null) in_fct_def.*.s else @constCast("global");
    n.*.cdepth = Cdepth[@as(c_int, 0)];
    n.*.nxt = lab_lst;
    lab_lst = n;
}
pub fn find_label(arg_s: [*c]u8) callconv(.c) [*c]Lextok {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "find_label".*;
    };
    _ = &static_local___func__;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var scp: [*c]u8 = if (in_fct_def != null) in_fct_def.*.s else @constCast("global");
    _ = &scp;
    {
        n = lab_lst;
        while (n != null) : (n = n.*.nxt) {
            if (strcmp(n.*.nm, s) == @as(c_int, 0)) {
                if (__builtin.expect(@as(c_long, @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(n.*.s))) != @as(?*anyopaque, null)))), @as(c_long, 0)) != 0) {
                    __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1025, "n->s != NULL");
                } else _ = @as(c_int, 0);
                if (strcmp(n.*.s, scp) == @as(c_int, 0)) {
                    return @ptrCast(@alignCast(n.*.pm));
                }
            }
        }
    }
    _ = fprintf(__stderrp, "error: label '%s' undefined in current scope (%s)\n", s, scp);
    return null;
}
pub fn expect(arg_if_t: c_int, arg_then_t: c_int, arg_else_t: c_int) callconv(.c) void {
    var if_t = arg_if_t;
    _ = &if_t;
    var then_t = arg_then_t;
    _ = &then_t;
    var else_t = arg_else_t;
    _ = &else_t;
    var n: c_int = undefined;
    _ = &n;
    n = fgetc(pfd);
    if (n == if_t) {
        xxlval.*.typ = then_t;
    } else {
        _ = ungetc(n, pfd);
        xxlval.*.typ = else_t;
    }
}
pub fn string() callconv(.c) void {
    var n: c_int = undefined;
    _ = &n;
    var i: c_int = 0;
    _ = &i;
    xxlval.*.typ = 259;
    xxlval.*.s = @constCast("");
    _ = __memset_chk(@ptrCast(@alignCast(yytext)), 0, 2048, __zibra_object_size(@ptrCast(@alignCast(yytext)), 0));
    while ((blk: {
        const tmp = fgetc(pfd);
        n = tmp;
        break :blk tmp;
    }) != @as(c_int, '"')) {
        if (n == @as(c_int, '\\')) {
            yytext[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ] = @bitCast(@as(i8, @truncate(n)));
            n = fgetc(pfd);
        }
        if ((n == -@as(c_int, 1)) or (i > @as(c_int, 1024))) {
            xxerror("unterminated string");
            break;
        }
        yytext[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &i;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            })))
        ] = @bitCast(@as(i8, @truncate(n)));
    }
    yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
    xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen(yytext) +% @as(usize, 1), 76)));
    _ = __strcpy_chk(xxlval.*.s, yytext, __zibra_object_size(@ptrCast(@alignCast(xxlval.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
}
pub fn fixstr(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "fixstr".*;
    };
    _ = &static_local___func__;
    var s: [*c]u8 = undefined;
    _ = &s;
    if (__builtin.expect(@as(c_long, @intFromBool(!(t.*.typ == @as(c_int, 259)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1074, "t->typ == STRING");
    } else _ = @as(c_int, 0);
    {
        s = t.*.s;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (@as(c_int, s.*) == @as(c_int, '\\')) {
                if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, 't')) {
                    (blk: {
                        const ref = &s;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = ' ';
                    s.* = '\t';
                } else if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '\\')) {
                    s += 1;
                } else if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, 'n')) {
                    if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))).*) == @as(c_int, '\x00')) {
                        (blk: {
                            const ref = &s;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk tmp;
                        }).* = '\n';
                        s.* = '\x00';
                    } else {
                        (blk: {
                            const ref = &s;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk tmp;
                        }).* = ' ';
                        s.* = '\n';
                    }
                }
            }
        }
    }
}
pub fn prog_lex() callconv(.c) c_int {
    var n: c_int = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    const static_local_deferred_if = struct {
        var deferred_if: c_int = 0;
    };
    _ = &static_local_deferred_if;
    xxlval = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 77)));
    xxlval.*.lnr = p_lnr;
    yytext[@as(c_int, 0)] = '\x00';
    if (static_local_deferred_if.deferred_if != 0) {
        xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen("if") +% @as(usize, 1), 78)));
        _ = __strcpy_chk(xxlval.*.s, "if", __zibra_object_size(@ptrCast(@alignCast(xxlval.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
        xxlval.*.typ = 261;
        static_local_deferred_if.deferred_if = 0;
    } else while (true) {
        n = fgetc(pfd);
        if (n == @as(c_int, '\n')) {
            p_lnr += 1;
            xxlval.*.lnr += 1;
        }
        if (isspace(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) {
            continue;
        }
        if (isdigit(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) {
            {
                i = 0;
                while ((isdigit(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) or (n == @as(c_int, '.'))) : (i += 1) {
                    yytext[@bitCast(@as(isize, @intCast(i)))] = @bitCast(@as(i8, @truncate(n)));
                    n = fgetc(pfd);
                }
            }
            _ = ungetc(n, pfd);
            yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
            if (@as(?*anyopaque, @ptrCast(@alignCast(strchr(yytext, '.')))) != @as(?*anyopaque, null)) {
                xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen(yytext) +% @as(usize, 1), 78)));
                _ = __strcpy_chk(xxlval.*.s, yytext, __zibra_object_size(@ptrCast(@alignCast(xxlval.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                xxlval.*.typ = 259;
            } else {
                xxlval.*.val = atoi(yytext);
                xxlval.*.typ = 258;
            }
        } else if (isalpha(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) {
            {
                i = 0;
                while ((isalnum(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) or (n == @as(c_int, '_'))) : (i += 1) {
                    yytext[@bitCast(@as(isize, @intCast(i)))] = @bitCast(@as(i8, @truncate(n)));
                    n = fgetc(pfd);
                }
            }
            _ = ungetc(n, pfd);
            yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
            if (strcmp(yytext, "elif") == @as(c_int, 0)) {
                _ = __strcpy_chk(yytext, "else", __zibra_object_size(@ptrCast(@alignCast(yytext)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                static_local_deferred_if.deferred_if += 1;
            }
            xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen(yytext) +% @as(usize, 1), 78)));
            _ = __strcpy_chk(xxlval.*.s, yytext, __zibra_object_size(@ptrCast(@alignCast(xxlval.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
            xxlval.*.typ = 260;
            {
                i = 0;
                while (key[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
                    if (strcmp(yytext, key[@bitCast(@as(isize, @intCast(i)))].s) == @as(c_int, 0)) {
                        xxlval.*.typ = key[@bitCast(@as(isize, @intCast(i)))].t;
                        break;
                    }
                }
            }
        } else {
            if (n == @as(c_int, '#')) {
                n = fgetc(pfd);
                if ((n == @as(c_int, '\n')) or (n == @as(c_int, '\r'))) {
                    p_lnr += 1;
                    xxlval.*.lnr += 1;
                    continue;
                }
                if ((n == @as(c_int, '#')) or (isspace(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0)) {
                    while ((blk: {
                        const tmp = fgetc(pfd);
                        n = tmp;
                        break :blk tmp;
                    }) != @as(c_int, '\n')) {
                        if (n == -@as(c_int, 1)) {
                            break;
                        }
                    }
                    p_lnr += 1;
                    xxlval.*.lnr += 1;
                    continue;
                }
                _ = ungetc(n, pfd);
                xxlval.*.typ = '#';
                break;
            }
            blk: {
                switch (n) {
                    @as(c_int, '\\') => {
                        xxlval.*.typ = fgetc(pfd);
                        break :blk;
                    },
                    @as(c_int, '"') => {
                        string();
                        break :blk;
                    },
                    @as(c_int, '>') => {
                        n = fgetc(pfd);
                        blk_1: {
                            switch (n) {
                                @as(c_int, '=') => {
                                    xxlval.*.typ = 372;
                                    break :blk_1;
                                },
                                @as(c_int, '>') => {
                                    xxlval.*.typ = 375;
                                    break :blk_1;
                                },
                                else => {
                                    xxlval.*.typ = 370;
                                    _ = ungetc(n, pfd);
                                    break :blk_1;
                                },
                            }
                        }
                        break :blk;
                    },
                    @as(c_int, '<') => {
                        n = fgetc(pfd);
                        blk_1: {
                            switch (n) {
                                @as(c_int, '=') => {
                                    xxlval.*.typ = 373;
                                    break :blk_1;
                                },
                                @as(c_int, '<') => {
                                    xxlval.*.typ = 374;
                                    break :blk_1;
                                },
                                else => {
                                    xxlval.*.typ = 371;
                                    _ = ungetc(n, pfd);
                                    break :blk_1;
                                },
                            }
                        }
                        break :blk;
                    },
                    @as(c_int, '=') => {
                        expect('=', 368, n);
                        break :blk;
                    },
                    @as(c_int, '!') => {
                        expect('=', 369, n);
                        break :blk;
                    },
                    @as(c_int, '*') => {
                        expect('*', 376, n);
                        break :blk;
                    },
                    @as(c_int, '|') => {
                        expect('|', 363, 365);
                        break :blk;
                    },
                    @as(c_int, '&') => {
                        expect('&', 364, 366);
                        break :blk;
                    },
                    @as(c_int, '+') => {
                        expect('+', 378, n);
                        break :blk;
                    },
                    @as(c_int, '-') => {
                        expect('-', 379, n);
                        break :blk;
                    },
                    else => {
                        xxlval.*.typ = n;
                        break :blk;
                    },
                }
            }
        }
        break;
    }
    return xxlval.*.typ;
}
pub fn tok2txt(arg_t: [*c]Lextok, arg_x: [*c]FILE) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    var i: c_int = undefined;
    _ = &i;
    var buf: [1024]u8 = undefined;
    _ = &buf;
    var s: [*c]u8 = undefined;
    _ = &s;
    if (!(t != null) or !(x != null)) {
        return;
    }
    if ((x != __stdoutp) and (x != __stderrp)) {
        _ = fprintf(x, "N%d:%d: ", t.*.tag, t.*.lnr);
    }
    {
        i = 0;
        while (key[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
            if (t.*.typ == key[@bitCast(@as(isize, @intCast(i)))].t) {
                _ = fprintf(x, "%s", key[@bitCast(@as(isize, @intCast(i)))].s);
                break;
            }
        }
    }
    if (!(t.*.s != null)) {
        t.*.s = @constCast("?");
    }
    if ((t.*.typ == @as(c_int, 260)) or (t.*.typ == @as(c_int, 259))) {
        _ = __strncpy_chk(@ptrCast(@alignCast(&buf)), t.*.s, @sizeOf(@TypeOf(buf)) -% @as(c_ulong, 1), __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buf))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
        buf[@sizeOf(@TypeOf(buf)) -% @as(c_ulong, 1)] = '\x00';
        {
            s = @ptrCast(@alignCast(&buf));
            while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
                if (@as(c_int, s.*) == @as(c_int, '\n')) {
                    s.* = ' ';
                }
            }
        }
        _ = fprintf(x, " %s", @as([*c]u8, @ptrCast(@alignCast(&buf))));
    } else if (t.*.typ == @as(c_int, 258)) {
        _ = fprintf(x, " %d", t.*.val);
    } else if (t.*.typ == @as(c_int, 282)) {
        _ = fprintf(x, "  %s()", t.*.lft.*.s);
    } else {
        if (!(key[@bitCast(@as(isize, @intCast(i)))].s != null)) {
            {
                i = 0;
                while (ops[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
                    if (t.*.typ == ops[@bitCast(@as(isize, @intCast(i)))].t) {
                        break;
                    }
                }
            }
            if (ops[@bitCast(@as(isize, @intCast(i)))].s != null) {
                _ = fprintf(x, "%s", ops[@bitCast(@as(isize, @intCast(i)))].s);
            } else if (isprint(t.*.typ) != 0) {
                if ((((t.*.typ == @as(c_int, '#')) or (t.*.typ == @as(c_int, '@'))) and (t.*.rgt != null)) and (t.*.rgt.*.s != null)) {
                    _ = fprintf(x, "%s", t.*.rgt.*.s);
                } else {
                    _ = fprintf(x, "'%c'", t.*.typ);
                }
            } else {
                _ = fprintf(x, "%d", t.*.typ);
            }
        }
    }
    if ((x == __stdoutp) or (x == __stderrp)) {
        _ = fprintf(x, "\n");
    }
}
pub fn draw_ast(arg_t: [*c]Lextok, arg_x: [*c]FILE) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    if (!(t != null) or (@as(c_int, t.*.tag) != 0)) {
        return;
    }
    t.*.tag = @bitCast(@as(c_short, @truncate(blk: {
        const ref = &p_seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    })));
    _ = fprintf(x, "n%d [label=\"", t.*.tag);
    tok2txt(t, x);
    _ = fprintf(x, "\"];\n");
    if (t.*.lft != null) {
        draw_ast(t.*.lft, x);
        _ = fprintf(x, "n%d -> n%d [label=L];\n", t.*.tag, t.*.lft.*.tag);
    }
    if (t.*.rgt != null) {
        draw_ast(t.*.rgt, x);
        _ = fprintf(x, "n%d -> n%d [label=R];\n", t.*.tag, t.*.rgt.*.tag);
    }
}
pub fn opt_fsm(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 8)) != 0)) {
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 8))));
    }
    while ((t.*.a != null) and (t.*.a.*.typ == @as(c_int, 271))) {
        t.*.a = t.*.a.*.a;
    }
    while ((t.*.b != null) and (t.*.b.*.typ == @as(c_int, 271))) {
        t.*.b = t.*.b.*.a;
    }
    while (((t.*.a != null) and (t.*.a.*.typ == @as(c_int, ';'))) and !(t.*.a.*.b != null)) {
        t.*.a = t.*.a.*.a;
    }
    opt_fsm(t.*.a);
    opt_fsm(t.*.b);
}
pub fn draw_fsm(arg_t: [*c]Lextok, arg_x: [*c]FILE) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 4)) != 0)) {
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 4))));
    }
    if (!(@as(c_int, t.*.tag) != 0)) {
        t.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
    }
    _ = fprintf(x, "n%d [label=\"", t.*.tag);
    tok2txt(t, x);
    _ = fprintf(x, "\"];\n");
    if ((t.*.typ == @as(c_int, 276)) or (t.*.typ == @as(c_int, 275))) {
        return;
    }
    if (t.*.typ == @as(c_int, 282)) {
        if (t.*.c != null) {
            draw_fsm(t.*.c, x);
            _ = fprintf(x, "n%d -> n%d [label=nxt];\n", t.*.tag, t.*.c.*.tag);
        }
        return;
    }
    if (t.*.a != null) {
        draw_fsm(t.*.a, x);
        _ = fprintf(x, "n%d -> n%d [label=nxt];\n", t.*.tag, t.*.a.*.tag);
    }
    if (t.*.b != null) {
        draw_fsm(t.*.b, x);
        _ = fprintf(x, "n%d -> n%d [label=else];\n", t.*.tag, t.*.b.*.tag);
    }
}
pub fn dump_graph(arg_fd: [*c]FILE, arg_t: [*c]Lextok, arg_tag: [*c]u8) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var t = arg_t;
    _ = &t;
    var tag = arg_tag;
    _ = &tag;
    var i: c_int = undefined;
    _ = &i;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 16)) != 0)) {
        _ = fprintf(fd, "N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(t))));
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 16))));
    }
    if (((t != null) and (t.*.s != null)) and (strchr(t.*.s, '\n') != null)) {
        if (@as(c_int, t.*.s[@as(c_int, 0)]) != @as(c_int, '\n')) {
            _ = fprintf(fd, "N%p [label=\"%s %d %c..<nl> ", @as(?*anyopaque, @ptrCast(@alignCast(t))), tag, if (t != null) t.*.typ else -@as(c_int, 1), t.*.s[@as(c_int, 0)]);
        } else {
            _ = fprintf(fd, "N%p [label=\"%s %d %s ", @as(?*anyopaque, @ptrCast(@alignCast(t))), tag, if (t != null) t.*.typ else -@as(c_int, 1), @constCast("...<nl>"));
        }
    } else {
        _ = fprintf(fd, "N%p [label=\"%s %d %s ", @as(?*anyopaque, @ptrCast(@alignCast(t))), tag, if (t != null) t.*.typ else -@as(c_int, 1), if ((t != null) and (t.*.s != null)) t.*.s else @constCast(""));
    }
    {
        i = 0;
        while (key[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
            if (t.*.typ == key[@bitCast(@as(isize, @intCast(i)))].t) {
                _ = fprintf(fd, "%s", key[@bitCast(@as(isize, @intCast(i)))].s);
                break;
            }
        }
    }
    blk: {
        switch (t.*.typ) {
            @as(c_int, 258) => {
                _ = fprintf(fd, "NR %d", t.*.val);
                break :blk;
            },
            @as(c_int, 368) => {
                _ = fprintf(fd, "EQ");
                break :blk;
            },
            @as(c_int, 373) => {
                _ = fprintf(fd, "<=");
                break :blk;
            },
            @as(c_int, 372) => {
                _ = fprintf(fd, ">=");
                break :blk;
            },
            @as(c_int, 371) => {
                _ = fprintf(fd, "<");
                break :blk;
            },
            @as(c_int, 370) => {
                _ = fprintf(fd, ">");
                break :blk;
            },
            @as(c_int, '.') => {
                _ = fprintf(fd, ".");
                break :blk;
            },
            @as(c_int, ';') => {
                _ = fprintf(fd, ";");
                break :blk;
            },
            @as(c_int, '=') => {
                _ = fprintf(fd, "=");
                break :blk;
            },
            @as(c_int, 270) => {
                _ = fprintf(fd, "arg");
                break :blk;
            },
            @as(c_int, 259) => {
                _ = fprintf(fd, "str");
                break :blk;
            },
            @as(c_int, 271) => {
                _ = fprintf(fd, "skip");
                break :blk;
            },
            @as(c_int, 262) => {
                _ = fprintf(fd, "if2");
                break :blk;
            },
            @as(c_int, 261) => {
                _ = fprintf(fd, "if");
                break :blk;
            },
            @as(c_int, 272) => {
                _ = fprintf(fd, "goto");
                break :blk;
            },
            else => {},
        }
    }
    _ = fprintf(fd, "\" shape=box];\n");
    if (t.*.lft != null) {
        _ = fprintf(fd, "N%p -> N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(t))), @as(?*anyopaque, @ptrCast(@alignCast(t.*.lft))));
        dump_graph(fd, t.*.lft, @constCast("L"));
    }
    if (t.*.rgt != null) {
        _ = fprintf(fd, "N%p -> N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(t))), @as(?*anyopaque, @ptrCast(@alignCast(t.*.rgt))));
        dump_graph(fd, t.*.rgt, @constCast("R"));
    }
}
pub fn fix_while(arg_t: [*c]Lextok) callconv(.c) [*c]Lextok {
    var t = arg_t;
    _ = &t;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 1)) != 0)) {
        return t;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
    }
    t.*.lft = fix_while(t.*.lft);
    t.*.rgt = fix_while(t.*.rgt);
    if (t.*.typ == @as(c_int, 265)) {
        var d: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &d;
        var e: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &e;
        var f: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &f;
        var g: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &g;
        d.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        d.*.lnr = t.*.lnr;
        d.*.typ = ';';
        e.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        e.*.lnr = t.*.lnr;
        e.*.typ = 271;
        f.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        f.*.lnr = t.*.lnr;
        f.*.typ = 0;
        g.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        g.*.lnr = t.*.lnr;
        g.*.typ = ';';
        {
            const ref = &d.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        {
            const ref = &e.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        {
            const ref = &g.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        d.*.lft = t;
        d.*.rgt = e;
        t.*.typ = 262;
        t.*.a = g;
        g.*.lft = t.*.rgt;
        g.*.rgt = t;
        t.*.rgt = f;
        f.*.lft = g;
        {
            const ref = &f.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        return d;
    }
    if (t.*.typ == @as(c_int, 261)) {
        t.*.a = t.*.rgt.*.lft;
        t.*.b = t.*.rgt.*.rgt;
    }
    return t;
}
pub fn add_fct(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "add_fct".*;
    };
    _ = &static_local___func__;
    var f: [*c]Function = undefined;
    _ = &f;
    if (__builtin.expect(@as(c_long, @intFromBool(!((t.*.lft != null) and (t.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1567, "t->lft && t->rgt");
    } else _ = @as(c_int, 0);
    f = @ptrCast(@alignCast(emalloc(@sizeOf(Function), 80)));
    f.*.nm = t.*.lft.*.lft;
    f.*.formal = t.*.lft.*.rgt;
    f.*.body = t.*.rgt;
    f.*.nxt = functions;
    functions = f;
}
pub fn map_var(arg_ref_p: [*c][*c]Prim, arg_name: [*c]Lextok, arg_expr: [*c]Lextok, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var name = arg_name;
    _ = &name;
    var expr = arg_expr;
    _ = &expr;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "map_var".*;
    };
    _ = &static_local___func__;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!(name.*.typ == @as(c_int, 260)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1584, "name->typ == NAME");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1585, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    Cdepth[@bitCast(@as(isize, @intCast(ix)))] -= 1;
    eval_prog(ref_p, expr, &tmp, ix);
    Cdepth[@bitCast(@as(isize, @intCast(ix)))] += 1;
    if ((expr.*.typ == @as(c_int, 260)) and (is_aname(expr.*.s, ix) != 0)) {
        _ = fprintf(__stderrp, "error: the basename of an associative array (%s) cannot be passed as a parameter\n", expr.*.s);
        show_error(__stderrp, expr.*.lnr);
    }
    n = mk_var(name.*.s, @bitCast(tmp.rtyp), ix);
    if (n.*.cdepth == @as(c_int, 0)) {
        _ = fprintf(__stderrp, "error: parameter name '%s' clashes with a global variable named '%s'\n", n.*.nm, n.*.nm);
    }
    if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
        if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1605, "ix >= 0 && ix < Ncore");
        } else _ = @as(c_int, 0);
        _ = printf("level %d, created parameter %s of type: ", Cdepth[@bitCast(@as(isize, @intCast(ix)))], name.*.s);
        what_type(__stdoutp, tmp.rtyp);
        _ = printf(": ");
    }
    blk: {
        switch (tmp.rtyp) {
            @as(Renum, VAL) => {
                n.*.v = tmp.val;
                if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
                    _ = printf("%f\n", tmp.val);
                }
                break :blk;
            },
            @as(Renum, STR) => {
                n.*.s = tmp.s;
                if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
                    _ = printf("%s\n", tmp.s);
                }
                break :blk;
            },
            @as(Renum, PTR) => {
                if (tmp.ptr != null) {
                    n.*.pm = tmp.ptr;
                } else {
                    n.*.pm = &none;
                    n.*.pm.*.seq = 0;
                }
                if ((sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) and (n.*.pm.*.fnm != null)) {
                    _ = printf("%s:%d\n", n.*.pm.*.fnm, n.*.pm.*.lnr);
                }
                break :blk;
            },
            else => {
                _ = fprintf(__stderrp, "line %d: error: unknown type for %s\n", name.*.lnr, name.*.s);
                break :blk;
            },
        }
    }
}
pub fn set_actuals(arg_ref_p: [*c][*c]Prim, arg_fnm: [*c]const u8, arg_formal: [*c]Lextok, arg_actual: [*c]Lextok, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var fnm = arg_fnm;
    _ = &fnm;
    var formal = arg_formal;
    _ = &formal;
    var actual = arg_actual;
    _ = &actual;
    _ = &ix;
    if (!(formal != null) or !(actual != null)) {
        if (formal != null) {
            _ = fprintf(__stderrp, "error: %s(): missing parameter(s)\n", fnm);
        } else if (actual != null) {
            _ = fprintf(__stderrp, "error: %s(): too many parameters\n", fnm);
        }
        return;
    }
    if ((formal.*.lft != null) and (actual.*.lft != null)) {
        set_actuals(ref_p, fnm, formal.*.lft, actual.*.lft, ix);
    }
    if (formal.*.rgt != null) {
        if (actual.*.rgt != null) {
            map_var(ref_p, formal.*.rgt, actual.*.rgt, ix);
        } else {
            _ = fprintf(__stderrp, "error: actual parameter for %s() missing\n", fnm);
            show_error(__stderrp, formal.*.rgt.*.lnr);
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        }
    } else {
        {
            map_var(ref_p, formal, actual, ix);
        }
    }
}
pub fn find_fct(arg_t: [*c]Lextok, arg_ix: c_int) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "find_fct".*;
    };
    _ = &static_local___func__;
    var f: [*c]Function = undefined;
    _ = &f;
    if (__builtin.expect(@as(c_long, @intFromBool(!(((t != null) and (t.*.lft != null)) and (t.*.lft.*.s != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1701, "t && t->lft && t->lft->s");
    } else _ = @as(c_int, 0);
    {
        f = functions;
        while (f != null) : (f = f.*.nxt) {
            if (strcmp(f.*.nm.*.s, t.*.lft.*.s) == @as(c_int, 0)) {
                t.*.f = f;
                t.*.a = f.*.body;
                if ((t.*.a.*.typ == @as(c_int, 262)) and !(t.*.a.*.rgt.*.rgt != null)) {
                    t.*.a.*.rgt.*.rgt = new_lex(302, null, null);
                }
                if (!(f.*.has_fsm != 0)) {
                    var prev_fct: [*c]Lextok = in_fct_def;
                    _ = &prev_fct;
                    f.*.has_fsm += 1;
                    in_fct_def = t.*.lft;
                    mk_fsm(f.*.body, ix);
                    in_fct_def = prev_fct;
                    in_fct_def = null;
                }
                break;
            }
        }
    }
    if (!(f != null)) {
        _ = fprintf(__stderrp, "line %d: error: no such function '%s'\n", t.*.lnr, t.*.lft.*.s);
    }
}
pub fn mk_fsm(arg_t: [*c]Lextok, ix: c_int) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "mk_fsm".*;
    };
    _ = &static_local___func__;
    var b: [*c]Block = undefined;
    _ = &b;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 2)) != 0)) {
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 2))));
    }
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1740, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    blk: {
        switch (t.*.typ) {
            @as(c_int, 282) => {
                if (!(t.*.c != null) and (block[@bitCast(@as(isize, @intCast(ix)))] != null)) {
                    t.*.c = block[@bitCast(@as(isize, @intCast(ix)))].*.leave;
                }
                push_context(null, t.*.c, ix, 0);
                block[@bitCast(@as(isize, @intCast(ix)))].*.btyp = 282;
                find_fct(t, ix);
                _ = pop_context(ix, 0);
                break :blk;
            },
            @as(c_int, ';') => {
                t.*.a = t.*.lft;
                push_context(t.*.lft, t.*.rgt, ix, 0);
                mk_fsm(t.*.lft, ix);
                _ = pop_context(ix, 0);
                mk_fsm(t.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 261), @as(c_int, 262) => {
                t.*.a = t.*.rgt.*.lft;
                t.*.b = t.*.rgt.*.rgt;
                if (!(t.*.b != null) and (block[@bitCast(@as(isize, @intCast(ix)))] != null)) {
                    t.*.b = block[@bitCast(@as(isize, @intCast(ix)))].*.leave;
                }
                mk_fsm(t.*.rgt.*.lft, ix);
                mk_fsm(t.*.rgt.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 263) => {
                t.*.a = t.*.rgt;
                mk_fsm(t.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 265) => {
                mk_fsm(t.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 274) => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                while ((b != null) and (b.*.btyp != @as(c_int, 262))) {
                    b = b.*.nxt;
                }
                if (!(b != null)) {
                    _ = fprintf(__stderrp, "error:%d: continue outside while-loop\n", t.*.lnr);
                    t.*.a = new_lex(275, null, null);
                    break :blk;
                }
                t.*.a = b.*.enter;
                t.*.b = null;
                break :blk;
            },
            @as(c_int, 273) => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                while ((b != null) and (b.*.btyp != @as(c_int, 262))) {
                    b = b.*.nxt;
                }
                if (!(b != null)) {
                    _ = fprintf(__stderrp, "error:%d: break outside while-loop\n", t.*.lnr);
                    {
                        b = block[@bitCast(@as(isize, @intCast(ix)))];
                        while (b != null) : (b = b.*.nxt) {
                            _ = printf("\t%d - %2d,%2d\n", b.*.btyp, if (b.*.enter != null) @as(c_int, b.*.enter.*.tag) else @as(c_int, 0), if (b.*.leave != null) @as(c_int, b.*.leave.*.tag) else @as(c_int, 0));
                        }
                    }
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    t.*.a = new_lex(275, null, null);
                    break :blk;
                }
                t.*.a = b.*.leave;
                t.*.b = null;
                break :blk;
            },
            @as(c_int, 272) => {
                t.*.a = find_label(t.*.lft.*.s);
                if (!(t.*.a != null)) {
                    t.*.a = new_lex(275, null, null);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    show_error(__stderrp, t.*.lnr);
                }
                t.*.b = null;
                break :blk;
            },
            @as(c_int, 281) => {
                t.*.a = t.*.c;
                break :blk;
            },
            @as(c_int, 302) => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                while ((b != null) and (b.*.btyp != @as(c_int, 282))) {
                    b = b.*.nxt;
                }
                t.*.a = if (b != null) b.*.leave else @as([*c]Lextok, null);
                t.*.b = null;
                break :blk;
            },
            else => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                if (!(b != null)) {
                    t.*.a = blk_1: {
                        const tmp = @as([*c]Lextok, null);
                        t.*.b = tmp;
                        break :blk_1 tmp;
                    };
                    break :blk;
                }
                if (b.*.btyp == @as(c_int, 265)) {
                    t.*.a = b.*.enter;
                } else {
                    t.*.a = b.*.leave;
                }
                break :blk;
            },
        }
    }
}
pub fn xxerror(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    _ = printf("line %d: %s ", p_lnr, s);
    if (xxlval != null) {
        if (xxlval.*.typ == -@as(c_int, 1)) {
            _ = printf("near EOF\n");
        } else {
            tok2txt(xxlval, __stdoutp);
        }
    } else {
        _ = printf("near '%s'\n", yytext);
    }
    sep[@as(c_int, 0)].T_stop += 1;
}
pub fn xxlex() callconv(.c) c_int {
    var n: c_int = prog_lex();
    _ = &n;
    if (p_debug == @as(c_int, 1)) {
        tok2txt(xxlval, __stdoutp);
    }
    return n;
}
pub fn eval_eq(arg_eq: c_int, arg_a: [*c]Rtype, arg_rv: [*c]Rtype) callconv(.c) void {
    var eq = arg_eq;
    _ = &eq;
    var a = arg_a;
    _ = &a;
    var rv = arg_rv;
    _ = &rv;
    if (a.*.rtyp != rv.*.rtyp) {
        if ((((a.*.rtyp == @as(Renum, VAL)) and (rv.*.rtyp == @as(Renum, STR))) and (rv.*.s != null)) and (isdigit(@as(uchar, rv.*.s[@as(c_int, 0)])) != 0)) {
            rv.*.rtyp = VAL;
            rv.*.val = @floatCast(atof(rv.*.s));
        } else if ((((rv.*.rtyp == @as(Renum, VAL)) and (a.*.rtyp == @as(Renum, STR))) and (a.*.s != null)) and (isdigit(@as(uchar, a.*.s[@as(c_int, 0)])) != 0)) {
            a.*.rtyp = VAL;
            a.*.val = @floatCast(atof(a.*.s));
        } else {
            rv.*.rtyp = VAL;
            rv.*.val = @floatFromInt(if (eq != 0) @as(c_int, 0) else @as(c_int, 1));
            return;
        }
    }
    rv.*.rtyp = VAL;
    blk: {
        switch (a.*.rtyp) {
            @as(Renum, STR) => {
                if (!(a.*.s != null)) {
                    a.*.s = @constCast("");
                }
                if (((((@as(c_int, a.*.s[@as(c_int, 0)]) == @as(c_int, '\\')) and (@as(c_int, a.*.s[@as(c_int, 1)]) == @as(c_int, '\x00'))) and (@as(c_int, rv.*.s[@as(c_int, 0)]) == @as(c_int, '\\'))) and (@as(c_int, rv.*.s[@as(c_int, 1)]) == @as(c_int, '\\'))) and (@as(c_int, rv.*.s[@as(c_int, 2)]) == @as(c_int, '\x00'))) {
                    rv.*.val = @floatFromInt(if (eq != 0) @as(c_int, 1) else @as(c_int, 0));
                    break :blk;
                }
                if (eq != 0) {
                    rv.*.val = @floatFromInt(@intFromBool(strcmp(a.*.s, rv.*.s) == @as(c_int, 0)));
                } else {
                    rv.*.val = @floatFromInt(@intFromBool(strcmp(a.*.s, rv.*.s) != @as(c_int, 0)));
                }
                break :blk;
            },
            @as(Renum, VAL) => {
                if (eq != 0) {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.val == rv.*.val));
                } else {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.val != rv.*.val));
                }
                break :blk;
            },
            @as(Renum, PTR) => {
                if (eq != 0) {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.ptr == rv.*.ptr));
                } else {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.ptr != rv.*.ptr));
                }
                break :blk;
            },
            else => {
                xxerror("bad eq/ne types");
                break :blk;
            },
        }
    }
}
pub export fn what_type(arg_fd: [*c]FILE, arg_t: Renum) void {
    var fd = arg_fd;
    _ = &fd;
    var t = arg_t;
    _ = &t;
    blk: {
        switch (t) {
            @as(Renum, VAL) => {
                _ = fprintf(fd, "number");
                break :blk;
            },
            @as(Renum, STR) => {
                _ = fprintf(fd, "string");
                break :blk;
            },
            @as(Renum, PTR) => {
                _ = fprintf(fd, "pointer");
                break :blk;
            },
            @as(Renum, STP) => {
                _ = fprintf(fd, "stop");
                break :blk;
            },
            @as(Renum, PRCD) => {
                _ = fprintf(fd, "proceed");
                break :blk;
            },
            else => {
                _ = fprintf(fd, "-unknown-");
                break :blk;
            },
        }
    }
}
pub fn set_var(arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "set_var".*;
    };
    _ = &static_local___func__;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 1984, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (!(q.*.typ == @as(c_int, 260))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lnr, @constCast("set_var"), @constCast("q->typ == NAME"));
        tok2txt(q, __stderrp);
        show_error(__stderrp, q.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    n = mk_var(q.*.s, @bitCast(rv.*.rtyp), ix);
    if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = n.*.rtyp;
    }
    if (n.*.rtyp != rv.*.rtyp) {
        if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "\nline %d: warning: type coercion '%s'", q.*.lnr, q.*.s);
            _ = fprintf(__stderrp, " from ");
            what_type(__stderrp, n.*.rtyp);
            _ = fprintf(__stderrp, " to ");
            what_type(__stderrp, rv.*.rtyp);
            _ = fprintf(__stderrp, "\n");
        }
        n.*.rtyp = rv.*.rtyp;
    }
    if (rv.*.rtyp == n.*.rtyp) {
        blk: {
            switch (n.*.rtyp) {
                @as(Renum, STR) => {
                    n.*.s = rv.*.s;
                    break :blk;
                },
                @as(Renum, VAL) => {
                    n.*.v = rv.*.val;
                    break :blk;
                },
                @as(Renum, PTR) => {
                    if (rv.*.ptr != null) {
                        n.*.pm = rv.*.ptr;
                    } else {
                        n.*.pm = &none;
                        n.*.pm.*.seq = 0;
                    }
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
        return;
    }
    _ = fprintf(__stderrp, "line %d: error: variable '%s' has type '", q.*.lnr, q.*.s);
    what_type(__stderrp, n.*.rtyp);
    _ = fprintf(__stderrp, "' not '");
    what_type(__stderrp, rv.*.rtyp);
    _ = fprintf(__stderrp, "'\n");
    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
    rv.*.rtyp = STP;
}
pub fn get_var(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) [*c]Var_nm {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "get_var".*;
    };
    _ = &static_local___func__;
    var n: [*c]Var_nm = null;
    _ = &n;
    var tmp: Rtype = undefined;
    _ = &tmp;
    if (q != null) {
        if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2041, "ix >= 0 && ix < Ncore");
        } else _ = @as(c_int, 0);
        if (q.*.typ == @as(c_int, 260)) {
            if (q.*.core != null) {
                eval_prog(ref_p, q.*.core, &tmp, ix);
                if (__builtin.expect(@as(c_long, @intFromBool(!(tmp.rtyp == @as(Renum, VAL)))), @as(c_long, 0)) != 0) {
                    __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2046, "tmp.rtyp == VAL");
                } else _ = @as(c_int, 0);
                n = check_var(q.*.s, @intFromFloat(tmp.val));
            } else {
                if (q.*.s != null) {
                    n = mk_var(q.*.s, 0, ix);
                } else {
                    return n;
                }
            }
            rv.*.rtyp = n.*.rtyp;
        } else {
            if (((q.*.typ == @as(c_int, '[')) and (q.*.lft != null)) and (q.*.lft.*.typ == @as(c_int, 260))) {
                const static_local_vtmp = struct {
                    var vtmp: Var_nm = @import("std").mem.zeroes(Var_nm);
                };
                _ = &static_local_vtmp;
                eval_prog(ref_p, q, rv, ix);
                if (rv.*.rtyp == @as(Renum, PTR)) {
                    _ = __memset_chk(@ptrCast(@alignCast(&static_local_vtmp.vtmp)), 0, @sizeOf(Var_nm), __zibra_object_size(@ptrCast(@alignCast(&static_local_vtmp.vtmp)), 0));
                    static_local_vtmp.vtmp.rtyp = PTR;
                    static_local_vtmp.vtmp.pm = rv.*.ptr;
                    static_local_vtmp.vtmp.nm = "noname";
                    return &static_local_vtmp.vtmp;
                } else {
                    const static_local_notoken = struct {
                        var notoken: Prim = @import("std").mem.zeroes(Prim);
                    };
                    _ = &static_local_notoken;
                    _ = __memset_chk(@ptrCast(@alignCast(&static_local_notoken.notoken)), 0, @sizeOf(Prim), __zibra_object_size(@ptrCast(@alignCast(&static_local_notoken.notoken)), 0));
                    static_local_vtmp.vtmp.rtyp = PTR;
                    static_local_vtmp.vtmp.pm = &static_local_notoken.notoken;
                    static_local_vtmp.vtmp.nm = "nothing";
                    return &static_local_vtmp.vtmp;
                }
            }
            if ((((q.*.lft != null) and (q.*.lft.*.typ == @as(c_int, 260))) and (q.*.rgt != null)) and ((q.*.rgt.*.typ == @as(c_int, 300)) or (q.*.rgt.*.typ == @as(c_int, 295)))) {
                return get_var(ref_p, q.*.lft, rv, ix);
            }
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__stderrp, "(%d) ", ix);
            }
            _ = fprintf(__stderrp, "line %d: unexpected variable type %d, in ", q.*.lnr, q.*.typ);
            tok2txt(q, __stderrp);
            show_error(__stderrp, q.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        }
    }
    return n;
}
pub fn split(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "split".*;
    };
    _ = &static_local___func__;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    var c: Rtype = undefined;
    _ = &c;
    if (strlen(q.*.s) != @as(usize, 1)) {
        _ = fprintf(__stderrp, "error: split argument '%s' is not a single character\n", q.*.s);
        rv.*.rtyp = STP;
        return;
    }
    if (__builtin.expect(@as(c_long, @intFromBool(!((q.*.lft != null) and (q.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2124, "q->lft && q->rgt");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    eval_prog(ref_p, q.*.rgt, &b, ix);
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__stderrp, "error: 1st arg of split is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    if (q.*.rgt.*.typ != @as(c_int, 260)) {
        _ = fprintf(__stderrp, "error: 2nd arg of split is not a name %d, but %d\n", @as(c_int, 260), q.*.rgt.*.typ);
        rv.*.rtyp = STP;
        return;
    }
    rv.*.val = @floatFromInt(do_split(a.s, q.*.rgt.*.s, q.*.s, &c, ix));
    rv.*.rtyp = VAL;
}
pub fn gsub(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [4:0]u8 = "gsub".*;
    };
    _ = &static_local___func__;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    var c: Rtype = undefined;
    _ = &c;
    var cnt: c_int = 0;
    _ = &cnt;
    var p: [*c]u8 = undefined;
    _ = &p;
    var r: [*c]u8 = undefined;
    _ = &r;
    if (__builtin.expect(@as(c_long, @intFromBool(!((((q.*.lft != null) and (q.*.lft.*.lft != null)) and (q.*.lft.*.rgt != null)) and (q.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2152, "q->lft && q->lft->lft && q->lft->rgt && q->rgt");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft.*.lft, &a, ix);
    if ((a.rtyp != @as(Renum, STR)) or (strlen(a.s) == @as(usize, 0))) {
        _ = fprintf(__stderrp, "error: 1st arg of gsub is not a string, or empty\n");
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.lft.*.rgt, &b, ix);
    if (b.rtyp != @as(Renum, STR)) {
        _ = fprintf(__stderrp, "error: 2nd arg of gsub is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.rgt, &c, ix);
    if ((b.rtyp != @as(Renum, STR)) or (strlen(c.s) == @as(usize, 0))) {
        _ = fprintf(__stderrp, "error: 3rd arg of gsub is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    rv.*.rtyp = STR;
    p = c.s;
    while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strstr(p, a.s);
        r = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        cnt += 1;
        p = r + strlen(a.s);
    }
    if (cnt == @as(c_int, 0)) {
        rv.*.s = c.s;
        return;
    }
    rv.*.s = @ptrCast(@alignCast(hmalloc((strlen(c.s) +% (@as(usize, @bitCast(@as(c_long, cnt))) *% (strlen(b.s) -% strlen(a.s)))) +% @as(usize, 1), ix, 140)));
    p = c.s;
    while ((strlen(p) > @as(usize, 0)) and (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strstr(p, a.s);
        r = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null))) {
        var d: c_int = r.*;
        _ = &d;
        r.* = '\x00';
        _ = __strcat_chk(rv.*.s, p, __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
        _ = __strcat_chk(rv.*.s, b.s, __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
        r.* = @bitCast(@as(i8, @truncate(d)));
        p = r + strlen(a.s);
    }
    if (strlen(p) > @as(usize, 0)) {
        _ = __strcat_chk(rv.*.s, p, __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
    }
}
pub fn strrstr(arg_haystack: [*c]const u8, arg_needle: [*c]const u8) callconv(.c) [*c]u8 {
    var haystack = arg_haystack;
    _ = &haystack;
    var needle = arg_needle;
    _ = &needle;
    var p: [*c]u8 = null;
    _ = &p;
    var q: [*c]u8 = undefined;
    _ = &q;
    while (true) {
        q = p;
        p = strstr(haystack, needle);
        if (!(p != null)) break;
    }
    return q;
}
pub fn do_common(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_which: c_int, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var which = arg_which;
    _ = &which;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "do_common".*;
    };
    _ = &static_local___func__;
    var a: Rtype = undefined;
    _ = &a;
    var ptr: [*c]u8 = undefined;
    _ = &ptr;
    if ((q.*.s == @as([*c]u8, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) or (strlen(q.*.s) == @as(usize, 0))) {
        _ = fprintf(__stderrp, "error: %s bad argument '%s'\n", if (which == @as(c_int, 320)) @constCast("strstr") else @constCast("strrstr"), q.*.s);
        rv.*.rtyp = STP;
        return;
    }
    if (__builtin.expect(@as(c_long, @intFromBool(!((q.*.lft != null) and !(q.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2222, "q->lft && !q->rgt");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__stderrp, "error: 1st arg of str[r]chr is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    if (which == @as(c_int, 320)) {
        ptr = strstr(a.s, q.*.s);
    } else {
        ptr = strrstr(a.s, q.*.s);
    }
    if (!(ptr != null)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
    } else {
        rv.*.val = @floatFromInt(@as(c_int, 1) + @as(c_int, @truncate(@divExact(@as(c_long, @bitCast(@intFromPtr(ptr) -% @intFromPtr(a.s))), @sizeOf(u8)))));
    }
    rv.*.rtyp = VAL;
}
pub fn do_strstr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    do_common(ref_p, q, rv, 320, ix);
}
pub fn do_strrstr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    do_common(ref_p, q, rv, 321, ix);
}
pub fn do_strcmp(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "do_strcmp".*;
    };
    _ = &static_local___func__;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    if (__builtin.expect(@as(c_long, @intFromBool(!((q.*.lft != null) and (q.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2260, "q->lft && q->rgt");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__stderrp, "error: 1st arg of strcmp is not a string\n");
        show_error(__stderrp, q.*.lnr);
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.rgt, &b, ix);
    if (b.rtyp != @as(Renum, STR)) {
        _ = fprintf(__stderrp, "error: 2nd arg of strcmp is not a string\n");
        show_error(__stderrp, q.*.lnr);
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        rv.*.rtyp = STP;
        return;
    }
    rv.*.rtyp = VAL;
    rv.*.val = @floatFromInt(strcmp(a.s, b.s));
}
pub fn substr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "substr".*;
    };
    _ = &static_local___func__;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    var c: Rtype = undefined;
    _ = &c;
    if (__builtin.expect(@as(c_long, @intFromBool(!((q.*.lft != null) and (q.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2288, "q->lft && q->rgt");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long, @intFromBool(!((q.*.rgt.*.lft != null) and (q.*.rgt.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2289, "q->rgt->lft && q->rgt->rgt");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    eval_prog(ref_p, q.*.rgt.*.lft, &b, ix);
    eval_prog(ref_p, q.*.rgt.*.rgt, &c, ix);
    rv.*.rtyp = STR;
    rv.*.s = @constCast("?");
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__stderrp, "error: 1st arg of substr is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    if ((b.rtyp != @as(Renum, VAL)) or (c.rtyp != @as(Renum, VAL))) {
        _ = fprintf(__stderrp, "error: 2nd or 3rd arg of substr is not a value\n");
        rv.*.rtyp = STP;
        return;
    }
    if (@as(f32, @floatFromInt(strlen(a.s))) <= b.val) {
        rv.*.s = @constCast("");
        return;
    }
    rv.*.s = @ptrCast(@alignCast(hmalloc(@intFromFloat((c.val + @as(f32, @floatFromInt(@as(c_int, 1)))) * @as(f32, @floatFromInt(@sizeOf(u8)))), ix, 132)));
    _ = __strncpy_chk(rv.*.s, &a.s[@bitCast(@as(isize, @intCast(@as(c_int, @intFromFloat(b.val)))))], @intFromFloat(c.val), __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
    return;
}
pub fn nr_marks_int(arg_a: c_int, ix: c_int) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    _ = &ix;
    global_n = a;
    _ = nr_marks_range(@ptrCast(@alignCast(@constCast(&ix))));
    return tokrange[@bitCast(@as(isize, @intCast(ix)))].*.param;
}
pub fn disambiguate(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]u8 {
    var s = arg_s;
    _ = &s;
    _ = &ix;
    var m: [*c]u8 = undefined;
    _ = &m;
    var om: [*c]u8 = undefined;
    _ = &om;
    var os: [*c]const u8 = s;
    _ = &os;
    if (!(s != null) or (@as(c_int, s.*) == @as(c_int, '\x00'))) {
        return @constCast("");
    }
    om = blk: {
        const tmp = @as([*c]u8, @ptrCast(@alignCast(hmalloc(strlen(s) +% @as(usize, 1), ix, 69))));
        m = tmp;
        break :blk tmp;
    };
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        m.* = @bitCast(@as(i8, @truncate(tolower(s.*))));
        blk: {
            switch (@as(c_int, s.*)) {
                @as(c_int, '_') => {
                    m -= 1;
                    break :blk;
                },
                @as(c_int, 'O'), @as(c_int, 'o') => {
                    m.* = '0';
                    break :blk;
                },
                @as(c_int, 'I'), @as(c_int, 'l') => {
                    m.* = '1';
                    break :blk;
                },
                @as(c_int, 'S') => {
                    m.* = '5';
                    break :blk;
                },
                @as(c_int, 'Z') => {
                    m.* = '2';
                    break :blk;
                },
                @as(c_int, 'B') => {
                    m.* = '8';
                    break :blk;
                },
                @as(c_int, 'r') => {
                    if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, 'n')) {
                        m.* = 'm';
                        s += 1;
                    }
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
        m += 1;
        s += 1;
    }
    m.* = '\x00';
    if (verbose != 0) {
        _ = printf("disambiguate: '%s' -> '%s'\n", os, om);
    }
    return om;
}
pub fn print_args(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "print_args".*;
    };
    _ = &static_local___func__;
    var tfd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &tfd;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2384, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (!(q != null)) {
        return;
    }
    blk: {
        switch (q.*.typ) {
            @as(c_int, 270) => {
                print_args(ref_p, q.*.lft, rv, ix);
                print_args(ref_p, q.*.rgt, rv, ix);
                return;
            },
            @as(c_int, 331) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("marks"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(nr_marks_int(@intFromFloat(rv.*.val), ix));
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 311) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("toint"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatCast(round(atof(rv.*.s)));
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 312) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("tofloat"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatCast(atof(rv.*.s));
                _ = fprintf(tfd, "%f", rv.*.val);
                return;
            },
            @as(c_int, 279) => {
                _ = fprintf(tfd, "%d", if (q.*.rgt != null) array_sz(q.*.rgt.*.s, ix) else @as(c_int, 0));
                return;
            },
            @as(c_int, 355) => {
                {
                    var n: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &n;
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("disambiguate"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    _ = fprintf(tfd, "%s", disambiguate(n.*.s, ix));
                }
                return;
            },
            @as(c_int, 280) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("retrieve"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                _ = fprintf(tfd, "%s", array_ix(q.*.rgt.*.s, @intFromFloat(rv.*.val), ix));
                return;
            },
            @as(c_int, 309) => {
                substr(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%s", rv.*.s);
                return;
            },
            @as(c_int, 313) => {
                split(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%s", rv.*.s);
                return;
            },
            @as(c_int, 310) => {
                gsub(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%s", rv.*.s);
                return;
            },
            @as(c_int, 320) => {
                do_strstr(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 321) => {
                do_strrstr(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 319) => {
                do_strcmp(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 318) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("strlen"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, @bitCast(@as(c_uint, @truncate(strlen(rv.*.s))))));
                break :blk;
            },
            @as(c_int, 260) => {
                if (q.*.rgt != null) {
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                } else {
                    eval_prog(ref_p, q, rv, ix);
                }
                break :blk;
            },
            else => {
                eval_prog(ref_p, q, rv, ix);
                break :blk;
            },
        }
    }
    blk: {
        switch (rv.*.rtyp) {
            @as(Renum, VAL) => {
                if (@as(f32, @floatFromInt(@as(c_int, @intFromFloat(rv.*.val)))) == rv.*.val) {
                    _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                } else {
                    _ = fprintf(tfd, "%.2f", rv.*.val);
                }
                break :blk;
            },
            @as(Renum, PTR) => {
                _ = fprintf(tfd, "%p", @as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))));
                break :blk;
            },
            @as(Renum, STR) => {
                if ((rv.*.s != null) and (strchr(rv.*.s, '\\') != null)) {
                    var s: [*c]u8 = undefined;
                    _ = &s;
                    if (@as(c_int, rv.*.s[@as(c_int, 1)]) == @as(c_int, '\x00')) {
                        _ = fprintf(tfd, "\\");
                    } else {
                        var in_single: c_int = 0;
                        _ = &in_single;
                        var in_double: c_int = 0;
                        _ = &in_double;
                        {
                            s = rv.*.s;
                            while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
                                if ((s == rv.*.s) or (@as(c_int, (s - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\\'))) {
                                    if (@as(c_int, s.*) == @as(c_int, '"')) {
                                        in_double = @as(c_int, 1) - in_double;
                                    } else if (@as(c_int, s.*) == @as(c_int, '\'')) {
                                        in_single = @as(c_int, 1) - in_single;
                                    }
                                }
                                if ((((in_single != 0) or (in_double != 0)) or (@as(c_int, s.*) != @as(c_int, '\\'))) or (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '\\'))) {
                                    _ = fprintf(tfd, "%c", s.*);
                                    if (@as(c_int, s.*) == @as(c_int, '\\')) {
                                        s += 1;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    _ = fprintf(tfd, "%s", rv.*.s);
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
}
pub fn format_string(arg_q: [*c]Lextok) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var s: [*c]u8 = undefined;
    _ = &s;
    while ((q != null) and (q.*.typ == @as(c_int, 270))) {
        q = q.*.lft;
    }
    if ((q != null) and (q.*.typ == @as(c_int, 259))) {
        s = q.*.s;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (@as(c_int, s.*) == @as(c_int, '%')) {
                s += 1;
                while ((isdigit(s.*) != 0) or (@as(c_int, s.*) == @as(c_int, '.'))) {
                    s += 1;
                }
                if (((@as(c_int, s.*) == @as(c_int, 'd')) or (@as(c_int, s.*) == @as(c_int, 's'))) or (@as(c_int, s.*) == @as(c_int, 'f'))) {
                    return 1;
                }
            }
        }
    }
    return 0;
}
pub const ArgLst = struct_ArgLst;
pub const struct_ArgLst = extern struct {
    e: [*c]Lextok,
    nxt: [*c]ArgLst,
};
pub var argfrst: [*c]ArgLst = null;
pub var arglast: [*c]ArgLst = null;
pub var argcnt: c_int = 0;
pub fn addargs(arg_q: [*c]Lextok) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var n: [*c]ArgLst = undefined;
    _ = &n;
    if (q.*.typ == @as(c_int, 270)) {
        addargs(q.*.lft);
        addargs(q.*.rgt);
    } else {
        argcnt += 1;
        n = @ptrCast(@alignCast(emalloc(@sizeOf(ArgLst), 150)));
        n.*.e = q;
        if (arglast != null) {
            arglast.*.nxt = n;
            arglast = n;
        } else {
            argfrst = blk: {
                const tmp = n;
                arglast = tmp;
                break :blk tmp;
            };
        }
    }
}
pub fn print_format(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "print_format".*;
    };
    _ = &static_local___func__;
    var tfd: [*c]FILE = if (track_fd != null) track_fd else __stdoutp;
    _ = &tfd;
    var w: [*c]ArgLst = undefined;
    _ = &w;
    var s: [*c]u8 = undefined;
    _ = &s;
    var minwidth: c_int = 0;
    _ = &minwidth;
    var precision: c_int = 0;
    _ = &precision;
    var fms: [64]u8 = undefined;
    _ = &fms;
    arglast = blk: {
        const tmp = @as([*c]ArgLst, null);
        argfrst = tmp;
        break :blk tmp;
    };
    argcnt = 0;
    addargs(q);
    if (__builtin.expect(@as(c_long, @intFromBool(!(((argcnt > @as(c_int, 1)) and (argfrst.*.e != null)) and (argfrst.*.e.*.typ == @as(c_int, 259))))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2596, "argcnt > 1 && argfrst->e && argfrst->e->typ == STRING");
    } else _ = @as(c_int, 0);
    s = argfrst.*.e.*.s;
    w = argfrst.*.nxt;
    while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
        if ((@as(c_int, s.*) == @as(c_int, '%')) and (@as(?*anyopaque, @ptrCast(@alignCast(w))) != @as(?*anyopaque, null))) {
            minwidth = 0;
            precision = 0;
            if (isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0) {
                minwidth = atoi(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                while (isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0) {
                    s += 1;
                }
            }
            if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '.')) {
                s += 1;
                if (!(isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0)) {
                    _ = fprintf(__stderrp, "error: format, unexpected '.'\n");
                    show_error(__stderrp, q.*.lnr);
                    return;
                }
                precision = atoi(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                while (isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0) {
                    s += 1;
                }
            }
            if (minwidth != 0) {
                if (precision != 0) {
                    _ = __sprintf_chk(@ptrCast(@alignCast(&fms)), 0, __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&fms))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%%%d.%d", minwidth, precision);
                } else {
                    _ = __sprintf_chk(@ptrCast(@alignCast(&fms)), 0, __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&fms))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%%%d", minwidth);
                }
            } else if (precision != 0) {
                _ = __sprintf_chk(@ptrCast(@alignCast(&fms)), 0, __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&fms))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%%.%d", precision);
            } else {
                _ = __strcpy_chk(@ptrCast(@alignCast(&fms)), "%", __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&fms))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
            }
            blk: {
                switch (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) {
                    @as(c_int, 'd') => {
                        _ = __strcat_chk(@ptrCast(@alignCast(&fms)), "d", __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&fms))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                        eval_prog(ref_p, w.*.e, rv, ix);
                        blk_1: {
                            switch (rv.*.rtyp) {
                                @as(Renum, VAL) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_int, @intFromFloat(rv.*.val)));
                                    break :blk_1;
                                },
                                @as(Renum, STR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), atoi(rv.*.s));
                                    break :blk_1;
                                },
                                @as(Renum, PTR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_long, @intCast(@intFromPtr(rv.*.ptr))));
                                    break :blk_1;
                                },
                                else => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_int, 0));
                                    break :blk_1;
                                },
                            }
                        }
                        s += 1;
                        w = w.*.nxt;
                        argcnt -= 1;
                        continue;
                    },
                    @as(c_int, 's') => {
                        _ = __strcat_chk(@ptrCast(@alignCast(&fms)), "s", __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&fms))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                        convert2string(ref_p, w.*.e, rv, ix);
                        _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), rv.*.s);
                        s += 1;
                        w = w.*.nxt;
                        argcnt -= 1;
                        continue;
                    },
                    @as(c_int, 'f') => {
                        _ = __strcat_chk(@ptrCast(@alignCast(&fms)), "f", __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&fms))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                        eval_prog(ref_p, w.*.e, rv, ix);
                        blk_1: {
                            switch (rv.*.rtyp) {
                                @as(Renum, VAL) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), rv.*.val);
                                    break :blk_1;
                                },
                                @as(Renum, STR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(f32, @floatCast(atof(rv.*.s))));
                                    break :blk_1;
                                },
                                @as(Renum, PTR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_long, @intCast(@intFromPtr(rv.*.ptr))));
                                    break :blk_1;
                                },
                                else => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_int, 0));
                                    break :blk_1;
                                },
                            }
                        }
                        s += 1;
                        w = w.*.nxt;
                        argcnt -= 1;
                        continue;
                    },
                    else => {
                        break :blk;
                    },
                }
            }
        }
        if (@as(c_int, s.*) != @as(c_int, '\x00')) {
            _ = fprintf(tfd, "%c", s.*);
        }
    }
    if (w != null) {
        _ = fprintf(__stderrp, "error: %d too many arguments for format\n", argcnt - @as(c_int, 1));
        show_error(__stderrp, q.*.lnr);
    }
}
pub fn push_context(arg_ent: [*c]Lextok, arg_out: [*c]Lextok, arg_ix: c_int, arg_n: c_int) callconv(.c) void {
    var ent = arg_ent;
    _ = &ent;
    var out = arg_out;
    _ = &out;
    var ix = arg_ix;
    _ = &ix;
    var n = arg_n;
    _ = &n;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "push_context".*;
    };
    _ = &static_local___func__;
    var b: [*c]Block = undefined;
    _ = &b;
    if (false and (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2))) {
        _ = printf("Push(%d:%d) N%d N%d\n", ix, n, if (ent != null) @as(c_int, ent.*.tag) else -@as(c_int, 1), if (out != null) @as(c_int, out.*.tag) else -@as(c_int, 1));
    }
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2697, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (b_free[@bitCast(@as(isize, @intCast(ix)))] != null) {
        b = b_free[@bitCast(@as(isize, @intCast(ix)))];
        b_free[@bitCast(@as(isize, @intCast(ix)))] = b.*.nxt;
    } else {
        if (Ncore != @as(c_int, 1)) {
            b = @ptrCast(@alignCast(hmalloc(@sizeOf(Block), ix, 133)));
        } else {
            b = @ptrCast(@alignCast(emalloc(@sizeOf(Block), 81)));
        }
    }
    if ((ent != null) and (ent.*.typ == @as(c_int, 262))) {
        b.*.btyp = 262;
    } else {
        b.*.btyp = 0;
    }
    b.*.enter = ent;
    b.*.leave = out;
    b.*.nxt = block[@bitCast(@as(isize, @intCast(ix)))];
    block[@bitCast(@as(isize, @intCast(ix)))] = b;
}
pub fn bfree(arg_b: [*c]Block, arg_ix: c_int) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "bfree".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long, @intFromBool(!(b != null))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2723, "b");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2724, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    b.*.nxt = b_free[@bitCast(@as(isize, @intCast(ix)))];
    b_free[@bitCast(@as(isize, @intCast(ix)))] = b;
}
pub fn pop_context(arg_ix: c_int, arg_n: c_int) callconv(.c) [*c]Block {
    var ix = arg_ix;
    _ = &ix;
    var n = arg_n;
    _ = &n;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "pop_context".*;
    };
    _ = &static_local___func__;
    var b: [*c]Block = undefined;
    _ = &b;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2734, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (!(block[@bitCast(@as(isize, @intCast(ix)))] != null)) {
        return null;
    }
    b = block[@bitCast(@as(isize, @intCast(ix)))];
    if (false and (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2))) {
        _ = printf("\tPop(%d:%d) N%d N%d", ix, n, if (b.*.enter != null) @as(c_int, b.*.enter.*.tag) else -@as(c_int, 1), if (b.*.leave != null) @as(c_int, b.*.leave.*.tag) else -@as(c_int, 1));
        if (b.*.btyp == @as(c_int, 265)) {
            _ = printf(" <while>");
        }
        _ = printf("\n");
    }
    block[@bitCast(@as(isize, @intCast(ix)))] = block[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
    return b;
}
pub fn str2val(arg_rv: [*c]Rtype) callconv(.c) void {
    var rv = arg_rv;
    _ = &rv;
    if ((rv.*.rtyp == @as(Renum, STR)) and (isdigit(@as(uchar, rv.*.s[@as(c_int, 0)])) != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatCast(atof(rv.*.s));
    } else if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
    }
}
pub fn val2str(arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var aw: c_int = 64;
    _ = &aw;
    if (rv.*.rtyp == @as(Renum, VAL)) {
        if ((rv.*.val >= @as(f32, @floatFromInt(@as(c_int, 0)))) and (rv.*.val <= @as(f32, @floatFromInt(@as(c_int, 9))))) if (@as(f32, @floatFromInt(@as(c_int, @intFromFloat(rv.*.val)))) == rv.*.val) {
            rv.*.s = nr_tbl[@bitCast(@as(isize, @intCast(@as(c_int, @intFromFloat(rv.*.val)))))];
            rv.*.rtyp = STR;
            return;
        };
        if (rv.*.val >= @as(f32, @floatFromInt(@as(c_int, 0)))) {
            if (rv.*.val < @as(f32, @floatFromInt(@as(c_int, 1000)))) {
                aw = 4;
            } else if (rv.*.val < @as(f32, @floatFromInt(@as(c_int, 10000000)))) {
                aw = 8;
            }
        }
        if (@as(f32, @floatFromInt(@as(c_int, @intFromFloat(rv.*.val)))) == rv.*.val) {
            rv.*.s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long, aw)), ix, 135)));
            _ = __snprintf_chk(rv.*.s, @bitCast(@as(c_long, aw)), 0, __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%d", @as(c_int, @intFromFloat(rv.*.val)));
        } else {
            aw += 8;
            rv.*.s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long, aw)), ix, 135)));
            _ = __snprintf_chk(rv.*.s, @bitCast(@as(c_long, aw)), 0, __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%f", rv.*.val);
        }
    } else if (!(rv.*.rtyp != 0)) {
        rv.*.s = @constCast("");
    }
    rv.*.rtyp = STR;
}
pub const R_S = struct_R_S;
pub const struct_R_S = extern struct {
    s: [*c]u8,
    nxt: [*c]R_S,
};
pub var r_str: [4096][*c]R_S = @import("std").mem.zeroes([4096][*c]R_S);
pub var r_free: [*c]R_S = null;
pub fn plus(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [4:0]u8 = "plus".*;
    };
    _ = &static_local___func__;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2846, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if ((tmp.rtyp == @as(Renum, STP)) or (rv.*.rtyp == @as(Renum, STP))) {
        return;
    }
    if (!(tmp.rtyp != 0)) {
        tmp.rtyp = VAL;
        tmp.val = @floatFromInt(@as(c_int, 0));
    }
    if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
    }
    if ((tmp.rtyp == @as(Renum, VAL)) and (rv.*.rtyp == @as(Renum, STR))) {
        str2val(rv);
    } else if ((tmp.rtyp == @as(Renum, STR)) and (rv.*.rtyp == @as(Renum, VAL))) {
        val2str(rv, ix);
    }
    if (!(tmp.rtyp == rv.*.rtyp)) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("plus1"), @constCast("tmp.rtyp == rv->rtyp"));
        tok2txt(q.*.lft, __stderrp);
        show_error(__stderrp, q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (!((tmp.rtyp == @as(Renum, VAL)) or (tmp.rtyp == @as(Renum, STR)))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("plus2"), @constCast("tmp.rtyp == VAL || tmp.rtyp == STR"));
        tok2txt(q.*.rgt, __stderrp);
        show_error(__stderrp, q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (tmp.rtyp == @as(Renum, VAL)) {
        rv.*.val = tmp.val + rv.*.val;
    } else if (tmp.rtyp == @as(Renum, STR)) {
        var n: c_int = @bitCast(@as(c_uint, @truncate((strlen(tmp.s) +% strlen(rv.*.s)) +% @as(usize, 1))));
        _ = &n;
        var s: [*c]u8 = undefined;
        _ = &s;
        if ((n < @as(c_int, 4096)) and (@as(?*anyopaque, @ptrCast(@alignCast(r_str[@bitCast(@as(isize, @intCast(n)))]))) != @as(?*anyopaque, null))) {
            var r_p: [*c]R_S = r_str[@bitCast(@as(isize, @intCast(n)))];
            _ = &r_p;
            s = r_str[@bitCast(@as(isize, @intCast(n)))].*.s;
            if (__builtin.expect(@as(c_long, @intFromBool(!(strlen(s) == @as(usize, @bitCast(@as(c_long, n - @as(c_int, 1))))))), @as(c_long, 0)) != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 2884, "strlen(s) == n-1");
            } else _ = @as(c_int, 0);
            r_str[@bitCast(@as(isize, @intCast(n)))] = r_str[@bitCast(@as(isize, @intCast(n)))].*.nxt;
            r_p.*.nxt = r_free;
            r_free = r_p;
        } else {
            s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long, n)), ix, 134)));
        }
        _ = __snprintf_chk(s, @bitCast(@as(c_long, n)), 0, __zibra_object_size(@ptrCast(@alignCast(s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%s%s", tmp.s, rv.*.s);
        rv.*.s = s;
    } else {
        _ = fprintf(__stderrp, "line %d: error: invalid addition attempt\n", q.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
    }
}
pub fn Binexp(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var tmp: Rtype = undefined;
    _ = &tmp;
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (tmp.rtyp == @as(Renum, STP)) {
        return;
    }
    str2val(&tmp);
    if (tmp.rtyp != @as(Renum, VAL)) {
        _ = printf("%d Binexp='\tlft: ", q.*.lnr);
        tok2txt(q.*.lft, __stdoutp);
        _ = printf(" \t'**'\trgt: ");
        tok2txt(q.*.rgt, __stdoutp);
    }
    if (!(tmp.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("Binexp"), @constCast("tmp.rtyp == VAL"));
        tok2txt(q.*.lft, __stderrp);
        show_error(__stderrp, q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == @as(Renum, STP)) {
        return;
    }
    str2val(rv);
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("Binexp"), @constCast("rv->rtyp == VAL"));
        tok2txt(q.*.rgt, __stderrp);
        show_error(__stderrp, q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    rv.*.val = @floatCast(pow(@floatCast(tmp.val), @floatCast(rv.*.val)));
}
pub fn match_anywhere(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [14:0]u8 = "match_anywhere".*;
    };
    _ = &static_local___func__;
    var y: [*c]u8 = undefined;
    _ = &y;
    if (q.*.rgt.*.typ == @as(c_int, 260)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
        y = if (p != null) p.*.txt else @constCast("");
        while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(y, q.*.rgt.*.s);
            y = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) {
            rv.*.val += 1;
            y += 1;
        }
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    blk: {
        switch (rv.*.rtyp) {
            @as(Renum, STR) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                y = if (p != null) p.*.txt else @constCast("");
                while (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = strstr(y, rv.*.s);
                    y = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) {
                    rv.*.val += 1;
                    y += 1;
                }
                break :blk;
            },
            @as(Renum, VAL) => {
                rv.*.val = @floatFromInt(~@as(c_int, @intFromFloat(rv.*.val)));
                break :blk;
            },
            else => {
                if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
                    __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3022, "ix >= 0 && ix < Ncore");
                } else _ = @as(c_int, 0);
                _ = printf("bad arg to ~, saw: ");
                tok2txt(q.*.rgt, __stdoutp);
                _ = printf("\n");
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
        }
    }
}
pub fn match_at_start(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [14:0]u8 = "match_at_start".*;
    };
    _ = &static_local___func__;
    if (q.*.rgt.*.typ == @as(c_int, 260)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
        if (strncmp(if (p != null) p.*.txt else @constCast(""), q.*.rgt.*.s, strlen(q.*.rgt.*.s)) == @as(c_int, 0)) {
            rv.*.val = @floatFromInt(@as(c_int, 1));
        }
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == @as(Renum, STR)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
        if (strncmp(if (p != null) p.*.txt else @constCast(""), rv.*.s, strlen(rv.*.s)) == @as(c_int, 0)) {
            rv.*.val = @floatFromInt(@as(c_int, 1));
        }
    } else {
        rv.*.rtyp = STP;
        _ = printf("bad arg to ^, saw: ");
        tok2txt(q.*.rgt, __stdoutp);
        _ = printf("\n");
        if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3054, "ix >= 0 && ix < Ncore");
        } else _ = @as(c_int, 0);
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
    }
}
pub fn do_and(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "do_and".*;
    };
    _ = &static_local___func__;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3064, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (!(tmp.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("lhs &&"), @constCast("tmp.rtyp == VAL"));
        tok2txt(q.*.lft, __stderrp);
        show_error(__stderrp, q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (!(tmp.val != 0)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (((rv.*.rtyp == @as(Renum, PTR)) and (@as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))) != @as(?*anyopaque, null))) and (q.*.rgt.*.typ == @as(c_int, '['))) {
        rv.*.val = @floatFromInt(rv.*.ptr.*.mark);
        rv.*.rtyp = VAL;
    }
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs &&"), @constCast("rv->rtyp == VAL"));
        tok2txt(q.*.rgt, __stderrp);
        show_error(__stderrp, q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
}
pub fn do_or(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "do_or".*;
    };
    _ = &static_local___func__;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3086, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (!(tmp.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("OR1"), @constCast("tmp.rtyp == VAL"));
        tok2txt(q.*.lft, __stderrp);
        show_error(__stderrp, q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (tmp.val != 0) {
        rv.*.val = @floatFromInt(@as(c_int, 1));
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("OR2"), @constCast("rv->rtyp == VAL"));
        tok2txt(q.*.rgt, __stderrp);
        show_error(__stderrp, q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
}
pub fn do_incr_decr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "do_incr_decr".*;
    };
    _ = &static_local___func__;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3104, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (q.*.lft.*.typ == @as(c_int, '[')) {
        if (!((q.*.lft.*.lft != null) and (q.*.lft.*.lft.*.typ == @as(c_int, 260)))) {
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__stderrp, "(%d) ", ix);
            }
            _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("++/--"), @constCast("LHS->lft && (LHS->lft->typ == NAME)"));
            tok2txt(q.*.lft.*.lft, __stderrp);
            show_error(__stderrp, q.*.lft.*.lft.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            return;
        }
        tmp.s = derive_string(ref_p, q.*.lft.*.rgt, ix, null);
        tmp.rtyp = STR;
        if (q.*.lft.*.core != null) {
            _ = fprintf(__stderrp, "error: invalid incr/decr of %s[%s] ^ expr\n", q.*.lft.*.lft.*.s, tmp.s);
            rv.*.rtyp = STP;
            show_error(__stderrp, q.*.lnr);
            return;
        }
        if (!(incr_aname_el(q.*.lft.*.lft, &tmp, q.*.typ, rv, ix) != 0)) {
            _ = fprintf(__stderrp, "error: unexpected array type: expected value\n");
            show_error(__stderrp, q.*.lnr);
            rv.*.rtyp = STP;
        }
        return;
    }
    if ((((q.*.lft.*.typ != @as(c_int, '.')) or !(q.*.lft.*.rgt != null)) or (q.*.lft.*.rgt.*.typ != @as(c_int, 287))) or (q.*.rgt != null)) {
        if (q.*.lft.*.typ == @as(c_int, 260)) {
            var n: [*c]Var_nm = undefined;
            _ = &n;
            n = get_var(ref_p, q.*.lft, rv, ix);
            if (n.*.rtyp == @as(Renum, 0)) {
                n.*.rtyp = VAL;
            }
            if ((n.*.rtyp == @as(Renum, STR)) and (isdigit(@as(uchar, n.*.s[@as(c_int, 0)])) != 0)) {
                n.*.rtyp = VAL;
                n.*.v = @floatCast(atof(n.*.s));
            }
            if (n.*.rtyp == @as(Renum, VAL)) {
                if (q.*.typ == @as(c_int, 378)) {
                    rv.*.val = n.*.v + @as(f32, @floatFromInt(@as(c_int, 1)));
                } else if (q.*.typ == @as(c_int, 379)) {
                    rv.*.val = n.*.v - @as(f32, @floatFromInt(@as(c_int, 1)));
                }
                n.*.v = rv.*.val;
                return;
            }
            _ = fprintf(__stderrp, "line %d: error: invalid use of ++ or --, with lhs: ", q.*.lft.*.lnr);
            tok2txt(q.*.lft, __stdoutp);
            _ = fprintf(__stderrp, "\tunexpected type: ");
            what_type(__stderrp, n.*.rtyp);
            _ = fprintf(__stderrp, "\n");
        } else {
            _ = fprintf(__stderrp, "line %d: error: invalid use of ++ or -- with lhs: ", q.*.lft.*.lnr);
            tok2txt(q.*.lft, __stderrp);
        }
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.lft, rv, ix);
    if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
    }
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("INCR/DECR"), @constCast("rv->rtyp == VAL"));
        tok2txt(q.*.lft, __stderrp);
        show_error(__stderrp, q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (q.*.typ == @as(c_int, 378)) {
        rv.*.val += 1;
    } else if (q.*.typ == @as(c_int, 379)) {
        rv.*.val -= 1;
    }
    if (q.*.lft.*.lft != null) {
        var oval: c_int = @intFromFloat(rv.*.val);
        _ = &oval;
        var n: [*c]Var_nm = get_var(ref_p, q.*.lft.*.lft, rv, ix);
        _ = &n;
        if (!(n != null)) {
            rv.*.rtyp = STP;
            return;
        }
        if (!(n.*.rtyp != 0)) {
            rv.*.rtyp = blk: {
                const tmp_1 = @as(Renum, PTR);
                n.*.rtyp = tmp_1;
                break :blk tmp_1;
            };
        }
        if (rv.*.rtyp == @as(Renum, VAL)) {
            n.*.v = @floatFromInt(oval);
            return;
        }
        if (rv.*.rtyp == @as(Renum, PTR)) {
            var z: [*c]Prim = n.*.pm;
            _ = &z;
            if (z != null) {
                z.*.mark = oval;
                return;
            }
            _ = fprintf(__stderrp, "line %d: error: incr/decr of invalid ref '%s.%s'\n", q.*.lft.*.lnr, q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
        } else {
            _ = fprintf(__stderrp, "line %d: error: unexpected type '", q.*.lft.*.lnr);
            what_type(__stderrp, rv.*.rtyp);
            _ = fprintf(__stderrp, "' in incr/decr '%s.%s'\n", q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
        }
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (p != null) {
        p.*.mark = @intFromFloat(rv.*.val);
    }
}
pub fn do_assignment(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [13:0]u8 = "do_assignment".*;
    };
    _ = &static_local___func__;
    var tmp: Rtype = undefined;
    _ = &tmp;
    var pp: [*c]Prim = undefined;
    _ = &pp;
    var qq: [*c]Lextok = undefined;
    _ = &qq;
    var dummy: Var_nm = undefined;
    _ = &dummy;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3237, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (!(q.*.rgt != null)) {
        _ = fprintf(__stderrp, "line %d: error: missing rhs in assignment\n", q.*.lnr);
        rv.*.rtyp = STP;
        return;
    }
    if (!(q.*.lft != null)) {
        _ = fprintf(__stderrp, "line %d: error: missing lhs in assignment", q.*.lnr);
        rv.*.rtyp = STP;
        return;
    }
    if (q.*.lft.*.typ == @as(c_int, '[')) {
        if (!((q.*.lft.*.lft != null) and (q.*.lft.*.lft.*.typ == @as(c_int, 260)))) {
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__stderrp, "(%d) ", ix);
            }
            _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("set"), @constCast("LHS->lft && (LHS->lft->typ == NAME)"));
            tok2txt(q.*.lft.*.lft, __stderrp);
            show_error(__stderrp, q.*.lft.*.lft.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            return;
        }
        if (__builtin.expect(@as(c_long, @intFromBool(!(q.*.rgt != null))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3252, "RHS");
        } else _ = @as(c_int, 0);
        eval_prog(ref_p, q.*.rgt, rv, ix);
        tmp.s = derive_string(ref_p, q.*.lft.*.rgt, ix, null);
        tmp.rtyp = STR;
        if (q.*.lft.*.core != null) {
            _ = fprintf(__stderrp, "error: invalid assignment to %s[%s] ^ expr\n", q.*.lft.*.lft.*.s, tmp.s);
            rv.*.rtyp = STP;
            show_error(__stderrp, q.*.lnr);
            return;
        }
        if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 2)) {
            _ = fprintf(__stderrp, "type %d val %f %s[%s]\n", rv.*.rtyp, rv.*.val, q.*.lft.*.lft.*.s, tmp.s);
        }
        set_aname(q.*.lft.*.lft, &tmp, rv, ix);
        return;
    }
    if (q.*.lft.*.typ == @as(c_int, 260)) {
        eval_prog(ref_p, q.*.rgt, rv, ix);
        set_var(q.*.lft, rv, ix);
        return;
    }
    if ((q.*.lft.*.typ != @as(c_int, '.')) or ((q.*.lft.*.lft != null) and !(q.*.lft.*.rgt != null))) {
        _ = printf("%d: bad lhs in assignment, expecting [name].[mark], saw: ", q.*.lnr);
        tok2txt(q.*.lft, __stdoutp);
        rv.*.rtyp = STP;
        return;
    }
    if (q.*.lft.*.rgt != null) {
        if (((q.*.lft.*.rgt.*.typ == @as(c_int, 306)) or (q.*.lft.*.rgt.*.typ == @as(c_int, 307))) or (q.*.lft.*.rgt.*.typ == @as(c_int, 291))) {
            eval_prog(ref_p, q.*.rgt, rv, ix);
            if (!(rv.*.rtyp == @as(Renum, STR))) {
                if (Ncore > @as(c_int, 1)) {
                    _ = fprintf(__stderrp, "(%d) ", ix);
                }
                _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs = (a)"), @constCast("rv->rtyp == STR"));
                tok2txt(q.*.rgt, __stderrp);
                show_error(__stderrp, q.*.rgt.*.lnr);
                rv.*.rtyp = STP;
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                return;
            }
            if (q.*.lft.*.lft != null) {
                var n: [*c]Var_nm = undefined;
                _ = &n;
                blk: {
                    switch (q.*.lft.*.lft.*.typ) {
                        @as(c_int, 278), @as(c_int, 277), @as(c_int, 304), @as(c_int, 305) => {
                            eval_prog(ref_p, q.*.lft.*.lft, rv, ix);
                            if (!(rv.*.rtyp == @as(Renum, PTR))) {
                                if (Ncore > @as(c_int, 1)) {
                                    _ = fprintf(__stderrp, "(%d) ", ix);
                                }
                                _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("special"), @constCast("rv->rtyp == PTR"));
                                tok2txt(q.*.lft.*.lft, __stderrp);
                                show_error(__stderrp, q.*.lft.*.lft.*.lnr);
                                rv.*.rtyp = STP;
                                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                                return;
                            }
                            n = &dummy;
                            n.*.pm = rv.*.ptr;
                            break :blk;
                        },
                        else => {
                            n = get_var(ref_p, q.*.lft.*.lft, rv, ix);
                            break :blk;
                        },
                    }
                }
                if (rv.*.rtyp == @as(Renum, 0)) {
                    rv.*.rtyp = PTR;
                }
                if (rv.*.rtyp == @as(Renum, PTR)) {
                    blk: {
                        switch (q.*.lft.*.rgt.*.typ) {
                            @as(c_int, 306) => {
                                n.*.pm.*.txt = rv.*.s;
                                n.*.pm.*.len = @bitCast(@as(c_ushort, @truncate(strlen(rv.*.s))));
                                break :blk;
                            },
                            @as(c_int, 307) => {
                                n.*.pm.*.typ = rv.*.s;
                                break :blk;
                            },
                            @as(c_int, 291) => {
                                n.*.pm.*.fnm = rv.*.s;
                                break :blk;
                            },
                            else => {},
                        }
                    }
                    return;
                }
                _ = fprintf(__stderrp, "line %d: error: unexpected type '", q.*.lft.*.lnr);
                what_type(__stderrp, rv.*.rtyp);
                _ = fprintf(__stderrp, "' (%d) in assignment to '%s.%s'\n", rv.*.rtyp, q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
                show_error(__stderrp, q.*.lft.*.lnr);
            } else if (p != null) {
                blk: {
                    switch (q.*.lft.*.rgt.*.typ) {
                        @as(c_int, 306) => {
                            p.*.txt = rv.*.s;
                            p.*.len = @bitCast(@as(c_ushort, @truncate(strlen(rv.*.s))));
                            break :blk;
                        },
                        @as(c_int, 307) => {
                            p.*.typ = rv.*.s;
                            break :blk;
                        },
                        @as(c_int, 291) => {
                            p.*.fnm = rv.*.s;
                            break :blk;
                        },
                        else => {},
                    }
                }
            }
            return;
        }
        if ((((q.*.lft.*.rgt.*.typ == @as(c_int, 295)) or (q.*.lft.*.rgt.*.typ == @as(c_int, 299))) or (q.*.lft.*.rgt.*.typ == @as(c_int, 298))) or (q.*.lft.*.rgt.*.typ == @as(c_int, 300))) {
            var n: [*c]Var_nm = undefined;
            _ = &n;
            eval_prog(ref_p, q.*.rgt, rv, ix);
            if (rv.*.rtyp != @as(Renum, PTR)) {
                _ = fprintf(__stderrp, "line %d: bad rhs in asgn (type %d), saw ", q.*.rgt.*.lnr, rv.*.rtyp);
                tok2txt(q.*.rgt, __stderrp);
                rv.*.rtyp = STP;
                show_error(__stderrp, q.*.rgt.*.lnr);
                return;
            }
            if (!(q.*.lft.*.lft != null)) {
                n = &dummy;
                n.*.pm = p;
            } else {
                n = get_var(ref_p, q.*.lft.*.lft, &tmp, ix);
                if (!(n.*.rtyp != 0)) {
                    n.*.rtyp = PTR;
                }
                if ((n.*.rtyp != @as(Renum, PTR)) or !(n.*.pm != null)) {
                    _ = fprintf(__stderrp, "line %d: error: type error in assignment to %s '", q.*.lft.*.lnr, n.*.nm);
                    what_type(__stderrp, n.*.rtyp);
                    _ = fprintf(__stderrp, "' in '%s.%s'\n", q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
                    rv.*.rtyp = STP;
                    return;
                }
            }
            blk: {
                switch (q.*.lft.*.rgt.*.typ) {
                    @as(c_int, 295) => {
                        n.*.pm.*.bound = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 299) => {
                        n.*.pm.*.prv = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 298) => {
                        n.*.pm.*.nxt = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 300) => {
                        n.*.pm.*.jmp = rv.*.ptr;
                        break :blk;
                    },
                    else => {},
                }
            }
            return;
        }
        pp = p;
        qq = q.*.lft.*.rgt;
        if (((q.*.lft.*.typ == @as(c_int, '.')) and (q.*.lft.*.lft != null)) and (q.*.lft.*.lft.*.typ == @as(c_int, 260))) {
            var vn: [*c]Var_nm = undefined;
            _ = &vn;
            vn = get_var(ref_p, q.*.lft.*.lft, rv, ix);
            if (!(vn != null)) {
                _ = fprintf(__stderrp, "error: no such variable\n");
                __zibra_goto("bad");
            }
            if (vn.*.rtyp != @as(Renum, PTR)) {
                _ = fprintf(__stderrp, "error: wrong variable type of %s (saw %d, expecting token ref %d)\n", vn.*.nm, vn.*.rtyp, PTR);
                __zibra_goto("bad");
            }
            pp = vn.*.pm;
        }
        __zibra_label("more");
        if ((qq.*.typ == @as(c_int, '.')) and (pp != null)) {
            if (qq.*.lft != null) {
                blk: {
                    switch (qq.*.lft.*.typ) {
                        @as(c_int, 300) => {
                            pp = pp.*.jmp;
                            break :blk;
                        },
                        @as(c_int, 295) => {
                            pp = pp.*.bound;
                            break :blk;
                        },
                        @as(c_int, 298) => {
                            pp = pp.*.nxt;
                            break :blk;
                        },
                        @as(c_int, 299) => {
                            pp = pp.*.prv;
                            break :blk;
                        },
                        else => {
                            __zibra_label("bad");
                            _ = fprintf(__stderrp, "error: bad dot chain on lhs of asgn\n");
                            show_error(__stderrp, qq.*.lnr);
                            rv.*.rtyp = STP;
                            return;
                        },
                    }
                }
            }
            if (!(pp != null)) {
                _ = fprintf(__stderrp, "error: pp\n");
                __zibra_goto("bad");
            }
            if (qq.*.rgt.*.typ == @as(c_int, '.')) {
                qq = qq.*.rgt;
                __zibra_goto("more");
            }
            eval_prog(ref_p, q.*.rgt, rv, ix);
            blk: {
                switch (qq.*.rgt.*.typ) {
                    @as(c_int, 291), @as(c_int, 307), @as(c_int, 306) => {
                        if (rv.*.rtyp != @as(Renum, STR)) {
                            _ = fprintf(__stderrp, "error: type of rhs should be string\n");
                            __zibra_goto("bad");
                        }
                        break :blk;
                    },
                    @as(c_int, 289), @as(c_int, 288), @as(c_int, 287), @as(c_int, 286), @as(c_int, 285), @as(c_int, 283), @as(c_int, 284) => {
                        if (rv.*.rtyp != @as(Renum, VAL)) {
                            _ = fprintf(__stderrp, "error: type of rhs should be integer\n");
                            __zibra_goto("bad");
                        }
                        break :blk;
                    },
                    @as(c_int, 300), @as(c_int, 295), @as(c_int, 298), @as(c_int, 299) => {
                        if (rv.*.rtyp != @as(Renum, PTR)) {
                            _ = fprintf(__stderrp, "error: type of rhs should be token ref\n");
                            __zibra_goto("bad");
                        }
                        break :blk;
                    },
                    else => {},
                }
            }
            blk: {
                switch (qq.*.rgt.*.typ) {
                    @as(c_int, 291) => {
                        pp.*.fnm = rv.*.s;
                        break :blk;
                    },
                    @as(c_int, 307) => {
                        pp.*.typ = rv.*.s;
                        break :blk;
                    },
                    @as(c_int, 306) => {
                        pp.*.txt = rv.*.s;
                        break :blk;
                    },
                    @as(c_int, 289) => {
                        pp.*.lnr = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 288) => {
                        pp.*.seq = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 287) => {
                        pp.*.mark = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 285) => {
                        pp.*.curly = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 283) => {
                        pp.*.round = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 284) => {
                        pp.*.bracket = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 286) => {
                        pp.*.len = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 300) => {
                        pp.*.jmp = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 295) => {
                        pp.*.bound = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 298) => {
                        pp.*.nxt = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 299) => {
                        pp.*.prv = rv.*.ptr;
                        break :blk;
                    },
                    else => {
                        _ = fprintf(__stderrp, "error: unexpected type %d\n", qq.*.rgt.*.typ);
                        __zibra_goto("bad");
                    },
                }
            }
            return;
        }
        if (((((((q.*.lft.*.rgt.*.typ != @as(c_int, 287)) and (q.*.lft.*.rgt.*.typ != @as(c_int, 286))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 283))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 285))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 284))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 289))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 288))) {
            _ = fprintf(__stderrp, "line %d: error: bad lhs in asgn, saw: .", q.*.lft.*.lnr);
            tok2txt(q.*.lft.*.rgt, __stderrp);
            show_error(__stderrp, q.*.lft.*.lnr);
            rv.*.rtyp = STP;
            return;
        }
        eval_prog(ref_p, q.*.rgt, rv, ix);
        if ((rv.*.rtyp == @as(Renum, STR)) and (isdigit(@as(uchar, rv.*.s[@as(c_int, 0)])) != 0)) {
            rv.*.rtyp = VAL;
            rv.*.val = @floatCast(atof(rv.*.s));
        } else if (rv.*.rtyp != @as(Renum, VAL)) {
            _ = printf("token: '%s'\n", rv.*.s);
        }
        if (!(rv.*.rtyp == @as(Renum, VAL))) {
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__stderrp, "(%d) ", ix);
            }
            _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs = (2)"), @constCast("rv->rtyp == VAL"));
            tok2txt(q.*.rgt, __stderrp);
            show_error(__stderrp, q.*.rgt.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            return;
        }
        if (q.*.lft.*.lft != null) {
            var n: [*c]Var_nm = get_var(ref_p, q.*.lft.*.lft, &tmp, ix);
            _ = &n;
            if (!(n != null)) {
                rv.*.rtyp = STP;
                return;
            }
            if (!(n.*.rtyp != 0)) {
                n.*.rtyp = PTR;
            }
            if (!(n.*.pm != null)) {
                n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 135)));
                n.*.pm.*.fnm = blk: {
                    const tmp_1 = blk_1: {
                        const tmp_2 = @constCast("");
                        n.*.pm.*.typ = tmp_2;
                        break :blk_1 tmp_2;
                    };
                    n.*.pm.*.txt = tmp_1;
                    break :blk tmp_1;
                };
                n.*.pm.*.len = 0;
                n.*.pm.*.seq = -@as(c_int, 1);
            }
            if (n.*.rtyp == @as(Renum, PTR)) {
                blk: {
                    switch (q.*.lft.*.rgt.*.typ) {
                        @as(c_int, 287) => {
                            n.*.pm.*.mark = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 288) => {
                            n.*.pm.*.seq = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 286) => {
                            n.*.pm.*.len = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 283) => {
                            n.*.pm.*.round = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 285) => {
                            n.*.pm.*.curly = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 284) => {
                            n.*.pm.*.bracket = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 289) => {
                            n.*.pm.*.lnr = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        else => {},
                    }
                }
                return;
            }
            if (n.*.rtyp != @as(Renum, VAL)) {
                _ = fprintf(__stderrp, "line %d: error: type error in assignment to %s '", q.*.lft.*.lnr, n.*.nm);
                what_type(__stderrp, tmp.rtyp);
                _ = fprintf(__stderrp, "' in '%s.%s'\n", q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
                rv.*.rtyp = STP;
                return;
            }
            blk: {
                switch (n.*.rtyp) {
                    @as(Renum, VAL) => {
                        n.*.v = rv.*.val;
                        break :blk;
                    },
                    @as(Renum, STP), @as(Renum, PRCD) => {
                        break :blk;
                    },
                    else => {
                        _ = fprintf(__stderrp, "cannot happen, unknown type in assignment\n");
                        rv.*.rtyp = STP;
                        break :blk;
                    },
                }
            }
        } else if (p != null) {
            blk: {
                switch (q.*.lft.*.rgt.*.typ) {
                    @as(c_int, 287) => {
                        p.*.mark = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 289) => {
                        p.*.lnr = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 288) => {
                        p.*.seq = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 286) => {
                        p.*.len = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 283) => {
                        p.*.round = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 285) => {
                        p.*.curly = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 284) => {
                        p.*.bracket = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    else => {
                        _ = printf("cannot happen -- unknown typ in assign\n");
                        break :blk;
                    },
                }
            }
        }
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (!(rv.*.rtyp == @as(Renum, PTR))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__stderrp, "(%d) ", ix);
        }
        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs = (3)"), @constCast("rv->rtyp == PTR"));
        tok2txt(q.*.rgt, __stderrp);
        show_error(__stderrp, q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (!(ref_p.* != null) or !(rv.*.ptr != null)) {
        if (((p == tokrange[@bitCast(@as(isize, @intCast(ix)))].*.upto) and (q.*.rgt.*.typ == @as(c_int, '.'))) and (q.*.rgt.*.rgt.*.typ == @as(c_int, 298))) {
            return;
        }
        if (((p == tokrange[@bitCast(@as(isize, @intCast(ix)))].*.from) and (q.*.rgt.*.typ == @as(c_int, '.'))) and (q.*.rgt.*.rgt.*.typ == @as(c_int, 299))) {
            return;
        }
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        rv.*.rtyp = STP;
    } else {
        ref_p.* = rv.*.ptr;
    }
}
pub fn get_field(arg_p: [*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "get_field".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long, @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(q))) != @as(?*anyopaque, null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3658, "q != NULL");
    } else _ = @as(c_int, 0);
    if (((q.*.typ == @as(c_int, '.')) and (@as(?*anyopaque, @ptrCast(@alignCast(q.*.lft))) == @as(?*anyopaque, null))) and (@as(?*anyopaque, @ptrCast(@alignCast(q.*.rgt))) != @as(?*anyopaque, null))) {
        q = q.*.rgt;
    }
    blk: {
        switch (q.*.typ) {
            @as(c_int, 291) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.fnm else @constCast("");
                break :blk;
            },
            @as(c_int, 307) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.typ else @constCast("");
                break :blk;
            },
            @as(c_int, 306) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.txt else @constCast("");
                break :blk;
            },
            @as(c_int, 289) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) p.*.lnr else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 288) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) p.*.seq else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 287) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) p.*.mark else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 285) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.curly) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 283) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.round) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 284) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.bracket) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 286) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.len) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 292) => {
                rv.*.rtyp = STR;
                rv.*.s = fct_which(p);
                break :blk;
            },
            @as(c_int, 300) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.jmp else p;
                break :blk;
            },
            @as(c_int, 295) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.bound else p;
                break :blk;
            },
            @as(c_int, 296) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.mbnd[@as(c_int, 0)] else p;
                break :blk;
            },
            @as(c_int, 297) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.mbnd[@as(c_int, 1)] else p;
                break :blk;
            },
            @as(c_int, 298) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.nxt else p;
                break :blk;
            },
            @as(c_int, 299) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.prv else p;
                break :blk;
            },
            else => {
                rv.*.rtyp = STP;
                _ = fprintf(__stderrp, "error: bad dot chain, saw type %d (%p)\n", q.*.typ, @as(?*anyopaque, @ptrCast(@alignCast(q.*.lft))));
                show_error(__stderrp, q.*.lnr);
                break :blk;
            },
        }
    }
}
pub fn do_dot(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "do_dot".*;
    };
    _ = &static_local___func__;
    if (!(q.*.lft != null) and !(q.*.rgt != null)) {
        rv.*.rtyp = PTR;
        rv.*.ptr = p;
    } else if (!(q.*.lft != null)) {
        eval_prog(ref_p, q.*.rgt, rv, ix);
    } else {
        var n: [*c]Var_nm = null;
        _ = &n;
        var dummy: Var_nm = undefined;
        _ = &dummy;
        if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3707, "ix >= 0 && ix < Ncore");
        } else _ = @as(c_int, 0);
        if (q.*.rgt.*.typ == @as(c_int, '.')) {
            if (q.*.lft.*.typ != @as(c_int, 260)) {
                _ = fprintf(__stderrp, "error: bad dot-chain, saw type %d\n", q.*.lft.*.typ);
                rv.*.rtyp = STP;
                return;
            }
            n = get_var(ref_p, q.*.lft, rv, ix);
            if (n.*.rtyp != @as(Renum, PTR)) {
                if (false) {
                    _ = fprintf(__stderrp, "%s returns non-ptr, type %d\n", q.*.lft.*.s, n.*.rtyp);
                }
                __zibra_label("fallback");
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                return;
            }
            p = n.*.pm;
            q = q.*.rgt;
            if (!(q.*.rgt != null)) {
                _ = fprintf(__stderrp, "error: cannot happen: no field spec\n");
                rv.*.rtyp = STP;
                return;
            }
            __zibra_label("again");
            if (q.*.typ == @as(c_int, '.')) {
                if (!(q.*.lft != null)) {
                    get_field(p, q.*.rgt, rv);
                    return;
                }
                get_field(p, q.*.lft, rv);
                if (rv.*.rtyp != @as(Renum, PTR)) {
                    if (false) {
                        _ = fprintf(__stderrp, "%s returns non-ptr (typ %d)\n", q.*.lft.*.s, rv.*.rtyp);
                    }
                    __zibra_goto("fallback");
                }
                p = rv.*.ptr;
                q = q.*.rgt;
                if (q.*.typ != @as(c_int, '.')) {
                    get_field(p, q, rv);
                    return;
                }
                __zibra_goto("again");
            }
            get_field(p, q, rv);
            return;
        } else {
            blk: {
                switch (q.*.lft.*.typ) {
                    @as(c_int, 278), @as(c_int, 277), @as(c_int, 304), @as(c_int, 305) => {
                        eval_prog(ref_p, q.*.lft, rv, ix);
                        if (!(rv.*.rtyp == @as(Renum, PTR))) {
                            if (Ncore > @as(c_int, 1)) {
                                _ = fprintf(__stderrp, "(%d) ", ix);
                            }
                            _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("dodot"), @constCast("rv->rtyp == PTR"));
                            tok2txt(q.*.lft, __stderrp);
                            show_error(__stderrp, q.*.lft.*.lnr);
                            rv.*.rtyp = STP;
                            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                            return;
                        }
                        n = &dummy;
                        n.*.pm = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, '.') => {
                        eval_prog(ref_p, q.*.lft, rv, ix);
                        if (rv.*.rtyp == @as(Renum, PTR)) {
                            n = &dummy;
                            n.*.pm = rv.*.ptr;
                        }
                        break :blk;
                    },
                    else => {
                        n = get_var(ref_p, q.*.lft, rv, ix);
                        break :blk;
                    },
                }
            }
        }
        if (!(n != null)) {
            return;
        }
        blk: {
            switch (rv.*.rtyp) {
                @as(Renum, VAL) => {
                    if (__builtin.expect(@as(c_long, @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(n))) != @as(?*anyopaque, null)))), @as(c_long, 0)) != 0) {
                        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3788, "n != NULL");
                    } else _ = @as(c_int, 0);
                    rv.*.val = n.*.v;
                    break :blk;
                },
                @as(Renum, STR) => {
                    rv.*.s = n.*.s;
                    break :blk;
                },
                @as(Renum, PTR) => {
                    rv.*.ptr = n.*.pm;
                    if (rv.*.ptr != null) {
                        var z: [*c]Prim = n.*.pm;
                        _ = &z;
                        eval_prog(&z, q.*.rgt, rv, ix);
                        break :blk;
                    }
                    rv.*.val = @floatFromInt(@as(c_int, 0));
                    rv.*.rtyp = VAL;
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
    }
}
pub fn doindent() callconv(.c) void {
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (i < nest) : (i += 1) {
            _ = printf("  ");
        }
    }
}
pub fn convert2string(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [14:0]u8 = "convert2string".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long, @intFromBool(!(q.*.typ != @as(c_int, ',')))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3820, "q->typ != ','");
    } else _ = @as(c_int, 0);
    eval_prog(ref_p, q, rv, ix);
    blk: {
        switch (rv.*.rtyp) {
            @as(Renum, STR) => {
                return;
            },
            @as(Renum, PTR) => {
                rv.*.val = @floatFromInt(rv.*.ptr.*.seq);
                rv.*.rtyp = VAL;
                val2str(rv, ix);
                return;
            },
            @as(Renum, VAL) => {
                val2str(rv, ix);
                return;
            },
            else => {
                _ = fprintf(__stderrp, "line %d: error: unexpected type of index (%d)\n", q.*.lnr, rv.*.rtyp);
                if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
                    __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3839, "ix >= 0 && ix < Ncore");
                } else _ = @as(c_int, 0);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.s = @constCast("?");
                break :blk;
            },
        }
    }
    rv.*.rtyp = STR;
}
pub export fn derive_string(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, ix: c_int, arg_usethis: [*c]const u8) [*c]u8 {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    _ = &ix;
    var usethis = arg_usethis;
    _ = &usethis;
    var tmp: Rtype = undefined;
    _ = &tmp;
    var s: [*c]u8 = undefined;
    _ = &s;
    var t: [*c]u8 = undefined;
    _ = &t;
    var r: [*c]u8 = undefined;
    _ = &r;
    var n: c_int = undefined;
    _ = &n;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (q.*.typ != @as(c_int, ',')) {
        convert2string(ref_p, q, &tmp, ix);
        if ((usethis != null) and (strlen(tmp.s) < @as(usize, 512))) {
            r = @ptrCast(@alignCast(@constCast(usethis)));
        } else {
            if (tmp.rtyp == @as(Renum, VAL)) {
                r = tmp.s;
            } else {
                r = @ptrCast(@alignCast(hmalloc(strlen(tmp.s) +% @as(usize, 1), ix, 137)));
            }
        }
        _ = __strcpy_chk(r, tmp.s, __zibra_object_size(@ptrCast(@alignCast(r)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
    } else {
        s = derive_string(ref_p, q.*.rgt, ix, null);
        t = derive_string(ref_p, q.*.lft, ix, null);
        if (strlen(t) == @as(usize, 0)) {
            _ = printf("%s:%d: OH NO!!, unexpected error\n", ref_p.*.*.fnm, ref_p.*.*.lnr);
        }
        n = @bitCast(@as(c_uint, @truncate((strlen(t) +% strlen(s)) +% @as(usize, 2))));
        r = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long, n)), ix, 138)));
        _ = __snprintf_chk(r, @bitCast(@as(c_long, n)), 0, __zibra_object_size(@ptrCast(@alignCast(r)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%s,%s", t, s);
    }
    return r;
}
pub var ncommas: c_int = 0;
pub fn count_commas(arg_p: [*c]Lextok) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    if (!(p != null)) {
        return;
    }
    if (p.*.typ == @as(c_int, ',')) {
        ncommas += 1;
    }
    count_commas(p.*.rgt);
    count_commas(p.*.lft);
}
pub fn bad_param_counts(arg_s: [*c]const u8, arg_f: [*c]Lextok, arg_a: [*c]Lextok, arg_ix: c_int) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var f = arg_f;
    _ = &f;
    var a = arg_a;
    _ = &a;
    var ix = arg_ix;
    _ = &ix;
    var nf: c_int = undefined;
    _ = &nf;
    var na: c_int = undefined;
    _ = &na;
    lock_print(ix);
    ncommas = 0;
    count_commas(f);
    nf = ncommas;
    ncommas = 0;
    count_commas(a);
    na = ncommas;
    unlock_print(ix);
    if (na != nf) {
        _ = fprintf(__stderrp, "error: too %s parameters in fct call of %s()\n", if (na > nf) @constCast("many") else @constCast("few"), s);
        show_error(__stderrp, a.*.lnr);
    }
    return @intFromBool(na != nf);
}
pub fn cpush(arg_ref_p: [*c][*c]Prim, arg_s: [*c]const u8, arg_formals: [*c]Lextok, arg_actuals: [*c]Lextok, arg_ra: [*c]Lextok, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var s = arg_s;
    _ = &s;
    var formals = arg_formals;
    _ = &formals;
    var actuals = arg_actuals;
    _ = &actuals;
    var ra = arg_ra;
    _ = &ra;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "cpush".*;
    };
    _ = &static_local___func__;
    var cframe: [*c]Cstack = undefined;
    _ = &cframe;
    const static_local_warned = struct {
        var warned: c_int = 0;
    };
    _ = &static_local_warned;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3925, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    {
        cframe = cstack[@bitCast(@as(isize, @intCast(ix)))];
        while (cframe != null) : (cframe = cframe.*.nxt) {
            if (strcmp(cframe.*.nm, s) == @as(c_int, 0)) {
                if (!(static_local_warned.warned != 0) and (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1))) {
                    _ = printf("line %d: warning: recursive call of %s()\n", if (actuals != null) actuals.*.lnr else @as(c_int, 0), s);
                    static_local_warned.warned = 1;
                }
                break;
            }
        }
    }
    if (Cdepth[@bitCast(@as(isize, @intCast(ix)))] >= @as(c_int, 512)) {
        _ = fprintf(__stderrp, "error: max stackdepth of %d exceeded\n", @as(c_int, 512));
        __zibra_label("giveup");
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (c_free[@bitCast(@as(isize, @intCast(ix)))] != null) {
        cframe = c_free[@bitCast(@as(isize, @intCast(ix)))];
        c_free[@bitCast(@as(isize, @intCast(ix)))] = c_free[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
    } else {
        cframe = @ptrCast(@alignCast(hmalloc(@sizeOf(Cstack), ix, 139)));
    }
    if (bad_param_counts(s, formals, actuals, ix) != 0) {
        __zibra_goto("giveup");
    }
    cframe.*.nm = s;
    cframe.*.ra = ra;
    cframe.*.formals = formals;
    cframe.*.actuals = actuals;
    cframe.*.nxt = cstack[@bitCast(@as(isize, @intCast(ix)))];
    cstack[@bitCast(@as(isize, @intCast(ix)))] = cframe;
    Cdepth[@bitCast(@as(isize, @intCast(ix)))] += 1;
    set_actuals(ref_p, s, formals, actuals, ix);
}
pub fn cpop(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]Lextok {
    var s = arg_s;
    _ = &s;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [4:0]u8 = "cpop".*;
    };
    _ = &static_local___func__;
    var c: [*c]Cstack = undefined;
    _ = &c;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3967, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if ((cstack[@bitCast(@as(isize, @intCast(ix)))] != null) and (!(s != null) or (strcmp(cstack[@bitCast(@as(isize, @intCast(ix)))].*.nm, s) == @as(c_int, 0)))) {
        c = cstack[@bitCast(@as(isize, @intCast(ix)))];
        cstack[@bitCast(@as(isize, @intCast(ix)))] = cstack[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
        c.*.nxt = c_free[@bitCast(@as(isize, @intCast(ix)))];
        c_free[@bitCast(@as(isize, @intCast(ix)))] = c;
        Cdepth[@bitCast(@as(isize, @intCast(ix)))] -= 1;
        rm_aname("", 0, ix);
        return c.*.ra;
    }
    _ = fprintf(__stderrp, "error(%d): cannot happen: POP %s fails\n", ix, if (s != null) s else @as([*c]const u8, @ptrCast(@alignCast(@constCast("")))));
    return null;
}
pub fn unwind_stack(ix: c_int) callconv(.c) void {
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "unwind_stack".*;
    };
    _ = &static_local___func__;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 3984, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    while (cstack[@bitCast(@as(isize, @intCast(ix)))] != null) {
        _ = cpop(null, ix);
    }
}
pub fn ref_at_type(arg_p: [*c]Prim, arg_s: [*c]const u8) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    if (strcmp(s, "no") == @as(c_int, 0)) {
        return inverse;
    }
    if (strcmp(s, "ir") == @as(c_int, 0)) {
        return inside_range;
    }
    if (strcmp(s, "and") == @as(c_int, 0)) {
        return and_mode;
    }
    if (strcmp(s, "top") == @as(c_int, 0)) {
        return top_only;
    }
    if (strcmp(s, "up") == @as(c_int, 0)) {
        return top_up;
    }
    if (!(p != null)) {
        return 0;
    }
    if (strcmp(s, "const") == @as(c_int, 0)) {
        return @intFromBool(strncmp(p.*.typ, "const", 5) == @as(c_int, 0));
    }
    return @intFromBool(strcmp(p.*.typ, s) == @as(c_int, 0));
}
pub fn prog_regstart(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var r: [*c]REX = undefined;
    _ = &r;
    var n: c_int = undefined;
    _ = &n;
    if (re_free != null) {
        r = re_free;
        re_free = r.*.nxt;
    } else {
        r = @ptrCast(@alignCast(emalloc(@sizeOf(REX), 82)));
        r.*.rexpr = @ptrCast(@alignCast(emalloc(@sizeOf(regex_t), 82)));
    }
    n = regcomp(r.*.rexpr, s, @as(c_int, 4) | @as(c_int, 1));
    if (n != @as(c_int, 0)) {
        var ebuf: [64]u8 = undefined;
        _ = &ebuf;
        _ = regerror(n, r.*.rexpr, @ptrCast(@alignCast(&ebuf)), @sizeOf(@TypeOf(ebuf)));
        _ = printf("%s\n", @as([*c]u8, @ptrCast(@alignCast(&ebuf))));
        return 0;
    }
    r.*.s = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 82)));
    _ = __strcpy_chk(r.*.s, s, __zibra_object_size(@ptrCast(@alignCast(r.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
    r.*.nxt = re_lst;
    re_lst = r;
    return 1;
}
pub fn prog_regmatch(arg_q: [*c]const u8, arg_s: [*c]const u8) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var s = arg_s;
    _ = &s;
    var t: [*c]REX = undefined;
    _ = &t;
    {
        t = re_lst;
        while (t != null) : (t = t.*.nxt) {
            if (strcmp(t.*.s, s) == @as(c_int, 0)) {
                break;
            }
        }
    }
    if (!(t != null)) {
        if (!(prog_regstart(s) != 0)) {
            return 0;
        }
        t = re_lst;
    }
    return @intFromBool(regexec(t.*.rexpr, q, 0, null, 0) == @as(c_int, 0));
}
pub fn set_pre(arg_ref_p: [*c][*c]Prim, arg_t: [*c]Lextok, arg_ix: c_int, arg_txt: c_int) callconv(.c) [*c]u8 {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var t = arg_t;
    _ = &t;
    var ix = arg_ix;
    _ = &ix;
    var txt = arg_txt;
    _ = &txt;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "set_pre".*;
    };
    _ = &static_local___func__;
    var w: [*c]Prim = ref_p.*;
    _ = &w;
    var tmp: Rtype = undefined;
    _ = &tmp;
    var s: [*c]u8 = undefined;
    _ = &s;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!((t.*.rgt != null) and (t.*.rgt.*.typ == @as(c_int, 259))))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4083, "t->rgt && t->rgt->typ == STRING");
    } else _ = @as(c_int, 0);
    if (!(t.*.lft != null)) {
        if (!(w != null)) {
            return @constCast("");
        }
        return if (txt != 0) w.*.txt else w.*.typ;
    }
    eval_prog(ref_p, t.*.lft, &tmp, ix);
    if (__builtin.expect(@as(c_long, @intFromBool(!(tmp.rtyp == @as(Renum, STR)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4091, "tmp.rtyp == STR");
    } else _ = @as(c_int, 0);
    s = @ptrCast(@alignCast(hmalloc(strlen(tmp.s) +% @as(usize, 1), ix, 140)));
    _ = __strcpy_chk(s, tmp.s, __zibra_object_size(@ptrCast(@alignCast(s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
    return s;
}
pub fn re_matches(arg_ref_p: [*c][*c]Prim, arg_t: [*c]Lextok, arg_cid: c_int) callconv(.c) c_int {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var t = arg_t;
    _ = &t;
    var cid = arg_cid;
    _ = &cid;
    var rr: Rtype = undefined;
    _ = &rr;
    var v: [*c]u8 = undefined;
    _ = &v;
    var s: [*c]u8 = undefined;
    _ = &s;
    var isre: c_int = 0;
    _ = &isre;
    var istxt: c_int = 1;
    _ = &istxt;
    var rv: c_int = undefined;
    _ = &rv;
    if (t.*.rgt.*.typ != @as(c_int, 259)) {
        const static_local_nt = struct {
            var nt: Lextok = @import("std").mem.zeroes(Lextok);
        };
        _ = &static_local_nt;
        const static_local_tt = struct {
            var tt: Lextok = @import("std").mem.zeroes(Lextok);
        };
        _ = &static_local_tt;
        eval_prog(ref_p, t.*.rgt, &rr, cid);
        if (rr.rtyp != @as(Renum, STR)) {
            _ = fprintf(__stderrp, "match: 2nd arg must be a string\n");
            return 0;
        }
        static_local_tt.tt.lft = t.*.lft;
        static_local_tt.tt.rgt = &static_local_nt.nt;
        static_local_nt.nt.typ = 259;
        static_local_nt.nt.s = rr.s;
        t = &static_local_tt.tt;
    }
    s = t.*.rgt.*.s;
    if (@as(c_int, s.*) == @as(c_int, '\\')) {
        s += 1;
    } else if (@as(c_int, s.*) == @as(c_int, '/')) {
        s += 1;
        isre += 1;
    } else if (@as(c_int, s.*) == @as(c_int, '@')) {
        s += 1;
        istxt = 0;
    }
    do_lock(cid, 7);
    v = set_pre(ref_p, t, cid, istxt);
    if (isre != 0) {
        rv = prog_regmatch(v, s);
    } else {
        if (!(istxt != 0) and (strcmp(v, "const") == @as(c_int, 0))) {
            rv = @intFromBool(strncmp(v, "const", 5) == @as(c_int, 0));
        } else {
            rv = @intFromBool(strcmp(v, s) == @as(c_int, 0));
        }
    }
    do_unlock(cid, 7);
    return rv;
}
pub fn sum_var(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var sum: c_int = 0;
    _ = &sum;
    var h2: ulong = hash2(s);
    _ = &h2;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            {
                n = v_names[@bitCast(@as(isize, @intCast(i)))];
                while (n != null) : (n = n.*.nxt) {
                    if (n.*.h2 > h2) {
                        break;
                    }
                    if ((n.*.h2 == h2) and (strcmp(n.*.nm, s) == @as(c_int, 0))) {
                        j = 0;
                        blk: {
                            switch (n.*.rtyp) {
                                @as(Renum, VAL) => {
                                    j = @intFromFloat(n.*.v);
                                    break :blk;
                                },
                                @as(Renum, STR) => {
                                    if (isdigit(@as(uchar, n.*.s[@as(c_int, 0)])) != 0) {
                                        j = @intFromFloat(atof(n.*.s));
                                    } else if (strlen(n.*.s) > @as(usize, 0)) {
                                        j = 1;
                                    }
                                    break :blk;
                                },
                                @as(Renum, PTR) => {
                                    if ((n.*.pm != null) and (n.*.pm.*.lnr > @as(c_int, 0))) {
                                        j = 1;
                                    }
                                    break :blk;
                                },
                                else => {
                                    break :blk;
                                },
                            }
                        }
                        sum += j;
                    }
                }
            }
        }
    }
    return sum;
}
pub fn do_sum(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_ix: c_int) callconv(.c) c_int {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var ix = arg_ix;
    _ = &ix;
    var s: [*c]u8 = undefined;
    _ = &s;
    rv.*.rtyp = VAL;
    if (q.*.typ == @as(c_int, 260)) {
        return sum_var(q.*.s);
    }
    if (q.*.typ == @as(c_int, '[')) {
        s = derive_string(ref_p, q.*.rgt, ix, null);
        return array_sum_el(q.*.lft.*.s, s);
    }
    _ = fprintf(__stderrp, "%d: bad arg for sum, saw: ", q.*.lnr);
    tok2txt(q, __stderrp);
    show_error(__stderrp, q.*.lnr);
    rv.*.rtyp = STP;
    return 0;
}
pub fn save_int(arg_a: c_int, arg_b: [*c]u8, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    if ((((strcmp(b, "|") == @as(c_int, 0)) or (strcmp(b, "&") == @as(c_int, 0))) or (strcmp(b, "^") == @as(c_int, 0))) or (strlen(b) == @as(usize, 0))) {
        global_n = a;
        global_t = b;
        _ = save_range(@ptrCast(@alignCast(@constCast(&ix))));
        return tokrange[@bitCast(@as(isize, @intCast(ix)))].*.param;
    }
    rv.*.rtyp = STP;
    _ = printf("usage: save(n, \"\" or \"|\" or \"&\" or \"^\"\n");
    return 0;
}
pub fn restore_int(arg_a: c_int, arg_b: [*c]u8, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var as: [32]u8 = undefined;
    _ = &as;
    _ = __sprintf_chk(@ptrCast(@alignCast(&as)), 0, __zibra_object_size(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&as))))), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%d", a);
    if ((((strcmp(b, "|") == @as(c_int, 0)) or (strcmp(b, "&") == @as(c_int, 0))) or (strcmp(b, "^") == @as(c_int, 0))) or (strlen(b) == @as(usize, 0))) {
        global_n = a;
        global_t = b;
        _ = restore_range(@ptrCast(@alignCast(@constCast(&ix))));
        return tokrange[@bitCast(@as(isize, @intCast(ix)))].*.param;
    }
    rv.*.rtyp = STP;
    _ = printf("usage: restore(n, \"\" or \"|\" or \"&\" or \"^\"\n");
    return 0;
}
pub fn fcts_int(ix: c_int) callconv(.c) void {
    _ = &ix;
    var z: [*c]Prim = undefined;
    _ = &z;
    var n: c_int = undefined;
    _ = &n;
    if (!(flist != null)) {
        flist = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf([*c]FHtab), 83)));
        _ = fct_defs_range(@ptrCast(@alignCast(@constCast(&ix))));
    }
    {
        n = 0;
        while (n < @as(c_int, 512)) : (n += 1) {
            z = flist[@bitCast(@as(isize, @intCast(ix)))].*.fht[@bitCast(@as(isize, @intCast(n)))].*.p;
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
pub export fn reset_int(ix: c_int) void {
    _ = &ix;
    _ = clear_range(@ptrCast(@alignCast(@constCast(&ix))));
}
pub fn new_scalar(arg_s: [*c]u8, arg_ix: c_int) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    var g: [*c]Var_nm = mk_var(s, 0, ix);
    _ = &g;
    if (g != null) {
        if (verbose != 0) {
            _ = printf("global scalar %s\n", s);
        }
        g.*.cdepth = 0;
    } else {
        _ = fprintf(__stderrp, "error: global decl of %s failed, cpu %d\n", s, ix);
    }
}
pub fn new_global(arg_q: [*c]Lextok) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var i: c_int = undefined;
    _ = &i;
    if (q.*.typ != @as(c_int, 260)) {
        _ = printf("new_global: unexpected type %d\n", q.*.typ);
        return;
    }
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            if ((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, '['))) {
                new_array(q.*.s, i);
            } else {
                new_scalar(q.*.s, i);
            }
        }
    }
}
pub fn handle_global(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if (!(t != null)) {
        return;
    }
    handle_global(t.*.lft);
    if (t.*.typ == @as(c_int, ',')) {
        new_global(t.*.rgt);
    } else if (t.*.typ == @as(c_int, 260)) {
        new_global(t);
    }
}
pub fn bad_ref(arg_n: [*c]const Var_nm, arg_rv: [*c]const Rtype, arg_from: [*c]const Lextok) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var rv = arg_rv;
    _ = &rv;
    var from = arg_from;
    _ = &from;
    if (!(n != null)) {
        _ = fprintf(__stderrp, "error: '%s' not found\n", from.*.s);
    } else if (rv.*.rtyp != @as(Renum, PTR)) {
        _ = fprintf(__stderrp, "error: '%s' bad token ref, type %d\n", from.*.s, rv.*.rtyp);
    }
}
pub fn handle_arg(arg_ref_p: [*c][*c]Prim, arg_from: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) [*c]Prim {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var from = arg_from;
    _ = &from;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    if (!(from != null)) {
        _ = fprintf(__stderrp, "error: add/del_pattern (internal error)\n");
        return null;
    }
    if (from.*.typ != @as(c_int, 260)) {
        eval_prog(ref_p, from, rv, ix);
        if (rv.*.rtyp == @as(Renum, PTR)) {
            return rv.*.ptr;
        }
        _ = fprintf(__stderrp, "error: bad add/del_pattern call\n");
        return null;
    }
    if (from.*.typ != @as(c_int, 260)) {
        _ = fprintf(__stderrp, "error: bad add/del_pattern command\n");
        return null;
    }
    n = get_var(ref_p, from, rv, ix);
    if ((!(n != null) or (rv.*.rtyp != @as(Renum, PTR))) or !(n.*.pm != null)) {
        bad_ref(n, rv, from);
        return null;
    }
    return n.*.pm;
}
pub fn get_cumulative(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_with_start: c_int, ix: c_int) callconv(.c) c_int {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var with_start = arg_with_start;
    _ = &with_start;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [14:0]u8 = "get_cumulative".*;
    };
    _ = &static_local___func__;
    var cntr: c_int = undefined;
    _ = &cntr;
    var nb: c_int = 0;
    _ = &nb;
    var cumulative: ulong = undefined;
    _ = &cumulative;
    var na: c_int = undefined;
    _ = &na;
    var sv: c_int = 0;
    _ = &sv;
    na = array_sz(q.*.lft.*.s, ix);
    if (na <= @as(c_int, 0)) {
        return 1;
    }
    if (with_start != 0) {
        eval_prog(ref_p, q.*.rgt, rv, ix);
        if ((rv.*.rtyp == @as(Renum, STR)) and (isdigit(rv.*.s[@as(c_int, 0)]) != 0)) {
            rv.*.val = @floatFromInt(atoi(rv.*.s));
        } else if (rv.*.rtyp != @as(Renum, VAL)) {
            return 2;
        }
        sv = @intFromFloat(rv.*.val);
        nb = (na - sv) - @as(c_int, 1);
        rv.*.s = array_ix(q.*.lft.*.s, nb, ix);
        rv.*.rtyp = STR;
        if (__builtin.expect(@as(c_long, @intFromBool(!((nb >= @as(c_int, 0)) and (nb < na)))), @as(c_long, 0)) != 0) {
            __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4414, "nb >= 0 && nb < na");
        } else _ = @as(c_int, 0);
    }
    eval_aname(ref_p, q, rv, ix);
    if (__builtin.expect(@as(c_long, @intFromBool(!(rv.*.rtyp == @as(Renum, STR)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4423, "rv->rtyp == STR");
    } else _ = @as(c_int, 0);
    cumulative = hash2_cum(rv.*.s, 0);
    {
        cntr = 1;
        while (cntr < na) : (cntr += 1) {
            nb = if (nb == @as(c_int, 0)) na - @as(c_int, 1) else nb - @as(c_int, 1);
            rv.*.s = array_ix(q.*.lft.*.s, nb, ix);
            rv.*.rtyp = STR;
            eval_aname(ref_p, q, rv, ix);
            if (__builtin.expect(@as(c_long, @intFromBool(!(rv.*.rtyp == @as(Renum, STR)))), @as(c_long, 0)) != 0) {
                __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4431, "rv->rtyp == STR");
            } else _ = @as(c_int, 0);
            cumulative = hash2_cum(rv.*.s, cntr);
        }
    }
    rv.*.val = @floatFromInt(cumulative);
    rv.*.rtyp = VAL;
    return 0;
}
pub fn name_to_set(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var ix = arg_ix;
    _ = &ix;
    var v: [*c]Var_nm = undefined;
    _ = &v;
    var n: [*c]Lextok = q.*.lft;
    _ = &n;
    blk: {
        switch (n.*.typ) {
            @as(c_int, 259) => {
                rv.*.ptr = cp_pset(n.*.s, q.*.rgt, ix);
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 260) => {
                rv.*.ptr = cp_pset(n.*.s, q.*.rgt, ix);
                if (@as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))) == @as(?*anyopaque, null)) {
                    v = get_var(ref_p, n, rv, ix);
                    if (rv.*.rtyp == @as(Renum, STR)) {
                        rv.*.ptr = cp_pset(v.*.s, q.*.rgt, ix);
                    }
                    if ((verbose != 0) and !(rv.*.ptr != null)) {
                        _ = fprintf(__stderrp, "warning: no such set '%s'\n", if ((v != null) and (v.*.s != null)) v.*.s else n.*.s);
                    }
                }
                rv.*.rtyp = PTR;
                break :blk;
            },
            else => {
                _ = fprintf(__stderrp, "error: pset arg is not a name, variable, or string'\n");
                rv.*.ptr = null;
                rv.*.rtyp = STP;
                show_error(__stderrp, q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            },
        }
    }
}
pub export fn set_string_type(arg_c: [*c]Lextok, arg_s: [*c]u8) void {
    var c = arg_c;
    _ = &c;
    var s = arg_s;
    _ = &s;
    if (c != null) {
        c.*.typ = 259;
        c.*.s = s;
    }
}
pub const eSIZE: c_int = 258;
pub const eNR: c_int = 259;
pub const eNAME: c_int = 260;
pub const eOR: c_int = 263;
pub const eAND: c_int = 264;
pub const eEQ: c_int = 265;
pub const eNE: c_int = 266;
pub const eGT: c_int = 267;
pub const eLT: c_int = 268;
pub const eGE: c_int = 269;
pub const eLE: c_int = 270;
pub const eUMIN: c_int = 271;
pub const enum_tok_eval = c_uint;
pub fn tok_prog2eval(arg_t: c_int) callconv(.c) c_int {
    var t = arg_t;
    _ = &t;
    blk: {
        switch (t) {
            @as(c_int, 279) => {
                t = eSIZE;
                break :blk;
            },
            @as(c_int, 258) => {
                t = eNR;
                break :blk;
            },
            @as(c_int, 260) => {
                t = eNAME;
                break :blk;
            },
            @as(c_int, 363) => {
                t = eOR;
                break :blk;
            },
            @as(c_int, 364) => {
                t = eAND;
                break :blk;
            },
            @as(c_int, 368) => {
                t = eEQ;
                break :blk;
            },
            @as(c_int, 369) => {
                t = eNE;
                break :blk;
            },
            @as(c_int, 370) => {
                t = eGT;
                break :blk;
            },
            @as(c_int, 371) => {
                t = eLT;
                break :blk;
            },
            @as(c_int, 372) => {
                t = eGE;
                break :blk;
            },
            @as(c_int, 373) => {
                t = eLE;
                break :blk;
            },
            else => {},
        }
    }
    return t;
}
pub fn convert_prog2eval(arg_p: [*c]Lextok) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    if (!(p != null)) {
        return;
    }
    p.*.typ = tok_prog2eval(p.*.typ);
    convert_prog2eval(p.*.lft);
    convert_prog2eval(p.*.rgt);
}
pub export fn slice_set(arg_x: [*c]Named, arg_constraint: [*c]Lextok, arg_commandline: c_int) void {
    var x = arg_x;
    _ = &x;
    var constraint = arg_constraint;
    _ = &constraint;
    var commandline = arg_commandline;
    _ = &commandline;
    var p: [*c]Prim = undefined;
    _ = &p;
    var last_p: [*c]Prim = null;
    _ = &last_p;
    if ((!(constraint != null) or !(x != null)) or !(x.*.cloned != null)) {
        return;
    }
    {
        p = x.*.cloned;
        while (p != null) : (p = p.*.nxt) {
            var irv: Rtype = undefined;
            _ = &irv;
            irv.val = @floatFromInt(@as(c_int, 0));
            irv.rtyp = VAL;
            if (constraint.*.typ == @as(c_int, 259)) {
                var s: [*c]Prim = p.*.jmp;
                _ = &s;
                var e: [*c]Prim = p.*.bound;
                _ = &e;
                while (s.*.seq <= e.*.seq) {
                    if (strcmp(s.*.txt, constraint.*.s) == @as(c_int, 0)) {
                        irv.val = @floatFromInt(@as(c_int, 1));
                        break;
                    }
                    s = s.*.nxt;
                }
            } else {
                if (commandline != 0) {
                    var s: [*c]Prim = p.*.jmp;
                    _ = &s;
                    var e: [*c]Prim = p.*.bound;
                    _ = &e;
                    convert_prog2eval(constraint);
                    while (s.*.seq <= e.*.seq) {
                        irv.val = @floatFromInt(evaluate(s, constraint, 0, 0));
                        if (irv.val != @as(f32, @floatFromInt(@as(c_int, 0)))) {
                            break;
                        }
                        s = s.*.nxt;
                    }
                } else {
                    var s: [*c]Prim = p.*.jmp;
                    _ = &s;
                    var e: [*c]Prim = p.*.bound;
                    _ = &e;
                    while (s.*.seq <= e.*.seq) {
                        eval_prog(&s, constraint, &irv, 0);
                        if (irv.val > @as(f32, @floatFromInt(@as(c_int, 0)))) {
                            break;
                        }
                        s = s.*.nxt;
                    }
                }
            }
            if (irv.rtyp != @as(Renum, VAL)) {
                _ = fprintf(__stderrp, "pset %s: bad constraint\n", x.*.nm);
                break;
            }
            if (irv.val == @as(f32, @floatFromInt(@as(c_int, 0)))) {
                if (!(last_p != null)) {
                    x.*.cloned = x.*.cloned.*.nxt;
                    if (x.*.cloned != null) {
                        x.*.cloned.*.prv = null;
                    }
                } else {
                    last_p.*.nxt = p.*.nxt;
                    if (p.*.nxt != null) {
                        p.*.nxt.*.prv = last_p;
                    }
                }
                continue;
            }
            last_p = p;
        }
    }
}
pub fn convert_list2set(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var lst: [*c]Var_nm = undefined;
    _ = &lst;
    var nm: [*c]Prim = undefined;
    _ = &nm;
    if ((((!(q != null) or !(q.*.lft != null)) or !(q.*.rgt != null)) or (q.*.rgt.*.typ != @as(c_int, 259))) or (q.*.lft.*.typ != @as(c_int, 260))) {
        _ = fprintf(__stderrp, "error: usage list2set listname \"setname\"\n");
        __zibra_goto("out");
    }
    lst = get_var(ref_p, q.*.lft, rv, ix);
    if ((!(lst != null) or !(lst.*.pm != null)) or (lst.*.rtyp != @as(Renum, PTR))) {
        _ = fprintf(__stderrp, "error: no list '%s'\n", q.*.lft.*.s);
        __zibra_label("out");
        if (q != null) {
            show_error(__stderrp, q.*.lnr);
        }
        rv.*.rtyp = 275;
        return;
    }
    {
        nm = lst.*.pm;
        while (nm != null) : (nm = nm.*.nxt) {
            add_pattern(q.*.rgt.*.s, "list2set", nm.*.jmp, nm.*.bound, ix);
        }
    }
}
pub fn dot_chain(arg_p: [*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_ix: c_int) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "dot_chain".*;
    };
    _ = &static_local___func__;
    var pp: [*c]Prim = null;
    _ = &pp;
    if (__builtin.expect(@as(c_long, @intFromBool(!((q.*.typ == @as(c_int, '.')) and (q.*.rgt != null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4633, "q->typ == '.' && q->rgt");
    } else _ = @as(c_int, 0);
    if (q.*.lft != null) {
        blk: {
            switch (q.*.lft.*.typ) {
                @as(c_int, 300) => {
                    pp = if (p != null) p.*.jmp else p;
                    break :blk;
                },
                @as(c_int, 295) => {
                    pp = if (p != null) p.*.bound else p;
                    break :blk;
                },
                @as(c_int, 298) => {
                    pp = if (p != null) p.*.nxt else p;
                    break :blk;
                },
                @as(c_int, 299) => {
                    pp = if (p != null) p.*.prv else p;
                    break :blk;
                },
                else => {
                    _ = fprintf(__stderrp, "error: bad dot chain\n");
                    show_error(__stderrp, q.*.lnr);
                    unwind_stack(ix);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    rv.*.rtyp = STP;
                    return;
                },
            }
        }
        p = pp;
        if ((p != null) and (q.*.rgt.*.typ == @as(c_int, '.'))) {
            dot_chain(p, q.*.rgt, rv, ix);
            return;
        }
    }
    get_field(p, q.*.rgt, rv);
}
pub export fn eval_prog(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "eval_prog".*;
    };
    _ = &static_local___func__;
    var p: [*c]Prim = undefined;
    _ = &p;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = __memset_chk(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&tmp)), 0));
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4665, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    if (__builtin.expect(@as(c_long, @intFromBool(!(@as(?*anyopaque, @ptrCast(@alignCast(sep))) != @as(?*anyopaque, null)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 4666, "sep != NULL");
    } else _ = @as(c_int, 0);
    sep[@bitCast(@as(isize, @intCast(ix)))].Nest += 1;
    __zibra_label("next");
    if (!(q != null) or (sep[@bitCast(@as(isize, @intCast(ix)))].T_stop != 0)) {
        if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
            nest = sep[@bitCast(@as(isize, @intCast(ix)))].Nest;
            doindent();
            _ = printf("--%s\n", if (!(q != null)) @constCast("path ends") else @constCast("stopped"));
        }
        sep[@bitCast(@as(isize, @intCast(ix)))].Nest -= 1;
        if (!(rv.*.rtyp != 0)) {
            rv.*.rtyp = VAL;
            rv.*.val = @floatFromInt(@as(c_int, 0));
        }
        return;
    }
    p = ref_p.*;
    rv.*.rtyp = VAL;
    rv.*.val = @floatFromInt(@as(c_int, 0));
    p_lnr = q.*.lnr;
    if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 2)) {
        lock_other(ix);
        _ = fprintf(__stderrp, "%d: [seq %d ln %d] EVAL_PROG typ %3d ", ix, p.*.seq, p.*.lnr, q.*.typ);
        tok2txt(q, __stdoutp);
        _ = fflush(__stdoutp);
        unlock_other(ix);
    }
    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
        doindent();
        _ = printf("%d | %d | %d ::%d:'%s:%d: %s:%s'\t", q.*.tag, if (q.*.a != null) @as(c_int, q.*.a.*.tag) else @as(c_int, 0), if (q.*.b != null) @as(c_int, q.*.b.*.tag) else @as(c_int, 0), p.*.seq, p.*.fnm, p.*.lnr, p.*.typ, p.*.txt);
        tok2txt(q, __stdoutp);
    }
    blk: {
        switch (q.*.typ) {
            @as(c_int, 258) => {
                rv.*.val = @floatFromInt(q.*.val);
                break :blk;
            },
            @as(c_int, 327) => {
                rv.*.val = @floatFromInt(@as(c_int, 1));
                break :blk;
            },
            @as(c_int, 328) => {
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, '#') => {
                rv.*.val = @floatFromInt(@intFromBool(!(strcmp(if (p != null) p.*.txt else @constCast(""), q.*.rgt.*.s) != 0)));
                break :blk;
            },
            @as(c_int, '@') => {
                rv.*.val = @floatFromInt(ref_at_type(p, q.*.rgt.*.s));
                break :blk;
            },
            @as(c_int, 315) => {
                rv.*.val = @floatFromInt(ix);
                break :blk;
            },
            @as(c_int, 316) => {
                rv.*.val = @floatFromInt(Ncore);
                break :blk;
            },
            @as(c_int, 277) => {
                rv.*.ptr = tokrange[@bitCast(@as(isize, @intCast(ix)))].*.from;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 278) => {
                rv.*.ptr = tokrange[@bitCast(@as(isize, @intCast(ix)))].*.upto;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 304) => {
                rv.*.ptr = prim;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 305) => {
                rv.*.ptr = plst;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 331) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("marks"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(nr_marks_int(@intFromFloat(rv.*.val), ix));
                break :blk;
            },
            @as(c_int, 311) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("int"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                _ = __sprintf_chk(rv.*.s, 0, __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%d", @as(c_int, @intFromFloat(round(atof(rv.*.s)))));
                break :blk;
            },
            @as(c_int, 312) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("tofloat"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                _ = __sprintf_chk(rv.*.s, 0, __zibra_object_size(@ptrCast(@alignCast(rv.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)), "%f", atof(rv.*.s));
                break :blk;
            },
            @as(c_int, 279) => {
                if (!((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 260)))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("size"), @constCast("q->rgt && q->rgt->typ == NAME"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(array_sz(q.*.rgt.*.s, ix));
                break :blk;
            },
            @as(c_int, 317) => {
                rv.*.val = @floatFromInt(do_sum(ref_p, q.*.rgt, rv, ix));
                break :blk;
            },
            @as(c_int, 280) => {
                if (!((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 260)))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("retrieve"), @constCast("q->rgt && q->rgt->typ == NAME"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("index2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.rtyp = STR;
                rv.*.s = array_ix(q.*.rgt.*.s, @intFromFloat(rv.*.val), ix);
                break :blk;
            },
            @as(c_int, 314) => {
                {
                    var a: [*c]Prim = undefined;
                    _ = &a;
                    var b: [*c]Prim = undefined;
                    _ = &b;
                    eval_prog(ref_p, q.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, PTR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("set_range1"), @constCast("rv->rtyp == PTR"));
                        tok2txt(q.*.lft, __stderrp);
                        show_error(__stderrp, q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    a = rv.*.ptr;
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, PTR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("set_range2"), @constCast("rv->rtyp == PTR"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    b = rv.*.ptr;
                    set_ranges(a, b, 10);
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 309) => {
                substr(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 354) => {
                convert_list2set(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 313) => {
                split(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 310) => {
                gsub(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 320) => {
                do_strstr(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 321) => {
                do_strrstr(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 319) => {
                do_strcmp(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 318) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("strlen"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(strlen(rv.*.s));
                break :blk;
            },
            @as(c_int, 357) => {
                {
                    var str: [*c]u8 = undefined;
                    _ = &str;
                    if (!(q.*.lft != null) or !(q.*.rgt != null)) {
                        _ = fprintf(__stderrp, "error: missing arg to open\n");
                        __zibra_goto("error_case");
                    }
                    if (q.*.rgt.*.typ != @as(c_int, 259)) {
                        eval_prog(ref_p, q.*.rgt, rv, ix);
                        if (rv.*.rtyp != @as(Renum, STR)) {
                            _ = fprintf(__stderrp, "error: args to 'open' should be strings\n");
                            __zibra_goto("error_case");
                        }
                        str = rv.*.s;
                    } else {
                        str = q.*.rgt.*.s;
                    }
                    if (((q.*.lft.*.typ != @as(c_int, 260)) and (q.*.lft.*.typ != @as(c_int, 259))) or (((strcmp(q.*.lft.*.s, "r") != @as(c_int, 0)) and (strcmp(q.*.lft.*.s, "w") != @as(c_int, 0))) and (strcmp(q.*.lft.*.s, "a") != @as(c_int, 0)))) {
                        _ = fprintf(__stderrp, "error: the second arg to 'open' should be r, w, or a\n");
                        __zibra_goto("error_case");
                    }
                    rv.*.rtyp = PTR;
                    rv.*.ptr = @ptrCast(@alignCast(fopen(@ptrCast(@alignCast(str)), @ptrCast(@alignCast(q.*.lft.*.s)))));
                    if (@as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))) == @as(?*anyopaque, null)) {
                        _ = fprintf(__stderrp, "error: 'open %s %s' failed\n", str, q.*.lft.*.s);
                        __zibra_goto("error_case");
                    }
                }
                break :blk;
            },
            @as(c_int, 358) => {
                if (!(q.*.rgt != null) or (q.*.rgt.*.typ != @as(c_int, 260))) {
                    _ = fprintf(__stderrp, "error: arg to 'close' must be a varname\n");
                    __zibra_goto("error_case");
                }
                {
                    var vn: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &vn;
                    if (!(@as(?*anyopaque, @ptrCast(@alignCast(vn))) != @as(?*anyopaque, null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("close"), @constCast("vn != NULL"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(fclose(@ptrCast(@alignCast(vn.*.pm))));
                    if (rv.*.val != @as(f32, @floatFromInt(@as(c_int, 0)))) {
                        _ = fprintf(__stderrp, "error: close %s failed\n", q.*.rgt.*.s);
                        __zibra_goto("error_case");
                    }
                }
                break :blk;
            },
            @as(c_int, 361) => {
                if (!(q.*.lft != null)) {
                    _ = fprintf(__stderrp, "error: arg to 'unlink' missing\n");
                    __zibra_goto("error_case");
                }
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp != @as(Renum, STR)) {
                    _ = fprintf(__stderrp, "error: arg to 'unlink' must be a string\n");
                    __zibra_goto("error_case");
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(unlink(@ptrCast(@alignCast(rv.*.s))));
                break :blk;
            },
            @as(c_int, 362) => {
                if (!(q.*.lft != null)) {
                    _ = fprintf(__stderrp, "error: arg to 'exec' missing\n");
                    __zibra_goto("error_case");
                }
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp != @as(Renum, STR)) {
                    _ = fprintf(__stderrp, "error: arg to 'exec' must be a string\n");
                    __zibra_goto("error_case");
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(system(@ptrCast(@alignCast(rv.*.s))));
                if (rv.*.val < @as(f32, @floatFromInt(@as(c_int, 0)))) {
                    _ = fprintf(__stderrp, "error: exec '%s' failed\n", rv.*.s);
                    __zibra_goto("error_case");
                }
                break :blk;
            },
            @as(c_int, 360) => {
                if ((!(q.*.rgt != null) or !(q.*.lft != null)) or (q.*.rgt.*.typ != @as(c_int, 260))) {
                    _ = fprintf(__stderrp, "error: bad syntax 'puts' command\n");
                    __zibra_goto("error_case");
                }
                {
                    var vn: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &vn;
                    if ((@as(?*anyopaque, @ptrCast(@alignCast(vn))) == @as(?*anyopaque, null)) or (vn.*.rtyp != @as(Renum, PTR))) {
                        _ = fprintf(__stderrp, "error: puts bad file descriptor\n");
                        __zibra_goto("error_case");
                    }
                    if (!(has_lock[@bitCast(@as(isize, @intCast(ix)))] == @as(c_int, 0))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lnr, @constCast("puts"), @constCast("has_lock[ix] == 0"));
                        tok2txt(q, __stderrp);
                        show_error(__stderrp, q.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    lock_print(ix);
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 360;
                    var ofd: [*c]FILE = undefined;
                    _ = &ofd;
                    ofd = track_fd;
                    track_fd = @ptrCast(@alignCast(vn.*.pm));
                    if (format_string(q.*.lft) != 0) {
                        print_format(ref_p, q.*.lft, rv, ix);
                    } else {
                        print_args(ref_p, q.*.lft, rv, ix);
                    }
                    track_fd = ofd;
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 0;
                    unlock_print(ix);
                }
                break :blk;
            },
            @as(c_int, 359) => {
                if (((!(q.*.rgt != null) or !(q.*.lft != null)) or (q.*.rgt.*.typ != @as(c_int, 260))) or (q.*.lft.*.typ != @as(c_int, 260))) {
                    _ = fprintf(__stderrp, "error: bad syntax 'gets' command\n");
                    __zibra_goto("error_case");
                }
                {
                    var vn1: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &vn1;
                    if (!(@as(?*anyopaque, @ptrCast(@alignCast(vn1))) != @as(?*anyopaque, null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("gets"), @constCast("vn1 != NULL"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    var vn2: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                    _ = &vn2;
                    if (!(@as(?*anyopaque, @ptrCast(@alignCast(vn2))) != @as(?*anyopaque, null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("gets"), @constCast("vn2 != NULL"));
                        tok2txt(q.*.lft, __stderrp);
                        show_error(__stderrp, q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    if (strlen(vn2.*.s) < @as(usize, 512)) {
                        vn2.*.s = @ptrCast(@alignCast(hmalloc(512, ix, 144)));
                    }
                    vn2.*.rtyp = STR;
                    var tptr: [*c]u8 = fgets(vn2.*.s, 512, @ptrCast(@alignCast(vn1.*.pm)));
                    _ = &tptr;
                    if (@as(?*anyopaque, @ptrCast(@alignCast(tptr))) == @as(?*anyopaque, null)) {
                        _ = __strcpy_chk(vn2.*.s, "EOF", __zibra_object_size(@ptrCast(@alignCast(vn2.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
                    } else {
                        var nlen: c_int = @bitCast(@as(c_uint, @truncate(strlen(vn2.*.s))));
                        _ = &nlen;
                        if ((@as(c_int, vn2.*.s[@bitCast(@as(isize, @intCast(nlen - @as(c_int, 1))))]) == @as(c_int, '\n')) or (@as(c_int, vn2.*.s[@bitCast(@as(isize, @intCast(nlen - @as(c_int, 1))))]) == @as(c_int, '\r'))) {
                            vn2.*.s[@bitCast(@as(isize, @intCast(nlen - @as(c_int, 1))))] = '\x00';
                        }
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(@as(c_int, 0));
                }
                break :blk;
            },
            @as(c_int, 330) => {
                fcts_int(ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 334) => {
                reset_int(ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 332) => {
                {
                    var tv: c_int = undefined;
                    _ = &tv;
                    eval_prog(ref_p, q.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("save"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.lft, __stderrp);
                        show_error(__stderrp, q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    tv = @intFromFloat(rv.*.val);
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("save"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(save_int(tv, rv.*.s, rv, ix));
                }
                break :blk;
            },
            @as(c_int, 333) => {
                {
                    var tv: c_int = undefined;
                    _ = &tv;
                    eval_prog(ref_p, q.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("restore"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.lft, __stderrp);
                        show_error(__stderrp, q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    tv = @intFromFloat(rv.*.val);
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("restore"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(restore_int(tv, rv.*.s, rv, ix));
                }
                break :blk;
            },
            @as(c_int, 303) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(re_matches(ref_p, q, ix));
                break :blk;
            },
            @as(c_int, 293) => {
                convert2string(ref_p, q.*.lft, rv, ix);
                break :blk;
            },
            @as(c_int, 294) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp != @as(Renum, VAL)) {
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("atoi"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.lft, __stderrp);
                        show_error(__stderrp, q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatCast(atof(rv.*.s));
                }
                break :blk;
            },
            @as(c_int, '[') => {
                if ((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, ','))) {
                    rv.*.rtyp = STR;
                    rv.*.s = derive_string(ref_p, q.*.rgt, ix, null);
                } else {
                    if (!((q.*.lft != null) and (q.*.lft.*.typ == @as(c_int, 260)))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, if (q.*.lft != null) q.*.lft.*.s else @constCast("?"), @constCast("q->lft && (q->lft->typ == NAME)"));
                        tok2txt(q.*.lft, __stderrp);
                        show_error(__stderrp, q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    if (!(q.*.rgt != null)) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lnr, @constCast("["), @constCast("q->rgt"));
                        tok2txt(q, __stderrp);
                        show_error(__stderrp, q.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    convert2string(ref_p, q.*.rgt, rv, ix);
                }
                eval_aname(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 363) => {
                do_or(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 364) => {
                do_and(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 365) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("|"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) | @as(c_int, @intFromFloat(rv.*.val)));
                break :blk;
            },
            @as(c_int, 366) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("&"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) & @as(c_int, @intFromFloat(rv.*.val)));
                break :blk;
            },
            @as(c_int, 376) => {
                Binexp(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 374) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("<<"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) << @intCast(@as(c_int, @intFromFloat(rv.*.val))));
                break :blk;
            },
            @as(c_int, 375) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast(">>"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) >> @intCast(@as(c_int, @intFromFloat(rv.*.val))));
                break :blk;
            },
            @as(c_int, 367) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("^"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) ^ @as(c_int, @intFromFloat(rv.*.val)));
                break :blk;
            },
            @as(c_int, 370) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast(">"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val > rv.*.val));
                break :blk;
            },
            @as(c_int, 371) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("<"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val < rv.*.val));
                break :blk;
            },
            @as(c_int, 372) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast(">="));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val >= rv.*.val));
                break :blk;
            },
            @as(c_int, 373) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("<="));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val <= rv.*.val));
                break :blk;
            },
            @as(c_int, '+') => {
                plus(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, '-') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("-"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = tmp.val - rv.*.val;
                break :blk;
            },
            @as(c_int, '*') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __stdoutp);
                    _ = printf(" \t'%s'\trgt: ", @constCast("*"));
                    tok2txt(q.*.rgt, __stdoutp);
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = tmp.val * rv.*.val;
                break :blk;
            },
            @as(c_int, '/') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("rbinop='%s'\t", @constCast("/"));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("rbinop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (!((rv.*.rtyp == @as(Renum, VAL)) and (rv.*.val != @as(f32, @floatFromInt(@as(c_int, 0)))))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rbinop2"), @constCast("rv->rtyp == VAL && rv->val != 0"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = tmp.val / rv.*.val;
                break :blk;
            },
            @as(c_int, '%') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("rbinop='%s'\t", @constCast("%"));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("rbinop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (!((rv.*.rtyp == @as(Renum, VAL)) and (rv.*.val != @as(f32, @floatFromInt(@as(c_int, 0)))))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rbinop2"), @constCast("rv->rtyp == VAL && rv->val != 0"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(__helpers.signed_remainder(@as(c_int, @intFromFloat(tmp.val)), @as(c_int, @intFromFloat(rv.*.val))));
                break :blk;
            },
            @as(c_int, 377) => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("unop"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = -rv.*.val;
                break :blk;
            },
            @as(c_int, '!') => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("unop"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __stderrp);
                    show_error(__stderrp, q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(!(rv.*.val != 0)));
                break :blk;
            },
            @as(c_int, '~') => {
                match_anywhere(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, '^') => {
                match_at_start(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, 290) => {
                if (((((((p != null) and (p.*.jmp != null)) and (p.*.bound != null)) and (p.*.bound.*.seq >= p.*.jmp.*.seq)) and (p.*.jmp.*.seq > @as(c_int, 0))) and (strcmp(p.*.jmp.*.fnm, p.*.bound.*.fnm) == @as(c_int, 0))) and (strcmp(p.*.txt, "Pattern") == @as(c_int, 0))) {
                    rv.*.val = @floatFromInt(p.*.bound.*.lnr - p.*.jmp.*.lnr);
                    break :blk;
                }
                if ((p != null) and ((p.*.bound != null) or (p.*.jmp != null))) {
                    var d: [*c]Prim = if (p.*.bound != null) p.*.bound else p.*.jmp;
                    _ = &d;
                    if (strcmp(d.*.fnm, p.*.fnm) == @as(c_int, 0)) {
                        rv.*.val = @floatFromInt(d.*.lnr - p.*.lnr);
                        break :blk;
                    }
                }
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 368) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                eval_prog(ref_p, q.*.rgt, rv, ix);
                eval_eq(1, &tmp, rv);
                break :blk;
            },
            @as(c_int, 369) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                eval_prog(ref_p, q.*.rgt, rv, ix);
                eval_eq(0, &tmp, rv);
                break :blk;
            },
            @as(c_int, '.') => {
                if (!(q.*.lft != null) and (q.*.rgt != null)) {
                    q = q.*.rgt;
                    if (q.*.typ == @as(c_int, '.')) {
                        dot_chain(p, q, rv, ix);
                        break :blk;
                    }
                    __zibra_goto("next");
                }
                do_dot(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, 269) => {
                if (!(has_lock[@bitCast(@as(isize, @intCast(ix)))] != @as(c_int, 269))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lnr, @constCast("puts"), @constCast("has_lock[ix] != PRINT"));
                    tok2txt(q, __stderrp);
                    show_error(__stderrp, q.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                if (has_lock[@bitCast(@as(isize, @intCast(ix)))] != @as(c_int, 360)) {
                    lock_print(ix);
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 269;
                }
                if (format_string(q.*.lft) != 0) {
                    print_format(ref_p, q.*.lft, rv, ix);
                } else {
                    print_args(ref_p, q.*.lft, rv, ix);
                }
                _ = fflush(__stdoutp);
                if (has_lock[@bitCast(@as(isize, @intCast(ix)))] != @as(c_int, 360)) {
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 0;
                    unlock_print(ix);
                }
                break :blk;
            },
            @as(c_int, 260) => {
                {
                    var n: [*c]Var_nm = get_var(ref_p, q, rv, ix);
                    _ = &n;
                    blk_1: {
                        switch (rv.*.rtyp) {
                            @as(Renum, VAL) => {
                                rv.*.val = n.*.v;
                                break :blk_1;
                            },
                            @as(Renum, STR) => {
                                rv.*.s = n.*.s;
                                break :blk_1;
                            },
                            @as(Renum, PTR) => {
                                rv.*.ptr = n.*.pm;
                                break :blk_1;
                            },
                            else => {
                                break :blk_1;
                            },
                        }
                    }
                }
                break :blk;
            },
            @as(c_int, 292), @as(c_int, 291), @as(c_int, 307), @as(c_int, 306), @as(c_int, 300), @as(c_int, 295), @as(c_int, 296), @as(c_int, 297), @as(c_int, 298), @as(c_int, 299), @as(c_int, 283), @as(c_int, 284), @as(c_int, 285), @as(c_int, 286), @as(c_int, 289), @as(c_int, 287), @as(c_int, 288) => {
                get_field(p, q, rv);
                break :blk;
            },
            @as(c_int, 259) => {
                rv.*.rtyp = STR;
                rv.*.s = q.*.s;
                break :blk;
            },
            @as(c_int, 378), @as(c_int, 379) => {
                do_incr_decr(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, '=') => {
                do_assignment(ref_p, q, rv, ix, p);
                p = ref_p.*;
                break :blk;
            },
            @as(c_int, 261), @as(c_int, 262) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("if"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                if (rv.*.val != 0) {
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Then\n");
                    }
                    if ((((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 272))) and (q.*.a != null)) and (q.*.a.*.typ == @as(c_int, 260))) {
                        q.*.a = find_label(q.*.a.*.s);
                    }
                    q = q.*.a;
                    __zibra_goto("next");
                } else if (q.*.b != null) {
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Else\n");
                    }
                    if ((((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 272))) and (q.*.b != null)) and (q.*.b.*.typ == @as(c_int, 260))) {
                        q.*.b = find_label(q.*.b.*.s);
                    }
                    q = q.*.b;
                    __zibra_goto("next");
                } else {
                    rv.*.rtyp = PRCD;
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Up\n");
                    }
                }
                break :blk;
            },
            @as(c_int, 273) => {
                if (!(q.*.a != null)) {
                    rv.*.rtyp = PRCD;
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Up (break/return)\n");
                    }
                }
                break :blk;
            },
            @as(c_int, ';'), @as(c_int, 274), @as(c_int, 263), @as(c_int, 271), @as(c_int, 272) => {
                break :blk;
            },
            @as(c_int, 339), @as(c_int, 340) => {
                if ((((q.*.lft != null) and (q.*.rgt != null)) and (q.*.rgt.*.lft != null)) and (q.*.rgt.*.rgt != null)) {
                    var f: [*c]Prim = undefined;
                    _ = &f;
                    var u: [*c]Prim = undefined;
                    _ = &u;
                    f = handle_arg(ref_p, q.*.rgt.*.lft, rv, ix);
                    u = handle_arg(ref_p, q.*.rgt.*.rgt, rv, ix);
                    if ((f != null) and (u != null)) {
                        var tmp_nm: [*c]u8 = @constCast("unknown");
                        _ = &tmp_nm;
                        if (q.*.lft.*.typ == @as(c_int, 259)) {
                            tmp_nm = q.*.lft.*.s;
                        } else if (q.*.lft.*.typ == @as(c_int, 260)) {
                            tmp_nm = q.*.lft.*.s;
                            if (!(is_pset(q.*.lft.*.s) != 0)) {
                                var n: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                                _ = &n;
                                if (rv.*.rtyp == @as(Renum, STR)) {
                                    tmp_nm = n.*.s;
                                }
                            }
                        } else {
                            __zibra_goto("error_case");
                        }
                        if (verbose != 0) {
                            _ = printf("%s_pattern to set '%s' from %s:%d upto %s:%d\n", if (q.*.typ == @as(c_int, 339)) @constCast("add") else @constCast("del"), tmp_nm, f.*.fnm, f.*.lnr, u.*.fnm, u.*.lnr);
                        }
                        if (q.*.typ == @as(c_int, 339)) {
                            add_pattern(tmp_nm, null, f, u, ix);
                        } else {
                            del_pattern(tmp_nm, f, u, ix);
                        }
                        break :blk;
                    }
                }
                __zibra_label("error_case");
                show_error(__stderrp, q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 342) => {
                name_to_set(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 338) => {
                if (q.*.lft.*.typ == @as(c_int, 260)) {
                    if (get_cumulative(ref_p, q, rv, 1, ix) == @as(c_int, 0)) {
                        break :blk;
                    }
                }
                _ = fprintf(__stderrp, "error: hash arg %s is not an array of strings\n", q.*.lft.*.s);
                show_error(__stderrp, q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 337) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp == @as(Renum, STR)) {
                    var h1: ulong = hash3(rv.*.s);
                    _ = &h1;
                    rv.*.val = @floatFromInt(h1);
                    rv.*.rtyp = VAL;
                    break :blk;
                }
                if (q.*.lft.*.typ == @as(c_int, 260)) {
                    var n: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                    _ = &n;
                    if (rv.*.rtyp == @as(Renum, STR)) {
                        var h1: ulong = hash3(n.*.s);
                        _ = &h1;
                        rv.*.val = @floatFromInt(h1);
                        rv.*.rtyp = VAL;
                        break :blk;
                    }
                    if (get_cumulative(ref_p, q, rv, 0, ix) == @as(c_int, 0)) {
                        break :blk;
                    }
                }
                _ = fprintf(__stderrp, "error: hash arg %s does not evaluate to a string'\n", q.*.lft.*.s);
                show_error(__stderrp, q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 341) => {
                rv.*.rtyp = VAL;
                if (q.*.lft.*.typ == @as(c_int, 259)) {
                    rv.*.val = @floatFromInt(setexists(q.*.lft.*.s));
                } else if (q.*.lft.*.typ == @as(c_int, 260)) {
                    rv.*.val = @floatFromInt(setexists(q.*.lft.*.s));
                    if (rv.*.val == @as(f32, @floatFromInt(@as(c_int, 0)))) {
                        var n: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                        _ = &n;
                        if (rv.*.rtyp == @as(Renum, STR)) {
                            rv.*.val = @floatFromInt(setexists(n.*.s));
                        } else {
                            rv.*.val = @floatFromInt(@as(c_int, 0));
                        }
                        rv.*.rtyp = VAL;
                    }
                } else {
                    _ = fprintf(__stderrp, "error: arg is not a var, name, or string'\n");
                    show_error(__stderrp, q.*.lnr);
                    unwind_stack(ix);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    rv.*.rtyp = STP;
                }
                break :blk;
            },
            @as(c_int, 325) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__stderrp, "(%d) ", ix);
                    }
                    _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("assert"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __stderrp);
                    show_error(__stderrp, q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                if (rv.*.val == @as(f32, @floatFromInt(@as(c_int, 0)))) {
                    _ = fprintf(__stderrp, "%s:%d: assertion violated at: ", p.*.fnm, p.*.lnr);
                    var z: [*c]Prim = p;
                    _ = &z;
                    while ((z.*.prv != null) and (z.*.lnr == z.*.prv.*.lnr)) {
                        z = z.*.prv;
                    }
                    while (z != null) {
                        _ = fprintf(__stderrp, "%s", z.*.txt);
                        z = z.*.nxt;
                        if (!(z != null) or (z.*.lnr != p.*.lnr)) {
                            break;
                        }
                    }
                    _ = fprintf(__stderrp, "\n");
                    if (false) {
                        _ = fprintf(__stderrp, "%d: [seq %d ln %d] EVAL_PROG typ %3d ", ix, p.*.seq, p.*.lnr, q.*.typ);
                    }
                    show_error(__stderrp, q.*.lnr);
                    unwind_stack(ix);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    rv.*.rtyp = STP;
                    break :blk;
                }
                break :blk;
            },
            @as(c_int, 336), @as(c_int, 335) => {
                {
                    var from_nr: c_int = undefined;
                    _ = &from_nr;
                    var upto_nr: c_int = undefined;
                    _ = &upto_nr;
                    var from_fnm: [*c]u8 = undefined;
                    _ = &from_fnm;
                    if (!((((q.*.lft != null) and (q.*.lft.*.lft != null)) and (q.*.lft.*.rgt != null)) and (q.*.rgt != null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lnr, @constCast("src_ln0"), @constCast("q->lft && q->lft->lft && q->lft->rgt && q->rgt"));
                        tok2txt(q, __stderrp);
                        show_error(__stderrp, q.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("src_ln3"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    upto_nr = @intFromFloat(rv.*.val);
                    eval_prog(ref_p, q.*.lft.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.rgt.*.lnr, @constCast("src_ln2"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.lft.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.lft.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    from_nr = @intFromFloat(rv.*.val);
                    if (!(from_nr <= upto_nr)) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.rgt.*.lnr, @constCast("src_ln2"), @constCast("from_nr <= upto_nr"));
                        tok2txt(q.*.lft.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.lft.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    eval_prog(ref_p, q.*.lft.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("src_ln1"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.lft.*.lft, __stderrp);
                        show_error(__stderrp, q.*.lft.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    from_fnm = rv.*.s;
                    if (q.*.typ == @as(c_int, 336)) {
                        show_line(__stdoutp, from_fnm, -@as(c_int, 1), from_nr, upto_nr, 0);
                    } else {
                        unnumbered += 1;
                        show_line(__stdoutp, from_fnm, -@as(c_int, 1), from_nr, upto_nr, 0);
                        unnumbered -= 1;
                    }
                }
                break :blk;
            },
            @as(c_int, 326) => {
                rv.*.val = @floatFromInt(no_display);
                break :blk;
            },
            @as(c_int, 329) => {
                rv.*.val = @floatFromInt(sep[@bitCast(@as(isize, @intCast(ix)))].Verbose);
                break :blk;
            },
            @as(c_int, ',') => {
                rv.*.rtyp = STR;
                rv.*.s = derive_string(ref_p, q, ix, null);
                break :blk;
            },
            @as(c_int, 276) => {
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = PRCD;
                break :blk;
            },
            @as(c_int, 275) => {
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 265) => {
                if (__builtin.expect(@as(c_long, @intFromBool(!(@as(c_int, 0) != 0))), @as(c_long, 0)) != 0) {
                    __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 5388, "0");
                } else _ = @as(c_int, 0);
                break :blk;
            },
            @as(c_int, 281) => {
                break :blk;
            },
            @as(c_int, 282) => {
                if (!(q.*.f != null)) {
                    find_fct(q, ix);
                }
                if (!(q.*.f != null) or !(q.*.a != null)) {
                    rv.*.rtyp = STP;
                } else {
                    cpush(ref_p, q.*.f.*.nm.*.s, q.*.f.*.formal, q.*.rgt, q.*.c, ix);
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].T_stop != @as(c_int, 0)) {
                        rv.*.rtyp = STP;
                    } else {
                        q = q.*.a;
                        __zibra_goto("next");
                    }
                }
                q = null;
                break :blk;
            },
            @as(c_int, 302) => {
                if (q.*.lft != null) {
                    eval_prog(ref_p, q.*.lft, rv, ix);
                } else {
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(@as(c_int, 0));
                }
                q.*.a = cpop(null, ix);
                break :blk;
            },
            @as(c_int, 301) => {
                rm_aname_el(ref_p, q, ix);
                break :blk;
            },
            @as(c_int, 323) => {
                do_lock(ix, 6);
                break :blk;
            },
            @as(c_int, 324) => {
                do_unlock(ix, 6);
                break :blk;
            },
            @as(c_int, 322) => {
                {
                    var zz: Lextok = undefined;
                    _ = &zz;
                    var yy: Lextok = undefined;
                    _ = &yy;
                    if (q.*.lft != null) {
                        eval_prog(ref_p, q.*.lft, rv, ix);
                        if (!(rv.*.rtyp == @as(Renum, VAL))) {
                            if (Ncore > @as(c_int, 1)) {
                                _ = fprintf(__stderrp, "(%d) ", ix);
                            }
                            _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("a_unify"), @constCast("rv->rtyp == VAL"));
                            tok2txt(q.*.lft, __stderrp);
                            show_error(__stderrp, q.*.lft.*.lnr);
                            rv.*.rtyp = STP;
                            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                            return;
                        }
                    } else {
                        rv.*.rtyp = VAL;
                        rv.*.val = @floatFromInt(@as(c_int, 0));
                    }
                    zz.lft = &yy;
                    zz.rgt = q.*.rgt;
                    yy.val = @intFromFloat(rv.*.val);
                    yy.typ = 258;
                    array_unify(&zz, ix);
                }
                break :blk;
            },
            @as(c_int, 308) => {
                rv.*.ptr = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 141)));
                rv.*.ptr.*.seq = 0;
                rv.*.ptr.*.txt = blk_1: {
                    const tmp_2 = blk_2: {
                        const tmp_3 = @constCast("");
                        rv.*.ptr.*.fnm = tmp_3;
                        break :blk_2 tmp_3;
                    };
                    rv.*.ptr.*.typ = tmp_2;
                    break :blk_1 tmp_2;
                };
                rv.*.ptr.*.len = 0;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 355) => {
                {
                    var n: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &n;
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__stderrp, "(%d) ", ix);
                        }
                        _ = fprintf(__stderrp, "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("disambiguate"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.rgt, __stderrp);
                        show_error(__stderrp, q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.s = disambiguate(n.*.s, ix);
                }
                break :blk;
            },
            @as(c_int, 347) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = top(q.*.lft.*.s, ix);
                break :blk;
            },
            @as(c_int, 348) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = bot(q.*.lft.*.s, ix);
                break :blk;
            },
            @as(c_int, 349) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = obtain_el(ix);
                break :blk;
            },
            @as(c_int, 350) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                release_el(rv.*.ptr, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 345) => {
                pop_top(q.*.lft.*.s, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 346) => {
                pop_bot(q.*.lft.*.s, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 351) => {
                unlist(q.*.lft.*.s, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 352) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(llength(q.*.lft.*.s, ix));
                break :blk;
            },
            @as(c_int, 343) => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                add_top(q.*.lft.*.s, rv.*.ptr, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 344) => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                add_bot(q.*.lft.*.s, rv.*.ptr, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 353) => {
                break :blk;
            },
            else => {
                _ = printf("line %d: cannot happen: %d (%s) ", q.*.lnr, q.*.typ, q.*.s);
                tok2txt(q, __stdoutp);
                rv.*.rtyp = STP;
                break :blk;
            },
        }
    }
    if (((rv.*.rtyp == @as(Renum, STP)) or (rv.*.rtyp == @as(Renum, PRCD))) or !(q != null)) {
        q = null;
    } else {
        blk: {
            switch (q.*.typ) {
                @as(c_int, ';'), @as(c_int, '='), @as(c_int, 339), @as(c_int, 340), @as(c_int, 325), @as(c_int, 378), @as(c_int, 379), @as(c_int, 357), @as(c_int, 358), @as(c_int, 359), @as(c_int, 360), @as(c_int, 361), @as(c_int, 362), @as(c_int, 269), @as(c_int, 273), @as(c_int, 274), @as(c_int, 353), @as(c_int, 354), @as(c_int, 272), @as(c_int, 271), @as(c_int, 263), @as(c_int, 301), @as(c_int, 281), @as(c_int, 302), @as(c_int, 322), @as(c_int, 323), @as(c_int, 324), @as(c_int, 330), @as(c_int, 332), @as(c_int, 334), @as(c_int, 335), @as(c_int, 336), @as(c_int, 347), @as(c_int, 348), @as(c_int, 343), @as(c_int, 344), @as(c_int, 345), @as(c_int, 346), @as(c_int, 349), @as(c_int, 350), @as(c_int, 351), @as(c_int, 352), @as(c_int, 333) => {
                    q = q.*.a;
                    break :blk;
                },
                @as(c_int, 282) => {
                    break :blk;
                },
                else => {
                    q = null;
                    break :blk;
                },
            }
        }
    }
    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
        doindent();
        _ = printf("--end eval_prog rv: '");
        what_type(__stdoutp, rv.*.rtyp);
        _ = printf("' val %f --> str: %s\n", rv.*.val, if (rv.*.rtyp == @as(Renum, STR)) rv.*.s else @constCast(""));
    }
    __zibra_goto("next");
}
pub fn check_var(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]Var_nm {
    var s = arg_s;
    _ = &s;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "check_var".*;
    };
    _ = &static_local___func__;
    const static_local_dummy = struct {
        var dummy: Var_nm = @import("std").mem.zeroes(Var_nm);
    };
    _ = &static_local_dummy;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var g: [*c]Var_nm = &static_local_dummy.dummy;
    _ = &g;
    var h2: ulong = hash2(s);
    _ = &h2;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 5623, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    {
        n = v_names[@bitCast(@as(isize, @intCast(ix)))];
        while (n != null) : (n = n.*.nxt) {
            if (n.*.h2 > h2) {
                break;
            }
            if ((n.*.h2 == h2) and (strcmp(n.*.nm, s) == @as(c_int, 0))) {
                if (n.*.cdepth == Cdepth[@bitCast(@as(isize, @intCast(ix)))]) {
                    return n;
                }
                if (n.*.cdepth == @as(c_int, 0)) {
                    g = n;
                }
            }
        }
    }
    return g;
}
pub fn mk_var(arg_s: [*c]const u8, t: c_int, ix: c_int) callconv(.c) [*c]Var_nm {
    var s = arg_s;
    _ = &s;
    _ = &t;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "mk_var".*;
    };
    _ = &static_local___func__;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var g: [*c]Var_nm = null;
    _ = &g;
    var lastn: [*c]Var_nm = null;
    _ = &lastn;
    var h2: ulong = hash2(s);
    _ = &h2;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 5646, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    {
        n = v_names[@bitCast(@as(isize, @intCast(ix)))];
        while (n != null) : ({
            lastn = n;
            n = n.*.nxt;
        }) {
            if (n.*.h2 > h2) {
                break;
            }
            if ((n.*.h2 == h2) and (strcmp(n.*.nm, s) == @as(c_int, 0))) {
                if (n.*.cdepth == Cdepth[@bitCast(@as(isize, @intCast(ix)))]) {
                    return n;
                }
                if (n.*.cdepth == @as(c_int, 0)) {
                    g = n;
                }
            }
        }
    }
    if (g != null) {
        return g;
    }
    if (v_free[@bitCast(@as(isize, @intCast(ix)))] != null) {
        n = v_free[@bitCast(@as(isize, @intCast(ix)))];
        n.*.rtyp = @intFromFloat(blk: {
            const tmp = @as(f32, @floatFromInt(@as(c_int, 0)));
            n.*.v = tmp;
            break :blk tmp;
        });
        v_free[@bitCast(@as(isize, @intCast(ix)))] = v_free[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
        if (!(n.*.pm != null) or (n.*.pm.*.seq != -@as(c_int, 7))) {
            n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 142)));
        }
    } else {
        n = @ptrCast(@alignCast(hmalloc(@sizeOf(Var_nm), ix, 143)));
        n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 143)));
    }
    n.*.pm.*.fnm = blk: {
        const tmp = blk_1: {
            const tmp_2 = @constCast("");
            n.*.pm.*.typ = tmp_2;
            break :blk_1 tmp_2;
        };
        n.*.pm.*.txt = tmp;
        break :blk tmp;
    };
    n.*.pm.*.len = 0;
    n.*.pm.*.seq = -@as(c_int, 7);
    n.*.nm = s;
    n.*.h2 = h2;
    n.*.rtyp = @bitCast(t);
    n.*.s = @constCast("");
    n.*.cdepth = Cdepth[@bitCast(@as(isize, @intCast(ix)))];
    if (lastn != null) {
        n.*.nxt = lastn.*.nxt;
        lastn.*.nxt = n;
    } else {
        n.*.nxt = v_names[@bitCast(@as(isize, @intCast(ix)))];
        v_names[@bitCast(@as(isize, @intCast(ix)))] = n;
    }
    return n;
}
pub export fn rm_var(arg_s: [*c]const u8, arg_one: c_int, ix: c_int) void {
    var s = arg_s;
    _ = &s;
    var one = arg_one;
    _ = &one;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "rm_var".*;
    };
    _ = &static_local___func__;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var nxt: [*c]Var_nm = undefined;
    _ = &nxt;
    var lst: [*c]Var_nm = null;
    _ = &lst;
    var h2: ulong = hash2(s);
    _ = &h2;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 5704, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    {
        n = v_names[@bitCast(@as(isize, @intCast(ix)))];
        while (n != null) : (n = nxt) {
            nxt = n.*.nxt;
            if ((one != 0) and (n.*.h2 > h2)) {
                break;
            }
            if (((((one != 0) and (n.*.h2 == h2)) and (strcmp(n.*.nm, s) == @as(c_int, 0))) and (n.*.cdepth == Cdepth[@bitCast(@as(isize, @intCast(ix)))])) or (!(one != 0) and (n.*.cdepth > Cdepth[@bitCast(@as(isize, @intCast(ix)))]))) {
                if (lst != null) {
                    lst.*.nxt = nxt;
                } else {
                    v_names[@bitCast(@as(isize, @intCast(ix)))] = nxt;
                }
                n.*.nxt = v_free[@bitCast(@as(isize, @intCast(ix)))];
                v_free[@bitCast(@as(isize, @intCast(ix)))] = n;
            } else {
                lst = n;
            }
        }
    }
}
pub fn ini_vars() callconv(.c) void {
    const static_local_vmax = struct {
        var vmax: c_int = 0;
    };
    _ = &static_local_vmax;
    const static_local_nmax = struct {
        var nmax: c_int = 0;
    };
    _ = &static_local_nmax;
    var i: c_int = undefined;
    _ = &i;
    if (Ncore > static_local_vmax.vmax) {
        static_local_vmax.vmax = Ncore;
        v_names = null;
        cstack = null;
        Cdepth = null;
        t_stop = null;
    }
    if (!(v_names != null)) {
        v_names = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Var_nm), 84)));
        v_free = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Var_nm), 84)));
    }
    if (!(cstack != null)) {
        cstack = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Cstack), 84)));
        c_free = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Cstack), 84)));
    }
    if (!(Cdepth != null)) {
        Cdepth = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf(c_int), 84)));
    }
    if (!(has_lock != null)) {
        has_lock = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf(c_int), 84)));
    }
    if (!(t_stop != null)) {
        t_stop = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf(c_int), 84)));
    }
    if (!(sep != null) or (static_local_nmax.nmax < (Ncore + @as(c_int, 1)))) {
        static_local_nmax.nmax = Ncore + @as(c_int, 1);
        my_tree = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Lextok), 84)));
        sep = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf(Separate), 84)));
        {
            i = 0;
            while (i < (Ncore + @as(c_int, 1))) : (i += 1) {
                sep[@bitCast(@as(isize, @intCast(i)))].Nest = nest;
                sep[@bitCast(@as(isize, @intCast(i)))].T_stop = t_stop[@bitCast(@as(isize, @intCast(i)))];
            }
        }
    }
    {
        i = 0;
        while (i < (Ncore + @as(c_int, 1))) : (i += 1) {
            sep[@bitCast(@as(isize, @intCast(i)))].Verbose = verbose;
            sep[@bitCast(@as(isize, @intCast(i)))].P_debug = p_debug;
        }
    }
    ini_arrays();
    ini_lists();
}
pub fn mk_varpool() callconv(.c) void {
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    var k: c_int = undefined;
    _ = &k;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            k = v_cnt;
            {
                n = v_free[@bitCast(@as(isize, @intCast(i)))];
                while (n != null) : (n = n.*.nxt) {
                    k -= 1;
                }
            }
            while ((blk: {
                const ref = &k;
                const tmp = ref.*;
                ref.* -= 1;
                break :blk tmp;
            }) >= @as(c_int, 0)) {
                n = @ptrCast(@alignCast(emalloc(@sizeOf(Var_nm), 85)));
                n.*.pm = &none;
                none.seq = -@as(c_int, 9);
                n.*.nxt = v_free[@bitCast(@as(isize, @intCast(i)))];
                v_free[@bitCast(@as(isize, @intCast(i)))] = n;
            }
            prepopulate(a_cnt, i);
        }
    }
}
pub fn ini_blocks() callconv(.c) void {
    var b: [*c]Block = undefined;
    _ = &b;
    var have_blocks: c_int = undefined;
    _ = &have_blocks;
    var i: c_int = undefined;
    _ = &i;
    const static_local_maxb = struct {
        var maxb: c_int = 0;
    };
    _ = &static_local_maxb;
    if (!(block != null) or (Ncore > static_local_maxb.maxb)) {
        block = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Block), 86)));
        b_free = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Block), 86)));
        if (Ncore > static_local_maxb.maxb) {
            static_local_maxb.maxb = Ncore;
        }
    } else {
        {
            i = 0;
            while (i < Ncore) : (i += 1) {
                while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                    const tmp = pop_context(i, 5);
                    b = tmp;
                    break :blk tmp;
                }))) != @as(?*anyopaque, null)) {
                    bfree(b, i);
                    _ = printf("recover block %d\n", i);
                }
            }
        }
    }
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            have_blocks = 0;
            {
                b = b_free[@bitCast(@as(isize, @intCast(i)))];
                while (b != null) : (b = b.*.nxt) {
                    have_blocks += 1;
                }
            }
            while ((blk: {
                const ref = &have_blocks;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }) < (n_blocks + @as(c_int, 2))) {
                b = @ptrCast(@alignCast(emalloc(@sizeOf(Block), 87)));
                bfree(b, i);
            }
        }
    }
}
pub fn dup_tree(arg_p: [*c]Lextok, arg_ix: c_int) callconv(.c) [*c]Lextok {
    var p = arg_p;
    _ = &p;
    var ix = arg_ix;
    _ = &ix;
    var n: [*c]Lextok = undefined;
    _ = &n;
    if (!(p != null)) {
        return null;
    }
    if ((@as(c_int, p.*.visit) & @as(c_int, 32)) != 0) {
        return p;
    }
    {
        const ref = &p.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 32))));
    }
    n = @ptrCast(@alignCast(hmalloc(@sizeOf(Lextok), ix, 88)));
    _ = __memcpy_chk(@ptrCast(@alignCast(n)), @ptrCast(@alignCast(p)), @sizeOf(Lextok), __zibra_object_size(@ptrCast(@alignCast(n)), 0));
    if (p.*.s != null) {
        n.*.s = @ptrCast(@alignCast(hmalloc(strlen(p.*.s) +% @as(usize, 1), ix, 89)));
        _ = __strcpy_chk(n.*.s, p.*.s, __zibra_object_size(@ptrCast(@alignCast(n.*.s)), if (@as(c_int, 2) > @as(c_int, 1)) @as(c_int, 1) else @as(c_int, 0)));
    }
    n.*.a = dup_tree(p.*.a, ix);
    n.*.b = dup_tree(p.*.b, ix);
    n.*.c = dup_tree(p.*.c, ix);
    n.*.core = dup_tree(p.*.core, ix);
    n.*.lft = dup_tree(p.*.lft, ix);
    n.*.rgt = dup_tree(p.*.rgt, ix);
    return n;
}
pub fn clr_marks(arg_p: [*c]Lextok) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    if (!(p != null) or (@as(c_int, p.*.visit) == @as(c_int, 0))) {
        return;
    }
    p.*.visit = 0;
    clr_marks(p.*.a);
    clr_marks(p.*.b);
    clr_marks(p.*.c);
    clr_marks(p.*.core);
    clr_marks(p.*.lft);
    clr_marks(p.*.rgt);
}
pub export fn exec_prog(arg_q: [*c][*c]Prim, arg_ix: c_int) c_int {
    var q = arg_q;
    _ = &q;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "exec_prog".*;
    };
    _ = &static_local___func__;
    var rv: Rtype = undefined;
    _ = &rv;
    if (__builtin.expect(@as(c_long, @intFromBool(!((ix >= @as(c_int, 0)) and (ix < Ncore)))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 5889, "ix >= 0 && ix < Ncore");
    } else _ = @as(c_int, 0);
    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop = 0;
    _ = __memset_chk(@ptrCast(@alignCast(&rv)), 0, @sizeOf(Rtype), __zibra_object_size(@ptrCast(@alignCast(&rv)), 0));
    if ((showprog == @as(c_int, 1)) and (ix == @as(c_int, 0))) {
        var fd: [*c]FILE = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
        _ = &fd;
        if (!(fd != null)) {
            _ = fprintf(__stderrp, "cannot create '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        } else {
            _ = fprintf(fd, "digraph prog {\n");
            _ = fprintf(fd, "node [margin=0 fontsize=8];\n");
            _ = fprintf(fd, "start [shape=plaintext];\n");
            _ = fprintf(fd, "start -> N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(p_tree))));
            clr_marks(p_tree);
            dump_graph(fd, p_tree, @constCast("U"));
            _ = fprintf(fd, "}\n");
            _ = fclose(fd);
            if (!(json_format != 0)) {
                _ = printf("wrote '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
            }
            if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {
                perror(@ptrCast(@alignCast(&ShowDot)));
            }
            exit(0);
        }
    }
    if (__builtin.expect(@as(c_long, @intFromBool(!((@as(?*anyopaque, @ptrCast(@alignCast(my_tree))) != @as(?*anyopaque, null)) and (@as(?*anyopaque, @ptrCast(@alignCast(my_tree[@bitCast(@as(isize, @intCast(ix)))]))) != @as(?*anyopaque, null))))), @as(c_long, 0)) != 0) {
        __assert_rtn(@ptrCast(@alignCast(&static_local___func__.__func__)), "cobra_prog.y", 5925, "my_tree != NULL && my_tree[ix] != NULL");
    } else _ = @as(c_int, 0);
    eval_prog(q, my_tree[@bitCast(@as(isize, @intCast(ix)))], &rv, ix);
    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
        _ = printf("===%d\n", rv.rtyp);
    }
    blk: {
        switch (rv.rtyp) {
            @as(Renum, STP) => {
                return -@as(c_int, 1);
            },
            @as(Renum, PRCD) => {
                return -@as(c_int, 2);
            },
            else => {
                break :blk;
            },
        }
    }
    return @intFromFloat(rv.val);
}
pub fn streamable(arg_t: [*c]Lextok) callconv(.c) c_int {
    var t = arg_t;
    _ = &t;
    if ((!(stream_override != 0) and (t != null)) and !((@as(c_int, t.*.visit) & @as(c_int, 4)) != 0)) {
        {
            const ref = &t.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 4))));
        }
        {
            switch (t.*.typ) {
                @as(c_int, 299), @as(c_int, 300), @as(c_int, 316) => {
                    _ = fprintf(__stderrp, "script contains .jmp or .prv and is therefore not streamable:\n");
                    show_error(__stderrp, t.*.lnr);
                    return 0;
                },
                @as(c_int, 282) => {
                    if (!(streamable(t.*.c) != 0)) {
                        return 0;
                    }
                    if (!(streamable(t.*.lft) != 0) or !(streamable(t.*.rgt) != 0)) {
                        return 0;
                    }
                },
                else => {
                    if (!(streamable(t.*.lft) != 0) or !(streamable(t.*.rgt) != 0)) {
                        return 0;
                    }
                },
            }
        }
    }
    return 1;
}
pub export fn prep_prog(arg_nfd: [*c]FILE) c_int {
    var nfd = arg_nfd;
    _ = &nfd;
    const static_local_uniq = struct {
        var uniq: c_int = 0;
    };
    _ = &static_local_uniq;
    var ix: c_int = undefined;
    _ = &ix;
    pfd = nfd;
    n_blocks = 1;
    p_lnr = 1;
    v_cnt = 0;
    ini_vars();
    sep[@as(c_int, 0)].T_stop = 0;
    if (!(xxparse() != 0) or (sep[@as(c_int, 0)].T_stop != 0)) {
        _ = fprintf(__stderrp, "[%d]\n", sep[@as(c_int, 0)].T_stop);
        show_error(__stderrp, p_lnr);
        return 0;
    }
    mk_varpool();
    none.fnm = blk: {
        const tmp = blk_1: {
            const tmp_2 = @constCast("");
            none.txt = tmp_2;
            break :blk_1 tmp_2;
        };
        none.typ = tmp;
        break :blk tmp;
    };
    ini_blocks();
    if (!(showprog != 0) and ((preserve != 0) or (p_debug == @as(c_int, 3)))) {
        var x: [*c]FILE = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
        _ = &x;
        if (!(x != null)) {
            _ = printf("cannot create '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        } else {
            _ = fprintf(x, "digraph X%d {\n", blk: {
                const ref = &static_local_uniq.uniq;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            });
            draw_ast(p_tree, x);
            _ = fprintf(x, "}\n");
            _ = fclose(x);
            if (preserve != 0) {
                _ = printf("wrote: %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
            }
            if ((p_debug == @as(c_int, 3)) and (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0))) {
                perror(@ptrCast(@alignCast(&ShowDot)));
            }
            _ = sleep(1);
        }
    }
    p_tree = fix_while(p_tree);
    mk_fsm(p_tree, 0);
    opt_fsm(p_tree);
    my_tree[@as(c_int, 0)] = p_tree;
    {
        ix = 1;
        while (ix < Ncore) : (ix += 1) {
            my_tree[@bitCast(@as(isize, @intCast(ix)))] = dup_tree(p_tree, ix);
            clr_marks(p_tree);
        }
    }
    if ((stream == @as(c_int, 1)) and !(streamable(p_tree) != 0)) {
        return 0;
    }
    if (!(showprog != 0) and ((preserve != 0) or (p_debug == @as(c_int, 4)))) {
        var x: [*c]FILE = fopen(@ptrCast(@alignCast(&FsmDot)), "a");
        _ = &x;
        if (!(x != null)) {
            _ = printf("cannot create '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&FsmDot))));
        } else {
            _ = fprintf(x, "digraph X%d {\n", blk: {
                const ref = &static_local_uniq.uniq;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            });
            draw_fsm(p_tree, x);
            _ = fprintf(x, "}\n");
            _ = fclose(x);
            if (preserve != 0) {
                _ = printf("wrote: %s\n", @as([*c]u8, @ptrCast(@alignCast(&FsmDot))));
            }
            if ((p_debug == @as(c_int, 4)) and (system(@ptrCast(@alignCast(&ShowFsm))) < @as(c_int, 0))) {
                perror("ShowFsm");
            }
            _ = sleep(1);
            exit(0);
        }
    }
    return 1;
}
pub export fn stop_threads() void {
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            sep[@bitCast(@as(isize, @intCast(i)))].T_stop += 1;
        }
    }
}
pub fn has_stop_cmd(arg_p: [*c]Lextok) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    if (!(p != null) or ((@as(c_int, p.*.visit) & @as(c_int, 128)) != 0)) {
        return 0;
    }
    {
        const ref = &p.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 128))));
    }
    if (p.*.typ == @as(c_int, 275)) {
        return p.*.lnr + @as(c_int, 1);
    }
    return @intFromBool(((((has_stop_cmd(p.*.lft) != 0) or (has_stop_cmd(p.*.rgt) != 0)) or (has_stop_cmd(p.*.a) != 0)) or (has_stop_cmd(p.*.b) != 0)) or (has_stop_cmd(p.*.c) != 0));
}
pub export fn has_stop() c_int {
    return has_stop_cmd(p_tree);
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
pub const __float2 = struct___float2;
pub const __double2 = struct___double2;
pub const exception = struct_exception;
pub const yytokentype = enum_yytokentype;
pub const yyalloc = union_yyalloc;
pub const Keywords = struct_Keywords;
pub const tok_eval = enum_tok_eval;
