const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __zibra_goto([*c]const u8) void;
pub extern fn __zibra_label([*c]const u8) void;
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
    pub const prep_prog = __root.prep_prog;
    pub const show_error = __root.show_error;
    pub const what_type = __root.what_type;
    pub const line = __root.show_line;
    pub const prog = __root.prep_prog;
    pub const @"error" = __root.show_error;
    pub const @"type" = __root.what_type;
};
pub const FILE = struct__IO_FILE;
pub const struct___va_list_tag_1 = extern struct {
    unnamed_0: c_uint,
    unnamed_1: c_uint,
    unnamed_2: ?*anyopaque,
    unnamed_3: ?*anyopaque,
};
pub const __builtin_va_list = [1]struct___va_list_tag_1;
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
pub extern fn vprintf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfprintf(noalias [*c]FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsprintf(noalias [*c]u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsnprintf(noalias [*c]u8, usize, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn scanf(noalias [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias [*c]const u8, noalias [*c]const u8, ...) c_int;
pub extern fn vscanf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfscanf(noalias [*c]FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsscanf(noalias [*c]const u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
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
pub const off_t = c_long;
pub const pid_t = c_int;
pub const uid_t = c_uint;
pub const gid_t = c_uint;
pub const useconds_t = c_uint;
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
pub const time_t = c_long;
pub const clockid_t = c_int;
// intermediate/src/cobra_links.c:1:1: warning: struct demoted to opaque type - has bitfield
pub const struct_timespec = opaque {
    pub const timespec_get = __root.timespec_get;
    pub const get = __root.timespec_get;
};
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
pub const struct___sigset_t = extern struct {
    __bits: [16]c_ulong,
};
pub const sigset_t = struct___sigset_t;
const union_unnamed_2 = extern union {
    __i: [14]c_int,
    __vi: [14]c_int,
    __s: [7]c_ulong,
};
pub const pthread_attr_t = extern struct {
    __u: union_unnamed_2,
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
const union_unnamed_3 = extern union {
    __i: [10]c_int,
    __vi: [10]c_int,
    __p: [5]?*volatile anyopaque,
};
pub const pthread_mutex_t = extern struct {
    __u: union_unnamed_3,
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
const union_unnamed_4 = extern union {
    __i: [12]c_int,
    __vi: [12]c_int,
    __p: [6]?*anyopaque,
};
pub const pthread_cond_t = extern struct {
    __u: union_unnamed_4,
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
const union_unnamed_5 = extern union {
    __i: [14]c_int,
    __vi: [14]c_int,
    __p: [7]?*anyopaque,
};
pub const pthread_rwlock_t = extern struct {
    __u: union_unnamed_5,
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
const union_unnamed_6 = extern union {
    __i: [8]c_int,
    __vi: [8]c_int,
    __p: [4]?*anyopaque,
};
pub const pthread_barrier_t = extern struct {
    __u: union_unnamed_6,
    pub const pthread_barrier_init = __root.pthread_barrier_init;
    pub const pthread_barrier_destroy = __root.pthread_barrier_destroy;
    pub const pthread_barrier_wait = __root.pthread_barrier_wait;
    pub const init = __root.pthread_barrier_init;
    pub const destroy = __root.pthread_barrier_destroy;
    pub const wait = __root.pthread_barrier_wait;
};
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
pub const clock_t = c_long;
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
pub extern fn mkstemp([*c]u8) c_int;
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
        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
    }
    if (!(mycur.*.jmp != null)) {
        return null;
    }
    mycur = mycur.*.jmp;
    mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
    while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
    }
    return mycur;
}
pub fn skip_stmnt(arg_mycur: [*c]Prim) callconv(.c) [*c]Prim {
    var mycur = arg_mycur;
    _ = &mycur;
    var t: [*c]Prim = undefined;
    _ = &t;
    var q: [*c]Prim = undefined;
    _ = &q;
    var lev: c_int = undefined;
    _ = &lev;
    __zibra_label("L1");
    if (strcmp(mycur.*.txt, "{") == @as(c_int, 0)) {
        if (!(mycur.*.jmp != null)) {
            return null;
        }
        mycur = mycur.*.jmp;
        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
        if (strcmp(mycur.*.txt, "else") == @as(c_int, 0)) {
            mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
            __zibra_goto("L1");
        }
        return mycur;
    }
    if ((((strcmp(mycur.*.txt, "if") == @as(c_int, 0)) or (strcmp(mycur.*.txt, "for") == @as(c_int, 0))) or (strcmp(mycur.*.txt, "switch") == @as(c_int, 0))) or (strcmp(mycur.*.txt, "while") == @as(c_int, 0))) {
        mycur = skip_cond(mycur);
        if (!(mycur != null)) {
            return null;
        }
        __zibra_goto("L1");
    }
    if (strcmp(mycur.*.txt, "else") == @as(c_int, 0)) {
        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
        __zibra_goto("L1");
    }
    if (strcmp(mycur.*.txt, "do") == @as(c_int, 0)) {
        q = mycur;
        lev = 1;
        while (true) {
            t = mycur.*.nxt;
            if (!(t != null) or (mycur.*.seq == t.*.seq)) {
                return null;
            }
            mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
            if (((@as(c_int, mycur.*.curly) == @as(c_int, q.*.curly)) and (@as(c_int, mycur.*.round) == @as(c_int, q.*.round))) and (@as(c_int, mycur.*.bracket) == @as(c_int, q.*.bracket))) {
                if (strcmp(mycur.*.txt, "do") == @as(c_int, 0)) {
                    lev += 1;
                }
                if (strcmp(mycur.*.txt, "while") == @as(c_int, 0)) {
                    lev -= 1;
                    if (lev == @as(c_int, 0)) {
                        break;
                    }
                }
            }
        }
        mycur = skip_cond(mycur);
        if (!(mycur != null)) {
            return null;
        }
    }
    while (!(strcmp(mycur.*.txt, ";") == @as(c_int, 0))) {
        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
    }
    mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
    while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
    }
    return mycur;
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
    if (((strcmp(f.*.txt, "case") == @as(c_int, 0)) or (strcmp(f.*.txt, "default") == @as(c_int, 0))) or (strcmp(f.*.txt, "}") == @as(c_int, 0))) {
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
pub fn store_var(arg_lst: [*c][*c]TrackVar, arg_v: [*c]Prim, arg_tag: c_int, arg_cid: c_int) callconv(.c) [*c]Lnrs {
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
    _ = ((lst != null) and (v != null)) or ((blk: {
        __assert_fail("lst && v", "reference/upstream/src/cobra_links.c", 191, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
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
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var b: [*c]Prim = undefined;
    _ = &b;
    var ptr: [*c]ThreadLocal_links = undefined;
    _ = &ptr;
    ptr = &thr[@bitCast(@as(isize, @intCast(cid)))];
    ptr.*.breakdest = from;
    ptr.*.remem[@as(c_int, 0)] = from;
    ptr.*.bad_cnt = 0;
    ptr.*.good_cnt = 0;
    mycur = from;
    while (((blk: {
        const tmp = @as([*c]Prim, @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null))));
        mycur = tmp;
        break :blk tmp;
    }) != null) and (mycur.*.seq <= upto.*.seq)) {
        if (strcmp(mycur.*.txt, "}") == @as(c_int, 0)) {
            if (mycur.*.nxt == ptr.*.breakdest) {
                if (ptr.*.n > @as(c_int, 0)) {
                    ptr.*.n -= 1;
                    ptr.*.breakdest = ptr.*.remem[@bitCast(@as(isize, @intCast(ptr.*.n)))];
                } else {
                    ptr.*.breakdest = from;
                }
            }
            if (@as(c_int, mycur.*.curly) == @as(c_int, 0)) {
                ptr.*.n = 0;
                ptr.*.breakdest = from;
                ptr.*.remem[@as(c_int, 0)] = ptr.*.breakdest;
            }
            continue;
        }
        if (!(strcmp(mycur.*.typ, "key") == @as(c_int, 0))) {
            continue;
        }
        if (strcmp(mycur.*.txt, "while") == @as(c_int, 0)) {
            b = mycur.*.nxt;
            while (strcmp(b.*.txt, "(") != @as(c_int, 0)) {
                b = b.*.nxt;
            }
            b = b.*.jmp;
            b = b.*.nxt;
            if (strcmp(b.*.txt, ";") == @as(c_int, 0)) {
                continue;
            }
        }
        if (((strcmp(mycur.*.txt, "for") == @as(c_int, 0)) or (strcmp(mycur.*.txt, "while") == @as(c_int, 0))) or (strcmp(mycur.*.txt, "switch") == @as(c_int, 0))) {
            __zibra_label("L");
            mycur = mycur.*.nxt;
            while (!(strcmp(mycur.*.txt, "(") == @as(c_int, 0))) {
                mycur = mycur.*.nxt;
            }
            mycur = mycur.*.jmp;
            mycur = mycur.*.nxt;
            while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
                mycur = mycur.*.nxt;
            }
            if ((strcmp(mycur.*.txt, "{") == @as(c_int, 0)) and (mycur.*.jmp != null)) {
                ptr.*.remem[@bitCast(@as(isize, @intCast(ptr.*.n)))] = ptr.*.breakdest;
                ptr.*.breakdest = mycur.*.jmp.*.nxt;
                ptr.*.n += 1;
            } else {
                if ((((strcmp(mycur.*.txt, "for") == @as(c_int, 0)) or (strcmp(mycur.*.txt, "while") == @as(c_int, 0))) or (strcmp(mycur.*.txt, "switch") == @as(c_int, 0))) or (strcmp(mycur.*.txt, "if") == @as(c_int, 0))) {
                    __zibra_goto("L");
                }
                if (strcmp(mycur.*.txt, "do") == @as(c_int, 0)) {
                    __zibra_goto("M");
                }
            }
            continue;
        }
        if (strcmp(mycur.*.txt, "do") == @as(c_int, 0)) {
            __zibra_label("M");
            mycur = mycur.*.nxt;
            while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
                mycur = mycur.*.nxt;
            }
            if ((strcmp(mycur.*.txt, "{") == @as(c_int, 0)) and (mycur.*.jmp != null)) {
                ptr.*.remem[@bitCast(@as(isize, @intCast(ptr.*.n)))] = ptr.*.breakdest;
                ptr.*.breakdest = mycur.*.jmp.*.nxt;
                ptr.*.n += 1;
            } else {
                if ((((strcmp(mycur.*.txt, "for") == @as(c_int, 0)) or (strcmp(mycur.*.txt, "while") == @as(c_int, 0))) or (strcmp(mycur.*.txt, "switch") == @as(c_int, 0))) or (strcmp(mycur.*.txt, "if") == @as(c_int, 0))) {
                    __zibra_goto("L");
                }
                if (strcmp(mycur.*.txt, "do") == @as(c_int, 0)) {
                    __zibra_goto("M");
                }
            }
            continue;
        }
        if (strcmp(mycur.*.txt, "break") == @as(c_int, 0)) {
            if (ptr.*.breakdest.*.seq != from.*.seq) {
                if (@as(?*anyopaque, @ptrCast(@alignCast(mycur.*.bound))) != @as(?*anyopaque, null)) {
                    if (mycur.*.bound != ptr.*.breakdest) {
                        ptr.*.bad_cnt += 1;
                    } else {
                        ptr.*.good_cnt += 1;
                    }
                }
                mycur.*.bound = ptr.*.breakdest;
            } else if (verbose != 0) {
                _ = printf("%s:%d: invalid break statement?\n", mycur.*.fnm, mycur.*.lnr);
            }
            continue;
        }
    }
    if (ptr.*.n != @as(c_int, 0)) {
        _ = printf("cobra: internal error, nesting: n=%d\n", ptr.*.n);
    }
    if ((verbose != 0) and (ptr.*.bad_cnt != 0)) {
        _ = printf("bad cnt: %d, good cnt %d\n", ptr.*.bad_cnt, ptr.*.good_cnt);
    }
}
pub fn goto_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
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
        const tmp = @as([*c]Prim, @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null))));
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
        if ((@as(c_int, mycur.*.curly) == @as(c_int, 0)) and (strcmp(mycur.*.txt, "{") == @as(c_int, 0))) {
            fnr += 1;
        }
        if (strcmp(mycur.*.txt, "goto") == @as(c_int, 0)) {
            mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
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
                        @as(c_int, ';'), @as(c_int, ':'), @as(c_int, '}'), @as(c_int, '{'), @as(c_int, ')') => {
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
        const tmp = @as([*c]Prim, @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null))));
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
                mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
            }
            if (strcmp(mycur.*.txt, "{") == @as(c_int, 0)) {
                mycur = mycur.*.jmp;
                mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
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
            mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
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
        const tmp = @as([*c]Prim, @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null))));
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
                if ((strcmp(mycur.*.txt, "case") == @as(c_int, 0)) or (strcmp(mycur.*.txt, "default") == @as(c_int, 0))) {
                    if (strcmp(mycur.*.txt, "default") == @as(c_int, 0)) {
                        sawdefault = 1;
                    }
                    if (empty_case_stmnt(mycur) != 0) {
                        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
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
            mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
        }
        mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
        while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
            mycur = @ptrCast(@alignCast(if (mycur != null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt))) else @as(?*anyopaque, null)));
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
        thr = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf(ThreadLocal_links), 68)));
        static_local_lastN.lastN = Ncore;
    } else {
        _ = memset(@ptrCast(@alignCast(thr)), 0, @as(c_ulong, @bitCast(@as(c_long, Ncore))) *% @sizeOf(ThreadLocal_links));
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
    if ((x != null) and ((@as(c_int, x.*.txt[@as(c_int, 0)]) == @as(c_int, ',')) or (@as(c_int, x.*.txt[@as(c_int, 0)]) == @as(c_int, '=')))) {
        return 0;
    }
    while ((x != null) and (@as(c_int, x.*.txt[@as(c_int, 0)]) != @as(c_int, ';'))) {
        if (((strcmp(x.*.typ, "type") == @as(c_int, 0)) or (@as(c_int, x.*.txt[@as(c_int, 0)]) == @as(c_int, '.'))) or (@as(c_int, x.*.txt[@as(c_int, 0)]) == @as(c_int, '{'))) {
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
        while (((p != null) and (@as(c_int, p.*.txt[@as(c_int, 0)]) != @as(c_int, ';'))) and (@as(c_int, p.*.curly) == @as(c_int, 0))) {
            if (strcmp(p.*.txt, "static") == @as(c_int, 0)) {
                return 1;
            }
            p = p.*.prv;
        }
    }
    return 0;
}
pub fn find_in_list(arg_v: [*c]Prim, arg_lst: [*c]V_ref, arg_s: [*c]u8, arg_n: c_int) callconv(.c) c_int {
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
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    {
        d = lst;
        while (d != null) : (d = d.*.nxt) {
            if (strcmp(v.*.txt, d.*.nm.*.txt) == @as(c_int, 0)) {
                if ((strcmp(v.*.fnm, d.*.loc.*.fnm) != @as(c_int, 0)) and (is_it_static(d.*.loc) != 0)) {
                    if (false) {
                        _ = fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level %d) as %s\n", v.*.fnm, v.*.lnr, v.*.txt, s, d.*.loc.*.fnm, d.*.loc.*.lnr, n, d.*.loc.*.txt);
                    }
                    continue;
                }
                if (v != d.*.nm) {
                    if (verbose != 0) {
                        _ = fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level %d) as %s", v.*.fnm, v.*.lnr, v.*.txt, s, d.*.loc.*.fnm, d.*.loc.*.lnr, n, d.*.loc.*.txt);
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
    return p;
}
pub fn all_uppercase(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var s: [*c]u8 = p.*.txt;
    _ = &s;
    var n: c_int = undefined;
    _ = &n;
    n = @bitCast(@as(c_uint, @truncate(strlen(s))));
    if (((n > @as(c_int, 2)) and (@as(c_int, s[@bitCast(@as(isize, @intCast(n - @as(c_int, 1))))]) == @as(c_int, 'h'))) and (@as(c_int, s[@bitCast(@as(isize, @intCast(n - @as(c_int, 2))))]) == @as(c_int, '.'))) {
        return 1;
    }
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        if ((if (false) islower((blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*) else @intFromBool((@as(c_uint, @bitCast(@as(c_int, @as(c_int, (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*)))) -% @as(c_uint, 'a')) < @as(c_uint, 26))) != 0) {
            return 0;
        }
    }
    return 1;
}
pub fn add_scope(arg_q: [*c]Prim, arg_p: [*c]Prim, arg_level: c_int, arg_who: c_int) callconv(.c) void {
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
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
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
            _ = fprintf(fd, "%s:%d: +Scope[%d] '%s' '%s' (%d::%d %d::%d::%d)\n", q.*.fnm, q.*.lnr, level, q.*.txt, p.*.txt, p.*.curly, q.*.curly, p.*.round, q.*.round, who);
        }
    }
    if ((((q.*.bound != null) and (strcmp(q.*.bound.*.txt, "unsigned") != @as(c_int, 0))) and (strcmp(q.*.bound.*.txt, "signed") != @as(c_int, 0))) and (strcmp(q.*.bound.*.txt, p.*.txt) != @as(c_int, 0))) {
        if ((strcmp(p.*.typ, "type") != @as(c_int, 0)) and (strcmp(q.*.bound.*.typ, "void") != @as(c_int, 0))) {
            return;
        }
        if (verbose != 0) {
            _ = fprintf(fd, "%s:%d: bound on '%s' reassigned from '%s' (%s) to '%s' (%s)\n", q.*.fnm, q.*.lnr, q.*.txt, q.*.bound.*.txt, q.*.bound.*.typ, p.*.txt, p.*.typ);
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
    if ((p.*.prv != null) and ((@as(c_int, p.*.prv.*.txt[@as(c_int, 0)]) == @as(c_int, '*')) or (@as(c_int, p.*.prv.*.txt[@as(c_int, 0)]) == @as(c_int, ',')))) {
        return;
    }
    if ((p.*.nxt != null) and ((((@as(c_int, p.*.nxt.*.txt[@as(c_int, 0)]) == @as(c_int, ',')) or (@as(c_int, p.*.nxt.*.txt[@as(c_int, 0)]) == @as(c_int, '('))) or (@as(c_int, p.*.nxt.*.txt[@as(c_int, 0)]) == @as(c_int, ')'))) or (@as(c_int, p.*.nxt.*.txt[@as(c_int, 1)]) == @as(c_int, '=')))) {
        return;
    }
    {
        q = q.*.nxt;
        while (q != null) : (q = q.*.nxt) {
            if ((@as(c_int, q.*.txt[@as(c_int, 0)]) == @as(c_int, '*')) or (@as(c_int, q.*.txt[@as(c_int, 0)]) == @as(c_int, ','))) {
                continue;
            }
            if ((@as(c_int, q.*.txt[@as(c_int, 0)]) == @as(c_int, ';')) or (strcmp(q.*.typ, "ident") != @as(c_int, 0))) {
                break;
            }
            if (false) {
                _ = printf("%s:%d: ident '%s' is likely of type '%s'\n", p.*.fnm, p.*.lnr, q.*.txt, p.*.txt);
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
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    if ((false and (p.*.prv != null)) and (strcmp(p.*.prv.*.typ, "type") != 0)) {
        p.*.bound = p.*.prv;
        return 1;
    }
    x = p.*.nxt;
    if ((@as(c_int, x.*.txt[@as(c_int, 0)]) == @as(c_int, '(')) or (@as(c_int, x.*.txt[@as(c_int, 0)]) == @as(c_int, ':'))) {
        return 1;
    }
    x = p.*.prv;
    if (x != null) if (((@as(c_int, x.*.txt[@as(c_int, 0)]) == @as(c_int, '.')) or (strcmp(x.*.txt, "goto") == @as(c_int, 0))) or (strcmp(x.*.txt, "->") == @as(c_int, 0))) {
        return 1;
    };
    if (((@as(c_int, p.*.round) > @as(c_int, 0)) and (p.*.prv != null)) and (strcmp(p.*.prv.*.typ, "type") == @as(c_int, 0))) {
        return 1;
    }
    if (find_in_list(p, params, @constCast("param "), level) != 0) {
        counts[@as(c_int, 2)] += 1;
        return 1;
    }
    {
        n = level;
        while (n >= @as(c_int, 0)) : (n -= 1) {
            h = hasher(p.*.txt) & @as(uint, @bitCast(@as(c_int, @as(c_int, 512) - @as(c_int, 1))));
            if (find_in_list(p, scope[@bitCast(@as(isize, @intCast(n)))][h], @constCast(""), level) != 0) {
                if (n > @as(c_int, 0)) {
                    counts[@as(c_int, 0)] += 1;
                } else {
                    counts[@as(c_int, 1)] += 1;
                }
                return 1;
            }
        }
    }
    if (((((!(p.*.bound != null) and (strcmp(p.*.txt, "stdin") != @as(c_int, 0))) and (strcmp(p.*.txt, "stdout") != @as(c_int, 0))) and (strcmp(p.*.txt, "stderr") != @as(c_int, 0))) and (strstr(p.*.txt, "_t") == @as([*c]u8, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0))))))) and !(all_uppercase(p) != 0)) {
        n = @bitCast(@as(c_uint, @truncate(strlen(p.*.txt))));
        if ((n > @as(c_int, 2)) and (strcmp(&p.*.txt[@bitCast(@as(isize, @intCast(n - @as(c_int, 2))))], "_t") == @as(c_int, 0))) {
            return 0;
        }
        if (verbose != 0) {
            _ = fprintf(fd, "%s:%d: '%s'\t, declaration not found (level %d::%d)\n", p.*.fnm, p.*.lnr, p.*.txt, level, p.*.curly);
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
    if (((p != null) and (p.*.nxt != null)) and (@as(c_int, p.*.nxt.*.txt[@as(c_int, 0)]) == @as(c_int, ';'))) {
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
        h +%= (@as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))[@as(c_int, 1)]) << @intCast(@as(u32, 8))) +% @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))[@as(c_int, 0)]);
        tmp = (((@as(u32, @as([*c]const u8, @ptrCast(@alignCast(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))))[@as(c_int, 1)]) << @intCast(@as(u32, 8))) +% @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))))[@as(c_int, 0)])) << @intCast(@as(u32, 11))) ^ h;
        h = (h << @intCast(@as(u32, 16))) ^ tmp;
        s += @as(c_ulong, 2) *% @sizeOf(u16);
        h +%= h >> @intCast(@as(u32, 11));
    }
    blk: {
        switch (rem) {
            @as(c_int, 3) => {
                h +%= (@as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))[@as(c_int, 1)]) << @intCast(@as(u32, 8))) +% @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))[@as(c_int, 0)]);
                h ^= h << @intCast(@as(u32, 16));
                h ^= @bitCast(@as(c_int, @as(c_int, s[@sizeOf(u16)]) << @intCast(@as(c_int, 18))));
                h +%= h >> @intCast(@as(u32, 11));
                break :blk;
            },
            @as(c_int, 2) => {
                h +%= (@as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))[@as(c_int, 1)]) << @intCast(@as(u32, 8))) +% @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))[@as(c_int, 0)]);
                h ^= h << @intCast(@as(u32, 11));
                h +%= h >> @intCast(@as(u32, 17));
                break :blk;
            },
            @as(c_int, 1) => {
                h +%= @bitCast(@as(c_int, @as(c_int, s.*)));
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
    var unused1 = arg_unused1;
    _ = &unused1;
    var unused2 = arg_unused2;
    _ = &unused2;
    var h: c_int = undefined;
    _ = &h;
    var level: c_int = 0;
    _ = &level;
    var x: [*c]Prim = undefined;
    _ = &x;
    start_timer(0);
    if (seen_symbols != 0) {
        __zibra_goto("done");
    }
    if (!(scope != null)) {
        scope = @ptrCast(@alignCast(emalloc(@sizeOf([*c][*c]V_ref) *% @as(c_ulong, 128), 115)));
        {
            h = 0;
            while (h < @as(c_int, 128)) : (h += 1) {
                scope[@bitCast(@as(isize, @intCast(h)))] = @ptrCast(@alignCast(emalloc(@sizeOf([*c]V_ref) *% @as(c_ulong, 512), 116)));
            }
        }
    } else {
        {
            h = 0;
            while (h < @as(c_int, 128)) : (h += 1) {
                _ = memset(@ptrCast(@alignCast(scope[@bitCast(@as(isize, @intCast(h)))])), 0, @sizeOf([*c]V_ref) *% @as(c_ulong, 512));
            }
        }
    }
    _ = memset(@ptrCast(@alignCast(@as([*c]c_int, @ptrCast(@alignCast(&counts))))), 0, @sizeOf(@TypeOf(counts)));
    {
        cur = prim;
        while (cur != null) : (cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null)) {
            {
                switch (@as(c_int, cur.*.txt[@as(c_int, 0)])) {
                    @as(c_int, '{') => {
                        level = @as(c_int, cur.*.curly) + @as(c_int, 1);
                        if (level >= @as(c_int, 128)) {
                            _ = fprintf(stderr, "%s:%d: error: scope to deeply nested (max %d)\n", cur.*.fnm, cur.*.lnr, @as(c_int, 128));
                            stop_timer(0, 0, "V1");
                            return;
                        }
                        {
                            h = 0;
                            while (h < @as(c_int, 512)) : (h += 1) {
                                scope[@bitCast(@as(isize, @intCast(level)))][@bitCast(@as(isize, @intCast(h)))] = v_recycle(scope[@bitCast(@as(isize, @intCast(level)))][@bitCast(@as(isize, @intCast(h)))]);
                            }
                        }
                        continue;
                    },
                    @as(c_int, '}') => {
                        level = cur.*.curly;
                        if (level < @as(c_int, 0)) {
                            _ = fprintf(stdout, "%s:%d: error: bad nesting\n", cur.*.fnm, cur.*.lnr);
                            level = 0;
                        }
                        if (level == @as(c_int, 0)) {
                            params = v_recycle(params);
                        }
                        continue;
                    },
                    else => {},
                }
            }
            if (((strcmp(cur.*.typ, "type") == @as(c_int, 0)) or (strcmp(cur.*.typ, "modifier") == @as(c_int, 0))) and (@as(c_int, cur.*.bracket) == @as(c_int, 0))) {
                if ((strcmp(cur.*.typ, "modifier") == @as(c_int, 0)) and (strcmp(cur.*.nxt.*.typ, "type") == @as(c_int, 0))) {
                    cur = cur.*.nxt;
                }
                if ((@as(c_int, cur.*.round) == @as(c_int, 1)) and (@as(c_int, cur.*.curly) == @as(c_int, 0))) {
                    if ((cur.*.nxt != null) and ((@as(c_int, cur.*.nxt.*.txt[@as(c_int, 0)]) == @as(c_int, ',')) or (@as(c_int, cur.*.nxt.*.txt[@as(c_int, 0)]) == @as(c_int, '=')))) {
                        continue;
                    }
                    x = cur;
                    while (((x != null) and (@as(c_int, x.*.round) >= @as(c_int, 1))) and (@as(c_int, x.*.txt[@as(c_int, 0)]) != @as(c_int, ','))) {
                        if (strcmp(x.*.typ, "ident") == @as(c_int, 0)) {
                            add_scope(x, cur, level, 2);
                        }
                        x = x.*.nxt;
                    }
                    continue;
                }
                if ((@as(c_int, cur.*.round) == @as(c_int, 0)) and (likely_decl(cur.*.nxt) != 0)) {
                    __zibra_label("X");
                    x = cur;
                    while ((cur != null) and (@as(c_int, cur.*.txt[@as(c_int, 0)]) != @as(c_int, ';'))) {
                        if (strcmp(cur.*.txt, "=") == @as(c_int, 0)) {
                            cur = cur.*.nxt;
                            while (((cur != null) and (@as(c_int, cur.*.txt[@as(c_int, 0)]) != @as(c_int, ','))) and (@as(c_int, cur.*.txt[@as(c_int, 0)]) != @as(c_int, ';'))) {
                                if (strcmp(cur.*.typ, "ident") == @as(c_int, 0)) {
                                    _ = find_decl(cur, level);
                                }
                                blk: {
                                    switch (@as(c_int, cur.*.txt[@as(c_int, 0)])) {
                                        @as(c_int, '{') => {
                                            level = @as(c_int, cur.*.curly) + @as(c_int, 1);
                                            break :blk;
                                        },
                                        @as(c_int, '}') => {
                                            level = cur.*.curly;
                                            break :blk;
                                        },
                                        else => {},
                                    }
                                }
                                cur = cur.*.nxt;
                            }
                            if (@as(c_int, cur.*.txt[@as(c_int, 0)]) == @as(c_int, ';')) {
                                continue;
                            }
                        }
                        if (strcmp(cur.*.typ, "type") == @as(c_int, 0)) {
                            if (cur.*.seq != x.*.seq) {
                                __zibra_goto("X");
                            }
                        }
                        if (((((cur != null) and (strcmp(cur.*.typ, "ident") == @as(c_int, 0))) and (cur.*.nxt != null)) and (@as(c_int, cur.*.nxt.*.txt[@as(c_int, 0)]) != @as(c_int, '('))) and (not_prototype(cur) != 0)) {
                            add_scope(cur, x, level, 3);
                        }
                        cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
                    }
                    continue;
                }
            }
            if (strcmp(cur.*.typ, "ident") == @as(c_int, 0)) {
                if (!(find_decl(cur, level) != 0)) {
                    possible_typedef(cur, level);
                }
            }
        }
    }
    __zibra_label("done");
    if (!(no_match != 0)) {
        _ = printf("symbols: linked %d params, %d locals, %d globals, %d unknown\n", counts[@as(c_int, 2)], counts[@as(c_int, 0)], counts[@as(c_int, 1)], counts[@as(c_int, 3)]);
    }
    seen_symbols = 1;
    stop_timer(0, 1, "V2");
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
pub const _IO_FILE = struct__IO_FILE;
pub const _G_fpos64_t = union__G_fpos64_t;
pub const timespec = struct_timespec;
pub const __pthread = struct___pthread;
pub const __sigset_t = struct___sigset_t;
pub const sched_param = struct_sched_param;
pub const tm = struct_tm;
pub const __ptcb = struct___ptcb;
pub const TokenStream = enum_TokenStream;
