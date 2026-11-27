// Zibra graph display removed (Apache-2.0); graph computation kept.
const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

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
pub extern fn vsnprintf(noalias [*c]u8,
usize, noalias [*c]const u8, [*c]struct___va_list_tag_1)
c_int;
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
pub extern fn bsearch(?*const anyopaque,
?*const anyopaque, usize, usize,
?*const fn (?*const anyopaque, ?*const
anyopaque) callconv(.c) c_int) ?*anyopaque;
pub extern fn qsort(?*anyopaque,
usize, usize, ?*const fn (?*const
anyopaque, ?*const anyopaque) callconv(.c)
c_int) void;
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
pub fn strncpy(noalias zb_dest: [*c]u8, noalias zb_src: [*c]const u8, zb_n: usize) [*c]u8 {
    return zibra_libc.zb_strncpy(zb_dest, zb_src, zb_n);
}
pub extern fn strcat(noalias [*c]u8, noalias [*c]const u8) [*c]u8;
pub extern fn strncat(noalias [*c]u8, noalias [*c]const u8, usize) [*c]u8;
pub fn strcmp(zb_a: [*c]const u8, zb_b: [*c]const u8) c_int {
    return zibra_libc.zb_strcmp(zb_a, zb_b);
}
pub fn strncmp(zb_a: [*c]const u8, zb_b: [*c]const u8, zb_n: usize) c_int {
    return zibra_libc.zb_strncmp(zb_a, zb_b, zb_n);
}
pub extern fn strcoll([*c]const u8, [*c]const u8) c_int;
pub extern fn strxfrm(noalias [*c]u8, noalias [*c]const u8, usize) usize;
pub fn strchr(zb_s: [*c]const u8, zb_c: c_int) [*c]u8 {
    return zibra_libc.zb_strchr(zb_s, zb_c);
}
pub extern fn strrchr([*c]const u8, c_int) [*c]u8;
pub extern fn strcspn([*c]const u8, [*c]const u8) usize;
pub extern fn strspn([*c]const u8, [*c]const u8) usize;
pub extern fn strpbrk([*c]const u8, [*c]const u8) [*c]u8;
pub fn strstr(zb_haystack: [*c]const u8, zb_needle: [*c]const u8) [*c]u8 {
    return zibra_libc.zb_strstr(zb_haystack, zb_needle);
}
pub extern fn strtok(noalias [*c]u8, noalias [*c]const u8) [*c]u8;
pub fn strlen(zb_s: [*c]const u8) usize {
    return zibra_libc.zb_strlen(zb_s);
}
pub extern fn strerror(c_int) [*c]u8;
pub const sig_atomic_t = c_int;
pub extern fn signal(c_int, ?*const
fn (c_int) callconv(.c) void) ?*const
fn (c_int) callconv(.c) void;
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
    return @intFromBool((_c == @as(c_int,
    ' ')) or ((@as(c_uint, @bitCast(@as(c_int,
    _c))) -% @as(c_uint, '\t')) < @as(c_uint,
    5)));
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
// intermediate/src/cobra_fcg.c:1:1: warning: struct demoted to opaque type - has bitfield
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
pub extern fn strftime(noalias [*c]u8,
usize, noalias [*c]const u8, noalias
[*c]const struct_tm) usize;
pub extern fn gmtime([*c]const time_t) [*c]struct_tm;
pub extern fn localtime([*c]const time_t) [*c]struct_tm;
pub extern fn asctime([*c]const struct_tm) [*c]u8;
pub extern fn ctime([*c]const time_t) [*c]u8;
pub extern fn timespec_get(?*struct_timespec, c_int) c_int;
pub extern fn pthread_create(noalias
[*c]pthread_t, noalias [*c]const
pthread_attr_t, ?*const fn (?*anyopaque)
callconv(.c) ?*anyopaque, noalias
?*anyopaque) c_int;
pub extern fn pthread_detach(pthread_t) c_int;
pub extern fn pthread_exit(?*anyopaque) noreturn;
pub extern fn pthread_join(pthread_t, [*c]?*anyopaque) c_int;
pub extern fn pthread_self() pthread_t;
pub extern fn pthread_equal(pthread_t, pthread_t) c_int;
pub extern fn pthread_setcancelstate(c_int, [*c]c_int) c_int;
pub extern fn pthread_setcanceltype(c_int, [*c]c_int) c_int;
pub extern fn pthread_testcancel() void;
pub extern fn pthread_cancel(pthread_t) c_int;
pub extern fn pthread_getschedparam(pthread_t,
noalias [*c]c_int, noalias [*c]struct_sched_param)
c_int;
pub extern fn pthread_setschedparam(pthread_t, c_int, [*c]const struct_sched_param) c_int;
pub extern fn pthread_setschedprio(pthread_t, c_int) c_int;
pub extern fn pthread_once([*c]pthread_once_t, ?*const fn () callconv(.c) void) c_int;
pub extern fn pthread_mutex_init(noalias
[*c]pthread_mutex_t, noalias [*c]const
pthread_mutexattr_t) c_int;
pub extern fn pthread_mutex_lock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_unlock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_trylock([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_timedlock(noalias
[*c]pthread_mutex_t, noalias ?*const
struct_timespec) c_int;
pub extern fn pthread_mutex_destroy([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_consistent([*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_getprioceiling(noalias
[*c]const pthread_mutex_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutex_setprioceiling(noalias
[*c]pthread_mutex_t, c_int, noalias
[*c]c_int) c_int;
pub extern fn pthread_cond_init(noalias
[*c]pthread_cond_t, noalias [*c]const
pthread_condattr_t) c_int;
pub extern fn pthread_cond_destroy([*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_wait(noalias [*c]pthread_cond_t, noalias [*c]pthread_mutex_t) c_int;
pub extern fn pthread_cond_timedwait(noalias
[*c]pthread_cond_t, noalias [*c]pthread_mutex_t,
noalias ?*const struct_timespec)
c_int;
pub extern fn pthread_cond_broadcast([*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_signal([*c]pthread_cond_t) c_int;
pub extern fn pthread_rwlock_init(noalias
[*c]pthread_rwlock_t, noalias [*c]const
pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlock_destroy([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_rdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_tryrdlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedrdlock(noalias
[*c]pthread_rwlock_t, noalias ?*const
struct_timespec) c_int;
pub extern fn pthread_rwlock_wrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_trywrlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedwrlock(noalias
[*c]pthread_rwlock_t, noalias ?*const
struct_timespec) c_int;
pub extern fn pthread_rwlock_unlock([*c]pthread_rwlock_t) c_int;
pub extern fn pthread_spin_init([*c]pthread_spinlock_t, c_int) c_int;
pub extern fn pthread_spin_destroy([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_lock([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_trylock([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_unlock([*c]pthread_spinlock_t) c_int;
pub extern fn pthread_barrier_init(noalias
[*c]pthread_barrier_t, noalias [*c]const
pthread_barrierattr_t, c_uint) c_int;
pub extern fn pthread_barrier_destroy([*c]pthread_barrier_t) c_int;
pub extern fn pthread_barrier_wait([*c]pthread_barrier_t) c_int;
pub extern fn pthread_key_create([*c]pthread_key_t,
?*const fn (?*anyopaque) callconv(.c)
void) c_int;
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
pub extern fn pthread_attr_getstack(noalias
[*c]const pthread_attr_t, noalias
[*c]?*anyopaque, noalias [*c]usize)
c_int;
pub extern fn pthread_attr_setstack([*c]pthread_attr_t, ?*anyopaque, usize) c_int;
pub extern fn pthread_attr_getscope(noalias [*c]const pthread_attr_t, noalias [*c]c_int) c_int;
pub extern fn pthread_attr_setscope([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_getschedpolicy(noalias
[*c]const pthread_attr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_attr_setschedpolicy([*c]pthread_attr_t, c_int) c_int;
pub extern fn pthread_attr_getschedparam(noalias
[*c]const pthread_attr_t, noalias
[*c]struct_sched_param) c_int;
pub extern fn pthread_attr_setschedparam(noalias
[*c]pthread_attr_t, noalias [*c]const
struct_sched_param) c_int;
pub extern fn pthread_attr_getinheritsched(noalias
[*c]const pthread_attr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_attr_setinheritsched([*c]pthread_attr_t, c_int) c_int;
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
pub extern fn pthread_mutexattr_getrobust(noalias
[*c]const pthread_mutexattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_gettype(noalias
[*c]const pthread_mutexattr_t, noalias
[*c]c_int) c_int;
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
pub extern fn pthread_condattr_getclock(noalias
[*c]const pthread_condattr_t, noalias
[*c]clockid_t) c_int;
pub extern fn pthread_condattr_getpshared(noalias
[*c]const pthread_condattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_rwlockattr_init([*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_destroy([*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_setpshared([*c]pthread_rwlockattr_t, c_int) c_int;
pub extern fn pthread_rwlockattr_getpshared(noalias
[*c]const pthread_rwlockattr_t, noalias
[*c]c_int) c_int;
pub extern fn pthread_barrierattr_destroy([*c]pthread_barrierattr_t) c_int;
pub extern fn pthread_barrierattr_getpshared(noalias
[*c]const pthread_barrierattr_t,
noalias [*c]c_int) c_int;
pub extern fn pthread_barrierattr_init([*c]pthread_barrierattr_t) c_int;
pub extern fn pthread_barrierattr_setpshared([*c]pthread_barrierattr_t, c_int) c_int;
pub extern fn pthread_atfork(?*const
fn () callconv(.c) void, ?*const
fn () callconv(.c) void, ?*const
fn () callconv(.c) void) c_int;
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
pub extern fn _pthread_cleanup_push(
[*c]struct___ptcb, ?*const fn (?*anyopaque)
callconv(.c) void, ?*anyopaque) void;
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
    pub const add_stream = __root.add_stream;
    pub const do_eval = __root.do_eval;
    pub const evaluate = __root.evaluate;
    pub const matches_suppress = __root.matches_suppress;
    pub const add_def = __root.add_def;
    pub const add_caller = __root.add_caller;
    pub const fct_which = __root.fct_which;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
    pub const def = __root.add_def;
    pub const caller = __root.add_caller;
    pub const which = __root.fct_which;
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
    pub const from_src = __root.from_src;
    pub const find_dest = __root.find_dest;
    pub const find_path = __root.find_path;
    pub const to_dest = __root.to_dest;
    pub const from_src_to_dest = __root.from_src_to_dest;
    pub const find_match = __root.find_match;
    pub const src = __root.from_src;
    pub const dest = __root.find_dest;
    pub const match = __root.find_match;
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
pub extern var cl_var: [*c]ArgList;
pub extern fn get_bound() [*c]Bound;
pub extern var track_fd: [*c]FILE;
pub extern fn seenbefore([*c]const u8, c_int) [*c]Files;
pub extern fn prep_eval() [*c]Lextok;
pub extern fn bound_prim([*c]const u8, c_int) [*c]Prim;
pub extern fn cp_pset([*c]u8, [*c]Lextok, c_int) [*c]Prim;
pub extern fn bound_text([*c]const u8, c_int) [*c]u8;
pub extern fn check_args([*c]u8, [*c]const u8) [*c]u8;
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
pub extern fn nr_marks_range(?*anyopaque) ?*anyopaque;
pub extern fn restore_range(?*anyopaque) ?*anyopaque;
pub extern fn save_range(?*anyopaque) ?*anyopaque;
pub extern fn Nthreads_set(c_int) void;
pub extern fn cfg(from_f: [*c]u8, to_f: [*c]u8) void;
pub extern fn clear_file_list() void;
pub extern fn cobra_te([*c]u8, c_int, c_int, c_int) void;
pub extern fn comments_or_source(c_int) void;
pub extern fn declarations() void;
pub extern fn do_typedefs(c_int) void;
pub extern fn dogrep([*c]const u8) void;
pub extern fn dp_help() void;
pub extern fn dump_tree([*c]Lextok, c_int) void;
pub extern fn eval_prog([*c][*c]Prim, [*c]Lextok, [*c]Rtype, c_int) void;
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
pub export var flist: [*c][*c]FHtab = null;
pub var path: c_int = 1;
pub var last_fct: [*c]FList = null;
pub fn add_def(arg_c: [*c]const Prim, arg_r: [*c]const Prim, ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var c = arg_c;
    _ = &c;
    var r = arg_r;
    _ = &r;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [7:0]u8 = "add_def".*;
    };
    _ = &static_local___func__;
    var n: [*c]FHtab = undefined;
    _ = &n;
    var q: [*c]FList = undefined;
    _ = &q;
    var prev_n: [*c]FList = null;
    _ = &prev_n;
    var m: c_int = undefined;
    _ = &m;
    var x: [*c]const Prim = undefined;
    _ = &x;
    var s: [*c]u8 = r.*.txt;
    _ = &s;
    var y: [*c]u8 = null;
    _ = &y;
    _ = ((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        __assert_fail("ix >= 0 && ix < Ncore",
        "reference/upstream/src/cobra_fcg.c",
        26, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (cplusplus != 0) {
        x = r;
        if (((x != null) and (x.*.prv
        != null)) and (strcmp(x.*.prv.*.txt,
        "::") == @as(c_int, 0))) {
            x = x.*.prv.*.prv;
            if ((x != null) and (strcmp(x.*.typ, "ident") == @as(c_int, 0))) {
                y = x.*.txt;
            }
        }
    }
    m = @bitCast(@as(c_uint, @truncate(hasher(s)
    & @as(uint, @bitCast(@as(c_int, @as(c_int,
    512) - @as(c_int, 1)))))));
    n = flist[@bitCast(@as(isize, @intCast(ix)))];
    if (n != null) {
        q = n.*.fht[@bitCast(@as(isize, @intCast(m)))];
        while (q != null) : ({
            prev_n = q;
            q = q.*.nxt;
        }) {
            var cmp: c_int = strcmp(q.*.nm, s);
            _ = &cmp;
            if (cmp > @as(c_int, 0)) {
                break;
            }
            if (((cmp == @as(c_int,
        0)) and (strcmp(q.*.p.*.fnm, r.*.fnm)
        == @as(c_int, 0))) and (((!(cplusplus
        != 0) or !(y != null)) or !(q.*.ns
        != null)) or (strcmp(q.*.ns, y) ==
        @as(c_int, 0)))) {
                return;
            }
        }
    }
    q = @ptrCast(@alignCast(hmalloc(@sizeOf(FList), ix, 115)));
    q.*.nm = @ptrCast(@alignCast(hmalloc(strlen(s) +% @as(usize, 1), ix, 115)));
    _ = strcpy(q.*.nm, s);
    q.*.p = @ptrCast(@alignCast(@constCast(r)));
    q.*.q = c;
    if ((cplusplus != 0) and (y != null)) {
        q.*.ns = @ptrCast(@alignCast(hmalloc(strlen(y) +% @as(usize, 1), ix, 116)));
        _ = strcpy(q.*.ns, y);
    }
    if (!(prev_n != null)) {
        q.*.nxt =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(m)))];
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht[@bitCast(@as(isize, @intCast(m)))] = q;
    } else {
        q.*.nxt = prev_n.*.nxt;
        prev_n.*.nxt = q;
    }
    last_fct = q;
}
pub fn add_caller(arg_r: [*c]Prim, arg_x: [*c]Prim, ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var r = arg_r;
    _ = &r;
    var x = arg_x;
    _ = &x;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "add_caller".*;
    };
    _ = &static_local___func__;
    var c: [*c]FList = null;
    _ = &c;
    var fct: [*c]u8 = x.*.txt;
    _ = &fct;
    var ns: [*c]u8 = null;
    _ = &ns;
    _ = ((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        __assert_fail("ix >= 0 && ix < Ncore",
        "reference/upstream/src/cobra_fcg.c",
        86, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (!(last_fct != null)) {
        return;
    }
    if (((((cplusplus != 0) and (x.*.prv
    != null)) and (x.*.prv.*.prv != null))
    and (strcmp(x.*.prv.*.txt, "::")
    == @as(c_int, 0))) and (strcmp(x.*.prv.*.prv.*.typ,
    "ident") == @as(c_int, 0))) {
        ns = x.*.prv.*.prv.*.txt;
    } else {
        ns = last_fct.*.nm;
    }
    {
        c = last_fct.*.calls;
        while (c != null) : (c = c.*.nxt) {
            if ((strcmp(c.*.nm, fct)
        == @as(c_int, 0)) and (((!(cplusplus
        != 0) or !(ns != null)) or !(last_fct.*.ns
        != null)) or (strcmp(ns, last_fct.*.ns)
        == @as(c_int, 0)))) {
                return;
            }
        }
    }
    c = @ptrCast(@alignCast(hmalloc(@sizeOf(FList), ix, 117)));
    c.*.p = r;
    c.*.nm = fct;
    c.*.ns = ns;
    c.*.nxt = last_fct.*.calls;
    last_fct.*.calls = c;
}
pub export fn fct_defs_range(arg_arg: ?*anyopaque) ?*anyopaque {
var __zibra_v4830_arg: @TypeOf(arg_arg) = undefined;
var __zibra_v4838_ptr: [*c]Prim = undefined;
var __zibra_v4846_q: [*c]Prim = undefined;
var __zibra_v4854_z: [*c]Prim = undefined;
var __zibra_v4862_t: [*c]Prim = undefined;
var __zibra_v4870_r: [*c]Prim = undefined;
var __zibra_v4878_from: [*c]Prim = undefined;
var __zibra_v4886_upto: [*c]Prim = undefined;
var __zibra_v4894_i: [*c]c_int = undefined;
var __zibra_v4903_preansi: c_int = undefined;
var __zibra_v4910_Cnt: c_int = undefined;
var __zibra_v4918_ofnm: [*c]u8 = undefined;
var __zibra_v5535_mx_cnt: c_int = undefined;
var __zibra_pc: usize = 97;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return null;
},
2 => {
__zibra_pc =
if ((__zibra_v4870_r != null) and
(__zibra_v4870_r.*.seq <= __zibra_v4886_upto.*.seq))
70 else 1; continue :__zibra_machine;
},
3 => {
__zibra_v4870_r = __zibra_v4870_r.*.nxt;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
add_def(__zibra_v4854_z, __zibra_v4838_ptr, __zibra_v4894_i.*);
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
add_caller(__zibra_v4870_r, __zibra_v4838_ptr, __zibra_v4894_i.*);
__zibra_pc = 3; continue :__zibra_machine;
},
6 => {
__zibra_pc =
if ((@as(c_int, __zibra_v4870_r.*.curly)
> @as(c_int, 0)) and !(no_caller_info
!= 0)) 5 else 3; continue :__zibra_machine;
},
7 => {
__zibra_pc =
if (((__zibra_v4854_z != null) and
(strcmp(__zibra_v4854_z.*.txt, "{")
== @as(c_int, 0))) and ((cplusplus
!= 0) or (@as(c_int, __zibra_v4854_z.*.curly)
== @as(c_int, 0)))) 4 else 6; continue
:__zibra_machine;
},
8 => {
__zibra_pc =
if (((__zibra_v4854_z != null) and
(__zibra_v4854_z != __zibra_v4854_z.*.nxt))
and (strcmp(__zibra_v4854_z.*.txt,
"{") != @as(c_int, 0))) 14 else 7;
continue :__zibra_machine;
},
9 => {
__zibra_v4854_z = __zibra_v4854_z.*.nxt;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
return null;
},
11 => {
__zibra_pc = 70; continue :__zibra_machine;

},
12 => {
__zibra_pc =
if ((__zibra_v4870_r != null) and
(__zibra_v4870_r.*.seq <= __zibra_v4886_upto.*.seq))
11 else 10; continue :__zibra_machine;
},
13 => {
__zibra_v4870_r = __zibra_v4870_r.*.nxt;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if (@as(c_int, __zibra_v4854_z.*.txt
[@as(c_int, 0)]) == @as(c_int, '('))
13 else 9; continue :__zibra_machine;
},
15 => {
__zibra_pc =
if (((((__zibra_v4903_preansi !=
0) and (__zibra_v4854_z != null))
and (__zibra_v4854_z.*.typ != null))
and (__zibra_v4854_z.*.txt != null))
and (((strcmp(__zibra_v4854_z.*.typ,
"type") == @as(c_int, 0)) or (strcmp(__zibra_v4854_z.*.txt,
"struct") == @as(c_int, 0))) or (strcmp(__zibra_v4854_z.*.txt,
"register") == @as(c_int, 0)))) 8
else 7; continue :__zibra_machine;
},
16 => {
__zibra_pc =
if ((((__zibra_v4854_z != null) and
(__zibra_v4854_z != __zibra_v4854_z.*.nxt))
and (__zibra_v4854_z.*.typ != null))
and (strcmp(__zibra_v4854_z.*.typ,
"specifier") == @as(c_int, 0))) 19
else 15; continue :__zibra_machine;
},
17 => {
__zibra_v4854_z = __zibra_v4854_z.*.jmp.*.nxt;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc =
if ((strcmp(__zibra_v4854_z.*.txt,
"(") == @as(c_int, 0)) and (@as(?*anyopaque,
@ptrCast(@alignCast(__zibra_v4854_z.*.jmp)))
!= @as(?*anyopaque, null))) 17 else
16; continue :__zibra_machine;
},
19 => {
__zibra_v4854_z = __zibra_v4854_z.*.nxt;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = if (cplusplus != 0) 16 else 15; continue :__zibra_machine;
},
21 => {
__zibra_v4854_z = __zibra_v4846_q.*.nxt;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_pc =
if ((!(__zibra_v4846_q != null) or
!(__zibra_v4846_q.*.nxt != null))
or (@as(c_int, __zibra_v4846_q.*.curly)
!= @as(c_int, __zibra_v4838_ptr.*.curly)))
3 else 21; continue :__zibra_machine;
},
23 => {
__zibra_v4846_q = __zibra_v4846_q.*.jmp;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc =
if (((((__zibra_v4846_q.*.nxt !=
null) and (@as(c_int, __zibra_v4846_q.*.curly)
== @as(c_int, __zibra_v4838_ptr.*.curly)))
and (strcmp(__zibra_v4846_q.*.nxt.*.txt,
"{") != @as(c_int, 0))) and (strcmp(__zibra_v4846_q.*.nxt.*.txt,
";") != @as(c_int, 0))) and ((blk:
{
                            const ref = &__zibra_v5535_mx_cnt;
                            const tmp = ref.*;
                            ref.* -= 1;
                            break :blk tmp;
                        }) > @as(c_int, 0))) 25 else 22; continue :__zibra_machine;
},
25 => {
__zibra_v4846_q = __zibra_v4846_q.*.nxt;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (__zibra_v4846_q.*.jmp != null) 23 else 24; continue :__zibra_machine;
},
27 => {
__zibra_v4846_q = __zibra_v4846_q.*.nxt;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
_ = &__zibra_v5535_mx_cnt;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v5535_mx_cnt = 50;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_pc =
if (((__zibra_v4846_q != null) and
(__zibra_v4846_q.*.nxt != null))
and (strcmp(__zibra_v4846_q.*.nxt.*.txt,
"throw") == @as(c_int, 0))) 29 else
22; continue :__zibra_machine;
},
31 => {
__zibra_pc =
if ((((__zibra_v4846_q != null) and
(__zibra_v4846_q.*.nxt != null))
and (__zibra_v4846_q.*.nxt.*.typ
!= null)) and (strcmp(__zibra_v4846_q.*.nxt.*.typ,
"qualifier") == @as(c_int, 0))) 32
else 30; continue :__zibra_machine;
},
32 => {
__zibra_v4846_q = __zibra_v4846_q.*.nxt;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_pc = if (cplusplus != 0) 31 else 22; continue :__zibra_machine;
},
34 => {
__zibra_v4903_preansi = 1;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_v4903_preansi = 0;
__zibra_pc = 33; continue :__zibra_machine;
},
36 => {
__zibra_pc =
if (!((__zibra_v4903_preansi & @as(c_int,
2)) != 0) and ((__zibra_v4903_preansi
& @as(c_int, 1)) != 0)) 34 else 35;
continue :__zibra_machine;
},
37 => {
__zibra_pc = if (__zibra_v4862_t != __zibra_v4846_q) 43 else 36; continue :__zibra_machine;
},
38 => {
__zibra_v4862_t = __zibra_v4862_t.*.nxt;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_v4903_preansi |= 1;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_pc =
if (strcmp(__zibra_v4862_t.*.typ,
"ident") == @as(c_int, 0)) 39 else
38; continue :__zibra_machine;
},
41 => {
__zibra_v4903_preansi |= @as(c_int, 1) | @as(c_int, 2);
__zibra_pc = 36; continue :__zibra_machine;
},
42 => {
__zibra_pc =
if (strcmp(__zibra_v4862_t.*.typ,
"type") == @as(c_int, 0)) 41 else
40; continue :__zibra_machine;
},
43 => {
__zibra_pc = if (__zibra_v4862_t.*.typ != null) 42 else 38; continue :__zibra_machine;
},
44 => {
__zibra_v4862_t = __zibra_v4870_r.*.nxt;
__zibra_pc = 37; continue :__zibra_machine;
},
45 => {
__zibra_v4903_preansi = 0;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v4846_q = __zibra_v4870_r.*.jmp;
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
__zibra_v4870_r = __zibra_v4838_ptr;
__zibra_pc = 3; continue :__zibra_machine;
},
48 => {
__zibra_pc =
if ((!(__zibra_v4870_r != null) or
(strcmp(__zibra_v4870_r.*.txt, "(")
!= @as(c_int, 0))) or !(__zibra_v4870_r.*.jmp
!= null)) 47 else 46; continue :__zibra_machine;
},
49 => {
__zibra_v4870_r = __zibra_v4870_r.*.nxt;
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_v4838_ptr = __zibra_v4870_r;
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
__zibra_pc =
if ((__zibra_v4870_r.*.txt != null)
and (strcmp(__zibra_v4870_r.*.txt,
"throw") == @as(c_int, 0))) 3 else
50; continue :__zibra_machine;
},
52 => {
__zibra_pc =
if ((((__zibra_v4862_t.*.typ != null)
and (strcmp(__zibra_v4862_t.*.typ,
"type") != @as(c_int, 0))) and (__zibra_v4862_t.*.prv
!= null)) and (strcmp(__zibra_v4862_t.*.prv.*.txt,
">") == @as(c_int, 0))) 3 else 51;
continue :__zibra_machine;
},
53 => {
__zibra_pc =
if (((__zibra_v4862_t != null) and
(__zibra_v4862_t.*.seq > @as(c_int,
0))) and (strcmp(__zibra_v4862_t.*.txt,
"*") == @as(c_int, 0))) 54 else 52;
continue :__zibra_machine;
},
54 => {
__zibra_v4862_t = __zibra_v4862_t.*.prv;
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_pc =
if ((strcmp(__zibra_v4862_t.*.txt,
",") == @as(c_int, 0)) or (strcmp(__zibra_v4862_t.*.txt,
".") == @as(c_int, 0))) 3 else 53;
continue :__zibra_machine;
},
56 => {
__zibra_pc = if (__zibra_v4862_t.*.txt != null) 55 else 52; continue :__zibra_machine;
},
57 => {
__zibra_v4862_t = __zibra_v4870_r.*.prv;
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_pc = if (__zibra_v4870_r.*.prv != null) 57 else 51; continue :__zibra_machine;
},
59 => {
__zibra_pc =
if (@as(c_int, __zibra_v4870_r.*.round)
> @as(c_int, 0)) 3 else 58; continue
:__zibra_machine;
},
60 => {
__zibra_pc = if (cplusplus != 0) 59 else 50; continue :__zibra_machine;
},
61 => {
__zibra_pc =
if (strcmp(__zibra_v4870_r.*.typ,
"ident") != @as(c_int, 0)) 3 else
60; continue :__zibra_machine;
},
62 => {
__zibra_pc =
if (((((__zibra_v4870_r != null)
and (__zibra_v4870_r.*.nxt != null))
and (__zibra_v4870_r != __zibra_v4870_r.*.nxt))
and (strcmp(__zibra_v4870_r.*.txt,
"EOL") != @as(c_int, 0))) and (strcmp(__zibra_v4870_r.*.txt,
"EOF") != @as(c_int, 0))) 63 else
3; continue :__zibra_machine;
},
63 => {
__zibra_v4870_r = __zibra_v4870_r.*.nxt;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_pc =
if ((strcmp(__zibra_v4870_r.*.typ,
"cpp") == @as(c_int, 0)) and !(parse_macros
!= 0)) 62 else 61; continue :__zibra_machine;
},
65 => {
__zibra_pc = if (__zibra_v4870_r.*.typ != null) 64 else 60; continue :__zibra_machine;
},
66 => {
_ = printf("%d of %d files (%.2f%%)\n",
__zibra_v4910_Cnt, Nfiles, (@as(f64,
100.0) * @as(f64, @floatCast(@as(f32,
@floatFromInt(__zibra_v4910_Cnt)))))
/ @as(f64, @floatCast(@as(f32, @floatFromInt(Nfiles)))));
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_pc =
if (__helpers.signed_remainder(__zibra_v4910_Cnt,
@divTrunc(Nfiles, @as(c_int, 10)))
== @as(c_int, 0)) 66 else 65; continue
:__zibra_machine;
},
68 => {
__zibra_v4910_Cnt += 1;
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
__zibra_v4918_ofnm = __zibra_v4870_r.*.fnm;
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_pc =
if ((((((Ncore == @as(c_int, 1))
and !(no_match != 0)) and !(no_display
!= 0)) and (Nfiles > @as(c_int, 10000)))
and (__zibra_v4870_r.*.fnm != null))
and (strcmp(__zibra_v4870_r.*.fnm,
__zibra_v4918_ofnm) != @as(c_int,
0))) 69 else 65; continue :__zibra_machine;
},
71 => {
__zibra_v4870_r = __zibra_v4878_from;
__zibra_pc = 2; continue :__zibra_machine;
},
72 => {
__zibra_v4886_upto = tokrange[@bitCast(@as(isize, @intCast(__zibra_v4894_i.*)))].*.upto;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v4878_from = tokrange[@bitCast(@as(isize, @intCast(__zibra_v4894_i.*)))].*.from;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
_ = &__zibra_v4918_ofnm;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v4918_ofnm = @as([*c]u8, @constCast(""));
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
_ = &__zibra_v4910_Cnt;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v4910_Cnt = 0;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = &__zibra_v4903_preansi;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v4903_preansi = 0;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
_ = &__zibra_v4894_i;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v4894_i = @ptrCast(@alignCast(__zibra_v4830_arg));
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
_ = &__zibra_v4886_upto;
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v4886_upto = undefined;
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
_ = &__zibra_v4878_from;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_v4878_from = undefined;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
_ = &__zibra_v4870_r;
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
__zibra_v4870_r = undefined;
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
_ = &__zibra_v4862_t;
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
__zibra_v4862_t = undefined;
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
_ = &__zibra_v4854_z;
__zibra_pc = 89; continue :__zibra_machine;
},
91 => {
__zibra_v4854_z = undefined;
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
_ = &__zibra_v4846_q;
__zibra_pc = 91; continue :__zibra_machine;
},
93 => {
__zibra_v4846_q = undefined;
__zibra_pc = 92; continue :__zibra_machine;
},
94 => {
_ = &__zibra_v4838_ptr;
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_v4838_ptr = undefined;
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
_ = &__zibra_v4830_arg;
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
__zibra_v4830_arg = arg_arg;
__zibra_pc = 96; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn print_marked(val: c_int) callconv(.c) void {
    _ = &val;
    var fd: [*c]FILE = null;
    _ = &fd;
    var f: [*c]FList = undefined;
    _ = &f;
    var g: [*c]FList = undefined;
    _ = &g;
    var h: [*c]FList = undefined;
    _ = &h;
    var nodes: c_int = 0;
    _ = &nodes;
    var edges: c_int = 0;
    _ = &edges;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    if (!(cobra_target != null) and (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
        fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null))) {
        _ =
        fprintf(stderr, "error: cannot create output file '%s'\n",
        @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        return;
    }
    if (fd != null) {
        _ = fprintf(fd, "digraph fcg {\n");
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            n = 0;
            while (n < @as(c_int, 512)) : (n += 1) {
                f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                while (f != null) : (f = f.*.nxt) {
                    if ((f.*.marked == val) and (f.*.calls != null)) {
                        nodes += 1;
                        f.*.p.*.mark = 1;
                        {
                            g = f.*.calls;
                            while (g != null) : (g = g.*.nxt) {
                                if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                                    const tmp = find_match(g);
                                    h = tmp;
                                    break :blk tmp;
                                }))) == @as(?*anyopaque, null)) {
                                    continue;
                                }
                                if (h.*.marked == val) {
                                    if (fd != null) {
                                
               _ = fprintf(fd, "  %s_ -> %s_;\t// :: %s\n",
        f.*.nm, h.*.nm, if (f.*.ns != null)
        f.*.ns else @as([*c]u8, @constCast("")));
                                        edges += 1;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    if (fd != null) {
        _ = fprintf(fd, "}\n");
        _ = fclose(fd);
    }
    if ((nodes > @as(c_int, 0)) and (edges > @as(c_int, 0))) {
        if (nodes <= @as(c_int, 32)) {
            _ = sleep(1);
            _ = unlink(@ptrCast(@alignCast(&CobraDot)));
        } else {
            _ =
        printf("wrote: %s (%d nodes, %d edges)\n",
        @as([*c]u8, @ptrCast(@alignCast(&CobraDot))),
        nodes, edges);
        }
    }
}
pub fn call_graph() callconv(.c) void {
    var f: [*c]FList = undefined;
    _ = &f;
    var g: [*c]FList = undefined;
    _ = &g;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            n = 0;
            while (n < @as(c_int, 512)) : (n += 1) {
                f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                while (f != null) : (f = f.*.nxt) {
                    f.*.marked = 1;
                    {
                        g = f.*.calls;
                        while (g != null) : (g = g.*.nxt) {
                            g.*.marked = 1;
                        }
                    }
                }
            }
        }
    }
    print_marked(1);
}
pub fn from_src(arg_f: [*c]FList) callconv(.c) void {
    var f = arg_f;
    _ = &f;
    var g: [*c]FList = undefined;
    _ = &g;
    var h: [*c]FList = undefined;
    _ = &h;
    if (f.*.visited != 0) {
        return;
    }
    f.*.visited = 1;
    f.*.marked |= 1;
    {
        g = f.*.calls;
        while (g != null) : (g = g.*.nxt) {
            if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = find_match(g);
                h = tmp;
                break :blk tmp;
            }))) != @as(?*anyopaque, null)) {
                from_src(h);
            }
        }
    }
}
pub fn find_dest(arg_p: [*c]FList, arg_to: [*c]FList) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var to = arg_to;
    _ = &to;
    var f: [*c]FList = undefined;
    _ = &f;
    var h: [*c]FList = undefined;
    _ = &h;
    if (p.*.visited == @as(c_int, 2)) {
        return 0;
    }
    p.*.visited = 2;
    if (strcmp(p.*.nm, to.*.nm) == @as(c_int, 0)) {
        _ = fprintf(stderr, " %s", to.*.nm);
        return 1;
    }
    {
        f = p.*.calls;
        while (f != null) : (f = f.*.nxt) {
            if ((@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = find_match(f);
                h = tmp;
                break :blk tmp;
            }))) != @as(?*anyopaque, null)) and ((h.*.marked & @as(c_int, 1)) != 0)) {
                if (find_dest(h, to) != 0) {
                    _ = fprintf(stderr, " <- %s", p.*.nm);
                    return 1;
                }
            }
        }
    }
    return 0;
}
pub fn find_path(arg_fr: [*c]FList, arg_to: [*c]FList) callconv(.c) void {
    var fr = arg_fr;
    _ = &fr;
    var to = arg_to;
    _ = &to;
    var f: [*c]FList = undefined;
    _ = &f;
    var h: [*c]FList = undefined;
    _ = &h;
    _ = fprintf(stderr, "Sample Path:\n");
    {
        f = fr.*.calls;
        while (f != null) : (f = f.*.nxt) {
            if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = find_match(f);
                h = tmp;
                break :blk tmp;
            }))) == @as(?*anyopaque, null)) {
                continue;
            }
            if ((h.*.marked & @as(c_int, 1)) != 0) {
                if (find_dest(h, to) != 0) {
                    _ = fprintf(stderr, " <- %s\n", fr.*.nm);
                    return;
                }
            }
        }
    }
    _ = fprintf(stderr, "not found\n");
}
pub fn to_dest(arg_t: [*c]FList) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var f: [*c]FList = undefined;
    _ = &f;
    var g: [*c]FList = undefined;
    _ = &g;
    var h: [*c]FList = undefined;
    _ = &h;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            n = 0;
            while (n < @as(c_int, 512)) : (n += 1) {
                f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                while (f != null) : (f = f.*.nxt) {
                    g = f.*.calls;
                    while (g != null) : (g = g.*.nxt) {
                        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                            const tmp = find_match(g);
                            h = tmp;
                            break :blk tmp;
                        }))) == @as(?*anyopaque, null)) {
                            continue;
                        }
                        if (((strcmp(h.*.nm,
        t.*.nm) == @as(c_int, 0)) and ((!(t.*.ns
        != null) or !(f.*.ns != null)) or
        (strcmp(t.*.ns, f.*.ns) == @as(c_int,
        0)))) and (!((f.*.marked & @as(c_int,
        2)) != 0) or !((h.*.marked & @as(c_int,
        2)) != 0))) {
                            f.*.marked |= 2;
                            h.*.marked |= 2;
                            to_dest(f);
                            break;
                        }
                    }
                }
            }
        }
    }
}
pub fn from_src_to_dest(arg_s: [*c]FList, arg_t: [*c]FList) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    from_src(s);
    to_dest(t);
    if (path != 0) {
        path = 2;
        find_path(s, t);
        path = 1;
    }
}
pub fn clear_flist() callconv(.c) void {
    var f: [*c]FList = undefined;
    _ = &f;
    var g: [*c]FList = undefined;
    _ = &g;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            n = 0;
            while (n < @as(c_int, 512)) : (n += 1) {
                f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                while (f != null) : (f = f.*.nxt) {
                    f.*.visited = blk: {
                        const tmp = @as(c_int, 0);
                        f.*.marked = tmp;
                        break :blk tmp;
                    };
                    {
                        g = f.*.calls;
                        while (g != null) : (g = g.*.nxt) {
                            g.*.visited = blk: {
                                const tmp = @as(c_int, 0);
                                g.*.marked = tmp;
                                break :blk tmp;
                            };
                        }
                    }
                }
            }
        }
    }
}
pub fn find_match(arg_z: [*c]FList) callconv(.c) [*c]FList {
    var z = arg_z;
    _ = &z;
    if (!(z.*.matched != null)) {
        z.*.matched = find_match_str(z.*.nm);
    }
    return z.*.matched;
}
pub fn merge_lists() callconv(.c) void {
    var f: [*c]FList = undefined;
    _ = &f;
    var nf: [*c]FList = undefined;
    _ = &nf;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    if (!(flist != null)) {
        return;
    }
    {
        ix = 1;
        while (ix < Ncore) : (ix += 1) {
            n = 0;
            while (n < @as(c_int, 512)) : (n += 1) {
                f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                while (f != null) : (f = nf) {
                    nf = f.*.nxt;
                    f.*.nxt = flist[@as(c_int, 0)].*.fht[@bitCast(@as(isize, @intCast(n)))];
                    flist[@as(c_int, 0)].*.fht[@bitCast(@as(isize, @intCast(n)))] = f;
                }
            }
        }
    }
}
pub export fn fct_defs() void {
    const static_local_maxn = struct {
        var maxn: c_int = 0;
    };
    _ = &static_local_maxn;
    var o_cur: [*c]Prim = cur;
    _ = &o_cur;
    var i: c_int = undefined;
    _ = &i;
    if (!(flist != null) or (Ncore > static_local_maxn.maxn)) {
        flist =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf([*c]FHtab), 108)));
        {
            i = 0;
            while (i < Ncore) : (i += 1) {
                flist[@bitCast(@as(isize,
        @intCast(i)))] = @ptrCast(@alignCast(emalloc(@sizeOf(FHtab),
        108)));
                flist[@bitCast(@as(isize,
        @intCast(i)))].*.fht = @ptrCast(@alignCast(emalloc(@as(c_ulong,
        512) *% @sizeOf([*c]FList), 108)));
            }
        }
        if (Ncore > static_local_maxn.maxn) {
            static_local_maxn.maxn = Ncore;
        }
        run_bup_threads(fct_defs_range);
        cur = o_cur;
        merge_lists();
    }
}
pub export fn fct_which(arg_p: [*c]const Prim) [*c]u8 {
    var p = arg_p;
    _ = &p;
    var f: [*c]FList = undefined;
    _ = &f;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    if (!(flist != null)) {
        fct_defs();
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            n = 0;
            while (n < @as(c_int, 512)) : (n += 1) {
                f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                while (f != null) : (f = f.*.nxt) {
                    if ((((((f.*.p
        != null) and (f.*.q != null)) and
        (f.*.q.*.jmp != null)) and (p.*.lnr
        >= f.*.p.*.lnr)) and (p.*.lnr <=
        f.*.q.*.jmp.*.lnr)) and (strcmp(f.*.p.*.fnm,
        p.*.fnm) == @as(c_int, 0))) {
                        return f.*.nm;
                    }
                }
            }
        }
    }
    return @as([*c]u8, @constCast("global"));
}
pub export fn find_match_str(arg_s: [*c]u8) [*c]FList {
    var s = arg_s;
    _ = &s;
    var f: [*c]FList = undefined;
    _ = &f;
    var g: [*c]FList = null;
    _ = &g;
    var ns: [*c]u8 = null;
    _ = &ns;
    var os: [*c]u8 = null;
    _ = &os;
    var cnt: c_int = 0;
    _ = &cnt;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strstr(s, "::");
        os = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        os.* = '\x00';
        ns = s;
        s = os + strlen("::");
    }
    n = @bitCast(@as(c_uint, @truncate(hasher(s)
    & @as(uint, @bitCast(@as(c_int, @as(c_int,
    512) - @as(c_int, 1)))))));
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            f = flist[@bitCast(@as(isize, @intCast(ix)))].*.fht[@bitCast(@as(isize, @intCast(n)))];
            while (f != null) : (f = f.*.nxt) {
                if (strcmp(f.*.nm, s) == @as(c_int, 0)) {
                    if (((!(cplusplus
        != 0) or !(ns != null)) or !(f.*.ns
        != null)) or (strcmp(ns, f.*.ns)
        == @as(c_int, 0))) {
                        g = f;
                        cnt += 1;
                    }
                }
            }
        }
    }
    if (cnt > @as(c_int, 1)) {
        if (path != @as(c_int, 2)) {
            _ =
        fprintf(stderr, "there are %d matches for '%s%s%s':\n",
        cnt, if (ns != null) ns else @as([*c]u8,
        @constCast("")), if (ns != null)
        @as([*c]u8, @constCast("::")) else
        @as([*c]u8, @constCast("")), s);
            cnt = 1;
            {
                ix = 0;
                while (ix < Ncore) : (ix += 1) {
                    f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                    while (f != null) : (f = f.*.nxt) {
                        if (strcmp(f.*.nm, s) != @as(c_int, 0)) {
                            continue;
                        }
                        if (((!(cplusplus
        != 0) or !(ns != null)) or !(f.*.ns
        != null)) or (strcmp(ns, f.*.ns)
        == @as(c_int, 0))) {
                            _ = fprintf(stderr, "%d\t%s%s%s\n", blk: {
                                const ref = &cnt;
                                const tmp = ref.*;
                                ref.* += 1;
                                break :blk tmp;
                            }, if
        (f.*.ns != null) f.*.ns else @as([*c]u8,
        @constCast("")), if (f.*.ns != null)
        @as([*c]u8, @constCast("::")) else
        @as([*c]u8, @constCast("")), f.*.nm);
                        }
                    }
                }
            }
        }
        g = null;
    }
    if (os != null) {
        os.* = ':';
    }
    return g;
}
pub export fn fcg(arg_from_f: [*c]u8, arg_to_f: [*c]u8) void {
    var from_f = arg_from_f;
    _ = &from_f;
    var to_f = arg_to_f;
    _ = &to_f;
    var src: [*c]FList = null;
    _ = &src;
    var dst: [*c]FList = null;
    _ = &dst;
    if (ada != 0) {
        _ = fprintf(stderr, "builtin function fcg is not (yet) available for Ada\n");
        return;
    }
    if (cplusplus != 0) {
        _ = fprintf(stderr, "warning: fcg builtin support is still poor for C++\n");
    }
    if (!(flist != null)) {
        fct_defs();
    } else {
        clear_flist();
    }
    if (((@as(c_int, from_f.*) !=
    0) and (@as(c_int, from_f.*) != @as(c_int,
    '*'))) and (@as(?*anyopaque, @ptrCast(@alignCast(blk:
    {
        const tmp = find_match_str(from_f);
        src = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null))) {
        return;
    }
    if (((@as(c_int, to_f.*) != 0)
    and (@as(c_int, to_f.*) != @as(c_int,
    '*'))) and (@as(?*anyopaque, @ptrCast(@alignCast(blk:
    {
        const tmp = find_match_str(to_f);
        dst = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null))) {
        return;
    }
    if ((src != null) and !(dst != null)) {
        from_src(src);
        print_marked(1);
    } else if ((dst != null) and !(src != null)) {
        to_dest(dst);
        print_marked(2);
    } else if ((src != null) and (dst != null)) {
        from_src_to_dest(src, dst);
        path = if (path == @as(c_int, 1)) @as(c_int, 2) else @as(c_int, 0);
        print_marked(@as(c_int, 1) | @as(c_int, 2));
        path = if (path == @as(c_int, 2)) @as(c_int, 1) else @as(c_int, 0);
    } else {
        call_graph();
    }
}
pub export fn findfunction(arg_s: [*c]u8, arg_unused: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var unused = arg_unused;
    _ = &unused;
    var f: [*c]FList = undefined;
    _ = &f;
    if (!(flist != null)) {
        fct_defs();
    }
    f = find_match_str(s);
    if (!(f != null)) {
        _ = printf("function '%s' not found\n", s);
        return;
    }
    _ = printf("%s:%d-%d:\n", f.*.p.*.fnm,
    f.*.p.*.lnr, if (f.*.q.*.jmp != null)
    f.*.q.*.jmp.*.lnr else f.*.p.*.lnr);
    if ((f.*.q.*.jmp != null) and (f.*.q.*.jmp.*.lnr > f.*.p.*.lnr)) {
        show_line(stdout, f.*.p.*.fnm,
        0, f.*.p.*.lnr - @as(c_int, 1), f.*.q.*.jmp.*.lnr,
        f.*.p.*.lnr);
    }
}
pub export fn context(arg_s: [*c]u8, arg_unused: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var unused = arg_unused;
    _ = &unused;
    var f: [*c]FList = undefined;
    _ = &f;
    var g: [*c]FList = undefined;
    _ = &g;
    var fd: [*c]FILE = undefined;
    _ = &fd;
    var n: c_int = undefined;
    _ = &n;
    var ix: c_int = undefined;
    _ = &ix;
    if (!(flist != null)) {
        fct_defs();
    }
    f = find_match_str(s);
    if (!(f != null)) {
        _ = printf("function '%s' not found\n", s);
        return;
    }
    fd = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
    if (fd != null) {
        _ = fprintf(fd, "digraph fcontext {\n");
    } else {
        _ =
        printf("could not create digraph output in %s\n",
        @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
    }
    _ = printf("%s:%d-%d\n", f.*.p.*.fnm,
    f.*.p.*.lnr, if (f.*.q.*.jmp != null)
    f.*.q.*.jmp.*.lnr else f.*.p.*.lnr);
    _ = printf("calls:\n");
    {
        g = f.*.calls;
        while (g != null) : (g = g.*.nxt) {
            _ =
        printf("\t%s:%d: %s()", if (g.*.p
        != null) g.*.p.*.fnm else @as([*c]u8,
        @constCast("?")), if (g.*.p != null)
        g.*.p.*.lnr else @as(c_int, 0), g.*.nm);
            if ((((cplusplus != 0)
        and (g.*.ns != null)) and (f.*.ns
        != null)) and (strcmp(f.*.ns, g.*.ns)
        != @as(c_int, 0))) {
                _ = printf("\t// %s::", g.*.ns);
            }
            _ = printf("\n");
            if (fd != null) {
                _ = fprintf(fd, "\t%s -> %s;\n", f.*.nm, g.*.nm);
            }
        }
    }
    _ = printf("is called by:\n");
    n = @bitCast(@as(c_uint, @truncate(hasher(s)
    & @as(uint, @bitCast(@as(c_int, @as(c_int,
    512) - @as(c_int, 1)))))));
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            f = flist[@bitCast(@as(isize, @intCast(ix)))].*.fht[@bitCast(@as(isize, @intCast(n)))];
            while (f != null) : (f = f.*.nxt) {
                {
                    g = f.*.calls;
                    while (g != null) : (g = g.*.nxt) {
                        if (strcmp(g.*.nm, s) == @as(c_int, 0)) {
                            _ =
        printf("\t%s:%d: %s()", if (g.*.p
        != null) g.*.p.*.fnm else @as([*c]u8,
        @constCast("?")), if (g.*.p != null)
        g.*.p.*.lnr else @as(c_int, 0), f.*.nm);
                            if ((((cplusplus
        != 0) and (f.*.ns != null)) and (g.*.ns
        != null)) and (strcmp(f.*.ns, g.*.ns)
        != @as(c_int, 0))) {
                                _ = printf("\t// %s::", g.*.ns);
                            }
                            _ = printf("\n");
                            if (fd != null) {
                                _ = fprintf(fd, "\t%s -> %s;\n", f.*.nm, g.*.nm);
                            }
                            break;
                        }
                    }
                }
            }
        }
    }
    if (fd != null) {
        _ = fprintf(fd, "}\n");
        _ = fclose(fd);
        _ = sleep(1);
        _ = unlink(@ptrCast(@alignCast(&CobraDot)));
    }
    if (false) {
        _ = printf("Dump:\n");
        {
            ix = 0;
            while (ix < Ncore) : (ix += 1) {
                f =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))];
                while (f != null) : (f = f.*.nxt) {
                    g = f.*.calls;
                    while (g != null) : (g = g.*.nxt) {
                        if ((strcmp(g.*.nm,
        "check_args") == @as(c_int, 0)) or
        (strcmp(f.*.nm, "check_args") ==
        @as(c_int, 0))) {
                            _ = printf("ix %d, fct %s, calls %s\n", ix, f.*.nm, g.*.nm);
                        }
                    }
                }
            }
        }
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
pub const __seg_gs = @compileError("unable to translate macro: undefined " ++
"identifier `address_space`");
// <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined " ++
"identifier `address_space`");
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
pub const intmax_c_suffix = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:116:9
pub const __INTMAX_C = __helpers.l_suffix;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined " ++
"identifier `UL`");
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
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const int64_c_suffix = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:145:9
pub const __INT64_C = __helpers.l_suffix;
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
// <builtin>:170:9
pub const __UINT32_C = __helpers.u_suffix;
pub const __UINT32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined " ++
"identifier `UL`");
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
pub const __INT_LEAST64_MAX__ =
__helpers.promote_int_literal(c_long,
9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ =
__helpers.promote_int_literal(c_ulong,
18446744073709551615, .decimal);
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
pub const __UINT_FAST64_MAX__ =
__helpers.promote_int_literal(c_ulong,
18446744073709551615, .decimal);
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
