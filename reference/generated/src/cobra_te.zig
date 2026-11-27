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
    pub const show_transition = __root.show_transition;
    pub const show_state = __root.show_state;
    pub const set_report = __root.set_report;
    pub const line = __root.show_line;
    pub const prog = __root.prep_prog;
    pub const @"error" = __root.show_error;
    pub const @"type" = __root.what_type;
    pub const transition = __root.show_transition;
    pub const state = __root.show_state;
    pub const report = __root.set_report;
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
// intermediate/src/cobra_te.c:1:1: warning: struct demoted to opaque type - has bitfield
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
    pub const do_eval = __root.do_eval;
    pub const evaluate = __root.evaluate;
    pub const matches_suppress = __root.matches_suppress;
    pub const clear_bounds = __root.clear_bounds;
    pub const pe_search_range = __root.pe_search_range;
    pub const pe_search = __root.pe_search;
    pub const tag = __root.cobra_tag;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
    pub const bounds = __root.clear_bounds;
    pub const search = __root.pe_search;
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
    pub const clone_bound = __root.clone_bound;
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
    pub const free_m = __root.free_m;
    pub const set_union = __root.set_union;
    pub const has_element = __root.has_element;
    pub const set_difference = __root.set_difference;
    pub const a_contains_b = __root.a_contains_b;
    pub const a_meets_b = __root.a_meets_b;
    pub const a_precedes_b = __root.a_precedes_b;
    pub const a_overlaps_b = __root.a_overlaps_b;
    pub const set_during = __root.set_during;
    pub const set_meets = __root.set_meets;
    pub const set_precedes = __root.set_precedes;
    pub const set_overlaps = __root.set_overlaps;
    pub const match = __root.put_match;
    pub const m = __root.free_m;
    pub const @"union" = __root.set_union;
    pub const element = __root.has_element;
    pub const difference = __root.set_difference;
    pub const b = __root.a_contains_b;
    pub const during = __root.set_during;
    pub const meets = __root.set_meets;
    pub const precedes = __root.set_precedes;
    pub const overlaps = __root.set_overlaps;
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
    pub const patterns_show = __root.patterns_show;
    pub const patterns_reversed = __root.patterns_reversed;
    pub const reverse_delete = __root.reverse_delete;
    pub const pattern_matched = __root.pattern_matched;
    pub const clone_set = __root.clone_set;
    pub const set = __root.slice_set;
    pub const show = __root.patterns_show;
    pub const reversed = __root.patterns_reversed;
    pub const delete = __root.reverse_delete;
    pub const matched = __root.pattern_matched;
};
pub const Store = struct_Store;
pub const struct_Store = extern struct {
    name: [*c]u8,
    text: [*c]u8,
    bdef: [*c]Prim,
    ref: [*c]Prim,
    aref: [*c]Prim,
    nxt: [*c]Store,
    pub const get_store = __root.get_store;
    pub const mk_active = __root.mk_active;
    pub const is_accepting = __root.is_accepting;
    pub const store = __root.get_store;
    pub const active = __root.mk_active;
    pub const accepting = __root.is_accepting;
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
pub extern fn listfiles(c_int, [*c]const u8) c_int;
pub extern fn mkstemp([*c]u8) c_int;
pub extern fn sanitycheck(c_int) c_int;
pub extern fn add_eof(c_int) void;
pub extern fn add_match([*c]Prim, [*c]Prim, [*c]Store, c_int, c_int) void;
pub extern fn basic_prim(s: [*c]const u8, cid: c_int) void;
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
    pub const clone_all = __root.clone_all;
    pub const tree = __root.dump_tree;
    pub const @"type" = __root.set_string_type;
    pub const all = __root.clone_all;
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
pub extern fn prep_eval() [*c]Lextok;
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
pub extern fn hasher([*c]const u8) uint;
pub extern fn clear_range(?*anyopaque) ?*anyopaque;
pub extern fn fct_defs_range(?*anyopaque) ?*anyopaque;
pub extern fn nr_marks_range(?*anyopaque) ?*anyopaque;
pub extern fn restore_range(?*anyopaque) ?*anyopaque;
pub extern fn save_range(?*anyopaque) ?*anyopaque;
pub extern fn Nthreads_set(c_int) void;
pub extern fn cfg(from_f: [*c]u8, to_f: [*c]u8) void;
pub extern fn clear_file_list() void;
pub extern fn comments_or_source(c_int) void;
pub extern fn context([*c]u8, [*c]u8) void;
pub extern fn declarations() void;
pub extern fn do_typedefs(c_int) void;
pub extern fn dogrep([*c]const u8) void;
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
pub extern fn put_bound([*c]Bound) void;
pub extern fn put_match([*c]Match) void;
pub extern fn report_memory_use() void;
pub extern fn reproduce(c_int, [*c]const u8) void;
pub extern fn rescan() void;
pub extern fn reset_int(c_int) void;
pub extern fn run_bup_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn set_cnt(c_int) void;
pub extern fn set_regex([*c]u8) void;
pub extern fn set_string_type([*c]Lextok, [*c]u8) void;
pub extern fn set_textmode() void;
pub extern fn set_tmpname([*c]u8, [*c]const u8, c_int) void;
pub extern fn show_error([*c]FILE, c_int) void;
pub extern fn slice_set([*c]Named, [*c]Lextok, c_int) void;
pub extern fn stop_threads() void;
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
    pub const move2free = __root.move2free;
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
    pub const saveas = __root.saveas;
    pub const recall = __root.recall;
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
pub extern var matches: [*c]Match;
pub extern var old_matches: [*c]Match;
pub extern var across_file_match: c_int;
pub extern var has_suppress_tags: c_int;
pub extern fn clear_bounds([*c]Prim) void;
pub const Nd_Stack = struct_Nd_Stack;
pub const struct_Node = extern struct {
    type: c_int,
    tok: [*c]u8,
    nxt: [*c]Node,
    succ: [*c]Nd_Stack,
    pub const mk_el = __root.mk_el;
    pub const strip_backslash = __root.strip_backslash;
    pub const push_node = __root.push_node;
    pub const clone_node = __root.clone_node;
    pub const el = __root.mk_el;
    pub const backslash = __root.strip_backslash;
    pub const node = __root.push_node;
};
pub const Node = struct_Node;
pub const struct_Nd_Stack = extern struct {
    seq: c_int,
    cloned: c_int,
    visited: c_int,
    n: [*c]Node,
    cond: c_int,
    lft: [*c]Nd_Stack,
    rgt: [*c]Nd_Stack,
    nxt: [*c]Nd_Stack,
    pend: [*c]Nd_Stack,
    pub const merge_constraint = __root.merge_constraint;
    pub const check_constraints = __root.check_constraints;
    pub const to_expand = __root.to_expand;
    pub const push = __root.push;
    pub const push_or = __root.push_or;
    pub const clear_visit = __root.clear_visit;
    pub const loop_back = __root.loop_back;
    pub const push_star = __root.push_star;
    pub const prep_transitions = __root.prep_transitions;
    pub const prep_state = __root.prep_state;
    pub const prep_initial = __root.prep_initial;
    pub const clone_nd_stack = __root.clone_nd_stack;
    pub const constraint = __root.merge_constraint;
    pub const expand = __root.to_expand;
    pub const @"or" = __root.push_or;
    pub const visit = __root.clear_visit;
    pub const back = __root.loop_back;
    pub const star = __root.push_star;
    pub const transitions = __root.prep_transitions;
    pub const state = __root.prep_state;
    pub const initial = __root.prep_initial;
    pub const stack = __root.clone_nd_stack;
};
pub const Op_Stack = struct_Op_Stack;
pub const struct_Op_Stack = extern struct {
    op: c_int,
    lst: [*c]Op_Stack,
};
pub const Rlst = struct_Rlst;
pub const struct_Rlst = extern struct {
    s: [*c]u8,
    trex: [*c]regex_t,
    nxt: [*c]Rlst,
};
pub const struct_Fnm = extern struct {
    s: [*c]u8,
    n: c_int,
};
pub const Fnm = struct_Fnm;
pub export var thrl: [*c]ThreadLocal_te = null;
pub export var constraints: [256][*c]Lextok = @import("std").mem.zeroes([256][*c]Lextok);
pub var Fcount: [*c]Fnm = null;
pub var nd_stack: [*c]Nd_Stack = null;
pub var expand_q: [*c]Nd_Stack = null;
pub var tokens: [*c]Node = null;
pub var rev_pol: [*c]Node = null;
pub var rev_end: [*c]Node = null;
pub var op_stack: [*c]Op_Stack = null;
pub var states: [*c]State = null;
pub var re_list: [*c]Rlst = null;
pub var SetName: [256]u8 = @import("std").mem.zeroes([256]u8);
pub var pattern_filter: [*c]u8 = null;
pub var nr_states: c_int = 0;
pub var nrtok: c_int = 1;
pub var opened: c_int = 0;
pub var closed: c_int = 0;
pub var Seq: c_int = 1;
pub var ncalls: c_int = 0;
pub var nerrors: c_int = 0;
pub var has_positions: c_int = 0;
pub var Topmode: c_int = 0;
pub var fi: c_int = 0;
pub fn reinit_te() callconv(.c) void {
    var i: c_int = undefined;
    _ = &i;
    var ix: c_int = undefined;
    _ = &ix;
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            {
                i = 0;
                while (i < @as(c_int, 3)) : (i += 1) {
                    free_list(i, ix);
                }
            }
            thrl[@bitCast(@as(isize, @intCast(ix)))].current = 0;
        }
    }
    nd_stack = null;
    expand_q = null;
    tokens = null;
    rev_pol = null;
    rev_end = null;
    op_stack = null;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            thrl[@bitCast(@as(isize, @intCast(i)))].q_now = null;
        }
    }
    states = null;
    nr_states = 0;
    nrtok = 1;
    Seq = 1;
    clr_matches(1);
    old_matches = matches;
    matches = null;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            thrl[@bitCast(@as(isize, @intCast(i)))].tcur = prim;
        }
    }
}
pub fn list_states(arg_tag: [*c]u8, arg_n: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_n >= 0);
    @import("std").debug.assert(arg_n < @as(c_int, 3));
    var tag = arg_tag;
    _ = &tag;
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    var c: [*c]List = undefined;
    _ = &c;
    var t: [*c]Trans = undefined;
    _ = &t;
    _ = printf("%s", tag);
    {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(n)))];
        while (c != null) : (c = c.*.nxt) {
            if (c.*.s != null) {
                {
                    t = c.*.s.*.trans;
                    while (t != null) : (t = t.*.nxt) {
                        _ =
        printf("%d->%d%s%s ", c.*.s.*.seq,
        t.*.dest, if (c.*.s.*.bindings[@bitCast(@as(isize,
        @intCast(ix)))] != null) @as([*c]u8,
        @constCast("*")) else @as([*c]u8,
        @constCast(" ")), if (c.*.s.*.accept
        != 0) @as([*c]u8, @constCast("+"))
        else @as([*c]u8, @constCast(" ")));
                        _ = printf("[m=%d, p=%s] ", t.*.match, t.*.pat);
                        if (t.*.nxt != null) {
                            _ = printf("\n%s", tag);
                        }
                    }
                }
                if (c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] != null) {
                    var bnd: [*c]Store = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                    _ = &bnd;
                    while (bnd != null) {
                        _ = printf("<%s::%s> ", bnd.*.name, bnd.*.text);
                        bnd = bnd.*.nxt;
                    }
                }
                if (c.*.nxt != null) {
                    _ = printf("\n%s", tag);
                }
            }
        }
    }
    _ = printf("\n");
}
pub fn te_error(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    _ = fprintf(stderr, "error: %s...\n", s);
    if (cobra_texpr != null) {
        stop_timer(0, 0, "te");
        @"noreturn"();
    }
    nerrors += 1;
}
pub fn te_regstart(arg_s: [*c]const u8, unusedcaller: c_int, ix: c_int) callconv(.c) [*c]regex_t {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var s = arg_s;
    _ = &s;
    _ = &unusedcaller;
    _ = &ix;
    const static_local_r = struct {
        var r: [*c]Rlst = null;
    };
    _ = &static_local_r;
    var n: c_int = undefined;
    _ = &n;
    var mylock: c_int = 0;
    _ = &mylock;
    if (!(have_lock(ix) != 0)) {
        do_lock(ix, 8);
        mylock = 1;
    }
    {
        static_local_r.r = re_list;
        while (static_local_r.r != null) : (static_local_r.r = static_local_r.r.*.nxt) {
            if (strcmp(static_local_r.r.*.s, s) == @as(c_int, 0)) {
                if (mylock != 0) {
                    do_unlock(ix, 8);
                }
                return static_local_r.r.*.trex;
            }
        }
    }
    static_local_r.r = @ptrCast(@alignCast(emalloc(@sizeOf(Rlst), 90)));
    static_local_r.r.*.trex = @ptrCast(@alignCast(emalloc(@sizeOf(regex_t), 90)));
    static_local_r.r.*.s = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 110)));
    _ = strcpy(static_local_r.r.*.s, s);
    n = regcomp(static_local_r.r.*.trex, s, @as(c_int, 8) | @as(c_int, 1));
    if (n != @as(c_int, 0)) {
        const static_local_ebuf = struct {
            var ebuf: [128]u8 = @import("std").mem.zeroes([128]u8);
        };
        _ = &static_local_ebuf;
        _ =
        regerror(n, static_local_r.r.*.trex,
        @ptrCast(@alignCast(&static_local_ebuf.ebuf)),
        @sizeOf(@TypeOf(static_local_ebuf.ebuf)));
        _ = fprintf(stderr, "error: regcomp on input '%s' returned: %d\n", s, n);
        if (mylock != 0) {
            do_unlock(ix, 8);
        }
        te_error(@ptrCast(@alignCast(&static_local_ebuf.ebuf)));
        return null;
    }
    static_local_r.r.*.nxt = re_list;
    re_list = static_local_r.r;
    if (mylock != 0) {
        do_unlock(ix, 8);
    }
    return static_local_r.r.*.trex;
}
pub fn te_regstop() callconv(.c) void {
    do_lock(0, 9);
    while (re_list != null) {
        regfree(re_list.*.trex);
        re_list = re_list.*.nxt;
    }
    do_unlock(0, 9);
}
pub fn show_transition(arg_fd: [*c]FILE,
arg_from: [*c]Nd_Stack, arg_to: [*c]Nd_Stack)
callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var from = arg_from;
    _ = &from;
    var to = arg_to;
    _ = &to;
    if (to != null) {
        if (((to.*.n != null) and
        (to.*.n.*.tok != null)) and (strlen(to.*.n.*.tok)
        == @as(usize, 0))) {
            show_transition(fd, from, to.*.n.*.succ);
        } else {
            _ = fprintf(fd, "\tN%d -> N%d;\n", from.*.seq, to.*.seq);
            show_state(fd, to);
        }
    } else {
        _ = fprintf(fd, "\tN%d -> accept;\n", from.*.seq);
    }
}
pub fn show_state(arg_fd: [*c]FILE, arg_now: [*c]Nd_Stack) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var now = arg_now;
    _ = &now;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "show_state".*;
    };
    _ = &static_local___func__;
    if (!(now != null) or ((now.*.visited & @as(c_int, 1)) != 0)) {
        return;
    }
    now.*.visited |= 1;
    if (now.*.n != null) {
        _ = (now.*.n.*.tok != null) or ((blk: {
            __assert_fail("now->n->tok",
        "reference/upstream/src/cobra_te.c",
        282, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        _ =
        fprintf(fd, "\tN%d [label=\"%s (%d)\" shape=box];\n",
        now.*.seq, now.*.n.*.tok, now.*.seq);
        show_transition(fd, now, now.*.n.*.succ);
    } else {
        _ = (now.*.lft != null) or ((blk: {
            __assert_fail("now->lft",
        "reference/upstream/src/cobra_te.c",
        287, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        _ = fprintf(fd, "\tN%d [label=\"choice (%d)\" shape=circle];\n", now.*.seq, now.*.seq);
        show_transition(fd, now, now.*.lft);
        show_transition(fd, now, now.*.rgt);
    }
}
pub fn merge_constraint(arg_from: [*c]Nd_Stack, arg_to: [*c]Nd_Stack) callconv(.c) c_int {
var __zibra_v5622_from: @TypeOf(arg_from) = undefined;
var __zibra_v5628_to: @TypeOf(arg_to) = undefined;
var __zibra_v5635_rv: c_int = undefined;
var __zibra_pc: usize = 34;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return check_constraints(__zibra_v5628_to);
},
2 => {
__zibra_v5628_to = __zibra_v5628_to.*.n.*.succ;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v5622_from.*.n.*.succ = __zibra_v5628_to.*.n.*.succ;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v5622_from.*.lft.*.cond = __zibra_v5622_from.*.cond;
__zibra_pc = 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (__zibra_v5622_from.*.lft != null) 4 else 2; continue :__zibra_machine;
},
6 => {
__zibra_v5622_from.*.rgt = __zibra_v5628_to.*.n.*.succ;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
_ = fprintf(stderr, "lft: %d, rgt: %d -- to: %d\n",
if (__zibra_v5622_from.*.lft != null)
__zibra_v5622_from.*.lft.*.seq else
-@as(c_int, 1), if (__zibra_v5622_from.*.rgt
!= null) __zibra_v5622_from.*.rgt.*.seq
else -@as(c_int, 1), __zibra_v5628_to.*.seq);
__zibra_pc = 2; continue :__zibra_machine;
},
8 => {
_ = fprintf(stderr, "warning: state %d has no node associated with it\n", __zibra_v5622_from.*.seq);
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if ((__zibra_v5622_from.*.rgt !=
null) and (__zibra_v5622_from.*.rgt.*.seq
== __zibra_v5628_to.*.seq)) 6 else
8; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (__zibra_v5622_from.*.n != null) 3 else 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = 2; continue :__zibra_machine;

},
12 => {
__zibra_pc = if (verbose == @as(c_int, 2)) 11 else 10; continue :__zibra_machine;
},
13 => {
_ = fprintf(stderr, "error: cannot handle the <%d> that follows '%s'\n",
__zibra_v5622_from.*.cond, if (__zibra_v5622_from.*.n
!= null) __zibra_v5622_from.*.n.*.tok
else @as([*c]u8, @constCast("?")));
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc = if (false) 13 else 12; continue :__zibra_machine;
},
15 => {
return 0;
},
16 => {
__zibra_v5622_from.*.cond = 0;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = fprintf(stderr, "error: undefined constraint %d %s %s\n",
__zibra_v5622_from.*.cond, if (__zibra_v5628_to.*.n.*.succ
!= null) @as([*c]u8, @constCast(""))
else @as([*c]u8, @constCast("(bad position for <n>)")),
if (__zibra_v5622_from.*.n != null)
@as([*c]u8, @constCast("")) else
@as([*c]u8, @constCast("(.*)")));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (!(__zibra_v5628_to.*.n.*.succ != null)) 14 else 17; continue :__zibra_machine;
},
19 => {
__zibra_pc =
if ((((__zibra_v5622_from.*.cond
< @as(c_int, 0)) or (__zibra_v5622_from.*.cond
> @as(c_int, 256))) or !(constraints
[@bitCast(@as(isize, @intCast(__zibra_v5622_from.*.cond)))]
!= null)) or !(__zibra_v5628_to.*.n.*.succ
!= null)) 18 else 12; continue :__zibra_machine;
},
20 => {
_ = printf("S%d -> S%d (-> S%d) :: %s -- attach " ++
"constraint <%d>\n", __zibra_v5622_from.*.seq,
__zibra_v5628_to.*.seq, if (__zibra_v5628_to.*.n.*.succ
!= null) __zibra_v5628_to.*.n.*.succ.*.seq
else -@as(c_int, 1), __zibra_v5628_to.*.n.*.tok,
__zibra_v5622_from.*.cond);
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_pc = if (verbose != 0) 20 else 19; continue :__zibra_machine;
},
22 => {
__zibra_v5622_from.*.cond =
atoi(__zibra_v5628_to.*.n.*.tok +
@as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
1))))));
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if ((@as(c_int, __zibra_v5628_to.*.n.*.tok.*)
== @as(c_int, '<')) and ((if (false)
isdigit((__zibra_v5628_to.*.n.*.tok
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) else
@intFromBool((@as(c_uint, @bitCast(@as(c_int,
@as(c_int, (__zibra_v5628_to.*.n.*.tok
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0)) 22 else 1; continue
:__zibra_machine;
},
24 => {
return merge_constraint(__zibra_v5622_from, __zibra_v5628_to.*.n.*.succ);
},
25 => {
__zibra_pc =
if (strlen(__zibra_v5628_to.*.n.*.tok)
== @as(usize, 0)) 24 else 23; continue
:__zibra_machine;
},
26 => {
__zibra_pc =
if ((__zibra_v5628_to.*.n != null)
and (__zibra_v5628_to.*.n.*.tok !=
null)) 25 else 1; continue :__zibra_machine;
},
27 => {
return __zibra_v5635_rv;
},
28 => {
__zibra_pc = if (!(__zibra_v5628_to != null)) 27 else 26; continue :__zibra_machine;
},
29 => {
_ = &__zibra_v5635_rv;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v5635_rv = 1;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
_ = &__zibra_v5628_to;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v5628_to = arg_to;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
_ = &__zibra_v5622_from;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v5622_from = arg_from;
__zibra_pc = 33; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn check_constraints(arg_now: [*c]Nd_Stack) callconv(.c) c_int {
    var now = arg_now;
    _ = &now;
    var rv: c_int = 1;
    _ = &rv;
    if (!(now != null) or ((now.*.visited & @as(c_int, 8)) != 0)) {
        return rv;
    }
    now.*.visited |= 8;
    if (now.*.n != null) {
        rv = merge_constraint(now, now.*.n.*.succ);
    } else {
        rv =
        @intFromBool((merge_constraint(now,
        now.*.lft) != 0) and (merge_constraint(now,
        now.*.rgt) != 0));
    }
    return rv;
}
pub fn show_fsm() callconv(.c) void {
    var fd: [*c]FILE = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
    _ = &fd;
    if (!(fd != null)) {
        _ = fprintf(stderr, "cannot create '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        return;
    }
    _ = fprintf(fd, "digraph re {\n");
    _ = fprintf(fd, "\tnode [margin=0 fontsize=8];\n");
    _ = fprintf(fd, "\tstart [shape=plaintext];\n");
    _ = fprintf(fd, "\taccept [shape=doublecircle label=\"accept (%d)\"];\n", Seq + @as(c_int, 1));
    _ = fprintf(fd, "\tstart -> N%d;\n", nd_stack.*.seq);
    show_state(fd, nd_stack);
    _ = fprintf(fd, "}\n");
    _ = fclose(fd);
    if ((preserve != 0) and !(json_format != 0)) {
        _ = printf("wrote '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
    }
    if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {
        perror(@ptrCast(@alignCast(&ShowDot)));
    }
}
pub fn to_expand(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if ((t != null) and !((t.*.visited & @as(c_int, 4)) != 0)) {
        t.*.pend = expand_q;
        expand_q = t;
    }
}
pub fn add_token(arg_s: [*c]u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var n: [*c]Node = undefined;
    _ = &n;
    if (false and (strcmp(s, "^") == @as(c_int, 0))) {
        te_error("invalid use of ^");
    }
    {
        n = tokens;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.type > @as(c_int, 513)) and (strcmp(n.*.tok, s) == @as(c_int, 0))) {
                return n.*.type;
            }
        }
    }
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Node), 91)));
    n.*.type = @as(c_int, 513) + (blk: {
        const ref = &nrtok;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    n.*.tok = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 91)));
    _ = strcpy(n.*.tok, s);
    n.*.nxt = tokens;
    tokens = n;
    return n.*.type;
}
pub fn nnode(arg_op: c_int, arg_s: [*c]u8) callconv(.c) void {
    var op = arg_op;
    _ = &op;
    var s = arg_s;
    _ = &s;
    var t: [*c]Node = undefined;
    _ = &t;
    t = @ptrCast(@alignCast(emalloc(@sizeOf(Node), 92)));
    t.*.type = op;
    if (s != null) {
        t.*.tok = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 92)));
        _ = strcpy(t.*.tok, s);
    }
    if (!(rev_end != null)) {
        rev_pol = blk: {
            const tmp = t;
            rev_end = tmp;
            break :blk tmp;
        };
    } else {
        rev_end.*.nxt = t;
        rev_end = t;
    }
}
pub fn emit_operator(arg_op: c_int) callconv(.c) void {
    var op = arg_op;
    _ = &op;
    nnode(op, null);
}
pub fn emit_operand(arg_n: c_int, arg_s: [*c]u8) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    nnode(n, s);
}
pub fn show_re() callconv(.c) void {
    var t: [*c]Node = undefined;
    _ = &t;
    {
        t = rev_pol;
        while (t != null) : (t = t.*.nxt) {
            if (t.*.tok != null) {
                _ = printf("%s ", t.*.tok);
            } else if (t.*.type != @as(c_int, 512)) {
                _ = printf("%c ", t.*.type);
            } else {
                _ = printf(". ");
            }
        }
    }
    _ = printf("\n");
}
pub fn higher_precedence(arg_a: c_int, arg_b: c_int) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    blk: {
        switch (a) {
            @as(c_int, '(') => {
                break :blk;
            },
            @as(c_int, ')') => {
                return 1;
            },
            @as(c_int, '*'), @as(c_int, '+'), @as(c_int, '?') => {
                return @intFromBool((b == @as(c_int, 512)) or (b == @as(c_int, '|')));
            },
            @as(c_int, 512) => {
                return @intFromBool(b == @as(c_int, '|'));
            },
            @as(c_int, '|') => {
                break :blk;
            },
            else => {
                te_error("cannot happen, precedence");
                break :blk;
            },
        }
    }
    return 0;
}
pub fn is_metasymbol(arg_b: u8) callconv(.c) c_int {
    var b = arg_b;
    _ = &b;
    blk: {
        switch (@as(c_int, b)) {
            @as(c_int, '('), @as(c_int,
        ')'), @as(c_int, '*'), @as(c_int,
        '+'), @as(c_int, '?'), @as(c_int,
        '|'), @as(c_int, '.') => {
                return 1;
            },
            else => {
                break :blk;
            },
        }
    }
    return 0;
}
pub fn new_operand(arg_s: [*c]u8) callconv(.c) [*c]u8 {
    var s = arg_s;
    _ = &s;
    var tmp: u8 = undefined;
    _ = &tmp;
    var b: [*c]u8 = s;
    _ = &b;
    if (@as(c_int, s.*) == @as(c_int, '.')) {
        b += 1;
    } else {
        if ((@as(c_int, b.*) == @as(c_int,
        '[')) or ((@as(c_int, b.*) == @as(c_int,
        '^')) and (@as(c_int, (b + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '['))))
        {
            while ((@as(c_int, b.*)
        != @as(c_int, ']')) and (@as(c_int,
        b.*) != @as(c_int, '\x00'))) {
                if (@as(c_int, b.*) == @as(c_int, '\\')) {
                    b += 1;
                }
                b += 1;
            }
            if (@as(c_int, b.*) == @as(c_int, '\x00')) {
                te_error("missing ]");
            }
            b += 1;
        } else while (((@as(c_int,
        b.*) != @as(c_int, '\x00')) and (@as(c_int,
        b.*) != @as(c_int, ' '))) and (@as(c_int,
        b.*) != @as(c_int, '\t'))) {
            if (!(is_metasymbol(b.*) != 0)) {
                if (@as(c_int, b.*) == @as(c_int, '\\')) {
                    b += 1;
                }
                b += 1;
            } else {
                break;
            }
        }
    }
    tmp = b.*;
    b.* = '\x00';
    emit_operand(add_token(s), s);
    b.* = tmp;
    return blk: {
        const ref = &b;
        ref.* -= 1;
        break :blk ref.*;
    };
}
pub fn new_operator(arg_s: c_int) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "new_operator".*;
    };
    _ = &static_local___func__;
    var e: [*c]Op_Stack = undefined;
    _ = &e;
    if (s == @as(c_int, ')')) {
        while ((op_stack != null) and (op_stack.*.op != @as(c_int, '('))) {
            emit_operator(op_stack.*.op);
            op_stack = op_stack.*.lst;
        }
        if (op_stack != null) {
            _ = (op_stack.*.op == @as(c_int, '(')) or ((blk: {
                __assert_fail("op_stack->op == '('",
        "reference/upstream/src/cobra_te.c",
        588, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            op_stack = op_stack.*.lst;
        }
    } else {
        e = @ptrCast(@alignCast(emalloc(@sizeOf(Op_Stack), 93)));
        e.*.op = s;
        while ((op_stack != null) and (higher_precedence(op_stack.*.op, s) != 0)) {
            emit_operator(op_stack.*.op);
            op_stack = op_stack.*.lst;
        }
        if (!(op_stack != null)) {
            op_stack = e;
        } else {
            e.*.lst = op_stack;
            op_stack = e;
        }
    }
}
pub fn soe(arg_s: [*c]u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    s += 1;
    while ((@as(c_int, s.*) == @as(c_int, ' ')) or (@as(c_int, s.*) == @as(c_int, '\t'))) {
        s += 1;
    }
    return @intFromBool(!((((((@as(c_int,
    s.*) == @as(c_int, '\x00')) or (@as(c_int,
    s.*) == @as(c_int, '*'))) or (@as(c_int,
    s.*) == @as(c_int, '+'))) or (@as(c_int,
    s.*) == @as(c_int, '?'))) or (@as(c_int,
    s.*) == @as(c_int, '|'))) or (@as(c_int,
    s.*) == @as(c_int, ')'))));
}
pub fn reverse_polish(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
        blk: {
            switch (@as(c_int, s.*)) {
                @as(c_int, '('), @as(c_int, '|') => {
                    new_operator(s.*);
                    break :blk;
                },
                @as(c_int, '*') => {
                    while (@as(c_int,
        (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '*')) {
                        s += 1;
                    }
                    new_operator(s.*);
                    if (soe(s) != 0) {
                        new_operator(512);
                    }
                    break :blk;
                },
                @as(c_int, '+'), @as(c_int, '?'), @as(c_int, ')') => {
                    new_operator(s.*);
                    if (soe(s) != 0) {
                        new_operator(512);
                    }
                    break :blk;
                },
                @as(c_int, ' '), @as(c_int, '\t') => {
                    break :blk;
                },
                else => {
                    s = new_operand(s);
                    if (soe(s) != 0) {
                        new_operator(512);
                    }
                    break :blk;
                },
            }
        }
    }
    while (op_stack != null) {
        emit_operator(op_stack.*.op);
        op_stack = op_stack.*.lst;
    }
}
pub fn mk_el(arg_n: [*c]Node, arg_caller: [*c]u8) callconv(.c) [*c]Nd_Stack {
    var n = arg_n;
    _ = &n;
    var caller = arg_caller;
    _ = &caller;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    t = @ptrCast(@alignCast(emalloc(@sizeOf(Nd_Stack), 94)));
    t.*.seq = blk: {
        const ref = &Seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    };
    t.*.n = n;
    if (verbose > @as(c_int, 1)) {
        _ =
        printf("---mk_el %d -- tok '%s' typ %d (%s)\n",
        t.*.seq, if (t.*.n != null) t.*.n.*.tok
        else @as([*c]u8, @constCast("---")),
        if (t.*.n != null) t.*.n.*.type else
        @as(c_int, 0), caller);
    }
    return blk: { const __zibra_post = t;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn push(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    t.*.nxt = nd_stack;
    nd_stack = t;
    if (verbose > @as(c_int, 1)) {
        _ =
        printf("\tpush (%s)\t<seq %d succ %d, r %d, l %d>\n",
        if (t.*.n != null) t.*.n.*.tok else
        @as([*c]u8, @constCast("---")), t.*.seq,
        if ((t.*.n != null) and (t.*.n.*.succ
        != null)) t.*.n.*.succ.*.seq else
        @as(c_int, 0), if (t.*.rgt != null)
        t.*.rgt.*.seq else @as(c_int, 0),
        if (t.*.lft != null) t.*.lft.*.seq
        else @as(c_int, 0));
    }
}
pub fn strip_backslash(arg_n: [*c]Node) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var q: [*c]u8 = undefined;
    _ = &q;
    var p: [*c]u8 = n.*.tok;
    _ = &p;
    if (@as(c_int, p.*) != @as(c_int, '/')) while (p != null) {
        q = blk: {
            const ref = &p;
            ref.* += 1;
            break :blk ref.*;
        };
        if ((@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(q, "\\+");
            p = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) or (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(q, "\\*");
            p = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null))) {
            _ = strcpy(p, p + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
        }
    };
}
pub fn push_node(arg_n: [*c]Node) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    strip_backslash(n);
    t = mk_el(n, @as([*c]u8, @constCast("push_node")));
    push(t);
}
pub fn pop() callconv(.c) [*c]Nd_Stack {
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    if (!(nd_stack != null)) {
        te_error("cannot happen, nd_stack (did you forget to escape meta-symbols?)");
    }
    t = nd_stack;
    nd_stack = nd_stack.*.nxt;
    t.*.nxt = null;
    if ((verbose > @as(c_int, 1)) and (t.*.n != null)) {
        _ =
        printf("\tpop (%s) <seq %d succ %d>\n",
        t.*.n.*.tok, t.*.seq, if (t.*.n.*.succ
        != null) t.*.n.*.succ.*.seq else
        @as(c_int, 0));
    }
    return t;
}
pub fn push_or(arg_a: [*c]Nd_Stack, arg_b: [*c]Nd_Stack) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    t = mk_el(null, @as([*c]u8, @constCast("push_or")));
    t.*.lft = a;
    t.*.rgt = b;
    push(t);
}
pub fn clear_visit(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if (t != null) {
        if (verbose > @as(c_int, 1)) {
            _ = printf("---clear-visit %d\n", t.*.seq);
        }
        t.*.visited = 0;
        clear_visit(t.*.lft);
        clear_visit(t.*.rgt);
    }
}
pub fn loop_back(arg_a: [*c]Nd_Stack, arg_t: [*c]Nd_Stack, arg_caller: c_int) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var t = arg_t;
    _ = &t;
    var caller = arg_caller;
    _ = &caller;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "loop_back".*;
    };
    _ = &static_local___func__;
    _ = (@as(?*anyopaque, @ptrCast(@alignCast(a))) != @as(?*anyopaque, null)) or ((blk: {
        __assert_fail("a != NULL",
        "reference/upstream/src/cobra_te.c",
        803, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (verbose > @as(c_int, 1)) {
        _ = printf("---connect %d '%s' (succ %d) -> %d " ++
        "(succ %d) <caller %d>\n",
        a.*.seq, if (a.*.n != null) a.*.n.*.tok
        else @as([*c]u8, @constCast("")),
        if ((a.*.n != null) and (a.*.n.*.succ
        != null)) a.*.n.*.succ.*.seq else
        @as(c_int, 0), if (t != null) t.*.seq
        else @as(c_int, 0), if ((t.*.n !=
        null) and (t.*.n.*.succ != null))
        t.*.n.*.succ.*.seq else @as(c_int,
        0), caller);
    }
    if ((a.*.visited & @as(c_int, 2)) != 0) {
        if (verbose > @as(c_int, 1)) {
            _ = printf("!\t%d previously visited!\n", a.*.seq);
        }
        return;
    }
    a.*.visited |= 2;
    if (a.*.n != null) {
        if (!(a.*.n.*.succ != null)) {
            a.*.n.*.succ = t;
            if (verbose > @as(c_int, 1)) {
                _ = printf("=\t%d successor is now %d\n", a.*.seq, t.*.seq);
            }
        } else {
            var z: c_int = a.*.seq;
            _ = &z;
            if (verbose > @as(c_int, 1)) {
                _ = printf(">\t%d has successor %d, find tail\n", z, a.*.n.*.succ.*.seq);
            }
            var cntr: c_int = 0;
            _ = &cntr;
            while (((a != null) and ((a.*.rgt != null) or (a.*.n != null))) and ((blk: {
                const ref = &cntr;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }) < @as(c_int, 100))) {
                if (a.*.rgt != null) {
                    a = a.*.rgt;
                } else if ((a.*.n != null) and (a.*.n.*.succ != null)) {
                    a = a.*.n.*.succ;
                } else if (a.*.n != null) {
                    if (a.*.seq != t.*.seq) {
                        a.*.n.*.succ = t;
                    }
                    return;
                } else if (a.*.seq == z) {
                    _ = fprintf(stderr, "error: loopback cycle on S%d\n", z);
                    return;
                }
            }
            if (!(a != null) or (cntr >= @as(c_int, 100))) {
                _ = fprintf(stderr, "error: cannot find end of chain, fsm incomplete (%d)\n", cntr);
                return;
            }
        }
    } else {
        _ = (@as(?*anyopaque, @ptrCast(@alignCast(a.*.lft))) != @as(?*anyopaque, null)) or ((blk: {
            __assert_fail("a->lft != NULL",
        "reference/upstream/src/cobra_te.c",
        861, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
        if (verbose > @as(c_int, 1)) {
            _ = printf("Cnode -- loopback lft\n");
        }
        loop_back(a.*.lft, t, 2);
        if (verbose > @as(c_int, 1)) {
            _ = printf("Cnode -- return from loopback lft\n");
        }
        if (!(a.*.rgt != null)) {
            a.*.rgt = t;
            if (verbose > @as(c_int, 1)) {
                _ =
        printf("Cnode\t-- %d attached to rgt of %d\n",
        if (t != null) t.*.seq else -@as(c_int,
        1), a.*.seq);
            }
        } else {
            if (a.*.rgt.*.seq == t.*.seq) {
                if (verbose > @as(c_int, 1)) {
                    _ = printf("Cnode -- %d rgt already set correctly to %d\n", a.*.seq, t.*.seq);
                }
                return;
            }
            if (verbose > @as(c_int, 1)) {
                _ = printf("Cnode -- loopback rgt\n");
            }
            if (verbose > @as(c_int, 1)) {
                _ = printf("Cnode\t-- %d rgt already set to %d, " ++
        "loopback rgt (wanted %d %p)\n",
        a.*.seq, a.*.rgt.*.seq, t.*.seq,
        @as(?*anyopaque, @ptrCast(@alignCast(a.*.rgt.*.pend))));
            }
            loop_back(a.*.rgt, t, 3);
            if (verbose > @as(c_int, 1)) {
                _ = printf("Cnode -- return from loopback rgt\n");
            }
            if (verbose > @as(c_int, 1)) {
                _ = printf("\tCnode -- return from loopback rgt\n");
            }
        }
    }
}
pub fn push_star(arg_a: [*c]Nd_Stack) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    clear_visit(a);
    t = mk_el(null, @as([*c]u8, @constCast("push_star")));
    loop_back(a, t, 4);
    t.*.lft = a;
    t.*.rgt = null;
    push(t);
}
pub fn epsilon() callconv(.c) [*c]Nd_Stack {
    var t: [*c]Nd_Stack = undefined;
    _ = &t;
    t = mk_el(@ptrCast(@alignCast(emalloc(@sizeOf(Node), 95))), @as([*c]u8, @constCast("epsilon")));
    t.*.n.*.type = add_token(@as([*c]u8, @constCast("epsilon")));
    t.*.n.*.tok = @as([*c]u8, @constCast(""));
    return blk: { const __zibra_post = t;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn prep_transitions(arg_t: [*c]Nd_Stack, arg_src: c_int, arg_special: c_int) callconv(.c) void {
var __zibra_v8801_t: @TypeOf(arg_t) = undefined;
var __zibra_v8807_src: @TypeOf(arg_src) = undefined;
var __zibra_v8813_special: @TypeOf(arg_special) = undefined;
var __zibra_v8821_s: [*c]u8 = undefined;
var __zibra_v8828_dst: c_int = undefined;
var __zibra_v8835_match: c_int = undefined;
var __zibra_pc: usize = 42;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
to_expand(__zibra_v8801_t.*.n.*.succ);
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
mk_trans(__zibra_v8807_src, 1, null, __zibra_v8828_dst, __zibra_v8801_t.*.cond);
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
mk_trans(__zibra_v8807_src, __zibra_v8835_match,
__zibra_v8821_s, __zibra_v8828_dst,
__zibra_v8801_t.*.cond);
__zibra_pc = 1; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (strcmp(__zibra_v8821_s, ".") == @as(c_int, 0)) 2 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v8828_dst = __zibra_v8813_special;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc = if (__zibra_v8813_special != 0) 5 else 4; continue :__zibra_machine;
},
7 => {
__zibra_v8828_dst =
if (__zibra_v8801_t.*.n.*.succ !=
null) __zibra_v8801_t.*.n.*.succ.*.seq
else Seq + @as(c_int, 1);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v8821_s += 1;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if ((@as(c_int, __zibra_v8821_s.*)
== @as(c_int, '\\')) and (@as(c_int,
(__zibra_v8821_s + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
@as(c_int, '"'))) 8 else 7; continue
:__zibra_machine;
},
10 => {
te_error("cannot negate '.'");
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v8835_match = 0;
__zibra_pc = 9; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if (@as(c_int, __zibra_v8821_s.*)
== @as(c_int, '.')) 10 else 11; continue
:__zibra_machine;
},
13 => {
__zibra_v8821_s += 1;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if (@as(c_int, __zibra_v8821_s.*)
== @as(c_int, '^')) 13 else 9; continue
:__zibra_machine;
},
15 => {
@"noreturn"();
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
memusage();
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = fprintf(stderr, "cobra: bad expression\n");
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (!(__zibra_v8821_s != null)) 17 else 14; continue :__zibra_machine;
},
19 => {
__zibra_v8821_s = __zibra_v8801_t.*.n.*.tok;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = 30; continue :__zibra_machine;

},
21 => {
__zibra_v8801_t = __zibra_v8801_t.*.rgt;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
mk_trans(__zibra_v8807_src, 0, null, Seq + @as(c_int, 1), __zibra_v8801_t.*.cond);
__zibra_pc = 0; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (__zibra_v8801_t.*.rgt != null) 21 else 22; continue :__zibra_machine;
},
24 => {
__zibra_v8813_special = 0;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
prep_transitions(__zibra_v8801_t.*.lft, __zibra_v8807_src, __zibra_v8813_special);
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v8813_special = __zibra_v8807_src;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = printf("Cnode Pair S%d S%d\n", __zibra_v8801_t.*.seq, __zibra_v8801_t.*.lft.*.seq);
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_pc = if (verbose > @as(c_int, 1)) 27 else 26; continue :__zibra_machine;
},
29 => {
__zibra_pc =
if ((__zibra_v8801_t.*.lft != null)
and (__zibra_v8801_t.*.lft.*.lft
!= null)) 28 else 25; continue :__zibra_machine;
},
30 => {
__zibra_pc = if (__zibra_v8801_t.*.n != null) 19 else 29; continue :__zibra_machine;
},
31 => {
_ = &__zibra_v8835_match;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v8835_match = 1;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
_ = &__zibra_v8828_dst;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v8828_dst = undefined;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
_ = &__zibra_v8821_s;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v8821_s = undefined;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
_ = &__zibra_v8813_special;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_v8813_special = arg_special;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = &__zibra_v8807_src;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v8807_src = arg_src;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
_ = &__zibra_v8801_t;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v8801_t = arg_t;
__zibra_pc = 41; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn prep_state(arg_t: [*c]Nd_Stack) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "prep_state".*;
    };
    _ = &static_local___func__;
    _ = (t != null) or ((blk: {
        __assert_fail("t", "reference/upstream/src/cobra_te.c",
        994, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if ((t.*.visited & @as(c_int, 4)) != 0) {
        return;
    }
    t.*.visited |= 4;
    prep_transitions(t, t.*.seq, 0);
}
pub fn prep_initial(arg_t: [*c]Nd_Stack, arg_into: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into < @as(c_int, 3));
    var t = arg_t;
    _ = &t;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [12:0]u8 = "prep_initial".*;
    };
    _ = &static_local___func__;
    var idone: c_int = 0;
    _ = &idone;
    _ = !(t.*.n != null) or ((blk: {
        __assert_fail("!t->n", "reference/upstream/src/cobra_te.c",
        1006, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (t.*.lft.*.n != null) {
        mk_active(null, null, t.*.seq, t.*.seq, into, ix);
        idone += 1;
    } else {
        prep_initial(t.*.lft, into, ix);
    }
    if (t.*.rgt != null) {
        if (t.*.rgt.*.n != null) {
            if (!(idone != 0)) {
                mk_active(null, null, t.*.seq, t.*.seq, into, ix);
            }
        } else {
            prep_initial(t.*.rgt, into, ix);
        }
    } else {
        mk_active(null, null, Seq + @as(c_int, 1), Seq + @as(c_int, 1), into, ix);
    }
}
pub fn clone_node(arg_t: [*c]Node) callconv(.c) [*c]Node {
    var t = arg_t;
    _ = &t;
    var e: [*c]Node = undefined;
    _ = &e;
    if (!(t != null)) {
        return null;
    }
    e = @ptrCast(@alignCast(emalloc(@sizeOf(Node), 96)));
    e.*.type = t.*.type;
    e.*.tok = t.*.tok;
    e.*.succ = clone_nd_stack(t.*.succ);
    return e;
}
pub fn clone_nd_stack(arg_t: [*c]Nd_Stack) callconv(.c) [*c]Nd_Stack {
    var t = arg_t;
    _ = &t;
    var n: [*c]Nd_Stack = undefined;
    _ = &n;
    if (!(t != null)) {
        return null;
    }
    if (verbose != 0) {
        _ = printf("---clone stack (creating seq %d)\n", Seq);
    }
    if (t.*.cloned != 0) {
        return t;
    }
    t.*.cloned += 1;
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Nd_Stack), 97)));
    n.*.seq = blk: {
        const ref = &Seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    };
    n.*.n = clone_node(t.*.n);
    n.*.lft = clone_nd_stack(t.*.lft);
    n.*.rgt = clone_nd_stack(t.*.rgt);
    return n;
}
pub fn thompson(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var re: [*c]Node = undefined;
    _ = &re;
    var re_nxt: [*c]Node = undefined;
    _ = &re_nxt;
    var a: [*c]Nd_Stack = undefined;
    _ = &a;
    var b: [*c]Nd_Stack = undefined;
    _ = &b;
    reverse_polish(s);
    if (verbose > @as(c_int, 2)) {
        show_re();
        return;
    }
    {
        re = rev_pol;
        while (re != null) : (re = re_nxt) {
            re_nxt = re.*.nxt;
            re.*.nxt = null;
            if (verbose > @as(c_int, 1)) {
                blk: {
                    switch (re.*.type) {
                        @as(c_int, '*'), @as(c_int, '+'), @as(c_int, '?'), @as(c_int, '|') => {
                            _ = printf("<'%c'>\n", re.*.type);
                            break :blk;
                        },
                        @as(c_int, 512) => {
                            _ = printf("<'CONCAT'>\n");
                            break :blk;
                        },
                        else => {
                            break :blk;
                        },
                    }
                }
            }
            blk: {
                switch (re.*.type) {
                    @as(c_int, '|') => {
                        a = pop();
                        b = pop();
                        push_or(a, b);
                        break :blk;
                    },
                    @as(c_int, '*') => {
                        a = pop();
                        push_star(a);
                        break :blk;
                    },
                    @as(c_int, '+') => {
                        a = pop();
                        b = clone_nd_stack(a);
                        push_star(b);
                        b = pop();
                        clear_visit(a);
                        loop_back(a, b, 5);
                        push(a);
                        break :blk;
                    },
                    @as(c_int, '?') => {
                        a = pop();
                        push_or(a, epsilon());
                        break :blk;
                    },
                    @as(c_int, 512) => {
                        a = pop();
                        b = pop();
                        clear_visit(b);
                        loop_back(b, a, 6);
                        push(b);
                        break :blk;
                    },
                    else => {
                        push_node(re);
                        break :blk;
                    },
                }
            }
        }
    }
}
pub fn mk_fsa() callconv(.c) void {
    const static_local___func__ = struct {
        const __func__: [6:0]u8 = "mk_fsa".*;
    };
    _ = &static_local___func__;
    var p: [*c]Nd_Stack = undefined;
    _ = &p;
    var cnt: c_int = 0;
    _ = &cnt;
    var ix: c_int = undefined;
    _ = &ix;
    mk_states(Seq + @as(c_int, 1));
    to_expand(nd_stack);
    while (expand_q != null) {
        p = expand_q;
        if (((p.*.pend != null) and
        (p.*.seq == p.*.pend.*.seq)) and
        (p.*.pend.*.visited == @as(c_int,
        4))) {
            expand_q = null;
            if (verbose != 0) {
                _ = printf("===>glitch in the matrix S%d\n", p.*.seq);
            }
            p.*.pend.*.visited &= ~@as(c_int, 4);
            prep_state(p.*.pend);
            break;
        }
        expand_q = p.*.pend;
        prep_state(p);
        cnt += 1;
        _ = (cnt < @as(c_int, 10000)) or ((blk: {
            __assert_fail("cnt < 10000",
        "reference/upstream/src/cobra_te.c",
        1160, @ptrCast(@alignCast(&static_local___func__.__func__)));
            break :blk 0;
        }) != 0);
    }
    if (nd_stack.*.n != null) {
        {
            ix = 0;
            while (ix < Ncore) : (ix += 1) {
                mk_active(null, null, 1, 1, 0, ix);
            }
        }
    } else {
        {
            ix = 0;
            while (ix < Ncore) : (ix += 1) {
                prep_initial(nd_stack, 0, ix);
            }
        }
    }
}
pub fn mk_states(arg_nr: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_nr > 0);
    @import("std").debug.assert(arg_nr == Seq + @as(c_int, 1));
    var nr = arg_nr;
    _ = &nr;
    var i: c_int = undefined;
    _ = &i;
    var ix: c_int = undefined;
    _ = &ix;
    nr_states = nr;
    states =
    @ptrCast(@alignCast(emalloc(@sizeOf(State)
    *% @as(c_ulong, @bitCast(@as(c_long,
    nr + @as(c_int, 1)))), 98)));
    states[@bitCast(@as(isize, @intCast(nr)))].accept = 1;
    {
        i = 0;
        while (i <= nr) : (i += 1) {
            states[@bitCast(@as(isize, @intCast(i)))].seq = i;
            states[@bitCast(@as(isize,
        @intCast(i)))].bindings = @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf([*c]Store), 98)));
        }
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot = @ptrCast(@alignCast(emalloc(@sizeOf(
        [*c]Snapshot) *% @as(c_ulong, @bitCast(@as(c_long,
        nr + @as(c_int, 1)))), 98)));
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snap_pop = @ptrCast(@alignCast(emalloc(@sizeOf(
        [*c]Snapshot) *% @as(c_ulong, @bitCast(@as(c_long,
        nr + @as(c_int, 1)))), 98)));
            {
                i = 0;
                while (i < (nr + @as(c_int, 1))) : (i += 1) {
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(i)))] = @ptrCast(@alignCast(emalloc(@sizeOf(Snapshot),
        98)));
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snap_pop[@bitCast(@as(isize,
        @intCast(i)))] = @ptrCast(@alignCast(emalloc(@sizeOf(Snapshot),
        98)));
                }
            }
        }
    }
}
pub fn copy_snapshot(arg_from: c_int, arg_into: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_from >= 0);
    @import("std").debug.assert(arg_from <= Seq + @as(c_int, 1));
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into <= Seq + @as(c_int, 1));
    var from = arg_from;
    _ = &from;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [13:0]u8 = "copy_snapshot".*;
    };
    _ = &static_local___func__;
    if (from == into) {
        return;
    }
    _ = ((from >= @as(c_int, 0)) and (from <= (Seq + @as(c_int, 1)))) or ((blk: {
        __assert_fail("from >= 0 && from <= Seq+1",
        "reference/upstream/src/cobra_te.c",
        1202, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = ((into >= @as(c_int, 0)) and (into <= (Seq + @as(c_int, 1)))) or ((blk: {
        __assert_fail("into >= 0 && into <= Seq+1",
        "reference/upstream/src/cobra_te.c",
        1203, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = memcpy(@ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snapshot
    [@bitCast(@as(isize, @intCast(into)))])),
    @ptrCast(@alignCast(thrl[@bitCast(@as(isize,
    @intCast(ix)))].snapshot[@bitCast(@as(isize,
    @intCast(from)))])), @sizeOf(Snapshot));
}
pub fn new_range(arg_s: [*c]u8, arg_r: [*c]Range) callconv(.c) [*c]Range {
    var s = arg_s;
    _ = &s;
    var r = arg_r;
    _ = &r;
    var n: [*c]Range = undefined;
    _ = &n;
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Range), 99)));
    n.*.pat = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 99)));
    _ = strcpy(n.*.pat, s);
    n.*.@"or" = r;
    {
        var q: [*c]u8 = s;
        _ = &q;
        while (@as(c_int, q.*) != @as(c_int, '\x00')) {
            if (((@as(c_int, q.*)
        == @as(c_int, ':')) and ((if (false)
        isalpha(@as(uchar, (q - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*)) else @intFromBool(((@as(c_uint,
        @as(uchar, (q - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) |
        @as(c_uint, 32)) -% @as(c_uint, 'a'))
        < @as(c_uint, 26))) != 0)) and (((if
        (false) isalpha(@as(uchar, (q + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*)) else @intFromBool(((@as(c_uint,
        @as(uchar, (q + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) |
        @as(c_uint, 32)) -% @as(c_uint, 'a'))
        < @as(c_uint, 26))) != 0) or (@as(c_int,
        (q + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '@')))) {
                _ = fprintf(stderr, "error: cannot use bound var defs inside a [ ... ] range\n");
                nerrors += 1;
            }
            q += 1;
        }
    }
    return blk: { const __zibra_post = n;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn range(arg_s: [*c]u8) callconv(.c) [*c]Range {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [5:0]u8 = "range".*;
    };
    _ = &static_local___func__;
    var r: [*c]Range = null;
    _ = &r;
    var a: [*c]u8 = undefined;
    _ = &a;
    var b: [*c]u8 = undefined;
    _ = &b;
    var c: u8 = undefined;
    _ = &c;
    _ = (@as(c_int, s.*) == @as(c_int, '[')) or ((blk: {
        __assert_fail("*s == '['",
        "reference/upstream/src/cobra_te.c",
        1242, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        b = s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        while (true) : (b += 1) {
            while ((@as(c_int, b.*) == @as(c_int, ' ')) or (@as(c_int, b.*) == @as(c_int, '\t'))) {
                b += 1;
            }
            a = b;
            while ((((@as(c_int,
        b.*) != @as(c_int, ' ')) and (@as(c_int,
        b.*) != @as(c_int, '\t'))) and (@as(c_int,
        b.*) != @as(c_int, ']'))) and (@as(c_int,
        b.*) != @as(c_int, '\x00'))) {
                b += 1;
            }
            if (b > a) {
                c = b.*;
                b.* = '\x00';
                r = new_range(a, r);
                (blk: {
                    const ref = &b;
                    const tmp = ref.*;
                    ref.* -= 1;
                    break :blk tmp;
                }).* = c;
            } else {
                break;
            }
        }
    }
    return r;
}
pub fn mk_trans(arg_src: c_int, arg_match:
c_int, arg_pat: [*c]u8, arg_dest:
c_int, arg_cond: c_int) callconv(.c)
void {
    @import("std").debug.assert(arg_src >= 0);
    @import("std").debug.assert(arg_src < nr_states);
    var src = arg_src;
    _ = &src;
    var match = arg_match;
    _ = &match;
    var pat = arg_pat;
    _ = &pat;
    var dest = arg_dest;
    _ = &dest;
    var cond = arg_cond;
    _ = &cond;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "mk_trans".*;
    };
    _ = &static_local___func__;
    var t: [*c]Trans = undefined;
    _ = &t;
    var b: [*c]u8 = undefined;
    _ = &b;
    var g: [*c]u8 = undefined;
    _ = &g;
    _ = ((src >= @as(c_int, 0)) and (src < nr_states)) or ((blk: {
        __assert_fail("src >= 0 && src < nr_states",
        "reference/upstream/src/cobra_te.c",
        1272, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = (@as(?*anyopaque, @ptrCast(@alignCast(states))) != @as(?*anyopaque, null)) or ((blk: {
        __assert_fail("states != NULL",
        "reference/upstream/src/cobra_te.c",
        1273, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    t = @ptrCast(@alignCast(emalloc(@sizeOf(Trans), 100)));
    if (((pat != null) and (@as(c_int,
    pat.*) != @as(c_int, '['))) and (@as(?*anyopaque,
    @ptrCast(@alignCast(blk: {
        const tmp = strchr(pat, ':');
        b = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null))) {
        if ((b > pat) and (@as(c_int,
        (b - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\\'))) {
            var n: c_int = @bitCast(@as(c_uint, @truncate(strlen(pat) +% @as(usize, 1))));
            _ = &n;
            g =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, n))) *% @sizeOf(u8),
        101)));
            (b - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = '\x00';
            _ = strncpy(g, pat, @bitCast(@as(c_long, n)));
            _ = strncat(g, b, @bitCast(@as(c_long, n)));
            pat = g;
        } else if (@as(c_int, (b
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '\x00')) {
            if (b == pat) {
                pat = b + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
                t.*.recall = pat;
            } else {
                (blk: {
                    const ref = &b;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).* = '\x00';
                t.*.saveas = pat;
                pat = b;
            }
        }
    }
    if (((pat != null) and (@as(c_int,
    pat.*) == @as(c_int, '/'))) and (strlen(pat)
    > @as(usize, 1))) {
        t.*.t = te_regstart(pat + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), 1, 0);
        if (!(t.*.t != null)) {
            return;
        }
    }
    if ((pat != @as([*c]u8, @ptrFromInt(@as(usize,
    @intCast(@as(c_int, 0)))))) and (strcmp(pat,
    "|\\|") == @as(c_int, 0))) {
        _ = strcpy(pat, "||");
    }
    t.*.cond = cond;
    t.*.match = match;
    t.*.pat = pat;
    t.*.dest = dest;
    t.*.nxt = states[@bitCast(@as(isize, @intCast(src)))].trans;
    states[@bitCast(@as(isize, @intCast(src)))].trans = t;
    if ((pat != null) and (@as(c_int, pat.*) == @as(c_int, '['))) {
        t.*.@"or" = range(pat);
    }
    if (verbose > @as(c_int, 1)) {
        _ =
        printf("N%d - %s%s -> N%d;\n", src,
        if (match != 0) @as([*c]u8, @constCast(""))
        else @as([*c]u8, @constCast("!")),
        if (pat != null) pat else @as([*c]u8,
        @constCast("-nil-")), dest);
    }
}
pub fn get_store(arg_n: [*c]Store, arg_ix: c_int) callconv(.c) [*c]Store {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    var b: [*c]Store = undefined;
    _ = &b;
    if (thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored != null) {
        b = thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored;
        thrl[@bitCast(@as(isize,
        @intCast(ix)))].free_stored = thrl
        [@bitCast(@as(isize, @intCast(ix)))].free_stored.*.nxt;
        b.*.bdef = null;
        b.*.ref = null;
        b.*.aref = null;
    } else {
        b =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(Store),
        102) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(Store),
        ix, 102))))));
    }
    if (n != null) {
        b.*.name = n.*.name;
        b.*.text = n.*.text;
        b.*.bdef = n.*.bdef;
        b.*.ref = n.*.ref;
        b.*.aref = n.*.aref;
    }
    return blk: { const __zibra_post = b;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub export fn bound_prim(arg_s: [*c]const u8, arg_ix: c_int) [*c]Prim {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "bound_prim".*;
    };
    _ = &static_local___func__;
    var b: [*c]Store = undefined;
    _ = &b;
    _ = ((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        __assert_fail("ix >= 0 && ix < Ncore",
        "reference/upstream/src/cobra_te.c",
        1361, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (thrl != null) {
        b = thrl[@bitCast(@as(isize, @intCast(ix)))].e_bindings;
        while (b != null) : (b = b.*.nxt) {
            if (strcmp(s, b.*.name) == @as(c_int, 0)) {
                return b.*.bdef;
            }
        }
    }
    return null;
}
pub export fn bound_text(arg_s: [*c]const u8, arg_ix: c_int) [*c]u8 {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "bound_text".*;
    };
    _ = &static_local___func__;
    var b: [*c]Store = undefined;
    _ = &b;
    _ = (thrl != null) or ((blk: {
        __assert_fail("thrl", "reference/upstream/src/cobra_te.c",
        1374, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        b = thrl[@bitCast(@as(isize, @intCast(ix)))].e_bindings;
        while (b != null) : (b = b.*.nxt) {
            if (strcmp(s, b.*.name) == @as(c_int, 0)) {
                return b.*.text;
            }
        }
    }
    return @as([*c]u8, @constCast(""));
}
pub fn leave_state(arg_src: c_int, arg_into: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into < @as(c_int, 3));
    var src = arg_src;
    _ = &src;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "leave_state".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    var lc: [*c]List = null;
    _ = &lc;
    var b: [*c]Store = undefined;
    _ = &b;
    var nxt_b: [*c]Store = undefined;
    _ = &nxt_b;
    _ = (@as(?*anyopaque, @ptrCast(@alignCast(states))) != @as(?*anyopaque, null)) or ((blk: {
        __assert_fail("states != NULL",
        "reference/upstream/src/cobra_te.c",
        1387, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = ((into >= @as(c_int, 0)) and (into < @as(c_int, 3))) or ((blk: {
        __assert_fail("into >= 0 && into < 3",
        "reference/upstream/src/cobra_te.c",
        1388, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(into)))];
        while (c != null) : ({
            lc = c;
            c = c.*.nxt;
        }) {
            _ = (c.*.s != null) or ((blk: {
                __assert_fail("c->s",
        "reference/upstream/src/cobra_te.c",
        1391, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            if (c.*.s.*.seq != src) {
                continue;
            }
            {
                b = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = nxt_b) {
                    nxt_b = b.*.nxt;
                    b.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored;
                    thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored = b;
                }
            }
            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = null;
            if (c.*.s != (&states[@bitCast(@as(isize, @intCast(c.*.s.*.seq)))])) {
                c.*.s.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_state;
                thrl[@bitCast(@as(isize, @intCast(ix)))].free_state = c.*.s;
            }
            c.*.s = null;
            if (lc != null) {
                lc.*.nxt = c.*.nxt;
            } else {
                thrl[@bitCast(@as(isize,
        @intCast(ix)))].curstates[@bitCast(@as(isize,
        @intCast(into)))] = c.*.nxt;
            }
            c.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].freelist;
            thrl[@bitCast(@as(isize, @intCast(ix)))].freelist = c;
            break;
        }
    }
}
pub fn mk_active(arg_bnd: [*c]Store,
arg_new: [*c]Store, arg_orig: c_int,
arg_src: c_int, arg_into: c_int,
arg_ix: c_int) callconv(.c) void
{
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_orig >= 0);
    @import("std").debug.assert(arg_orig <= nr_states);
    @import("std").debug.assert(arg_into >= 0);
    @import("std").debug.assert(arg_into < @as(c_int, 3));
    var bnd = arg_bnd;
    _ = &bnd;
    var new = arg_new;
    _ = &new;
    var orig = arg_orig;
    _ = &orig;
    var src = arg_src;
    _ = &src;
    var into = arg_into;
    _ = &into;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "mk_active".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    var b: [*c]Store = undefined;
    _ = &b;
    var n: [*c]Store = undefined;
    _ = &n;
    _ = ((orig >= @as(c_int, 0)) and (orig <= nr_states)) or ((blk: {
        __assert_fail("orig >= 0 && orig <= nr_states",
        "reference/upstream/src/cobra_te.c",
        1432, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = ((src >= @as(c_int, 0)) and (src <= nr_states)) or ((blk: {
        __assert_fail("src >= 0 && src <= nr_states",
        "reference/upstream/src/cobra_te.c",
        1433, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = (@as(?*anyopaque, @ptrCast(@alignCast(states))) != @as(?*anyopaque, null)) or ((blk: {
        __assert_fail("states != NULL",
        "reference/upstream/src/cobra_te.c",
        1434, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = ((into >= @as(c_int, 0)) and (into < @as(c_int, 3))) or ((blk: {
        __assert_fail("into >= 0 && into < 3",
        "reference/upstream/src/cobra_te.c",
        1435, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    copy_snapshot(orig, src, ix);
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(into)))];
        while (c != null) : (c = c.*.nxt) {
            _ = (c.*.s != null) or ((blk: {
                __assert_fail("c->s",
        "reference/upstream/src/cobra_te.c",
        1440, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            if (c.*.s.*.seq == src) {
                if (!(bnd != null) and !(new != null)) {
                    return;
                }
                if (new != null) {
                    {
                        n = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                        while (n != null) : (n = n.*.nxt) {
                            if ((strcmp(new.*.name,
        n.*.name) == @as(c_int, 0)) and (strcmp(new.*.text,
        n.*.text) == @as(c_int, 0))) {
                                break;
                            }
                        }
                    }
                    if (!(n != null)) {
                        var x: [*c]Store = get_store(new, ix);
                        _ = &x;
                        x.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                        c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = x;
                    }
                }
                {
                    b = bnd;
                    while (b != null) : (b = b.*.nxt) {
                        {
                            n = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                            while (n != null) : (n = n.*.nxt) {
                                if
        ((strcmp(b.*.name, n.*.name) == @as(c_int,
        0)) and (strcmp(b.*.text, n.*.text)
        == @as(c_int, 0))) {
                                    break;
                                }
                            }
                        }
                        if (!(n != null)) {
                            var x: [*c]Store = get_store(b, ix);
                            _ = &x;
                            x.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = x;
                        }
                    }
                }
                return;
            }
        }
    }
    if (thrl[@bitCast(@as(isize, @intCast(ix)))].freelist != null) {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].freelist;
        thrl[@bitCast(@as(isize,
        @intCast(ix)))].freelist = thrl[@bitCast(@as(isize,
        @intCast(ix)))].freelist.*.nxt;
        c.*.nxt = null;
    } else {
        c =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(List),
        103) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(List),
        ix, 103))))));
    }
    if (!(bnd != null) and !(new != null)) {
        c.*.s = &states[@bitCast(@as(isize, @intCast(src)))];
    } else {
        var ns: [*c]State = undefined;
        _ = &ns;
        if (thrl[@bitCast(@as(isize, @intCast(ix)))].free_state != null) {
            c.*.s = thrl[@bitCast(@as(isize, @intCast(ix)))].free_state;
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].free_state = thrl[@bitCast(@as(isize,
        @intCast(ix)))].free_state.*.nxt;
            c.*.s.*.nxt = null;
        } else {
            c.*.s =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(State),
        104) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(State),
        ix, 104))))));
            c.*.s.*.bindings =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf([*c]Store), 104) else @as(?*anyopaque,
        @ptrCast(@alignCast(hmalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf([*c]Store), ix, 104))))));
        }
        ns = &states[@bitCast(@as(isize, @intCast(src)))];
        c.*.s.*.seq = ns.*.seq;
        c.*.s.*.accept = ns.*.accept;
        c.*.s.*.trans = ns.*.trans;
        c.*.s.*.nxt = ns.*.nxt;
        c.*.s.*.bindings[@bitCast(@as(isize,
        @intCast(ix)))] = ns.*.bindings[@bitCast(@as(isize,
        @intCast(ix)))];
        if (new != null) {
            n = get_store(new, ix);
            n.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = n;
        }
        {
            b = bnd;
            while (b != null) : (b = b.*.nxt) {
                n = get_store(b, ix);
                n.*.nxt = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = n;
            }
        }
    }
    c.*.nxt =
    thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
    [@bitCast(@as(isize, @intCast(into)))];
    thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(into)))] = c;
    if (verbose != 0) {
        list_states(@as([*c]u8, @constCast("\t\t\t")), into, ix);
    }
}
pub fn copy_list(arg_src: c_int, arg_ix: c_int, arg_dst: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_src >= 0);
    @import("std").debug.assert(arg_dst >= 0);
    @import("std").debug.assert(arg_dst < @as(c_int, 3));
    var src = arg_src;
    _ = &src;
    var ix = arg_ix;
    _ = &ix;
    var dst = arg_dst;
    _ = &dst;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "copy_list".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    _ = ((src >= @as(c_int, 0)) and (src < @as(c_int, 3))) or ((blk: {
        __assert_fail("src >= 0 && src < 3",
        "reference/upstream/src/cobra_te.c",
        1528, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(src)))];
        while (c != null) : (c = c.*.nxt) {
            mk_active(c.*.s.*.bindings
        [@bitCast(@as(isize, @intCast(ix)))],
        null, c.*.s.*.seq, c.*.s.*.seq, dst,
        ix);
        }
    }
}
pub fn free_list(arg_n: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_n >= 0);
    @import("std").debug.assert(arg_n < @as(c_int, 3));
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "free_list".*;
    };
    _ = &static_local___func__;
    var c: [*c]List = undefined;
    _ = &c;
    var nxt_s: [*c]List = undefined;
    _ = &nxt_s;
    var b: [*c]Store = undefined;
    _ = &b;
    var nxt_b: [*c]Store = undefined;
    _ = &nxt_b;
    _ = ((n >= @as(c_int, 0)) and (n < @as(c_int, 3))) or ((blk: {
        __assert_fail("n >= 0 && n < 3",
        "reference/upstream/src/cobra_te.c",
        1539, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    {
        c = thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(n)))];
        while (c != null) : (c = nxt_s) {
            nxt_s = c.*.nxt;
            c.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].freelist;
            thrl[@bitCast(@as(isize, @intCast(ix)))].freelist = c;
            {
                b = c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = nxt_b) {
                    nxt_b = b.*.nxt;
                    b.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored;
                    thrl[@bitCast(@as(isize, @intCast(ix)))].free_stored = b;
                }
            }
            c.*.s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = null;
            if ((states != null)
        and (c.*.s != (&states[@bitCast(@as(isize,
        @intCast(c.*.s.*.seq)))]))) {
                c.*.s.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].free_state;
                thrl[@bitCast(@as(isize, @intCast(ix)))].free_state = c.*.s;
            }
            c.*.s = null;
        }
    }
    thrl[@bitCast(@as(isize, @intCast(ix)))].curstates[@bitCast(@as(isize, @intCast(n)))] = null;
}
pub fn is_accepting(arg_b: [*c]Store, arg_s: c_int, arg_ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_s >= 0);
    var b = arg_b;
    _ = &b;
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    if (states[@bitCast(@as(isize, @intCast(s)))].accept != 0) {
        add_match(thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur, thrl[@bitCast(@as(isize,
        @intCast(ix)))].q_now, b, 1, ix);
        if (verbose != 0) {
            _ =
        printf("%s:%d..", thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur.*.fnm, thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur.*.lnr);
            if (strcmp(thrl[@bitCast(@as(isize,
        @intCast(ix)))].tcur.*.fnm, thrl[@bitCast(@as(isize,
        @intCast(ix)))].q_now.*.fnm) != @as(c_int,
        0)) {
                _ = printf("%s:", thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.fnm);
            }
            _ =
        printf("%d: matches (state %d) bindings: %p\n",
        thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.lnr,
        s, @as(?*anyopaque, @ptrCast(@alignCast(b))));
        }
        free_list(@as(c_int, 1) - thrl[@bitCast(@as(isize, @intCast(ix)))].current, ix);
        copy_list(2, ix, @as(c_int, 1) - thrl[@bitCast(@as(isize, @intCast(ix)))].current);
        thrl[@bitCast(@as(isize, @intCast(ix)))].fullmatch = 1;
        return 1;
    }
    return 0;
}
pub fn saveas(arg_s: [*c]State, arg_name:
[*c]u8, arg_text: [*c]u8, arg_ix:
c_int) callconv(.c) [*c]Store {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var name = arg_name;
    _ = &name;
    var text = arg_text;
    _ = &text;
    var ix = arg_ix;
    _ = &ix;
    var b: [*c]Store = undefined;
    _ = &b;
    {
        b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
        while (b != null) : (b = b.*.nxt) {
            if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                return null;
            }
        }
    }
    b = get_store(null, ix);
    b.*.name = name;
    b.*.text = text;
    b.*.bdef = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
    b.*.nxt = null;
    return b;
}
pub fn recall(arg_s: [*c]State, arg_t:
[*c]Trans, arg_text: [*c]u8, arg_ix:
c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var text = arg_text;
    _ = &text;
    var ix = arg_ix;
    _ = &ix;
    var b: [*c]Store = undefined;
    _ = &b;
    var c: [*c]Store = undefined;
    _ = &c;
    var name: [*c]u8 = t.*.recall;
    _ = &name;
    if (t.*.match != 0) {
        {
            b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
            while (b != null) : (b = b.*.nxt) {
                if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                    b.*.ref = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
                    thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.bound = b.*.aref;
                    b.*.aref = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
                    if (verbose != 0) {
                        _ = printf(">> matching var %s : %s\n", name, text);
                        _ = printf(">> other bindings:\t");
                        {
                            c = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                            while (c != null) : (c = c.*.nxt) {
                                if (c != b) {
                                    _ = printf("%s :: %s ", c.*.name, c.*.text);
                                }
                            }
                        }
                        _ = printf("<<\n");
                    }
                    return 1;
                }
            }
        }
        return 0;
    } else {
        var matched: c_int = 0;
        _ = &matched;
        var not_matched: c_int = 0;
        _ = &not_matched;
        {
            b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
            while (b != null) : (b = b.*.nxt) {
                if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                    matched += 1;
                } else {
                    not_matched += 1;
                }
            }
        }
        if ((matched > @as(c_int, 0)) and (not_matched > @as(c_int, 0))) {
            c = null;
            {
                b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = b.*.nxt) {
                    if ((strcmp(b.*.name,
        name) == @as(c_int, 0)) and (strcmp(b.*.text,
        text) == @as(c_int, 0))) {
                        if (c != null) {
                            c.*.nxt = b.*.nxt;
                        } else {
                            s.*.bindings[@bitCast(@as(isize, @intCast(ix)))] = b.*.nxt;
                        }
                        if ((blk: {
                            const ref = &matched;
                            ref.* -= 1;
                            break :blk ref.*;
                        }) <= @as(c_int, 0)) {
                            break;
                        }
                    } else {
                        c = b;
                    }
                }
            }
        }
        return @intFromBool(not_matched > @as(c_int, 0));
    }
    return undefined;
}
pub fn move2free(arg_n: [*c]PrimStack, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var n = arg_n;
    _ = &n;
    var ix = arg_ix;
    _ = &ix;
    if (n != null) {
        var m: [*c]PrimStack = n;
        _ = &m;
        while (m.*.nxt != null) {
            m = m.*.nxt;
        }
        m.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free;
        thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free = n;
    }
}
pub fn clr_stacks(arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [10:0]u8 = "clr_stacks".*;
    };
    _ = &static_local___func__;
    move2free(thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack, ix);
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack = null;
    var c: [*c]List = undefined;
    _ = &c;
    var d: c_int = undefined;
    _ = &d;
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            d = c.*.s.*.seq;
            _ = ((d >= @as(c_int, 0)) and (d <= Seq)) or ((blk: {
                __assert_fail("d >= 0 && d <= Seq",
        "reference/upstream/src/cobra_te.c",
        1689, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            _ =
        (@as(?*anyopaque, @ptrCast(@alignCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].snapshot
        [@bitCast(@as(isize, @intCast(d)))])))
        != @as(?*anyopaque, null)) or ((blk:
        {
                __assert_fail("thrl[ix].snapshot[d] != NULL",
        "reference/upstream/src/cobra_te.c",
        1690, @ptrCast(@alignCast(&static_local___func__.__func__)));
                break :blk 0;
            }) != 0);
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.p = null;
            thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.n = 0;
        }
    }
}
pub fn get_prim(arg_ix: c_int) callconv(.c) [*c]PrimStack {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    var n: [*c]PrimStack = undefined;
    _ = &n;
    if (thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free != null) {
        n = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free;
        n.*.type = blk: {
            const tmp = @as(uint, 0);
            n.*.i_state = tmp;
            break :blk tmp;
        };
        thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_free = thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_free.*.nxt;
    } else {
        n =
        @ptrCast(@alignCast(if (Ncore ==
        @as(c_int, 1)) emalloc(@sizeOf(PrimStack),
        109) else @as(?*anyopaque, @ptrCast(@alignCast(hmalloc(@sizeOf(PrimStack),
        ix, 109))))));
    }
    n.*.t = thrl[@bitCast(@as(isize, @intCast(ix)))].q_now;
    return blk: { const __zibra_post = n;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn mark_prim(arg_d: c_int, arg_m: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_d >= 0);
    @import("std").debug.assert(arg_d <= Seq);
    var d = arg_d;
    _ = &d;
    var m = arg_m;
    _ = &m;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "mark_prim".*;
    };
    _ = &static_local___func__;
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack.*.type |= @bitCast(@as(c_int, m));
    _ = ((d >= @as(c_int, 0)) and (d <= Seq)) or ((blk: {
        __assert_fail("d >= 0 && d <= Seq",
        "reference/upstream/src/cobra_te.c",
        1718, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    _ = (@as(?*anyopaque, @ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snapshot
    [@bitCast(@as(isize, @intCast(d)))].*.p)))
    != @as(?*anyopaque, null)) or ((blk:
    {
        __assert_fail("thrl[ix].snapshot[d]->p != NULL",
        "reference/upstream/src/cobra_te.c",
        1719, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    thrl[@bitCast(@as(isize, @intCast(ix)))].snapshot
    [@bitCast(@as(isize, @intCast(d)))].*.p.*.type
    |= @bitCast(@as(c_int, m));
}
pub fn check_match(arg_d: c_int, arg_m: c_int, arg_old: c_int, arg_ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    @import("std").debug.assert(arg_d >= 0);
    @import("std").debug.assert(arg_d <= Seq);
    var d = arg_d;
    _ = &d;
    var m = arg_m;
    _ = &m;
    var old = arg_old;
    _ = &old;
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [11:0]u8 = "check_match".*;
    };
    _ = &static_local___func__;
    _ = ((d >= @as(c_int, 0)) and (d <= Seq)) or ((blk: {
        __assert_fail("d >= 0 && d <= Seq",
        "reference/upstream/src/cobra_te.c",
        1727, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (@as(?*anyopaque, @ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snap_pop
    [@bitCast(@as(isize, @intCast(d)))].*.p)))
    == @as(?*anyopaque, null)) {
        if (verbose != 0) {
            _ = fprintf(stderr, "assert fails: snap_pop[d]->p == NULL\n");
        }
        return old;
    }
    _ = (@as(?*anyopaque, @ptrCast(@alignCast(thrl
    [@bitCast(@as(isize, @intCast(ix)))].snap_pop
    [@bitCast(@as(isize, @intCast(d)))].*.p)))
    != @as(?*anyopaque, null)) or ((blk:
    {
        __assert_fail("thrl[ix].snap_pop[d]->p != NULL",
        "reference/upstream/src/cobra_te.c",
        1736, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    if (@intFromBool((thrl[@bitCast(@as(isize,
    @intCast(ix)))].snap_pop[@bitCast(@as(isize,
    @intCast(d)))].*.p.*.type & @as(uint,
    @bitCast(@as(c_int, m)))) == @as(uint,
    @bitCast(@as(c_int, m)))) != @intFromBool(old
    == @as(c_int, 0))) {
        if (verbose != 0) {
            _ = printf("\n%s:%d: MATCH  new: %s <%d>  old: %s " ++
        "<%d>  -- %d %d --)\n", thrl
        [@bitCast(@as(isize, @intCast(ix)))].q_now.*.fnm,
        thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.lnr,
        if ((thrl[@bitCast(@as(isize, @intCast(ix)))].snap_pop
        [@bitCast(@as(isize, @intCast(d)))].*.p.*.type
        & @as(uint, @bitCast(@as(c_int, m))))
        != 0) @as([*c]u8, @constCast("match "))
        else @as([*c]u8, @constCast("mismatch")),
        thrl[@bitCast(@as(isize, @intCast(ix)))].snap_pop
        [@bitCast(@as(isize, @intCast(d)))].*.p.*.type,
        if (old != 0) @as([*c]u8, @constCast("mismatch"))
        else @as([*c]u8, @constCast("match")),
        thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free.*.i_state,
        d, @as(c_int, 1) << @intCast(d));
        }
        return @intFromBool(!((thrl
        [@bitCast(@as(isize, @intCast(ix)))].snap_pop
        [@bitCast(@as(isize, @intCast(d)))].*.p.*.type
        & @as(uint, @bitCast(@as(c_int, m))))
        != 0));
    }
    return old;
}
pub fn push_prim(arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [9:0]u8 = "push_prim".*;
    };
    _ = &static_local___func__;
    var n: [*c]PrimStack = undefined;
    _ = &n;
    var c: [*c]List = undefined;
    _ = &c;
    var d: c_int = undefined;
    _ = &d;
    n = get_prim(ix);
    n.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack;
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack = n;
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            if (!(c.*.s != null)) {
                _ = fprintf(stderr, "push_prim: error\n");
            } else {
                d = c.*.s.*.seq;
                _ = ((d >= @as(c_int, 0)) and (d <= Seq)) or ((blk: {
                    __assert_fail("d >= 0 && d <= Seq",
        "reference/upstream/src/cobra_te.c",
        1769, @ptrCast(@alignCast(&static_local___func__.__func__)));
                    break :blk 0;
                }) != 0);
                n = get_prim(ix);
                n.*.nxt =
        thrl[@bitCast(@as(isize, @intCast(ix)))].snapshot
        [@bitCast(@as(isize, @intCast(d)))].*.p;
                thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.p = n;
                thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.n += 1;
                if (verbose != 0) {
                    _ = printf("Push_prim %s >>> %d\n", n.*.t.*.txt, d);
                }
            }
        }
    }
}
pub fn pop_prim(arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "pop_prim".*;
    };
    _ = &static_local___func__;
    var n: [*c]PrimStack = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack;
    _ = &n;
    var c: [*c]List = undefined;
    _ = &c;
    if (!(n != null)) {
        return;
    }
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack = n.*.nxt;
    n.*.nxt = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free;
    thrl[@bitCast(@as(isize, @intCast(ix)))].prim_free = n;
    var d: c_int = undefined;
    _ = &d;
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            if (!(c.*.s != null)) {
                _ = fprintf(stderr, "pop_prim:%d: error\n", ix);
            } else {
                d = c.*.s.*.seq;
                _ = ((d >= @as(c_int, 0)) and (d <= Seq)) or ((blk: {
                    __assert_fail("d >= 0 && d <= Seq",
        "reference/upstream/src/cobra_te.c",
        1799, @ptrCast(@alignCast(&static_local___func__.__func__)));
                    break :blk 0;
                }) != 0);
                n =
        thrl[@bitCast(@as(isize, @intCast(ix)))].snapshot
        [@bitCast(@as(isize, @intCast(d)))].*.p;
                if (n != null) {
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.p = n.*.nxt;
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snap_pop[@bitCast(@as(isize,
        @intCast(d)))].*.p = n;
                    thrl[@bitCast(@as(isize,
        @intCast(ix)))].snapshot[@bitCast(@as(isize,
        @intCast(d)))].*.n -= 1;
                    if (verbose != 0) {
                        _ = printf("Pop_prim %s <<< %d\n", n.*.t.*.txt, d);
                    }
                } else if (false) {
                    _ = printf("bad Pop:%d: state %d\n", ix, d);
                }
            }
        }
    }
}
pub fn check_level(arg_ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    var rv: c_int = 0;
    _ = &rv;
    blk: {
        switch (@as(c_int, thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.txt[@as(c_int, 0)])) {
            @as(c_int, '}'), @as(c_int, ')'), @as(c_int, ']') => {
                if (!(thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_stack != null)
        or !(thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack.*.t
        != null)) {
                    break :blk;
                }
                if (thrl[@bitCast(@as(isize,
        @intCast(ix)))].prim_stack.*.t.*.jmp
        == thrl[@bitCast(@as(isize, @intCast(ix)))].q_now)
        {
                    rv = 2;
                } else {
                    rv = 1;
                }
                pop_prim(ix);
                break :blk;
            },
            @as(c_int, '{'), @as(c_int, '('), @as(c_int, '[') => {
                push_prim(ix);
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    return rv;
}
pub export fn clr_matches(arg_which: c_int) void {
    var which = arg_which;
    _ = &which;
    var m: [*c]Match = undefined;
    _ = &m;
    var nm: [*c]Match = undefined;
    _ = &nm;
    m = if (which == @as(c_int, 0)) matches else old_matches;
    while (m != null) : (m = nm) {
        nm = m.*.nxt;
        put_match(m);
    }
    if (which == @as(c_int, 0)) {
        matches = null;
    } else {
        old_matches = null;
    }
}
pub fn free_m(arg_m: [*c]Match) callconv(.c) [*c]Match {
    var m = arg_m;
    _ = &m;
    var nm: [*c]Match = undefined;
    _ = &nm;
    nm = m.*.nxt;
    put_match(m);
    return nm;
}
pub fn modify_match() callconv(.c) void {
var __zibra_v16162_m: [*c]Match = undefined;
var __zibra_v16170_prv: [*c]Match = undefined;
var __zibra_v16178_q: [*c]Prim = undefined;
var __zibra_pc: usize = 20;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_pc = if (__zibra_v16162_m != null) 12 else 0; continue :__zibra_machine;
},
2 => {
__zibra_v16162_m = __zibra_v16162_m.*.nxt;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v16170_prv = __zibra_v16162_m;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc =
if ((__zibra_v16178_q != null) and
(__zibra_v16178_q.*.seq <= __zibra_v16162_m.*.upto.*.seq))
10 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v16178_q = __zibra_v16178_q.*.nxt;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc = 14; continue :__zibra_machine;

},
7 => {
matches = free_m(__zibra_v16162_m);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v16170_prv.*.nxt = free_m(__zibra_v16162_m);
__zibra_pc = 6; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (!(__zibra_v16170_prv != null)) 7 else 8; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (__zibra_v16178_q.*.mark != 0) 5 else 9; continue :__zibra_machine;
},
11 => {
__zibra_v16178_q = __zibra_v16162_m.*.from;
__zibra_pc = 4; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if (!(__zibra_v16162_m.*.from !=
null) or !(__zibra_v16162_m.*.upto
!= null)) 3 else 11; continue :__zibra_machine;
},
13 => {
__zibra_v16162_m = matches;
__zibra_pc = 1; continue :__zibra_machine;
},
14 => {
__zibra_v16170_prv = null;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
_ = &__zibra_v16178_q;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v16178_q = undefined;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = &__zibra_v16170_prv;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v16170_prv = undefined;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
_ = &__zibra_v16162_m;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v16162_m = undefined;
__zibra_pc = 19; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn patterns_show(arg_q: [*c]Named, arg_cnt: c_int) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var cnt = arg_cnt;
    _ = &cnt;
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    var r: [*c]Match = undefined;
    _ = &r;
    var sz: c_int = 0;
    _ = &sz;
    if (!(q != null)) {
        return;
    }
    {
        r = q.*.m;
        while (r != null) : (r = r.*.nxt) {
            sz += 1;
        }
    }
    if (!(gui != 0)) {
        if (cnt >= @as(c_int, 0)) {
            _ = fprintf(fd, "%3d: ", cnt);
        }
        _ = fprintf(fd, "%s, %d patterns", q.*.nm, sz);
    }
    if ((q.*.msg != null) and (strlen(q.*.msg) > @as(usize, 0))) {
        if (gui != 0) {
            _ = fprintf(fd, "%d title %s = %s", cnt, q.*.nm, q.*.msg);
        } else {
            _ = fprintf(fd, " :: %s", q.*.msg);
        }
    }
    _ = fprintf(fd, "\n");
}
pub fn patterns_reversed(arg_q: [*c]Named, arg_cnt: c_int) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var cnt = arg_cnt;
    _ = &cnt;
    if (!(q != null)) {
        return cnt;
    }
    cnt = patterns_reversed(q.*.nxt, cnt);
    patterns_show(q, cnt);
    return cnt + @as(c_int, 1);
}
pub fn reverse_delete(arg_q: [*c]Named) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var r: [*c]Match = undefined;
    _ = &r;
    if (q != null) {
        reverse_delete(q.*.nxt);
        r = q.*.m;
        while (r != null) {
            r = free_m(r);
        }
    }
}
pub fn set_report(arg_fd: [*c]FILE, arg_n: c_int, arg_s: [*c]const u8) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    _ = fprintf(fd, "%d pattern%s stored in set %s\n",
    n, if (n == @as(c_int, 1)) @as([*c]u8,
    @constCast("")) else @as([*c]u8,
    @constCast("s")), s);
}
pub fn matches2marks(arg_doclear: c_int) callconv(.c) c_int {
    var doclear = arg_doclear;
    _ = &doclear;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Prim = undefined;
    _ = &p;
    var loc_cnt: c_int = undefined;
    _ = &loc_cnt;
    loc_cnt = 0;
    {
        m = matches;
        while (m != null) : (m = m.*.nxt) {
            p = m.*.from;
            if (p != null) {
                p.*.bound = m.*.upto;
                if (!(p.*.mark != 0)) {
                    loc_cnt += 1;
                }
                p.*.mark |= 2;
                while (p != null) : (p = p.*.nxt) {
                    if (!(p.*.mark != 0)) {
                        loc_cnt += 1;
                    }
                    p.*.mark |= 1;
                    if (p == m.*.upto) {
                        p.*.mark |= 8;
                        break;
                    }
                }
            }
        }
    }
    if (doclear != 0) {
        clr_matches(0);
    }
    return loc_cnt;
}
pub fn preserve_matches() callconv(.c) c_int {
    var p: c_int = undefined;
    _ = &p;
    if (!(matches != null)) {
        return 0;
    }
    p = do_markups(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&SetName))))));
    if ((strlen(@ptrCast(@alignCast(&SetName))) > @as(usize, 0)) and (p > @as(c_int, 0))) {
        new_named_set(@ptrCast(@alignCast(&SetName)));
        matches = null;
        if (gui != 0) {} else if
        ((!(json_format != 0) and !(no_match
        != 0)) and !(no_display != 0)) {
            set_report(stdout, p, @ptrCast(@alignCast(&SetName)));
        }
        return p;
    }
    return matches2marks(1);
}
pub fn tp_desc(arg_t: [*c]u8) callconv(.c) [*c]u8 {
    var t = arg_t;
    _ = &t;
    if ((t != null) and (@as(c_int, t.*) != @as(c_int, '\x00'))) {
        return t;
    }
    return @as([*c]u8, @constCast(" "));
}
pub fn show_curstate(arg_rx: c_int, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var rx = arg_rx;
    _ = &rx;
    var ix = arg_ix;
    _ = &ix;
    var c: [*c]List = undefined;
    _ = &c;
    var p: [*c]PrimStack = undefined;
    _ = &p;
    var b: [*c]Store = undefined;
    _ = &b;
    _ = printf("%d/%d %d :: %s :: %s :: ",
    thrl[@bitCast(@as(isize, @intCast(ix)))].tcur.*.lnr,
    thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.lnr,
    rx, thrl[@bitCast(@as(isize, @intCast(ix)))].tcur.*.txt,
    thrl[@bitCast(@as(isize, @intCast(ix)))].q_now.*.txt);
    {
        c =
        thrl[@bitCast(@as(isize, @intCast(ix)))].curstates
        [@bitCast(@as(isize, @intCast(thrl
        [@bitCast(@as(isize, @intCast(ix)))].current)))];
        while (c != null) : (c = c.*.nxt) {
            var s: [*c]State = c.*.s;
            _ = &s;
            _ =
        printf("S%d%s | ", s.*.seq, if (s.*.accept
        != 0) @as([*c]u8, @constCast("*"))
        else @as([*c]u8, @constCast("")));
            {
                b = s.*.bindings[@bitCast(@as(isize, @intCast(ix)))];
                while (b != null) : (b = b.*.nxt) {
                    _ = printf("<%s::%s> ", b.*.name, b.*.text);
                }
            }
        }
    }
    {
        p = thrl[@bitCast(@as(isize, @intCast(ix)))].prim_stack;
        while (p != null) : (p = p.*.nxt) {
            _ =
        printf("%s... ", if (p.*.t != null)
        p.*.t.*.txt else @as([*c]u8, @constCast("?...")));
        }
    }
    _ = printf("\n");
}
pub fn pattern_matched(arg_curset:
[*c]Named, arg_which: c_int, arg_N:
c_int, arg_M: c_int) callconv(.c)
void {
    var curset = arg_curset;
    _ = &curset;
    var which = arg_which;
    _ = &which;
    var N = arg_N;
    _ = &N;
    var M = arg_M;
    _ = &M;
    var m: [*c]Match = undefined;
    _ = &m;
    var r: c_int = undefined;
    _ = &r;
    var n: c_int = 0;
    _ = &n;
    var p: c_int = 0;
    _ = &p;
    var a: c_int = undefined;
    _ = &a;
    var b: c_int = undefined;
    _ = &b;
    var first_entry: c_int = 1;
    _ = &first_entry;
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    var t: [*c]u8 = undefined;
    _ = &t;
    var notsamefile: c_int = 0;
    _ = &notsamefile;
    var ttag: c_int = 0;
    _ = &ttag;
    if (verbose != 0) {
        _ =
        fprintf(stderr, "genmatch>%s\n",
        if (curset != null) curset.*.nm else
        @as([*c]u8, @constCast("??")));
    }
    {
        m = matches;
        while (m != null) : (m = m.*.nxt) {
            if (!(m.*.from != null) or !(m.*.upto != null)) {
                continue;
            }
            if ((@as(?*anyopaque,
        @ptrCast(@alignCast(pattern_filter)))
        != @as(?*anyopaque, null)) and (strcmp(pattern_filter,
        m.*.from.*.fnm) != @as(c_int, 0)))
        {
                continue;
            }
            if ((has_suppress_tags != 0) and (matches_suppress(m.*.from, m.*.msg) != 0)) {
                if (verbose != 0) {
                    _ =
        fprintf(stderr, "%s:%d: warning suppressed by tag match\n",
        m.*.from.*.fnm, m.*.from.*.lnr);
                }
                continue;
            }
            if (m.*.from.*.seq > m.*.upto.*.seq) {
                var tmp: [*c]Prim = m.*.from;
                _ = &tmp;
                m.*.from = m.*.upto;
                m.*.upto = tmp;
            }
            if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                r = m.*.upto.*.lnr - m.*.from.*.lnr;
            } else {
                var tmp: [*c]Prim = undefined;
                _ = &tmp;
                notsamefile = 1;
                var ln: c_int = m.*.from.*.lnr;
                _ = &ln;
                r = 1;
                {
                    tmp = m.*.from;
                    while ((tmp != null) and (tmp.*.seq <= m.*.upto.*.seq)) : (tmp = tmp.*.nxt) {
                        if (tmp.*.lnr != ln) {
                            ln = tmp.*.lnr;
                            r += 1;
                        }
                    }
                }
            }
            if (N >= @as(c_int, 0)) {
                if (M < @as(c_int, 0)) {
                    if ((r < which) or (r > N)) {
                        continue;
                    }
                } else {
                    if ((r < N) or (r > M)) {
                        continue;
                    }
                }
            }
            n += 1;
            if ((((N < @as(c_int,
        0)) or (M > @as(c_int, 0))) and (which
        != @as(c_int, 0))) and (n != which))
        {
                continue;
            }
            if ((gui != 0) and (pattern_filter != null)) {
                _ =
        fprintf(fd, "tagged %d %d %d %s\n",
        m.*.from.*.lnr, m.*.upto.*.lnr, r,
        curset.*.nm);
                continue;
            }
            p += 1;
            if (json_format != 0) {
                if (m.*.msg != null) {
                    _ =
        strncpy(@ptrCast(@alignCast(&json_msg)),
        m.*.msg, @sizeOf(@TypeOf(json_msg))
        -% @as(c_ulong, 1));
                } else if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                    _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "lines %d..%d", m.*.from.*.lnr, m.*.upto.*.lnr);
                } else {
                    _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "%s:%d..%s:%d", m.*.from.*.fnm, m.*.from.*.lnr,
        m.*.upto.*.fnm, m.*.upto.*.lnr);
                }
                _ =
        memset(@ptrCast(@alignCast(@as([*c]u8,
        @ptrCast(@alignCast(&bvars))))),
        0, @sizeOf(@TypeOf(bvars)));
                if (m.*.bind != null) {
                    var u: [*c]Bound = m.*.bind;
                    _ = &u;
                    while (u != null) {
                        var vb: [512]u8 = undefined;
                        _ = &vb;
                        _ =
        memset(@ptrCast(@alignCast(@as([*c]u8,
        @ptrCast(@alignCast(&vb))))), 0,
        @sizeOf(@TypeOf(vb)));
                        if (((u.*.bdef
        != null) and (u.*.ref != null)) and
        (strcmp(u.*.bdef.*.txt, u.*.ref.*.txt)
        == @as(c_int, 0))) {
                            _ =
        snprintf(@ptrCast(@alignCast(&vb)),
        @sizeOf(@TypeOf(vb)), "%s (ln %d..%d)",
        u.*.bdef.*.txt, u.*.bdef.*.lnr, u.*.ref.*.lnr);
                            if (((strlen(@ptrCast(@alignCast(&bvars)))
        +% strlen(@ptrCast(@alignCast(&vb))))
        +% @as(usize, 3)) < @sizeOf(@TypeOf(bvars)))
        {
                                if (@as(c_int, bvars[@as(c_int, 0)]) != @as(c_int, '\x00')) {
                                    _ = strcat(@ptrCast(@alignCast(&bvars)), ", ");
                                }
                                _ = strcat(@ptrCast(@alignCast(&bvars)), @ptrCast(@alignCast(&vb)));
                            }
                        }
                        u = u.*.nxt;
                    }
                }
                t = if (curset.*.msg != null) curset.*.msg else curset.*.nm;
                if (!(opened != 0)) {
                    _ = fprintf(fd, "[\n");
                    opened = 1;
                    first_entry = 1;
                    closed = 0;
                } else if (closed != 0) {
                    _ = fprintf(fd, ",[\n");
                    opened = 1;
                    first_entry = 1;
                    closed = 0;
                }
                json_match(curset.*.nm,
        t, @ptrCast(@alignCast(&json_msg)),
        m.*.from, m.*.upto, first_entry);
                first_entry = 0;
            } else {
                if ((p == @as(c_int, 1)) and (curset.*.msg != null)) {
                    _ =
        fprintf(fd, "%s=== %s ===\n", if
        (gui != 0) @as([*c]u8, @constCast("\n"))
        else @as([*c]u8, @constCast("")),
        curset.*.msg);
                }
                if (((p > @as(c_int, 1)) and !(unnumbered != 0)) and !(tgrep != 0)) {
                    _ = fprintf(fd, "\n");
                }
                if (!(unnumbered != 0)) {
                    _ = fprintf(fd, "%d: ", n);
                    if (Nfiles > @as(c_int, 1)) {
                        _ =
        fprintf(fd, "%s:", if (m.*.from !=
        null) m.*.from.*.fnm else @as([*c]u8,
        @constCast("?")));
                    }
                    _ = fprintf(fd, "%d", if (m.*.from != null) m.*.from.*.lnr else @as(c_int, 0));
                    if ((((m.*.from
        != null) and (m.*.upto != null))
        and (m.*.from.*.lnr != m.*.upto.*.lnr))
        or (notsamefile != 0)) {
                        _ =
        fprintf(fd, "..%s%d", if (notsamefile
        != 0) @as([*c]u8, @constCast("*"))
        else @as([*c]u8, @constCast("")),
        if (m.*.upto != null) m.*.upto.*.lnr
        else @as(c_int, 0));
                    }
                    if (r > @as(c_int, 0)) {
                        _ = fprintf(fd, " (%d lines)\n", r);
                    }
                } else {}
                if (m.*.bind != null) {
                    var q: [*c]Bound = undefined;
                    _ = &q;
                    var heading: c_int = 0;
                    _ = &heading;
                    ttag = 0;
                    if (m.*.bind.*.bdef != null) {
                        heading += 1;
                        _ = fprintf(fd, "\tbound variable matches:");
                        _ =
        fprintf(fd, " %s: (ln %d)", m.*.bind.*.bdef.*.txt,
        m.*.bind.*.bdef.*.lnr);
                        if (m.*.bind.*.ref != null) {
                            _ =
        fprintf(fd, " :%s (ln %d)", m.*.bind.*.ref.*.txt,
        m.*.bind.*.ref.*.lnr);
                            ttag = m.*.bind.*.ref.*.lnr;
                            if (m.*.bind.*.aref.*.bound != null) {
                                var g: [*c]Prim = undefined;
                                _ = &g;
                                _ = fprintf(fd, " [also: ");
                                {
                                    g = m.*.bind.*.aref.*.bound;
                                    while (g != null) : (g = g.*.bound) {
                                
               _ = fprintf(fd, "ln %d%s",
        g.*.lnr, if (g.*.bound != null) @as(
        [*c]u8, @constCast(", ")) else @as(
        [*c]u8, @constCast("")));
                                    }
                                }
                                _ = fprintf(fd, "]");
                            }
                        }
                        _ = fprintf(fd, "\n");
                    }
                    {
                        q = m.*.bind.*.nxt;
                        while (q != null) : (q = q.*.nxt) {
                            if (q.*.nxt == q) {
                                q.*.nxt = null;
                                _ = fprintf(stderr, "internal error: pattern_matched\n");
                            }
                            if (!(q.*.bdef != null) or !(q.*.ref != null)) {
                                continue;
                            }
                            if (!(heading != 0)) {
                                heading += 1;
                                _ = fprintf(fd, "\tbound variable matches:");
                            }
                            _ = fprintf(fd, ", %s: (ln %d)", q.*.bdef.*.txt, q.*.bdef.*.lnr);
                            _ = fprintf(fd, ", :%s (ln %d)", q.*.ref.*.txt, q.*.ref.*.lnr);
                            _ = fprintf(fd, "\n");
                        }
                    }
                }
                if (!(tgrep != 0) and ((unnumbered != 0) or (r == @as(c_int, 0)))) {
                    _ = fprintf(fd, "\n");
                }
                a = m.*.from.*.lnr;
                b = m.*.upto.*.lnr;
                if ((no_display != 0) and (r > @as(c_int, 5))) {
                    if (gui != 0) {
                        show_line(fd, m.*.from.*.fnm, 0, a, a + @as(c_int, 2), 0);
                        _ = fprintf(fd, "...\n");
                        show_line(fd, m.*.upto.*.fnm, 0, b - @as(c_int, 2), b, 0);
                    } else {
                        show_line(fd, m.*.from.*.fnm, 0, a, a + @as(c_int, 1), 0);
                        _ = fprintf(fd, "...\n");
                        if (notsamefile != 0) {
                            var bnm: [*c]u8 = strrchr(m.*.upto.*.fnm, '/');
                            _ = &bnm;
                            _ = fprintf(fd, "%s", if (bnm != null) bnm else m.*.upto.*.fnm);
                        }
                        show_line(fd, m.*.upto.*.fnm, 0, b - @as(c_int, 1), b, 0);
                    }
                } else {
                    if ((r == @as(c_int, 0)) and (gui != 0)) {
                        var omark: c_int = m.*.from.*.mark;
                        _ = &omark;
                        m.*.from.*.mark = 1;
                        blk: {
                            switch (display_mode) {
                                @as(c_int, 1) => {
                                    list(@as([*c]u8, @constCast("0")), @as([*c]u8, @constCast("")));
                                    break :blk;
                                },
                                @as(c_int, 3) => {
                                    reproduce(n, "0");
                                    break :blk;
                                },
                                else => {
                                
           show_line(fd, m.*.from.*.fnm,
        0, a - @as(c_int, 5), a + @as(c_int,
        5), a);
                                    break :blk;
                                },
                            }
                        }
                        m.*.from.*.mark = omark;
                    } else {
                        if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                            var req: c_int = 0;
                            _ = &req;
                            if (((tgrep != 0) and !(unnumbered != 0)) and (a == b)) {
                                unnumbered = blk: {
                                    const tmp = @as(c_int, 1);
                                    req = tmp;
                                    break :blk tmp;
                                };
                            }
                            show_line(fd, m.*.from.*.fnm, 0, a, b, ttag);
                            if (req != 0) {
                                unnumbered = blk: {
                                    const tmp = @as(c_int, 0);
                                    req = tmp;
                                    break :blk tmp;
                                };
                            }
                        } else {
                            show_line(fd,
        m.*.from.*.fnm, 0, a - @as(c_int,
        1), a + @as(c_int, 5), a);
                            _ = fprintf(fd, " ...");
                            if (notsamefile != 0) {
                                var bnm: [*c]u8 = strrchr(m.*.upto.*.fnm, '/');
                                _ = &bnm;
                                _ = fprintf(fd, "%s", if (bnm != null) bnm else m.*.upto.*.fnm);
                            }
                            _ = fprintf(fd, "\n");
                            show_line(fd,
        m.*.upto.*.fnm, 0, b - @as(c_int,
        5), b + @as(c_int, 1), a);
                        }
                    }
                }
            }
            if ((which != @as(c_int, 0)) and (n == which)) {
                break;
            }
        }
    }
    if ((opened != 0) and (p > @as(c_int, 0))) {
        _ = fprintf(fd, "]\n");
        closed = 1;
    }
    if ((!(gui != 0) and !(no_display != 0)) and !(tgrep != 0)) {
        _ =
        fprintf(fd, "\n%d pattern%s\n", p,
        if (p != @as(c_int, 1)) @as([*c]u8,
        @constCast("s")) else @as([*c]u8,
        @constCast("")));
    }
    _ = fflush(fd);
}
pub fn pattern_full(arg_which: c_int, arg_N: c_int, arg_M: c_int) callconv(.c) void {
    var which = arg_which;
    _ = &which;
    var N = arg_N;
    _ = &N;
    var M = arg_M;
    _ = &M;
    var p: [*c]Prim = undefined;
    _ = &p;
    var r: c_int = 0;
    _ = &r;
    var n: c_int = 0;
    _ = &n;
    var k: c_int = undefined;
    _ = &k;
    var lst: c_int = undefined;
    _ = &lst;
    var bv: c_int = 0;
    _ = &bv;
    var hits: c_int = 0;
    _ = &hits;
    var total: c_int = 0;
    _ = &total;
    var fd: [*c]FILE = if (track_fd != null) track_fd else stdout;
    _ = &fd;
    var ttcur: [*c]Prim = undefined;
    _ = &ttcur;
    {
        ttcur = prim;
        while (ttcur != null) : (ttcur = if (ttcur != null) ttcur.*.nxt else @as([*c]Prim, null)) {
            if (!((ttcur.*.mark & @as(c_int, 2)) != 0)) {
                continue;
            }
            if (!(ttcur.*.bound != null)) {
                _ = fprintf(fd, "%s:%d: bound not set, skipping\n", ttcur.*.fnm, ttcur.*.lnr);
                continue;
            }
            if ((@as(?*anyopaque,
        @ptrCast(@alignCast(pattern_filter)))
        != @as(?*anyopaque, null)) and (strcmp(pattern_filter,
        ttcur.*.fnm) != @as(c_int, 0))) {
                continue;
            }
            total += 1;
            if (N >= @as(c_int, 0)) {
                k = ttcur.*.lnr;
                {
                    p = ttcur;
                    r = 1;
                    while (p != null) : (p = p.*.nxt) {
                        if (p.*.lnr != k) {
                            k = p.*.lnr;
                            r += 1;
                        }
                        if (p == ttcur.*.bound) {
                            break;
                        }
                    }
                }
                if (M < @as(c_int, 0)) {
                    if ((r < which) or (r > N)) {
                        continue;
                    }
                } else {
                    if ((r < N) or (r > M)) {
                        continue;
                    }
                }
            }
            n += 1;
            if ((((N < @as(c_int,
        0)) or (M > @as(c_int, 0))) and (which
        != @as(c_int, 0))) and (n != which))
        {
                continue;
            }
            hits += 1;
            lst = ttcur.*.lnr;
            _ = fprintf(fd, "%s:%d..", ttcur.*.fnm, lst);
            if (strcmp(ttcur.*.fnm, ttcur.*.bound.*.fnm) != @as(c_int, 0)) {
                _ = fprintf(fd, "%s:", ttcur.*.bound.*.fnm);
            }
            _ = fprintf(fd, "%d", ttcur.*.bound.*.lnr);
            if (r > @as(c_int, 0)) {
                _ = fprintf(fd, " (%d lines)\n", r);
            } else {
                _ = fprintf(fd, "\n");
            }
            {
                p = ttcur;
                while (p != null) : (p = p.*.nxt) {
                    if ((p.*.mark & @as(c_int, 4)) != 0) {
                        _ = fprintf(fd, "bound var '%s', line %d\n", p.*.txt, p.*.lnr);
                        bv = p.*.lnr;
                    }
                    if (p == ttcur.*.bound) {
                        break;
                    }
                }
            }
            if ((no_display != 0) and ((ttcur.*.bound.*.lnr + @as(c_int, 4)) > lst)) {
                show_line(fd, ttcur.*.fnm, 0, lst, lst + @as(c_int, 1), bv);
                _ = fprintf(fd, "...\n");
                show_line(fd, ttcur.*.fnm,
        0, ttcur.*.bound.*.lnr - @as(c_int,
        1), ttcur.*.bound.*.lnr, bv);
            } else {
                show_line(fd, ttcur.*.fnm, 0, lst, ttcur.*.bound.*.lnr, bv);
            }
            if (((which != @as(c_int, 0)) and (N < @as(c_int, 0))) and (M < @as(c_int, 0))) {
                break;
            }
        }
    }
    if ((which == @as(c_int, 0)) or (M < @as(c_int, 0))) {
        _ = fprintf(fd, "%d of %d patterns printed\n", hits, total);
    }
}
pub fn dp_usage(arg_s: [*c]const u8, arg_nr: c_int) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var nr = arg_nr;
    _ = &nr;
    _ = printf("dp: unrecognized option '%s'", s);
    if (nr != 0) {
        _ = printf(" (nr=%d)", nr);
    }
    _ = printf("\n");
    dp_help();
}
pub fn dp_all(arg_a: c_int, arg_b: c_int, arg_c: c_int) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var c = arg_c;
    _ = &c;
    var pm: [*c]Match = matches;
    _ = &pm;
    var x: [*c]Named = undefined;
    _ = &x;
    {
        x = namedset;
        while (x != null) : (x = x.*.nxt) {
            matches = x.*.m;
            if (matches != null) {
                pattern_matched(x, a, b, c);
            }
        }
    }
    matches = pm;
}
pub fn strip_escapes(arg_c: [*c]u8) callconv(.c) void {
    var c = arg_c;
    _ = &c;
    while (@as(c_int, c.*) != @as(c_int, '\x00')) {
        if (@as(c_int, c.*) == @as(c_int, '\\')) {
            c.* = ' ';
            if (((@as(c_int, (c +
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '|')) and
        (@as(c_int, (c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 2)))))).*) ==
        @as(c_int, '\\'))) and (@as(c_int,
        (c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 3)))))).*) ==
        @as(c_int, '|'))) {
                (c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = '|';
                (c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))).* = '|';
                (c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 3)))))).* = ' ';
            }
        }
        c += 1;
    }
}
pub fn parse_constraint(arg_c: [*c]u8) callconv(.c) [*c]Lextok {
    var c = arg_c;
    _ = &c;
    var ob: [*c]u8 = b_cmd;
    _ = &ob;
    var oy: [*c]u8 = yytext;
    _ = &oy;
    var rv: [*c]Lextok = null;
    _ = &rv;
    strip_escapes(c);
    b_cmd = blk: {
        const tmp = c;
        yytext = tmp;
        break :blk tmp;
    };
    rv = prep_eval();
    b_cmd = ob;
    yytext = oy;
    return rv;
}
pub fn store_constraint(arg_n: c_int, arg_p: [*c]Lextok) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var p = arg_p;
    _ = &p;
    if ((n < @as(c_int, 0)) or (n >= @as(c_int, 256))) {
        _ = fprintf(stderr, "error: constraint %d out of range (max %d)\n", n, @as(c_int, 256));
        return;
    }
    if ((((((constraints[@bitCast(@as(isize,
    @intCast(n)))] != null) and (p !=
    constraints[@bitCast(@as(isize, @intCast(n)))]))
    and (verbose != 0)) and !(json_format
    != 0)) and !(no_match != 0)) and
    !(no_display != 0)) {
        _ = fprintf(stderr, "warning: constraint %d redefined\n", n);
    }
    constraints[@bitCast(@as(isize, @intCast(n)))] = p;
}
pub fn is_brace(t: u8) callconv(.c) c_int {
    _ = &t;
    blk: {
        switch (@as(c_int, t)) {
            @as(c_int, '{'), @as(c_int,
        '}'), @as(c_int, '('), @as(c_int,
        ')'), @as(c_int, '['), @as(c_int,
        ']') => {
                return 1;
            },
            else => {
                break :blk;
            },
        }
    }
    return 0;
}
pub fn get_positions(arg_t: [*c]u8) callconv(.c) c_int {
    var t = arg_t;
    _ = &t;
    var n: c_int = undefined;
    _ = &n;
    while (@as(c_int, t.*) != @as(c_int, '\x00')) {
        if (((@as(c_int, t.*) ==
        @as(c_int, '<')) or (@as(c_int, t.*)
        == @as(c_int, '@'))) and ((if (false)
        isdigit((t + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) else
        @intFromBool((@as(c_uint, @bitCast(@as(c_int,
        @as(c_int, (t + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*))))
        -% @as(c_uint, '0')) < @as(c_uint,
        10))) != 0)) {
            if ((@as(c_int, t.*)
        == @as(c_int, '@')) and (is_brace((t
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) {
                t += 1;
                continue;
            }
            n = atoi(t + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
            if ((n >= @as(c_int, 256)) or (n < @as(c_int, 0))) {
                _ = printf("error: bad position or constraint nr %d\n", n);
                return -@as(c_int, 1);
            }
            break;
        }
        t += 1;
    }
    return @intFromBool(@as(c_int, t.*) == @as(c_int, '<'));
}
pub fn get_constraints(arg_t: [*c]u8) callconv(.c) [*c]u8 {
    var t = arg_t;
    _ = &t;
    var s: [*c]u8 = undefined;
    _ = &s;
    var r: [*c]u8 = undefined;
    _ = &r;
    var v: [*c]u8 = undefined;
    _ = &v;
    var c: [*c]u8 = undefined;
    _ = &c;
    var d: [*c]u8 = undefined;
    _ = &d;
    var nr: c_int = undefined;
    _ = &nr;
    var nest: c_int = undefined;
    _ = &nest;
    var p: [*c]Lextok = undefined;
    _ = &p;
    {
        s = t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (((@as(c_int, s.*)
        == @as(c_int, '@')) and ((if (false)
        isdigit((s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) else
        @intFromBool((@as(c_uint, @bitCast(@as(c_int,
        @as(c_int, (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*))))
        -% @as(c_uint, '0')) < @as(c_uint,
        10))) != 0)) and !(is_brace((s -
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) != 0)) {
                break;
            }
        }
    }
    if (@as(c_int, s.*) == @as(c_int, '\x00')) {
        {
            nr = 0;
            while (nr < @as(c_int, 256)) : (nr += 1) {
                constraints[@bitCast(@as(isize, @intCast(nr)))] = null;
            }
        }
        return t;
    }
    v = blk: {
        const tmp = @as([*c]u8, @ptrCast(@alignCast(emalloc(strlen(t) +% @as(usize, 1), 110))));
        r = tmp;
        break :blk tmp;
    };
    {
        s = t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (((@as(c_int, s.*)
        != @as(c_int, '@')) or (is_brace((s
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) or !((if (false) isdigit((s +
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) else @intFromBool((@as(c_uint,
        @bitCast(@as(c_int, @as(c_int, (s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*))))
        -% @as(c_uint, '0')) < @as(c_uint,
        10))) != 0)) {
                (blk: {
                    const ref = &v;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }).* = s.*;
            } else {
                s += 1;
                nr = atoi(s);
                while (((if (false)
        isdigit(s.*) else @intFromBool((@as(c_uint,
        @bitCast(@as(c_int, @as(c_int, s.*))))
        -% @as(c_uint, '0')) < @as(c_uint,
        10))) != 0) or ((@as(c_int, s.*)
        == @as(c_int, ' ')) or (@as(c_int,
        s.*) == @as(c_int, '\t')))) {
                    s += 1;
                }
                if (@as(c_int, s.*) == @as(c_int, '\\')) {
                    s += 1;
                }
                if ((@as(c_int, s.*) != @as(c_int, '(')) or !(strchr(s, ')') != null)) {
                    _ = fprintf(stderr, "error: missing '(...)' after @%d, saw '%c'\n", nr, s.*);
                    r = null;
                    break;
                }
                c = blk: {
                    const tmp =
        @as([*c]u8, @ptrCast(@alignCast(emalloc(strlen(s)
        +% @as(usize, 1), 110))));
                    d = tmp;
                    break :blk tmp;
                };
                nest = 0;
                while ((@as(c_int,
        s.*) != @as(c_int, '\x00')) and ((@as(c_int,
        s.*) != @as(c_int, ')')) or (nest
        > @as(c_int, 1)))) {
                    if (@as(c_int, s.*) == @as(c_int, '(')) {
                        nest += 1;
                    } else if (@as(c_int, s.*) == @as(c_int, ')')) {
                        nest -= 1;
                    }
                    (blk: {
                        const ref = &d;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = (blk: {
                        const ref = &s;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*;
                }
                if (@as(c_int, (d
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\\')) {
                    (d - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = ')';
                } else {
                    (blk: {
                        const ref = &d;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = ')';
                }
                d.* = '\x00';
                _ = fflush(stdout);
                (d - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).* = '\x00';
                p = parse_constraint(c + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                if (p != null) {
                    store_constraint(nr, p);
                    if (verbose > @as(c_int, 1)) {
                        _ =
        printf("constraint %d = '%s' -- parses: %p\n",
        nr, c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1))))), @as(?*anyopaque,
        @ptrCast(@alignCast(p))));
                    }
                } else {
                    if (verbose != 0) {
                        _ =
        fprintf(stderr, "constraint %d (%s) fails to parse\n",
        nr, c + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1))))));
                    }
                    r = null;
                    break;
                }
            }
        }
    }
    return r;
}
pub fn clone_bound(arg_b: [*c]Bound) callconv(.c) [*c]Bound {
    var b = arg_b;
    _ = &b;
    var r: [*c]Bound = undefined;
    _ = &r;
    var n: [*c]Bound = undefined;
    _ = &n;
    var cloned: [*c]Bound = null;
    _ = &cloned;
    {
        r = b;
        while (r != null) : (r = r.*.nxt) {
            n = get_bound();
            n.*.bdef = r.*.bdef;
            n.*.ref = r.*.ref;
            n.*.aref = r.*.aref;
            n.*.nxt = cloned;
            cloned = n;
        }
    }
    return cloned;
}
pub fn set_union(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
var __zibra_v21005_a: @TypeOf(arg_a) = undefined;
var __zibra_v21011_b: @TypeOf(arg_b) = undefined;
var __zibra_v21019_m: [*c]Match = undefined;
var __zibra_v21027_p: [*c]Match = undefined;
var __zibra_v21035_q: [*c]Match = undefined;
var __zibra_v21043_n: [*c]Named = undefined;
var __zibra_v21051_om: [*c]Match = undefined;
var __zibra_v21058_cnt: c_int = undefined;
var __zibra_pc: usize = 37;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
_ = printf("%d matches stored in %s\n",
__zibra_v21058_cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
set_report(stdout, __zibra_v21058_cnt, @ptrCast(@alignCast(&SetName)));
__zibra_pc = 0; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if ((!(json_format != 0) and !(no_match
!= 0)) and !(no_display != 0)) 2
else 0; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (gui != 0) 1 else 3; continue :__zibra_machine;
},
5 => {
matches = __zibra_v21051_om;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc = 18; continue :__zibra_machine;

},
7 => {
__zibra_v21035_q = __zibra_v21011_b;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (__zibra_v21035_q == __zibra_v21005_a) 7 else 5; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (__zibra_v21019_m != null) 17 else 8; continue :__zibra_machine;
},
10 => {
__zibra_v21019_m = __zibra_v21019_m.*.nxt;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v21058_cnt += 1;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_v21043_n.*.m = __zibra_v21027_p;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_v21027_p.*.nxt = __zibra_v21043_n.*.m;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v21027_p.*.bind = clone_bound(__zibra_v21019_m.*.bind);
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v21027_p.*.upto = __zibra_v21019_m.*.upto;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v21027_p.*.from = __zibra_v21019_m.*.from;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v21027_p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v21019_m = __zibra_v21035_q;
__zibra_pc = 9; continue :__zibra_machine;
},
19 => {
__zibra_v21043_n = namedset;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
new_named_set(@ptrCast(@alignCast(&SetName)));
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
matches = null;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
_ = &__zibra_v21058_cnt;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v21058_cnt = 0;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
_ = &__zibra_v21051_om;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v21051_om = matches;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
_ = &__zibra_v21043_n;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_v21043_n = undefined;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
_ = &__zibra_v21035_q;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v21035_q = __zibra_v21005_a;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
_ = &__zibra_v21027_p;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_v21027_p = undefined;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
_ = &__zibra_v21019_m;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_v21019_m = undefined;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
_ = &__zibra_v21011_b;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_v21011_b = arg_b;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
_ = &__zibra_v21005_a;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v21005_a = arg_a;
__zibra_pc = 36; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn has_element(arg_b: [*c]Match, arg_m: [*c]Match) callconv(.c) c_int {
    var b = arg_b;
    _ = &b;
    var m = arg_m;
    _ = &m;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.from == m.*.from) and (n.*.upto == m.*.upto)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn set_difference(arg_a: [*c]Match, arg_b: [*c]Match, arg_how: c_int) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var how = arg_how;
    _ = &how;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var n: [*c]Named = undefined;
    _ = &n;
    var om: [*c]Match = matches;
    _ = &om;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (has_element(b, m) == how) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d matches stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(stderr, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn copy_set(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    const static_local___func__ = struct {
        const __func__: [8:0]u8 = "copy_set".*;
    };
    _ = &static_local___func__;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var n: [*c]Named = undefined;
    _ = &n;
    var x: [*c]Named = undefined;
    _ = &x;
    var om: [*c]Match = matches;
    _ = &om;
    var cnt: c_int = 0;
    _ = &cnt;
    x = findset(s, 0);
    _ = (x != null) or ((blk: {
        __assert_fail("x", "reference/upstream/src/cobra_te.c",
        2764, @ptrCast(@alignCast(&static_local___func__.__func__)));
        break :blk 0;
    }) != 0);
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    matches = om;
    n = namedset;
    n.*.msg = x.*.msg;
    {
        m = x.*.m;
        while (m != null) : (m = m.*.nxt) {
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(stderr, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn a_contains_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.from >= a.*.from) and (n.*.upto <= a.*.upto)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn a_meets_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    var p: [*c]Prim = undefined;
    _ = &p;
    if (!(a.*.upto != null)) {
        return 0;
    }
    p = a.*.upto.*.nxt;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if (n.*.from == p) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn a_precedes_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if ((n.*.upto != null) and (n.*.upto < a.*.from)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn a_overlaps_b(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var n: [*c]Match = undefined;
    _ = &n;
    {
        n = b;
        while (n != null) : (n = n.*.nxt) {
            if (((a.*.from < n.*.from) and (a.*.upto >= n.*.from)) and (a.*.upto <= n.*.upto)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn set_during(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_contains_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(stderr, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn set_meets(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_meets_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(stderr, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn set_precedes(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_precedes_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(stderr, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn set_overlaps(arg_a: [*c]Match, arg_b: [*c]Match) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var m: [*c]Match = undefined;
    _ = &m;
    var p: [*c]Match = undefined;
    _ = &p;
    var om: [*c]Match = matches;
    _ = &om;
    var n: [*c]Named = undefined;
    _ = &n;
    var cnt: c_int = 0;
    _ = &cnt;
    matches = null;
    new_named_set(@ptrCast(@alignCast(&SetName)));
    n = namedset;
    {
        m = a;
        while (m != null) : (m = m.*.nxt) {
            if (!(a_overlaps_b(m, b) != 0)) {
                continue;
            }
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = m.*.from;
            p.*.upto = m.*.upto;
            p.*.bind = clone_bound(m.*.bind);
            p.*.nxt = n.*.m;
            n.*.m = p;
            cnt += 1;
        }
    }
    matches = om;
    if (gui != 0) {
        _ = printf("%d patterns stored in %s\n", cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        set_report(stderr, cnt, @ptrCast(@alignCast(&SetName)));
    }
}
pub fn strip_quotes(arg_s: [*c]u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    if ((@as(c_int, s.*) == @as(c_int, '"')) or (@as(c_int, s.*) == @as(c_int, '\''))) {
        _ =
        memcpy(@ptrCast(@alignCast(s)), @ptrCast(@alignCast(s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1))))))), strlen(s));
    }
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        if ((@as(c_int, s.*) == @as(c_int, '"')) or (@as(c_int, s.*) == @as(c_int, '\''))) {
            if (@as(c_int, (s + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '\x00'))
        {
                s.* = '\x00';
                break;
            } else {
                s.* = ' ';
            }
        }
        s += 1;
    }
}
pub fn new_subset(arg_s: [*c]const u8, arg_lst: [*c]Prim) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    var lst = arg_lst;
    _ = &lst;
    var nm: [*c]Prim = undefined;
    _ = &nm;
    {
        nm = lst;
        while (nm != null) : (nm = nm.*.nxt) {
            add_pattern(s, "subset", nm.*.jmp, nm.*.bound, 0);
        }
    }
}
pub fn set_slice(arg_Target: [*c]const
u8, arg_Source: [*c]const u8, arg_Constraint:
[*c]u8) callconv(.c) void {
    var Target = arg_Target;
    _ = &Target;
    var Source = arg_Source;
    _ = &Source;
    var Constraint = arg_Constraint;
    _ = &Constraint;
    var c: Lextok = undefined;
    _ = &c;
    var d: [*c]Lextok = undefined;
    _ = &d;
    var x: [*c]Named = undefined;
    _ = &x;
    x = findset(Source, 1);
    if (!(x != null)) {
        return;
    }
    while ((@as(c_int, Constraint.*)
    == @as(c_int, ' ')) or (@as(c_int,
    Constraint.*) == @as(c_int, '\t')))
    {
        Constraint += 1;
    }
    if (@as(c_int, Constraint.*) == @as(c_int, '(')) {
        d = parse_constraint(Constraint);
    } else {
        set_string_type(&c, Constraint);
        d = &c;
    }
    clone_set(x, d);
    slice_set(x, d, 1);
    new_subset(Target, x.*.cloned);
}
pub fn clone_set(arg_x: [*c]Named, arg_constraint: [*c]Lextok) callconv(.c) void {
    var x = arg_x;
    _ = &x;
    var constraint = arg_constraint;
    _ = &constraint;
    var q: [*c]Prim = null;
    _ = &q;
    var y: [*c]Match = undefined;
    _ = &y;
    var r: [*c]Prim = undefined;
    _ = &r;
    var b: [*c]Bound = undefined;
    _ = &b;
    var n: c_int = undefined;
    _ = &n;
    if (((x.*.cloned != null) and
    (@as(?*anyopaque, @ptrCast(@alignCast(constraint)))
    == @as(?*anyopaque, null))) and (x.*.constraint
    == @as(c_int, 0))) {
        return;
    }
    {
        y = x.*.m;
        while (y != null) : (y = y.*.nxt) {
            r = @ptrCast(@alignCast(emalloc(@sizeOf(Prim), 144)));
            r.*.txt = @as([*c]u8, @constCast("Pattern"));
            r.*.typ = x.*.nm;
            r.*.fnm = if (y.*.from != null) y.*.from.*.fnm else @as([*c]u8, @constCast("fnm"));
            r.*.lnr = if (y.*.from != null) y.*.from.*.lnr else @as(c_int, 0);
            r.*.seq = blk: {
                const ref = &Seq;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            };
            r.*.jmp = y.*.from;
            r.*.bound = y.*.upto;
            if (y.*.bind != null) {
                n = 0;
                {
                    b = y.*.bind;
                    while ((b != null) and (n < @as(c_int, 4))) : (b = b.*.nxt) {
                        if ((b.*.bdef != null) and (b.*.ref != null)) {
                            r.*.mbnd[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &n;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ] = b.*.bdef;
                            r.*.mbnd[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &n;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ] = b.*.ref;
                        }
                        if (b == b.*.nxt) {
                            b.*.nxt = null;
                            _ = fprintf(stderr, "internal error: clone_set\n");
                        }
                    }
                }
            }
            r.*.nxt = q;
            if (q != null) {
                q.*.prv = r;
            }
            q = r;
        }
    }
    x.*.cloned = q;
    x.*.constraint =
    @intFromBool(@as(?*anyopaque, @ptrCast(@alignCast(constraint)))
    != @as(?*anyopaque, null));
}
pub fn clone_all(arg_constraint: [*c]Lextok, arg_ix: c_int) callconv(.c) [*c]Prim {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var constraint = arg_constraint;
    _ = &constraint;
    var ix = arg_ix;
    _ = &ix;
    var x: [*c]Named = undefined;
    _ = &x;
    var t: [*c]Prim = undefined;
    _ = &t;
    var h: [*c]Prim = null;
    _ = &h;
    {
        x = namedset;
        while (x != null) : (x = x.*.nxt) {
            clone_set(x, constraint);
            if (x.*.cloned != null) {
                if (h != null) {
                    t = x.*.cloned;
                    while (t.*.nxt != null) {
                        t = t.*.nxt;
                    }
                    t.*.nxt = h;
                }
                h = x.*.cloned;
                x.*.cloned = null;
            }
        }
    }
    if (!(h != null)) {
        h = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 143)));
        h.*.seq = 0;
    }
    return h;
}
pub fn pe_search_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var ix = arg_ix;
    _ = &ix;
    pe_search(from, upto, ix);
}
pub fn pe_search_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    pe_search_range(from, upto, i.*);
    return null;
}
pub fn pe_search(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
var __zibra_v23666_from: @TypeOf(arg_from) = undefined;
var __zibra_v23672_upto: @TypeOf(arg_upto) = undefined;
var __zibra_v23678_ix: @TypeOf(arg_ix) = undefined;
const __zibra_v23684_static_local___func__ = struct {
        const __func__: [9:0]u8 = "pe_search".*;
    };
var __zibra_v23699_c: [*c]List = undefined;
var __zibra_v23707_t: [*c]Trans = undefined;
var __zibra_v23715_s: [*c]State = undefined;
var __zibra_v23722_dummy: Trans = undefined;
var __zibra_v23730_m: [*c]u8 = undefined;
var __zibra_v23738_p: [*c]u8 = undefined;
var __zibra_v23745_anychange: c_int = undefined;
var __zibra_v23752_mustbreak: c_int = undefined;
var __zibra_v23759_rx: c_int = undefined;
var __zibra_v23766_tmx: c_int = undefined;
var __zibra_v26834_b: [*c]Store = undefined;
var __zibra_v26382_nr: c_int = undefined;
var __zibra_v25591_r: [*c]Range = undefined;
var __zibra_v25707_z: [*c]regex_t = undefined;
var __zibra_v26065_z: [*c]regex_t = undefined;
var __zibra_v25324_mismatch: c_int = undefined;
var __zibra_v24811_mismatch: c_int = undefined;
var __zibra_v23932_place: [*c]Prim = undefined;
var __zibra_pc: usize = 272;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_pc =
if ((thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur
!= null) and (thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].tcur.*.seq
<= __zibra_v23672_upto.*.seq)) 243
else 0; continue :__zibra_machine;
},
2 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur
= thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur.*.nxt;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now
!= null) 231 else 2; continue :__zibra_machine;
},
4 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now
= thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.nxt;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].fullmatch = 0;
__zibra_pc = 2; continue :__zibra_machine;
},
6 => {
__zibra_pc =
if (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].fullmatch
!= 0) 5 else 4; continue :__zibra_machine;
},
7 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].current
= @as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].current;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (__zibra_v23745_anychange != 0) 7 else 2; continue :__zibra_machine;
},
9 => {
free_list(thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].current, __zibra_v23678_ix);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_v23752_mustbreak = 0;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (__zibra_v23699_c != null) 221 else 10; continue :__zibra_machine;
},
12 => {
__zibra_v23699_c = __zibra_v23699_c.*.nxt;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc = if (__zibra_v23707_t != null) 214 else 12; continue :__zibra_machine;
},
14 => {
__zibra_v23707_t = __zibra_v23707_t.*.nxt;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v23752_mustbreak = 0;
__zibra_pc = 12; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (__zibra_v23752_mustbreak != 0) 15 else 14; continue :__zibra_machine;
},
17 => {
__zibra_pc = 10; continue :__zibra_machine;

},
18 => {
_ = printf("\t\tgoto L (%d -> %d) anychange: %d\n",
__zibra_v23715_s.*.seq, __zibra_v23707_t.*.dest,
__zibra_v23745_anychange);
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_pc = if (verbose != 0) 18 else 17; continue :__zibra_machine;
},
20 => {
__zibra_pc =
if (is_accepting(__zibra_v23715_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))],
__zibra_v23707_t.*.dest, __zibra_v23678_ix)
!= 0) 19 else 16; continue :__zibra_machine;
},
21 => {
__zibra_v23745_anychange = 1;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
mk_active(__zibra_v23715_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))],
__zibra_v26834_b, __zibra_v23715_s.*.seq,
__zibra_v23707_t.*.dest, @as(c_int,
1) - thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].current,
__zibra_v23678_ix);
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
_ = printf("==%s:%d: New Binding: %s -> %s (%p)\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.fnm,
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.lnr,
__zibra_v23707_t.*.saveas, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt,
@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v26834_b))));
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc = if (verbose != 0) 23 else 22; continue :__zibra_machine;
},
25 => {
__zibra_v26834_b =
saveas(__zibra_v23715_s, __zibra_v23707_t.*.saveas,
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt,
__zibra_v23678_ix);
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
_ = &__zibra_v26834_b;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_v26834_b = undefined;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
mk_active(__zibra_v23715_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))],
null, __zibra_v23715_s.*.seq, __zibra_v23707_t.*.dest,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].current,
__zibra_v23678_ix);
__zibra_pc = 21; continue :__zibra_machine;
},
29 => {
__zibra_pc = if (__zibra_v23707_t.*.saveas != null) 27 else 28; continue :__zibra_machine;
},
30 => {
leave_state(__zibra_v23699_c.*.s.*.seq,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].current,
__zibra_v23678_ix);
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_v23752_mustbreak = 1;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc = if (__zibra_v23759_rx == @as(c_int, 2)) 31 else 29; continue :__zibra_machine;
},
33 => {
_ = printf("accepted\n");
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_pc = if (verbose != 0) 33 else 32; continue :__zibra_machine;
},
35 => {
_ = printf("rejected..\n");
__zibra_pc = 14; continue :__zibra_machine;
},
36 => {
__zibra_pc = if (verbose != 0) 35 else 14; continue :__zibra_machine;
},
37 => {
__zibra_pc =
if (!((thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free.*.type
& @as(uint, 2)) != 0)) 36 else 34;
continue :__zibra_machine;
},
38 => {
_ = (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free != null) or ((blk: {
                                
                               __assert_fail("thrl[ix].prim_free",
        "reference/upstream/src/cobra_te.c",
        3617, @ptrCast(@alignCast(&__zibra_v23684_static_local___func__.__func__)));
                                                        break :blk 0;
                                                    }) != 0);
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = printf("\texplicit match of '%s' :: ", __zibra_v23730_m);
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_pc = if (verbose != 0) 39 else 38; continue :__zibra_machine;
},
41 => {
__zibra_pc = if (__zibra_v23759_rx != 0) 40 else 29; continue :__zibra_machine;
},
42 => {
mark_prim(__zibra_v23699_c.*.s.*.seq, 2, __zibra_v23678_ix);
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
_ = (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_stack != null) or ((blk: {
                                
                               __assert_fail("thrl[ix].prim_stack",
        "reference/upstream/src/cobra_te.c",
        3608, @ptrCast(@alignCast(&__zibra_v23684_static_local___func__.__func__)));
                                                        break :blk 0;
                                                    }) != 0);
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
_ = printf("\texplicit match of %s\n", __zibra_v23730_m);
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_pc = if (verbose != 0) 44 else 43; continue :__zibra_machine;
},
46 => {
__zibra_pc =
if (((@as(c_int, __zibra_v23730_m.*)
== @as(c_int, '{')) or (@as(c_int,
__zibra_v23730_m.*) == @as(c_int,
'('))) or (@as(c_int, __zibra_v23730_m.*)
== @as(c_int, '['))) 45 else 41;
continue :__zibra_machine;
},
47 => {
__zibra_pc = if (__zibra_v23707_t.*.match != 0) 46 else 29; continue :__zibra_machine;
},
48 => {
__zibra_pc =
if (@as(c_int, (__zibra_v23730_m
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) ==
@as(c_int, '\x00')) 47 else 29; continue
:__zibra_machine;
},
49 => {
__zibra_pc =
if (__zibra_v23707_t.*.match != @intFromBool(__zibra_v23766_tmx
!= @as(c_int, 0))) 48 else 16; continue
:__zibra_machine;
},
50 => {
__zibra_v23766_tmx = regexec(__zibra_v23707_t.*.t, __zibra_v23730_m, 0, null, 0);
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
__zibra_v23766_tmx =
strcmp(__zibra_v23730_m, __zibra_v23738_p
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 49; continue :__zibra_machine;
},
52 => {
__zibra_v23766_tmx = strncmp(__zibra_v23730_m, "const", 5);
__zibra_pc = 49; continue :__zibra_machine;
},
53 => {
__zibra_v23766_tmx = strcmp(__zibra_v23730_m, __zibra_v23738_p);
__zibra_pc = 49; continue :__zibra_machine;
},
54 => {
__zibra_pc =
if ((@as(c_int, __zibra_v23707_t.*.pat.*)
== @as(c_int, '@')) and (strcmp(__zibra_v23738_p,
"const") == @as(c_int, 0))) 52 else
53; continue :__zibra_machine;
},
55 => {
__zibra_pc =
if (@as(c_int, __zibra_v23738_p.*)
== @as(c_int, '\\')) 51 else 54;
continue :__zibra_machine;
},
56 => {
__zibra_pc =
if ((@as(c_int, __zibra_v23738_p.*)
== @as(c_int, '/')) and (strlen(__zibra_v23738_p)
> @as(usize, 1))) 50 else 55; continue
:__zibra_machine;
},
57 => {
__zibra_v23738_p =
__zibra_v23707_t.*.pat + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1)))));
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_v23730_m = tp_desc(thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.typ);
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v23738_p = @as([*c]u8, @constCast("{"));
__zibra_pc = 56; continue :__zibra_machine;
},
60 => {
__zibra_pc =
if (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.curly)
== __zibra_v26382_nr) 59 else 56;
continue :__zibra_machine;
},
61 => {
__zibra_v23738_p = @as([*c]u8, @constCast("("));
__zibra_pc = 56; continue :__zibra_machine;
},
62 => {
__zibra_pc =
if (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.round)
== __zibra_v26382_nr) 61 else 56;
continue :__zibra_machine;
},
63 => {
__zibra_v23738_p = @as([*c]u8, @constCast("["));
__zibra_pc = 56; continue :__zibra_machine;
},
64 => {
__zibra_pc =
if (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.bracket)
== __zibra_v26382_nr) 63 else 56;
continue :__zibra_machine;
},
65 => {
__zibra_pc = switch (@as(c_int, __zibra_v23738_p[@as(c_int, 0)])) {
@as(c_int, '{') => 60,
@as(c_int, '(') => 62,
@as(c_int, '[') => 64,
else => 56,
}; continue :__zibra_machine;
},
66 => {
_ = &__zibra_v26382_nr;
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_v26382_nr = atoi(&__zibra_v23738_p[@as(c_int, 2)]);
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc =
if ((@as(c_int, __zibra_v23738_p[@as(c_int,
1)]) == @as(c_int, '@')) and ((if
(false) isdigit(__zibra_v23738_p[@as(c_int,
2)]) else @intFromBool((@as(c_uint,
@bitCast(@as(c_int, @as(c_int, __zibra_v23738_p
[@as(c_int, 2)])))) -% @as(c_uint,
'0')) < @as(c_uint, 10))) != 0))
67 else 56; continue :__zibra_machine;
},
69 => {
__zibra_v23738_p = __zibra_v23707_t.*.pat;
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_v23730_m = thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_pc =
if (@as(c_int, __zibra_v23707_t.*.pat.*)
== @as(c_int, '@')) 58 else 70; continue
:__zibra_machine;
},
72 => {
__zibra_pc = if (__zibra_v25591_r != null) 105 else 14; continue :__zibra_machine;
},
73 => {
__zibra_v25591_r = __zibra_v25591_r.*.@"or";
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_pc = 29; continue :__zibra_machine;

},
75 => {
_ = printf(" matched\n");
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_pc = if (verbose != 0) 75 else 74; continue :__zibra_machine;
},
77 => {
_ = printf(" not matched\n");
__zibra_pc = 73; continue :__zibra_machine;
},
78 => {
__zibra_pc = if (verbose != 0) 77 else 73; continue :__zibra_machine;
},
79 => {
__zibra_pc =
if (recall(__zibra_v23699_c.*.s,
&__zibra_v23722_dummy, __zibra_v23730_m,
__zibra_v23678_ix) != 0) 76 else
78; continue :__zibra_machine;
},
80 => {
_ = printf("\tbound var ref '%s' vs '%s'\n", __zibra_v23738_p, __zibra_v23730_m);
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_pc = if (verbose != 0) 80 else 79; continue :__zibra_machine;
},
82 => {
__zibra_v23722_dummy.recall =
__zibra_v23738_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_pc = 29; continue :__zibra_machine;

},
84 => {
__zibra_pc =
if (strcmp(__zibra_v23730_m, __zibra_v23738_p)
== @as(c_int, 0)) 83 else 73; continue
:__zibra_machine;
},
85 => {
__zibra_pc =
if ((@as(c_int, __zibra_v23738_p.*)
== @as(c_int, ':')) and (@as(c_int,
(__zibra_v23738_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
@as(c_int, '\x00'))) 82 else 84;
continue :__zibra_machine;
},
86 => {
__zibra_pc = 29; continue :__zibra_machine;

},
87 => {
_ = printf("regex matches -> accept\n");
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
__zibra_pc = if (verbose != 0) 87 else 86; continue :__zibra_machine;
},
89 => {
__zibra_pc = if (__zibra_v23766_tmx == @as(c_int, 0)) 88 else 85; continue :__zibra_machine;
},
90 => {
__zibra_v23766_tmx =
if (__zibra_v25707_z != null) regexec(__zibra_v25707_z,
__zibra_v23730_m, 0, null, 0) else
@as(c_int, 0);
__zibra_pc = 89; continue :__zibra_machine;
},
91 => {
_ = &__zibra_v25707_z;
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
__zibra_v25707_z =
te_regstart(__zibra_v23738_p + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1))))), 2, __zibra_v23678_ix);
__zibra_pc = 91; continue :__zibra_machine;
},
93 => {
__zibra_v23766_tmx =
strcmp(__zibra_v23730_m, __zibra_v23738_p
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 89; continue :__zibra_machine;
},
94 => {
__zibra_v23766_tmx = strncmp(__zibra_v23730_m, "const", 5);
__zibra_pc = 89; continue :__zibra_machine;
},
95 => {
__zibra_v23766_tmx = strcmp(__zibra_v23730_m, __zibra_v23738_p);
__zibra_pc = 89; continue :__zibra_machine;
},
96 => {
__zibra_pc =
if ((@as(c_int, __zibra_v25591_r.*.pat.*)
== @as(c_int, '@')) and (strcmp(__zibra_v23738_p,
"const") == @as(c_int, 0))) 94 else
95; continue :__zibra_machine;
},
97 => {
__zibra_pc =
if (@as(c_int, __zibra_v23738_p.*)
== @as(c_int, '\\')) 93 else 96;
continue :__zibra_machine;
},
98 => {
__zibra_pc =
if ((@as(c_int, __zibra_v23738_p.*)
== @as(c_int, '/')) and (strlen(__zibra_v23738_p)
> @as(usize, 1))) 92 else 97; continue
:__zibra_machine;
},
99 => {
__zibra_v23738_p =
__zibra_v25591_r.*.pat + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1)))));
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v23730_m = tp_desc(thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.typ);
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_pc = 29; continue :__zibra_machine;

},
102 => {
__zibra_pc =
if (strcmp(__zibra_v23738_p, ".")
== @as(c_int, 0)) 101 else 98; continue
:__zibra_machine;
},
103 => {
__zibra_v23738_p = __zibra_v25591_r.*.pat;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v23730_m = thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt;
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_pc =
if (@as(c_int, __zibra_v25591_r.*.pat.*)
== @as(c_int, '@')) 100 else 104;
continue :__zibra_machine;
},
106 => {
__zibra_v25591_r = __zibra_v23707_t.*.@"or";
__zibra_pc = 72; continue :__zibra_machine;
},
107 => {
__zibra_pc = 29; continue :__zibra_machine;

},
108 => {
__zibra_pc = if (__zibra_v25591_r != null) 14 else 107; continue :__zibra_machine;
},
109 => {
__zibra_pc = if (__zibra_v25591_r != null) 136 else 108; continue :__zibra_machine;
},
110 => {
__zibra_v25591_r = __zibra_v25591_r.*.@"or";
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_pc =
if ((strcmp(__zibra_v23730_m, __zibra_v23738_p)
== @as(c_int, 0)) or ((strcmp(__zibra_v23738_p,
"const") == @as(c_int, 0)) and (strncmp(__zibra_v23730_m,
"const", 5) == @as(c_int, 0)))) 108
else 110; continue :__zibra_machine;
},
112 => {
__zibra_v23738_p =
__zibra_v25591_r.*.pat + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1)))));
__zibra_pc = 111; continue :__zibra_machine;
},
113 => {
__zibra_v23730_m = tp_desc(thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.typ);
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
_ = printf(" matching\n");
__zibra_pc = 110; continue :__zibra_machine;
},
115 => {
__zibra_pc = if (verbose != 0) 114 else 110; continue :__zibra_machine;
},
116 => {
_ = printf(" not matching\n");
__zibra_pc = 108; continue :__zibra_machine;
},
117 => {
__zibra_pc = if (verbose != 0) 116 else 108; continue :__zibra_machine;
},
118 => {
__zibra_pc =
if (recall(__zibra_v23699_c.*.s,
&__zibra_v23722_dummy, __zibra_v23730_m,
__zibra_v23678_ix) != 0) 115 else
117; continue :__zibra_machine;
},
119 => {
_ = printf("\tbound var ^'%s' vs '%s'\t", __zibra_v23738_p, __zibra_v23730_m);
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_pc = if (verbose != 0) 119 else 118; continue :__zibra_machine;
},
121 => {
__zibra_v23722_dummy.recall =
__zibra_v23738_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
__zibra_pc =
if (strcmp(__zibra_v23730_m, __zibra_v23738_p)
== @as(c_int, 0)) 108 else 110; continue
:__zibra_machine;
},
123 => {
__zibra_pc =
if ((@as(c_int, __zibra_v23738_p.*)
== @as(c_int, ':')) and (@as(c_int,
(__zibra_v23738_p + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) !=
@as(c_int, '\x00'))) 121 else 122;
continue :__zibra_machine;
},
124 => {
_ = printf("regex matches -> reject\n");
__zibra_pc = 108; continue :__zibra_machine;
},
125 => {
__zibra_pc = if (verbose != 0) 124 else 108; continue :__zibra_machine;
},
126 => {
__zibra_pc = if (__zibra_v23766_tmx == @as(c_int, 0)) 125 else 123; continue :__zibra_machine;
},
127 => {
__zibra_v23766_tmx =
if (__zibra_v26065_z != null) regexec(__zibra_v26065_z,
__zibra_v23730_m, 0, null, 0) else
@as(c_int, 0);
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
_ = &__zibra_v26065_z;
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_v26065_z =
te_regstart(__zibra_v23738_p + @as(usize,
@bitCast(@as(isize, @intCast(@as(c_int,
1))))), 3, __zibra_v23678_ix);
__zibra_pc = 128; continue :__zibra_machine;
},
130 => {
__zibra_v23766_tmx =
strcmp(__zibra_v23730_m, __zibra_v23738_p
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 126; continue :__zibra_machine;
},
131 => {
__zibra_v23766_tmx = strcmp(__zibra_v23730_m, __zibra_v23738_p);
__zibra_pc = 126; continue :__zibra_machine;
},
132 => {
__zibra_pc =
if (@as(c_int, __zibra_v23738_p.*)
== @as(c_int, '\\')) 130 else 131;
continue :__zibra_machine;
},
133 => {
__zibra_pc =
if ((@as(c_int, __zibra_v23738_p.*)
== @as(c_int, '/')) and (strlen(__zibra_v23738_p)
> @as(usize, 1))) 129 else 132; continue
:__zibra_machine;
},
134 => {
__zibra_v23738_p = __zibra_v25591_r.*.pat;
__zibra_pc = 133; continue :__zibra_machine;
},
135 => {
__zibra_v23730_m = thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt;
__zibra_pc = 134; continue :__zibra_machine;
},
136 => {
__zibra_pc =
if (@as(c_int, __zibra_v25591_r.*.pat.*)
== @as(c_int, '@')) 113 else 135;
continue :__zibra_machine;
},
137 => {
__zibra_v25591_r = __zibra_v23707_t.*.@"or";
__zibra_pc = 109; continue :__zibra_machine;
},
138 => {
__zibra_pc = if (__zibra_v23707_t.*.match != 0) 106 else 137; continue :__zibra_machine;
},
139 => {
_ = &__zibra_v25591_r;
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_v25591_r = undefined;
__zibra_pc = 139; continue :__zibra_machine;
},
141 => {
__zibra_pc = if (__zibra_v23707_t.*.@"or" != null) 140 else 71; continue :__zibra_machine;
},
142 => {
__zibra_pc = 10; continue :__zibra_machine;

},
143 => {
__zibra_pc =
if (is_accepting(__zibra_v23715_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))],
__zibra_v23707_t.*.dest, __zibra_v23678_ix)
!= 0) 142 else 14; continue :__zibra_machine;
},
144 => {
__zibra_v23745_anychange = 1;
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
mk_active(__zibra_v23715_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))],
null, __zibra_v23715_s.*.seq, __zibra_v23707_t.*.dest,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].current,
__zibra_v23678_ix);
__zibra_pc = 144; continue :__zibra_machine;
},
146 => {
_ = printf("accepted (%d)\n", thrl
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free.*.type);
__zibra_pc = 145; continue :__zibra_machine;
},
147 => {
__zibra_pc = if (verbose != 0) 146 else 145; continue :__zibra_machine;
},
148 => {
_ = printf("rejected.\n");
__zibra_pc = 14; continue :__zibra_machine;
},
149 => {
__zibra_pc = if (verbose != 0) 148 else 14; continue :__zibra_machine;
},
150 => {
__zibra_pc =
if (!((thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free.*.type
& @as(uint, 1)) != 0) or (__zibra_v25324_mismatch
!= 0)) 149 else 147; continue :__zibra_machine;
},
151 => {
__zibra_v25324_mismatch =
check_match(__zibra_v23715_s.*.seq,
1, __zibra_v25324_mismatch, __zibra_v23678_ix);
__zibra_pc = 150; continue :__zibra_machine;
},
152 => {
__zibra_v25324_mismatch =
@intFromBool(!((thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].prim_free.*.i_state
& @as(uint, @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v23715_s.*.seq)))))
!= 0));
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
__zibra_v25324_mismatch =
@intFromBool(@as(ulong, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].prim_free.*.i_state)
!= @as(ulong, @bitCast(@as(c_long,
__zibra_v23715_s.*.seq))));
__zibra_pc = 151; continue :__zibra_machine;
},
154 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
152 else 153; continue :__zibra_machine;
},
155 => {
_ = (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free != null) or ((blk: {
                                
                           __assert_fail("thrl[ix].prim_free",
        "reference/upstream/src/cobra_te.c",
        3400, @ptrCast(@alignCast(&__zibra_v23684_static_local___func__.__func__)));
                                                    break :blk 0;
                                                }) != 0);
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
_ = printf("\timplicit ^ MATCH of '%s' :: ",
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt);
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
__zibra_pc = if (verbose != 0) 156 else 155; continue :__zibra_machine;
},
158 => {
_ = &__zibra_v25324_mismatch;
__zibra_pc = 157; continue :__zibra_machine;
},
159 => {
__zibra_v25324_mismatch = undefined;
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
__zibra_pc =
if (!(__zibra_v23707_t.*.match !=
0) and (__zibra_v23759_rx != 0))
159 else 145; continue :__zibra_machine;
},
161 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_stack.*.i_state
|= @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v23715_s.*.seq)));
__zibra_pc = 160; continue :__zibra_machine;
},
162 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_stack.*.i_state
= @bitCast(@as(c_int, __zibra_v23715_s.*.seq));
__zibra_pc = 160; continue :__zibra_machine;
},
163 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
161 else 162; continue :__zibra_machine;
},
164 => {
mark_prim(__zibra_v23699_c.*.s.*.seq, 1, __zibra_v23678_ix);
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
_ = (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_stack != null) or ((blk: {
                                
                           __assert_fail("thrl[ix].prim_stack",
        "reference/upstream/src/cobra_te.c",
        3385, @ptrCast(@alignCast(&__zibra_v23684_static_local___func__.__func__)));
                                                    break :blk 0;
                                                }) != 0);
__zibra_pc = 164; continue :__zibra_machine;
},
166 => {
_ = printf("\timplicit ^ match of %s\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt);
__zibra_pc = 165; continue :__zibra_machine;
},
167 => {
__zibra_pc = if (verbose != 0) 166 else 165; continue :__zibra_machine;
},
168 => {
__zibra_pc =
if (!(__zibra_v23707_t.*.match !=
0) and (((@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '{'))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '(')))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '['))))
167 else 160; continue :__zibra_machine;
},
169 => {
__zibra_pc =
if (recall(__zibra_v23699_c.*.s,
__zibra_v23707_t, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt,
__zibra_v23678_ix) != 0) 168 else
14; continue :__zibra_machine;
},
170 => {
__zibra_pc = if (__zibra_v23707_t.*.recall != null) 169 else 141; continue :__zibra_machine;
},
171 => {
__zibra_pc = 10; continue :__zibra_machine;

},
172 => {
__zibra_pc =
if (is_accepting(__zibra_v23715_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))],
__zibra_v23707_t.*.dest, __zibra_v23678_ix)
!= 0) 171 else 14; continue :__zibra_machine;
},
173 => {
__zibra_v23745_anychange = 1;
__zibra_pc = 172; continue :__zibra_machine;
},
174 => {
mk_active(__zibra_v23715_s.*.bindings
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))],
null, __zibra_v23715_s.*.seq, __zibra_v23707_t.*.dest,
@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].current,
__zibra_v23678_ix);
__zibra_pc = 173; continue :__zibra_machine;
},
175 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now
= thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.prv;
__zibra_pc = 174; continue :__zibra_machine;
},
176 => {
_ = fprintf(stderr, "%s:%d: re error for . (s%d->s%d) <%p>\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur.*.fnm,
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur.*.lnr,
__zibra_v23715_s.*.seq, __zibra_v23707_t.*.dest,
@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v23707_t.*.nxt))));
__zibra_pc = 12; continue :__zibra_machine;
},
177 => {
__zibra_pc =
if (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.prv
!= null) 175 else 176; continue :__zibra_machine;
},
178 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_stack.*.i_state
|= @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v23715_s.*.seq)));
__zibra_pc = 174; continue :__zibra_machine;
},
179 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_stack.*.i_state
= @bitCast(@as(c_int, __zibra_v23715_s.*.seq));
__zibra_pc = 174; continue :__zibra_machine;
},
180 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
178 else 179; continue :__zibra_machine;
},
181 => {
mark_prim(__zibra_v23699_c.*.s.*.seq, 1, __zibra_v23678_ix);
__zibra_pc = 180; continue :__zibra_machine;
},
182 => {
_ = (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_stack != null) or ((blk: {
                                
                           __assert_fail("thrl[ix].prim_stack",
        "reference/upstream/src/cobra_te.c",
        3317, @ptrCast(@alignCast(&__zibra_v23684_static_local___func__.__func__)));
                                                    break :blk 0;
                                                }) != 0);
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
_ = printf("\timplicit . match of %s\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt);
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_pc = if (verbose != 0) 183 else 182; continue :__zibra_machine;
},
185 => {
_ = printf("rejected [%d %d %d]\n",
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free.*.type,
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free.*.i_state,
__zibra_v23715_s.*.seq);
__zibra_pc = 14; continue :__zibra_machine;
},
186 => {
__zibra_pc = if (verbose != 0) 185 else 14; continue :__zibra_machine;
},
187 => {
_ = printf("accepted (%d)\n", thrl
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free.*.type);
__zibra_pc = 174; continue :__zibra_machine;
},
188 => {
__zibra_pc = if (verbose != 0) 187 else 174; continue :__zibra_machine;
},
189 => {
__zibra_pc =
if (!((thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free.*.type
& @as(uint, 1)) != 0) or (__zibra_v24811_mismatch
!= 0)) 186 else 188; continue :__zibra_machine;
},
190 => {
__zibra_v24811_mismatch =
check_match(__zibra_v23715_s.*.seq,
1, __zibra_v24811_mismatch, __zibra_v23678_ix);
__zibra_pc = 189; continue :__zibra_machine;
},
191 => {
__zibra_v24811_mismatch =
@intFromBool(!((thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].prim_free.*.i_state
& @as(uint, @bitCast(@as(c_int, @as(c_int,
1) << @intCast(__zibra_v23715_s.*.seq)))))
!= 0));
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
__zibra_v24811_mismatch =
@intFromBool(thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].prim_free.*.i_state
!= @as(uint, @bitCast(@as(c_int,
__zibra_v23715_s.*.seq))));
__zibra_pc = 190; continue :__zibra_machine;
},
193 => {
__zibra_pc =
if (@as(ulong, @bitCast(@as(c_long,
Seq))) < (@as(c_ulong, 8) *% @sizeOf(uint)))
191 else 192; continue :__zibra_machine;
},
194 => {
_ = (thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].prim_free != null) or ((blk: {
                                
                           __assert_fail("thrl[ix].prim_free",
        "reference/upstream/src/cobra_te.c",
        3331, @ptrCast(@alignCast(&__zibra_v23684_static_local___func__.__func__)));
                                                    break :blk 0;
                                                }) != 0);
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
_ = printf("\timplicit . match of '%s' :: ",
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt);
__zibra_pc = 194; continue :__zibra_machine;
},
196 => {
__zibra_pc = if (verbose != 0) 195 else 194; continue :__zibra_machine;
},
197 => {
_ = &__zibra_v24811_mismatch;
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
__zibra_v24811_mismatch = undefined;
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
__zibra_pc = if (__zibra_v23759_rx != 0) 198 else 174; continue :__zibra_machine;
},
200 => {
__zibra_pc =
if (((@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '{'))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '(')))
or (@as(c_int, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt
[@as(c_int, 0)]) == @as(c_int, '[')))
184 else 199; continue :__zibra_machine;
},
201 => {
__zibra_pc = if (!(__zibra_v23707_t.*.match != 0)) 177 else 200; continue :__zibra_machine;
},
202 => {
__zibra_pc = if (!(__zibra_v23707_t.*.pat != null)) 201 else 170; continue :__zibra_machine;
},
203 => {
_ = printf("\tconstraint %d fails (S%d -> S%d) <%s>\n",
__zibra_v23707_t.*.cond, __zibra_v23715_s.*.seq,
__zibra_v23707_t.*.dest, thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt);
__zibra_pc = 14; continue :__zibra_machine;
},
204 => {
__zibra_pc = if (verbose != 0) 203 else 14; continue :__zibra_machine;
},
205 => {
_ = printf("\t%s:%d: '%s' constraint %d holds (%d) " ++
"(S%d -> S%d)\n", thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.fnm,
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.lnr,
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.txt,
__zibra_v23707_t.*.cond, (if (thrl
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.jmp
!= null) thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.jmp.*.lnr
else @as(c_int, 0)) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.lnr,
__zibra_v23715_s.*.seq, __zibra_v23707_t.*.dest);
__zibra_pc = 202; continue :__zibra_machine;
},
206 => {
__zibra_pc = if (verbose != 0) 205 else 202; continue :__zibra_machine;
},
207 => {
__zibra_pc =
if (!(evaluate(thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now,
constraints[@bitCast(@as(isize, @intCast(__zibra_v23707_t.*.cond)))],
1, __zibra_v23678_ix) != 0)) 204
else 206; continue :__zibra_machine;
},
208 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].e_bindings
= __zibra_v23715_s.*.bindings[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))];
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
__zibra_pc =
if ((has_positions != 0) and (__zibra_v23707_t.*.cond
!= 0)) 208 else 202; continue :__zibra_machine;
},
210 => {
_ = printf(" <constraint %d>\n", __zibra_v23707_t.*.cond);
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
_ = printf("\n");
__zibra_pc = 209; continue :__zibra_machine;
},
212 => {
__zibra_pc = if (__zibra_v23707_t.*.cond != 0) 210 else 211; continue :__zibra_machine;
},
213 => {
_ = printf("\tcheck %d->%d\t%s, pat: '%s',  %s,  " ++
"%s\t:: nxt S%d", __zibra_v23715_s.*.seq,
__zibra_v23707_t.*.dest, if (__zibra_v23707_t.*.match
!= 0) @as([*c]u8, @constCast("match"))
else @as([*c]u8, @constCast("-nomatch-")),
if (__zibra_v23707_t.*.pat != null)
__zibra_v23707_t.*.pat else @as([*c]u8,
@constCast(" -nopat- ")), if (__zibra_v23707_t.*.recall
!= null) @as([*c]u8, @constCast("recall"))
else @as([*c]u8, @constCast("-norecall-")),
if (__zibra_v23707_t.*.@"or" != null)
@as([*c]u8, @constCast("or")) else
@as([*c]u8, @constCast("no_or")),
if ((__zibra_v23699_c.*.nxt != null)
and (__zibra_v23699_c.*.nxt.*.s !=
null)) __zibra_v23699_c.*.nxt.*.s.*.seq
else -@as(c_int, 1));
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
__zibra_pc = if (verbose != 0) 213 else 209; continue :__zibra_machine;
},
215 => {
__zibra_v23707_t = __zibra_v23715_s.*.trans;
__zibra_pc = 13; continue :__zibra_machine;
},
216 => {
_ = printf("S%d: constraint does not hold\n", __zibra_v23715_s.*.seq);
__zibra_pc = 12; continue :__zibra_machine;
},
217 => {
__zibra_pc = if (verbose != 0) 216 else 12; continue :__zibra_machine;
},
218 => {
__zibra_pc =
if (!(evaluate(thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now,
constraints[@bitCast(@as(isize, @intCast(__zibra_v23715_s.*.seq)))],
1, __zibra_v23678_ix) != 0)) 217
else 215; continue :__zibra_machine;
},
219 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].e_bindings
= __zibra_v23715_s.*.bindings[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))];
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
__zibra_pc =
if ((!(has_positions != 0) and (__zibra_v23715_s.*.seq
< @as(c_int, 256))) and (constraints
[@bitCast(@as(isize, @intCast(__zibra_v23715_s.*.seq)))]
!= null)) 219 else 215; continue
:__zibra_machine;
},
221 => {
__zibra_v23715_s = __zibra_v23699_c.*.s;
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
__zibra_v23699_c =
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].curstates
[@bitCast(@as(isize, @intCast(thrl
[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].current)))];
__zibra_pc = 11; continue :__zibra_machine;
},
223 => {
show_curstate(__zibra_v23759_rx, __zibra_v23678_ix);
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
__zibra_pc = if (verbose != 0) 223 else 222; continue :__zibra_machine;
},
225 => {
__zibra_v23759_rx = check_level(__zibra_v23678_ix);
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
__zibra_v23759_rx = 0;
__zibra_pc = 224; continue :__zibra_machine;
},
227 => {
__zibra_pc =
if (@as(c_int, (thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].q_now.*.txt
+ @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))).*) ==
@as(c_int, '\x00')) 225 else 226;
continue :__zibra_machine;
},
228 => {
__zibra_v23745_anychange = 0;
__zibra_pc = 227; continue :__zibra_machine;
},
229 => {
_ = printf("stop match attempt at file boundary\n");
__zibra_pc = 2; continue :__zibra_machine;
},
230 => {
__zibra_pc = if (verbose != 0) 229 else 2; continue :__zibra_machine;
},
231 => {
__zibra_pc =
if (!(across_file_match != 0) and
(thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now.*.fnm
!= thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur.*.fnm))
230 else 228; continue :__zibra_machine;
},
232 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].q_now
= thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur;
__zibra_pc = 3; continue :__zibra_machine;
},
233 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur = __zibra_v23932_place;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
stream = 2;
__zibra_pc = 232; continue :__zibra_machine;
},
235 => {
__zibra_pc =
if (add_stream(thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].tcur)
!= 0) 233 else 234; continue :__zibra_machine;
},
236 => {
_ = &__zibra_v23932_place;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v23932_place = thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur;
__zibra_pc = 236; continue :__zibra_machine;
},
238 => {
__zibra_pc =
if ((stream == @as(c_int, 1)) and
((thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur.*.seq
+ @as(c_int, 100)) > plst.*.seq))
237 else 232; continue :__zibra_machine;
},
239 => {
clr_stacks(__zibra_v23678_ix);
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
copy_list(2, __zibra_v23678_ix, thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].current);
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
free_list(@as(c_int, 1) - thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].current,
__zibra_v23678_ix);
__zibra_pc = 240; continue :__zibra_machine;
},
242 => {
free_list(thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].current, __zibra_v23678_ix);
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
__zibra_pc =
if ((Topmode != 0) and (thrl[@bitCast(@as(isize,
@intCast(__zibra_v23678_ix)))].tcur.*.mark
== @as(c_int, 0))) 2 else 242; continue
:__zibra_machine;
},
244 => {
thrl[@bitCast(@as(isize, @intCast(__zibra_v23678_ix)))].tcur = __zibra_v23666_from;
__zibra_pc = 1; continue :__zibra_machine;
},
245 => {
_ = memset(@ptrCast(@alignCast(&__zibra_v23722_dummy)), 0, @sizeOf(Trans));
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
_ = &__zibra_v23766_tmx;
__zibra_pc = 245; continue :__zibra_machine;
},
247 => {
__zibra_v23766_tmx = undefined;
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
_ = &__zibra_v23759_rx;
__zibra_pc = 247; continue :__zibra_machine;
},
249 => {
__zibra_v23759_rx = undefined;
__zibra_pc = 248; continue :__zibra_machine;
},
250 => {
_ = &__zibra_v23752_mustbreak;
__zibra_pc = 249; continue :__zibra_machine;
},
251 => {
__zibra_v23752_mustbreak = 0;
__zibra_pc = 250; continue :__zibra_machine;
},
252 => {
_ = &__zibra_v23745_anychange;
__zibra_pc = 251; continue :__zibra_machine;
},
253 => {
__zibra_v23745_anychange = 0;
__zibra_pc = 252; continue :__zibra_machine;
},
254 => {
_ = &__zibra_v23738_p;
__zibra_pc = 253; continue :__zibra_machine;
},
255 => {
__zibra_v23738_p = undefined;
__zibra_pc = 254; continue :__zibra_machine;
},
256 => {
_ = &__zibra_v23730_m;
__zibra_pc = 255; continue :__zibra_machine;
},
257 => {
__zibra_v23730_m = undefined;
__zibra_pc = 256; continue :__zibra_machine;
},
258 => {
_ = &__zibra_v23722_dummy;
__zibra_pc = 257; continue :__zibra_machine;
},
259 => {
__zibra_v23722_dummy = undefined;
__zibra_pc = 258; continue :__zibra_machine;
},
260 => {
_ = &__zibra_v23715_s;
__zibra_pc = 259; continue :__zibra_machine;
},
261 => {
__zibra_v23715_s = undefined;
__zibra_pc = 260; continue :__zibra_machine;
},
262 => {
_ = &__zibra_v23707_t;
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_v23707_t = undefined;
__zibra_pc = 262; continue :__zibra_machine;
},
264 => {
_ = &__zibra_v23699_c;
__zibra_pc = 263; continue :__zibra_machine;
},
265 => {
__zibra_v23699_c = undefined;
__zibra_pc = 264; continue :__zibra_machine;
},
266 => {
_ = &__zibra_v23684_static_local___func__;
__zibra_pc = 265; continue :__zibra_machine;
},
267 => {
_ = &__zibra_v23678_ix;
__zibra_pc = 266; continue :__zibra_machine;
},
268 => {
__zibra_v23678_ix = arg_ix;
__zibra_pc = 267; continue :__zibra_machine;
},
269 => {
_ = &__zibra_v23672_upto;
__zibra_pc = 268; continue :__zibra_machine;
},
270 => {
__zibra_v23672_upto = arg_upto;
__zibra_pc = 269; continue :__zibra_machine;
},
271 => {
_ = &__zibra_v23666_from;
__zibra_pc = 270; continue :__zibra_machine;
},
272 => {
__zibra_v23666_from = arg_from;
__zibra_pc = 271; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn json_convert(arg_s: [*c]const u8) c_int {
    var s = arg_s;
    _ = &s;
    var ns: [*c]Named = undefined;
    _ = &ns;
    var m: [*c]Match = undefined;
    _ = &m;
    var n: c_int = 0;
    _ = &n;
    ns = findset(s, 1);
    if ((ns != null) and (ns.*.m != null)) {
        m = matches;
        matches = ns.*.m;
        _ = do_markups(s);
        n = matches2marks(0);
        matches = m;
    }
    return n;
}
pub export fn undo_matches() void {
    var tmp: [*c]Match = undefined;
    _ = &tmp;
    tmp = matches;
    matches = old_matches;
    old_matches = tmp;
}
pub export fn patterns_create() void {
    var om: [*c]Match = matches;
    _ = &om;
    var p: [*c]Match = undefined;
    _ = &p;
    var w: [*c]Prim = undefined;
    _ = &w;
    var p_cnt: c_int = 0;
    _ = &p_cnt;
    var m_cnt: c_int = 0;
    _ = &m_cnt;
    matches = null;
    {
        w = prim;
        while (w != null) : (w = if (w != null) w.*.nxt else w) {
            if (w.*.mark == @as(c_int, 0)) {
                continue;
            }
            m_cnt += 1;
            p = @ptrCast(@alignCast(emalloc(@sizeOf(Match), 100)));
            p.*.from = w;
            while ((w != null) and (w.*.mark != 0)) {
                w = w.*.nxt;
                m_cnt += 1;
            }
            p.*.upto = if ((w != null) and (w.*.prv != null)) w.*.prv else plst;
            p.*.nxt = matches;
            matches = p;
            p_cnt += 1;
        }
    }
    if (p_cnt > @as(c_int, 0)) {
        new_named_set(@ptrCast(@alignCast(&SetName)));
    }
    matches = om;
    if (gui != 0) {
        _ =
        printf("%d matches stored in %s (patterns_create)\n",
        p_cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    } else {
        if ((verbose != 0) or ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0))) {
            _ =
        printf("%d marks -> %d patterns stored in %s\n",
        m_cnt, p_cnt, @as([*c]u8, @ptrCast(@alignCast(&SetName))));
        }
    }
}
pub export fn patterns_json(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var q: [*c]Named = undefined;
    _ = &q;
    var m: [*c]Match = undefined;
    _ = &m;
    var t: [*c]u8 = undefined;
    _ = &t;
    var first_entry: c_int = 1;
    _ = &first_entry;
    q = findset(s, 0);
    if (!(q != null)) {
        if ((!(json_format != 0) and !(no_display != 0)) and !(no_match != 0)) {
            _ = fprintf(stderr, "pattern set '%s' not found\n", s);
        }
        return;
    }
    {
        m = q.*.m;
        while (m != null) : (m = m.*.nxt) {
            if ((has_suppress_tags != 0) and (matches_suppress(m.*.from, m.*.msg) != 0)) {
                if (verbose != 0) {
                    _ =
        fprintf(stderr, "%s:%d: warning suppressed by tag match\n",
        m.*.from.*.fnm, m.*.from.*.lnr);
                }
                continue;
            }
            if (m.*.msg != null) {
                _ =
        strncpy(@ptrCast(@alignCast(&json_msg)),
        m.*.msg, @sizeOf(@TypeOf(json_msg))
        -% @as(c_ulong, 1));
            } else if (strcmp(m.*.from.*.fnm, m.*.upto.*.fnm) == @as(c_int, 0)) {
                _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "lines %d..%d", m.*.from.*.lnr, m.*.upto.*.lnr);
            } else {
                _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "%s:%d..%s:%d", m.*.from.*.fnm, m.*.from.*.lnr,
        m.*.upto.*.fnm, m.*.upto.*.lnr);
            }
            t = if (q.*.msg != null) q.*.msg else q.*.nm;
            json_match(s, t, @ptrCast(@alignCast(&json_msg)), m.*.from, m.*.upto, first_entry);
            first_entry = 0;
        }
    }
}
pub export fn patterns_list(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    if (strlen(s) > @as(usize, 0)) {
        patterns_show(findset(s, 1), -@as(c_int, 1));
    } else {
        _ = patterns_reversed(namedset, 1);
    }
}
pub export fn patterns_rename(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var q: [*c]Named = undefined;
    _ = &q;
    var p: [*c]u8 = s;
    _ = &p;
    if (!(s != null)) {
        _ = fprintf(stderr, "usage: ps rename A B\n");
        return;
    }
    while ((@as(c_int, p.*) != @as(c_int, ' ')) and (@as(c_int, p.*) != @as(c_int, '\x00'))) {
        p += 1;
    }
    if (@as(c_int, p.*) == @as(c_int, ' ')) {
        p.* = '\x00';
        p += 1;
    } else {
        _ = fprintf(stderr, "usage: ps rename A B\n");
        return;
    }
    q = findset(s, 1);
    if (q != null) {
        if (strlen(p) > strlen(s)) {
            q.*.nm = @ptrCast(@alignCast(emalloc(strlen(p) +% @as(usize, 1), 145)));
        }
        _ = strcpy(q.*.nm, p);
    }
}
pub export fn patterns_delete() void {
    var q: [*c]Named = undefined;
    _ = &q;
    var pq: [*c]Named = null;
    _ = &pq;
    var r: [*c]Match = undefined;
    _ = &r;
    if ((strcmp(@ptrCast(@alignCast(&SetName)),
    "*") == @as(c_int, 0)) or (strcmp(@ptrCast(@alignCast(&SetName)),
    "all") == @as(c_int, 0))) {
        reverse_delete(namedset);
        namedset = null;
        return;
    }
    {
        q = namedset;
        while (q != null) : ({
            pq = q;
            q = q.*.nxt;
        }) {
            if ((strcmp(q.*.nm, @ptrCast(@alignCast(&SetName)))
        == @as(c_int, 0)) and (strlen(@ptrCast(@alignCast(&SetName)))
        == strlen(q.*.nm))) {
                if (pq != null) {
                    pq.*.nxt = q.*.nxt;
                } else {
                    namedset = q.*.nxt;
                }
                q.*.nxt = null;
                r = q.*.m;
                while (r != null) {
                    r = free_m(r);
                }
                if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
                    _ =
        printf("pattern set '%s' deleted\n",
        @as([*c]u8, @ptrCast(@alignCast(&SetName))));
                }
                return;
            }
        }
    }
    if ((!(json_format != 0) and !(no_match != 0)) and !(no_display != 0)) {
        _ =
        fprintf(stderr, "pattern set '%s' not found\n",
        @as([*c]u8, @ptrCast(@alignCast(&SetName))));
    }
}
pub export fn dp_help() void {
    _ = printf("dp *\t\t\t# display all results from all current pattern sets\n");
    _ = printf("dp setname\t\t# display all results of one specific pattern set\n");
    _ = printf("dp [setname *] n\t\t# display only the n-th match\n");
    _ = printf("dp [setname *] N M\t# display only matches from N to M lines long\n");
    _ = printf("dp [setname *] n N M\t# display only " ++
    "the n-th match within the given length range\n");
    _ = printf("dp filter file.c\t# restrict output of dp commands to matches in file.c\n");
    _ = printf("dp filter off\t\t# remove filter from dp output\n");
    _ = printf("dp help\t\t\t# print this message\n");
    _ = printf("when used in 'terse' mode dp prints " ++
    "only the first and last 2 lines of each multi-line match\n");
}
pub export fn patterns_display(arg_te: [*c]const u8) void {
    var te = arg_te;
    _ = &te;
    var j: c_int = 0;
    _ = &j;
    var nr: c_int = undefined;
    _ = &nr;
    var a: c_int = undefined;
    _ = &a;
    var b: c_int = undefined;
    _ = &b;
    var c: c_int = undefined;
    _ = &c;
    var ns: [*c]Named = undefined;
    _ = &ns;
    var pm: [*c]Match = matches;
    _ = &pm;
    var nm: [512]u8 = undefined;
    _ = &nm;
    while ((@as(c_int, te[@bitCast(@as(isize,
    @intCast(j)))]) == @as(c_int, ' '))
    or (@as(c_int, te[@bitCast(@as(isize,
    @intCast(j)))]) == @as(c_int, '\t')))
    {
        j += 1;
    }
    if ((strncmp(te, "help", strlen("help"))
    == @as(c_int, 0)) or (strcmp(te,
    "?") == @as(c_int, 0))) {
        dp_help();
        return;
    }
    if (strncmp(te, "filter", strlen("filter")) == @as(c_int, 0)) {
        var tfd: [*c]FILE = undefined;
        _ = &tfd;
        var k: c_int =
        @bitCast(@as(c_uint, @truncate(@as(usize,
        @bitCast(@as(c_long, j))) +% strlen("filter"))));
        _ = &k;
        nr =
        sscanf(&te[@bitCast(@as(isize, @intCast(k)))],
        "%s", @as([*c]u8, @ptrCast(@alignCast(&nm))));
        if (nr != @as(c_int, 1)) {
            _ = fprintf(stderr, "usage: dp filter filename.c\n");
            return;
        }
        if (strcmp(@ptrCast(@alignCast(&nm)), "off") == @as(c_int, 0)) {
            pattern_filter = null;
            return;
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = fopen(@ptrCast(@alignCast(&nm)), "r");
            tfd = tmp;
            break :blk tmp;
        }))) == @as(?*anyopaque, null)) {
            _ =
        fprintf(stderr, "error: no such file '%s'\n",
        @as([*c]u8, @ptrCast(@alignCast(&nm))));
            return;
        }
        _ = fclose(tfd);
        pattern_filter =
        @ptrCast(@alignCast(emalloc(strlen(@ptrCast(@alignCast(&nm)))
        +% @as(usize, 1), 143)));
        _ = strcpy(pattern_filter, @ptrCast(@alignCast(&nm)));
        return;
    }
    if ((((if (false) isalpha(@as(uchar,
    te[@bitCast(@as(isize, @intCast(j)))]))
    else @intFromBool(((@as(c_uint, @as(uchar,
    te[@bitCast(@as(isize, @intCast(j)))]))
    | @as(c_uint, 32)) -% @as(c_uint,
    'a')) < @as(c_uint, 26))) != 0) or
    (@as(c_int, te[@bitCast(@as(isize,
    @intCast(j)))]) == @as(c_int, '*')))
    or (@as(c_int, te[@bitCast(@as(isize,
    @intCast(j)))]) == @as(c_int, '_')))
    {
        a = blk: {
            const tmp = blk_1: {
                const tmp_2 = @as(c_int, 0);
                c = tmp_2;
                break :blk_1 tmp_2;
            };
            b = tmp;
            break :blk tmp;
        };
        nr =
        sscanf(&te[@bitCast(@as(isize, @intCast(j)))],
        "%s %d %d %d", @as([*c]u8, @ptrCast(@alignCast(&nm))),
        &a, &b, &c);
        blk: {
            switch (nr) {
                @as(c_int, 1) => {
                    a = 0;
                    b = -@as(c_int, 1);
                    c = -@as(c_int, 1);
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                @as(c_int, 2) => {
                    b = -@as(c_int, 1);
                    c = -@as(c_int, 1);
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                @as(c_int, 3) => {
                    c = -@as(c_int, 1);
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                @as(c_int, 4) => {
                    if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '*')) {
                        dp_all(a, b, c);
                        break :blk;
                    }
                    ns = findset(@ptrCast(@alignCast(&nm)), 1);
                    if ((ns != null) and (ns.*.m != null)) {
                        matches = ns.*.m;
                        pattern_matched(ns, a, b, c);
                        matches = pm;
                    }
                    break :blk;
                },
                else => {
                    dp_usage(&te[@bitCast(@as(isize, @intCast(j)))], nr);
                    break :blk;
                },
            }
        }
    } else if ((if (false) isdigit(te
    [@bitCast(@as(isize, @intCast(j)))])
    else @intFromBool((@as(c_uint, @bitCast(@as(c_int,
    @as(c_int, te[@bitCast(@as(isize,
    @intCast(j)))])))) -% @as(c_uint,
    '0')) < @as(c_uint, 10))) != 0) {
        nr = sscanf(&te[@bitCast(@as(isize, @intCast(j)))], "%d %d %d", &a, &b, &c);
        blk: {
            switch (nr) {
                @as(c_int, 1) => {
                    b = -@as(c_int, 1);
                    c = -@as(c_int, 1);
                    pattern_full(a, b, c);
                    break :blk;
                },
                @as(c_int, 2) => {
                    c = -@as(c_int, 1);
                    pattern_full(a, b, c);
                    break :blk;
                },
                @as(c_int, 3) => {
                    pattern_full(a, b, c);
                    break :blk;
                },
                else => {
                    dp_usage(&te[@bitCast(@as(isize, @intCast(j)))], nr);
                    break :blk;
                },
            }
        }
    } else if (@as(c_int, te[@bitCast(@as(isize, @intCast(j)))]) == @as(c_int, '\x00')) {
        pattern_full(0, -@as(c_int, 1), -@as(c_int, 1));
    } else {
        dp_usage(&te[@bitCast(@as(isize, @intCast(j)))], 0);
    }
}
pub export fn setname(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    _ = strncpy(@ptrCast(@alignCast(&SetName)), s, @sizeOf(@TypeOf(SetName)) -% @as(c_ulong, 1));
}
pub export fn set_operation(arg_s: [*c]u8) void {
    var s = arg_s;
    _ = &s;
    var nr: c_int = undefined;
    _ = &nr;
    var name1: [512]u8 = undefined;
    _ = &name1;
    var name2: [512]u8 = undefined;
    _ = &name2;
    var op: u8 = undefined;
    _ = &op;
    var x: [*c]u8 = undefined;
    _ = &x;
    var ns1: [*c]Named = undefined;
    _ = &ns1;
    var ns2: [*c]Named = undefined;
    _ = &ns2;
    var m1: [*c]Match = undefined;
    _ = &m1;
    var m2: [*c]Match = undefined;
    _ = &m2;
    if (strlen(@ptrCast(@alignCast(&SetName))) == @as(usize, 0)) {
        _ = printf("no target set name define\n");
        return;
    }
    x = strchr(s, '(');
    if (@as(?*anyopaque, @ptrCast(@alignCast(x))) != @as(?*anyopaque, null)) {
        _ = strcpy(@ptrCast(@alignCast(&name2)), x);
    }
    strip_quotes(@ptrCast(@alignCast(&SetName)));
    strip_quotes(s);
    while (__isspace(@as(uchar, s.*)) != 0) {
        s += 1;
    }
    if (!((if (false) isalpha(@as(uchar,
    s.*)) else @intFromBool(((@as(c_uint,
    @as(uchar, s.*)) | @as(c_uint, 32))
    -% @as(c_uint, 'a')) < @as(c_uint,
    26))) != 0)) {
        _ = printf("bad setname '%s'\n", s);
        return;
    }
    if (@as(?*anyopaque, @ptrCast(@alignCast(strstr(s, " with ")))) != @as(?*anyopaque, null)) {
        if (x != null) {
            nr = sscanf(s, "%s with", @as([*c]u8, @ptrCast(@alignCast(&name1))));
            nr += 1;
        } else {
            nr =
        sscanf(s, "%s with %s", @as([*c]u8,
        @ptrCast(@alignCast(&name1))), @as(
        [*c]u8, @ptrCast(@alignCast(&name2))));
        }
        if (nr != @as(c_int, 2)) {
            _ = printf("error: usage: ps A = B with [\"string\" or (expr)]\n");
            return;
        }
        set_slice(@ptrCast(@alignCast(&SetName)),
        @ptrCast(@alignCast(&name1)), @ptrCast(@alignCast(&name2)));
        return;
    }
    nr = sscanf(s, "%s %c %s", @as(
    [*c]u8, @ptrCast(@alignCast(&name1))),
    &op, @as([*c]u8, @ptrCast(@alignCast(&name2))));
    if (((nr != @as(c_int, 3)) or
    !((if (false) isalpha(@as(uchar,
    name1[@as(c_int, 0)])) else @intFromBool(((@as(c_uint,
    @as(uchar, name1[@as(c_int, 0)]))
    | @as(c_uint, 32)) -% @as(c_uint,
    'a')) < @as(c_uint, 26))) != 0))
    or !((if (false) isalpha(@as(uchar,
    name2[@as(c_int, 0)])) else @intFromBool(((@as(c_uint,
    @as(uchar, name2[@as(c_int, 0)]))
    | @as(c_uint, 32)) -% @as(c_uint,
    'a')) < @as(c_uint, 26))) != 0))
    {
        _ = printf("error: undefined set operation '%s'\n", s);
        return;
    }
    ns1 = findset(@ptrCast(@alignCast(&name1)), 0);
    ns2 = findset(@ptrCast(@alignCast(&name2)), 0);
    m1 = if (ns1 != null) ns1.*.m else @as([*c]Match, null);
    m2 = if (ns2 != null) ns2.*.m else @as([*c]Match, null);
    blk: {
        switch (@as(c_int, op)) {
            @as(c_int, '+'), @as(c_int, '|') => {
                if (!(m1 != null) or !(m2 != null)) {
                    if (m1 != null) {
                        copy_set(@ptrCast(@alignCast(&name1)));
                    } else if (m2 != null) {
                        copy_set(@ptrCast(@alignCast(&name2)));
                    }
                    break :blk;
                }
                set_union(m1, m2);
                break :blk;
            },
            @as(c_int, '\\'), @as(c_int, '-'), @as(c_int, '^') => {
                if (!(m1 != null)) {
                    break :blk;
                }
                if (!(m2 != null)) {
                    copy_set(@ptrCast(@alignCast(&name1)));
                    break :blk;
                }
                set_difference(m1, m2, 1);
                break :blk;
            },
            @as(c_int, '&') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_difference(m1, m2, 0);
                break :blk;
            },
            @as(c_int, 'd'), @as(c_int, '*') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_during(m1, m2);
                break :blk;
            },
            @as(c_int, 'm') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_meets(m1, m2);
                break :blk;
            },
            @as(c_int, '<') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_precedes(m1, m2);
                break :blk;
            },
            @as(c_int, '>') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_precedes(m2, m1);
                break :blk;
            },
            @as(c_int, '(') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_overlaps(m1, m2);
                break :blk;
            },
            @as(c_int, ')') => {
                if (!(m1 != null) or !(m2 != null)) {
                    break :blk;
                }
                set_overlaps(m2, m1);
                break :blk;
            },
            else => {
                _ = printf("unrecognized set operation '%c'\n", op);
                break :blk;
            },
        }
    }
    return;
}
pub export fn is_pset(arg_s: [*c]const u8) c_int {
    var s = arg_s;
    _ = &s;
    var x: [*c]Named = undefined;
    _ = &x;
    x = findset(s, 0);
    return @intFromBool(@as(?*anyopaque, @ptrCast(@alignCast(x))) != @as(?*anyopaque, null));
}
pub export fn cp_pset(arg_s: [*c]u8, arg_constraint: [*c]Lextok, arg_ix: c_int) [*c]Prim {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var constraint = arg_constraint;
    _ = &constraint;
    var ix = arg_ix;
    _ = &ix;
    var x: [*c]Named = undefined;
    _ = &x;
    if (!(s != null)) {
        if (verbose != 0) {
            _ = fprintf(stderr, "no set reference given\n");
        }
        return null;
    }
    if (strcmp(s, "*") == @as(c_int, 0)) {
        return clone_all(constraint, ix);
    }
    x = findset(s, 0);
    if (!(x != null) or !(x.*.m != null)) {
        if (verbose != 0) {
            _ = fprintf(stderr, "warning: cp_pset: no such (or empty) set '%s'\n", s);
        }
        return null;
    }
    clone_set(x, constraint);
    slice_set(x, constraint, 0);
    return x.*.cloned;
}
pub export fn pe_help() void {
    _ = printf("pe [&] [setname:] pattern_expr [constraint]*\n");
    _ = printf(" where pattern_expr is a regex on token names, optionally\n");
    _ = printf(" containing name bindings and/or position references\n");
    _ = printf(" position_reference: < [0-9]+ >\n");
    _ = printf(" constraint        : @ [0-9]+ ( token_expr )\n");
    _ = printf(" the token_expr in a constraint is as defined in the query language\n");
    _ = printf(" but it can also contain bound variable references\n");
}
pub fn map_to_lowercase() callconv(.c) void {
    var r: [*c]Prim = undefined;
    _ = &r;
    var s: [*c]u8 = undefined;
    _ = &s;
    {
        r = prim;
        while ((r != null) and (r != plst)) : (r = r.*.nxt) {
            {
                s = r.*.txt;
                while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
                    s.* = @bitCast(@as(i8, @truncate(tolower(s.*))));
                }
            }
        }
    }
}
pub export fn cobra_te(arg_te: [*c]u8, arg_and: c_int, arg_inv: c_int, arg_topmode: c_int) void {
    var te = arg_te;
    _ = &te;
    var @"and" = arg_and;
    _ = &@"and";
    var inv = arg_inv;
    _ = &inv;
    var topmode = arg_topmode;
    _ = &topmode;
    var p: [*c]u8 = undefined;
    _ = &p;
    var ix: c_int = undefined;
    _ = &ix;
    var n_cnt: c_int = undefined;
    _ = &n_cnt;
    const static_local_lastN = struct {
        var lastN: c_int = 0;
    };
    _ = &static_local_lastN;
    if (inv != 0) {
        _ = printf("the qualifier 'no' is not supported for pattern searches\n");
        return;
    }
    if (!(te != null)) {
        return;
    }
    if (((strcmp(te, "help") == @as(c_int,
    0)) or (strcmp(te, "?") == @as(c_int,
    0))) or (strcmp(te, "\\?") == @as(c_int,
    0))) {
        pe_help();
        return;
    }
    has_positions = get_positions(te);
    if (has_positions < @as(c_int, 0)) {
        return;
    }
    if ((static_local_lastN.lastN < Ncore) or !(thrl != null)) {
        thrl =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Ncore))) *%
        @sizeOf(ThreadLocal_te), 69)));
        static_local_lastN.lastN = Ncore;
    } else {
        _ =
        memset(@ptrCast(@alignCast(thrl)),
        0, @as(c_ulong, @bitCast(@as(c_long,
        Ncore))) *% @sizeOf(ThreadLocal_te));
    }
    te = get_constraints(te);
    if (!(te != null)) {
        return;
    }
    start_timer(0);
    glob_te = te;
    {
        p = te;
        while (@as(c_int, p.*) != @as(c_int, '\x00')) : (p += 1) {
            if (@as(c_int, p.*) == @as(c_int, '^')) {
                var q: [*c]u8 = undefined;
                _ = &q;
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '.')) {
                    _ = fprintf(stderr, "error: cannot negate '.'\n");
                    return;
                }
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '(')) {
                    _ = fprintf(stderr, "error: cannot negated a ( ... ) grouping\n");
                    return;
                }
                q = p + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
                while ((if (false)
        isalpha(@as(uchar, q.*)) else @intFromBool(((@as(c_uint,
        @as(uchar, q.*)) | @as(c_uint, 32))
        -% @as(c_uint, 'a')) < @as(c_uint,
        26))) != 0) {
                    q += 1;
                }
                if ((q != (p + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1))))))) and (@as(c_int, q.*) ==
        @as(c_int, ':'))) {
                    _ = fprintf(stderr, "error: cannot negate a bound var definition\n");
                    return;
                }
            }
            if ((@as(c_int, p.*)
        == @as(c_int, ':')) and ((if (false)
        isalpha(@as(uchar, (p - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*)) else @intFromBool(((@as(c_uint,
        @as(uchar, (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) |
        @as(c_uint, 32)) -% @as(c_uint, 'a'))
        < @as(c_uint, 26))) != 0)) {
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '^')) {
                    _ = fprintf(stderr, "error: cannot bind a negation\n");
                    return;
                }
                if (@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '[')) {
                    _ = fprintf(stderr, "error: cannot bind to a [ ... ] range\n");
                    return;
                }
            }
            if ((@as(c_int, p.*)
        != @as(c_int, ':')) or (p <= (te
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))))) {
                continue;
            }
            if (((((@as(c_int, (p
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '@')) and (@as(c_int,
        (p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, ' '))) and (@as(c_int,
        (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, ' '))) and (@as(c_int,
        (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '^'))) and (@as(c_int,
        (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '['))) {
                _ = fprintf(stderr, "warning: is a space missing before : in " ++
        "'%c:%c'?\n", (p - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*, (p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*);
            }
            if (((@as(c_int, (p +
        @as(usize, @bitCast(@as(isize, @intCast(@as(c_int,
        2)))))).*) == @as(c_int, ',')) and
        (@as(c_int, (p - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, ' '))) and ((if (false)
        isalpha((p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) else
        @intFromBool(((@as(c_uint, @bitCast(@as(c_int,
        @as(c_int, (p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*))))
        | @as(c_uint, 32)) -% @as(c_uint,
        'a')) < @as(c_uint, 26))) != 0))
        {
                _ = fprintf(stderr, "warning: is a space missing before , in " ++
        "'%c:%c,'?\n", (p - @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*, (p + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*);
            }
        }
    }
    if (!(eol != 0) and (strstr(te, "EOL") != null)) {
        var q1: [*c]u8 = strstr(te, "define");
        _ = &q1;
        var q2: [*c]u8 = strstr(te, "EOL");
        _ = &q2;
        if (!(no_cpp != 0)) {
            _ = fprintf(stderr, "error: -cpp removes preprocessing directives\n");
            _ = fprintf(stderr, "       cannot check '%s'\n", te);
            return;
        }
        if (!(q1 != null)) {
            _ = fprintf(stderr, "error: expression requires -eol flag\n");
            return;
        }
        if (q1 > q2) {
            _ = fprintf(stderr, "error: define should precede EOL marker\n");
            _ = fprintf(stderr, "       cannot check '%s'\n", te);
            return;
        }
    }
    if (!(eof != 0) and (strstr(te, "EOF") != null)) {
        _ = fprintf(stderr, "error: use of EOF requires -eof cmdln arg\n");
        return;
    }
    if ((blk: {
        const ref = &ncalls;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    }) > @as(c_int, 0)) {
        reinit_te();
        nerrors = 0;
    }
    if (verbose != 0) {
        _ = printf("IN: '%s'\n", te);
    }
    thompson(te);
    if (!(nd_stack != null) or (nerrors > @as(c_int, 0))) {
        te_regstop();
        stop_timer(0, 0, "te");
        return;
    }
    if (nd_stack.*.nxt != null) {
        var q: [*c]Nd_Stack = nd_stack;
        _ = &q;
        if (verbose != 0) {
            while (q != null) {
                _ = fprintf(stderr, "\tseq %d\n", q.*.seq);
                _ = fprintf(stderr, "\tvis %d\n", q.*.visited);
                _ =
        fprintf(stderr, "\tn   %s\n", if
        (q.*.n != null) q.*.n.*.tok else
        @as([*c]u8, @constCast("--")));
                _ = fprintf(stderr, "\tlft %p\n", @as(?*anyopaque, @ptrCast(@alignCast(q.*.lft))));
                _ = fprintf(stderr, "\trgt %p\n", @as(?*anyopaque, @ptrCast(@alignCast(q.*.rgt))));
                _ = fprintf(stderr, "\tpnd %p\n", @as(?*anyopaque, @ptrCast(@alignCast(q.*.pend))));
                _ = fprintf(stderr, "---\n");
                q = q.*.nxt;
            }
        }
        _ = fprintf(stderr, "cobra: error in expression\n");
        @"noreturn"();
    }
    if (has_positions != 0) {
        if (!(check_constraints(nd_stack) != 0)) {
            return;
        }
    }
    if (p_debug != 0) {
        show_fsm();
        stop_timer(0, 0, "te");
        return;
    }
    mk_fsa();
    if (nerrors > @as(c_int, 0)) {
        return;
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            copy_list(thrl[@bitCast(@as(isize, @intCast(ix)))].current, ix, 2);
        }
    }
    if (stream == @as(c_int, 1)) {
        while (add_stream(null) != 0) {
            if ((plst != null) and (plst.*.seq > stream_lim)) {
                break;
            }
        }
    }
    prune_if_zero();
    Topmode = topmode;
    if (case_insensitive == @as(c_int, 1)) {
        case_insensitive += 1;
        map_to_lowercase();
    }
    p_matched = 0;
    if (Ncore > @as(c_int, 1)) {
        run_threads(pe_search_run);
    } else {
        pe_search(prim, plst, 0);
    }
    te_regstop();
    if (((tgrep != 0) and ((tcount != 0) or (lcount != 0))) and !(Fcount != null)) {
        if (!(Fcount != null)) {
            Fcount =
        @ptrCast(@alignCast(emalloc(@as(c_ulong,
        @bitCast(@as(c_long, Nfiles))) *%
        @sizeOf(Fnm), 100)));
        } else {
            _ =
        memset(@ptrCast(@alignCast(Fcount)),
        0, @as(c_ulong, @bitCast(@as(c_long,
        Nfiles))) *% @sizeOf(Fnm));
        }
    }
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            var m: [*c]Match = undefined;
            _ = &m;
            var om: [*c]Match = undefined;
            _ = &om;
            {
                m = thrl[@bitCast(@as(isize, @intCast(ix)))].t_matches;
                while (m != null) : (m = om) {
                    om = m.*.nxt;
                    m.*.nxt = matches;
                    matches = m;
                    if ((tgrep != 0) and ((tcount != 0) or (lcount != 0))) {
                        {
                            fi = 0;
                            while (fi < Nfiles) : (fi += 1) {
                                if (Fcount[@bitCast(@as(isize, @intCast(fi)))].s != null) {
                                
           if (strcmp(Fcount[@bitCast(@as(isize,
        @intCast(fi)))].s, m.*.from.*.fnm)
        == @as(c_int, 0)) {
                                        Fcount[@bitCast(@as(isize, @intCast(fi)))].n += 1;
                                        break;
                                    }
                                    continue;
                                }
                                Fcount[@bitCast(@as(isize, @intCast(fi)))].s = m.*.from.*.fnm;
                                Fcount[@bitCast(@as(isize, @intCast(fi)))].n = 1;
                                break;
                            }
                        }
                    }
                }
            }
        }
    }
    if (!(cobra_texpr != null)) {
        if (@"and" != 0) {
            modify_match();
        }
        n_cnt = preserve_matches();
        set_cnt(n_cnt);
        if (n_cnt != 0) {
            if (json_format != 0) {
                if (!(no_display != 0) and !(no_match != 0)) {
                    json(te);
                }
                clr_matches(0);
            } else if ((!(no_display != 0) and (no_match != 0)) and !(tgrep != 0)) {
                _ =
        printf("%d token%s marked (%d pattern%s)\n",
        n_cnt, if (n_cnt == @as(c_int, 1))
        @as([*c]u8, @constCast("")) else
        @as([*c]u8, @constCast("s")), p_matched,
        if (p_matched == @as(c_int, 1)) @as(
        [*c]u8, @constCast("")) else @as([*c]u8,
        @constCast("s")));
            }
            if ((tgrep != 0) and (tcount != 0)) {
                {
                    fi = 0;
                    while (fi < Nfiles) : (fi += 1) {
                        if (Fcount[@bitCast(@as(isize, @intCast(fi)))].s != null) {
                            _ =
        printf("%s:%d\n", Fcount[@bitCast(@as(isize,
        @intCast(fi)))].s, Fcount[@bitCast(@as(isize,
        @intCast(fi)))].n);
                        }
                    }
                }
            } else if ((tgrep != 0) and (lcount != 0)) {
                {
                    fi = 0;
                    while (fi < Nfiles) : (fi += 1) {
                        if (Fcount[@bitCast(@as(isize, @intCast(fi)))].s != null) {
                            _ = printf("%s\n", Fcount[@bitCast(@as(isize, @intCast(fi)))].s);
                        }
                    }
                }
            }
        }
    } else if (stream <= @as(c_int, 0)) {
        if (preserve_matches() > @as(c_int, 0)) {
            if (json_format != 0) {
                json(te);
            } else {
                pattern_full(0, -@as(c_int, 1), -@as(c_int, 1));
            }
        } else {
            if (json_format != 0) {
                if (nr_json > @as(c_int, 0)) {
                    _ = printf("]\n");
                    closed = 1;
                }
            } else if (!(no_display != 0) and !(no_match != 0)) {
                _ = printf("0 patterns matched\n");
            }
        }
    } else {
        if (json_format != 0) {
            if (nr_json > @as(c_int, 0)) {
                _ = printf("]\n");
                closed = 1;
            }
        } else if (!(no_display != 0) and !(no_match != 0)) {
            _ =
        printf("%d pattern%s matched\n",
        p_matched, if (p_matched == @as(c_int,
        1)) @as([*c]u8, @constCast("")) else
        @as([*c]u8, @constCast("s")));
        }
    }
    stop_timer(0, 0, "te");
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
