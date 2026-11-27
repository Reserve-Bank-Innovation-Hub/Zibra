// Generated translation, modified by Zibra on 2026-11-02.
// Sources: reference/upstream/src/cobra_links.c and pinned Zig/MinGW headers.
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:10:101:
// warning: cdecl calling convention ignored on inline function
pub inline fn __debugbreak() void {
    __zibra_debugbreak();
}
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:15:132:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:185:105:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:207:105:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:1683:108:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:2297:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:2303:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:2309:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:2315:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_links.c:2321:85:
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
    pub const do_eval = __root.do_eval;
    pub const evaluate = __root.evaluate;
    pub const matches_suppress = __root.matches_suppress;
    pub const skip_cond = __root.skip_cond;
    pub const skip_stmnt = __root.skip_stmnt;
    pub const empty_case_stmnt = __root.empty_case_stmnt;
    pub const break_links_range = __root.break_links_range;
    pub const goto_links_range = __root.goto_links_range;
    pub const else_links_range = __root.else_links_range;
    pub const switch_links_range = __root.switch_links_range;
    pub const likely_decl = __root.likely_decl;
    pub const is_it_static = __root.is_it_static;
    pub const find_in_list = __root.find_in_list;
    pub const v_new = __root.v_new;
    pub const all_uppercase = __root.all_uppercase;
    pub const add_scope = __root.add_scope;
    pub const possible_typedef = __root.possible_typedef;
    pub const find_decl = __root.find_decl;
    pub const not_prototype = __root.not_prototype;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
    pub const cond = __root.skip_cond;
    pub const stmnt = __root.skip_stmnt;
    pub const decl = __root.likely_decl;
    pub const static = __root.is_it_static;
    pub const new = __root.v_new;
    pub const uppercase = __root.all_uppercase;
    pub const typedef = __root.possible_typedef;
    pub const prototype = __root.not_prototype;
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
pub extern fn prep_prog([*c]FILE) c_int;
pub extern fn regex_match(c_int, [*c]const u8) c_int;
pub extern fn setexists([*c]const u8) c_int;
pub extern fn xxparse() c_int;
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
pub extern fn what_type([*c]FILE, Renum) void;
pub extern fn wrap_stats() void;
pub const struct_Lnrs = extern struct {
    nv: [*c]Prim,
    fnr: c_int,
    nxt: [*c]Lnrs,
};
pub const Lnrs = struct_Lnrs;
pub const TrackVar = struct_TrackVar;
pub const struct_TrackVar = extern struct {
    lst: [*c]Lnrs,
    t: [*c]Prim,
    cnt: c_int,
    nxt: [*c]TrackVar,
    pub const connect_gotos = __root.connect_gotos;
    pub const gotos = __root.connect_gotos;
};
pub const struct_ThreadLocal_links = extern struct {
    n: c_int,
    bad_cnt: c_int,
    good_cnt: c_int,
    breakdest: [*c]Prim,
    remem: [128][*c]Prim,
};
pub const ThreadLocal_links = struct_ThreadLocal_links;
pub var seen_goto_links: c_int = 0;
pub var seen_else_links: c_int = 0;
pub var seen_switch_links: c_int = 0;
pub var seen_break_links: c_int = 0;
pub var seen_symbols: c_int = 0;
pub var thr: [*c]ThreadLocal_links = null;
pub export var track_fd: [*c]FILE = null;
pub fn skip_cond(arg_mycur: [*c]Prim) callconv(.c) [*c]Prim {
    var mycur = arg_mycur;
    _ = &mycur;
    while (!(strcmp(mycur.*.txt, "(") == @as(c_int, 0))) {
        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
    }
    if (!(mycur.*.jmp != null)) {
        return null;
    }
    mycur = mycur.*.jmp;
    mycur =
    @ptrCast(@alignCast(if (mycur !=
    null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
    else @as(?*anyopaque, null)));
    while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
    }
    return mycur;
}
pub fn skip_stmnt(arg_mycur: [*c]Prim) callconv(.c) [*c]Prim {
var __zibra_v15984_mycur: @TypeOf(arg_mycur) = undefined;
var __zibra_v15992_t: [*c]Prim = undefined;
var __zibra_v16000_q: [*c]Prim = undefined;
var __zibra_v16007_lev: c_int = undefined;
var __zibra_pc: usize = 48;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v15984_mycur;
},
2 => {
__zibra_pc =
if (strcmp(__zibra_v15984_mycur.*.typ,
"cmnt") == @as(c_int, 0)) 3 else
1; continue :__zibra_machine;
},
3 => {
__zibra_v15984_mycur =
@ptrCast(@alignCast(if (__zibra_v15984_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v15984_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v15984_mycur =
@ptrCast(@alignCast(if (__zibra_v15984_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v15984_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 2; continue :__zibra_machine;
},
5 => {
__zibra_pc =
if (!(strcmp(__zibra_v15984_mycur.*.txt,
";") == @as(c_int, 0))) 6 else 4;
continue :__zibra_machine;
},
6 => {
__zibra_v15984_mycur =
@ptrCast(@alignCast(if (__zibra_v15984_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v15984_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
return null;
},
8 => {
__zibra_pc = if (!(__zibra_v15984_mycur != null)) 7 else 5; continue :__zibra_machine;
},
9 => {
__zibra_v15984_mycur = skip_cond(__zibra_v15984_mycur);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_pc = if (true) 20 else 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (__zibra_v16007_lev == @as(c_int, 0)) 9 else 10; continue :__zibra_machine;
},
12 => {
__zibra_v16007_lev -= 1;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if (strcmp(__zibra_v15984_mycur.*.txt,
"while") == @as(c_int, 0)) 12 else
10; continue :__zibra_machine;
},
14 => {
__zibra_v16007_lev += 1;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_pc =
if (strcmp(__zibra_v15984_mycur.*.txt,
"do") == @as(c_int, 0)) 14 else 13;
continue :__zibra_machine;
},
16 => {
__zibra_pc =
if (((@as(c_int, __zibra_v15984_mycur.*.curly)
== @as(c_int, __zibra_v16000_q.*.curly))
and (@as(c_int, __zibra_v15984_mycur.*.round)
== @as(c_int, __zibra_v16000_q.*.round)))
and (@as(c_int, __zibra_v15984_mycur.*.bracket)
== @as(c_int, __zibra_v16000_q.*.bracket)))
15 else 10; continue :__zibra_machine;
},
17 => {
__zibra_v15984_mycur =
@ptrCast(@alignCast(if (__zibra_v15984_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v15984_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
return null;
},
19 => {
__zibra_pc =
if (!(__zibra_v15992_t != null) or
(__zibra_v15984_mycur.*.seq == __zibra_v15992_t.*.seq))
18 else 17; continue :__zibra_machine;
},
20 => {
__zibra_v15992_t = __zibra_v15984_mycur.*.nxt;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v16007_lev = 1;
__zibra_pc = 10; continue :__zibra_machine;
},
22 => {
__zibra_v16000_q = __zibra_v15984_mycur;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if (strcmp(__zibra_v15984_mycur.*.txt,
"do") == @as(c_int, 0)) 22 else 5;
continue :__zibra_machine;
},
24 => {
__zibra_pc = 40; continue :__zibra_machine;

},
25 => {
__zibra_v15984_mycur =
@ptrCast(@alignCast(if (__zibra_v15984_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v15984_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_pc =
if (strcmp(__zibra_v15984_mycur.*.txt,
"else") == @as(c_int, 0)) 25 else
23; continue :__zibra_machine;
},
27 => {
__zibra_pc = 40; continue :__zibra_machine;

},
28 => {
return null;
},
29 => {
__zibra_pc = if (!(__zibra_v15984_mycur != null)) 28 else 27; continue :__zibra_machine;
},
30 => {
__zibra_v15984_mycur = skip_cond(__zibra_v15984_mycur);
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_pc =
if ((((strcmp(__zibra_v15984_mycur.*.txt,
"if") == @as(c_int, 0)) or (strcmp(__zibra_v15984_mycur.*.txt,
"for") == @as(c_int, 0))) or (strcmp(__zibra_v15984_mycur.*.txt,
"switch") == @as(c_int, 0))) or (strcmp(__zibra_v15984_mycur.*.txt,
"while") == @as(c_int, 0))) 30 else
26; continue :__zibra_machine;
},
32 => {
return __zibra_v15984_mycur;
},
33 => {
__zibra_pc = 40; continue :__zibra_machine;

},
34 => {
__zibra_v15984_mycur =
@ptrCast(@alignCast(if (__zibra_v15984_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v15984_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc =
if (strcmp(__zibra_v15984_mycur.*.txt,
"else") == @as(c_int, 0)) 34 else
32; continue :__zibra_machine;
},
36 => {
__zibra_v15984_mycur =
@ptrCast(@alignCast(if (__zibra_v15984_mycur
!= null) @as(?*anyopaque, @ptrCast(@alignCast(__zibra_v15984_mycur.*.nxt)))
else @as(?*anyopaque, null)));
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v15984_mycur = __zibra_v15984_mycur.*.jmp;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
return null;
},
39 => {
__zibra_pc = if (!(__zibra_v15984_mycur.*.jmp != null)) 38 else 37; continue :__zibra_machine;
},
40 => {
__zibra_pc =
if (strcmp(__zibra_v15984_mycur.*.txt,
"{") == @as(c_int, 0)) 39 else 31;
continue :__zibra_machine;
},
41 => {
_ = &__zibra_v16007_lev;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v16007_lev = undefined;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
_ = &__zibra_v16000_q;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_v16000_q = undefined;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
_ = &__zibra_v15992_t;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v15992_t = undefined;
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
_ = &__zibra_v15984_mycur;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v15984_mycur = arg_mycur;
__zibra_pc = 47; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn empty_case_stmnt(arg_f: [*c]Prim) callconv(.c) c_int {
    var f = arg_f;
    _ = &f;
    f = f.*.nxt;
    while (strcmp(f.*.txt, ":") != @as(c_int, 0)) {
        f = f.*.nxt;
    }
    f = f.*.nxt;
    while (strcmp(f.*.typ, "cmnt") == @as(c_int, 0)) {
        f = f.*.nxt;
    }
    if (((strcmp(f.*.txt, "case")
    == @as(c_int, 0)) or (strcmp(f.*.txt,
    "default") == @as(c_int, 0))) or
    (strcmp(f.*.txt, "}") == @as(c_int,
    0))) {
        return 1;
    }
    return 0;
}
pub fn connect_gotos(arg_Gt: [*c]TrackVar, arg_Lb: [*c]TrackVar) callconv(.c) void {
    var Gt = arg_Gt;
    _ = &Gt;
    var Lb = arg_Lb;
    _ = &Lb;
    var p: [*c]TrackVar = undefined;
    _ = &p;
    var q: [*c]TrackVar = undefined;
    _ = &q;
    var lnr: [*c]Lnrs = undefined;
    _ = &lnr;
    var gnr: [*c]Lnrs = undefined;
    _ = &gnr;
    var s: [*c]Prim = undefined;
    _ = &s;
    var cmp: c_int = undefined;
    _ = &cmp;
    {
        p = Gt;
        while (p != null) : (p = p.*.nxt) {
            {
                q = Lb;
                while (q != null) : (q = q.*.nxt) {
                    cmp = strcmp(p.*.t.*.txt, q.*.t.*.txt);
                    if (cmp > @as(c_int, 0)) {
                        continue;
                    }
                    if (cmp < @as(c_int, 0)) {
                        break;
                    }
                    {
                        gnr = p.*.lst;
                        while (gnr != null) : (gnr = gnr.*.nxt) {
                            lnr = q.*.lst;
                            while (lnr != null) : (lnr = lnr.*.nxt) {
                                if (lnr.*.fnr == gnr.*.fnr) {
                                    s = gnr.*.nv.*.prv;
                                    s.*.bound = lnr.*.nv;
                                    break;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
pub fn store_var(arg_lst: [*c][*c]TrackVar,
arg_v: [*c]Prim, arg_tag: c_int,
arg_cid: c_int) callconv(.c) [*c]Lnrs
{
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var lst = arg_lst;
    _ = &lst;
    var v = arg_v;
    _ = &v;
    var tag = arg_tag;
    _ = &tag;
    var cid = arg_cid;
    _ = &cid;
    var p: [*c]TrackVar = undefined;
    _ = &p;
    var n: [*c]TrackVar = undefined;
    _ = &n;
    var prv: [*c]TrackVar = null;
    _ = &prv;
    var q: [*c]Lnrs = null;
    _ = &q;
    var c: c_int = undefined;
    _ = &c;
    _ = !!((lst != null) and (v != null)) or ((blk: {
        _assert("lst && v", "reference/upstream/src/cobra_links.c", 191);
        break :blk 0;
    }) != 0);
    do_lock(cid, 10);
    {
        p = lst.*;
        while (p != null) : ({
            prv = p;
            p = p.*.nxt;
        }) {
            if (!(p.*.t != null) or !(p.*.t.*.txt != null)) {
                continue;
            }
            c = strcmp(v.*.txt, p.*.t.*.txt);
            if ((c == @as(c_int, 0)) and (strcmp(p.*.t.*.fnm, v.*.fnm) == @as(c_int, 0))) {
                if (tag != 0) {
                    p.*.cnt |= tag;
                } else {
                    p.*.cnt += 1;
                }
                if (v.*.lnr != p.*.t.*.lnr) {
                    q = @ptrCast(@alignCast(hmalloc(@sizeOf(Lnrs), cid, 119)));
                    q.*.nxt = p.*.lst;
                    q.*.nv = v;
                    p.*.lst = q;
                }
                do_unlock(cid, 10);
                return q;
            }
            if (c < @as(c_int, 0)) {
                break;
            }
        }
    }
    n = @ptrCast(@alignCast(hmalloc(@sizeOf(TrackVar), cid, 120)));
    n.*.t = v;
    n.*.lst = @ptrCast(@alignCast(hmalloc(@sizeOf(Lnrs), cid, 120)));
    n.*.lst.*.nv = v;
    if (tag != 0) {
        n.*.cnt = tag;
    } else {
        n.*.cnt = 1;
    }
    if (prv != null) {
        n.*.nxt = prv.*.nxt;
        prv.*.nxt = n;
    } else {
        n.*.nxt = lst.*;
        lst.* = n;
    }
    do_unlock(cid, 10);
    return n.*.lst;
}
pub fn break_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
var __zibra_v17089_from: @TypeOf(arg_from) = undefined;
var __zibra_v17095_upto: @TypeOf(arg_upto) = undefined;
var __zibra_v17101_cid: @TypeOf(arg_cid) = undefined;
var __zibra_v17109_mycur: [*c]Prim = undefined;
var __zibra_v17117_b: [*c]Prim = undefined;
var __zibra_v17125_ptr: [*c]ThreadLocal_links = undefined;
var __zibra_pc: usize = 78;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
_ = printf("bad cnt: %d, good cnt %d\n",
__zibra_v17125_ptr.*.bad_cnt, __zibra_v17125_ptr.*.good_cnt);
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
__zibra_pc =
if ((verbose != 0) and (__zibra_v17125_ptr.*.bad_cnt
!= 0)) 1 else 0; continue :__zibra_machine;
},
3 => {
_ = printf("cobra: internal error, nesting: n=%d\n", __zibra_v17125_ptr.*.n);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (__zibra_v17125_ptr.*.n != @as(c_int, 0)) 3 else 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (__zibra_v17109_mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(__zibra_v17109_mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        __zibra_v17109_mycur = tmp;
        break :blk tmp;
    }) != null) and (__zibra_v17109_mycur.*.seq
    <= __zibra_v17095_upto.*.seq)) 60
    else 4; continue :__zibra_machine;
},
6 => {
__zibra_v17109_mycur.*.bound = __zibra_v17125_ptr.*.breakdest;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_v17125_ptr.*.bad_cnt += 1;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v17125_ptr.*.good_cnt += 1;
__zibra_pc = 6; continue :__zibra_machine;
},
9 => {
__zibra_pc =
if (__zibra_v17109_mycur.*.bound
!= __zibra_v17125_ptr.*.breakdest)
7 else 8; continue :__zibra_machine;
},
10 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v17109_mycur.*.bound)))
!= @as(?*anyopaque, null)) 9 else
6; continue :__zibra_machine;
},
11 => {
_ = printf("%s:%d: invalid break statement?\n",
__zibra_v17109_mycur.*.fnm, __zibra_v17109_mycur.*.lnr);
__zibra_pc = 5; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (verbose != 0) 11 else 5; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if (__zibra_v17125_ptr.*.breakdest.*.seq
!= __zibra_v17089_from.*.seq) 10
else 12; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.txt,
"break") == @as(c_int, 0)) 13 else
5; continue :__zibra_machine;
},
15 => {
__zibra_v17125_ptr.*.n += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
16 => {
__zibra_v17125_ptr.*.breakdest = __zibra_v17109_mycur.*.jmp.*.nxt;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v17125_ptr.*.remem[@bitCast(@as(isize,
@intCast(__zibra_v17125_ptr.*.n)))]
= __zibra_v17125_ptr.*.breakdest;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = 25; continue :__zibra_machine;

},
19 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.txt,
"do") == @as(c_int, 0)) 18 else 5;
continue :__zibra_machine;
},
20 => {
__zibra_pc = 41; continue :__zibra_machine;

},
21 => {
__zibra_pc =
if ((((strcmp(__zibra_v17109_mycur.*.txt,
"for") == @as(c_int, 0)) or (strcmp(__zibra_v17109_mycur.*.txt,
"while") == @as(c_int, 0))) or (strcmp(__zibra_v17109_mycur.*.txt,
"switch") == @as(c_int, 0))) or (strcmp(__zibra_v17109_mycur.*.txt,
"if") == @as(c_int, 0))) 20 else
19; continue :__zibra_machine;
},
22 => {
__zibra_pc =
if ((strcmp(__zibra_v17109_mycur.*.txt,
"{") == @as(c_int, 0)) and (__zibra_v17109_mycur.*.jmp
!= null)) 17 else 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.typ,
"cmnt") == @as(c_int, 0)) 24 else
22; continue :__zibra_machine;
},
24 => {
__zibra_v17109_mycur = __zibra_v17109_mycur.*.nxt;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v17109_mycur = __zibra_v17109_mycur.*.nxt;
__zibra_pc = 23; continue :__zibra_machine;
},
26 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.txt,
"do") == @as(c_int, 0)) 25 else 14;
continue :__zibra_machine;
},
27 => {
__zibra_v17125_ptr.*.n += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
28 => {
__zibra_v17125_ptr.*.breakdest = __zibra_v17109_mycur.*.jmp.*.nxt;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v17125_ptr.*.remem[@bitCast(@as(isize,
@intCast(__zibra_v17125_ptr.*.n)))]
= __zibra_v17125_ptr.*.breakdest;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_pc = 25; continue :__zibra_machine;

},
31 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.txt,
"do") == @as(c_int, 0)) 30 else 5;
continue :__zibra_machine;
},
32 => {
__zibra_pc = 41; continue :__zibra_machine;

},
33 => {
__zibra_pc =
if ((((strcmp(__zibra_v17109_mycur.*.txt,
"for") == @as(c_int, 0)) or (strcmp(__zibra_v17109_mycur.*.txt,
"while") == @as(c_int, 0))) or (strcmp(__zibra_v17109_mycur.*.txt,
"switch") == @as(c_int, 0))) or (strcmp(__zibra_v17109_mycur.*.txt,
"if") == @as(c_int, 0))) 32 else
31; continue :__zibra_machine;
},
34 => {
__zibra_pc =
if ((strcmp(__zibra_v17109_mycur.*.txt,
"{") == @as(c_int, 0)) and (__zibra_v17109_mycur.*.jmp
!= null)) 29 else 33; continue :__zibra_machine;
},
35 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.typ,
"cmnt") == @as(c_int, 0)) 36 else
34; continue :__zibra_machine;
},
36 => {
__zibra_v17109_mycur = __zibra_v17109_mycur.*.nxt;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v17109_mycur = __zibra_v17109_mycur.*.nxt;
__zibra_pc = 35; continue :__zibra_machine;
},
38 => {
__zibra_v17109_mycur = __zibra_v17109_mycur.*.jmp;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_pc =
if (!(strcmp(__zibra_v17109_mycur.*.txt,
"(") == @as(c_int, 0))) 40 else 38;
continue :__zibra_machine;
},
40 => {
__zibra_v17109_mycur = __zibra_v17109_mycur.*.nxt;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v17109_mycur = __zibra_v17109_mycur.*.nxt;
__zibra_pc = 39; continue :__zibra_machine;
},
42 => {
__zibra_pc =
if (((strcmp(__zibra_v17109_mycur.*.txt,
"for") == @as(c_int, 0)) or (strcmp(__zibra_v17109_mycur.*.txt,
"while") == @as(c_int, 0))) or (strcmp(__zibra_v17109_mycur.*.txt,
"switch") == @as(c_int, 0))) 41 else
26; continue :__zibra_machine;
},
43 => {
__zibra_pc =
if (strcmp(__zibra_v17117_b.*.txt,
";") == @as(c_int, 0)) 5 else 42;
continue :__zibra_machine;
},
44 => {
__zibra_v17117_b = __zibra_v17117_b.*.nxt;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_v17117_b = __zibra_v17117_b.*.jmp;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc =
if (strcmp(__zibra_v17117_b.*.txt,
"(") != @as(c_int, 0)) 47 else 45;
continue :__zibra_machine;
},
47 => {
__zibra_v17117_b = __zibra_v17117_b.*.nxt;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v17117_b = __zibra_v17109_mycur.*.nxt;
__zibra_pc = 46; continue :__zibra_machine;
},
49 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.txt,
"while") == @as(c_int, 0)) 48 else
42; continue :__zibra_machine;
},
50 => {
__zibra_pc =
if (!(strcmp(__zibra_v17109_mycur.*.typ,
"key") == @as(c_int, 0))) 5 else
49; continue :__zibra_machine;
},
51 => {
__zibra_v17125_ptr.*.remem[@as(c_int, 0)] = __zibra_v17125_ptr.*.breakdest;
__zibra_pc = 5; continue :__zibra_machine;
},
52 => {
__zibra_v17125_ptr.*.breakdest = __zibra_v17089_from;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v17125_ptr.*.n = 0;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_pc =
if (@as(c_int, __zibra_v17109_mycur.*.curly)
== @as(c_int, 0)) 53 else 5; continue
:__zibra_machine;
},
55 => {
__zibra_v17125_ptr.*.breakdest =
__zibra_v17125_ptr.*.remem[@bitCast(@as(isize,
@intCast(__zibra_v17125_ptr.*.n)))];
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v17125_ptr.*.n -= 1;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_v17125_ptr.*.breakdest = __zibra_v17089_from;
__zibra_pc = 54; continue :__zibra_machine;
},
58 => {
__zibra_pc = if (__zibra_v17125_ptr.*.n > @as(c_int, 0)) 56 else 57; continue :__zibra_machine;
},
59 => {
__zibra_pc =
if (__zibra_v17109_mycur.*.nxt ==
__zibra_v17125_ptr.*.breakdest) 58
else 54; continue :__zibra_machine;
},
60 => {
__zibra_pc =
if (strcmp(__zibra_v17109_mycur.*.txt,
"}") == @as(c_int, 0)) 59 else 50;
continue :__zibra_machine;
},
61 => {
__zibra_v17109_mycur = __zibra_v17089_from;
__zibra_pc = 5; continue :__zibra_machine;
},
62 => {
__zibra_v17125_ptr.*.good_cnt = 0;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v17125_ptr.*.bad_cnt = 0;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_v17125_ptr.*.remem[@as(c_int, 0)] = __zibra_v17089_from;
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v17125_ptr.*.breakdest = __zibra_v17089_from;
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
__zibra_v17125_ptr = &thr[@bitCast(@as(isize, @intCast(__zibra_v17101_cid)))];
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
_ = &__zibra_v17125_ptr;
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_v17125_ptr = undefined;
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
_ = &__zibra_v17117_b;
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_v17117_b = undefined;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
_ = &__zibra_v17109_mycur;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v17109_mycur = undefined;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
_ = &__zibra_v17101_cid;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v17101_cid = arg_cid;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
_ = &__zibra_v17095_upto;
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_v17095_upto = arg_upto;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
_ = &__zibra_v17089_from;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v17089_from = arg_from;
__zibra_pc = 77; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn goto_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim, arg_cid: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var cid = arg_cid;
    _ = &cid;
    var Goto: [*c]TrackVar = null;
    _ = &Goto;
    var Label: [*c]TrackVar = null;
    _ = &Label;
    var ln: [*c]Lnrs = undefined;
    _ = &ln;
    var ofnm: [*c]u8 = undefined;
    _ = &ofnm;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var q: [*c]Prim = undefined;
    _ = &q;
    var qq: [*c]Prim = undefined;
    _ = &qq;
    var fnr: c_int = 0;
    _ = &fnr;
    mycur = from;
    ofnm = mycur.*.fnm;
    while (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        mycur = tmp;
        break :blk tmp;
    }) != null) and (mycur.*.seq <= upto.*.seq)) {
        if (strcmp(mycur.*.fnm, ofnm) != @as(c_int, 0)) {
            connect_gotos(Goto, Label);
            Label = blk: {
                const tmp = @as([*c]TrackVar, null);
                Goto = tmp;
                break :blk tmp;
            };
            ofnm = mycur.*.fnm;
            fnr = 0;
        }
        if ((@as(c_int, mycur.*.curly)
        == @as(c_int, 0)) and (strcmp(mycur.*.txt,
        "{") == @as(c_int, 0))) {
            fnr += 1;
        }
        if (strcmp(mycur.*.txt, "goto") == @as(c_int, 0)) {
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            ln = store_var(&Goto, mycur, 0, cid);
            if (ln != null) {
                ln.*.fnr = fnr;
            }
        }
        if (strcmp(mycur.*.txt, ":") == @as(c_int, 0)) {
            q = mycur.*.prv;
            if (strcmp(q.*.typ, "ident") != @as(c_int, 0)) {
                continue;
            }
            qq = q;
            while (true) {
                q = q.*.prv;
                if (!(strcmp(q.*.typ, "cmnt") == @as(c_int, 0))) break;
            }
            if (@as(c_int, q.*.txt[@as(c_int, 1)]) == @as(c_int, '\x00')) {
                blk: {
                    switch (@as(c_int, q.*.txt[@as(c_int, 0)])) {
                        @as(c_int,
        ';'), @as(c_int, ':'), @as(c_int,
        '}'), @as(c_int, '{'), @as(c_int,
        ')') => {
                            ln = store_var(&Label, qq, 0, cid);
                            if (ln != null) {
                                ln.*.fnr = fnr;
                            }
                            break :blk;
                        },
                        else => {
                            break :blk;
                        },
                    }
                }
            }
            continue;
        }
    }
    connect_gotos(Goto, Label);
}
pub fn else_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim) callconv(.c) void {
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var q: [*c]Prim = undefined;
    _ = &q;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    mycur = from;
    while (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        mycur = tmp;
        break :blk tmp;
    }) != null) and (mycur.*.seq <= upto.*.seq)) {
        if (strcmp(mycur.*.txt, "if") == @as(c_int, 0)) {
            q = mycur;
            mycur = skip_cond(q);
            if (!(mycur != null)) {
                break;
            }
            while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
                mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            }
            if (strcmp(mycur.*.txt, "{") == @as(c_int, 0)) {
                mycur = mycur.*.jmp;
                mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            } else {
                mycur = skip_stmnt(mycur);
            }
            if (!(mycur != null)) {
                break;
            }
            if (strcmp(mycur.*.txt, "else") == @as(c_int, 0)) {
                q.*.bound = mycur.*.nxt;
            } else {
                q.*.bound = mycur;
            }
            mycur = q;
        } else if (strcmp(mycur.*.txt, "else") == @as(c_int, 0)) {
            q = mycur;
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
            mycur = skip_stmnt(mycur);
            if (!(mycur != null)) {
                break;
            }
            q.*.bound = mycur;
            mycur = q;
        }
    }
}
pub fn switch_links_range(arg_from: [*c]Prim, arg_upto: [*c]Prim) callconv(.c) void {
    var from = arg_from;
    _ = &from;
    var upto = arg_upto;
    _ = &upto;
    var mycur: [*c]Prim = undefined;
    _ = &mycur;
    var q: [*c]Prim = undefined;
    _ = &q;
    var e: [*c]Prim = undefined;
    _ = &e;
    var lastcase: [*c]Prim = null;
    _ = &lastcase;
    var sawdefault: c_int = undefined;
    _ = &sawdefault;
    mycur = from;
    while (((blk: {
        const tmp =
        @as([*c]Prim, @ptrCast(@alignCast(if
        (mycur != null) @as(?*anyopaque,
        @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null))));
        mycur = tmp;
        break :blk tmp;
    }) != null) and (mycur.*.seq <= upto.*.seq)) {
        if (!(strcmp(mycur.*.txt, "switch") == @as(c_int, 0))) {
            continue;
        }
        q = mycur;
        mycur = skip_cond(q);
        if (!(mycur != null) or !(strcmp(mycur.*.txt, "{") == @as(c_int, 0))) {
            continue;
        }
        e = mycur.*.jmp;
        if (!(e != null)) {
            continue;
        }
        lastcase = null;
        sawdefault = 0;
        while (mycur.*.seq < e.*.seq) {
            if (@as(c_int, mycur.*.curly) == (@as(c_int, e.*.curly) + @as(c_int, 1))) {
                if ((strcmp(mycur.*.txt,
        "case") == @as(c_int, 0)) or (strcmp(mycur.*.txt,
        "default") == @as(c_int, 0))) {
                    if (strcmp(mycur.*.txt, "default") == @as(c_int, 0)) {
                        sawdefault = 1;
                    }
                    if (empty_case_stmnt(mycur) != 0) {
                        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
                        continue;
                    }
                    if (lastcase != null) {
                        lastcase.*.bound = mycur;
                    }
                    lastcase = mycur;
                }
                if (strcmp(mycur.*.txt, "break") == @as(c_int, 0)) {
                    mycur.*.bound = e.*.nxt;
                }
            }
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
        }
        mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
        while (strcmp(mycur.*.typ, "cmnt") == @as(c_int, 0)) {
            mycur =
        @ptrCast(@alignCast(if (mycur !=
        null) @as(?*anyopaque, @ptrCast(@alignCast(mycur.*.nxt)))
        else @as(?*anyopaque, null)));
        }
        if (lastcase != null) {
            lastcase.*.bound = mycur;
        }
        if (!(sawdefault != 0)) {
            q.*.bound = mycur;
        }
        mycur = q;
    }
}
pub fn goto_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    goto_links_range(from, upto, i.*);
    return null;
}
pub fn else_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    else_links_range(from, upto);
    return null;
}
pub fn break_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    break_links_range(from, upto, i.*);
    return null;
}
pub fn switch_links_run(arg_arg: ?*anyopaque) callconv(.c) ?*anyopaque {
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
    switch_links_range(from, upto);
    return null;
}
pub fn goto_links() callconv(.c) void {
    if (seen_goto_links != 0) {
        return;
    }
    seen_goto_links = 1;
    run_threads(goto_links_run);
}
pub fn else_links() callconv(.c) void {
    if (seen_else_links > @as(c_int, 0)) {
        return;
    }
    seen_else_links = 1;
    run_threads(else_links_run);
}
pub fn switch_links() callconv(.c) void {
    if (seen_switch_links > @as(c_int, 0)) {
        return;
    }
    seen_switch_links = 1;
    run_threads(switch_links_run);
}
pub fn break_links() callconv(.c) void {
    const static_local_lastN = struct {
        var lastN: c_int = 0;
    };
    _ = &static_local_lastN;
    if (seen_break_links != 0) {
        return;
    }
    seen_break_links = 1;
    if ((static_local_lastN.lastN < Ncore) or !(thr != null)) {
        thr =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore)))
        *% @sizeOf(ThreadLocal_links), 68)));
        static_local_lastN.lastN = Ncore;
    } else {
        _ =
        memset(@ptrCast(@alignCast(thr)),
        0, @as(c_ulonglong, @bitCast(@as(c_longlong,
        Ncore))) *% @sizeOf(ThreadLocal_links));
    }
    run_threads(break_links_run);
}
pub const V_ref = struct_V_ref;
pub const struct_V_ref = extern struct {
    nm: [*c]Prim,
    loc: [*c]Prim,
    nxt: [*c]V_ref,
    pub const v_recycle = __root.v_recycle;
    pub const recycle = __root.v_recycle;
};
pub var counts: [4]c_int = @import("std").mem.zeroes([4]c_int);
pub var ref_free: [*c]V_ref = null;
pub var scope: [*c][*c][*c]V_ref = null;
pub var params: [*c]V_ref = null;
pub fn likely_decl(arg_x: [*c]Prim) callconv(.c) c_int {
    var x = arg_x;
    _ = &x;
    if ((x != null) and ((@as(c_int,
    x.*.txt[@as(c_int, 0)]) == @as(c_int,
    ',')) or (@as(c_int, x.*.txt[@as(c_int,
    0)]) == @as(c_int, '=')))) {
        return 0;
    }
    while ((x != null) and (@as(c_int, x.*.txt[@as(c_int, 0)]) != @as(c_int, ';'))) {
        if (((strcmp(x.*.typ, "type")
        == @as(c_int, 0)) or (@as(c_int,
        x.*.txt[@as(c_int, 0)]) == @as(c_int,
        '.'))) or (@as(c_int, x.*.txt[@as(c_int,
        0)]) == @as(c_int, '{'))) {
            return 0;
        }
        if (strcmp(x.*.txt, "=") == @as(c_int, 0)) {
            break;
        }
        x = x.*.nxt;
    }
    return 1;
}
pub fn is_it_static(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    if (@as(c_int, p.*.round) == @as(c_int, 0)) {
        while (((p != null) and (@as(c_int,
        p.*.txt[@as(c_int, 0)]) != @as(c_int,
        ';'))) and (@as(c_int, p.*.curly)
        == @as(c_int, 0))) {
            if (strcmp(p.*.txt, "static") == @as(c_int, 0)) {
                return 1;
            }
            p = p.*.prv;
        }
    }
    return 0;
}
pub fn find_in_list(arg_v: [*c]Prim,
arg_lst: [*c]V_ref, arg_s: [*c]u8,
arg_n: c_int) callconv(.c) c_int
{
    var v = arg_v;
    _ = &v;
    var lst = arg_lst;
    _ = &lst;
    var s = arg_s;
    _ = &s;
    var n = arg_n;
    _ = &n;
    var d: [*c]V_ref = undefined;
    _ = &d;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __acrt_iob_func(1);
    _ = &fd;
    {
        d = lst;
        while (d != null) : (d = d.*.nxt) {
            if (strcmp(v.*.txt, d.*.nm.*.txt) == @as(c_int, 0)) {
                if ((strcmp(v.*.fnm,
        d.*.loc.*.fnm) != @as(c_int, 0))
        and (is_it_static(d.*.loc) != 0))
        {
                    if (false) {
                        _ = fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level " ++
        "%d) as %s\n", v.*.fnm, v.*.lnr,
        v.*.txt, s, d.*.loc.*.fnm, d.*.loc.*.lnr,
        n, d.*.loc.*.txt);
                    }
                    continue;
                }
                if (v != d.*.nm) {
                    if (verbose != 0) {
                        _ =
        fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level %d) as %s",
        v.*.fnm, v.*.lnr, v.*.txt, s, d.*.loc.*.fnm,
        d.*.loc.*.lnr, n, d.*.loc.*.txt);
                        if (strcmp(v.*.fnm, d.*.loc.*.fnm) != @as(c_int, 0)) {
                            _ = fprintf(fd, "  (extern)");
                        }
                        _ = fprintf(fd, "\n");
                    }
                }
                v.*.bound = d.*.loc;
                return 1;
            }
        }
    }
    return 0;
}
pub fn v_recycle(arg_p: [*c]V_ref) callconv(.c) [*c]V_ref {
    var p = arg_p;
    _ = &p;
    var q: [*c]V_ref = undefined;
    _ = &q;
    if (!(p != null)) {
        return null;
    }
    {
        q = p;
        while (q != null) : (q = q.*.nxt) {
            q.*.nm = null;
            q.*.loc = null;
            if (!(q.*.nxt != null)) {
                q.*.nxt = ref_free;
                break;
            }
        }
    }
    ref_free = p;
    return null;
}
pub fn v_new(arg_v: [*c]Prim, arg_n: [*c]Prim) callconv(.c) [*c]V_ref {
    var v = arg_v;
    _ = &v;
    var n = arg_n;
    _ = &n;
    var p: [*c]V_ref = undefined;
    _ = &p;
    if (ref_free != null) {
        p = ref_free;
        ref_free = p.*.nxt;
        p.*.nxt = null;
    } else {
        p = @ptrCast(@alignCast(emalloc(@sizeOf(V_ref), 159)));
    }
    p.*.nm = v;
    p.*.loc = n;
    return blk: { const __zibra_post = p;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn all_uppercase(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var s: [*c]u8 = p.*.txt;
    _ = &s;
    var n: c_int = undefined;
    _ = &n;
    n = @bitCast(@as(c_uint, @truncate(strlen(s))));
    if (((n > @as(c_int, 2)) and
    (@as(c_int, s[@bitCast(@as(isize,
    @intCast(n - @as(c_int, 1))))]) ==
    @as(c_int, 'h'))) and (@as(c_int,
    s[@bitCast(@as(isize, @intCast(n
    - @as(c_int, 2))))]) == @as(c_int,
    '.'))) {
        return 1;
    }
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        if (islower((blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*) != 0) {
            return 0;
        }
    }
    return 1;
}
pub fn add_scope(arg_q: [*c]Prim,
arg_p: [*c]Prim, arg_level: c_int,
arg_who: c_int) callconv(.c) void
{
    var q = arg_q;
    _ = &q;
    var p = arg_p;
    _ = &p;
    var level = arg_level;
    _ = &level;
    var who = arg_who;
    _ = &who;
    var y: [*c]V_ref = undefined;
    _ = &y;
    var h: uint = undefined;
    _ = &h;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __acrt_iob_func(1);
    _ = &fd;
    if (all_uppercase(q) != 0) {
        return;
    }
    if ((level == @as(c_int, 0)) and (@as(c_int, p.*.round) == @as(c_int, 1))) {
        y = v_new(q, p);
        y.*.nxt = params;
        params = y;
        if (verbose != 0) {
            _ = fprintf(fd, "+Param '%s' '%s' (%d)\n", q.*.txt, p.*.txt, who);
        }
    } else if (@as(c_int, p.*.round) == @as(c_int, 0)) {
        y = v_new(q, p);
        h = hasher(q.*.txt) & @as(uint, @bitCast(@as(c_int, @as(c_int, 512) - @as(c_int, 1))));
        y.*.nxt = scope[@bitCast(@as(isize, @intCast(level)))][h];
        scope[@bitCast(@as(isize, @intCast(level)))][h] = y;
        if (verbose != 0) {
            _ =
        fprintf(fd, "%s:%d: +Scope[%d] '%s' '%s' (%d::%d %d::%d::%d)\n",
        q.*.fnm, q.*.lnr, level, q.*.txt,
        p.*.txt, p.*.curly, q.*.curly, p.*.round,
        q.*.round, who);
        }
    }
    if ((((q.*.bound != null) and
    (strcmp(q.*.bound.*.txt, "unsigned")
    != @as(c_int, 0))) and (strcmp(q.*.bound.*.txt,
    "signed") != @as(c_int, 0))) and
    (strcmp(q.*.bound.*.txt, p.*.txt)
    != @as(c_int, 0))) {
        if ((strcmp(p.*.typ, "type")
        != @as(c_int, 0)) and (strcmp(q.*.bound.*.typ,
        "void") != @as(c_int, 0))) {
            return;
        }
        if (verbose != 0) {
            _ = fprintf(fd, "%s:%d: bound on '%s' reassigned from " ++
        "'%s' (%s) to '%s' (%s)\n",
        q.*.fnm, q.*.lnr, q.*.txt, q.*.bound.*.txt,
        q.*.bound.*.typ, p.*.txt, p.*.typ);
        }
    }
    q.*.bound = p;
}
pub fn possible_typedef(arg_p: [*c]Prim, arg_level: c_int) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var level = arg_level;
    _ = &level;
    var q: [*c]Prim = p;
    _ = &q;
    if ((p.*.prv != null) and ((@as(c_int,
    p.*.prv.*.txt[@as(c_int, 0)]) ==
    @as(c_int, '*')) or (@as(c_int, p.*.prv.*.txt
    [@as(c_int, 0)]) == @as(c_int, ','))))
    {
        return;
    }
    if ((p.*.nxt != null) and ((((@as(c_int,
    p.*.nxt.*.txt[@as(c_int, 0)]) ==
    @as(c_int, ',')) or (@as(c_int, p.*.nxt.*.txt
    [@as(c_int, 0)]) == @as(c_int, '(')))
    or (@as(c_int, p.*.nxt.*.txt[@as(c_int,
    0)]) == @as(c_int, ')'))) or (@as(c_int,
    p.*.nxt.*.txt[@as(c_int, 1)]) ==
    @as(c_int, '=')))) {
        return;
    }
    {
        q = q.*.nxt;
        while (q != null) : (q = q.*.nxt) {
            if ((@as(c_int, q.*.txt
        [@as(c_int, 0)]) == @as(c_int, '*'))
        or (@as(c_int, q.*.txt[@as(c_int,
        0)]) == @as(c_int, ','))) {
                continue;
            }
            if ((@as(c_int, q.*.txt
        [@as(c_int, 0)]) == @as(c_int, ';'))
        or (strcmp(q.*.typ, "ident") != @as(c_int,
        0))) {
                break;
            }
            if (false) {
                _ =
        printf("%s:%d: ident '%s' is likely of type '%s'\n",
        p.*.fnm, p.*.lnr, q.*.txt, p.*.txt);
            }
            add_scope(q, p, level, 1);
            break;
        }
    }
}
pub fn find_decl(arg_p: [*c]Prim, arg_level: c_int) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var level = arg_level;
    _ = &level;
    var x: [*c]Prim = undefined;
    _ = &x;
    var h: uint = undefined;
    _ = &h;
    var n: c_int = undefined;
    _ = &n;
    var fd: [*c]FILE = if (track_fd != null) track_fd else __acrt_iob_func(1);
    _ = &fd;
    if ((false and (p.*.prv != null)) and (strcmp(p.*.prv.*.typ, "type") != 0)) {
        p.*.bound = p.*.prv;
        return 1;
    }
    x = p.*.nxt;
    if ((@as(c_int, x.*.txt[@as(c_int,
    0)]) == @as(c_int, '(')) or (@as(c_int,
    x.*.txt[@as(c_int, 0)]) == @as(c_int,
    ':'))) {
        return 1;
    }
    x = p.*.prv;
    if (x != null) if (((@as(c_int,
    x.*.txt[@as(c_int, 0)]) == @as(c_int,
    '.')) or (strcmp(x.*.txt, "goto")
    == @as(c_int, 0))) or (strcmp(x.*.txt,
    "->") == @as(c_int, 0))) {
        return 1;
    };
    if (((@as(c_int, p.*.round) >
    @as(c_int, 0)) and (p.*.prv != null))
    and (strcmp(p.*.prv.*.typ, "type")
    == @as(c_int, 0))) {
        return 1;
    }
    if (find_in_list(p, params, @as([*c]u8, @constCast("param ")), level) != 0) {
        counts[@as(c_int, 2)] += 1;
        return 1;
    }
    {
        n = level;
        while (n >= @as(c_int, 0)) : (n -= 1) {
            h = hasher(p.*.txt) & @as(uint, @bitCast(@as(c_int, @as(c_int, 512) - @as(c_int, 1))));
            if (find_in_list(p, scope
        [@bitCast(@as(isize, @intCast(n)))]
        [h], @as([*c]u8, @constCast("")),
        level) != 0) {
                if (n > @as(c_int, 0)) {
                    counts[@as(c_int, 0)] += 1;
                } else {
                    counts[@as(c_int, 1)] += 1;
                }
                return 1;
            }
        }
    }
    if (((((!(p.*.bound != null)
    and (strcmp(p.*.txt, "stdin") !=
    @as(c_int, 0))) and (strcmp(p.*.txt,
    "stdout") != @as(c_int, 0))) and
    (strcmp(p.*.txt, "stderr") != @as(c_int,
    0))) and (strstr(p.*.txt, "_t") ==
    @as([*c]u8, @ptrFromInt(@as(usize,
    @intCast(@as(c_int, 0))))))) and
    !(all_uppercase(p) != 0)) {
        n = @bitCast(@as(c_uint, @truncate(strlen(p.*.txt))));
        if ((n > @as(c_int, 2)) and
        (strcmp(&p.*.txt[@bitCast(@as(isize,
        @intCast(n - @as(c_int, 2))))], "_t")
        == @as(c_int, 0))) {
            return 0;
        }
        if (verbose != 0) {
            _ = fprintf(fd, "%s:%d: '%s'\t, declaration not found " ++
        "(level %d::%d)\n", p.*.fnm, p.*.lnr, p.*.txt, level, p.*.curly);
        }
        counts[@as(c_int, 3)] += 1;
    }
    return 0;
}
pub fn not_prototype(arg_p: [*c]Prim) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    if (@as(c_int, p.*.round) == @as(c_int, 0)) {
        return 1;
    }
    while ((p != null) and (@as(c_int, p.*.round) > @as(c_int, 0))) {
        p = p.*.nxt;
    }
    if (((p != null) and (p.*.nxt
    != null)) and (@as(c_int, p.*.nxt.*.txt
    [@as(c_int, 0)]) == @as(c_int, ';')))
    {
        return 0;
    }
    return 1;
}
pub export fn hasher(arg_s: [*c]const u8) uint {
    var s = arg_s;
    _ = &s;
    var len: c_int = @bitCast(@as(c_uint, @truncate(strlen(s))));
    _ = &len;
    var h: u32 = @bitCast(@as(c_int, len));
    _ = &h;
    var tmp: u32 = undefined;
    _ = &tmp;
    var rem: c_int = undefined;
    _ = &rem;
    rem = len & @as(c_int, 3);
    len >>= @intCast(@as(c_int, 2));
    while (len > @as(c_int, 0)) : (len -= 1) {
        h +%= (@as(u32, @as([*c]const
        u8, @ptrCast(@alignCast(s)))[@as(c_int,
        1)]) << @intCast(@as(u32, 8))) +%
        @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s)))
        [@as(c_int, 0)]);
        tmp =
        (((@as(u32, @as([*c]const u8, @ptrCast(@alignCast(s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 2))))))))[@as(c_int,
        1)]) << @intCast(@as(u32, 8))) +%
        @as(u32, @as([*c]const u8, @ptrCast(@alignCast(s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 2))))))))[@as(c_int,
        0)])) << @intCast(@as(u32, 11)))
        ^ h;
        h = (h << @intCast(@as(u32, 16))) ^ tmp;
        s += @as(c_ulonglong, 2) *% @sizeOf(u16);
        h +%= h >> @intCast(@as(u32, 11));
    }
    blk: {
        switch (rem) {
            @as(c_int, 3) => {
                h +%= (@as(u32, @as(
        [*c]const u8, @ptrCast(@alignCast(s)))
        [@as(c_int, 1)]) << @intCast(@as(u32,
        8))) +% @as(u32, @as([*c]const u8,
        @ptrCast(@alignCast(s)))[@as(c_int,
        0)]);
                h ^= h << @intCast(@as(u32, 16));
                h ^= @bitCast(@as(c_int,
        @as(c_int, @as(i8, @bitCast(s[@intCast(@sizeOf(u16))])))
        << @intCast(@as(c_int, 18))));
                h +%= h >> @intCast(@as(u32, 11));
                break :blk;
            },
            @as(c_int, 2) => {
                h +%= (@as(u32, @as(
        [*c]const u8, @ptrCast(@alignCast(s)))
        [@as(c_int, 1)]) << @intCast(@as(u32,
        8))) +% @as(u32, @as([*c]const u8,
        @ptrCast(@alignCast(s)))[@as(c_int,
        0)]);
                h ^= h << @intCast(@as(u32, 11));
                h +%= h >> @intCast(@as(u32, 17));
                break :blk;
            },
            @as(c_int, 1) => {
                h +%= @bitCast(@as(c_int, @as(c_int, @as(i8, @bitCast(s.*)))));
                h ^= h << @intCast(@as(u32, 10));
                h +%= h >> @intCast(@as(u32, 1));
                break :blk;
            },
            else => {},
        }
    }
    h ^= h << @intCast(@as(u32, 3));
    h +%= h >> @intCast(@as(u32, 5));
    h ^= h << @intCast(@as(u32, 4));
    h +%= h >> @intCast(@as(u32, 17));
    h ^= h << @intCast(@as(u32, 25));
    h +%= h >> @intCast(@as(u32, 6));
    return h;
}
pub export fn var_links(arg_unused1: [*c]u8, arg_unused2: [*c]u8) void {
var __zibra_v21708_unused1: @TypeOf(arg_unused1) = undefined;
var __zibra_v21714_unused2: @TypeOf(arg_unused2) = undefined;
var __zibra_v21721_h: c_int = undefined;
var __zibra_v21728_level: c_int = undefined;
var __zibra_v21736_x: [*c]Prim = undefined;
var __zibra_pc: usize = 79;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
stop_timer(0, 1, "V2");
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
seen_symbols = 1;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
_ = printf("symbols: linked %d params, %d locals, " ++
"%d globals, %d unknown\n", counts
[@as(c_int, 2)], counts[@as(c_int,
0)], counts[@as(c_int, 1)], counts
[@as(c_int, 3)]);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (!(no_match != 0)) 3 else 2; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (cur != null) 54 else 4; continue :__zibra_machine;
},
6 => {
cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
possible_typedef(cur, __zibra_v21728_level);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (!(find_decl(cur, __zibra_v21728_level) != 0)) 7 else 6; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (strcmp(cur.*.typ, "ident") == @as(c_int, 0)) 8 else 6; continue :__zibra_machine;
},
10 => {
__zibra_pc =
if ((cur != null) and (@as(c_int,
cur.*.txt[@as(c_int, 0)]) != @as(c_int,
';'))) 26 else 6; continue :__zibra_machine;
},
11 => {
cur = if (cur != null) cur.*.nxt else @as([*c]Prim, null);
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
add_scope(cur, __zibra_v21736_x, __zibra_v21728_level, 3);
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc =
if (((((cur != null) and (strcmp(cur.*.typ,
"ident") == @as(c_int, 0))) and (cur.*.nxt
!= null)) and (@as(c_int, cur.*.nxt.*.txt
[@as(c_int, 0)]) != @as(c_int, '(')))
and (not_prototype(cur) != 0)) 12
else 11; continue :__zibra_machine;
},
14 => {
__zibra_pc = 27; continue :__zibra_machine;

},
15 => {
__zibra_pc = if (cur.*.seq != __zibra_v21736_x.*.seq) 14 else 13; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (strcmp(cur.*.typ, "type") == @as(c_int, 0)) 15 else 13; continue :__zibra_machine;
},
17 => {
__zibra_pc =
if (@as(c_int, cur.*.txt[@as(c_int,
0)]) == @as(c_int, ';')) 10 else
16; continue :__zibra_machine;
},
18 => {
__zibra_pc =
if (((cur != null) and (@as(c_int,
cur.*.txt[@as(c_int, 0)]) != @as(c_int,
','))) and (@as(c_int, cur.*.txt[@as(c_int,
0)]) != @as(c_int, ';'))) 24 else
17; continue :__zibra_machine;
},
19 => {
cur = cur.*.nxt;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v21728_level = @as(c_int, cur.*.curly) + @as(c_int, 1);
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v21728_level = cur.*.curly;
__zibra_pc = 19; continue :__zibra_machine;
},
22 => {
__zibra_pc = switch (@as(c_int, cur.*.txt[@as(c_int, 0)])) {
@as(c_int, '{') => 20,
@as(c_int, '}') => 21,
else => 19,
}; continue :__zibra_machine;
},
23 => {
_ = find_decl(cur, __zibra_v21728_level);
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc = if (strcmp(cur.*.typ, "ident") == @as(c_int, 0)) 23 else 22; continue :__zibra_machine;
},
25 => {
cur = cur.*.nxt;
__zibra_pc = 18; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (strcmp(cur.*.txt, "=") == @as(c_int, 0)) 25 else 16; continue :__zibra_machine;
},
27 => {
__zibra_v21736_x = cur;
__zibra_pc = 10; continue :__zibra_machine;
},
28 => {
__zibra_pc =
if ((@as(c_int, cur.*.round) == @as(c_int,
0)) and (likely_decl(cur.*.nxt) !=
0)) 27 else 9; continue :__zibra_machine;
},
29 => {
__zibra_pc =
if (((__zibra_v21736_x != null) and
(@as(c_int, __zibra_v21736_x.*.round)
>= @as(c_int, 1))) and (@as(c_int,
__zibra_v21736_x.*.txt[@as(c_int,
0)]) != @as(c_int, ','))) 32 else
6; continue :__zibra_machine;
},
30 => {
__zibra_v21736_x = __zibra_v21736_x.*.nxt;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
add_scope(__zibra_v21736_x, cur, __zibra_v21728_level, 2);
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc =
if (strcmp(__zibra_v21736_x.*.typ,
"ident") == @as(c_int, 0)) 31 else
30; continue :__zibra_machine;
},
33 => {
__zibra_v21736_x = cur;
__zibra_pc = 29; continue :__zibra_machine;
},
34 => {
__zibra_pc =
if ((cur.*.nxt != null) and ((@as(c_int,
cur.*.nxt.*.txt[@as(c_int, 0)]) ==
@as(c_int, ',')) or (@as(c_int, cur.*.nxt.*.txt
[@as(c_int, 0)]) == @as(c_int, '='))))
6 else 33; continue :__zibra_machine;
},
35 => {
__zibra_pc =
if ((@as(c_int, cur.*.round) == @as(c_int,
1)) and (@as(c_int, cur.*.curly)
== @as(c_int, 0))) 34 else 28; continue
:__zibra_machine;
},
36 => {
cur = cur.*.nxt;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc =
if ((strcmp(cur.*.typ, "modifier")
== @as(c_int, 0)) and (strcmp(cur.*.nxt.*.typ,
"type") == @as(c_int, 0))) 36 else
35; continue :__zibra_machine;
},
38 => {
__zibra_pc =
if (((strcmp(cur.*.typ, "type") ==
@as(c_int, 0)) or (strcmp(cur.*.typ,
"modifier") == @as(c_int, 0))) and
(@as(c_int, cur.*.bracket) == @as(c_int,
0))) 37 else 9; continue :__zibra_machine;
},
39 => {
__zibra_pc = if (__zibra_v21721_h < @as(c_int, 512)) 41 else 6; continue :__zibra_machine;
},
40 => {
__zibra_v21721_h += 1;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
scope[@bitCast(@as(isize, @intCast(__zibra_v21728_level)))]
[@bitCast(@as(isize, @intCast(__zibra_v21721_h)))]
= v_recycle(scope[@bitCast(@as(isize,
@intCast(__zibra_v21728_level)))][@bitCast(@as(isize,
@intCast(__zibra_v21721_h)))]);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v21721_h = 0;
__zibra_pc = 39; continue :__zibra_machine;
},
43 => {
return;
},
44 => {
stop_timer(0, 0, "V1");
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
_ = fprintf(__acrt_iob_func(2), "%s:%d: error: scope to deeply nested (max %d)\n",
cur.*.fnm, cur.*.lnr, @as(c_int,
128));
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc = if (__zibra_v21728_level >= @as(c_int, 128)) 45 else 42; continue :__zibra_machine;
},
47 => {
__zibra_v21728_level = @as(c_int, cur.*.curly) + @as(c_int, 1);
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
params = v_recycle(params);
__zibra_pc = 6; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (__zibra_v21728_level == @as(c_int, 0)) 48 else 6; continue :__zibra_machine;
},
50 => {
__zibra_v21728_level = 0;
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
_ = fprintf(__acrt_iob_func(1), "%s:%d: error: bad nesting\n", cur.*.fnm, cur.*.lnr);
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_pc = if (__zibra_v21728_level < @as(c_int, 0)) 51 else 49; continue :__zibra_machine;
},
53 => {
__zibra_v21728_level = cur.*.curly;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_pc = switch (@as(c_int, cur.*.txt[@as(c_int, 0)])) {
@as(c_int, '{') => 47,
@as(c_int, '}') => 53,
else => 38,
}; continue :__zibra_machine;
},
55 => {
cur = prim;
__zibra_pc = 5; continue :__zibra_machine;
},
56 => {
_ = memset(@ptrCast(@alignCast(@as(
[*c]c_int, @ptrCast(@alignCast(&counts))))),
0, @sizeOf(@TypeOf(counts)));
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_pc = if (__zibra_v21721_h < @as(c_int, 128)) 59 else 56; continue :__zibra_machine;
},
58 => {
__zibra_v21721_h += 1;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
scope[@bitCast(@as(isize, @intCast(__zibra_v21721_h)))]
= @ptrCast(@alignCast(emalloc(@sizeOf(
[*c]V_ref) *% @as(c_ulonglong, 512),
116)));
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v21721_h = 0;
__zibra_pc = 57; continue :__zibra_machine;
},
61 => {
scope = @ptrCast(@alignCast(emalloc(@sizeOf([*c][*c]V_ref) *% @as(c_ulonglong, 128), 115)));
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_pc = if (__zibra_v21721_h < @as(c_int, 128)) 64 else 56; continue :__zibra_machine;
},
63 => {
__zibra_v21721_h += 1;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
_ = memset(@ptrCast(@alignCast(scope
[@bitCast(@as(isize, @intCast(__zibra_v21721_h)))])),
0, @sizeOf([*c]V_ref) *% @as(c_ulonglong,
512));
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v21721_h = 0;
__zibra_pc = 62; continue :__zibra_machine;
},
66 => {
__zibra_pc = if (!(scope != null)) 61 else 65; continue :__zibra_machine;
},
67 => {
__zibra_pc = 4; continue :__zibra_machine;

},
68 => {
__zibra_pc = if (seen_symbols != 0) 67 else 66; continue :__zibra_machine;
},
69 => {
start_timer(0);
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
_ = &__zibra_v21736_x;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_v21736_x = undefined;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
_ = &__zibra_v21728_level;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v21728_level = 0;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
_ = &__zibra_v21721_h;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v21721_h = undefined;
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
_ = &__zibra_v21714_unused2;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v21714_unused2 = arg_unused2;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = &__zibra_v21708_unused1;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v21708_unused1 = arg_unused1;
__zibra_pc = 78; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn clear_seen() void {
    seen_goto_links = 0;
    seen_else_links = 0;
    seen_switch_links = 0;
    seen_break_links = 0;
    seen_symbols = 0;
    counts[@as(c_int, 2)] = 0;
    counts[@as(c_int, 0)] = 0;
    counts[@as(c_int, 1)] = 0;
    counts[@as(c_int, 3)] = 0;
}
pub export fn set_links() void {
    goto_links();
    else_links();
    switch_links();
    break_links();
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
