// Generated translation, modified by Zibra on 2026-11-02.
// Sources: reference/upstream/src/cobra_eval.c and pinned Zig/MinGW headers.
// Official translate-c plus checked control-flow/ABI repairs; see PROVENANCE.md and LICENSES/.
const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

inline fn __zibra_debugbreak() void { asm volatile ("int $3"); }
inline fn __zibra_fastfail(code:
c_uint) void { asm volatile ("int $0x29"
: : [code] "{ecx}" (code)); }
pub const __builtin_va_list = [*c]u8;
pub const __gnuc_va_list = __builtin_va_list;
pub const va_list = __gnuc_va_list;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:10:101:
// warning: cdecl calling convention ignored on inline function
pub inline fn __debugbreak() void {
    __zibra_debugbreak();
}
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:15:132:
// warning: cdecl calling convention ignored on inline function
pub inline fn __fastfail(arg__Code: c_uint) noreturn {
    var _Code = arg__Code;
    _ = &_Code;
    __zibra_fastfail(_Code);
    unreachable;
}
pub extern fn __mingw_get_crt_info() [*c]const u8;
pub const rsize_t = usize;
pub const ptrdiff_t = c_longlong;
pub const wchar_t = c_ushort;
pub const wint_t = c_ushort;
pub const wctype_t = c_ushort;
pub const errno_t = c_int;
pub const __time32_t = c_long;
pub const __time64_t = c_longlong;
pub const time_t = __time64_t;
pub extern fn _invalid_parameter_noinfo() void;
pub extern fn _invalid_parameter_noinfo_noreturn() noreturn;
pub extern fn _invoke_watson(expression:
[*c]const wchar_t, function_name:
[*c]const wchar_t, file_name: [*c]const
wchar_t, line_number: c_uint, reserved:
c_ulonglong) noreturn;
pub const struct_threadlocaleinfostruct = opaque {};
pub const struct_threadmbcinfostruct = opaque {};
pub const pthreadlocinfo = ?*struct_threadlocaleinfostruct;
pub const pthreadmbcinfo = ?*struct_threadmbcinfostruct;
pub const struct___lc_time_data = opaque {};
pub const struct_localeinfo_struct = extern struct {
    locinfo: pthreadlocinfo,
    mbcinfo: pthreadmbcinfo,
};
pub const _locale_tstruct = struct_localeinfo_struct;
pub const _locale_t = [*c]struct_localeinfo_struct;
pub const struct_tagLC_ID = extern struct {
    wLanguage: c_ushort,
    wCountry: c_ushort,
    wCodePage: c_ushort,
};
pub const LC_ID = struct_tagLC_ID;
pub const LPLC_ID = [*c]struct_tagLC_ID;
pub extern fn _memccpy(_Dst: ?*anyopaque,
_Src: ?*const anyopaque, _Val: c_int,
_MaxCount: usize) ?*anyopaque;
pub extern fn memchr(_Buf: ?*const anyopaque, _Val: c_int, _MaxCount: usize) ?*anyopaque;
pub extern fn _memicmp(_Buf1: ?*const anyopaque, _Buf2: ?*const anyopaque, _Size: usize) c_int;
pub extern fn _memicmp_l(_Buf1: ?*const
anyopaque, _Buf2: ?*const anyopaque,
_Size: usize, _Locale: _locale_t)
c_int;
pub extern fn memcmp(_Buf1: ?*const anyopaque, _Buf2: ?*const anyopaque, _Size: usize) c_int;
pub extern fn memcpy(noalias _Dst:
?*anyopaque, noalias _Src: ?*const
anyopaque, _Size: usize) ?*anyopaque;
pub extern fn memcpy_s(_dest: ?*anyopaque,
_numberOfElements: usize, _src: ?*const
anyopaque, _count: usize) errno_t;
pub extern fn mempcpy(_Dst: ?*anyopaque, _Src: ?*const anyopaque, _Size: usize) ?*anyopaque;
pub extern fn memset(_Dst: ?*anyopaque, _Val: c_int, _Size: usize) ?*anyopaque;
pub extern fn memccpy(_Dst: ?*anyopaque,
_Src: ?*const anyopaque, _Val: c_int,
_Size: usize) ?*anyopaque;
pub extern fn memicmp(_Buf1: ?*const anyopaque, _Buf2: ?*const anyopaque, _Size: usize) c_int;
pub extern fn _strset(_Str: [*c]u8, _Val: c_int) [*c]u8;
pub extern fn _strset_l(_Str: [*c]u8, _Val: c_int, _Locale: _locale_t) [*c]u8;
pub extern fn strcpy(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8) [*c]u8;
pub extern fn strcat(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8) [*c]u8;
pub fn strcmp(zb_a: [*c]const u8, zb_b: [*c]const u8) c_int {
    return zibra_libc.zb_strcmp(zb_a, zb_b);
}
pub fn strlen(zb_s: [*c]const u8) usize {
    return zibra_libc.zb_strlen(zb_s);
}
pub extern fn strnlen(_Str: [*c]const u8, _MaxCount: usize) usize;
pub extern fn memmove(_Dst: ?*anyopaque, _Src: ?*const anyopaque, _Size: usize) ?*anyopaque;
pub extern fn _strdup(_Src: [*c]const u8) [*c]u8;
pub fn strchr(zb_s: [*c]const u8, zb_c: c_int) [*c]u8 {
    return zibra_libc.zb_strchr(zb_s, zb_c);
}
pub extern fn _stricmp(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _strcmpi(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _stricmp_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _Locale: _locale_t) c_int;
pub extern fn strcoll(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _strcoll_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _Locale: _locale_t) c_int;
pub extern fn _stricoll(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _stricoll_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _Locale: _locale_t) c_int;
pub extern fn _strncoll(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _strncoll_l(_Str1:
[*c]const u8, _Str2: [*c]const u8,
_MaxCount: usize, _Locale: _locale_t)
c_int;
pub extern fn _strnicoll(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _strnicoll_l(_Str1:
[*c]const u8, _Str2: [*c]const u8,
_MaxCount: usize, _Locale: _locale_t)
c_int;
pub extern fn strcspn(_Str: [*c]const u8, _Control: [*c]const u8) usize;
pub extern fn _strerror(_ErrMsg: [*c]const u8) [*c]u8;
pub extern fn strerror(c_int) [*c]u8;
pub extern fn _strlwr(_String: [*c]u8) [*c]u8;
pub extern fn strlwr_l(_String: [*c]u8, _Locale: _locale_t) [*c]u8;
pub extern fn strncat(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8, _Count: usize) [*c]u8;
pub fn strncmp(zb_a: [*c]const u8, zb_b: [*c]const u8, zb_n: usize) c_int {
    return zibra_libc.zb_strncmp(zb_a, zb_b, zb_n);
}
pub extern fn _strnicmp(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _strnicmp_l(_Str1:
[*c]const u8, _Str2: [*c]const u8,
_MaxCount: usize, _Locale: _locale_t)
c_int;
pub fn strncpy(noalias zb_dest: [*c]u8, noalias zb_src: [*c]const u8, zb_n: usize) [*c]u8 {
    return zibra_libc.zb_strncpy(zb_dest, zb_src, zb_n);
}
pub extern fn _strnset(_Str: [*c]u8, _Val: c_int, _MaxCount: usize) [*c]u8;
pub extern fn _strnset_l(str: [*c]u8, c: c_int, count: usize, _Locale: _locale_t) [*c]u8;
pub extern fn strpbrk(_Str: [*c]const u8, _Control: [*c]const u8) [*c]u8;
pub extern fn strrchr(_Str: [*c]const u8, _Ch: c_int) [*c]u8;
pub extern fn _strrev(_Str: [*c]u8) [*c]u8;
pub extern fn strspn(_Str: [*c]const u8, _Control: [*c]const u8) usize;
pub fn strstr(zb_haystack: [*c]const u8, zb_needle: [*c]const u8) [*c]u8 {
    return zibra_libc.zb_strstr(zb_haystack, zb_needle);
}
pub extern fn strtok(noalias _Str: [*c]u8, noalias _Delim: [*c]const u8) [*c]u8;
pub extern fn strtok_r(noalias _Str:
[*c]u8, noalias _Delim: [*c]const
u8, noalias __last: [*c][*c]u8) [*c]u8;
pub extern fn _strupr(_String: [*c]u8) [*c]u8;
pub extern fn _strupr_l(_String: [*c]u8, _Locale: _locale_t) [*c]u8;
pub extern fn strxfrm(noalias _Dst: [*c]u8, noalias _Src: [*c]const u8, _MaxCount: usize) usize;
pub extern fn _strxfrm_l(noalias
_Dst: [*c]u8, noalias _Src: [*c]const
u8, _MaxCount: usize, _Locale: _locale_t)
usize;
pub extern fn strdup(_Src: [*c]const u8) [*c]u8;
pub extern fn strcmpi(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn stricmp(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn strlwr(_Str: [*c]u8) [*c]u8;
pub extern fn strnicmp(_Str1: [*c]const u8, _Str: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn strncasecmp([*c]const u8, [*c]const u8, usize) c_int;
pub extern fn strcasecmp([*c]const u8, [*c]const u8) c_int;
pub extern fn strnset(_Str: [*c]u8, _Val: c_int, _MaxCount: usize) [*c]u8;
pub extern fn strrev(_Str: [*c]u8) [*c]u8;
pub extern fn strset(_Str: [*c]u8, _Val: c_int) [*c]u8;
pub extern fn strupr(_Str: [*c]u8) [*c]u8;
pub extern fn _wcsdup(_Str: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcscat(noalias _Dest: [*c]wchar_t, noalias _Source: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcschr(_Str: [*c]const wchar_t, _Ch: wchar_t) [*c]wchar_t;
pub extern fn wcscmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn wcscpy(noalias _Dest: [*c]wchar_t, noalias _Source: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcscspn(_Str: [*c]const wchar_t, _Control: [*c]const wchar_t) usize;
pub extern fn wcslen(_Str: [*c]const wchar_t) usize;
pub extern fn wcsnlen(_Src: [*c]const wchar_t, _MaxCount: usize) usize;
pub extern fn wcsncat(noalias _Dest:
[*c]wchar_t, noalias _Source: [*c]const
wchar_t, _Count: usize) [*c]wchar_t;
pub extern fn wcsncmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn wcsncpy(noalias _Dest:
[*c]wchar_t, noalias _Source: [*c]const
wchar_t, _Count: usize) [*c]wchar_t;
pub extern fn _wcsncpy_l(noalias
_Dest: [*c]wchar_t, noalias _Source:
[*c]const wchar_t, _Count: usize,
_Locale: _locale_t) [*c]wchar_t;
pub extern fn wcspbrk(_Str: [*c]const wchar_t, _Control: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcsrchr(_Str: [*c]const wchar_t, _Ch: wchar_t) [*c]wchar_t;
pub extern fn wcsspn(_Str: [*c]const wchar_t, _Control: [*c]const wchar_t) usize;
pub extern fn wcsstr(_Str: [*c]const wchar_t, _SubStr: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcstok(noalias _Str:
[*c]wchar_t, noalias _Delim: [*c]const
wchar_t, noalias _Ptr: [*c][*c]wchar_t)
[*c]wchar_t;
pub extern fn _wcstok(noalias _Str: [*c]wchar_t, noalias _Delim: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _wcserror(_ErrNum: c_int) [*c]wchar_t;
pub extern fn __wcserror(_Str: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _wcsicmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn _wcsicmp_l(_Str1: [*c]const
wchar_t, _Str2: [*c]const wchar_t,
_Locale: _locale_t) c_int;
pub extern fn _wcsnicmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn _wcsnicmp_l(_Str1:
[*c]const wchar_t, _Str2: [*c]const
wchar_t, _MaxCount: usize, _Locale:
_locale_t) c_int;
pub extern fn _wcsnset(_Str: [*c]wchar_t, _Val: wchar_t, _MaxCount: usize) [*c]wchar_t;
pub extern fn _wcsrev(_Str: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wcsset(_Str: [*c]wchar_t, _Val: wchar_t) [*c]wchar_t;
pub extern fn _wcslwr(_String: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wcslwr_l(_String: [*c]wchar_t, _Locale: _locale_t) [*c]wchar_t;
pub extern fn _wcsupr(_String: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wcsupr_l(_String: [*c]wchar_t, _Locale: _locale_t) [*c]wchar_t;
pub extern fn wcsxfrm(noalias _Dst:
[*c]wchar_t, noalias _Src: [*c]const
wchar_t, _MaxCount: usize) usize;
pub extern fn _wcsxfrm_l(noalias
_Dst: [*c]wchar_t, noalias _Src:
[*c]const wchar_t, _MaxCount: usize,
_Locale: _locale_t) usize;
pub extern fn wcscoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn _wcscoll_l(_Str1: [*c]const
wchar_t, _Str2: [*c]const wchar_t,
_Locale: _locale_t) c_int;
pub extern fn _wcsicoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn _wcsicoll_l(_Str1:
[*c]const wchar_t, _Str2: [*c]const
wchar_t, _Locale: _locale_t) c_int;
pub extern fn _wcsncoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn _wcsncoll_l(_Str1:
[*c]const wchar_t, _Str2: [*c]const
wchar_t, _MaxCount: usize, _Locale:
_locale_t) c_int;
pub extern fn _wcsnicoll(_Str1: [*c]const
wchar_t, _Str2: [*c]const wchar_t,
_MaxCount: usize) c_int;
pub extern fn _wcsnicoll_l(_Str1:
[*c]const wchar_t, _Str2: [*c]const
wchar_t, _MaxCount: usize, _Locale:
_locale_t) c_int;
pub extern fn wcsdup(_Str: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcsicmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn wcsnicmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn wcsnset(_Str: [*c]wchar_t, _Val: wchar_t, _MaxCount: usize) [*c]wchar_t;
pub extern fn wcsrev(_Str: [*c]wchar_t) [*c]wchar_t;
pub extern fn wcsset(_Str: [*c]wchar_t, _Val: wchar_t) [*c]wchar_t;
pub extern fn wcslwr(_Str: [*c]wchar_t) [*c]wchar_t;
pub extern fn wcsupr(_Str: [*c]wchar_t) [*c]wchar_t;
pub extern fn wcsicoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn _strset_s(_Dst: [*c]u8, _DstSize: usize, _Value: c_int) errno_t;
pub extern fn _strerror_s(_Buf: [*c]u8, _SizeInBytes: usize, _ErrMsg: [*c]const u8) errno_t;
pub extern fn strerror_s(_Buf: [*c]u8, _SizeInBytes: usize, _ErrNum: c_int) errno_t;
pub extern fn _strlwr_s(_Str: [*c]u8, _Size: usize) errno_t;
pub extern fn _strlwr_s_l(_Str: [*c]u8, _Size: usize, _Locale: _locale_t) errno_t;
pub extern fn _strnset_s(_Str: [*c]u8, _Size: usize, _Val: c_int, _MaxCount: usize) errno_t;
pub extern fn _strupr_s(_Str: [*c]u8, _Size: usize) errno_t;
pub extern fn _strupr_s_l(_Str: [*c]u8, _Size: usize, _Locale: _locale_t) errno_t;
pub extern fn strncat_s(_Dst: [*c]u8,
_DstSizeInChars: usize, _Src: [*c]const
u8, _MaxCount: usize) errno_t;
pub extern fn _strncat_s_l(_Dst:
[*c]u8, _DstSizeInChars: usize, _Src:
[*c]const u8, _MaxCount: usize, _Locale:
_locale_t) errno_t;
pub extern fn strcpy_s(_Dst: [*c]u8, _SizeInBytes: rsize_t, _Src: [*c]const u8) errno_t;
pub extern fn strncpy_s(_Dst: [*c]u8,
_DstSizeInChars: usize, _Src: [*c]const
u8, _MaxCount: usize) errno_t;
pub extern fn _strncpy_s_l(_Dst:
[*c]u8, _DstSizeInChars: usize, _Src:
[*c]const u8, _MaxCount: usize, _Locale:
_locale_t) errno_t;
pub extern fn strtok_s(_Str: [*c]u8, _Delim: [*c]const u8, _Context: [*c][*c]u8) [*c]u8;
pub extern fn _strtok_s_l(_Str: [*c]u8,
_Delim: [*c]const u8, _Context: [*c]
[*c]u8, _Locale: _locale_t) [*c]u8;
pub extern fn strcat_s(_Dst: [*c]u8, _SizeInBytes: rsize_t, _Src: [*c]const u8) errno_t;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:185:105:
// warning: cdecl calling convention ignored on inline function
pub inline fn strnlen_s(arg__src: [*c]const u8, arg__count: usize) usize {
    var _src = arg__src;
    _ = &_src;
    var _count = arg__count;
    _ = &_count;
    return if (_src != null) strnlen(_src, _count) else @as(usize, 0);
}
pub extern fn memmove_s(_dest: ?*anyopaque,
_numberOfElements: usize, _src: ?*const
anyopaque, _count: usize) errno_t;
pub extern fn wcstok_s(_Str: [*c]wchar_t,
_Delim: [*c]const wchar_t, _Context:
[*c][*c]wchar_t) [*c]wchar_t;
pub extern fn _wcserror_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _ErrNum: c_int) errno_t;
pub extern fn __wcserror_s(_Buffer:
[*c]wchar_t, _SizeInWords: usize,
_ErrMsg: [*c]const wchar_t) errno_t;
pub extern fn _wcsnset_s(_Dst: [*c]wchar_t,
_DstSizeInWords: usize, _Val: wchar_t,
_MaxCount: usize) errno_t;
pub extern fn _wcsset_s(_Str: [*c]wchar_t, _SizeInWords: usize, _Val: wchar_t) errno_t;
pub extern fn _wcslwr_s(_Str: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wcslwr_s_l(_Str: [*c]wchar_t, _SizeInWords: usize, _Locale: _locale_t) errno_t;
pub extern fn _wcsupr_s(_Str: [*c]wchar_t, _Size: usize) errno_t;
pub extern fn _wcsupr_s_l(_Str: [*c]wchar_t, _Size: usize, _Locale: _locale_t) errno_t;
pub extern fn wcscpy_s(_Dst: [*c]wchar_t, _SizeInWords: rsize_t, _Src: [*c]const wchar_t) errno_t;
pub extern fn wcscat_s(_Dst: [*c]wchar_t, _SizeInWords: rsize_t, _Src: [*c]const wchar_t) errno_t;
pub extern fn wcsncat_s(_Dst: [*c]wchar_t,
_DstSizeInChars: usize, _Src: [*c]const
wchar_t, _MaxCount: usize) errno_t;
pub extern fn _wcsncat_s_l(_Dst:
[*c]wchar_t, _DstSizeInChars: usize,
_Src: [*c]const wchar_t, _MaxCount:
usize, _Locale: _locale_t) errno_t;
pub extern fn wcsncpy_s(_Dst: [*c]wchar_t,
_DstSizeInChars: usize, _Src: [*c]const
wchar_t, _MaxCount: usize) errno_t;
pub extern fn _wcsncpy_s_l(_Dst:
[*c]wchar_t, _DstSizeInChars: usize,
_Src: [*c]const wchar_t, _MaxCount:
usize, _Locale: _locale_t) errno_t;
pub extern fn _wcstok_s_l(_Str: [*c]wchar_t,
_Delim: [*c]const wchar_t, _Context:
[*c][*c]wchar_t, _Locale: _locale_t)
[*c]wchar_t;
pub extern fn _wcsset_s_l(_Str: [*c]wchar_t,
_SizeInChars: usize, _Val: wchar_t,
_Locale: _locale_t) errno_t;
pub extern fn _wcsnset_s_l(_Str:
[*c]wchar_t, _SizeInChars: usize,
_Val: wchar_t, _Count: usize, _Locale:
_locale_t) errno_t;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:207:105:
// warning: cdecl calling convention ignored on inline function
pub inline fn wcsnlen_s(arg__src: [*c]const wchar_t, arg__count: usize) usize {
    var _src = arg__src;
    _ = &_src;
    var _count = arg__count;
    _ = &_count;
    return if (_src != null) wcsnlen(_src, _count) else @as(usize, 0);
}
pub extern fn _getcwd([*c]u8, c_int) [*c]u8;
pub const _fsize_t = c_ulong;
pub const struct__finddata32_t = extern struct {
    attrib: c_uint,
    time_create: __time32_t,
    time_access: __time32_t,
    time_write: __time32_t,
    size: _fsize_t,
    name: [260]u8,
};
pub const struct__finddata32i64_t = extern struct {
    attrib: c_uint,
    time_create: __time32_t,
    time_access: __time32_t,
    time_write: __time32_t,
    size: c_longlong,
    name: [260]u8,
};
pub const struct__finddata64i32_t = extern struct {
    attrib: c_uint,
    time_create: __time64_t,
    time_access: __time64_t,
    time_write: __time64_t,
    size: _fsize_t,
    name: [260]u8,
};
pub const struct___finddata64_t = extern struct {
    attrib: c_uint,
    time_create: __time64_t,
    time_access: __time64_t,
    time_write: __time64_t,
    size: c_longlong,
    name: [260]u8,
};
pub const struct__wfinddata32_t = extern struct {
    attrib: c_uint,
    time_create: __time32_t,
    time_access: __time32_t,
    time_write: __time32_t,
    size: _fsize_t,
    name: [260]wchar_t,
};
pub const struct__wfinddata32i64_t = extern struct {
    attrib: c_uint,
    time_create: __time32_t,
    time_access: __time32_t,
    time_write: __time32_t,
    size: c_longlong,
    name: [260]wchar_t,
};
pub const struct__wfinddata64i32_t = extern struct {
    attrib: c_uint,
    time_create: __time64_t,
    time_access: __time64_t,
    time_write: __time64_t,
    size: _fsize_t,
    name: [260]wchar_t,
};
pub const struct__wfinddata64_t = extern struct {
    attrib: c_uint,
    time_create: __time64_t,
    time_access: __time64_t,
    time_write: __time64_t,
    size: c_longlong,
    name: [260]wchar_t,
};
pub const _off_t = c_long;
pub const off32_t = c_long;
pub const _off64_t = c_longlong;
pub const off64_t = c_longlong;
pub const off_t = off32_t;
pub extern fn _access(_Filename: [*c]const u8, _AccessMode: c_int) c_int;
pub extern fn _access_s(_Filename: [*c]const u8, _AccessMode: c_int) errno_t;
pub extern fn _chmod(_Filename: [*c]const u8, _Mode: c_int) c_int;
pub extern fn _chsize(_FileHandle: c_int, _Size: c_long) c_int;
pub extern fn _chsize_s(_FileHandle: c_int, _Size: c_longlong) errno_t;
pub extern fn _close(_FileHandle: c_int) c_int;
pub extern fn _commit(_FileHandle: c_int) c_int;
pub extern fn _creat(_Filename: [*c]const u8, _PermissionMode: c_int) c_int;
pub extern fn _dup(_FileHandle: c_int) c_int;
pub extern fn _dup2(_FileHandleSrc: c_int, _FileHandleDst: c_int) c_int;
pub extern fn _eof(_FileHandle: c_int) c_int;
pub extern fn _filelength(_FileHandle: c_int) c_long;
pub extern fn _findfirst32(_Filename: [*c]const u8, _FindData: [*c]struct__finddata32_t) isize;
pub extern fn _findnext32(_FindHandle: isize, _FindData: [*c]struct__finddata32_t) c_int;
pub extern fn _findclose(_FindHandle: isize) c_int;
pub extern fn _isatty(_FileHandle: c_int) c_int;
pub extern fn _locking(_FileHandle: c_int, _LockMode: c_int, _NumOfBytes: c_long) c_int;
pub extern fn _lseek(_FileHandle: c_int, _Offset: c_long, _Origin: c_int) c_long;
pub extern fn lseek64(fd: c_int, offset: _off64_t, whence: c_int) _off64_t;
pub extern fn _mktemp(_TemplateName: [*c]u8) [*c]u8;
pub extern fn _mktemp_s(_TemplateName: [*c]u8, _Size: usize) errno_t;
pub extern fn _pipe(_PtHandles: [*c]c_int, _PipeSize: c_uint, _TextMode: c_int) c_int;
pub extern fn _read(_FileHandle: c_int, _DstBuf: ?*anyopaque, _MaxCharCount: c_uint) c_int;
pub extern fn remove(_Filename: [*c]const u8) c_int;
pub extern fn rename(_OldFilename: [*c]const u8, _NewFilename: [*c]const u8) c_int;
pub extern fn _unlink(_Filename: [*c]const u8) c_int;
pub extern fn unlink(_Filename: [*c]const u8) c_int;
pub extern fn _setmode(_FileHandle: c_int, _Mode: c_int) c_int;
pub extern fn _tell(_FileHandle: c_int) c_long;
pub extern fn _umask(_Mode: c_int) c_int;
pub extern fn _umask_s(_NewMode: c_int, _OldMode: [*c]c_int) errno_t;
pub extern fn _write(_FileHandle: c_int, _Buf: ?*const anyopaque, _MaxCharCount: c_uint) c_int;
pub extern fn _filelengthi64(_FileHandle: c_int) c_longlong;
pub extern fn _findfirst32i64(_Filename:
[*c]const u8, _FindData: [*c]struct__finddata32i64_t)
isize;
pub extern fn _findfirst64(_Filename: [*c]const u8, _FindData: [*c]struct___finddata64_t) isize;
pub extern fn _findfirst64i32(_Filename:
[*c]const u8, _FindData: [*c]struct__finddata64i32_t)
isize;
pub extern fn _findnext32i64(_FindHandle: isize, _FindData: [*c]struct__finddata32i64_t) c_int;
pub extern fn _findnext64(_FindHandle: isize, _FindData: [*c]struct___finddata64_t) c_int;
pub extern fn _findnext64i32(_FindHandle: isize, _FindData: [*c]struct__finddata64i32_t) c_int;
pub extern fn _lseeki64(_FileHandle: c_int, _Offset: c_longlong, _Origin: c_int) c_longlong;
pub extern fn _telli64(_FileHandle: c_int) c_longlong;
pub extern fn chdir([*c]const u8) c_int;
pub extern fn getcwd([*c]u8, c_int) [*c]u8;
pub extern fn mkdir([*c]const u8) c_int;
pub extern fn mktemp([*c]u8) [*c]u8;
pub extern fn rmdir([*c]const u8) c_int;
pub extern fn chmod([*c]const u8, c_int) c_int;
pub extern fn _sopen_s(_FileHandle:
[*c]c_int, _Filename: [*c]const u8,
_OpenFlag: c_int, _ShareFlag: c_int,
_PermissionMode: c_int) errno_t;
pub extern fn _open(_Filename: [*c]const u8, _OpenFlag: c_int, ...) c_int;
pub extern fn _sopen(_Filename: [*c]const u8, _OpenFlag: c_int, _ShareFlag: c_int, ...) c_int;
pub extern fn _waccess(_Filename: [*c]const wchar_t, _AccessMode: c_int) c_int;
pub extern fn _waccess_s(_Filename: [*c]const wchar_t, _AccessMode: c_int) errno_t;
pub extern fn _wchmod(_Filename: [*c]const wchar_t, _Mode: c_int) c_int;
pub extern fn _wcreat(_Filename: [*c]const wchar_t, _PermissionMode: c_int) c_int;
pub extern fn _wfindfirst32(_Filename:
[*c]const wchar_t, _FindData: [*c]struct__wfinddata32_t)
isize;
pub extern fn _wfindnext32(_FindHandle: isize, _FindData: [*c]struct__wfinddata32_t) c_int;
pub extern fn _wunlink(_Filename: [*c]const wchar_t) c_int;
pub extern fn _wrename(_OldFilename: [*c]const wchar_t, _NewFilename: [*c]const wchar_t) c_int;
pub extern fn _wmktemp(_TemplateName: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wmktemp_s(_TemplateName: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wfindfirst32i64(_Filename:
[*c]const wchar_t, _FindData: [*c]struct__wfinddata32i64_t)
isize;
pub extern fn _wfindfirst64i32(_Filename:
[*c]const wchar_t, _FindData: [*c]struct__wfinddata64i32_t)
isize;
pub extern fn _wfindfirst64(_Filename:
[*c]const wchar_t, _FindData: [*c]struct__wfinddata64_t)
isize;
pub extern fn _wfindnext32i64(_FindHandle: isize, _FindData: [*c]struct__wfinddata32i64_t) c_int;
pub extern fn _wfindnext64i32(_FindHandle: isize, _FindData: [*c]struct__wfinddata64i32_t) c_int;
pub extern fn _wfindnext64(_FindHandle: isize, _FindData: [*c]struct__wfinddata64_t) c_int;
pub extern fn _wsopen_s(_FileHandle:
[*c]c_int, _Filename: [*c]const wchar_t,
_OpenFlag: c_int, _ShareFlag: c_int,
_PermissionFlag: c_int) errno_t;
pub extern fn _wopen(_Filename: [*c]const wchar_t, _OpenFlag: c_int, ...) c_int;
pub extern fn _wsopen(_Filename: [*c]const wchar_t, _OpenFlag: c_int, _ShareFlag: c_int, ...) c_int;
pub extern fn __lock_fhandle(_Filehandle: c_int) c_int;
pub extern fn _unlock_fhandle(_Filehandle: c_int) void;
pub extern fn _get_osfhandle(_FileHandle: c_int) isize;
pub extern fn _open_osfhandle(_OSFileHandle: isize, _Flags: c_int) c_int;
pub extern fn access(_Filename: [*c]const u8, _AccessMode: c_int) c_int;
pub extern fn chsize(_FileHandle: c_int, _Size: c_long) c_int;
pub extern fn close(_FileHandle: c_int) c_int;
pub extern fn creat(_Filename: [*c]const u8, _PermissionMode: c_int) c_int;
pub extern fn creat64(_Filename: [*c]const u8, _PermissionMode: c_int) c_int;
pub extern fn dup(_FileHandle: c_int) c_int;
pub extern fn dup2(_FileHandleSrc: c_int, _FileHandleDst: c_int) c_int;
pub extern fn eof(_FileHandle: c_int) c_int;
pub extern fn filelength(_FileHandle: c_int) c_long;
pub extern fn isatty(_FileHandle: c_int) c_int;
pub extern fn locking(_FileHandle: c_int, _LockMode: c_int, _NumOfBytes: c_long) c_int;
pub extern fn lseek(_FileHandle: c_int, _Offset: off_t, _Origin: c_int) off_t;
pub extern fn open(_Filename: [*c]const u8, _OpenFlag: c_int, ...) c_int;
pub extern fn open64(_Filename: [*c]const u8, _OpenFlag: c_int, ...) c_int;
pub extern fn read(_FileHandle: c_int, _DstBuf: ?*anyopaque, _MaxCharCount: c_uint) c_int;
pub extern fn setmode(_FileHandle: c_int, _Mode: c_int) c_int;
pub extern fn sopen(_Filename: [*c]const u8, _OpenFlag: c_int, _ShareFlag: c_int, ...) c_int;
pub extern fn tell(_FileHandle: c_int) c_long;
pub extern fn umask(_Mode: c_int) c_int;
pub extern fn write(_Filehandle: c_int, _Buf: ?*const anyopaque, _MaxCharCount: c_uint) c_int;
pub extern fn __local_stdio_printf_options() [*c]c_ulonglong;
pub extern fn __local_stdio_scanf_options() [*c]c_ulonglong;
pub const struct__iobuf = extern struct {
    _Placeholder: ?*anyopaque,
    pub const __mingw_fscanf = __root.__mingw_fscanf;
    pub const __mingw_vfscanf = __root.__mingw_vfscanf;
    pub const __mingw_fprintf = __root.__mingw_fprintf;
    pub const __mingw_vfprintf = __root.__mingw_vfprintf;
    pub const __ms_fscanf = __root.__ms_fscanf;
    pub const __ms_vfscanf = __root.__ms_vfscanf;
    pub const __ms_fprintf = __root.__ms_fprintf;
    pub const __ms_vfprintf = __root.__ms_vfprintf;
    pub const fprintf = __root.fprintf;
    pub const vfprintf = __root.vfprintf;
    pub const fscanf = __root.fscanf;
    pub const vfscanf = __root.vfscanf;
    pub const _filbuf = __root._filbuf;
    pub const clearerr = __root.clearerr;
    pub const fclose = __root.fclose;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const fflush = __root.fflush;
    pub const fgetc = __root.fgetc;
    pub const fgetpos = __root.fgetpos;
    pub const fgetpos64 = __root.fgetpos64;
    pub const _fileno = __root._fileno;
    pub const fsetpos = __root.fsetpos;
    pub const fsetpos64 = __root.fsetpos64;
    pub const fseek = __root.fseek;
    pub const ftell = __root.ftell;
    pub const _fseeki64 = __root._fseeki64;
    pub const _ftelli64 = __root._ftelli64;
    pub const fseeko = __root.fseeko;
    pub const fseeko64 = __root.fseeko64;
    pub const ftello = __root.ftello;
    pub const ftello64 = __root.ftello64;
    pub const getc = __root.getc;
    pub const _getw = __root._getw;
    pub const _pclose = __root._pclose;
    pub const rewind = __root.rewind;
    pub const setbuf = __root.setbuf;
    pub const setvbuf = __root.setvbuf;
    pub const __mingw_fwscanf = __root.__mingw_fwscanf;
    pub const __mingw_vfwscanf = __root.__mingw_vfwscanf;
    pub const __mingw_fwprintf = __root.__mingw_fwprintf;
    pub const __mingw_vfwprintf = __root.__mingw_vfwprintf;
    pub const __ms_fwscanf = __root.__ms_fwscanf;
    pub const __ms_vfwscanf = __root.__ms_vfwscanf;
    pub const __ms_fwprintf = __root.__ms_fwprintf;
    pub const __ms_vfwprintf = __root.__ms_vfwprintf;
    pub const fwscanf = __root.fwscanf;
    pub const vfwscanf = __root.vfwscanf;
    pub const fwprintf = __root.fwprintf;
    pub const vfwprintf = __root.vfwprintf;
    pub const fgetwc = __root.fgetwc;
    pub const getwc = __root.getwc;
    pub const _fgetwc_nolock = __root._fgetwc_nolock;
    pub const _fgetc_nolock = __root._fgetc_nolock;
    pub const _getc_nolock = __root._getc_nolock;
    pub const _lock_file = __root._lock_file;
    pub const _unlock_file = __root._unlock_file;
    pub const _fclose_nolock = __root._fclose_nolock;
    pub const _fflush_nolock = __root._fflush_nolock;
    pub const _fseek_nolock = __root._fseek_nolock;
    pub const _ftell_nolock = __root._ftell_nolock;
    pub const _fseeki64_nolock = __root._fseeki64_nolock;
    pub const _ftelli64_nolock = __root._ftelli64_nolock;
    pub const fileno = __root.fileno;
    pub const getw = __root.getw;
    pub const clearerr_s = __root.clearerr_s;
    pub const _vfscanf_s_l = __root._vfscanf_s_l;
    pub const vfscanf_s = __root.vfscanf_s;
    pub const _fscanf_s_l = __root._fscanf_s_l;
    pub const __zibra_va__fscanf_s_l = __root.__zibra_va__fscanf_s_l;
    pub const fscanf_s = __root.fscanf_s;
    pub const __zibra_va_fscanf_s = __root.__zibra_va_fscanf_s;
    pub const _vfscanf_l = __root._vfscanf_l;
    pub const _fscanf_l = __root._fscanf_l;
    pub const __zibra_va__fscanf_l = __root.__zibra_va__fscanf_l;
    pub const _vfprintf_s_l = __root._vfprintf_s_l;
    pub const vfprintf_s = __root.vfprintf_s;
    pub const _fprintf_s_l = __root._fprintf_s_l;
    pub const __zibra_va__fprintf_s_l = __root.__zibra_va__fprintf_s_l;
    pub const fprintf_s = __root.fprintf_s;
    pub const __zibra_va_fprintf_s = __root.__zibra_va_fprintf_s;
    pub const _vfprintf_p_l = __root._vfprintf_p_l;
    pub const _vfprintf_p = __root._vfprintf_p;
    pub const _fprintf_p_l = __root._fprintf_p_l;
    pub const __zibra_va__fprintf_p_l = __root.__zibra_va__fprintf_p_l;
    pub const _fprintf_p = __root._fprintf_p;
    pub const __zibra_va__fprintf_p = __root.__zibra_va__fprintf_p;
    pub const _vfprintf_l = __root._vfprintf_l;
    pub const _fprintf_l = __root._fprintf_l;
    pub const __zibra_va__fprintf_l = __root.__zibra_va__fprintf_l;
    pub const _vfwscanf_s_l = __root._vfwscanf_s_l;
    pub const vfwscanf_s = __root.vfwscanf_s;
    pub const _fwscanf_s_l = __root._fwscanf_s_l;
    pub const __zibra_va__fwscanf_s_l = __root.__zibra_va__fwscanf_s_l;
    pub const fwscanf_s = __root.fwscanf_s;
    pub const __zibra_va_fwscanf_s = __root.__zibra_va_fwscanf_s;
    pub const _vfwprintf_s_l = __root._vfwprintf_s_l;
    pub const vfwprintf_s = __root.vfwprintf_s;
    pub const _fwprintf_s_l = __root._fwprintf_s_l;
    pub const __zibra_va__fwprintf_s_l = __root.__zibra_va__fwprintf_s_l;
    pub const fwprintf_s = __root.fwprintf_s;
    pub const __zibra_va_fwprintf_s = __root.__zibra_va_fwprintf_s;
    pub const show_line = __root.show_line;
    pub const prep_prog = __root.prep_prog;
    pub const show_error = __root.show_error;
    pub const what_type = __root.what_type;
    pub const filbuf = __root._filbuf;
    pub const fseeki64 = __root._fseeki64;
    pub const ftelli64 = __root._ftelli64;
    pub const pclose = __root._pclose;
    pub const nolock = __root._fgetwc_nolock;
    pub const file = __root._lock_file;
    pub const s = __root.clearerr_s;
    pub const l = __root._vfscanf_s_l;
    pub const p = __root._vfprintf_p;
    pub const line = __root.show_line;
    pub const prog = __root.prep_prog;
    pub const @"error" = __root.show_error;
    pub const @"type" = __root.what_type;
};
pub const FILE = struct__iobuf;
pub extern fn __acrt_iob_func(index: c_uint) [*c]FILE;
pub extern fn __iob_func() [*c]FILE;
pub const fpos_t = c_longlong;
pub extern fn __mingw_sscanf(noalias _Src: [*c]const u8, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __mingw_vsscanf(noalias
_Str: [*c]const u8, noalias Format:
[*c]const u8, argp: va_list) c_int;
pub extern fn __mingw_scanf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __mingw_vscanf(noalias Format: [*c]const u8, argp: va_list) c_int;
pub extern fn __mingw_fscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __mingw_vfscanf(noalias
fp: [*c]FILE, noalias Format: [*c]const
u8, argp: va_list) c_int;
pub extern fn __mingw_vsnprintf(noalias
_DstBuf: [*c]u8, _MaxCount: usize,
noalias _Format: [*c]const u8, _ArgList:
va_list) c_int;
pub extern fn __mingw_snprintf(noalias
s: [*c]u8, n: usize, noalias format:
[*c]const u8, ...) c_int;
pub extern fn __mingw_printf(noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vprintf(noalias [*c]const u8, va_list) c_int;
pub extern fn __mingw_fprintf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vfprintf(noalias [*c]FILE, noalias [*c]const u8, va_list) c_int;
pub extern fn __mingw_sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vsprintf(noalias [*c]u8, noalias [*c]const u8, va_list) c_int;
pub extern fn __mingw_asprintf(noalias [*c][*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vasprintf(noalias [*c][*c]u8, noalias [*c]const u8, va_list) c_int;
pub const __ms_sscanf =
@extern(*const fn (noalias _Src:
[*c]const u8, noalias _Format: [*c]const
u8, ...) callconv(.c) c_int, .{ .name
= "sscanf" });
pub const __ms_vsscanf =
@extern(*const fn (noalias _Str:
[*c]const u8, noalias _Format: [*c]const
u8, argp: va_list) callconv(.c) c_int,
.{ .name = "vsscanf" });
pub const __ms_scanf =
@extern(*const fn (noalias _Format:
[*c]const u8, ...) callconv(.c) c_int,
.{ .name = "scanf" });
pub const __ms_vscanf =
@extern(*const fn (noalias _Format:
[*c]const u8, argp: va_list) callconv(.c)
c_int, .{ .name = "vscanf" });
pub const __ms_fscanf =
@extern(*const fn (noalias _File:
[*c]FILE, noalias _Format: [*c]const
u8, ...) callconv(.c) c_int, .{ .name
= "fscanf" });
pub const __ms_vfscanf =
@extern(*const fn (noalias _File:
[*c]FILE, noalias _Format: [*c]const
u8, argp: va_list) callconv(.c) c_int,
.{ .name = "vfscanf" });
pub const __ms_printf =
@extern(*const fn (noalias [*c]const
u8, ...) callconv(.c) c_int, .{ .name
= "printf" });
pub const __ms_vprintf =
@extern(*const fn (noalias [*c]const
u8, va_list) callconv(.c) c_int,
.{ .name = "vprintf" });
pub const __ms_fprintf =
@extern(*const fn (noalias [*c]FILE,
noalias [*c]const u8, ...) callconv(.c)
c_int, .{ .name = "fprintf" });
pub const __ms_vfprintf =
@extern(*const fn (noalias [*c]FILE,
noalias [*c]const u8, va_list) callconv(.c)
c_int, .{ .name = "vfprintf" });
pub const __ms_sprintf =
@extern(*const fn (noalias [*c]u8,
noalias [*c]const u8, ...) callconv(.c)
c_int, .{ .name = "sprintf" });
pub const __ms_vsprintf =
@extern(*const fn (noalias [*c]u8,
noalias [*c]const u8, va_list) callconv(.c)
c_int, .{ .name = "vsprintf" });
pub const __ms_snprintf =
@extern(*const fn (noalias [*c]u8,
usize, noalias [*c]const u8, ...)
callconv(.c) c_int, .{ .name = "snprintf"
});
pub const __ms_vsnprintf =
@extern(*const fn (noalias [*c]u8,
usize, noalias [*c]const u8, va_list)
callconv(.c) c_int, .{ .name = "vsnprintf"
});
pub extern fn __stdio_common_vsprintf(options:
c_ulonglong, str: [*c]u8, len: usize,
format: [*c]const u8, locale: _locale_t,
valist: va_list) c_int;
pub extern fn __stdio_common_vfprintf(options:
c_ulonglong, file: [*c]FILE, format:
[*c]const u8, locale: _locale_t,
valist: va_list) c_int;
pub extern fn __stdio_common_vsscanf(options:
c_ulonglong, input: [*c]const u8,
length: usize, format: [*c]const
u8, locale: _locale_t, valist: va_list)
c_int;
pub extern fn __stdio_common_vfscanf(options:
c_ulonglong, file: [*c]FILE, format:
[*c]const u8, locale: _locale_t,
valist: va_list) c_int;
pub extern fn fprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn printf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias _Dest: [*c]u8, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn vfprintf(noalias _File:
[*c]FILE, noalias _Format: [*c]const
u8, _ArgList: va_list) c_int;
pub extern fn vprintf(noalias _Format: [*c]const u8, _ArgList: va_list) c_int;
pub extern fn vsprintf(noalias _Dest: [*c]u8, noalias _Format: [*c]const u8, _Args: va_list) c_int;
pub extern fn fscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn scanf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias _Src: [*c]const u8, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn vfscanf(__stream: [*c]FILE,
__format: [*c]const u8, __local_argv:
__builtin_va_list) c_int;
pub extern fn vsscanf(noalias __source:
[*c]const u8, noalias __format: [*c]const
u8, __local_argv: __builtin_va_list)
c_int;
pub extern fn vscanf(__format: [*c]const u8, __local_argv: __builtin_va_list) c_int;
pub extern fn _filbuf(_File: [*c]FILE) c_int;
pub extern fn _flsbuf(_Ch: c_int, _File: [*c]FILE) c_int;
pub extern fn _fsopen(_Filename: [*c]const u8, _Mode: [*c]const u8, _ShFlag: c_int) [*c]FILE;
pub extern fn clearerr(_File: [*c]FILE) void;
pub extern fn fclose(_File: [*c]FILE) c_int;
pub extern fn _fcloseall() c_int;
pub extern fn _fdopen(_FileHandle: c_int, _Mode: [*c]const u8) [*c]FILE;
pub extern fn feof(_File: [*c]FILE) c_int;
pub extern fn ferror(_File: [*c]FILE) c_int;
pub extern fn fflush(_File: [*c]FILE) c_int;
pub extern fn fgetc(_File: [*c]FILE) c_int;
pub extern fn _fgetchar() c_int;
pub extern fn fgetpos(noalias _File: [*c]FILE, noalias _Pos: [*c]fpos_t) c_int;
pub extern fn fgetpos64(noalias _File: [*c]FILE, noalias _Pos: [*c]fpos_t) c_int;
pub extern fn fgets(noalias _Buf: [*c]u8, _MaxCount: c_int, noalias _File: [*c]FILE) [*c]u8;
pub extern fn _fileno(_File: [*c]FILE) c_int;
pub extern fn _tempnam(_DirName: [*c]const u8, _FilePrefix: [*c]const u8) [*c]u8;
pub extern fn _flushall() c_int;
pub extern fn fopen(noalias _Filename: [*c]const u8, noalias _Mode: [*c]const u8) [*c]FILE;
pub extern fn fopen64(noalias filename: [*c]const u8, noalias mode: [*c]const u8) [*c]FILE;
pub extern fn fputc(_Ch: c_int, _File: [*c]FILE) c_int;
pub extern fn _fputchar(_Ch: c_int) c_int;
pub extern fn fputs(noalias _Str: [*c]const u8, noalias _File: [*c]FILE) c_int;
pub extern fn fread(noalias _DstBuf:
?*anyopaque, _ElementSize: usize,
_Count: usize, noalias _File: [*c]FILE)
usize;
pub extern fn freopen(noalias _Filename:
[*c]const u8, noalias _Mode: [*c]const
u8, noalias _File: [*c]FILE) [*c]FILE;
pub extern fn freopen64(noalias _Filename:
[*c]const u8, noalias _Mode: [*c]const
u8, noalias _File: [*c]FILE) [*c]FILE;
pub extern fn fsetpos(_File: [*c]FILE, _Pos: [*c]const fpos_t) c_int;
pub extern fn fsetpos64(_File: [*c]FILE, _Pos: [*c]const fpos_t) c_int;
pub extern fn fseek(_File: [*c]FILE, _Offset: c_long, _Origin: c_int) c_int;
pub extern fn ftell(_File: [*c]FILE) c_long;
pub extern fn _fseeki64(_File: [*c]FILE, _Offset: c_longlong, _Origin: c_int) c_int;
pub extern fn _ftelli64(_File: [*c]FILE) c_longlong;
pub extern fn fseeko(_File: [*c]FILE, _Offset: _off_t, _Origin: c_int) c_int;
pub extern fn fseeko64(_File: [*c]FILE, _Offset: _off64_t, _Origin: c_int) c_int;
pub extern fn ftello(_File: [*c]FILE) _off_t;
pub extern fn ftello64(_File: [*c]FILE) _off64_t;
pub extern fn fwrite(noalias _Str:
?*const anyopaque, _Size: usize,
_Count: usize, noalias _File: [*c]FILE)
usize;
pub extern fn getc(_File: [*c]FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn _getmaxstdio() c_int;
pub extern fn gets(_Buffer: [*c]u8) [*c]u8;
pub extern fn _getw(_File: [*c]FILE) c_int;
pub extern fn perror(_ErrMsg: [*c]const u8) void;
pub extern fn _pclose(_File: [*c]FILE) c_int;
pub extern fn _popen(_Command: [*c]const u8, _Mode: [*c]const u8) [*c]FILE;
pub extern fn putc(_Ch: c_int, _File: [*c]FILE) c_int;
pub extern fn putchar(_Ch: c_int) c_int;
pub extern fn puts(_Str: [*c]const u8) c_int;
pub extern fn _putw(_Word: c_int, _File: [*c]FILE) c_int;
pub extern fn rewind(_File: [*c]FILE) void;
pub extern fn _rmtmp() c_int;
pub extern fn setbuf(noalias _File: [*c]FILE, noalias _Buffer: [*c]u8) void;
pub extern fn _setmaxstdio(_Max: c_int) c_int;
pub extern fn _set_output_format(_Format: c_uint) c_uint;
pub extern fn _get_output_format() c_uint;
pub extern fn setvbuf(noalias _File:
[*c]FILE, noalias _Buf: [*c]u8, _Mode:
c_int, _Size: usize) c_int;
pub extern fn _scprintf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn _snscanf(noalias _Src:
[*c]const u8, _MaxCount: usize, noalias
_Format: [*c]const u8, ...) c_int;
pub extern fn _vscprintf(noalias _Format: [*c]const u8, _ArgList: va_list) c_int;
pub extern fn tmpfile() [*c]FILE;
pub extern fn tmpfile64() [*c]FILE;
pub extern fn tmpnam(_Buffer: [*c]u8) [*c]u8;
pub extern fn ungetc(_Ch: c_int, _File: [*c]FILE) c_int;
pub extern fn _vsnprintf(noalias
_Dest: [*c]u8, _Count: usize, noalias
_Format: [*c]const u8, _Args: va_list)
c_int;
pub extern fn _snprintf(noalias _Dest:
[*c]u8, _Count: usize, noalias _Format:
[*c]const u8, ...) c_int;
pub extern fn vsnprintf(noalias __stream:
[*c]u8, __n: usize, noalias __format:
[*c]const u8, __local_argv: va_list)
c_int;
pub extern fn snprintf(noalias __stream:
[*c]u8, __n: usize, noalias __format:
[*c]const u8, ...) c_int;
pub extern fn _set_printf_count_output(_Value: c_int) c_int;
pub extern fn _get_printf_count_output() c_int;
pub extern fn __mingw_swscanf(noalias
_Src: [*c]const wchar_t, noalias
_Format: [*c]const wchar_t, ...)
c_int;
pub extern fn __mingw_vswscanf(noalias
_Str: [*c]const wchar_t, noalias
Format: [*c]const wchar_t, argp:
va_list) c_int;
pub extern fn __mingw_wscanf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vwscanf(noalias Format: [*c]const wchar_t, argp: va_list) c_int;
pub extern fn __mingw_fwscanf(noalias
_File: [*c]FILE, noalias _Format:
[*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vfwscanf(noalias
fp: [*c]FILE, noalias Format: [*c]const
wchar_t, argp: va_list) c_int;
pub extern fn __mingw_fwprintf(noalias
_File: [*c]FILE, noalias _Format:
[*c]const wchar_t, ...) c_int;
pub extern fn __mingw_wprintf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vfwprintf(noalias
_File: [*c]FILE, noalias _Format:
[*c]const wchar_t, _ArgList: va_list)
c_int;
pub extern fn __mingw_vwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn __mingw_snwprintf(noalias
s: [*c]wchar_t, n: usize, noalias
format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vsnwprintf(noalias
[*c]wchar_t, usize, noalias [*c]const
wchar_t, va_list) c_int;
pub extern fn __mingw_swprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vswprintf(noalias
[*c]wchar_t, usize, noalias [*c]const
wchar_t, va_list) c_int;
pub const __ms_swscanf =
@extern(*const fn (noalias _Src:
[*c]const wchar_t, noalias _Format:
[*c]const wchar_t, ...) callconv(.c)
c_int, .{ .name = "swscanf" });
pub const __ms_vswscanf =
@extern(*const fn (noalias _Src:
[*c]const wchar_t, noalias _Format:
[*c]const wchar_t, va_list) callconv(.c)
c_int, .{ .name = "vswscanf" });
pub const __ms_wscanf =
@extern(*const fn (noalias _Format:
[*c]const wchar_t, ...) callconv(.c)
c_int, .{ .name = "wscanf" });
pub const __ms_vwscanf =
@extern(*const fn (noalias _Format:
[*c]const wchar_t, va_list) callconv(.c)
c_int, .{ .name = "vwscanf" });
pub const __ms_fwscanf =
@extern(*const fn (noalias _File:
[*c]FILE, noalias _Format: [*c]const
wchar_t, ...) callconv(.c) c_int,
.{ .name = "fwscanf" });
pub const __ms_vfwscanf =
@extern(*const fn (noalias _File:
[*c]FILE, noalias _Format: [*c]const
wchar_t, va_list) callconv(.c) c_int,
.{ .name = "vfwscanf" });
pub extern fn __ms_fwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub const __ms_wprintf =
@extern(*const fn (noalias _Format:
[*c]const wchar_t, ...) callconv(.c)
c_int, .{ .name = "wprintf" });
pub const __ms_vfwprintf =
@extern(*const fn (noalias _File:
[*c]FILE, noalias _Format: [*c]const
wchar_t, _ArgList: va_list) callconv(.c)
c_int, .{ .name = "vfwprintf" });
pub const __ms_vwprintf =
@extern(*const fn (noalias _Format:
[*c]const wchar_t, _ArgList: va_list)
callconv(.c) c_int, .{ .name = "vwprintf"
});
pub const __ms_swprintf =
@extern(*const fn (noalias [*c]wchar_t,
usize, noalias [*c]const wchar_t,
...) callconv(.c) c_int, .{ .name
= "swprintf" });
pub const __ms_vswprintf =
@extern(*const fn (noalias [*c]wchar_t,
usize, noalias [*c]const wchar_t,
va_list) callconv(.c) c_int, .{ .name
= "vswprintf" });
pub const __ms_snwprintf =
@extern(*const fn (noalias [*c]wchar_t,
usize, noalias [*c]const wchar_t,
...) callconv(.c) c_int, .{ .name
= "snwprintf" });
pub const __ms_vsnwprintf =
@extern(*const fn (noalias [*c]wchar_t,
usize, noalias [*c]const wchar_t,
va_list) callconv(.c) c_int, .{ .name
= "vsnwprintf" });
pub extern fn __stdio_common_vswprintf(options:
c_ulonglong, str: [*c]wchar_t, len:
usize, format: [*c]const wchar_t,
locale: _locale_t, valist: va_list)
c_int;
pub extern fn __stdio_common_vfwprintf(options:
c_ulonglong, file: [*c]FILE, format:
[*c]const wchar_t, locale: _locale_t,
valist: va_list) c_int;
pub extern fn __stdio_common_vswscanf(options:
c_ulonglong, input: [*c]const wchar_t,
length: usize, format: [*c]const
wchar_t, locale: _locale_t, valist:
va_list) c_int;
pub extern fn __stdio_common_vfwscanf(options:
c_ulonglong, file: [*c]FILE, format:
[*c]const wchar_t, locale: _locale_t,
valist: va_list) c_int;
pub extern fn fwscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn swscanf(noalias _Src:
[*c]const wchar_t, noalias _Format:
[*c]const wchar_t, ...) c_int;
pub extern fn wscanf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn vfwscanf(__stream:
[*c]FILE, __format: [*c]const wchar_t,
__local_argv: va_list) c_int;
pub extern fn vswscanf(noalias __source:
[*c]const wchar_t, noalias __format:
[*c]const wchar_t, __local_argv:
va_list) c_int;
pub extern fn vwscanf(__format: [*c]const wchar_t, __local_argv: va_list) c_int;
pub extern fn fwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn wprintf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn vfwprintf(noalias _File:
[*c]FILE, noalias _Format: [*c]const
wchar_t, _ArgList: va_list) c_int;
pub extern fn vwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn swprintf(noalias _Dest:
[*c]wchar_t, _Count: usize, noalias
_Format: [*c]const wchar_t, ...)
c_int;
pub extern fn vswprintf(noalias _Dest:
[*c]wchar_t, _Count: usize, noalias
_Format: [*c]const wchar_t, _Args:
va_list) c_int;
pub extern fn snwprintf(noalias s:
[*c]wchar_t, n: usize, noalias format:
[*c]const wchar_t, ...) c_int;
pub extern fn vsnwprintf(noalias
s: [*c]wchar_t, n: usize, noalias
format: [*c]const wchar_t, arg: va_list)
c_int;
pub extern fn _wfsopen(_Filename:
[*c]const wchar_t, _Mode: [*c]const
wchar_t, _ShFlag: c_int) [*c]FILE;
pub extern fn fgetwc(_File: [*c]FILE) wint_t;
pub extern fn _fgetwchar() wint_t;
pub extern fn fputwc(_Ch: wchar_t, _File: [*c]FILE) wint_t;
pub extern fn _fputwchar(_Ch: wchar_t) wint_t;
pub extern fn getwc(_File: [*c]FILE) wint_t;
pub extern fn getwchar() wint_t;
pub extern fn putwc(_Ch: wchar_t, _File: [*c]FILE) wint_t;
pub extern fn putwchar(_Ch: wchar_t) wint_t;
pub extern fn ungetwc(_Ch: wint_t, _File: [*c]FILE) wint_t;
pub extern fn fgetws(noalias _Dst:
[*c]wchar_t, _SizeInWords: c_int,
noalias _File: [*c]FILE) [*c]wchar_t;
pub extern fn fputws(noalias _Str: [*c]const wchar_t, noalias _File: [*c]FILE) c_int;
pub extern fn _getws(_String: [*c]wchar_t) [*c]wchar_t;
pub extern fn _putws(_Str: [*c]const wchar_t) c_int;
pub extern fn _scwprintf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn _snwprintf(noalias
_Dest: [*c]wchar_t, _Count: usize,
noalias _Format: [*c]const wchar_t,
...) c_int;
pub extern fn _vsnwprintf(noalias
_Dest: [*c]wchar_t, _Count: usize,
noalias _Format: [*c]const wchar_t,
_Args: va_list) c_int;
pub extern fn _vscwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn _swprintf(noalias _Dest: [*c]wchar_t, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn _vswprintf(noalias
_Dest: [*c]wchar_t, noalias _Format:
[*c]const wchar_t, _Args: va_list)
c_int;
pub extern fn _wtempnam(_Directory: [*c]const wchar_t, _FilePrefix: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _snwscanf(noalias _Src:
[*c]const wchar_t, _MaxCount: usize,
noalias _Format: [*c]const wchar_t,
...) c_int;
pub extern fn _wfdopen(_FileHandle: c_int, _Mode: [*c]const wchar_t) [*c]FILE;
pub extern fn _wfopen(noalias _Filename:
[*c]const wchar_t, noalias _Mode:
[*c]const wchar_t) [*c]FILE;
pub extern fn _wfreopen(noalias _Filename:
[*c]const wchar_t, noalias _Mode:
[*c]const wchar_t, noalias _OldFile:
[*c]FILE) [*c]FILE;
pub extern fn _wperror(_ErrMsg: [*c]const wchar_t) void;
pub extern fn _wpopen(_Command: [*c]const wchar_t, _Mode: [*c]const wchar_t) [*c]FILE;
pub extern fn _wremove(_Filename: [*c]const wchar_t) c_int;
pub extern fn _wtmpnam(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _fgetwc_nolock(_File: [*c]FILE) wint_t;
pub extern fn _fputwc_nolock(_Ch: wchar_t, _File: [*c]FILE) wint_t;
pub extern fn _ungetwc_nolock(_Ch: wint_t, _File: [*c]FILE) wint_t;
pub extern fn _fgetc_nolock(_File: [*c]FILE) c_int;
pub extern fn _fputc_nolock(_Char: c_int, _File: [*c]FILE) c_int;
pub extern fn _getc_nolock(_File: [*c]FILE) c_int;
pub extern fn _putc_nolock(_Char: c_int, _File: [*c]FILE) c_int;
pub extern fn _lock_file(_File: [*c]FILE) void;
pub extern fn _unlock_file(_File: [*c]FILE) void;
pub extern fn _fclose_nolock(_File: [*c]FILE) c_int;
pub extern fn _fflush_nolock(_File: [*c]FILE) c_int;
pub extern fn _fread_nolock(noalias
_DstBuf: ?*anyopaque, _ElementSize:
usize, _Count: usize, noalias _File:
[*c]FILE) usize;
pub extern fn _fseek_nolock(_File: [*c]FILE, _Offset: c_long, _Origin: c_int) c_int;
pub extern fn _ftell_nolock(_File: [*c]FILE) c_long;
pub extern fn _fseeki64_nolock(_File: [*c]FILE, _Offset: c_longlong, _Origin: c_int) c_int;
pub extern fn _ftelli64_nolock(_File: [*c]FILE) c_longlong;
pub extern fn _fwrite_nolock(noalias
_DstBuf: ?*const anyopaque, _Size:
usize, _Count: usize, noalias _File:
[*c]FILE) usize;
pub extern fn _ungetc_nolock(_Ch: c_int, _File: [*c]FILE) c_int;
pub extern fn tempnam(_Directory: [*c]const u8, _FilePrefix: [*c]const u8) [*c]u8;
pub extern fn fcloseall() c_int;
pub extern fn fdopen(_FileHandle: c_int, _Format: [*c]const u8) [*c]FILE;
pub extern fn fgetchar() c_int;
pub extern fn fileno(_File: [*c]FILE) c_int;
pub extern fn flushall() c_int;
pub extern fn fputchar(_Ch: c_int) c_int;
pub extern fn getw(_File: [*c]FILE) c_int;
pub extern fn putw(_Ch: c_int, _File: [*c]FILE) c_int;
pub extern fn rmtmp() c_int;
pub extern fn __mingw_str_wide_utf8(wptr:
[*c]const wchar_t, mbptr: [*c][*c]u8,
buflen: [*c]usize) c_int;
pub extern fn __mingw_str_utf8_wide(mbptr:
[*c]const u8, wptr: [*c][*c]wchar_t,
buflen: [*c]usize) c_int;
pub extern fn __mingw_str_free(ptr: ?*anyopaque) void;
pub extern fn _wspawnl(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const wchar_t, ...) isize;
pub extern fn _wspawnle(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const wchar_t, ...) isize;
pub extern fn _wspawnlp(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const wchar_t, ...) isize;
pub extern fn _wspawnlpe(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const wchar_t, ...) isize;
pub extern fn _wspawnv(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnve(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const [*c]const wchar_t, _Env:
[*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnvp(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnvpe(_Mode: c_int,
_Filename: [*c]const wchar_t, _ArgList:
[*c]const [*c]const wchar_t, _Env:
[*c]const [*c]const wchar_t) isize;
pub extern fn _spawnv(_Mode: c_int,
_Filename: [*c]const u8, _ArgList:
[*c]const [*c]const u8) isize;
pub extern fn _spawnve(_Mode: c_int,
_Filename: [*c]const u8, _ArgList:
[*c]const [*c]const u8, _Env: [*c]const
[*c]const u8) isize;
pub extern fn _spawnvp(_Mode: c_int,
_Filename: [*c]const u8, _ArgList:
[*c]const [*c]const u8) isize;
pub extern fn _spawnvpe(_Mode: c_int,
_Filename: [*c]const u8, _ArgList:
[*c]const [*c]const u8, _Env: [*c]const
[*c]const u8) isize;
pub extern fn clearerr_s(_File: [*c]FILE) errno_t;
pub extern fn fread_s(_DstBuf: ?*anyopaque,
_DstSize: usize, _ElementSize: usize,
_Count: usize, _File: [*c]FILE) usize;
pub extern fn __stdio_common_vsprintf_s(_Options:
c_ulonglong, _Str: [*c]u8, _Len:
usize, _Format: [*c]const u8, _Locale:
_locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vsprintf_p(_Options:
c_ulonglong, _Str: [*c]u8, _Len:
usize, _Format: [*c]const u8, _Locale:
_locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vsnprintf_s(_Options:
c_ulonglong, _Str: [*c]u8, _Len:
usize, _MaxCount: usize, _Format:
[*c]const u8, _Locale: _locale_t,
_ArgList: va_list) c_int;
pub extern fn __stdio_common_vfprintf_s(_Options:
c_ulonglong, _File: [*c]FILE, _Format:
[*c]const u8, _Locale: _locale_t,
_ArgList: va_list) c_int;
pub extern fn __stdio_common_vfprintf_p(_Options:
c_ulonglong, _File: [*c]FILE, _Format:
[*c]const u8, _Locale: _locale_t,
_ArgList: va_list) c_int;
pub fn _vfscanf_s_l(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfscanf(1, _File, _Format, _Locale, _ArgList);
}
pub fn vfscanf_s(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__ArgList:
va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfscanf_s_l(_File, _Format, null, _ArgList);
}
pub fn _vscanf_s_l(arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfscanf_s_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
}
pub fn vscanf_s(arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfscanf_s_l(__acrt_iob_func(0), _Format, null, _ArgList);
}
pub fn _fscanf_s_l(_File: [*c]FILE,
_Format: [*c]const u8, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fscanf_s_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fscanf_s_l(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfscanf_s_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn fscanf_s(_File: [*c]FILE, _Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_fscanf_s(_File, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_fscanf_s(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfscanf_s_l(_File, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _scanf_s_l(_Format: [*c]const u8, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scanf_s_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scanf_s_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfscanf_s_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn scanf_s(_Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_scanf_s(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_scanf_s(arg__Format:
[*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfscanf_s_l(__acrt_iob_func(0), _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vfscanf_l(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfscanf(0, _File, _Format, _Locale, _ArgList);
}
pub fn _vscanf_l(arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfscanf_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
}
pub fn _fscanf_l(_File: [*c]FILE,
_Format: [*c]const u8, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fscanf_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fscanf_l(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfscanf_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _scanf_l(_Format: [*c]const u8, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scanf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scanf_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfscanf_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsscanf_s_l(arg__Src: [*c]const
u8, arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsscanf(1,
    _Src, @bitCast(@as(c_longlong, -@as(c_int,
    1))), _Format, _Locale, _ArgList);
}
pub fn vsscanf_s(arg__Src: [*c]const
u8, arg__Format: [*c]const u8, arg__ArgList:
va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsscanf_s_l(_Src, _Format, null, _ArgList);
}
pub fn _sscanf_s_l(_Src: [*c]const
u8, _Format: [*c]const u8, _Locale:
_locale_t, ...) callconv(.c) c_int
{
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__sscanf_s_l(_Src, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__sscanf_s_l(arg__Src:
[*c]const u8, arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsscanf_s_l(_Src, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn sscanf_s(_Src: [*c]const u8, _Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_sscanf_s(_Src, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_sscanf_s(arg__Src:
[*c]const u8, arg__Format: [*c]const
u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsscanf_s_l(_Src, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsscanf_l(arg__Src: [*c]const
u8, arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsscanf(0,
    _Src, @bitCast(@as(c_longlong, -@as(c_int,
    1))), _Format, _Locale, _ArgList);
}
pub fn _sscanf_l(_Src: [*c]const
u8, _Format: [*c]const u8, _Locale:
_locale_t, ...) callconv(.c) c_int
{
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__sscanf_l(_Src, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__sscanf_l(arg__Src:
[*c]const u8, arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsscanf_l(_Src, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snscanf_s_l(_Src: [*c]const
u8, _MaxCount: usize, _Format: [*c]const
u8, _Locale: _locale_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snscanf_s_l(_Src, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snscanf_s_l(arg__Src:
[*c]const u8, arg__MaxCount: usize,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = __stdio_common_vsscanf(1, _Src, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snscanf_s(_Src: [*c]const
u8, _MaxCount: usize, _Format: [*c]const
u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snscanf_s(_Src, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snscanf_s(arg__Src:
[*c]const u8, arg__MaxCount: usize,
arg__Format: [*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = __stdio_common_vsscanf(1, _Src, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snscanf_l(_Src: [*c]const
u8, _MaxCount: usize, _Format: [*c]const
u8, _Locale: _locale_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snscanf_l(_Src, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snscanf_l(arg__Src:
[*c]const u8, arg__MaxCount: usize,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = __stdio_common_vsscanf(0, _Src, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vfprintf_s_l(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfprintf_s(__local_stdio_printf_options().*,
    _File, _Format, _Locale, _ArgList);
}
pub fn vfprintf_s(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__ArgList:
va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_s_l(_File, _Format, null, _ArgList);
}
pub fn _vprintf_s_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_s_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub fn vprintf_s(arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_s_l(__acrt_iob_func(1), _Format, null, _ArgList);
}
pub fn _fprintf_s_l(_File: [*c]FILE,
_Format: [*c]const u8, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fprintf_s_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fprintf_s_l(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_s_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _printf_s_l(_Format: [*c]const u8, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__printf_s_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__printf_s_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_s_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn fprintf_s(_File: [*c]FILE, _Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_fprintf_s(_File, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_fprintf_s(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_s_l(_File, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn printf_s(_Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_printf_s(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_printf_s(arg__Format:
[*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_s_l(__acrt_iob_func(1), _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsnprintf_c_l(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsprintf(__local_stdio_printf_options().*,
    _DstBuf, _MaxCount, _Format, _Locale,
    _ArgList);
}
pub fn _vsnprintf_c(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__ArgList: va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsnprintf_c_l(_DstBuf, _MaxCount, _Format, null, _ArgList);
}
pub fn _snprintf_c_l(_DstBuf: [*c]u8,
_MaxCount: usize, _Format: [*c]const
u8, _Locale: _locale_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snprintf_c_l(_DstBuf, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snprintf_c_l(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnprintf_c_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snprintf_c(_DstBuf: [*c]u8,
_MaxCount: usize, _Format: [*c]const
u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snprintf_c(_DstBuf, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snprintf_c(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnprintf_c_l(_DstBuf, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsnprintf_s_l(arg__DstBuf:
[*c]u8, arg__DstSize: usize, arg__MaxCount:
usize, arg__Format: [*c]const u8,
arg__Locale: _locale_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsnprintf_s(__local_stdio_printf_options().*,
    _DstBuf, _DstSize, _MaxCount, _Format,
    _Locale, _ArgList);
}
pub fn vsnprintf_s(arg__DstBuf: [*c]u8,
arg__DstSize: usize, arg__MaxCount:
usize, arg__Format: [*c]const u8,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, null, _ArgList);
}
pub fn _vsnprintf_s(arg__DstBuf:
[*c]u8, arg__DstSize: usize, arg__MaxCount:
usize, arg__Format: [*c]const u8,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, null, _ArgList);
}
pub fn _snprintf_s_l(_DstBuf: [*c]u8,
_DstSize: usize, _MaxCount: usize,
_Format: [*c]const u8, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snprintf_s_l(_DstBuf,
    _DstSize, _MaxCount, _Format, _Locale,
    @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snprintf_s_l(arg__DstBuf:
[*c]u8, arg__DstSize: usize, arg__MaxCount:
usize, arg__Format: [*c]const u8,
arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snprintf_s(_DstBuf: [*c]u8,
_DstSize: usize, _MaxCount: usize,
_Format: [*c]const u8, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snprintf_s(_DstBuf, _DstSize, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snprintf_s(arg__DstBuf:
[*c]u8, arg__DstSize: usize, arg__MaxCount:
usize, arg__Format: [*c]const u8,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsprintf_s_l(arg__DstBuf:
[*c]u8, arg__DstSize: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsprintf_s(__local_stdio_printf_options().*,
    _DstBuf, _DstSize, _Format, _Locale,
    _ArgList);
}
pub fn vsprintf_s(arg__DstBuf: [*c]u8,
arg__Size: usize, arg__Format: [*c]const
u8, arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _Size = arg__Size;
    _ = &_Size;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsprintf_s_l(_DstBuf, _Size, _Format, null, _ArgList);
}
pub fn _sprintf_s_l(_DstBuf: [*c]u8,
_DstSize: usize, _Format: [*c]const
u8, _Locale: _locale_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__sprintf_s_l(_DstBuf, _DstSize, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__sprintf_s_l(arg__DstBuf:
[*c]u8, arg__DstSize: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsprintf_s_l(_DstBuf, _DstSize, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn sprintf_s(_DstBuf: [*c]u8, _DstSize: usize, _Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_sprintf_s(_DstBuf, _DstSize, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_sprintf_s(arg__DstBuf:
[*c]u8, arg__DstSize: usize, arg__Format:
[*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsprintf_s_l(_DstBuf, _DstSize, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vfprintf_p_l(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfprintf_p(__local_stdio_printf_options().*,
    _File, _Format, _Locale, _ArgList);
}
pub fn _vfprintf_p(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__ArgList:
va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_p_l(_File, _Format, null, _ArgList);
}
pub fn _vprintf_p_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_p_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub fn _vprintf_p(arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_p_l(__acrt_iob_func(1), _Format, null, _ArgList);
}
pub fn _fprintf_p_l(_File: [*c]FILE,
_Format: [*c]const u8, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fprintf_p_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fprintf_p_l(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret =
    __stdio_common_vfprintf_p(__local_stdio_printf_options().*,
    _File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _fprintf_p(_File: [*c]FILE, _Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fprintf_p(_File, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fprintf_p(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_p_l(_File, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _printf_p_l(_Format: [*c]const u8, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__printf_p_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__printf_p_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_p_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _printf_p(_Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__printf_p(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__printf_p(arg__Format:
[*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_p_l(__acrt_iob_func(1), _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsprintf_p_l(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsprintf_p(__local_stdio_printf_options().*,
    _DstBuf, _MaxCount, _Format, _Locale,
    _ArgList);
}
pub fn _vsprintf_p(arg__Dst: [*c]u8,
arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__ArgList: va_list)
callconv(.c) c_int {
    var _Dst = arg__Dst;
    _ = &_Dst;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsprintf_p_l(_Dst, _MaxCount, _Format, null, _ArgList);
}
pub fn _sprintf_p_l(_DstBuf: [*c]u8,
_MaxCount: usize, _Format: [*c]const
u8, _Locale: _locale_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__sprintf_p_l(_DstBuf, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__sprintf_p_l(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsprintf_p_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _sprintf_p(_Dst: [*c]u8, _MaxCount: usize, _Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__sprintf_p(_Dst, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__sprintf_p(arg__Dst:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Dst = arg__Dst;
    _ = &_Dst;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsprintf_p_l(_Dst, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vscprintf_p_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsprintf_p(2, null, 0, _Format, _Locale, _ArgList);
}
pub fn _vscprintf_p(arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vscprintf_p_l(_Format, null, _ArgList);
}
pub fn _scprintf_p_l(_Format: [*c]const u8, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scprintf_p_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scprintf_p_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vscprintf_p_l(_Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _scprintf_p(_Format: [*c]const u8, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scprintf_p(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scprintf_p(arg__Format:
[*c]const u8, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vscprintf_p_l(_Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vfprintf_l(arg__File: [*c]FILE,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfprintf(__local_stdio_printf_options().*,
    _File, _Format, _Locale, _ArgList);
}
pub fn _vprintf_l(arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub fn _fprintf_l(_File: [*c]FILE,
_Format: [*c]const u8, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fprintf_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fprintf_l(arg__File:
[*c]FILE, arg__Format: [*c]const
u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _printf_l(_Format: [*c]const u8, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__printf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__printf_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfprintf_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsnprintf_l(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsprintf(1, _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _snprintf_l(_DstBuf: [*c]u8,
_MaxCount: usize, _Format: [*c]const
u8, _Locale: _locale_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snprintf_l(_DstBuf, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snprintf_l(arg__DstBuf:
[*c]u8, arg__MaxCount: usize, arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnprintf_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsprintf_l(arg__DstBuf: [*c]u8,
arg__Format: [*c]const u8, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsnprintf_l(_DstBuf,
    @bitCast(@as(c_longlong, -@as(c_int,
    1))), _Format, _Locale, _ArgList);
}
pub fn _sprintf_l(_DstBuf: [*c]u8,
_Format: [*c]const u8, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__sprintf_l(_DstBuf, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__sprintf_l(arg__DstBuf:
[*c]u8, arg__Format: [*c]const u8,
arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsprintf_l(_DstBuf, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vscprintf_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsprintf(2, null, 0, _Format, _Locale, _ArgList);
}
pub fn _scprintf_l(_Format: [*c]const u8, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scprintf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scprintf_l(arg__Format:
[*c]const u8, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vscprintf_l(_Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub extern fn fopen_s(_File: [*c][*c]FILE, _Filename: [*c]const u8, _Mode: [*c]const u8) errno_t;
pub extern fn freopen_s(_File: [*c]
[*c]FILE, _Filename: [*c]const u8,
_Mode: [*c]const u8, _Stream: [*c]FILE)
errno_t;
pub extern fn gets_s([*c]u8, rsize_t) [*c]u8;
pub extern fn tmpfile_s(_File: [*c][*c]FILE) errno_t;
pub extern fn tmpnam_s([*c]u8, rsize_t) errno_t;
pub extern fn _getws_s(_Str: [*c]wchar_t, _SizeInWords: usize) [*c]wchar_t;
pub extern fn __stdio_common_vswprintf_s(_Options:
c_ulonglong, _Str: [*c]wchar_t, _Len:
usize, _Format: [*c]const wchar_t,
_Locale: _locale_t, _ArgList: va_list)
c_int;
pub extern fn __stdio_common_vsnwprintf_s(_Options:
c_ulonglong, _Str: [*c]wchar_t, _Len:
usize, _MaxCount: usize, _Format:
[*c]const wchar_t, _Locale: _locale_t,
_ArgList: va_list) c_int;
pub extern fn __stdio_common_vfwprintf_s(_Options:
c_ulonglong, _File: [*c]FILE, _Format:
[*c]const wchar_t, _Locale: _locale_t,
_ArgList: va_list) c_int;
pub fn _vfwscanf_s_l(arg__File: [*c]FILE,
arg__Format: [*c]const wchar_t, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfwscanf(__local_stdio_scanf_options().*
    | @as(c_ulonglong, 1), _File, _Format,
    _Locale, _ArgList);
}
pub fn vfwscanf_s(arg__File: [*c]FILE,
arg__Format: [*c]const wchar_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwscanf_s_l(_File, _Format, null, _ArgList);
}
pub fn _vwscanf_s_l(arg__Format:
[*c]const wchar_t, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwscanf_s_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
}
pub fn vwscanf_s(arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwscanf_s_l(__acrt_iob_func(0), _Format, null, _ArgList);
}
pub fn _fwscanf_s_l(_File: [*c]FILE,
_Format: [*c]const wchar_t, _Locale:
_locale_t, ...) callconv(.c) c_int
{
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwscanf_s_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwscanf_s_l(arg__File:
[*c]FILE, arg__Format: [*c]const
wchar_t, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwscanf_s_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn fwscanf_s(_File: [*c]FILE, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_fwscanf_s(_File, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_fwscanf_s(arg__File:
[*c]FILE, arg__Format: [*c]const
wchar_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwscanf_s_l(_File, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _wscanf_s_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__wscanf_s_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__wscanf_s_l(arg__Format:
[*c]const wchar_t, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwscanf_s_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn wscanf_s(_Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_wscanf_s(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_wscanf_s(arg__Format:
[*c]const wchar_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwscanf_s_l(__acrt_iob_func(0), _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vswscanf_s_l(arg__Src: [*c]const
wchar_t, arg__Format: [*c]const wchar_t,
arg__Locale: _locale_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vswscanf(__local_stdio_scanf_options().*
    | @as(c_ulonglong, 1), _Src, @bitCast(@as(c_longlong,
    -@as(c_int, 1))), _Format, _Locale,
    _ArgList);
}
pub fn vswscanf_s(arg__Src: [*c]const
wchar_t, arg__Format: [*c]const wchar_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vswscanf_s_l(_Src, _Format, null, _ArgList);
}
pub fn _swscanf_s_l(_Src: [*c]const
wchar_t, _Format: [*c]const wchar_t,
_Locale: _locale_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swscanf_s_l(_Src, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swscanf_s_l(arg__Src:
[*c]const wchar_t, arg__Format: [*c]const
wchar_t, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vswscanf_s_l(_Src, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn swscanf_s(_Src: [*c]const wchar_t, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_swscanf_s(_Src, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_swscanf_s(arg__Src:
[*c]const wchar_t, arg__Format: [*c]const
wchar_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vswscanf_s_l(_Src, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsnwscanf_s_l(arg__Src: [*c]const
wchar_t, arg__MaxCount: usize, arg__Format:
[*c]const wchar_t, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vswscanf(__local_stdio_scanf_options().*
    | @as(c_ulonglong, 1), _Src, _MaxCount,
    _Format, _Locale, _ArgList);
}
pub fn _snwscanf_s_l(_Src: [*c]const
wchar_t, _MaxCount: usize, _Format:
[*c]const wchar_t, _Locale: _locale_t,
...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwscanf_s_l(_Src, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwscanf_s_l(arg__Src:
[*c]const wchar_t, arg__MaxCount:
usize, arg__Format: [*c]const wchar_t,
arg__Locale: _locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Src = arg__Src;
    _ = &_Src;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnwscanf_s_l(_Src, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snwscanf_s(_Src: [*c]const
wchar_t, _MaxCount: usize, _Format:
[*c]const wchar_t, ...) callconv(.c)
c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwscanf_s(_Src, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwscanf_s(arg__Src:
[*c]const wchar_t, arg__MaxCount:
usize, arg__Format: [*c]const wchar_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnwscanf_s_l(_Src, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vfwprintf_s_l(arg__File:
[*c]FILE, arg__Format: [*c]const
wchar_t, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfwprintf_s(__local_stdio_printf_options().*,
    _File, _Format, _Locale, _ArgList);
}
pub fn _vwprintf_s_l(arg__Format:
[*c]const wchar_t, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_s_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub fn vfwprintf_s(arg__File: [*c]FILE,
arg__Format: [*c]const wchar_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_s_l(_File, _Format, null, _ArgList);
}
pub fn vwprintf_s(arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_s_l(__acrt_iob_func(1), _Format, null, _ArgList);
}
pub fn _fwprintf_s_l(_File: [*c]FILE,
_Format: [*c]const wchar_t, _Locale:
_locale_t, ...) callconv(.c) c_int
{
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwprintf_s_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwprintf_s_l(arg__File:
[*c]FILE, arg__Format: [*c]const
wchar_t, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwprintf_s_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _wprintf_s_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__wprintf_s_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__wprintf_s_l(arg__Format:
[*c]const wchar_t, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwprintf_s_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn fwprintf_s(_File: [*c]FILE, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_fwprintf_s(_File, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_fwprintf_s(arg__File:
[*c]FILE, arg__Format: [*c]const
wchar_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwprintf_s_l(_File, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn wprintf_s(_Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_wprintf_s(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_wprintf_s(arg__Format:
[*c]const wchar_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwprintf_s_l(__acrt_iob_func(1), _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vswprintf_s_l(arg__DstBuf:
[*c]wchar_t, arg__DstSize: usize,
arg__Format: [*c]const wchar_t, arg__Locale:
_locale_t, arg__ArgList: va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vswprintf_s(__local_stdio_printf_options().*,
    _DstBuf, _DstSize, _Format, _Locale,
    _ArgList);
}
pub fn vswprintf_s(arg__DstBuf: [*c]wchar_t,
arg__DstSize: usize, arg__Format:
[*c]const wchar_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vswprintf_s_l(_DstBuf, _DstSize, _Format, null, _ArgList);
}
pub fn _swprintf_s_l(_DstBuf: [*c]wchar_t,
_DstSize: usize, _Format: [*c]const
wchar_t, _Locale: _locale_t, ...)
callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swprintf_s_l(_DstBuf, _DstSize, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swprintf_s_l(arg__DstBuf:
[*c]wchar_t, arg__DstSize: usize,
arg__Format: [*c]const wchar_t, arg__Locale:
_locale_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vswprintf_s_l(_DstBuf, _DstSize, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn swprintf_s(_DstBuf: [*c]wchar_t,
_DstSize: usize, _Format: [*c]const
wchar_t, ...) callconv(.c) c_int
{
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_swprintf_s(_DstBuf, _DstSize, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_swprintf_s(arg__DstBuf:
[*c]wchar_t, arg__DstSize: usize,
arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vswprintf_s_l(_DstBuf, _DstSize, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsnwprintf_s_l(arg__DstBuf:
[*c]wchar_t, arg__DstSize: usize,
arg__MaxCount: usize, arg__Format:
[*c]const wchar_t, arg__Locale: _locale_t,
arg__ArgList: va_list) callconv(.c)
c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsnwprintf_s(__local_stdio_printf_options().*,
    _DstBuf, _DstSize, _MaxCount, _Format,
    _Locale, _ArgList);
}
pub fn _vsnwprintf_s(arg__DstBuf:
[*c]wchar_t, arg__DstSize: usize,
arg__MaxCount: usize, arg__Format:
[*c]const wchar_t, arg__ArgList:
va_list) callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsnwprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, null, _ArgList);
}
pub fn _snwprintf_s_l(_DstBuf: [*c]wchar_t,
_DstSize: usize, _MaxCount: usize,
_Format: [*c]const wchar_t, _Locale:
_locale_t, ...) callconv(.c) c_int
{
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwprintf_s_l(_DstBuf,
    _DstSize, _MaxCount, _Format, _Locale,
    @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwprintf_s_l(arg__DstBuf:
[*c]wchar_t, arg__DstSize: usize,
arg__MaxCount: usize, arg__Format:
[*c]const wchar_t, arg__Locale: _locale_t,
arg___zibra_incoming_varargs: __builtin_va_list)
callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnwprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snwprintf_s(_DstBuf: [*c]wchar_t,
_DstSize: usize, _MaxCount: usize,
_Format: [*c]const wchar_t, ...)
callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwprintf_s(_DstBuf, _DstSize, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwprintf_s(arg__DstBuf:
[*c]wchar_t, arg__DstSize: usize,
arg__MaxCount: usize, arg__Format:
[*c]const wchar_t, arg___zibra_incoming_varargs:
__builtin_va_list) callconv(.c) c_int
{
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _DstSize = arg__DstSize;
    _ = &_DstSize;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vsnwprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub extern fn _wfopen_s(_File: [*c]
[*c]FILE, _Filename: [*c]const wchar_t,
_Mode: [*c]const wchar_t) errno_t;
pub extern fn _wfreopen_s(_File:
[*c][*c]FILE, _Filename: [*c]const
wchar_t, _Mode: [*c]const wchar_t,
_OldFile: [*c]FILE) errno_t;
pub extern fn _wtmpnam_s(_DstBuf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _fread_nolock_s(_DstBuf:
?*anyopaque, _DstSize: usize, _ElementSize:
usize, _Count: usize, _File: [*c]FILE)
usize;
pub extern fn _wdupenv_s(_Buffer:
[*c][*c]wchar_t, _BufferSizeInWords:
[*c]usize, _VarName: [*c]const wchar_t)
errno_t;
pub extern fn _itow_s(_Val: c_int,
_DstBuf: [*c]wchar_t, _SizeInWords:
usize, _Radix: c_int) errno_t;
pub extern fn _ltow_s(_Val: c_long,
_DstBuf: [*c]wchar_t, _SizeInWords:
usize, _Radix: c_int) errno_t;
pub extern fn _ultow_s(_Val: c_ulong,
_DstBuf: [*c]wchar_t, _SizeInWords:
usize, _Radix: c_int) errno_t;
pub extern fn _wgetenv_s(_ReturnSize:
[*c]usize, _DstBuf: [*c]wchar_t,
_DstSizeInWords: usize, _VarName:
[*c]const wchar_t) errno_t;
pub extern fn _i64tow_s(_Val: c_longlong,
_DstBuf: [*c]wchar_t, _SizeInWords:
usize, _Radix: c_int) errno_t;
pub extern fn _ui64tow_s(_Val: c_ulonglong,
_DstBuf: [*c]wchar_t, _SizeInWords:
usize, _Radix: c_int) errno_t;
pub extern fn _wmakepath_s(_PathResult:
[*c]wchar_t, _SizeInWords: usize,
_Drive: [*c]const wchar_t, _Dir:
[*c]const wchar_t, _Filename: [*c]const
wchar_t, _Ext: [*c]const wchar_t)
errno_t;
pub extern fn _wputenv_s(_Name: [*c]const wchar_t, _Value: [*c]const wchar_t) errno_t;
pub extern fn _wsearchenv_s(_Filename:
[*c]const wchar_t, _EnvVar: [*c]const
wchar_t, _ResultPath: [*c]wchar_t,
_SizeInWords: usize) errno_t;
pub extern fn _wsplitpath_s(_FullPath:
[*c]const wchar_t, _Drive: [*c]wchar_t,
_DriveSizeInWords: usize, _Dir: [*c]wchar_t,
_DirSizeInWords: usize, _Filename:
[*c]wchar_t, _FilenameSizeInWords:
usize, _Ext: [*c]wchar_t, _ExtSizeInWords:
usize) errno_t;
pub const _onexit_t = ?*const fn () callconv(.c) c_int;
pub const struct__div_t = extern struct {
    quot: c_int,
    rem: c_int,
};
pub const div_t = struct__div_t;
pub const struct__ldiv_t = extern struct {
    quot: c_long,
    rem: c_long,
};
pub const ldiv_t = struct__ldiv_t;
pub const _LDOUBLE = extern struct {
    ld: [10]u8,
    pub const _atoldbl = __root._atoldbl;
    pub const _atoldbl_l = __root._atoldbl_l;
    pub const atoldbl = __root._atoldbl;
    pub const l = __root._atoldbl_l;
};
pub const _CRT_DOUBLE = extern struct {
    x: f64,
    pub const _atodbl = __root._atodbl;
    pub const _atodbl_l = __root._atodbl_l;
    pub const atodbl = __root._atodbl;
    pub const l = __root._atodbl_l;
};
pub const _CRT_FLOAT = extern struct {
    f: f32,
    pub const _atoflt = __root._atoflt;
    pub const _atoflt_l = __root._atoflt_l;
    pub const atoflt = __root._atoflt;
    pub const l = __root._atoflt_l;
};
pub const _LONGDOUBLE = extern struct {
    x: c_longdouble,
};
pub const _LDBL12 = extern struct {
    ld12: [12]u8,
};
pub extern fn ___mb_cur_max_func() c_int;
pub const _purecall_handler = ?*const fn () callconv(.c) void;
pub extern fn _set_purecall_handler(_Handler: _purecall_handler) _purecall_handler;
pub extern fn _get_purecall_handler() _purecall_handler;
pub const _invalid_parameter_handler
= ?*const fn ([*c]const wchar_t,
[*c]const wchar_t, [*c]const wchar_t,
c_uint, usize) callconv(.c) void;
pub extern fn _set_invalid_parameter_handler(_Handler:
_invalid_parameter_handler) _invalid_parameter_handler;
pub extern fn _get_invalid_parameter_handler() _invalid_parameter_handler;
pub extern fn _errno() [*c]c_int;
pub extern fn _set_errno(_Value: c_int) errno_t;
pub extern fn _get_errno(_Value: [*c]c_int) errno_t;
pub extern fn __doserrno() [*c]c_ulong;
pub extern fn _set_doserrno(_Value: c_ulong) errno_t;
pub extern fn _get_doserrno(_Value: [*c]c_ulong) errno_t;
pub extern fn __sys_errlist() [*c][*c]u8;
pub extern fn __sys_nerr() [*c]c_int;
pub extern fn __p___argv() [*c][*c][*c]u8;
pub extern fn __p__fmode() [*c]c_int;
pub extern fn __p___argc() [*c]c_int;
pub extern fn __p___wargv() [*c][*c][*c]wchar_t;
pub extern fn __p__pgmptr() [*c][*c]u8;
pub extern fn __p__wpgmptr() [*c][*c]wchar_t;
pub extern fn _get_pgmptr(_Value: [*c][*c]u8) errno_t;
pub extern fn _get_wpgmptr(_Value: [*c][*c]wchar_t) errno_t;
pub extern fn _set_fmode(_Mode: c_int) errno_t;
pub extern fn _get_fmode(_PMode: [*c]c_int) errno_t;
pub extern fn __p__environ() [*c][*c][*c]u8;
pub extern fn __p__wenviron() [*c][*c][*c]wchar_t;
pub extern fn __p__osplatform() [*c]c_uint;
pub extern fn __p__osver() [*c]c_uint;
pub extern fn __p__winver() [*c]c_uint;
pub extern fn __p__winmajor() [*c]c_uint;
pub extern fn __p__winminor() [*c]c_uint;
pub extern fn _get_osplatform(_Value: [*c]c_uint) errno_t;
pub extern fn _get_osver(_Value: [*c]c_uint) errno_t;
pub extern fn _get_winver(_Value: [*c]c_uint) errno_t;
pub extern fn _get_winmajor(_Value: [*c]c_uint) errno_t;
pub extern fn _get_winminor(_Value: [*c]c_uint) errno_t;
pub extern fn exit(_Code: c_int) noreturn;
pub extern fn _exit(_Code: c_int) noreturn;
pub extern fn quick_exit(_Code: c_int) noreturn;
pub extern fn _Exit(c_int) noreturn;
pub extern fn abort() noreturn;
pub extern fn _set_abort_behavior(_Flags: c_uint, _Mask: c_uint) c_uint;
pub extern fn abs(_X: c_int) c_int;
pub extern fn labs(_X: c_long) c_long;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:1684:108:
// warning: cdecl calling convention ignored on inline function
pub inline fn _abs64(arg_x: c_longlong) c_longlong {
    var x = arg_x;
    _ = &x;
    return __builtin.llabs(x);
}
pub extern fn atexit(?*const fn () callconv(.c) void) c_int;
pub extern fn at_quick_exit(?*const fn () callconv(.c) void) c_int;
pub extern fn atof(_String: [*c]const u8) f64;
pub extern fn _atof_l(_String: [*c]const u8, _Locale: _locale_t) f64;
pub extern fn atoi(_Str: [*c]const u8) c_int;
pub extern fn _atoi_l(_Str: [*c]const u8, _Locale: _locale_t) c_int;
pub extern fn atol(_Str: [*c]const u8) c_long;
pub extern fn _atol_l(_Str: [*c]const u8, _Locale: _locale_t) c_long;
pub extern fn bsearch(_Key: ?*const
anyopaque, _Base: ?*const anyopaque,
_NumOfElements: usize, _SizeOfElements:
usize, _PtFuncCompare: ?*const fn
(?*const anyopaque, ?*const anyopaque)
callconv(.c) c_int) ?*anyopaque;
pub extern fn qsort(_Base: ?*anyopaque,
_NumOfElements: usize, _SizeOfElements:
usize, _PtFuncCompare: ?*const fn
(?*const anyopaque, ?*const anyopaque)
callconv(.c) c_int) void;
pub extern fn _byteswap_ushort(_Short: c_ushort) c_ushort;
pub extern fn _byteswap_ulong(_Long: c_ulong) c_ulong;
pub extern fn _byteswap_uint64(_Int64: c_ulonglong) c_ulonglong;
pub extern fn div(_Numerator: c_int, _Denominator: c_int) div_t;
pub extern fn getenv(_VarName: [*c]const u8) [*c]u8;
pub extern fn _itoa(_Value: c_int, _Dest: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn _i64toa(_Val: c_longlong, _DstBuf: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn _ui64toa(_Val: c_ulonglong, _DstBuf: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn _atoi64(_String: [*c]const u8) c_longlong;
pub extern fn _atoi64_l(_String: [*c]const u8, _Locale: _locale_t) c_longlong;
pub extern fn _strtoi64(_String: [*c]const u8, _EndPtr: [*c][*c]u8, _Radix: c_int) c_longlong;
pub extern fn _strtoi64_l(_String:
[*c]const u8, _EndPtr: [*c][*c]u8,
_Radix: c_int, _Locale: _locale_t)
c_longlong;
pub extern fn _strtoui64(_String: [*c]const u8, _EndPtr: [*c][*c]u8, _Radix: c_int) c_ulonglong;
pub extern fn _strtoui64_l(_String:
[*c]const u8, _EndPtr: [*c][*c]u8,
_Radix: c_int, _Locale: _locale_t)
c_ulonglong;
pub extern fn ldiv(_Numerator: c_long, _Denominator: c_long) ldiv_t;
pub extern fn _ltoa(_Value: c_long, _Dest: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn mblen(_Ch: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _mblen_l(_Ch: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) c_int;
pub extern fn _mbstrlen(_Str: [*c]const u8) usize;
pub extern fn _mbstrlen_l(_Str: [*c]const u8, _Locale: _locale_t) usize;
pub extern fn _mbstrnlen(_Str: [*c]const u8, _MaxCount: usize) usize;
pub extern fn _mbstrnlen_l(_Str: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) usize;
pub extern fn mbtowc(noalias _DstCh:
[*c]wchar_t, noalias _SrcCh: [*c]const
u8, _SrcSizeInBytes: usize) c_int;
pub extern fn _mbtowc_l(noalias _DstCh:
[*c]wchar_t, noalias _SrcCh: [*c]const
u8, _SrcSizeInBytes: usize, _Locale:
_locale_t) c_int;
pub extern fn mbstowcs(noalias _Dest:
[*c]wchar_t, noalias _Source: [*c]const
u8, _MaxCount: usize) usize;
pub extern fn _mbstowcs_l(noalias
_Dest: [*c]wchar_t, noalias _Source:
[*c]const u8, _MaxCount: usize, _Locale:
_locale_t) usize;
pub extern fn mkstemp(_TemplateName: [*c]u8) c_int;
pub extern fn mkdtemp(_TemplateName: [*c]u8) [*c]u8;
pub extern fn rand() c_int;
pub extern fn _set_error_mode(_Mode: c_int) c_int;
pub extern fn srand(_Seed: c_uint) void;
pub extern fn strtod(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8) f64;
pub extern fn strtof(noalias nptr: [*c]const u8, noalias endptr: [*c][*c]u8) f32;
pub extern fn strtold(noalias [*c]const u8, noalias [*c][*c]u8) c_longdouble;
pub extern fn __strtod(noalias [*c]const u8, noalias [*c][*c]u8) f64;
pub extern fn __mingw_strtof(noalias [*c]const u8, noalias [*c][*c]u8) f32;
pub extern fn __mingw_strtod(noalias [*c]const u8, noalias [*c][*c]u8) f64;
pub extern fn __mingw_strtold(noalias [*c]const u8, noalias [*c][*c]u8) c_longdouble;
pub extern fn _strtof_l(noalias _Str:
[*c]const u8, noalias _EndPtr: [*c]
[*c]u8, _Locale: _locale_t) f32;
pub extern fn _strtod_l(noalias _Str:
[*c]const u8, noalias _EndPtr: [*c]
[*c]u8, _Locale: _locale_t) f64;
pub extern fn strtol(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8, _Radix: c_int) c_long;
pub extern fn _strtol_l(noalias _Str:
[*c]const u8, noalias _EndPtr: [*c]
[*c]u8, _Radix: c_int, _Locale: _locale_t)
c_long;
pub extern fn strtoul(noalias _Str:
[*c]const u8, noalias _EndPtr: [*c]
[*c]u8, _Radix: c_int) c_ulong;
pub extern fn _strtoul_l(noalias
_Str: [*c]const u8, noalias _EndPtr:
[*c][*c]u8, _Radix: c_int, _Locale:
_locale_t) c_ulong;
pub extern fn system(_Command: [*c]const u8) c_int;
pub extern fn _ultoa(_Value: c_ulong, _Dest: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn wctomb(_MbCh: [*c]u8, _WCh: wchar_t) c_int;
pub extern fn _wctomb_l(_MbCh: [*c]u8, _WCh: wchar_t, _Locale: _locale_t) c_int;
pub extern fn wcstombs(noalias _Dest:
[*c]u8, noalias _Source: [*c]const
wchar_t, _MaxCount: usize) usize;
pub extern fn _wcstombs_l(noalias
_Dest: [*c]u8, noalias _Source: [*c]const
wchar_t, _MaxCount: usize, _Locale:
_locale_t) usize;
pub extern fn calloc(_NumOfElements: usize, _SizeOfElements: usize) ?*anyopaque;
pub extern fn free(_Memory: ?*anyopaque) void;
pub extern fn malloc(_Size: usize) ?*anyopaque;
pub extern fn realloc(_Memory: ?*anyopaque, _NewSize: usize) ?*anyopaque;
pub extern fn _aligned_free(_Memory: ?*anyopaque) void;
pub extern fn _aligned_malloc(_Size: usize, _Alignment: usize) ?*anyopaque;
pub extern fn _aligned_offset_malloc(_Size: usize, _Alignment: usize, _Offset: usize) ?*anyopaque;
pub extern fn _aligned_realloc(_Memory: ?*anyopaque, _Size: usize, _Alignment: usize) ?*anyopaque;
pub extern fn _aligned_offset_realloc(_Memory:
?*anyopaque, _Size: usize, _Alignment:
usize, _Offset: usize) ?*anyopaque;
pub extern fn _recalloc(_Memory: ?*anyopaque, _Count: usize, _Size: usize) ?*anyopaque;
pub extern fn _aligned_recalloc(_Memory:
?*anyopaque, _Count: usize, _Size:
usize, _Alignment: usize) ?*anyopaque;
pub extern fn _aligned_offset_recalloc(_Memory:
?*anyopaque, _Count: usize, _Size:
usize, _Alignment: usize, _Offset:
usize) ?*anyopaque;
pub extern fn _aligned_msize(_Memory: ?*anyopaque, _Alignment: usize, _Offset: usize) usize;
pub extern fn _itow(_Value: c_int, _Dest: [*c]wchar_t, _Radix: c_int) [*c]wchar_t;
pub extern fn _ltow(_Value: c_long, _Dest: [*c]wchar_t, _Radix: c_int) [*c]wchar_t;
pub extern fn _ultow(_Value: c_ulong, _Dest: [*c]wchar_t, _Radix: c_int) [*c]wchar_t;
pub extern fn __mingw_wcstod(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t) f64;
pub extern fn __mingw_wcstof(noalias nptr: [*c]const wchar_t, noalias endptr: [*c][*c]wchar_t) f32;
pub extern fn __mingw_wcstold(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t) c_longdouble;
pub extern fn wcstod(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t) f64;
pub extern fn wcstof(noalias nptr: [*c]const wchar_t, noalias endptr: [*c][*c]wchar_t) f32;
pub extern fn wcstold(noalias [*c]const wchar_t, noalias [*c][*c]wchar_t) c_longdouble;
pub extern fn _wcstod_l(noalias _Str:
[*c]const wchar_t, noalias _EndPtr:
[*c][*c]wchar_t, _Locale: _locale_t)
f64;
pub extern fn _wcstof_l(noalias _Str:
[*c]const wchar_t, noalias _EndPtr:
[*c][*c]wchar_t, _Locale: _locale_t)
f32;
pub extern fn wcstol(noalias _Str:
[*c]const wchar_t, noalias _EndPtr:
[*c][*c]wchar_t, _Radix: c_int) c_long;
pub extern fn _wcstol_l(noalias _Str:
[*c]const wchar_t, noalias _EndPtr:
[*c][*c]wchar_t, _Radix: c_int, _Locale:
_locale_t) c_long;
pub extern fn wcstoul(noalias _Str:
[*c]const wchar_t, noalias _EndPtr:
[*c][*c]wchar_t, _Radix: c_int) c_ulong;
pub extern fn _wcstoul_l(noalias
_Str: [*c]const wchar_t, noalias
_EndPtr: [*c][*c]wchar_t, _Radix:
c_int, _Locale: _locale_t) c_ulong;
pub extern fn _wgetenv(_VarName: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _wsystem(_Command: [*c]const wchar_t) c_int;
pub extern fn _wtof(_Str: [*c]const wchar_t) f64;
pub extern fn _wtof_l(_Str: [*c]const wchar_t, _Locale: _locale_t) f64;
pub extern fn _wtoi(_Str: [*c]const wchar_t) c_int;
pub extern fn _wtoi_l(_Str: [*c]const wchar_t, _Locale: _locale_t) c_int;
pub extern fn _wtol(_Str: [*c]const wchar_t) c_long;
pub extern fn _wtol_l(_Str: [*c]const wchar_t, _Locale: _locale_t) c_long;
pub extern fn _i64tow(_Val: c_longlong, _DstBuf: [*c]wchar_t, _Radix: c_int) [*c]wchar_t;
pub extern fn _ui64tow(_Val: c_ulonglong, _DstBuf: [*c]wchar_t, _Radix: c_int) [*c]wchar_t;
pub extern fn _wtoi64(_Str: [*c]const wchar_t) c_longlong;
pub extern fn _wtoi64_l(_Str: [*c]const wchar_t, _Locale: _locale_t) c_longlong;
pub extern fn _wcstoi64(_Str: [*c]const
wchar_t, _EndPtr: [*c][*c]wchar_t,
_Radix: c_int) c_longlong;
pub extern fn _wcstoi64_l(_Str: [*c]const
wchar_t, _EndPtr: [*c][*c]wchar_t,
_Radix: c_int, _Locale: _locale_t)
c_longlong;
pub extern fn _wcstoui64(_Str: [*c]const
wchar_t, _EndPtr: [*c][*c]wchar_t,
_Radix: c_int) c_ulonglong;
pub extern fn _wcstoui64_l(_Str:
[*c]const wchar_t, _EndPtr: [*c][*c]wchar_t,
_Radix: c_int, _Locale: _locale_t)
c_ulonglong;
pub extern fn _putenv(_EnvString: [*c]const u8) c_int;
pub extern fn _wputenv(_EnvString: [*c]const wchar_t) c_int;
pub extern fn _fullpath(_FullPath: [*c]u8, _Path: [*c]const u8, _SizeInBytes: usize) [*c]u8;
pub extern fn _ecvt(_Val: f64, _NumOfDigits: c_int, _PtDec: [*c]c_int, _PtSign: [*c]c_int) [*c]u8;
pub extern fn _fcvt(_Val: f64, _NumOfDec: c_int, _PtDec: [*c]c_int, _PtSign: [*c]c_int) [*c]u8;
pub extern fn _gcvt(_Val: f64, _NumOfDigits: c_int, _DstBuf: [*c]u8) [*c]u8;
pub extern fn _atodbl(_Result: [*c]_CRT_DOUBLE, _Str: [*c]u8) c_int;
pub extern fn _atoldbl(_Result: [*c]_LDOUBLE, _Str: [*c]u8) c_int;
pub extern fn _atoflt(_Result: [*c]_CRT_FLOAT, _Str: [*c]u8) c_int;
pub extern fn _atodbl_l(_Result: [*c]_CRT_DOUBLE, _Str: [*c]u8, _Locale: _locale_t) c_int;
pub extern fn _atoldbl_l(_Result: [*c]_LDOUBLE, _Str: [*c]u8, _Locale: _locale_t) c_int;
pub extern fn _atoflt_l(_Result: [*c]_CRT_FLOAT, _Str: [*c]u8, _Locale: _locale_t) c_int;
pub extern fn _lrotl(c_ulong, c_int) c_ulong;
pub extern fn _lrotr(c_ulong, c_int) c_ulong;
pub extern fn _makepath(_Path: [*c]u8,
_Drive: [*c]const u8, _Dir: [*c]const
u8, _Filename: [*c]const u8, _Ext:
[*c]const u8) void;
pub extern fn _onexit(_Func: _onexit_t) _onexit_t;
pub extern fn _rotl64(_Val: c_ulonglong, _Shift: c_int) c_ulonglong;
pub extern fn _rotr64(Value: c_ulonglong, Shift: c_int) c_ulonglong;
pub extern fn _rotr(_Val: c_uint, _Shift: c_int) c_uint;
pub extern fn _rotl(_Val: c_uint, _Shift: c_int) c_uint;
pub extern fn _searchenv(_Filename: [*c]const u8, _EnvVar: [*c]const u8, _ResultPath: [*c]u8) void;
pub extern fn _splitpath(_FullPath:
[*c]const u8, _Drive: [*c]u8, _Dir:
[*c]u8, _Filename: [*c]u8, _Ext:
[*c]u8) void;
pub extern fn _swab(_Buf1: [*c]u8, _Buf2: [*c]u8, _SizeInBytes: c_int) void;
pub extern fn _wfullpath(_FullPath:
[*c]wchar_t, _Path: [*c]const wchar_t,
_SizeInWords: usize) [*c]wchar_t;
pub extern fn _wmakepath(_ResultPath:
[*c]wchar_t, _Drive: [*c]const wchar_t,
_Dir: [*c]const wchar_t, _Filename:
[*c]const wchar_t, _Ext: [*c]const
wchar_t) void;
pub extern fn _wsearchenv(_Filename:
[*c]const wchar_t, _EnvVar: [*c]const
wchar_t, _ResultPath: [*c]wchar_t)
void;
pub extern fn _wsplitpath(_FullPath:
[*c]const wchar_t, _Drive: [*c]wchar_t,
_Dir: [*c]wchar_t, _Filename: [*c]wchar_t,
_Ext: [*c]wchar_t) void;
pub extern fn _beep(_Frequency: c_uint, _Duration: c_uint) void;
pub extern fn _seterrormode(_Mode: c_int) void;
pub extern fn _sleep(_Duration: c_ulong) void;
pub extern fn ecvt(_Val: f64, _NumOfDigits: c_int, _PtDec: [*c]c_int, _PtSign: [*c]c_int) [*c]u8;
pub extern fn fcvt(_Val: f64, _NumOfDec: c_int, _PtDec: [*c]c_int, _PtSign: [*c]c_int) [*c]u8;
pub extern fn gcvt(_Val: f64, _NumOfDigits: c_int, _DstBuf: [*c]u8) [*c]u8;
pub extern fn itoa(_Val: c_int, _DstBuf: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn ltoa(_Val: c_long, _DstBuf: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn putenv(_EnvString: [*c]const u8) c_int;
pub extern fn swab(_Buf1: [*c]u8, _Buf2: [*c]u8, _SizeInBytes: c_int) void;
pub extern fn ultoa(_Val: c_ulong, _Dstbuf: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn onexit(_Func: _onexit_t) _onexit_t;
pub const lldiv_t = extern struct {
    quot: c_longlong,
    rem: c_longlong,
};
pub extern fn lldiv(c_longlong, c_longlong) lldiv_t;
pub extern fn llabs(c_longlong) c_longlong;
pub extern fn strtoll(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_longlong;
pub extern fn strtoull(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_ulonglong;
pub extern fn atoll([*c]const u8) c_longlong;
pub extern fn _dupenv_s(_PBuffer:
[*c][*c]u8, _PBufferSizeInBytes:
[*c]usize, _VarName: [*c]const u8)
errno_t;
pub extern fn bsearch_s(_Key: ?*const
anyopaque, _Base: ?*const anyopaque,
_NumOfElements: rsize_t, _SizeOfElements:
rsize_t, _PtFuncCompare: ?*const
fn (?*anyopaque, ?*const anyopaque,
?*const anyopaque) callconv(.c) c_int,
_Context: ?*anyopaque) ?*anyopaque;
pub extern fn getenv_s(_ReturnSize:
[*c]usize, _DstBuf: [*c]u8, _DstSize:
rsize_t, _VarName: [*c]const u8)
errno_t;
pub extern fn _itoa_s(_Value: c_int, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn _i64toa_s(_Val: c_longlong, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn _ui64toa_s(_Val: c_ulonglong, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn _ltoa_s(_Val: c_long, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn mbstowcs_s(_PtNumOfCharConverted:
[*c]usize, _DstBuf: [*c]wchar_t,
_SizeInWords: usize, _SrcBuf: [*c]const
u8, _MaxCount: usize) errno_t;
pub extern fn _mbstowcs_s_l(_PtNumOfCharConverted:
[*c]usize, _DstBuf: [*c]wchar_t,
_SizeInWords: usize, _SrcBuf: [*c]const
u8, _MaxCount: usize, _Locale: _locale_t)
errno_t;
pub extern fn _ultoa_s(_Val: c_ulong, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn wctomb_s(_SizeConverted:
[*c]c_int, _MbCh: [*c]u8, _SizeInBytes:
rsize_t, _WCh: wchar_t) errno_t;
pub extern fn _wctomb_s_l(_SizeConverted:
[*c]c_int, _MbCh: [*c]u8, _SizeInBytes:
usize, _WCh: wchar_t, _Locale: _locale_t)
errno_t;
pub extern fn wcstombs_s(_PtNumOfCharConverted:
[*c]usize, _Dst: [*c]u8, _DstSizeInBytes:
usize, _Src: [*c]const wchar_t, _MaxCountInBytes:
usize) errno_t;
pub extern fn _wcstombs_s_l(_PtNumOfCharConverted:
[*c]usize, _Dst: [*c]u8, _DstSizeInBytes:
usize, _Src: [*c]const wchar_t, _MaxCountInBytes:
usize, _Locale: _locale_t) errno_t;
pub extern fn _ecvt_s(_DstBuf: [*c]u8,
_Size: usize, _Val: f64, _NumOfDights:
c_int, _PtDec: [*c]c_int, _PtSign:
[*c]c_int) errno_t;
pub extern fn _fcvt_s(_DstBuf: [*c]u8,
_Size: usize, _Val: f64, _NumOfDec:
c_int, _PtDec: [*c]c_int, _PtSign:
[*c]c_int) errno_t;
pub extern fn _gcvt_s(_DstBuf: [*c]u8, _Size: usize, _Val: f64, _NumOfDigits: c_int) errno_t;
pub extern fn _makepath_s(_PathResult:
[*c]u8, _Size: usize, _Drive: [*c]const
u8, _Dir: [*c]const u8, _Filename:
[*c]const u8, _Ext: [*c]const u8)
errno_t;
pub extern fn _putenv_s(_Name: [*c]const u8, _Value: [*c]const u8) errno_t;
pub extern fn _searchenv_s(_Filename:
[*c]const u8, _EnvVar: [*c]const
u8, _ResultPath: [*c]u8, _SizeInBytes:
usize) errno_t;
pub extern fn _splitpath_s(_FullPath:
[*c]const u8, _Drive: [*c]u8, _DriveSize:
usize, _Dir: [*c]u8, _DirSize: usize,
_Filename: [*c]u8, _FilenameSize:
usize, _Ext: [*c]u8, _ExtSize: usize)
errno_t;
pub extern fn qsort_s(_Base: ?*anyopaque,
_NumOfElements: usize, _SizeOfElements:
usize, _PtFuncCompare: ?*const fn
(?*anyopaque, ?*const anyopaque,
?*const anyopaque) callconv(.c) c_int,
_Context: ?*anyopaque) void;
pub const struct__heapinfo = extern struct {
    _pentry: [*c]c_int,
    _size: usize,
    _useflag: c_int,
    pub const _heapwalk = __root._heapwalk;
    pub const heapwalk = __root._heapwalk;
};
pub const _HEAPINFO = struct__heapinfo;
pub extern fn __p__amblksiz() [*c]c_uint;
pub extern fn __mingw_aligned_malloc(_Size: usize, _Alignment: usize) ?*anyopaque;
pub extern fn __mingw_aligned_free(_Memory: ?*anyopaque) void;
pub extern fn __mingw_aligned_offset_realloc(_Memory:
?*anyopaque, _Size: usize, _Alignment:
usize, _Offset: usize) ?*anyopaque;
pub extern fn __mingw_aligned_offset_malloc(usize, usize, usize) ?*anyopaque;
pub extern fn __mingw_aligned_realloc(_Memory:
?*anyopaque, _Size: usize, _Offset:
usize) ?*anyopaque;
pub extern fn __mingw_aligned_msize(memblock: ?*anyopaque, alignment: usize, offset: usize) usize;
pub inline fn _mm_malloc(arg___size: usize, arg___align: usize) ?*anyopaque {
    var __size = arg___size;
    _ = &__size;
    var __align = arg___align;
    _ = &__align;
    if (__align == @as(usize, 1)) {
        return malloc(__size);
    }
    if (!((__align & (__align -% @as(usize, 1))) != 0) and (__align < @sizeOf(?*anyopaque))) {
        __align = @sizeOf(?*anyopaque);
    }
    var __mallocedMemory: ?*anyopaque = undefined;
    _ = &__mallocedMemory;
    __mallocedMemory = __mingw_aligned_malloc(__size, __align);
    return __mallocedMemory;
}
pub inline fn _mm_free(arg___p: ?*anyopaque) void {
    var __p = arg___p;
    _ = &__p;
    __mingw_aligned_free(__p);
}
pub extern fn _resetstkoflw() c_int;
pub extern fn _set_malloc_crt_max_wait(_NewValue: c_ulong) c_ulong;
pub extern fn _expand(_Memory: ?*anyopaque, _NewSize: usize) ?*anyopaque;
pub extern fn _msize(_Memory: ?*anyopaque) usize;
pub extern fn _get_sbh_threshold() usize;
pub extern fn _set_sbh_threshold(_NewValue: usize) c_int;
pub extern fn _set_amblksiz(_Value: usize) errno_t;
pub extern fn _get_amblksiz(_Value: [*c]usize) errno_t;
pub extern fn _heapadd(_Memory: ?*anyopaque, _Size: usize) c_int;
pub extern fn _heapchk() c_int;
pub extern fn _heapmin() c_int;
pub extern fn _heapset(_Fill: c_uint) c_int;
pub extern fn _heapwalk(_EntryInfo: [*c]_HEAPINFO) c_int;
pub extern fn _heapused(_Used: [*c]usize, _Commit: [*c]usize) usize;
pub extern fn _get_heap_handle() isize;
pub fn mark_alloca_s(arg__Ptr: ?*anyopaque, arg__Marker: c_uint) callconv(.c) ?*anyopaque {
    var _Ptr = arg__Ptr;
    _ = &_Ptr;
    var _Marker = arg__Marker;
    _ = &_Marker;
    if (_Ptr != null) {
        @as([*c]c_uint, @ptrCast(@alignCast(_Ptr))).* = _Marker;
        _Ptr =
        @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(_Ptr)))
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 16)))))));
    }
    return _Ptr;
}
pub fn _freea(arg__Memory: ?*anyopaque) callconv(.c) void {
    var _Memory = arg__Memory;
    _ = &_Memory;
    var _Marker: c_uint = undefined;
    _ = &_Marker;
    if (_Memory != null) {
        _Memory =
        @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(_Memory)))
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 16)))))));
        _Marker = @as([*c]c_uint, @ptrCast(@alignCast(_Memory))).*;
        if (_Marker == @as(c_uint, 56797)) {
            free(_Memory);
        }
    }
}
pub const int_least8_t = i8;
pub const uint_least8_t = u8;
pub const int_least16_t = c_short;
pub const uint_least16_t = c_ushort;
pub const int_least32_t = c_int;
pub const uint_least32_t = c_uint;
pub const int_least64_t = c_longlong;
pub const uint_least64_t = c_ulonglong;
pub const int_fast8_t = i8;
pub const uint_fast8_t = u8;
pub const int_fast16_t = c_short;
pub const uint_fast16_t = c_ushort;
pub const int_fast32_t = c_int;
pub const uint_fast32_t = c_uint;
pub const int_fast64_t = c_longlong;
pub const uint_fast64_t = c_ulonglong;
pub const intmax_t = c_longlong;
pub const uintmax_t = c_ulonglong;
pub const sig_atomic_t = c_int;
pub const __p_sig_fn_t = ?*const fn (c_int) callconv(.c) void;
pub extern fn __pxcptinfoptrs() [*c]?*anyopaque;
pub extern fn signal(_SigNum: c_int, _Func: __p_sig_fn_t) __p_sig_fn_t;
pub extern fn raise(_SigNum: c_int) c_int;
pub extern fn __pctype_func() [*c]const c_ushort;
pub extern fn __pwctype_func() [*c]const wctype_t;
pub extern var _wctype: [*c]const c_ushort;
pub extern fn iswctype(_C: wint_t, _Type: wctype_t) c_int;
pub extern fn iswalnum(_C: wint_t) c_int;
pub extern fn iswalpha(_C: wint_t) c_int;
pub extern fn iswblank(_C: wint_t) c_int;
pub extern fn iswcntrl(_C: wint_t) c_int;
pub extern fn iswdigit(_C: wint_t) c_int;
pub extern fn iswgraph(_C: wint_t) c_int;
pub extern fn iswlower(_C: wint_t) c_int;
pub extern fn iswprint(_C: wint_t) c_int;
pub extern fn iswpunct(_C: wint_t) c_int;
pub extern fn iswspace(_C: wint_t) c_int;
pub extern fn iswupper(_C: wint_t) c_int;
pub extern fn iswxdigit(_C: wint_t) c_int;
pub extern fn towlower(_C: wint_t) wint_t;
pub extern fn towupper(_C: wint_t) wint_t;
pub extern fn _iswctype_l(_C: wint_t, _Type: wctype_t, _Locale: _locale_t) c_int;
pub extern fn _iswalnum_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswalpha_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswblank_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswcntrl_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswdigit_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswgraph_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswlower_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswprint_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswpunct_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswspace_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswupper_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswxdigit_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _towlower_l(_C: wint_t, _Locale: _locale_t) wint_t;
pub extern fn _towupper_l(_C: wint_t, _Locale: _locale_t) wint_t;
pub extern fn __iswcsym(_C: wint_t) c_int;
pub extern fn __iswcsymf(_C: wint_t) c_int;
pub extern fn iswascii(_C: wint_t) c_int;
pub extern fn is_wctype(_C: wint_t, _Type: wctype_t) c_int;
pub extern fn isleadbyte(_C: c_int) c_int;
pub extern fn _iswcsym_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iswcsymf_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _isleadbyte_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn isalnum(_C: c_int) c_int;
pub extern fn isalpha(_C: c_int) c_int;
pub extern fn isblank(_C: c_int) c_int;
pub extern fn iscntrl(_C: c_int) c_int;
pub extern fn isdigit(_C: c_int) c_int;
pub extern fn isgraph(_C: c_int) c_int;
pub extern fn islower(_C: c_int) c_int;
pub extern fn isprint(_C: c_int) c_int;
pub extern fn ispunct(_C: c_int) c_int;
pub extern fn isspace(_C: c_int) c_int;
pub extern fn isupper(_C: c_int) c_int;
pub extern fn isxdigit(_C: c_int) c_int;
pub extern fn tolower(_C: c_int) c_int;
pub extern fn toupper(_C: c_int) c_int;
pub extern fn _isalnum_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isalpha_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isblank_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _iscntrl_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isdigit_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isgraph_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _islower_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isprint_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _ispunct_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isspace_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isupper_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _isxdigit_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _tolower_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn _toupper_l(_C: c_int, _Locale: _locale_t) c_int;
pub extern fn __isascii(_C: c_int) c_int;
pub extern fn __toascii(_C: c_int) c_int;
pub extern fn _tolower(_C: c_int) c_int;
pub extern fn _toupper(_C: c_int) c_int;
pub extern fn _isctype(_C: c_int, _Type: c_int) c_int;
pub extern fn __iscsym(_C: c_int) c_int;
pub extern fn __iscsymf(_C: c_int) c_int;
pub extern fn _iscsym_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _iscsymf_l(_C: wint_t, _Locale: _locale_t) c_int;
pub extern fn _isctype_l(_C: c_int, _Type: c_int, _Locale: _locale_t) c_int;
pub const _crt_unknown_app: c_int = 0;
pub const _crt_console_app: c_int = 1;
pub const _crt_gui_app: c_int = 2;
pub const enum__crt_app_type = c_uint;
pub const _crt_app_type = enum__crt_app_type;
pub extern fn _query_app_type() _crt_app_type;
pub extern fn _set_app_type(_Type: _crt_app_type) void;
pub const _crt_argv_no_arguments: c_int = 0;
pub const _crt_argv_unexpanded_arguments: c_int = 1;
pub const _crt_argv_expanded_arguments: c_int = 2;
pub const enum__crt_argv_mode = c_uint;
pub const _crt_argv_mode = enum__crt_argv_mode;
pub extern fn _configure_narrow_argv(mode: _crt_argv_mode) errno_t;
pub extern fn _configure_wide_argv(mode: _crt_argv_mode) errno_t;
pub extern fn _initialize_narrow_environment() c_int;
pub extern fn _initialize_wide_environment() c_int;
pub extern fn _get_initial_narrow_environment() [*c][*c]u8;
pub extern fn _get_initial_wide_environment() [*c][*c]wchar_t;
pub extern fn _get_narrow_winmain_command_line() [*c]u8;
pub extern fn _get_wide_winmain_command_line() [*c]wchar_t;
pub extern fn __p__acmdln() [*c][*c]u8;
pub extern fn __p__wcmdln() [*c][*c]wchar_t;
pub const _PVFV = ?*const fn () callconv(.c) void;
pub const _PIFV = ?*const fn () callconv(.c) c_int;
pub const _PVFI = ?*const fn (c_int) callconv(.c) void;
pub extern fn _initterm(_First: [*c]_PVFV, _Last: [*c]_PVFV) void;
pub extern fn _initterm_e(_First: [*c]_PIFV, _Last: [*c]_PIFV) c_int;
pub const struct__onexit_table_t = extern struct {
    _first: [*c]_PVFV,
    _last: [*c]_PVFV,
    _end: [*c]_PVFV,
    pub const _initialize_onexit_table = __root._initialize_onexit_table;
    pub const _register_onexit_function = __root._register_onexit_function;
    pub const _execute_onexit_table = __root._execute_onexit_table;
    pub const table = __root._initialize_onexit_table;
    pub const function = __root._register_onexit_function;
};
pub const _onexit_table_t = struct__onexit_table_t;
pub extern fn _initialize_onexit_table([*c]_onexit_table_t) c_int;
pub extern fn _register_onexit_function([*c]_onexit_table_t, _onexit_t) c_int;
pub extern fn _execute_onexit_table([*c]_onexit_table_t) c_int;
pub extern fn _crt_atexit(func: _PVFV) c_int;
pub extern fn _crt_at_quick_exit(func: _PVFV) c_int;
pub const _ino_t = c_ushort;
pub const ino_t = c_ushort;
pub const _dev_t = c_uint;
pub const dev_t = c_uint;
pub const _pid_t = c_longlong;
pub const pid_t = _pid_t;
pub const _mode_t = c_ushort;
pub const mode_t = _mode_t;
pub const useconds_t = c_uint;
pub const struct_timespec = extern struct {
    tv_sec: time_t,
    tv_nsec: c_long,
    pub const timespec_get = __root.timespec_get;
    pub const nanosleep = __root.nanosleep;
    pub const pthread_delay_np = __root.pthread_delay_np;
    pub const get = __root.timespec_get;
    pub const np = __root.pthread_delay_np;
};
pub const struct_itimerspec = extern struct {
    it_interval: struct_timespec,
    it_value: struct_timespec,
};
pub const _sigset_t = c_ulonglong;
pub const _beginthread_proc_type = ?*const fn (?*anyopaque) callconv(.c) void;
pub const _beginthreadex_proc_type = ?*const fn (?*anyopaque) callconv(.c) c_uint;
pub extern fn _beginthread(_StartAddress:
_beginthread_proc_type, _StackSize:
c_uint, _ArgList: ?*anyopaque) usize;
pub extern fn _endthread() noreturn;
pub extern fn _beginthreadex(_Security:
?*anyopaque, _StackSize: c_uint,
_StartAddress: _beginthreadex_proc_type,
_ArgList: ?*anyopaque, _InitFlag:
c_uint, _ThrdAddr: [*c]c_uint) usize;
pub extern fn _endthreadex(_Retval: c_uint) noreturn;
pub const _tls_callback_type = ?*const fn (?*anyopaque, c_ulong, ?*anyopaque) callconv(.c) void;
pub extern fn _register_thread_local_exe_atexit_callback(callback: _tls_callback_type) void;
pub extern fn _cexit() void;
pub extern fn _c_exit() void;
pub extern fn _getpid() c_int;
pub extern fn _cwait(_TermStat: [*c]c_int, _ProcHandle: isize, _Action: c_int) isize;
pub extern fn _execl(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _execle(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _execlp(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _execlpe(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _execv(_Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8) isize;
pub extern fn _execve(_Filename:
[*c]const u8, _ArgList: [*c]const
[*c]const u8, _Env: [*c]const [*c]const
u8) isize;
pub extern fn _execvp(_Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8) isize;
pub extern fn _execvpe(_Filename:
[*c]const u8, _ArgList: [*c]const
[*c]const u8, _Env: [*c]const [*c]const
u8) isize;
pub extern fn _spawnl(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _spawnle(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _spawnlp(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _spawnlpe(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _wexecl(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexecle(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexeclp(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexeclpe(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexecv(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecve(_Filename:
[*c]const wchar_t, _ArgList: [*c]const
[*c]const wchar_t, _Env: [*c]const
[*c]const wchar_t) isize;
pub extern fn _wexecvp(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecvpe(_Filename:
[*c]const wchar_t, _ArgList: [*c]const
[*c]const wchar_t, _Env: [*c]const
[*c]const wchar_t) isize;
pub extern fn _loaddll(_Filename: [*c]u8) isize;
pub extern fn _unloaddll(_Handle: isize) c_int;
pub extern fn _getdllprocaddr(_Handle:
isize, _ProcedureName: [*c]u8, _Ordinal:
isize) ?*const fn () callconv(.c)
c_int;
pub extern fn getpid() c_int;
pub extern fn cwait(_TermStat: [*c]c_int, _ProcHandle: isize, _Action: c_int) isize;
pub extern fn execl(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) c_int;
pub extern fn execle(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) c_int;
pub extern fn execlp(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) c_int;
pub extern fn execlpe(_Filename: [*c]const u8, _ArgList: [*c]const u8, ...) c_int;
pub extern fn spawnl(c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn spawnle(c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn spawnlp(c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn spawnlpe(c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn execv(_Filename: [*c]const u8, _ArgList: [*c]const [*c]u8) c_int;
pub extern fn execve(_Filename: [*c]const
u8, _ArgList: [*c]const [*c]u8, _Env:
[*c]const [*c]u8) c_int;
pub extern fn execvp(_Filename: [*c]const u8, _ArgList: [*c]const [*c]u8) c_int;
pub extern fn execvpe(_Filename:
[*c]const u8, _ArgList: [*c]const
[*c]u8, _Env: [*c]const [*c]u8) c_int;
pub extern fn spawnv(c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]u8) isize;
pub extern fn spawnve(c_int, _Filename:
[*c]const u8, _ArgList: [*c]const
[*c]u8, _Env: [*c]const [*c]u8) isize;
pub extern fn spawnvp(c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]u8) isize;
pub extern fn spawnvpe(c_int, _Filename:
[*c]const u8, _ArgList: [*c]const
[*c]u8, _Env: [*c]const [*c]u8) isize;
pub extern var optind: c_int;
pub extern var optopt: c_int;
pub extern var opterr: c_int;
pub extern var optarg: [*c]u8;
pub extern fn getopt(nargc: c_int, nargv: [*c]const [*c]u8, options: [*c]const u8) c_int;
pub extern fn sleep(c_uint) c_uint;
pub extern fn usleep(useconds_t) c_int;
pub extern fn ftruncate(c_int, off_t) c_int;
pub extern fn ftruncate64(c_int, _off64_t) c_int;
pub extern fn truncate([*c]const u8, off_t) c_int;
pub extern fn truncate64([*c]const u8, _off64_t) c_int;
pub extern fn _wassert(_Message: [*c]const wchar_t, _File: [*c]const wchar_t, _Line: c_uint) void;
pub extern fn _assert(_Message: [*c]const u8, _File: [*c]const u8, _Line: c_uint) void;
pub const struct___timeb32 = extern struct {
    time: __time32_t,
    millitm: c_ushort,
    timezone: c_short,
    dstflag: c_short,
    pub const _ftime32 = __root._ftime32;
    pub const _ftime32_s = __root._ftime32_s;
    pub const ftime32 = __root._ftime32;
    pub const s = __root._ftime32_s;
};
pub const struct_timeb = extern struct {
    time: time_t,
    millitm: c_ushort,
    timezone: c_short,
    dstflag: c_short,
    pub const ftime = __root.ftime;
};
pub const struct___timeb64 = extern struct {
    time: __time64_t,
    millitm: c_ushort,
    timezone: c_short,
    dstflag: c_short,
    pub const _ftime64 = __root._ftime64;
    pub const _ftime64_s = __root._ftime64_s;
    pub const ftime64 = __root._ftime64;
    pub const s = __root._ftime64_s;
};
pub extern fn _ftime64(_Time: [*c]struct___timeb64) void;
pub extern fn _ftime32(_Time: [*c]struct___timeb32) void;
pub const struct__timespec32 = extern struct {
    tv_sec: __time32_t,
    tv_nsec: c_long,
    pub const _timespec32_get = __root._timespec32_get;
    pub const nanosleep32 = __root.nanosleep32;
    pub const pthread_delay32_np = __root.pthread_delay32_np;
    pub const get = __root._timespec32_get;
    pub const np = __root.pthread_delay32_np;
};
pub const struct__timespec64 = extern struct {
    tv_sec: __time64_t,
    tv_nsec: c_long,
    pub const _timespec64_get = __root._timespec64_get;
    pub const nanosleep64 = __root.nanosleep64;
    pub const pthread_delay64_np = __root.pthread_delay64_np;
    pub const get = __root._timespec64_get;
    pub const np = __root.pthread_delay64_np;
};
pub const ftime = @extern(*const fn ([*c]struct_timeb) callconv(.c) c_int, .{ .name = "ftime64" });
pub extern fn _ftime32_s(_Time: [*c]struct___timeb32) errno_t;
pub extern fn _ftime64_s(_Time: [*c]struct___timeb64) errno_t;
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
    pub const asctime = __root.asctime;
    pub const _gmtime32_s = __root._gmtime32_s;
    pub const _localtime32_s = __root._localtime32_s;
    pub const _mktime32 = __root._mktime32;
    pub const _mkgmtime32 = __root._mkgmtime32;
    pub const _gmtime64_s = __root._gmtime64_s;
    pub const _localtime64_s = __root._localtime64_s;
    pub const _mktime64 = __root._mktime64;
    pub const _mkgmtime64 = __root._mkgmtime64;
    pub const _getsystime = __root._getsystime;
    pub const _setsystime = __root._setsystime;
    pub const _wasctime = __root._wasctime;
    pub const localtime_s = __root.localtime_s;
    pub const gmtime_s = __root.gmtime_s;
    pub const mktime = __root.mktime;
    pub const _mkgmtime = __root._mkgmtime;
    pub const s = __root._gmtime32_s;
    pub const mktime32 = __root._mktime32;
    pub const mkgmtime32 = __root._mkgmtime32;
    pub const mktime64 = __root._mktime64;
    pub const mkgmtime64 = __root._mkgmtime64;
    pub const getsystime = __root._getsystime;
    pub const setsystime = __root._setsystime;
    pub const wasctime = __root._wasctime;
    pub const mkgmtime = __root._mkgmtime;
};
pub extern fn __daylight() [*c]c_int;
pub extern fn __dstbias() [*c]c_long;
pub extern fn __timezone() [*c]c_long;
pub extern fn __tzname() [*c][*c]u8;
pub extern fn _get_daylight(_Daylight: [*c]c_int) errno_t;
pub extern fn _get_dstbias(_Daylight_savings_bias: [*c]c_long) errno_t;
pub extern fn _get_timezone(_Timezone: [*c]c_long) errno_t;
pub extern fn _get_tzname(_ReturnValue:
[*c]usize, _Buffer: [*c]u8, _SizeInBytes:
usize, _Index: c_int) errno_t;
pub extern fn asctime(_Tm: [*c]const struct_tm) [*c]u8;
pub extern fn asctime_s(_Buf: [*c]u8, _SizeInWords: usize, _Tm: [*c]const struct_tm) errno_t;
pub extern fn _ctime32(_Time: [*c]const __time32_t) [*c]u8;
pub extern fn _ctime32_s(_Buf: [*c]u8, _SizeInBytes: usize, _Time: [*c]const __time32_t) errno_t;
pub extern fn clock() clock_t;
pub extern fn _difftime32(_Time1: __time32_t, _Time2: __time32_t) f64;
pub extern fn _gmtime32(_Time: [*c]const __time32_t) [*c]struct_tm;
pub extern fn _gmtime32_s(_Tm: [*c]struct_tm, _Time: [*c]const __time32_t) errno_t;
pub extern fn _localtime32(_Time: [*c]const __time32_t) [*c]struct_tm;
pub extern fn _localtime32_s(_Tm: [*c]struct_tm, _Time: [*c]const __time32_t) errno_t;
pub extern fn strftime(noalias _Buf:
[*c]u8, _SizeInBytes: usize, noalias
_Format: [*c]const u8, noalias _Tm:
[*c]const struct_tm) usize;
pub extern fn _strftime_l(noalias
_Buf: [*c]u8, _Max_size: usize, noalias
_Format: [*c]const u8, noalias _Tm:
[*c]const struct_tm, _Locale: _locale_t)
usize;
pub extern fn _strdate(_Buffer: [*c]u8) [*c]u8;
pub extern fn _strdate_s(_Buf: [*c]u8, _SizeInBytes: usize) errno_t;
pub extern fn _strtime(_Buffer: [*c]u8) [*c]u8;
pub extern fn _strtime_s(_Buf: [*c]u8, _SizeInBytes: usize) errno_t;
pub extern fn _time32(_Time: [*c]__time32_t) __time32_t;
pub extern fn _timespec32_get(_Ts: [*c]struct__timespec32, _Base: c_int) c_int;
pub extern fn _mktime32(_Tm: [*c]struct_tm) __time32_t;
pub extern fn _mkgmtime32(_Tm: [*c]struct_tm) __time32_t;
pub extern fn tzset() void;
pub extern fn _tzset() void;
pub extern fn _difftime64(_Time1: __time64_t, _Time2: __time64_t) f64;
pub extern fn _ctime64(_Time: [*c]const __time64_t) [*c]u8;
pub extern fn _ctime64_s(_Buf: [*c]u8, _SizeInBytes: usize, _Time: [*c]const __time64_t) errno_t;
pub extern fn _gmtime64(_Time: [*c]const __time64_t) [*c]struct_tm;
pub extern fn _gmtime64_s(_Tm: [*c]struct_tm, _Time: [*c]const __time64_t) errno_t;
pub extern fn _localtime64(_Time: [*c]const __time64_t) [*c]struct_tm;
pub extern fn _localtime64_s(_Tm: [*c]struct_tm, _Time: [*c]const __time64_t) errno_t;
pub extern fn _mktime64(_Tm: [*c]struct_tm) __time64_t;
pub extern fn _mkgmtime64(_Tm: [*c]struct_tm) __time64_t;
pub extern fn _time64(_Time: [*c]__time64_t) __time64_t;
pub extern fn _timespec64_get(_Ts: [*c]struct__timespec64, _Base: c_int) c_int;
pub extern fn _getsystime(_Tm: [*c]struct_tm) c_uint;
pub extern fn _setsystime(_Tm: [*c]struct_tm, _MilliSec: c_uint) c_uint;
pub extern fn _wasctime(_Tm: [*c]const struct_tm) [*c]wchar_t;
pub extern fn _wasctime_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _Tm: [*c]const struct_tm) errno_t;
pub extern fn _wctime32(_Time: [*c]const __time32_t) [*c]wchar_t;
pub extern fn _wctime32_s(_Buf: [*c]wchar_t,
_SizeInWords: usize, _Time: [*c]const
__time32_t) errno_t;
pub extern fn wcsftime(noalias _Buf:
[*c]wchar_t, _SizeInWords: usize,
noalias _Format: [*c]const wchar_t,
noalias _Tm: [*c]const struct_tm)
usize;
pub extern fn _wcsftime_l(noalias
_Buf: [*c]wchar_t, _SizeInWords:
usize, noalias _Format: [*c]const
wchar_t, noalias _Tm: [*c]const struct_tm,
_Locale: _locale_t) usize;
pub extern fn _wstrdate(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wstrdate_s(_Buf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wstrtime(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wstrtime_s(_Buf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wctime64(_Time: [*c]const __time64_t) [*c]wchar_t;
pub extern fn _wctime64_s(_Buf: [*c]wchar_t,
_SizeInWords: usize, _Time: [*c]const
__time64_t) errno_t;
pub const _wctime =
@extern(*const fn (_Time: [*c]const
time_t) callconv(.c) [*c]wchar_t,
.{ .name = "_wctime64" });
pub const _wctime_s =
@extern(*const fn (_Buffer: [*c]wchar_t,
_SizeInWords: usize, _Time: [*c]const
time_t) callconv(.c) errno_t, .{
.name = "_wctime64_s" });
pub const time = @extern(*const fn (_Time: [*c]time_t) callconv(.c) time_t, .{ .name = "_time64" });
pub const timespec_get =
@extern(*const fn (_Ts: [*c]struct_timespec,
_Base: c_int) callconv(.c) c_int,
.{ .name = "_timespec64_get" });
pub const difftime =
@extern(*const fn (_Time1: time_t,
_Time2: time_t) callconv(.c) f64,
.{ .name = "_difftime64" });
pub const localtime =
@extern(*const fn (_Time: [*c]const
time_t) callconv(.c) [*c]struct_tm,
.{ .name = "_localtime64" });
pub const localtime_s =
@extern(*const fn (_Tm: [*c]struct_tm,
_Time: [*c]const time_t) callconv(.c)
errno_t, .{ .name = "_localtime64_s"
});
pub const gmtime =
@extern(*const fn (_Time: [*c]const
time_t) callconv(.c) [*c]struct_tm,
.{ .name = "_gmtime64" });
pub const gmtime_s =
@extern(*const fn (_Tm: [*c]struct_tm,
_Time: [*c]const time_t) callconv(.c)
errno_t, .{ .name = "_gmtime64_s"
});
pub const ctime =
@extern(*const fn (_Time: [*c]const
time_t) callconv(.c) [*c]u8, .{ .name
= "_ctime64" });
pub const ctime_s =
@extern(*const fn (_Buf: [*c]u8,
_SizeInBytes: usize, _Time: [*c]const
time_t) callconv(.c) errno_t, .{
.name = "_ctime64_s" });
pub const mktime =
@extern(*const fn (_Tm: [*c]struct_tm)
callconv(.c) time_t, .{ .name = "_mktime64"
});
pub const _mkgmtime =
@extern(*const fn (_Tm: [*c]struct_tm)
callconv(.c) time_t, .{ .name = "_mkgmtime64"
});
pub extern var daylight: c_int;
pub extern var timezone: c_long;
pub extern var tzname: [2][*c]u8;
pub const struct_timeval = extern struct {
    tv_sec: c_long,
    tv_usec: c_long,
    pub const mingw_gettimeofday = __root.mingw_gettimeofday;
    pub const gettimeofday = __root.mingw_gettimeofday;
};
pub const struct_timezone = extern struct {
    tz_minuteswest: c_int,
    tz_dsttime: c_int,
};
pub extern fn mingw_gettimeofday(p: [*c]struct_timeval, z: [*c]struct_timezone) c_int;
pub const clockid_t = c_int;
pub extern fn nanosleep32(request:
[*c]const struct__timespec32, remain:
[*c]struct__timespec32) c_int;
pub extern fn nanosleep64(request:
[*c]const struct__timespec64, remain:
[*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:2298:85:
// warning: cdecl calling convention ignored on inline function
pub inline fn nanosleep(arg_request:
[*c]const struct_timespec, arg_remain:
[*c]struct_timespec) c_int {
    var request = arg_request;
    _ = &request;
    var remain = arg_remain;
    _ = &remain;
    return nanosleep64(@ptrCast(@alignCast(request)), @ptrCast(@alignCast(remain)));
}
pub extern fn clock_nanosleep32(clock_id:
clockid_t, flags: c_int, request:
[*c]const struct__timespec32, remain:
[*c]struct__timespec32) c_int;
pub extern fn clock_nanosleep64(clock_id:
clockid_t, flags: c_int, request:
[*c]const struct__timespec64, remain:
[*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:2304:85:
// warning: cdecl calling convention ignored on inline function
pub inline fn clock_nanosleep(arg_clock_id:
clockid_t, arg_flags: c_int, arg_request:
[*c]const struct_timespec, arg_remain:
[*c]struct_timespec) c_int {
    var clock_id = arg_clock_id;
    _ = &clock_id;
    var flags = arg_flags;
    _ = &flags;
    var request = arg_request;
    _ = &request;
    var remain = arg_remain;
    _ = &remain;
    return clock_nanosleep64(clock_id,
    flags, @ptrCast(@alignCast(request)),
    @ptrCast(@alignCast(remain)));
}
pub extern fn clock_getres32(clock_id: clockid_t, res: [*c]struct__timespec32) c_int;
pub extern fn clock_getres64(clock_id: clockid_t, res: [*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:2310:85:
// warning: cdecl calling convention ignored on inline function
pub inline fn clock_getres(arg_clock_id: clockid_t, arg_res: [*c]struct_timespec) c_int {
    var clock_id = arg_clock_id;
    _ = &clock_id;
    var res = arg_res;
    _ = &res;
    return clock_getres64(clock_id, @ptrCast(@alignCast(res)));
}
pub extern fn clock_gettime32(clock_id: clockid_t, tp: [*c]struct__timespec32) c_int;
pub extern fn clock_gettime64(clock_id: clockid_t, tp: [*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:2316:85:
// warning: cdecl calling convention ignored on inline function
pub inline fn clock_gettime(arg_clock_id: clockid_t, arg_tp: [*c]struct_timespec) c_int {
    var clock_id = arg_clock_id;
    _ = &clock_id;
    var tp = arg_tp;
    _ = &tp;
    return clock_gettime64(clock_id, @ptrCast(@alignCast(tp)));
}
pub extern fn clock_settime32(clock_id: clockid_t, tp: [*c]const struct__timespec32) c_int;
pub extern fn clock_settime64(clock_id: clockid_t, tp: [*c]const struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_eval.c:2322:85:
// warning: cdecl calling convention ignored on inline function
pub inline fn clock_settime(arg_clock_id: clockid_t, arg_tp: [*c]const struct_timespec) c_int {
    var clock_id = arg_clock_id;
    _ = &clock_id;
    var tp = arg_tp;
    _ = &tp;
    return clock_settime64(clock_id, @ptrCast(@alignCast(tp)));
}
pub const struct_sched_param = extern struct {
    sched_priority: c_int,
};
pub extern fn sched_yield() c_int;
pub extern fn sched_get_priority_min(pol: c_int) c_int;
pub extern fn sched_get_priority_max(pol: c_int) c_int;
pub extern fn sched_getscheduler(pid: pid_t) c_int;
pub extern fn sched_setscheduler(pid: pid_t, pol: c_int, param: [*c]const struct_sched_param) c_int;
pub extern fn pthread_timechange_handler_np(dummy: ?*anyopaque) ?*anyopaque;
pub extern fn pthread_delay32_np(interval: [*c]const struct__timespec32) c_int;
pub extern fn pthread_delay64_np(interval: [*c]const struct__timespec64) c_int;
pub inline fn pthread_delay_np(arg_interval: [*c]const struct_timespec) c_int {
    var interval = arg_interval;
    _ = &interval;
    return pthread_delay64_np(@ptrCast(@alignCast(interval)));
}
pub extern fn pthread_num_processors_np() c_int;
pub extern fn pthread_set_num_processors_np(n: c_int) c_int;
pub const pthread_once_t = c_long;
pub const pthread_mutexattr_t = c_uint;
pub const pthread_key_t = c_uint;
pub const pthread_barrierattr_t = ?*anyopaque;
pub const pthread_condattr_t = c_int;
pub const pthread_rwlockattr_t = c_int;
pub const pthread_t = usize;
pub const _pthread_cleanup = struct__pthread_cleanup;
pub const struct__pthread_cleanup = extern struct {
    func: ?*const fn (?*anyopaque) callconv(.c) void,
    arg: ?*anyopaque,
    next: [*c]_pthread_cleanup,
};
pub const struct_pthread_attr_t = extern struct {
    p_state: c_uint,
    stack: ?*anyopaque,
    s_size: usize,
    param: struct_sched_param,
    pub const pthread_attr_setschedparam = __root.pthread_attr_setschedparam;
    pub const pthread_attr_getschedparam = __root.pthread_attr_getschedparam;
    pub const pthread_attr_setschedpolicy = __root.pthread_attr_setschedpolicy;
    pub const pthread_attr_getschedpolicy = __root.pthread_attr_getschedpolicy;
    pub const _pthread_get_state = __root._pthread_get_state;
    pub const _pthread_set_state = __root._pthread_set_state;
    pub const pthread_attr_init = __root.pthread_attr_init;
    pub const pthread_attr_destroy = __root.pthread_attr_destroy;
    pub const pthread_attr_setdetachstate = __root.pthread_attr_setdetachstate;
    pub const pthread_attr_getdetachstate = __root.pthread_attr_getdetachstate;
    pub const pthread_attr_setinheritsched = __root.pthread_attr_setinheritsched;
    pub const pthread_attr_getinheritsched = __root.pthread_attr_getinheritsched;
    pub const pthread_attr_setscope = __root.pthread_attr_setscope;
    pub const pthread_attr_getscope = __root.pthread_attr_getscope;
    pub const pthread_attr_getstack = __root.pthread_attr_getstack;
    pub const pthread_attr_setstack = __root.pthread_attr_setstack;
    pub const pthread_attr_getstackaddr = __root.pthread_attr_getstackaddr;
    pub const pthread_attr_setstackaddr = __root.pthread_attr_setstackaddr;
    pub const pthread_attr_getstacksize = __root.pthread_attr_getstacksize;
    pub const pthread_attr_setstacksize = __root.pthread_attr_setstacksize;
    pub const setschedparam = __root.pthread_attr_setschedparam;
    pub const getschedparam = __root.pthread_attr_getschedparam;
    pub const setschedpolicy = __root.pthread_attr_setschedpolicy;
    pub const getschedpolicy = __root.pthread_attr_getschedpolicy;
    pub const state = __root._pthread_get_state;
    pub const init = __root.pthread_attr_init;
    pub const destroy = __root.pthread_attr_destroy;
    pub const setdetachstate = __root.pthread_attr_setdetachstate;
    pub const getdetachstate = __root.pthread_attr_getdetachstate;
    pub const setinheritsched = __root.pthread_attr_setinheritsched;
    pub const getinheritsched = __root.pthread_attr_getinheritsched;
    pub const setscope = __root.pthread_attr_setscope;
    pub const getscope = __root.pthread_attr_getscope;
    pub const getstack = __root.pthread_attr_getstack;
    pub const setstack = __root.pthread_attr_setstack;
    pub const getstackaddr = __root.pthread_attr_getstackaddr;
    pub const setstackaddr = __root.pthread_attr_setstackaddr;
    pub const getstacksize = __root.pthread_attr_getstacksize;
    pub const setstacksize = __root.pthread_attr_setstacksize;
};
pub const pthread_attr_t = struct_pthread_attr_t;
pub extern fn pthread_attr_setschedparam(attr:
[*c]pthread_attr_t, param: [*c]const
struct_sched_param) c_int;
pub extern fn pthread_attr_getschedparam(attr:
[*c]const pthread_attr_t, param:
[*c]struct_sched_param) c_int;
pub extern fn pthread_getschedparam(thread:
pthread_t, pol: [*c]c_int, param:
[*c]struct_sched_param) c_int;
pub extern fn pthread_setschedparam(thread:
pthread_t, pol: c_int, param: [*c]const
struct_sched_param) c_int;
pub extern fn pthread_attr_setschedpolicy(attr: [*c]pthread_attr_t, pol: c_int) c_int;
pub extern fn pthread_attr_getschedpolicy(attr: [*c]const pthread_attr_t, pol: [*c]c_int) c_int;
pub const pthread_spinlock_t = isize;
pub const pthread_mutex_t = isize;
pub const pthread_cond_t = isize;
pub const pthread_rwlock_t = isize;
pub const pthread_barrier_t = ?*anyopaque;
pub extern var _pthread_key_dest: [*c]?*const fn (?*anyopaque) callconv(.c) void;
pub extern fn pthread_key_create(key:
[*c]pthread_key_t, dest: ?*const
fn (?*anyopaque) callconv(.c) void)
c_int;
pub extern fn pthread_key_delete(key: pthread_key_t) c_int;
pub extern fn pthread_getspecific(key: pthread_key_t) ?*anyopaque;
pub extern fn pthread_setspecific(key: pthread_key_t, value: ?*const anyopaque) c_int;
pub extern fn pthread_self() pthread_t;
pub extern fn pthread_once(o: [*c]pthread_once_t, func: ?*const fn () callconv(.c) void) c_int;
pub extern fn pthread_testcancel() void;
pub extern fn pthread_equal(t1: pthread_t, t2: pthread_t) c_int;
pub extern fn pthread_tls_init() void;
pub extern fn _pthread_cleanup_dest(t: pthread_t) void;
pub extern fn pthread_get_concurrency(val: [*c]c_int) c_int;
pub extern fn pthread_set_concurrency(val: c_int) c_int;
pub extern fn pthread_exit(res: ?*anyopaque) void;
pub extern fn _pthread_invoke_cancel() void;
pub extern fn pthread_cancel(t: pthread_t) c_int;
pub extern fn pthread_kill(t: pthread_t, sig: c_int) c_int;
pub extern fn _pthread_get_state(attr: [*c]const pthread_attr_t, flag: c_uint) c_uint;
pub extern fn _pthread_set_state(attr: [*c]pthread_attr_t, flag: c_uint, val: c_uint) c_int;
pub extern fn pthread_setcancelstate(state: c_int, oldstate: [*c]c_int) c_int;
pub extern fn pthread_setcanceltype(@"type": c_int, oldtype: [*c]c_int) c_int;
pub extern fn pthread_create_wrapper(args: ?*anyopaque) c_uint;
pub extern fn pthread_create(th:
[*c]pthread_t, attr: [*c]const pthread_attr_t,
func: ?*const fn (?*anyopaque) callconv(.c)
?*anyopaque, arg: ?*anyopaque) c_int;
pub extern fn pthread_join(t: pthread_t, res: [*c]?*anyopaque) c_int;
pub extern fn pthread_detach(t: pthread_t) c_int;
pub extern fn pthread_setname_np(thread: pthread_t, name: [*c]const u8) c_int;
pub extern fn pthread_getname_np(thread: pthread_t, name: [*c]u8, len: usize) c_int;
pub extern fn pthread_rwlock_init(rwlock_:
[*c]pthread_rwlock_t, attr: [*c]const
pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlock_wrlock(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedwrlock32(rwlock:
[*c]pthread_rwlock_t, ts: [*c]const
struct__timespec32) c_int;
pub extern fn pthread_rwlock_timedwrlock64(rwlock:
[*c]pthread_rwlock_t, ts: [*c]const
struct__timespec64) c_int;
pub inline fn pthread_rwlock_timedwrlock(arg_rwlock:
[*c]pthread_rwlock_t, arg_ts: [*c]const
struct_timespec) c_int {
    var rwlock = arg_rwlock;
    _ = &rwlock;
    var ts = arg_ts;
    _ = &ts;
    return pthread_rwlock_timedwrlock64(rwlock, @ptrCast(@alignCast(ts)));
}
pub extern fn pthread_rwlock_rdlock(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedrdlock32(l:
[*c]pthread_rwlock_t, ts: [*c]const
struct__timespec32) c_int;
pub extern fn pthread_rwlock_timedrdlock64(l:
[*c]pthread_rwlock_t, ts: [*c]const
struct__timespec64) c_int;
pub inline fn pthread_rwlock_timedrdlock(arg_l:
[*c]pthread_rwlock_t, arg_ts: [*c]const
struct_timespec) c_int {
    var l = arg_l;
    _ = &l;
    var ts = arg_ts;
    _ = &ts;
    return pthread_rwlock_timedrdlock64(l, @ptrCast(@alignCast(ts)));
}
pub extern fn pthread_rwlock_unlock(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_tryrdlock(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_trywrlock(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_destroy(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_cond_init(cv: [*c]pthread_cond_t, a: [*c]const pthread_condattr_t) c_int;
pub extern fn pthread_cond_destroy(cv: [*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_signal(cv: [*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_broadcast(cv: [*c]pthread_cond_t) c_int;
pub extern fn pthread_cond_wait(cv: [*c]pthread_cond_t, external_mutex: [*c]pthread_mutex_t) c_int;
pub extern fn pthread_cond_timedwait32(cv:
[*c]pthread_cond_t, external_mutex:
[*c]pthread_mutex_t, t: [*c]const
struct__timespec32) c_int;
pub extern fn pthread_cond_timedwait64(cv:
[*c]pthread_cond_t, external_mutex:
[*c]pthread_mutex_t, t: [*c]const
struct__timespec64) c_int;
pub inline fn pthread_cond_timedwait(arg_cv:
[*c]pthread_cond_t, arg_external_mutex:
[*c]pthread_mutex_t, arg_t: [*c]const
struct_timespec) c_int {
    var cv = arg_cv;
    _ = &cv;
    var external_mutex = arg_external_mutex;
    _ = &external_mutex;
    var t = arg_t;
    _ = &t;
    return pthread_cond_timedwait64(cv, external_mutex, @ptrCast(@alignCast(t)));
}
pub extern fn pthread_cond_timedwait32_relative_np(cv:
[*c]pthread_cond_t, external_mutex:
[*c]pthread_mutex_t, t: [*c]const
struct__timespec32) c_int;
pub extern fn pthread_cond_timedwait64_relative_np(cv:
[*c]pthread_cond_t, external_mutex:
[*c]pthread_mutex_t, t: [*c]const
struct__timespec64) c_int;
pub inline fn pthread_cond_timedwait_relative_np(arg_cv:
[*c]pthread_cond_t, arg_external_mutex:
[*c]pthread_mutex_t, arg_t: [*c]const
struct_timespec) c_int {
    var cv = arg_cv;
    _ = &cv;
    var external_mutex = arg_external_mutex;
    _ = &external_mutex;
    var t = arg_t;
    _ = &t;
    return pthread_cond_timedwait64_relative_np(cv, external_mutex, @ptrCast(@alignCast(t)));
}
pub extern fn pthread_mutex_lock(m: [*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_timedlock32(m:
[*c]pthread_mutex_t, ts: [*c]const
struct__timespec32) c_int;
pub extern fn pthread_mutex_timedlock64(m:
[*c]pthread_mutex_t, ts: [*c]const
struct__timespec64) c_int;
pub inline fn pthread_mutex_timedlock(arg_m:
[*c]pthread_mutex_t, arg_ts: [*c]const
struct_timespec) c_int {
    var m = arg_m;
    _ = &m;
    var ts = arg_ts;
    _ = &ts;
    return pthread_mutex_timedlock64(m, @ptrCast(@alignCast(ts)));
}
pub extern fn pthread_mutex_unlock(m: [*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_trylock(m: [*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_init(m: [*c]pthread_mutex_t, a: [*c]const pthread_mutexattr_t) c_int;
pub extern fn pthread_mutex_destroy(m: [*c]pthread_mutex_t) c_int;
pub extern fn pthread_barrier_destroy(b: [*c]pthread_barrier_t) c_int;
pub extern fn pthread_barrier_init(b:
[*c]pthread_barrier_t, attr: ?*const
anyopaque, count: c_uint) c_int;
pub extern fn pthread_barrier_wait(b: [*c]pthread_barrier_t) c_int;
pub extern fn pthread_spin_init(l: [*c]pthread_spinlock_t, pshared: c_int) c_int;
pub extern fn pthread_spin_destroy(l: [*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_lock(l: [*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_trylock(l: [*c]pthread_spinlock_t) c_int;
pub extern fn pthread_spin_unlock(l: [*c]pthread_spinlock_t) c_int;
pub extern fn pthread_attr_init(attr: [*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_destroy(attr: [*c]pthread_attr_t) c_int;
pub extern fn pthread_attr_setdetachstate(a: [*c]pthread_attr_t, flag: c_int) c_int;
pub extern fn pthread_attr_getdetachstate(a: [*c]const pthread_attr_t, flag: [*c]c_int) c_int;
pub extern fn pthread_attr_setinheritsched(a: [*c]pthread_attr_t, flag: c_int) c_int;
pub extern fn pthread_attr_getinheritsched(a: [*c]const pthread_attr_t, flag: [*c]c_int) c_int;
pub extern fn pthread_attr_setscope(a: [*c]pthread_attr_t, flag: c_int) c_int;
pub extern fn pthread_attr_getscope(a: [*c]const pthread_attr_t, flag: [*c]c_int) c_int;
pub extern fn pthread_attr_getstack(attr:
[*c]const pthread_attr_t, stack:
[*c]?*anyopaque, size: [*c]usize)
c_int;
pub extern fn pthread_attr_setstack(attr:
[*c]pthread_attr_t, stack: ?*anyopaque,
size: usize) c_int;
pub extern fn pthread_attr_getstackaddr(attr:
[*c]const pthread_attr_t, stack:
[*c]?*anyopaque) c_int;
pub extern fn pthread_attr_setstackaddr(attr: [*c]pthread_attr_t, stack: ?*anyopaque) c_int;
pub extern fn pthread_attr_getstacksize(attr: [*c]const pthread_attr_t, size: [*c]usize) c_int;
pub extern fn pthread_attr_setstacksize(attr: [*c]pthread_attr_t, size: usize) c_int;
pub extern fn pthread_mutexattr_init(a: [*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_destroy(a: [*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_gettype(a: [*c]const pthread_mutexattr_t, @"type": [*c]c_int) c_int;
pub extern fn pthread_mutexattr_settype(a: [*c]pthread_mutexattr_t, @"type": c_int) c_int;
pub extern fn pthread_mutexattr_getpshared(a:
[*c]const pthread_mutexattr_t, @"type":
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_setpshared(a: [*c]pthread_mutexattr_t, @"type": c_int) c_int;
pub extern fn pthread_mutexattr_getprotocol(a:
[*c]const pthread_mutexattr_t, @"type":
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_setprotocol(a: [*c]pthread_mutexattr_t, @"type": c_int) c_int;
pub extern fn pthread_mutexattr_getprioceiling(a:
[*c]const pthread_mutexattr_t, prio:
[*c]c_int) c_int;
pub extern fn pthread_mutexattr_setprioceiling(a: [*c]pthread_mutexattr_t, prio: c_int) c_int;
pub extern fn pthread_getconcurrency() c_int;
pub extern fn pthread_setconcurrency(new_level: c_int) c_int;
pub extern fn pthread_condattr_destroy(a: [*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_init(a: [*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_getpshared(a: [*c]const pthread_condattr_t, s: [*c]c_int) c_int;
pub extern fn pthread_condattr_setpshared(a: [*c]pthread_condattr_t, s: c_int) c_int;
pub extern fn pthread_condattr_getclock(attr:
[*c]const pthread_condattr_t, clock_id:
[*c]clockid_t) c_int;
pub extern fn pthread_condattr_setclock(attr: [*c]pthread_condattr_t, clock_id: clockid_t) c_int;
pub extern fn pthread_barrierattr_init(attr: [*c]?*anyopaque) c_int;
pub extern fn pthread_barrierattr_destroy(attr: [*c]?*anyopaque) c_int;
pub extern fn pthread_barrierattr_setpshared(attr: [*c]?*anyopaque, s: c_int) c_int;
pub extern fn pthread_barrierattr_getpshared(attr: [*c]?*anyopaque, s: [*c]c_int) c_int;
pub extern fn pthread_getclean() [*c][*c]struct__pthread_cleanup;
pub extern fn pthread_gethandle(t: pthread_t) ?*anyopaque;
pub extern fn pthread_getevent() ?*anyopaque;
pub extern fn _pthread_tryjoin(t: pthread_t, res: [*c]?*anyopaque) c_int;
pub extern fn pthread_rwlockattr_destroy(a: [*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_getpshared(a: [*c]pthread_rwlockattr_t, s: [*c]c_int) c_int;
pub extern fn pthread_rwlockattr_init(a: [*c]pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlockattr_setpshared(a: [*c]pthread_rwlockattr_t, s: c_int) c_int;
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
pub extern var __zibra_eof: c_int;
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
const enum_unnamed_1 = c_int;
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
var __zibra_v16906_yystate: yy_state_fast_t = undefined;
var __zibra_v16913_yyerrstatus: c_int = undefined;
var __zibra_v16920_yystacksize: c_longlong = undefined;
var __zibra_v16929_yyssa: [200]yy_state_t = undefined;
var __zibra_v16937_yyss: [*c]yy_state_t = undefined;
var __zibra_v16948_yyssp: [*c]yy_state_t = undefined;
var __zibra_v16957_yyvsa: [200]Lexptr = undefined;
var __zibra_v16965_yyvs: [*c]Lexptr = undefined;
var __zibra_v16976_yyvsp: [*c]Lexptr = undefined;
var __zibra_v16983_yyn: c_int = undefined;
var __zibra_v16990_yyresult: c_int = undefined;
var __zibra_v16997_yytoken: yysymbol_kind_t = undefined;
var __zibra_v17004_yyval: Lexptr = undefined;
var __zibra_v17011_yylen: c_int = undefined;
var __zibra_v18961_yylhs: c_int = undefined;
var __zibra_v18980_yyi: c_int = undefined;
var __zibra_v17094_yysize: c_longlong = undefined;
var __zibra_v17139_yyss1: [*c]yy_state_t = undefined;
var __zibra_v17147_yyptr: [*c]union_yyalloc = undefined;
var __zibra_v17313_yynewbytes: c_longlong = undefined;
var __zibra_v17211_yynewbytes: c_longlong = undefined;
var __zibra_pc: usize = 237;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v16990_yyresult;
},
2 => {
efree(@ptrCast(@alignCast(__zibra_v16937_yyss)));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if (__zibra_v16937_yyss != @as([*c]yy_state_t,
@ptrCast(@alignCast(&__zibra_v16929_yyssa))))
2 else 1; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (__zibra_v16948_yyssp != __zibra_v16937_yyss) 7 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v16948_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_v16976_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
yydestruct("Cleanup: popping", @as(yysymbol_kind_t,
yystos[@bitCast(@as(isize, @intCast(@as(c_int,
__zibra_v16948_yyssp.*))))]), __zibra_v16976_yyvsp);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v16948_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v17011_yylen))));
__zibra_pc = 4; continue :__zibra_machine;
},
9 => {
__zibra_v16976_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v17011_yylen))));
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
yydestruct("Cleanup: discarding lookahead", __zibra_v16997_yytoken, &yylval);
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v16997_yytoken =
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
__zibra_v16990_yyresult = 2;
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
__zibra_v16990_yyresult = 1;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = 12; continue :__zibra_machine;

},
19 => {
__zibra_v16990_yyresult = 0;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = 206; continue :__zibra_machine;

},
21 => {
__zibra_v16906_yystate = __zibra_v16983_yyn;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
(blk: {
        const ref = &__zibra_v16976_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yylval;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (true) 35 else 22; continue :__zibra_machine;
},
24 => {
__zibra_v16906_yystate = __zibra_v16948_yyssp.*;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v16948_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v16976_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
yydestruct("Error: popping", @as(yysymbol_kind_t,
yystos[@bitCast(@as(isize, @intCast(__zibra_v16906_yystate)))]),
__zibra_v16976_yyvsp);
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_pc = 17; continue :__zibra_machine;

},
29 => {
__zibra_pc = if (__zibra_v16948_yyssp == __zibra_v16937_yyss) 28 else 27; continue :__zibra_machine;
},
30 => {
__zibra_pc = if (@as(c_int, 0) < __zibra_v16983_yyn) 22 else 29; continue :__zibra_machine;
},
31 => {
__zibra_v16983_yyn = yytable[@bitCast(@as(isize, @intCast(__zibra_v16983_yyn)))];
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc =
if (((@as(c_int, 0) <= __zibra_v16983_yyn)
and (__zibra_v16983_yyn <= @as(c_int,
110))) and (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v16983_yyn)))])
== YYSYMBOL_YYerror)) 31 else 29;
continue :__zibra_machine;
},
33 => {
__zibra_v16983_yyn += YYSYMBOL_YYerror;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_pc = if (!(__zibra_v16983_yyn == -@as(c_int, 11))) 33 else 29; continue :__zibra_machine;
},
35 => {
__zibra_v16983_yyn = yypact[@bitCast(@as(isize, @intCast(__zibra_v16906_yystate)))];
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v16913_yyerrstatus = 3;
__zibra_pc = 23; continue :__zibra_machine;
},
37 => {
__zibra_pc = 36; continue :__zibra_machine;

},
38 => {
__zibra_v16906_yystate = __zibra_v16948_yyssp.*;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_v17011_yylen = 0;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v16948_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v17011_yylen))));
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v16976_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v17011_yylen))));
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
yydestruct("Error: discarding", __zibra_v16997_yytoken, &yylval);
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_pc = if (yychar <= @as(c_int, 0)) 47 else 49; continue :__zibra_machine;
},
51 => {
__zibra_pc = if (__zibra_v16913_yyerrstatus == @as(c_int, 3)) 50 else 45; continue :__zibra_machine;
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
__zibra_pc = if (!(__zibra_v16913_yyerrstatus != 0)) 53 else 51; continue :__zibra_machine;
},
55 => {
__zibra_v16997_yytoken =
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
__zibra_v16906_yystate =
if (((@as(c_int, 0) <= __zibra_v18980_yyi)
and (__zibra_v18980_yyi <= @as(c_int,
110))) and (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v18980_yyi)))])
== @as(c_int, __zibra_v16948_yyssp.*)))
@as(c_int, yytable[@bitCast(@as(isize,
@intCast(__zibra_v18980_yyi)))])
else @as(c_int, yydefgoto[@bitCast(@as(isize,
@intCast(__zibra_v18961_yylhs)))]);
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
_ = &__zibra_v18980_yyi;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v18980_yyi =
@as(c_int, yypgoto[@bitCast(@as(isize,
@intCast(__zibra_v18961_yylhs)))])
+ @as(c_int, __zibra_v16948_yyssp.*);
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
_ = &__zibra_v18961_yylhs;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v18961_yylhs =
@as(c_int, yyr1[@bitCast(@as(isize,
@intCast(__zibra_v16983_yyn)))])
- @as(c_int, 28);
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
(blk: {
        const ref = &__zibra_v16976_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = __zibra_v17004_yyval;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v17011_yylen = 0;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_v16948_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v17011_yylen))));
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v16976_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v17011_yylen))));
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
return 1;
},
67 => {
e_tree = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
69 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
70 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
73 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
76 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
79 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
82 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
85 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
88 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
91 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 91; continue :__zibra_machine;
},
93 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
94 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
97 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 97; continue :__zibra_machine;
},
99 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
100 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
103 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
106 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@as(c_int, 0)];
__zibra_pc = 65; continue :__zibra_machine;
},
109 => {
set_regex(__zibra_v16976_yyvsp[@as(c_int,
0)].*.s + @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1))))));
__zibra_pc = 65; continue :__zibra_machine;
},
110 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@as(c_int, 0)];
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@as(c_int, 0)];
__zibra_pc = 65; continue :__zibra_machine;
},
112 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
113 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 65; continue :__zibra_machine;
},
115 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
117 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
119 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
121 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
123 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.s =
__zibra_v16976_yyvsp[@as(c_int, 0)].*.s;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
__zibra_v17004_yyval = __zibra_v16976_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 65; continue :__zibra_machine;
},
125 => {
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v16976_yyvsp[@as(c_int,
0)];
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
__zibra_pc = switch (__zibra_v16983_yyn) {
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
__zibra_v17004_yyval =
__zibra_v16976_yyvsp[@bitCast(@as(isize,
@intCast(@as(c_int, 1) - __zibra_v17011_yylen)))];
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
__zibra_v17011_yylen = yyr2[@bitCast(@as(isize, @intCast(__zibra_v16983_yyn)))];
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_pc = 128; continue :__zibra_machine;

},
130 => {
__zibra_pc = 55; continue :__zibra_machine;

},
131 => {
__zibra_pc = if (__zibra_v16983_yyn == @as(c_int, 0)) 130 else 129; continue :__zibra_machine;
},
132 => {
__zibra_v16983_yyn = yydefact[@bitCast(@as(isize, @intCast(__zibra_v16906_yystate)))];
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
        const ref = &__zibra_v16976_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yylval;
__zibra_pc = 134; continue :__zibra_machine;
},
136 => {
__zibra_v16906_yystate = __zibra_v16983_yyn;
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
__zibra_v16913_yyerrstatus -= 1;
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_pc = if (__zibra_v16913_yyerrstatus != 0) 137 else 136; continue :__zibra_machine;
},
139 => {
__zibra_pc = 128; continue :__zibra_machine;

},
140 => {
__zibra_v16983_yyn = -__zibra_v16983_yyn;
__zibra_pc = 139; continue :__zibra_machine;
},
141 => {
__zibra_pc = 55; continue :__zibra_machine;

},
142 => {
__zibra_pc = if (false) 141 else 140; continue :__zibra_machine;
},
143 => {
__zibra_pc = if (__zibra_v16983_yyn <= @as(c_int, 0)) 142 else 138; continue :__zibra_machine;
},
144 => {
__zibra_v16983_yyn = yytable[@bitCast(@as(isize, @intCast(__zibra_v16983_yyn)))];
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_pc = 132; continue :__zibra_machine;

},
146 => {
__zibra_pc =
if (((__zibra_v16983_yyn < @as(c_int,
0)) or (@as(c_int, 110) < __zibra_v16983_yyn))
or (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v16983_yyn)))])
!= __zibra_v16997_yytoken)) 145 else
144; continue :__zibra_machine;
},
147 => {
__zibra_v16983_yyn += __zibra_v16997_yytoken;
__zibra_pc = 146; continue :__zibra_machine;
},
148 => {
_ = @as(c_int, 0);
__zibra_pc = 147; continue :__zibra_machine;
},
149 => {
__zibra_v16997_yytoken = YYSYMBOL_YYEOF;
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
__zibra_v16997_yytoken = YYSYMBOL_YYerror;
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
yychar = 257;
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
__zibra_v16997_yytoken =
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
__zibra_pc = if (__zibra_v16983_yyn == -@as(c_int, 11)) 160 else 159; continue :__zibra_machine;
},
162 => {
__zibra_v16983_yyn = yypact[@bitCast(@as(isize, @intCast(__zibra_v16906_yystate)))];
__zibra_pc = 161; continue :__zibra_machine;
},
163 => {
__zibra_pc = 162; continue :__zibra_machine;

},
164 => {
__zibra_pc = 19; continue :__zibra_machine;

},
165 => {
__zibra_pc = if (__zibra_v16906_yystate == @as(c_int, 21)) 164 else 163; continue :__zibra_machine;
},
166 => {
__zibra_pc = 17; continue :__zibra_machine;

},
167 => {
__zibra_pc =
if (((__zibra_v16937_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v16920_yystacksize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))) <= __zibra_v16948_yyssp)
166 else 165; continue :__zibra_machine;
},
168 => {
_ = @as(c_int, 0);
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
__zibra_v16976_yyvsp =
(__zibra_v16965_yyvs + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v17094_yysize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 168; continue :__zibra_machine;
},
170 => {
__zibra_v16948_yyssp =
(__zibra_v16937_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v17094_yysize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 169; continue :__zibra_machine;
},
171 => {
efree(@ptrCast(@alignCast(__zibra_v17139_yyss1)));
__zibra_pc = 170; continue :__zibra_machine;
},
172 => {
__zibra_pc =
if (__zibra_v17139_yyss1 != @as([*c]yy_state_t,
@ptrCast(@alignCast(&__zibra_v16929_yyssa))))
171 else 170; continue :__zibra_machine;
},
173 => {
__zibra_pc = if (true) 180 else 172; continue :__zibra_machine;
},
174 => {
__zibra_pc = if (!false) 172 else 173; continue :__zibra_machine;
},
175 => {
__zibra_v17147_yyptr += @as(usize,
@bitCast(@as(isize, @intCast(@divTrunc(__zibra_v17313_yynewbytes,
@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(@TypeOf(__zibra_v17147_yyptr.*)))))))))));
__zibra_pc = 174; continue :__zibra_machine;
},
176 => {
__zibra_v17313_yynewbytes =
(__zibra_v16920_yystacksize * @as(c_longlong,
@bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(__zibra_v16965_yyvs.*)))))))
+ (@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_longlong, 1));
__zibra_pc = 175; continue :__zibra_machine;
},
177 => {
__zibra_v16965_yyvs = &__zibra_v17147_yyptr.*.yyvs_alloc;
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
_ = __builtin.memcpy(@as(?*anyopaque,
@ptrCast(@alignCast(&__zibra_v17147_yyptr.*.yyvs_alloc))),
@as(?*const anyopaque, @ptrCast(@alignCast(__zibra_v16965_yyvs))),
@as(c_ulonglong, @bitCast(@as(c_longlong,
__zibra_v17094_yysize))) *% @sizeOf(@TypeOf(__zibra_v16965_yyvs.*)));
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
_ = &__zibra_v17313_yynewbytes;
__zibra_pc = 178; continue :__zibra_machine;
},
180 => {
__zibra_v17313_yynewbytes = undefined;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
__zibra_pc = if (true) 188 else 173; continue :__zibra_machine;
},
182 => {
__zibra_pc = if (!false) 173 else 181; continue :__zibra_machine;
},
183 => {
__zibra_v17147_yyptr += @as(usize,
@bitCast(@as(isize, @intCast(@divTrunc(__zibra_v17211_yynewbytes,
@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(@TypeOf(__zibra_v17147_yyptr.*)))))))))));
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_v17211_yynewbytes =
(__zibra_v16920_yystacksize * @as(c_longlong,
@bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(__zibra_v16937_yyss.*)))))))
+ (@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_longlong, 1));
__zibra_pc = 183; continue :__zibra_machine;
},
185 => {
__zibra_v16937_yyss = &__zibra_v17147_yyptr.*.yyss_alloc;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
_ = __builtin.memcpy(@as(?*anyopaque,
@ptrCast(@alignCast(&__zibra_v17147_yyptr.*.yyss_alloc))),
@as(?*const anyopaque, @ptrCast(@alignCast(__zibra_v16937_yyss))),
@as(c_ulonglong, @bitCast(@as(c_longlong,
__zibra_v17094_yysize))) *% @sizeOf(@TypeOf(__zibra_v16937_yyss.*)));
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
_ = &__zibra_v17211_yynewbytes;
__zibra_pc = 186; continue :__zibra_machine;
},
188 => {
__zibra_v17211_yynewbytes = undefined;
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_pc = 15; continue :__zibra_machine;

},
190 => {
__zibra_pc = if (!(__zibra_v17147_yyptr != null)) 189 else 181; continue :__zibra_machine;
},
191 => {
_ = &__zibra_v17147_yyptr;
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
__zibra_v17147_yyptr =
@as([*c]union_yyalloc, @ptrCast(@alignCast(malloc(@as(c_ulonglong,
@bitCast(@as(c_longlong, (__zibra_v16920_yystacksize
* (@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(yy_state_t)))))
+ @as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(Lexptr))))))) +
(@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_longlong, 1)))))))));
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
_ = &__zibra_v17139_yyss1;
__zibra_pc = 192; continue :__zibra_machine;
},
194 => {
__zibra_v17139_yyss1 = __zibra_v16937_yyss;
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_v16920_yystacksize = 32000;
__zibra_pc = 194; continue :__zibra_machine;
},
196 => {
__zibra_pc =
if (@as(c_longlong, 32000) < __zibra_v16920_yystacksize)
195 else 194; continue :__zibra_machine;
},
197 => {
__zibra_v16920_yystacksize *= 2;
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
__zibra_pc = 15; continue :__zibra_machine;

},
199 => {
__zibra_pc =
if (@as(c_longlong, 32000) <= __zibra_v16920_yystacksize)
198 else 197; continue :__zibra_machine;
},
200 => {
_ = &__zibra_v17094_yysize;
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_v17094_yysize =
@divExact(@as(c_longlong, @bitCast(@intFromPtr(__zibra_v16948_yyssp)
-% @intFromPtr(__zibra_v16937_yyss))),
@sizeOf(yy_state_t)) + @as(c_longlong,
1);
__zibra_pc = 200; continue :__zibra_machine;
},
202 => {
__zibra_pc =
if (((__zibra_v16937_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v16920_yystacksize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))) <= __zibra_v16948_yyssp)
201 else 165; continue :__zibra_machine;
},
203 => {
__zibra_v16948_yyssp.* = @as(yy_state_t, @truncate(__zibra_v16906_yystate));
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
_ = false and ((@as(c_int, 0) <=
__zibra_v16906_yystate) and (__zibra_v16906_yystate
< @as(c_int, 52)));
__zibra_pc = 203; continue :__zibra_machine;
},
205 => {
_ = @as(c_int, 0);
__zibra_pc = 204; continue :__zibra_machine;
},
206 => {
__zibra_v16948_yyssp += 1;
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
_ = &__zibra_v17011_yylen;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
__zibra_v17011_yylen = 0;
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
_ = &__zibra_v17004_yyval;
__zibra_pc = 211; continue :__zibra_machine;
},
213 => {
__zibra_v17004_yyval = undefined;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
_ = &__zibra_v16997_yytoken;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_v16997_yytoken = YYSYMBOL_YYEMPTY;
__zibra_pc = 214; continue :__zibra_machine;
},
216 => {
_ = &__zibra_v16990_yyresult;
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
__zibra_v16990_yyresult = undefined;
__zibra_pc = 216; continue :__zibra_machine;
},
218 => {
_ = &__zibra_v16983_yyn;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_v16983_yyn = undefined;
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
_ = &__zibra_v16976_yyvsp;
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_v16976_yyvsp = __zibra_v16965_yyvs;
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
_ = &__zibra_v16965_yyvs;
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
__zibra_v16965_yyvs = @ptrCast(@alignCast(&__zibra_v16957_yyvsa));
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
_ = &__zibra_v16957_yyvsa;
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
__zibra_v16957_yyvsa = undefined;
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
_ = &__zibra_v16948_yyssp;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
__zibra_v16948_yyssp = __zibra_v16937_yyss;
__zibra_pc = 226; continue :__zibra_machine;
},
228 => {
_ = &__zibra_v16937_yyss;
__zibra_pc = 227; continue :__zibra_machine;
},
229 => {
__zibra_v16937_yyss = @ptrCast(@alignCast(&__zibra_v16929_yyssa));
__zibra_pc = 228; continue :__zibra_machine;
},
230 => {
_ = &__zibra_v16929_yyssa;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
__zibra_v16929_yyssa = undefined;
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
_ = &__zibra_v16920_yystacksize;
__zibra_pc = 231; continue :__zibra_machine;
},
233 => {
__zibra_v16920_yystacksize = 200;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
_ = &__zibra_v16913_yyerrstatus;
__zibra_pc = 233; continue :__zibra_machine;
},
235 => {
__zibra_v16913_yyerrstatus = 0;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
_ = &__zibra_v16906_yystate;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v16906_yystate = 0;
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
    while ((@as(c_int, s.*) != @as(c_int, '\x00')) and !(isspace(@as(uchar, s.*)) != 0)) {
        s += 1;
    }
    return @truncate(@divExact(@as(c_longlong,
    @bitCast(@intFromPtr(s) -% @intFromPtr(t))),
    @sizeOf(u8)));
}
pub fn eval_lex() callconv(.c) c_int {
    var p: c_int = undefined;
    _ = &p;
    yylval = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 10)));
    while (isspace(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) {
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
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, p + @as(c_int,
        1)))) *% @sizeOf(u8), 11)));
                    _ =
        strncpy(yylval.*.s, &b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))], @bitCast(@as(c_longlong,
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
                yylval.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, 2) *% @sizeOf(u8), 12)));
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
                yylval.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, 2) *% @sizeOf(u8), 12)));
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
    if (isdigit(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) {
        while (isdigit(@as(uchar, b_cmd[@bitCast(@as(isize, @intCast(iscan)))])) != 0) {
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
    if ((isalpha(@as(uchar, b_cmd[@bitCast(@as(isize,
    @intCast(iscan)))])) != 0) or (@as(c_int,
    b_cmd[@bitCast(@as(isize, @intCast(iscan)))])
    == @as(c_int, '_'))) {
        p = iscan;
        while (((((isalpha(@as(uchar,
        b_cmd[@bitCast(@as(isize, @intCast(iscan)))]))
        != 0) and !(isspace(@as(uchar, b_cmd
        [@bitCast(@as(isize, @intCast(iscan)))]))
        != 0)) or (isdigit(@as(uchar, b_cmd
        [@bitCast(@as(isize, @intCast(iscan)))]))
        != 0)) or (@as(c_int, b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))]) == @as(c_int,
        '_'))) or (@as(c_int, b_cmd[@bitCast(@as(isize,
        @intCast(iscan)))]) == @as(c_int,
        '.'))) {
            iscan += 1;
        }
        yylval.*.s =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, (iscan -
        p) + @as(c_int, 1)))) *% @sizeOf(u8),
        14)));
        _ =
        strncpy(yylval.*.s, &b_cmd[@bitCast(@as(isize,
        @intCast(p)))], @bitCast(@as(c_longlong,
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
    _ = !!((q != null) and (s != null)) or ((blk: {
        _assert("q && s", "cobra_eval.y", 238);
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
const enum_unnamed_2 = c_uint;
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
                                
                   _ = fprintf(__acrt_iob_func(2),
        "error: invalid use of %s in constraint\n",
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
                                
                   _ = fprintf(__acrt_iob_func(2),
        "error: invalid use of %s in constraint\n",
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
        fprintf(__acrt_iob_func(2), "error: invalid use of %s in constraint\n",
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
        fprintf(__acrt_iob_func(2), "error: invalid use of %s in constraint\n",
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
        fprintf(__acrt_iob_func(2), "error: invalid use of %s in constraint\n",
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
        fprintf(__acrt_iob_func(2), "error: invalid use of %s in constraint\n",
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
    _ = fprintf(__acrt_iob_func(2), "error: invalid operator (%d) in constraint\n", op);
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
            _ = fprintf(__acrt_iob_func(2), "bad field type '%s'\n", lft.*.s);
            return -@as(c_int, 1);
        }
    }
    if (rgt.*.typ == @as(c_int, '.')) {
        re = field_type(rgt.*.s);
        if (!(re != 0)) {
            _ = fprintf(__acrt_iob_func(2), "bad field type '%s'\n", rgt.*.s);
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
                        _ =
        fprintf(__acrt_iob_func(2), "error: bad field (non-int) of bound var "
        ++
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
                        _ = fprintf(__acrt_iob_func(2), "error: divsion by zero\n");
                    } else {
                        rval = @divTrunc(evaluate(q, n.*.lft, te_call, ix), rval);
                    }
                    break :blk;
                },
                @as(c_int, '%') => {
                    rval = evaluate(q, n.*.rgt, te_call, ix);
                    if (rval == @as(c_int, 0)) {
                        _ = fprintf(__acrt_iob_func(2), "error: modulo of zero\n");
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
                        _ = fprintf(__acrt_iob_func(2), "%s:%d (%s) invalid use of ':', expect " ++
        "int, saw string (%s %s)\n",
        q.*.fnm, q.*.lnr, q.*.txt, if (n.*.lft
        != null) n.*.lft.*.s else @as([*c]u8,
        @constCast("")), if (n.*.rgt != null)
        n.*.rgt.*.s else @as([*c]u8, @constCast("")));
                    }
                    break :blk;
                },
                else => {
                    _ = fprintf(__acrt_iob_func(2), "expr: unknown type %d\n", n.*.typ);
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
pub const _WIN32 = @as(c_int, 1);
pub const _WIN64 = @as(c_int, 1);
pub const WIN32 = @as(c_int, 1);
pub const __WIN32 = @as(c_int, 1);
pub const __WIN32__ = @as(c_int, 1);
pub const WINNT = @as(c_int, 1);
pub const __WINNT = @as(c_int, 1);
pub const __WINNT__ = @as(c_int, 1);
pub const WIN64 = @as(c_int, 1);
pub const __WIN64 = @as(c_int, 1);
pub const __WIN64__ = @as(c_int, 1);
pub const __MINGW64__ = @as(c_int, 1);
pub const __MSVCRT__ = @as(c_int, 1);
pub const __MINGW32__ = @as(c_int, 1);
pub const __declspec = @compileError("unable to translate C expr: unexpected " ++
"token '__attribute__'");
// <builtin>:34:9
pub const _cdecl = @compileError("unable to translate macro: undefined identifier `__cdecl__`");
// <builtin>:35:9
pub const __cdecl = @compileError("unable to translate macro: undefined identifier `__cdecl__`");
// <builtin>:36:9
pub const _stdcall = @compileError("unable to translate macro: undefined identifier `__stdcall__`");
// <builtin>:37:9
pub const __stdcall = @compileError("unable to translate macro: undefined " ++
"identifier `__stdcall__`");
// <builtin>:38:9
pub const _fastcall = @compileError("unable to translate macro: undefined " ++
"identifier `__fastcall__`");
// <builtin>:39:9
pub const __fastcall = @compileError("unable to translate macro: undefined " ++
"identifier `__fastcall__`");
// <builtin>:40:9
pub const _thiscall = @compileError("unable to translate macro: undefined " ++
"identifier `__thiscall__`");
// <builtin>:41:9
pub const __thiscall = @compileError("unable to translate macro: undefined " ++
"identifier `__thiscall__`");
// <builtin>:42:9
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined " ++
"identifier `address_space`");
// <builtin>:50:9
pub const __seg_fs = @compileError("unable to translate macro: undefined " ++
"identifier `address_space`");
// <builtin>:51:9
pub const __FXSR__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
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
pub const __WCHAR_UNSIGNED__ = @as(c_int, 1);
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = @as(c_long, 2147483647);
pub const __LONG_WIDTH__ = @as(c_int, 32);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 16);
pub const __WINT_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 16);
pub const __INTMAX_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 4);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 2);
pub const __SIZEOF_WINT_T__ = @as(c_int, 2);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_longlong;
pub const __UINTPTR_TYPE__ = c_ulonglong;
pub const __INTMAX_TYPE__ = c_longlong;
pub const intmax_c_suffix = @compileError("unable to translate macro: undefined identifier `LL`");
// <builtin>:129:9
pub const __INTMAX_C = __helpers.ll_suffix;
pub const __UINTMAX_TYPE__ = c_ulonglong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined " ++
"identifier `ULL`");
// <builtin>:132:9
pub const __UINTMAX_C = __helpers.ull_suffix;
pub const __PTRDIFF_TYPE__ = c_longlong;
pub const __SIZE_TYPE__ = c_ulonglong;
pub const __WCHAR_TYPE__ = c_ushort;
pub const __WINT_TYPE__ = c_ushort;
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
pub const __INT64_TYPE__ = c_longlong;
pub const __INT64_FMTd__ = "lld";
pub const __INT64_FMTi__ = "lli";
pub const int64_c_suffix = @compileError("unable to translate macro: undefined identifier `LL`");
// <builtin>:158:9
pub const __INT64_C = __helpers.ll_suffix;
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
// <builtin>:183:9
pub const __UINT32_C = __helpers.u_suffix;
pub const __UINT32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulonglong;
pub const __UINT64_FMTo__ = "llo";
pub const __UINT64_FMTu__ = "llu";
pub const __UINT64_FMTx__ = "llx";
pub const __UINT64_FMTX__ = "llX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined " ++
"identifier `ULL`");
// <builtin>:192:9
pub const __UINT64_C = __helpers.ull_suffix;
pub const __UINT64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __INT64_MAX__ = @as(c_longlong, 9223372036854775807);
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
pub const __INT_LEAST64_TYPE__ = c_longlong;
pub const __INT_LEAST64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "lld";
pub const INT_LEAST64_FMTi__ = "lli";
pub const __UINT_LEAST64_TYPE__ = c_ulonglong;
pub const __UINT_LEAST64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const UINT_LEAST64_FMTo__ = "llo";
pub const UINT_LEAST64_FMTu__ = "llu";
pub const UINT_LEAST64_FMTx__ = "llx";
pub const UINT_LEAST64_FMTX__ = "llX";
pub const __INT_FAST64_TYPE__ = c_longlong;
pub const __INT_FAST64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "lld";
pub const INT_FAST64_FMTi__ = "lli";
pub const __UINT_FAST64_TYPE__ = c_ulonglong;
pub const __UINT_FAST64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const UINT_FAST64_FMTo__ = "llo";
pub const UINT_FAST64_FMTu__ = "llu";
pub const UINT_FAST64_FMTx__ = "llx";
pub const UINT_FAST64_FMTX__ = "llX";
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
pub const __pic__ = @as(c_int, 2);
pub const __PIC__ = @as(c_int, 2);
pub const __MSVCRT_VERSION__ = @as(c_int, 0xE00);
pub const _WIN32_WINNT = @as(c_int, 0x0a00);
pub const __CRT__NO_INLINE = @as(c_int, 1);
pub const threadlocaleinfostruct = struct_threadlocaleinfostruct;
pub const threadmbcinfostruct = struct_threadmbcinfostruct;
pub const __lc_time_data = struct___lc_time_data;
pub const localeinfo_struct = struct_localeinfo_struct;
pub const tagLC_ID = struct_tagLC_ID;
pub const _finddata32_t = struct__finddata32_t;
pub const _finddata32i64_t = struct__finddata32i64_t;
pub const _finddata64i32_t = struct__finddata64i32_t;
pub const __finddata64_t = struct___finddata64_t;
pub const _wfinddata32_t = struct__wfinddata32_t;
pub const _wfinddata32i64_t = struct__wfinddata32i64_t;
pub const _wfinddata64i32_t = struct__wfinddata64i32_t;
pub const _wfinddata64_t = struct__wfinddata64_t;
pub const _iobuf = struct__iobuf;
pub const _div_t = struct__div_t;
pub const _ldiv_t = struct__ldiv_t;
pub const _heapinfo = struct__heapinfo;
pub const timespec = struct_timespec;
pub const itimerspec = struct_itimerspec;
pub const __timeb32 = struct___timeb32;
pub const timeb = struct_timeb;
pub const __timeb64 = struct___timeb64;
pub const _timespec32 = struct__timespec32;
pub const _timespec64 = struct__timespec64;
pub const tm = struct_tm;
pub const timeval = struct_timeval;
pub const sched_param = struct_sched_param;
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

extern fn @"llvm.va_start.p0"(*anyopaque) callconv(.c) void;
extern fn @"llvm.va_end.p0"(*anyopaque) callconv(.c) void;
