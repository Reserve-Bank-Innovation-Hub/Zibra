// Generated translation, modified by Zibra on 2026-11-02.
// Sources: runtime/windows/reference/regex/regexec.c and pinned Zig target headers.
// Official translate-c plus checked control-flow/ABI repairs; see PROVENANCE.md and LICENSES/.
const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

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
pub const wint_t = c_uint;
pub const struct__IO_FILE = extern struct {
    __x: u8,
    pub const fwide = __root.fwide;
    pub const fwprintf = __root.fwprintf;
    pub const vfwprintf = __root.vfwprintf;
    pub const fwscanf = __root.fwscanf;
    pub const vfwscanf = __root.vfwscanf;
    pub const fgetwc = __root.fgetwc;
    pub const getwc = __root.getwc;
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
pub const struct___mbstate_t = extern struct {
    __opaque1: c_uint,
    __opaque2: c_uint,
    pub const mbsinit = __root.mbsinit;
};
pub const mbstate_t = struct___mbstate_t;
pub extern fn wcscpy(noalias [*c]wchar_t, noalias [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcsncpy(noalias [*c]wchar_t, noalias [*c]const wchar_t, usize) [*c]wchar_t;
pub extern fn wcscat(noalias [*c]wchar_t, noalias [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcsncat(noalias [*c]wchar_t, noalias [*c]const wchar_t, usize) [*c]wchar_t;
pub extern fn wcscmp([*c]const wchar_t, [*c]const wchar_t) c_int;
pub extern fn wcsncmp([*c]const wchar_t, [*c]const wchar_t, usize) c_int;
pub extern fn wcscoll([*c]const wchar_t, [*c]const wchar_t) c_int;
pub extern fn wcsxfrm(noalias [*c]wchar_t, noalias [*c]const wchar_t, usize) usize;
pub extern fn wcschr([*c]const wchar_t, wchar_t) [*c]wchar_t;
pub extern fn wcsrchr([*c]const wchar_t, wchar_t) [*c]wchar_t;
pub extern fn wcscspn([*c]const wchar_t, [*c]const wchar_t) usize;
pub extern fn wcsspn([*c]const wchar_t, [*c]const wchar_t) usize;
pub extern fn wcspbrk([*c]const wchar_t, [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcstok(noalias [*c]wchar_t, noalias [*c]const wchar_t, noalias [*c][*c]wchar_t) [*c]wchar_t;
pub extern fn wcslen([*c]const wchar_t) usize;
pub extern fn wcsstr(noalias [*c]const wchar_t, noalias [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcswcs([*c]const wchar_t, [*c]const wchar_t) [*c]wchar_t;
pub extern fn wmemchr([*c]const wchar_t, wchar_t, usize) [*c]wchar_t;
pub extern fn wmemcmp([*c]const wchar_t, [*c]const wchar_t, usize) c_int;
pub extern fn wmemcpy(noalias [*c]wchar_t, noalias [*c]const wchar_t, usize) [*c]wchar_t;
pub extern fn wmemmove([*c]wchar_t, [*c]const wchar_t, usize) [*c]wchar_t;
pub extern fn wmemset([*c]wchar_t, wchar_t, usize) [*c]wchar_t;
pub extern fn btowc(c_int) wint_t;
pub extern fn wctob(wint_t) c_int;
pub extern fn mbsinit([*c]const mbstate_t) c_int;
pub extern fn mbrtowc(noalias [*c]wchar_t, noalias [*c]const u8, usize, noalias [*c]mbstate_t) usize;
pub extern fn wcrtomb(noalias [*c]u8, wchar_t, noalias [*c]mbstate_t) usize;
pub extern fn mbrlen(noalias [*c]const u8, usize, noalias [*c]mbstate_t) usize;
pub extern fn mbsrtowcs(noalias [*c]wchar_t, noalias [*c][*c]const u8, usize, noalias [*c]mbstate_t) usize;
pub extern fn wcsrtombs(noalias [*c]u8, noalias [*c][*c]const wchar_t, usize, noalias [*c]mbstate_t) usize;
pub extern fn wcstof(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t) f32;
pub extern fn wcstod(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t) f64;
pub extern fn wcstold(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t) c_longdouble;
pub extern fn wcstol(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t, c_int) c_long;
pub extern fn wcstoul(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t, c_int) c_ulong;
pub extern fn wcstoll(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t, c_int) c_longlong;
pub extern fn wcstoull(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t, c_int) c_ulonglong;
pub extern fn fwide([*c]FILE, c_int) c_int;
pub extern fn wprintf(noalias [*c]const wchar_t, ...) c_int;
pub extern fn fwprintf(noalias [*c]FILE, noalias [*c]const wchar_t, ...) c_int;
pub extern fn swprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, ...) c_int;
pub extern fn vwprintf(noalias [*c]const wchar_t, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfwprintf(noalias [*c]FILE, noalias [*c]const wchar_t, [*c]struct___va_list_tag_1) c_int;
pub extern fn vswprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, [*c]struct___va_list_tag_1) c_int;
pub extern fn wscanf(noalias [*c]const wchar_t, ...) c_int;
pub extern fn fwscanf(noalias [*c]FILE, noalias [*c]const wchar_t, ...) c_int;
pub extern fn swscanf(noalias [*c]const wchar_t, noalias [*c]const wchar_t, ...) c_int;
pub extern fn vwscanf(noalias [*c]const wchar_t, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfwscanf(noalias [*c]FILE, noalias [*c]const wchar_t, [*c]struct___va_list_tag_1) c_int;
pub extern fn vswscanf(noalias [*c]const wchar_t, noalias [*c]const wchar_t, [*c]struct___va_list_tag_1) c_int;
pub extern fn fgetwc([*c]FILE) wint_t;
pub extern fn getwc([*c]FILE) wint_t;
pub extern fn getwchar() wint_t;
pub extern fn fputwc(wchar_t, [*c]FILE) wint_t;
pub extern fn putwc(wchar_t, [*c]FILE) wint_t;
pub extern fn putwchar(wchar_t) wint_t;
pub extern fn fgetws(noalias [*c]wchar_t, c_int, noalias [*c]FILE) [*c]wchar_t;
pub extern fn fputws(noalias [*c]const wchar_t, noalias [*c]FILE) c_int;
pub extern fn ungetwc(wint_t, [*c]FILE) wint_t;
pub const struct_tm = opaque {};
pub extern fn wcsftime(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, noalias ?*const struct_tm) usize;
pub const wctype_t = c_ulong;
pub const wctrans_t = [*c]const c_int;
pub extern fn iswalnum(wint_t) c_int;
pub extern fn iswalpha(wint_t) c_int;
pub extern fn iswblank(wint_t) c_int;
pub extern fn iswcntrl(wint_t) c_int;
pub extern fn iswdigit(wint_t) c_int;
pub extern fn iswgraph(wint_t) c_int;
pub extern fn iswlower(wint_t) c_int;
pub extern fn iswprint(wint_t) c_int;
pub extern fn iswpunct(wint_t) c_int;
pub extern fn iswspace(wint_t) c_int;
pub extern fn iswupper(wint_t) c_int;
pub extern fn iswxdigit(wint_t) c_int;
pub extern fn iswctype(wint_t, wctype_t) c_int;
pub extern fn towctrans(wint_t, wctrans_t) wint_t;
pub extern fn towlower(wint_t) wint_t;
pub extern fn towupper(wint_t) wint_t;
pub extern fn wctrans([*c]const u8) wctrans_t;
pub extern fn wctype([*c]const u8) wctype_t;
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
pub const ptrdiff_t = c_long;
pub const regoff_t = ptrdiff_t;
pub const struct_re_pattern_buffer = extern struct {
    re_nsub: usize,
    __opaque: ?*anyopaque,
    __padding: [4]?*anyopaque,
    __nsub2: usize,
    __padding2: u8,
    pub const regcomp = __root.regcomp;
    pub const regfree = __root.regfree;
    pub const regexec = __root.regexec;
};
pub const regex_t = struct_re_pattern_buffer;
pub const regmatch_t = extern struct {
    rm_so: regoff_t,
    rm_eo: regoff_t,
};
pub extern fn regcomp(noalias [*c]regex_t, noalias [*c]const u8, c_int) c_int;
pub extern fn regfree([*c]regex_t) void;
pub extern fn regerror(c_int, noalias [*c]const regex_t, noalias [*c]u8, usize) usize;
pub const reg_errcode_t = c_int;
pub const tre_char_t = wchar_t;
pub const tre_cint_t = wint_t;
pub const tre_ctype_t = wctype_t;
pub const tre_tnfa_transition_t = struct_tnfa_transition;
const union_unnamed_2 = extern union {
    class: tre_ctype_t,
    backref: c_int,
};
pub const struct_tnfa_transition = extern struct {
    code_min: tre_cint_t,
    code_max: tre_cint_t,
    state: [*c]tre_tnfa_transition_t,
    state_id: c_int,
    tags: [*c]c_int,
    assertions: c_int,
    u: union_unnamed_2,
    neg_classes: [*c]tre_ctype_t,
};
pub const TRE_TAG_MINIMIZE: c_int = 0;
pub const TRE_TAG_MAXIMIZE: c_int = 1;
pub const tre_tag_direction_t = c_uint;
pub const struct_tre_submatch_data = extern struct {
    so_tag: c_int,
    eo_tag: c_int,
    parents: [*c]c_int,
};
pub const tre_submatch_data_t = struct_tre_submatch_data;
pub const struct_tnfa = extern struct {
    transitions: [*c]tre_tnfa_transition_t,
    num_transitions: c_uint,
    initial: [*c]tre_tnfa_transition_t,
    final: [*c]tre_tnfa_transition_t,
    submatch_data: [*c]tre_submatch_data_t,
    firstpos_chars: [*c]u8,
    first_char: c_int,
    num_submatches: c_uint,
    tag_directions: [*c]tre_tag_direction_t,
    minimal_tags: [*c]c_int,
    num_tags: c_int,
    num_minimals: c_int,
    end_tag: c_int,
    num_states: c_int,
    cflags: c_int,
    have_backrefs: c_int,
    have_approx: c_int,
    pub const tre_tnfa_run_parallel = __root.tre_tnfa_run_parallel;
    pub const tre_tnfa_run_backtrack = __root.tre_tnfa_run_backtrack;
    pub const parallel = __root.tre_tnfa_run_parallel;
    pub const backtrack = __root.tre_tnfa_run_backtrack;
};
pub const tre_tnfa_t = struct_tnfa;
pub const struct_tre_list = extern struct {
    data: ?*anyopaque,
    next: [*c]struct_tre_list,
};
pub const tre_list_t = struct_tre_list;
pub const struct_tre_mem_struct = extern struct {
    blocks: [*c]tre_list_t,
    current: [*c]tre_list_t,
    ptr: [*c]u8,
    n: usize,
    failed: c_int,
    provided: [*c]?*anyopaque,
    pub const __tre_mem_alloc_impl = __root.__tre_mem_alloc_impl;
    pub const __tre_mem_destroy = __root.__tre_mem_destroy;
    pub const impl = __root.__tre_mem_alloc_impl;
    pub const destroy = __root.__tre_mem_destroy;
};
pub const tre_mem_t = [*c]struct_tre_mem_struct;
pub extern fn __tre_mem_new_impl(provided: c_int, provided_block: ?*anyopaque) tre_mem_t;
pub extern fn __tre_mem_alloc_impl(mem: tre_mem_t, provided: c_int, provided_block: ?*anyopaque, zero: c_int, size: usize) ?*anyopaque;
pub extern fn __tre_mem_destroy(mem: tre_mem_t) void;
pub extern fn __assert_fail([*c]const u8, [*c]const u8, c_int, [*c]const u8) noreturn;
pub fn tre_tag_order(arg_num_tags: c_int, arg_tag_directions: [*c]tre_tag_direction_t, arg_t1: [*c]regoff_t, arg_t2: [*c]regoff_t) callconv(.c) c_int {
    var num_tags = arg_num_tags;
    _ = &num_tags;
    var tag_directions = arg_tag_directions;
    _ = &tag_directions;
    var t1 = arg_t1;
    _ = &t1;
    var t2 = arg_t2;
    _ = &t2;
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (i < num_tags) : (i += 1) {
            if (tag_directions[@bitCast(@as(isize, @intCast(i)))] == @as(tre_tag_direction_t, TRE_TAG_MINIMIZE)) {
                if (t1[@bitCast(@as(isize, @intCast(i)))] < t2[@bitCast(@as(isize, @intCast(i)))]) return 1;
                if (t1[@bitCast(@as(isize, @intCast(i)))] > t2[@bitCast(@as(isize, @intCast(i)))]) return 0;
            } else {
                if (t1[@bitCast(@as(isize, @intCast(i)))] > t2[@bitCast(@as(isize, @intCast(i)))]) return 1;
                if (t1[@bitCast(@as(isize, @intCast(i)))] < t2[@bitCast(@as(isize, @intCast(i)))]) return 0;
            }
        }
    }
    return 0;
}
pub fn tre_neg_char_classes_match(arg_classes: [*c]tre_ctype_t, arg_wc: tre_cint_t, arg_icase: c_int) callconv(.c) c_int {
    var classes = arg_classes;
    _ = &classes;
    var wc = arg_wc;
    _ = &wc;
    var icase = arg_icase;
    _ = &icase;
    while (classes.* != @as(tre_ctype_t, @bitCast(@as(c_long, @as(c_int, 0))))) if ((!(icase != 0) and (iswctype(wc, classes.*) != 0)) or ((icase != 0) and ((iswctype(towupper(wc), classes.*) != 0) or (iswctype(towlower(wc), classes.*) != 0)))) return 1 else {
        classes += 1;
    };
    return 0;
}
pub const tre_tnfa_reach_t = extern struct {
    state: [*c]tre_tnfa_transition_t,
    tags: [*c]regoff_t,
};
pub const tre_reach_pos_t = extern struct {
    pos: regoff_t,
    tags: [*c][*c]regoff_t,
};
pub fn tre_tnfa_run_parallel(arg_tnfa_1: [*c]const tre_tnfa_t, arg_string: ?*const anyopaque, arg_match_tags: [*c]regoff_t, arg_eflags: c_int, arg_match_end_ofs: [*c]regoff_t) callconv(.c) reg_errcode_t {
var __zibra_v1493_tnfa_1: @TypeOf(arg_tnfa_1) = undefined;
var __zibra_v1499_string: @TypeOf(arg_string) = undefined;
var __zibra_v1505_match_tags: @TypeOf(arg_match_tags) = undefined;
var __zibra_v1511_eflags: @TypeOf(arg_eflags) = undefined;
var __zibra_v1517_match_end_ofs: @TypeOf(arg_match_end_ofs) = undefined;
var __zibra_v1524_prev_c: tre_char_t = undefined;
var __zibra_v1531_next_c: tre_char_t = undefined;
var __zibra_v1539_str_byte: [*c]const u8 = undefined;
var __zibra_v1548_pos: regoff_t = undefined;
var __zibra_v1558_pos_add_next: regoff_t = undefined;
var __zibra_v1565_reg_notbol: c_int = undefined;
var __zibra_v1576_reg_noteol: c_int = undefined;
var __zibra_v1587_reg_newline: c_int = undefined;
var __zibra_v1600_ret: reg_errcode_t = undefined;
var __zibra_v1608_buf: [*c]u8 = undefined;
var __zibra_v1616_trans_i: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v1624_reach: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v1632_reach_next: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v1640_reach_i: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v1648_reach_next_i: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v1656_reach_pos: [*c]tre_reach_pos_t = undefined;
var __zibra_v1664_tag_i: [*c]c_int = undefined;
var __zibra_v1671_num_tags: c_int = undefined;
var __zibra_v1678_i: c_int = undefined;
var __zibra_v1685_match_eo: regoff_t = undefined;
var __zibra_v1695_new_match: c_int = undefined;
var __zibra_v1703_tmp_tags: [*c]regoff_t = undefined;
var __zibra_v1711_tmp_iptr: [*c]regoff_t = undefined;
var __zibra_v3001_skip: c_int = undefined;
var __zibra_v3027_end: c_int = undefined;
var __zibra_v3042_start: c_int = undefined;
var __zibra_v1734_tbytes: usize = undefined;
var __zibra_v1741_rbytes: usize = undefined;
var __zibra_v1748_pbytes: usize = undefined;
var __zibra_v1755_xbytes: usize = undefined;
var __zibra_v1762_total_bytes: usize = undefined;
var __zibra_v1770_tmp_buf: [*c]u8 = undefined;
var __zibra_pc: usize = 245;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v1600_ret;
},
2 => {
free(@ptrCast(@alignCast(__zibra_v1608_buf)));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v1600_ret = if (__zibra_v1685_match_eo >= @as(regoff_t, 0)) @as(c_int, 0) else @as(c_int, 1);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v1517_match_end_ofs.* = __zibra_v1685_match_eo;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (true) 125 else 4; continue :__zibra_machine;
},
6 => {
__zibra_v1648_reach_next_i.*.state = null;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = if (__zibra_v1640_reach_i.*.state != null) 50 else 6; continue :__zibra_machine;
},
8 => {
__zibra_v1640_reach_i += 1;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (__zibra_v1616_trans_i.*.state != null) 49 else 8; continue :__zibra_machine;
},
10 => {
__zibra_v1616_trans_i += 1;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v1648_reach_next_i += 1;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (__zibra_v1678_i < __zibra_v1671_num_tags) 14 else 11; continue :__zibra_machine;
},
13 => {
__zibra_v1678_i += 1;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v1505_match_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))] = __zibra_v1648_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))];
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v1678_i = 0;
__zibra_pc = 12; continue :__zibra_machine;
},
16 => {
__zibra_v1695_new_match = 1;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v1685_match_eo = __zibra_v1548_pos;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if ((__zibra_v1648_reach_next_i.*.state == __zibra_v1493_tnfa_1.*.final) and ((__zibra_v1685_match_eo == @as(regoff_t, -@as(c_int, 1))) or ((__zibra_v1671_num_tags > @as(c_int, 0)) and (__zibra_v1648_reach_next_i.*.tags[@as(c_int, 0)] <= __zibra_v1505_match_tags[@as(c_int, 0)])))) 17 else 11; continue :__zibra_machine;
},
19 => {
__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].tags = &__zibra_v1648_reach_next_i.*.tags;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].pos = __zibra_v1548_pos;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v1703_tmp_tags = __zibra_v1711_tmp_iptr;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v1648_reach_next_i.*.tags = __zibra_v1703_tmp_tags;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v1711_tmp_iptr = __zibra_v1648_reach_next_i.*.tags;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_v1648_reach_next_i.*.state = __zibra_v1616_trans_i.*.state;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v1703_tmp_tags = __zibra_v1711_tmp_iptr;
__zibra_pc = 10; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (__zibra_v1678_i < __zibra_v1671_num_tags) 28 else 25; continue :__zibra_machine;
},
27 => {
__zibra_v1678_i += 1;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_v1505_match_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))] = __zibra_v1703_tmp_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))];
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v1678_i = 0;
__zibra_pc = 26; continue :__zibra_machine;
},
30 => {
__zibra_v1695_new_match = 1;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_v1685_match_eo = __zibra_v1548_pos;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc = if (__zibra_v1616_trans_i.*.state == __zibra_v1493_tnfa_1.*.final) 31 else 25; continue :__zibra_machine;
},
33 => {
__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].tags.* = __zibra_v1703_tmp_tags;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v1711_tmp_iptr = __zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].tags.*;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (tre_tag_order(__zibra_v1671_num_tags, __zibra_v1493_tnfa_1.*.tag_directions, __zibra_v1703_tmp_tags, __zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].tags.*) != 0) 34 else 10; continue :__zibra_machine;
},
36 => {
_ = @as(c_int, 0);
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc = if (__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].pos < __zibra_v1548_pos) 24 else 36; continue :__zibra_machine;
},
38 => {
__zibra_pc = if (__zibra_v1664_tag_i.* >= @as(c_int, 0)) 41 else 37; continue :__zibra_machine;
},
39 => {
__zibra_v1664_tag_i += 1;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v1703_tmp_tags[@bitCast(@as(isize, @intCast(__zibra_v1664_tag_i.*)))] = __zibra_v1548_pos;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_pc = if (__zibra_v1664_tag_i.* < __zibra_v1671_num_tags) 40 else 39; continue :__zibra_machine;
},
42 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1664_tag_i))) != @as(?*anyopaque, null)) 38 else 37; continue :__zibra_machine;
},
43 => {
__zibra_v1664_tag_i = __zibra_v1616_trans_i.*.tags;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_pc = if (__zibra_v1678_i < __zibra_v1671_num_tags) 46 else 43; continue :__zibra_machine;
},
45 => {
__zibra_v1678_i += 1;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v1703_tmp_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))] = __zibra_v1640_reach_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))];
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
__zibra_v1678_i = 0;
__zibra_pc = 44; continue :__zibra_machine;
},
48 => {
__zibra_pc = if ((__zibra_v1616_trans_i.*.assertions != 0) and ((((((((((__zibra_v1616_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v1548_pos > @as(regoff_t, 0)) or (__zibra_v1565_reg_notbol != 0))) and ((__zibra_v1524_prev_c != @as(c_int, '\u{a}')) or !(__zibra_v1587_reg_newline != 0))) or ((((__zibra_v1616_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((__zibra_v1531_next_c != @as(c_int, '\u{0}')) or (__zibra_v1576_reg_noteol != 0))) and ((__zibra_v1531_next_c != @as(c_int, '\u{a}')) or !(__zibra_v1587_reg_newline != 0)))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) or !((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0))))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) or ((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0))))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v1548_pos != @as(regoff_t, 0)) and (__zibra_v1531_next_c != @as(c_int, '\u{0}'))) and (@intFromBool((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) == @intFromBool((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0)))))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v1548_pos == @as(regoff_t, 0)) or (__zibra_v1531_next_c == @as(c_int, '\u{0}'))) or (@intFromBool((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) != @intFromBool((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0)))))) or ((((((__zibra_v1616_trans_i.*.assertions & @as(c_int, 4)) != 0) and !((__zibra_v1493_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(@bitCast(@as(c_int, __zibra_v1524_prev_c)), __zibra_v1616_trans_i.*.u.class) != 0)) or (((((__zibra_v1616_trans_i.*.assertions & @as(c_int, 4)) != 0) and ((__zibra_v1493_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(towlower(@bitCast(@as(c_int, __zibra_v1524_prev_c))), __zibra_v1616_trans_i.*.u.class) != 0)) and !(iswctype(towupper(@bitCast(@as(c_int, __zibra_v1524_prev_c))), __zibra_v1616_trans_i.*.u.class) != 0))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 8)) != 0) and (tre_neg_char_classes_match(__zibra_v1616_trans_i.*.neg_classes, @bitCast(@as(c_int, __zibra_v1524_prev_c)), __zibra_v1493_tnfa_1.*.cflags & @as(c_int, 2)) != 0))))) 10 else 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if ((__zibra_v1616_trans_i.*.code_min <= @as(tre_cint_t, @bitCast(@as(c_int, __zibra_v1524_prev_c)))) and (__zibra_v1616_trans_i.*.code_max >= @as(tre_cint_t, @bitCast(@as(c_int, __zibra_v1524_prev_c))))) 48 else 10; continue :__zibra_machine;
},
50 => {
__zibra_v1616_trans_i = __zibra_v1640_reach_i.*.state;
__zibra_pc = 9; continue :__zibra_machine;
},
51 => {
__zibra_v1640_reach_i = __zibra_v1624_reach;
__zibra_pc = 7; continue :__zibra_machine;
},
52 => {
__zibra_v1648_reach_next_i = __zibra_v1632_reach_next;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v1632_reach_next = __zibra_v1640_reach_i;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_v1624_reach = __zibra_v1632_reach_next;
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_v1640_reach_i = __zibra_v1624_reach;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v1648_reach_next_i.*.state = null;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_pc = if (__zibra_v1640_reach_i.*.state != null) 77 else 56; continue :__zibra_machine;
},
58 => {
__zibra_v1640_reach_i += 1;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v1648_reach_next_i += 1;
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v1640_reach_i.*.tags = __zibra_v1711_tmp_iptr;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v1648_reach_next_i.*.tags = __zibra_v1640_reach_i.*.tags;
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_v1711_tmp_iptr = __zibra_v1648_reach_next_i.*.tags;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v1648_reach_next_i.*.state = __zibra_v1640_reach_i.*.state;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_pc = if (!(__zibra_v3001_skip != 0)) 63 else 58; continue :__zibra_machine;
},
65 => {
__zibra_pc = if (__zibra_v1493_tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))] >= @as(c_int, 0)) 74 else 64; continue :__zibra_machine;
},
66 => {
__zibra_v1678_i += 2;
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_v3001_skip = 1;
__zibra_pc = 64; continue :__zibra_machine;
},
68 => {
__zibra_v3001_skip = 1;
__zibra_pc = 64; continue :__zibra_machine;
},
69 => {
__zibra_pc = if ((__zibra_v1640_reach_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v3042_start)))] == __zibra_v1505_match_tags[@bitCast(@as(isize, @intCast(__zibra_v3042_start)))]) and (__zibra_v1640_reach_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v3027_end)))] < __zibra_v1505_match_tags[@bitCast(@as(isize, @intCast(__zibra_v3027_end)))])) 68 else 66; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (__zibra_v3027_end >= __zibra_v1671_num_tags) 67 else 69; continue :__zibra_machine;
},
71 => {
_ = &__zibra_v3042_start;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v3042_start = __zibra_v1493_tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i + @as(c_int, 1))))];
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
_ = &__zibra_v3027_end;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v3027_end = __zibra_v1493_tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))];
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v1678_i = 0;
__zibra_pc = 65; continue :__zibra_machine;
},
76 => {
_ = &__zibra_v3001_skip;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v3001_skip = 0;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v1640_reach_i = __zibra_v1624_reach;
__zibra_pc = 57; continue :__zibra_machine;
},
79 => {
__zibra_v1648_reach_next_i = __zibra_v1632_reach_next;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_v1695_new_match = 0;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_pc = if ((__zibra_v1493_tnfa_1.*.num_minimals != 0) and (__zibra_v1695_new_match != 0)) 80 else 52; continue :__zibra_machine;
},
82 => {
__zibra_v1632_reach_next = __zibra_v1640_reach_i;
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v1624_reach = __zibra_v1632_reach_next;
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_v1640_reach_i = __zibra_v1624_reach;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_pc = if (true) 94 else 84; continue :__zibra_machine;
},
86 => {
__zibra_pc = if (!false) 84 else 85; continue :__zibra_machine;
},
87 => {
__zibra_v1539_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v1558_pos_add_next))));
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
__zibra_pc = 2; continue :__zibra_machine;

},
89 => {
__zibra_v1600_ret = 1;
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_v1558_pos_add_next += 1;
__zibra_pc = 87; continue :__zibra_machine;
},
91 => {
__zibra_pc = if (__zibra_v1558_pos_add_next < @as(regoff_t, 0)) 89 else 90; continue :__zibra_machine;
},
92 => {
__zibra_pc = if ((blk: {
                const tmp = @as(regoff_t, mbtowc(&__zibra_v1531_next_c, __zibra_v1539_str_byte, 4));
                __zibra_v1558_pos_add_next = tmp;
                break :blk tmp;
            }) <= @as(regoff_t, 0)) 91 else 87; continue :__zibra_machine;
},
93 => {
__zibra_v1548_pos += __zibra_v1558_pos_add_next;
__zibra_pc = 92; continue :__zibra_machine;
},
94 => {
__zibra_v1524_prev_c = __zibra_v1531_next_c;
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_pc = if (!(__zibra_v1531_next_c != 0)) 4 else 85; continue :__zibra_machine;
},
96 => {
__zibra_v1648_reach_next_i.*.state = null;
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1616_trans_i.*.state))) != @as(?*anyopaque, null)) 122 else 96; continue :__zibra_machine;
},
98 => {
__zibra_v1616_trans_i += 1;
__zibra_pc = 97; continue :__zibra_machine;
},
99 => {
__zibra_v1648_reach_next_i += 1;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].tags = &__zibra_v1648_reach_next_i.*.tags;
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].pos = __zibra_v1548_pos;
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_pc = if (__zibra_v1678_i < __zibra_v1671_num_tags) 104 else 101; continue :__zibra_machine;
},
103 => {
__zibra_v1678_i += 1;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v1505_match_tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))] = __zibra_v1648_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))];
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v1678_i = 0;
__zibra_pc = 102; continue :__zibra_machine;
},
106 => {
__zibra_v1695_new_match = 1;
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v1685_match_eo = __zibra_v1548_pos;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_pc = if (__zibra_v1648_reach_next_i.*.state == __zibra_v1493_tnfa_1.*.final) 107 else 101; continue :__zibra_machine;
},
109 => {
__zibra_pc = if (__zibra_v1664_tag_i.* >= @as(c_int, 0)) 112 else 108; continue :__zibra_machine;
},
110 => {
__zibra_v1664_tag_i += 1;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_v1648_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v1664_tag_i.*)))] = __zibra_v1548_pos;
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
__zibra_pc = if (__zibra_v1664_tag_i.* < __zibra_v1671_num_tags) 111 else 110; continue :__zibra_machine;
},
113 => {
__zibra_pc = if (__zibra_v1664_tag_i != null) 109 else 108; continue :__zibra_machine;
},
114 => {
__zibra_v1664_tag_i = __zibra_v1616_trans_i.*.tags;
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
__zibra_pc = if (__zibra_v1678_i < __zibra_v1671_num_tags) 117 else 114; continue :__zibra_machine;
},
116 => {
__zibra_v1678_i += 1;
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_v1648_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))] = -@as(c_int, 1);
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
__zibra_v1678_i = 0;
__zibra_pc = 115; continue :__zibra_machine;
},
119 => {
__zibra_v1648_reach_next_i.*.state = __zibra_v1616_trans_i.*.state;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v1616_trans_i += 1;
__zibra_pc = 97; continue :__zibra_machine;
},
121 => {
__zibra_pc = if ((__zibra_v1616_trans_i.*.assertions != 0) and (((((((((__zibra_v1616_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v1548_pos > @as(regoff_t, 0)) or (__zibra_v1565_reg_notbol != 0))) and ((__zibra_v1524_prev_c != @as(c_int, '\u{a}')) or !(__zibra_v1587_reg_newline != 0))) or ((((__zibra_v1616_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((__zibra_v1531_next_c != @as(c_int, '\u{0}')) or (__zibra_v1576_reg_noteol != 0))) and ((__zibra_v1531_next_c != @as(c_int, '\u{a}')) or !(__zibra_v1587_reg_newline != 0)))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) or !((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0))))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) or ((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0))))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v1548_pos != @as(regoff_t, 0)) and (__zibra_v1531_next_c != @as(c_int, '\u{0}'))) and (@intFromBool((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) == @intFromBool((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0)))))) or (((__zibra_v1616_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v1548_pos == @as(regoff_t, 0)) or (__zibra_v1531_next_c == @as(c_int, '\u{0}'))) or (@intFromBool((__zibra_v1524_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1524_prev_c))) != 0)) != @intFromBool((__zibra_v1531_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v1531_next_c))) != 0))))))) 120 else 119; continue :__zibra_machine;
},
122 => {
__zibra_pc = if (__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1616_trans_i.*.state_id)))].pos < __zibra_v1548_pos) 121 else 98; continue :__zibra_machine;
},
123 => {
__zibra_v1616_trans_i = __zibra_v1493_tnfa_1.*.initial;
__zibra_pc = 97; continue :__zibra_machine;
},
124 => {
__zibra_pc = if ((__zibra_v1671_num_tags == @as(c_int, 0)) or (__zibra_v1648_reach_next_i == __zibra_v1632_reach_next)) 4 else 95; continue :__zibra_machine;
},
125 => {
__zibra_pc = if (__zibra_v1685_match_eo < @as(regoff_t, 0)) 123 else 124; continue :__zibra_machine;
},
126 => {
__zibra_v1648_reach_next_i = __zibra_v1632_reach_next;
__zibra_pc = 5; continue :__zibra_machine;
},
127 => {
__zibra_v1548_pos = 0;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
__zibra_pc = if (true) 137 else 127; continue :__zibra_machine;
},
129 => {
__zibra_pc = if (!false) 127 else 128; continue :__zibra_machine;
},
130 => {
__zibra_v1539_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v1558_pos_add_next))));
__zibra_pc = 129; continue :__zibra_machine;
},
131 => {
__zibra_pc = 2; continue :__zibra_machine;

},
132 => {
__zibra_v1600_ret = 1;
__zibra_pc = 131; continue :__zibra_machine;
},
133 => {
__zibra_v1558_pos_add_next += 1;
__zibra_pc = 130; continue :__zibra_machine;
},
134 => {
__zibra_pc = if (__zibra_v1558_pos_add_next < @as(regoff_t, 0)) 132 else 133; continue :__zibra_machine;
},
135 => {
__zibra_pc = if ((blk: {
            const tmp = @as(regoff_t, mbtowc(&__zibra_v1531_next_c, __zibra_v1539_str_byte, 4));
            __zibra_v1558_pos_add_next = tmp;
            break :blk tmp;
        }) <= @as(regoff_t, 0)) 134 else 130; continue :__zibra_machine;
},
136 => {
__zibra_v1548_pos += __zibra_v1558_pos_add_next;
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
__zibra_v1524_prev_c = __zibra_v1531_next_c;
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_pc = if (__zibra_v1678_i < __zibra_v1493_tnfa_1.*.num_states) 140 else 128; continue :__zibra_machine;
},
139 => {
__zibra_v1678_i += 1;
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_v1656_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))].pos = -@as(c_int, 1);
__zibra_pc = 139; continue :__zibra_machine;
},
141 => {
__zibra_v1678_i = 0;
__zibra_pc = 138; continue :__zibra_machine;
},
142 => {
__zibra_pc = if (__zibra_v1678_i < __zibra_v1493_tnfa_1.*.num_states) 147 else 141; continue :__zibra_machine;
},
143 => {
__zibra_v1678_i += 1;
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
__zibra_v1770_tmp_buf += __zibra_v1755_xbytes;
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_v1632_reach_next[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))].tags = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1770_tmp_buf)))));
__zibra_pc = 144; continue :__zibra_machine;
},
146 => {
__zibra_v1770_tmp_buf += __zibra_v1755_xbytes;
__zibra_pc = 145; continue :__zibra_machine;
},
147 => {
__zibra_v1624_reach[@bitCast(@as(isize, @intCast(__zibra_v1678_i)))].tags = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1770_tmp_buf)))));
__zibra_pc = 146; continue :__zibra_machine;
},
148 => {
__zibra_v1678_i = 0;
__zibra_pc = 142; continue :__zibra_machine;
},
149 => {
__zibra_v1770_tmp_buf += if ((@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulong, 0);
__zibra_pc = 148; continue :__zibra_machine;
},
150 => {
__zibra_v1770_tmp_buf += __zibra_v1748_pbytes;
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
__zibra_v1656_reach_pos = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1770_tmp_buf)))));
__zibra_pc = 150; continue :__zibra_machine;
},
152 => {
__zibra_v1770_tmp_buf += if ((@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulong, 0);
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
__zibra_v1770_tmp_buf += __zibra_v1741_rbytes;
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
__zibra_v1624_reach = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1770_tmp_buf)))));
__zibra_pc = 153; continue :__zibra_machine;
},
155 => {
__zibra_v1770_tmp_buf += if ((@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulong, 0);
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
__zibra_v1770_tmp_buf += __zibra_v1741_rbytes;
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
__zibra_v1632_reach_next = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1770_tmp_buf)))));
__zibra_pc = 156; continue :__zibra_machine;
},
158 => {
__zibra_v1770_tmp_buf += if ((@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulong, @bitCast(@as(c_long, @as(c_long, @intCast(@intFromPtr(__zibra_v1770_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulong, 0);
__zibra_pc = 157; continue :__zibra_machine;
},
159 => {
__zibra_v1770_tmp_buf = __zibra_v1608_buf + __zibra_v1734_tbytes;
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
__zibra_v1703_tmp_tags = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1608_buf)))));
__zibra_pc = 159; continue :__zibra_machine;
},
161 => {
return 12;
},
162 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v1608_buf))) == @as(?*anyopaque, null)) 161 else 160; continue :__zibra_machine;
},
163 => {
__zibra_v1608_buf = @ptrCast(@alignCast(calloc(__zibra_v1762_total_bytes, 1)));
__zibra_pc = 162; continue :__zibra_machine;
},
164 => {
__zibra_v1762_total_bytes = ((((@sizeOf(c_long) -% @as(c_ulong, 1)) *% @as(c_ulong, 4)) +% ((__zibra_v1741_rbytes +% (__zibra_v1755_xbytes *% @as(usize, @bitCast(@as(c_long, __zibra_v1493_tnfa_1.*.num_states))))) *% @as(usize, 2))) +% __zibra_v1734_tbytes) +% __zibra_v1748_pbytes;
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
__zibra_v1755_xbytes = @sizeOf(regoff_t) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v1671_num_tags)));
__zibra_pc = 164; continue :__zibra_machine;
},
166 => {
__zibra_v1748_pbytes = @sizeOf(@TypeOf(__zibra_v1656_reach_pos.*)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v1493_tnfa_1.*.num_states)));
__zibra_pc = 165; continue :__zibra_machine;
},
167 => {
__zibra_v1741_rbytes = @sizeOf(@TypeOf(__zibra_v1632_reach_next.*)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v1493_tnfa_1.*.num_states + @as(c_int, 1))));
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
__zibra_v1734_tbytes = @sizeOf(@TypeOf(__zibra_v1703_tmp_tags.*)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v1671_num_tags)));
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
return 12;
},
170 => {
__zibra_pc = if (@as(c_ulong, @bitCast(@as(c_long, __zibra_v1493_tnfa_1.*.num_states))) > (@as(c_ulong, 18446744073709551615) / (@as(c_ulong, 8) *% @sizeOf(@TypeOf(__zibra_v1656_reach_pos.*))))) 169 else 168; continue :__zibra_machine;
},
171 => {
return 12;
},
172 => {
__zibra_pc = if (@as(c_ulong, @bitCast(@as(c_long, __zibra_v1493_tnfa_1.*.num_states + @as(c_int, 1)))) > (@as(c_ulong, 18446744073709551615) / (@as(c_ulong, 8) *% @sizeOf(@TypeOf(__zibra_v1632_reach_next.*))))) 171 else 170; continue :__zibra_machine;
},
173 => {
return 12;
},
174 => {
__zibra_pc = if (@as(c_ulong, @bitCast(@as(c_long, __zibra_v1671_num_tags))) > (@as(c_ulong, 18446744073709551615) / ((@as(c_ulong, 8) *% @sizeOf(regoff_t)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v1493_tnfa_1.*.num_states)))))) 173 else 172; continue :__zibra_machine;
},
175 => {
_ = &__zibra_v1770_tmp_buf;
__zibra_pc = 174; continue :__zibra_machine;
},
176 => {
__zibra_v1770_tmp_buf = undefined;
__zibra_pc = 175; continue :__zibra_machine;
},
177 => {
_ = &__zibra_v1762_total_bytes;
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
__zibra_v1762_total_bytes = undefined;
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
_ = &__zibra_v1755_xbytes;
__zibra_pc = 178; continue :__zibra_machine;
},
180 => {
__zibra_v1755_xbytes = undefined;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
_ = &__zibra_v1748_pbytes;
__zibra_pc = 180; continue :__zibra_machine;
},
182 => {
__zibra_v1748_pbytes = undefined;
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
_ = &__zibra_v1741_rbytes;
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_v1741_rbytes = undefined;
__zibra_pc = 183; continue :__zibra_machine;
},
185 => {
_ = &__zibra_v1734_tbytes;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
__zibra_v1734_tbytes = undefined;
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
__zibra_v1671_num_tags = 0;
__zibra_pc = 186; continue :__zibra_machine;
},
188 => {
__zibra_v1671_num_tags = __zibra_v1493_tnfa_1.*.num_tags;
__zibra_pc = 186; continue :__zibra_machine;
},
189 => {
__zibra_pc = if (!(__zibra_v1505_match_tags != null)) 187 else 188; continue :__zibra_machine;
},
190 => {
_ = &__zibra_v1711_tmp_iptr;
__zibra_pc = 189; continue :__zibra_machine;
},
191 => {
__zibra_v1711_tmp_iptr = undefined;
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
_ = &__zibra_v1703_tmp_tags;
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
__zibra_v1703_tmp_tags = null;
__zibra_pc = 192; continue :__zibra_machine;
},
194 => {
_ = &__zibra_v1695_new_match;
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_v1695_new_match = 0;
__zibra_pc = 194; continue :__zibra_machine;
},
196 => {
_ = &__zibra_v1685_match_eo;
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_v1685_match_eo = -@as(c_int, 1);
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
_ = &__zibra_v1678_i;
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
__zibra_v1678_i = undefined;
__zibra_pc = 198; continue :__zibra_machine;
},
200 => {
_ = &__zibra_v1671_num_tags;
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_v1671_num_tags = undefined;
__zibra_pc = 200; continue :__zibra_machine;
},
202 => {
_ = &__zibra_v1664_tag_i;
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
__zibra_v1664_tag_i = undefined;
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
_ = &__zibra_v1656_reach_pos;
__zibra_pc = 203; continue :__zibra_machine;
},
205 => {
__zibra_v1656_reach_pos = undefined;
__zibra_pc = 204; continue :__zibra_machine;
},
206 => {
_ = &__zibra_v1648_reach_next_i;
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_v1648_reach_next_i = undefined;
__zibra_pc = 206; continue :__zibra_machine;
},
208 => {
_ = &__zibra_v1640_reach_i;
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
__zibra_v1640_reach_i = undefined;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
_ = &__zibra_v1632_reach_next;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
__zibra_v1632_reach_next = undefined;
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
_ = &__zibra_v1624_reach;
__zibra_pc = 211; continue :__zibra_machine;
},
213 => {
__zibra_v1624_reach = undefined;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
_ = &__zibra_v1616_trans_i;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_v1616_trans_i = undefined;
__zibra_pc = 214; continue :__zibra_machine;
},
216 => {
_ = &__zibra_v1608_buf;
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
__zibra_v1608_buf = undefined;
__zibra_pc = 216; continue :__zibra_machine;
},
218 => {
_ = &__zibra_v1600_ret;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_v1600_ret = undefined;
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
_ = &__zibra_v1587_reg_newline;
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_v1587_reg_newline = __zibra_v1493_tnfa_1.*.cflags & @as(c_int, 4);
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
_ = &__zibra_v1576_reg_noteol;
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
__zibra_v1576_reg_noteol = __zibra_v1511_eflags & @as(c_int, 2);
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
_ = &__zibra_v1565_reg_notbol;
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
__zibra_v1565_reg_notbol = __zibra_v1511_eflags & @as(c_int, 1);
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
_ = &__zibra_v1558_pos_add_next;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
__zibra_v1558_pos_add_next = 1;
__zibra_pc = 226; continue :__zibra_machine;
},
228 => {
_ = &__zibra_v1548_pos;
__zibra_pc = 227; continue :__zibra_machine;
},
229 => {
__zibra_v1548_pos = -@as(c_int, 1);
__zibra_pc = 228; continue :__zibra_machine;
},
230 => {
_ = &__zibra_v1539_str_byte;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
__zibra_v1539_str_byte = @ptrCast(@alignCast(__zibra_v1499_string));
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
_ = &__zibra_v1531_next_c;
__zibra_pc = 231; continue :__zibra_machine;
},
233 => {
__zibra_v1531_next_c = 0;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
_ = &__zibra_v1524_prev_c;
__zibra_pc = 233; continue :__zibra_machine;
},
235 => {
__zibra_v1524_prev_c = 0;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
_ = &__zibra_v1517_match_end_ofs;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v1517_match_end_ofs = arg_match_end_ofs;
__zibra_pc = 236; continue :__zibra_machine;
},
238 => {
_ = &__zibra_v1511_eflags;
__zibra_pc = 237; continue :__zibra_machine;
},
239 => {
__zibra_v1511_eflags = arg_eflags;
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
_ = &__zibra_v1505_match_tags;
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
__zibra_v1505_match_tags = arg_match_tags;
__zibra_pc = 240; continue :__zibra_machine;
},
242 => {
_ = &__zibra_v1499_string;
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
__zibra_v1499_string = arg_string;
__zibra_pc = 242; continue :__zibra_machine;
},
244 => {
_ = &__zibra_v1493_tnfa_1;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
__zibra_v1493_tnfa_1 = arg_tnfa_1;
__zibra_pc = 244; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub const tre_backtrack_item_t = extern struct {
    pos: regoff_t,
    str_byte: [*c]const u8,
    state: [*c]tre_tnfa_transition_t,
    state_id: c_int,
    next_c: c_int,
    tags: [*c]regoff_t,
};
pub const struct_tre_backtrack_struct = extern struct {
    item: tre_backtrack_item_t,
    prev: [*c]struct_tre_backtrack_struct,
    next: [*c]struct_tre_backtrack_struct,
};
pub const tre_backtrack_t = [*c]struct_tre_backtrack_struct;
pub fn tre_tnfa_run_backtrack(arg_tnfa_1: [*c]const tre_tnfa_t, arg_string: ?*const anyopaque, arg_match_tags: [*c]regoff_t, arg_eflags: c_int, arg_match_end_ofs: [*c]regoff_t) callconv(.c) reg_errcode_t {
var __zibra_v4092_tnfa_1: @TypeOf(arg_tnfa_1) = undefined;
var __zibra_v4098_string: @TypeOf(arg_string) = undefined;
var __zibra_v4104_match_tags: @TypeOf(arg_match_tags) = undefined;
var __zibra_v4110_eflags: @TypeOf(arg_eflags) = undefined;
var __zibra_v4116_match_end_ofs: @TypeOf(arg_match_end_ofs) = undefined;
var __zibra_v4123_prev_c: tre_char_t = undefined;
var __zibra_v4130_next_c: tre_char_t = undefined;
var __zibra_v4138_str_byte: [*c]const u8 = undefined;
var __zibra_v4147_pos: regoff_t = undefined;
var __zibra_v4154_pos_add_next: regoff_t = undefined;
var __zibra_v4161_reg_notbol: c_int = undefined;
var __zibra_v4172_reg_noteol: c_int = undefined;
var __zibra_v4183_reg_newline: c_int = undefined;
var __zibra_v4196_next_c_start: c_int = undefined;
var __zibra_v4204_str_byte_start: [*c]const u8 = undefined;
var __zibra_v4211_pos_start: regoff_t = undefined;
var __zibra_v4221_match_eo: regoff_t = undefined;
var __zibra_v4232_next_tags: [*c]c_int = undefined;
var __zibra_v4240_tags: [*c]regoff_t = undefined;
var __zibra_v4248_state: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v4256_states_seen: [*c]c_int = undefined;
var __zibra_v4263_mem: tre_mem_t = undefined;
var __zibra_v4273_stack: tre_backtrack_t = undefined;
var __zibra_v4281_trans_i: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v4289_pmatch: [*c]regmatch_t = undefined;
var __zibra_v4296_ret: c_int = undefined;
var __zibra_v5331_next_state: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v5338_empty_br_match: c_int = undefined;
var __zibra_v6698_i: c_int = undefined;
var __zibra_v6559_tmp: [*c]c_int = undefined;
var __zibra_v6312_i: c_int = undefined;
var __zibra_v6326_s: tre_backtrack_t = undefined;
var __zibra_v5454_so: regoff_t = undefined;
var __zibra_v5461_eo: regoff_t = undefined;
var __zibra_v5468_bt: c_int = undefined;
var __zibra_v5478_bt_len: regoff_t = undefined;
var __zibra_v5485_result: c_int = undefined;
var __zibra_v5380_i: c_int = undefined;
var __zibra_v5233_tmp: [*c]c_int = undefined;
var __zibra_v4986_i: c_int = undefined;
var __zibra_v5000_s: tre_backtrack_t = undefined;
var __zibra_v4465_i: c_int = undefined;
var __zibra_pc: usize = 320;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v4296_ret;
},
2 => {
free(@ptrCast(@alignCast(__zibra_v4256_states_seen)));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc = if (__zibra_v4256_states_seen != null) 2 else 1; continue :__zibra_machine;
},
4 => {
free(@ptrCast(@alignCast(__zibra_v4289_pmatch)));
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (__zibra_v4289_pmatch != null) 4 else 3; continue :__zibra_machine;
},
6 => {
free(@ptrCast(@alignCast(__zibra_v4240_tags)));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = if (__zibra_v4240_tags != null) 6 else 5; continue :__zibra_machine;
},
8 => {
__tre_mem_destroy(__zibra_v4263_mem);
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_v4116_match_end_ofs.* = __zibra_v4221_match_eo;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_v4296_ret = if (__zibra_v4221_match_eo >= @as(regoff_t, 0)) @as(c_int, 0) else @as(c_int, 1);
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (true) 158 else 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (__zibra_v4232_next_tags.* >= @as(c_int, 0)) 13 else 11; continue :__zibra_machine;
},
13 => {
__zibra_v4240_tags[
                    @bitCast(@as(isize, @intCast((blk: {
                        const ref = &__zibra_v4232_next_tags;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*)))
                ] = __zibra_v4147_pos;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc = if (__zibra_v4232_next_tags != null) 12 else 11; continue :__zibra_machine;
},
15 => {
__zibra_v4248_state = __zibra_v5331_next_state;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (true) 29 else 11; continue :__zibra_machine;
},
17 => {
__zibra_pc = if (!false) 11 else 16; continue :__zibra_machine;
},
18 => {
__zibra_v4273_stack = __zibra_v4273_stack.*.prev;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_pc = if (__zibra_v6698_i < __zibra_v4092_tnfa_1.*.num_tags) 21 else 18; continue :__zibra_machine;
},
20 => {
__zibra_v6698_i += 1;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v4240_tags[@bitCast(@as(isize, @intCast(__zibra_v6698_i)))] = __zibra_v4273_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v6698_i)))];
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v6698_i = 0;
__zibra_pc = 19; continue :__zibra_machine;
},
23 => {
__zibra_v4130_next_c = __zibra_v4273_stack.*.item.next_c;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_v4248_state = __zibra_v4273_stack.*.item.state;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v4138_str_byte = __zibra_v4273_stack.*.item.str_byte;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v4147_pos = __zibra_v4273_stack.*.item.pos;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = @as(c_int, 0);
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
_ = &__zibra_v6698_i;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v6698_i = undefined;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v4256_states_seen[@bitCast(@as(isize, @intCast(__zibra_v4273_stack.*.item.state_id)))] = 0;
__zibra_pc = 16; continue :__zibra_machine;
},
31 => {
__zibra_pc = if ((__zibra_v4273_stack.*.item.state.*.assertions & @as(c_int, 256)) != 0) 30 else 16; continue :__zibra_machine;
},
32 => {
__zibra_pc = 245; continue :__zibra_machine;

},
33 => {
__zibra_v4138_str_byte = __zibra_v4204_str_byte_start;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v4130_next_c = __zibra_v4196_next_c_start;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (__zibra_v4130_next_c == @as(c_int, '\u{0}')) 10 else 34; continue :__zibra_machine;
},
36 => {
__zibra_pc = if (__zibra_v4221_match_eo < @as(regoff_t, 0)) 35 else 10; continue :__zibra_machine;
},
37 => {
__zibra_pc = if (__zibra_v4273_stack.*.prev != null) 31 else 36; continue :__zibra_machine;
},
38 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v5331_next_state))) != @as(?*anyopaque, null)) 15 else 37; continue :__zibra_machine;
},
39 => {
__zibra_pc = if (__zibra_v4281_trans_i.*.state != null) 92 else 38; continue :__zibra_machine;
},
40 => {
__zibra_v4281_trans_i += 1;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v4232_next_tags = __zibra_v4281_trans_i.*.tags;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v5331_next_state = __zibra_v4281_trans_i.*.state;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_pc = if ((__zibra_v6559_tmp != null) and (__zibra_v6559_tmp.* >= @as(c_int, 0))) 45 else 40; continue :__zibra_machine;
},
44 => {
__zibra_v6559_tmp += 1;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_v4273_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v6559_tmp.*)))] = __zibra_v4147_pos;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v6559_tmp = __zibra_v4281_trans_i.*.tags;
__zibra_pc = 43; continue :__zibra_machine;
},
47 => {
_ = &__zibra_v6559_tmp;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v6559_tmp = undefined;
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (true) 89 else 48; continue :__zibra_machine;
},
50 => {
__zibra_pc = if (!false) 48 else 49; continue :__zibra_machine;
},
51 => {
__zibra_pc = if (__zibra_v6312_i < __zibra_v4092_tnfa_1.*.num_tags) 53 else 50; continue :__zibra_machine;
},
52 => {
__zibra_v6312_i += 1;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v4273_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v6312_i)))] = __zibra_v4240_tags[@bitCast(@as(isize, @intCast(__zibra_v6312_i)))];
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_v6312_i = 0;
__zibra_pc = 51; continue :__zibra_machine;
},
55 => {
__zibra_v4273_stack.*.item.next_c = __zibra_v4130_next_c;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v4273_stack.*.item.state_id = __zibra_v4281_trans_i.*.state_id;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_v4273_stack.*.item.state = __zibra_v4281_trans_i.*.state;
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_v4273_stack.*.item.str_byte = __zibra_v4138_str_byte;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v4273_stack.*.item.pos = __zibra_v4147_pos;
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v4273_stack = __zibra_v6326_s;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v4273_stack.*.next = __zibra_v6326_s;
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
return 12;
},
63 => {
free(@ptrCast(@alignCast(__zibra_v4256_states_seen)));
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_pc = if (__zibra_v4256_states_seen != null) 63 else 62; continue :__zibra_machine;
},
65 => {
free(@ptrCast(@alignCast(__zibra_v4289_pmatch)));
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
__zibra_pc = if (__zibra_v4289_pmatch != null) 65 else 64; continue :__zibra_machine;
},
67 => {
free(@ptrCast(@alignCast(__zibra_v4240_tags)));
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc = if (__zibra_v4240_tags != null) 67 else 66; continue :__zibra_machine;
},
69 => {
__tre_mem_destroy(__zibra_v4263_mem);
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (!(__zibra_v6326_s.*.item.tags != null)) 69 else 61; continue :__zibra_machine;
},
71 => {
__zibra_v6326_s.*.item.tags = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v4263_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v4240_tags.*)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v4092_tnfa_1.*.num_tags))))));
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v6326_s.*.next = null;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v6326_s.*.prev = __zibra_v4273_stack;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
return 12;
},
75 => {
free(@ptrCast(@alignCast(__zibra_v4256_states_seen)));
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_pc = if (__zibra_v4256_states_seen != null) 75 else 74; continue :__zibra_machine;
},
77 => {
free(@ptrCast(@alignCast(__zibra_v4289_pmatch)));
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_pc = if (__zibra_v4289_pmatch != null) 77 else 76; continue :__zibra_machine;
},
79 => {
free(@ptrCast(@alignCast(__zibra_v4240_tags)));
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_pc = if (__zibra_v4240_tags != null) 79 else 78; continue :__zibra_machine;
},
81 => {
__tre_mem_destroy(__zibra_v4263_mem);
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_pc = if (!(__zibra_v6326_s != null)) 81 else 73; continue :__zibra_machine;
},
83 => {
__zibra_v6326_s = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v4263_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v6326_s.*)))));
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
_ = &__zibra_v6326_s;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_v6326_s = undefined;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v4273_stack = __zibra_v4273_stack.*.next;
__zibra_pc = 59; continue :__zibra_machine;
},
87 => {
__zibra_pc = if (!(__zibra_v4273_stack.*.next != null)) 85 else 86; continue :__zibra_machine;
},
88 => {
_ = &__zibra_v6312_i;
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
__zibra_v6312_i = undefined;
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v5331_next_state))) == @as(?*anyopaque, null)) 42 else 49; continue :__zibra_machine;
},
91 => {
__zibra_pc = if ((__zibra_v4281_trans_i.*.assertions != 0) and ((((((((((__zibra_v4281_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v4147_pos > @as(regoff_t, 0)) or (__zibra_v4161_reg_notbol != 0))) and ((__zibra_v4123_prev_c != @as(c_int, '\u{a}')) or !(__zibra_v4183_reg_newline != 0))) or ((((__zibra_v4281_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((__zibra_v4130_next_c != @as(c_int, '\u{0}')) or (__zibra_v4172_reg_noteol != 0))) and ((__zibra_v4130_next_c != @as(c_int, '\u{a}')) or !(__zibra_v4183_reg_newline != 0)))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) or !((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0))))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) or ((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0))))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v4147_pos != @as(regoff_t, 0)) and (__zibra_v4130_next_c != @as(c_int, '\u{0}'))) and (@intFromBool((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) == @intFromBool((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0)))))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v4147_pos == @as(regoff_t, 0)) or (__zibra_v4130_next_c == @as(c_int, '\u{0}'))) or (@intFromBool((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) != @intFromBool((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0)))))) or ((((((__zibra_v4281_trans_i.*.assertions & @as(c_int, 4)) != 0) and !((__zibra_v4092_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(@bitCast(@as(c_int, __zibra_v4123_prev_c)), __zibra_v4281_trans_i.*.u.class) != 0)) or (((((__zibra_v4281_trans_i.*.assertions & @as(c_int, 4)) != 0) and ((__zibra_v4092_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(towlower(@bitCast(@as(c_int, __zibra_v4123_prev_c))), __zibra_v4281_trans_i.*.u.class) != 0)) and !(iswctype(towupper(@bitCast(@as(c_int, __zibra_v4123_prev_c))), __zibra_v4281_trans_i.*.u.class) != 0))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 8)) != 0) and (tre_neg_char_classes_match(__zibra_v4281_trans_i.*.neg_classes, @bitCast(@as(c_int, __zibra_v4123_prev_c)), __zibra_v4092_tnfa_1.*.cflags & @as(c_int, 2)) != 0))))) 40 else 90; continue :__zibra_machine;
},
92 => {
__zibra_pc = if ((__zibra_v4281_trans_i.*.code_min <= @as(tre_cint_t, @bitCast(@as(c_int, __zibra_v4123_prev_c)))) and (__zibra_v4281_trans_i.*.code_max >= @as(tre_cint_t, @bitCast(@as(c_int, __zibra_v4123_prev_c))))) 91 else 40; continue :__zibra_machine;
},
93 => {
__zibra_v4281_trans_i = __zibra_v4248_state;
__zibra_pc = 39; continue :__zibra_machine;
},
94 => {
__zibra_v5331_next_state = null;
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_pc = if (true) 104 else 94; continue :__zibra_machine;
},
96 => {
__zibra_pc = if (!false) 94 else 95; continue :__zibra_machine;
},
97 => {
__zibra_v4138_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v4154_pos_add_next))));
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_pc = 8; continue :__zibra_machine;

},
99 => {
__zibra_v4296_ret = 1;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v4154_pos_add_next += 1;
__zibra_pc = 97; continue :__zibra_machine;
},
101 => {
__zibra_pc = if (__zibra_v4154_pos_add_next < @as(regoff_t, 0)) 99 else 100; continue :__zibra_machine;
},
102 => {
__zibra_pc = if ((blk: {
                        const tmp = @as(regoff_t, mbtowc(&__zibra_v4130_next_c, __zibra_v4138_str_byte, 4));
                        __zibra_v4154_pos_add_next = tmp;
                        break :blk tmp;
                    }) <= @as(regoff_t, 0)) 101 else 97; continue :__zibra_machine;
},
103 => {
__zibra_v4147_pos += __zibra_v4154_pos_add_next;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v4123_prev_c = __zibra_v4130_next_c;
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v4147_pos += __zibra_v5478_bt_len - @as(regoff_t, 1);
__zibra_pc = 95; continue :__zibra_machine;
},
106 => {
__zibra_v4138_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5478_bt_len - @as(regoff_t, 1)))));
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v4256_states_seen[@bitCast(@as(isize, @intCast(__zibra_v4281_trans_i.*.state_id)))] = __zibra_v5338_empty_br_match;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_pc = 37; continue :__zibra_machine;

},
109 => {
__zibra_pc = if ((__zibra_v5338_empty_br_match != 0) and (__zibra_v4256_states_seen[@bitCast(@as(isize, @intCast(__zibra_v4281_trans_i.*.state_id)))] != 0)) 108 else 107; continue :__zibra_machine;
},
110 => {
__zibra_v5338_empty_br_match = 1;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_pc = if (__zibra_v5478_bt_len == @as(regoff_t, 0)) 110 else 109; continue :__zibra_machine;
},
112 => {
__zibra_pc = 37; continue :__zibra_machine;

},
113 => {
__zibra_pc = if (__zibra_v5485_result == @as(c_int, 0)) 111 else 112; continue :__zibra_machine;
},
114 => {
__zibra_v5485_result = strncmp(@as([*c]const u8, @ptrCast(@alignCast(__zibra_v4098_string))) + @as(usize, @bitCast(@as(isize, @intCast(__zibra_v5454_so)))), __zibra_v4138_str_byte - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), @bitCast(@as(c_long, __zibra_v5478_bt_len)));
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
__zibra_v5478_bt_len = __zibra_v5461_eo - __zibra_v5454_so;
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
__zibra_v5461_eo = __zibra_v4289_pmatch[@bitCast(@as(isize, @intCast(__zibra_v5468_bt)))].rm_eo;
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_v5454_so = __zibra_v4289_pmatch[@bitCast(@as(isize, @intCast(__zibra_v5468_bt)))].rm_so;
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
tre_fill_pmatch(@bitCast(@as(c_long, __zibra_v5468_bt + @as(c_int, 1))), __zibra_v4289_pmatch, __zibra_v4092_tnfa_1.*.cflags & ~@as(c_int, 8), __zibra_v4092_tnfa_1, __zibra_v4240_tags, __zibra_v4147_pos);
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
_ = &__zibra_v5485_result;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v5485_result = undefined;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
_ = &__zibra_v5478_bt_len;
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
__zibra_v5478_bt_len = undefined;
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
_ = &__zibra_v5468_bt;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
__zibra_v5468_bt = __zibra_v4281_trans_i.*.u.backref;
__zibra_pc = 123; continue :__zibra_machine;
},
125 => {
_ = &__zibra_v5461_eo;
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
__zibra_v5461_eo = undefined;
__zibra_pc = 125; continue :__zibra_machine;
},
127 => {
_ = &__zibra_v5454_so;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
__zibra_v5454_so = undefined;
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_pc = if (true) 138 else 94; continue :__zibra_machine;
},
130 => {
__zibra_pc = if (!false) 94 else 129; continue :__zibra_machine;
},
131 => {
__zibra_v4138_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v4154_pos_add_next))));
__zibra_pc = 130; continue :__zibra_machine;
},
132 => {
__zibra_pc = 8; continue :__zibra_machine;

},
133 => {
__zibra_v4296_ret = 1;
__zibra_pc = 132; continue :__zibra_machine;
},
134 => {
__zibra_v4154_pos_add_next += 1;
__zibra_pc = 131; continue :__zibra_machine;
},
135 => {
__zibra_pc = if (__zibra_v4154_pos_add_next < @as(regoff_t, 0)) 133 else 134; continue :__zibra_machine;
},
136 => {
__zibra_pc = if ((blk: {
                    const tmp = @as(regoff_t, mbtowc(&__zibra_v4130_next_c, __zibra_v4138_str_byte, 4));
                    __zibra_v4154_pos_add_next = tmp;
                    break :blk tmp;
                }) <= @as(regoff_t, 0)) 135 else 131; continue :__zibra_machine;
},
137 => {
__zibra_v4147_pos += __zibra_v4154_pos_add_next;
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_v4123_prev_c = __zibra_v4130_next_c;
__zibra_pc = 137; continue :__zibra_machine;
},
139 => {
__zibra_pc = 37; continue :__zibra_machine;

},
140 => {
__zibra_pc = if (__zibra_v4130_next_c == @as(c_int, '\u{0}')) 139 else 129; continue :__zibra_machine;
},
141 => {
__zibra_pc = if ((__zibra_v4281_trans_i.*.state != null) and ((__zibra_v4281_trans_i.*.assertions & @as(c_int, 256)) != 0)) 128 else 140; continue :__zibra_machine;
},
142 => {
__zibra_v4281_trans_i = __zibra_v4248_state;
__zibra_pc = 141; continue :__zibra_machine;
},
143 => {
__zibra_v5338_empty_br_match = 0;
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
__zibra_pc = 37; continue :__zibra_machine;

},
145 => {
__zibra_pc = if (__zibra_v5380_i < __zibra_v4092_tnfa_1.*.num_tags) 147 else 144; continue :__zibra_machine;
},
146 => {
__zibra_v5380_i += 1;
__zibra_pc = 145; continue :__zibra_machine;
},
147 => {
__zibra_v4104_match_tags[@bitCast(@as(isize, @intCast(__zibra_v5380_i)))] = __zibra_v4240_tags[@bitCast(@as(isize, @intCast(__zibra_v5380_i)))];
__zibra_pc = 146; continue :__zibra_machine;
},
148 => {
__zibra_v5380_i = 0;
__zibra_pc = 145; continue :__zibra_machine;
},
149 => {
__zibra_pc = if (__zibra_v4104_match_tags != null) 148 else 144; continue :__zibra_machine;
},
150 => {
__zibra_v4221_match_eo = __zibra_v4147_pos;
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
_ = &__zibra_v5380_i;
__zibra_pc = 150; continue :__zibra_machine;
},
152 => {
__zibra_v5380_i = undefined;
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
__zibra_pc = if ((__zibra_v4221_match_eo < __zibra_v4147_pos) or (((__zibra_v4221_match_eo == __zibra_v4147_pos) and (__zibra_v4104_match_tags != null)) and (tre_tag_order(__zibra_v4092_tnfa_1.*.num_tags, __zibra_v4092_tnfa_1.*.tag_directions, __zibra_v4240_tags, __zibra_v4104_match_tags) != 0))) 152 else 144; continue :__zibra_machine;
},
154 => {
__zibra_pc = if (__zibra_v4248_state == __zibra_v4092_tnfa_1.*.final) 153 else 143; continue :__zibra_machine;
},
155 => {
_ = &__zibra_v5338_empty_br_match;
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
__zibra_v5338_empty_br_match = undefined;
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
_ = &__zibra_v5331_next_state;
__zibra_pc = 156; continue :__zibra_machine;
},
158 => {
__zibra_v5331_next_state = undefined;
__zibra_pc = 157; continue :__zibra_machine;
},
159 => {
__zibra_pc = 37; continue :__zibra_machine;

},
160 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v4248_state))) == @as(?*anyopaque, null)) 159 else 11; continue :__zibra_machine;
},
161 => {
__zibra_pc = if (__zibra_v4232_next_tags.* >= @as(c_int, 0)) 163 else 160; continue :__zibra_machine;
},
162 => {
__zibra_v4232_next_tags += 1;
__zibra_pc = 161; continue :__zibra_machine;
},
163 => {
__zibra_v4240_tags[@bitCast(@as(isize, @intCast(__zibra_v4232_next_tags.*)))] = __zibra_v4147_pos;
__zibra_pc = 162; continue :__zibra_machine;
},
164 => {
__zibra_pc = if (__zibra_v4232_next_tags != null) 161 else 160; continue :__zibra_machine;
},
165 => {
__zibra_pc = if (__zibra_v4281_trans_i.*.state != null) 216 else 164; continue :__zibra_machine;
},
166 => {
__zibra_v4281_trans_i += 1;
__zibra_pc = 165; continue :__zibra_machine;
},
167 => {
__zibra_v4232_next_tags = __zibra_v4281_trans_i.*.tags;
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
__zibra_v4248_state = __zibra_v4281_trans_i.*.state;
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
__zibra_pc = if (__zibra_v5233_tmp.* >= @as(c_int, 0)) 170 else 166; continue :__zibra_machine;
},
170 => {
__zibra_v4273_stack.*.item.tags[
                            @bitCast(@as(isize, @intCast((blk: {
                                const ref = &__zibra_v5233_tmp;
                                const tmp_1 = ref.*;
                                ref.* += 1;
                                break :blk tmp_1;
                            }).*)))
                        ] = __zibra_v4147_pos;
__zibra_pc = 169; continue :__zibra_machine;
},
171 => {
__zibra_pc = if (__zibra_v5233_tmp != null) 169 else 166; continue :__zibra_machine;
},
172 => {
_ = &__zibra_v5233_tmp;
__zibra_pc = 171; continue :__zibra_machine;
},
173 => {
__zibra_v5233_tmp = __zibra_v4281_trans_i.*.tags;
__zibra_pc = 172; continue :__zibra_machine;
},
174 => {
__zibra_pc = if (true) 214 else 173; continue :__zibra_machine;
},
175 => {
__zibra_pc = if (!false) 173 else 174; continue :__zibra_machine;
},
176 => {
__zibra_pc = if (__zibra_v4986_i < __zibra_v4092_tnfa_1.*.num_tags) 178 else 175; continue :__zibra_machine;
},
177 => {
__zibra_v4986_i += 1;
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
__zibra_v4273_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v4986_i)))] = __zibra_v4240_tags[@bitCast(@as(isize, @intCast(__zibra_v4986_i)))];
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
__zibra_v4986_i = 0;
__zibra_pc = 176; continue :__zibra_machine;
},
180 => {
__zibra_v4273_stack.*.item.next_c = __zibra_v4130_next_c;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
__zibra_v4273_stack.*.item.state_id = __zibra_v4281_trans_i.*.state_id;
__zibra_pc = 180; continue :__zibra_machine;
},
182 => {
__zibra_v4273_stack.*.item.state = __zibra_v4281_trans_i.*.state;
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
__zibra_v4273_stack.*.item.str_byte = __zibra_v4138_str_byte;
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_v4273_stack.*.item.pos = __zibra_v4147_pos;
__zibra_pc = 183; continue :__zibra_machine;
},
185 => {
__zibra_v4273_stack = __zibra_v5000_s;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
__zibra_v4273_stack.*.next = __zibra_v5000_s;
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
return 12;
},
188 => {
free(@ptrCast(@alignCast(__zibra_v4256_states_seen)));
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_pc = if (__zibra_v4256_states_seen != null) 188 else 187; continue :__zibra_machine;
},
190 => {
free(@ptrCast(@alignCast(__zibra_v4289_pmatch)));
__zibra_pc = 189; continue :__zibra_machine;
},
191 => {
__zibra_pc = if (__zibra_v4289_pmatch != null) 190 else 189; continue :__zibra_machine;
},
192 => {
free(@ptrCast(@alignCast(__zibra_v4240_tags)));
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
__zibra_pc = if (__zibra_v4240_tags != null) 192 else 191; continue :__zibra_machine;
},
194 => {
__tre_mem_destroy(__zibra_v4263_mem);
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_pc = if (!(__zibra_v5000_s.*.item.tags != null)) 194 else 186; continue :__zibra_machine;
},
196 => {
__zibra_v5000_s.*.item.tags = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v4263_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v4240_tags.*)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v4092_tnfa_1.*.num_tags))))));
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_v5000_s.*.next = null;
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
__zibra_v5000_s.*.prev = __zibra_v4273_stack;
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
return 12;
},
200 => {
free(@ptrCast(@alignCast(__zibra_v4256_states_seen)));
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_pc = if (__zibra_v4256_states_seen != null) 200 else 199; continue :__zibra_machine;
},
202 => {
free(@ptrCast(@alignCast(__zibra_v4289_pmatch)));
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
__zibra_pc = if (__zibra_v4289_pmatch != null) 202 else 201; continue :__zibra_machine;
},
204 => {
free(@ptrCast(@alignCast(__zibra_v4240_tags)));
__zibra_pc = 203; continue :__zibra_machine;
},
205 => {
__zibra_pc = if (__zibra_v4240_tags != null) 204 else 203; continue :__zibra_machine;
},
206 => {
__tre_mem_destroy(__zibra_v4263_mem);
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_pc = if (!(__zibra_v5000_s != null)) 206 else 198; continue :__zibra_machine;
},
208 => {
__zibra_v5000_s = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v4263_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v5000_s.*)))));
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
_ = &__zibra_v5000_s;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
__zibra_v5000_s = undefined;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
__zibra_v4273_stack = __zibra_v4273_stack.*.next;
__zibra_pc = 184; continue :__zibra_machine;
},
212 => {
__zibra_pc = if (!(__zibra_v4273_stack.*.next != null)) 210 else 211; continue :__zibra_machine;
},
213 => {
_ = &__zibra_v4986_i;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
__zibra_v4986_i = undefined;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v4248_state))) == @as(?*anyopaque, null)) 168 else 174; continue :__zibra_machine;
},
216 => {
__zibra_pc = if ((__zibra_v4281_trans_i.*.assertions != 0) and (((((((((__zibra_v4281_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v4147_pos > @as(regoff_t, 0)) or (__zibra_v4161_reg_notbol != 0))) and ((__zibra_v4123_prev_c != @as(c_int, '\u{a}')) or !(__zibra_v4183_reg_newline != 0))) or ((((__zibra_v4281_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((__zibra_v4130_next_c != @as(c_int, '\u{0}')) or (__zibra_v4172_reg_noteol != 0))) and ((__zibra_v4130_next_c != @as(c_int, '\u{a}')) or !(__zibra_v4183_reg_newline != 0)))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) or !((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0))))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) or ((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0))))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v4147_pos != @as(regoff_t, 0)) and (__zibra_v4130_next_c != @as(c_int, '\u{0}'))) and (@intFromBool((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) == @intFromBool((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0)))))) or (((__zibra_v4281_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v4147_pos == @as(regoff_t, 0)) or (__zibra_v4130_next_c == @as(c_int, '\u{0}'))) or (@intFromBool((__zibra_v4123_prev_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4123_prev_c))) != 0)) != @intFromBool((__zibra_v4130_next_c == @as(c_int, '\u{5f}')) or (iswalnum(@bitCast(@as(c_int, __zibra_v4130_next_c))) != 0))))))) 166 else 215; continue :__zibra_machine;
},
217 => {
__zibra_v4281_trans_i = __zibra_v4092_tnfa_1.*.initial;
__zibra_pc = 165; continue :__zibra_machine;
},
218 => {
__zibra_v4232_next_tags = null;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_v4204_str_byte_start = __zibra_v4138_str_byte;
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
__zibra_v4196_next_c_start = __zibra_v4130_next_c;
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_v4211_pos_start = __zibra_v4147_pos;
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
__zibra_pc = if (true) 231 else 221; continue :__zibra_machine;
},
223 => {
__zibra_pc = if (!false) 221 else 222; continue :__zibra_machine;
},
224 => {
__zibra_v4138_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v4154_pos_add_next))));
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
__zibra_pc = 8; continue :__zibra_machine;

},
226 => {
__zibra_v4296_ret = 1;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
__zibra_v4154_pos_add_next += 1;
__zibra_pc = 224; continue :__zibra_machine;
},
228 => {
__zibra_pc = if (__zibra_v4154_pos_add_next < @as(regoff_t, 0)) 226 else 227; continue :__zibra_machine;
},
229 => {
__zibra_pc = if ((blk: {
            const tmp = @as(regoff_t, mbtowc(&__zibra_v4130_next_c, __zibra_v4138_str_byte, 4));
            __zibra_v4154_pos_add_next = tmp;
            break :blk tmp;
        }) <= @as(regoff_t, 0)) 228 else 224; continue :__zibra_machine;
},
230 => {
__zibra_v4147_pos += __zibra_v4154_pos_add_next;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
__zibra_v4123_prev_c = __zibra_v4130_next_c;
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
__zibra_v4147_pos = __zibra_v4211_pos_start;
__zibra_pc = 222; continue :__zibra_machine;
},
233 => {
__zibra_v4248_state = null;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
__zibra_pc = if (__zibra_v4465_i < __zibra_v4092_tnfa_1.*.num_states) 236 else 233; continue :__zibra_machine;
},
235 => {
__zibra_v4465_i += 1;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
__zibra_v4256_states_seen[@bitCast(@as(isize, @intCast(__zibra_v4465_i)))] = 0;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v4465_i = 0;
__zibra_pc = 234; continue :__zibra_machine;
},
238 => {
__zibra_pc = if (__zibra_v4465_i < __zibra_v4092_tnfa_1.*.num_tags) 242 else 237; continue :__zibra_machine;
},
239 => {
__zibra_v4465_i += 1;
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
__zibra_v4104_match_tags[@bitCast(@as(isize, @intCast(__zibra_v4465_i)))] = -@as(c_int, 1);
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
__zibra_pc = if (__zibra_v4104_match_tags != null) 240 else 239; continue :__zibra_machine;
},
242 => {
__zibra_v4240_tags[@bitCast(@as(isize, @intCast(__zibra_v4465_i)))] = -@as(c_int, 1);
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
__zibra_v4465_i = 0;
__zibra_pc = 238; continue :__zibra_machine;
},
244 => {
_ = &__zibra_v4465_i;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
__zibra_v4465_i = undefined;
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
__zibra_pc = 8; continue :__zibra_machine;

},
247 => {
__zibra_v4296_ret = 12;
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
__zibra_pc = if (!(__zibra_v4256_states_seen != null)) 247 else 245; continue :__zibra_machine;
},
249 => {
__zibra_v4256_states_seen = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v4256_states_seen.*)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v4092_tnfa_1.*.num_states))))));
__zibra_pc = 248; continue :__zibra_machine;
},
250 => {
__zibra_pc = if (__zibra_v4092_tnfa_1.*.num_states != 0) 249 else 245; continue :__zibra_machine;
},
251 => {
__zibra_pc = 8; continue :__zibra_machine;

},
252 => {
__zibra_v4296_ret = 12;
__zibra_pc = 251; continue :__zibra_machine;
},
253 => {
__zibra_pc = if (!(__zibra_v4289_pmatch != null)) 252 else 250; continue :__zibra_machine;
},
254 => {
__zibra_v4289_pmatch = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v4289_pmatch.*)) *% @as(c_ulong, __zibra_v4092_tnfa_1.*.num_submatches))));
__zibra_pc = 253; continue :__zibra_machine;
},
255 => {
__zibra_pc = if (__zibra_v4092_tnfa_1.*.num_submatches != 0) 254 else 250; continue :__zibra_machine;
},
256 => {
__zibra_pc = 8; continue :__zibra_machine;

},
257 => {
__zibra_v4296_ret = 12;
__zibra_pc = 256; continue :__zibra_machine;
},
258 => {
__zibra_pc = if (!(__zibra_v4240_tags != null)) 257 else 255; continue :__zibra_machine;
},
259 => {
__zibra_v4240_tags = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v4240_tags.*)) *% @as(c_ulong, @bitCast(@as(c_long, __zibra_v4092_tnfa_1.*.num_tags))))));
__zibra_pc = 258; continue :__zibra_machine;
},
260 => {
__zibra_pc = if (__zibra_v4092_tnfa_1.*.num_tags != 0) 259 else 255; continue :__zibra_machine;
},
261 => {
__zibra_v4273_stack.*.next = null;
__zibra_pc = 260; continue :__zibra_machine;
},
262 => {
__zibra_v4273_stack.*.prev = null;
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_pc = 8; continue :__zibra_machine;

},
264 => {
__zibra_v4296_ret = 12;
__zibra_pc = 263; continue :__zibra_machine;
},
265 => {
__zibra_pc = if (!(__zibra_v4273_stack != null)) 264 else 262; continue :__zibra_machine;
},
266 => {
__zibra_v4273_stack = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v4263_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v4273_stack.*)))));
__zibra_pc = 265; continue :__zibra_machine;
},
267 => {
return 12;
},
268 => {
__zibra_pc = if (!(__zibra_v4263_mem != null)) 267 else 266; continue :__zibra_machine;
},
269 => {
_ = &__zibra_v4296_ret;
__zibra_pc = 268; continue :__zibra_machine;
},
270 => {
__zibra_v4296_ret = undefined;
__zibra_pc = 269; continue :__zibra_machine;
},
271 => {
_ = &__zibra_v4289_pmatch;
__zibra_pc = 270; continue :__zibra_machine;
},
272 => {
__zibra_v4289_pmatch = null;
__zibra_pc = 271; continue :__zibra_machine;
},
273 => {
_ = &__zibra_v4281_trans_i;
__zibra_pc = 272; continue :__zibra_machine;
},
274 => {
__zibra_v4281_trans_i = undefined;
__zibra_pc = 273; continue :__zibra_machine;
},
275 => {
_ = &__zibra_v4273_stack;
__zibra_pc = 274; continue :__zibra_machine;
},
276 => {
__zibra_v4273_stack = undefined;
__zibra_pc = 275; continue :__zibra_machine;
},
277 => {
_ = &__zibra_v4263_mem;
__zibra_pc = 276; continue :__zibra_machine;
},
278 => {
__zibra_v4263_mem = __tre_mem_new_impl(0, null);
__zibra_pc = 277; continue :__zibra_machine;
},
279 => {
_ = &__zibra_v4256_states_seen;
__zibra_pc = 278; continue :__zibra_machine;
},
280 => {
__zibra_v4256_states_seen = null;
__zibra_pc = 279; continue :__zibra_machine;
},
281 => {
_ = &__zibra_v4248_state;
__zibra_pc = 280; continue :__zibra_machine;
},
282 => {
__zibra_v4248_state = undefined;
__zibra_pc = 281; continue :__zibra_machine;
},
283 => {
_ = &__zibra_v4240_tags;
__zibra_pc = 282; continue :__zibra_machine;
},
284 => {
__zibra_v4240_tags = null;
__zibra_pc = 283; continue :__zibra_machine;
},
285 => {
_ = &__zibra_v4232_next_tags;
__zibra_pc = 284; continue :__zibra_machine;
},
286 => {
__zibra_v4232_next_tags = undefined;
__zibra_pc = 285; continue :__zibra_machine;
},
287 => {
_ = &__zibra_v4221_match_eo;
__zibra_pc = 286; continue :__zibra_machine;
},
288 => {
__zibra_v4221_match_eo = -@as(c_int, 1);
__zibra_pc = 287; continue :__zibra_machine;
},
289 => {
_ = &__zibra_v4211_pos_start;
__zibra_pc = 288; continue :__zibra_machine;
},
290 => {
__zibra_v4211_pos_start = -@as(c_int, 1);
__zibra_pc = 289; continue :__zibra_machine;
},
291 => {
_ = &__zibra_v4204_str_byte_start;
__zibra_pc = 290; continue :__zibra_machine;
},
292 => {
__zibra_v4204_str_byte_start = undefined;
__zibra_pc = 291; continue :__zibra_machine;
},
293 => {
_ = &__zibra_v4196_next_c_start;
__zibra_pc = 292; continue :__zibra_machine;
},
294 => {
__zibra_v4196_next_c_start = undefined;
__zibra_pc = 293; continue :__zibra_machine;
},
295 => {
_ = &__zibra_v4183_reg_newline;
__zibra_pc = 294; continue :__zibra_machine;
},
296 => {
__zibra_v4183_reg_newline = __zibra_v4092_tnfa_1.*.cflags & @as(c_int, 4);
__zibra_pc = 295; continue :__zibra_machine;
},
297 => {
_ = &__zibra_v4172_reg_noteol;
__zibra_pc = 296; continue :__zibra_machine;
},
298 => {
__zibra_v4172_reg_noteol = __zibra_v4110_eflags & @as(c_int, 2);
__zibra_pc = 297; continue :__zibra_machine;
},
299 => {
_ = &__zibra_v4161_reg_notbol;
__zibra_pc = 298; continue :__zibra_machine;
},
300 => {
__zibra_v4161_reg_notbol = __zibra_v4110_eflags & @as(c_int, 1);
__zibra_pc = 299; continue :__zibra_machine;
},
301 => {
_ = &__zibra_v4154_pos_add_next;
__zibra_pc = 300; continue :__zibra_machine;
},
302 => {
__zibra_v4154_pos_add_next = 1;
__zibra_pc = 301; continue :__zibra_machine;
},
303 => {
_ = &__zibra_v4147_pos;
__zibra_pc = 302; continue :__zibra_machine;
},
304 => {
__zibra_v4147_pos = 0;
__zibra_pc = 303; continue :__zibra_machine;
},
305 => {
_ = &__zibra_v4138_str_byte;
__zibra_pc = 304; continue :__zibra_machine;
},
306 => {
__zibra_v4138_str_byte = @ptrCast(@alignCast(__zibra_v4098_string));
__zibra_pc = 305; continue :__zibra_machine;
},
307 => {
_ = &__zibra_v4130_next_c;
__zibra_pc = 306; continue :__zibra_machine;
},
308 => {
__zibra_v4130_next_c = 0;
__zibra_pc = 307; continue :__zibra_machine;
},
309 => {
_ = &__zibra_v4123_prev_c;
__zibra_pc = 308; continue :__zibra_machine;
},
310 => {
__zibra_v4123_prev_c = 0;
__zibra_pc = 309; continue :__zibra_machine;
},
311 => {
_ = &__zibra_v4116_match_end_ofs;
__zibra_pc = 310; continue :__zibra_machine;
},
312 => {
__zibra_v4116_match_end_ofs = arg_match_end_ofs;
__zibra_pc = 311; continue :__zibra_machine;
},
313 => {
_ = &__zibra_v4110_eflags;
__zibra_pc = 312; continue :__zibra_machine;
},
314 => {
__zibra_v4110_eflags = arg_eflags;
__zibra_pc = 313; continue :__zibra_machine;
},
315 => {
_ = &__zibra_v4104_match_tags;
__zibra_pc = 314; continue :__zibra_machine;
},
316 => {
__zibra_v4104_match_tags = arg_match_tags;
__zibra_pc = 315; continue :__zibra_machine;
},
317 => {
_ = &__zibra_v4098_string;
__zibra_pc = 316; continue :__zibra_machine;
},
318 => {
__zibra_v4098_string = arg_string;
__zibra_pc = 317; continue :__zibra_machine;
},
319 => {
_ = &__zibra_v4092_tnfa_1;
__zibra_pc = 318; continue :__zibra_machine;
},
320 => {
__zibra_v4092_tnfa_1 = arg_tnfa_1;
__zibra_pc = 319; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn tre_fill_pmatch(arg_nmatch: usize, arg_pmatch: [*c]regmatch_t, arg_cflags: c_int, arg_tnfa_1: [*c]const tre_tnfa_t, arg_tags: [*c]regoff_t, arg_match_eo: regoff_t) callconv(.c) void {
    var nmatch = arg_nmatch;
    _ = &nmatch;
    var pmatch = arg_pmatch;
    _ = &pmatch;
    var cflags = arg_cflags;
    _ = &cflags;
    var tnfa_1 = arg_tnfa_1;
    _ = &tnfa_1;
    var tags = arg_tags;
    _ = &tags;
    var match_eo = arg_match_eo;
    _ = &match_eo;
    var submatch_data: [*c]tre_submatch_data_t = undefined;
    _ = &submatch_data;
    var i: c_uint = undefined;
    _ = &i;
    var j: c_uint = undefined;
    _ = &j;
    var parents: [*c]c_int = undefined;
    _ = &parents;
    i = 0;
    if ((match_eo >= @as(regoff_t, 0)) and !((cflags & @as(c_int, 8)) != 0)) {
        submatch_data = tnfa_1.*.submatch_data;
        while ((i < tnfa_1.*.num_submatches) and (@as(usize, i) < nmatch)) {
            if (submatch_data[i].so_tag == tnfa_1.*.end_tag) {
                pmatch[i].rm_so = match_eo;
            } else {
                pmatch[i].rm_so = tags[@bitCast(@as(isize, @intCast(submatch_data[i].so_tag)))];
            }
            if (submatch_data[i].eo_tag == tnfa_1.*.end_tag) {
                pmatch[i].rm_eo = match_eo;
            } else {
                pmatch[i].rm_eo = tags[@bitCast(@as(isize, @intCast(submatch_data[i].eo_tag)))];
            }
            if ((pmatch[i].rm_so == @as(regoff_t, -@as(c_int, 1))) or (pmatch[i].rm_eo == @as(regoff_t, -@as(c_int, 1)))) {
                pmatch[i].rm_so = blk: {
                    const tmp = @as(regoff_t, -@as(c_int, 1));
                    pmatch[i].rm_eo = tmp;
                    break :blk tmp;
                };
            }
            i +%= 1;
        }
        i = 0;
        while ((i < tnfa_1.*.num_submatches) and (@as(usize, i) < nmatch)) {
            if (pmatch[i].rm_eo == @as(regoff_t, -@as(c_int, 1))) {
                _ = @as(c_int, 0);
            }
            _ = @as(c_int, 0);
            parents = submatch_data[i].parents;
            if (@as(?*anyopaque, @ptrCast(@alignCast(parents))) != @as(?*anyopaque, null)) {
                j = 0;
                while (parents[j] >= @as(c_int, 0)) : (j +%= 1) {
                    if ((pmatch[i].rm_so < pmatch[@bitCast(@as(isize, @intCast(parents[j])))].rm_so) or (pmatch[i].rm_eo > pmatch[@bitCast(@as(isize, @intCast(parents[j])))].rm_eo)) {
                        pmatch[i].rm_so = blk: {
                            const tmp = @as(regoff_t, -@as(c_int, 1));
                            pmatch[i].rm_eo = tmp;
                            break :blk tmp;
                        };
                    }
                }
            }
            i +%= 1;
        }
    }
    while (@as(usize, i) < nmatch) {
        pmatch[i].rm_so = -@as(c_int, 1);
        pmatch[i].rm_eo = -@as(c_int, 1);
        i +%= 1;
    }
}
pub export fn regexec(noalias arg_preg: [*c]const regex_t, noalias arg_string: [*c]const u8, arg_nmatch: usize, noalias arg_pmatch: [*c]regmatch_t, arg_eflags: c_int) c_int {
    var preg = arg_preg;
    _ = &preg;
    var string = arg_string;
    _ = &string;
    var nmatch = arg_nmatch;
    _ = &nmatch;
    var pmatch = arg_pmatch;
    _ = &pmatch;
    var eflags = arg_eflags;
    _ = &eflags;
    var tnfa_1: [*c]tre_tnfa_t = @ptrCast(@alignCast(preg.*.__opaque));
    _ = &tnfa_1;
    var status: reg_errcode_t = undefined;
    _ = &status;
    var tags: [*c]regoff_t = null;
    _ = &tags;
    var eo: regoff_t = undefined;
    _ = &eo;
    if ((tnfa_1.*.cflags & @as(c_int, 8)) != 0) {
        nmatch = 0;
    }
    if ((tnfa_1.*.num_tags > @as(c_int, 0)) and (nmatch > @as(usize, 0))) {
        tags = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(tags.*)) *% @as(c_ulong, @bitCast(@as(c_long, tnfa_1.*.num_tags))))));
        if (@as(?*anyopaque, @ptrCast(@alignCast(tags))) == @as(?*anyopaque, null)) return 12;
    }
    if (tnfa_1.*.have_backrefs != 0) {
        status = tre_tnfa_run_backtrack(tnfa_1, @ptrCast(@alignCast(string)), tags, eflags, &eo);
    } else {
        status = tre_tnfa_run_parallel(tnfa_1, @ptrCast(@alignCast(string)), tags, eflags, &eo);
    }
    if (status == @as(c_int, 0)) {
        tre_fill_pmatch(nmatch, pmatch, tnfa_1.*.cflags, tnfa_1, tags, eo);
    }
    if (tags != null) {
        free(@ptrCast(@alignCast(tags)));
    }
    return status;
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
pub const _IO_FILE = struct__IO_FILE;
pub const __mbstate_t = struct___mbstate_t;
pub const tm = struct_tm;
pub const re_pattern_buffer = struct_re_pattern_buffer;
pub const tnfa_transition = struct_tnfa_transition;
pub const tre_submatch_data = struct_tre_submatch_data;
pub const tnfa = struct_tnfa;
pub const tre_list = struct_tre_list;
pub const tre_mem_struct = struct_tre_mem_struct;
pub const tre_backtrack_struct = struct_tre_backtrack_struct;
