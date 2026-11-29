const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __zibra_goto([*c]const u8) void;
pub extern fn __zibra_label([*c]const u8) void;
pub const time_t = c_long;
pub const suseconds_t = c_long;
pub const mode_t = c_uint;
pub const nlink_t = c_ulong;
pub const off_t = c_long;
pub const ino_t = c_ulong;
pub const dev_t = c_ulong;
pub const blksize_t = c_long;
pub const blkcnt_t = c_long;
pub const fsblkcnt_t = c_ulong;
pub const fsfilcnt_t = c_ulong;
pub const timer_t = ?*anyopaque;
pub const clockid_t = c_int;
pub const clock_t = c_long;
pub const pid_t = c_int;
pub const id_t = c_uint;
pub const uid_t = c_uint;
pub const gid_t = c_uint;
pub const key_t = c_int;
pub const useconds_t = c_uint;
pub const struct___pthread = opaque {
    pub const pthread_detach = __root.pthread_detach;
    pub const pthread_join = __root.pthread_join;
    pub const pthread_equal = __root.pthread_equal;
    pub const pthread_cancel = __root.pthread_cancel;
    pub const pthread_getschedparam = __root.pthread_getschedparam;
    pub const pthread_setschedparam = __root.pthread_setschedparam;
    pub const pthread_setschedprio = __root.pthread_setschedprio;
    pub const pthread_getcpuclockid = __root.pthread_getcpuclockid;
    pub const detach = __root.pthread_detach;
    pub const join = __root.pthread_join;
    pub const equal = __root.pthread_equal;
    pub const cancel = __root.pthread_cancel;
    pub const getschedparam = __root.pthread_getschedparam;
    pub const setschedparam = __root.pthread_setschedparam;
    pub const setschedprio = __root.pthread_setschedprio;
    pub const getcpuclockid = __root.pthread_getcpuclockid;
};
pub const pthread_t = ?*struct___pthread;
pub const pthread_once_t = c_int;
pub const pthread_key_t = c_uint;
pub const pthread_spinlock_t = c_int;
pub const pthread_mutexattr_t = extern struct {
    __attr: c_uint,
    pub const pthread_mutexattr_destroy = __root.pthread_mutexattr_destroy;
    pub const pthread_mutexattr_getprioceiling = __root.pthread_mutexattr_getprioceiling;
    pub const pthread_mutexattr_getprotocol = __root.pthread_mutexattr_getprotocol;
    pub const pthread_mutexattr_getpshared = __root.pthread_mutexattr_getpshared;
    pub const pthread_mutexattr_getrobust = __root.pthread_mutexattr_getrobust;
    pub const pthread_mutexattr_gettype = __root.pthread_mutexattr_gettype;
    pub const pthread_mutexattr_init = __root.pthread_mutexattr_init;
    pub const pthread_mutexattr_setprioceiling = __root.pthread_mutexattr_setprioceiling;
    pub const pthread_mutexattr_setprotocol = __root.pthread_mutexattr_setprotocol;
    pub const pthread_mutexattr_setpshared = __root.pthread_mutexattr_setpshared;
    pub const pthread_mutexattr_setrobust = __root.pthread_mutexattr_setrobust;
    pub const pthread_mutexattr_settype = __root.pthread_mutexattr_settype;
    pub const destroy = __root.pthread_mutexattr_destroy;
    pub const getprioceiling = __root.pthread_mutexattr_getprioceiling;
    pub const getprotocol = __root.pthread_mutexattr_getprotocol;
    pub const getpshared = __root.pthread_mutexattr_getpshared;
    pub const getrobust = __root.pthread_mutexattr_getrobust;
    pub const gettype = __root.pthread_mutexattr_gettype;
    pub const init = __root.pthread_mutexattr_init;
    pub const setprioceiling = __root.pthread_mutexattr_setprioceiling;
    pub const setprotocol = __root.pthread_mutexattr_setprotocol;
    pub const setpshared = __root.pthread_mutexattr_setpshared;
    pub const setrobust = __root.pthread_mutexattr_setrobust;
    pub const settype = __root.pthread_mutexattr_settype;
};
pub const pthread_condattr_t = extern struct {
    __attr: c_uint,
    pub const pthread_condattr_init = __root.pthread_condattr_init;
    pub const pthread_condattr_destroy = __root.pthread_condattr_destroy;
    pub const pthread_condattr_setclock = __root.pthread_condattr_setclock;
    pub const pthread_condattr_setpshared = __root.pthread_condattr_setpshared;
    pub const pthread_condattr_getclock = __root.pthread_condattr_getclock;
    pub const pthread_condattr_getpshared = __root.pthread_condattr_getpshared;
    pub const init = __root.pthread_condattr_init;
    pub const destroy = __root.pthread_condattr_destroy;
    pub const setclock = __root.pthread_condattr_setclock;
    pub const setpshared = __root.pthread_condattr_setpshared;
    pub const getclock = __root.pthread_condattr_getclock;
    pub const getpshared = __root.pthread_condattr_getpshared;
};
pub const pthread_barrierattr_t = extern struct {
    __attr: c_uint,
    pub const pthread_barrierattr_destroy = __root.pthread_barrierattr_destroy;
    pub const pthread_barrierattr_getpshared = __root.pthread_barrierattr_getpshared;
    pub const pthread_barrierattr_init = __root.pthread_barrierattr_init;
    pub const pthread_barrierattr_setpshared = __root.pthread_barrierattr_setpshared;
    pub const destroy = __root.pthread_barrierattr_destroy;
    pub const getpshared = __root.pthread_barrierattr_getpshared;
    pub const init = __root.pthread_barrierattr_init;
    pub const setpshared = __root.pthread_barrierattr_setpshared;
};
pub const pthread_rwlockattr_t = extern struct {
    __attr: [2]c_uint,
    pub const pthread_rwlockattr_init = __root.pthread_rwlockattr_init;
    pub const pthread_rwlockattr_destroy = __root.pthread_rwlockattr_destroy;
    pub const pthread_rwlockattr_setpshared = __root.pthread_rwlockattr_setpshared;
    pub const pthread_rwlockattr_getpshared = __root.pthread_rwlockattr_getpshared;
    pub const init = __root.pthread_rwlockattr_init;
    pub const destroy = __root.pthread_rwlockattr_destroy;
    pub const setpshared = __root.pthread_rwlockattr_setpshared;
    pub const getpshared = __root.pthread_rwlockattr_getpshared;
};
const union_unnamed_1 = extern union {
    __i: [14]c_int,
    __vi: [14]c_int,
    __s: [7]c_ulong,
};
pub const pthread_attr_t = extern struct {
    __u: union_unnamed_1,
    pub const pthread_attr_init = __root.pthread_attr_init;
    pub const pthread_attr_destroy = __root.pthread_attr_destroy;
    pub const pthread_attr_getguardsize = __root.pthread_attr_getguardsize;
    pub const pthread_attr_setguardsize = __root.pthread_attr_setguardsize;
    pub const pthread_attr_getstacksize = __root.pthread_attr_getstacksize;
    pub const pthread_attr_setstacksize = __root.pthread_attr_setstacksize;
    pub const pthread_attr_getdetachstate = __root.pthread_attr_getdetachstate;
    pub const pthread_attr_setdetachstate = __root.pthread_attr_setdetachstate;
    pub const pthread_attr_getstack = __root.pthread_attr_getstack;
    pub const pthread_attr_setstack = __root.pthread_attr_setstack;
    pub const pthread_attr_getscope = __root.pthread_attr_getscope;
    pub const pthread_attr_setscope = __root.pthread_attr_setscope;
    pub const pthread_attr_getschedpolicy = __root.pthread_attr_getschedpolicy;
    pub const pthread_attr_setschedpolicy = __root.pthread_attr_setschedpolicy;
    pub const pthread_attr_getschedparam = __root.pthread_attr_getschedparam;
    pub const pthread_attr_setschedparam = __root.pthread_attr_setschedparam;
    pub const pthread_attr_getinheritsched = __root.pthread_attr_getinheritsched;
    pub const pthread_attr_setinheritsched = __root.pthread_attr_setinheritsched;
    pub const init = __root.pthread_attr_init;
    pub const destroy = __root.pthread_attr_destroy;
    pub const getguardsize = __root.pthread_attr_getguardsize;
    pub const setguardsize = __root.pthread_attr_setguardsize;
    pub const getstacksize = __root.pthread_attr_getstacksize;
    pub const setstacksize = __root.pthread_attr_setstacksize;
    pub const getdetachstate = __root.pthread_attr_getdetachstate;
    pub const setdetachstate = __root.pthread_attr_setdetachstate;
    pub const getstack = __root.pthread_attr_getstack;
    pub const setstack = __root.pthread_attr_setstack;
    pub const getscope = __root.pthread_attr_getscope;
    pub const setscope = __root.pthread_attr_setscope;
    pub const getschedpolicy = __root.pthread_attr_getschedpolicy;
    pub const setschedpolicy = __root.pthread_attr_setschedpolicy;
    pub const getschedparam = __root.pthread_attr_getschedparam;
    pub const setschedparam = __root.pthread_attr_setschedparam;
    pub const getinheritsched = __root.pthread_attr_getinheritsched;
    pub const setinheritsched = __root.pthread_attr_setinheritsched;
};
const union_unnamed_2 = extern union {
    __i: [10]c_int,
    __vi: [10]c_int,
    __p: [5]?*volatile anyopaque,
};
pub const pthread_mutex_t = extern struct {
    __u: union_unnamed_2,
    pub const pthread_mutex_init = __root.pthread_mutex_init;
    pub const pthread_mutex_lock = __root.pthread_mutex_lock;
    pub const pthread_mutex_unlock = __root.pthread_mutex_unlock;
    pub const pthread_mutex_trylock = __root.pthread_mutex_trylock;
    pub const pthread_mutex_timedlock = __root.pthread_mutex_timedlock;
    pub const pthread_mutex_destroy = __root.pthread_mutex_destroy;
    pub const pthread_mutex_consistent = __root.pthread_mutex_consistent;
    pub const pthread_mutex_getprioceiling = __root.pthread_mutex_getprioceiling;
    pub const pthread_mutex_setprioceiling = __root.pthread_mutex_setprioceiling;
    pub const init = __root.pthread_mutex_init;
    pub const lock = __root.pthread_mutex_lock;
    pub const unlock = __root.pthread_mutex_unlock;
    pub const trylock = __root.pthread_mutex_trylock;
    pub const timedlock = __root.pthread_mutex_timedlock;
    pub const destroy = __root.pthread_mutex_destroy;
    pub const consistent = __root.pthread_mutex_consistent;
    pub const getprioceiling = __root.pthread_mutex_getprioceiling;
    pub const setprioceiling = __root.pthread_mutex_setprioceiling;
};
const union_unnamed_3 = extern union {
    __i: [12]c_int,
    __vi: [12]c_int,
    __p: [6]?*anyopaque,
};
pub const pthread_cond_t = extern struct {
    __u: union_unnamed_3,
    pub const pthread_cond_init = __root.pthread_cond_init;
    pub const pthread_cond_destroy = __root.pthread_cond_destroy;
    pub const pthread_cond_wait = __root.pthread_cond_wait;
    pub const pthread_cond_timedwait = __root.pthread_cond_timedwait;
    pub const pthread_cond_broadcast = __root.pthread_cond_broadcast;
    pub const pthread_cond_signal = __root.pthread_cond_signal;
    pub const init = __root.pthread_cond_init;
    pub const destroy = __root.pthread_cond_destroy;
    pub const wait = __root.pthread_cond_wait;
    pub const timedwait = __root.pthread_cond_timedwait;
    pub const broadcast = __root.pthread_cond_broadcast;
};
const union_unnamed_4 = extern union {
    __i: [14]c_int,
    __vi: [14]c_int,
    __p: [7]?*anyopaque,
};
pub const pthread_rwlock_t = extern struct {
    __u: union_unnamed_4,
    pub const pthread_rwlock_init = __root.pthread_rwlock_init;
    pub const pthread_rwlock_destroy = __root.pthread_rwlock_destroy;
    pub const pthread_rwlock_rdlock = __root.pthread_rwlock_rdlock;
    pub const pthread_rwlock_tryrdlock = __root.pthread_rwlock_tryrdlock;
    pub const pthread_rwlock_timedrdlock = __root.pthread_rwlock_timedrdlock;
    pub const pthread_rwlock_wrlock = __root.pthread_rwlock_wrlock;
    pub const pthread_rwlock_trywrlock = __root.pthread_rwlock_trywrlock;
    pub const pthread_rwlock_timedwrlock = __root.pthread_rwlock_timedwrlock;
    pub const pthread_rwlock_unlock = __root.pthread_rwlock_unlock;
    pub const init = __root.pthread_rwlock_init;
    pub const destroy = __root.pthread_rwlock_destroy;
    pub const rdlock = __root.pthread_rwlock_rdlock;
    pub const tryrdlock = __root.pthread_rwlock_tryrdlock;
    pub const timedrdlock = __root.pthread_rwlock_timedrdlock;
    pub const wrlock = __root.pthread_rwlock_wrlock;
    pub const trywrlock = __root.pthread_rwlock_trywrlock;
    pub const timedwrlock = __root.pthread_rwlock_timedwrlock;
    pub const unlock = __root.pthread_rwlock_unlock;
};
const union_unnamed_5 = extern union {
    __i: [8]c_int,
    __vi: [8]c_int,
    __p: [4]?*anyopaque,
};
pub const pthread_barrier_t = extern struct {
    __u: union_unnamed_5,
    pub const pthread_barrier_init = __root.pthread_barrier_init;
    pub const pthread_barrier_destroy = __root.pthread_barrier_destroy;
    pub const pthread_barrier_wait = __root.pthread_barrier_wait;
    pub const init = __root.pthread_barrier_init;
    pub const destroy = __root.pthread_barrier_destroy;
    pub const wait = __root.pthread_barrier_wait;
};
// intermediate/src/cobra_prep.c:1:1: warning: struct demoted to opaque type - has bitfield
pub const struct_timespec = opaque {
    pub const timespec_get = __root.timespec_get;
    pub const get = __root.timespec_get;
};
// intermediate/src/cobra_prep.c:52:18: warning: struct demoted to opaque type - has opaque field
pub const struct_stat = opaque {};
pub extern fn stat(noalias [*c]const u8, noalias ?*struct_stat) c_int;
pub extern fn fstat(c_int, ?*struct_stat) c_int;
pub extern fn lstat(noalias [*c]const u8, noalias ?*struct_stat) c_int;
pub extern fn fstatat(c_int, noalias [*c]const u8, noalias ?*struct_stat, c_int) c_int;
pub extern fn chmod([*c]const u8, mode_t) c_int;
pub extern fn fchmod(c_int, mode_t) c_int;
pub extern fn fchmodat(c_int, [*c]const u8, mode_t, c_int) c_int;
pub extern fn umask(mode_t) mode_t;
pub extern fn mkdir([*c]const u8, mode_t) c_int;
pub extern fn mkfifo([*c]const u8, mode_t) c_int;
pub extern fn mkdirat(c_int, [*c]const u8, mode_t) c_int;
pub extern fn mkfifoat(c_int, [*c]const u8, mode_t) c_int;
pub extern fn futimens(c_int, ?*const struct_timespec) c_int;
pub extern fn utimensat(c_int, [*c]const u8, ?*const struct_timespec, c_int) c_int;
pub const struct_flock = extern struct {
    l_type: c_short,
    l_whence: c_short,
    l_start: off_t,
    l_len: off_t,
    l_pid: pid_t,
};
pub extern fn creat([*c]const u8, mode_t) c_int;
pub extern fn fcntl(c_int, c_int, ...) c_int;
pub extern fn open([*c]const u8, c_int, ...) c_int;
pub extern fn openat(c_int, [*c]const u8, c_int, ...) c_int;
pub extern fn posix_fadvise(c_int, off_t, off_t, c_int) c_int;
pub extern fn posix_fallocate(c_int, off_t, off_t) c_int;
pub const struct_dirent = extern struct {
    d_ino: ino_t,
    d_off: off_t,
    d_reclen: c_ushort,
    d_type: u8,
    d_name: [256]u8,
};
pub const struct___dirstream = opaque {
    pub const closedir = __root.closedir;
    pub const readdir = __root.readdir;
    pub const readdir_r = __root.readdir_r;
    pub const rewinddir = __root.rewinddir;
    pub const dirfd = __root.dirfd;
    pub const r = __root.readdir_r;
};
pub const DIR = struct___dirstream;
pub extern fn closedir(?*DIR) c_int;
pub extern fn fdopendir(c_int) ?*DIR;
pub extern fn opendir([*c]const u8) ?*DIR;
pub extern fn readdir(?*DIR) [*c]struct_dirent;
pub extern fn readdir_r(noalias ?*DIR, noalias [*c]struct_dirent, noalias [*c][*c]struct_dirent) c_int;
pub extern fn rewinddir(?*DIR) void;
pub extern fn dirfd(?*DIR) c_int;
pub extern fn alphasort([*c][*c]const struct_dirent, [*c][*c]const struct_dirent) c_int;
pub extern fn scandir([*c]const u8, [*c][*c][*c]struct_dirent, ?*const fn ([*c]const struct_dirent) callconv(.c) c_int, ?*const fn ([*c][*c]const struct_dirent, [*c][*c]const struct_dirent) callconv(.c) c_int) c_int;
pub const struct__IO_FILE = extern struct {
    __x: u8,
    pub const fclose = __root.fclose;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const fflush = __root.fflush;
    pub const clearerr = __root.clearerr;
    pub const fseek = __root.fseek;
    pub const ftell = __root.ftell;
    pub const rewind = __root.rewind;
    pub const fgetpos = __root.fgetpos;
    pub const fsetpos = __root.fsetpos;
    pub const fgetc = __root.fgetc;
    pub const getc = __root.getc;
    pub const fprintf = __root.fprintf;
    pub const vfprintf = __root.vfprintf;
    pub const fscanf = __root.fscanf;
    pub const vfscanf = __root.vfscanf;
    pub const setvbuf = __root.setvbuf;
    pub const setbuf = __root.setbuf;
    pub const show_line = __root.show_line;
};
pub const FILE = struct__IO_FILE;
pub const struct___va_list_tag_6 = extern struct {
    unnamed_0: c_uint,
    unnamed_1: c_uint,
    unnamed_2: ?*anyopaque,
    unnamed_3: ?*anyopaque,
};
pub const __builtin_va_list = [1]struct___va_list_tag_6;
pub const __isoc_va_list = __builtin_va_list;
pub const union__G_fpos64_t = extern union {
    __opaque: [16]u8,
    __lldata: c_longlong,
    __align: f64,
};
pub const fpos_t = union__G_fpos64_t;
pub extern const stdin: [*c]FILE;
pub extern const stdout: [*c]FILE;
pub extern const stderr: [*c]FILE;
pub extern fn fopen(noalias [*c]const u8, noalias [*c]const u8) [*c]FILE;
pub extern fn freopen(noalias [*c]const u8, noalias [*c]const u8, noalias [*c]FILE) [*c]FILE;
pub extern fn fclose([*c]FILE) c_int;
pub extern fn remove([*c]const u8) c_int;
pub extern fn rename([*c]const u8, [*c]const u8) c_int;
pub extern fn feof([*c]FILE) c_int;
pub extern fn ferror([*c]FILE) c_int;
pub extern fn fflush([*c]FILE) c_int;
pub extern fn clearerr([*c]FILE) void;
pub extern fn fseek([*c]FILE, c_long, c_int) c_int;
pub extern fn ftell([*c]FILE) c_long;
pub extern fn rewind([*c]FILE) void;
pub extern fn fgetpos(noalias [*c]FILE, noalias [*c]fpos_t) c_int;
pub extern fn fsetpos([*c]FILE, [*c]const fpos_t) c_int;
pub extern fn fread(noalias ?*anyopaque, usize, usize, noalias [*c]FILE) usize;
pub extern fn fwrite(noalias ?*const anyopaque, usize, usize, noalias [*c]FILE) usize;
pub extern fn fgetc([*c]FILE) c_int;
pub extern fn getc([*c]FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn ungetc(c_int, [*c]FILE) c_int;
pub extern fn fputc(c_int, [*c]FILE) c_int;
pub extern fn putc(c_int, [*c]FILE) c_int;
pub extern fn putchar(c_int) c_int;
pub extern fn fgets(noalias [*c]u8, c_int, noalias [*c]FILE) [*c]u8;
pub extern fn gets([*c]u8) [*c]u8;
pub extern fn fputs(noalias [*c]const u8, noalias [*c]FILE) c_int;
pub extern fn puts([*c]const u8) c_int;
pub extern fn printf(noalias [*c]const u8, ...) c_int;
pub extern fn fprintf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn snprintf(noalias [*c]u8, usize, noalias [*c]const u8, ...) c_int;
pub extern fn vprintf(noalias [*c]const u8, [*c]struct___va_list_tag_6) c_int;
pub extern fn vfprintf(noalias [*c]FILE, noalias [*c]const u8, [*c]struct___va_list_tag_6) c_int;
pub extern fn vsprintf(noalias [*c]u8, noalias [*c]const u8, [*c]struct___va_list_tag_6) c_int;
pub extern fn vsnprintf(noalias [*c]u8, usize, noalias [*c]const u8, [*c]struct___va_list_tag_6) c_int;
pub extern fn scanf(noalias [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias [*c]const u8, noalias [*c]const u8, ...) c_int;
pub extern fn vscanf(noalias [*c]const u8, [*c]struct___va_list_tag_6) c_int;
pub extern fn vfscanf(noalias [*c]FILE, noalias [*c]const u8, [*c]struct___va_list_tag_6) c_int;
pub extern fn vsscanf(noalias [*c]const u8, noalias [*c]const u8, [*c]struct___va_list_tag_6) c_int;
pub extern fn perror([*c]const u8) void;
pub extern fn setvbuf(noalias [*c]FILE, noalias [*c]u8, c_int, usize) c_int;
pub extern fn setbuf(noalias [*c]FILE, noalias [*c]u8) void;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn tmpfile() [*c]FILE;
pub const wchar_t = c_int;
pub extern fn atoi([*c]const u8) c_int;
pub extern fn atol([*c]const u8) c_long;
pub extern fn atoll([*c]const u8) c_longlong;
pub extern fn atof([*c]const u8) f64;
pub extern fn strtof(noalias [*c]const u8, noalias [*c][*c]u8) f32;
pub extern fn strtod(noalias [*c]const u8, noalias [*c][*c]u8) f64;
pub extern fn strtold(noalias [*c]const u8, noalias [*c][*c]u8) c_longdouble;
pub extern fn strtol(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_long;
pub extern fn strtoul(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_ulong;
pub extern fn strtoll(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_longlong;
pub extern fn strtoull(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_ulonglong;
pub extern fn rand() c_int;
pub extern fn srand(c_uint) void;
pub extern fn malloc(usize) ?*anyopaque;
pub extern fn calloc(usize, usize) ?*anyopaque;
pub extern fn realloc(?*anyopaque, usize) ?*anyopaque;
pub extern fn free(?*anyopaque) void;
pub extern fn aligned_alloc(usize, usize) ?*anyopaque;
pub extern fn abort() noreturn;
pub extern fn atexit(?*const fn () callconv(.c) void) c_int;
pub extern fn exit(c_int) noreturn;
pub extern fn _Exit(c_int) noreturn;
pub extern fn at_quick_exit(?*const fn () callconv(.c) void) c_int;
pub extern fn quick_exit(c_int) noreturn;
pub extern fn getenv([*c]const u8) [*c]u8;
pub extern fn system([*c]const u8) c_int;
pub extern fn bsearch(?*const anyopaque, ?*const anyopaque, usize, usize, ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) ?*anyopaque;
pub extern fn qsort(?*anyopaque, usize, usize, ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
pub extern fn abs(c_int) c_int;
pub extern fn labs(c_long) c_long;
pub extern fn llabs(c_longlong) c_longlong;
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
pub extern fn div(c_int, c_int) div_t;
pub extern fn ldiv(c_long, c_long) ldiv_t;
pub extern fn lldiv(c_longlong, c_longlong) lldiv_t;
pub extern fn mblen([*c]const u8, usize) c_int;
pub extern fn mbtowc(noalias [*c]wchar_t, noalias [*c]const u8, usize) c_int;
pub extern fn wctomb([*c]u8, wchar_t) c_int;
pub extern fn mbstowcs(noalias [*c]wchar_t, noalias [*c]const u8, usize) usize;
pub extern fn wcstombs(noalias [*c]u8, noalias [*c]const wchar_t, usize) usize;
pub extern fn __ctype_get_mb_cur_max() usize;
pub const intmax_t = c_long;
pub const uintmax_t = c_ulong;
pub const int_fast8_t = i8;
pub const int_fast64_t = i64;
pub const int_least8_t = i8;
pub const int_least16_t = i16;
pub const int_least32_t = i32;
pub const int_least64_t = i64;
pub const uint_fast8_t = u8;
pub const uint_fast64_t = u64;
pub const uint_least8_t = u8;
pub const uint_least16_t = u16;
pub const uint_least32_t = u32;
pub const uint_least64_t = u64;
pub const int_fast16_t = i32;
pub const int_fast32_t = i32;
pub const uint_fast16_t = u32;
pub const uint_fast32_t = u32;
pub extern fn memcpy(noalias ?*anyopaque, noalias ?*const anyopaque, usize) ?*anyopaque;
pub extern fn memmove(?*anyopaque, ?*const anyopaque, usize) ?*anyopaque;
pub extern fn memset(?*anyopaque, c_int, usize) ?*anyopaque;
pub extern fn memcmp(?*const anyopaque, ?*const anyopaque, usize) c_int;
pub extern fn memchr(?*const anyopaque, c_int, usize) ?*anyopaque;
pub extern fn strcpy(noalias [*c]u8, noalias [*c]const u8) [*c]u8;
pub extern fn strncpy(noalias [*c]u8, noalias [*c]const u8, usize) [*c]u8;
pub extern fn strcat(noalias [*c]u8, noalias [*c]const u8) [*c]u8;
pub extern fn strncat(noalias [*c]u8, noalias [*c]const u8, usize) [*c]u8;
pub extern fn strcmp([*c]const u8, [*c]const u8) c_int;
pub extern fn strncmp([*c]const u8, [*c]const u8, usize) c_int;
pub extern fn strcoll([*c]const u8, [*c]const u8) c_int;
pub extern fn strxfrm(noalias [*c]u8, noalias [*c]const u8, usize) usize;
pub extern fn strchr([*c]const u8, c_int) [*c]u8;
pub extern fn strrchr([*c]const u8, c_int) [*c]u8;
pub extern fn strcspn([*c]const u8, [*c]const u8) usize;
pub extern fn strspn([*c]const u8, [*c]const u8) usize;
pub extern fn strpbrk([*c]const u8, [*c]const u8) [*c]u8;
pub extern fn strstr([*c]const u8, [*c]const u8) [*c]u8;
pub extern fn strtok(noalias [*c]u8, noalias [*c]const u8) [*c]u8;
pub extern fn strlen([*c]const u8) usize;
pub extern fn strerror(c_int) [*c]u8;
pub const sig_atomic_t = c_int;
pub extern fn signal(c_int, ?*const fn (c_int) callconv(.c) void) ?*const fn (c_int) callconv(.c) void;
pub extern fn raise(c_int) c_int;
pub extern fn isalnum(c_int) c_int;
pub extern fn isalpha(c_int) c_int;
pub extern fn isblank(c_int) c_int;
pub extern fn iscntrl(c_int) c_int;
pub extern fn isdigit(c_int) c_int;
pub extern fn isgraph(c_int) c_int;
pub extern fn islower(c_int) c_int;
pub extern fn isprint(c_int) c_int;
pub extern fn ispunct(c_int) c_int;
pub extern fn isspace(c_int) c_int;
pub extern fn isupper(c_int) c_int;
pub extern fn isxdigit(c_int) c_int;
pub extern fn tolower(c_int) c_int;
pub extern fn toupper(c_int) c_int;
pub fn __isspace(arg__c: c_int) callconv(.c) c_int {
    var _c = arg__c;
    _ = &_c;
    return @intFromBool((_c == @as(c_int, ' ')) or ((@as(c_uint, @bitCast(@as(c_int, _c))) -% @as(c_uint, '\t')) < @as(c_uint, 5)));
}
pub extern fn pipe([*c]c_int) c_int;
pub extern fn pipe2([*c]c_int, c_int) c_int;
pub extern fn close(c_int) c_int;
pub extern fn posix_close(c_int, c_int) c_int;
pub extern fn dup(c_int) c_int;
pub extern fn dup2(c_int, c_int) c_int;
pub extern fn dup3(c_int, c_int, c_int) c_int;
pub extern fn lseek(c_int, off_t, c_int) off_t;
pub extern fn fsync(c_int) c_int;
pub extern fn fdatasync(c_int) c_int;
pub extern fn read(c_int, ?*anyopaque, usize) isize;
pub extern fn write(c_int, ?*const anyopaque, usize) isize;
pub extern fn pread(c_int, ?*anyopaque, usize, off_t) isize;
pub extern fn pwrite(c_int, ?*const anyopaque, usize, off_t) isize;
pub extern fn chown([*c]const u8, uid_t, gid_t) c_int;
pub extern fn fchown(c_int, uid_t, gid_t) c_int;
pub extern fn lchown([*c]const u8, uid_t, gid_t) c_int;
pub extern fn fchownat(c_int, [*c]const u8, uid_t, gid_t, c_int) c_int;
pub extern fn link([*c]const u8, [*c]const u8) c_int;
pub extern fn linkat(c_int, [*c]const u8, c_int, [*c]const u8, c_int) c_int;
pub extern fn symlink([*c]const u8, [*c]const u8) c_int;
pub extern fn symlinkat([*c]const u8, c_int, [*c]const u8) c_int;
pub extern fn readlink(noalias [*c]const u8, noalias [*c]u8, usize) isize;
pub extern fn readlinkat(c_int, noalias [*c]const u8, noalias [*c]u8, usize) isize;
pub extern fn unlink([*c]const u8) c_int;
pub extern fn unlinkat(c_int, [*c]const u8, c_int) c_int;
pub extern fn rmdir([*c]const u8) c_int;
pub extern fn truncate([*c]const u8, off_t) c_int;
pub extern fn ftruncate(c_int, off_t) c_int;
pub extern fn access([*c]const u8, c_int) c_int;
pub extern fn faccessat(c_int, [*c]const u8, c_int, c_int) c_int;
pub extern fn chdir([*c]const u8) c_int;
pub extern fn fchdir(c_int) c_int;
pub extern fn getcwd([*c]u8, usize) [*c]u8;
pub extern fn alarm(c_uint) c_uint;
pub extern fn sleep(c_uint) c_uint;
pub extern fn pause() c_int;
pub extern fn fork() pid_t;
pub extern fn _Fork() pid_t;
pub extern fn execve([*c]const u8, [*c]const [*c]u8, [*c]const [*c]u8) c_int;
pub extern fn execv([*c]const u8, [*c]const [*c]u8) c_int;
pub extern fn execle([*c]const u8, [*c]const u8, ...) c_int;
pub extern fn execl([*c]const u8, [*c]const u8, ...) c_int;
pub extern fn execvp([*c]const u8, [*c]const [*c]u8) c_int;
pub extern fn execlp([*c]const u8, [*c]const u8, ...) c_int;
pub extern fn fexecve(c_int, [*c]const [*c]u8, [*c]const [*c]u8) c_int;
pub extern fn _exit(c_int) noreturn;
pub extern fn getpid() pid_t;
pub extern fn getppid() pid_t;
pub extern fn getpgrp() pid_t;
pub extern fn getpgid(pid_t) pid_t;
pub extern fn setpgid(pid_t, pid_t) c_int;
pub extern fn setsid() pid_t;
pub extern fn getsid(pid_t) pid_t;
pub extern fn ttyname(c_int) [*c]u8;
pub extern fn ttyname_r(c_int, [*c]u8, usize) c_int;
pub extern fn isatty(c_int) c_int;
pub extern fn tcgetpgrp(c_int) pid_t;
pub extern fn tcsetpgrp(c_int, pid_t) c_int;
pub extern fn getuid() uid_t;
pub extern fn geteuid() uid_t;
pub extern fn getgid() gid_t;
pub extern fn getegid() gid_t;
pub extern fn getgroups(c_int, [*c]gid_t) c_int;
pub extern fn setuid(uid_t) c_int;
pub extern fn seteuid(uid_t) c_int;
pub extern fn setgid(gid_t) c_int;
pub extern fn setegid(gid_t) c_int;
pub extern fn getlogin() [*c]u8;
pub extern fn getlogin_r([*c]u8, usize) c_int;
pub extern fn gethostname([*c]u8, usize) c_int;
pub extern fn ctermid([*c]u8) [*c]u8;
pub extern fn getopt(c_int, [*c]const [*c]u8, [*c]const u8) c_int;
pub extern var optarg: [*c]u8;
pub extern var optind: c_int;
pub extern var opterr: c_int;
pub extern var optopt: c_int;
pub extern fn pathconf([*c]const u8, c_int) c_long;
pub extern fn fpathconf(c_int, c_int) c_long;
pub extern fn sysconf(c_int) c_long;
pub extern fn confstr(c_int, [*c]u8, usize) usize;
pub extern fn __assert_fail([*c]const u8, [*c]const u8, c_int, [*c]const u8) noreturn;
pub const struct___sigset_t = extern struct {
    __bits: [16]c_ulong,
};
pub const sigset_t = struct___sigset_t;
const struct_unnamed_7 = extern struct {
    __reserved1: time_t,
    __reserved2: c_long,
};
pub const struct_sched_param = extern struct {
    sched_priority: c_int,
    __reserved1: c_int,
    __reserved2: [2]struct_unnamed_7,
    __reserved3: c_int,
};
pub extern fn sched_get_priority_max(c_int) c_int;
pub extern fn sched_get_priority_min(c_int) c_int;
pub extern fn sched_getparam(pid_t, [*c]struct_sched_param) c_int;
pub extern fn sched_getscheduler(pid_t) c_int;
pub extern fn sched_rr_get_interval(pid_t, ?*struct_timespec) c_int;
pub extern fn sched_setparam(pid_t, [*c]const struct_sched_param) c_int;
pub extern fn sched_setscheduler(pid_t, c_int, [*c]const struct_sched_param) c_int;
pub extern fn sched_yield() c_int;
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
    __tm_gmtoff: c_long,
    __tm_zone: [*c]const u8,
    pub const mktime = __root.mktime;
    pub const asctime = __root.asctime;
};
pub extern fn clock() clock_t;
pub extern fn time([*c]time_t) time_t;
pub extern fn difftime(time_t, time_t) f64;
pub extern fn mktime([*c]struct_tm) time_t;
pub extern fn strftime(noalias [*c]u8, usize, noalias [*c]const u8, noalias [*c]const struct_tm) usize;
pub extern fn gmtime([*c]const time_t) [*c]struct_tm;
pub extern fn localtime([*c]const time_t) [*c]struct_tm;
pub extern fn asctime([*c]const struct_tm) [*c]u8;
pub extern fn ctime([*c]const time_t) [*c]u8;
pub extern fn timespec_get(?*struct_timespec, c_int) c_int;
pub extern fn pthread_create(noalias [*c]pthread_t, noalias [*c]const pthread_attr_t, ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque, noalias ?*anyopaque) c_int;
pub extern fn pthread_detach(pthread_t) c_int;
pub extern fn pthread_exit(?*anyopaque) noreturn;
pub extern fn pthread_join(pthread_t, [*c]?*anyopaque) c_int;
pub extern fn pthread_self() pthread_t;
pub extern fn pthread_equal(pthread_t, pthread_t) c_int;
pub extern fn pthread_setcancelstate(c_int, [*c]c_int) c_int;
pub extern fn pthread_setcanceltype(c_int, [*c]c_int) c_int;
pub extern fn pthread_testcancel() void;
pub extern fn pthread_cancel(pthread_t) c_int;
pub extern fn pthread_getschedparam(pthread_t, noalias [*c]c_int, noalias [*c]struct_sched_param) c_int;
pub extern fn pthread_setschedparam(pthread_t, c_int, [*c]const struct_sched_param) c_int;
pub extern fn pthread_setschedprio(pthread_t, c_int) c_int;
pub extern fn pthread_once([*c]pthread_once_t, ?*const fn () callconv(.c) void) c_int;
pub extern fn pthread_mutex_init(noalias [*c]pthread_mutex_t, noalias [*c]const pthread_mutexattr_t) c_int;
pub extern fn pthread_mutex_lock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_unlock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_trylock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_timedlock(noalias [*c]pthread_mutex_t, noalias ?*const struct_timespec) c_int;
pub extern fn pthread_mutex_destroy([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_consistent([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_getprioceiling(noalias [*c]const pthread_mutex_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutex_setprioceiling(noalias [*c]pthread_mutex_t, c_int, noalias [*c]c_int) c_int;
pub extern fn pthread_cond_init(noalias [*c]pthread_cond_t, noalias [*c]const pthread_condattr_t) c_int;
pub extern fn pthread_cond_destroy([*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_wait(noalias [*c]pthread_cond_t, noalias [*c]pthread_mutex_t) c_int;
pub extern fn pthread_cond_timedwait(noalias [*c]pthread_cond_t, noalias [*c]pthread_mutex_t, noalias ?*const struct_timespec) c_int;
pub extern fn pthread_cond_broadcast([*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_signal([*c]pthread_cond_t) c_int;
pub extern fn pthread_rwlock_init(noalias [*c]pthread_rwlock_t, noalias [*c]const pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlock_destroy([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_rdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_tryrdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedrdlock(noalias [*c]pthread_rwlock_t, noalias ?*const struct_timespec) c_int;
pub extern fn pthread_rwlock_wrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_trywrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedwrlock(noalias [*c]pthread_rwlock_t, noalias ?*const struct_timespec) c_int;
pub extern fn pthread_rwlock_unlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_spin_init([*c]pthread_spinlock_t, c_int) c_int;
pub extern fn pthread_spin_destroy([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_lock([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_trylock([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_unlock([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_barrier_init(noalias [*c]pthread_barrier_t, noalias [*c]const pthread_barrierattr_t, c_uint) c_int;
pub extern fn pthread_barrier_destroy([*c]pthread_barrier_t) c_int;
pub extern fn pthread_barrier_wait([*c]pthread_barrier_t) c_int;
pub extern fn pthread_key_create([*c]pthread_key_t, ?*const fn (?*anyopaque) callconv(.c) void) c_int;
pub extern fn pthread_key_delete(pthread_key_t) c_int;
pub extern fn pthread_getspecific(pthread_key_t) ?*anyopaque;
pub extern fn pthread_setspecific(pthread_key_t, ?*const anyopaque) c_int;
pub extern fn pthread_attr_init([*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_destroy([*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_getguardsize(noalias [*c]const pthread_attr_t, noalias [*c]usize) c_int;
pub extern fn pthread_attr_setguardsize([*c]pthread_attr_t, usize) c_int;
pub extern fn pthread_attr_getstacksize(noalias [*c]const pthread_attr_t, noalias [*c]usize) c_int;
pub extern fn pthread_attr_setstacksize([*c]pthread_attr_t, usize) c_int;
pub extern fn pthread_attr_getdetachstate([*c]const pthread_attr_t, [*c]c_int) c_int;
pub extern fn pthread_attr_setdetachstate([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_getstack(noalias [*c]const pthread_attr_t, noalias [*c]?*anyopaque, noalias [*c]usize) c_int;
pub extern fn pthread_attr_setstack([*c]pthread_attr_t, ?*anyopaque, usize) c_int;
pub extern fn pthread_attr_getscope(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_setscope([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_getschedpolicy(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_setschedpolicy([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_getschedparam(noalias [*c]const pthread_attr_t, noalias [*c]struct_sched_param) c_int;
pub extern fn pthread_attr_setschedparam(noalias [*c]pthread_attr_t, noalias [*c]const struct_sched_param) c_int;
pub extern fn pthread_attr_getinheritsched(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_setinheritsched([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_mutexattr_destroy([*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_getprioceiling(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_getprotocol(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_getpshared(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_getrobust(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_gettype(noalias [*c]const pthread_mutexattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_mutexattr_init([*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_setprioceiling([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setprotocol([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setpshared([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_setrobust([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_mutexattr_settype([*c]pthread_mutexattr_t, c_int) c_int;
pub extern fn pthread_condattr_init([*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_destroy([*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_setclock([*c]pthread_condattr_t, clockid_t) c_int;
pub extern fn pthread_condattr_setpshared([*c]pthread_condattr_t, c_int) c_int;
pub extern fn pthread_condattr_getclock(noalias [*c]const pthread_condattr_t, noalias [*c]clockid_t) c_int;
pub extern fn pthread_condattr_getpshared(noalias [*c]const pthread_condattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_rwlockattr_init([*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_destroy([*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_setpshared([*c]pthread_rwlockattr_t, c_int) c_int;
pub extern fn pthread_rwlockattr_getpshared(noalias [*c]const pthread_rwlockattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_barrierattr_destroy([*c]pthread_barrierattr_t) c_int;
pub extern fn pthread_barrierattr_getpshared(noalias [*c]const pthread_barrierattr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_barrierattr_init([*c]pthread_barrierattr_t) c_int;
pub extern fn pthread_barrierattr_setpshared([*c]pthread_barrierattr_t, c_int) c_int;
pub extern fn pthread_atfork(?*const fn () callconv(.c) void, ?*const fn () callconv(.c) void, ?*const fn () callconv(.c) void) c_int;
pub extern fn pthread_getconcurrency() c_int;
pub extern fn pthread_setconcurrency(c_int) c_int;
pub extern fn pthread_getcpuclockid(pthread_t, [*c]clockid_t) c_int;
pub const struct___ptcb = extern struct {
    __f: ?*const fn (?*anyopaque) callconv(.c) void,
    __x: ?*anyopaque,
    __next: [*c]struct___ptcb,
    pub const _pthread_cleanup_push = __root._pthread_cleanup_push;
    pub const _pthread_cleanup_pop = __root._pthread_cleanup_pop;
    pub const push = __root._pthread_cleanup_push;
    pub const pop = __root._pthread_cleanup_pop;
};
pub extern fn _pthread_cleanup_push([*c]struct___ptcb, ?*const fn (?*anyopaque) callconv(.c) void, ?*anyopaque) void;
pub extern fn _pthread_cleanup_pop([*c]struct___ptcb, c_int) void;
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
    pub const find_close_tag = __root.find_close_tag;
    pub const find_next = __root.find_next;
    pub const find_end = __root.find_end;
    pub const istag_field = __root.istag_field;
    pub const push_tstack = __root.push_tstack;
    pub const pop_tstack = __root.pop_tstack;
    pub const set_jmp = __root.set_jmp;
    pub const end_of_block = __root.end_of_block;
    pub const matches_suppress = __root.matches_suppress;
    pub const set_ranges = __root.set_ranges;
    pub const add_stream = __root.add_stream;
    pub const record_typename = __root.record_typename;
    pub const is_typename = __root.is_typename;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const next = __root.find_next;
    pub const end = __root.find_end;
    pub const field = __root.istag_field;
    pub const block = __root.end_of_block;
    pub const suppress = __root.matches_suppress;
    pub const ranges = __root.set_ranges;
    pub const typename = __root.record_typename;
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
pub extern var count: c_int;
pub extern var json_format: c_int;
pub extern var json_plus: c_int;
pub extern var with_comments: c_int;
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
};
pub const Bound = struct_Bound;
pub const Match = struct_Match;
pub const struct_Match = extern struct {
    msg: [*c]u8,
    from: [*c]Prim,
    upto: [*c]Prim,
    bind: [*c]Bound,
    nxt: [*c]Match,
};
pub const Named = struct_Named;
pub const struct_Named = extern struct {
    nm: [*c]u8,
    msg: [*c]u8,
    cloned: [*c]Prim,
    m: [*c]Match,
    nxt: [*c]Named,
    constraint: c_int,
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
pub extern var glob_te: [*c]u8;
pub extern var scrub_caption: [*c]u8;
pub extern var bvars: [1024]u8;
pub extern var nr_json: c_int;
pub extern var p_matched: c_int;
pub extern var stream: c_int;
pub extern var unnumbered: c_int;
pub extern fn findfile([*c]const u8) [*c]Files;
pub extern fn findset([*c]const u8, c_int) [*c]Named;
pub extern fn c_lex(c_int) c_int;
pub extern fn check_run() c_int;
pub extern fn do_markups([*c]const u8) c_int;
pub extern fn is_pset([*c]const u8) c_int;
pub extern fn listfiles(c_int, [*c]const u8) c_int;
pub extern fn mkstemp([*c]u8) c_int;
pub extern fn sanitycheck(c_int) c_int;
pub extern fn add_eof(c_int) void;
pub extern fn add_match([*c]Prim, [*c]Prim, [*c]Store, c_int, c_int) void;
pub extern fn basic_prim(s: [*c]const u8, cid: c_int) void;
pub extern fn clr_matches(c_int) void;
pub extern fn efree(?*anyopaque) void;
pub extern fn ini_heap() void;
pub extern fn ini_lock() void;
pub extern fn json_import([*c]const u8, c_int) void;
pub extern fn lock_other(c_int) void;
pub extern fn memusage() void;
pub extern fn new_named_set([*c]const u8) void;
pub extern fn post_process(c_int) void;
pub extern fn prep_pre() void;
pub extern fn recycle_token([*c]Prim, [*c]Prim) void;
pub extern fn remember([*c]const u8, c_int, c_int) void;
pub extern fn show_line([*c]FILE, [*c]const u8, c_int, c_int, c_int, c_int) void;
pub extern fn t_lex(c_int) void;
pub extern fn unlock_other(c_int) void;
pub const ulong = c_ulong;
pub const struct_Triple = extern struct {
    lex_bracket: c_short,
    lex_curly: c_short,
    lex_roundb: c_short,
    nxt: [*c]Triple,
};
pub const Triple = struct_Triple;
pub const struct_Pre = extern struct {
    lex_fname: [*c]u8,
    lex_yytext: [2048]u8,
    lex_range: [3][256][*c]Prim,
    lex_last: [*c]Prim,
    lex_plst: [*c]Prim,
    lex_prim: [*c]Prim,
    triples: [*c]Triple,
    lex_files: [256][*c]Files,
    lex_tps: [512][*c]Typedef,
    lex_yyin: c_int,
    lex_put: c_int,
    lex_got: c_int,
    lex_count: c_int,
    lex_lineno: c_int,
    lex_in: [8192]u8,
    lex_out: [4096]u8,
    lex_cpp: [8]u8,
    lex_pback: [8]u8,
    lex_pcnt: uchar,
    lex_dontcare: uchar,
    lex_preprocessing: uchar,
    lex_bracket: c_short,
    lex_curly: c_short,
    lex_roundb: c_short,
};
pub const Pre = struct_Pre;
pub const struct_Pass = extern struct {
    who: c_int,
    start_nr: c_int,
};
pub const Pass = struct_Pass;
pub const c_t: c_int = 1;
pub const cpp_t: c_int = 2;
pub const ada_t: c_int = 4;
pub const java_t: c_int = 8;
pub const python_t: c_int = 16;
const enum_unnamed_8 = c_uint;
pub extern var pre: [*c]Pre;
pub extern fn seenbefore([*c]const u8, c_int) [*c]Files;
pub extern fn line(c_int) void;
pub extern fn process_line([*c]u8, c_int) void;
pub extern fn rem_file([*c]u8, c_int) void;
pub extern fn clr_files() void;
pub extern fn get_file(c_int) [*c]u8;
pub const struct___locale_struct = opaque {};
pub const locale_t = ?*struct___locale_struct;
pub extern fn strcasecmp([*c]const u8, [*c]const u8) c_int;
pub extern fn strncasecmp([*c]const u8, [*c]const u8, usize) c_int;
pub extern fn strcasecmp_l([*c]const u8, [*c]const u8, locale_t) c_int;
pub extern fn strncasecmp_l([*c]const u8, [*c]const u8, usize, locale_t) c_int;
pub const struct_tms = extern struct {
    tms_utime: clock_t,
    tms_stime: clock_t,
    tms_cutime: clock_t,
    tms_cstime: clock_t,
    pub const times = __root.times;
};
pub extern fn times([*c]struct_tms) clock_t;
pub export var ada: c_int = 0;
pub export var across_file_match: c_int = 0;
pub export var all_headers: c_int = 0;
pub export var case_insensitive: c_int = 0;
pub export var cplusplus: c_int = 0;
pub export var Ctok: c_int = 0;
pub export var echo: c_int = 0;
pub export var eol: c_int = 0;
pub export var eof: c_int = 1;
pub export var gui: c_int = 0;
pub export var has_suppress_tags: c_int = 0;
pub export var html: c_int = 0;
pub export var java: c_int = 0;
pub export var Ncore: c_int = 1;
pub export var Nfiles: c_int = 0;
pub export var no_cpp: c_int = 1;
pub export var no_cpp_sticks: c_int = 0;
pub export var no_echo: c_int = 0;
pub export var no_display: c_int = 0;
pub export var no_headers: c_int = 0;
pub export var no_match: c_int = 0;
pub export var parse_macros: c_int = 0;
pub export var p_debug: c_int = 0;
pub export var preserve: c_int = 0;
pub export var pruneifzero: c_int = 0;
pub export var python: c_int = 0;
pub export var read_stdin: c_int = 0;
pub export var solo: c_int = 0;
pub export var stream_lim: c_int = 100000;
pub export var stream_margin: c_int = 100;
pub export var stream_margin_set: c_int = 0;
pub export var stream_override: c_int = 0;
pub export var runtimes: c_int = 0;
pub export var scrub: c_int = 0;
pub export var showprog: c_int = 0;
pub export var lcount: c_int = 0;
pub export var tcount: c_int = 0;
pub export var tgrep: c_int = 0;
pub export var verbose: c_int = 0;
pub export var view: c_int = 0;
pub export var MaxMemory: c_ulong = 24000;
pub export var cl_var: [*c]ArgList = null;
pub export var t_id: [*c]pthread_t = null;
pub export var C_BASE: [*c]u8 = @constCast(".");
pub export var C_TMP: [*c]u8 = @constCast("");
pub export var cobra_target: [*c]u8 = null;
pub export var cobra_commands: [*c]u8 = null;
pub export var cwe_args: [*c]u8 = null;
pub export var progname: [*c]u8 = @constCast("");
pub export var backend: [*c]u8 = @constCast("");
pub export var tokrange: [*c][*c]TokRange = null;
pub var pass_arg: [*c]Pass = null;
pub var CPP: [*c]u8 = @constCast("gcc");
pub var lang: [*c]u8 = @constCast("c");
pub var file_list: [*c]u8 = null;
pub var Preproc: [*c][*c]u8 = null;
pub var handle_typedefs: c_int = 1;
pub var recursive: [*c]u8 = null;
pub var seedfile: [*c]u8 = null;
pub var textmode: c_int = 0;
pub var tmpf: [32]u8 = @import("std").mem.zeroes([32]u8);
pub var with_qual: c_int = 1;
pub var with_type: c_int = 1;
pub var N_max: c_int = 128;
pub fn process(arg_cid: c_int) callconv(.c) c_int {
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "process".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 101, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_cpp))))), 0, @sizeOf(@TypeOf(pre[@bitCast(@as(isize, @intCast(cid)))].lex_cpp)));
    line(cid);
    if (textmode != 0) {
        t_lex(cid);
        if (eof != @as(c_int, 0)) {
            add_eof(cid);
        }
    } else {
        while (c_lex(cid) > @as(c_int, 0)) {}
        if (eof != @as(c_int, 0)) {
            add_eof(cid);
        }
        return sanitycheck(cid);
    }
    return 0;
}
pub fn add_preproc(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    if (strlen(Preproc[@as(c_int, 0)]) == @as(usize, 0)) {
        Preproc[@as(c_int, 0)] = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 16)));
        _ = strcpy(Preproc[@as(c_int, 0)], s);
        no_cpp = 0;
    } else {
        var op: [*c]u8 = Preproc[@as(c_int, 0)];
        _ = &op;
        var n: c_int = @bitCast(@as(c_uint, @truncate((strlen(op) +% strlen(s)) +% @as(usize, 2))));
        _ = &n;
        Preproc[@as(c_int, 0)] = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 17)));
        _ = snprintf(Preproc[@as(c_int, 0)], @bitCast(@as(c_long, n)), "%s %s", op, s);
    }
}
pub var cmnt_head: [*c]Prim = null;
pub var cmnt_tail: [*c]Prim = null;
pub var s_prim: [*c]Prim = null;
pub var s_plst: [*c]Prim = null;
pub var Tname: [126][*c]u8 = [126][*c]u8{
    @constCast("a"),
    @constCast("abbr"),
    @constCast("acronym"),
    @constCast("address"),
    @constCast("applet"),
    @constCast("area"),
    @constCast("article"),
    @constCast("aside"),
    @constCast("audio"),
    @constCast("b"),
    @constCast("base"),
    @constCast("basefont"),
    @constCast("bdi"),
    @constCast("bdo"),
    @constCast("big"),
    @constCast("blockquote"),
    @constCast("body"),
    @constCast("br"),
    @constCast("button"),
    @constCast("canvas"),
    @constCast("caption"),
    @constCast("center"),
    @constCast("cite"),
    @constCast("code"),
    @constCast("col"),
    @constCast("colgroup"),
    @constCast("data"),
    @constCast("datalist"),
    @constCast("dd"),
    @constCast("del"),
    @constCast("details"),
    @constCast("dfn"),
    @constCast("dialog"),
    @constCast("dir"),
    @constCast("div"),
    @constCast("dl"),
    @constCast("dt"),
    @constCast("em"),
    @constCast("embed"),
    @constCast("fieldset"),
    @constCast("figcaption"),
    @constCast("figure"),
    @constCast("font"),
    @constCast("footer"),
    @constCast("form"),
    @constCast("frame"),
    @constCast("frameset"),
    @constCast("h1"),
    @constCast("h2"),
    @constCast("h3"),
    @constCast("h4"),
    @constCast("h5"),
    @constCast("h6"),
    @constCast("head"),
    @constCast("header"),
    @constCast("hgroup"),
    @constCast("hr"),
    @constCast("html"),
    @constCast("i"),
    @constCast("iframe"),
    @constCast("img"),
    @constCast("input"),
    @constCast("ins"),
    @constCast("kbd"),
    @constCast("label"),
    @constCast("legend"),
    @constCast("li"),
    @constCast("link"),
    @constCast("main"),
    @constCast("map"),
    @constCast("mark"),
    @constCast("menu"),
    @constCast("meta"),
    @constCast("meter"),
    @constCast("nav"),
    @constCast("noframes"),
    @constCast("noscript"),
    @constCast("object"),
    @constCast("ol"),
    @constCast("optgroup"),
    @constCast("option"),
    @constCast("output"),
    @constCast("p"),
    @constCast("param"),
    @constCast("picture"),
    @constCast("pre"),
    @constCast("progress"),
    @constCast("q"),
    @constCast("rp"),
    @constCast("rt"),
    @constCast("ruby"),
    @constCast("s"),
    @constCast("samp"),
    @constCast("script"),
    @constCast("search"),
    @constCast("section"),
    @constCast("select"),
    @constCast("small"),
    @constCast("source"),
    @constCast("span"),
    @constCast("strike"),
    @constCast("strong"),
    @constCast("style"),
    @constCast("sub"),
    @constCast("summary"),
    @constCast("sup"),
    @constCast("svg"),
    @constCast("table"),
    @constCast("tbody"),
    @constCast("td"),
    @constCast("template"),
    @constCast("textarea"),
    @constCast("tfoot"),
    @constCast("th"),
    @constCast("thead"),
    @constCast("time"),
    @constCast("title"),
    @constCast("tr"),
    @constCast("track"),
    @constCast("tt"),
    @constCast("u"),
    @constCast("ul"),
    @constCast("var"),
    @constCast("video"),
    @constCast("wbr"),
    null,
};
pub var Selfclosing: [13][*c]u8 = [13][*c]u8{
    @constCast("area"),
    @constCast("br"),
    @constCast("col"),
    @constCast("embed"),
    @constCast("hr"),
    @constCast("img"),
    @constCast("input"),
    @constCast("link"),
    @constCast("meta"),
    @constCast("source"),
    @constCast("track"),
    @constCast("wbr"),
    null,
};
pub var NestingTags: [14][*c]u8 = [14][*c]u8{
    @constCast("b"),
    @constCast("cite"),
    @constCast("dfn"),
    @constCast("em"),
    @constCast("font"),
    @constCast("i"),
    @constCast("mark"),
    @constCast("ol"),
    @constCast("small"),
    @constCast("strong"),
    @constCast("table"),
    @constCast("tt"),
    @constCast("ul"),
    null,
};
pub fn istagname(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var i: c_int = undefined;
    _ = &i;
    if (s != null) {
        i = 0;
        while ((Tname[@bitCast(@as(isize, @intCast(i)))] != @as([*c]u8, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) and (@as(c_int, Tname[@bitCast(@as(isize, @intCast(i)))].*) <= @as(c_int, s.*))) : (i += 1) {
            if (strcasecmp(Tname[@bitCast(@as(isize, @intCast(i)))], s) == @as(c_int, 0)) {
                return i;
            }
        }
    }
    return -@as(c_int, 1);
}
pub fn is_nesting(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (NestingTags[@bitCast(@as(isize, @intCast(i)))] != @as([*c]u8, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) : (i += 1) {
            if (strcasecmp(s, NestingTags[@bitCast(@as(isize, @intCast(i)))]) == @as(c_int, 0)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn is_selfclosing(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (Selfclosing[@bitCast(@as(isize, @intCast(i)))] != @as([*c]u8, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) : (i += 1) {
            if (strcasecmp(s, Selfclosing[@bitCast(@as(isize, @intCast(i)))]) == @as(c_int, 0)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn find_close_tag(arg_q: [*c]Prim, arg_tn: c_int) callconv(.c) [*c]Prim {
    var q = arg_q;
    _ = &q;
    var tn = arg_tn;
    _ = &tn;
    var b: [*c]Prim = undefined;
    _ = &b;
    var f: [*c]Prim = undefined;
    _ = &f;
    var oq: [*c]Prim = q;
    _ = &oq;
    var ntn: c_int = undefined;
    _ = &ntn;
    var tag_closed: c_int = 0;
    _ = &tag_closed;
    if (tn < @as(c_int, 0)) {
        return null;
    }
    q = q.*.nxt;
    if (@as(?*anyopaque, @ptrCast(@alignCast(oq.*.prv))) != @as(?*anyopaque, null)) while ((q != null) and (strcmp(q.*.fnm, oq.*.fnm) == @as(c_int, 0))) : (q = q.*.nxt) {
        if (strcmp(q.*.typ, "cmnt") == @as(c_int, 0)) {
            continue;
        }
        if ((!(tag_closed != 0) and (strcmp(q.*.txt, ">") == @as(c_int, 0))) and (@as(?*anyopaque, @ptrCast(@alignCast(oq.*.prv.*.jmp))) == @as(?*anyopaque, null))) {
            tag_closed = 1;
            oq.*.prv.*.jmp = q;
            q.*.jmp = oq.*.prv;
            continue;
        }
        if (!(q.*.txt != null) or ((blk: {
            const tmp = istagname(q.*.txt);
            ntn = tmp;
            break :blk tmp;
        }) < @as(c_int, 0))) {
            continue;
        }
        if (is_nesting(q.*.txt) != 0) {
            if ((q.*.bound != null) and (q.*.bound.*.seq > q.*.seq)) {
                q = q.*.bound;
            }
            continue;
        }
        if (!(q.*.txt != null) or (tn != ntn)) {
            continue;
        }
        b = q.*.prv;
        f = q.*.nxt;
        if ((((!(b != null) or !(b.*.txt != null)) or !(f != null)) or !(f.*.txt != null)) or (strcmp(f.*.txt, ">") != @as(c_int, 0))) {
            continue;
        }
        if (strcmp(b.*.txt, "<") == @as(c_int, 0)) {
            break;
        }
        if ((((strcmp(b.*.txt, "/") != @as(c_int, 0)) or !(b.*.prv != null)) or !(b.*.prv.*.txt != null)) or (strcmp(b.*.prv.*.txt, "<") != @as(c_int, 0))) {
            continue;
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(b.*.prv.*.jmp))) == @as(?*anyopaque, null)) {
            b.*.prv.*.jmp = f;
            f.*.jmp = b.*.prv;
        }
        oq.*.typ = @constCast("tag");
        oq.*.bound = q;
        q.*.typ = @constCast("tag");
        q.*.bound = oq;
        return q;
    };
    oq.*.typ = @constCast("tag");
    return null;
}
pub fn find_next(arg_q: [*c]Prim, arg_s: [*c]u8) callconv(.c) [*c]Prim {
    var q = arg_q;
    _ = &q;
    var s = arg_s;
    _ = &s;
    while (q != null) {
        if ((q.*.txt != null) and (strcmp(q.*.txt, s) == @as(c_int, 0))) {
            return q;
        }
        q = q.*.nxt;
    }
    return null;
}
pub fn find_end(arg_q: [*c]Prim) callconv(.c) [*c]Prim {
    var q = arg_q;
    _ = &q;
    var oq: [*c]Prim = q;
    _ = &oq;
    var r: [*c]Prim = null;
    _ = &r;
    while (q != null) {
        if ((q.*.txt != null) and (strcmp(q.*.txt, "--") == @as(c_int, 0))) {
            q = q.*.nxt;
            if ((q.*.txt != null) and (strcmp(q.*.txt, ">") == @as(c_int, 0))) {
                r = q;
                break;
            }
        }
        q = q.*.nxt;
    }
    if (r != null) {
        {
            q = oq;
            while (q.*.seq <= r.*.seq) : (q = q.*.nxt) {
                q.*.typ = @constCast("cmnt");
            }
        }
    }
    return r;
}
pub fn istag_field(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    if ((strcmp(p.*.txt, "<") == @as(c_int, 0)) and (@as(?*anyopaque, @ptrCast(@alignCast(p.*.nxt))) != @as(?*anyopaque, null))) {
        if (((if (false) isalpha(p.*.nxt.*.txt[@as(c_int, 0)]) else @intFromBool(((@as(c_uint, @bitCast(@as(c_int, @as(c_int, p.*.nxt.*.txt[@as(c_int, 0)])))) | @as(c_uint, 32)) -% @as(c_uint, 'a')) < @as(c_uint, 26))) != 0) and (istagname(p.*.nxt.*.txt) >= @as(c_int, 0))) {
            return 1;
        }
        if ((((strcmp(p.*.nxt.*.txt, "/") == @as(c_int, 0)) and (p.*.nxt.*.nxt != null)) and ((if (false) isalpha(p.*.nxt.*.nxt.*.txt[@as(c_int, 0)]) else @intFromBool(((@as(c_uint, @bitCast(@as(c_int, @as(c_int, p.*.nxt.*.nxt.*.txt[@as(c_int, 0)])))) | @as(c_uint, 32)) -% @as(c_uint, 'a')) < @as(c_uint, 26))) != 0)) and (istagname(p.*.nxt.*.nxt.*.txt) >= @as(c_int, 0))) {
            return 2;
        }
    }
    return 0;
}
pub const T_Stack = struct_T_Stack;
pub const struct_T_Stack = extern struct {
    p: [*c]Prim,
    nxt: [*c]T_Stack,
};
pub export var tstack: [*c]T_Stack = null;
pub export var tstack_free: [*c]T_Stack = null;
pub fn push_tstack(arg_ptr: [*c]Prim) callconv(.c) void {
    var ptr = arg_ptr;
    _ = &ptr;
    var t: [*c]T_Stack = undefined;
    _ = &t;
    if (tstack_free != null) {
        t = tstack_free;
        tstack_free = t.*.nxt;
    } else {
        t = @ptrCast(@alignCast(emalloc(@sizeOf(T_Stack), 3)));
    }
    t.*.p = ptr;
    t.*.nxt = tstack;
    tstack = t;
}
pub fn pop_tstack(arg_ptr: [*c]Prim) callconv(.c) [*c]Prim {
    var ptr = arg_ptr;
    _ = &ptr;
    var t: [*c]Prim = null;
    _ = &t;
    var q: [*c]T_Stack = undefined;
    _ = &q;
    if (!(tstack != null)) {
        _ = fprintf(stderr, "%s:%d: tstack error (%s)\n", ptr.*.fnm, ptr.*.lnr, ptr.*.txt);
        return t;
    }
    if (strcmp(tstack.*.p.*.txt, ptr.*.txt) != @as(c_int, 0)) {
        if ((tstack.*.nxt != null) and (strcmp(tstack.*.nxt.*.p.*.txt, ptr.*.txt) == @as(c_int, 0))) {
            _ = fprintf(stderr, "%s:%d: tag </%s> is out of order, expected </%s>\n", ptr.*.fnm, ptr.*.lnr, ptr.*.txt, tstack.*.p.*.txt);
            q = tstack.*.nxt;
            t = q.*.p;
            tstack.*.nxt = tstack.*.nxt.*.nxt;
            q.*.nxt = tstack_free;
            tstack_free = q;
        } else {
            _ = fprintf(stderr, "%s:%d: expected </%s> matching line %d saw </%s>\n", ptr.*.fnm, ptr.*.lnr, tstack.*.p.*.txt, tstack.*.p.*.lnr, ptr.*.txt);
        }
        return t;
    }
    t = tstack.*.p;
    q = tstack;
    tstack = tstack.*.nxt;
    q.*.nxt = tstack_free;
    tstack_free = q;
    return t;
}
pub fn clear_stack() callconv(.c) void {
    var t: [*c]T_Stack = undefined;
    _ = &t;
    while (tstack != null) {
        t = tstack;
        tstack = tstack.*.nxt;
        t.*.nxt = tstack_free;
        tstack_free = t;
    }
}
pub fn warn_stack(arg_fnm: [*c]const u8) callconv(.c) void {
    var fnm = arg_fnm;
    _ = &fnm;
    var t: [*c]T_Stack = undefined;
    _ = &t;
    if (tstack != null) {
        _ = fprintf(stderr, "%s: error: unclosed tags at end of file:", fnm);
        {
            t = tstack;
            while (t != null) : (t = t.*.nxt) {
                _ = fprintf(stderr, " <%s> (ln %d)", t.*.p.*.txt, t.*.p.*.lnr);
            }
        }
        _ = fprintf(stderr, "\n");
    }
}
pub fn set_jmp(arg_p: [*c]Prim) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "set_jmp".*;
    };
    _ = &static_local___func__;
    var op: [*c]Prim = p;
    _ = &op;
    _ = ((@as(?*anyopaque, @ptrCast(@alignCast(p))) != @as(?*anyopaque, null)) and (@as(c_int, p.*.txt[@as(c_int, 0)]) == @as(c_int, '<'))) or ((blk: {
        __assert_fail("p != NULL && p->txt[0] == '<'", "reference/upstream/src/cobra_prep.c", 491, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    while ((p != null) and (strcmp(p.*.txt, ">") != @as(c_int, 0))) {
        p = p.*.nxt;
    }
    if (p != null) {
        op.*.jmp = p;
        p.*.jmp = op;
    }
}
pub fn spaces_only(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        if ((@as(c_int, s.*) != @as(c_int, ' ')) and (@as(c_int, s.*) != @as(c_int, '"'))) {
            return 0;
        }
        s += 1;
    }
    return 1;
}
pub fn end_of_block(arg_ptr: [*c]Prim) callconv(.c) void {
    var ptr = arg_ptr;
    _ = &ptr;
    var q: [*c]Prim = undefined;
    _ = &q;
    {
        q = ptr.*.nxt;
        while (q != null) : (q = q.*.nxt) {
            if (q.*.mark == @as(c_int, 0)) {
                continue;
            }
            if (q.*.mark <= ptr.*.mark) {
                return;
            }
            break;
        }
    }
    if (!(q != null)) {
        return;
    }
    {
        q = ptr.*.nxt;
        while ((q != null) and (strcmp(q.*.txt, "EOF") != @as(c_int, 0))) : (q = q.*.nxt) {
            if ((q.*.mark <= ptr.*.mark) and ((q.*.mark > @as(c_int, 0)) or (strcmp(q.*.txt, "IND") == @as(c_int, 0)))) {
                ptr.*.jmp = q;
                if (q.*.jmp == @as([*c]Prim, null)) {
                    q.*.jmp = ptr;
                }
                break;
            }
        }
    }
    if ((q != null) and (strcmp(q.*.txt, "EOF") == @as(c_int, 0))) {
        ptr.*.jmp = q;
        if (q.*.jmp == @as([*c]Prim, null)) {
            q.*.jmp = ptr;
        }
    }
}
pub fn handle_python() callconv(.c) void {
    const static_local___func__ = struct {
        const __func__: [13:0]u8 = "handle_python".*;
    };
    _ = &static_local___func__;
    var ptr: [*c]Prim = undefined;
    _ = &ptr;
    var b: [*c]Prim = undefined;
    _ = &b;
    var tnr: c_int = undefined;
    _ = &tnr;
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            if ((strcmp(ptr.*.typ, "cpp") != @as(c_int, 0)) or (strcmp(ptr.*.txt, "EOL") != @as(c_int, 0))) {
                continue;
            }
            b = ptr.*.nxt;
            while (((((strcmp(b.*.typ, "cpp") == @as(c_int, 0)) and (spaces_only(b.*.txt) != 0)) and (b.*.nxt != null)) and (strcmp(b.*.nxt.*.typ, "cpp") == @as(c_int, 0))) and (strcmp(b.*.nxt.*.txt, "EOL") == @as(c_int, 0))) {
                b = b.*.nxt.*.nxt;
            }
            if (b != ptr.*.nxt) {
                ptr.*.nxt = b;
                b.*.prv = ptr;
            }
            if (((strcmp(b.*.typ, "cpp") != @as(c_int, 0)) or (spaces_only(b.*.txt) == @as(c_int, 0))) or (@as(c_int, b.*.len) < @as(c_int, 2))) {
                continue;
            }
            if (((@as(c_int, b.*.len) == @as(c_int, 2)) and (b.*.nxt != null)) and (strcmp(b.*.nxt.*.txt, "EOL") == @as(c_int, 0))) {
                b.*.txt = @constCast("IND");
                continue;
            }
            b.*.mark = @as(c_int, b.*.len) - @as(c_int, 1);
        }
    }
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            if (ptr.*.mark > @as(c_int, 0)) {
                end_of_block(ptr);
            }
        }
    }
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            if (ptr.*.mark > @as(c_int, 0)) {
                ptr.*.len = @truncate(ptr.*.mark);
                ptr.*.mark = 0;
                ptr.*.txt = @constCast("IND");
            }
        }
    }
    __zibra_label("A");
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            if ((((strcmp(ptr.*.txt, "IND") == @as(c_int, 0)) and (@as(c_int, ptr.*.len) >= @as(c_int, 2))) and (ptr.*.nxt != null)) and (strcmp(ptr.*.nxt.*.txt, "EOL") == @as(c_int, 0))) {
                if (ptr == prim) {
                    prim = ptr.*.nxt.*.nxt;
                    prim.*.prv = null;
                    __zibra_goto("A");
                }
                _ = (ptr.*.prv != null) or ((blk: {
                    __assert_fail("ptr->prv", "reference/upstream/src/cobra_prep.c", 652, @ptrCast(@alignCast(&static_local___func__.__func__)));
                    break :blk 0;
                }) != 0);
                b = ptr.*.prv;
                b.*.nxt = ptr.*.nxt.*.nxt;
                if (b.*.nxt != null) {
                    b.*.nxt.*.prv = b;
                }
                ptr = b;
            }
            if ((eol != @as(c_int, 0)) or (strcmp(ptr.*.txt, "EOL") != @as(c_int, 0))) {
                continue;
            }
            if (ptr == prim) {
                prim = ptr.*.nxt;
                if (prim != null) {
                    prim.*.prv = null;
                }
                __zibra_goto("A");
            }
            _ = (ptr.*.prv != null) or ((blk: {
                __assert_fail("ptr->prv", "reference/upstream/src/cobra_prep.c", 671, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            b = ptr.*.prv;
            b.*.nxt = ptr.*.nxt;
            if (b.*.nxt != null) {
                ptr.*.nxt.*.prv = b;
            }
            ptr = b;
        }
    }
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            if (((strcmp(ptr.*.txt, "IND") == @as(c_int, 0)) and (strcmp(ptr.*.typ, "cpp") == @as(c_int, 0))) and (ptr.*.jmp != @as([*c]Prim, null))) {
                {
                    b = ptr;
                    while (b != null) : (b = b.*.nxt) {
                        if (strcmp(b.*.txt, ":") == @as(c_int, 0)) {
                            b.*.jmp = ptr.*.jmp;
                            break;
                        }
                    }
                }
                ptr.*.jmp = null;
            }
        }
    }
    count = 0;
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            ptr.*.seq = blk: {
                const ref = &count;
                ref.* += 1;
                break :blk ref.*;
            };
        }
    }
    tnr = 0;
    {
        ptr = cmnt_head;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            ptr.*.seq = blk: {
                const ref = &tnr;
                ref.* += 1;
                break :blk ref.*;
            };
        }
    }
    if (!(no_match != 0)) {
        _ = printf("python: %5d src tokens\n", count);
        _ = printf("python: %5d cmnt tokens\n", tnr);
    }
}
pub export fn handle_html() void {
    var ptr: [*c]Prim = undefined;
    _ = &ptr;
    var ct: [*c]Prim = undefined;
    _ = &ct;
    var prm: [*c]Prim = undefined;
    _ = &prm;
    clear_stack();
    prm = prim;
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            var tg: c_int = istag_field(ptr);
            _ = &tg;
            if (strcmp(prm.*.fnm, ptr.*.fnm) != @as(c_int, 0)) {
                warn_stack(prm.*.fnm);
                clear_stack();
                prm = ptr;
            }
            blk: {
                switch (tg) {
                    @as(c_int, 1) => {
                        ct = ptr.*.nxt;
                        break :blk;
                    },
                    @as(c_int, 2) => {
                        ct = ptr.*.nxt.*.nxt;
                        break :blk;
                    },
                    else => {
                        ct = ptr.*.nxt;
                        if (((ct != null) and (strcmp(ct.*.txt, "!") == @as(c_int, 0))) and (ct.*.nxt != null)) {
                            if (strcmp(ct.*.nxt.*.txt, "DOCTYPE") == @as(c_int, 0)) {
                                ptr.*.typ = @constCast("tag");
                                ptr.*.jmp = find_next(ct.*.nxt, @constCast(">"));
                            } else if (strcmp(ct.*.nxt.*.txt, "--") == @as(c_int, 0)) {
                                ptr.*.typ = @constCast("cmnt");
                                ptr.*.jmp = find_end(ct.*.nxt);
                            }
                        }
                        if (ptr.*.jmp != null) {
                            ptr.*.jmp.*.jmp = ptr;
                        }
                        continue;
                    },
                }
            }
            if (is_nesting(ct.*.txt) != 0) {
                if (tg == @as(c_int, 1)) {
                    push_tstack(ct);
                    ct.*.typ = @constCast("tag");
                    set_jmp(ptr);
                } else {
                    var t: [*c]Prim = undefined;
                    _ = &t;
                    t = pop_tstack(ct);
                    if (t != null) {
                        ct.*.typ = @constCast("tag");
                        ct.*.bound = t;
                        t.*.bound = ct;
                    }
                }
            }
        }
    }
    warn_stack(prm.*.fnm);
    var tn: c_int = 0;
    _ = &tn;
    {
        ptr = prim;
        while (ptr != null) : (ptr = ptr.*.nxt) {
            var tg: c_int = istag_field(ptr);
            _ = &tg;
            blk: {
                switch (tg) {
                    @as(c_int, 1) => {
                        ct = ptr.*.nxt;
                        break :blk;
                    },
                    @as(c_int, 2) => {
                        ct = ptr.*.nxt.*.nxt;
                        break :blk;
                    },
                    else => {
                        continue;
                    },
                }
            }
            if (is_selfclosing(ct.*.txt) != 0) {
                continue;
            }
            if (tg == @as(c_int, 1)) {
                tn = istagname(ct.*.txt);
                _ = find_close_tag(ct, tn);
            }
        }
    }
}
pub export fn strip_comments_and_renumber(arg_reset_ranges: c_int) void {
    var reset_ranges = arg_reset_ranges;
    _ = &reset_ranges;
    var scnt: c_int = 0;
    _ = &scnt;
    var ccnt: c_int = 0;
    _ = &ccnt;
    var ptr: [*c]Prim = undefined;
    _ = &ptr;
    var ct: [*c]Prim = undefined;
    _ = &ct;
    var lst: [*c]Prim = null;
    _ = &lst;
    var nxt: [*c]Prim = undefined;
    _ = &nxt;
    var lfnm: [*c]u8 = undefined;
    _ = &lfnm;
    {
        ptr = prim;
        while (ptr != null) : (ptr = nxt) {
            nxt = ptr.*.nxt;
            if (strcmp(ptr.*.typ, "cmnt") != @as(c_int, 0)) {
                lst = ptr;
                continue;
            }
            if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(ptr.*.txt, "@suppress ")))) != @as(?*anyopaque, null)) {
                has_suppress_tags = 1;
            }
            scnt += 1;
            ct = ptr;
            if (!(lst != null)) {
                prim = ct.*.nxt;
                if (prim != null) {
                    prim.*.prv = null;
                }
            } else {
                lst.*.nxt = ct.*.nxt;
                if (ct.*.prv != null) {
                    lst = ct.*.prv;
                }
                if (nxt != null) {
                    nxt.*.prv = lst;
                }
            }
            if (ct == plst) {
                plst = ct.*.prv;
                plst.*.nxt = null;
            }
            ct.*.bound = nxt;
            ct.*.nxt = null;
            ct.*.prv = null;
            if (!(cmnt_tail != null)) {
                cmnt_head = blk: {
                    const tmp = ct;
                    cmnt_tail = tmp;
                    break :blk tmp;
                };
            } else {
                cmnt_tail.*.nxt = ct;
                ct.*.prv = cmnt_tail;
                cmnt_tail = ct;
            }
        }
    }
    if (verbose > @as(c_int, 1)) {
        _ = printf("%d comments stripped\n", scnt);
    }
    scnt = 0;
    if (prim != null) {
        lfnm = prim.*.fnm;
        var g: [*c]Files = findfile(lfnm);
        _ = &g;
        if (g != null) {
            g.*.first_token = prim;
        }
        {
            ptr = prim;
            while (ptr != null) : (ptr = ptr.*.nxt) {
                ptr.*.seq = blk: {
                    const ref = &scnt;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                };
                if (strcmp(lfnm, ptr.*.fnm) != @as(c_int, 0)) {
                    if ((g != null) and (ptr.*.prv != null)) {
                        g.*.last_token = ptr.*.prv;
                    }
                    lfnm = ptr.*.fnm;
                    g = findfile(lfnm);
                    if (g != null) {
                        g.*.first_token = ptr;
                    }
                }
                if ((ptr.*.nxt != null) and (ptr.*.nxt.*.prv != ptr)) {
                    ptr.*.nxt.*.prv = ptr;
                }
            }
        }
    }
    ccnt = 0;
    {
        ct = cmnt_head;
        while (ct != null) : (ct = ct.*.nxt) {
            ct.*.seq = blk: {
                const ref = &ccnt;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            };
            if ((ct.*.nxt != null) and (ct.*.nxt.*.prv != ct)) {
                ct.*.nxt.*.prv = ct;
            }
        }
    }
    if (reset_ranges != 0) {
        set_ranges(prim, plst, 1);
    }
    if (verbose != 0) {
        _ = printf("%d source tokens and %d comments\n", scnt, ccnt);
    }
}
pub export fn is_comments_or_source() c_int {
    return if (s_prim != null) CMNT else SRC;
}
pub export fn comments_or_source(arg_to_comments: c_int) void {
    var to_comments = arg_to_comments;
    _ = &to_comments;
    if (!(s_prim != null) and !(cmnt_head != null)) {
        if ((prim != null) and (plst != null)) {
            s_prim = prim;
            s_plst = plst;
        } else {
            _ = fprintf(stderr, "error: no tokens defined\n");
            return;
        }
    }
    if (to_comments != 0) {
        if (s_prim != null) {
            return;
        }
        s_prim = prim;
        s_plst = plst;
        prim = cmnt_head;
        plst = cmnt_tail;
    } else {
        if (!(s_prim != null)) {
            return;
        }
        prim = s_prim;
        plst = s_plst;
        s_prim = blk: {
            const tmp = @as([*c]Prim, null);
            s_plst = tmp;
            break :blk tmp;
        };
    }
    set_ranges(prim, plst, 2);
}
pub export fn matches_suppress(arg_r: [*c]Prim, arg_s: [*c]const u8) c_int {
    var r = arg_r;
    _ = &r;
    var s = arg_s;
    _ = &s;
    var q: [*c]Prim = undefined;
    _ = &q;
    var ptr: [*c]u8 = undefined;
    _ = &ptr;
    var qtr: [*c]u8 = undefined;
    _ = &qtr;
    if (!(s != null)) {
        return 0;
    }
    {
        q = cmnt_head;
        while (q != null) : (q = q.*.nxt) {
            if ((q.*.lnr != r.*.lnr) or (strcmp(q.*.fnm, r.*.fnm) != @as(c_int, 0))) {
                continue;
            }
            ptr = strstr(q.*.txt, "@suppress ");
            if (!(ptr != null)) {
                continue;
            }
            ptr += strlen("@suppress ");
            while (@as(c_int, ptr.*) == @as(c_int, ' ')) {
                ptr += 1;
            }
            while (strlen(ptr) > @as(usize, 0)) {
                qtr = strchr(ptr, ' ');
                if (qtr != null) {
                    qtr.* = '\x00';
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(s, ptr)))) != @as(?*anyopaque, null)) {
                    if (qtr != null) {
                        qtr.* = ' ';
                    }
                    return 1;
                }
                if (qtr != null) {
                    ptr += strlen(ptr) +% @as(usize, 1);
                    qtr.* = ' ';
                } else {
                    break;
                }
            }
        }
    }
    return 0;
}
pub export fn set_textmode() void {
    textmode = 1;
    _ = printf("stream mode: text\n");
}
pub export fn set_tmpname(arg_s: [*c]u8, arg_t: [*c]const u8, n: c_int) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    _ = &n;
    var fd: c_int = undefined;
    _ = &fd;
    _ = snprintf(s, @bitCast(@as(c_long, n)), "/tmp/%s_XXXXXX", t);
    fd = mkstemp(s);
    if (fd < @as(c_int, 0)) {
        _ = fprintf(stderr, "warning: cannot create tmpfile '%s'\n", t);
    } else {
        _ = close(fd);
    }
}
pub export fn ini_pre(arg_cid: c_int) void {
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "ini_pre".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1008, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_count = count;
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_plst = null;
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_prim = null;
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_last = null;
}
pub export fn add_file(arg_f: [*c]u8, arg_cid: c_int, arg_slno: c_int) c_int {
    var f = arg_f;
    _ = &f;
    var cid = arg_cid;
    _ = &cid;
    var slno = arg_slno;
    _ = &slno;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "add_file".*;
    };
    _ = &static_local___func__;
    var tfd: [*c]FILE = null;
    _ = &tfd;
    var fnm: [32]u8 = undefined;
    _ = &fnm;
    var tfn: [32]u8 = undefined;
    _ = &tfn;
    var imbalance: c_int = undefined;
    _ = &imbalance;
    var lncnt: c_int = 0;
    _ = &lncnt;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1023, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno = slno;
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_fname = f;
    @as([*c]u8, @ptrCast(@alignCast(&fnm))).* = '\x00';
    if (strlen(f) == @as(usize, 0)) {
        var buff: [1024]u8 = undefined;
        _ = &buff;
        _ = (read_stdin != 0) or ((blk: {
            __assert_fail("read_stdin", "reference/upstream/src/cobra_prep.c", 1031, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        set_tmpname(@ptrCast(@alignCast(&tfn)), "af1", @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(tfn))))));
        f = @ptrCast(@alignCast(&tfn));
        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = fopen(f, "w");
            tfd = tmp;
            break :blk tmp;
        }))) == @as(?*anyopaque, null)) {
            _ = fprintf(stderr, "cannot open tmp file %s\n", f);
            return 0;
        }
        while (fgets(@ptrCast(@alignCast(&buff)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buff))))), stdin) != null) {
            _ = fprintf(tfd, "%s", @as([*c]u8, @ptrCast(@alignCast(&buff))));
            {
                const ref = &lncnt;
                ref.* = @bitCast(@as(c_uint, @truncate(@as(usize, @bitCast(@as(c_long, ref.*))) +% strlen(@ptrCast(@alignCast(&buff))))));
            }
            if ((stream == @as(c_int, 1)) and (lncnt > stream_lim)) {
                break;
            }
        }
        _ = fclose(tfd);
        if (stream == @as(c_int, 1)) {
            const static_local_warned = struct {
                var warned: c_int = 0;
            };
            _ = &static_local_warned;
            if (verbose > @as(c_int, 1)) {
                const static_local_total_read = struct {
                    var total_read: c_long = 0;
                };
                _ = &static_local_total_read;
                static_local_total_read.total_read += lncnt;
                _ = printf("\tRead %d bytes of %d max\tcumulative: %ld\n", lncnt, stream_lim, static_local_total_read.total_read);
            }
            if (stream_margin_set != 0) {
                if (((@as(c_int, 1000) * stream_margin) > stream_lim) and !(static_local_warned.warned != 0)) {
                    _ = printf("cobra: reduce memory with -stream_margin %d", @divTrunc(stream_lim, @as(c_int, 1000)));
                    _ = printf(" (< 0.1%% of the window size of -stream %d)\n", stream_lim);
                    static_local_warned.warned = 1;
                }
            } else if (stream_lim >= @as(c_int, 10000)) {
                stream_margin = @divTrunc(stream_lim, @as(c_int, 1000));
                if (!(static_local_warned.warned != 0) and (verbose != 0)) {
                    static_local_warned.warned = 1;
                    _ = printf("cobra: adjusted stream_margin to %d\n", stream_margin);
                }
            }
        }
    }
    if (no_cpp != 0) {
        if ((blk: {
            const tmp = open(f, 0);
            pre[@bitCast(@as(isize, @intCast(cid)))].lex_yyin = tmp;
            break :blk tmp;
        }) < @as(c_int, 0)) {
            if (!(view != 0)) {
                _ = fprintf(stderr, "cannot open file '%s'\n", f);
            }
            return 0;
        }
    } else {
        var buf: [*c]u8 = undefined;
        _ = &buf;
        var n: c_int = undefined;
        _ = &n;
        set_tmpname(@ptrCast(@alignCast(&fnm)), "af2", @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(fnm))))));
        _ = (cid < N_max) or ((blk: {
            __assert_fail("cid < N_max", "reference/upstream/src/cobra_prep.c", 1083, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        n = @bitCast(@as(c_uint, @truncate(((((((strlen(CPP) +% strlen(" ")) +% strlen(Preproc[@bitCast(@as(isize, @intCast(cid)))])) +% strlen(" -w -E -x c ")) +% strlen(f)) +% strlen(" > ")) +% strlen(@ptrCast(@alignCast(&fnm)))) +% @as(usize, 8))));
        buf = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long, n)), cid, 124)));
        _ = snprintf(buf, @bitCast(@as(c_long, n)), "%s %s -w -E -x %s %s > %s", CPP, Preproc[@bitCast(@as(isize, @intCast(cid)))], lang, f, @as([*c]u8, @ptrCast(@alignCast(&fnm))));
        if (verbose == @as(c_int, 1)) {
            _ = printf("%s\n", buf);
        }
        if (system(buf) < @as(c_int, 0)) {
            perror("add_file");
            efree(@ptrCast(@alignCast(buf)));
            _ = unlink(@ptrCast(@alignCast(&fnm)));
            return 0;
        }
        efree(@ptrCast(@alignCast(buf)));
        if ((blk: {
            const tmp = open(@ptrCast(@alignCast(&fnm)), 0);
            pre[@bitCast(@as(isize, @intCast(cid)))].lex_yyin = tmp;
            break :blk tmp;
        }) < @as(c_int, 0)) {
            _ = fprintf(stderr, "cannot open '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&fnm))));
            _ = unlink(@ptrCast(@alignCast(&fnm)));
            return 0;
        }
    }
    imbalance = process(cid);
    _ = (@as(c_int, pre[@bitCast(@as(isize, @intCast(cid)))].lex_pcnt) == @as(c_int, 0)) or ((blk: {
        __assert_fail("Px.lex_pcnt == 0", "reference/upstream/src/cobra_prep.c", 1116, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = close(pre[@bitCast(@as(isize, @intCast(cid)))].lex_yyin);
    if (strlen(@ptrCast(@alignCast(&fnm))) > @as(usize, 0)) {
        _ = unlink(@ptrCast(@alignCast(&fnm)));
    }
    if (tfd != null) {
        _ = unlink(f);
        return lncnt;
    }
    remember(f, imbalance, cid);
    return 1;
}
pub export fn set_ranges(arg_a: [*c]Prim, arg_b: [*c]Prim, arg_who: c_int) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var who = arg_who;
    _ = &who;
    const static_local_tokmaxrange = struct {
        var tokmaxrange: c_short = 0;
    };
    _ = &static_local_tokmaxrange;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var span: c_int = @divTrunc(count, Ncore);
    _ = &span;
    var x: [*c]Prim = undefined;
    _ = &x;
    if (!(a != null) or !(b != null)) {
        if (verbose != 0) {
            _ = fprintf(stderr, "%d: set_ranges: %p -> %p\n", who, @as(?*anyopaque, @ptrCast(@alignCast(a))), @as(?*anyopaque, @ptrCast(@alignCast(b))));
        }
        return;
    }
    if (verbose != 0) {
        _ = printf("cobra: set_ranges %d -> %d count %d span %d\n", a.*.seq, b.*.seq, count, span);
        if (count == @as(c_int, 0)) {
            _ = fprintf(stderr, "cobra: set_ranges, no input?\n");
        }
        if (!(cobra_texpr != null)) {
            _ = printf("span %d mult %d < %d\n", span, span * Ncore, count);
        }
    }
    ini_par();
    if (!(tokrange != null) or (Ncore > @as(c_int, static_local_tokmaxrange.tokmaxrange))) {
        tokrange = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf([*c]TokRange), 18)));
        if (Ncore > @as(c_int, static_local_tokmaxrange.tokmaxrange)) {
            static_local_tokmaxrange.tokmaxrange = @truncate(Ncore);
        }
    }
    {
        i = 0;
        x = a;
        while (i < Ncore) : (i += 1) {
            if (!(tokrange[@bitCast(@as(isize, @intCast(i)))] != null)) {
                tokrange[@bitCast(@as(isize, @intCast(i)))] = @ptrCast(@alignCast(emalloc(@sizeOf(TokRange), 19)));
            }
            tokrange[@bitCast(@as(isize, @intCast(i)))].*.seq = i;
            tokrange[@bitCast(@as(isize, @intCast(i)))].*.from = x;
            {
                j = 0;
                while ((x != null) and (j < span)) : (j += 1) {
                    x = x.*.nxt;
                }
            }
            if (!(x != null)) {
                tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto = b;
            } else {
                tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto = x.*.prv;
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(Ncore - @as(c_int, 1))))].*.upto = b;
    if ((!(a != null) or !(b != null)) or (cobra_texpr != null)) {
        return;
    }
    if (Ncore > @as(c_int, 1)) {
        {
            i = 0;
            while ((verbose == @as(c_int, 1)) and (i < Ncore)) : (i += 1) {
                if ((tokrange[@bitCast(@as(isize, @intCast(i)))].*.from == @as([*c]Prim, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) or (tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto == @as([*c]Prim, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0))))))) {
                    _ = printf("error: tokrange[%d] from (%p) or upto (%p) not set\n", i, @as(?*anyopaque, @ptrCast(@alignCast(tokrange[@bitCast(@as(isize, @intCast(i)))].*.from))), @as(?*anyopaque, @ptrCast(@alignCast(tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto))));
                } else {
                    _ = printf("set %d: %d-%d <%d> (%s:%d - %s:%d) -- %p -> %p\n", i, tokrange[@bitCast(@as(isize, @intCast(i)))].*.from.*.seq, tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto.*.seq, tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto.*.seq - tokrange[@bitCast(@as(isize, @intCast(i)))].*.from.*.seq, tokrange[@bitCast(@as(isize, @intCast(i)))].*.from.*.fnm, tokrange[@bitCast(@as(isize, @intCast(i)))].*.from.*.lnr, tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto.*.fnm, tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto.*.lnr, @as(?*anyopaque, @ptrCast(@alignCast(tokrange[@bitCast(@as(isize, @intCast(i)))].*.from))), @as(?*anyopaque, @ptrCast(@alignCast(tokrange[@bitCast(@as(isize, @intCast(i)))].*.upto))));
                }
            }
        }
    }
}
pub export fn add_stream(arg_pt: [*c]Prim) c_int {
    var pt = arg_pt;
    _ = &pt;
    const static_local_l_bracket = struct {
        var l_bracket: c_short = 0;
    };
    _ = &static_local_l_bracket;
    const static_local_l_curly = struct {
        var l_curly: c_short = 0;
    };
    _ = &static_local_l_curly;
    const static_local_l_roundb = struct {
        var l_roundb: c_short = 0;
    };
    _ = &static_local_l_roundb;
    var notnew: [*c]Prim = plst;
    _ = &notnew;
    var correct: c_int = if (textmode != 0) @as(c_int, 0) else @as(c_int, 1);
    _ = &correct;
    if (verbose > @as(c_int, 1)) {
        if (plst != null) {
            _ = printf("Add Stream %d -- %d :: %s\n", prim.*.lnr, plst.*.lnr, plst.*.txt);
            if ((prim != null) and (pt != null)) {
                _ = printf("pre_: lnr: %d seq: %d -- lnr: %d seq: %d\n", pt.*.lnr - prim.*.lnr, pt.*.seq - prim.*.seq, plst.*.lnr - pt.*.lnr, plst.*.seq - pt.*.seq);
            }
        } else {
            _ = printf("Add Stream\n");
        }
    }
    if (((pt != null) and (plst != null)) and (prim != null)) {
        recycle_token(prim, pt);
        prim = pt;
    }
    ini_pre(0);
    pre[@as(c_int, 0)].lex_bracket = static_local_l_bracket.l_bracket;
    pre[@as(c_int, 0)].lex_curly = static_local_l_curly.l_curly;
    pre[@as(c_int, 0)].lex_roundb = static_local_l_roundb.l_roundb;
    if (!(add_file(@constCast(""), 0, if (plst != null) plst.*.lnr + correct else @as(c_int, 1)) != 0)) {
        if (false) {
            _ = printf("\tNothing to add\n");
        }
        return 0;
    }
    static_local_l_bracket.l_bracket = pre[@as(c_int, 0)].lex_bracket;
    static_local_l_curly.l_curly = pre[@as(c_int, 0)].lex_curly;
    static_local_l_roundb.l_roundb = pre[@as(c_int, 0)].lex_roundb;
    if (pre[@as(c_int, 0)].lex_plst != null) {
        post_process(if (notnew != null) @as(c_int, 0) else @as(c_int, 1));
        set_ranges(prim, plst, 4);
    }
    if (verbose > @as(c_int, 1)) {
        if (plst != null) {
            _ = printf("Done Add Stream %d -- %d :: %s\n", prim.*.lnr, plst.*.lnr, plst.*.txt);
            if ((prim != null) and (pt != null)) {
                _ = printf("post: lnr: %d seq: %d -- lnr: %d seq: %d\n", pt.*.lnr - prim.*.lnr, pt.*.seq - prim.*.seq, plst.*.lnr - pt.*.lnr, plst.*.seq - pt.*.seq);
            }
        } else {
            _ = printf("Done Add Stream\n");
        }
    }
    return 1;
}
pub export fn Nthreads_set(arg_n: c_int) void {
    var n = arg_n;
    _ = &n;
    if (n < @as(c_int, 1)) {
        _ = fprintf(stderr, "error: the number of cores must be positive\n");
        return;
    }
    Ncore = n;
    if (Ncore > N_max) {
        var i: c_int = undefined;
        _ = &i;
        var Npre: [*c][*c]u8 = undefined;
        _ = &Npre;
        Npre = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf([*c]u8), 16)));
        {
            i = 0;
            while (i < Ncore) : (i += 1) {
                Npre[@bitCast(@as(isize, @intCast(i)))] = if (i < N_max) Preproc[@bitCast(@as(isize, @intCast(i)))] else @constCast("");
            }
        }
        N_max = Ncore;
        Preproc = Npre;
    }
}
pub fn Nthreads(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    if (!((if (false) isdigit(@as(uchar, s.*)) else @intFromBool((@as(c_uint, @as(uchar, s.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0)) {
        _ = fprintf(stderr, "error: usage -N[0-9]+\n");
        exit(1);
    }
    Nthreads_set(atoi(s));
}
pub fn preproc_setdefault() callconv(.c) void {
    var i: c_int = undefined;
    _ = &i;
    {
        i = 1;
        while (i < N_max) : (i += 1) {
            Preproc[@bitCast(@as(isize, @intCast(i)))] = Preproc[@as(c_int, 0)];
        }
    }
}
pub fn s_hash(arg_p: [*c]const u8) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var h: c_int = 0;
    _ = &h;
    while (true) {
        h = (h << @intCast(@as(c_int, 1))) ^ @as(c_int, (blk: {
            const ref = &p;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*);
        if (!(@as(c_int, p.*) != @as(c_int, '\x00'))) break;
    }
    return h;
}
pub fn record_typename(arg_c: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    var c = arg_c;
    _ = &c;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [15:0]u8 = "record_typename".*;
    };
    _ = &static_local___func__;
    var t: [*c]Typedef = undefined;
    _ = &t;
    var n: [*c]Stack = undefined;
    _ = &n;
    var p: [*c]u8 = c.*.txt;
    _ = &p;
    var level: u8 = @bitCast(@as(i8, @truncate(c.*.curly)));
    _ = &level;
    var nah: c_int = undefined;
    _ = &nah;
    n = @ptrCast(@alignCast(hmalloc(@sizeOf(Stack), cid, 125)));
    n.*.nm = p;
    n.*.na = s_hash(p);
    nah = n.*.na & (@as(c_int, 512) - @as(c_int, 1));
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1337, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if ((pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))] != null) and (pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))].*.level == @as(c_int, level))) {
        n.*.nxt = pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))].*.lst;
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))].*.lst = n;
    } else {
        t = @ptrCast(@alignCast(hmalloc(@sizeOf(Typedef), cid, 126)));
        t.*.level = level;
        t.*.lst = n;
        t.*.up = pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))];
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))] = t;
    }
}
pub fn is_typename(arg_c: [*c]Prim, arg_cid: c_int) callconv(.c) c_int {
    var c = arg_c;
    _ = &c;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "is_typename".*;
    };
    _ = &static_local___func__;
    var t: [*c]Typedef = undefined;
    _ = &t;
    var s: [*c]Stack = undefined;
    _ = &s;
    var h: c_int = s_hash(c.*.txt);
    _ = &h;
    var nah: c_int = h & (@as(c_int, 512) - @as(c_int, 1));
    _ = &nah;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1358, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        t = pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))];
        while (t != null) : (t = t.*.up) {
            {
                s = t.*.lst;
                while (s != null) : (s = s.*.nxt) {
                    if ((s.*.na == h) and (strcmp(s.*.nm, c.*.txt) == @as(c_int, 0))) {
                        if (false) {
                            _ = printf("%s:%d: typedefname %s\n", c.*.fnm, c.*.lnr, c.*.txt);
                        }
                        return 1;
                    }
                }
            }
        }
    }
    if (@as(c_int, c.*.txt[@as(c_int, 0)]) == @as(c_int, 'u')) {
        if ((((strcmp(&c.*.txt[@as(c_int, 1)], "8") == @as(c_int, 0)) or (strcmp(&c.*.txt[@as(c_int, 1)], "16") == @as(c_int, 0))) or (strcmp(&c.*.txt[@as(c_int, 1)], "32") == @as(c_int, 0))) or (strcmp(&c.*.txt[@as(c_int, 1)], "64") == @as(c_int, 0))) {
            return 1;
        }
    }
    return 0;
}
pub fn scope_up(arg_level: c_int, arg_cid: c_int) callconv(.c) void {
    var level = arg_level;
    _ = &level;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "scope_up".*;
    };
    _ = &static_local___func__;
    var nah: c_int = undefined;
    _ = &nah;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1387, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        nah = 0;
        while (nah < @as(c_int, 512)) : (nah += 1) {
            while ((pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))] != null) and (pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))].*.level > level)) {
                pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))] = pre[@bitCast(@as(isize, @intCast(cid)))].lex_tps[@bitCast(@as(isize, @intCast(nah)))].*.up;
            }
        }
    }
}
pub fn typedefs(arg_cid: c_int) callconv(.c) void {
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "typedefs".*;
    };
    _ = &static_local___func__;
    var p: [*c]Prim = undefined;
    _ = &p;
    var c: [*c]Prim = undefined;
    _ = &c;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1401, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        c = pre[@bitCast(@as(isize, @intCast(cid)))].lex_prim;
        while (c != pre[@bitCast(@as(isize, @intCast(cid)))].lex_plst) : (c = c.*.nxt) {
            if (strcmp(c.*.txt, "}") == @as(c_int, 0)) {
                scope_up(c.*.curly, cid);
                continue;
            }
            if ((strcmp(c.*.typ, "ident") == @as(c_int, 0)) and (is_typename(c, cid) != 0)) {
                c.*.typ = @constCast("type");
            }
            if (strcmp(c.*.txt, "typedef") == @as(c_int, 0)) {
                c = c.*.nxt;
                {
                    p = c;
                    while (p != null) : (p = p.*.nxt) {
                        if (@as(c_int, p.*.curly) > @as(c_int, c.*.curly)) {
                            continue;
                        }
                        if (((strcmp(p.*.txt, ";") == @as(c_int, 0)) or (strcmp(p.*.txt, ",") == @as(c_int, 0))) or (strcmp(p.*.txt, "[") == @as(c_int, 0))) {
                            break;
                        }
                    }
                }
                if (!(p != null) or (strcmp(p.*.txt, ";") != @as(c_int, 0))) {
                    continue;
                }
                p = p.*.prv;
                if (strcmp(p.*.typ, "ident") != @as(c_int, 0)) {
                    continue;
                }
                record_typename(p, cid);
                if (false) {
                    _ = printf("%s == ", p.*.txt);
                    while (c != null) : (c = c.*.nxt) {
                        if (c == p) {
                            break;
                        }
                        _ = printf(" %s", c.*.txt);
                    }
                    _ = printf("\n");
                }
            }
        }
    }
}
pub fn set_par(arg_varname: [*c]const u8, arg_value: [*c]const u8) callconv(.c) void {
    var varname = arg_varname;
    _ = &varname;
    var value = arg_value;
    _ = &value;
    var a: [*c]ArgList = undefined;
    _ = &a;
    {
        a = cl_var;
        while (a != null) : (a = a.*.nxt) {
            if (strcmp(a.*.nm, varname) == @as(c_int, 0)) {
                a.*.s = @ptrCast(@alignCast(emalloc(strlen(value) +% @as(usize, 1), 22)));
                _ = strcpy(a.*.s, value);
                return;
            }
        }
    }
    a = @ptrCast(@alignCast(emalloc(@sizeOf(ArgList), 20)));
    a.*.nm = @ptrCast(@alignCast(emalloc(strlen(varname) +% @as(usize, 1), 21)));
    _ = strcpy(a.*.nm, varname);
    a.*.s = @ptrCast(@alignCast(emalloc(strlen(value) +% @as(usize, 1), 22)));
    _ = strcpy(a.*.s, value);
    a.*.nxt = cl_var;
    cl_var = a;
}
pub fn usage(arg_s: [*c]u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    _ = fprintf(stderr, "%s %s\n", progname, @constCast("Version 5.4 - 13 April 2026"));
    _ = fprintf(stderr, "unrecognized option -'%s'\n", s);
    _ = fprintf(stderr, "usage: %s [-option]* [file]*\n", progname);
    _ = fprintf(stderr, "\t-Ada                -- recognize Ada keywords (implies -nocpp)\n");
    _ = fprintf(stderr, "\t-allheaderfiles     -- process all header files (also system headers)\n");
    _ = fprintf(stderr, "\t-C++                -- recognize C++ keywords\n");
    _ = fprintf(stderr, "\t-c \"commands\"       -- execute commands and stop (cf -e, -f)\n");
    _ = fprintf(stderr, "\t-c \"m /regex; p\"     -- find tokens matching a regular expr\n");
    _ = fprintf(stderr, "\t-comments           -- deprecated (see Comment Handling in the command 'help' response)\n");
    _ = fprintf(stderr, "\t-configure dir      -- set and remember the name for the Cobra installation directory\n");
    _ = fprintf(stderr, "\t-cpp                -- enable C preprocessing%s\n", if (no_cpp != 0) @constCast("") else @constCast(" (default)"));
    _ = fprintf(stderr, "\t-cpp=clang          -- enable C preprocessing and use clang instead of gcc\n");
    _ = fprintf(stderr, "\t-d and -v -d        -- debug cobra inline program executions\n");
    _ = fprintf(stderr, "\t-echo               -- echo script command names when called (eg from query libraries)\n");
    _ = fprintf(stderr, "\t-eof                -- omit EOF tokens at the end of files\n");
    _ = fprintf(stderr, "\t-eol                -- add EOL tokens at all newlines\n");
    _ = fprintf(stderr, "\t-e name             -- print lines with tokens matching name\n");
    _ = fprintf(stderr, "\t-e \"token_expr\"     -- print lines matching a token_expr (cf -view)\n");
    _ = fprintf(stderr, "\t                       use meta-symbols: ( | ) . * + ?\n");
    _ = fprintf(stderr, "\t                       use ^name for not-matching name\n");
    _ = fprintf(stderr, "\t                       var-binding:   name:@ident\n");
    _ = fprintf(stderr, "\t                       var-reference: :name\n");
    _ = fprintf(stderr, "\t                       same as -re, -regex,-expr, see also -pe\n");
    _ = fprintf(stderr, "\t-f file             -- execute commands from file and stop (cf -view)\n");
    _ = fprintf(stderr, "\t-F file             -- read file names to process from file instead of command line (see also -recursive)\n");
    _ = fprintf(stderr, "\t-global             -- allow pattern matches (pe) to cross file boundaries\n");
    _ = fprintf(stderr, "\t-html               -- recognize html tags\n");
    _ = fprintf(stderr, "\t-i                  -- reserved for tgrep\n");
    _ = fprintf(stderr, "\t-Idir, -Dstr, -Ustr -- preprocessing directives\n");
    _ = fprintf(stderr, "\t-Java               -- recognize Java keywords\n");
    _ = fprintf(stderr, "\t-json               -- generate json output for -pattern/-pe matches (only)\n");
    _ = fprintf(stderr, "\t-json+              -- generate more detailed json output for -pattern/-pe matches\n");
    _ = fprintf(stderr, "\t-l or -lib          -- list available predefined cobra -f checks\n");
    _ = fprintf(stderr, "\t-MaxMem N           -- set the maximum memory use to N MB (default: 24000)\n");
    _ = fprintf(stderr, "\t-m or -macros       -- parse text of macros (requires no -cpp)\n");
    _ = fprintf(stderr, "\t-n or -nocpp        -- disable all cpp preprocessing%s\n", if (!(no_cpp != 0)) @constCast("") else @constCast(" (default)"));
    _ = fprintf(stderr, "\t-noecho             -- do not echo typed characters\n");
    _ = fprintf(stderr, "\t-noqualifiers       -- do not tag qualifiers\n");
    _ = fprintf(stderr, "\t-noheaderfiles      -- do not process header files\n");
    _ = fprintf(stderr, "\t-nostream           -- do not enable default input streaming when reading from stdin\n");
    _ = fprintf(stderr, "\t-notypedefs         -- do not process typedefs\n");
    _ = fprintf(stderr, "\t-notypes            -- do not tag type names\n");
    _ = fprintf(stderr, "\t-Nn                 -- use n threads\n");
    _ = fprintf(stderr, "\t-pattern \"tokens\"   -- (or -pat) like -expr but simplified: (|)+? are regular symbols\n");
    _ = fprintf(stderr, "\t-pe \"tokens\"        -- same as -pattern: pattern expression matching\n");
    _ = fprintf(stderr, "\t                       (|)+? can be turned back into meta-symbols by preceding them with \\\n");
    _ = fprintf(stderr, "\t                       * and ] are meta-symbols unless preceded by a space\n");
    _ = fprintf(stderr, "\t                       [ is a meta-symbol unless followed by a space\n");
    _ = fprintf(stderr, "\t                       a tokenpattern preceded by / is a regular expr, escape with \\\n");
    _ = fprintf(stderr, "\t-preserve           -- preserve temporary files in /tmp\n");
    _ = fprintf(stderr, "\t-prune              -- after reading in files, remove code between #if 0 and #endif\\\n");
    _ = fprintf(stderr, "\t-Python             -- recognize Python keywords\n");
    _ = fprintf(stderr, "\t-quiet              -- do not print script commands executed or nr of matches\n");
    _ = fprintf(stderr, "\t-recursive \"pattern\" -- use find on pattern to populate a list of files to process (see also -F)\n");
    _ = fprintf(stderr, "\t                        eg -recursive '*.[ch]' or -recursive '*.java'\n");
    _ = fprintf(stderr, "\t-regex \"expr\"       -- see -e\n");
    _ = fprintf(stderr, "\t-runtimes           -- report runtimes of commands executed, if >1s\n");
    _ = fprintf(stderr, "\t-solo               -- run a cobra inline program without input files\n");
    _ = fprintf(stderr, "\t-scrub              -- produce output in scrub-format\n");
    _ = fprintf(stderr, "\t-seed file          -- read JSON formatted output from file to seed initial pattern sets\n");
    _ = fprintf(stderr, "\t-showprog           -- show a dot graph of the code generated for the first inline program\n");
    _ = fprintf(stderr, "\t-stream N           -- set stdin stream buffer-limit to N  (default %d)\n", stream_lim);
    _ = fprintf(stderr, "\t-stream_margin N    -- set stdin window margin to N tokens (default %d)\n", stream_margin);
    _ = fprintf(stderr, "\t-stream_override    -- override warning about a non-streamable script\n");
    _ = fprintf(stderr, "\t-terse              -- disable output from d, l, and p commands, implies -quiet\n");
    _ = fprintf(stderr, "\t-text               -- no token types, just text-strings and symbols\n");
    _ = fprintf(stderr, "\t-tgrep              -- reserved for tgrep\n");
    _ = fprintf(stderr, "\t-tok                -- only tokenize the input\n");
    _ = fprintf(stderr, "\t-u                  -- reserved for tgrep\n");
    _ = fprintf(stderr, "\t-version            -- print version number and exit\n");
    _ = fprintf(stderr, "\t-v                  -- more verbose\n");
    _ = fprintf(stderr, "\t-view -f file       -- show dot-graph of DFA(s) of inline program(s)\n");
    _ = fprintf(stderr, "\t-view -e  \"token_expr\" -- show dot-graph of NDFA for expr\n");
    _ = fprintf(stderr, "\t-view -pe \"token_expr\" -- show dot-graph of NDFA for pattern expr\n");
    _ = fprintf(stderr, "\t-V                  -- print version number and exit\n");
    _ = fprintf(stderr, "\t-var name=value     -- set name in def-script to value (cf. -f)\n");
    _ = fprintf(stderr, "all arguments starting with -- are passed to standalone backends, e.g. --debug\n");
    return 1;
}
pub export fn list_checkers() void {
    var buf: [1024]u8 = undefined;
    _ = &buf;
    _ = printf("predefined checks include:\n");
    _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buf))))), 0, @sizeOf(@TypeOf(buf)));
    _ = snprintf(@ptrCast(@alignCast(&buf)), @sizeOf(@TypeOf(buf)), "ls %s/main > ._cobra_tmp_", C_BASE);
    if (system(@ptrCast(@alignCast(&buf))) >= @as(c_int, 0)) {
        _ = snprintf(@ptrCast(@alignCast(&buf)), @sizeOf(@TypeOf(buf)), "sort ._cobra_tmp_ | grep -v -e .def$ | sed 's;^;  ;'");
        if (system(@ptrCast(@alignCast(&buf))) < @as(c_int, 0)) {
            perror("lib");
        }
    }
    _ = unlink("._cobra_tmp_");
}
pub fn get_work(arg_cid: c_int) callconv(.c) [*c]u8 {
    var cid = arg_cid;
    _ = &cid;
    var s: [*c]u8 = undefined;
    _ = &s;
    do_lock(cid, 5);
    s = get_file(cid);
    do_unlock(cid, 5);
    return s;
}
pub fn one_core(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "one_core".*;
    };
    _ = &static_local___func__;
    var i: [*c]c_int = undefined;
    _ = &i;
    var cid: c_int = undefined;
    _ = &cid;
    var s: [*c]u8 = undefined;
    _ = &s;
    var op: [*c]u8 = undefined;
    _ = &op;
    i = @ptrCast(@alignCast(arg));
    cid = i.*;
    _ = (cid < N_max) or ((blk: {
        __assert_fail("cid < N_max", "reference/upstream/src/cobra_prep.c", 1587, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    op = Preproc[@bitCast(@as(isize, @intCast(cid)))];
    while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = get_work(cid);
        s = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        _ = add_file(s, cid, 1);
        Preproc[@bitCast(@as(isize, @intCast(cid)))] = op;
    }
    if (handle_typedefs != 0) {
        typedefs(cid);
    }
    return null;
}
pub fn renumber(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    var arg = arg_arg;
    _ = &arg;
    var i: [*c]c_int = undefined;
    _ = &i;
    var cid: c_int = undefined;
    _ = &cid;
    var start: c_int = undefined;
    _ = &start;
    var c: [*c]Prim = undefined;
    _ = &c;
    i = @ptrCast(@alignCast(arg));
    cid = i.*;
    start = pass_arg[@bitCast(@as(isize, @intCast(cid)))].start_nr;
    {
        c = pre[@bitCast(@as(isize, @intCast(cid)))].lex_prim;
        while (c != null) : (c = c.*.nxt) {
            c.*.seq = blk: {
                const ref = &start;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            };
            if (c == pre[@bitCast(@as(isize, @intCast(cid)))].lex_plst) {
                break;
            }
        }
    }
    return null;
}
pub fn ini_files(arg_argc: c_int, arg_argv: [*c][*c]u8) callconv(.c) void {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    var op: [*c]u8 = Preproc[@as(c_int, 0)];
    _ = &op;
    if (verbose != 0) {
        _ = printf("%d files, using %d cores\n", argc, Ncore);
    }
    argv += 1;
    while ((blk: {
        const ref = &argc;
        ref.* -= 1;
        break :blk ref.*;
    }) > @as(c_int, 0)) {
        rem_file((blk: {
            const ref = &argv;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*, 0);
        Preproc[@as(c_int, 0)] = op;
    }
}
pub export fn get_preproc(arg_cid: c_int) [*c]u8 {
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "get_preproc".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < N_max)) or ((blk: {
        __assert_fail("cid >= 0 && cid < N_max", "reference/upstream/src/cobra_prep.c", 1638, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    return Preproc[@bitCast(@as(isize, @intCast(cid)))];
}
pub export fn set_preproc(arg_s: [*c]u8, arg_cid: c_int) void {
    var s = arg_s;
    _ = &s;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "set_preproc".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < N_max)) or ((blk: {
        __assert_fail("cid >= 0 && cid < N_max", "reference/upstream/src/cobra_prep.c", 1645, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    Preproc[@bitCast(@as(isize, @intCast(cid)))] = s;
}
pub export fn ini_par() void {
    const static_local_t_idmax = struct {
        var t_idmax: c_short = 0;
    };
    _ = &static_local_t_idmax;
    const static_local_passmax = struct {
        var passmax: c_short = 0;
    };
    _ = &static_local_passmax;
    const static_local_premax = struct {
        var premax: c_short = 0;
    };
    _ = &static_local_premax;
    if (!(t_id != null) or (Ncore > @as(c_int, static_local_t_idmax.t_idmax))) {
        t_id = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf(pthread_t), 23)));
        if (Ncore > @as(c_int, static_local_t_idmax.t_idmax)) {
            static_local_t_idmax.t_idmax = @truncate(Ncore);
        }
    }
    if (!(pass_arg != null) or (Ncore > @as(c_int, static_local_passmax.passmax))) {
        pass_arg = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf(Pass), 24)));
        if (Ncore > @as(c_int, static_local_passmax.passmax)) {
            static_local_passmax.passmax = @truncate(Ncore);
        }
    }
    if (!(pre != null) or (Ncore > @as(c_int, static_local_premax.premax))) {
        pre = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf(Pre), 25)));
        if (Ncore > @as(c_int, static_local_premax.premax)) {
            static_local_premax.premax = @truncate(Ncore);
        }
    }
}
pub export fn par_scan() void {
    var i: c_int = undefined;
    _ = &i;
    var cid: c_int = undefined;
    _ = &cid;
    var n_s: c_int = undefined;
    _ = &n_s;
    ini_par();
    if (verbose > @as(c_int, 1)) {
        _ = printf("parse\n");
    }
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            pass_arg[@bitCast(@as(isize, @intCast(i)))].who = i;
            start_timer(i);
            _ = pthread_create(&t_id[@bitCast(@as(isize, @intCast(i)))], null, one_core, @ptrCast(@alignCast(&pass_arg[@bitCast(@as(isize, @intCast(i)))].who)));
        }
    }
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            _ = pthread_join(t_id[@bitCast(@as(isize, @intCast(i)))], null);
            stop_timer(i, 0, "E");
        }
    }
    if (verbose > @as(c_int, 1)) {
        _ = printf("renumber\n");
    }
    {
        cid = blk: {
            const tmp = @as(c_int, 0);
            n_s = tmp;
            break :blk tmp;
        };
        while (cid < Ncore) : (cid += 1) {
            if (verbose > @as(c_int, 1)) {
                _ = printf("%d\t%d\n", cid, n_s);
            }
            pass_arg[@bitCast(@as(isize, @intCast(cid)))].start_nr = n_s;
            n_s += if (pre[@bitCast(@as(isize, @intCast(cid)))].lex_plst != null) pre[@bitCast(@as(isize, @intCast(cid)))].lex_plst.*.seq + @as(c_int, 1) else @as(c_int, 0);
        }
    }
    if (verbose > @as(c_int, 1)) {
        _ = printf("total:\t%d\n", n_s);
    }
    {
        i = 1;
        while (i < Ncore) : (i += 1) {
            pass_arg[@bitCast(@as(isize, @intCast(i)))].who = i;
            _ = pthread_create(&t_id[@bitCast(@as(isize, @intCast(i)))], null, renumber, @ptrCast(@alignCast(&pass_arg[@bitCast(@as(isize, @intCast(i)))].who)));
        }
    }
    {
        i = 1;
        while (i < Ncore) : (i += 1) {
            _ = pthread_join(t_id[@bitCast(@as(isize, @intCast(i)))], null);
        }
    }
}
pub export fn strip_directives(arg_f: [*c]u8, arg_cid: c_int) [*c]u8 {
    var f = arg_f;
    _ = &f;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [16:0]u8 = "strip_directives".*;
    };
    _ = &static_local___func__;
    var ptr: [*c]u8 = f;
    _ = &ptr;
    var n: c_int = @bitCast(@as(c_uint, @truncate(strlen(f))));
    _ = &n;
    _ = ((cid >= @as(c_int, 0)) and (cid < N_max)) or ((blk: {
        __assert_fail("cid >= 0 && cid < N_max", "reference/upstream/src/cobra_prep.c", 1716, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    while ((@as(c_int, ptr.*) == @as(c_int, ' ')) or (@as(c_int, ptr.*) == @as(c_int, '\t'))) {
        ptr += 1;
    }
    n -= 1;
    while ((n >= @as(c_int, 0)) and ((@as(c_int, f[@bitCast(@as(isize, @intCast(n)))]) == @as(c_int, ' ')) or (@as(c_int, f[@bitCast(@as(isize, @intCast(n)))]) == @as(c_int, '\t')))) {
        f[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &n;
                const tmp = ref.*;
                ref.* -= 1;
                break :blk tmp;
            })))
        ] = '\x00';
    }
    while (true) {
        ptr = strrchr(ptr, ' ');
        if (!(ptr != null)) {
            break;
        }
        if (@as(c_int, (ptr - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '\\')) {
            ptr -= 1;
        }
        if (!(@as(c_int, ptr.*) == @as(c_int, '\\'))) break;
    }
    if ((ptr != null) and (@as(c_int, ptr.*) == @as(c_int, ' '))) {
        ptr.* = '\x00';
        if (strchr(f, '-') != null) {
            if (((strstr(f, "-D") != null) or (strstr(f, "-I") != null)) or (strstr(f, "-U") != null)) {
                Preproc[@bitCast(@as(isize, @intCast(cid)))] = f;
            }
            f = ptr + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        } else {
            ptr.* = ' ';
        }
    }
    if (verbose != 0) {
        _ = printf("prep: '%s' file: '%s'\n", Preproc[@bitCast(@as(isize, @intCast(cid)))], f);
    }
    return f;
}
pub fn seq_scan(arg_argc: c_int, arg_argv: [*c][*c]u8) callconv(.c) void {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    var i: c_int = undefined;
    _ = &i;
    var @"fn": [*c]u8 = undefined;
    _ = &@"fn";
    var op: [*c]u8 = Preproc[@as(c_int, 0)];
    _ = &op;
    if (verbose > @as(c_int, 1)) {
        _ = printf("parse\n");
    }
    start_timer(0);
    {
        i = 1;
        while (i < argc) : (i += 1) {
            @"fn" = strip_directives(argv[@bitCast(@as(isize, @intCast(i)))], 0);
            _ = add_file(@"fn", 0, 1);
            Preproc[@as(c_int, 0)] = op;
        }
    }
    stop_timer(0, 0, "G");
}
pub fn prep_args(arg_f: [*c]const u8, arg_ac: [*c]c_int) callconv(.c) [*c][*c]u8 {
    var f = arg_f;
    _ = &f;
    var ac = arg_ac;
    _ = &ac;
    var fd: [*c]FILE = undefined;
    _ = &fd;
    var q: [*c]u8 = undefined;
    _ = &q;
    var aa: [*c][*c]u8 = undefined;
    _ = &aa;
    var buf: [512]u8 = undefined;
    _ = &buf;
    var n: c_int = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    ac.* = 0;
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(f, "r");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        return null;
    }
    while (fgets(@ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))), fd) != null) {
        if (@as(c_int, buf[@as(c_int, 0)]) != @as(c_int, '#')) {
            cnt += 1;
        }
    }
    _ = fclose(fd);
    aa = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, cnt + @as(c_int, 1)))) *% @sizeOf([*c]u8), 111)));
    aa[@as(c_int, 0)] = progname;
    if (cnt == @as(c_int, 0)) {
        ac.* = 1;
        return aa;
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(f, "r");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        return null;
    }
    {
        n = 1;
        while (n <= cnt) : (n += 1) {
            if (!(fgets(@ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))), fd) != null)) {
                _ = fclose(fd);
                return null;
            }
            if (@as(c_int, buf[@as(c_int, 0)]) == @as(c_int, '#')) {
                n -= 1;
                continue;
            }
            while (((blk: {
                const tmp = strchr(@ptrCast(@alignCast(&buf)), '\n');
                q = tmp;
                break :blk tmp;
            }) != null) or ((blk: {
                const tmp = strchr(@ptrCast(@alignCast(&buf)), '\r');
                q = tmp;
                break :blk tmp;
            }) != null)) {
                q.* = '\x00';
            }
            aa[@bitCast(@as(isize, @intCast(n)))] = @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&buf))) +% @as(usize, 1), 111)));
            _ = strcpy(aa[@bitCast(@as(isize, @intCast(n)))], @ptrCast(@alignCast(&buf)));
        }
    }
    _ = fclose(fd);
    ac.* = cnt + @as(c_int, 1);
    return aa;
}
pub fn check_negations(arg_p: [*c]u8) callconv(.c) [*c]u8 {
    var p = arg_p;
    _ = &p;
    var m: [*c]u8 = undefined;
    _ = &m;
    var n: [*c]u8 = undefined;
    _ = &n;
    if (strlen(p) == @as(usize, 0)) {
        return p;
    }
    m = blk: {
        const tmp = @as([*c]u8, @ptrCast(@alignCast(emalloc((@as(usize, 2) *% strlen(p)) +% @as(usize, 1), 110))));
        n = tmp;
        break :blk tmp;
    };
    while (@as(c_int, p.*) != @as(c_int, '\x00')) {
        (blk: {
            const ref = &n;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).* = p.*;
        if (@as(c_int, p.*) == @as(c_int, '^')) {
            p += 1;
            blk: {
                switch (@as(c_int, p.*)) {
                    @as(c_int, '('), @as(c_int, ')'), @as(c_int, '|'), @as(c_int, '.'), @as(c_int, '*'), @as(c_int, '+'), @as(c_int, '?') => {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\\';
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = p.*;
                        break :blk;
                    },
                    else => {
                        p -= 1;
                        break :blk;
                    },
                }
            }
        }
        p += 1;
    }
    n.* = '\x00';
    return m;
}
pub export fn unquoted(arg_p: [*c]u8) [*c]u8 {
    var p = arg_p;
    _ = &p;
    var len: c_int = @bitCast(@as(c_uint, @truncate(strlen(p))));
    _ = &len;
    if (((@as(c_int, p.*) == @as(c_int, '\'')) or (@as(c_int, p.*) == @as(c_int, '"'))) and (@as(c_int, p[@bitCast(@as(isize, @intCast(len - @as(c_int, 1))))]) == @as(c_int, p.*))) {
        p[@bitCast(@as(isize, @intCast(len - @as(c_int, 1))))] = '\x00';
        p += 1;
    }
    return check_negations(p);
}
pub export fn pattern(arg_p: [*c]u8) [*c]u8 {
    var p = arg_p;
    _ = &p;
    var n: [*c]u8 = @ptrCast(@alignCast(emalloc((@as(usize, 2) *% strlen(p)) +% @as(usize, 1), 26)));
    _ = &n;
    var m: [*c]u8 = n;
    _ = &m;
    var q: [*c]u8 = p;
    _ = &q;
    var len: c_int = undefined;
    _ = &len;
    var inrange: c_int = 0;
    _ = &inrange;
    while (__isspace(@as(uchar, p.*)) != 0) {
        p += 1;
    }
    len = @bitCast(@as(c_uint, @truncate(strlen(p))));
    if (((@as(c_int, p.*) == @as(c_int, '\'')) or (@as(c_int, p.*) == @as(c_int, '"'))) and (@as(c_int, p[@bitCast(@as(isize, @intCast(len - @as(c_int, 1))))]) == @as(c_int, p.*))) {
        p[@bitCast(@as(isize, @intCast(len - @as(c_int, 1))))] = '\x00';
        p += 1;
        len -= 2;
    }
    while (len > @as(c_int, 0)) {
        blk: {
            switch (@as(c_int, p.*)) {
                @as(c_int, '\\') => {
                    blk_1: {
                        switch (@as(c_int, (p + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) {
                            @as(c_int, '('), @as(c_int, ')'), @as(c_int, '|'), @as(c_int, '+'), @as(c_int, '?') => {
                                p += 1;
                                break :blk_1;
                            },
                            else => {
                                (blk_2: {
                                    const ref = &n;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk_2 tmp;
                                }).* = (blk_2: {
                                    const ref = &p;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk_2 tmp;
                                }).*;
                            },
                        }
                    }
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    len -= 2;
                    break :blk;
                },
                @as(c_int, '{'), @as(c_int, '}') => {
                    if (@as(c_int, (p - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, ' ')) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = ' ';
                    }
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    if (@as(c_int, p.*) != @as(c_int, ' ')) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = ' ';
                    }
                    len -= 1;
                    break :blk;
                },
                @as(c_int, '('), @as(c_int, ')'), @as(c_int, '|') => {
                    if (@as(c_int, (p - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, ' ')) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = ' ';
                    }
                    if (!(inrange != 0)) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\\';
                    }
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    if (@as(c_int, p.*) != @as(c_int, ' ')) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = ' ';
                    }
                    len -= 1;
                    break :blk;
                },
                @as(c_int, '+'), @as(c_int, '?') => {
                    if (!(inrange != 0)) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\\';
                    }
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    if (@as(c_int, p.*) != @as(c_int, ' ')) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = ' ';
                    }
                    len -= 1;
                    break :blk;
                },
                @as(c_int, ']') => {
                    if ((p == q) or (@as(c_int, (p - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, ' '))) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\\';
                    } else {
                        inrange -= 1;
                    }
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    len -= 1;
                    break :blk;
                },
                @as(c_int, '*') => {
                    if ((p == q) or ((@as(c_int, (p - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, ' ')) and !(inrange != 0))) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\\';
                    }
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    len -= 1;
                    break :blk;
                },
                @as(c_int, '[') => {
                    if (@as(c_int, (p + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, ' ')) {
                        (blk_1: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\\';
                    } else {
                        inrange += 1;
                    }
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    len -= 1;
                    break :blk;
                },
                else => {
                    (blk_1: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).* = (blk_1: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    }).*;
                    len -= 1;
                    break :blk;
                },
            }
        }
    }
    var e: [*c]u8 = q;
    _ = &e;
    inrange = 0;
    q = m;
    var cnt1: c_int = 0;
    _ = &cnt1;
    var cnt2: c_int = 0;
    _ = &cnt2;
    while (@as(c_int, q.*) != @as(c_int, '\x00')) {
        if ((@as(c_int, q.*) == @as(c_int, '[')) and (@as(c_int, (q - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\\'))) {
            inrange += 1;
        } else if ((@as(c_int, q.*) == @as(c_int, ']')) and (@as(c_int, (q - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\\'))) {
            inrange -= 1;
        }
        if (!(inrange != 0)) if (((@as(c_int, q.*) == @as(c_int, '(')) or (@as(c_int, q.*) == @as(c_int, ')'))) and ((q == m) or (@as(c_int, (q - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\\')))) {
            if (@as(c_int, q.*) == @as(c_int, '(')) {
                cnt1 += 1;
            } else {
                cnt2 += 1;
            }
        };
        q += 1;
    }
    if (cnt1 != cnt2) {
        _ = fprintf(stderr, "error: the number of \\( (%d) and \\) (%d) meta-symbols don't match\n", cnt1, cnt2);
        _ = fprintf(stderr, "input: %s\n", e);
        return null;
    }
    return m;
}
pub fn set_base() callconv(.c) c_int {
    var fd: [*c]FILE = undefined;
    _ = &fd;
    var h: [*c]u8 = undefined;
    _ = &h;
    var f: [*c]u8 = undefined;
    _ = &f;
    var buf: [1024]u8 = undefined;
    _ = &buf;
    var n: c_int = undefined;
    _ = &n;
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = getenv("C_TMP");
        h = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        C_TMP = @ptrCast(@alignCast(emalloc(strlen(h) +% @as(usize, 1), 27)));
        _ = strcpy(C_TMP, h);
        if (verbose != 0) {
            _ = printf("cobra: using env variable $C_TMP=%s\n", C_TMP);
        }
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = getenv("C_BASE");
        h = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        C_BASE = @ptrCast(@alignCast(emalloc(strlen(h) +% @as(usize, 1), 28)));
        _ = strcpy(C_BASE, h);
        if (verbose != 0) {
            _ = printf("cobra: using env variable $C_BASE=%s\n", C_BASE);
        }
        return @intFromBool(strlen(C_BASE) > @as(usize, 1));
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = getenv("HOME");
        h = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        return 0;
    }
    n = @bitCast(@as(c_uint, @truncate((strlen(h) +% strlen("/.cobra")) +% @as(usize, 1))));
    f = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 29)));
    _ = snprintf(f, @bitCast(@as(c_long, n)), "%s/.cobra", h);
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(f, "r");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        return 0;
    }
    while (@as(?*anyopaque, @ptrCast(@alignCast(fgets(@ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))), fd)))) != @as(?*anyopaque, null)) {
        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strrchr(@ptrCast(@alignCast(&buf)), '\n');
            h = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) {
            h.* = '\x00';
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strrchr(@ptrCast(@alignCast(&buf)), '\r');
            h = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) {
            h.* = '\x00';
        }
        if (strncmp(@ptrCast(@alignCast(&buf)), "Rules:", 6) == @as(c_int, 0)) {
            h = &buf[@as(c_int, 6)];
            while ((@as(c_int, @as(uchar, h.*)) == @as(c_int, ' ')) or (@as(c_int, @as(uchar, h.*)) == @as(c_int, '\t'))) {
                h += 1;
            }
            C_BASE = @ptrCast(@alignCast(emalloc(strlen(h) +% @as(usize, 1), 30)));
            _ = strcpy(C_BASE, h);
        }
        if (strncmp(@ptrCast(@alignCast(&buf)), "ncore:", 6) == @as(c_int, 0)) {
            h = &buf[@as(c_int, 6)];
            while ((@as(c_int, @as(uchar, h.*)) == @as(c_int, ' ')) or (@as(c_int, @as(uchar, h.*)) == @as(c_int, '\t'))) {
                h += 1;
            }
            Ncore = atoi(h);
        }
    }
    _ = fclose(fd);
    return @intFromBool(strlen(C_BASE) > @as(usize, 1));
}
pub fn do_configure(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var fd: [*c]FILE = undefined;
    _ = &fd;
    var h: [*c]u8 = undefined;
    _ = &h;
    var f: [*c]u8 = undefined;
    _ = &f;
    if (!(s != null) or (strlen(s) == @as(usize, 0))) {
        _ = fprintf(stderr, "usage: cobra -configure dirname\n");
        return 1;
    }
    f = @ptrCast(@alignCast(emalloc((strlen(s) +% strlen("/basic.cobra")) +% @as(usize, 1), 31)));
    _ = sprintf(f, "%s/basic.cobra", s);
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(s, "r");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        _ = fprintf(stderr, "cobra: cannot find '%s/basic.cobra'\n", s);
        __zibra_label("F");
        _ = fprintf(stderr, "cobra: configuration failed\n");
        return 1;
    }
    _ = fclose(fd);
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = getenv("HOME");
        h = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        _ = fprintf(stderr, "cobra: env variable $HOME not set\n");
        __zibra_goto("F");
    }
    f = @ptrCast(@alignCast(emalloc((strlen(h) +% strlen("/.cobra")) +% @as(usize, 1), 32)));
    _ = sprintf(f, "%s/.cobra", h);
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(f, "w");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        perror("fopen");
        _ = fprintf(stderr, "cobra: cannot create ~/.cobra\n");
        __zibra_goto("F");
    }
    _ = fprintf(fd, "Rules: %s/rules\n", s);
    _ = fprintf(fd, "# ncore: 1\n");
    _ = fclose(fd);
    _ = fprintf(stderr, "cobra: configuration completed\n");
    return 0;
}
pub export fn main(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    var i: c_int = undefined;
    _ = &i;
    progname = @ptrCast(@alignCast(emalloc(strlen(argv[@as(c_int, 0)]) +% @as(usize, 1), 112)));
    _ = strcpy(progname, argv[@as(c_int, 0)]);
    Preproc = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, N_max))) *% @sizeOf([*c]u8), 112)));
    {
        i = 0;
        while (i < N_max) : (i += 1) {
            Preproc[@bitCast(@as(isize, @intCast(i)))] = @constCast("");
        }
    }
    while ((argc > @as(c_int, 1)) and (@as(c_int, argv[@as(c_int, 1)][@as(c_int, 0)]) == @as(c_int, '-'))) {
        blk: {
            switch (@as(c_int, argv[@as(c_int, 1)][@as(c_int, 1)])) {
                @as(c_int, 'A'), @as(c_int, 'a') => {
                    if ((strcmp(argv[@as(c_int, 1)], "-ada") == @as(c_int, 0)) or (strcmp(argv[@as(c_int, 1)], "-Ada") == @as(c_int, 0))) {
                        ada = blk_1: {
                            const tmp = @as(c_int, 1);
                            no_cpp = tmp;
                            break :blk_1 tmp;
                        };
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-allheaderfiles") == @as(c_int, 0)) {
                        all_headers = 1;
                        no_cpp = 0;
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 'C'), @as(c_int, 'c') => {
                    if ((strcmp(argv[@as(c_int, 1)], "-c++") == @as(c_int, 0)) or (strcmp(argv[@as(c_int, 1)], "-C++") == @as(c_int, 0))) {
                        cplusplus = 1;
                        CPP = @constCast("g++");
                        lang = @constCast("c++");
                        break :blk;
                    }
                    if (strncmp(argv[@as(c_int, 1)], "-cpp", 4) == @as(c_int, 0)) {
                        no_cpp = 0;
                        if ((@as(c_int, argv[@as(c_int, 1)][@as(c_int, 4)]) == @as(c_int, '=')) and (strlen(argv[@as(c_int, 1)]) > @as(usize, 6))) {
                            _ = fprintf(stderr, "setting preprocessor to '%s'\n", &argv[@as(c_int, 1)][@as(c_int, 5)]);
                            CPP = &argv[@as(c_int, 1)][@as(c_int, 5)];
                        }
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-comments") == @as(c_int, 0)) {
                        if (verbose != 0) {
                            _ = fprintf(stderr, "warning: -comments is decprecated (ignored)\n");
                        }
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-configure") == @as(c_int, 0)) {
                        if (argc <= @as(c_int, 2)) {
                            _ = fprintf(stderr, "error: missing argument for '%s'\n", @constCast("-configure"));
                            return usage(argv[@as(c_int, 1)]);
                        }
                        return do_configure(argv[@as(c_int, 2)]);
                    }
                    if ((strncmp(argv[@as(c_int, 1)], "-cwe", 4) == @as(c_int, 0)) and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(progname, "cwe")))) != @as(?*anyopaque, null))) {
                        argv[@as(c_int, 1)] += 1;
                        __zibra_goto("cwe_mode");
                    }
                    if (argc <= @as(c_int, 2)) {
                        _ = fprintf(stderr, "error: missing argument for '%s'\n", @constCast("-c"));
                        return usage(argv[@as(c_int, 1)]);
                    }
                    cobra_commands = argv[@as(c_int, 2)];
                    no_match = 1;
                    argc -= 1;
                    argv += 1;
                    break :blk;
                },
                @as(c_int, 'd') => {
                    if (verbose != 0) {
                        p_debug = 2;
                    } else {
                        p_debug = 1;
                    }
                    break :blk;
                },
                @as(c_int, 'D') => {
                    add_preproc(argv[@as(c_int, 1)]);
                    break :blk;
                },
                @as(c_int, 'e') => {
                    if (strcmp(argv[@as(c_int, 1)], "-eol") == @as(c_int, 0)) {
                        eol = @as(c_int, 1) - eol;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-eof") == @as(c_int, 0)) {
                        eof = @as(c_int, 1) - eof;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-echo") == @as(c_int, 0)) {
                        echo = 1;
                        break :blk;
                    }
                    __zibra_label("RegEx");
                    no_match = 1;
                    if (argc <= @as(c_int, 2)) {
                        _ = fprintf(stderr, "error: missing argument for '%s'\n", @constCast("-e -re or -regex"));
                        return usage(argv[@as(c_int, 1)]);
                    }
                    cobra_texpr = check_negations(argv[@as(c_int, 2)]);
                    argc -= 1;
                    argv += 1;
                    if (view != 0) {
                        p_debug = 5;
                    }
                    break :blk;
                },
                @as(c_int, 'f') => {
                    if (argc <= @as(c_int, 2)) {
                        _ = fprintf(stderr, "error: missing argument for '%s'\n", @constCast("-f"));
                        return usage(argv[@as(c_int, 1)]);
                    }
                    cobra_target = argv[@as(c_int, 2)];
                    argc -= 1;
                    argv += 1;
                    no_match = 1;
                    if (view != 0) {
                        if (verbose != 0) {
                            p_debug = 3;
                        } else {
                            p_debug = 4;
                        }
                    }
                    break :blk;
                },
                @as(c_int, 'F') => {
                    if (argc <= @as(c_int, 2)) {
                        _ = fprintf(stderr, "error: missing argument for '%s'\n", @constCast("-F"));
                        return usage(argv[@as(c_int, 1)]);
                    }
                    file_list = argv[@as(c_int, 2)];
                    argc -= 1;
                    argv += 1;
                    break :blk;
                },
                @as(c_int, 'g') => {
                    if (strcmp(argv[@as(c_int, 1)], "-global") == @as(c_int, 0)) {
                        across_file_match = 1;
                    } else {
                        gui = 1;
                    }
                    break :blk;
                },
                @as(c_int, 'H'), @as(c_int, 'h') => {
                    if ((strcmp(argv[@as(c_int, 1)], "-html") == @as(c_int, 0)) or (strcmp(argv[@as(c_int, 1)], "-HTML") == @as(c_int, 0))) {
                        html = 1;
                        handle_typedefs = 0;
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 'I') => {
                    add_preproc(argv[@as(c_int, 1)]);
                    break :blk;
                },
                @as(c_int, 'i') => {
                    case_insensitive = 1;
                    break :blk;
                },
                @as(c_int, 'J'), @as(c_int, 'j') => {
                    if ((strcmp(argv[@as(c_int, 1)], "-java") == @as(c_int, 0)) or (strcmp(argv[@as(c_int, 1)], "-Java") == @as(c_int, 0))) {
                        java = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-json") == @as(c_int, 0)) {
                        json_format = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-json+") == @as(c_int, 0)) {
                        json_format = blk_1: {
                            const tmp = @as(c_int, 1);
                            json_plus = tmp;
                            break :blk_1 tmp;
                        };
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 'l') => {
                    if (strcmp(argv[@as(c_int, 1)], "-lcount") == @as(c_int, 0)) {
                        lcount = 1;
                        break :blk;
                    }
                    if (set_base() != 0) {
                        list_checkers();
                    } else {
                        _ = fprintf(stderr, "error: check tool configuration\n");
                    }
                    return 0;
                },
                @as(c_int, 'M') => {
                    if (strcmp(argv[@as(c_int, 1)], "-MaxMem") == @as(c_int, 0)) {
                        argc -= 1;
                        argv += 1;
                        MaxMemory = @bitCast(@as(c_long, atoi(argv[@as(c_int, 1)])));
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 'm') => {
                    parse_macros = blk_1: {
                        const tmp = @as(c_int, 1);
                        no_cpp = tmp;
                        break :blk_1 tmp;
                    };
                    break :blk;
                },
                @as(c_int, 'n') => {
                    if (strcmp(argv[@as(c_int, 1)], "-notypes") == @as(c_int, 0)) {
                        with_type = 0;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-noqualifiers") == @as(c_int, 0)) {
                        with_qual = 0;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-noheaderfiles") == @as(c_int, 0)) {
                        no_headers = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-nostream") == @as(c_int, 0)) {
                        stream = -@as(c_int, 1);
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-notypedefs") == @as(c_int, 0)) {
                        handle_typedefs = 0;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-noecho") == @as(c_int, 0)) {
                        no_echo = 1;
                        break :blk;
                    }
                    no_cpp = blk_1: {
                        const tmp = @as(c_int, 1);
                        no_cpp_sticks = tmp;
                        break :blk_1 tmp;
                    };
                    break :blk;
                },
                @as(c_int, 'N') => {
                    Nthreads(&argv[@as(c_int, 1)][@as(c_int, 2)]);
                    break :blk;
                },
                @as(c_int, 'P'), @as(c_int, 'p') => {
                    if (strncmp(argv[@as(c_int, 1)], "-pre", 4) == @as(c_int, 0)) {
                        preserve = 1;
                        break :blk;
                    }
                    if (strncmp(argv[@as(c_int, 1)], "-prune", 6) == @as(c_int, 0)) {
                        pruneifzero = 1;
                        break :blk;
                    }
                    if ((strncmp(argv[@as(c_int, 1)], "-python", 7) == @as(c_int, 0)) or (strncmp(argv[@as(c_int, 1)], "-Python", 7) == @as(c_int, 0))) {
                        python = blk_1: {
                            const tmp = @as(c_int, 1);
                            no_cpp = tmp;
                            break :blk_1 tmp;
                        };
                        break :blk;
                    }
                    if ((strncmp(argv[@as(c_int, 1)], "-pat", 4) == @as(c_int, 0)) or (strncmp(argv[@as(c_int, 1)], "-pe", 3) == @as(c_int, 0))) {
                        if (argc <= @as(c_int, 2)) {
                            _ = fprintf(stderr, "error: missing argument for '%s'\n", @constCast("-p"));
                            return usage(argv[@as(c_int, 1)]);
                        }
                        cobra_texpr = pattern(argv[@as(c_int, 2)]);
                        if (!(cobra_texpr != null)) {
                            return 1;
                        }
                        argc -= 1;
                        argv += 1;
                        if (view != 0) {
                            p_debug = 5;
                            _ = set_base();
                        }
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 'q') => {
                    if (strcmp(argv[@as(c_int, 1)], "-quiet") == @as(c_int, 0)) {
                        no_match = 1;
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 'r') => {
                    if (strcmp(argv[@as(c_int, 1)], "-runtimes") == @as(c_int, 0)) {
                        runtimes += 1;
                        break :blk;
                    }
                    if ((strcmp(argv[@as(c_int, 1)], "-regex") == @as(c_int, 0)) or (strcmp(argv[@as(c_int, 1)], "-re") == @as(c_int, 0))) {
                        __zibra_goto("RegEx");
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-recursive") == @as(c_int, 0)) {
                        if (argc <= @as(c_int, 2)) {
                            _ = fprintf(stderr, "error: missing argument for '%s'\n", @constCast("-recursive"));
                            return usage(argv[@as(c_int, 1)]);
                        }
                        if (@as(c_int, argv[@as(c_int, 2)][@as(c_int, 0)]) != @as(c_int, '-')) {
                            if (@as(?*anyopaque, @ptrCast(@alignCast(strchr(argv[@as(c_int, 2)], ';')))) != @as(?*anyopaque, null)) {
                                _ = fprintf(stderr, "error: invalid argument to -recursive\n");
                            } else {
                                recursive = argv[@as(c_int, 2)];
                            }
                            argc -= 1;
                            argv += 1;
                            break :blk;
                        }
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 's') => {
                    if (strcmp(argv[@as(c_int, 1)], "-scrub") == @as(c_int, 0)) {
                        scrub = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-seed") == @as(c_int, 0)) {
                        argc -= 1;
                        argv += 1;
                        seedfile = argv[@as(c_int, 1)];
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-showprog") == @as(c_int, 0)) {
                        showprog = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-stream") == @as(c_int, 0)) {
                        argc -= 1;
                        argv += 1;
                        if ((if (false) isdigit(@as(uchar, argv[@as(c_int, 1)][@as(c_int, 0)])) else @intFromBool((@as(c_uint, @as(uchar, argv[@as(c_int, 1)][@as(c_int, 0)])) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
                            stream_lim = atoi(argv[@as(c_int, 1)]);
                            _ = printf("cobra: stream limit: %d lines\n", stream_lim);
                            break :blk;
                        }
                    } else if (strcmp(argv[@as(c_int, 1)], "-stream_margin") == @as(c_int, 0)) {
                        argc -= 1;
                        argv += 1;
                        if ((if (false) isdigit(@as(uchar, argv[@as(c_int, 1)][@as(c_int, 0)])) else @intFromBool((@as(c_uint, @as(uchar, argv[@as(c_int, 1)][@as(c_int, 0)])) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
                            stream_margin = atoi(argv[@as(c_int, 1)]);
                            stream_margin_set = 1;
                            _ = printf("cobra: stream margin: %d lines\n", stream_margin);
                            break :blk;
                        }
                    } else if (strcmp(argv[@as(c_int, 1)], "-stream_override") == @as(c_int, 0)) {
                        stream_override += 1;
                        break :blk;
                    } else if (strcmp(argv[@as(c_int, 1)], "-solo") == @as(c_int, 0)) {
                        solo = 1;
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 't') => {
                    if (strcmp(argv[@as(c_int, 1)], "-tok") == @as(c_int, 0)) {
                        Ctok = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-terse") == @as(c_int, 0)) {
                        no_display = 1;
                        no_match = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-text") == @as(c_int, 0)) {
                        textmode = 1;
                        handle_typedefs = 0;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-tgrep") == @as(c_int, 0)) {
                        tgrep = 1;
                        break :blk;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-tcount") == @as(c_int, 0)) {
                        tcount = 1;
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                @as(c_int, 'U') => {
                    add_preproc(argv[@as(c_int, 1)]);
                    break :blk;
                },
                @as(c_int, 'u') => {
                    unnumbered = 1;
                    break :blk;
                },
                @as(c_int, 'v') => {
                    if (strcmp(argv[@as(c_int, 1)], "-version") == @as(c_int, 0)) {
                        _ = fprintf(stderr, "%s\n", @constCast("Version 5.4 - 13 April 2026"));
                        return 0;
                    }
                    if (strcmp(argv[@as(c_int, 1)], "-var") == @as(c_int, 0)) {
                        var p: [*c]u8 = undefined;
                        _ = &p;
                        argc -= 1;
                        argv += 1;
                        p = strchr(argv[@as(c_int, 1)], '=');
                        if (!(p != null)) {
                            return usage(argv[@as(c_int, 1)]);
                        }
                        (blk_1: {
                            const ref = &p;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\x00';
                        set_par(argv[@as(c_int, 1)], p);
                    } else if (strcmp(argv[@as(c_int, 1)], "-view") == @as(c_int, 0)) {
                        view = 1;
                        preserve = 1;
                    } else {
                        verbose += 1;
                    }
                    break :blk;
                },
                @as(c_int, 'V') => {
                    _ = printf("%s\n", @constCast("Version 5.4 - 13 April 2026"));
                    return 0;
                },
                @as(c_int, 'z') => {
                    no_headers = 1;
                    break :blk;
                },
                @as(c_int, '-') => {
                    if ((strlen(argv[@as(c_int, 1)]) > @as(usize, 2)) and (strcmp(progname, "cobra") != @as(c_int, 0))) {
                        var n: c_int = @bitCast(@as(c_uint, @truncate((strlen(backend) +% strlen(&argv[@as(c_int, 1)][@as(c_int, 2)])) +% @as(usize, 2))));
                        _ = &n;
                        var z: [*c]u8 = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 33)));
                        _ = &z;
                        _ = sprintf(z, "%s%s ", backend, &argv[@as(c_int, 1)][@as(c_int, 2)]);
                        backend = z;
                        break :blk;
                    }
                    return usage(argv[@as(c_int, 1)]);
                },
                else => {
                    return usage(argv[@as(c_int, 1)]);
                },
            }
        }
        argv += 1;
        argc -= 1;
    }
    preproc_setdefault();
    if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(backend, "help")))) != @as(?*anyopaque, null)) {
        cobra_main();
        return 0;
    }
    if (!(set_base() != 0)) {
        _ = fprintf(stderr, "error: cannot open ~/.cobra : check tool configuration\n");
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(progname, "taint")))) != @as(?*anyopaque, null)) {
        handle_typedefs = 0;
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(progname, "cwe")))) != @as(?*anyopaque, null)) {
        __zibra_label("cwe_mode");
        no_match = 1;
        if (cobra_target != null) {
            var n: c_int = @bitCast(@as(c_uint, @truncate(strlen(cobra_target) +% @as(usize, 2))));
            _ = &n;
            cwe_args = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 34)));
            _ = snprintf(cwe_args, @bitCast(@as(c_long, n)), "%s ", cobra_target);
        }
        while ((argc > @as(c_int, 1)) and (@as(?*anyopaque, @ptrCast(@alignCast(strchr(argv[@as(c_int, 1)], '.')))) == @as(?*anyopaque, null))) {
            var n: c_int = @bitCast(@as(c_uint, @truncate(strlen(argv[@as(c_int, 1)]) +% @as(usize, 2))));
            _ = &n;
            var foo: [*c]u8 = cwe_args;
            _ = &foo;
            var goo: [*c]u8 = undefined;
            _ = &goo;
            if (!(cwe_args != null)) {
                cwe_args = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 35)));
                _ = snprintf(cwe_args, @bitCast(@as(c_long, n)), "%s ", argv[@as(c_int, 1)]);
            } else {
                {
                    const ref = &n;
                    ref.* = @bitCast(@as(c_uint, @truncate(@as(usize, @bitCast(@as(c_long, ref.*))) +% (strlen(cwe_args) +% @as(usize, 1)))));
                }
                goo = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 36)));
                _ = snprintf(goo, @bitCast(@as(c_long, n)), "%s%s ", foo, argv[@as(c_int, 1)]);
                cwe_args = goo;
            }
            argc -= 1;
            argv += 1;
        }
    }
    if (cobra_target != null) {
        if (((@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, ".c")))) != @as(?*anyopaque, null)) and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, ".cobra")))) == @as(?*anyopaque, null))) or (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, ".h")))) != @as(?*anyopaque, null))) {
            _ = fprintf(stderr, "error: bad filename suffix for: -f %s\n", cobra_target);
            cobra_target = null;
        }
    }
    if ((strlen(Preproc[@as(c_int, 0)]) > @as(usize, 0)) and (no_cpp != 0)) {
        _ = fprintf(stderr, "warning: cpp is off, ignoring '%s'\n", Preproc[@as(c_int, 0)]);
    }
    if (cobra_texpr != null) {
        if ((strstr(cobra_texpr, "EOL") != null) and !(eol != 0)) {
            if (verbose != 0) {
                _ = fprintf(stderr, "%s: enabling -eol\n", progname);
            }
            eol = 1;
        }
        if ((strstr(cobra_texpr, "EOF") != null) and !(eof != 0)) {
            if (verbose != 0) {
                _ = fprintf(stderr, "%s: enabling -eof\n", progname);
            }
            eof = 1;
        }
    }
    _ = umask(18);
    prep_pre();
    ini_timers();
    ini_lock();
    if (solo != 0) {
        var w: c_int = 1;
        _ = &w;
        cur = blk: {
            const tmp = blk_1: {
                const tmp_2 = @as([*c]Prim, @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), 0, 0))));
                plst = tmp_2;
                break :blk_1 tmp_2;
            };
            prim = tmp;
            break :blk tmp;
        };
        cur.*.txt = blk: {
            const tmp = blk_1: {
                const tmp_2 = @constCast("");
                cur.*.fnm = tmp_2;
                break :blk_1 tmp_2;
            };
            cur.*.typ = tmp;
            break :blk tmp;
        };
        cur.*.seq = 0;
        while ((blk: {
            const ref = &w;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }) < Ncore) {
            cur.*.nxt = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), 0, 0)));
            cur.*.nxt.*.txt = blk: {
                const tmp = blk_1: {
                    const tmp_2 = @constCast("");
                    cur.*.fnm = tmp_2;
                    break :blk_1 tmp_2;
                };
                cur.*.typ = tmp;
                break :blk tmp;
            };
            cur.*.nxt.*.seq = w - @as(c_int, 1);
            cur.*.nxt.*.prv = cur;
            cur = cur.*.nxt;
        }
        plst = cur;
        cur = prim;
        count = Ncore;
        __zibra_goto("skip_files");
    }
    if (recursive != null) {
        var dfd: c_int = undefined;
        _ = &dfd;
        var buf: [*c]u8 = undefined;
        _ = &buf;
        _ = strcpy(@ptrCast(@alignCast(&tmpf)), "/tmp/_f_XXXXXX");
        if ((blk: {
            const tmp = mkstemp(@ptrCast(@alignCast(&tmpf)));
            dfd = tmp;
            break :blk tmp;
        }) < @as(c_int, 0)) {
            _ = fprintf(stderr, "error: cannot create tmp file for -recursive option\n");
            return 1;
        }
        _ = close(dfd);
        buf = @ptrCast(@alignCast(emalloc((strlen(recursive) +% strlen("find . -type f -name ''")) +% @as(usize, 1), 113)));
        _ = sprintf(buf, "find . -type f -name '%s' > %s 2>&1", recursive, @as([*c]u8, @ptrCast(@alignCast(&tmpf))));
        if (verbose != 0) {
            _ = printf("writing file_list to %s\n", @as([*c]u8, @ptrCast(@alignCast(&tmpf))));
        }
        if (system(buf) != 0) {
            _ = fprintf(stderr, "error: find command (-recursive option) failed\n");
            return 1;
        }
        file_list = @ptrCast(@alignCast(&tmpf));
    }
    if (file_list != null) {
        if (argc > @as(c_int, 1)) {
            _ = fprintf(stderr, "%s: error, %d redundant args, starting with '%s'\n", progname, argc - @as(c_int, 1), argv[@as(c_int, 1)]);
            return 1;
        }
        argv = prep_args(file_list, &argc);
        if (!(argv != null) or (argc <= @as(c_int, 1))) {
            _ = fprintf(stderr, "%s: error reading '%s'\n", progname, file_list);
            return 1;
        }
    }
    if ((Ncore > @as(c_int, 1)) and (argc > @as(c_int, 2))) {
        ini_files(argc, argv);
        par_scan();
        clr_files();
    } else {
        seq_scan(argc, argv);
        if (handle_typedefs != 0) {
            if (verbose > @as(c_int, 1)) {
                _ = printf("typedefs\n");
            }
            start_timer(0);
            typedefs(0);
            stop_timer(0, 0, "H");
        }
    }
    if ((argc == @as(c_int, 1)) and !(gui != 0)) {
        read_stdin = 1;
        if (stream == @as(c_int, 0)) {
            stream = 1;
        }
    }
    if ((stream == @as(c_int, 1)) and ((!((((cobra_texpr != null) or (cobra_target != null)) or (cobra_commands != null)) or (Ctok != 0)) or (Ncore != @as(c_int, 1))) or !(no_cpp != 0))) {
        if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(progname, "cobra")))) != @as(?*anyopaque, null)) {
            if (!(no_cpp != 0)) {
                _ = fprintf(stderr, "%s: error: cannot use -cpp with streaming input\n", progname);
            }
            if (Ncore != @as(c_int, 1)) {
                _ = fprintf(stderr, "%s: error: cannot use Ncore>1 with streaming input\n", progname);
            }
            if ((no_cpp != 0) and (Ncore == @as(c_int, 1))) {
                _ = fprintf(stderr, "%s: error: streaming input\n", progname);
                _ = fprintf(stderr, "    requires -e, -pe or -f\n");
            }
            return 1;
        }
    }
    if ((read_stdin != 0) and !(view != 0)) {
        if (no_cpp != 0) {
            if (!(tgrep != 0)) {
                _ = fprintf(stderr, "%s: reading stdin\n", progname);
            }
            _ = add_file(@constCast(""), 0, 1);
            if ((stream == @as(c_int, 1)) and (Ctok != 0)) {
                var rp: [*c]Prim = undefined;
                _ = &rp;
                while (true) {
                    rp = plst;
                    if (!(add_file(@constCast(""), 0, pre[@as(c_int, 0)].lex_lineno) != 0)) {
                        break;
                    }
                    if (!(!(rp != null) or (plst.*.seq > rp.*.seq))) break;
                }
            }
        } else {
            _ = fprintf(stderr, "%s: error: cannot use -cpp when reading stdin\n", progname);
            return 1;
        }
    }
    if (Ctok != 0) {
        return 0;
    }
    post_process(1);
    strip_comments_and_renumber(1);
    __zibra_label("skip_files");
    if (html != 0) {
        handle_html();
    } else if (python != 0) {
        handle_python();
    }
    if (pruneifzero != 0) {
        prune_if_zero();
    }
    if (seedfile != null) {
        json_import(seedfile, 0);
    }
    cobra_main();
    if ((tgrep != 0) and !(p_matched != 0)) {
        return 1;
    }
    return 0;
}
pub export fn clear_file_list() void {
    if ((recursive != null) and (file_list != null)) {
        _ = unlink(file_list);
    }
}
pub export fn do_typedefs(arg_cid: c_int) void {
    var cid = arg_cid;
    _ = &cid;
    if (handle_typedefs != 0) {
        typedefs(cid);
    }
}
pub export fn prune_if_zero() void {
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var s: [*c]Prim = undefined;
    _ = &s;
    var cnt: c_int = 0;
    _ = &cnt;
    var nr: c_int = 0;
    _ = &nr;
    var n: c_int = undefined;
    _ = &n;
    const static_local_pruned = struct {
        var pruned: c_int = 0;
    };
    _ = &static_local_pruned;
    if (static_local_pruned.pruned != 0) {
        return;
    }
    if (verbose != 0) {
        _ = printf("Prune If Zero\n");
    }
    if (!(stream != 0)) {
        q = prim;
        while (q != null) : (q = q.*.nxt) {
            if (((strcmp(q.*.txt, "#if") != @as(c_int, 0)) or !(q.*.nxt != null)) or (strcmp(q.*.nxt.*.txt, "0") != @as(c_int, 0))) {
                continue;
            }
            s = blk: {
                const tmp = q;
                r = tmp;
                break :blk tmp;
            };
            n = 0;
            while (true) {
                s = s.*.nxt;
                n += 1;
                if (!((s != null) and (@as(c_int, s.*.txt[@as(c_int, 0)]) != @as(c_int, '#')))) break;
            }
            if ((!(s != null) or (strcmp(s.*.txt, "#endif") != @as(c_int, 0))) or (strcmp(s.*.fnm, r.*.fnm) != @as(c_int, 0))) {
                continue;
            }
            s = s.*.nxt;
            if (!(s != null) or (strcmp(s.*.txt, "EOL") != @as(c_int, 0))) {
                continue;
            }
            cnt += n;
            nr += 1;
            if (verbose != 0) {
                _ = printf("%s:%d: prune %d tokens\n", q.*.fnm, q.*.lnr, n);
            }
            if (r == prim) {
                prim = blk: {
                    const tmp = s.*.nxt;
                    q = tmp;
                    break :blk tmp;
                };
            } else if (r.*.prv != null) {
                r = r.*.prv;
                r.*.nxt = s.*.nxt;
                if (s.*.nxt != null) {
                    s.*.nxt.*.prv = r;
                }
            }
        }
    }
    static_local_pruned.pruned += 1;
    if (verbose != 0) {
        _ = printf("prune: removed %d tokens in %d fragments between #if 0 and #endif\n", cnt, nr);
    }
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
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:34:9
pub const __FXSR__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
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
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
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
pub const __WINT_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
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
// <builtin>:116:9
pub const __INTMAX_C = __helpers.l_suffix;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:119:9
pub const __UINTMAX_C = __helpers.ul_suffix;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_uint;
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
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:145:9
pub const __INT64_C = __helpers.l_suffix;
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
// <builtin>:170:9
pub const __UINT32_C = __helpers.u_suffix;
pub const __UINT32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:179:9
pub const __UINT64_C = __helpers.ul_suffix;
pub const __UINT64_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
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
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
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
pub const __pthread = struct___pthread;
pub const timespec = struct_timespec;
pub const flock = struct_flock;
pub const dirent = struct_dirent;
pub const __dirstream = struct___dirstream;
pub const _IO_FILE = struct__IO_FILE;
pub const _G_fpos64_t = union__G_fpos64_t;
pub const __sigset_t = struct___sigset_t;
pub const sched_param = struct_sched_param;
pub const tm = struct_tm;
pub const __ptcb = struct___ptcb;
pub const TokenStream = enum_TokenStream;
pub const __locale_struct = struct___locale_struct;
pub const tms = struct_tms;
