const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub const off_t = c_long;
pub const struct__IO_FILE = opaque {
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
    pub const pclose = __root.pclose;
    pub const fileno = __root.fileno;
    pub const fseeko = __root.fseeko;
    pub const ftello = __root.ftello;
    pub const flockfile = __root.flockfile;
    pub const ftrylockfile = __root.ftrylockfile;
    pub const funlockfile = __root.funlockfile;
    pub const getc_unlocked = __root.getc_unlocked;
    pub const setlinebuf = __root.setlinebuf;
    pub const setbuffer = __root.setbuffer;
    pub const fgetc_unlocked = __root.fgetc_unlocked;
    pub const fflush_unlocked = __root.fflush_unlocked;
    pub const clearerr_unlocked = __root.clearerr_unlocked;
    pub const feof_unlocked = __root.feof_unlocked;
    pub const ferror_unlocked = __root.ferror_unlocked;
    pub const fileno_unlocked = __root.fileno_unlocked;
    pub const getw = __root.getw;
    pub const fgetln = __root.fgetln;
    pub const show_line = __root.show_line;
    pub const prep_prog = __root.prep_prog;
    pub const show_error = __root.show_error;
    pub const what_type = __root.what_type;
    pub const unlocked = __root.getc_unlocked;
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
pub const va_list = __builtin_va_list;
pub const __isoc_va_list = __builtin_va_list;
pub const union__G_fpos64_t = extern union {
    __opaque: [16]u8,
    __lldata: c_longlong,
    __align: f64,
};
pub const fpos_t = union__G_fpos64_t;
pub extern const stdin: ?*FILE;
pub extern const stdout: ?*FILE;
pub extern const stderr: ?*FILE;
pub extern fn fopen(noalias [*c]const u8, noalias [*c]const u8) ?*FILE;
pub extern fn freopen(noalias [*c]const u8, noalias [*c]const u8, noalias ?*FILE) ?*FILE;
pub extern fn fclose(?*FILE) c_int;
pub extern fn remove([*c]const u8) c_int;
pub extern fn rename([*c]const u8, [*c]const u8) c_int;
pub extern fn feof(?*FILE) c_int;
pub extern fn ferror(?*FILE) c_int;
pub extern fn fflush(?*FILE) c_int;
pub extern fn clearerr(?*FILE) void;
pub extern fn fseek(?*FILE, c_long, c_int) c_int;
pub extern fn ftell(?*FILE) c_long;
pub extern fn rewind(?*FILE) void;
pub extern fn fgetpos(noalias ?*FILE, noalias [*c]fpos_t) c_int;
pub extern fn fsetpos(?*FILE, [*c]const fpos_t) c_int;
pub extern fn fread(noalias ?*anyopaque, usize, usize, noalias ?*FILE) usize;
pub extern fn fwrite(noalias ?*const anyopaque, usize, usize, noalias ?*FILE) usize;
pub extern fn fgetc(?*FILE) c_int;
pub extern fn getc(?*FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn ungetc(c_int, ?*FILE) c_int;
pub extern fn fputc(c_int, ?*FILE) c_int;
pub extern fn putc(c_int, ?*FILE) c_int;
pub extern fn putchar(c_int) c_int;
pub extern fn fgets(noalias [*c]u8, c_int, noalias ?*FILE) [*c]u8;
pub extern fn fputs(noalias [*c]const u8, noalias ?*FILE) c_int;
pub extern fn puts([*c]const u8) c_int;
pub extern fn printf(noalias [*c]const u8, ...) c_int;
pub extern fn fprintf(noalias ?*FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn snprintf(noalias [*c]u8, usize, noalias [*c]const u8, ...) c_int;
pub extern fn vprintf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfprintf(noalias ?*FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsprintf(noalias [*c]u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsnprintf(noalias [*c]u8, usize, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn scanf(noalias [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias ?*FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias [*c]const u8, noalias [*c]const u8, ...) c_int;
pub extern fn vscanf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfscanf(noalias ?*FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsscanf(noalias [*c]const u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn perror([*c]const u8) void;
pub extern fn setvbuf(noalias ?*FILE, noalias [*c]u8, c_int, usize) c_int;
pub extern fn setbuf(noalias ?*FILE, noalias [*c]u8) void;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn tmpfile() ?*FILE;
pub extern fn fmemopen(noalias ?*anyopaque, usize, noalias [*c]const u8) ?*FILE;
pub extern fn open_memstream([*c][*c]u8, [*c]usize) ?*FILE;
pub extern fn fdopen(c_int, [*c]const u8) ?*FILE;
pub extern fn popen([*c]const u8, [*c]const u8) ?*FILE;
pub extern fn pclose(?*FILE) c_int;
pub extern fn fileno(?*FILE) c_int;
pub extern fn fseeko(?*FILE, off_t, c_int) c_int;
pub extern fn ftello(?*FILE) off_t;
pub extern fn dprintf(c_int, noalias [*c]const u8, ...) c_int;
pub extern fn vdprintf(c_int, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn flockfile(?*FILE) void;
pub extern fn ftrylockfile(?*FILE) c_int;
pub extern fn funlockfile(?*FILE) void;
pub extern fn getc_unlocked(?*FILE) c_int;
pub extern fn getchar_unlocked() c_int;
pub extern fn putc_unlocked(c_int, ?*FILE) c_int;
pub extern fn putchar_unlocked(c_int) c_int;
pub extern fn getdelim(noalias [*c][*c]u8, noalias [*c]usize, c_int, noalias ?*FILE) isize;
pub extern fn getline(noalias [*c][*c]u8, noalias [*c]usize, noalias ?*FILE) isize;
pub extern fn renameat(c_int, [*c]const u8, c_int, [*c]const u8) c_int;
pub extern fn ctermid([*c]u8) [*c]u8;
pub extern fn tempnam([*c]const u8, [*c]const u8) [*c]u8;
pub extern fn cuserid([*c]u8) [*c]u8;
pub extern fn setlinebuf(?*FILE) void;
pub extern fn setbuffer(?*FILE, [*c]u8, usize) void;
pub extern fn fgetc_unlocked(?*FILE) c_int;
pub extern fn fputc_unlocked(c_int, ?*FILE) c_int;
pub extern fn fflush_unlocked(?*FILE) c_int;
pub extern fn fread_unlocked(?*anyopaque, usize, usize, ?*FILE) usize;
pub extern fn fwrite_unlocked(?*const anyopaque, usize, usize, ?*FILE) usize;
pub extern fn clearerr_unlocked(?*FILE) void;
pub extern fn feof_unlocked(?*FILE) c_int;
pub extern fn ferror_unlocked(?*FILE) c_int;
pub extern fn fileno_unlocked(?*FILE) c_int;
pub extern fn getw(?*FILE) c_int;
pub extern fn putw(c_int, ?*FILE) c_int;
pub extern fn fgetln(?*FILE, [*c]usize) [*c]u8;
pub extern fn asprintf([*c][*c]u8, [*c]const u8, ...) c_int;
pub extern fn vasprintf([*c][*c]u8, [*c]const u8, [*c]struct___va_list_tag_1) c_int;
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
pub extern fn posix_memalign([*c]?*anyopaque, usize, usize) c_int;
pub extern fn setenv([*c]const u8, [*c]const u8, c_int) c_int;
pub extern fn unsetenv([*c]const u8) c_int;
pub extern fn mkstemp([*c]u8) c_int;
pub extern fn mkostemp([*c]u8, c_int) c_int;
pub extern fn mkdtemp([*c]u8) [*c]u8;
pub extern fn getsubopt([*c][*c]u8, [*c]const [*c]u8, [*c][*c]u8) c_int;
pub extern fn rand_r([*c]c_uint) c_int;
pub extern fn realpath(noalias [*c]const u8, noalias [*c]u8) [*c]u8;
pub extern fn random() c_long;
pub extern fn srandom(c_uint) void;
pub extern fn initstate(c_uint, [*c]u8, usize) [*c]u8;
pub extern fn setstate([*c]u8) [*c]u8;
pub extern fn putenv([*c]u8) c_int;
pub extern fn posix_openpt(c_int) c_int;
pub extern fn grantpt(c_int) c_int;
pub extern fn unlockpt(c_int) c_int;
pub extern fn ptsname(c_int) [*c]u8;
pub extern fn l64a(c_long) [*c]u8;
pub extern fn a64l([*c]const u8) c_long;
pub extern fn setkey([*c]const u8) void;
pub extern fn drand48() f64;
pub extern fn erand48([*c]c_ushort) f64;
pub extern fn lrand48() c_long;
pub extern fn nrand48([*c]c_ushort) c_long;
pub extern fn mrand48() c_long;
pub extern fn jrand48([*c]c_ushort) c_long;
pub extern fn srand48(c_long) void;
pub extern fn seed48([*c]c_ushort) [*c]c_ushort;
pub extern fn lcong48([*c]c_ushort) void;
pub extern fn alloca(usize) ?*anyopaque;
pub extern fn mktemp([*c]u8) [*c]u8;
pub extern fn mkstemps([*c]u8, c_int) c_int;
pub extern fn mkostemps([*c]u8, c_int, c_int) c_int;
pub extern fn valloc(usize) ?*anyopaque;
pub extern fn memalign(usize, usize) ?*anyopaque;
pub extern fn getloadavg([*c]f64, c_int) c_int;
pub extern fn clearenv() c_int;
pub extern fn reallocarray(?*anyopaque, usize, usize) ?*anyopaque;
pub extern fn qsort_r(?*anyopaque, usize, usize, ?*const fn (?*const anyopaque, ?*const anyopaque, ?*anyopaque) callconv(.c) c_int, ?*anyopaque) void;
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
pub const struct___locale_struct = opaque {};
pub const locale_t = ?*struct___locale_struct;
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
pub extern fn bcmp(?*const anyopaque, ?*const anyopaque, usize) c_int;
pub extern fn bcopy(?*const anyopaque, ?*anyopaque, usize) void;
pub extern fn bzero(?*anyopaque, usize) void;
pub extern fn index([*c]const u8, c_int) [*c]u8;
pub extern fn rindex([*c]const u8, c_int) [*c]u8;
pub extern fn ffs(c_int) c_int;
pub extern fn ffsl(c_long) c_int;
pub extern fn ffsll(c_longlong) c_int;
pub extern fn strcasecmp([*c]const u8, [*c]const u8) c_int;
pub extern fn strncasecmp([*c]const u8, [*c]const u8, usize) c_int;
pub extern fn strcasecmp_l([*c]const u8, [*c]const u8, locale_t) c_int;
pub extern fn strncasecmp_l([*c]const u8, [*c]const u8, usize, locale_t) c_int;
pub extern fn strtok_r(noalias [*c]u8, noalias [*c]const u8, noalias [*c][*c]u8) [*c]u8;
pub extern fn strerror_r(c_int, [*c]u8, usize) c_int;
pub extern fn stpcpy(noalias [*c]u8, noalias [*c]const u8) [*c]u8;
pub extern fn stpncpy(noalias [*c]u8, noalias [*c]const u8, usize) [*c]u8;
pub extern fn strnlen([*c]const u8, usize) usize;
pub extern fn strdup([*c]const u8) [*c]u8;
pub extern fn strndup([*c]const u8, usize) [*c]u8;
pub extern fn strsignal(c_int) [*c]u8;
pub extern fn strerror_l(c_int, locale_t) [*c]u8;
pub extern fn strcoll_l([*c]const u8, [*c]const u8, locale_t) c_int;
pub extern fn strxfrm_l(noalias [*c]u8, noalias [*c]const u8, usize, locale_t) usize;
pub extern fn memmem(?*const anyopaque, usize, ?*const anyopaque, usize) ?*anyopaque;
pub extern fn memccpy(noalias ?*anyopaque, noalias ?*const anyopaque, c_int, usize) ?*anyopaque;
pub extern fn strsep([*c][*c]u8, [*c]const u8) [*c]u8;
pub extern fn strlcat([*c]u8, [*c]const u8, usize) usize;
pub extern fn strlcpy([*c]u8, [*c]const u8, usize) usize;
pub extern fn explicit_bzero(?*anyopaque, usize) void;
pub const time_t = c_long;
pub const clock_t = c_long;
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/x86_64-linux-musl/bits/alltypes.h:50:1: warning: struct demoted to opaque type - has bitfield
pub const struct_timespec = opaque {
    pub const timespec_get = __root.timespec_get;
    pub const nanosleep = __root.nanosleep;
    pub const get = __root.timespec_get;
};
pub const pid_t = c_int;
pub const uid_t = c_uint;
pub const struct___pthread = opaque {
    pub const pthread_kill = __root.pthread_kill;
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
pub const struct___sigset_t = extern struct {
    __bits: [16]c_ulong,
    pub const sigemptyset = __root.sigemptyset;
    pub const sigfillset = __root.sigfillset;
    pub const sigaddset = __root.sigaddset;
    pub const sigdelset = __root.sigdelset;
    pub const sigismember = __root.sigismember;
    pub const sigsuspend = __root.sigsuspend;
    pub const sigpending = __root.sigpending;
    pub const sigwait = __root.sigwait;
    pub const sigwaitinfo = __root.sigwaitinfo;
    pub const sigtimedwait = __root.sigtimedwait;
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
pub const struct_sigaltstack = extern struct {
    ss_sp: ?*anyopaque,
    ss_flags: c_int,
    ss_size: usize,
    pub const sigaltstack = __root.sigaltstack;
};
pub const stack_t = struct_sigaltstack;
pub const greg_t = c_longlong;
pub const gregset_t = [23]c_longlong;
const struct_unnamed_3 = extern struct {
    significand: [4]c_ushort,
    exponent: c_ushort,
    padding: [3]c_ushort,
};
const struct_unnamed_4 = extern struct {
    element: [4]c_uint,
};
pub const struct__fpstate = extern struct {
    cwd: c_ushort,
    swd: c_ushort,
    ftw: c_ushort,
    fop: c_ushort,
    rip: c_ulonglong,
    rdp: c_ulonglong,
    mxcsr: c_uint,
    mxcr_mask: c_uint,
    _st: [8]struct_unnamed_3,
    _xmm: [16]struct_unnamed_4,
    padding: [24]c_uint,
};
pub const fpregset_t = [*c]struct__fpstate;
pub const struct_sigcontext = extern struct {
    r8: c_ulong,
    r9: c_ulong,
    r10: c_ulong,
    r11: c_ulong,
    r12: c_ulong,
    r13: c_ulong,
    r14: c_ulong,
    r15: c_ulong,
    rdi: c_ulong,
    rsi: c_ulong,
    rbp: c_ulong,
    rbx: c_ulong,
    rdx: c_ulong,
    rax: c_ulong,
    rcx: c_ulong,
    rsp: c_ulong,
    rip: c_ulong,
    eflags: c_ulong,
    cs: c_ushort,
    gs: c_ushort,
    fs: c_ushort,
    __pad0: c_ushort,
    err: c_ulong,
    trapno: c_ulong,
    oldmask: c_ulong,
    cr2: c_ulong,
    fpstate: [*c]struct__fpstate,
    __reserved1: [8]c_ulong,
};
pub const mcontext_t = extern struct {
    gregs: gregset_t,
    fpregs: fpregset_t,
    __reserved1: [8]c_ulonglong,
};
pub const struct___ucontext = extern struct {
    uc_flags: c_ulong,
    uc_link: [*c]struct___ucontext,
    uc_stack: stack_t,
    uc_mcontext: mcontext_t,
    uc_sigmask: sigset_t,
    __fpregs_mem: [64]c_ulong,
};
pub const ucontext_t = struct___ucontext;
pub const union_sigval = extern union {
    sival_int: c_int,
    sival_ptr: ?*anyopaque,
};
const struct_unnamed_8 = extern struct {
    si_pid: pid_t,
    si_uid: uid_t,
};
const struct_unnamed_9 = extern struct {
    si_timerid: c_int,
    si_overrun: c_int,
};
const union_unnamed_7 = extern union {
    __piduid: struct_unnamed_8,
    __timer: struct_unnamed_9,
};
const struct_unnamed_11 = extern struct {
    si_status: c_int,
    si_utime: clock_t,
    si_stime: clock_t,
};
const union_unnamed_10 = extern union {
    si_value: union_sigval,
    __sigchld: struct_unnamed_11,
};
const struct_unnamed_6 = extern struct {
    __first: union_unnamed_7,
    __second: union_unnamed_10,
};
const struct_unnamed_14 = extern struct {
    si_lower: ?*anyopaque,
    si_upper: ?*anyopaque,
};
const union_unnamed_13 = extern union {
    __addr_bnd: struct_unnamed_14,
    si_pkey: c_uint,
};
const struct_unnamed_12 = extern struct {
    si_addr: ?*anyopaque,
    si_addr_lsb: c_short,
    __first: union_unnamed_13,
};
const struct_unnamed_15 = extern struct {
    si_band: c_long,
    si_fd: c_int,
};
const struct_unnamed_16 = extern struct {
    si_call_addr: ?*anyopaque,
    si_syscall: c_int,
    si_arch: c_uint,
};
const union_unnamed_5 = extern union {
    __pad: [112]u8,
    __si_common: struct_unnamed_6,
    __sigfault: struct_unnamed_12,
    __sigpoll: struct_unnamed_15,
    __sigsys: struct_unnamed_16,
};
pub const siginfo_t = extern struct {
    si_signo: c_int,
    si_errno: c_int,
    si_code: c_int,
    __si_fields: union_unnamed_5,
    pub const psiginfo = __root.psiginfo;
};
const union_unnamed_17 = extern union {
    sa_handler: ?*const fn (c_int) callconv(.c) void,
    sa_sigaction: ?*const fn (c_int, [*c]siginfo_t, ?*anyopaque) callconv(.c) void,
};
pub const struct_sigaction = extern struct {
    __sa_handler: union_unnamed_17,
    sa_mask: sigset_t,
    sa_flags: c_int,
    sa_restorer: ?*const fn () callconv(.c) void,
};
const struct_unnamed_19 = extern struct {
    sigev_notify_function: ?*const fn (union_sigval) callconv(.c) void,
    sigev_notify_attributes: [*c]pthread_attr_t,
};
const union_unnamed_18 = extern union {
    __pad: [48]u8,
    sigev_notify_thread_id: pid_t,
    __sev_thread: struct_unnamed_19,
};
pub const struct_sigevent = extern struct {
    sigev_value: union_sigval,
    sigev_signo: c_int,
    sigev_notify: c_int,
    __sev_fields: union_unnamed_18,
};
pub extern fn __libc_current_sigrtmin() c_int;
pub extern fn __libc_current_sigrtmax() c_int;
pub extern fn kill(pid_t, c_int) c_int;
pub extern fn sigemptyset([*c]sigset_t) c_int;
pub extern fn sigfillset([*c]sigset_t) c_int;
pub extern fn sigaddset([*c]sigset_t, c_int) c_int;
pub extern fn sigdelset([*c]sigset_t, c_int) c_int;
pub extern fn sigismember([*c]const sigset_t, c_int) c_int;
pub extern fn sigprocmask(c_int, noalias [*c]const sigset_t, noalias [*c]sigset_t) c_int;
pub extern fn sigsuspend([*c]const sigset_t) c_int;
pub extern fn sigaction(c_int, noalias [*c]const struct_sigaction, noalias [*c]struct_sigaction) c_int;
pub extern fn sigpending([*c]sigset_t) c_int;
pub extern fn sigwait(noalias [*c]const sigset_t, noalias [*c]c_int) c_int;
pub extern fn sigwaitinfo(noalias [*c]const sigset_t, noalias [*c]siginfo_t) c_int;
pub extern fn sigtimedwait(noalias [*c]const sigset_t, noalias [*c]siginfo_t, noalias ?*const struct_timespec) c_int;
pub extern fn sigqueue(pid_t, c_int, union_sigval) c_int;
pub extern fn pthread_sigmask(c_int, noalias [*c]const sigset_t, noalias [*c]sigset_t) c_int;
pub extern fn pthread_kill(pthread_t, c_int) c_int;
pub extern fn psiginfo([*c]const siginfo_t, [*c]const u8) void;
pub extern fn psignal(c_int, [*c]const u8) void;
pub extern fn killpg(pid_t, c_int) c_int;
pub extern fn sigaltstack(noalias [*c]const stack_t, noalias [*c]stack_t) c_int;
pub extern fn sighold(c_int) c_int;
pub extern fn sigignore(c_int) c_int;
pub extern fn siginterrupt(c_int, c_int) c_int;
pub extern fn sigpause(c_int) c_int;
pub extern fn sigrelse(c_int) c_int;
pub extern fn sigset(c_int, ?*const fn (c_int) callconv(.c) void) ?*const fn (c_int) callconv(.c) void;
pub const sig_t = ?*const fn (c_int) callconv(.c) void;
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
pub extern fn isalnum_l(c_int, locale_t) c_int;
pub extern fn isalpha_l(c_int, locale_t) c_int;
pub extern fn isblank_l(c_int, locale_t) c_int;
pub extern fn iscntrl_l(c_int, locale_t) c_int;
pub extern fn isdigit_l(c_int, locale_t) c_int;
pub extern fn isgraph_l(c_int, locale_t) c_int;
pub extern fn islower_l(c_int, locale_t) c_int;
pub extern fn isprint_l(c_int, locale_t) c_int;
pub extern fn ispunct_l(c_int, locale_t) c_int;
pub extern fn isspace_l(c_int, locale_t) c_int;
pub extern fn isupper_l(c_int, locale_t) c_int;
pub extern fn isxdigit_l(c_int, locale_t) c_int;
pub extern fn tolower_l(c_int, locale_t) c_int;
pub extern fn toupper_l(c_int, locale_t) c_int;
pub extern fn isascii(c_int) c_int;
pub extern fn toascii(c_int) c_int;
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
pub extern fn getopt(c_int, [*c]const [*c]u8, [*c]const u8) c_int;
pub extern var optarg: [*c]u8;
pub extern var optind: c_int;
pub extern var opterr: c_int;
pub extern var optopt: c_int;
pub extern fn pathconf([*c]const u8, c_int) c_long;
pub extern fn fpathconf(c_int, c_int) c_long;
pub extern fn sysconf(c_int) c_long;
pub extern fn confstr(c_int, [*c]u8, usize) usize;
pub extern fn setreuid(uid_t, uid_t) c_int;
pub extern fn setregid(gid_t, gid_t) c_int;
pub extern fn lockf(c_int, c_int, off_t) c_int;
pub extern fn gethostid() c_long;
pub extern fn nice(c_int) c_int;
pub extern fn sync() void;
pub extern fn setpgrp() pid_t;
pub extern fn crypt([*c]const u8, [*c]const u8) [*c]u8;
pub extern fn encrypt([*c]u8, c_int) void;
pub extern fn swab(noalias ?*const anyopaque, noalias ?*anyopaque, isize) void;
pub extern fn usleep(c_uint) c_int;
pub extern fn ualarm(c_uint, c_uint) c_uint;
pub extern fn brk(?*anyopaque) c_int;
pub extern fn sbrk(isize) ?*anyopaque;
pub extern fn vfork() pid_t;
pub extern fn vhangup() c_int;
pub extern fn chroot([*c]const u8) c_int;
pub extern fn getpagesize() c_int;
pub extern fn getdtablesize() c_int;
pub extern fn sethostname([*c]const u8, usize) c_int;
pub extern fn getdomainname([*c]u8, usize) c_int;
pub extern fn setdomainname([*c]const u8, usize) c_int;
pub extern fn setgroups(usize, [*c]const gid_t) c_int;
pub extern fn getpass([*c]const u8) [*c]u8;
pub extern fn daemon(c_int, c_int) c_int;
pub extern fn setusershell() void;
pub extern fn endusershell() void;
pub extern fn getusershell() [*c]u8;
pub extern fn acct([*c]const u8) c_int;
pub extern fn syscall(c_long, ...) c_long;
pub extern fn execvpe([*c]const u8, [*c]const [*c]u8, [*c]const [*c]u8) c_int;
pub extern fn issetugid() c_int;
pub extern fn getentropy(?*anyopaque, usize) c_int;
pub extern var optreset: c_int;
pub extern fn __assert_fail([*c]const u8, [*c]const u8, c_int, [*c]const u8) noreturn;
pub const clockid_t = c_int;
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
const union_unnamed_20 = extern union {
    __i: [10]c_int,
    __vi: [10]c_int,
    __p: [5]?*volatile anyopaque,
};
pub const pthread_mutex_t = extern struct {
    __u: union_unnamed_20,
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
const union_unnamed_21 = extern union {
    __i: [12]c_int,
    __vi: [12]c_int,
    __p: [6]?*anyopaque,
};
pub const pthread_cond_t = extern struct {
    __u: union_unnamed_21,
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
const union_unnamed_22 = extern union {
    __i: [14]c_int,
    __vi: [14]c_int,
    __p: [7]?*anyopaque,
};
pub const pthread_rwlock_t = extern struct {
    __u: union_unnamed_22,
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
const union_unnamed_23 = extern union {
    __i: [8]c_int,
    __vi: [8]c_int,
    __p: [4]?*anyopaque,
};
pub const pthread_barrier_t = extern struct {
    __u: union_unnamed_23,
    pub const pthread_barrier_init = __root.pthread_barrier_init;
    pub const pthread_barrier_destroy = __root.pthread_barrier_destroy;
    pub const pthread_barrier_wait = __root.pthread_barrier_wait;
    pub const init = __root.pthread_barrier_init;
    pub const destroy = __root.pthread_barrier_destroy;
    pub const wait = __root.pthread_barrier_wait;
};
const struct_unnamed_24 = extern struct {
    __reserved1: time_t,
    __reserved2: c_long,
};
pub const struct_sched_param = extern struct {
    sched_priority: c_int,
    __reserved1: c_int,
    __reserved2: [2]struct_unnamed_24,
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
pub const timer_t = ?*anyopaque;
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
    tm_zone: [*c]const u8,
    pub const mktime = __root.mktime;
    pub const asctime = __root.asctime;
    pub const asctime_r = __root.asctime_r;
    pub const timegm = __root.timegm;
    pub const r = __root.asctime_r;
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
pub extern fn strftime_l(noalias [*c]u8, usize, noalias [*c]const u8, noalias [*c]const struct_tm, locale_t) usize;
pub extern fn gmtime_r(noalias [*c]const time_t, noalias [*c]struct_tm) [*c]struct_tm;
pub extern fn localtime_r(noalias [*c]const time_t, noalias [*c]struct_tm) [*c]struct_tm;
pub extern fn asctime_r(noalias [*c]const struct_tm, noalias [*c]u8) [*c]u8;
pub extern fn ctime_r([*c]const time_t, [*c]u8) [*c]u8;
pub extern fn tzset() void;
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/time.h:83:18: warning: struct demoted to opaque type - has opaque field
pub const struct_itimerspec = opaque {};
pub extern fn nanosleep(?*const struct_timespec, ?*struct_timespec) c_int;
pub extern fn clock_getres(clockid_t, ?*struct_timespec) c_int;
pub extern fn clock_gettime(clockid_t, ?*struct_timespec) c_int;
pub extern fn clock_settime(clockid_t, ?*const struct_timespec) c_int;
pub extern fn clock_nanosleep(clockid_t, c_int, ?*const struct_timespec, ?*struct_timespec) c_int;
pub extern fn clock_getcpuclockid(pid_t, [*c]clockid_t) c_int;
pub extern fn timer_create(clockid_t, noalias [*c]struct_sigevent, noalias [*c]timer_t) c_int;
pub extern fn timer_delete(timer_t) c_int;
pub extern fn timer_settime(timer_t, c_int, noalias ?*const struct_itimerspec, noalias ?*struct_itimerspec) c_int;
pub extern fn timer_gettime(timer_t, ?*struct_itimerspec) c_int;
pub extern fn timer_getoverrun(timer_t) c_int;
pub extern var tzname: [2][*c]u8;
pub extern fn strptime(noalias [*c]const u8, noalias [*c]const u8, noalias [*c]struct_tm) [*c]u8;
pub extern var daylight: c_int;
pub extern var timezone: c_long;
pub extern var getdate_err: c_int;
pub extern fn getdate([*c]const u8) [*c]struct_tm;
pub extern fn stime([*c]const time_t) c_int;
pub extern fn timegm([*c]struct_tm) time_t;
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
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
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
pub extern fn show_line(?*FILE, [*c]const u8, c_int, c_int, c_int, c_int) void;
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
pub extern var track_fd: ?*FILE;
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
pub extern fn prep_prog(?*FILE) c_int;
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
pub extern fn show_error(?*FILE, c_int) void;
pub extern fn slice_set([*c]Named, [*c]Lextok, c_int) void;
pub extern fn stop_threads() void;
pub extern fn undo_matches() void;
pub extern fn var_links([*c]u8, [*c]u8) void;
pub extern fn what_type(?*FILE, Renum) void;
pub extern fn wrap_stats() void;
// zibra/upstream/src/cobra_sym.c:75:1: warning: TODO goto

// zibra/upstream/src/cobra_sym.c:19:1: warning: unable to translate function, demoted to extern
pub extern fn declarations_range(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque;
pub export fn declarations() void {
    run_threads(declarations_range);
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
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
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
pub const __INTMAX_C = __helpers.L_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:119:9
pub const __UINTMAX_C = __helpers.UL_SUFFIX;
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
pub const __INT64_C = __helpers.L_SUFFIX;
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
pub const __UINT16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:170:9
pub const __UINT32_C = __helpers.U_SUFFIX;
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:179:9
pub const __UINT64_C = __helpers.UL_SUFFIX;
pub const __UINT64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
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
pub const __UINT_LEAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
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
pub const __UINT_FAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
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
pub const YY_NO_INPUT = @as(c_int, 1);
pub const COBRA_H = "";
pub const COBRA_FE = "";
pub const _STDIO_H = "";
pub const _FEATURES_H = "";
pub const _BSD_SOURCE = @as(c_int, 1);
pub const _XOPEN_SOURCE = @as(c_int, 700);
pub const __restrict = @compileError("unable to translate C expr: unexpected token 'restrict'");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/features.h:20:9
pub const __inline = @compileError("unable to translate C expr: unexpected token 'inline'");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/features.h:26:9
pub const __REDIR = @compileError("unable to translate C expr: unexpected token '__typeof__'");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/features.h:38:9
pub const __NEED_FILE = "";
pub const __NEED___isoc_va_list = "";
pub const __NEED_size_t = "";
pub const __NEED_ssize_t = "";
pub const __NEED_off_t = "";
pub const __NEED_va_list = "";
pub const __BYTE_ORDER = @as(c_int, 1234);
pub const __LONG_MAX = __helpers.promoteIntLiteral(c_long, 0x7fffffffffffffff, .hex);
pub const __LITTLE_ENDIAN = @as(c_int, 1234);
pub const __BIG_ENDIAN = @as(c_int, 4321);
pub const __USE_TIME_BITS64 = @as(c_int, 1);
pub const __DEFINED_size_t = "";
pub const __DEFINED_ssize_t = "";
pub const __DEFINED_off_t = "";
pub const __DEFINED_FILE = "";
pub const __DEFINED_va_list = "";
pub const __DEFINED___isoc_va_list = "";
pub const NULL = __helpers.cast(?*anyopaque, @as(c_int, 0));
pub const EOF = -@as(c_int, 1);
pub const SEEK_SET = @as(c_int, 0);
pub const SEEK_CUR = @as(c_int, 1);
pub const SEEK_END = @as(c_int, 2);
pub const _IOFBF = @as(c_int, 0);
pub const _IOLBF = @as(c_int, 1);
pub const _IONBF = @as(c_int, 2);
pub const BUFSIZ = @as(c_int, 1024);
pub const FILENAME_MAX = @as(c_int, 4096);
pub const FOPEN_MAX = @as(c_int, 1000);
pub const TMP_MAX = @as(c_int, 10000);
pub const L_tmpnam = @as(c_int, 20);
pub const L_ctermid = @as(c_int, 20);
pub const P_tmpdir = "/tmp";
pub const L_cuserid = @as(c_int, 20);
pub const _STDLIB_H = "";
pub const __NEED_wchar_t = "";
pub const __DEFINED_wchar_t = "";
pub const EXIT_FAILURE = @as(c_int, 1);
pub const EXIT_SUCCESS = @as(c_int, 0);
pub const MB_CUR_MAX = __ctype_get_mb_cur_max();
pub const RAND_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex);
pub const WNOHANG = @as(c_int, 1);
pub const WUNTRACED = @as(c_int, 2);
pub inline fn WEXITSTATUS(s: anytype) @TypeOf((s & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8)) {
    _ = &s;
    return (s & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8);
}
pub inline fn WTERMSIG(s: anytype) @TypeOf(s & @as(c_int, 0x7f)) {
    _ = &s;
    return s & @as(c_int, 0x7f);
}
pub inline fn WSTOPSIG(s: anytype) @TypeOf(WEXITSTATUS(s)) {
    _ = &s;
    return WEXITSTATUS(s);
}
pub inline fn WIFEXITED(s: anytype) @TypeOf(!(WTERMSIG(s) != 0)) {
    _ = &s;
    return !(WTERMSIG(s) != 0);
}
pub inline fn WIFSTOPPED(s: anytype) @TypeOf(__helpers.cast(c_short, ((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) * __helpers.promoteIntLiteral(c_uint, 0x10001, .hex)) >> @as(c_int, 8)) > @as(c_int, 0x7f00)) {
    _ = &s;
    return __helpers.cast(c_short, ((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) * __helpers.promoteIntLiteral(c_uint, 0x10001, .hex)) >> @as(c_int, 8)) > @as(c_int, 0x7f00);
}
pub inline fn WIFSIGNALED(s: anytype) @TypeOf(((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) - @as(c_uint, 1)) < @as(c_uint, 0xff)) {
    _ = &s;
    return ((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) - @as(c_uint, 1)) < @as(c_uint, 0xff);
}
pub const _ALLOCA_H = "";
pub inline fn WCOREDUMP(s: anytype) @TypeOf(s & @as(c_int, 0x80)) {
    _ = &s;
    return s & @as(c_int, 0x80);
}
pub inline fn WIFCONTINUED(s: anytype) @TypeOf(s == __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) {
    _ = &s;
    return s == __helpers.promoteIntLiteral(c_int, 0xffff, .hex);
}
pub const _STDINT_H = "";
pub const __NEED_int8_t = "";
pub const __NEED_int16_t = "";
pub const __NEED_int32_t = "";
pub const __NEED_int64_t = "";
pub const __NEED_uint8_t = "";
pub const __NEED_uint16_t = "";
pub const __NEED_uint32_t = "";
pub const __NEED_uint64_t = "";
pub const __NEED_intptr_t = "";
pub const __NEED_uintptr_t = "";
pub const __NEED_intmax_t = "";
pub const __NEED_uintmax_t = "";
pub const __DEFINED_uintptr_t = "";
pub const __DEFINED_intptr_t = "";
pub const __DEFINED_int8_t = "";
pub const __DEFINED_int16_t = "";
pub const __DEFINED_int32_t = "";
pub const __DEFINED_int64_t = "";
pub const __DEFINED_intmax_t = "";
pub const __DEFINED_uint8_t = "";
pub const __DEFINED_uint16_t = "";
pub const __DEFINED_uint32_t = "";
pub const __DEFINED_uint64_t = "";
pub const __DEFINED_uintmax_t = "";
pub const INT8_MIN = -@as(c_int, 1) - @as(c_int, 0x7f);
pub const INT16_MIN = -@as(c_int, 1) - @as(c_int, 0x7fff);
pub const INT32_MIN = -@as(c_int, 1) - __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex);
pub const INT64_MIN = -@as(c_int, 1) - __helpers.promoteIntLiteral(c_int, 0x7fffffffffffffff, .hex);
pub const INT8_MAX = @as(c_int, 0x7f);
pub const INT16_MAX = @as(c_int, 0x7fff);
pub const INT32_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex);
pub const INT64_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffffffffffff, .hex);
pub const UINT8_MAX = @as(c_int, 0xff);
pub const UINT16_MAX = __helpers.promoteIntLiteral(c_int, 0xffff, .hex);
pub const UINT32_MAX = __helpers.promoteIntLiteral(c_uint, 0xffffffff, .hex);
pub const UINT64_MAX = __helpers.promoteIntLiteral(c_uint, 0xffffffffffffffff, .hex);
pub const INT_FAST8_MIN = INT8_MIN;
pub const INT_FAST64_MIN = INT64_MIN;
pub const INT_LEAST8_MIN = INT8_MIN;
pub const INT_LEAST16_MIN = INT16_MIN;
pub const INT_LEAST32_MIN = INT32_MIN;
pub const INT_LEAST64_MIN = INT64_MIN;
pub const INT_FAST8_MAX = INT8_MAX;
pub const INT_FAST64_MAX = INT64_MAX;
pub const INT_LEAST8_MAX = INT8_MAX;
pub const INT_LEAST16_MAX = INT16_MAX;
pub const INT_LEAST32_MAX = INT32_MAX;
pub const INT_LEAST64_MAX = INT64_MAX;
pub const UINT_FAST8_MAX = UINT8_MAX;
pub const UINT_FAST64_MAX = UINT64_MAX;
pub const UINT_LEAST8_MAX = UINT8_MAX;
pub const UINT_LEAST16_MAX = UINT16_MAX;
pub const UINT_LEAST32_MAX = UINT32_MAX;
pub const UINT_LEAST64_MAX = UINT64_MAX;
pub const INTMAX_MIN = INT64_MIN;
pub const INTMAX_MAX = INT64_MAX;
pub const UINTMAX_MAX = UINT64_MAX;
pub const WINT_MIN = @as(c_uint, 0);
pub const WINT_MAX = UINT32_MAX;
pub const WCHAR_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex) + '\x00';
pub const WCHAR_MIN = (-@as(c_int, 1) - __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex)) + '\x00';
pub const SIG_ATOMIC_MIN = INT32_MIN;
pub const SIG_ATOMIC_MAX = INT32_MAX;
pub const INT_FAST16_MIN = INT32_MIN;
pub const INT_FAST32_MIN = INT32_MIN;
pub const INT_FAST16_MAX = INT32_MAX;
pub const INT_FAST32_MAX = INT32_MAX;
pub const UINT_FAST16_MAX = UINT32_MAX;
pub const UINT_FAST32_MAX = UINT32_MAX;
pub const INTPTR_MIN = INT64_MIN;
pub const INTPTR_MAX = INT64_MAX;
pub const UINTPTR_MAX = UINT64_MAX;
pub const PTRDIFF_MIN = INT64_MIN;
pub const PTRDIFF_MAX = INT64_MAX;
pub const SIZE_MAX = UINT64_MAX;
pub inline fn INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const UINT32_C = __helpers.U_SUFFIX;
pub const INT64_C = __helpers.L_SUFFIX;
pub const UINT64_C = __helpers.UL_SUFFIX;
pub const INTMAX_C = __helpers.L_SUFFIX;
pub const UINTMAX_C = __helpers.UL_SUFFIX;
pub const _STRING_H = "";
pub const __NEED_locale_t = "";
pub const __DEFINED_locale_t = "";
pub const _STRINGS_H = "";
pub const _SIGNAL_H = "";
pub const __NEED_pid_t = "";
pub const __NEED_uid_t = "";
pub const __NEED_struct_timespec = "";
pub const __NEED_pthread_t = "";
pub const __NEED_pthread_attr_t = "";
pub const __NEED_time_t = "";
pub const __NEED_clock_t = "";
pub const __NEED_sigset_t = "";
pub const __DEFINED_time_t = "";
pub const __DEFINED_clock_t = "";
pub const __DEFINED_struct_timespec = "";
pub const __DEFINED_pid_t = "";
pub const __DEFINED_uid_t = "";
pub const __DEFINED_pthread_t = "";
pub const __DEFINED_sigset_t = "";
pub const __DEFINED_pthread_attr_t = "";
pub const SIG_BLOCK = @as(c_int, 0);
pub const SIG_UNBLOCK = @as(c_int, 1);
pub const SIG_SETMASK = @as(c_int, 2);
pub const SI_ASYNCNL = -@as(c_int, 60);
pub const SI_TKILL = -@as(c_int, 6);
pub const SI_SIGIO = -@as(c_int, 5);
pub const SI_ASYNCIO = -@as(c_int, 4);
pub const SI_MESGQ = -@as(c_int, 3);
pub const SI_TIMER = -@as(c_int, 2);
pub const SI_QUEUE = -@as(c_int, 1);
pub const SI_USER = @as(c_int, 0);
pub const SI_KERNEL = @as(c_int, 128);
pub const MINSIGSTKSZ = @as(c_int, 2048);
pub const SIGSTKSZ = @as(c_int, 8192);
pub const SA_NOCLDSTOP = @as(c_int, 1);
pub const SA_NOCLDWAIT = @as(c_int, 2);
pub const SA_SIGINFO = @as(c_int, 4);
pub const SA_ONSTACK = __helpers.promoteIntLiteral(c_int, 0x08000000, .hex);
pub const SA_RESTART = __helpers.promoteIntLiteral(c_int, 0x10000000, .hex);
pub const SA_NODEFER = __helpers.promoteIntLiteral(c_int, 0x40000000, .hex);
pub const SA_RESETHAND = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub const SA_RESTORER = __helpers.promoteIntLiteral(c_int, 0x04000000, .hex);
pub const SIGHUP = @as(c_int, 1);
pub const SIGINT = @as(c_int, 2);
pub const SIGQUIT = @as(c_int, 3);
pub const SIGILL = @as(c_int, 4);
pub const SIGTRAP = @as(c_int, 5);
pub const SIGABRT = @as(c_int, 6);
pub const SIGIOT = SIGABRT;
pub const SIGBUS = @as(c_int, 7);
pub const SIGFPE = @as(c_int, 8);
pub const SIGKILL = @as(c_int, 9);
pub const SIGUSR1 = @as(c_int, 10);
pub const SIGSEGV = @as(c_int, 11);
pub const SIGUSR2 = @as(c_int, 12);
pub const SIGPIPE = @as(c_int, 13);
pub const SIGALRM = @as(c_int, 14);
pub const SIGTERM = @as(c_int, 15);
pub const SIGSTKFLT = @as(c_int, 16);
pub const SIGCHLD = @as(c_int, 17);
pub const SIGCONT = @as(c_int, 18);
pub const SIGSTOP = @as(c_int, 19);
pub const SIGTSTP = @as(c_int, 20);
pub const SIGTTIN = @as(c_int, 21);
pub const SIGTTOU = @as(c_int, 22);
pub const SIGURG = @as(c_int, 23);
pub const SIGXCPU = @as(c_int, 24);
pub const SIGXFSZ = @as(c_int, 25);
pub const SIGVTALRM = @as(c_int, 26);
pub const SIGPROF = @as(c_int, 27);
pub const SIGWINCH = @as(c_int, 28);
pub const SIGIO = @as(c_int, 29);
pub const SIGPOLL = @as(c_int, 29);
pub const SIGPWR = @as(c_int, 30);
pub const SIGSYS = @as(c_int, 31);
pub const SIGUNUSED = SIGSYS;
pub const _NSIG = @as(c_int, 65);
pub const SIG_HOLD = @compileError("unable to translate C expr: expected ')' instead got '('");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:54:9
pub const FPE_INTDIV = @as(c_int, 1);
pub const FPE_INTOVF = @as(c_int, 2);
pub const FPE_FLTDIV = @as(c_int, 3);
pub const FPE_FLTOVF = @as(c_int, 4);
pub const FPE_FLTUND = @as(c_int, 5);
pub const FPE_FLTRES = @as(c_int, 6);
pub const FPE_FLTINV = @as(c_int, 7);
pub const FPE_FLTSUB = @as(c_int, 8);
pub const ILL_ILLOPC = @as(c_int, 1);
pub const ILL_ILLOPN = @as(c_int, 2);
pub const ILL_ILLADR = @as(c_int, 3);
pub const ILL_ILLTRP = @as(c_int, 4);
pub const ILL_PRVOPC = @as(c_int, 5);
pub const ILL_PRVREG = @as(c_int, 6);
pub const ILL_COPROC = @as(c_int, 7);
pub const ILL_BADSTK = @as(c_int, 8);
pub const SEGV_MAPERR = @as(c_int, 1);
pub const SEGV_ACCERR = @as(c_int, 2);
pub const SEGV_BNDERR = @as(c_int, 3);
pub const SEGV_PKUERR = @as(c_int, 4);
pub const SEGV_MTEAERR = @as(c_int, 8);
pub const SEGV_MTESERR = @as(c_int, 9);
pub const BUS_ADRALN = @as(c_int, 1);
pub const BUS_ADRERR = @as(c_int, 2);
pub const BUS_OBJERR = @as(c_int, 3);
pub const BUS_MCEERR_AR = @as(c_int, 4);
pub const BUS_MCEERR_AO = @as(c_int, 5);
pub const CLD_EXITED = @as(c_int, 1);
pub const CLD_KILLED = @as(c_int, 2);
pub const CLD_DUMPED = @as(c_int, 3);
pub const CLD_TRAPPED = @as(c_int, 4);
pub const CLD_STOPPED = @as(c_int, 5);
pub const CLD_CONTINUED = @as(c_int, 6);
pub const si_pid = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:148:9
pub const si_uid = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:149:9
pub const si_status = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:150:9
pub const si_utime = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:151:9
pub const si_stime = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:152:9
pub const si_value = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:153:9
pub const si_addr = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:154:9
pub const si_addr_lsb = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:155:9
pub const si_lower = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:156:9
pub const si_upper = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:157:9
pub const si_pkey = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:158:9
pub const si_band = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:159:9
pub const si_fd = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:160:9
pub const si_timerid = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:161:9
pub const si_overrun = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:162:9
pub const si_ptr = si_value.sival_ptr;
pub const si_int = si_value.sival_int;
pub const si_call_addr = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:165:9
pub const si_syscall = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:166:9
pub const si_arch = @compileError("unable to translate macro: undefined identifier `__si_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:167:9
pub const sa_handler = @compileError("unable to translate macro: undefined identifier `__sa_handler`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:178:9
pub const sa_sigaction = @compileError("unable to translate macro: undefined identifier `__sa_handler`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:179:9
pub const SA_UNSUPPORTED = @as(c_int, 0x00000400);
pub const SA_EXPOSE_TAGBITS = @as(c_int, 0x00000800);
pub const sigev_notify_thread_id = @compileError("unable to translate macro: undefined identifier `__sev_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:198:9
pub const sigev_notify_function = @compileError("unable to translate macro: undefined identifier `__sev_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:199:9
pub const sigev_notify_attributes = @compileError("unable to translate macro: undefined identifier `__sev_fields`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:200:9
pub const SIGEV_SIGNAL = @as(c_int, 0);
pub const SIGEV_NONE = @as(c_int, 1);
pub const SIGEV_THREAD = @as(c_int, 2);
pub const SIGEV_THREAD_ID = @as(c_int, 4);
pub const SIGRTMIN = __libc_current_sigrtmin();
pub const SIGRTMAX = __libc_current_sigrtmax();
pub const TRAP_BRKPT = @as(c_int, 1);
pub const TRAP_TRACE = @as(c_int, 2);
pub const TRAP_BRANCH = @as(c_int, 3);
pub const TRAP_HWBKPT = @as(c_int, 4);
pub const TRAP_UNK = @as(c_int, 5);
pub const POLL_IN = @as(c_int, 1);
pub const POLL_OUT = @as(c_int, 2);
pub const POLL_MSG = @as(c_int, 3);
pub const POLL_ERR = @as(c_int, 4);
pub const POLL_PRI = @as(c_int, 5);
pub const POLL_HUP = @as(c_int, 6);
pub const SS_ONSTACK = @as(c_int, 1);
pub const SS_DISABLE = @as(c_int, 2);
pub const SS_AUTODISARM = @as(c_uint, 1) << @as(c_int, 31);
pub const SS_FLAG_BITS = SS_AUTODISARM;
pub const NSIG = _NSIG;
pub const SYS_SECCOMP = @as(c_int, 1);
pub const SYS_USER_DISPATCH = @as(c_int, 2);
pub const SIG_ERR = @compileError("unable to translate C expr: expected ')' instead got '('");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:283:9
pub const SIG_DFL = @compileError("unable to translate C expr: expected ')' instead got '('");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:284:9
pub const SIG_IGN = @compileError("unable to translate C expr: expected ')' instead got '('");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/signal.h:285:9
pub const _CTYPE_H = "";
pub inline fn _tolower(a: anytype) @TypeOf(a | @as(c_int, 0x20)) {
    _ = &a;
    return a | @as(c_int, 0x20);
}
pub inline fn _toupper(a: anytype) @TypeOf(a & @as(c_int, 0x5f)) {
    _ = &a;
    return a & @as(c_int, 0x5f);
}
pub const _UNISTD_H = "";
pub const STDIN_FILENO = @as(c_int, 0);
pub const STDOUT_FILENO = @as(c_int, 1);
pub const STDERR_FILENO = @as(c_int, 2);
pub const SEEK_DATA = @as(c_int, 3);
pub const SEEK_HOLE = @as(c_int, 4);
pub const __NEED_gid_t = "";
pub const __NEED_useconds_t = "";
pub const __DEFINED_gid_t = "";
pub const __DEFINED_useconds_t = "";
pub const F_OK = @as(c_int, 0);
pub const R_OK = @as(c_int, 4);
pub const W_OK = @as(c_int, 2);
pub const X_OK = @as(c_int, 1);
pub const F_ULOCK = @as(c_int, 0);
pub const F_LOCK = @as(c_int, 1);
pub const F_TLOCK = @as(c_int, 2);
pub const F_TEST = @as(c_int, 3);
pub const L_SET = @as(c_int, 0);
pub const L_INCR = @as(c_int, 1);
pub const L_XTND = @as(c_int, 2);
pub const POSIX_CLOSE_RESTART = @as(c_int, 0);
pub const _XOPEN_VERSION = @as(c_int, 700);
pub const _XOPEN_UNIX = @as(c_int, 1);
pub const _XOPEN_ENH_I18N = @as(c_int, 1);
pub const _POSIX_VERSION = @as(c_long, 200809);
pub const _POSIX2_VERSION = _POSIX_VERSION;
pub const _POSIX_ADVISORY_INFO = _POSIX_VERSION;
pub const _POSIX_CHOWN_RESTRICTED = @as(c_int, 1);
pub const _POSIX_IPV6 = _POSIX_VERSION;
pub const _POSIX_JOB_CONTROL = @as(c_int, 1);
pub const _POSIX_MAPPED_FILES = _POSIX_VERSION;
pub const _POSIX_MEMLOCK = _POSIX_VERSION;
pub const _POSIX_MEMLOCK_RANGE = _POSIX_VERSION;
pub const _POSIX_MEMORY_PROTECTION = _POSIX_VERSION;
pub const _POSIX_MESSAGE_PASSING = _POSIX_VERSION;
pub const _POSIX_FSYNC = _POSIX_VERSION;
pub const _POSIX_NO_TRUNC = @as(c_int, 1);
pub const _POSIX_RAW_SOCKETS = _POSIX_VERSION;
pub const _POSIX_REALTIME_SIGNALS = _POSIX_VERSION;
pub const _POSIX_REGEXP = @as(c_int, 1);
pub const _POSIX_SAVED_IDS = @as(c_int, 1);
pub const _POSIX_SHELL = @as(c_int, 1);
pub const _POSIX_SPAWN = _POSIX_VERSION;
pub const _POSIX_VDISABLE = @as(c_int, 0);
pub const _POSIX_THREADS = _POSIX_VERSION;
pub const _POSIX_THREAD_PROCESS_SHARED = _POSIX_VERSION;
pub const _POSIX_THREAD_SAFE_FUNCTIONS = _POSIX_VERSION;
pub const _POSIX_THREAD_ATTR_STACKADDR = _POSIX_VERSION;
pub const _POSIX_THREAD_ATTR_STACKSIZE = _POSIX_VERSION;
pub const _POSIX_THREAD_PRIORITY_SCHEDULING = _POSIX_VERSION;
pub const _POSIX_THREAD_CPUTIME = _POSIX_VERSION;
pub const _POSIX_TIMERS = _POSIX_VERSION;
pub const _POSIX_TIMEOUTS = _POSIX_VERSION;
pub const _POSIX_MONOTONIC_CLOCK = _POSIX_VERSION;
pub const _POSIX_CPUTIME = _POSIX_VERSION;
pub const _POSIX_CLOCK_SELECTION = _POSIX_VERSION;
pub const _POSIX_BARRIERS = _POSIX_VERSION;
pub const _POSIX_SPIN_LOCKS = _POSIX_VERSION;
pub const _POSIX_READER_WRITER_LOCKS = _POSIX_VERSION;
pub const _POSIX_ASYNCHRONOUS_IO = _POSIX_VERSION;
pub const _POSIX_SEMAPHORES = _POSIX_VERSION;
pub const _POSIX_SHARED_MEMORY_OBJECTS = _POSIX_VERSION;
pub const _POSIX2_C_BIND = _POSIX_VERSION;
pub const _POSIX_V6_LP64_OFF64 = @as(c_int, 1);
pub const _POSIX_V7_LP64_OFF64 = @as(c_int, 1);
pub const _PC_LINK_MAX = @as(c_int, 0);
pub const _PC_MAX_CANON = @as(c_int, 1);
pub const _PC_MAX_INPUT = @as(c_int, 2);
pub const _PC_NAME_MAX = @as(c_int, 3);
pub const _PC_PATH_MAX = @as(c_int, 4);
pub const _PC_PIPE_BUF = @as(c_int, 5);
pub const _PC_CHOWN_RESTRICTED = @as(c_int, 6);
pub const _PC_NO_TRUNC = @as(c_int, 7);
pub const _PC_VDISABLE = @as(c_int, 8);
pub const _PC_SYNC_IO = @as(c_int, 9);
pub const _PC_ASYNC_IO = @as(c_int, 10);
pub const _PC_PRIO_IO = @as(c_int, 11);
pub const _PC_SOCK_MAXBUF = @as(c_int, 12);
pub const _PC_FILESIZEBITS = @as(c_int, 13);
pub const _PC_REC_INCR_XFER_SIZE = @as(c_int, 14);
pub const _PC_REC_MAX_XFER_SIZE = @as(c_int, 15);
pub const _PC_REC_MIN_XFER_SIZE = @as(c_int, 16);
pub const _PC_REC_XFER_ALIGN = @as(c_int, 17);
pub const _PC_ALLOC_SIZE_MIN = @as(c_int, 18);
pub const _PC_SYMLINK_MAX = @as(c_int, 19);
pub const _PC_2_SYMLINKS = @as(c_int, 20);
pub const _SC_ARG_MAX = @as(c_int, 0);
pub const _SC_CHILD_MAX = @as(c_int, 1);
pub const _SC_CLK_TCK = @as(c_int, 2);
pub const _SC_NGROUPS_MAX = @as(c_int, 3);
pub const _SC_OPEN_MAX = @as(c_int, 4);
pub const _SC_STREAM_MAX = @as(c_int, 5);
pub const _SC_TZNAME_MAX = @as(c_int, 6);
pub const _SC_JOB_CONTROL = @as(c_int, 7);
pub const _SC_SAVED_IDS = @as(c_int, 8);
pub const _SC_REALTIME_SIGNALS = @as(c_int, 9);
pub const _SC_PRIORITY_SCHEDULING = @as(c_int, 10);
pub const _SC_TIMERS = @as(c_int, 11);
pub const _SC_ASYNCHRONOUS_IO = @as(c_int, 12);
pub const _SC_PRIORITIZED_IO = @as(c_int, 13);
pub const _SC_SYNCHRONIZED_IO = @as(c_int, 14);
pub const _SC_FSYNC = @as(c_int, 15);
pub const _SC_MAPPED_FILES = @as(c_int, 16);
pub const _SC_MEMLOCK = @as(c_int, 17);
pub const _SC_MEMLOCK_RANGE = @as(c_int, 18);
pub const _SC_MEMORY_PROTECTION = @as(c_int, 19);
pub const _SC_MESSAGE_PASSING = @as(c_int, 20);
pub const _SC_SEMAPHORES = @as(c_int, 21);
pub const _SC_SHARED_MEMORY_OBJECTS = @as(c_int, 22);
pub const _SC_AIO_LISTIO_MAX = @as(c_int, 23);
pub const _SC_AIO_MAX = @as(c_int, 24);
pub const _SC_AIO_PRIO_DELTA_MAX = @as(c_int, 25);
pub const _SC_DELAYTIMER_MAX = @as(c_int, 26);
pub const _SC_MQ_OPEN_MAX = @as(c_int, 27);
pub const _SC_MQ_PRIO_MAX = @as(c_int, 28);
pub const _SC_VERSION = @as(c_int, 29);
pub const _SC_PAGE_SIZE = @as(c_int, 30);
pub const _SC_PAGESIZE = @as(c_int, 30);
pub const _SC_RTSIG_MAX = @as(c_int, 31);
pub const _SC_SEM_NSEMS_MAX = @as(c_int, 32);
pub const _SC_SEM_VALUE_MAX = @as(c_int, 33);
pub const _SC_SIGQUEUE_MAX = @as(c_int, 34);
pub const _SC_TIMER_MAX = @as(c_int, 35);
pub const _SC_BC_BASE_MAX = @as(c_int, 36);
pub const _SC_BC_DIM_MAX = @as(c_int, 37);
pub const _SC_BC_SCALE_MAX = @as(c_int, 38);
pub const _SC_BC_STRING_MAX = @as(c_int, 39);
pub const _SC_COLL_WEIGHTS_MAX = @as(c_int, 40);
pub const _SC_EXPR_NEST_MAX = @as(c_int, 42);
pub const _SC_LINE_MAX = @as(c_int, 43);
pub const _SC_RE_DUP_MAX = @as(c_int, 44);
pub const _SC_2_VERSION = @as(c_int, 46);
pub const _SC_2_C_BIND = @as(c_int, 47);
pub const _SC_2_C_DEV = @as(c_int, 48);
pub const _SC_2_FORT_DEV = @as(c_int, 49);
pub const _SC_2_FORT_RUN = @as(c_int, 50);
pub const _SC_2_SW_DEV = @as(c_int, 51);
pub const _SC_2_LOCALEDEF = @as(c_int, 52);
pub const _SC_UIO_MAXIOV = @as(c_int, 60);
pub const _SC_IOV_MAX = @as(c_int, 60);
pub const _SC_THREADS = @as(c_int, 67);
pub const _SC_THREAD_SAFE_FUNCTIONS = @as(c_int, 68);
pub const _SC_GETGR_R_SIZE_MAX = @as(c_int, 69);
pub const _SC_GETPW_R_SIZE_MAX = @as(c_int, 70);
pub const _SC_LOGIN_NAME_MAX = @as(c_int, 71);
pub const _SC_TTY_NAME_MAX = @as(c_int, 72);
pub const _SC_THREAD_DESTRUCTOR_ITERATIONS = @as(c_int, 73);
pub const _SC_THREAD_KEYS_MAX = @as(c_int, 74);
pub const _SC_THREAD_STACK_MIN = @as(c_int, 75);
pub const _SC_THREAD_THREADS_MAX = @as(c_int, 76);
pub const _SC_THREAD_ATTR_STACKADDR = @as(c_int, 77);
pub const _SC_THREAD_ATTR_STACKSIZE = @as(c_int, 78);
pub const _SC_THREAD_PRIORITY_SCHEDULING = @as(c_int, 79);
pub const _SC_THREAD_PRIO_INHERIT = @as(c_int, 80);
pub const _SC_THREAD_PRIO_PROTECT = @as(c_int, 81);
pub const _SC_THREAD_PROCESS_SHARED = @as(c_int, 82);
pub const _SC_NPROCESSORS_CONF = @as(c_int, 83);
pub const _SC_NPROCESSORS_ONLN = @as(c_int, 84);
pub const _SC_PHYS_PAGES = @as(c_int, 85);
pub const _SC_AVPHYS_PAGES = @as(c_int, 86);
pub const _SC_ATEXIT_MAX = @as(c_int, 87);
pub const _SC_PASS_MAX = @as(c_int, 88);
pub const _SC_XOPEN_VERSION = @as(c_int, 89);
pub const _SC_XOPEN_XCU_VERSION = @as(c_int, 90);
pub const _SC_XOPEN_UNIX = @as(c_int, 91);
pub const _SC_XOPEN_CRYPT = @as(c_int, 92);
pub const _SC_XOPEN_ENH_I18N = @as(c_int, 93);
pub const _SC_XOPEN_SHM = @as(c_int, 94);
pub const _SC_2_CHAR_TERM = @as(c_int, 95);
pub const _SC_2_UPE = @as(c_int, 97);
pub const _SC_XOPEN_XPG2 = @as(c_int, 98);
pub const _SC_XOPEN_XPG3 = @as(c_int, 99);
pub const _SC_XOPEN_XPG4 = @as(c_int, 100);
pub const _SC_NZERO = @as(c_int, 109);
pub const _SC_XBS5_ILP32_OFF32 = @as(c_int, 125);
pub const _SC_XBS5_ILP32_OFFBIG = @as(c_int, 126);
pub const _SC_XBS5_LP64_OFF64 = @as(c_int, 127);
pub const _SC_XBS5_LPBIG_OFFBIG = @as(c_int, 128);
pub const _SC_XOPEN_LEGACY = @as(c_int, 129);
pub const _SC_XOPEN_REALTIME = @as(c_int, 130);
pub const _SC_XOPEN_REALTIME_THREADS = @as(c_int, 131);
pub const _SC_ADVISORY_INFO = @as(c_int, 132);
pub const _SC_BARRIERS = @as(c_int, 133);
pub const _SC_CLOCK_SELECTION = @as(c_int, 137);
pub const _SC_CPUTIME = @as(c_int, 138);
pub const _SC_THREAD_CPUTIME = @as(c_int, 139);
pub const _SC_MONOTONIC_CLOCK = @as(c_int, 149);
pub const _SC_READER_WRITER_LOCKS = @as(c_int, 153);
pub const _SC_SPIN_LOCKS = @as(c_int, 154);
pub const _SC_REGEXP = @as(c_int, 155);
pub const _SC_SHELL = @as(c_int, 157);
pub const _SC_SPAWN = @as(c_int, 159);
pub const _SC_SPORADIC_SERVER = @as(c_int, 160);
pub const _SC_THREAD_SPORADIC_SERVER = @as(c_int, 161);
pub const _SC_TIMEOUTS = @as(c_int, 164);
pub const _SC_TYPED_MEMORY_OBJECTS = @as(c_int, 165);
pub const _SC_2_PBS = @as(c_int, 168);
pub const _SC_2_PBS_ACCOUNTING = @as(c_int, 169);
pub const _SC_2_PBS_LOCATE = @as(c_int, 170);
pub const _SC_2_PBS_MESSAGE = @as(c_int, 171);
pub const _SC_2_PBS_TRACK = @as(c_int, 172);
pub const _SC_SYMLOOP_MAX = @as(c_int, 173);
pub const _SC_STREAMS = @as(c_int, 174);
pub const _SC_2_PBS_CHECKPOINT = @as(c_int, 175);
pub const _SC_V6_ILP32_OFF32 = @as(c_int, 176);
pub const _SC_V6_ILP32_OFFBIG = @as(c_int, 177);
pub const _SC_V6_LP64_OFF64 = @as(c_int, 178);
pub const _SC_V6_LPBIG_OFFBIG = @as(c_int, 179);
pub const _SC_HOST_NAME_MAX = @as(c_int, 180);
pub const _SC_TRACE = @as(c_int, 181);
pub const _SC_TRACE_EVENT_FILTER = @as(c_int, 182);
pub const _SC_TRACE_INHERIT = @as(c_int, 183);
pub const _SC_TRACE_LOG = @as(c_int, 184);
pub const _SC_IPV6 = @as(c_int, 235);
pub const _SC_RAW_SOCKETS = @as(c_int, 236);
pub const _SC_V7_ILP32_OFF32 = @as(c_int, 237);
pub const _SC_V7_ILP32_OFFBIG = @as(c_int, 238);
pub const _SC_V7_LP64_OFF64 = @as(c_int, 239);
pub const _SC_V7_LPBIG_OFFBIG = @as(c_int, 240);
pub const _SC_SS_REPL_MAX = @as(c_int, 241);
pub const _SC_TRACE_EVENT_NAME_MAX = @as(c_int, 242);
pub const _SC_TRACE_NAME_MAX = @as(c_int, 243);
pub const _SC_TRACE_SYS_MAX = @as(c_int, 244);
pub const _SC_TRACE_USER_EVENT_MAX = @as(c_int, 245);
pub const _SC_XOPEN_STREAMS = @as(c_int, 246);
pub const _SC_THREAD_ROBUST_PRIO_INHERIT = @as(c_int, 247);
pub const _SC_THREAD_ROBUST_PRIO_PROTECT = @as(c_int, 248);
pub const _SC_MINSIGSTKSZ = @as(c_int, 249);
pub const _SC_SIGSTKSZ = @as(c_int, 250);
pub const _CS_PATH = @as(c_int, 0);
pub const _CS_POSIX_V6_WIDTH_RESTRICTED_ENVS = @as(c_int, 1);
pub const _CS_GNU_LIBC_VERSION = @as(c_int, 2);
pub const _CS_GNU_LIBPTHREAD_VERSION = @as(c_int, 3);
pub const _CS_POSIX_V5_WIDTH_RESTRICTED_ENVS = @as(c_int, 4);
pub const _CS_POSIX_V7_WIDTH_RESTRICTED_ENVS = @as(c_int, 5);
pub const _CS_POSIX_V6_ILP32_OFF32_CFLAGS = @as(c_int, 1116);
pub const _CS_POSIX_V6_ILP32_OFF32_LDFLAGS = @as(c_int, 1117);
pub const _CS_POSIX_V6_ILP32_OFF32_LIBS = @as(c_int, 1118);
pub const _CS_POSIX_V6_ILP32_OFF32_LINTFLAGS = @as(c_int, 1119);
pub const _CS_POSIX_V6_ILP32_OFFBIG_CFLAGS = @as(c_int, 1120);
pub const _CS_POSIX_V6_ILP32_OFFBIG_LDFLAGS = @as(c_int, 1121);
pub const _CS_POSIX_V6_ILP32_OFFBIG_LIBS = @as(c_int, 1122);
pub const _CS_POSIX_V6_ILP32_OFFBIG_LINTFLAGS = @as(c_int, 1123);
pub const _CS_POSIX_V6_LP64_OFF64_CFLAGS = @as(c_int, 1124);
pub const _CS_POSIX_V6_LP64_OFF64_LDFLAGS = @as(c_int, 1125);
pub const _CS_POSIX_V6_LP64_OFF64_LIBS = @as(c_int, 1126);
pub const _CS_POSIX_V6_LP64_OFF64_LINTFLAGS = @as(c_int, 1127);
pub const _CS_POSIX_V6_LPBIG_OFFBIG_CFLAGS = @as(c_int, 1128);
pub const _CS_POSIX_V6_LPBIG_OFFBIG_LDFLAGS = @as(c_int, 1129);
pub const _CS_POSIX_V6_LPBIG_OFFBIG_LIBS = @as(c_int, 1130);
pub const _CS_POSIX_V6_LPBIG_OFFBIG_LINTFLAGS = @as(c_int, 1131);
pub const _CS_POSIX_V7_ILP32_OFF32_CFLAGS = @as(c_int, 1132);
pub const _CS_POSIX_V7_ILP32_OFF32_LDFLAGS = @as(c_int, 1133);
pub const _CS_POSIX_V7_ILP32_OFF32_LIBS = @as(c_int, 1134);
pub const _CS_POSIX_V7_ILP32_OFF32_LINTFLAGS = @as(c_int, 1135);
pub const _CS_POSIX_V7_ILP32_OFFBIG_CFLAGS = @as(c_int, 1136);
pub const _CS_POSIX_V7_ILP32_OFFBIG_LDFLAGS = @as(c_int, 1137);
pub const _CS_POSIX_V7_ILP32_OFFBIG_LIBS = @as(c_int, 1138);
pub const _CS_POSIX_V7_ILP32_OFFBIG_LINTFLAGS = @as(c_int, 1139);
pub const _CS_POSIX_V7_LP64_OFF64_CFLAGS = @as(c_int, 1140);
pub const _CS_POSIX_V7_LP64_OFF64_LDFLAGS = @as(c_int, 1141);
pub const _CS_POSIX_V7_LP64_OFF64_LIBS = @as(c_int, 1142);
pub const _CS_POSIX_V7_LP64_OFF64_LINTFLAGS = @as(c_int, 1143);
pub const _CS_POSIX_V7_LPBIG_OFFBIG_CFLAGS = @as(c_int, 1144);
pub const _CS_POSIX_V7_LPBIG_OFFBIG_LDFLAGS = @as(c_int, 1145);
pub const _CS_POSIX_V7_LPBIG_OFFBIG_LIBS = @as(c_int, 1146);
pub const _CS_POSIX_V7_LPBIG_OFFBIG_LINTFLAGS = @as(c_int, 1147);
pub const _CS_V6_ENV = @as(c_int, 1148);
pub const _CS_V7_ENV = @as(c_int, 1149);
pub const _CS_POSIX_V7_THREADS_CFLAGS = @as(c_int, 1150);
pub const _CS_POSIX_V7_THREADS_LDFLAGS = @as(c_int, 1151);
pub const assert = @compileError("unable to translate macro: undefined identifier `__FILE__`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/assert.h:8:9
pub const static_assert = @compileError("unable to translate C expr: unexpected token '_Static_assert'");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/assert.h:12:9
pub const _PTHREAD_H = "";
pub const __NEED_clockid_t = "";
pub const __NEED_pthread_mutexattr_t = "";
pub const __NEED_pthread_condattr_t = "";
pub const __NEED_pthread_rwlockattr_t = "";
pub const __NEED_pthread_barrierattr_t = "";
pub const __NEED_pthread_mutex_t = "";
pub const __NEED_pthread_cond_t = "";
pub const __NEED_pthread_rwlock_t = "";
pub const __NEED_pthread_barrier_t = "";
pub const __NEED_pthread_spinlock_t = "";
pub const __NEED_pthread_key_t = "";
pub const __NEED_pthread_once_t = "";
pub const __DEFINED_clockid_t = "";
pub const __DEFINED_pthread_once_t = "";
pub const __DEFINED_pthread_key_t = "";
pub const __DEFINED_pthread_spinlock_t = "";
pub const __DEFINED_pthread_mutexattr_t = "";
pub const __DEFINED_pthread_condattr_t = "";
pub const __DEFINED_pthread_barrierattr_t = "";
pub const __DEFINED_pthread_rwlockattr_t = "";
pub const __DEFINED_pthread_mutex_t = "";
pub const __DEFINED_pthread_cond_t = "";
pub const __DEFINED_pthread_rwlock_t = "";
pub const __DEFINED_pthread_barrier_t = "";
pub const _SCHED_H = "";
pub const SCHED_OTHER = @as(c_int, 0);
pub const SCHED_FIFO = @as(c_int, 1);
pub const SCHED_RR = @as(c_int, 2);
pub const SCHED_BATCH = @as(c_int, 3);
pub const SCHED_IDLE = @as(c_int, 5);
pub const SCHED_DEADLINE = @as(c_int, 6);
pub const SCHED_RESET_ON_FORK = __helpers.promoteIntLiteral(c_int, 0x40000000, .hex);
pub const _TIME_H = "";
pub const __NEED_timer_t = "";
pub const __DEFINED_timer_t = "";
pub const __tm_gmtoff = @compileError("unable to translate macro: undefined identifier `tm_gmtoff`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/time.h:36:9
pub const __tm_zone = @compileError("unable to translate macro: undefined identifier `tm_zone`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/time.h:37:9
pub const CLOCKS_PER_SEC = @as(c_long, 1000000);
pub const TIME_UTC = @as(c_int, 1);
pub const CLOCK_REALTIME = @as(c_int, 0);
pub const CLOCK_MONOTONIC = @as(c_int, 1);
pub const CLOCK_PROCESS_CPUTIME_ID = @as(c_int, 2);
pub const CLOCK_THREAD_CPUTIME_ID = @as(c_int, 3);
pub const CLOCK_MONOTONIC_RAW = @as(c_int, 4);
pub const CLOCK_REALTIME_COARSE = @as(c_int, 5);
pub const CLOCK_MONOTONIC_COARSE = @as(c_int, 6);
pub const CLOCK_BOOTTIME = @as(c_int, 7);
pub const CLOCK_REALTIME_ALARM = @as(c_int, 8);
pub const CLOCK_BOOTTIME_ALARM = @as(c_int, 9);
pub const CLOCK_SGI_CYCLE = @as(c_int, 10);
pub const CLOCK_TAI = @as(c_int, 11);
pub const TIMER_ABSTIME = @as(c_int, 1);
pub const PTHREAD_CREATE_JOINABLE = @as(c_int, 0);
pub const PTHREAD_CREATE_DETACHED = @as(c_int, 1);
pub const PTHREAD_MUTEX_NORMAL = @as(c_int, 0);
pub const PTHREAD_MUTEX_DEFAULT = @as(c_int, 0);
pub const PTHREAD_MUTEX_RECURSIVE = @as(c_int, 1);
pub const PTHREAD_MUTEX_ERRORCHECK = @as(c_int, 2);
pub const PTHREAD_MUTEX_STALLED = @as(c_int, 0);
pub const PTHREAD_MUTEX_ROBUST = @as(c_int, 1);
pub const PTHREAD_PRIO_NONE = @as(c_int, 0);
pub const PTHREAD_PRIO_INHERIT = @as(c_int, 1);
pub const PTHREAD_PRIO_PROTECT = @as(c_int, 2);
pub const PTHREAD_INHERIT_SCHED = @as(c_int, 0);
pub const PTHREAD_EXPLICIT_SCHED = @as(c_int, 1);
pub const PTHREAD_SCOPE_SYSTEM = @as(c_int, 0);
pub const PTHREAD_SCOPE_PROCESS = @as(c_int, 1);
pub const PTHREAD_PROCESS_PRIVATE = @as(c_int, 0);
pub const PTHREAD_PROCESS_SHARED = @as(c_int, 1);
pub const PTHREAD_MUTEX_INITIALIZER = @compileError("unable to translate C expr: unexpected token '{'");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/pthread.h:58:9
pub const PTHREAD_RWLOCK_INITIALIZER = @compileError("unable to translate C expr: unexpected token '{'");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/pthread.h:59:9
pub const PTHREAD_COND_INITIALIZER = @compileError("unable to translate C expr: unexpected token '{'");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/pthread.h:60:9
pub const PTHREAD_ONCE_INIT = @as(c_int, 0);
pub const PTHREAD_CANCEL_ENABLE = @as(c_int, 0);
pub const PTHREAD_CANCEL_DISABLE = @as(c_int, 1);
pub const PTHREAD_CANCEL_MASKED = @as(c_int, 2);
pub const PTHREAD_CANCEL_DEFERRED = @as(c_int, 0);
pub const PTHREAD_CANCEL_ASYNCHRONOUS = @as(c_int, 1);
pub const PTHREAD_CANCELED = __helpers.cast(?*anyopaque, -@as(c_int, 1));
pub const PTHREAD_BARRIER_SERIAL_THREAD = -@as(c_int, 1);
pub const PTHREAD_NULL = __helpers.cast(pthread_t, @as(c_int, 0));
pub const pthread_cleanup_push = @compileError("unable to translate macro: undefined identifier `__cb`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/pthread.h:215:9
pub const pthread_cleanup_pop = @compileError("unable to translate macro: undefined identifier `__cb`");
// /home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/pthread.h:216:9
pub const COBRA_PRIM_H = "";
pub const tool_version = "Version 5.4 - 13 April 2026";
pub const MaxArg = @as(c_int, 8);
pub const NEW_M = @as(c_int, 0);
pub const OLD_M = @as(c_int, 1);
pub const NAHASH = @as(c_int, 512);
pub const MAXYYTEXT = @as(c_int, 2048);
pub inline fn is_blank(x: anytype) @TypeOf((x == ' ') or (x == '\t')) {
    _ = &x;
    return (x == ' ') or (x == '\t');
}
pub const C_FLOAT = "";
pub const C_TYP = f32;
pub const DOT = "dot -Tx11";
pub const Emalloc = @compileError("unable to translate macro: undefined identifier `ix`");
// zibra/upstream/src/cobra.h:284:9
pub const R_MATCH = @compileError("unable to translate macro: undefined identifier `r`");
// zibra/upstream/src/cobra_sym.c:9:9
pub const R_TYPE = @compileError("unable to translate macro: undefined identifier `r`");
// zibra/upstream/src/cobra_sym.c:10:9
pub const _IO_FILE = struct__IO_FILE;
pub const _G_fpos64_t = union__G_fpos64_t;
pub const __locale_struct = struct___locale_struct;
pub const timespec = struct_timespec;
pub const __pthread = struct___pthread;
pub const __sigset_t = struct___sigset_t;
pub const _fpstate = struct__fpstate;
pub const sigcontext = struct_sigcontext;
pub const __ucontext = struct___ucontext;
pub const sigval = union_sigval;
pub const sigevent = struct_sigevent;
pub const sched_param = struct_sched_param;
pub const tm = struct_tm;
pub const itimerspec = struct_itimerspec;
pub const __ptcb = struct___ptcb;
pub const TokenStream = enum_TokenStream;
