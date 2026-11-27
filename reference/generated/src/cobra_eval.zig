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
// intermediate/src/cobra_eval.c:1:1: warning: struct demoted to opaque type - has bitfield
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
const enum_unnamed_8 = c_int;
pub fn yydestruct(arg_yymsg: [*c]const
u8, arg_yykind: yysymbol_kind_t,
arg_yyvaluep: [*c]Lexptr) callconv(.c)
void {
    @import("std").debug.assert(arg_yykind >= 0);
    @import("std").debug.assert(arg_yykind <= 173);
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
var __zibra_v5238_yystate: yy_state_fast_t = undefined;
var __zibra_v5245_yyerrstatus: c_int = undefined;
var __zibra_v5252_yystacksize: c_long = undefined;
var __zibra_v5261_yyssa: [200]yy_state_t = undefined;
var __zibra_v5269_yyss: [*c]yy_state_t = undefined;
var __zibra_v5280_yyssp: [*c]yy_state_t = undefined;
var __zibra_v5289_yyvsa: [200]Lexptr = undefined;
var __zibra_v5297_yyvs: [*c]Lexptr = undefined;
var __zibra_v5308_yyvsp: [*c]Lexptr = undefined;
var __zibra_v5315_yyn: c_int = undefined;
var __zibra_v5322_yyresult: c_int = undefined;
var __zibra_v5329_yytoken: yysymbol_kind_t = undefined;
var __zibra_v5336_yyval: Lexptr = undefined;
var __zibra_v5343_yylen: c_int = undefined;
var __zibra_v7293_yylhs: c_int = undefined;
var __zibra_v7312_yyi: c_int = undefined;
var __zibra_v5426_yysize: c_long = undefined;
var __zibra_v5471_yyss1: [*c]yy_state_t = undefined;
var __zibra_v5479_yyptr: [*c]union_yyalloc = undefined;
var __zibra_v5645_yynewbytes: c_long = undefined;
var __zibra_v5543_yynewbytes: c_long = undefined;
var __zibra_pc: usize = 237;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v5322_yyresult;
},
2 => {
efree(@ptrCast(@alignCast(__zibra_v5269_yyss)));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if (__zibra_v5269_yyss != @as([*c]yy_state_t,
@ptrCast(@alignCast(&__zibra_v5261_yyssa))))
2 else 1; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (__zibra_v5280_yyssp != __zibra_v5269_yyss) 7 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v5280_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_v5308_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
yydestruct("Cleanup: popping", @as(yysymbol_kind_t,
yystos[@bitCast(@as(isize, @intCast(@as(c_int,
__zibra_v5280_yyssp.*))))]), __zibra_v5308_yyvsp);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v5280_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5343_yylen))));
__zibra_pc = 4; continue :__zibra_machine;
},
9 => {
__zibra_v5308_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5343_yylen))));
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
yydestruct("Cleanup: discarding lookahead", __zibra_v5329_yytoken, &yylval);
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v5329_yytoken =
if ((@as(c_int, 0) <= yychar) and
(yychar <= @as(c_int, 271))) @as(yysymbol_kind_t,
yytranslate[@bitCast(@as(isize, @intCast(yychar)))])
else YYSYMBOL_YYUNDEF;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (yychar != -@as(c_int, 2)) 11 else 9; continue :__zibra_machine;
},
13 => {
__zibra_pc = 12; continue :__zibra_machine;

},
14 => {
__zibra_v5322_yyresult = 2;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
yyerror("memory exhausted");
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_pc = 12; continue :__zibra_machine;

},
17 => {
__zibra_v5322_yyresult = 1;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = 12; continue :__zibra_machine;

},
19 => {
__zibra_v5322_yyresult = 0;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = 206; continue :__zibra_machine;

},
21 => {
__zibra_v5238_yystate = __zibra_v5315_yyn;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
(blk: {
        const ref = &__zibra_v5308_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yylval;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (true) 35 else 22; continue :__zibra_machine;
},
24 => {
__zibra_v5238_yystate = __zibra_v5280_yyssp.*;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v5280_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v5308_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
yydestruct("Error: popping", @as(yysymbol_kind_t,
yystos[@bitCast(@as(isize, @intCast(__zibra_v5238_yystate)))]),
__zibra_v5308_yyvsp);
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_pc = 17; continue :__zibra_machine;

},
29 => {
__zibra_pc = if (__zibra_v5280_yyssp == __zibra_v5269_yyss) 28 else 27; continue :__zibra_machine;
},
30 => {
__zibra_pc = if (@as(c_int, 0) < __zibra_v5315_yyn) 22 else 29; continue :__zibra_machine;
},
31 => {
__zibra_v5315_yyn = yytable[@bitCast(@as(isize, @intCast(__zibra_v5315_yyn)))];
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc =
if (((@as(c_int, 0) <= __zibra_v5315_yyn)
and (__zibra_v5315_yyn <= @as(c_int,
110))) and (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v5315_yyn)))]) ==
YYSYMBOL_YYerror)) 31 else 29; continue
:__zibra_machine;
},
33 => {
__zibra_v5315_yyn += YYSYMBOL_YYerror;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_pc = if (!(__zibra_v5315_yyn == -@as(c_int, 11))) 33 else 29; continue :__zibra_machine;
},
35 => {
__zibra_v5315_yyn = yypact[@bitCast(@as(isize, @intCast(__zibra_v5238_yystate)))];
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v5245_yyerrstatus = 3;
__zibra_pc = 23; continue :__zibra_machine;
},
37 => {
__zibra_pc = 36; continue :__zibra_machine;

},
38 => {
__zibra_v5238_yystate = __zibra_v5280_yyssp.*;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_v5343_yylen = 0;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v5280_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5343_yylen))));
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v5308_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5343_yylen))));
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
yynerrs += 1;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_pc = 44; continue :__zibra_machine;

},
44 => {
__zibra_pc = if (false) 43 else 42; continue :__zibra_machine;
},
45 => {
__zibra_pc = 36; continue :__zibra_machine;

},
46 => {
__zibra_pc = 17; continue :__zibra_machine;

},
47 => {
__zibra_pc = if (yychar == @as(c_int, 0)) 46 else 45; continue :__zibra_machine;
},
48 => {
yychar = -@as(c_int, 2);
__zibra_pc = 45; continue :__zibra_machine;
},
49 => {
yydestruct("Error: discarding", __zibra_v5329_yytoken, &yylval);
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_pc = if (yychar <= @as(c_int, 0)) 47 else 49; continue :__zibra_machine;
},
51 => {
__zibra_pc = if (__zibra_v5245_yyerrstatus == @as(c_int, 3)) 50 else 45; continue :__zibra_machine;
},
52 => {
yyerror("syntax error");
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
yynerrs += 1;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_pc = if (!(__zibra_v5245_yyerrstatus != 0)) 53 else 51; continue :__zibra_machine;
},
55 => {
__zibra_v5329_yytoken =
if (yychar == -@as(c_int, 2)) YYSYMBOL_YYEMPTY
else if ((@as(c_int, 0) <= yychar)
and (yychar <= @as(c_int, 271)))
@as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize,
@intCast(yychar)))]) else YYSYMBOL_YYUNDEF;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_pc = 206; continue :__zibra_machine;

},
57 => {
__zibra_v5238_yystate =
if (((@as(c_int, 0) <= __zibra_v7312_yyi)
and (__zibra_v7312_yyi <= @as(c_int,
110))) and (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v7312_yyi)))]) ==
@as(c_int, __zibra_v5280_yyssp.*)))
@as(c_int, yytable[@bitCast(@as(isize,
@intCast(__zibra_v7312_yyi)))]) else
@as(c_int, yydefgoto[@bitCast(@as(isize,
@intCast(__zibra_v7293_yylhs)))]);
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
_ = &__zibra_v7312_yyi;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v7312_yyi =
@as(c_int, yypgoto[@bitCast(@as(isize,
@intCast(__zibra_v7293_yylhs)))])
+ @as(c_int, __zibra_v5280_yyssp.*);
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
_ = &__zibra_v7293_yylhs;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v7293_yylhs =
@as(c_int, yyr1[@bitCast(@as(isize,
@intCast(__zibra_v5315_yyn)))]) -
@as(c_int, 28);
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
(blk: {
        const ref = &__zibra_v5308_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = __zibra_v5336_yyval;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v5343_yylen = 0;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_v5280_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5343_yylen))));
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v5308_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5343_yylen))));
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
return 1;
},
67 => {
e_tree = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
69 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
70 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
73 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
76 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
79 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
82 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
85 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
88 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
91 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 91; continue :__zibra_machine;
},
93 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
94 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
97 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 97; continue :__zibra_machine;
},
99 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
100 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
103 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
106 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@as(c_int, 0)];
__zibra_pc = 65; continue :__zibra_machine;
},
109 => {
set_regex(__zibra_v5308_yyvsp[@as(c_int,
0)].*.s + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 65; continue :__zibra_machine;
},
110 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@as(c_int, 0)];
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@as(c_int, 0)];
__zibra_pc = 65; continue :__zibra_machine;
},
112 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
113 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 65; continue :__zibra_machine;
},
115 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
117 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
119 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
121 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
123 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.s =
__zibra_v5308_yyvsp[@as(c_int, 0)].*.s;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
__zibra_v5336_yyval = __zibra_v5308_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
125 => {
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v5308_yyvsp[@as(c_int,
0)];
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
__zibra_pc = switch (__zibra_v5315_yyn) {
@as(c_int, 2) => 67,
@as(c_int, 3) => 68,
@as(c_int, 4) => 71,
@as(c_int, 5) => 74,
@as(c_int, 6) => 77,
@as(c_int, 7) => 80,
@as(c_int, 8) => 83,
@as(c_int, 9) => 86,
@as(c_int, 10) => 89,
@as(c_int, 11) => 92,
@as(c_int, 12) => 95,
@as(c_int, 13) => 98,
@as(c_int, 14) => 101,
@as(c_int, 15) => 104,
@as(c_int, 16) => 107,
@as(c_int, 17) => 108,
@as(c_int, 18) => 110,
@as(c_int, 19) => 111,
@as(c_int, 20) => 113,
@as(c_int, 21) => 115,
@as(c_int, 22) => 117,
@as(c_int, 23) => 119,
@as(c_int, 24) => 121,
@as(c_int, 25) => 123,
@as(c_int, 26) => 125,
else => 65,
}; continue :__zibra_machine;
},
127 => {
__zibra_v5336_yyval =
__zibra_v5308_yyvsp[@bitCast(@as(isize,
@intCast(@as(c_int, 1) - __zibra_v5343_yylen)))];
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
__zibra_v5343_yylen = yyr2[@bitCast(@as(isize, @intCast(__zibra_v5315_yyn)))];
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_pc = 128; continue :__zibra_machine;

},
130 => {
__zibra_pc = 55; continue :__zibra_machine;

},
131 => {
__zibra_pc = if (__zibra_v5315_yyn == @as(c_int, 0)) 130 else 129; continue :__zibra_machine;
},
132 => {
__zibra_v5315_yyn = yydefact[@bitCast(@as(isize, @intCast(__zibra_v5238_yystate)))];
__zibra_pc = 131; continue :__zibra_machine;
},
133 => {
__zibra_pc = 206; continue :__zibra_machine;

},
134 => {
yychar = -@as(c_int, 2);
__zibra_pc = 133; continue :__zibra_machine;
},
135 => {
(blk: {
        const ref = &__zibra_v5308_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yylval;
__zibra_pc = 134; continue :__zibra_machine;
},
136 => {
__zibra_v5238_yystate = __zibra_v5315_yyn;
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
__zibra_v5245_yyerrstatus -= 1;
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_pc = if (__zibra_v5245_yyerrstatus != 0) 137 else 136; continue :__zibra_machine;
},
139 => {
__zibra_pc = 128; continue :__zibra_machine;

},
140 => {
__zibra_v5315_yyn = -__zibra_v5315_yyn;
__zibra_pc = 139; continue :__zibra_machine;
},
141 => {
__zibra_pc = 55; continue :__zibra_machine;

},
142 => {
__zibra_pc = if (false) 141 else 140; continue :__zibra_machine;
},
143 => {
__zibra_pc = if (__zibra_v5315_yyn <= @as(c_int, 0)) 142 else 138; continue :__zibra_machine;
},
144 => {
__zibra_v5315_yyn = yytable[@bitCast(@as(isize, @intCast(__zibra_v5315_yyn)))];
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_pc = 132; continue :__zibra_machine;

},
146 => {
__zibra_pc =
if (((__zibra_v5315_yyn < @as(c_int,
0)) or (@as(c_int, 110) < __zibra_v5315_yyn))
or (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v5315_yyn)))]) !=
__zibra_v5329_yytoken)) 145 else
144; continue :__zibra_machine;
},
147 => {
__zibra_v5315_yyn += __zibra_v5329_yytoken;
__zibra_pc = 146; continue :__zibra_machine;
},
148 => {
_ = @as(c_int, 0);
__zibra_pc = 147; continue :__zibra_machine;
},
149 => {
__zibra_v5329_yytoken = YYSYMBOL_YYEOF;
__zibra_pc = 148; continue :__zibra_machine;
},
150 => {
yychar = 0;
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
__zibra_pc = 36; continue :__zibra_machine;

},
152 => {
__zibra_v5329_yytoken = YYSYMBOL_YYerror;
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
yychar = 257;
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
__zibra_v5329_yytoken =
if ((@as(c_int, 0) <= yychar) and
(yychar <= @as(c_int, 271))) @as(yysymbol_kind_t,
yytranslate[@bitCast(@as(isize, @intCast(yychar)))])
else YYSYMBOL_YYUNDEF;
__zibra_pc = 147; continue :__zibra_machine;
},
155 => {
__zibra_pc = if (yychar == @as(c_int, 256)) 153 else 154; continue :__zibra_machine;
},
156 => {
__zibra_pc = if (yychar <= @as(c_int, 0)) 150 else 155; continue :__zibra_machine;
},
157 => {
yychar = yylex();
__zibra_pc = 156; continue :__zibra_machine;
},
158 => {
_ = @as(c_int, 0);
__zibra_pc = 157; continue :__zibra_machine;
},
159 => {
__zibra_pc = if (yychar == -@as(c_int, 2)) 158 else 156; continue :__zibra_machine;
},
160 => {
__zibra_pc = 132; continue :__zibra_machine;

},
161 => {
__zibra_pc = if (__zibra_v5315_yyn == -@as(c_int, 11)) 160 else 159; continue :__zibra_machine;
},
162 => {
__zibra_v5315_yyn = yypact[@bitCast(@as(isize, @intCast(__zibra_v5238_yystate)))];
__zibra_pc = 161; continue :__zibra_machine;
},
163 => {
__zibra_pc = 162; continue :__zibra_machine;

},
164 => {
__zibra_pc = 19; continue :__zibra_machine;

},
165 => {
__zibra_pc = if (__zibra_v5238_yystate == @as(c_int, 21)) 164 else 163; continue :__zibra_machine;
},
166 => {
__zibra_pc = 17; continue :__zibra_machine;

},
167 => {
__zibra_pc =
if (((__zibra_v5269_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v5252_yystacksize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))) <= __zibra_v5280_yyssp)
166 else 165; continue :__zibra_machine;
},
168 => {
_ = @as(c_int, 0);
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
__zibra_v5308_yyvsp =
(__zibra_v5297_yyvs + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v5426_yysize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 168; continue :__zibra_machine;
},
170 => {
__zibra_v5280_yyssp =
(__zibra_v5269_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v5426_yysize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 169; continue :__zibra_machine;
},
171 => {
efree(@ptrCast(@alignCast(__zibra_v5471_yyss1)));
__zibra_pc = 170; continue :__zibra_machine;
},
172 => {
__zibra_pc =
if (__zibra_v5471_yyss1 != @as([*c]yy_state_t,
@ptrCast(@alignCast(&__zibra_v5261_yyssa))))
171 else 170; continue :__zibra_machine;
},
173 => {
__zibra_pc = if (true) 180 else 172; continue :__zibra_machine;
},
174 => {
__zibra_pc = if (!false) 172 else 173; continue :__zibra_machine;
},
175 => {
__zibra_v5479_yyptr += @as(usize,
@bitCast(@as(isize, @intCast(@divTrunc(__zibra_v5645_yynewbytes,
@as(c_long, @bitCast(@as(c_ulong,
@truncate(@sizeOf(@TypeOf(__zibra_v5479_yyptr.*)))))))))));
__zibra_pc = 174; continue :__zibra_machine;
},
176 => {
__zibra_v5645_yynewbytes =
(__zibra_v5252_yystacksize * @as(c_long,
@bitCast(@as(c_ulong, @truncate(@sizeOf(@TypeOf(__zibra_v5297_yyvs.*)))))))
+ (@as(c_long, @bitCast(@as(c_ulong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_long, 1));
__zibra_pc = 175; continue :__zibra_machine;
},
177 => {
__zibra_v5297_yyvs = &__zibra_v5479_yyptr.*.yyvs_alloc;
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
_ = __builtin.memcpy(@as(?*anyopaque,
@ptrCast(@alignCast(&__zibra_v5479_yyptr.*.yyvs_alloc))),
@as(?*const anyopaque, @ptrCast(@alignCast(__zibra_v5297_yyvs))),
@as(c_ulong, @bitCast(@as(c_long,
__zibra_v5426_yysize))) *% @sizeOf(@TypeOf(__zibra_v5297_yyvs.*)));
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
_ = &__zibra_v5645_yynewbytes;
__zibra_pc = 178; continue :__zibra_machine;
},
180 => {
__zibra_v5645_yynewbytes = undefined;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
__zibra_pc = if (true) 188 else 173; continue :__zibra_machine;
},
182 => {
__zibra_pc = if (!false) 173 else 181; continue :__zibra_machine;
},
183 => {
__zibra_v5479_yyptr += @as(usize,
@bitCast(@as(isize, @intCast(@divTrunc(__zibra_v5543_yynewbytes,
@as(c_long, @bitCast(@as(c_ulong,
@truncate(@sizeOf(@TypeOf(__zibra_v5479_yyptr.*)))))))))));
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_v5543_yynewbytes =
(__zibra_v5252_yystacksize * @as(c_long,
@bitCast(@as(c_ulong, @truncate(@sizeOf(@TypeOf(__zibra_v5269_yyss.*)))))))
+ (@as(c_long, @bitCast(@as(c_ulong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_long, 1));
__zibra_pc = 183; continue :__zibra_machine;
},
185 => {
__zibra_v5269_yyss = &__zibra_v5479_yyptr.*.yyss_alloc;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
_ = __builtin.memcpy(@as(?*anyopaque,
@ptrCast(@alignCast(&__zibra_v5479_yyptr.*.yyss_alloc))),
@as(?*const anyopaque, @ptrCast(@alignCast(__zibra_v5269_yyss))),
@as(c_ulong, @bitCast(@as(c_long,
__zibra_v5426_yysize))) *% @sizeOf(@TypeOf(__zibra_v5269_yyss.*)));
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
_ = &__zibra_v5543_yynewbytes;
__zibra_pc = 186; continue :__zibra_machine;
},
188 => {
__zibra_v5543_yynewbytes = undefined;
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_pc = 15; continue :__zibra_machine;

},
190 => {
__zibra_pc = if (!(__zibra_v5479_yyptr != null)) 189 else 181; continue :__zibra_machine;
},
191 => {
_ = &__zibra_v5479_yyptr;
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
__zibra_v5479_yyptr =
@as([*c]union_yyalloc, @ptrCast(@alignCast(malloc(@as(c_ulong,
@bitCast(@as(c_long, (__zibra_v5252_yystacksize
* (@as(c_long, @bitCast(@as(c_ulong,
@truncate(@sizeOf(yy_state_t)))))
+ @as(c_long, @bitCast(@as(c_ulong,
@truncate(@sizeOf(Lexptr))))))) +
(@as(c_long, @bitCast(@as(c_ulong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_long, 1)))))))));
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
_ = &__zibra_v5471_yyss1;
__zibra_pc = 192; continue :__zibra_machine;
},
194 => {
__zibra_v5471_yyss1 = __zibra_v5269_yyss;
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_v5252_yystacksize = 32000;
__zibra_pc = 194; continue :__zibra_machine;
},
196 => {
__zibra_pc =
if (@as(c_long, 32000) < __zibra_v5252_yystacksize)
195 else 194; continue :__zibra_machine;
},
197 => {
__zibra_v5252_yystacksize *= 2;
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
__zibra_pc = 15; continue :__zibra_machine;

},
199 => {
__zibra_pc =
if (@as(c_long, 32000) <= __zibra_v5252_yystacksize)
198 else 197; continue :__zibra_machine;
},
200 => {
_ = &__zibra_v5426_yysize;
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_v5426_yysize =
@divExact(@as(c_long, @bitCast(@intFromPtr(__zibra_v5280_yyssp)
-% @intFromPtr(__zibra_v5269_yyss))),
@sizeOf(yy_state_t)) + @as(c_long,
1);
__zibra_pc = 200; continue :__zibra_machine;
},
202 => {
__zibra_pc =
if (((__zibra_v5269_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v5252_yystacksize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))) <= __zibra_v5280_yyssp)
201 else 165; continue :__zibra_machine;
},
203 => {
__zibra_v5280_yyssp.* = @as(yy_state_t, @truncate(__zibra_v5238_yystate));
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
_ = false and ((@as(c_int, 0) <=
__zibra_v5238_yystate) and (__zibra_v5238_yystate
< @as(c_int, 52)));
__zibra_pc = 203; continue :__zibra_machine;
},
205 => {
_ = @as(c_int, 0);
__zibra_pc = 204; continue :__zibra_machine;
},
206 => {
__zibra_v5280_yyssp += 1;
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_pc = 205; continue :__zibra_machine;

},
208 => {
yychar = -@as(c_int, 2);
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
_ = @as(c_int, 0);
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
_ = &__zibra_v5343_yylen;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
__zibra_v5343_yylen = 0;
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
_ = &__zibra_v5336_yyval;
__zibra_pc = 211; continue :__zibra_machine;
},
213 => {
__zibra_v5336_yyval = undefined;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
_ = &__zibra_v5329_yytoken;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_v5329_yytoken = YYSYMBOL_YYEMPTY;
__zibra_pc = 214; continue :__zibra_machine;
},
216 => {
_ = &__zibra_v5322_yyresult;
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
__zibra_v5322_yyresult = undefined;
__zibra_pc = 216; continue :__zibra_machine;
},
218 => {
_ = &__zibra_v5315_yyn;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_v5315_yyn = undefined;
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
_ = &__zibra_v5308_yyvsp;
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_v5308_yyvsp = __zibra_v5297_yyvs;
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
_ = &__zibra_v5297_yyvs;
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
__zibra_v5297_yyvs = @ptrCast(@alignCast(&__zibra_v5289_yyvsa));
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
_ = &__zibra_v5289_yyvsa;
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
__zibra_v5289_yyvsa = undefined;
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
_ = &__zibra_v5280_yyssp;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
__zibra_v5280_yyssp = __zibra_v5269_yyss;
__zibra_pc = 226; continue :__zibra_machine;
},
228 => {
_ = &__zibra_v5269_yyss;
__zibra_pc = 227; continue :__zibra_machine;
},
229 => {
__zibra_v5269_yyss = @ptrCast(@alignCast(&__zibra_v5261_yyssa));
__zibra_pc = 228; continue :__zibra_machine;
},
230 => {
_ = &__zibra_v5261_yyssa;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
__zibra_v5261_yyssa = undefined;
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
_ = &__zibra_v5252_yystacksize;
__zibra_pc = 231; continue :__zibra_machine;
},
233 => {
__zibra_v5252_yystacksize = 200;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
_ = &__zibra_v5245_yyerrstatus;
__zibra_pc = 233; continue :__zibra_machine;
},
235 => {
__zibra_v5245_yyerrstatus = 0;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
_ = &__zibra_v5238_yystate;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v5238_yystate = 0;
__zibra_pc = 236; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub var iscan: c_int = 0;
pub fn isregexp(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var t: [*c]const u8 = s;
    _ = &t;
    while ((@as(c_int, s.*) != @as(c_int, '\x00')) and !(__isspace(@as(uchar, s.*)) != 0)) {
        s += 1;
    }
    return @truncate(@divExact(@as(c_long,
    @bitCast(@intFromPtr(s) -% @intFromPtr(t))),
    @sizeOf(u8)));
}
pub fn eval_lex() callconv(.c) c_int {
    var p: c_int = undefined;
    _ = &p;
    yylval = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 10)));
    while (__isspace(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) {
        iscan += 1;
    }
    yylval.*.s = @as([*c]u8, @constCast(""));
    yylval.*.typ = b_cmd[@bitCast(@as(isize, @intCast(iscan)))];
    blk: {
        switch (@as(c_int, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) {
            @as(c_int, '/') => {
                if (((last_tok == @as(c_int, 265)) or (last_tok == @as(c_int, 266))) and ((blk_1: {
                    const tmp = isregexp(&b_cmd[@bitCast(@as(isize, @intCast(iscan)))]);
                    p = tmp;
                    break :blk_1 tmp;
                }) > @as(c_int, 0))) {
                    yylval.*.s =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, p + @as(c_int,
        1)))) *% @sizeOf(u8), 11)));
                    _ =
        strncpy(yylval.*.s, &b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))], @bitCast(@as(c_long,
        p + @as(c_int, 1))));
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
            @as(c_int, '*'), @as(c_int,
        '+'), @as(c_int, '-'), @as(c_int,
        '%'), @as(c_int, '.'), @as(c_int,
        '('), @as(c_int, ')'), @as(c_int,
        ':') => {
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
                    if ((@as(c_int,
        b_cmd[@bitCast(@as(isize, @intCast(iscan
        + @as(c_int, 1))))]) == @as(c_int,
        '\\')) and (@as(c_int, b_cmd[@bitCast(@as(isize,
        @intCast(iscan + @as(c_int, 2))))])
        == @as(c_int, '|'))) {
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
                while (((@as(c_int,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))])
        != @as(c_int, '"')) and (@as(c_int,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))])
        != @as(c_int, '\x00'))) and (@as(c_int,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))])
        != @as(c_int, '\n'))) {
                    if (@as(c_int,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))])
        == @as(c_int, '\\')) {
                        iscan += 1;
                    }
                    iscan += 1;
                }
                if ((@as(c_int, b_cmd
        [@bitCast(@as(isize, @intCast(iscan)))])
        == @as(c_int, '\x00')) or (@as(c_int,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))])
        == @as(c_int, '\n'))) {
                    yylval.*.typ = 261;
                    return 261;
                }
                b_cmd[@bitCast(@as(isize, @intCast(iscan)))] = '\x00';
                yylval.*.s =
        @ptrCast(@alignCast(emalloc(strlen(&b_cmd
        [@bitCast(@as(isize, @intCast(p)))])
        +% @as(usize, 1), 13)));
                _ = strcpy(yylval.*.s, &b_cmd[@bitCast(@as(isize, @intCast(p)))]);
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
                if (@as(c_int, b_cmd
        [@bitCast(@as(isize, @intCast(iscan
        + @as(c_int, 1))))]) == @as(c_int,
        '|')) {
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
                if (@as(c_int, b_cmd
        [@bitCast(@as(isize, @intCast(iscan
        + @as(c_int, 1))))]) == @as(c_int,
        '&')) {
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
                if (@as(c_int, b_cmd
        [@bitCast(@as(isize, @intCast(iscan
        + @as(c_int, 1))))]) == @as(c_int,
        '=')) {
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
                if (@as(c_int, b_cmd
        [@bitCast(@as(isize, @intCast(iscan
        + @as(c_int, 1))))]) == @as(c_int,
        '=')) {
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
                if (@as(c_int, b_cmd
        [@bitCast(@as(isize, @intCast(iscan
        + @as(c_int, 1))))]) == @as(c_int,
        '=')) {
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
                if (@as(c_int, b_cmd
        [@bitCast(@as(isize, @intCast(iscan
        + @as(c_int, 1))))]) == @as(c_int,
        '=')) {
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
    if ((if (false) isdigit(@as(uchar,
    b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
    else @intFromBool((@as(c_uint, @as(uchar,
    b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
    -% @as(c_uint, '0')) < @as(c_uint,
    10))) != 0) {
        while ((if (false) isdigit(@as(uchar,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
        else @intFromBool((@as(c_uint, @as(uchar,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
        -% @as(c_uint, '0')) < @as(c_uint,
        10))) != 0) {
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
    if (strncmp(&b_cmd[@bitCast(@as(isize,
    @intCast(iscan)))], "size", strlen("size"))
    == @as(c_int, 0)) {
        iscan += @bitCast(@as(c_uint, @truncate(strlen("size"))));
        yylval.*.typ = 258;
        return 258;
    }
    if (((if (false) isalpha(@as(uchar,
    b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
    else @intFromBool(((@as(c_uint, @as(uchar,
    b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
    | @as(c_uint, 32)) -% @as(c_uint,
    'a')) < @as(c_uint, 26))) != 0) or
    (@as(c_int, b_cmd[@bitCast(@as(isize,
    @intCast(iscan)))]) == @as(c_int,
    '_'))) {
        p = iscan;
        while ((((((if (false) isalpha(@as(uchar,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
        else @intFromBool(((@as(c_uint, @as(uchar,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
        | @as(c_uint, 32)) -% @as(c_uint,
        'a')) < @as(c_uint, 26))) != 0) and
        !(__isspace(@as(uchar, b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))])) != 0)) or ((if
        (false) isdigit(@as(uchar, b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))])) else @intFromBool((@as(c_uint,
        @as(uchar, b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))])) -% @as(c_uint,
        '0')) < @as(c_uint, 10))) != 0))
        or (@as(c_int, b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))]) == @as(c_int,
        '_'))) or (@as(c_int, b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))]) == @as(c_int,
        '.'))) {
            iscan += 1;
        }
        yylval.*.s =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, (iscan - p)
        + @as(c_int, 1)))) *% @sizeOf(u8),
        14)));
        _ =
        strncpy(yylval.*.s, &b_cmd[@bitCast(@as(isize,
        @intCast(p)))], @bitCast(@as(c_long,
        iscan - p)));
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
    _ = printf("^\n<%d>", @as(c_int,
    @as(i8, @bitCast(yytext[@bitCast(@as(isize,
    @intCast(iscan)))]))));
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
    _ = ((q != null) and (s != null)) or ((blk: {
        __assert_fail("q && s", "cobra_eval.y",
        238, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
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
    _ = snprintf(@ptrCast(@alignCast(&static_local_c_tmp.c_tmp)),
    @sizeOf(@TypeOf(static_local_c_tmp.c_tmp)),
    "%c", n);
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
const enum_unnamed_9 = c_uint;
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
pub fn field_cmp(op: c_int, arg_q:
[*c]const Prim, arg_r: [*c]const
Prim, arg_e: c_int) callconv(.c)
c_int {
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
                                
                   return if (q.*.lnr ==
        r.*.lnr) @as(c_int, 0) else @as(c_int,
        1);
                                        },
                                        seq_t => {
                                
                   return if (q.*.seq ==
        r.*.seq) @as(c_int, 0) else @as(c_int,
        1);
                                        },
                                        mark_t => {
                                
                   return if (q.*.mark ==
        r.*.mark) @as(c_int, 0) else @as(c_int,
        1);
                                        },
                                        curly_t => {
                                
                   return if (@as(c_int,
        q.*.curly) == @as(c_int, r.*.curly))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        round_t => {
                                
                   return if (@as(c_int,
        q.*.round) == @as(c_int, r.*.round))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        bracket_t => {
                                
                   return if (@as(c_int,
        q.*.bracket) == @as(c_int, r.*.bracket))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        len_t => {
                                
                   return if (@as(c_int,
        q.*.len) == @as(c_int, r.*.len))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        txt_t => {
                                
                   return if (atoi(q.*.txt)
        == atoi(r.*.txt)) @as(c_int, 0) else
        @as(c_int, 1);
                                        },
                                        else => {
                                
                   _ = fprintf(stderr, "error: invalid use of %s in constraint\n",
        @as([*c]u8, @constCast("==")));
                                            break :blk_2;
                                        },
                                    }
                                }
                            } else {
                                blk_2: {
                                    switch (e) {
                                        lnr_t => {
                                
                   return if (q.*.lnr !=
        r.*.lnr) @as(c_int, 0) else @as(c_int,
        1);
                                        },
                                        seq_t => {
                                
                   return if (q.*.seq !=
        r.*.seq) @as(c_int, 0) else @as(c_int,
        1);
                                        },
                                        mark_t => {
                                
                   return if (q.*.mark !=
        r.*.mark) @as(c_int, 0) else @as(c_int,
        1);
                                        },
                                        curly_t => {
                                
                   return if (@as(c_int,
        q.*.curly) != @as(c_int, r.*.curly))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        round_t => {
                                
                   return if (@as(c_int,
        q.*.round) != @as(c_int, r.*.round))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        bracket_t => {
                                
                   return if (@as(c_int,
        q.*.bracket) != @as(c_int, r.*.bracket))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        len_t => {
                                
                   return if (@as(c_int,
        q.*.len) != @as(c_int, r.*.len))
        @as(c_int, 0) else @as(c_int, 1);
                                        },
                                        txt_t => {
                                
                   return if (atoi(q.*.txt)
        != atoi(r.*.txt)) @as(c_int, 0) else
        @as(c_int, 1);
                                        },
                                        else => {
                                
                   _ = fprintf(stderr, "error: invalid use of %s in constraint\n",
        @as([*c]u8, @constCast("!=")));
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
                            return
        if (@as(c_int, q.*.curly) > @as(c_int,
        r.*.curly)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        round_t => {
                            return
        if (@as(c_int, q.*.round) > @as(c_int,
        r.*.round)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        bracket_t => {
                            return
        if (@as(c_int, q.*.bracket) > @as(c_int,
        r.*.bracket)) @as(c_int, 0) else
        @as(c_int, 1);
                        },
                        len_t => {
                            return
        if (@as(c_int, q.*.len) > @as(c_int,
        r.*.len)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        txt_t => {
                            return
        if (atoi(q.*.txt) > atoi(r.*.txt))
        @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ =
        fprintf(stderr, "error: invalid use of %s in constraint\n",
        @as([*c]u8, @constCast(">")));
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
                            return
        if (@as(c_int, q.*.curly) < @as(c_int,
        r.*.curly)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        round_t => {
                            return
        if (@as(c_int, q.*.round) < @as(c_int,
        r.*.round)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        bracket_t => {
                            return
        if (@as(c_int, q.*.bracket) < @as(c_int,
        r.*.bracket)) @as(c_int, 0) else
        @as(c_int, 1);
                        },
                        len_t => {
                            return
        if (@as(c_int, q.*.len) < @as(c_int,
        r.*.len)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        txt_t => {
                            return
        if (atoi(q.*.txt) < atoi(r.*.txt))
        @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ =
        fprintf(stderr, "error: invalid use of %s in constraint\n",
        @as([*c]u8, @constCast("<")));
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
                            return
        if (@as(c_int, q.*.curly) >= @as(c_int,
        r.*.curly)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        round_t => {
                            return
        if (@as(c_int, q.*.round) >= @as(c_int,
        r.*.round)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        bracket_t => {
                            return
        if (@as(c_int, q.*.bracket) >= @as(c_int,
        r.*.bracket)) @as(c_int, 0) else
        @as(c_int, 1);
                        },
                        len_t => {
                            return
        if (@as(c_int, q.*.len) >= @as(c_int,
        r.*.len)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        txt_t => {
                            return
        if (atoi(q.*.txt) >= atoi(r.*.txt))
        @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ =
        fprintf(stderr, "error: invalid use of %s in constraint\n",
        @as([*c]u8, @constCast(">=")));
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
                            return
        if (@as(c_int, q.*.curly) <= @as(c_int,
        r.*.curly)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        round_t => {
                            return
        if (@as(c_int, q.*.round) <= @as(c_int,
        r.*.round)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        bracket_t => {
                            return
        if (@as(c_int, q.*.bracket) <= @as(c_int,
        r.*.bracket)) @as(c_int, 0) else
        @as(c_int, 1);
                        },
                        len_t => {
                            return
        if (@as(c_int, q.*.len) <= @as(c_int,
        r.*.len)) @as(c_int, 0) else @as(c_int,
        1);
                        },
                        txt_t => {
                            return
        if (atoi(q.*.txt) <= atoi(r.*.txt))
        @as(c_int, 0) else @as(c_int, 1);
                        },
                        else => {
                            _ =
        fprintf(stderr, "error: invalid use of %s in constraint\n",
        @as([*c]u8, @constCast("<=")));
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
    _ = fprintf(stderr, "error: invalid operator (%d) in constraint\n", op);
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
pub fn dot_match(arg_q: [*c]const
Prim, op: c_int, arg_lft: [*c]Lextok,
arg_rgt: [*c]Lextok, arg_ix: c_int)
callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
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
            _ = fprintf(stderr, "bad field type '%s'\n", lft.*.s);
            return -@as(c_int, 1);
        }
    }
    if (rgt.*.typ == @as(c_int, '.')) {
        re = field_type(rgt.*.s);
        if (!(re != 0)) {
            _ = fprintf(stderr, "bad field type '%s'\n", rgt.*.s);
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
pub fn do_bound(arg_q: [*c]const
Prim, arg_n: [*c]const Lextok, op:
c_int, te_call: c_int, arg_ix: c_int)
callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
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
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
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
                _ = printf("%s:%d: '%s' Bound variable reference " ++
        ":%s . %s -- type %d --> %d\n", r.*.fnm, r.*.lnr, r.*.txt, s, p, e, r.*.curly);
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
                        _ = fprintf(stderr, "error: bad field (non-int) of bound var " ++
        "in constraint (%s)\n", s);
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
pub export fn evaluate(arg_q: [*c]const
Prim, arg_n: [*c]const Lextok, arg_te_call:
c_int, arg_ix: c_int) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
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
                        rval =
        evaluate(q, n.*.lft, te_call, ix)
        - evaluate(q, n.*.rgt, te_call, ix);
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
                        _ = fprintf(stderr, "error: divsion by zero\n");
                    } else {
                        rval = @divTrunc(evaluate(q, n.*.lft, te_call, ix), rval);
                    }
                    break :blk;
                },
                @as(c_int, '%') => {
                    rval = evaluate(q, n.*.rgt, te_call, ix);
                    if (rval == @as(c_int, 0)) {
                        _ = fprintf(stderr, "error: modulo of zero\n");
                    } else {
                        rval = __helpers.signed_remainder(evaluate(q, n.*.lft, te_call, ix), rval);
                    }
                    break :blk;
                },
                @as(c_int, 263) => {
                    rval =
        @intFromBool((evaluate(q, n.*.lft,
        te_call, ix) != 0) or (evaluate(q,
        n.*.rgt, te_call, ix) != 0));
                    break :blk;
                },
                @as(c_int, 264) => {
                    rval =
        @intFromBool((evaluate(q, n.*.lft,
        te_call, ix) != 0) and (evaluate(q,
        n.*.rgt, te_call, ix) != 0));
                    break :blk;
                },
                @as(c_int, 265) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = do_bound(q, n, 265, te_call, ix);
                        break :blk;
                    }
                    if ((((n.*.rgt.*.typ
        == @as(c_int, 260)) or (n.*.rgt.*.typ
        == @as(c_int, 262))) or (n.*.lft.*.typ
        == @as(c_int, 260))) or (n.*.lft.*.typ
        == @as(c_int, 262))) {
                        rval =
        @intFromBool(dot_match(q, 265, n.*.lft,
        n.*.rgt, ix) == @as(c_int, 0));
                    } else {
                        rval =
        @intFromBool(evaluate(q, n.*.lft,
        te_call, ix) == evaluate(q, n.*.rgt,
        te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 266) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval = do_bound(q, n, 266, te_call, ix);
                        break :blk;
                    }
                    if ((((n.*.rgt.*.typ
        == @as(c_int, 260)) or (n.*.rgt.*.typ
        == @as(c_int, 262))) or (n.*.lft.*.typ
        == @as(c_int, 260))) or (n.*.lft.*.typ
        == @as(c_int, 262))) {
                        rval =
        @intFromBool(dot_match(q, 266, n.*.lft,
        n.*.rgt, ix) != @as(c_int, 0));
                    } else {
                        rval =
        @intFromBool(evaluate(q, n.*.lft,
        te_call, ix) != evaluate(q, n.*.rgt,
        te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 267) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval =
        @intFromBool(dot_match(q, n.*.typ,
        n.*.lft, n.*.rgt, ix) == @as(c_int,
        0));
                    } else {
                        rval =
        @intFromBool(evaluate(q, n.*.lft,
        te_call, ix) > evaluate(q, n.*.rgt,
        te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 268) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval =
        @intFromBool(dot_match(q, n.*.typ,
        n.*.lft, n.*.rgt, ix) == @as(c_int,
        0));
                    } else {
                        rval =
        @intFromBool(evaluate(q, n.*.lft,
        te_call, ix) < evaluate(q, n.*.rgt,
        te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 269) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval =
        @intFromBool(dot_match(q, n.*.typ,
        n.*.lft, n.*.rgt, ix) == @as(c_int,
        0));
                    } else {
                        rval =
        @intFromBool(evaluate(q, n.*.lft,
        te_call, ix) >= evaluate(q, n.*.rgt,
        te_call, ix));
                    }
                    break :blk;
                },
                @as(c_int, 270) => {
                    if ((n.*.rgt.*.typ == @as(c_int, ':')) or (n.*.lft.*.typ == @as(c_int, ':'))) {
                        rval =
        @intFromBool(dot_match(q, n.*.typ,
        n.*.lft, n.*.rgt, ix) == @as(c_int,
        0));
                    } else {
                        rval =
        @intFromBool(evaluate(q, n.*.lft,
        te_call, ix) <= evaluate(q, n.*.rgt,
        te_call, ix));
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
                    if (((n.*.rgt
        != null) and (n.*.rgt.*.s != null))
        and (@as(?*anyopaque, @ptrCast(@alignCast(strchr(n.*.rgt.*.s,
        '.')))) != @as(?*anyopaque, null)))
        {
                        rval = bound_reference(n.*.rgt.*.s, ix);
                    } else {
                        _ = fprintf(stderr, "%s:%d (%s) invalid use of ':', expect " ++
        "int, saw string (%s %s)\n",
        q.*.fnm, q.*.lnr, q.*.txt, if (n.*.lft
        != null) n.*.lft.*.s else @as([*c]u8,
        @constCast("")), if (n.*.rgt != null)
        n.*.rgt.*.s else @as([*c]u8, @constCast("")));
                    }
                    break :blk;
                },
                else => {
                    _ = fprintf(stderr, "expr: unknown type %d\n", n.*.typ);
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
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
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
pub const yytokentype = enum_yytokentype;
pub const yyalloc = union_yyalloc;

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
