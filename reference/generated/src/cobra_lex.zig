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
pub extern fn __assert_fail([*c]const u8, [*c]const u8, c_int, [*c]const u8) noreturn;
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
pub const sig_atomic_t = c_int;
pub extern fn signal(c_int, ?*const
fn (c_int) callconv(.c) void) ?*const
fn (c_int) callconv(.c) void;
pub extern fn raise(c_int) c_int;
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
pub const time_t = c_long;
pub const clockid_t = c_int;
// intermediate/src/cobra_lex.c:1:1: warning: struct demoted to opaque type - has bitfield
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
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const ranges = __root.set_ranges;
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
pub extern fn check_run() c_int;
pub extern fn do_markups([*c]const u8) c_int;
pub extern fn is_pset([*c]const u8) c_int;
pub extern fn listfiles(c_int, [*c]const u8) c_int;
pub extern fn mkstemp([*c]u8) c_int;
pub extern fn sanitycheck(c_int) c_int;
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
pub extern var eol: c_int;
pub extern var read_stdin: c_int;
pub extern fn seenbefore([*c]const u8, c_int) [*c]Files;
pub extern fn do_typedefs(c_int) void;
pub extern fn par_scan() void;
pub extern fn process_line([*c]u8, c_int) void;
pub extern fn rem_file([*c]u8, c_int) void;
pub extern fn clr_files() void;
pub extern fn get_file(c_int) [*c]u8;
pub extern fn strip_directives([*c]u8, c_int) [*c]u8;
pub extern fn get_preproc(c_int) [*c]u8;
pub extern fn set_preproc([*c]u8, c_int) void;
const struct_unnamed_9 = extern struct {
    str: [*c]u8,
    typ: [*c]u8,
    lang: c_uint,
};
pub const c_name: [180]struct_unnamed_9 = [180]struct_unnamed_9{
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("auto")),
        .typ = @as([*c]u8, @constCast("storage")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("extern")),
        .typ = @as([*c]u8, @constCast("storage")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("register")),
        .typ = @as([*c]u8, @constCast("storage")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("static")),
        .typ = @as([*c]u8, @constCast("storage")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("signed")),
        .typ = @as([*c]u8, @constCast("modifier")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("unsigned")),
        .typ = @as([*c]u8, @constCast("modifier")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("long")),
        .typ = @as([*c]u8, @constCast("modifier")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("short")),
        .typ = @as([*c]u8, @constCast("modifier")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("const")),
        .typ = @as([*c]u8, @constCast("qualifier")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("volatile")),
        .typ = @as([*c]u8, @constCast("qualifier")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("FILE")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("char")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("double")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("float")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("int")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("void")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("enum")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("struct")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("union")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("typedef")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("break")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("case")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("continue")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("default")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("do")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("else")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("for")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("goto")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("if")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("return")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("sizeof")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("switch")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("uint")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("while")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = c_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("alignas")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("alignof")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("and_eq")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("asm")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("bitand")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("bitor")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("bool")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("char8_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("char16_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("char32_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("compl")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("concept")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("constexpr")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("const_cast")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("decltype")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("delete")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("dynamic_cast")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("explicit")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("export")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("false")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("friend")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("inline")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("int8_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("int16_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("int32_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("int64_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("mutable")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("namespace")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("noexcept")),
        .typ = @as([*c]u8, @constCast("specifier")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("not_eq")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("nullptr")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("operator")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("or_eq")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("reinterpret_cast")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("requires")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("static_assert")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("static_cast")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("template")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("thread_local")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("true")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("typeid")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("typename")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("uchar_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("uint8_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("uint16_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("uint32_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("uint64_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("using")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("virtual")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("wchar_t")),
        .typ = @as([*c]u8, @constCast("type")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("xor_eq")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = cpp_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("abort")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("abs")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("accept")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("access")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("aliased")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("all")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("array")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("at")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("begin")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("body")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("constant")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("declare")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("def")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("del")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("except")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("exec")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("from")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("global")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("lambda")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("pass")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("print")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = python_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("elif")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, c_t | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("delay")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("delta")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("digits")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("elsif")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("end")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("entry")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("exception")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("exit")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("function")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("generic")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("is")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, ada_t | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("in")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, ada_t | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("limited")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("loop")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("mod")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("null")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("of")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("others")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("out")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("overriding")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("procedure")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("range")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("record")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("raise")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, ada_t | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("rem")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("renames")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("requeue")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("reverse")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("select")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("separate")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("some")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("subtype")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("tagged")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("task")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("terminate")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("then")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("type")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("until")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("use")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("with")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("when")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = ada_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("abstract")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, ada_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("and")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, (cpp_t | ada_t) | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("catch")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, cpp_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("class")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, (cpp_t | java_t) | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("interface")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, ada_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("new")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, (cpp_t | ada_t) | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("not")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, (cpp_t | ada_t) | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("or")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, (cpp_t | ada_t) | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("package")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, ada_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("private")),
        .typ = @as([*c]u8, @constCast("specifier")),
        .lang = @bitCast(@as(c_int, (cpp_t | ada_t) | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("protected")),
        .typ = @as([*c]u8, @constCast("specifier")),
        .lang = @bitCast(@as(c_int, (cpp_t | ada_t) | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("public")),
        .typ = @as([*c]u8, @constCast("specifier")),
        .lang = @bitCast(@as(c_int, cpp_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("this")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, cpp_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("throw")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, cpp_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("try")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, (cpp_t | java_t) | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("synchronized")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, ada_t | java_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("xor")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, (cpp_t | ada_t) | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("assert")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, java_t | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("boolean")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("byte")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("extends")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("finally")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, java_t | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("final")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("implements")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("import")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = @bitCast(@as(c_int, java_t | python_t)),
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("instanceof")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("native")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("strictfp")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("super")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("throws")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = @as([*c]u8, @constCast("transient")),
        .typ = @as([*c]u8, @constCast("key")),
        .lang = java_t,
    },
    struct_unnamed_9{
        .str = null,
        .typ = null,
        .lang = 0,
    },
};
const struct_unnamed_10 = extern struct {
    str: [*c]u8,
};
pub const directive: [13]struct_unnamed_10 = [13]struct_unnamed_10{
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("define")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("elif")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("else")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("endif")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("error")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("ident")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("if")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("ifdef")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("ifndef")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("include")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("pragma")),
    },
    struct_unnamed_10{
        .str = @as([*c]u8, @constCast("undef")),
    },
    struct_unnamed_10{
        .str = null,
    },
};
pub var free_triples: [*c]Triple = null;
pub fn push_triple(arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    var t: [*c]Triple = undefined;
    _ = &t;
    if (free_triples != null) {
        t = free_triples;
        free_triples = free_triples.*.nxt;
    } else {
        t = @ptrCast(@alignCast(emalloc(@sizeOf(Triple), 44)));
    }
    t.*.lex_bracket = pre[@bitCast(@as(isize, @intCast(cid)))].lex_bracket;
    t.*.lex_curly = pre[@bitCast(@as(isize, @intCast(cid)))].lex_curly;
    t.*.lex_roundb = pre[@bitCast(@as(isize, @intCast(cid)))].lex_roundb;
    t.*.nxt = pre[@bitCast(@as(isize, @intCast(cid)))].triples;
    pre[@bitCast(@as(isize, @intCast(cid)))].triples = t;
}
pub fn top_triple(arg_cid: c_int, arg_restore: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    var restore = arg_restore;
    _ = &restore;
    if (!(pre[@bitCast(@as(isize, @intCast(cid)))].triples != null)) {
        if (verbose != 0) {
            _ = fprintf(stderr, "warning: top_triple error\n");
        }
        return 0;
    } else if (restore != 0) {
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_bracket
        = pre[@bitCast(@as(isize, @intCast(cid)))].triples.*.lex_bracket;
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_curly
        = pre[@bitCast(@as(isize, @intCast(cid)))].triples.*.lex_curly;
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_roundb
        = pre[@bitCast(@as(isize, @intCast(cid)))].triples.*.lex_roundb;
    }
    return 1;
}
pub fn pop_triple(arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    if (top_triple(cid, 0) != 0) {
        var t: [*c]Triple = pre[@bitCast(@as(isize, @intCast(cid)))].triples;
        _ = &t;
        pre[@bitCast(@as(isize, @intCast(cid)))].triples
        = pre[@bitCast(@as(isize, @intCast(cid)))].triples.*.nxt;
        t.*.nxt = free_triples;
        free_triples = t;
    }
}
pub fn isdirective(arg_cid: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "isdirective".*;
    };
    _ = &static_local___func__;
    var i: c_int = undefined;
    _ = &i;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        275, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        i = 0;
        while (directive[@bitCast(@as(isize, @intCast(i)))].str != null) : (i += 1) {
            if (strcmp(directive[@bitCast(@as(isize,
        @intCast(i)))].str, @ptrCast(@alignCast(&pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)))
        == @as(c_int, 0)) {
                return @as(c_int, 1) + i;
            }
        }
    }
    return 0;
}
pub fn append_char(arg_n: c_int, arg_m: c_int, arg_cid: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var n = arg_n;
    _ = &n;
    var m = arg_m;
    _ = &m;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "append_char".*;
    };
    _ = &static_local___func__;
    if (((n != -@as(c_int, 1)) and
    (m < (@as(c_int, 2048) - @as(c_int,
    2)))) and (m >= @as(c_int, 0))) {
        _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
            __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        289, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &m;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            })))
        ] = @bitCast(@as(i8, @truncate(n)));
    }
    return m;
}
pub fn nextchar(arg_cid: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "nextchar".*;
    };
    _ = &static_local___func__;
    var n: c_int = undefined;
    _ = &n;
    var m: c_int = undefined;
    _ = &m;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        299, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (@as(c_int, pre[@bitCast(@as(isize, @intCast(cid)))].lex_pcnt) > @as(c_int, 0)) {
        n = @as(c_int, @as(i8, @bitCast(pre[@bitCast(@as(isize, @intCast(cid)))].lex_pback[
            blk: {
                const ref = &pre[@bitCast(@as(isize, @intCast(cid)))].lex_pcnt;
                ref.* -%= 1;
                break :blk ref.*;
            }
        ])));
    } else {
        if (pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_put >= pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_got) {
            pre[@bitCast(@as(isize, @intCast(cid)))].lex_put = 0;
            pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_got = @truncate(read(pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_yyin,
        @ptrCast(@alignCast(&pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_in)), @sizeOf(@TypeOf(pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_in))));
            if (pre[@bitCast(@as(isize, @intCast(cid)))].lex_got <= @as(c_int, 0)) {
                return -@as(c_int, 1);
            }
        }
        m = blk: {
            const ref = &pre[@bitCast(@as(isize, @intCast(cid)))].lex_put;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        };
        _ = (m < @as(c_int, 8192)) or ((blk: {
            __assert_fail("m < NIN",
        "reference/upstream/src/cobra_lex.c",
        314, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        n =
        @as(c_int, @as(i8, @bitCast(pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_in[@bitCast(@as(isize,
        @intCast(m)))])));
    }
    if (n == @as(c_int, '\n')) {
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno += 1;
    }
    return n;
}
pub fn pushback(arg_n: c_int, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var n = arg_n;
    _ = &n;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "pushback".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        328, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_pback[
        blk: {
            const ref = &pre[@bitCast(@as(isize, @intCast(cid)))].lex_pcnt;
            const tmp = ref.*;
            ref.* +%= 1;
            break :blk tmp;
        }
    ] = @bitCast(@as(i8, @truncate(n)));
    _ = (@as(c_int, pre[@bitCast(@as(isize, @intCast(cid)))].lex_pcnt) < @as(c_int, 8)) or ((blk: {
        __assert_fail("Px.lex_pcnt < 8",
        "reference/upstream/src/cobra_lex.c",
        330, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (n == @as(c_int, '\n')) {
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno -= 1;
    }
}
pub fn show1(arg_type: [*c]u8, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var @"type" = arg_type;
    _ = &@"type";
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "show1".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        340, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = snprintf(@ptrCast(@alignCast(&pre
    [@bitCast(@as(isize, @intCast(cid)))].lex_out)),
    @sizeOf(@TypeOf(pre[@bitCast(@as(isize,
    @intCast(cid)))].lex_out)), "%s",
    @"type");
    process_line(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_out)), cid);
}
pub fn show2(arg_type: [*c]const u8, arg_raw: [*c]const u8, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var @"type" = arg_type;
    _ = &@"type";
    var raw = arg_raw;
    _ = &raw;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "show2".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        348, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = snprintf(@ptrCast(@alignCast(&pre
    [@bitCast(@as(isize, @intCast(cid)))].lex_out)),
    @sizeOf(@TypeOf(pre[@bitCast(@as(isize,
    @intCast(cid)))].lex_out)), "%s\t%d\t%s",
    @"type", @as(c_int, @bitCast(@as(c_uint,
    @truncate(strlen(raw))))), raw);
    process_line(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_out)), cid);
}
pub fn check_recall(arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "check_recall".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        357, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if ((@as(c_int, pre[@bitCast(@as(isize,
    @intCast(cid)))].lex_cpp[@as(c_int,
    2)]) != 0) and ((all_headers != 0)
    or (strncmp(pre[@bitCast(@as(isize,
    @intCast(cid)))].lex_fname, "/usr/",
    strlen("/usr/")) != @as(c_int, 0))))
    {
        remember(pre[@bitCast(@as(isize, @intCast(cid)))].lex_fname, sanitycheck(cid), cid);
    }
}
pub fn setlineno(arg_s: [*c]const u8, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var s = arg_s;
    _ = &s;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "setlineno".*;
    };
    _ = &static_local___func__;
    var b: [1024]u8 = undefined;
    _ = &b;
    var n: c_int = undefined;
    _ = &n;
    if (no_cpp != 0) {
        return;
    }
    if (((((!(s != null) or (@as(c_int,
    s.*) == @as(c_int, '\n'))) or (@as(c_int,
    s.*) == @as(c_int, '\x00'))) or (strstr(s,
    "<built-in>") != null)) or (strstr(s,
    "<command-line>") != null)) or (strlen(s)
    > @sizeOf(@TypeOf(b)))) {
        return;
    }
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        396, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if ((strlen(s) > @sizeOf(@TypeOf(b)))
    or (sscanf(s, "# %d \"%s\"", &pre[@bitCast(@as(isize,
    @intCast(cid)))].lex_lineno, @as([*c]u8,
    @ptrCast(@alignCast(&b)))) != @as(c_int,
    2))) {
        _ =
        fprintf(stderr, "%s:%d: error: setlino '%s'\n",
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_fname,
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno,
        s);
        return;
    }
    n = @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&b))))));
    if ((n > @as(c_int, 0)) and (@as(c_int,
    b[@bitCast(@as(isize, @intCast(n
    - @as(c_int, 1))))]) == @as(c_int,
    '"'))) {
        b[@bitCast(@as(isize, @intCast(n - @as(c_int, 1))))] = '\x00';
        n -= 1;
    }
    if (strcmp(pre[@bitCast(@as(isize,
    @intCast(cid)))].lex_fname, @ptrCast(@alignCast(&b)))
    != @as(c_int, 0)) {
        check_recall(cid);
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_fname
        = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long,
        n + @as(c_int, 1))), cid, 118)));
        _ = strcpy(pre[@bitCast(@as(isize, @intCast(cid)))].lex_fname, @ptrCast(@alignCast(&b)));
        if (seenbefore(@ptrCast(@alignCast(&b)), 0) != null) {
            pre[@bitCast(@as(isize, @intCast(cid)))].lex_dontcare = 1;
        } else {
            pre[@bitCast(@as(isize, @intCast(cid)))].lex_dontcare = 0;
        }
    }
}
pub fn c_comment(arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "c_comment".*;
    };
    _ = &static_local___func__;
    var n: c_int = undefined;
    _ = &n;
    var m: c_int = 2;
    _ = &m;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        426, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strcpy(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), "/*");
    while ((blk: {
        const tmp = nextchar(cid);
        n = tmp;
        break :blk tmp;
    }) != -@as(c_int, 1)) {
        m = append_char(n, m, cid);
        if (n != @as(c_int, '*')) {
            continue;
        }
        while ((blk: {
            const tmp = nextchar(cid);
            n = tmp;
            break :blk tmp;
        }) == @as(c_int, '*')) {
            m = append_char(n, m, cid);
        }
        m = append_char(n, m, cid);
        if (n == @as(c_int, '/')) {
            _ = (m < @as(c_int, 2048)) or ((blk: {
                __assert_fail("m < MAXYYTEXT",
        "reference/upstream/src/cobra_lex.c",
        438, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_yytext[@bitCast(@as(isize,
        @intCast(m)))] = '\x00';
            show2("cmnt", @ptrCast(@alignCast(&pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
        cid);
            break;
        }
    }
    _ = (m < @as(c_int, 2048)) or ((blk: {
        __assert_fail("m < MAXYYTEXT",
        "reference/upstream/src/cobra_lex.c",
        443, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[@bitCast(@as(isize, @intCast(m)))] = '\x00';
}
pub fn triple_quoted(arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [13:0]u8 = "triple_quoted".*;
    };
    _ = &static_local___func__;
    var n: c_int = undefined;
    _ = &n;
    var m: c_int = 3;
    _ = &m;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        452, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strcpy(@ptrCast(@alignCast(&pre
    [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
    "\"\"\"");
    while ((blk: {
        const tmp = nextchar(cid);
        n = tmp;
        break :blk tmp;
    }) != -@as(c_int, 1)) {
        m = append_char(n, m, cid);
        if (n != @as(c_int, '"')) {
            continue;
        }
        m = append_char(n, m, cid);
        if (n != @as(c_int, '"')) {
            continue;
        }
        m = append_char(n, m, cid);
        if (n != @as(c_int, '"')) {
            continue;
        }
        _ = (m < @as(c_int, 2048)) or ((blk: {
            __assert_fail("m < MAXYYTEXT",
        "reference/upstream/src/cobra_lex.c",
        467, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext
        [@bitCast(@as(isize, @intCast(m)))]
        = '\x00';
        show2("str", @ptrCast(@alignCast(&pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
        cid);
        break;
    }
    _ = (m < @as(c_int, 2048)) or ((blk: {
        __assert_fail("m < MAXYYTEXT",
        "reference/upstream/src/cobra_lex.c",
        472, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[@bitCast(@as(isize, @intCast(m)))] = '\x00';
}
pub fn p_comment(arg_s: [*c]const u8, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var s = arg_s;
    _ = &s;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "p_comment".*;
    };
    _ = &static_local___func__;
    var buf: [2048]u8 = undefined;
    _ = &buf;
    var p: [*c]u8 = undefined;
    _ = &p;
    var n: c_int = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        482, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strncpy(@ptrCast(@alignCast(&pre
    [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
    s, 2048);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[@as(c_int, 2048) - @as(c_int, 1)] = '\x00';
    i = 0;
    while (true) {
        n = nextchar(cid);
        if (i < (@as(c_int, 2048) - @as(c_int, 8))) {
            buf[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ] = @bitCast(@as(i8, @truncate(n)));
        } else {
            const static_local_lwarned = struct {
                var lwarned: c_int = 0;
            };
            _ = &static_local_lwarned;
            if (!(static_local_lwarned.lwarned != 0)) {
                static_local_lwarned.lwarned = 1;
                _ = fprintf(stderr, "warning: truncating comment longer than " ++
        "%d chars\n", @as(c_int, 2048));
            }
        }
        if (!((n != @as(c_int, '\n')) and (n != -@as(c_int, 1)))) break;
    }
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno -= 1;
    if (n == -@as(c_int, 1)) {
        pushback(-@as(c_int, 1), cid);
        return;
    }
    buf[@bitCast(@as(isize, @intCast(i)))] = '\x00';
    pushback('\n', cid);
    if ((@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strchr(@ptrCast(@alignCast(&buf)), '\r');
        p = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) or (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strchr(@ptrCast(@alignCast(&buf)), '\n');
        p = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null))) {
        p.* = '\x00';
    }
    _ = strncat(@ptrCast(@alignCast(&pre
    [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
    @ptrCast(@alignCast(&buf)), @bitCast(@as(c_long,
    @as(c_int, 2048) - @as(c_int, 1))));
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[@as(c_int, 2048) - @as(c_int, 1)] = '\x00';
    if (no_cpp != 0) {
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno += 1;
    }
    show2("cmnt", @ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), cid);
    line(cid);
}
pub fn char_or_str(arg_which: c_int, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    if (zibra_lone_tick(arg_which, arg_cid)) return;
    var which = arg_which;
    _ = &which;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "char_or_str".*;
    };
    _ = &static_local___func__;
    var n: c_int = undefined;
    _ = &n;
    var m: c_int = undefined;
    _ = &m;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        530, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strcpy(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), "");
    m = append_char(which, 0, cid);
    while ((blk: {
        const tmp = nextchar(cid);
        n = tmp;
        break :blk tmp;
    }) != -@as(c_int, 1)) {
        m = append_char(n, m, cid);
        if (n == @as(c_int, '\\')) {
            n = nextchar(cid);
            m = append_char(n, m, cid);
        } else if (n == which) {
            break;
        } else if (n == @as(c_int, '\n')) {
            if (verbose != 0) {
                _ = fprintf(stderr, "%s:%d: error: unterminated string or " ++
        "character constant\n", pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_fname,
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno);
            }
            break;
        }
    }
    _ = (m < @as(c_int, 2048)) or ((blk: {
        __assert_fail("m < MAXYYTEXT",
        "reference/upstream/src/cobra_lex.c",
        549, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[@bitCast(@as(isize, @intCast(m)))] = '\x00';
}
pub fn number(arg_c: c_int, arg_cid: c_int) callconv(.c) [*c]u8 {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var c = arg_c;
    _ = &c;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "number".*;
    };
    _ = &static_local___func__;
    var n: c_int = undefined;
    _ = &n;
    var m: c_int = 0;
    _ = &m;
    var s: [*c]u8 = if (c == @as(c_int, '.'))
        @as([*c]u8, @constCast("const_flt"))
    else
        @as([*c]u8, @constCast("const_int"));
    _ = &s;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 558,
            @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strcpy(
        @ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
        "",
    );
    if (c == @as(c_int, '.')) {
        n = c;
        number_decimal(&n, &m, &s, cid, true);
    } else {
        m = append_char(c, 0, cid);
        if (c == @as(c_int, '0')) {
            n = nextchar(cid);
            if (n == @as(c_int, '.')) {
                number_decimal(&n, &m, &s, cid, true);
            } else {
                number_based(&n, &m, &s, cid);
            }
        } else {
            number_decimal(&n, &m, &s, cid, false);
        }
    }
    _ = (m < @as(c_int, 2048)) or ((blk: {
        __assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 650,
            @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[
        @bitCast(@as(isize, @intCast(m)))
    ] = '\x00';
    return s;
}
fn number_based(arg_n: *c_int, arg_m: *c_int, arg_s: *[*c]u8, cid: c_int) void {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    const n = arg_n;
    const m = arg_m;
    const s = arg_s;
    if ((cplusplus != 0) and
        ((n.* == @as(c_int, 'b')) or (n.* == @as(c_int, 'B'))))
    {
        m.* = append_char(n.*, m.*, cid);
        n.* = nextchar(cid);
        while (((n.* == @as(c_int, '0')) or (n.* == @as(c_int, '1'))) or
            (n.* == @as(c_int, '\'')))
        {
            m.* = append_char(n.*, m.*, cid);
            n.* = nextchar(cid);
        }
        s.* = @as([*c]u8, @constCast("const_bin"));
    } else if ((n.* == @as(c_int, 'x')) or (n.* == @as(c_int, 'X'))) {
        m.* = append_char(n.*, m.*, cid);
        n.* = nextchar(cid);
        while (((((n.* >= @as(c_int, '0')) and (n.* <= @as(c_int, '9'))) or
            ((n.* >= @as(c_int, 'a')) and (n.* <= @as(c_int, 'f')))) or
            ((n.* >= @as(c_int, 'A')) and (n.* <= @as(c_int, 'F')))) or
            ((cplusplus != 0) and (n.* == @as(c_int, '\''))))
        {
            m.* = append_char(n.*, m.*, cid);
            n.* = nextchar(cid);
        }
        s.* = @as([*c]u8, @constCast("const_hex"));
    } else {
        while (((n.* >= @as(c_int, '0')) and (n.* <= @as(c_int, '7'))) or
            ((cplusplus != 0) and (n.* == @as(c_int, '\''))))
        {
            m.* = append_char(n.*, m.*, cid);
            n.* = nextchar(cid);
        }
        s.* = if (m.* == @as(c_int, 1))
            @as([*c]u8, @constCast("const_int"))
        else
            @as([*c]u8, @constCast("const_oct"));
    }
    number_suffix(n, m, s, cid, false);
    pushback(n.*, cid);
}
fn number_decimal(
    arg_n: *c_int,
    arg_m: *c_int,
    arg_s: *[*c]u8,
    cid: c_int,
    enter_f: bool,
) void {
    const n = arg_n;
    const m = arg_m;
    const s = arg_s;
    if (enter_f) {
        m.* = append_char(n.*, m.*, cid);
        s.* = @as([*c]u8, @constCast("const_flt"));
    }
    while (true) {
        n.* = nextchar(cid);
        if (n.* == -@as(c_int, 1)) break;
        if ((if (false)
            isdigit(@as(uchar, @bitCast(@as(i8, @truncate(n.*)))))
        else
            @intFromBool((@as(c_uint,
                @as(uchar, @bitCast(@as(i8, @truncate(n.*))))) -%
                @as(c_uint, '0')) < @as(c_uint, 10))) != 0)
        {
            m.* = append_char(n.*, m.*, cid);
            continue;
        }
        if ((cplusplus != 0) and (n.* == @as(c_int, '\''))) {
            m.* = append_char(n.*, m.*, cid);
            continue;
        }
        if (n.* == @as(c_int, '.')) {
            m.* = append_char(n.*, m.*, cid);
            s.* = @as([*c]u8, @constCast("const_flt"));
            continue;
        }
        if ((n.* == @as(c_int, 'e')) or (n.* == @as(c_int, 'E'))) {
            m.* = append_char(n.*, m.*, cid);
            s.* = @as([*c]u8, @constCast("const_flt"));
            n.* = nextchar(cid);
            if ((n.* == @as(c_int, '-')) or (n.* == @as(c_int, '+'))) {
                m.* = append_char(n.*, m.*, cid);
            } else {
                pushback(n.*, cid);
            }
            continue;
        }
        number_suffix(n, m, s, cid, true);
        pushback(n.*, cid);
        break;
    }
}
fn number_suffix(
    n: *c_int,
    m: *c_int,
    s: *const [*c]u8,
    cid: c_int,
    allow_float_suffix: bool,
) void {
    while (((((n.* == @as(c_int, 'l')) or (n.* == @as(c_int, 'L'))) or
        (n.* == @as(c_int, 'u'))) or (n.* == @as(c_int, 'U'))) or
        (((n.* == @as(c_int, 'f')) or (n.* == @as(c_int, 'F'))) and
        allow_float_suffix and (strcmp(s.*, "const_flt") == @as(c_int, 0))))
    {
        m.* = append_char(n.*, m.*, cid);
        n.* = nextchar(cid);
    }
}
pub fn name(arg_c: c_int, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var c = arg_c;
    _ = &c;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [4:0]u8 = "name".*;
    };
    _ = &static_local___func__;
    var m: c_int = undefined;
    _ = &m;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        661, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strcpy(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), "");
    {
        m = name_scan(c, cid);
        _ = (m < @as(c_int, 2048)) or ((blk: {
            __assert_fail("m < MAXYYTEXT",
        "reference/upstream/src/cobra_lex.c",
        678, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext
        [@bitCast(@as(isize, @intCast(m)))]
        = '\x00';
    }
    if (name_preprocessing(cid)) return;
    name_classify(cid);
}
pub fn ifnext(c: c_int, arg_ifyes: [*c]u8, arg_ifno: [*c]u8, arg_cid: c_int) callconv(.c) [*c]u8 {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    _ = &c;
    var ifyes = arg_ifyes;
    _ = &ifyes;
    var ifno = arg_ifno;
    _ = &ifno;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "ifnext".*;
    };
    _ = &static_local___func__;
    var n: c_int = undefined;
    _ = &n;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        741, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    n = nextchar(cid);
    if (n == c) {
        return ifyes;
    }
    pushback(n, cid);
    return ifno;
}
pub fn ifeither(a: c_int, b: c_int,
arg_if_a: [*c]u8, arg_if_b: [*c]u8,
arg_ifno: [*c]u8, arg_cid: c_int)
callconv(.c) [*c]u8 {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    _ = &a;
    _ = &b;
    var if_a = arg_if_a;
    _ = &if_a;
    var if_b = arg_if_b;
    _ = &if_b;
    var ifno = arg_ifno;
    _ = &ifno;
    var cid = arg_cid;
    _ = &cid;
    var n: c_int = undefined;
    _ = &n;
    n = nextchar(cid);
    if (n == a) {
        return if_a;
    }
    if (n == b) {
        return if_b;
    }
    pushback(n, cid);
    return ifno;
}
pub fn operator(arg_c: c_int, arg_cid: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var c = arg_c;
    _ = &c;
    var cid = arg_cid;
    _ = &cid;
    var n: c_int = undefined;
    _ = &n;
    var dst: [*c]u8 = @as([*c]u8, @constCast(""));
    _ = &dst;
    blk: {
        switch (c) {
            @as(c_int, '^') => {
                dst = ifnext('=', @as([*c]u8, @constCast("^=")), @as([*c]u8, @constCast("^")), cid);
                break :blk;
            },
            @as(c_int, '~') => {
                dst = ifnext('=', @as([*c]u8, @constCast("~=")), @as([*c]u8, @constCast("~")), cid);
                break :blk;
            },
            @as(c_int, '=') => {
                dst = ifnext('=', @as([*c]u8, @constCast("==")), @as([*c]u8, @constCast("=")), cid);
                break :blk;
            },
            @as(c_int, '<') => {
                n = nextchar(cid);
                blk_1: {
                    switch (n) {
                        @as(c_int, '=') => {
                            dst = @as([*c]u8, @constCast("<="));
                            break :blk_1;
                        },
                        @as(c_int, '<') => {
                            dst =
        ifnext('=', @as([*c]u8, @constCast("<<=")),
        @as([*c]u8, @constCast("<<")), cid);
                            break :blk_1;
                        },
                        else => {
                            pushback(n, cid);
                            dst = @as([*c]u8, @constCast("<"));
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            @as(c_int, '>') => {
                n = nextchar(cid);
                blk_1: {
                    switch (n) {
                        @as(c_int, '=') => {
                            dst = @as([*c]u8, @constCast(">="));
                            break :blk_1;
                        },
                        @as(c_int, '>') => {
                            if (java != 0) {
                                n = nextchar(cid);
                                blk_2: {
                                    switch (n) {
                                        @as(c_int, '=') => {
                                            dst = @as([*c]u8, @constCast(">>="));
                                            break :blk_2;
                                        },
                                        @as(c_int, '>') => {
                                            dst = @as([*c]u8, @constCast(">>>"));
                                            break :blk_2;
                                        },
                                        else => {
                                            dst = @as([*c]u8, @constCast(">>"));
                                            pushback(n, cid);
                                            break :blk_2;
                                        },
                                    }
                                }
                            } else {
                                dst
        = ifnext('=', @as([*c]u8, @constCast(">>=")),
        @as([*c]u8, @constCast(">>")), cid);
                            }
                            break :blk_1;
                        },
                        else => {
                            pushback(n, cid);
                            dst = @as([*c]u8, @constCast(">"));
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            @as(c_int, '.') => {
                n = nextchar(cid);
                if (n != @as(c_int, '.')) {
                    pushback(n, cid);
                    dst = @as([*c]u8, @constCast("."));
                    break :blk;
                }
                n = nextchar(cid);
                if (n != @as(c_int, '.')) {
                    pushback(n, cid);
                    pushback('.', cid);
                    dst = @as([*c]u8, @constCast("."));
                    break :blk;
                }
                dst = @as([*c]u8, @constCast("..."));
                break :blk;
            },
            @as(c_int, '|') => {
                dst =
        ifeither('=', '|', @as([*c]u8, @constCast("|=")),
        @as([*c]u8, @constCast("||")), @as(
        [*c]u8, @constCast("|")), cid);
                break :blk;
            },
            @as(c_int, '&') => {
                dst =
        ifeither('=', '&', @as([*c]u8, @constCast("&=")),
        @as([*c]u8, @constCast("&&")), @as(
        [*c]u8, @constCast("&")), cid);
                break :blk;
            },
            @as(c_int, '+') => {
                dst =
        ifeither('=', '+', @as([*c]u8, @constCast("+=")),
        @as([*c]u8, @constCast("++")), @as(
        [*c]u8, @constCast("+")), cid);
                break :blk;
            },
            @as(c_int, '-') => {
                n = nextchar(cid);
                blk_1: {
                    switch (n) {
                        @as(c_int, '=') => {
                            dst = @as([*c]u8, @constCast("-="));
                            break :blk_1;
                        },
                        @as(c_int, '-') => {
                            dst = @as([*c]u8, @constCast("--"));
                            break :blk_1;
                        },
                        @as(c_int, '>') => {
                            dst = @as([*c]u8, @constCast("->"));
                            break :blk_1;
                        },
                        else => {
                            pushback(n, cid);
                            dst = @as([*c]u8, @constCast("-"));
                            break :blk_1;
                        },
                    }
                }
                break :blk;
            },
            @as(c_int, ':') => {
                dst = ifnext(':', @as([*c]u8, @constCast("::")), @as([*c]u8, @constCast(":")), cid);
                break :blk;
            },
            @as(c_int, '!') => {
                dst = ifnext('=', @as([*c]u8, @constCast("!=")), @as([*c]u8, @constCast("!")), cid);
                break :blk;
            },
            @as(c_int, '/') => {
                dst = ifnext('=', @as([*c]u8, @constCast("/=")), @as([*c]u8, @constCast("/")), cid);
                break :blk;
            },
            @as(c_int, '*') => {
                if (python != 0) {
                    n = nextchar(cid);
                    if (n == @as(c_int, '*')) {
                        dst =
        ifnext('=', @as([*c]u8, @constCast("**=")),
        @as([*c]u8, @constCast("**")), cid);
                        break :blk;
                    }
                    pushback(n, cid);
                }
                dst = ifnext('=', @as([*c]u8, @constCast("*=")), @as([*c]u8, @constCast("*")), cid);
                break :blk;
            },
            @as(c_int, '%') => {
                dst = ifnext('=', @as([*c]u8, @constCast("%=")), @as([*c]u8, @constCast("%")), cid);
                break :blk;
            },
            @as(c_int, '?') => {
                dst = @as([*c]u8, @constCast("?"));
                break :blk;
            },
            else => {
                return 0;
            },
        }
    }
    show2("oper", dst, cid);
    return 1;
}
pub fn skip_white(arg_cid: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    var n: c_int = undefined;
    _ = &n;
    while (true) {
        n = nextchar(cid);
        if (!((n == @as(c_int, ' ')) or (n == @as(c_int, '\t')))) break;
    }
    return n;
}
pub fn dodirective(arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "dodirective".*;
    };
    _ = &static_local___func__;
    var lastn: c_int = undefined;
    _ = &lastn;
    var n: c_int = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    var noname: c_int = 0;
    _ = &noname;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        922, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strcpy(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), "# ");
    n = skip_white(cid);
    if (n == -@as(c_int, 1)) {
        return;
    }
    if ((if (false) isdigit(@as(uchar,
    @bitCast(@as(i8, @truncate(n)))))
    else @intFromBool((@as(c_uint, @as(uchar,
    @bitCast(@as(i8, @truncate(n)))))
    -% @as(c_uint, '0')) < @as(c_uint,
    10))) != 0) {
        noname = 1;
    }
    {
        i = 2;
        while ((n != -@as(c_int, 1)) and (n != @as(c_int, '\n'))) : (i += 1) {
            pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_yytext[@bitCast(@as(isize,
        @intCast(i)))] = @bitCast(@as(i8,
        @truncate(n)));
            lastn = n;
            n = nextchar(cid);
            if ((lastn == @as(c_int, '\\')) and (n == @as(c_int, '\n'))) {
                i -= 1;
                n = nextchar(cid);
            }
        }
    }
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
    if (noname != 0) {
        setlineno(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), cid);
    }
    show2("cpp", @ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), cid);
    line(cid);
}
pub fn token(arg_c: c_int, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var c = arg_c;
    _ = &c;
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "token".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        955, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = strcpy(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), "");
    _ = append_char(c, 0, cid);
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[@as(c_int, 1)] = '\x00';
    show1(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), cid);
}
pub export fn line(arg_cid: c_int) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    const static_local___func__ = struct {
        const __func__: [4:0]u8 = "line".*;
    };
    _ = &static_local___func__;
    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        966, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = snprintf(@ptrCast(@alignCast(&pre
    [@bitCast(@as(isize, @intCast(cid)))].lex_out)),
    @sizeOf(@TypeOf(pre[@bitCast(@as(isize,
    @intCast(cid)))].lex_out)), "line\t%d\t%s",
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_lineno,
    pre[@bitCast(@as(isize, @intCast(cid)))].lex_fname);
    process_line(@ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_out)), cid);
}
pub export fn add_eof(arg_cid: c_int) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    show2("cpp", "EOF", cid);
}
pub export fn t_lex(arg_cid: c_int) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
var __zibra_v10048_cid: @TypeOf(arg_cid) = undefined;
const __zibra_v10054_static_local___func__ = struct {
        const __func__: [5:0]u8 = "t_lex".*;
    };
var __zibra_v10068_m: c_int = undefined;
var __zibra_v10075_n: c_int = undefined;
var __zibra_pc: usize = 43;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_pc = if (__zibra_v10075_n != -@as(c_int, 1)) 35 else 0; continue :__zibra_machine;
},
2 => {
__zibra_v10075_n = nextchar(__zibra_v10048_cid);
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
_ = printf("line\t%d\t%s\n", pre[@bitCast(@as(isize,
@intCast(__zibra_v10048_cid)))].lex_lineno,
@as([*c]u8, @ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_yytext))));
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
basic_prim(@ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_yytext)),
__zibra_v10048_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (Ctok != 0) 3 else 4; continue :__zibra_machine;
},
6 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_yytext
[@bitCast(@as(isize, @intCast(__zibra_v10068_m)))]
= '\x00';
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
_ = (__zibra_v10068_m < @as(c_int, 2048)) or ((blk: {
            __assert_fail("m < MAXYYTEXT",
        "reference/upstream/src/cobra_lex.c",
        1033, @ptrCast(@alignCast(&__zibra_v10054_static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if ((blk: {
                const tmp = nextchar(__zibra_v10048_cid);
                __zibra_v10075_n = tmp;
                break :blk tmp;
            }) != -@as(c_int, 1)) 11 else 7; continue :__zibra_machine;
},
9 => {
__zibra_v10068_m = append_char(__zibra_v10075_n, __zibra_v10068_m, __zibra_v10048_cid);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
pushback(__zibra_v10075_n, __zibra_v10048_cid);
__zibra_pc = 7; continue :__zibra_machine;
},
11 => {
__zibra_pc =
if (!(isalnum(@as(uchar, @bitCast(@as(i8,
@truncate(__zibra_v10075_n))))) !=
0) and (__zibra_v10075_n != @as(c_int,
'_'))) 10 else 9; continue :__zibra_machine;
},
12 => {
__zibra_v10068_m = append_char(__zibra_v10075_n, 0, __zibra_v10048_cid);
__zibra_pc = 8; continue :__zibra_machine;
},
13 => {
__zibra_v10068_m = append_char(__zibra_v10075_n, 0, __zibra_v10048_cid);
__zibra_pc = 7; continue :__zibra_machine;
},
14 => {
__zibra_v10075_n = '@';
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
pushback(__zibra_v10075_n, __zibra_v10048_cid);
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_pc = 36; continue :__zibra_machine;

},
17 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_lineno = 1;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
_ = strcpy(pre[@bitCast(@as(isize,
@intCast(__zibra_v10048_cid)))].lex_fname,
@ptrCast(@alignCast(&pre[@bitCast(@as(isize,
@intCast(__zibra_v10048_cid)))].lex_yytext)));
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_fname
= @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long,
__zibra_v10068_m + @as(c_int, 1))),
__zibra_v10048_cid, 118)));
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = if (__zibra_v10068_m > @as(c_int, 0)) 19 else 16; continue :__zibra_machine;
},
21 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_yytext
[@bitCast(@as(isize, @intCast(__zibra_v10068_m)))]
= '\x00';
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_pc =
if ((__zibra_v10075_n != @as(c_int,
'\n')) and (__zibra_v10075_n != -@as(c_int,
1))) 24 else 21; continue :__zibra_machine;
},
23 => {
__zibra_v10075_n = nextchar(__zibra_v10048_cid);
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_v10068_m = append_char(__zibra_v10075_n, __zibra_v10068_m, __zibra_v10048_cid);
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v10075_n = nextchar(__zibra_v10048_cid);
__zibra_pc = 22; continue :__zibra_machine;
},
26 => {
__zibra_v10068_m = 0;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = strcpy(@ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_yytext)),
"");
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_pc = if (__zibra_v10075_n != @as(c_int, '>')) 15 else 27; continue :__zibra_machine;
},
29 => {
__zibra_v10075_n = nextchar(__zibra_v10048_cid);
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v10068_m = append_char(__zibra_v10075_n, 0, __zibra_v10048_cid);
__zibra_pc = 7; continue :__zibra_machine;
},
31 => {
__zibra_pc = if (__zibra_v10075_n == @as(c_int, '@')) 29 else 30; continue :__zibra_machine;
},
32 => {
__zibra_pc =
if ((isalnum(@as(uchar, @bitCast(@as(i8,
@truncate(__zibra_v10075_n))))) !=
0) or (__zibra_v10075_n == @as(c_int,
'_'))) 12 else 31; continue :__zibra_machine;
},
33 => {
_ = strcpy(@ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10048_cid)))].lex_yytext)),
"");
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v10075_n = nextchar(__zibra_v10048_cid);
__zibra_pc = 1; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (__isspace(__zibra_v10075_n) != 0) 34 else 33; continue :__zibra_machine;
},
36 => {
__zibra_v10075_n = nextchar(__zibra_v10048_cid);
__zibra_pc = 1; continue :__zibra_machine;
},
37 => {
_ = &__zibra_v10075_n;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_v10075_n = 0;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = &__zibra_v10068_m;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v10068_m = undefined;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
_ = &__zibra_v10054_static_local___func__;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
_ = &__zibra_v10048_cid;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_v10048_cid = arg_cid;
__zibra_pc = 42; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn whitespace(arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var cid = arg_cid;
    _ = &cid;
    var n: c_int = undefined;
    _ = &n;
    var ws: [4096]u8 = undefined;
    _ = &ws;
    _ = strcpy(@ptrCast(@alignCast(&ws)), "\"");
    while (true) {
        n = nextchar(cid);
        blk: {
            switch (n) {
                @as(c_int, ' ') => {
                    _ = strcat(@ptrCast(@alignCast(&ws)), " ");
                    break :blk;
                },
                @as(c_int, '\t') => {
                    _ = strcat(@ptrCast(@alignCast(&ws)), "    ");
                    break :blk;
                },
                else => {
                    pushback(n, cid);
                    _ = strcat(@ptrCast(@alignCast(&ws)), "\"");
                    show2("cpp", @ptrCast(@alignCast(&ws)), cid);
                    return;
                },
            }
        }
    }
}
pub export fn c_lex(arg_cid: c_int) c_int {
var __zibra_v10584_cid: @TypeOf(arg_cid) = undefined;
const __zibra_v10590_static_local___func__ = struct {
        const __func__: [5:0]u8 = "c_lex".*;
    };
var __zibra_v10604_n: c_int = undefined;
var __zibra_v10612_t: [*c]u8 = undefined;
var __zibra_v11774_m: c_int = undefined;
var __zibra_v11423_m: c_int = undefined;
var __zibra_v11066_buf: [4160]u8 = undefined;
var __zibra_pc: usize = 132;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return 0;
},
2 => {
__zibra_pc = if (__zibra_v10604_n != -@as(c_int, 1)) 122 else 1; continue :__zibra_machine;
},
3 => {
token(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (__zibra_v10604_n == -@as(c_int, 1)) 1 else 3; continue :__zibra_machine;
},
5 => {
__zibra_pc =
if (operator(__zibra_v10604_n, __zibra_v10584_cid)
!= 0) 2 else 4; continue :__zibra_machine;
},
6 => {
name(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
7 => {
__zibra_pc =
if (((if (false) isalpha(@as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
else @intFromBool(((@as(c_uint, @as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
| @as(c_uint, 32)) -% @as(c_uint,
'a')) < @as(c_uint, 26))) != 0) or
(__zibra_v10604_n == @as(c_int, '_')))
6 else 5; continue :__zibra_machine;
},
8 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_lineno = 1;
__zibra_pc = 2; continue :__zibra_machine;
},
9 => {
_ = strcpy(pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_fname,
@ptrCast(@alignCast(&pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_yytext)));
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_fname
= @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_long,
__zibra_v11774_m + @as(c_int, 1))),
__zibra_v10584_cid, 118)));
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (__zibra_v11774_m > @as(c_int, 0)) 10 else 2; continue :__zibra_machine;
},
12 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext
[@bitCast(@as(isize, @intCast(__zibra_v11774_m)))]
= '\x00';
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if ((__zibra_v10604_n != @as(c_int,
'\n')) and (__zibra_v10604_n != -@as(c_int,
1))) 15 else 12; continue :__zibra_machine;
},
14 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v11774_m = append_char(__zibra_v10604_n, __zibra_v11774_m, __zibra_v10584_cid);
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 13; continue :__zibra_machine;
},
17 => {
_ = &__zibra_v11774_m;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v11774_m = 0;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
_ = strcpy(@ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext)),
"");
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
token(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
21 => {
__zibra_v10604_n = '@';
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (__zibra_v10604_n != @as(c_int, '>')) 22 else 19; continue :__zibra_machine;
},
24 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_pc = if (__zibra_v10604_n == @as(c_int, '@')) 24 else 7; continue :__zibra_machine;
},
26 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_lineno
= atoi(@ptrCast(@alignCast(&pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_yytext)));
__zibra_pc = 2; continue :__zibra_machine;
},
27 => {
show2(__zibra_v10612_t, @ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext)),
__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
28 => {
__zibra_pc =
if (((strcmp(__zibra_v10612_t, "const_int")
== @as(c_int, 0)) and (@as(c_int,
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_preprocessing)
== @as(c_int, 1))) and !(no_cpp !=
0)) 26 else 27; continue :__zibra_machine;
},
29 => {
__zibra_v10612_t = number(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_pc =
if ((if (false) isdigit(@as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
else @intFromBool((@as(c_uint, @as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0) 29 else 25; continue
:__zibra_machine;
},
31 => {
__zibra_pc = 29; continue :__zibra_machine;

},
32 => {
__zibra_v10604_n = '.';
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v10604_n = '.';
__zibra_pc = 30; continue :__zibra_machine;
},
35 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_pc =
if ((if (false) isdigit(@as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
else @intFromBool((@as(c_uint, @as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0) 33 else 35; continue
:__zibra_machine;
},
37 => {
__zibra_pc = if (__zibra_v10604_n == -@as(c_int, 1)) 1 else 36; continue :__zibra_machine;
},
38 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_pc = if (__zibra_v10604_n == @as(c_int, '.')) 38 else 30; continue :__zibra_machine;
},
40 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_preprocessing = 0;
__zibra_pc = 2; continue :__zibra_machine;
},
41 => {
whitespace(__zibra_v10584_cid);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_pc = if (python > @as(c_int, 0)) 41 else 40; continue :__zibra_machine;
},
43 => {
show2("cpp", "EOL", __zibra_v10584_cid);
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_pc =
if (((@as(c_int, pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_preprocessing)
== @as(c_int, 2)) or (eol != @as(c_int,
0))) or ((python > @as(c_int, 0))
and (@as(c_int, pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_roundb)
== @as(c_int, 0)))) 43 else 40; continue
:__zibra_machine;
},
45 => {
line(__zibra_v10584_cid);
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
return '\\';
},
47 => {
token('\\', __zibra_v10584_cid);
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (__zibra_v10604_n == @as(c_int, '\n')) 2 else 48; continue :__zibra_machine;
},
50 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
c_comment(__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
52 => {
p_comment("//", __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
53 => {
show2("oper", "/", __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
54 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_pc = switch (__zibra_v10604_n) {
@as(c_int, '*') => 51,
@as(c_int, '/') => 52,
else => 54,
}; continue :__zibra_machine;
},
56 => {
__zibra_pc = 54; continue :__zibra_machine;

},
57 => {
__zibra_pc = if (html != 0) 56 else 55; continue :__zibra_machine;
},
58 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v10604_n = '-';
__zibra_pc = 39; continue :__zibra_machine;
},
60 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
p_comment("--", __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
62 => {
__zibra_pc = if (__zibra_v10604_n == @as(c_int, '-')) 61 else 60; continue :__zibra_machine;
},
63 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_pc = if (ada != 0) 63 else 39; continue :__zibra_machine;
},
65 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_preprocessing = 1;
__zibra_pc = 2; continue :__zibra_machine;
},
66 => {
__zibra_pc =
if (!(@as(c_int, pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_preprocessing)
!= 0)) 65 else 39; continue :__zibra_machine;
},
67 => {
dodirective(__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
68 => {
__zibra_pc = if (parse_macros != 0) 67 else 66; continue :__zibra_machine;
},
69 => {
p_comment("#", __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (python > @as(c_int, 0)) 69 else 68; continue :__zibra_machine;
},
71 => {
show2(zibra_quote_type(__zibra_v10604_n,
__zibra_v10584_cid), @ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext)),
__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
72 => {
char_or_str(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
show2("ident", "L", __zibra_v10584_cid);
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
show2(zibra_quote_type(__zibra_v10604_n,
__zibra_v10584_cid), @ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext)),
__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
75 => {
char_or_str(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_v10604_n = 'L';
__zibra_pc = 39; continue :__zibra_machine;
},
77 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_pc = switch (__zibra_v10604_n) {
@as(c_int, '"') => 73,
@as(c_int, '\'') => 75,
else => 77,
}; continue :__zibra_machine;
},
79 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
show2(zibra_quote_type(__zibra_v10604_n,
__zibra_v10584_cid), @ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext)),
__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
81 => {
char_or_str(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_v10604_n = '"';
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_v10604_n = '"';
__zibra_pc = 81; continue :__zibra_machine;
},
85 => {
pushback(__zibra_v11423_m, __zibra_v10584_cid);
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
pushback(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
triple_quoted(__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
88 => {
__zibra_pc = if (__zibra_v11423_m != @as(c_int, '"')) 86 else 87; continue :__zibra_machine;
},
89 => {
_ = &__zibra_v11423_m;
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_v11423_m = nextchar(__zibra_v10584_cid);
__zibra_pc = 89; continue :__zibra_machine;
},
91 => {
__zibra_pc = if (__zibra_v10604_n != @as(c_int, '"')) 83 else 90; continue :__zibra_machine;
},
92 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 91; continue :__zibra_machine;
},
93 => {
__zibra_pc = if (python > @as(c_int, 0)) 92 else 81; continue :__zibra_machine;
},
94 => {
_ = memset(@ptrCast(@alignCast(@as(
[*c]u8, @ptrCast(@alignCast(&pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_cpp))))),
0, @sizeOf(@TypeOf(pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_cpp)));
__zibra_pc = 2; continue :__zibra_machine;
},
95 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_preprocessing = 0;
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
line(__zibra_v10584_cid);
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
setlineno(@ptrCast(@alignCast(&__zibra_v11066_buf)), __zibra_v10584_cid);
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_pc = if (true) 100 else 97; continue :__zibra_machine;
},
99 => {
__zibra_pc =
if (!((__zibra_v10604_n != -@as(c_int,
1)) and (__zibra_v10604_n != @as(c_int,
'\n')))) 97 else 98; continue :__zibra_machine;
},
100 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_pc = if (true) 110 else 97; continue :__zibra_machine;
},
102 => {
__zibra_pc =
if (!((__zibra_v10604_n != -@as(c_int,
1)) and (__zibra_v10604_n != @as(c_int,
'\n')))) 97 else 101; continue :__zibra_machine;
},
103 => {
pre[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_cpp
[@bitCast(@as(isize, @intCast(__zibra_v10604_n
- @as(c_int, '0'))))] = 1;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
_ = ((__zibra_v10604_n > @as(c_int, '0')) and (__zibra_v10604_n < @as(c_int, '5'))) or ((blk_1: {
                                
               __assert_fail("n > '0' && n < '5'",
        "reference/upstream/src/cobra_lex.c",
        1188, @ptrCast(@alignCast(&__zibra_v10590_static_local___func__.__func__)));
                                        break :blk_1 0;
                                    }) != 0);
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_pc = if (true) 107 else 102; continue :__zibra_machine;
},
106 => {
__zibra_pc =
if (!((__zibra_v10604_n != -@as(c_int,
1)) and (__zibra_v10604_n != @as(c_int,
'\n')))) 102 else 105; continue :__zibra_machine;
},
107 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_pc =
if ((!(__isspace(@as(uchar, @bitCast(@as(i8,
@truncate(__zibra_v10604_n))))) !=
0) and (__zibra_v10604_n != -@as(c_int,
1))) and (__zibra_v10604_n != @as(c_int,
'\n'))) 105 else 102; continue :__zibra_machine;
},
109 => {
__zibra_pc =
if ((if (false) isdigit(@as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
else @intFromBool((@as(c_uint, @as(uchar,
@bitCast(@as(i8, @truncate(__zibra_v10604_n)))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0) 104 else 108; continue
:__zibra_machine;
},
110 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_pc = if (no_cpp != 0) 98 else 101; continue :__zibra_machine;
},
112 => {
_ = memset(@ptrCast(@alignCast(@as(
[*c]u8, @ptrCast(@alignCast(&pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_cpp))))),
0, @sizeOf(@TypeOf(pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_cpp)));
__zibra_pc = 111; continue :__zibra_machine;
},
113 => {
_ = snprintf(@ptrCast(@alignCast(&__zibra_v11066_buf)),
@sizeOf(@TypeOf(__zibra_v11066_buf)),
"# %d %s", pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_lineno,
@as([*c]u8, @ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext))));
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
char_or_str(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
_ = &__zibra_v11066_buf;
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
__zibra_v11066_buf = undefined;
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_pc =
if (@as(c_int, pre[@bitCast(@as(isize,
@intCast(__zibra_v10584_cid)))].lex_preprocessing)
== @as(c_int, 1)) 116 else 93; continue
:__zibra_machine;
},
118 => {
show2(zibra_quote_type(__zibra_v10604_n,
__zibra_v10584_cid), @ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext)),
__zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
119 => {
char_or_str(__zibra_v10604_n, __zibra_v10584_cid);
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_pc = switch (__zibra_v10604_n) {
@as(c_int, '\n') => 45,
@as(c_int, '\r') => 2,
@as(c_int, '\\') => 50,
@as(c_int, '/') => 58,
@as(c_int, '-') => 64,
@as(c_int, '#') => 70,
@as(c_int, 'L') => 79,
@as(c_int, '"') => 117,
@as(c_int, '\'') => 119,
@as(c_int, ' '), @as(c_int, '\t') => 2,
else => 39,
}; continue :__zibra_machine;
},
121 => {
__zibra_v10604_n = nextchar(__zibra_v10584_cid);
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
_ = strcpy(@ptrCast(@alignCast(&pre
[@bitCast(@as(isize, @intCast(__zibra_v10584_cid)))].lex_yytext)),
"");
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
pushback('\n', __zibra_v10584_cid);
__zibra_pc = 2; continue :__zibra_machine;
},
124 => {
__zibra_pc = if (python != 0) 123 else 2; continue :__zibra_machine;
},
125 => {
_ = ((__zibra_v10584_cid >= @as(c_int, 0)) and (__zibra_v10584_cid < Ncore)) or ((blk: {
        __assert_fail("cid >= 0 && cid < Ncore",
        "reference/upstream/src/cobra_lex.c",
        1073, @ptrCast(@alignCast(&__zibra_v10590_static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
_ = &__zibra_v10612_t;
__zibra_pc = 125; continue :__zibra_machine;
},
127 => {
__zibra_v10612_t = undefined;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
_ = &__zibra_v10604_n;
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_v10604_n = 0;
__zibra_pc = 128; continue :__zibra_machine;
},
130 => {
_ = &__zibra_v10590_static_local___func__;
__zibra_pc = 129; continue :__zibra_machine;
},
131 => {
_ = &__zibra_v10584_cid;
__zibra_pc = 130; continue :__zibra_machine;
},
132 => {
__zibra_v10584_cid = arg_cid;
__zibra_pc = 131; continue :__zibra_machine;
},
else => unreachable,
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
fn name_scan(c: c_int, cid: c_int) c_int {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    var n: c_int = undefined;
    _ = &n;
    var m: c_int = undefined;
    _ = &m;
    {
        m = append_char(c, 0, cid);
        while ((blk: {
            const tmp = nextchar(cid);
            n = tmp;
            break :blk tmp;
        }) != -@as(c_int, 1)) {
            if (!(isalnum(@as(uchar,
        @bitCast(@as(i8, @truncate(n)))))
        != 0) and (n != @as(c_int, '_')))
        {
                pushback(n, cid);
                break;
            }
            m = append_char(n, m, cid);
        }
        return m;
    }
}
fn name_preprocessing(cid: c_int) bool {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    if (@as(c_int, pre[@bitCast(@as(isize, @intCast(cid)))].lex_preprocessing) == @as(c_int, 1)) {
        var a: c_int = isdirective(cid);
        _ = &a;
        if (a != 0) {
            var buf: [2112]u8 = undefined;
            _ = &buf;
            _ =
        snprintf(@ptrCast(@alignCast(&buf)),
        @sizeOf(@TypeOf(buf)), "#%s", @as(
        [*c]u8, @ptrCast(@alignCast(&pre[@bitCast(@as(isize,
        @intCast(cid)))].lex_yytext))));
            show2("cpp", @ptrCast(@alignCast(&buf)), cid);
            pre[@bitCast(@as(isize, @intCast(cid)))].lex_preprocessing = 2;
            blk: {
                switch (a) {
                    @as(c_int, 4) => {
                        pop_triple(cid);
                        break :blk;
                    },
                    @as(c_int, 2), @as(c_int, 3) => {
                        _ = top_triple(cid, 1);
                        break :blk;
                    },
                    @as(c_int, 7), @as(c_int, 8), @as(c_int, 9) => {
                        push_triple(cid);
                        break :blk;
                    },
                    else => {
                        break :blk;
                    },
                }
            }
        } else {
            show2("ident", @ptrCast(@alignCast(&pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
        cid);
        }
        return true;
    }
    return false;
}
fn name_classify(cid: c_int) void {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    var n: c_int = undefined;
    _ = &n;
    {
        n = 0;
        while (c_name[@bitCast(@as(isize, @intCast(n)))].str != null) : (n += 1) {
            if (strcmp(c_name[@bitCast(@as(isize,
        @intCast(n)))].str, @ptrCast(@alignCast(&pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)))
        == @as(c_int, 0)) {
                if (((((cplusplus
        + java) + python) + ada) == @as(c_int,
        0)) and !((c_name[@bitCast(@as(isize,
        @intCast(n)))].lang & @as(c_uint,
        c_t)) != 0)) {
                    break;
                }
                if ((((!((c_name[@bitCast(@as(isize,
        @intCast(n)))].lang & @as(c_uint,
        @bitCast(@as(c_int, c_t | cpp_t))))
        != 0) and (cplusplus != 0)) or (!((c_name
        [@bitCast(@as(isize, @intCast(n)))].lang
        & @as(c_uint, java_t)) != 0) and
        (java != 0))) or (!((c_name[@bitCast(@as(isize,
        @intCast(n)))].lang & @as(c_uint,
        python_t)) != 0) and (python != 0)))
        or (!((c_name[@bitCast(@as(isize,
        @intCast(n)))].lang & @as(c_uint,
        ada_t)) != 0) and (ada != 0))) {
                    break;
                }
                {
                    show2(c_name[@bitCast(@as(isize,
        @intCast(n)))].typ, @ptrCast(@alignCast(&pre
        [@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
        cid);
                }
                return;
            }
        }
    }
    show2("ident", @ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)), cid);
}

// Zibra extension (Apache-2.0), added by tools/extend.zig; not part of Cobra.
// `ticks on` in a rule script sets this flag; it is 0 unless a script sets it.
pub export var zibra_lex_ticks: c_int = 0;

/// With `ticks on`, a tick that does not open a one-character literal is a
/// token of its own. Returns true after leaving the token in lex_yytext.
fn zibra_lone_tick(which: c_int, cid: c_int) bool {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    if (zibra_lex_ticks == 0 or which != '\'') return false;
    const lexer = &pre[@as(usize, @intCast(cid))];
    // At most five characters are read ahead and pushed back, and the pushback
    // stack holds seven. A deeper stack keeps Cobra's literal reading.
    if (lexer.lex_pcnt > 2) return false;
    var ahead: [5]c_int = undefined;
    var taken: usize = 0;
    const kind = zibra_tick_kind(cid, &ahead, &taken);
    @import("std").debug.assert(taken <= ahead.len);
    if (kind == .quoted_tick) {
        // Ada's tick character: Cobra's literal reading stops at the second
        // tick, so the extension keeps all three as one literal.
        @import("std").debug.assert(taken == 2);
        lexer.lex_yytext[0] = '\'';
        lexer.lex_yytext[1] = '\'';
        lexer.lex_yytext[2] = '\'';
        lexer.lex_yytext[3] = 0;
        return true;
    }
    var index = taken;
    while (index > 0) {
        index -= 1;
        pushback(ahead[index], cid);
    }
    if (kind == .literal) return false;
    lexer.lex_yytext[0] = '\'';
    lexer.lex_yytext[1] = 0;
    return true;
}

const ZibraTick = enum { lone, literal, quoted_tick };

/// Reads what follows a tick into `ahead`: a literal is an escape, or one
/// UTF-8 code point and a closing tick. End of input is not stored.
fn zibra_tick_kind(cid: c_int, ahead: *[5]c_int, taken: *usize) ZibraTick {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    const first = zibra_tick_next(cid, ahead, taken) orelse return .lone;
    if (first == '\\') return .literal;
    const lead: u8 = @truncate(@as(c_uint, @bitCast(first)));
    var width: usize = 1;
    if (lead >= 0xc0) width = 2;
    if (lead >= 0xe0) width = 3;
    if (lead >= 0xf0) width = 4;
    for (1..width) |_| {
        const next = zibra_tick_next(cid, ahead, taken) orelse return .lone;
        const byte: u8 = @truncate(@as(c_uint, @bitCast(next)));
        if (byte & 0xc0 != 0x80) return .lone;
    }
    const closer = zibra_tick_next(cid, ahead, taken) orelse return .lone;
    if (closer != '\'') return .lone;
    return if (first == '\'') .quoted_tick else .literal;
}

/// One character for the tick lookahead; null at end of input or a newline.
fn zibra_tick_next(cid: c_int, ahead: *[5]c_int, taken: *usize) ?c_int {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    @import("std").debug.assert(taken.* < ahead.len);
    const n = nextchar(cid);
    if (n == -1) return null;
    ahead[taken.*] = n;
    taken.* += 1;
    if (n == '\n') return null;
    return n;
}

/// Token type after `char_or_str`: a lone tick is an operator.
fn zibra_quote_type(n: c_int, cid: c_int) [*c]u8 {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    if (n == '"') return @as([*c]u8, @constCast("str"));
    const text = &pre[@as(usize, @intCast(cid))].lex_yytext;
    if (zibra_lex_ticks != 0 and text[0] == '\'' and text[1] == 0)
        return @as([*c]u8, @constCast("oper"));
    return @as([*c]u8, @constCast("chr"));
}
