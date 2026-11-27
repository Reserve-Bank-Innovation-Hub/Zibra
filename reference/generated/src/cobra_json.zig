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
    pub const cleaned_up = __root.cleaned_up;
    pub const show_line = __root.show_line;
    pub const up = __root.cleaned_up;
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
// intermediate/src/cobra_json.c:1:1: warning: struct demoted to opaque type - has bitfield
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
    pub const check_bvar = __root.check_bvar;
    pub const clear_bounds = __root.clear_bounds;
    pub const cobra_export = __root.cobra_export;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const bvar = __root.check_bvar;
    pub const bounds = __root.clear_bounds;
    pub const @"export" = __root.cobra_export;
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
pub extern fn json_convert([*c]const u8) c_int;
pub extern fn add_pattern([*c]const u8, [*c]const u8, [*c]Prim, [*c]Prim, c_int) void;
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
pub extern var t_id: [*c]pthread_t;
pub extern var C_BASE: [*c]u8;
pub extern var Ctok: c_int;
pub extern var all_headers: c_int;
pub extern var gui: c_int;
pub extern var html: c_int;
pub extern var no_cpp_sticks: c_int;
pub extern var parse_macros: c_int;
pub extern var preserve: c_int;
pub extern var python: c_int;
pub extern var scrub: c_int;
pub extern var stream_lim: c_int;
pub extern var stream_margin: c_int;
pub extern fn findfile([*c]const u8) [*c]Files;
pub extern fn add_file([*c]u8, c_int, c_int) c_int;
pub extern fn c_lex(c_int) c_int;
pub extern fn check_run() c_int;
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
pub extern fn lock_other(c_int) void;
pub extern fn memusage() void;
pub extern fn post_process(c_int) void;
pub extern fn prep_pre() void;
pub extern fn prune_if_zero() void;
pub extern fn recycle_token([*c]Prim, [*c]Prim) void;
pub extern fn remember([*c]const u8, c_int, c_int) void;
pub extern fn set_ranges([*c]Prim, [*c]Prim, c_int) void;
pub extern fn strip_comments_and_renumber(c_int) void;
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
pub extern var eol: c_int;
pub extern var read_stdin: c_int;
pub extern fn seenbefore([*c]const u8, c_int) [*c]Files;
pub extern fn do_typedefs(c_int) void;
pub extern fn line(c_int) void;
pub extern fn par_scan() void;
pub extern fn process_line([*c]u8, c_int) void;
pub extern fn rem_file([*c]u8, c_int) void;
pub extern fn clr_files() void;
pub extern fn get_file(c_int) [*c]u8;
pub extern fn strip_directives([*c]u8, c_int) [*c]u8;
pub extern fn get_preproc(c_int) [*c]u8;
pub extern fn set_preproc([*c]u8, c_int) void;
pub const uint = c_uint;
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
pub extern fn regexec(noalias [*c]const
regex_t, noalias [*c]const u8, usize,
noalias [*c]regmatch_t, c_int) c_int;
pub extern fn regfree([*c]regex_t) void;
pub extern fn regerror(c_int, noalias [*c]const regex_t, noalias [*c]u8, usize) usize;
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
pub extern var thrl: [*c]ThreadLocal_te;
pub extern var track_fd: [*c]FILE;
pub extern var yytext: [*c]u8;
pub extern var across_file_match: c_int;
pub extern var case_insensitive: c_int;
pub extern var has_suppress_tags: c_int;
pub extern var lcount: c_int;
pub extern var tcount: c_int;
pub extern var tgrep: c_int;
pub export var json_format: c_int = 0;
pub export var json_plus: c_int = 0;
pub export var nr_json: c_int = 0;
pub export var p_matched: c_int = 0;
pub export var stream: c_int = 0;
pub export var bvars: [1024]u8 = @import("std").mem.zeroes([1024]u8);
pub export var json_msg: [1024]u8 = @import("std").mem.zeroes([1024]u8);
pub export var glob_te: [*c]u8 = @as([*c]u8, @constCast(""));
pub export var scrub_caption: [*c]u8 = @as([*c]u8, @constCast(""));
pub export var cobra_texpr: [*c]u8 = null;
pub export var matches: [*c]Match = null;
pub export var old_matches: [*c]Match = null;
pub export var namedset: [*c]Named = null;
pub var free_bound: [*c]Bound = null;
pub fn cleaned_up(arg_fd: [*c]FILE, arg_tp: [*c]const u8) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var tp = arg_tp;
    _ = &tp;
    var p: [*c]const u8 = tp;
    _ = &p;
    while ((p != null) and (@as(c_int, p.*) != @as(c_int, '\x00'))) {
        blk: {
            switch (@as(c_int, p.*)) {
                @as(c_int, '\\') => {
                    _ = fprintf(fd, " ");
                    break :blk;
                },
                @as(c_int, '"'), @as(c_int, '\'') => {
                    _ = fprintf(fd, "\\");
                    _ = fprintf(fd, "%c", p.*);
                    break :blk;
                },
                else => {
                    _ = fprintf(fd, "%c", p.*);
                    break :blk;
                },
            }
        }
        p += 1;
    }
}
pub fn check_bvar(arg_c: [*c]Prim) callconv(.c) void {
    var c = arg_c;
    _ = &c;
    var buf: [512]u8 = undefined;
    _ = &buf;
    if (((c.*.mark & (@as(c_int,
    4) | @as(c_int, 16))) == @as(c_int,
    0)) or ((strlen(c.*.txt) +% @as(usize,
    16)) >= (@sizeOf(@TypeOf(buf)) -%
    @as(c_ulong, 1)))) {
        return;
    }
    if ((c.*.mark & @as(c_int, 4)) != 0) {
        _ = sprintf(@ptrCast(@alignCast(&buf)), "->%d", c.*.lnr);
    } else {
        _ = snprintf(@ptrCast(@alignCast(&buf)), @sizeOf(@TypeOf(buf)), "%s %d", c.*.txt, c.*.lnr);
    }
    if (strstr(@ptrCast(@alignCast(&bvars)), @ptrCast(@alignCast(&buf))) != null) {
        return;
    }
    if (((strlen(c.*.txt) +% strlen(@ptrCast(@alignCast(&bvars))))
    +% @as(usize, 3)) < @sizeOf(@TypeOf(bvars)))
    {
        if ((@as(c_int, bvars[@as(c_int,
        0)]) != @as(c_int, '\x00')) and ((c.*.mark
        & @as(c_int, 16)) != 0)) {
            _ = strcat(@ptrCast(@alignCast(&bvars)), ", ");
        }
        _ = strcat(@ptrCast(@alignCast(&bvars)), @ptrCast(@alignCast(&buf)));
    }
}
pub export fn put_bound(arg_n: [*c]Bound) void {
    var n = arg_n;
    _ = &n;
    n.*.bdef = null;
    n.*.ref = null;
    n.*.aref = null;
    n.*.nxt = free_bound;
    free_bound = n;
}
pub export fn clear_bounds(arg_b: [*c]Prim) void {
    var b = arg_b;
    _ = &b;
    if (b != null) {
        clear_bounds(b.*.bound);
        b.*.bound = null;
    }
}
pub export fn findset(arg_s: [*c]const u8, arg_complain: c_int) [*c]Named {
    var s = arg_s;
    _ = &s;
    var complain = arg_complain;
    _ = &complain;
    var x: [*c]Named = undefined;
    _ = &x;
    var p: [*c]u8 = undefined;
    _ = &p;
    var n: c_int = 0;
    _ = &n;
    if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strchr(s, ':');
        p = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        p.* = '\x00';
    }
    {
        x = namedset;
        while (x != null) : (x = x.*.nxt) {
            n += 1;
            if ((strcmp(x.*.nm, s) == @as(c_int, 0)) and (strlen(x.*.nm) == strlen(s))) {
                return x;
            }
        }
    }
    if ((((complain != 0) and !(json_format != 0)) and !(no_display != 0)) and !(no_match != 0)) {
        _ = fprintf(stderr, "named set '%s' not found\n", s);
        _ = fprintf(stderr, "there are %d stored sets: ", n);
        {
            x = namedset;
            while (x != null) : (x = x.*.nxt) {
                _ = fprintf(stderr, "'%s', ", x.*.nm);
            }
        }
        _ = fprintf(stderr, "\n");
    }
    return null;
}
pub export fn setexists(arg_s: [*c]const u8) c_int {
    var s = arg_s;
    _ = &s;
    var x: [*c]Named = undefined;
    _ = &x;
    {
        x = namedset;
        while (x != null) : (x = x.*.nxt) {
            if (strcmp(x.*.nm, s) == @as(c_int, 0)) {
                return if (@as(?*anyopaque,
        @ptrCast(@alignCast(x.*.m))) != @as(?*anyopaque,
        null)) @as(c_int, 1) else @as(c_int,
        0);
            }
        }
    }
    return 0;
}
pub export fn get_bound() [*c]Bound {
    var n: [*c]Bound = undefined;
    _ = &n;
    if (free_bound != null) {
        n = free_bound;
        free_bound = n.*.nxt;
    } else {
        n = @ptrCast(@alignCast(emalloc(@sizeOf(Bound), 106)));
    }
    return blk: { const __zibra_post = n;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub export fn new_named_set(arg_setname: [*c]const u8) void {
    var setname = arg_setname;
    _ = &setname;
    var q: [*c]Named = undefined;
    _ = &q;
    q = findset(setname, 0);
    if (q != null) {
        if (verbose != 0) {
            _ = fprintf(stderr, "warning: set name %s already exists\n", q.*.nm);
            _ = fprintf(stderr, "         the earlier set is now renamed _%s\n", q.*.nm);
        }
        q.*.nm = @ptrCast(@alignCast(emalloc(strlen(setname) +% @as(usize, 2), 100)));
        _ = sprintf(q.*.nm, "_%s", setname);
    }
    q = @ptrCast(@alignCast(emalloc(@sizeOf(Named), 100)));
    q.*.nm = @ptrCast(@alignCast(emalloc(strlen(setname) +% @as(usize, 1), 100)));
    _ = strcpy(q.*.nm, setname);
    q.*.m = matches;
    q.*.nxt = namedset;
    namedset = q;
}
pub export fn del_pattern(arg_s:
[*c]const u8, arg_from: [*c]Prim,
arg_upto: [*c]Prim, arg_cid: c_int)
void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var s = arg_s;
    _ = &s;
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var x: [*c]Named = undefined;
    _ = &x;
    var m: [*c]Match = undefined;
    _ = &m;
    var om: [*c]Match = undefined;
    _ = &om;
    do_lock(cid, 4);
    x = findset(s, 0);
    if (!(x != null)) {
        if (verbose != 0) {
            _ = fprintf(stderr, "warning: del_pattern: no such set '%s'\n", s);
        }
        do_unlock(cid, 4);
        return;
    }
    om = null;
    {
        m = x.*.m;
        while (m != null) : ({
            om = m;
            m = m.*.nxt;
        }) {
            if ((m.*.from == from) and (m.*.upto == upto)) {
                if (om != null) {
                    om.*.nxt = m.*.nxt;
                } else {
                    x.*.m = m.*.nxt;
                }
                x.*.cloned = null;
                break;
            }
        }
    }
    if (!(m != null) and (verbose != 0)) {
        _ = fprintf(stderr, "warning: del_pattern: pattern not found in set %s\n", s);
    }
    do_unlock(cid, 4);
}
pub fn cobra_export(arg_from: [*c]const Prim, arg_upto: [*c]const Prim) callconv(.c) void {
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var n: c_int = 0;
    _ = &n;
    var m: c_int = 0;
    _ = &m;
    var q: [*c]Prim = @ptrCast(@alignCast(@constCast(from)));
    _ = &q;
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    if (!(q != null)) {
        return;
    }
    while ((q != null) and (q.*.lnr == from.*.lnr)) {
        n += 1;
        q = q.*.prv;
    }
    if ((upto != null) and (upto.*.seq > from.*.seq)) {
        q = @ptrCast(@alignCast(@constCast(from)));
        while ((q != null) and (q.*.seq < upto.*.seq)) {
            m += 1;
            q = q.*.nxt;
        }
    }
    _ = fprintf(fd, "    \"cobra\"\t:\t\"%d %d %d\"\n", no_cpp, n, m);
}
pub fn json_add(arg_tp: [*c]const
u8, arg_msg: [*c]const u8, arg_fnm:
[*c]const u8, lnr: c_int, arg_pos:
c_int, arg_len: c_int, arg_ix: c_int)
callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var tp = arg_tp;
    _ = &tp;
    var msg = arg_msg;
    _ = &msg;
    var fnm = arg_fnm;
    _ = &fnm;
    _ = &lnr;
    var pos = arg_pos;
    _ = &pos;
    var len = arg_len;
    _ = &len;
    var ix = arg_ix;
    _ = &ix;
    var f: [*c]Files = undefined;
    _ = &f;
    var p: [*c]Prim = undefined;
    _ = &p;
    var q: [*c]Prim = undefined;
    _ = &q;
    var cnt: c_int = 0;
    _ = &cnt;
    const static_local_lastname = struct {
        var lastname: [516]u8 = @import("std").mem.zeroes([516]u8);
    };
    _ = &static_local_lastname;
    f = findfile(fnm);
    if (!(f != null)) {
        if (strcmp(@ptrCast(@alignCast(&static_local_lastname.lastname)), fnm) != @as(c_int, 0)) {
            _ = fprintf(stderr, "warning: cannot find '%s'\n", fnm);
        }
        _ =
        strncpy(@ptrCast(@alignCast(&static_local_lastname.lastname)),
        fnm, @sizeOf(@TypeOf(static_local_lastname.lastname))
        -% @as(c_ulong, 1));
        return 0;
    }
    p = f.*.first_token;
    while ((p != null) and (p != f.*.last_token)) {
        if (p.*.lnr == lnr) {
            while ((p != null) and (pos > @as(c_int, 1))) {
                p = p.*.nxt;
                pos -= 1;
            }
            if (!(p != null)) {
                break;
            }
            p.*.mark += 1;
            cnt += 1;
            q = p;
            while ((q != null) and (len > @as(c_int, 0))) {
                q = q.*.nxt;
                q.*.mark += 1;
                cnt += 1;
                len -= 1;
            }
            if ((tp != null) and (strlen(tp) > @as(usize, 0))) {
                add_pattern(tp, msg, p, q, ix);
            }
            break;
        }
        p = p.*.nxt;
    }
    return cnt;
}
pub fn json_add2(arg_tp: [*c]const
u8, arg_msg: [*c]const u8, arg_fnm:
[*c]const u8, lnr: c_int, arg_ix:
c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var tp = arg_tp;
    _ = &tp;
    var msg = arg_msg;
    _ = &msg;
    var fnm = arg_fnm;
    _ = &fnm;
    _ = &lnr;
    var ix = arg_ix;
    _ = &ix;
    var f: [*c]Files = undefined;
    _ = &f;
    var p: [*c]Prim = undefined;
    _ = &p;
    var cnt: c_int = 0;
    _ = &cnt;
    const static_local_lastname = struct {
        var lastname: [516]u8 = @import("std").mem.zeroes([516]u8);
    };
    _ = &static_local_lastname;
    f = findfile(fnm);
    if (!(f != null)) {
        if (strcmp(@ptrCast(@alignCast(&static_local_lastname.lastname)), fnm) != @as(c_int, 0)) {
            _ = fprintf(stderr, "warning: cannot find '%s'\n", fnm);
        }
        _ =
        strncpy(@ptrCast(@alignCast(&static_local_lastname.lastname)),
        fnm, @sizeOf(@TypeOf(static_local_lastname.lastname))
        -% @as(c_ulong, 1));
        return 0;
    }
    p = f.*.first_token;
    while ((p != null) and (p != f.*.last_token)) {
        if (p.*.lnr == lnr) {
            while ((p != null) and (p.*.lnr == lnr)) {
                if ((tp != null) and (strlen(tp) > @as(usize, 0))) {
                    add_pattern(tp, msg, p, p, ix);
                }
                p.*.mark += 1;
                p = p.*.nxt;
                cnt += 1;
            }
            break;
        }
        p = p.*.nxt;
    }
    return cnt;
}
pub export fn json_import(arg_f: [*c]const u8, arg_ix: c_int) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
var __zibra_v5313_f: @TypeOf(arg_f) = undefined;
var __zibra_v5319_ix: @TypeOf(arg_ix) = undefined;
const __zibra_v5325_static_local___func__ = struct {
        const __func__: [11:0]u8 = "json_import".*;
    };
var __zibra_v5340_fd: [*c]FILE = undefined;
var __zibra_v5348_q: [*c]u8 = undefined;
var __zibra_v5357_buf: [1024]u8 = undefined;
var __zibra_v5366_fnm: [512]u8 = undefined;
var __zibra_v5375_Type: [512]u8 = undefined;
var __zibra_v5384_Msg: [512]u8 = undefined;
var __zibra_v5393_Src: [512]u8 = undefined;
var __zibra_v5400_a: c_int = undefined;
var __zibra_v5407_b: c_int = undefined;
var __zibra_v5414_c: c_int = undefined;
var __zibra_v5421_lnr: c_int = undefined;
var __zibra_v5431_once: c_int = undefined;
var __zibra_v5438_cnt: c_int = undefined;
var __zibra_v5445_ntp: c_int = undefined;
var __zibra_v5452_nln: c_int = undefined;
var __zibra_v5459_nfl: c_int = undefined;
var __zibra_v5466_ncb: c_int = undefined;
var __zibra_v5473_phase: c_int = undefined;
var __zibra_v6164_r: [*c]u8 = undefined;
var __zibra_v6024_r: [*c]u8 = undefined;
var __zibra_v5884_r: [*c]u8 = undefined;
var __zibra_v5659_r: [*c]u8 = undefined;
var __zibra_pc: usize = 140;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
_ = printf("imported %d records, marked %d tokens\n", __zibra_v5445_ntp, __zibra_v5438_cnt);
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
__zibra_pc = if (!(no_display != 0) and !(no_match != 0)) 1 else 0; continue :__zibra_machine;
},
3 => {
_ = fprintf(stderr, "warning: no usable records found (file, line, or cobra fields missing)\n");
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (verbose != 0) 3 else 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = 95; continue :__zibra_machine;

},
6 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = fopen(__zibra_v5313_f, "r");
                __zibra_v5340_fd = tmp;
                break :blk tmp;
            }))) != @as(?*anyopaque, null)) 5 else 2; continue :__zibra_machine;
},
7 => {
_ = fprintf(stderr, "warning: not all records have type, file and line fields\n");
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc =
if ((__zibra_v5459_nfl != __zibra_v5452_nln)
or (__zibra_v5445_ntp != __zibra_v5459_nfl))
7 else 6; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if (((__zibra_v5445_ntp == @as(c_int,
0)) or (__zibra_v5459_nfl == @as(c_int,
0))) or (__zibra_v5452_nln == @as(c_int,
0))) 4 else 8; continue :__zibra_machine;
},
10 => {
__zibra_v5473_phase = 1;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc =
if ((__zibra_v5473_phase == @as(c_int,
0)) and (__zibra_v5466_ncb == @as(c_int,
0))) 10 else 2; continue :__zibra_machine;
},
12 => {
_ = fclose(__zibra_v5340_fd);
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
_ = json_add2(@ptrCast(@alignCast(&__zibra_v5375_Type)),
@ptrCast(@alignCast(&__zibra_v5384_Msg)),
@ptrCast(@alignCast(&__zibra_v5366_fnm)),
__zibra_v5421_lnr, __zibra_v5319_ix);
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if ((((__zibra_v5473_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v5375_Type)))
> @as(usize, 0))) and (strlen(@ptrCast(@alignCast(&__zibra_v5366_fnm)))
> @as(usize, 0))) and (__zibra_v5421_lnr
>= @as(c_int, 0))) 13 else 12; continue
:__zibra_machine;
},
15 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(fgets(@ptrCast(@alignCast(&__zibra_v5357_buf)),
@bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(__zibra_v5357_buf))))),
__zibra_v5340_fd)))) != @as(?*anyopaque,
null)) 92 else 14; continue :__zibra_machine;
},
16 => {
__zibra_v5421_lnr = -@as(c_int, 1);
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v5366_fnm)), "");
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
_ = fprintf(stderr, "warning: which can affect location accuray\n");
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
_ = fprintf(stderr, "warning: but '%s' was written with%s " ++
"preprocessing\n", __zibra_v5313_f,
if (__zibra_v5400_a != 0) @as([*c]u8,
@constCast("out")) else @as([*c]u8,
@constCast("")));
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
_ = fprintf(stderr, "warning: preprocessing is %sabled\n",
if (no_cpp != 0) @as([*c]u8, @constCast("dis"))
else @as([*c]u8, @constCast("en")));
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_pc = if ((no_cpp != __zibra_v5400_a) and !((blk: {
                    const ref = &__zibra_v5431_once;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }) != 0)) 20 else 17; continue :__zibra_machine;
},
22 => {
__zibra_v5466_ncb += 1;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v5438_cnt += json_add(@ptrCast(@alignCast(&__zibra_v5375_Type)),
@ptrCast(@alignCast(&__zibra_v5384_Msg)),
@ptrCast(@alignCast(&__zibra_v5366_fnm)),
__zibra_v5421_lnr, __zibra_v5407_b,
__zibra_v5414_c, __zibra_v5319_ix);
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc =
if (((((__zibra_v5348_q != null)
and (strlen(@ptrCast(@alignCast(&__zibra_v5375_Type)))
> @as(usize, 0))) and (strlen(@ptrCast(@alignCast(&__zibra_v5366_fnm)))
> @as(usize, 0))) and (__zibra_v5421_lnr
>= @as(c_int, 0))) and (sscanf(__zibra_v5348_q,
"\"%d %d %d\"", &__zibra_v5400_a,
&__zibra_v5407_b, &__zibra_v5414_c)
== @as(c_int, 3))) 23 else 15; continue
:__zibra_machine;
},
25 => {
__zibra_v5348_q = strchr(__zibra_v5348_q, '"');
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v5348_q += strlen("\"cobra\"");
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_pc =
if ((__zibra_v5473_phase == @as(c_int,
0)) and (@as(?*anyopaque, @ptrCast(@alignCast(blk:
{
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v5357_buf)), "\"cobra\"");
            __zibra_v5348_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null))) 26 else 15; continue :__zibra_machine;
},
28 => {
__zibra_v5421_lnr = -@as(c_int, 1);
__zibra_pc = 15; continue :__zibra_machine;
},
29 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v5366_fnm)), "");
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v5438_cnt += json_add2(@ptrCast(@alignCast(&__zibra_v5375_Type)),
@ptrCast(@alignCast(&__zibra_v5384_Msg)),
@ptrCast(@alignCast(&__zibra_v5366_fnm)),
__zibra_v5421_lnr, __zibra_v5319_ix);
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_pc =
if (((__zibra_v5473_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v5375_Type)))
> @as(usize, 0))) and (strlen(@ptrCast(@alignCast(&__zibra_v5366_fnm)))
> @as(usize, 0))) 30 else 15; continue
:__zibra_machine;
},
32 => {
__zibra_v5452_nln += 1;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_v5421_lnr = atoi(__zibra_v5348_q);
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_pc =
if ((if (false) isdigit(__zibra_v5348_q.*)
else @intFromBool((@as(c_uint, @bitCast(@as(c_int,
@as(c_int, __zibra_v5348_q.*))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0) 33 else 15; continue
:__zibra_machine;
},
35 => {
__zibra_pc =
if ((@as(c_int, __zibra_v5348_q.*)
!= @as(c_int, '\x00')) and !((if
(false) isdigit(__zibra_v5348_q.*)
else @intFromBool((@as(c_uint, @bitCast(@as(c_int,
@as(c_int, __zibra_v5348_q.*))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0)) 36 else 34; continue
:__zibra_machine;
},
36 => {
__zibra_v5348_q += 1;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v5348_q += strlen("\"line\"");
__zibra_pc = 35; continue :__zibra_machine;
},
38 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v5357_buf)), "\"line\"");
            __zibra_v5348_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 37 else 27; continue :__zibra_machine;
},
39 => {
__zibra_v5421_lnr = -@as(c_int, 1);
__zibra_pc = 15; continue :__zibra_machine;
},
40 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v5366_fnm)), "");
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v5438_cnt += json_add2(@ptrCast(@alignCast(&__zibra_v5375_Type)),
@ptrCast(@alignCast(&__zibra_v5384_Msg)),
@ptrCast(@alignCast(&__zibra_v5366_fnm)),
__zibra_v5421_lnr, __zibra_v5319_ix);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_pc =
if (((__zibra_v5473_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v5375_Type)))
> @as(usize, 0))) and (__zibra_v5421_lnr
>= @as(c_int, 0))) 41 else 15; continue
:__zibra_machine;
},
43 => {
__zibra_v5459_nfl += 1;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
_ = strncpy(@ptrCast(@alignCast(&__zibra_v5366_fnm)),
__zibra_v5348_q + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))), @sizeOf(@TypeOf(__zibra_v5366_fnm))
-% @as(c_ulong, 1));
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_v6164_r.* = '\x00';
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc =
if ((@as(c_int, __zibra_v6164_r.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v6164_r.*) != @as(c_int,
'"'))) 47 else 45; continue :__zibra_machine;
},
47 => {
__zibra_v6164_r += 1;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
_ = &__zibra_v6164_r;
__zibra_pc = 46; continue :__zibra_machine;
},
49 => {
__zibra_v6164_r = __zibra_v5348_q + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_pc =
if (@as(c_int, __zibra_v5348_q.*)
== @as(c_int, '"')) 49 else 15; continue
:__zibra_machine;
},
51 => {
__zibra_pc =
if ((@as(c_int, __zibra_v5348_q.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v5348_q.*) != @as(c_int,
'"'))) 52 else 50; continue :__zibra_machine;
},
52 => {
__zibra_v5348_q += 1;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v5348_q += strlen("\"file\"");
__zibra_pc = 51; continue :__zibra_machine;
},
54 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v5357_buf)), "\"file\"");
            __zibra_v5348_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 53 else 38; continue :__zibra_machine;
},
55 => {
_ = strncpy(@ptrCast(@alignCast(&__zibra_v5393_Src)),
__zibra_v5348_q + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))), @sizeOf(@TypeOf(__zibra_v5393_Src))
-% @as(c_ulong, 1));
__zibra_pc = 15; continue :__zibra_machine;
},
56 => {
__zibra_v6024_r.* = '\x00';
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_pc =
if ((@as(c_int, __zibra_v6024_r.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v6024_r.*) != @as(c_int,
'"'))) 58 else 56; continue :__zibra_machine;
},
58 => {
__zibra_v6024_r += 1;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
_ = &__zibra_v6024_r;
__zibra_pc = 57; continue :__zibra_machine;
},
60 => {
__zibra_v6024_r = __zibra_v5348_q + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_pc =
if (@as(c_int, __zibra_v5348_q.*)
== @as(c_int, '"')) 60 else 15; continue
:__zibra_machine;
},
62 => {
__zibra_pc =
if ((@as(c_int, __zibra_v5348_q.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v5348_q.*) != @as(c_int,
'"'))) 63 else 61; continue :__zibra_machine;
},
63 => {
__zibra_v5348_q += 1;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_v5348_q += strlen("\"source\"");
__zibra_pc = 62; continue :__zibra_machine;
},
65 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v5357_buf)), "\"source\"");
            __zibra_v5348_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 64 else 54; continue :__zibra_machine;
},
66 => {
_ = strncpy(@ptrCast(@alignCast(&__zibra_v5384_Msg)),
__zibra_v5348_q + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))), @sizeOf(@TypeOf(__zibra_v5384_Msg))
-% @as(c_ulong, 1));
__zibra_pc = 15; continue :__zibra_machine;
},
67 => {
__zibra_v5884_r.* = '\x00';
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc =
if ((@as(c_int, __zibra_v5884_r.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v5884_r.*) != @as(c_int,
'"'))) 69 else 67; continue :__zibra_machine;
},
69 => {
__zibra_v5884_r += 1;
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
_ = &__zibra_v5884_r;
__zibra_pc = 68; continue :__zibra_machine;
},
71 => {
__zibra_v5884_r = __zibra_v5348_q + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_pc =
if (@as(c_int, __zibra_v5348_q.*)
== @as(c_int, '"')) 71 else 15; continue
:__zibra_machine;
},
73 => {
__zibra_pc =
if ((@as(c_int, __zibra_v5348_q.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v5348_q.*) != @as(c_int,
'"'))) 74 else 72; continue :__zibra_machine;
},
74 => {
__zibra_v5348_q += 1;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v5348_q += strlen("\"message\"");
__zibra_pc = 73; continue :__zibra_machine;
},
76 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v5357_buf)), "\"message\"");
            __zibra_v5348_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 75 else 65; continue :__zibra_machine;
},
77 => {
__zibra_v5421_lnr = -@as(c_int, 1);
__zibra_pc = 15; continue :__zibra_machine;
},
78 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v5375_Type)), "");
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v5438_cnt += json_add2(@ptrCast(@alignCast(&__zibra_v5375_Type)),
@ptrCast(@alignCast(&__zibra_v5384_Msg)),
@ptrCast(@alignCast(&__zibra_v5366_fnm)),
__zibra_v5421_lnr, __zibra_v5319_ix);
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_pc =
if (((__zibra_v5473_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v5366_fnm)))
> @as(usize, 0))) and (__zibra_v5421_lnr
>= @as(c_int, 0))) 79 else 15; continue
:__zibra_machine;
},
81 => {
__zibra_v5445_ntp += 1;
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
_ = strncpy(@ptrCast(@alignCast(&__zibra_v5375_Type)),
__zibra_v5348_q + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))), @sizeOf(@TypeOf(__zibra_v5375_Type))
-% @as(c_ulong, 1));
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v5659_r.* = '\x00';
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_pc =
if ((((@as(c_int, __zibra_v5659_r.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v5659_r.*) != @as(c_int,
'"'))) and (@as(c_int, __zibra_v5659_r.*)
!= @as(c_int, '\n'))) and !(__isspace(__zibra_v5659_r.*)
!= 0)) 85 else 83; continue :__zibra_machine;
},
85 => {
__zibra_v5659_r += 1;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
_ = &__zibra_v5659_r;
__zibra_pc = 84; continue :__zibra_machine;
},
87 => {
__zibra_v5659_r = __zibra_v5348_q + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
__zibra_pc =
if (@as(c_int, __zibra_v5348_q.*)
== @as(c_int, '"')) 87 else 15; continue
:__zibra_machine;
},
89 => {
__zibra_pc =
if ((@as(c_int, __zibra_v5348_q.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v5348_q.*) != @as(c_int,
'"'))) 90 else 88; continue :__zibra_machine;
},
90 => {
__zibra_v5348_q += 1;
__zibra_pc = 89; continue :__zibra_machine;
},
91 => {
__zibra_v5348_q += strlen("\"type\"");
__zibra_pc = 89; continue :__zibra_machine;
},
92 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v5357_buf)), "\"type\"");
            __zibra_v5348_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 91 else 76; continue :__zibra_machine;
},
93 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v5384_Msg)), "");
__zibra_pc = 15; continue :__zibra_machine;
},
94 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v5375_Type)), "");
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v5366_fnm)), "");
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
return;
},
97 => {
_ = fprintf(stderr, "cobra: cannot find file '%s'\n", __zibra_v5313_f);
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(__zibra_v5313_f, "r");
        __zibra_v5340_fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) 97 else 95; continue :__zibra_machine;
},
99 => {
_ = (__zibra_v5319_ix == @as(c_int, 0)) or ((blk: {
        __assert_fail("ix == 0",
        "reference/upstream/src/cobra_json.c",
        336, @ptrCast(@alignCast(&__zibra_v5325_static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
_ = &__zibra_v5473_phase;
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_v5473_phase = 0;
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
_ = &__zibra_v5466_ncb;
__zibra_pc = 101; continue :__zibra_machine;
},
103 => {
__zibra_v5466_ncb = 0;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
_ = &__zibra_v5459_nfl;
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v5459_nfl = 0;
__zibra_pc = 104; continue :__zibra_machine;
},
106 => {
_ = &__zibra_v5452_nln;
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v5452_nln = 0;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
_ = &__zibra_v5445_ntp;
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
__zibra_v5445_ntp = 0;
__zibra_pc = 108; continue :__zibra_machine;
},
110 => {
_ = &__zibra_v5438_cnt;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_v5438_cnt = 0;
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
_ = &__zibra_v5431_once;
__zibra_pc = 111; continue :__zibra_machine;
},
113 => {
__zibra_v5431_once = 0;
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
_ = &__zibra_v5421_lnr;
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
__zibra_v5421_lnr = -@as(c_int, 1);
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
_ = &__zibra_v5414_c;
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_v5414_c = undefined;
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
_ = &__zibra_v5407_b;
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
__zibra_v5407_b = undefined;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
_ = &__zibra_v5400_a;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
__zibra_v5400_a = undefined;
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
_ = &__zibra_v5393_Src;
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
__zibra_v5393_Src = undefined;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
_ = &__zibra_v5384_Msg;
__zibra_pc = 123; continue :__zibra_machine;
},
125 => {
__zibra_v5384_Msg = undefined;
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
_ = &__zibra_v5375_Type;
__zibra_pc = 125; continue :__zibra_machine;
},
127 => {
__zibra_v5375_Type = undefined;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
_ = &__zibra_v5366_fnm;
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_v5366_fnm = undefined;
__zibra_pc = 128; continue :__zibra_machine;
},
130 => {
_ = &__zibra_v5357_buf;
__zibra_pc = 129; continue :__zibra_machine;
},
131 => {
__zibra_v5357_buf = undefined;
__zibra_pc = 130; continue :__zibra_machine;
},
132 => {
_ = &__zibra_v5348_q;
__zibra_pc = 131; continue :__zibra_machine;
},
133 => {
__zibra_v5348_q = undefined;
__zibra_pc = 132; continue :__zibra_machine;
},
134 => {
_ = &__zibra_v5340_fd;
__zibra_pc = 133; continue :__zibra_machine;
},
135 => {
__zibra_v5340_fd = undefined;
__zibra_pc = 134; continue :__zibra_machine;
},
136 => {
_ = &__zibra_v5325_static_local___func__;
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
_ = &__zibra_v5319_ix;
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_v5319_ix = arg_ix;
__zibra_pc = 137; continue :__zibra_machine;
},
139 => {
_ = &__zibra_v5313_f;
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_v5313_f = arg_f;
__zibra_pc = 139; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn json_match(arg_setname:
[*c]const u8, arg_te: [*c]const u8,
arg_msg: [*c]const u8, arg_from:
[*c]const Prim, arg_upto: [*c]const
Prim, arg_first: c_int) void {
    var setname = arg_setname;
    _ = &setname;
    var te = arg_te;
    _ = &te;
    var msg = arg_msg;
    _ = &msg;
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var first = arg_first;
    _ = &first;
    var f: [*c]const u8 = if (from != null) from.*.fnm else @as([*c]u8, @constCast(""));
    _ = &f;
    const ln: c_int = if (from != null) from.*.lnr else @as(c_int, 0);
    _ = &ln;
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    if (!(te != null) or !(msg != null)) {
        return;
    }
    if (!(first != 0)) {
        _ = fprintf(fd, ",\n");
    }
    _ = fprintf(fd, "  { \"type\"\t:\t\"");
    if ((setname != null) and (strlen(setname) > @as(usize, 0))) {
        cleaned_up(fd, setname);
        _ = fprintf(fd, "\",\n");
        _ = fprintf(fd, "    \"message\"\t:\t\"");
        cleaned_up(fd, te);
    } else {
        cleaned_up(fd, te);
        _ = fprintf(fd, "\",\n");
        _ = fprintf(fd, "    \"message\"\t:\t\"");
        cleaned_up(fd, msg);
    }
    _ = fprintf(fd, "\",\n");
    if (json_plus != 0) {
        if (strlen(@ptrCast(@alignCast(&bvars))) > @as(usize, 0)) {
            _ = fprintf(fd, "    \"bindings\"\t:\t\"");
            cleaned_up(fd, @ptrCast(@alignCast(&bvars)));
            _ = fprintf(fd, "\",\n");
            _ = strcpy(@ptrCast(@alignCast(&bvars)), "");
        }
        _ = fprintf(fd, "    \"source\"\t:\t\"");
        show_line(fd, f, 0, ln, ln, -@as(c_int, 1));
        _ = fprintf(fd, "\",\n");
    }
    _ = fprintf(fd, "    \"file\"\t:\t\"%s\",\n", f);
    _ = fprintf(fd, "    \"line\"\t:\t%d,\n", ln);
    cobra_export(from, upto);
    _ = fprintf(fd, "  }\n");
}
pub export fn do_markups(arg_setname: [*c]const u8) c_int {
    var setname = arg_setname;
    _ = &setname;
    var m: [*c]Match = undefined;
    _ = &m;
    var b: [*c]Bound = undefined;
    _ = &b;
    var seq: c_int = 1;
    _ = &seq;
    var w: c_int = 0;
    _ = &w;
    var p: c_int = 0;
    _ = &p;
    {
        m = matches;
        while (m != null) : ({
            seq += 1;
            m = m.*.nxt;
        }) {
            p += 1;
            if (m.*.bind != null) {
                if ((verbose != 0) and ((blk: {
                    const ref = &w;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }) == @as(c_int, 0))) {
                    _ = printf("bound variables matched:\n");
                }
                {
                    b = m.*.bind;
                    while (b != null) : (b = b.*.nxt) {
                        w += 1;
                        {
                            if (b.*.ref != null) {
                                b.*.ref.*.mark |= 4;
                            } else {}
                        }
                        if (b.*.bdef != null) {
                            b.*.bdef.*.mark |= 16;
                        }
                        if (verbose != 0) {
                            _ =
        printf("\t%d:%d %s:%d: %s (line %d)\n",
        seq, w, if (b.*.ref != null) b.*.ref.*.fnm
        else @as([*c]u8, @constCast("")),
        if (b.*.ref != null) b.*.ref.*.lnr
        else @as(c_int, 0), if (b.*.ref !=
        null) b.*.ref.*.txt else @as([*c]u8,
        @constCast("")), if (b.*.bdef !=
        null) b.*.bdef.*.lnr else @as(c_int,
        0));
                        }
                        if (b.*.nxt == b) {
                            b.*.nxt = null;
                            _ = fprintf(stderr, "internal error: bound variables (%s)\n", setname);
                            break;
                        }
                    }
                }
            }
        }
    }
    if (gui != 0) {
        if (strlen(setname) == @as(usize, 0)) {
            _ = printf("%d matches\n", p);
        } else {
            _ = printf("%d matches stored in %s (json)\n", p, setname);
        }
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        if (strlen(setname) == @as(usize, 0)) {
            _ =
        printf("%d pattern%s matched\n",
        p, if (p != @as(c_int, 1)) @as([*c]u8,
        @constCast("s")) else @as([*c]u8,
        @constCast("")));
        }
        if (w > @as(c_int, 0)) {
            _ =
        printf("%d bound variable%s\n", w,
        if (w == @as(c_int, 1)) @as([*c]u8,
        @constCast("")) else @as([*c]u8,
        @constCast("s")));
        }
    }
    return p;
}
pub export fn json(arg_te: [*c]const u8) void {
    var te = arg_te;
    _ = &te;
    var sop: [*c]Prim = null;
    _ = &sop;
    var q: [*c]Prim = undefined;
    _ = &q;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var seen: c_int = 0;
    _ = &seen;
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    _ = memset(@ptrCast(@alignCast(@as(
    [*c]u8, @ptrCast(@alignCast(&bvars))))),
    0, @sizeOf(@TypeOf(bvars)));
    _ = fprintf(fd, "[\n");
    {
        mycur = prim;
        while (mycur != null) : (mycur = if (mycur != null) mycur.*.nxt else @as([*c]Prim, null)) {
            if (mycur.*.mark != 0) {
                seen |= 2;
            }
            if (!((mycur.*.mark & @as(c_int, 2)) != 0)) {
                continue;
            }
            if (sop != null) {
                _ = fprintf(fd, ",\n");
            }
            sop = mycur;
            q = mycur;
            if (q.*.bound != null) {
                if (strcmp(q.*.fnm, q.*.bound.*.fnm) == @as(c_int, 0)) {
                    _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "lines %d..%d", q.*.lnr, q.*.bound.*.lnr);
                } else {
                    _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "lines %s:%d..%s:%d", q.*.fnm, q.*.lnr,
        q.*.bound.*.fnm, q.*.bound.*.lnr);
                }
                while ((q != null) and (q.*.mark > @as(c_int, 0))) {
                    check_bvar(q);
                    q = q.*.nxt;
                }
            } else {
                while ((q != null) and (q.*.mark > @as(c_int, 0))) {
                    check_bvar(q);
                    if (q.*.nxt != null) {
                        q = q.*.nxt;
                    } else {
                        break;
                    }
                }
                if (strcmp(sop.*.fnm,
        if (q != null) q.*.fnm else @as([*c]u8,
        @constCast(""))) == @as(c_int, 0))
        {
                    _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "lines %d..%d", sop.*.lnr, if (q
        != null) q.*.lnr else @as(c_int,
        0));
                } else {
                    _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "lines %s:%d..%s:%d", sop.*.fnm,
        sop.*.lnr, if (q != null) q.*.fnm
        else @as([*c]u8, @constCast("")),
        if (q != null) q.*.lnr else @as(c_int,
        0));
                }
            }
            json_match("Patterns", te, @ptrCast(@alignCast(&json_msg)), sop, q, 1);
            seen |= 4;
        }
    }
    if (seen == @as(c_int, 2)) {
        {
            mycur = prim;
            while (mycur != null)
        : (mycur = if (mycur != null) mycur.*.nxt
        else @as([*c]Prim, null)) {
                if (!(mycur.*.mark != 0)) {
                    continue;
                }
                sop = mycur;
                while ((mycur != null) and (mycur.*.mark != 0)) {
                    if (mycur.*.nxt != null) {
                        mycur = mycur.*.nxt;
                    } else {
                        break;
                    }
                }
                _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "lines %d..%d", sop.*.lnr, if (mycur
        != null) mycur.*.lnr else @as(c_int,
        0));
                json_match("Marked", te, @ptrCast(@alignCast(&json_msg)), sop, mycur, 1);
            }
        }
    }
    _ = fprintf(fd, "\n]\n");
}
pub export var unnumbered: c_int = 0;
pub export fn show_line(arg_fdo:
[*c]FILE, arg_fnm: [*c]const u8,
arg_n: c_int, arg_from: c_int, arg_upto:
c_int, arg_tag: c_int) void {
var __zibra_v7974_fdo: @TypeOf(arg_fdo) = undefined;
var __zibra_v7980_fnm: @TypeOf(arg_fnm) = undefined;
var __zibra_v7986_n: @TypeOf(arg_n) = undefined;
var __zibra_v7992_from: @TypeOf(arg_from) = undefined;
var __zibra_v7998_upto: @TypeOf(arg_upto) = undefined;
var __zibra_v8004_tag: @TypeOf(arg_tag) = undefined;
var __zibra_v8012_fdi: [*c]FILE = undefined;
var __zibra_v8021_buf: [2048]u8 = undefined;
var __zibra_v8028_ln: c_int = undefined;
const __zibra_v8034_static_local_wcnt = struct {
        var wcnt: c_int = 1;
    };
var __zibra_v8377_q: [*c]u8 = undefined;
var __zibra_v8385_p: [*c]u8 = undefined;
var __zibra_pc: usize = 58;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
_ = fclose(__zibra_v8012_fdi);
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
__zibra_pc =
if ((fgets(@ptrCast(@alignCast(&__zibra_v8021_buf)),
@bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(__zibra_v8021_buf))))),
__zibra_v8012_fdi) != null) and ((blk:
{
        const ref = &__zibra_v8028_ln;
        ref.* += 1;
        break :blk ref.*;
    }) <= __zibra_v7998_upto)) 29 else 1; continue :__zibra_machine;
},
3 => {
_ = fprintf(__zibra_v7974_fdo, "%s", @as([*c]u8, @ptrCast(@alignCast(&__zibra_v8021_buf))));
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
_ = fprintf(__zibra_v7974_fdo, "%c%s:%05d:  ",
if ((__zibra_v8028_ln == __zibra_v8004_tag)
and (__zibra_v7998_upto > __zibra_v7992_from))
@as(c_int, '>') else @as(c_int, ' '),
__zibra_v7980_fnm, __zibra_v8028_ln);
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
_ = fprintf(__zibra_v7974_fdo, "%c%5d  ",
if ((__zibra_v8028_ln == __zibra_v8004_tag)
and (__zibra_v7998_upto > __zibra_v7992_from))
@as(c_int, '>') else @as(c_int, ' '),
__zibra_v8028_ln);
__zibra_pc = 3; continue :__zibra_machine;
},
6 => {
__zibra_pc = if (!(unnumbered != 0)) 5 else 3; continue :__zibra_machine;
},
7 => {
cleaned_up(__zibra_v7974_fdo, __zibra_v8385_p);
__zibra_pc = 2; continue :__zibra_machine;
},
8 => {
__zibra_v8377_q.* = '\x00';
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                    const tmp = strstr(__zibra_v8385_p, "//");
                    __zibra_v8377_q = tmp;
                    break :blk tmp;
                }))) != @as(?*anyopaque, null)) 8 else 7; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (((blk: {
                    const tmp = strchr(__zibra_v8385_p, '\n');
                    __zibra_v8377_q = tmp;
                    break :blk tmp;
                }) != null) or ((blk: {
                    const tmp = strchr(__zibra_v8385_p, '\r');
                    __zibra_v8377_q = tmp;
                    break :blk tmp;
                }) != null)) 11 else 9; continue :__zibra_machine;
},
11 => {
__zibra_v8377_q.* = '\x00';
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if ((@as(c_int, __zibra_v8385_p.*)
== @as(c_int, ' ')) or (@as(c_int,
__zibra_v8385_p.*) == @as(c_int,
'\t'))) 13 else 10; continue :__zibra_machine;
},
13 => {
__zibra_v8385_p += 1;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
_ = &__zibra_v8385_p;
__zibra_pc = 12; continue :__zibra_machine;
},
15 => {
__zibra_v8385_p = @ptrCast(@alignCast(&__zibra_v8021_buf));
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
_ = &__zibra_v8377_q;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v8377_q = undefined;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (__zibra_v8004_tag >= @as(c_int, 0)) 6 else 17; continue :__zibra_machine;
},
19 => {
__zibra_pc = if (gui != 0) 4 else 18; continue :__zibra_machine;
},
20 => {
_ = fprintf(__zibra_v7974_fdo, "%3d: ", __zibra_v7986_n);
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_pc =
if (((__zibra_v7986_n > @as(c_int,
0)) and !(cobra_texpr != null)) and
!(unnumbered != 0)) 20 else 19; continue
:__zibra_machine;
},
22 => {
__zibra_pc = 3; continue :__zibra_machine;

},
23 => {
_ = fprintf(__zibra_v7974_fdo, "%c",
if ((__zibra_v8028_ln == __zibra_v8004_tag)
and (__zibra_v7998_upto > __zibra_v7992_from))
@as(c_int, '>') else @as(c_int, ' '));
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
_ = fprintf(__zibra_v7974_fdo, "\t");
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
_ = fprintf(__zibra_v7974_fdo, "cobra%05d <Med> :%s:%d: ", blk: {
                        const ref = &__zibra_v8034_static_local_wcnt.wcnt;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }, __zibra_v7980_fnm, __zibra_v8028_ln);
__zibra_pc = 23; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (strlen(scrub_caption) > @as(usize, 0)) 24 else 25; continue :__zibra_machine;
},
27 => {
__zibra_pc =
if ((@as(c_int, __zibra_v8021_buf[@as(c_int,
0)]) == @as(c_int, '\n')) or (@as(c_int,
__zibra_v8021_buf[@as(c_int, 0)])
== @as(c_int, '\r'))) 2 else 26;
continue :__zibra_machine;
},
28 => {
__zibra_pc = if (scrub != 0) 27 else 21; continue :__zibra_machine;
},
29 => {
__zibra_pc = if (__zibra_v8028_ln >= __zibra_v7992_from) 28 else 2; continue :__zibra_machine;
},
30 => {
return;
},
31 => {
_ = fprintf(stderr, "show_line, cannot open '%s'\n", __zibra_v7980_fnm);
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc =
if ((verbose != 0) or (__zibra_v7986_n
< @as(c_int, 0))) 31 else 30; continue
:__zibra_machine;
},
33 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(__zibra_v7980_fnm, "r");
        __zibra_v8012_fdi = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) 32 else 2; continue :__zibra_machine;
},
34 => {
return;
},
35 => {
__zibra_pc = if (__zibra_v7998_upto == __zibra_v7992_from) 34 else 33; continue :__zibra_machine;
},
36 => {
_ = fprintf(__zibra_v7974_fdo, "cobra%05d <Med> :%s:%d: %s\n", blk: {
            const ref = &__zibra_v8034_static_local_wcnt.wcnt;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }, __zibra_v7980_fnm, __zibra_v8004_tag, scrub_caption);
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc =
if ((scrub != 0) and (strlen(scrub_caption)
> @as(usize, 0))) 36 else 33; continue
:__zibra_machine;
},
38 => {
return;
},
39 => {
__zibra_pc =
if ((tgrep != 0) and ((tcount !=
0) or (lcount != 0))) 38 else 37;
continue :__zibra_machine;
},
40 => {
_ = &__zibra_v8034_static_local_wcnt;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
_ = &__zibra_v8028_ln;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v8028_ln = 0;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
_ = &__zibra_v8021_buf;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_v8021_buf = undefined;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
_ = &__zibra_v8012_fdi;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v8012_fdi = undefined;
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
_ = &__zibra_v8004_tag;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v8004_tag = arg_tag;
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
_ = &__zibra_v7998_upto;
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_v7998_upto = arg_upto;
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
_ = &__zibra_v7992_from;
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_v7992_from = arg_from;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
_ = &__zibra_v7986_n;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_v7986_n = arg_n;
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
_ = &__zibra_v7980_fnm;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v7980_fnm = arg_fnm;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
_ = &__zibra_v7974_fdo;
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_v7974_fdo = arg_fdo;
__zibra_pc = 57; continue :__zibra_machine;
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
pub const re_pattern_buffer = struct_re_pattern_buffer;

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
