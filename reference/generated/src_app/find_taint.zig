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
    pub const what_mark = __root.what_mark;
    pub const trace_back = __root.trace_back;
    pub const add_details = __root.add_details;
    pub const multi_line_from_file = __root.multi_line_from_file;
    pub const add_markings = __root.add_markings;
    pub const mark = __root.what_mark;
    pub const back = __root.trace_back;
    pub const details = __root.add_details;
    pub const file = __root.multi_line_from_file;
    pub const markings = __root.add_markings;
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
pub extern fn __assert_fail([*c]const u8, [*c]const u8, c_int, [*c]const u8) noreturn;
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
pub const time_t = c_long;
pub const clock_t = c_long;
// intermediate/src_app/find_taint.c:1:1: warning: struct demoted to opaque type - has bitfield
pub const struct_timespec = opaque {
    pub const timespec_get = __root.timespec_get;
    pub const get = __root.timespec_get;
};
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
pub const clockid_t = c_int;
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
pub const struct_tms = extern struct {
    tms_utime: clock_t,
    tms_stime: clock_t,
    tms_cutime: clock_t,
    tms_cstime: clock_t,
    pub const times = __root.times;
};
pub extern fn times([*c]struct_tms) clock_t;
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
    pub const param_is_tainted = __root.param_is_tainted;
    pub const search_returns = __root.search_returns;
    pub const handle_importers = __root.handle_importers;
    pub const handle_taintsources = __root.handle_taintsources;
    pub const is_param_tainted = __root.is_param_tainted;
    pub const next_arg = __root.next_arg;
    pub const pick_arg = __root.pick_arg;
    pub const start_args = __root.start_args;
    pub const search_calls = __root.search_calls;
    pub const save_set_range = __root.save_set_range;
    pub const move_to = __root.move_to;
    pub const check_var = __root.check_var;
    pub const pre_scope_range = __root.pre_scope_range;
    pub const likely_decl = __root.likely_decl;
    pub const check_scope_range = __root.check_scope_range;
    pub const prop_calls_range = __root.prop_calls_range;
    pub const prop_params_range = __root.prop_params_range;
    pub const prop_returns_range = __root.prop_returns_range;
    pub const handle_targets = __root.handle_targets;
    pub const find_format_str = __root.find_format_str;
    pub const propagate_mark = __root.propagate_mark;
    pub const propagate_str_args = __root.propagate_str_args;
    pub const handle_propagators = __root.handle_propagators;
    pub const issue_warning = __root.issue_warning;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const tainted = __root.param_is_tainted;
    pub const returns = __root.search_returns;
    pub const importers = __root.handle_importers;
    pub const taintsources = __root.handle_taintsources;
    pub const arg = __root.next_arg;
    pub const args = __root.start_args;
    pub const calls = __root.search_calls;
    pub const to = __root.move_to;
    pub const @"var" = __root.check_var;
    pub const decl = __root.likely_decl;
    pub const targets = __root.handle_targets;
    pub const str = __root.find_format_str;
    pub const propagators = __root.handle_propagators;
    pub const warning = __root.issue_warning;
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
pub const SeenVar: c_int = 1;
pub const SeenParam: c_int = 2;
pub const SeenDecl: c_int = 4;
pub const enum_Seen = c_uint;
pub const None: c_int = 0;
pub const FctName: c_int = 1;
pub const Target: c_int = 2;
pub const Alloca: c_int = 4;
pub const UseOfTaint: c_int = 8;
pub const DerivedFromTaint: c_int = 16;
pub const PropViaFct: c_int = 32;
pub const VulnerableTarget: c_int = 64;
pub const CorruptableSource: c_int = 128;
pub const ExternalSource: c_int = 256;
pub const DerivedFromExternal: c_int = 512;
pub const Stop: c_int = 1024;
pub const enum_Tags = c_uint;
pub const TAINTSOURCES: c_int = 0;
pub const IMPORTERS: c_int = 1;
pub const PROPAGATORS: c_int = 2;
pub const IGNORE: c_int = 3;
pub const TARGETS: c_int = 4;
pub const NONE: c_int = 5;
pub const enum_ConfigTypes = c_uint;
pub const struct_Tainted = extern struct {
    fnm: [*c]u8,
    src: [*c]Prim,
    param: [*c]Prim,
    pos: c_int,
    handled: c_int,
    nxt: [*c]struct_Tainted,
};
pub const Tainted = struct_Tainted;
pub const struct_ConfigDefs = extern struct {
    nm: [*c]u8,
    fct: [*c]u8,
    from: c_int,
    into: c_int,
    nxt: [*c]struct_ConfigDefs,
};
pub const ConfigDefs = struct_ConfigDefs;
pub const struct_ConfigMap = extern struct {
    heading: [*c]u8,
    type: c_int,
};
pub const ConfigMap = struct_ConfigMap;
pub extern var configged: [5][*c]ConfigDefs;
pub extern var tokrange: [*c][*c]TokRange;
pub extern var C_BASE: [*c]u8;
pub extern fn mark_fcts() void;
pub extern fn param_is_tainted(p: [*c]Prim, pos: c_int, nm: [*c]Prim, cid: c_int) void;
pub extern fn reset_tables() void;
pub extern fn search_returns(mycur: [*c]Prim, cid: c_int) void;
pub extern fn set_multi() void;
pub extern fn taint_init() void;
pub extern fn cfg_ignore([*c]const u8) c_int;
pub extern fn handle_importers([*c]Prim) c_int;
pub extern fn handle_taintsources([*c]Prim) c_int;
pub extern fn is_param_tainted(mycur: [*c]Prim, setlimit: c_int, cid: c_int) c_int;
pub extern fn is_propagator([*c]const u8) c_int;
pub extern fn is_return_tainted(s: [*c]const u8, cid: c_int) c_int;
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) c_int;
pub extern fn taint_configs() c_int;
pub extern fn next_arg([*c]Prim, [*c]const Prim) [*c]Prim;
pub extern fn pick_arg([*c]Prim, [*c]Prim, c_int) [*c]Prim;
pub extern fn start_args([*c]Prim) [*c]Prim;
pub var marks: [12][*c]const u8 = [12][*c]const u8{
    "None",
    "FctName",
    "Target",
    "Alloca",
    "Taintable",
    "DerivedFromTaint",
    "PropViaFct",
    "VulnerableTarget",
    "CorruptableSource",
    "ExternalSource",
    "DerivedFromExternal",
    "Stop",
};
pub var t_links: [6][*c]const u8 = [6][*c]const u8{
    "[",
    "]",
    "(",
    ")",
    "{",
    "}",
};
pub var setlimit: c_int = 0;
pub var Into: c_int = 0;
pub var banner: c_int = 0;
pub var ngets_bad: c_int = 0;
pub var nfopen: c_int = 0;
pub var first_e: c_int = 1;
pub extern var track_fd: [*c]FILE;
pub export var ngets: c_int = 0;
pub export var warnings: c_int = 0;
pub export var Cfg: [*c]u8 = null;
pub fn what_mark(arg_fd: [*c]FILE, arg_prefix: [*c]const u8, arg_t: enum_Tags) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var prefix = arg_prefix;
    _ = &prefix;
    var t = arg_t;
    _ = &t;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var cnt: c_int = 0;
    _ = &cnt;
    {
        i = blk: {
            const tmp = @as(c_int, 1);
            j = tmp;
            break :blk tmp;
        };
        while (j < Stop) : ({
            i += 1;
            j *= 2;
        }) {
            if ((t & @as(enum_Tags, @bitCast(j))) != 0) {
                _ =
        fprintf(fd, "%s%s", if (cnt != 0)
        @as([*c]const u8, @ptrCast(@alignCast(@as(
        [*c]u8, @constCast(", "))))) else
        prefix, marks[@bitCast(@as(isize,
        @intCast(i)))]);
                cnt += 1;
            }
        }
    }
}
pub fn search_calls(arg_inp: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var inp = arg_inp;
    _ = &inp;
    var cid = arg_cid;
    _ = &cid;
    var r: [*c]Prim = inp;
    _ = &r;
    var cnt: c_int = 1;
    _ = &cnt;
    if ((@as(c_int, r.*.mset[@as(c_int, 0)]) & SeenParam) != 0) {
        return;
    }
    {
        const ref = &r.*.mset[@as(c_int, 0)];
        ref.* = @truncate(@as(c_int, ref.*) | SeenParam);
    }
    while ((r != null) and (@as(c_int, r.*.round) >= @as(c_int, inp.*.round))) {
        if ((@as(c_int, r.*.round)
        == @as(c_int, inp.*.round)) and (strcmp(r.*.txt,
        ",") == @as(c_int, 0))) {
            cnt += 1;
        }
        r = r.*.prv;
    }
    r = if (r != null) r.*.prv else @as([*c]Prim, null);
    if ((!(r != null) or (strcmp(r.*.typ,
    "ident") != @as(c_int, 0))) or (strcmp(r.*.txt,
    "main") == @as(c_int, 0))) {
        return;
    }
    if (!(cfg_ignore(r.*.txt) != 0)) {
        param_is_tainted(r, cnt, inp, cid);
    }
}
pub fn save_set_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var mycur: [*c]Prim = from;
    _ = &mycur;
    var into: c_int = Into;
    _ = &into;
    while ((mycur != null) and (mycur.*.seq <= upto.*.seq)) {
        mycur.*.mset[@bitCast(@as(isize, @intCast(into)))] = @truncate(mycur.*.mark);
        mycur.*.mbnd[@bitCast(@as(isize, @intCast(into)))] = mycur.*.bound;
        mycur.*.mark = 0;
        mycur.*.bound = null;
        mycur = mycur.*.nxt;
    }
}
pub fn save_set_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    save_set_range(from, upto, i.*);
    return null;
}
pub fn save_set(into: c_int) callconv(.c) void {
    _ = &into;
    Into = into;
    _ = run_threads(save_set_run);
}
pub fn move_to(arg_p: [*c]Prim, arg_s: [*c]const u8) callconv(.c) [*c]Prim {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    while ((p != null) and (strcmp(p.*.txt, s) != @as(c_int, 0))) {
        p = p.*.nxt;
    }
    return p;
}
pub fn check_var(arg_r: [*c]Prim, arg_x: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var r = arg_r;
    _ = &r;
    var x = arg_x;
    _ = &x;
    var cid = arg_cid;
    _ = &cid;
    var w: [*c]Prim = r;
    _ = &w;
    var level: c_int = if (x != null) @as(c_int, x.*.curly) else @as(c_int, 0);
    _ = &level;
    if (false) {
        _ =
        fprintf(stderr, "%d: check_var %s - forward scan <%d> ((%d::%s))\n",
        r.*.lnr, r.*.txt, r.*.mark, x.*.lnr,
        x.*.txt);
    }
    if ((x != null) and (r.*.seq < x.*.seq)) {
        r = x;
    } else {
        r = r.*.nxt;
    }
    while ((r != null) and (@as(c_int, r.*.curly) >= level)) {
        if (strcmp(r.*.txt, w.*.txt) == @as(c_int, 0)) {
            r.*.mark |= DerivedFromExternal;
            if (verbose != 0) {
                show_bindings("check_var", r, w, cid);
            }
            r.*.bound = w;
            if (verbose > @as(c_int, 1)) {
                do_lock(cid, 13);
                _ = fprintf(stderr, "%d: %s:%d: marked new occurrence of %s " ++
        "(+%d -> %d)\n", cid, r.*.fnm, r.*.lnr, r.*.txt, DerivedFromExternal, r.*.mark);
                do_unlock(cid, 13);
            }
        }
        r = r.*.nxt;
    }
}
pub fn trace_back(arg_fd: [*c]FILE,
arg_prefix: [*c]const u8, arg_p:
[*c]const Prim, a: c_int) callconv(.c)
void {
    var fd = arg_fd;
    _ = &fd;
    var prefix = arg_prefix;
    _ = &prefix;
    var p = arg_p;
    _ = &p;
    _ = &a;
    var e: [*c]Prim = undefined;
    _ = &e;
    var f: [*c]Prim = null;
    _ = &f;
    var cnt: c_int = 10;
    _ = &cnt;
    var first: c_int = 1;
    _ = &first;
    if (!(p != null) or (json_format != 0)) {
        return;
    }
    {
        e = p.*.mbnd[@bitCast(@as(isize, @intCast(a)))];
        while ((cnt > @as(c_int, 0)) and (e != null)) : ({
            cnt -= 1;
            e = e.*.mbnd[@bitCast(@as(isize, @intCast(a)))];
        }) {
            if ((e != f) and ((@as(c_int,
        e.*.mset[@bitCast(@as(isize, @intCast(a)))])
        != Target) or (verbose != 0))) {
                if (first != 0) {
                    first = 0;
                    _ = fprintf(fd, "%s\n", prefix);
                }
                _ = fprintf(fd, "\t\t>%s:%d: %s (", e.*.fnm, e.*.lnr, e.*.txt);
                what_mark(fd, "",
        @bitCast(@as(c_int, e.*.mset[@bitCast(@as(isize,
        @intCast(a)))])));
                what_mark(fd, "\t",
        @bitCast(@as(c_int, e.*.mset[@bitCast(@as(isize,
        @intCast(if (a == @as(c_int, 3))
        @as(c_int, 1) else @as(c_int, 3))))])));
                _ = fprintf(fd, ")\n");
                if (!(f != null)) {
                    f = e;
                }
            }
        }
    }
}
pub fn add_details(arg_fd: [*c]FILE,
arg_p: [*c]Prim, a: c_int, arg_q:
[*c]Prim, b: c_int) callconv(.c)
void {
    var fd = arg_fd;
    _ = &fd;
    var p = arg_p;
    _ = &p;
    _ = &a;
    var q = arg_q;
    _ = &q;
    _ = &b;
    if (json_format != 0) {
        return;
    }
    if (@as(c_int, p.*.mset[@bitCast(@as(isize, @intCast(a)))]) != 0) {
        what_mark(fd, "\tT:", @bitCast(@as(c_int, p.*.mset[@bitCast(@as(isize, @intCast(a)))])));
    }
    if (@as(c_int, q.*.mset[@bitCast(@as(isize, @intCast(b)))]) != 0) {
        what_mark(fd, "\tE:", @bitCast(@as(c_int, q.*.mset[@bitCast(@as(isize, @intCast(b)))])));
    }
    _ = fprintf(fd, "\n");
    trace_back(fd, "\t  (taints)", p, a);
    trace_back(fd, "\t  (external)", q, b);
}
pub fn find_sources() callconv(.c) c_int {
    var cnt: c_int = 0;
    _ = &cnt;
    {
        cur = prim;
        while (cur != null) : (cur = cur.*.nxt) {
            cnt += handle_taintsources(cur);
            cnt += handle_importers(cur);
        }
    }
    if ((verbose != 0) and (cnt > @as(c_int, 0))) {
        _ = fprintf(stderr, "marked %d vars as potential external " ++
        "taint source%s (+%d)\n",
        cnt, if (cnt > @as(c_int, 1)) @as(
        [*c]u8, @constCast("s")) else @as(
        [*c]u8, @constCast("")), ExternalSource);
    }
    return cnt;
}
pub fn pre_scope_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var q: [*c]Prim = undefined;
    _ = &q;
    var cnt: c_int = 0;
    _ = &cnt;
    {
        mycur = from;
        while ((mycur != null) and (mycur.*.seq <= upto.*.seq)) : (mycur = mycur.*.nxt) {
            if (mycur.*.mark == @as(c_int, 0)) {
                continue;
            }
            q = mycur.*.prv;
            if (((q != null) and
        (strchr(q.*.txt, '=') != null)) and
        ((@as(c_int, q.*.txt[@as(c_int, 1)])
        == @as(c_int, '\x00')) or ((((@as(c_int,
        q.*.txt[@as(c_int, 0)]) != @as(c_int,
        '=')) and (@as(c_int, q.*.txt[@as(c_int,
        0)]) != @as(c_int, '>'))) and (@as(c_int,
        q.*.txt[@as(c_int, 0)]) != @as(c_int,
        '<'))) and (@as(c_int, q.*.txt[@as(c_int,
        0)]) != @as(c_int, '!'))))) {
                q = q.*.prv;
                if (strcmp(q.*.txt, "]") == @as(c_int, 0)) {
                    q = q.*.jmp;
                    q = if (q != null) q.*.prv else q;
                }
                if (((q != null)
        and (strcmp(q.*.typ, "ident") ==
        @as(c_int, 0))) and !((q.*.mark &
        DerivedFromExternal) != 0)) {
                    q.*.mark |= DerivedFromExternal;
                    if (verbose > @as(c_int, 1)) {
                        do_lock(cid, 14);
                        _ =
        fprintf(stderr, "\t%s:%d: prescope propagated %s (+%d)\n",
        q.*.fnm, q.*.lnr, q.*.txt, DerivedFromExternal);
                        do_unlock(cid, 14);
                    }
                    cnt += 1;
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(cid)))].*.param = cnt;
    if (verbose > @as(c_int, 1)) {
        do_lock(cid, 15);
        _ = fprintf(stderr, "%d: pre_scope returns %d\n", cid, cnt);
        do_unlock(cid, 15);
    }
}
pub fn pre_scope_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    pre_scope_range(from, upto, i.*);
    return null;
}
pub fn pre_scope() callconv(.c) c_int {
    var cnt: c_int = undefined;
    _ = &cnt;
    cnt = run_threads(pre_scope_run);
    if (verbose > @as(c_int, 1)) {
        _ = fprintf(stderr, "pre_scope returns %d\n", cnt);
    }
    return cnt;
}
pub fn likely_decl(arg_p: [*c]const Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var q: [*c]Prim = undefined;
    _ = &q;
    if (!(p != null)) {
        return 0;
    }
    q = p.*.prv;
    while ((q != null) and (strcmp(q.*.txt, "*") == @as(c_int, 0))) {
        q = q.*.prv;
    }
    if ((q != null) and ((strcmp(q.*.typ,
    "type") == @as(c_int, 0)) or (strcmp(q.*.txt,
    ",") == @as(c_int, 0)))) {
        return 1;
    }
    return 0;
}
pub fn check_scope_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var q: [*c]Prim = undefined;
    _ = &q;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    mycur = from;
    while ((mycur != null) and (mycur.*.seq <= upto.*.seq)) {
        if (!((mycur.*.mark & ((ExternalSource
        | DerivedFromExternal) | DerivedFromExternal))
        != 0) or ((@as(c_int, mycur.*.mset
        [@as(c_int, 0)]) & SeenVar) != 0))
        {
            mycur = mycur.*.nxt;
            continue;
        }
        {
            const ref = &mycur.*.mset[@as(c_int, 0)];
            ref.* = @truncate(@as(c_int, ref.*) | SeenVar);
        }
        {
            q = mycur;
            while ((q != null) and !(likely_decl(q) != 0)) {
                q = q.*.prv;
                while (((q != null)
        and ((@as(c_int, q.*.curly) > @as(c_int,
        0)) or (@as(c_int, q.*.round) > @as(c_int,
        0)))) and (strcmp(q.*.txt, mycur.*.txt)
        != @as(c_int, 0))) {
                    q = q.*.prv;
                }
                if (!(q != null)
        or ((@as(c_int, q.*.curly) <= @as(c_int,
        0)) and (@as(c_int, q.*.round) <=
        @as(c_int, 0)))) {
                    q = null;
                }
            }
        }
        if (!(q != null)) {
            mycur = mycur.*.nxt;
            continue;
        }
        if (verbose > @as(c_int, 1)) {
            do_lock(cid, 16);
            _ = fprintf(stderr, "%d: %s:%d: %s likely declared here " ++
        "(level %d::%d)\n", cid, q.*.fnm, q.*.lnr, mycur.*.txt, q.*.curly, q.*.round);
            do_unlock(cid, 16);
        }
        if ((@as(c_int, q.*.mset[@as(c_int, 0)]) & SeenDecl) != 0) {
            mycur = mycur.*.nxt;
            continue;
        }
        {
            const ref = &q.*.mset[@as(c_int, 0)];
            ref.* = @truncate(@as(c_int, ref.*) | SeenDecl);
        }
        if (@as(c_int, q.*.curly) == @as(c_int, 0)) {
            if (@as(c_int, q.*.round) != @as(c_int, 1)) {
                if (verbose > @as(c_int, 1)) {
                    do_lock(cid, 17);
                    _ = fprintf(stderr, "%d: %s:%d: '%s' untracked global " ++
        "(declared at %s:%d)\n", cid, mycur.*.fnm, mycur.*.lnr, mycur.*.txt, q.*.fnm, q.*.lnr);
                    do_unlock(cid, 17);
                }
                mycur = mycur.*.nxt;
                continue;
            }
            q = move_to(q, "{");
        } else {
            var r: [*c]Prim = q;
            _ = &r;
            while (@as(c_int, q.*.curly) == @as(c_int, r.*.curly)) {
                q = q.*.prv;
            }
        }
        if (!(q != null)) {
            mycur = mycur.*.nxt;
            continue;
        }
        if (false) {
            do_lock(cid, 18);
            _ =
        fprintf(stderr, "%d: check_var %s:%d '%s' level %d <<%d %d>>\n",
        cid, mycur.*.fnm, mycur.*.lnr, mycur.*.txt,
        q.*.nxt.*.curly, mycur.*.seq, q.*.nxt.*.seq);
            do_unlock(cid, 18);
        }
        check_var(mycur, q.*.nxt, cid);
        mycur = mycur.*.nxt;
    }
}
pub fn check_scope_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    check_scope_range(from, upto, i.*);
    return null;
}
pub fn check_scope() callconv(.c) void {
    _ = run_threads(check_scope_run);
}
pub fn prop_calls_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    mycur = from;
    while ((mycur != null) and (mycur.*.seq <= upto.*.seq)) {
        if (((mycur.*.mark != @as(c_int,
        0)) and (@as(c_int, mycur.*.round)
        > @as(c_int, 0))) and (@as(c_int,
        mycur.*.curly) > @as(c_int, 0)))
        {
            search_calls(mycur, cid);
        }
        mycur = mycur.*.nxt;
    }
}
pub fn prop_calls_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    prop_calls_range(from, upto, i.*);
    return null;
}
pub fn prop_calls() callconv(.c) void {
    _ = run_threads(prop_calls_run);
}
pub fn prop_params_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var mycur: [*c]Prim = from;
    _ = &mycur;
    var q: [*c]Prim = undefined;
    _ = &q;
    var cnt: c_int = 0;
    _ = &cnt;
    while ((mycur != null) and (mycur.*.seq <= upto.*.seq)) {
        if (@as(c_int, mycur.*.mset[@as(c_int, 2)]) != 0) {
            q = mycur;
            cnt += is_param_tainted(mycur, setlimit, cid);
            mycur = q;
            search_returns(mycur, cid);
        }
        mycur = mycur.*.nxt;
    }
    tokrange[@bitCast(@as(isize, @intCast(cid)))].*.param = cnt;
}
pub fn prop_params_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    prop_params_range(from, upto, i.*);
    return null;
}
pub fn prop_params() callconv(.c) c_int {
    var cnt: c_int = undefined;
    _ = &cnt;
    cnt = run_threads(prop_params_run);
    return cnt;
}
pub fn prop_returns_range(arg_from:
[*c]Prim, arg_upto: [*c]Prim, arg_cid:
c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var r: [*c]Prim = undefined;
    _ = &r;
    var cnt: c_int = 0;
    _ = &cnt;
    {
        mycur = from;
        while ((mycur != null) and (mycur.*.seq <= upto.*.seq)) : (mycur = mycur.*.nxt) {
            if (((((strcmp(mycur.*.txt,
        "(") == @as(c_int, 0)) and (@as(c_int,
        mycur.*.curly) > @as(c_int, 0)))
        and (mycur.*.prv != null)) and (strcmp(mycur.*.prv.*.typ,
        "ident") == @as(c_int, 0))) and (is_return_tainted(mycur.*.prv.*.txt,
        cid) != 0)) {
                r = mycur.*.prv.*.prv;
                if (@as(?*anyopaque,
        @ptrCast(@alignCast(strchr(r.*.txt,
        '=')))) != @as(?*anyopaque, null))
        {
                    r = r.*.prv;
                    if ((strcmp(r.*.txt, "]") == @as(c_int, 0)) and (r.*.jmp != null)) {
                        r = r.*.jmp.*.prv;
                    }
                    if (((r != null)
        and (strcmp(r.*.typ, "ident") ==
        @as(c_int, 0))) and (r.*.mark ==
        @as(c_int, 0))) {
                        r.*.mark |= PropViaFct;
                        if (verbose != 0) {
                            show_bindings("iterate", r, mycur.*.prv, cid);
                        }
                        if (!(r.*.bound != null)) {
                            r.*.bound = mycur.*.prv;
                        }
                        cnt += 1;
                    }
                }
            }
        }
    }
    tokrange[@bitCast(@as(isize, @intCast(cid)))].*.param = cnt;
}
pub fn prop_returns_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    prop_returns_range(from, upto, i.*);
    return null;
}
pub fn prop_returns() callconv(.c) c_int {
    var cnt: c_int = undefined;
    _ = &cnt;
    cnt = run_threads(prop_returns_run);
    return cnt;
}
pub fn prop_iterate() callconv(.c) c_int {
    var cnt: c_int = undefined;
    _ = &cnt;
    prop_calls();
    cnt = prop_params();
    cnt += prop_returns();
    if (verbose != 0) {
        _ = fprintf(stderr, "prop_iterate (%d) returns %d\n", PropViaFct, cnt);
    }
    return cnt;
}
pub fn to_ignore(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var x: [*c]ConfigDefs = undefined;
    _ = &x;
    if (!(s != null)) {
        return 1;
    }
    {
        x = configged[IGNORE];
        while (x != null) : (x = x.*.nxt) {
            if (strcmp(x.*.nm, s) == @as(c_int, 0)) {
                return 1;
            }
        }
    }
    return 0;
}
pub fn handle_targets(arg_q: [*c]Prim) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var x: [*c]ConfigDefs = undefined;
    _ = &x;
    var p: [*c]Prim = undefined;
    _ = &p;
    var r: [*c]Prim = undefined;
    _ = &r;
    var cnt: c_int = 0;
    _ = &cnt;
    if (q != null) {
        x = configged[TARGETS];
        while (x != null) : (x = x.*.nxt) {
            if (strcmp(x.*.nm, q.*.txt) != @as(c_int, 0)) {
                continue;
            }
            p = start_args(q);
            r = p.*.jmp;
            p = pick_arg(p, r, x.*.from);
            if ((p.*.mark & (ExternalSource | DerivedFromExternal)) != 0) {
                if (((verbose != 0) or !(no_display != 0)) or !(no_match != 0)) {
                    cnt += 1;
                    warnings += 1;
                    if (json_format != 0) {
                        _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "contents of '%s' in fopen() possibly tainted",
        p.*.txt);
                        json_match("",
        "find_taint", @ptrCast(@alignCast(&json_msg)),
        p, null, first_e);
                        first_e = 0;
                    } else {
                        _ = printf(" %3d: %s:%d: warning: ", warnings, p.*.fnm, p.*.lnr);
                        _ = printf("contents of '%s' in fopen() possibly tainted", p.*.txt);
                        what_mark(stdout, ": ", @bitCast(p.*.mark));
                        _ = printf("\n");
                    }
                }
                nfopen += 1;
            }
        }
    }
    return cnt;
}
pub fn percent_n_check(arg_a: [*c]const
u8, arg_q: [*c]Prim, arg_nr_commas:
c_int) callconv(.c) void {
    var a = arg_a;
    _ = &a;
    var q = arg_q;
    _ = &q;
    var nr_commas = arg_nr_commas;
    _ = &nr_commas;
    var w: [*c]Prim = undefined;
    _ = &w;
    var qtr: [*c]u8 = undefined;
    _ = &qtr;
    var nr: c_int = undefined;
    _ = &nr;
    var correction: c_int = 0;
    _ = &correction;
    w = q.*.nxt;
    w = w.*.nxt;
    if (strcmp(w.*.typ, "ident") == @as(c_int, 0)) {
        w = w.*.nxt;
        w = w.*.nxt;
        correction = 1;
    }
    if (strcmp(q.*.txt, "snprintf") == @as(c_int, 0)) {
        correction = 2;
        while (strcmp(w.*.txt, ",") != @as(c_int, 0)) {
            w = w.*.nxt;
        }
        w = w.*.nxt;
    }
    {
        qtr = w.*.txt;
        nr = 1;
        while (true) : ({
            qtr += 1;
            nr += 1;
        }) {
            while ((@as(c_int, qtr.*)
        != @as(c_int, '\x00')) and (@as(c_int,
        qtr.*) != @as(c_int, '%'))) {
                qtr += 1;
            }
            if ((@as(c_int, qtr.*)
        == @as(c_int, '\x00')) or (@as(c_int,
        (qtr + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\x00'))) {
                break;
            }
            qtr += 1;
            blk: {
                switch (@as(c_int, qtr.*)) {
                    @as(c_int, 'n') => {
                        if (false) {
                            _ = fprintf(stderr, "%d\tsaw %%n, nr %d nr_commas %d " ++
        "correction %d (%s)\n", q.*.lnr, nr, nr_commas, correction, a);
                        }
                        if (nr == (nr_commas - correction)) {
                            warnings += 1;
                            if (json_format != 0) {
                                _
        = sprintf(@ptrCast(@alignCast(&json_msg)),
        "%s() uses '%%n' with corruptable arg '%s'",
        q.*.txt, a);
                                json_match("",
        "find_taint", @ptrCast(@alignCast(&json_msg)),
        q, null, first_e);
                                first_e = 0;
                            } else {
                                _
        = printf(" %3d: %s:%d: warning: %s() ",
        warnings, q.*.fnm, q.*.lnr, q.*.txt);
                                _ = printf("uses '%%n' with corruptable arg '%s'\n", a);
                            }
                        }
                        break :blk;
                    },
                    @as(c_int, '%') => {
                        nr -= 1;
                        break :blk;
                    },
                    else => {
                        break :blk;
                    },
                }
            }
        }
    }
}
pub fn find_format_str(arg_q: [*c]Prim, arg_r: [*c]Prim) callconv(.c) [*c]Prim {
    var q = arg_q;
    _ = &q;
    var r = arg_r;
    _ = &r;
    while (((q != null) and (q.*.seq < r.*.seq)) and (strcmp(q.*.typ, "str") != @as(c_int, 0))) {
        q = q.*.nxt;
    }
    if ((!(q != null) or (strcmp(q.*.typ,
    "str") != @as(c_int, 0))) or (@as(?*anyopaque,
    @ptrCast(@alignCast(strstr(q.*.txt,
    "%s")))) == @as(?*anyopaque, null)))
    {
        return null;
    }
    return q;
}
pub fn propagate_mark(arg_into: [*c]Prim, arg_from: [*c]Prim) callconv(.c) c_int {
    var into = arg_into;
    _ = &into;
    var from = arg_from;
    _ = &from;
    var cnt: c_int = 0;
    _ = &cnt;
    var delta: c_int = 0;
    _ = &delta;
    var m: c_int = 0;
    _ = &m;
    if (!(from != null) or !(into != null)) {
        return 0;
    }
    if ((from.*.mark & (ExternalSource | DerivedFromExternal)) != 0) {
        m |= DerivedFromExternal;
        delta += 1;
    }
    if ((from.*.mark & (UseOfTaint | DerivedFromTaint)) != 0) {
        m |= DerivedFromTaint;
        delta += 1;
    }
    if ((from.*.mark & PropViaFct) != 0) {
        m |= PropViaFct;
        delta += 1;
    }
    if ((from.*.mark & CorruptableSource) != 0) {
        m |= CorruptableSource;
        delta += 1;
    }
    if (delta != 0) {
        cnt += 1;
        into.*.mark |= m;
        if (verbose > @as(c_int, 1)) {
            _ =
        fprintf(stderr, "%s:%d: marked propagator arg '%s' (+%d)\n",
        into.*.fnm, into.*.lnr, into.*.txt,
        m);
        }
    } else if (from.*.mark != 0) {
        _ =
        fprintf(stderr, "%s:%d: propagate: '%s' unhandled case (%d)\n",
        from.*.fnm, from.*.lnr, from.*.txt,
        from.*.mark);
    }
    return cnt;
}
pub fn propagate_str_args(arg_q:
[*c]Prim, arg_r: [*c]Prim, arg_t:
[*c]Prim, arg_rev: c_int) callconv(.c)
c_int {
    var q = arg_q;
    _ = &q;
    var r = arg_r;
    _ = &r;
    var t = arg_t;
    _ = &t;
    var rev = arg_rev;
    _ = &rev;
    var s: [*c]u8 = q.*.txt;
    _ = &s;
    var cnt: c_int = 0;
    _ = &cnt;
    while (true) {
        q = q.*.nxt;
        if (!(((q != null) and (strcmp(q.*.typ,
        "ident") != @as(c_int, 0))) and (q.*.seq
        < r.*.seq))) break;
    }
    while (((q != null) and (q.*.seq < r.*.seq)) and ((blk: {
        const tmp = strchr(s, '%');
        s = tmp;
        break :blk tmp;
    }) != @as([*c]u8, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0))))))) {
        s += 1;
        blk: {
            switch (@as(c_int, s.*)) {
                @as(c_int, '%') => {
                    s += 1;
                    break :blk;
                },
                @as(c_int, 's') => {
                    if (rev != 0) {
                        cnt += propagate_mark(q, t);
                    } else {
                        cnt += propagate_mark(t, q);
                    }
                    q = next_arg(q, r);
                    break :blk;
                },
                else => {
                    q = next_arg(q, r);
                    break :blk;
                },
            }
        }
    }
    return cnt;
}
pub fn handle_propagators(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var x: [*c]ConfigDefs = undefined;
    _ = &x;
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var from: [*c]Prim = undefined;
    _ = &from;
    var into: [*c]Prim = undefined;
    _ = &into;
    var cnt: c_int = 0;
    _ = &cnt;
    if (!(p != null)) {
        return 0;
    }
    {
        x = configged[PROPAGATORS];
        while (x != null) : (x = x.*.nxt) {
            if (strcmp(p.*.txt, x.*.nm) == @as(c_int, 0)) {
                q = start_args(p);
                r = q.*.jmp;
                if (strcmp(p.*.txt, "sscanf") == @as(c_int, 0)) {
                    from = pick_arg(q, r, 1);
                    q = find_format_str(q, r);
                    if (q != null) {
                        cnt += propagate_str_args(q, r, from, 1);
                    }
                } else if ((strcmp(p.*.txt,
        "sprintf") == @as(c_int, 0)) or (strcmp(p.*.txt,
        "snprintf") == @as(c_int, 0))) {
                    into = pick_arg(q, r, 1);
                    q = find_format_str(q, r);
                    if (q != null) {
                        cnt += propagate_str_args(q, r, into, 0);
                    }
                } else {
                    from = pick_arg(q, r, x.*.from);
                    into = pick_arg(q, r, x.*.into);
                    cnt += propagate_mark(into, from);
                }
            }
        }
    }
    return cnt;
}
pub fn check_uses(v: c_int) callconv(.c) void {
    _ = &v;
    var q: [*c]Prim = undefined;
    _ = &q;
    var cnt: c_int = 0;
    _ = &cnt;
    var nr_commas: c_int = undefined;
    _ = &nr_commas;
    {
        cur = prim;
        while (cur != null) : (cur = cur.*.nxt) {
            if (((@as(c_int, cur.*.round)
        == @as(c_int, 0)) or (cur.*.mark
        == @as(c_int, 0))) or ((cur.*.mark
        & v) != 0)) {
                continue;
            }
            if (verbose > @as(c_int, 1)) {
                _ =
        fprintf(stderr, "%s:%d: Check Uses, mark %d, txt %s round: %d\n",
        cur.*.fnm, cur.*.lnr, v, cur.*.txt,
        cur.*.round);
            }
            q = cur;
            nr_commas = 0;
            while (@as(c_int, q.*.round) >= @as(c_int, cur.*.round)) {
                if ((@as(c_int, q.*.round)
        == @as(c_int, cur.*.round)) and (strcmp(q.*.txt,
        ",") == @as(c_int, 0))) {
                    nr_commas += 1;
                }
                q = q.*.prv;
            }
            q = q.*.prv;
            if (verbose > @as(c_int, 1)) {
                _ = fprintf(stderr, "\t\tfctname? '%s' round %d nrcommas %d " ++
        "(v=%d cm %d)\n", q.*.txt, q.*.round, nr_commas, v, cur.*.mark);
            }
            if (to_ignore(q.*.txt) != 0) {
                continue;
            }
            cnt += handle_targets(q);
            cnt += handle_propagators(q);
            if (@as(?*anyopaque,
        @ptrCast(@alignCast(strstr(q.*.txt,
        "printf")))) != @as(?*anyopaque,
        null)) {
                percent_n_check(cur.*.txt, q, nr_commas);
            }
        }
    }
    if (verbose != 0) {
        _ = fprintf(stderr, "%d of the potential targets used in suspicious calls (+%d)\n", cnt, v);
    }
}
pub fn find_taintable() callconv(.c) c_int {
var __zibra_v7946_q: [*c]Prim = undefined;
var __zibra_v7954_r: [*c]Prim = undefined;
var __zibra_v7961_cnt: c_int = undefined;
var __zibra_pc: usize = 53;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v7961_cnt;
},
2 => {
_ = fprintf(stderr, "found %d potentially taintable sources " ++
"(marked with %d)\n", __zibra_v7961_cnt, Target);
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if ((verbose != 0) and (__zibra_v7961_cnt
> @as(c_int, 0))) 2 else 1; continue
:__zibra_machine;
},
4 => {
__zibra_pc = if (cur != null) 46 else 3; continue :__zibra_machine;
},
5 => {
cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
cur = __zibra_v7946_q;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = 16; continue :__zibra_machine;

},
8 => {
__zibra_v7961_cnt += 1;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
_ = fprintf(stderr, "possibly taintable: %s:%d: %s\n",
__zibra_v7954_r.*.fnm, __zibra_v7954_r.*.lnr,
__zibra_v7954_r.*.txt);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (verbose > @as(c_int, 1)) 9 else 8; continue :__zibra_machine;
},
11 => {
__zibra_v7954_r.*.mark |= Target;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (strcmp(cobra_txt(), "[") == @as(c_int, 0)) 11 else 7; continue :__zibra_machine;
},
13 => {
cur = cur.*.nxt;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v7954_r = cur;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_pc =
if (((strcmp(cobra_typ(), "ident")
== @as(c_int, 0)) and (@as(c_int,
cur.*.round) == @as(c_int, 0))) and
(@as(c_int, cur.*.curly) == @as(c_int,
__zibra_v7946_q.*.curly))) 14 else
6; continue :__zibra_machine;
},
16 => {
__zibra_pc =
if ((!(strcmp(cobra_typ(), "ident")
== @as(c_int, 0)) and !(strcmp(cobra_txt(),
";") == @as(c_int, 0))) and (@as(c_int,
cur.*.curly) == @as(c_int, __zibra_v7946_q.*.curly)))
21 else 15; continue :__zibra_machine;
},
17 => {
cur = cur.*.nxt;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (strcmp(cobra_txt(), ";") == @as(c_int, 0)) 15 else 17; continue :__zibra_machine;
},
19 => {
__zibra_pc =
if (!(strcmp(cobra_txt(), ",") ==
@as(c_int, 0)) and !(strcmp(cobra_txt(),
";") == @as(c_int, 0))) 20 else 18;
continue :__zibra_machine;
},
20 => {
cur = cur.*.nxt;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_pc = if (strcmp(cobra_txt(), "=") == @as(c_int, 0)) 19 else 17; continue :__zibra_machine;
},
22 => {
__zibra_v7946_q = cur;
__zibra_pc = 16; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if (((strcmp(cobra_typ(), "type")
== @as(c_int, 0)) and (@as(c_int,
cur.*.curly) > @as(c_int, 0))) and
(@as(c_int, cur.*.round) == @as(c_int,
0))) 22 else 5; continue :__zibra_machine;
},
24 => {
cur = __zibra_v7946_q;
__zibra_pc = 5; continue :__zibra_machine;
},
25 => {
_ = fprintf(stderr, "possibly taintable (alloca): %s:%d: %s\n", cur.*.fnm, cur.*.lnr, cur.*.txt);
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (verbose > @as(c_int, 1)) 25 else 24; continue :__zibra_machine;
},
27 => {
__zibra_v7961_cnt += 1;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
cur.*.mark |= Alloca;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
cur = __zibra_v7946_q;
__zibra_pc = 5; continue :__zibra_machine;
},
30 => {
__zibra_pc =
if (!(strcmp(cobra_typ(), "ident")
== @as(c_int, 0))) 29 else 28; continue
:__zibra_machine;
},
31 => {
cur = cur.*.prv;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
cur = __zibra_v7946_q;
__zibra_pc = 5; continue :__zibra_machine;
},
33 => {
__zibra_pc =
if (!(strcmp(cobra_txt(), "=") ==
@as(c_int, 0))) 32 else 31; continue
:__zibra_machine;
},
34 => {
__zibra_pc =
if (((!(strcmp(cobra_txt(), "=")
== @as(c_int, 0)) and !(strcmp(cobra_txt(),
";") == @as(c_int, 0))) and !(strcmp(cobra_typ(),
"ident") == @as(c_int, 0))) and (@as(c_int,
cur.*.curly) > @as(c_int, 0))) 35
else 33; continue :__zibra_machine;
},
35 => {
cur = cur.*.prv;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
cur = cur.*.prv;
__zibra_pc = 34; continue :__zibra_machine;
},
37 => {
__zibra_v7946_q = cur;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_pc =
if (strcmp(cobra_txt(), "alloca")
== @as(c_int, 0)) 37 else 23; continue
:__zibra_machine;
},
39 => {
__zibra_pc = if (!(cobra_nxt() != 0)) 3 else 5; continue :__zibra_machine;
},
40 => {
__zibra_pc =
if (strcmp(cobra_txt(), "static")
== @as(c_int, 0)) 39 else 38; continue
:__zibra_machine;
},
41 => {
cur = cur.*.jmp;
__zibra_pc = 5; continue :__zibra_machine;
},
42 => {
__zibra_pc =
if (!(strcmp(cobra_txt(), ";") ==
@as(c_int, 0)) and (cur.*.jmp !=
null)) 41 else 5; continue :__zibra_machine;
},
43 => {
__zibra_pc = if (!(cur != null)) 3 else 42; continue :__zibra_machine;
},
44 => {
__zibra_pc =
if (!(strcmp(cobra_txt(), "{") ==
@as(c_int, 0)) and (cobra_nxt() !=
0)) 45 else 43; continue :__zibra_machine;
},
45 => {
__zibra_pc = if (strcmp(cobra_txt(), ";") == @as(c_int, 0)) 43 else 44; continue :__zibra_machine;
},
46 => {
__zibra_pc =
if ((@as(c_int, cur.*.curly) > @as(c_int,
0)) and ((strcmp(cobra_txt(), "struct")
== @as(c_int, 0)) or (strcmp(cobra_txt(),
"union") == @as(c_int, 0)))) 44 else
40; continue :__zibra_machine;
},
47 => {
cur = prim;
__zibra_pc = 4; continue :__zibra_machine;
},
48 => {
_ = &__zibra_v7961_cnt;
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_v7961_cnt = 0;
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
_ = &__zibra_v7954_r;
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
__zibra_v7954_r = undefined;
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
_ = &__zibra_v7946_q;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v7946_q = undefined;
__zibra_pc = 52; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn multi_line_from_file(arg_fd: [*c]FILE, arg_cid: c_int) callconv(.c) [*c]u8 {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var fd = arg_fd;
    _ = &fd;
    var cid = arg_cid;
    _ = &cid;
    var buf: [*c]u8 = undefined;
    _ = &buf;
    var f: [2]u8 = undefined;
    _ = &f;
    var c: c_int = undefined;
    _ = &c;
    var n: c_int = 0;
    _ = &n;
    _ = fseek(fd, 0, 0);
    while ((blk: {
        const tmp = fgetc(fd);
        c = tmp;
        break :blk tmp;
    }) != -@as(c_int, 1)) {
        n += 1;
        if ((c == @as(c_int, '\n')) or (c == @as(c_int, '\r'))) {
            n += 3;
        }
    }
    if (!(n != 0)) {
        return @as([*c]u8, @constCast(" "));
    }
    {
        const ref = &n;
        ref.* =
        @bitCast(@as(c_uint, @truncate(@as(usize,
        @bitCast(@as(c_long, ref.*))) +%
        (strlen(@ptrCast(@alignCast(&json_msg)))
        +% @as(usize, 5)))));
    }
    buf =
    @ptrCast(@alignCast(hmalloc(@as(c_ulong,
    @bitCast(@as(c_long, n))) *% @sizeOf(u8),
    cid, 12)));
    if (!(buf != null)) {
        return @as([*c]u8, @constCast(" "));
    }
    f[@as(c_int, 1)] = '\x00';
    _ = fseek(fd, 0, 0);
    _ = strcpy(buf, @ptrCast(@alignCast(&json_msg)));
    _ = strcat(buf, "<nl>");
    while ((blk: {
        const tmp = fgetc(fd);
        c = tmp;
        break :blk tmp;
    }) != -@as(c_int, 1)) {
        if ((c == @as(c_int, '\n')) or (c == @as(c_int, '\r'))) {
            _ = strcat(buf, "<nl>");
        } else {
            f[@as(c_int, 0)] = @bitCast(@as(i8, @truncate(c)));
            _ = strcat(buf, @ptrCast(@alignCast(&f)));
        }
    }
    return buf;
}
pub fn error_overflow() callconv(.c) void {
    _ = fprintf(stderr, "%s:%d: find_taint: internal error, nbuf " ++
    "too small\n", cur.*.fnm, cur.*.lnr);
}
pub fn find_taints() callconv(.c) c_int {
    var q: [*c]Prim = undefined;
    _ = &q;
    var r: [*c]Prim = undefined;
    _ = &r;
    var s: [*c]Prim = undefined;
    _ = &s;
    var cnt: c_int = 0;
    _ = &cnt;
    {
        cur = prim;
        while (cur != null) : (cur = cur.*.nxt) {
            if (cur.*.mark != 0) {
                q = cur;
                if ((strcmp(q.*.prv.*.txt,
        ".") == @as(c_int, 0)) or (strcmp(q.*.prv.*.txt,
        "->") == @as(c_int, 0))) {
                    continue;
                }
                cur = cur.*.nxt;
                while (@as(c_int, cur.*.curly) > @as(c_int, 0)) {
                    if ((!(strcmp(cobra_txt(),
        q.*.txt) == @as(c_int, 0)) or (strcmp(cur.*.prv.*.txt,
        ".") == @as(c_int, 0))) or (strcmp(cur.*.prv.*.txt,
        "->") == @as(c_int, 0))) {
                        cur = cur.*.nxt;
                        continue;
                    }
                    if (!((cur.*.mark & UseOfTaint) != 0)) {
                        if (@as(c_int, cur.*.mset[@as(c_int, 3)]) != 0) {
                            var lbuf: [2048]u8 = undefined;
                            _ = &lbuf;
                            var len: c_int = 0;
                            _ = &len;
                            var noprint: c_int = 1;
                            _ = &noprint;
                            _ = sprintf(@ptrCast(@alignCast(&lbuf)), " %3d: %s:%d: '%s' in ", blk: {
                                const ref = &warnings;
                                ref.* += 1;
                                break :blk ref.*;
                            }, cur.*.fnm, cur.*.lnr, cur.*.txt);
                            r = cur;
                            while
        ((@as(c_int, r.*.round) > @as(c_int,
        0)) and (@as(c_int, r.*.round) ==
        @as(c_int, cur.*.round))) {
                                r = r.*.prv;
                            }
                            r = r.*.prv;
                            r = r.*.prv;
                            len =
        @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(&lbuf))))));
                            while (true) {
                                r = r.*.nxt;
                                if
        (((@as(usize, @bitCast(@as(c_long,
        len))) +% strlen(r.*.txt)) +% @as(usize,
        1)) < @sizeOf(@TypeOf(lbuf))) {
                                    _ = strcat(@ptrCast(@alignCast(&lbuf)), r.*.txt);
                                }
                                if (strcmp(r.*.txt, "gets") == @as(c_int, 0)) {
                                    ngets_bad += 1;
                                
           if (((verbose != 0) or !(no_display
        != 0)) or !(no_match != 0)) {
                                        noprint = 0;
                                    }
                                }
                                if (!(r.*.seq != cur.*.nxt.*.seq)) break;
                            }
                            if (noprint == @as(c_int, 0)) {
                                if (!(banner != 0) and !(json_format != 0)) {
                                    _ = printf("=== Potentially dangerous assignments:\n");
                                    banner = 1;
                                }
                                if (json_format != 0) {
                                    var nbuf: [4096]u8 = undefined;
                                    _ = &nbuf;
                                
           _ = sprintf(@ptrCast(@alignCast(&nbuf)),
        "potentially dangerous: %s", @as([*c]u8,
        @ptrCast(@alignCast(&lbuf))));
                                
           if ((@as(c_int, r.*.txt[@as(c_int,
        0)]) == @as(c_int, ',')) or (@as(c_int,
        r.*.txt[@as(c_int, 0)]) == @as(c_int,
        '['))) {
                                        _ = strcat(@ptrCast(@alignCast(&nbuf)), "... ");
                                    }
                                    if (json_plus != 0) {
                                        var fd: [*c]FILE = undefined;
                                        _ = &fd;
                                        fd = tmpfile();
                                        if (fd != null) {
                                            var str: [*c]u8 = undefined;
                                            _ = &str;
                                            add_details(fd, cur, 1, cur, 3);
                                            str = multi_line_from_file(fd, 0);
                                            _ = fclose(fd);
                                
                   if (((strlen(@ptrCast(@alignCast(&nbuf)))
        +% strlen(str)) +% @as(usize, 1))
        < @sizeOf(@TypeOf(nbuf))) {
                                                _ = strcat(@ptrCast(@alignCast(&nbuf)), str);
                                            } else {
                                                error_overflow();
                                            }
                                        }
                                    }
                                
           json_match("", "find_taint", @ptrCast(@alignCast(&nbuf)),
        cur, null, first_e);
                                    first_e = 0;
                                } else {
                                    _ = printf("%s", @as([*c]u8, @ptrCast(@alignCast(&lbuf))));
                                
           if ((@as(c_int, r.*.txt[@as(c_int,
        0)]) == @as(c_int, ',')) or (@as(c_int,
        r.*.txt[@as(c_int, 0)]) == @as(c_int,
        '['))) {
                                        _ = printf("...");
                                    }
                                    {
                                        const ref = &cur.*.mset[@as(c_int, 1)];
                                        ref.* = @truncate(@as(c_int, ref.*) | UseOfTaint);
                                    }
                                    cur.*.mbnd[@as(c_int, 1)] = cur.*.bound;
                                    add_details(stdout, cur, 1, cur, 3);
                                }
                            } else {
                                warnings -= 1;
                            }
                            cur.*.mark |= UseOfTaint;
                            break;
                        }
                        cur.*.mark |= UseOfTaint;
                        if (verbose != 0) {
                            show_bindings("find_taints1", cur, q, 0);
                        }
                        if (!(cur.*.bound != null)) {
                            cur.*.bound = q;
                        }
                    } else {
                        break;
                    }
                    if (verbose > @as(c_int, 1)) {
                        _ = fprintf(stderr, "%s:%d: marked place where %s is used " ++
        "(+%d -> %d [%d::%d])\n",
        cur.*.fnm, cur.*.lnr, q.*.txt, UseOfTaint,
        cur.*.mark, cur.*.mset[@as(c_int,
        1)], cur.*.mset[@as(c_int, 3)]);
                    }
                    r = cur.*.prv;
                    s = cur.*.nxt;
                    if ((strcmp(s.*.txt,
        "[") == @as(c_int, 0)) or (strchr(s.*.txt,
        '=') != @as([*c]u8, @ptrFromInt(@as(usize,
        @intCast(@as(c_int, 0))))))) {
                        cur = cur.*.nxt;
                        continue;
                    }
                    if (strcmp(r.*.txt, "&") == @as(c_int, 0)) {
                        r = r.*.prv;
                    }
                    if (strcmp(r.*.txt, "=") == @as(c_int, 0)) {
                        r = r.*.prv;
                        if (strcmp(r.*.txt, "]") == @as(c_int, 0)) {
                            r = r.*.jmp;
                            r = if (r != null) r.*.prv else r;
                        }
                        if ((strcmp(r.*.typ,
        "ident") == @as(c_int, 0)) and !((r.*.mark
        & DerivedFromTaint) != 0)) {
                            r.*.mark |= DerivedFromTaint;
                            if (verbose != 0) {
                                show_bindings("find_taints2", r, q, 0);
                            }
                            if (!(r.*.bound != null)) {
                                r.*.bound = q;
                            }
                            cnt += 1;
                            if (verbose > @as(c_int, 1)) {
                                _ = fprintf(stderr, "%s:%d '%s' tainted by asignment from " ++
        "taintable '%s'\n", r.*.fnm, r.*.lnr, r.*.txt, s.*.prv.*.txt);
                            }
                        }
                    }
                    cur = cur.*.nxt;
                }
                cur = q;
            }
        }
    }
    if ((verbose != 0) and (cnt > @as(c_int, 0))) {
        _ = fprintf(stderr, "found %d propagated marks (%d)\n", cnt, UseOfTaint);
    }
    return cnt;
}
pub fn add_markings(arg_fd: [*c]FILE, arg_q: [*c]Prim, a: c_int, b: c_int) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var q = arg_q;
    _ = &q;
    _ = &a;
    _ = &b;
    var none: c_int = 1;
    _ = &none;
    var p: [*c]Prim = undefined;
    _ = &p;
    _ = fprintf(fd, " %3d: %s:%d: in call to '%s'", warnings, cur.*.fnm, cur.*.lnr, cur.*.txt);
    _ = fprintf(fd, " marked arguments:");
    {
        p = q.*.nxt;
        while ((p != null) and (@as(c_int, p.*.round) > @as(c_int, cur.*.round))) : (p = p.*.nxt) {
            if (strcmp(p.*.txt, ",") == @as(c_int, 0)) {
                continue;
            }
            if ((@as(c_int, p.*.mset
        [@bitCast(@as(isize, @intCast(a)))])
        + @as(c_int, p.*.mset[@bitCast(@as(isize,
        @intCast(b)))])) == @as(c_int, 0))
        {
                continue;
            }
            if (none != 0) {
                _ = fprintf(fd, "\n");
                none = 0;
            }
            _ = fprintf(fd, "\t%s", p.*.txt);
            add_details(fd, p, a, p, b);
        }
    }
    if (none != 0) {
        _ = fprintf(fd, "\n");
    }
}
pub fn issue_warning(arg_q: [*c]Prim, a: c_int, b: c_int, cid: c_int) callconv(.c) void {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    var q = arg_q;
    _ = &q;
    _ = &a;
    _ = &b;
    _ = &cid;
    var fd: [*c]FILE = null;
    _ = &fd;
    var str: [*c]u8 = @ptrCast(@alignCast(&json_msg));
    _ = &str;
    warnings += 1;
    if (json_format != 0) {
        _ =
        sprintf(@ptrCast(@alignCast(&json_msg)),
        "potentially dangerous asgn in call to '%s'",
        cur.*.txt);
        if (json_plus != 0) {
            fd = tmpfile();
            if (fd != null) {
                add_markings(fd, q, a, b);
                str = multi_line_from_file(fd, cid);
                _ = fclose(fd);
            }
        }
        json_match("", "find_taint", str, cur, null, first_e);
        first_e = 0;
    } else {
        if (!(banner != 0)) {
            _ = printf("=== Potentially dangerous assignments:\n");
            banner = 1;
        }
        add_markings(stdout, q, a, b);
    }
}
pub fn check_contamination(a: c_int, b: c_int, cid: c_int) callconv(.c) void {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    _ = &a;
    _ = &b;
    _ = &cid;
    var p: [*c]Prim = undefined;
    _ = &p;
    var q: [*c]Prim = undefined;
    _ = &q;
    var cnt: c_int = undefined;
    _ = &cnt;
    var nrcommas: c_int = undefined;
    _ = &nrcommas;
    var nrdots: c_int = undefined;
    _ = &nrdots;
    var level: c_int = undefined;
    _ = &level;
    {
        cur = prim;
        while (cur != null) : (cur = cur.*.nxt) {
            if (strcmp(cur.*.typ, "ident") != @as(c_int, 0)) {
                continue;
            }
            if (!(is_propagator(cur.*.txt)
        != 0) or (strcmp(cur.*.txt, "sscanf")
        == @as(c_int, 0))) {
                continue;
            }
            p = blk: {
                const tmp = move_to(cur, "(");
                q = tmp;
                break :blk tmp;
            };
            cnt = blk: {
                const tmp = blk_1: {
                    const tmp_2 = @as(c_int, 0);
                    nrdots = tmp_2;
                    break :blk_1 tmp_2;
                };
                nrcommas = tmp;
                break :blk tmp;
            };
            level =
        if ((p != null) and (p.*.nxt != null))
        @as(c_int, p.*.nxt.*.round) else
        @as(c_int, 0);
            if (!(p != null)) {
                continue;
            }
            while (true) {
                p = p.*.nxt;
                if (strcmp(p.*.txt, ",") == @as(c_int, 0)) {
                    nrdots = 0;
                    nrcommas += 1;
                } else if ((strcmp(p.*.txt,
        ".") == @as(c_int, 0)) or (strcmp(p.*.txt,
        "->") == @as(c_int, 0))) {
                    nrdots += 1;
                } else if (((nrdots
        == @as(c_int, 0)) and (@as(c_int,
        p.*.bracket) == @as(c_int, 0))) and
        (@as(c_int, p.*.round) == level))
        {
                    if ((@as(c_int,
        p.*.mset[@bitCast(@as(isize, @intCast(a)))])
        != @as(c_int, 0)) and (nrcommas ==
        @as(c_int, 0))) {
                        cnt |= 1;
                    }
                    if ((@as(c_int,
        p.*.mset[@bitCast(@as(isize, @intCast(b)))])
        != @as(c_int, 0)) and (nrcommas !=
        @as(c_int, 0))) {
                        if ((@as(?*anyopaque,
        @ptrCast(@alignCast(strstr(cur.*.txt,
        "printf")))) != @as(?*anyopaque,
        null)) or (nrcommas == @as(c_int,
        1))) {
                            cnt |= 2;
                        }
                    }
                }
                if (!((((cnt < @as(c_int,
        3)) and (p != null)) and (p.*.nxt
        != null)) and (@as(c_int, p.*.round)
        > @as(c_int, cur.*.round)))) break;
            }
            if (cnt == @as(c_int, 3)) {
                issue_warning(q, a, b, cid);
            }
        }
    }
}
pub fn usage() callconv(.c) void {
    if (strncmp(backend, "help", strlen("help")) != @as(c_int, 0)) {
        _ = fprintf(stderr, "find_taint: unrecognized argument '%s'\n", backend);
    }
    _ = fprintf(stderr, "valid options are:\n");
    _ = fprintf(stderr, "\t--json          generate the basic " ++
    "results in json format (has less detail)\n");
    _ = fprintf(stderr, "\t--json+         like --json, but includes more detail\n");
    _ = fprintf(stderr, "\t--sanity        start with a check " ++
    "for missing links in the input token-stream\n");
    _ = fprintf(stderr, "\t--sequential    disable parallel " ++
    "processing in backend (overruling -N settings)\n");
    _ = fprintf(stderr, "\t--limitN        with N a number, " ++
    "limit distance from fct call to fct def to Nk tokens\n");
    _ = fprintf(stderr, "\t--cfg=file      with file the name of " ++
    "a new configs file (in configs dir, or full path)\n");
    _ = fprintf(stderr, "\t--help          print this message\n");
    _ = fprintf(stderr, "\t--exit          immediately exit " ++
    "after startup phase in front end is completed\n");
    _ = fprintf(stderr, "all diagnostic and error output is " ++
    "written to stderr (also when json format is used)\n");
    exit(1);
}
pub fn sanity_check() callconv(.c) void {
    var B: [6]c_int = [3]c_int{
        0,
        0,
        0,
    } ++ @as([3]c_int, @splat(0));
    _ = &B;
    var L: [6]c_int = [3]c_int{
        0,
        0,
        0,
    } ++ @as([3]c_int, @splat(0));
    _ = &L;
    var cnt: c_int = 0;
    _ = &cnt;
    var i: c_int = undefined;
    _ = &i;
    {
        cur = prim;
        while (cur != null) : (cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null)) {
            cnt += 1;
            {
                i = 0;
                while (i < @as(c_int, 6)) : (i += 1) {
                    if (strcmp(cur.*.txt,
        t_links[@bitCast(@as(isize, @intCast(i)))])
        == @as(c_int, 0)) {
                        if (cur.*.jmp
        == @as([*c]Prim, @ptrFromInt(@as(usize,
        @intCast(@as(c_int, 0)))))) {
                            B[@bitCast(@as(isize, @intCast(i)))] += 1;
                            if (i == @as(c_int, 5)) {
                                _
        = fprintf(stderr, "missing link on '%s': %s:%d\n",
        t_links[@bitCast(@as(isize, @intCast(i)))],
        cur.*.fnm, cur.*.lnr);
                            }
                        } else if (strcmp(cur.*.fnm, cur.*.jmp.*.fnm) != @as(c_int, 0)) {
                            L[@bitCast(@as(isize, @intCast(i)))] += 1;
                            _ = fprintf(stderr, "cross-file link on '%s': %s:%d -> %s:%d " ++
        "(seq: %d -> %d\n", t_links
        [@bitCast(@as(isize, @intCast(i)))],
        cur.*.fnm, cur.*.lnr, cur.*.jmp.*.fnm,
        cur.*.jmp.*.lnr, cur.*.seq, cur.*.jmp.*.seq);
                        }
                    }
                }
            }
        }
    }
    _ = fprintf(stderr, "%d tokens\n", cnt);
    _ = fprintf(stderr, "tokens without link:\n");
    {
        i = 0;
        while (i < @as(c_int, 6)) : (i += 1) {
            _ =
        fprintf(stderr, "\t'%s'=%d", t_links
        [@bitCast(@as(isize, @intCast(i)))],
        B[@bitCast(@as(isize, @intCast(i)))]);
        }
    }
    _ = fprintf(stderr, "\ncross-file links:\n");
    {
        i = 0;
        while (i < @as(c_int, 6)) : (i += 1) {
            _ =
        fprintf(stderr, "\t'%s'=%d", t_links
        [@bitCast(@as(isize, @intCast(i)))],
        L[@bitCast(@as(isize, @intCast(i)))]);
        }
    }
    _ = fprintf(stderr, "\n");
}
pub fn handle_args() callconv(.c) void {
    var fd: [*c]FILE = undefined;
    _ = &fd;
    var arg: [*c]u8 = undefined;
    _ = &arg;
    var s: [*c]u8 = backend;
    _ = &s;
    track_fd = stdout;
    while (strlen(s) > @as(usize, 0)) {
        if (strncmp(s, "limit", 5) == @as(c_int, 0)) {
            arg = &s[@as(c_int, 5)];
            if ((if (false) isdigit(arg.*)
        else @intFromBool((@as(c_uint, @bitCast(@as(c_int,
        @as(c_int, arg.*)))) -% @as(c_uint,
        '0')) < @as(c_uint, 10))) != 0) {
                setlimit = atoi(arg);
                _ = fprintf(stderr, "limiting distance from fct call to fct " ++
        "def to %d,000 tokens\n", setlimit);
                while ((@as(c_int,
        s.*) != @as(c_int, ' ')) and (@as(c_int,
        s.*) != @as(c_int, '\x00'))) {
                    s += 1;
                }
            } else {
                usage();
            }
        } else if (strncmp(s, "sequential ", strlen("sequential ")) == @as(c_int, 0)) {
            Ncore = 1;
            _ = fprintf(stderr, "disabled parallel processing in backend\n");
            s += strlen("sequential ");
        } else if (strncmp(s, "sanity ", strlen("sanity ")) == @as(c_int, 0)) {
            sanity_check();
            s += strlen("sanity ");
        } else if (strncmp(s, "json", 4) == @as(c_int, 0)) {
            json_format = 1;
            if (@as(c_int, s[@as(c_int, 4)]) == @as(c_int, '+')) {
                json_plus = 1;
                s += 1;
            }
            s += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 5)))));
        } else if (strncmp(s, "cfg=", 4) == @as(c_int, 0)) {
            arg = strchr(s, ' ');
            if (!(arg != null)) {
                usage();
            }
            arg.* = '\x00';
            Cfg = &s[@as(c_int, 4)];
            if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = fopen(Cfg, "r");
                fd = tmp;
                break :blk tmp;
            }))) == @as(?*anyopaque, null)) {
                _ = fprintf(stderr, "find_taint: no such file '%s'\n", Cfg);
                exit(1);
            }
            _ = fclose(fd);
            s = arg;
            s += 1;
        } else if (strncmp(s, "exit ", 5) == @as(c_int, 0)) {
            exit(0);
        } else {
            usage();
        }
    }
}
pub fn phase_zero() callconv(.c) c_int {
    if (json_format != 0) {
        _ = printf("[\n");
    }
    set_multi();
    ini_timers();
    if (!(taint_configs() != 0)) {
        if (json_format != 0) {
            _ = printf("\n]\n");
        }
        return 0;
    }
    mark_fcts();
    save_set(2);
    return 1;
}
pub fn phase_one() callconv(.c) c_int {
    var cnt: c_int = 0;
    _ = &cnt;
    var any: c_int = 0;
    _ = &any;
    if (verbose > @as(c_int, 1)) {
        _ = fprintf(stderr, "\n=====Phase1 -- mark external sources\n");
    }
    cnt = find_sources();
    if (!(cnt != 0)) {
        _ = fprintf(stderr, "find_taint: no sources of external input found\n");
        if (!(p_debug != 0)) {
            return 0;
        } else {
            _ = fprintf(stderr, "find_taint: debug mode, continuing scan anyway\n");
        }
    }
    while (cnt != 0) {
        cnt = pre_scope();
        check_scope();
        cnt += prop_iterate();
        any += cnt;
    }
    check_uses(VulnerableTarget);
    return any;
}
pub fn phase_two() callconv(.c) c_int {
    var cnt: c_int = 0;
    _ = &cnt;
    if (verbose > @as(c_int, 1)) {
        _ = fprintf(stderr, "\n=====Phase2 -- mark taintable targets\n");
    }
    if (!(find_taintable() != 0)) {
        _ = fprintf(stderr, "find_taint: no taintable targets found\n");
        return 0;
    }
    cnt = find_taints();
    reset_tables();
    while (prop_iterate() != @as(c_int, 0)) {
        cnt += 1;
    }
    check_uses(CorruptableSource);
    return cnt + @as(c_int, 1);
}
pub fn phase_three(cid: c_int) callconv(.c) void {
    @import("std").debug.assert(cid >= 0);
    @import("std").debug.assert(cid < Ncore);
    _ = &cid;
    if (verbose > @as(c_int, 1)) {
        _ = fprintf(stderr, "\n=====Phase3 -- check overlap\n");
    }
    check_contamination(1, 3, cid);
    if (((verbose != 0) or !(no_display != 0)) or !(no_match != 0)) {
        warnings -= (ngets + nfopen) + ngets_bad;
    }
    if (ngets != 0) {
        _ = fprintf(stderr, "%3d calls to gets() noted, %d writing " ++
        "to taintable objects\n", ngets, ngets_bad);
    }
    if (nfopen != 0) {
        _ = fprintf(stderr, "%3d uses of potentially tainted " ++
        "arguments in calls to fopen()\n", nfopen);
    }
    if (warnings != 0) {
        _ =
        fprintf(stderr, "%3d %staint warnings\n",
        warnings, if ((ngets + nfopen) >
        @as(c_int, 0)) @as([*c]u8, @constCast("other "))
        else @as([*c]u8, @constCast("")));
        _ = fprintf(stderr, "%3d total warnings\n", ((warnings + ngets) + nfopen) + ngets_bad);
    }
}
pub export fn show_bindings(arg_s:
[*c]const u8, arg_a: [*c]const Prim,
arg_b: [*c]const Prim, arg_cid: c_int)
void {
    var s = arg_s;
    _ = &s;
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var cid = arg_cid;
    _ = &cid;
    do_lock(cid, 12);
    if (a != null) {
        _ =
        fprintf(stderr, "Bind <%s>\t%s:%d: %s (%d)\tto ",
        s, a.*.fnm, a.*.lnr, a.*.txt, a.*.mark);
    }
    if (b != null) {
        _ = fprintf(stderr, "%s:%d: %s ::", b.*.fnm, b.*.lnr, b.*.txt);
        what_mark(stderr, " ", @bitCast(b.*.mark));
        _ = fprintf(stderr, "\n");
    } else {
        _ = fprintf(stderr, "--\n");
    }
    if (((a != null) and (a.*.bound != null)) and (a.*.bound != b)) {
        _ =
        fprintf(stderr, "\t\t[already bound to %s:%d: %s]\n",
        a.*.bound.*.fnm, a.*.bound.*.lnr,
        a.*.bound.*.txt);
    }
    do_unlock(cid, 12);
}
pub export fn cobra_main() void {
    handle_args();
    if (!(phase_zero() != 0)) {
        return;
    }
    if (!(phase_one() != 0) and !(ngets != 0)) {
        if (json_format != 0) {
            _ = printf("\n]\n");
        }
        return;
    }
    save_set(3);
    if (!(phase_two() != 0)) {
        _ = fprintf(stderr, "find_taint: no vulnerable targets found\n");
        if (json_format != 0) {
            _ = printf("\n]\n");
        }
        return;
    }
    save_set(1);
    phase_three(0);
    if (json_format != 0) {
        _ = printf("\n]\n");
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
pub const tm = struct_tm;
pub const __pthread = struct___pthread;
pub const __sigset_t = struct___sigset_t;
pub const sched_param = struct_sched_param;
pub const __ptcb = struct___ptcb;
pub const tms = struct_tms;
pub const Seen = enum_Seen;
pub const Tags = enum_Tags;
pub const ConfigTypes = enum_ConfigTypes;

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
