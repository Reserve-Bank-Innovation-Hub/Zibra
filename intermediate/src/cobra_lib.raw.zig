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
    pub const what_type = __root.what_type;
    pub const one_script = __root.one_script;
    pub const prog = __root.prog;
    pub const show_error = __root.show_error;
    pub const line = __root.show_line;
    pub const @"type" = __root.what_type;
    pub const script = __root.one_script;
    pub const @"error" = __root.show_error;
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
// intermediate/src/cobra_lib.c:1:1: warning: struct demoted to opaque type - has bitfield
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
pub const regoff_t = c_long;
pub const struct_re_pattern_buffer = extern struct {
    re_nsub: usize,
    __opaque: ?*anyopaque,
    __padding: [4]?*anyopaque,
    __nsub2: usize,
    __padding2: u8,
    pub const regcomp = __root.regcomp;
    pub const regexec = __root.regexec;
    pub const regfree = __root.regfree;
};
pub const regex_t = struct_re_pattern_buffer;
pub const regmatch_t = extern struct {
    rm_so: regoff_t,
    rm_eo: regoff_t,
};
pub extern fn regcomp(noalias [*c]regex_t, noalias [*c]const u8, c_int) c_int;
pub extern fn regexec(noalias [*c]const regex_t, noalias [*c]const u8, usize, noalias [*c]regmatch_t, c_int) c_int;
pub extern fn regfree([*c]regex_t) void;
pub extern fn regerror(c_int, noalias [*c]const regex_t, noalias [*c]u8, usize) usize;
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
pub var dflt: [*c]u8 = @constCast("");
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
        .cmd = @constCast("mark"),
        .f = mark,
        .explanation = @constCast("[q] p [p2..] mark tokens matching p (optionally followed by p2 etc)"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("next"),
        .f = next,
        .explanation = @constCast("[p]      move marks forward one step, or to a token matching p"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("back"),
        .f = back,
        .explanation = @constCast("[p]      move marks back one step, or to a token matching p"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("view"),
        .f = show_scripts,
        .explanation = @constCast("         list names of known scripts"),
        .n = 2,
    },
    Commands{
        .cmd = @constCast("stretch"),
        .f = stretch,
        .explanation = @constCast("[q] p [p2] add range from current marks upto token matching p"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("scripts"),
        .f = show_scripts,
        .explanation = @constCast("         list names of known scripts"),
        .n = 2,
    },
    Commands{
        .cmd = @constCast("inspect"),
        .f = inspect,
        .explanation = @constCast("fnm lnr  show the lexical tokens on this line"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("jump"),
        .f = jump,
        .explanation = @constCast("         move marks to end of range, if specified"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("contains"),
        .f = contains,
        .explanation = @constCast("[q] p [p2]  clear marked ranges not containing token(s)"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("extend"),
        .f = extend,
        .explanation = @constCast("p [p2]   select those marked items followed by p [and p2]"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("reset"),
        .f = clear,
        .explanation = @constCast("         clear marks and ranges"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("with"),
        .f = eval,
        .explanation = @constCast("(expr)   same as m & (expr): select marks with expr non-zero"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("append"),
        .f = readf,
        .explanation = @constCast("f.c      append f.c to data structure"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("history"),
        .f = history,
        .explanation = @constCast("         list history of commands"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("list"),
        .f = list,
        .explanation = @constCast("[n]      print a numbered list of marked tokens"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("display"),
        .f = display,
        .explanation = @constCast("[n [n2]] display all or a specific marked item from list"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("pre"),
        .f = prep,
        .explanation = @constCast("[n [n2]] like display, but show preprocessed code"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("symbols"),
        .f = var_links,
        .explanation = @constCast("        link identifiers to likely place of declaration"),
        .n = 2,
    },
    Commands{
        .cmd = @constCast("undo"),
        .f = undo,
        .explanation = @constCast("         undo effect of last operation on marks and ranges"),
        .n = 1,
    },
    Commands{
        .cmd = @constCast("ff"),
        .f = findfunction,
        .explanation = @constCast("s        find the source text for function s"),
        .n = 2,
    },
    Commands{
        .cmd = @constCast("ft"),
        .f = findtype,
        .explanation = @constCast("s        find the source text for struct s"),
        .n = 2,
    },
    Commands{
        .cmd = @constCast("fcg"),
        .f = fcg,
        .explanation = @constCast("[s] [t]  print function call graph [from fct s] [to fct t]"),
        .n = 3,
    },
    Commands{
        .cmd = @constCast("fcts"),
        .f = fcts,
        .explanation = @constCast("         print list of all functions defined"),
        .n = 3,
    },
    Commands{
        .cmd = @constCast("?"),
        .f = help,
        .explanation = @constCast("[s]      print this list, or type help"),
        .n = 1,
    },
    Commands{
        .cmd = null,
        .f = null,
        .explanation = @constCast("end of list"),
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
    _ = ((no_cpp == @as(c_int, 0)) or (no_cpp == @as(c_int, 1))) or ((blk: {
        __assert_fail("no_cpp == 0 || no_cpp == 1", "reference/upstream/src/cobra_lib.c", 133, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    flist = flst[@bitCast(@as(isize, @intCast(no_cpp)))];
    if ((used1 != null) and (strcmp(used1, "0") == @as(c_int, 0))) {
        no_caller_info = 1;
    }
    if (!(flist != null) or ((static_local_o_caller_info.o_caller_info == @as(c_int, 1)) and (no_caller_info == @as(c_int, 0)))) {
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
                    _ = printf("%3d %s:%d-%d: %s\n", cnt, f.*.p.*.fnm, f.*.p.*.lnr, if ((f.*.q != null) and (f.*.q.*.jmp != null)) f.*.q.*.jmp.*.lnr else f.*.p.*.lnr, f.*.detail);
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
    _ = (((is != null) and (p >= @as(c_int, 0))) and (p < @as(c_int, 16))) or ((blk: {
        __assert_fail("is && p >= 0 && p < MAX_RE", "reference/upstream/src/cobra_lib.c", 182, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (re_set[@bitCast(@as(isize, @intCast(p)))] != @as(c_int, 0)) {
        regfree(&rex[@bitCast(@as(isize, @intCast(p)))]);
        re_set[@bitCast(@as(isize, @intCast(p)))] = 0;
    }
    while (@as(c_int, s.*) == @as(c_int, ' ')) {
        s += 1;
    }
    n = @bitCast(@as(c_uint, @truncate(strlen(s) -% @as(usize, 1))));
    while ((n > @as(c_int, 0)) and (@as(c_int, s[@bitCast(@as(isize, @intCast(n)))]) == @as(c_int, ' '))) {
        s[@bitCast(@as(isize, @intCast(n)))] = '\x00';
        n -= 1;
    }
    n = regcomp(&rex[@bitCast(@as(isize, @intCast(p)))], s, @as(c_int, 8) | @as(c_int, 1));
    if (n != @as(c_int, 0)) {
        _ = regerror(n, &rex[@bitCast(@as(isize, @intCast(p)))], @ptrCast(@alignCast(&ebuf)), @sizeOf(@TypeOf(ebuf)));
        _ = printf("%s\n", @as([*c]u8, @ptrCast(@alignCast(&ebuf))));
        return 0;
    }
    re_set[@bitCast(@as(isize, @intCast(p)))] = 1;
    return 1;
}
pub fn regmark(arg_ref: [*c]const Prim, arg_q: [*c]const Prim, arg_s: [*c]const u8, p: c_int) callconv(.c) c_int {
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
    _ = ((p >= @as(c_int, 0)) and (p < @as(c_int, 16))) or ((blk: {
        __assert_fail("p >= 0 && p < MAX_RE", "reference/upstream/src/cobra_lib.c", 209, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if ((@as(c_int, s.*) == @as(c_int, '$')) and (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '$'))) {
        if ((ref.*.bound != null) and (ref.*.bound.*.seq < ref.*.seq)) {
            return @intFromBool(regexec(&rex[@bitCast(@as(isize, @intCast(p)))], ref.*.bound.*.txt, 0, null, 0) == @as(c_int, 0));
        } else {
            return @intFromBool(regexec(&rex[@bitCast(@as(isize, @intCast(p)))], ref.*.txt, 0, null, 0) == @as(c_int, 0));
        }
    }
    return @intFromBool(regexec(&rex[@bitCast(@as(isize, @intCast(p)))], q.*.txt, 0, null, 0) == @as(c_int, 0));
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
pub fn apply(arg_ref: [*c]const Prim, arg_q: [*c]const Prim, arg_s: [*c]const u8, arg_unused: c_int) callconv(.c) c_int {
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
                if (strcmp(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), "const") == @as(c_int, 0)) {
                    return @intFromBool(strncmp(q.*.typ, "const", 5) == @as(c_int, 0));
                }
                return @intFromBool(strcmp(q.*.typ, blk_1: {
                    const ref_2 = &s;
                    ref_2.* += 1;
                    break :blk_1 ref_2.*;
                }) == @as(c_int, 0));
            },
            @as(c_int, '$') => {
                if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '$')) {
                    if ((ref.*.bound != null) and (ref.*.bound.*.seq < ref.*.seq)) {
                        return @intFromBool((q != ref) and (strcmp(ref.*.bound.*.txt, q.*.txt) == @as(c_int, 0)));
                    } else {
                        return @intFromBool((q != ref) and (strcmp(q.*.txt, ref.*.txt) == @as(c_int, 0)));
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
pub fn r_apply(arg_ref: [*c]const Prim, arg_p: [*c]const Prim, arg_s: [*c]u8, w: c_int) callconv(.c) c_int {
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
    _ = ((w >= @as(c_int, 0)) and (w < @as(c_int, 16))) or ((blk: {
        __assert_fail("w >= 0 && w < MAX_RE", "reference/upstream/src/cobra_lib.c", 271, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (((w > @as(c_int, 1)) and (@as(c_int, s.*) == @as(c_int, '/'))) and (re_set[@bitCast(@as(isize, @intCast(w)))] == @as(c_int, 0))) {
        _ = regstart(w, s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
    }
    return @intFromBool(((@as(c_int, s.*) != @as(c_int, '/')) and (apply(ref, p, s, w) != 0)) or (((@as(c_int, s.*) == @as(c_int, '/')) and (re_set[@bitCast(@as(isize, @intCast(w)))] != 0)) and (regmark(ref, p, s, w) != 0)));
}
pub export fn reproduce(seq: c_int, arg_s: [*c]const u8) void {
    _ = &seq;
    var s = arg_s;
    _ = &s;
    var q: [*c]Prim = cur;
    _ = &q;
    var r: [*c]Prim = cur;
    _ = &r;
    var z: [*c]Prim = if ((cur.*.bound != null) and (cur.*.bound.*.seq > cur.*.seq)) cur.*.bound else cur.*.jmp;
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
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    const static_local_totag = struct {
        var totag: [2]u8 = @import("std").mem.zeroes([2]u8);
    };
    _ = &static_local_totag;
    if (z == cur.*.bound) {
        _ = strcpy(@ptrCast(@alignCast(&static_local_totag.totag)), "-");
    } else {
        _ = strcpy(@ptrCast(@alignCast(&static_local_totag.totag)), "^");
    }
    while (true) {
        cur = if (cur != null) cur.*.prv else @as([*c]Prim, null);
        if (!((((cur != null) and (cur != r)) and (cur.*.lnr > (q.*.lnr - n))) and (strcmp(cur.*.fnm, q.*.fnm) == @as(c_int, 0)))) break;
    }
    if (!(cur != null)) {
        cur = prim;
    }
    r = null;
    if (cur != q) {
        cur = cur.*.nxt;
    }
    while ((((cur != null) and (cur.*.lnr < (q.*.lnr + n))) and !(p_stop != 0)) and (strcmp(cur.*.fnm, q.*.fnm) == @as(c_int, 0))) {
        if (!(r != null) or (r.*.lnr != cur.*.lnr)) {
            if (r != null) {
                _ = fprintf(fd, "%s\n", @as([*c]u8, @ptrCast(@alignCast(&static_local_src.src))));
                if (strchr(@ptrCast(@alignCast(&static_local_tag.tag)), static_local_totag.totag[@as(c_int, 0)]) != null) {
                    _ = fprintf(fd, "%s\n", @as([*c]u8, @ptrCast(@alignCast(&static_local_tag.tag))));
                }
            }
            if (cobra_texpr != null) {
                _ = snprintf(@ptrCast(@alignCast(&static_local_src.src)), @sizeOf(@TypeOf(static_local_src.src)), "  %3d  ", cobra_lnr());
                _ = snprintf(@ptrCast(@alignCast(&static_local_tag.tag)), @sizeOf(@TypeOf(static_local_tag.tag)), " ");
            } else {
                if (scrub != 0) {
                    _ = snprintf(@ptrCast(@alignCast(&static_local_src.src)), @sizeOf(@TypeOf(static_local_src.src)), "%s:%d: %.2s  ", cobra_fnm(), cobra_lnr(), if ((q.*.lnr == cur.*.lnr) and (n > @as(c_int, 1))) @constCast("> ") else @constCast("  "));
                    _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&static_local_tag.tag))))), ' ', strlen(@ptrCast(@alignCast(&static_local_src.src))));
                    static_local_tag.tag[strlen(@ptrCast(@alignCast(&static_local_src.src)))] = '\x00';
                } else if (unnumbered != 0) {
                    _ = strcpy(@ptrCast(@alignCast(&static_local_src.src)), "");
                    _ = strcpy(@ptrCast(@alignCast(&static_local_tag.tag)), "");
                } else {
                    _ = snprintf(@ptrCast(@alignCast(&static_local_src.src)), @sizeOf(@TypeOf(static_local_src.src)), "%3d: %.2s%3d  ", seq, if ((q.*.lnr == cur.*.lnr) and (n > @as(c_int, 1))) @constCast("> ") else @constCast("  "), cobra_lnr());
                    _ = snprintf(@ptrCast(@alignCast(&static_local_tag.tag)), @sizeOf(@TypeOf(static_local_tag.tag)), "%3d: ", seq);
                    if (!(tgrep != 0)) {
                        _ = fprintf(fd, "\n");
                    }
                    {
                        i = 5;
                        while (@as(usize, @bitCast(@as(c_long, i))) < strlen(@ptrCast(@alignCast(&static_local_src.src)))) : (i += 1) {
                            static_local_tag.tag[@bitCast(@as(isize, @intCast(i)))] = ' ';
                        }
                    }
                    static_local_tag.tag[@bitCast(@as(isize, @intCast(i)))] = '\x00';
                }
            }
            r = cur;
        }
        if (((strlen(@ptrCast(@alignCast(&static_local_src.src))) +% strlen(cobra_txt())) +% @as(usize, 1)) < @sizeOf(@TypeOf(static_local_src.src))) {
            _ = strcat(@ptrCast(@alignCast(&static_local_src.src)), cobra_txt());
            _ = strcat(@ptrCast(@alignCast(&static_local_src.src)), " ");
            {
                i = 0;
                while (@as(usize, @bitCast(@as(c_long, i))) < strlen(cobra_txt())) : (i += 1) {
                    if (cur.*.mark != 0) {
                        _ = strcat(@ptrCast(@alignCast(&static_local_tag.tag)), ".");
                    } else if ((cur > q) and (cur <= z)) {
                        _ = strcat(@ptrCast(@alignCast(&static_local_tag.tag)), @ptrCast(@alignCast(&static_local_totag.totag)));
                    } else {
                        _ = strcat(@ptrCast(@alignCast(&static_local_tag.tag)), " ");
                    }
                }
            }
            _ = strcat(@ptrCast(@alignCast(&static_local_tag.tag)), " ");
        }
        cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
    }
    _ = fprintf(fd, "%s\n", @as([*c]u8, @ptrCast(@alignCast(&static_local_src.src))));
    if ((strchr(@ptrCast(@alignCast(&static_local_tag.tag)), static_local_totag.totag[@as(c_int, 0)]) != null) or (strchr(@ptrCast(@alignCast(&static_local_tag.tag)), '.') != null)) {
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
            return @intFromBool(@as(c_int, a.*.bracket) == (@as(c_int, b.*.bracket) - @as(c_int, 1)));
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
    _ = strcpy(h.*.s, s);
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
    while (!(__isspace(@as(uchar, in.*)) != 0) and (@as(c_int, in.*) != @as(c_int, '\x00'))) {
        if ((@as(c_int, in.*) == @as(c_int, '\\')) and (@as(c_int, (in + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\x00'))) {
            in += 1;
        }
        in += 1;
    }
    while (__isspace(@as(uchar, in.*)) != 0) {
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
            _ = (n < @as(c_int, 2048)) or ((blk: {
                __assert_fail("n < MAXYYTEXT", "reference/upstream/src/cobra_lib.c", 481, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            if ((strncmp(in, qual[@bitCast(@as(isize, @intCast(i)))].s, @bitCast(@as(c_long, n))) == @as(c_int, 0)) and ((__isspace(@as(uchar, in[@bitCast(@as(isize, @intCast(n)))])) != 0) or (@as(c_int, in[@bitCast(@as(isize, @intCast(n)))]) == @as(c_int, '\x00')))) {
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
    while (__isspace(@as(uchar, c.*)) != 0) {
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
        }))) != @as(?*anyopaque, null)) and (c > buf)) and (__isspace(@as(uchar, (c - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0)) or (((@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strrchr(buf, '#');
            c = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) and (c > buf)) and (__isspace(@as(uchar, (c - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0))) or (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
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
                if (!((c >= buf) and (__isspace(@as(uchar, c.*)) != 0))) break;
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
        _ = printf("i=%d from %d upto %d (%p -- %p)\n", i.*, tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from.*.seq, tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto.*.seq, @as(?*anyopaque, @ptrCast(@alignCast(tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from))), @as(?*anyopaque, @ptrCast(@alignCast(tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto))));
        _ = (((i.* >= @as(c_int, 0)) and (i.* < Ncore)) and (tokrange[@bitCast(@as(isize, @intCast(i.*)))] != null)) or ((blk: {
            __assert_fail("*i >= 0 && *i < Ncore && tokrange[*i]", "reference/upstream/src/cobra_lib.c", 533, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        _ = ((tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from != null) and (tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto != null)) or ((blk: {
            __assert_fail("tokrange[*i]->from && tokrange[*i]->upto", "reference/upstream/src/cobra_lib.c", 534, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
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
    var n = arg_n;
    _ = &n;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "backup".*;
    };
    _ = &static_local___func__;
    _ = ((n >= @as(c_int, 0)) and (n < @as(c_int, 4))) or ((blk: {
        __assert_fail("n >= 0 && n < 4", "reference/upstream/src/cobra_lib.c", 553, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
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
                if ((r.*.mark != 0) and !(@as(c_int, r.*.mset[@bitCast(@as(isize, @intCast(n)))]) != 0)) {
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
    if (!(@as(c_int, s.*) != 0) or !((if (false) isdigit(@as(uchar, s.*)) else @intFromBool((@as(c_uint, @as(uchar, s.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0)) {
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
        _ = (((i.* >= @as(c_int, 0)) and (i.* < Ncore)) and (z != null)) or ((blk: {
            __assert_fail("*i >= 0 && *i < Ncore && z", "reference/upstream/src/cobra_lib.c", 663, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        _ = ((z.*.from != null) and (z.*.upto != null)) or ((blk: {
            __assert_fail("z->from && z->upto", "reference/upstream/src/cobra_lib.c", 664, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        _ = printf("core %d: from %d upto %d (%p -- %p)\n", i.*, z.*.from.*.seq, z.*.upto.*.seq, @as(?*anyopaque, @ptrCast(@alignCast(z.*.from))), @as(?*anyopaque, @ptrCast(@alignCast(z.*.upto))));
    }
    {
        q = tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.from;
        while ((q != null) and (q.*.seq <= tokrange[@bitCast(@as(isize, @intCast(i.*)))].*.upto.*.seq)) : (q = q.*.nxt) {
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
                if (!(r.*.mark != 0) and (@as(c_int, r.*.mset[@bitCast(@as(isize, @intCast(n)))]) != 0)) {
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
    if (!(@as(c_int, s.*) != 0) or !((if (false) isdigit(@as(uchar, s.*)) else @intFromBool((@as(c_uint, @as(uchar, s.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0)) {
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
                _ = fprintf(stderr, "error: script is recursive %s\n", s);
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
            t.*.sa[@bitCast(@as(isize, @intCast(i)))] = ScriptArg[@bitCast(@as(isize, @intCast(i)))];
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
        _ = fprintf(stderr, "error: stack error %s - %s\n", s, if (t != null) t.*.nm else @as([*c]const u8, @ptrCast(@alignCast(@constCast("")))));
        return 0;
    }
    stack = stack.*.nxt;
    NrArgs = t.*.na;
    {
        i = 0;
        while (i < NrArgs) : (i += 1) {
            ScriptArg[@bitCast(@as(isize, @intCast(i)))] = t.*.sa[@bitCast(@as(isize, @intCast(i)))];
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
            if ((((@as(c_int, r.*.round) > @as(c_int, 0)) or (@as(c_int, r.*.bracket) > @as(c_int, 0))) or (strcmp(r.*.txt, "struct") != @as(c_int, 0))) or (strcmp(r.*.nxt.*.txt, s) != @as(c_int, 0))) {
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
        _ = fprintf(stderr, "error: no tokens\n");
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
                _ = pthread_create(&t_id[@bitCast(@as(isize, @intCast(i)))], null, f, @ptrCast(@alignCast(&tokrange[@bitCast(@as(isize, @intCast(i)))].*.seq)));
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
    if ((if (false) isdigit(@as(uchar, t.*)) else @intFromBool((@as(c_uint, @as(uchar, t.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
        n = atoi(t);
    } else if ((if (false) isdigit(@as(uchar, s.*)) else @intFromBool((@as(c_uint, @as(uchar, s.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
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
    if ((strlen(static_local_f.f.*.s) > @as(usize, 0)) and (!(static_local_lastcall.lastcall != null) or (strcmp(static_local_lastcall.lastcall, static_local_f.f.*.s) != @as(c_int, 0)))) {
        static_local_lastcall.lastcall = @ptrCast(@alignCast(emalloc(strlen(static_local_f.f.*.s) +% @as(usize, 1), 48)));
        _ = strcpy(static_local_lastcall.lastcall, static_local_f.f.*.s);
        s = static_local_f.f.*.s;
    } else if ((strlen(s) == @as(usize, 0)) or (strlen(static_local_f.f.*.s) == @as(usize, 0))) {
        s = static_local_lastcall.lastcall;
    }
    show_line(stdout, s, 0, static_local_floc.floc, static_local_floc.floc + @as(c_int, 20), 1);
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
            while (((isalnum(@as(uchar, s.*)) != 0) or (@as(c_int, s.*) == @as(c_int, '_'))) and (@as(c_ulong, @bitCast(@as(c_long, i))) < (@sizeOf(@TypeOf(b)) -% @as(c_ulong, 1)))) : (i += 1) {
                b[@bitCast(@as(isize, @intCast(i)))] = (blk: {
                    const ref = &s;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).*;
            }
        }
        b[@bitCast(@as(isize, @intCast(i)))] = '\x00';
        t.*.nm = @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&b))) +% @as(usize, 1), 50)));
        _ = strcpy(t.*.nm, @ptrCast(@alignCast(&b)));
        if (!(a != null)) {
            a = t;
        } else {
            last.*.nxt = t;
        }
        last = t;
        s = skipwhite(s);
        if (@as(c_int, s.*) != @as(c_int, '\x00')) {
            if (@as(c_int, s.*) != @as(c_int, ',')) {
                _ = fprintf(stderr, "error: expecting ',' saw: '%c'\n", s.*);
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
            _ = printf("%s", if (n > @as(c_int, 0)) @constCast(")\n") else @constCast("\n"));
        }
    }
}
pub fn one_script(arg_fd: [*c]FILE, arg_nm: [*c]const u8, arg_buf: [*c]u8, sz: c_int) callconv(.c) c_int {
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
    _ = strcpy(s.*.nm, nm);
    if (@as(?*anyopaque, @ptrCast(@alignCast(c))) != @as(?*anyopaque, null)) {
        c.* = '(';
    }
    c = strchr(buf, '#');
    if ((@as(?*anyopaque, @ptrCast(@alignCast(c))) != @as(?*anyopaque, null)) and ((c == buf) or (@as(c_int, (c - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\\')))) {
        c.* = '\x00';
    }
    c = strchr(buf, '(');
    if (@as(?*anyopaque, @ptrCast(@alignCast(c))) != @as(?*anyopaque, null)) {
        var d: [*c]u8 = undefined;
        _ = &d;
        d = strchr(c, ')');
        if (@as(?*anyopaque, @ptrCast(@alignCast(d))) == @as(?*anyopaque, null)) {
            _ = fprintf(stderr, "error: missing ')' in '%s'\n", buf);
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
            _ = strcpy(buf, "");
            return 1;
        }
        c = buf;
        x = @ptrCast(@alignCast(emalloc(@sizeOf(Cmd), 53)));
        x.*.cmd = @ptrCast(@alignCast(emalloc(strlen(c) +% @as(usize, 1), 54)));
        _ = strcpy(x.*.cmd, c);
        x.*.work = @ptrCast(@alignCast(emalloc(strlen(c) +% @as(usize, 1), 55)));
        _ = strcpy(x.*.work, "");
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
pub fn check_list(arg_lst: [*c]ArgList, arg_c: [*c]u8, arg_s: [*c]u8, arg_len: c_int) callconv(.c) void {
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
                if (((strncmp(c, n.*.nm, strlen(n.*.nm)) == @as(c_int, 0)) and !(isalnum(@as(uchar, c[strlen(n.*.nm)])) != 0)) and (@as(c_int, c[strlen(n.*.nm)]) != @as(c_int, '_'))) {
                    if ((n.*.s != null) and (strlen(n.*.s) > @as(usize, 0))) {
                        _ = snprintf(s, @bitCast(@as(c_long, len)), "%s", n.*.s);
                        s += strlen(n.*.s);
                        {
                            const ref = &len;
                            ref.* = @bitCast(@as(c_uint, @truncate(@as(usize, @bitCast(@as(c_long, ref.*))) -% strlen(n.*.s))));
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
                    _ = strcat(s, c);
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
                if (!((isalnum(@as(uchar, (c - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0) or (@as(c_int, (c - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '_')))) break;
            }
        }
    }
    s.* = '\x00';
}
pub fn cnt_delta(arg_lst: [*c]ArgList, arg_c: [*c]const u8, arg_len: [*c]c_int) callconv(.c) c_int {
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
                        ref.* = @bitCast(@as(c_uint, @truncate(@as(usize, @bitCast(@as(c_long, ref.*))) +% (@as(usize, 2) -% strlen(n.*.nm)))));
                    }
                } else {
                    {
                        const ref = &len.*;
                        ref.* = @bitCast(@as(c_uint, @truncate(@as(usize, @bitCast(@as(c_long, ref.*))) +% (strlen(n.*.s) -% strlen(n.*.nm)))));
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
        s = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, len))) *% @sizeOf(u8), 56)));
        _ = strcpy(s, c);
        return s;
    }
    if (len2 > len) {
        len = len2;
    }
    _ = (len > @as(c_int, 0)) or ((blk: {
        __assert_fail("len > 0", "reference/upstream/src/cobra_lib.c", 1174, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    s = blk: {
        const tmp = @as([*c]u8, @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, len))) *% @sizeOf(u8), 57))));
        t = tmp;
        break :blk tmp;
    };
    if (@as(?*anyopaque, @ptrCast(@alignCast(cl_var))) != @as(?*anyopaque, null)) {
        check_list(cl_var, c, s, len);
        c = s;
        s = blk: {
            const tmp = @as([*c]u8, @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, len))) *% @sizeOf(u8), 58))));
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
    i = @bitCast(@as(c_uint, @truncate(((strlen(fnd) +% strlen(a)) +% strlen(b)) +% @as(usize, 3))));
    z = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, i))) *% @sizeOf(u8), 59)));
    _ = snprintf(z, @bitCast(@as(c_long, i)), "%s %s %s", f, a, b);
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
        _ = fprintf(stderr, "error: max nr of script args is %d (ignoring: '%s')\n", @as(c_int, 8), n);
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
                    _ = fprintf(stderr, "error: '%s' takes %d arguments, saw %d\n", f, i, NrArgs);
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
                    x.*.s = @constCast("");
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
    var s = arg_s;
    _ = &s;
    var fd: [*c]FILE = undefined;
    _ = &fd;
    var c: [*c]u8 = undefined;
    _ = &c;
    var buf: [1024]u8 = undefined;
    _ = &buf;
    var a: [1024]u8 = undefined;
    _ = &a;
    var b: [1024]u8 = undefined;
    _ = &b;
    var n: c_int = undefined;
    _ = &n;
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(s, "r");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) {
        return 0;
    }
    if (((strchr(s, '/') != null) and !(no_match != 0)) and (verbose != 0)) {
        _ = printf("reading: %s\n", s);
    }
    while (fgets(@ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))), fd) != null) {
        __zibra_label("nxt");
        c = trimline(@ptrCast(@alignCast(&buf)));
        if (strlen(c) == @as(usize, 0)) {
            continue;
        } else if (strncmp(c, "quiet on", strlen("quiet on")) == @as(c_int, 0)) {
            no_match = 1;
        } else if (strncmp(c, "quiet off", strlen("quiet off")) == @as(c_int, 0)) {
            no_match = 0;
        } else if (strncmp(c, "def", 3) == @as(c_int, 0)) {
            c = @ptrCast(@alignCast(@constCast(skipwhite(c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 3)))))))));
            n = sscanf(c, "%s %s", @as([*c]u8, @ptrCast(@alignCast(&a))), @as([*c]u8, @ptrCast(@alignCast(&b))));
            if ((n <= @as(c_int, 0)) or (n > @as(c_int, 2))) {
                _ = fprintf(stderr, "error: bad format for 'def:' '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&buf))));
                _ = strcpy(@ptrCast(@alignCast(&a)), "none");
            }
            if (!(no_match != 0) and (n > @as(c_int, 0))) {
                _ = printf("script '%s'", @as([*c]u8, @ptrCast(@alignCast(&a))));
                if (((n == @as(c_int, 2)) and (strstr(@ptrCast(@alignCast(&b)), "-n") != null)) and !(no_cpp != 0)) {
                    _ = printf("\trequires -n");
                }
                _ = printf("\n");
            }
            if (one_script(fd, @ptrCast(@alignCast(&a)), @ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf)))))) != 0) {
                __zibra_goto("nxt");
            }
        } else {
            if (!(one_line(c) != 0)) {
                _ = fflush(stdout);
                break;
            }
        }
    }
    _ = fclose(fd);
    return 1;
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
    n = @bitCast(@as(c_uint, @truncate((((((strlen(C_BASE) +% @as(usize, 1)) +% strlen(cobra_target)) +% @as(usize, 1)) +% strlen(C_MAIN)) +% strlen(".cobra")) +% @as(usize, 1))));
    buf = @ptrCast(@alignCast(emalloc(@as(c_ulong, @bitCast(@as(c_long, n))) *% @sizeOf(u8), 60)));
    _ = snprintf(buf, @bitCast(@as(c_long, n)), "%s/%s", C_BASE, cobra_target);
    if ((@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, ".cobra")))) == @as(?*anyopaque, null)) and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, ".def")))) == @as(?*anyopaque, null))) {
        _ = strcat(buf, ".cobra");
    }
    if (!(try_read(buf) != 0)) {
        _ = snprintf(buf, @bitCast(@as(c_long, n)), "%s/%s/%s", C_BASE, C_MAIN, cobra_target);
        if ((@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, ".cobra")))) == @as(?*anyopaque, null)) and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, ".def")))) == @as(?*anyopaque, null))) {
            _ = strcat(buf, ".cobra");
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
        _ = strcpy(dflt, d);
    } else {
        _ = printf("default command too long: %s\n", d);
    }
}
pub fn prep_print(arg_s: [*c]u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t: [*c]u8 = undefined;
    _ = &t;
    while ((@as(c_int, s.*) != 0) and !(__isspace(@as(uchar, s.*)) != 0)) {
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
        if (@as(c_int, (t - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '"')) {
            _ = fprintf(stderr, "error: missing closing double-quote\n");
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
        while ((@as(c_int, t.*) != 0) and !(__isspace(@as(uchar, t.*)) != 0)) {
            t += 1;
        }
        if (__isspace(@as(uchar, t.*)) != 0) {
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
        var formatted_file_name: c_int = @bitCast(@as(c_uint, @truncate((strlen(s) +% strlen(C_BASE)) +% @as(usize, 2))));
        _ = &formatted_file_name;
        if (@as(c_ulong, @bitCast(@as(c_long, formatted_file_name))) < @sizeOf(@TypeOf(a))) {
            _ = snprintf(@ptrCast(@alignCast(&a)), @sizeOf(@TypeOf(a)), "%s/%s", C_BASE, s);
            fd = fopen(@ptrCast(@alignCast(&a)), "r");
        } else {
            _ = fprintf(stderr, "error: name too long '%s/%s'\n", C_BASE, s);
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(fd))) == @as(?*anyopaque, null)) {
            _ = fprintf(stderr, "error: no such file '%s'\n", s);
            return;
        }
    }
    while (fgets(@ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))), fd) != null) {
        if (sscanf(@ptrCast(@alignCast(&buf)), "%s %s", @as([*c]u8, @ptrCast(@alignCast(&a))), @as([*c]u8, @ptrCast(@alignCast(&b)))) != @as(c_int, 2)) {
            _ = fprintf(stderr, "error: bad map input '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&buf))));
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
        m.*.txt = @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&a))) +% @as(usize, 1), 63)));
        _ = strcpy(m.*.txt, @ptrCast(@alignCast(&a)));
        m.*.typ = @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&b))) +% @as(usize, 1), 64)));
        _ = strcpy(m.*.typ, @ptrCast(@alignCast(&b)));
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
            if ((strncmp(s, qual[@bitCast(@as(isize, @intCast(i)))].s, @bitCast(@as(c_long, n))) == @as(c_int, 0)) and (__isspace(@as(uchar, s[@bitCast(@as(isize, @intCast(n)))])) != 0)) {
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
    if ((if (false) isalpha(@as(uchar, t.*)) else @intFromBool(((@as(c_uint, @as(uchar, t.*)) | @as(c_uint, 32)) -% @as(c_uint, 'a')) < @as(c_uint, 26))) != 0) {
        while (true) {
            t += 1;
            if (!((isalnum(@as(uchar, t.*)) != 0) or (@as(c_int, t.*) == @as(c_int, '_')))) break;
        }
        if (@as(c_int, t.*) == @as(c_int, ':')) {
            if ((@as(c_int, (t + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, ' ')) or (@as(c_int, (t + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '\t'))) {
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
        _ = sprintf(@ptrCast(@alignCast(&static_local_NM.NM)), "SN%d", blk: {
            const ref = &static_local_NN.NN;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        });
        setname(@ptrCast(@alignCast(&static_local_NM.NM)));
    } else {
        setname(@constCast(""));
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
        if (starts_with_qualifier(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))) != 0) {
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
            if ((strncmp(s, qual[@bitCast(@as(isize, @intCast(i)))].s, @bitCast(@as(c_long, n))) == @as(c_int, 0)) and (__isspace(@as(uchar, s[@bitCast(@as(isize, @intCast(n)))])) != 0)) {
                qual[@bitCast(@as(isize, @intCast(i)))].param.* = 1;
                s = check_qualifiers(s + @as(usize, @bitCast(@as(isize, @intCast(n)))));
            }
        }
    }
    if ((s != null) and ((inside_range != 0) or (top_up != 0))) {
        _ = fprintf(stderr, "error: no support for ir or top in this context\n");
        return null;
    }
    if (((s != null) and (and_mode != 0)) and (inverse != 0)) {
        _ = fprintf(stderr, "error: cannot combine & and no\n");
        return null;
    }
    return s;
}
pub fn popup_window(arg_fnm: [*c]const u8, lnr: c_int) callconv(.c) void {
    var fnm = arg_fnm;
    _ = &fnm;
    _ = &lnr;
    var buf: [1024]u8 = undefined;
    _ = &buf;
    const static_local_warned = struct {
        var warned: c_int = 0;
    };
    _ = &static_local_warned;
    if ((((strlen("window.tcl") +% strlen(fnm)) +% @as(usize, 8)) +% @as(usize, 6)) < @sizeOf(@TypeOf(buf))) {
        _ = snprintf(@ptrCast(@alignCast(&buf)), @sizeOf(@TypeOf(buf)), "window.tcl %s %d &", fnm, lnr);
        if ((system(@ptrCast(@alignCast(&buf))) != @as(c_int, 0)) and !(static_local_warned.warned != 0)) {
            _ = printf("command '%s' failed\n", @as([*c]u8, @ptrCast(@alignCast(&buf))));
            static_local_warned.warned += 1;
        }
    } else {
        _ = fprintf(stderr, "error: filename '%s' too long\n", fnm);
    }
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
            while ((@as(?*anyopaque, @ptrCast(@alignCast(cur))) != @as(?*anyopaque, null)) and (w < n)) {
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
    _ = printf("ps caption n message\t# add (or replace) a caption to an existing pattern set 'n'\n");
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
    _ = printf("ps n1 = n2 with (expr)\t# define n1 as the subset of n2 with only matches that comply with the token expression\n");
    _ = printf("ps n1 = n2 with \"constraint\"\t# define n1 as the subset of n2 with only matches that contain the string 'constraint'\n");
    _ = printf("ps help\t\t\t# print this message\n");
}
pub fn patterns_caption(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var x: [*c]Named = undefined;
    _ = &x;
    var t: [*c]u8 = s;
    _ = &t;
    while ((@as(c_int, t.*) != @as(c_int, '\x00')) and !(__isspace(t.*) != 0)) {
        t += 1;
    }
    if (!(__isspace(t.*) != 0)) {
        _ = fprintf(stderr, "error: bad format\n");
        return;
    }
    t.* = '\x00';
    x = findset(s, 0);
    if (!(x != null)) {
        if (((!(json_format != 0) and !(no_display != 0)) and !(no_match != 0)) and (verbose != 0)) {
            _ = fprintf(stderr, "warning: no such set '%s'\n", s);
        }
        return;
    }
    t += 1;
    if (!(x.*.msg != null) or (strlen(x.*.msg) < strlen(t))) {
        x.*.msg = @ptrCast(@alignCast(emalloc(strlen(t) +% @as(usize, 1), 100)));
    }
    _ = strcpy(x.*.msg, t);
}
pub fn pre_scan(arg_bc: [*c]u8) callconv(.c) c_int {
    var bc = arg_bc;
    _ = &bc;
    var a: [*c]u8 = undefined;
    _ = &a;
    var b: [*c]u8 = undefined;
    _ = &b;
    if (prog_fd != null) {
        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(bc, "%}");
            a = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) {
            a.* = ' ';
            _ = fprintf(prog_fd, "%s\n", bc);
            __zibra_label("L");
            _ = fclose(prog_fd);
            if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = fopen(@ptrCast(@alignCast(&CobraProg)), "r");
                prog_fd = tmp;
                break :blk tmp;
            }))) == @as(?*anyopaque, null)) {
                _ = printf("cannot open %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraProg))));
                return 1;
            }
            prog(prog_fd);
            _ = fclose(prog_fd);
            prog_fd = null;
            if ((preserve != 0) and !(showprog != 0)) {
                _ = printf("wrote: %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraProg))));
            }
        } else {
            _ = fprintf(prog_fd, "%s\n", bc);
        }
        return 1;
    }
    blk: {
        switch (@as(c_int, bc.*)) {
            @as(c_int, 'i') => {
                if (strncmp(bc, "import", strlen("import")) == @as(c_int, 0)) {
                    bc += strlen("import") -% @as(usize, 1);
                    bc -= 1;
                } else {
                    break :blk;
                }
                addscriptfile(blk_1: {
                    const ref = &bc;
                    ref.* += 1;
                    break :blk_1 ref.*;
                });
                return 1;
            },
            @as(c_int, '.') => {
                addscriptfile(blk_1: {
                    const ref = &bc;
                    ref.* += 1;
                    break :blk_1 ref.*;
                });
                return 1;
            },
            @as(c_int, ':') => {
                do_script(blk_1: {
                    const ref = &bc;
                    ref.* += 1;
                    break :blk_1 ref.*;
                }, @constCast(""), @constCast(""));
                return 1;
            },
            @as(c_int, '!') => {
                {
                    var c: [*c]u8 = check_args(bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), C_BASE);
                    _ = &c;
                    if (!(c != null) or (system(c) < @as(c_int, 0))) {
                        _ = printf("error\n");
                    }
                }
                return 1;
            },
            @as(c_int, '%') => {
                if (@as(c_int, (bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '{')) {
                    break :blk;
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = fopen(@ptrCast(@alignCast(&CobraProg)), "w");
                    prog_fd = tmp;
                    break :blk_1 tmp;
                }))) == @as(?*anyopaque, null)) {
                    _ = printf("cannot create %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraProg))));
                    return 1;
                }
                a = strstr(bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), "%}");
                if (@as(?*anyopaque, @ptrCast(@alignCast(a))) != @as(?*anyopaque, null)) {
                    a.* = '\x00';
                    _ = fprintf(prog_fd, "%s\n}\n", bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                    __zibra_goto("L");
                } else {
                    _ = fprintf(prog_fd, "%s\n", bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                }
                return 1;
            },
            @as(c_int, 's') => {
                if (strncmp(bc, "save ", strlen("save ")) == @as(c_int, 0)) {
                    bc += strlen("save") -% @as(usize, 1);
                    while (__isspace(@as(uchar, bc.*)) != 0) {
                        bc += 1;
                    }
                    bc -= 1;
                } else if (strncmp(bc, "setlinks", strlen("setlinks")) == @as(c_int, 0)) {
                    set_links();
                    return 1;
                } else if (strncmp(bc, "seed ", 5) == @as(c_int, 0)) {
                    a = nextarg(bc);
                    json_import(a, 0);
                    return 1;
                } else if (strncmp(bc, "source", 6) == @as(c_int, 0)) {
                    comments_or_source(0);
                    cur = prim;
                    return 1;
                } else if (strncmp(bc, "stream", 6) == @as(c_int, 0)) {
                    var qtr: [*c]u8 = undefined;
                    _ = &qtr;
                    if (!(read_stdin != 0)) {
                        _ = printf("stream command ignored in non-streaming mode\n");
                        return 1;
                    }
                    if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                        const tmp = strstr(bc, "mode=");
                        qtr = tmp;
                        break :blk_1 tmp;
                    }))) != @as(?*anyopaque, null)) {
                        qtr += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 5)))));
                        if (strncmp(qtr, "text", 4) != @as(c_int, 0)) {
                            _ = printf("mode: unrecognized setting\n");
                        } else {
                            set_textmode();
                        }
                    }
                    if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                        const tmp = strstr(bc, "limit=");
                        qtr = tmp;
                        break :blk_1 tmp;
                    }))) != @as(?*anyopaque, null)) {
                        qtr += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6)))));
                        stream_lim = atoi(qtr);
                        _ = printf("stream limit: %d lines\n", stream_lim);
                    }
                    if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                        const tmp = strstr(bc, "margin=");
                        qtr = tmp;
                        break :blk_1 tmp;
                    }))) != @as(?*anyopaque, null)) {
                        qtr += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 7)))));
                        stream_margin = atoi(qtr);
                        _ = printf("stream margin: %d lines\n", stream_margin);
                    }
                    return 1;
                } else {
                    break :blk;
                }
                bc += 1;
                blk_1: {
                    switch (@as(c_int, bc.*)) {
                        @as(c_int, '*'), @as(c_int, '&') => {
                            b = @constCast("&");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '+'), @as(c_int, '|') => {
                            b = @constCast("|");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '-'), @as(c_int, '^') => {
                            b = @constCast("^");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '=') => {
                            bc += 1;
                            b = @constCast("=");
                            break :blk_1;
                        },
                        else => {
                            b = @constCast("=");
                            break :blk_1;
                        },
                    }
                }
                if ((if (false) isdigit(@as(uchar, bc.*)) else @intFromBool((@as(c_uint, @as(uchar, bc.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
                    a = bc;
                } else {
                    a = nextarg(bc);
                }
                _ = save(a, b);
                return 1;
            },
            @as(c_int, '>') => {
                bc += 1;
                blk_1: {
                    switch (@as(c_int, bc.*)) {
                        @as(c_int, '*'), @as(c_int, '&') => {
                            b = @constCast("&");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '+'), @as(c_int, '|') => {
                            b = @constCast("|");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '-'), @as(c_int, '^') => {
                            b = @constCast("^");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '=') => {
                            bc += 1;
                            b = @constCast("=");
                            break :blk_1;
                        },
                        else => {
                            b = @constCast("=");
                            break :blk_1;
                        },
                    }
                }
                if ((if (false) isdigit(@as(uchar, bc.*)) else @intFromBool((@as(c_uint, @as(uchar, bc.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
                    a = bc;
                } else {
                    a = nextarg(bc);
                }
                _ = save(a, b);
                return 1;
            },
            @as(c_int, 't') => {
                if (strncmp(bc, "terse", 5) == @as(c_int, 0)) {
                    if (strstr(&bc[@as(c_int, 5)], "on") != null) {
                        no_display = 1;
                    } else if (strstr(&bc[@as(c_int, 5)], "off") != null) {
                        no_display = 0;
                    } else {
                        no_display = @as(c_int, 1) - no_display;
                    }
                    return 1;
                }
                if (!(__isspace(@as(uchar, (bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0) and (strncmp(bc, "track", strlen("track")) != @as(c_int, 0))) {
                    break :blk;
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(bc, "stop")))) != @as(?*anyopaque, null)) {
                    if (@as(?*anyopaque, @ptrCast(@alignCast(track_fd))) != @as(?*anyopaque, null)) {
                        _ = fflush(track_fd);
                        _ = fclose(track_fd);
                        track_fd = null;
                    }
                    return 1;
                }
                a = strstr(bc, "start");
                if (!(a != null)) {
                    _ = printf("usage: t[rack] start filename\n");
                    _ = printf("   or: t[rack] stop\n");
                    return 1;
                }
                a = @ptrCast(@alignCast(@constCast(skipwhite(a + strlen("start")))));
                if (strlen(a) == @as(usize, 0)) {
                    _ = printf("usage: t[rack] start filename\n");
                    return 1;
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = strchr(a, ' ');
                    b = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) {
                    b.* = '\x00';
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = strchr(a, '\t');
                    b = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) {
                    b.* = '\x00';
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(track_fd))) != @as(?*anyopaque, null)) {
                    _ = fclose(track_fd);
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = fopen(a, "r");
                    track_fd = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) {
                    _ = fclose(track_fd);
                    track_fd = null;
                    _ = fprintf(stderr, "warning: '%s' exists\n", a);
                    _ = fprintf(stderr, "first do:  !rm %s\n", a);
                    return 1;
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = fopen(a, "w");
                    track_fd = tmp;
                    break :blk_1 tmp;
                }))) == @as(?*anyopaque, null)) {
                    _ = fprintf(stderr, "cannot create '%s'\n", a);
                }
                return 1;
            },
            @as(c_int, 'p') => {
                if (strncmp(bc, "pat ", 4) == @as(c_int, 0)) {
                    a = check_qualifiers(bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 3))))));
                    __zibra_goto("same");
                }
                if (strncmp(bc, "pe ", 3) == @as(c_int, 0)) {
                    a = check_qualifiers(bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                    __zibra_label("same");
                    if (a != null) {
                        regstop();
                        cobra_te(pattern(a), and_mode, inverse, top_only);
                    }
                    return 1;
                }
                if (strncmp(bc, "ps ", 3) == @as(c_int, 0)) {
                    a = nextarg(bc);
                    if (strncmp(a, "create", 6) == @as(c_int, 0)) {
                        b = nextarg(a);
                        if (@as(c_int, b.*) != @as(c_int, '\x00')) {
                            setname(b);
                            patterns_create();
                            setname(@constCast(""));
                            return 1;
                        }
                        _ = printf("usage: ps create name\n");
                        break :blk;
                    } else if (strncmp(a, "delete", 6) == @as(c_int, 0)) {
                        b = nextarg(a);
                        if (@as(c_int, b.*) != @as(c_int, '\x00')) {
                            setname(b);
                            patterns_delete();
                            setname(@constCast(""));
                            return 1;
                        }
                        _ = printf("usage: ps delete name\n");
                        break :blk;
                    } else if ((strncmp(a, "help", 4) == @as(c_int, 0)) or (strcmp(a, "?") == @as(c_int, 0))) {
                        ps_help();
                        return 1;
                    } else if (strncmp(a, "caption", 7) == @as(c_int, 0)) {
                        patterns_caption(nextarg(a));
                        return 1;
                    } else if (strncmp(a, "json", 4) == @as(c_int, 0)) {
                        patterns_json(nextarg(a));
                        return 1;
                    } else if (strncmp(a, "list", 4) == @as(c_int, 0)) {
                        patterns_list(nextarg(a));
                        return 1;
                    } else if (strncmp(a, "convert", 7) == @as(c_int, 0)) {
                        cnt = json_convert(nextarg(a));
                        return 1;
                    } else if (strncmp(a, "rename", 6) == @as(c_int, 0)) {
                        patterns_rename(nextarg(a));
                        return 1;
                    } else if (strncmp(a, "exists", 6) == @as(c_int, 0)) {
                        var s: [*c]u8 = nextarg(a);
                        _ = &s;
                        if (!(setexists(s) != 0)) {
                            _ = fprintf(stderr, "Stop: set '%s' does not exist or is empty\n", s);
                            return 0;
                        }
                        return 1;
                    } else if (@as(c_int, a.*) != @as(c_int, '\x00')) {
                        b = a;
                        while (!(__isspace(@as(uchar, b.*)) != 0)) {
                            b += 1;
                        }
                        (blk_1: {
                            const ref = &b;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk_1 tmp;
                        }).* = '\x00';
                        while (__isspace(@as(uchar, b.*)) != 0) {
                            b += 1;
                        }
                        if (@as(c_int, b.*) == @as(c_int, '=')) {
                            setname(a);
                            set_operation(nextarg(b));
                            setname(@constCast(""));
                        } else {
                            _ = printf("usage: ps name = name [& + - * m < >] name\n");
                        }
                        return 1;
                    }
                    _ = printf("usage: ps [create delete list exists [name]]\n");
                    break :blk;
                }
                break :blk;
            },
            @as(c_int, 'r') => {
                if (strncmp(bc, "requires", 8) == @as(c_int, 0)) {
                    var ma: c_int = undefined;
                    _ = &ma;
                    var mi: c_int = undefined;
                    _ = &mi;
                    var na: c_int = undefined;
                    _ = &na;
                    var nb: c_int = undefined;
                    _ = &nb;
                    var ma2: c_int = undefined;
                    _ = &ma2;
                    var mi2: c_int = undefined;
                    _ = &mi2;
                    na = sscanf("Version 5.4 - 13 April 2026", "Version %d.%d", &ma, &mi);
                    nb = sscanf(bc, "requires %d.%d", &ma2, &mi2);
                    if ((na != @as(c_int, 2)) or (nb != @as(c_int, 2))) {
                        _ = fprintf(stderr, "error, usage, e.g.: 'requires 3.8'\n");
                        return 1;
                    }
                    if ((ma < ma2) or ((ma == ma2) and (mi < mi2))) {
                        _ = fprintf(stderr, "error: requires Cobra Version %d.%d -- have %d.%d\n", ma2, mi2, ma, mi);
                        return 0;
                    }
                    return 1;
                }
                if (strncmp(bc, "runtimes", 8) == @as(c_int, 0)) {
                    if (strstr(&bc[@as(c_int, 5)], "on") != null) {
                        runtimes = 1;
                    } else if (strstr(&bc[@as(c_int, 5)], "off") != null) {
                        runtimes = 0;
                    } else {
                        runtimes = @as(c_int, 1) - runtimes;
                    }
                    return 1;
                } else if (strncmp(bc, "restore", strlen("restore")) == @as(c_int, 0)) {
                    bc += strlen("restore");
                    while (__isspace(@as(uchar, bc.*)) != 0) {
                        bc += 1;
                    }
                    bc -= 1;
                } else if (strncmp(bc, "re ", 3) == @as(c_int, 0)) {
                    a = check_qualifiers(bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 3))))));
                    cobra_te(unquoted(a), and_mode, inverse, top_only);
                    return 1;
                } else {
                    break :blk;
                }
                bc += 1;
                blk_1: {
                    switch (@as(c_int, bc.*)) {
                        @as(c_int, '*'), @as(c_int, '&') => {
                            b = @constCast("&");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '+'), @as(c_int, '|') => {
                            b = @constCast("|");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '-'), @as(c_int, '^') => {
                            b = @constCast("^");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '=') => {
                            bc += 1;
                            b = @constCast("=");
                            break :blk_1;
                        },
                        else => {
                            b = @constCast("=");
                            break :blk_1;
                        },
                    }
                }
                if ((if (false) isdigit(@as(uchar, bc.*)) else @intFromBool((@as(c_uint, @as(uchar, bc.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
                    a = bc;
                } else {
                    a = nextarg(bc);
                }
                _ = restore(a, b);
                if (!(inscript != 0) and !(no_match != 0)) {
                    _ = printf("%d match%s\n", cnt, if (cnt == @as(c_int, 1)) @constCast("") else @constCast("es"));
                }
                return 1;
            },
            @as(c_int, '<') => {
                bc += 1;
                blk_1: {
                    switch (@as(c_int, bc.*)) {
                        @as(c_int, '*'), @as(c_int, '&') => {
                            b = @constCast("&");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '+'), @as(c_int, '|') => {
                            b = @constCast("|");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '-'), @as(c_int, '^') => {
                            b = @constCast("^");
                            bc += 1;
                            break :blk_1;
                        },
                        @as(c_int, '=') => {
                            bc += 1;
                            b = @constCast("=");
                            break :blk_1;
                        },
                        else => {
                            b = @constCast("=");
                            break :blk_1;
                        },
                    }
                }
                if ((if (false) isdigit(@as(uchar, bc.*)) else @intFromBool((@as(c_uint, @as(uchar, bc.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
                    a = bc;
                } else {
                    a = nextarg(bc);
                }
                _ = restore(a, b);
                if (!(inscript != 0) and !(no_match != 0)) {
                    _ = printf("%d match%s\n", cnt, if (cnt == @as(c_int, 1)) @constCast("") else @constCast("es"));
                }
                return 1;
            },
            @as(c_int, 'B') => {
                if ((strlen(bc) > @as(usize, 1)) and !(__isspace(@as(uchar, (bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0)) {
                    break :blk;
                }
                a = nextarg(bc);
                b = nextarg(a);
                browse(a, b);
                return 1;
            },
            @as(c_int, 'V') => {
                if (!(__isspace(@as(uchar, (bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0)) {
                    break :blk;
                }
                a = nextarg(bc);
                b = nextarg(a);
                popup_window(a, atoi(b));
                return 1;
            },
            @as(c_int, 'F') => {
                if ((strlen(bc) > @as(usize, 1)) and !(__isspace(@as(uchar, (bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0)) {
                    break :blk;
                }
                _ = listfiles(1, nextarg(bc));
                return 1;
            },
            @as(c_int, 'G') => {
                if (!(__isspace(@as(uchar, (bc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) != 0)) {
                    break :blk;
                }
                dogrep(nextarg(bc));
                return 1;
            },
            @as(c_int, 'h') => {
                if (strncmp(bc, "help", strlen("help")) == @as(c_int, 0)) {
                    var p: [*c]u8 = strchr(bc, ' ');
                    _ = &p;
                    if (p != null) {
                        help(blk_1: {
                            const ref = &p;
                            ref.* += 1;
                            break :blk_1 ref.*;
                        }, @constCast(""));
                    } else {
                        help(@constCast(""), @constCast(""));
                    }
                    return 1;
                }
                if (strcmp(bc, "html") == @as(c_int, 0)) {
                    handle_html();
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'c') => {
                if (strncmp(bc, "comments", strlen("comments")) == @as(c_int, 0)) {
                    comments_or_source(1);
                    cur = prim;
                    return 1;
                }
                if (strncmp(bc, "context", strlen("context")) == @as(c_int, 0)) {
                    context(nextarg(bc), @constCast(""));
                    return 1;
                }
                if ((strncmp(bc, "cfg", 3) == @as(c_int, 0)) and ((@as(c_int, @as(uchar, bc[@as(c_int, 3)])) == @as(c_int, ' ')) or (@as(c_int, @as(uchar, bc[@as(c_int, 3)])) == @as(c_int, '\t')))) {
                    clear(@constCast("marks"), null);
                    cfg(nextarg(bc), @constCast(""));
                    return 1;
                }
                if ((strncmp(bc, "cpp", 3) == @as(c_int, 0)) and ((@as(c_int, @as(uchar, bc[@as(c_int, 3)])) == @as(c_int, ' ')) or (@as(c_int, @as(uchar, bc[@as(c_int, 3)])) == @as(c_int, '\t')))) {
                    xchange(nextarg(bc));
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'd') => {
                if (strncmp(bc, "dp ", 3) == @as(c_int, 0)) {
                    patterns_display(nextarg(bc));
                    return 1;
                }
                if (strncmp(bc, "declarations", strlen("declarations")) == @as(c_int, 0)) {
                    declarations();
                    return 1;
                }
                if (strncmp(bc, "default", strlen("default")) == @as(c_int, 0)) {
                    set_default(nextarg(bc));
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'f') => {
                if (strncmp(bc, "fix", strlen("fix")) == @as(c_int, 0)) {
                    fix_imbalance();
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'l') => {
                if (strncmp(bc, "lib", strlen("lib")) == @as(c_int, 0)) {
                    list_checkers();
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'm') => {
                if ((strncmp(bc, "map", strlen("map")) == @as(c_int, 0)) and ((@as(c_int, @as(uchar, bc[@as(c_int, 3)])) == @as(c_int, ' ')) or (@as(c_int, @as(uchar, bc[@as(c_int, 3)])) == @as(c_int, '\t')))) {
                    load_map(nextarg(bc));
                    if (!(inscript != 0) and !(no_match != 0)) {
                        _ = printf("%d match%s\n", cnt, if (cnt == @as(c_int, 1)) @constCast("") else @constCast("es"));
                    }
                    return 1;
                }
                if ((strncmp(bc, "mode", strlen("mode")) == @as(c_int, 0)) and ((@as(c_int, @as(uchar, bc[@as(c_int, 4)])) == @as(c_int, ' ')) or (@as(c_int, @as(uchar, bc[@as(c_int, 4)])) == @as(c_int, '\t')))) {
                    var s: [*c]u8 = nextarg(bc);
                    _ = &s;
                    if (strncmp(s, "tok", 3) == @as(c_int, 0)) {
                        display_mode = 1;
                    } else if (strncmp(s, "src", 3) == @as(c_int, 0)) {
                        display_mode = 2;
                    } else if (strncmp(s, "pre", 3) == @as(c_int, 0)) {
                        display_mode = 3;
                    } else {
                        _ = fprintf(stderr, "usage: mode tok|src|pre\n");
                    }
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'n') => {
                if (strncmp(bc, "ncore", strlen("ncore")) == @as(c_int, 0)) {
                    var s: [*c]u8 = nextarg(bc);
                    _ = &s;
                    if ((if (false) isdigit(@as(uchar, s.*)) else @intFromBool((@as(c_uint, @as(uchar, s.*)) -% @as(c_uint, '0')) < @as(c_uint, 10))) != 0) {
                        set_ncore(atoi(s));
                        return 1;
                    }
                }
                if (strncmp(bc, "nowindow", strlen("nowindow")) == @as(c_int, 0)) {
                    nowindow = 1;
                    return 1;
                }
                break :blk;
            },
            @as(c_int, '=') => {
                if (prep_print(bc) != 0) {
                    _ = nr_marks(0);
                    if (cnt == @as(c_int, 0)) {
                        return 1;
                    }
                    view_mode = 1;
                    if ((suffix != null) and (strlen(suffix) > @as(usize, 0))) {
                        backup(0);
                        with_eval(suffix);
                        if (cnt < @as(c_int, 0)) {
                            _ = printf("%s %d\n", prefix, -cnt - @as(c_int, 1));
                        }
                        undo(@constCast(""), @constCast(""));
                    } else if ((prefix != null) and (@as(c_int, prefix.*) == @as(c_int, '('))) {
                        suffix = prefix;
                        prefix = @constCast("value");
                        backup(0);
                        with_eval(suffix);
                        if (cnt < @as(c_int, 0)) {
                            _ = printf("%s %d\n", prefix, -cnt - @as(c_int, 1));
                        }
                        undo(@constCast(""), @constCast(""));
                    } else {
                        if (!(no_match != 0) or (cnt > @as(c_int, 0))) {
                            if (scrub != 0) {
                                scrub_caption = @ptrCast(@alignCast(emalloc(strlen(prefix) +% @as(usize, 1), 65)));
                                _ = strcpy(scrub_caption, prefix);
                            } else if (!(track_fd != null)) {
                                _ = printf("%s %d\n", prefix, cnt);
                            } else {
                                _ = fprintf(track_fd, "%s %d\n", prefix, cnt);
                            }
                        }
                    }
                    view_mode = 0;
                }
                return 1;
            },
            @as(c_int, 'e'), @as(c_int, 'w') => {
                if (strncmp(bc, "window", strlen("window")) == @as(c_int, 0)) {
                    nowindow = 0;
                    return 1;
                }
                if ((strncmp(bc, "w", 1) == @as(c_int, 0)) or (strncmp(bc, "eval", strlen("eval")) == @as(c_int, 0))) {
                    while ((@as(c_int, bc.*) != 0) and !(__isspace(@as(uchar, bc.*)) != 0)) {
                        bc += 1;
                    }
                    and_mode = 1;
                    with_eval(bc);
                    if (cnt == -@as(c_int, 1)) {
                        reset_int(0);
                    }
                    if (cnt < @as(c_int, 0)) {
                        if (!(no_match != 0)) {
                            _ = printf("value: %d\n", -cnt - @as(c_int, 1));
                        }
                    } else if (!(inscript != 0) and !(no_match != 0)) {
                        _ = printf("%d match%s\n", cnt, if (cnt == @as(c_int, 1)) @constCast("") else @constCast("es"));
                    }
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'u') => {
                if (strncmp(bc, "unmark", strlen("unmark")) == @as(c_int, 0)) {
                    a = nextarg(bc);
                    b = nextarg(a);
                    inverse = 1;
                    mark(a, b);
                    inverse = 0;
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'q') => {
                if (strncmp(bc, "quiet", strlen("quiet")) == @as(c_int, 0)) {
                    if (strstr(&bc[@as(c_int, 5)], "on") != null) {
                        no_match = 1;
                    } else if (strstr(&bc[@as(c_int, 5)], "off") != null) {
                        no_match = 0;
                    } else {
                        no_match = @as(c_int, 1) - no_match;
                    }
                    return 1;
                }
                if ((strcmp(bc, "quit") == @as(c_int, 0)) or (strcmp(bc, "q") == @as(c_int, 0))) {
                    return 0;
                }
                break :blk;
            },
            @as(c_int, 'v') => {
                if (strncmp(bc, "verbose", strlen("verbose")) == @as(c_int, 0)) {
                    if (strstr(&bc[@as(c_int, 7)], "on") != null) {
                        verbose += 1;
                    } else if (strstr(&bc[@as(c_int, 7)], "off") != null) {
                        if (verbose > @as(c_int, 0)) {
                            verbose -= 1;
                        }
                    } else {
                        _ = printf("usage: verbose [on|off]\n");
                    }
                    return 1;
                }
                break :blk;
            },
            @as(c_int, 'j') => {
                if (strncmp(bc, "json_format", strlen("json_format")) == @as(c_int, 0)) {
                    if (strstr(&bc[@as(c_int, 11)], "off") != null) {
                        json_format = 0;
                    } else {
                        json_format = 1;
                    }
                    return 1;
                }
                if (strncmp(bc, "json_plus", strlen("json_plus")) == @as(c_int, 0)) {
                    if (strstr(&bc[@as(c_int, 11)], "off") != null) {
                        json_plus = blk_1: {
                            const tmp = @as(c_int, 0);
                            json_format = tmp;
                            break :blk_1 tmp;
                        };
                    } else {
                        json_plus = blk_1: {
                            const tmp = @as(c_int, 1);
                            json_format = tmp;
                            break :blk_1 tmp;
                        };
                    }
                    return 1;
                }
                if (strncmp(bc, "json", 4) == @as(c_int, 0)) {
                    _ = nr_marks(0);
                    json_plus = @intFromBool(@as(c_int, bc[@as(c_int, 4)]) == @as(c_int, '+'));
                    if (cnt > @as(c_int, 0)) {
                        if (strlen(bc) > strlen("json ")) {
                            var z: [*c]u8 = (bc + strlen("json ")) + @as(usize, @bitCast(@as(isize, @intCast(json_plus))));
                            _ = &z;
                            if (!(strchr(z, ' ') != null) and (findset(z, 0) != null)) {
                                patterns_json(z);
                                return 1;
                            }
                            json(z);
                        } else {
                            json(" ");
                        }
                    }
                    return 1;
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    return 2;
}
pub fn one_command(arg_bc: [*c]u8) callconv(.c) c_int {
    var bc = arg_bc;
    _ = &bc;
    var a: [*c]u8 = undefined;
    _ = &a;
    var b: [*c]u8 = undefined;
    _ = &b;
    var i: c_int = undefined;
    _ = &i;
    var n: c_int = undefined;
    _ = &n;
    const static_local_dfd = struct {
        var dfd: c_int = 0;
    };
    _ = &static_local_dfd;
    const static_local_s = struct {
        var s: [16]u8 = @import("std").mem.zeroes([16]u8);
    };
    _ = &static_local_s;
    if ((strlen(bc) == @as(usize, 0)) and (strlen(dflt) > @as(usize, 0))) {
        _ = strncpy(bc, dflt, 2048);
    }
    if ((strcmp(bc, "%{") != @as(c_int, 0)) and !(prog_fd != null)) {
        inverse = blk: {
            const tmp = @as(c_int, 0);
            inside_range = tmp;
            break :blk tmp;
        };
        and_mode = blk: {
            const tmp = blk_1: {
                const tmp_2 = @as(c_int, 0);
                top_up = tmp_2;
                break :blk_1 tmp_2;
            };
            top_only = tmp;
            break :blk tmp;
        };
    }
    prefix = blk: {
        const tmp = @as([*c]u8, null);
        suffix = tmp;
        break :blk tmp;
    };
    did_prep = blk: {
        const tmp = @as(c_int, 0);
        cnt = tmp;
        break :blk tmp;
    };
    if (static_local_dfd.dfd != @as(c_int, 0)) {
        _ = strcat(bc, "\n");
        if (@as(usize, @bitCast(@as(c_long, write(static_local_dfd.dfd, @ptrCast(@alignCast(bc)), strlen(bc))))) != strlen(bc)) {
            perror("write");
            _ = close(static_local_dfd.dfd);
            static_local_dfd.dfd = 0;
            return 1;
        }
        if (strncmp(bc, "end", 3) == @as(c_int, 0)) {
            _ = close(static_local_dfd.dfd);
            static_local_dfd.dfd = 0;
            _ = try_read(@ptrCast(@alignCast(&static_local_s.s)));
            _ = unlink(@ptrCast(@alignCast(&static_local_s.s)));
        }
        return 1;
    }
    if ((strncmp(bc, "def", 3) == @as(c_int, 0)) and ((@as(c_int, bc[@as(c_int, 3)]) == @as(c_int, ' ')) or (@as(c_int, bc[@as(c_int, 3)]) == @as(c_int, '\t')))) {
        _ = strcpy(@ptrCast(@alignCast(&static_local_s.s)), "/tmp/_c_XXXXXX");
        if ((blk: {
            const tmp = mkstemp(@ptrCast(@alignCast(&static_local_s.s)));
            static_local_dfd.dfd = tmp;
            break :blk tmp;
        }) < @as(c_int, 0)) {
            _ = fprintf(stderr, "error: cannot create tmp file for script definition\n");
            return 1;
        }
        _ = strcat(bc, "\n");
        if (@as(usize, @bitCast(@as(c_long, write(static_local_dfd.dfd, @ptrCast(@alignCast(bc)), strlen(bc))))) != strlen(bc)) {
            perror("write");
            _ = close(static_local_dfd.dfd);
            static_local_dfd.dfd = 0;
        }
        return 1;
    }
    blk: {
        switch (pre_scan(bc)) {
            @as(c_int, 0) => {
                return 0;
            },
            @as(c_int, 1) => {
                return 1;
            },
            else => {
                break :blk;
            },
        }
    }
    a = nextarg(bc);
    b = nextarg(a);
    n = @bitCast(@as(c_uint, @truncate(strlen(bc))));
    if ((@as(c_int, a.*) == @as(c_int, '(')) and (@as(c_int, b.*) == @as(c_int, '('))) {
        _ = printf("can have only one expression per command\n");
        return 1;
    }
    {
        i = 0;
        while ((n > @as(c_int, 0)) and (table[@bitCast(@as(isize, @intCast(i)))].cmd != null)) : (i += 1) {
            if (strncmp(bc, table[@bitCast(@as(isize, @intCast(i)))].cmd, @bitCast(@as(c_long, n))) == @as(c_int, 0)) {
                if (n < table[@bitCast(@as(isize, @intCast(i)))].n) {
                    _ = fprintf(stderr, "error: ambiguous, need");
                    _ = fprintf(stderr, " at least %d chars\n", table[@bitCast(@as(isize, @intCast(i)))].n);
                    break;
                }
                if ((strcmp(bc, "scripts") == @as(c_int, 0)) and (strcmp(table[@bitCast(@as(isize, @intCast(i)))].cmd, "stretch") == @as(c_int, 0))) {
                    continue;
                }
                var xx: c_int = @bitCast(@as(c_uint, @truncate(strlen(b))));
                _ = &xx;
                var yy: c_int = @bitCast(@as(c_uint, @truncate(strlen(a))));
                _ = &yy;
                if ((((xx == @as(c_int, 0)) and (yy > @as(c_int, 2))) and (@as(c_int, a.*) == @as(c_int, '('))) and (@as(c_int, a[@bitCast(@as(isize, @intCast(yy - @as(c_int, 1))))]) == @as(c_int, ')'))) {
                    a[@bitCast(@as(isize, @intCast(yy - @as(c_int, 1))))] = '\x00';
                    __zibra_goto("X");
                }
                if ((((xx > @as(c_int, 2)) and (@as(c_int, a.*) == @as(c_int, '('))) and (@as(c_int, b[@bitCast(@as(isize, @intCast(xx - @as(c_int, 1))))]) == @as(c_int, ')'))) and ((strlen(a) +% @as(usize, @bitCast(@as(c_long, xx)))) < @as(usize, @bitCast(@as(c_long, @as(c_int, 2048) - @as(c_int, 2)))))) {
                    b[@bitCast(@as(isize, @intCast(xx - @as(c_int, 1))))] = ' ';
                    __zibra_label("X");
                    _ = snprintf(@ptrCast(@alignCast(&specialcase)), @sizeOf(@TypeOf(specialcase)), "%s %s)", a, b);
                    a = @ptrCast(@alignCast(&specialcase));
                    b.* = '\x00';
                    {
                        var ob: [*c]u8 = b_cmd;
                        _ = &ob;
                        var oy: [*c]u8 = yytext;
                        _ = &oy;
                        b_cmd = blk: {
                            const tmp = @as([*c]u8, @ptrCast(@alignCast(&specialcase)));
                            yytext = tmp;
                            break :blk tmp;
                        };
                        if (prep_eval() != null) {
                            did_prep = 1;
                        } else {
                            did_prep = -@as(c_int, 1);
                        }
                        b_cmd = ob;
                        yytext = oy;
                    }
                }
                table[@bitCast(@as(isize, @intCast(i)))].f.?(a, b);
                if (((((((((((@as(c_int, bc.*) != @as(c_int, 'a')) and (@as(c_int, bc.*) != @as(c_int, 'd'))) and (@as(c_int, bc.*) != @as(c_int, 'h'))) and (@as(c_int, bc.*) != @as(c_int, 'i'))) and (@as(c_int, bc.*) != @as(c_int, 'l'))) and (@as(c_int, bc.*) != @as(c_int, 'p'))) and ((@as(c_int, bc.*) != @as(c_int, 'r')) or ((strncmp(bc, "re", 2) == @as(c_int, 0)) and (strncmp(bc, "reset", 5) != @as(c_int, 0))))) and (@as(c_int, bc.*) != @as(c_int, '?'))) and (@as(c_int, bc.*) != @as(c_int, '>'))) and !(inscript != 0)) and !(no_match != 0)) {
                    _ = printf("%d match%s\n", cnt, if (cnt == @as(c_int, 1)) @constCast("") else @constCast("es"));
                }
                break;
            }
        }
    }
    if (!(table[@bitCast(@as(isize, @intCast(i)))].cmd != null) and (n > @as(c_int, 0))) {
        do_script(bc, a, b);
    }
    return 1;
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
        if (((@as(c_int, b_cmd.*) != @as(c_int, '!')) and (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strchr(b_cmd, '#');
            r = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null))) and ((r == b_cmd) or (@as(c_int, (r - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\\')))) {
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
                if (@as(c_int, (r - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '\\')) {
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
            _ = printf("one_command: '%s' -- '%s'\n", b_cmd, if (r != null) r else @constCast(""));
        }
        if (!(one_command(b_cmd) != 0)) {
            return 0;
        }
        _ = fflush(stdout);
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
    var lastfnm: [*c]u8 = @constCast("");
    _ = &lastfnm;
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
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
            _ = fprintf(stderr, "error: usage list [n]\n");
            return;
        }
    }
    if (no_display != 0) {
        return;
    }
    {
        cur = prim;
        while (!(p_stop != 0) and (cur != null)) : (cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null)) {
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
            if (!(scrub != 0) and (!(lstfnm != null) or (strcmp(lstfnm, cobra_bfnm()) != @as(c_int, 0)))) {
                if (!(unnumbered != 0) and !(raw != 0)) {
                    if (Nfiles > @as(c_int, 1)) {
                        _ = fprintf(fd, "%s:", cobra_bfnm());
                    }
                    _ = fprintf(fd, "%d", lastn);
                    if (cur.*.bound != null) {
                        var z: [*c]u8 = strrchr(cur.*.bound.*.fnm, '/');
                        _ = &z;
                        z = if (z != null) z + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))) else cur.*.bound.*.fnm;
                        if (!(((tgrep != 0) and (lastn == cur.*.bound.*.lnr)) and (strcmp(cobra_bfnm(), z) == @as(c_int, 0)))) {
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
                reproduce(lcnt, if (t.* != 0) t else @constCast("0"));
            }
            if ((!(scrub != 0) and (hit != 0)) and ((tlnr > @as(c_int, 0)) or ((lstlnr + @as(c_int, 1)) != cobra_lnr()))) {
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
            if ((((source != 0) and (cur != null)) and (strlen(cur.*.fnm) > @as(usize, 0))) and (strcmp(cur.*.fnm, "stdin") != @as(c_int, 0))) {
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
                    if (((!(scrub != 0) and (c != null)) and !(cobra_texpr != null)) and !(unnumbered != 0)) {
                        if (strcmp(c, "global") == @as(c_int, 0)) {
                            _ = printf("  ");
                        }
                        if (!(tgrep != 0)) {
                            _ = fprintf(fd, "%12s%s:\t", c, if (strcmp(c, "global") != 0) @constCast("()") else @constCast(""));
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
        _ = fprintf(stderr, "warning: undo takes no arguments\n");
    }
    run_threads(undo_range);
    undo_matches();
}
pub fn preamble(arg_s: [*c]u8, arg_n: c_int) callconv(.c) [*c]u8 {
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
                _ = fprintf(stderr, "error: -cpp removed @cmnt tokens\n");
            }
        } else if (is_comments_or_source() == SRC) {
            if (!((static_local_warned.warned & @as(c_int, 2)) != 0)) {
                static_local_warned.warned |= 2;
                _ = fprintf(stderr, "error: to see @cmnt tokens, use the 'comments' command first\n");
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
    if ((@as(?*anyopaque, @ptrCast(@alignCast(from))) == @as(?*anyopaque, null)) or (@as(?*anyopaque, @ptrCast(@alignCast(upto))) == @as(?*anyopaque, null))) {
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
                    if (((top_up != 0) and (one_up(r, q) != 0)) or (!(top_up != 0) and (!(top_only != 0) or (same_level(r, q) != 0)))) {
                        if ((r_apply(r, q, s, 0) != 0) and (!(@as(c_int, t.*) != 0) or (r_apply(r, q.*.nxt, t, 1) != 0))) {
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
        _ = fprintf(stderr, "error: c[ontains]: unsupported qualifier\n");
        return;
    }
    if ((python != 0) and (top_only != 0)) {
        _ = fprintf(stderr, "error: the qualifier 'top' is not supported in python mode\n");
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(stderr, "error: invalid query -- missing pattern\n");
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
    if (((((inverse != 0) or (top_only != 0)) or (top_up != 0)) or (inside_range != 0)) or (and_mode != 0)) {
        _ = fprintf(stderr, "error: e[xtend] does not support qualifiers\n");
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
                    if (((top_up != 0) and (one_up(r, q) != 0)) or (!(top_up != 0) and (!(top_only != 0) or (same_level(r, q) != 0)))) {
                        if ((r_apply(r, q, s, 0) != 0) and (!(@as(c_int, t.*) != 0) or (r_apply(r, q.*.nxt, t, 1) != 0))) {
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
        _ = fprintf(stderr, "error: s[tretch]: unsupported qualifier\n");
        return;
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(stderr, "invalid query - s[tretch] (missing arg)\n");
        return;
    }
    global_s = preamble(s, 0);
    global_t = preamble(t, 1);
    run_bup_threads(stretch_range);
}
pub fn t_chain(arg_ref: [*c]const Prim, arg_p: [*c]const Prim, arg_s: [*c]u8, w: c_int) callconv(.c) c_int {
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
    _ = strcpy(@ptrCast(@alignCast(&mb)), s);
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
                            if (!(r_apply(r, q, s, 0) != 0) or ((@as(c_int, t.*) != 0) and !(t_chain(r, q.*.nxt, t, 1) != 0))) {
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
                    if (!(r_apply(r, r, s, 0) != 0) or ((@as(c_int, t.*) != 0) and !(t_chain(r, r.*.nxt, t, 1) != 0))) {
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
                    if ((r_apply(r, r, s, 0) != 0) and (((inverse != 0) and (r.*.mark != 0)) or (!(inverse != 0) and !(r.*.mark != 0)))) {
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
        _ = fprintf(stderr, "error: m[ark] does not support qualifiers top or up\n");
        return;
    }
    if (inverse != 0) {
        if (inside_range != 0) {
            _ = fprintf(stderr, "error: m[ark]: cannot combine 'not' and 'ir'\n");
            return;
        }
        if (and_mode != 0) {
            _ = fprintf(stderr, "error: m[ark]: cannot combine 'not' and '&'\n");
            return;
        }
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(stderr, "invalid query - mark '%s' - '%s'\n", s, t);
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
        _ = fprintf(stderr, "error: i[nspect] does not take qualifiers\n");
        return;
    }
    if (!(@as(c_int, fnm.*) != 0) or !(@as(c_int, lnr.*) != 0)) {
        _ = fprintf(stderr, "invalid query -- i[nspect] fnm lnr\n");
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
            if ((dest != null) and (@as(c_int, r.*.mset[@as(c_int, 0)]) == @as(c_int, @as(c_short, @truncate(r.*.mark))))) {
                q = dest;
            } else if ((r.*.jmp != null) and (@as(c_int, r.*.mset[@as(c_int, 0)]) == @as(c_int, @as(c_short, @truncate(r.*.mark))))) {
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
                        if ((r_apply(r, q, s, 0) != 0) and (!(@as(c_int, t.*) != 0) or (r_apply(r, q.*.nxt, t, 1) != 0))) {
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
    if (((((inverse != 0) or (top_only != 0)) or (top_up != 0)) or (inside_range != 0)) or (and_mode != 0)) {
        _ = fprintf(stderr, "error: n[ext] does not support qualifiers\n");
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
                        if ((r_apply(r, q, s, 0) != 0) and (!(@as(c_int, t.*) != 0) or (r_apply(r, q.*.nxt, t, 1) != 0))) {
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
    if (((((inverse != 0) or (top_only != 0)) or (top_up != 0)) or (inside_range != 0)) or (and_mode != 0)) {
        _ = fprintf(stderr, "error: b[ack] does not support qualifiers\n");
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
    _ = strcpy(as, s);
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
        _ = fflush(stdout);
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
            if ((static_local_script_nr.script_nr > @as(c_int, 1)) and (static_local_first_has_stop.first_has_stop == @as(c_int, 0))) {
                _ = fprintf(stderr, "error: saw multiple scripts (can only stream one)\n");
                _ = fprintf(stderr, "error: and initial script does not end with STOP\n");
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
                    _ = printf("%s:%d\t%s %d\n", r.*.fnm, r.*.lnr, if (prefix != null) prefix else @constCast(""), x);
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
        _ = fprintf(stderr, "error: w[ith]/eval does not support qualifiers\n");
        return;
    }
    if (!(@as(c_int, s.*) != 0)) {
        _ = fprintf(stderr, "error: w[ith]/eval missing argument\n");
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
            _ = fprintf(stderr, "error: dot equation contains size()\n");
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
    while (__isspace(@as(uchar, s.*)) != 0) {
        s += 1;
    }
    if (verbose == @as(c_int, 1)) {
        _ = printf("eval: '%s'\n", s);
    }
    if (@as(c_int, s.*) == @as(c_int, '(')) {
        var ln: c_int = @bitCast(@as(c_uint, @truncate(strlen(s) -% @as(usize, 1))));
        _ = &ln;
        _ = (ln < (@as(c_int, 2048) - @as(c_int, 2))) or ((blk: {
            __assert_fail("ln < MAXYYTEXT-2", "reference/upstream/src/cobra_lib.c", 3572, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        if (@as(c_int, s[@bitCast(@as(isize, @intCast(ln)))]) != @as(c_int, ')')) {
            _ = fprintf(stderr, "error: missing ) at end of '%s'\n", s);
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
            if (!(@as(c_int, s.*) != 0) or (strstr(table[@bitCast(@as(isize, @intCast(i)))].cmd, s) != null)) {
                _ = printf(" %c  %8s  %s\n", table[@bitCast(@as(isize, @intCast(i)))].cmd[@as(c_int, 0)], table[@bitCast(@as(isize, @intCast(i)))].cmd, table[@bitCast(@as(isize, @intCast(i)))].explanation);
                j += 1;
            }
        }
    }
    if (@as(c_int, s.*) != 0) {
        if (j != 0) {
            return;
        }
    }
    _ = printf(" %c  %8s  %s\n", @as(c_int, 'q'), @constCast("quit"), @constCast("         end cobra session"));
    _ = printf("\n");
    _ = printf("  %8s  %c %s\n", @constCast(">n"), @as(c_int, ' '), @constCast("        save marks and ranges in set n: 1..3"));
    _ = printf("  %8s  %c %s\n", @constCast(">=n"), @as(c_int, ' '), @constCast("        same as >n"));
    _ = printf("  %8s  %c %s\n", @constCast("<n"), @as(c_int, ' '), @constCast("        restore marks and ranges from set n: 1..3"));
    _ = printf("  %8s  %c %s\n", @constCast("<=n"), @as(c_int, ' '), @constCast("        same as <n"));
    _ = printf("  %8s  %c %s\n", @constCast("<|n"), @as(c_int, ' '), @constCast("        or <+n, add marks and ranges from set n (union)"));
    _ = printf("  %8s  %c %s\n", @constCast("<&n"), @as(c_int, ' '), @constCast("        or <*n, keep only marks and ranges also in set n (intersect)"));
    _ = printf("  %8s  %c %s\n", @constCast("<^n"), @as(c_int, ' '), @constCast("        or <-n, keep only marks and ranges not in set n (subtract)"));
    _ = printf("  %8s  %c %s\n", @constCast(": s"), @as(c_int, ' '), @constCast("        execute the script named s (cf cmdline arg -f)"));
    _ = printf("  %8s  %c %s\n", @constCast(". f"), @as(c_int, ' '), @constCast("        same as 'import f'"));
    _ = printf("  %8s  %c %s\n", @constCast("import f"), @as(c_int, ' '), @constCast("        load and execute commands from file f (cf cmdline arg -f)"));
    _ = printf("  %8s  %c %s\n", @constCast("! c"), @as(c_int, ' '), @constCast("        execute command(s) c in a background shell"));
    _ = printf("  %8s  %c %s\n", @constCast("%{  ...  %}"), @as(c_int, ' '), @constCast("     execute an inline Cobra program"));
    _ = printf("  %8s  %c %s\n", @constCast("def ... end"), @as(c_int, ' '), @constCast("     define a named script"));
    _ = printf("\nAdditional commands that cannot be abbreviated:\n");
    _ = printf("  %8s  %c %s\n", @constCast("cfg"), @as(c_int, ' '), @constCast("fct         show control-flow graph for function fct (cf fcg)"));
    _ = printf("  %8s  %c %s\n", @constCast("comments"), @as(c_int, ' '), @constCast("            switch to the comments token sequence (cf source)"));
    _ = printf("  %8s  %c %s\n", @constCast("context"), @as(c_int, ' '), @constCast("fct         show callers and callees of function fct"));
    _ = printf("  %8s  %c %s\n", @constCast("cpp"), @as(c_int, ' '), @constCast("off|on    disable/re-enable preprocessing"));
    _ = printf("  %8s  %c %s\n", @constCast("default"), @as(c_int, ' '), @constCast("c         set c as the default command on empty line (eg 'default !date'"));
    _ = printf("  %8s  %c %s\n", @constCast("fcts"), @as(c_int, ' '), @constCast("          mark all fct definitions"));
    _ = printf("  %8s  %c %s\n", @constCast("fcg"), @as(c_int, ' '), @constCast("[f|*] [g] show fct call graph [from fct f] [to fct g]"));
    _ = printf("  %8s  %c %s\n", @constCast("ff"), @as(c_int, ' '), @constCast("fct         find and display function fct"));
    _ = printf("  %8s  %c %s\n", @constCast("ft"), @as(c_int, ' '), @constCast("t         mark the definition of structure type t"));
    _ = printf("  %8s  %c %s\n", @constCast("json"), @as(c_int, ' '), @constCast("[msg]     print results of a pattern search (pe) in json format"));
    _ = printf("  %8s  %c %s\n", @constCast("ncore"), @as(c_int, ' '), @constCast("n         set the number of cores to use to n"));
    _ = printf("  %8s  %c %s\n", @constCast("quiet"), @as(c_int, ' '), @constCast("on|off    more/less verbose in script executions"));
    _ = printf("  %8s  %c %s\n", @constCast("save"), @as(c_int, ' '), @constCast("n         alternative syntax for: >n"));
    _ = printf("  %8s  %c %s\n", @constCast("re"), @as(c_int, ' '), @constCast("expr      match a token expression (cf commandline option -e expr)"));
    _ = printf("  %8s  %c %s\n", @constCast("pat"), @as(c_int, ' '), @constCast("[Name:] pattern   match a pattern (optionally stored in set 'Name')"));
    _ = printf("  %8s  %c %s\n", @constCast("pe"), @as(c_int, ' '), @constCast("[Name:] pattern   same as pat or pattern (pe=pattern expression)"));
    _ = printf("  %8s  %c %s\n", @constCast("pe"), @as(c_int, ' '), @constCast("A: B [+-&] C pe set union, difference, or intersection of B and C, stored in A"));
    _ = printf("  %8s  %c %s\n", @constCast("restore"), @as(c_int, ' '), @constCast("n         alternative syntax for: <n"));
    _ = printf("  %8s  %c %s\n", @constCast("seed"), @as(c_int, ' '), @constCast("fnm       seed markings by reading JSON formatted Cobra output file fnm"));
    _ = printf("  %8s  %c %s\n", @constCast("setlinks"), @as(c_int, ' '), @constCast("          set .bound field for if/else/switch/case/break stmnts"));
    _ = printf("  %8s  %c %s\n", @constCast("source"), @as(c_int, ' '), @constCast("            switch to the source code token sequence (cf comments)"));
    _ = printf("  %8s  %c %s\n", @constCast("stream"), @as(c_int, ' '), @constCast("[mode=text] [limit=N] [margin=N] when streaming input from stdin"));
    _ = printf("  %8s  %c %s\n", @constCast("terse"), @as(c_int, ' '), @constCast("on|off    enable/disable display of details with d/l/p"));
    _ = printf("  %8s  %c %s\n", @constCast("track"), @as(c_int, ' '), @constCast("start fnm|stop temporarily divert all output to fnm"));
    _ = printf("  %8s  %c %s\n", @constCast("unmark"), @as(c_int, ' '), @constCast("p [p2]    alternative syntax for: mark no p [p2]"));
    _ = printf("  %8s  %c %s\n", @constCast("verbose"), @as(c_int, ' '), @constCast("on|off    increas/decrease verbosity"));
    _ = printf("  %8s  %c %s\n", @constCast("view"), @as(c_int, ' '), @constCast("          list known command script names (also 'scripts')"));
    _ = printf("  %8s  %c %s\n", @constCast("="), @as(c_int, ' '), @constCast("[string [(expr)]    print nr of matches, with optional string/expr"));
    _ = printf("\nFile Browsing\n");
    _ = printf("  B file.c\t\tbrowse file.c, starting at line 1\n");
    _ = printf("  B file.c N\t\tbrowse file.c, starting at line N\n");
    _ = printf("  B N\t\t\tcontinue browsing, moving to line N\n");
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
    _ = printf("    top -- restrict to matching at same nesting level as mark (contains, stretch)\n");
    _ = printf("    up  -- restrict to matching one nesting level up as mark (contains, stretch)\n");
    _ = printf("\nToken Patterns\n");
    _ = printf("  token-names can be identifiers, operators, keywords, or tokens\n");
    _ = printf("\nToken Types\n");
    _ = printf("  names starting with @ are considered typenames, with the following meaning:\n");
    _ = printf("    @cpp (preprocessor directive)\n");
    _ = printf("    @modifier  (long, short, signed, unsigned)\n");
    _ = printf("    @qualifier (const, volatile)\n");
    _ = printf("    @storage   (static, extern, register, auto)\n");
    _ = printf("    @type      (int, char, float, double, void)\n");
    _ = printf("    @ident (identifier), @chr, @str (string), @key (C keyword), @oper (operator)\n");
    _ = printf("    @const (or more specific: @const_int, @const_hex, @const_oct, const_flt, const_bin),\n");
    _ = printf("    @cmnt (see Comment Handling below)\n");
    _ = printf("  struct, union, and enum are categorized as @key (i.e., keywords)\n");
    _ = printf("  commands can be separated by newlines or semi-colons\n");
    _ = printf("\nComment Handling\n");
    _ = printf("  Comments (counting as white-space) are removed from the main token sequence, but\n");
    _ = printf("  preserved in a separate token sequence. You can switch to that token seqience\n");
    _ = printf("  with the 'comments' command, and switch back to the main sequence with the 'source'\n");
    _ = printf("  command\n");
    _ = printf("  (unless -cpp preprocessing is defined, which removes all comments\n");
    _ = printf("  or when reading streaming input from stdin, which leaves all comments in place\n");
    _ = printf("  all comment tokens keep their filename and linenumber attributes\n");
    _ = printf("  the comment tokens also contain a .bound field that points to the sucessor token in\n");
    _ = printf("  the original source text (which could of course still be another comment)\n");
    _ = printf("  if starting cobra without the -cpp flag and you later enable preprocessing\n");
    _ = printf("  with a 'cpp on' command, the separate token stream is preserved and remains accessible\n");
    _ = printf("\nExpressions\n");
    _ = printf("  expressions are boolean clauses enclosed in round braces\n");
    _ = printf("  e.g.: mark (a <= b && (.lnr < 100 || .fnm == cobra_lib.c))\n");
    _ = printf("  the usual arithmetic and boolean operators can be used.\n");
    _ = printf("  operands can be constants or .len, .curly, .round, .bracket, .fct or .fnm\n");
    _ = printf("\nSpecial Symbols\n");
    _ = printf("  the symbol $$ refers to the text of the current token,\n");
    _ = printf("  which can be useful with mark ir in scripts\n");
}
pub fn ctokens(arg_talk: c_int) callconv(.c) void {
    var talk = arg_talk;
    _ = &talk;
    if (((((talk != 0) and !(no_match != 0)) and !(cobra_commands != null)) and !(cobra_target != null)) and !(cobra_texpr != null)) {
        _ = printf("%d core%s, %d files, %d tokens\n", Ncore, if (Ncore > @as(c_int, 1)) @constCast("s") else @constCast(""), Nfiles, count);
    }
    set_ranges(prim, plst, 3);
}
pub fn ihandler(arg_unused: c_int) callconv(.c) void {
    var unused = arg_unused;
    _ = &unused;
    p_stop += 1;
    stop_threads();
    _ = printf("\ninterrupt\n: ");
    _ = fflush(stdout);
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
    _ = (prog_fd != null) or ((blk: {
        __assert_fail("prog_fd", "reference/upstream/src/cobra_lib.c", 3812, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    rewind(prog_fd);
    while (fgets(@ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))), prog_fd) != null) {
        lns += 1;
        _ = fprintf(fd, "%c%2d %s", if (lns == p_lnr) @as(c_int, '>') else @as(c_int, ' '), lns, @as([*c]u8, @ptrCast(@alignCast(&buf))));
    }
}
pub export fn set_regex(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    if (re_set[@as(c_int, 0)] != 0) {
        _ = fprintf(stderr, "error: too many regular expressions in eval (%s)\n", s);
        return;
    }
    _ = regstart(0, s);
}
pub export fn regex_match(n: c_int, arg_s: [*c]const u8) c_int {
    _ = &n;
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "regex_match".*;
    };
    _ = &static_local___func__;
    _ = ((n >= @as(c_int, 0)) and (n < @as(c_int, 16))) or ((blk: {
        __assert_fail("n >= 0 && n < MAX_RE", "reference/upstream/src/cobra_lib.c", 3836, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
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
pub const struct_winsize = extern struct {
    ws_row: c_ushort,
    ws_col: c_ushort,
    ws_xpixel: c_ushort,
    ws_ypixel: c_ushort,
};
pub const cc_t = u8;
pub const speed_t = c_uint;
pub const tcflag_t = c_uint;
pub const struct_termios = extern struct {
    c_iflag: tcflag_t,
    c_oflag: tcflag_t,
    c_cflag: tcflag_t,
    c_lflag: tcflag_t,
    c_line: cc_t,
    c_cc: [32]cc_t,
    __c_ispeed: speed_t,
    __c_ospeed: speed_t,
    pub const cfgetospeed = __root.cfgetospeed;
    pub const cfgetispeed = __root.cfgetispeed;
    pub const cfsetospeed = __root.cfsetospeed;
    pub const cfsetispeed = __root.cfsetispeed;
};
pub extern fn cfgetospeed([*c]const struct_termios) speed_t;
pub extern fn cfgetispeed([*c]const struct_termios) speed_t;
pub extern fn cfsetospeed([*c]struct_termios, speed_t) c_int;
pub extern fn cfsetispeed([*c]struct_termios, speed_t) c_int;
pub extern fn tcgetattr(c_int, [*c]struct_termios) c_int;
pub extern fn tcsetattr(c_int, c_int, [*c]const struct_termios) c_int;
pub extern fn tcgetwinsize(c_int, [*c]struct_winsize) c_int;
pub extern fn tcsetwinsize(c_int, [*c]const struct_winsize) c_int;
pub extern fn tcsendbreak(c_int, c_int) c_int;
pub extern fn tcdrain(c_int) c_int;
pub extern fn tcflush(c_int, c_int) c_int;
pub extern fn tcflow(c_int, c_int) c_int;
pub extern fn tcgetsid(c_int) pid_t;
pub var n_tio: struct_termios = @import("std").mem.zeroes(struct_termios);
pub fn re_enable() callconv(.c) void {
    n_tio.c_lflag |= @bitCast(@as(c_int, @as(c_int, 2) | @as(c_int, 8)));
    n_tio.c_iflag &= @bitCast(@as(c_int, ~@as(c_int, 128)));
    _ = tcsetattr(0, 0, &n_tio);
    if (system("stty sane") < @as(c_int, 0)) {
        _ = fprintf(stderr, "cobra: could not reset stty\n");
    }
}
pub export fn @"noreturn"() void {
    _ = fprintf(stderr, "cobra: fatal error\n");
    re_enable();
    exit(1);
}
pub export fn cobra_main() void {
    var ch: c_int = undefined;
    _ = &ch;
    var i: c_int = undefined;
    _ = &i;
    var n: c_int = undefined;
    _ = &n;
    var m: c_int = undefined;
    _ = &m;
    var h_ptr: [*c]History = null;
    _ = &h_ptr;
    var buf: [2048]u8 = undefined;
    _ = &buf;
    ctokens(1);
    if ((cobra_target != null) and (cobra_texpr != null)) {
        _ = printf("cobra: cannot specify both -f and -expr or -pattern\n");
        return;
    }
    set_tmpname(@ptrCast(@alignCast(&CobraProg)), "cobra_prg", @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(CobraProg))))));
    set_tmpname(@ptrCast(@alignCast(&CobraDot)), "cobra_dot", @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(CobraDot))))));
    set_tmpname(@ptrCast(@alignCast(&FsmDot)), "cobra_fsm", @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(FsmDot))))));
    _ = signal(2, cleanup);
    _ = snprintf(@ptrCast(@alignCast(&ShowDot)), @sizeOf(@TypeOf(ShowDot)), "%s %s%s &", @constCast("dot -Tx11"), C_TMP, @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
    _ = snprintf(@ptrCast(@alignCast(&ShowFsm)), @sizeOf(@TypeOf(ShowFsm)), "%s %s%s &", @constCast("dot -Tx11"), C_TMP, @as([*c]u8, @ptrCast(@alignCast(&FsmDot))));
    yytext = @ptrCast(@alignCast(emalloc(@as(c_ulong, 2048) *% @sizeOf(u8), 67)));
    if (cobra_texpr != null) {
        cobra_te(cobra_texpr, 0, 0, 0);
        done();
        return;
    }
    if (cobra_target != null) {
        no_match = 1;
        read_scripts();
        if (!(cobra_commands != null)) {
            done();
            return;
        }
    }
    if (cobra_commands != null) {
        if (strlen(cobra_commands) >= @sizeOf(@TypeOf(buf))) {
            _ = printf("cobra: command too long (max %d chars)\n", @as(c_int, @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf)))))));
            done();
            return;
        }
        if (verbose > @as(c_int, 1)) {
            _ = printf("execute cobra commands\n");
        }
        _ = strcpy(@ptrCast(@alignCast(&buf)), cobra_commands);
        _ = one_line(trimline(@ptrCast(@alignCast(&buf))));
        done();
        return;
    }
    if (!(gui != 0)) {
        _ = tcgetattr(0, &n_tio);
        n_tio.c_lflag &= @bitCast(@as(c_int, ~@as(c_int, 2) & ~@as(c_int, 8)));
        n_tio.c_lflag |= @bitCast(@as(c_int, @as(c_int, 1)));
        _ = tcsetattr(0, 0, &n_tio);
        _ = signal(2, ihandler);
        _ = atexit(re_enable);
    }
    while (true) {
        if (gui != 0) {
            _ = printf("Ready: \n");
            _ = fflush(stdout);
            if (!(fgets(@ptrCast(@alignCast(&buf)), @bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(buf))))), stdin) != null)) {
                break;
            }
        } else {
            if (!(prog_fd != null) and !(no_echo != 0)) {
                _ = printf("%c: ", @as(c_int, 13));
            }
            n = 0;
            _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buf))))), 0, @sizeOf(@TypeOf(buf)));
            while (true) {
                m = 0;
                _ = signal(2, @as(?*const fn (c_int) callconv(.c) void, @ptrFromInt(@as(usize, @intCast(@as(c_int, 1))))));
                ch = fgetc(stdin);
                _ = signal(2, ihandler);
                buf[
                    @bitCast(@as(isize, @intCast(blk: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    })))
                ] = @bitCast(@as(i8, @truncate(ch)));
                blk: {
                    switch (ch) {
                        @as(c_int, 127), @as(c_int, 8) => {
                            buf[
                                @bitCast(@as(isize, @intCast(blk_1: {
                                    const ref = &n;
                                    ref.* -= 1;
                                    break :blk_1 ref.*;
                                })))
                            ] = '\x00';
                            __zibra_label("erase");
                            if (n > @as(c_int, 0)) {
                                buf[
                                    @bitCast(@as(isize, @intCast(blk_1: {
                                        const ref = &n;
                                        ref.* -= 1;
                                        break :blk_1 ref.*;
                                    })))
                                ] = '\x00';
                                m = 1;
                            }
                            break :blk;
                        },
                        @as(c_int, 21) => {
                            n = 0;
                            m = @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&buf))))));
                            _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buf))))), 0, @sizeOf(@TypeOf(buf)));
                            break :blk;
                        },
                        @as(c_int, 23) => {
                            buf[
                                @bitCast(@as(isize, @intCast(blk_1: {
                                    const ref = &n;
                                    ref.* -= 1;
                                    break :blk_1 ref.*;
                                })))
                            ] = '\x00';
                            m = @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&buf))))));
                            while ((n >= @as(c_int, 0)) and (@as(c_int, buf[@bitCast(@as(isize, @intCast(n)))]) != @as(c_int, ' '))) {
                                buf[
                                    @bitCast(@as(isize, @intCast(blk_1: {
                                        const ref = &n;
                                        const tmp = ref.*;
                                        ref.* -= 1;
                                        break :blk_1 tmp;
                                    })))
                                ] = '\x00';
                            }
                            if (n > @as(c_int, 0)) {
                                n += 1;
                            }
                            break :blk;
                        },
                        @as(c_int, 27) => {
                            buf[
                                @bitCast(@as(isize, @intCast(blk_1: {
                                    const ref = &n;
                                    ref.* -= 1;
                                    break :blk_1 ref.*;
                                })))
                            ] = '\x00';
                            if (fgetc(stdin) != @as(c_int, 91)) {
                                continue;
                            }
                            blk_1: {
                                switch (fgetc(stdin)) {
                                    @as(c_int, 65) => {
                                        if ((h_ptr != null) and (h_ptr.*.prv != null)) {
                                            h_ptr = h_ptr.*.prv;
                                        } else if (!(h_ptr != null)) {
                                            h_ptr = h_last;
                                        }
                                        break :blk_1;
                                    },
                                    @as(c_int, 66) => {
                                        if (h_ptr != null) {
                                            if (h_ptr.*.nxt != null) {
                                                h_ptr = h_ptr.*.nxt;
                                            } else {
                                                n = 0;
                                                m = @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&buf))))));
                                                _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buf))))), 0, @sizeOf(@TypeOf(buf)));
                                                h_ptr = null;
                                                __zibra_goto("X");
                                            }
                                        }
                                        break :blk_1;
                                    },
                                    @as(c_int, 67) => {
                                        continue;
                                    },
                                    @as(c_int, 68) => {
                                        __zibra_goto("erase");
                                        break :blk_1;
                                    },
                                    else => {
                                        break :blk_1;
                                    },
                                }
                            }
                            if ((h_ptr != null) and (strlen(h_ptr.*.s) < @sizeOf(@TypeOf(buf)))) {
                                m = @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&buf))))));
                                _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buf))))), 0, @sizeOf(@TypeOf(buf)));
                                _ = snprintf(@ptrCast(@alignCast(&buf)), @sizeOf(@TypeOf(buf)), "%s", h_ptr.*.s);
                                n = @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&buf))))));
                            } else {
                                continue;
                            }
                            break :blk;
                        },
                        -@as(c_int, 1) => {
                            __zibra_goto("out");
                            if (!(no_echo != 0)) {
                                _ = putchar(ch);
                            }
                            __zibra_goto("Y");
                            break :blk;
                        },
                        else => {
                            if (!(no_echo != 0)) {
                                _ = putchar(ch);
                            }
                            __zibra_goto("Y");
                            break :blk;
                        },
                    }
                }
                __zibra_label("X");
                _ = printf("%c%s %s", @as(c_int, 13), if (prog_fd != null) @constCast("") else @constCast(":"), @as([*c]u8, @ptrCast(@alignCast(&buf))));
                {
                    i = 0;
                    while (i < m) : (i += 1) {
                        _ = putchar(' ');
                    }
                }
                {
                    i = 0;
                    while (i < m) : (i += 1) {
                        _ = putchar(8);
                    }
                }
                __zibra_label("Y");
                if (!(((ch != @as(c_int, '\n')) and (@as(c_ulong, @bitCast(@as(c_long, n))) < @sizeOf(@TypeOf(buf)))) and (p_stop < @as(c_int, 10)))) break;
            }
        }
        if (!(one_line(trimline(@ptrCast(@alignCast(&buf)))) != 0)) {
            break;
        }
        h_ptr = null;
        p_stop = 0;
    }
    __zibra_label("out");
    if (!(gui != 0)) {
        re_enable();
    }
    done();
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
        _ = fprintf(stderr, "warning: switching back to source stream\n");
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
            _ = printf("%s flag '%s' (expecting on or off)\n", if (strlen(s) > @as(usize, 0)) @constCast("unrecognized") else @constCast("missing"), s);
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
            _ = fprintf(stderr, "error: cpp was disabled on the command-line\n");
            static_local_warned.warned = 1;
        }
        return;
    }
    no_cpp = @as(c_int, 1) - no_cpp;
    if (!(no_match != 0)) {
        _ = printf("preprocessing: %s\n", if (no_cpp != 0) @constCast("disabled") else @constCast("enabled"));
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
pub const re_pattern_buffer = struct_re_pattern_buffer;
pub const winsize = struct_winsize;
pub const termios = struct_termios;
