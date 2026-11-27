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
pub const Report = struct_Report;
pub const struct_Report = extern struct {
    fnm: [*c]u8,
    lnr: c_int,
    msg: [*c]u8,
    nxt: [*c]Report,
};
pub const Reports = struct_Reports;
pub const struct_Reports = extern struct {
    nm: [*c]u8,
    r: [*c]Report,
    nxt: [*c]Reports,
};
pub var reports: [*c]Reports = null;
pub var total_used: c_ulong = 0;
pub var BaseId: [*c]u8 = null;
pub var alternate: c_int = 0;
pub fn sarif_rules() callconv(.c) void {
    var w: [*c]Reports = undefined;
    _ = &w;
    var m: [*c]Report = undefined;
    _ = &m;
    var cnt: c_int = 0;
    _ = &cnt;
    var lastnm: [*c]u8 = @as([*c]u8, @constCast(""));
    _ = &lastnm;
    var lastmsg: [*c]u8 = @as([*c]u8, @constCast(""));
    _ = &lastmsg;
    {
        w = reports;
        while (w != null) : (w = w.*.nxt) {
            m = w.*.r;
            while (m != null) : (m = m.*.nxt) {
                if ((strcmp(w.*.nm,
        lastnm) == @as(c_int, 0)) and (strcmp(m.*.msg,
        lastmsg) == @as(c_int, 0))) {
                    continue;
                }
                lastnm = w.*.nm;
                lastmsg = m.*.msg;
                _ = printf("            {\n");
                if (alternate != 0) {
                    _ = printf("              \"id\": \"%s\",\n", w.*.nm);
                    cnt += 1;
                } else {
                    _ = printf("              \"id\": \"R%d\",\n", blk: {
                        const ref = &cnt;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    });
                }
                _ = printf("              \"fullDescription\": {\n");
                if (alternate != 0) {
                    _ = printf("                \"text\": \"%s\"\n", m.*.msg);
                } else {
                    _ = printf("                \"text\": \"%s\"\n", w.*.nm);
                }
                _ = printf("              }\n");
                _ =
        printf("            }%s\n", if ((w.*.nxt
        != null) or (m.*.nxt != null)) @as(
        [*c]u8, @constCast(",")) else @as(
        [*c]u8, @constCast("")));
            }
        }
    }
}
pub fn sarif_results() callconv(.c) void {
    var w: [*c]Reports = undefined;
    _ = &w;
    var m: [*c]Report = undefined;
    _ = &m;
    var cnt: c_int = 0;
    _ = &cnt;
    var lastnm: [*c]u8 = @as([*c]u8, @constCast(""));
    _ = &lastnm;
    var lastmsg: [*c]u8 = @as([*c]u8, @constCast(""));
    _ = &lastmsg;
    if (alternate != 0) {
        cnt -= 1;
    }
    {
        w = reports;
        while (w != null) : (w = w.*.nxt) {
            m = w.*.r;
            while (m != null) : (m = m.*.nxt) {
                if (alternate != 0) {
                    if ((strcmp(w.*.nm,
        lastnm) != @as(c_int, 0)) or (strcmp(m.*.msg,
        lastmsg) != @as(c_int, 0))) {
                        cnt += 1;
                    }
                    lastnm = w.*.nm;
                    lastmsg = m.*.msg;
                }
                _ = printf("        {\n");
                if (alternate != 0) {
                    _ = printf("          \"ruleId\": \"%s\",\n", w.*.nm);
                } else {
                    _ = printf("          \"ruleId\": \"R%d\",\n", cnt);
                }
                _ = printf("          \"ruleIndex\": %d,\n", cnt);
                _ = printf("          \"level\": \"warning\",\n");
                _ = printf("          \"message\": {\n");
                if (alternate != 0) {
                    _ = printf("            \"text\": \"%s\"\n", m.*.msg);
                } else {
                    _ = printf("            \"text\": \"%s\"\n", w.*.nm);
                }
                _ = printf("          },\n");
                _ = printf("          \"locations\": [\n");
                _ = printf("            {\n");
                _ = printf("              \"physicalLocation\": {\n");
                _ = printf("                \"artifactLocation\": {\n");
                _ = printf("                  \"uri\": \"%s\"\n", m.*.fnm);
                if (BaseId != null) {
                    _ = printf("                  \"uriBaseId\": \"%s\",\n", BaseId);
                }
                _ = printf("                },\n");
                _ = printf("                \"region\": {\n");
                _ = printf("                  \"startLine\": %d", m.*.lnr);
                if (strncmp(m.*.msg, "lines ", 6) == @as(c_int, 0)) {
                    var n: c_int = undefined;
                    _ = &n;
                    var x: c_int = undefined;
                    _ = &x;
                    var y: c_int = undefined;
                    _ = &y;
                    n = sscanf(m.*.msg, "lines %d..%d", &x, &y);
                    if (((n == @as(c_int, 2)) and (x == m.*.lnr)) and (y > x)) {
                        _ = printf(",\n                  \"endLine\": %d\n", y);
                    } else {
                        _ = printf("\n");
                    }
                } else {
                    _ = printf("\n");
                }
                _ = printf("                }\n");
                _ = printf("              }\n");
                _ = printf("            }\n");
                _ = printf("          ]\n");
                _ =
        printf("        }%s\n", if ((w.*.nxt
        != null) or (m.*.nxt != null)) @as(
        [*c]u8, @constCast(",")) else @as(
        [*c]u8, @constCast("")));
                if (!(alternate != 0)) {
                    cnt += 1;
                }
            }
        }
    }
}
pub export fn reformat(mode: c_int) void {
    _ = &mode;
    var r: [*c]Reports = undefined;
    _ = &r;
    var t: [*c]Report = undefined;
    _ = &t;
    if (mode == @as(c_int, 0)) {
        _ = printf("<testsuites>\n");
        {
            r = reports;
            while (r != null) : (r = r.*.nxt) {
                _ = printf("<testsuite name=\"%s\">\n", r.*.nm);
                _ = printf(" <properties>\n");
                _ = printf("  <property name=\"cobra\" value=\"warning\">\n");
                _ = printf(" </properties>\n");
                {
                    t = r.*.r;
                    while (t != null) : (t = t.*.nxt) {
                        _ = printf(" <testcase name=\"match\">\n");
                        _ = printf(" <failure message=\"%s\">\n", t.*.msg);
                        _ = printf(" file=%s line=%d\n", t.*.fnm, t.*.lnr);
                        _ = printf(" </failure>\n");
                        _ = printf(" </testcase>\n");
                    }
                }
                _ = printf("</testsuite>\n");
            }
        }
        _ = printf("<testsuites>\n");
    } else if (mode == @as(c_int, 1)) {
        _ = printf("{\n");
        _ = printf("  \"version\": \"2.1.0\",\n");
        _ = printf("  \"$schema\": \"http://json.schemastore.org/sarif-2.1.0-rtm.5\",\n");
        _ = printf("  \"runs\": [\n");
        _ = printf("   {\n");
        _ = printf("    \"tool\": {\n");
        _ = printf("      \"driver\": {\n");
        _ = printf("        \"name\": \"Cobra\",\n");
        _ = printf("        \"version\": \"4.8\",\n");
        _ = printf("        \"informationUri\": \"https://github.com/nimble-code/Cobra\",\n");
        _ = printf("        \"rules\": [\n");
        sarif_rules();
        _ = printf("        ]\n");
        _ = printf("      }\n");
        _ = printf("    },\n");
        _ = printf("    \"results\": [\n");
        sarif_results();
        _ = printf("    ]\n");
        _ = printf("   }\n");
        _ = printf("  ]\n");
        _ = printf("}\n");
    } else {
        _ = fprintf(stderr, "mode %d not recognized\n", mode);
    }
}
pub fn emalloc(arg_size: usize, who: c_int) callconv(.c) ?*anyopaque {
    var size = arg_size;
    _ = &size;
    _ = &who;
    var n: ?*anyopaque = undefined;
    _ = &n;
    var p: c_int = undefined;
    _ = &p;
    if ((blk: {
        const tmp = @as(c_int, @bitCast(@as(c_uint, @truncate(size % @sizeOf(usize)))));
        p = tmp;
        break :blk tmp;
    }) > @as(c_int, 0)) {
        size +%= @sizeOf(usize) -% @as(c_ulong, @bitCast(@as(c_long, p)));
    }
    n = malloc(size *% @sizeOf(u8));
    if (!(n != null)) {
        _ =
        fprintf(stderr, "%d: out of memory (%lu bytes - wanted %lu more)\n",
        who, total_used, size);
        exit(1);
    }
    _ = memset(n, 0, size);
    total_used +%= size;
    return n;
}
pub fn new_named_set(arg_s: [*c]const u8) callconv(.c) [*c]Reports {
    var s = arg_s;
    _ = &s;
    var q: [*c]Reports = undefined;
    _ = &q;
    {
        q = reports;
        while (q != null) : (q = q.*.nxt) {
            if (strcmp(q.*.nm, s) == @as(c_int, 0)) {
                _ = fprintf(stderr, "warning: set name %s already exists\n", q.*.nm);
                _ = fprintf(stderr, "         this new copy hides the earlier one\n");
                break;
            }
        }
    }
    q = @ptrCast(@alignCast(emalloc(@sizeOf(Reports), 1)));
    q.*.nm = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 2)));
    _ = strcpy(q.*.nm, s);
    q.*.nxt = reports;
    reports = q;
    return q;
}
pub fn add_report(arg_Type: [*c]const
u8, arg_msg: [*c]const u8, arg_fnm:
[*c]const u8, lnr: c_int) callconv(.c)
void {
    var Type = arg_Type;
    _ = &Type;
    var msg = arg_msg;
    _ = &msg;
    var fnm = arg_fnm;
    _ = &fnm;
    _ = &lnr;
    var x: [*c]Reports = undefined;
    _ = &x;
    var r: [*c]Report = undefined;
    _ = &r;
    {
        x = reports;
        while (x != null) : (x = x.*.nxt) {
            if (strcmp(x.*.nm, Type) == @as(c_int, 0)) {
                break;
            }
        }
    }
    if (!(x != null)) {
        x = new_named_set(Type);
    }
    r = @ptrCast(@alignCast(emalloc(@sizeOf(Report), 3)));
    r.*.fnm = @ptrCast(@alignCast(emalloc(strlen(fnm) +% @as(usize, 1), 4)));
    _ = strcpy(r.*.fnm, fnm);
    r.*.lnr = lnr;
    if (msg != null) {
        r.*.msg = @ptrCast(@alignCast(emalloc(strlen(msg) +% @as(usize, 1), 5)));
        _ = strcpy(r.*.msg, msg);
    }
    r.*.nxt = x.*.r;
    x.*.r = r;
}
pub fn json_import(arg_f: [*c]const u8) callconv(.c) c_int {
var __zibra_v2191_f: @TypeOf(arg_f) = undefined;
var __zibra_v2199_fd: [*c]FILE = undefined;
var __zibra_v2207_q: [*c]u8 = undefined;
var __zibra_v2216_buf: [1024]u8 = undefined;
var __zibra_v2225_fnm: [512]u8 = undefined;
var __zibra_v2234_Type: [512]u8 = undefined;
var __zibra_v2243_Msg: [512]u8 = undefined;
var __zibra_v2250_a: c_int = undefined;
var __zibra_v2257_b: c_int = undefined;
var __zibra_v2264_c: c_int = undefined;
var __zibra_v2271_lnr: c_int = undefined;
var __zibra_v2281_ntp: c_int = undefined;
var __zibra_v2288_nln: c_int = undefined;
var __zibra_v2295_nfl: c_int = undefined;
var __zibra_v2302_ncb: c_int = undefined;
var __zibra_v2309_phase: c_int = undefined;
var __zibra_v3052_r: [*c]u8 = undefined;
var __zibra_v2851_r: [*c]u8 = undefined;
var __zibra_v2470_r: [*c]u8 = undefined;
var __zibra_pc: usize = 114;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v2281_ntp;
},
2 => {
_ = fprintf(stderr, "warning: no useable records found (file, line, or cobra fields missing)\n");
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc = 79; continue :__zibra_machine;

},
4 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                const tmp = fopen(__zibra_v2191_f, "r");
                __zibra_v2199_fd = tmp;
                break :blk tmp;
            }))) != @as(?*anyopaque, null)) 3 else 1; continue :__zibra_machine;
},
5 => {
_ = fprintf(stderr, "warning: not all records have type, file and line fields\n");
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc =
if ((__zibra_v2295_nfl != __zibra_v2288_nln)
or (__zibra_v2281_ntp != __zibra_v2295_nfl))
5 else 4; continue :__zibra_machine;
},
7 => {
__zibra_pc =
if (((__zibra_v2281_ntp == @as(c_int,
0)) or (__zibra_v2295_nfl == @as(c_int,
0))) or (__zibra_v2288_nln == @as(c_int,
0))) 2 else 6; continue :__zibra_machine;
},
8 => {
__zibra_v2309_phase = 1;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if ((__zibra_v2309_phase == @as(c_int,
0)) and (__zibra_v2302_ncb == @as(c_int,
0))) 8 else 1; continue :__zibra_machine;
},
10 => {
_ = fclose(__zibra_v2199_fd);
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
add_report(@ptrCast(@alignCast(&__zibra_v2234_Type)),
@ptrCast(@alignCast(&__zibra_v2243_Msg)),
@ptrCast(@alignCast(&__zibra_v2225_fnm)),
__zibra_v2271_lnr);
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc =
if ((((__zibra_v2309_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v2234_Type)))
> @as(usize, 0))) and (strlen(@ptrCast(@alignCast(&__zibra_v2225_fnm)))
> @as(usize, 0))) and (__zibra_v2271_lnr
>= @as(c_int, 0))) 11 else 10; continue
:__zibra_machine;
},
13 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(fgets(@ptrCast(@alignCast(&__zibra_v2216_buf)),
@bitCast(@as(c_uint, @truncate(@sizeOf(@TypeOf(__zibra_v2216_buf))))),
__zibra_v2199_fd)))) != @as(?*anyopaque,
null)) 76 else 12; continue :__zibra_machine;
},
14 => {
__zibra_v2271_lnr = -@as(c_int, 1);
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v2225_fnm)), "");
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v2302_ncb += 1;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
add_report(@ptrCast(@alignCast(&__zibra_v2234_Type)),
@ptrCast(@alignCast(&__zibra_v2243_Msg)),
@ptrCast(@alignCast(&__zibra_v2225_fnm)),
__zibra_v2271_lnr);
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc =
if (((((__zibra_v2207_q != null)
and (strlen(@ptrCast(@alignCast(&__zibra_v2234_Type)))
> @as(usize, 0))) and (strlen(@ptrCast(@alignCast(&__zibra_v2225_fnm)))
> @as(usize, 0))) and (__zibra_v2271_lnr
>= @as(c_int, 0))) and (sscanf(__zibra_v2207_q,
"\"%d %d %d\"", &__zibra_v2250_a,
&__zibra_v2257_b, &__zibra_v2264_c)
== @as(c_int, 3))) 17 else 13; continue
:__zibra_machine;
},
19 => {
__zibra_v2207_q = strchr(__zibra_v2207_q, '"');
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v2207_q += strlen("\"cobra\"");
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_pc =
if ((__zibra_v2309_phase == @as(c_int,
0)) and (@as(?*anyopaque, @ptrCast(@alignCast(blk:
{
            const tmp = strstr(__zibra_v2207_q, "\"cobra\"");
            __zibra_v2207_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null))) 20 else 13; continue :__zibra_machine;
},
22 => {
__zibra_v2207_q = @ptrCast(@alignCast(&__zibra_v2216_buf));
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
_ = strncpy(@ptrCast(@alignCast(&__zibra_v2243_Msg)),
__zibra_v2207_q + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))), @sizeOf(@TypeOf(__zibra_v2243_Msg))
-% @as(c_ulong, 1));
__zibra_pc = 13; continue :__zibra_machine;
},
24 => {
__zibra_v3052_r.* = '\x00';
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_pc =
if ((@as(c_int, __zibra_v3052_r.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v3052_r.*) != @as(c_int,
'"'))) 26 else 24; continue :__zibra_machine;
},
26 => {
__zibra_v3052_r += 1;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = &__zibra_v3052_r;
__zibra_pc = 25; continue :__zibra_machine;
},
28 => {
__zibra_v3052_r = __zibra_v2207_q + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_pc =
if (@as(c_int, __zibra_v2207_q.*)
== @as(c_int, '"')) 28 else 13; continue
:__zibra_machine;
},
30 => {
__zibra_pc =
if ((@as(c_int, __zibra_v2207_q.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v2207_q.*) != @as(c_int,
'"'))) 31 else 29; continue :__zibra_machine;
},
31 => {
__zibra_v2207_q += 1;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v2207_q += strlen("\"message\"");
__zibra_pc = 30; continue :__zibra_machine;
},
33 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v2216_buf)), "\"message\"");
            __zibra_v2207_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 32 else 22; continue :__zibra_machine;
},
34 => {
__zibra_v2271_lnr = -@as(c_int, 1);
__zibra_pc = 13; continue :__zibra_machine;
},
35 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v2225_fnm)), "");
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
add_report(@ptrCast(@alignCast(&__zibra_v2234_Type)),
@ptrCast(@alignCast(&__zibra_v2243_Msg)),
@ptrCast(@alignCast(&__zibra_v2225_fnm)),
__zibra_v2271_lnr);
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc =
if (((__zibra_v2309_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v2234_Type)))
> @as(usize, 0))) and (__zibra_v2271_lnr
>= @as(c_int, 0))) 36 else 13; continue
:__zibra_machine;
},
38 => {
__zibra_v2295_nfl += 1;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = strncpy(@ptrCast(@alignCast(&__zibra_v2225_fnm)),
__zibra_v2207_q + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))), @sizeOf(@TypeOf(__zibra_v2225_fnm))
-% @as(c_ulong, 1));
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v2851_r.* = '\x00';
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_pc =
if ((@as(c_int, __zibra_v2851_r.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v2851_r.*) != @as(c_int,
'"'))) 42 else 40; continue :__zibra_machine;
},
42 => {
__zibra_v2851_r += 1;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
_ = &__zibra_v2851_r;
__zibra_pc = 41; continue :__zibra_machine;
},
44 => {
__zibra_v2851_r = __zibra_v2207_q + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_pc =
if (@as(c_int, __zibra_v2207_q.*)
== @as(c_int, '"')) 44 else 13; continue
:__zibra_machine;
},
46 => {
__zibra_pc =
if ((@as(c_int, __zibra_v2207_q.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v2207_q.*) != @as(c_int,
'"'))) 47 else 45; continue :__zibra_machine;
},
47 => {
__zibra_v2207_q += 1;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v2207_q += strlen("\"file\"");
__zibra_pc = 46; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v2216_buf)), "\"file\"");
            __zibra_v2207_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 48 else 33; continue :__zibra_machine;
},
50 => {
__zibra_v2271_lnr = -@as(c_int, 1);
__zibra_pc = 13; continue :__zibra_machine;
},
51 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v2225_fnm)), "");
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
add_report(@ptrCast(@alignCast(&__zibra_v2234_Type)),
@ptrCast(@alignCast(&__zibra_v2243_Msg)),
@ptrCast(@alignCast(&__zibra_v2225_fnm)),
__zibra_v2271_lnr);
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_pc =
if (((__zibra_v2309_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v2234_Type)))
> @as(usize, 0))) and (strlen(@ptrCast(@alignCast(&__zibra_v2225_fnm)))
> @as(usize, 0))) 52 else 13; continue
:__zibra_machine;
},
54 => {
__zibra_v2288_nln += 1;
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_v2271_lnr = atoi(__zibra_v2207_q);
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_pc =
if ((if (false) isdigit(__zibra_v2207_q.*)
else @intFromBool((@as(c_uint, @bitCast(@as(c_int,
@as(c_int, __zibra_v2207_q.*))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0) 55 else 13; continue
:__zibra_machine;
},
57 => {
__zibra_pc =
if ((@as(c_int, __zibra_v2207_q.*)
!= @as(c_int, '\x00')) and !((if
(false) isdigit(__zibra_v2207_q.*)
else @intFromBool((@as(c_uint, @bitCast(@as(c_int,
@as(c_int, __zibra_v2207_q.*))))
-% @as(c_uint, '0')) < @as(c_uint,
10))) != 0)) 58 else 56; continue
:__zibra_machine;
},
58 => {
__zibra_v2207_q += 1;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v2207_q += strlen("\"line\"");
__zibra_pc = 57; continue :__zibra_machine;
},
60 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v2216_buf)), "\"line\"");
            __zibra_v2207_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 59 else 49; continue :__zibra_machine;
},
61 => {
__zibra_v2271_lnr = -@as(c_int, 1);
__zibra_pc = 13; continue :__zibra_machine;
},
62 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v2234_Type)), "");
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
add_report(@ptrCast(@alignCast(&__zibra_v2234_Type)),
@ptrCast(@alignCast(&__zibra_v2243_Msg)),
@ptrCast(@alignCast(&__zibra_v2225_fnm)),
__zibra_v2271_lnr);
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_pc =
if (((__zibra_v2309_phase == @as(c_int,
1)) and (strlen(@ptrCast(@alignCast(&__zibra_v2225_fnm)))
> @as(usize, 0))) and (__zibra_v2271_lnr
>= @as(c_int, 0))) 63 else 13; continue
:__zibra_machine;
},
65 => {
__zibra_v2281_ntp += 1;
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
_ = strncpy(@ptrCast(@alignCast(&__zibra_v2234_Type)),
__zibra_v2207_q + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))), @sizeOf(@TypeOf(__zibra_v2234_Type))
-% @as(c_ulong, 1));
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_v2470_r.* = '\x00';
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc =
if ((@as(c_int, __zibra_v2470_r.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v2470_r.*) != @as(c_int,
'"'))) 69 else 67; continue :__zibra_machine;
},
69 => {
__zibra_v2470_r += 1;
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
_ = &__zibra_v2470_r;
__zibra_pc = 68; continue :__zibra_machine;
},
71 => {
__zibra_v2470_r = __zibra_v2207_q + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_pc =
if (@as(c_int, __zibra_v2207_q.*)
== @as(c_int, '"')) 71 else 13; continue
:__zibra_machine;
},
73 => {
__zibra_pc =
if ((@as(c_int, __zibra_v2207_q.*)
!= @as(c_int, '\x00')) and (@as(c_int,
__zibra_v2207_q.*) != @as(c_int,
'"'))) 74 else 72; continue :__zibra_machine;
},
74 => {
__zibra_v2207_q += 1;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v2207_q += strlen("\"type\"");
__zibra_pc = 73; continue :__zibra_machine;
},
76 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(@ptrCast(@alignCast(&__zibra_v2216_buf)), "\"type\"");
            __zibra_v2207_q = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) 75 else 60; continue :__zibra_machine;
},
77 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v2243_Msg)), "");
__zibra_pc = 13; continue :__zibra_machine;
},
78 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v2234_Type)), "");
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
_ = strcpy(@ptrCast(@alignCast(&__zibra_v2225_fnm)), "");
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
return 0;
},
81 => {
_ = fprintf(stderr, "cobra: cannot find file '%s'\n", __zibra_v2191_f);
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = fopen(__zibra_v2191_f, "r");
        __zibra_v2199_fd = tmp;
        break :blk tmp;
    }))) == @as(?*anyopaque, null)) 81 else 79; continue :__zibra_machine;
},
83 => {
_ = &__zibra_v2309_phase;
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_v2309_phase = 0;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
_ = &__zibra_v2302_ncb;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v2302_ncb = 0;
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
_ = &__zibra_v2295_nfl;
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
__zibra_v2295_nfl = 0;
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
_ = &__zibra_v2288_nln;
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_v2288_nln = 0;
__zibra_pc = 89; continue :__zibra_machine;
},
91 => {
_ = &__zibra_v2281_ntp;
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
__zibra_v2281_ntp = 0;
__zibra_pc = 91; continue :__zibra_machine;
},
93 => {
_ = &__zibra_v2271_lnr;
__zibra_pc = 92; continue :__zibra_machine;
},
94 => {
__zibra_v2271_lnr = -@as(c_int, 1);
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
_ = &__zibra_v2264_c;
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
__zibra_v2264_c = undefined;
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
_ = &__zibra_v2257_b;
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_v2257_b = undefined;
__zibra_pc = 97; continue :__zibra_machine;
},
99 => {
_ = &__zibra_v2250_a;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v2250_a = undefined;
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
_ = &__zibra_v2243_Msg;
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_v2243_Msg = undefined;
__zibra_pc = 101; continue :__zibra_machine;
},
103 => {
_ = &__zibra_v2234_Type;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v2234_Type = undefined;
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
_ = &__zibra_v2225_fnm;
__zibra_pc = 104; continue :__zibra_machine;
},
106 => {
__zibra_v2225_fnm = undefined;
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
_ = &__zibra_v2216_buf;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_v2216_buf = undefined;
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
_ = &__zibra_v2207_q;
__zibra_pc = 108; continue :__zibra_machine;
},
110 => {
__zibra_v2207_q = undefined;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
_ = &__zibra_v2199_fd;
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
__zibra_v2199_fd = undefined;
__zibra_pc = 111; continue :__zibra_machine;
},
113 => {
_ = &__zibra_v2191_f;
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
__zibra_v2191_f = arg_f;
__zibra_pc = 113; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn usage() callconv(.c) void {
    _ = fprintf(stderr, "usage: json_convert [options] -f filename.json\n");
    _ = fprintf(stderr, "  -V -- print version number and exit\n");
    _ = fprintf(stderr, "  -v -- prints the nr of valid records read on standard output\n");
    _ = fprintf(stderr, "  -a -- use an alternate output format for SARIF\n");
    _ = fprintf(stderr, "  -junit -- produce output in JUNIT format (default)\n");
    _ = fprintf(stderr, "  -sarif -- produce output in SARIF format\n");
    _ = fprintf(stderr, "  -base=pathname -- add a uriBaseId " ++
    "field set to pathname (SARIF format)\n");
    _ = fprintf(stderr, "   pathname must contain at least one / and no \" characters\n");
    _ = fprintf(stderr, "  -f filename -- read JSON input from filename\n");
    exit(1);
}
pub export fn main(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    var ntp: c_int = 0;
    _ = &ntp;
    var mode: c_int = 0;
    _ = &mode;
    var verbose: c_int = 0;
    _ = &verbose;
    while ((argc > @as(c_int, 1))
    and (@as(c_int, argv[@as(c_int, 1)]
    [@as(c_int, 0)]) == @as(c_int, '-')))
    {
        blk: {
            switch (@as(c_int, argv[@as(c_int, 1)][@as(c_int, 1)])) {
                @as(c_int, 'a') => {
                    alternate = @as(c_int, 1) - alternate;
                    break :blk;
                },
                @as(c_int, 's') => {
                    if (strcmp(argv[@as(c_int, 1)], "-sarif") == @as(c_int, 0)) {
                        mode = 1;
                    } else {
                        usage();
                    }
                    break :blk;
                },
                @as(c_int, 'b') => {
                    if ((((strncmp(argv
        [@as(c_int, 1)], "-base=", 6) ==
        @as(c_int, 0)) and (strlen(argv[@as(c_int,
        1)]) > @as(usize, 6))) and (@as(?*anyopaque,
        @ptrCast(@alignCast(strchr(argv[@as(c_int,
        1)], '/')))) != @as(?*anyopaque,
        null))) and (@as(?*anyopaque, @ptrCast(@alignCast(strchr(argv
        [@as(c_int, 1)], '"')))) == @as(?*anyopaque,
        null))) {
                        BaseId = &argv[@as(c_int, 1)][@as(c_int, 6)];
                    } else {
                        usage();
                    }
                    break :blk;
                },
                @as(c_int, 'j') => {
                    if (strcmp(argv[@as(c_int, 1)], "-junit") == @as(c_int, 0)) {
                        mode = 0;
                    } else {
                        usage();
                    }
                    break :blk;
                },
                @as(c_int, 'f') => {
                    argc -= 1;
                    argv += 1;
                    ntp = json_import(argv[@as(c_int, 1)]);
                    break :blk;
                },
                @as(c_int, 'v') => {
                    verbose += 1;
                    break :blk;
                },
                @as(c_int, 'V') => {
                    _ =
        printf("%s %s\n", argv[@as(c_int,
        0)], @as([*c]u8, @constCast("Version 1.4 - 23 December 2022")));
                    exit(0);
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
        argc -= 1;
        argv += 1;
    }
    if (ntp > @as(c_int, 0)) {
        if (verbose != 0) {
            _ = fprintf(stderr, "%d records\n", ntp);
        }
        reformat(mode);
    } else {
        usage();
    }
    return 0;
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
