// Generated translation, modified by Zibra on 2026-11-02.
// Sources: reference/upstream/src/cobra_prog.c and pinned Zig/MinGW headers.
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:10:101:
// warning: cdecl calling convention ignored on inline function
pub inline fn __debugbreak() void {
    __zibra_debugbreak();
}
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:15:132:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:185:105:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:207:105:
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
    pub const show_error = __root.show_error;
    pub const yy_symbol_value_print = __root.yy_symbol_value_print;
    pub const yy_symbol_print = __root.yy_symbol_print;
    pub const dump_graph = __root.dump_graph;
    pub const what_type = __root.what_type;
    pub const prep_prog = __root.prep_prog;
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
    pub const @"error" = __root.show_error;
    pub const print = __root.yy_symbol_value_print;
    pub const graph = __root.dump_graph;
    pub const @"type" = __root.what_type;
    pub const prog = __root.prep_prog;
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:1684:108:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2298:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2304:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2310:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2316:85:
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2322:85:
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
    pub const release_el = __root.release_el;
    pub const get_field = __root.get_field;
    pub const ref_at_type = __root.ref_at_type;
    pub const dot_chain = __root.dot_chain;
    pub const tag = __root.cobra_tag;
    pub const range = __root.cobra_range;
    pub const match = __root.add_match;
    pub const token = __root.recycle_token;
    pub const ranges = __root.set_ranges;
    pub const which = __root.fct_which;
    pub const eval = __root.do_eval;
    pub const suppress = __root.matches_suppress;
    pub const el = __root.release_el;
    pub const field = __root.get_field;
    pub const @"type" = __root.ref_at_type;
    pub const chain = __root.dot_chain;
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
    pub const incr_aname_el = __root.incr_aname_el;
    pub const array_unify = __root.array_unify;
    pub const set_aname = __root.set_aname;
    pub const add_return = __root.add_return;
    pub const replace_break = __root.replace_break;
    pub const replace_continue = __root.replace_continue;
    pub const mk_foreach_token_in_pattern = __root.mk_foreach_token_in_pattern;
    pub const mk_foreach = __root.mk_foreach;
    pub const mk_for = __root.mk_for;
    pub const check_global = __root.check_global;
    pub const mk_lab = __root.mk_lab;
    pub const fixstr = __root.fixstr;
    pub const tok2txt = __root.tok2txt;
    pub const draw_ast = __root.draw_ast;
    pub const opt_fsm = __root.opt_fsm;
    pub const draw_fsm = __root.draw_fsm;
    pub const fix_while = __root.fix_while;
    pub const add_fct = __root.add_fct;
    pub const find_fct = __root.find_fct;
    pub const mk_fsm = __root.mk_fsm;
    pub const set_var = __root.set_var;
    pub const format_string = __root.format_string;
    pub const addargs = __root.addargs;
    pub const push_context = __root.push_context;
    pub const count_commas = __root.count_commas;
    pub const new_global = __root.new_global;
    pub const handle_global = __root.handle_global;
    pub const set_string_type = __root.set_string_type;
    pub const convert_prog2eval = __root.convert_prog2eval;
    pub const dup_tree = __root.dup_tree;
    pub const clr_marks = __root.clr_marks;
    pub const streamable = __root.streamable;
    pub const has_stop_cmd = __root.has_stop_cmd;
    pub const tree = __root.dump_tree;
    pub const el = __root.incr_aname_el;
    pub const unify = __root.array_unify;
    pub const aname = __root.set_aname;
    pub const @"return" = __root.add_return;
    pub const @"break" = __root.replace_break;
    pub const @"continue" = __root.replace_continue;
    pub const foreach = __root.mk_foreach;
    pub const @"for" = __root.mk_for;
    pub const global = __root.check_global;
    pub const lab = __root.mk_lab;
    pub const ast = __root.draw_ast;
    pub const fsm = __root.opt_fsm;
    pub const @"while" = __root.fix_while;
    pub const fct = __root.add_fct;
    pub const @"var" = __root.set_var;
    pub const commas = __root.count_commas;
    pub const @"type" = __root.set_string_type;
    pub const prog2eval = __root.convert_prog2eval;
    pub const marks = __root.clr_marks;
    pub const cmd = __root.has_stop_cmd;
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
    pub const str2val = __root.str2val;
    pub const val2str = __root.val2str;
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
pub extern fn have_lock(c_int) c_int;
pub extern fn is_comments_or_source() c_int;
pub extern fn matches_suppress([*c]const Prim, [*c]const u8) c_int;
pub extern fn nr_marks(c_int) c_int;
pub extern fn regex_match(c_int, [*c]const u8) c_int;
pub extern fn setexists([*c]const u8) c_int;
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
pub extern fn run_bup_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
pub extern fn set_cnt(c_int) void;
pub extern fn set_operation([*c]u8) void;
pub extern fn set_regex([*c]u8) void;
pub extern fn set_textmode() void;
pub extern fn set_tmpname([*c]u8, [*c]const u8, c_int) void;
pub extern fn setname([*c]u8) void;
pub extern fn show_error([*c]FILE, c_int) void;
pub extern fn undo_matches() void;
pub extern fn var_links([*c]u8, [*c]u8) void;
pub extern fn wrap_stats() void;
pub const regoff_t = ptrdiff_t;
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
pub const struct__exception = extern struct {
    type: c_int,
    name: [*c]const u8,
    arg1: f64,
    arg2: f64,
    retval: f64,
    pub const _matherr = __root._matherr;
    pub const matherr = __root._matherr;
};
const struct_unnamed_1 = extern struct {
    low: c_uint,
    high: c_uint,
};
pub const union___mingw_dbl_type_t = extern union {
    x: f64,
    val: c_ulonglong,
    lh: struct_unnamed_1,
};
pub const __mingw_dbl_type_t = union___mingw_dbl_type_t;
pub const union___mingw_flt_type_t = extern union {
    x: f32,
    val: c_uint,
};
pub const __mingw_flt_type_t = union___mingw_flt_type_t;
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:3000:11:
// warning: struct demoted to opaque type - has bitfield
const struct_unnamed_2 = opaque {};
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:3003:7:
// warning: union demoted to opaque type - has opaque field
pub const union___mingw_ldbl_type_t = opaque {};
pub const __mingw_ldbl_type_t = union___mingw_ldbl_type_t;
pub extern var __imp__HUGE: [*c]f64;
pub extern fn __mingw_raise_matherr(typ:
c_int, name: [*c]const u8, a1: f64,
a2: f64, rslt: f64) void;
pub extern fn __mingw_setusermatherr(?*const fn ([*c]struct__exception) callconv(.c) c_int) void;
pub extern fn __setusermatherr(?*const fn ([*c]struct__exception) callconv(.c) c_int) void;
pub extern fn sin(_X: f64) f64;
pub extern fn cos(_X: f64) f64;
pub extern fn tan(_X: f64) f64;
pub extern fn sinh(_X: f64) f64;
pub extern fn cosh(_X: f64) f64;
pub extern fn tanh(_X: f64) f64;
pub extern fn asin(_X: f64) f64;
pub extern fn acos(_X: f64) f64;
pub extern fn atan(_X: f64) f64;
pub extern fn atan2(_Y: f64, _X: f64) f64;
pub extern fn exp(_X: f64) f64;
pub extern fn log(_X: f64) f64;
pub extern fn log10(_X: f64) f64;
pub extern fn pow(_X: f64, _Y: f64) f64;
pub extern fn sqrt(_X: f64) f64;
pub extern fn ceil(_X: f64) f64;
pub extern fn floor(_X: f64) f64;
pub extern fn fabsf(x: f32) f32;
pub extern fn fabsl(c_longdouble) c_longdouble;
pub extern fn fabs(_X: f64) f64;
pub extern fn ldexp(_X: f64, _Y: c_int) f64;
pub extern fn frexp(_X: f64, _Y: [*c]c_int) f64;
pub extern fn modf(_X: f64, _Y: [*c]f64) f64;
pub extern fn fmod(_X: f64, _Y: f64) f64;
pub extern fn sincos(__x: f64, p_sin: [*c]f64, p_cos: [*c]f64) void;
pub extern fn sincosl(__x: c_longdouble, p_sin: [*c]c_longdouble, p_cos: [*c]c_longdouble) void;
pub extern fn sincosf(__x: f32, p_sin: [*c]f32, p_cos: [*c]f32) void;
pub const struct__complex = extern struct {
    x: f64,
    y: f64,
    pub const _cabs = __root._cabs;
    pub const cabs = __root._cabs;
};
pub extern fn _cabs(_ComplexA: struct__complex) f64;
pub extern fn _hypot(_X: f64, _Y: f64) f64;
pub extern fn _j0(_X: f64) f64;
pub extern fn _j1(_X: f64) f64;
pub extern fn _jn(_X: c_int, _Y: f64) f64;
pub extern fn _y0(_X: f64) f64;
pub extern fn _y1(_X: f64) f64;
pub extern fn _yn(_X: c_int, _Y: f64) f64;
pub extern fn _matherr([*c]struct__exception) c_int;
pub extern fn _chgsign(_X: f64) f64;
pub extern fn _copysign(_Number: f64, _Sign: f64) f64;
pub extern fn _logb(f64) f64;
pub extern fn _nextafter(f64, f64) f64;
pub extern fn _scalb(f64, c_long) f64;
pub extern fn _finite(f64) c_int;
pub extern fn _fpclass(f64) c_int;
pub extern fn _isnan(f64) c_int;
pub const float_t = f32;
pub const double_t = f64;
pub extern fn __fpclassifyl(c_longdouble) c_int;
pub extern fn __fpclassifyf(f32) c_int;
pub extern fn __fpclassify(f64) c_int;
pub extern fn __isnan(f64) c_int;
pub extern fn __isnanf(f32) c_int;
pub extern fn __isnanl(c_longdouble) c_int;
pub extern fn __signbit(f64) c_int;
pub extern fn __signbitf(f32) c_int;
pub extern fn __signbitl(c_longdouble) c_int;
pub extern fn sinf(_X: f32) f32;
pub extern fn sinl(c_longdouble) c_longdouble;
pub extern fn cosf(_X: f32) f32;
pub extern fn cosl(c_longdouble) c_longdouble;
pub extern fn tanf(_X: f32) f32;
pub extern fn tanl(c_longdouble) c_longdouble;
pub extern fn asinf(_X: f32) f32;
pub extern fn asinl(c_longdouble) c_longdouble;
pub extern fn acosf(f32) f32;
pub extern fn acosl(c_longdouble) c_longdouble;
pub extern fn atanf(f32) f32;
pub extern fn atanl(c_longdouble) c_longdouble;
pub extern fn atan2f(f32, f32) f32;
pub extern fn atan2l(c_longdouble, c_longdouble) c_longdouble;
pub extern fn sinhf(_X: f32) f32;
pub extern fn sinhl(c_longdouble) c_longdouble;
pub extern fn coshf(_X: f32) f32;
pub extern fn coshl(c_longdouble) c_longdouble;
pub extern fn tanhf(_X: f32) f32;
pub extern fn tanhl(c_longdouble) c_longdouble;
pub extern fn acosh(f64) f64;
pub extern fn acoshf(f32) f32;
pub extern fn acoshl(c_longdouble) c_longdouble;
pub extern fn asinh(f64) f64;
pub extern fn asinhf(f32) f32;
pub extern fn asinhl(c_longdouble) c_longdouble;
pub extern fn atanh(f64) f64;
pub extern fn atanhf(f32) f32;
pub extern fn atanhl(c_longdouble) c_longdouble;
pub extern fn expf(_X: f32) f32;
pub extern fn expl(c_longdouble) c_longdouble;
pub extern fn exp2(f64) f64;
pub extern fn exp2f(f32) f32;
pub extern fn exp2l(c_longdouble) c_longdouble;
pub extern fn expm1(f64) f64;
pub extern fn expm1f(f32) f32;
pub extern fn expm1l(c_longdouble) c_longdouble;
pub extern fn frexpf(_X: f32, _Y: [*c]c_int) f32;
pub extern fn frexpl(c_longdouble, [*c]c_int) c_longdouble;
pub extern fn ilogb(f64) c_int;
pub extern fn ilogbf(f32) c_int;
pub extern fn ilogbl(c_longdouble) c_int;
pub extern fn ldexpf(_X: f32, _Y: c_int) f32;
pub extern fn ldexpl(c_longdouble, c_int) c_longdouble;
pub extern fn logf(f32) f32;
pub extern fn logl(c_longdouble) c_longdouble;
pub extern fn log10f(f32) f32;
pub extern fn log10l(c_longdouble) c_longdouble;
pub extern fn log1p(f64) f64;
pub extern fn log1pf(f32) f32;
pub extern fn log1pl(c_longdouble) c_longdouble;
pub extern fn log2(f64) f64;
pub extern fn log2f(f32) f32;
pub extern fn log2l(c_longdouble) c_longdouble;
pub extern fn logb(f64) f64;
pub extern fn logbf(f32) f32;
pub extern fn logbl(c_longdouble) c_longdouble;
pub extern fn modff(f32, [*c]f32) f32;
pub extern fn modfl(c_longdouble, [*c]c_longdouble) c_longdouble;
pub extern fn scalbn(f64, c_int) f64;
pub extern fn scalbnf(f32, c_int) f32;
pub extern fn scalbnl(c_longdouble, c_int) c_longdouble;
pub extern fn scalbln(f64, c_long) f64;
pub extern fn scalblnf(f32, c_long) f32;
pub extern fn scalblnl(c_longdouble, c_long) c_longdouble;
pub extern fn cbrt(f64) f64;
pub extern fn cbrtf(f32) f32;
pub extern fn cbrtl(c_longdouble) c_longdouble;
pub extern fn hypot(f64, f64) f64;
pub extern fn hypotf(x: f32, y: f32) f32;
pub extern fn hypotl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn powf(_X: f32, _Y: f32) f32;
pub extern fn powl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn sqrtf(f32) f32;
pub extern fn sqrtl(c_longdouble) c_longdouble;
pub extern fn erf(f64) f64;
pub extern fn erff(f32) f32;
pub extern fn erfl(c_longdouble) c_longdouble;
pub extern fn erfc(f64) f64;
pub extern fn erfcf(f32) f32;
pub extern fn erfcl(c_longdouble) c_longdouble;
pub extern fn lgamma(f64) f64;
pub extern fn lgammaf(f32) f32;
pub extern fn lgammal(c_longdouble) c_longdouble;
pub extern var signgam: c_int;
pub extern fn tgamma(f64) f64;
pub extern fn tgammaf(f32) f32;
pub extern fn tgammal(c_longdouble) c_longdouble;
pub extern fn ceilf(f32) f32;
pub extern fn ceill(c_longdouble) c_longdouble;
pub extern fn floorf(f32) f32;
pub extern fn floorl(c_longdouble) c_longdouble;
pub extern fn nearbyint(f64) f64;
pub extern fn nearbyintf(f32) f32;
pub extern fn nearbyintl(c_longdouble) c_longdouble;
pub extern fn rint(f64) f64;
pub extern fn rintf(f32) f32;
pub extern fn rintl(c_longdouble) c_longdouble;
pub extern fn lrint(f64) c_long;
pub extern fn lrintf(f32) c_long;
pub extern fn lrintl(c_longdouble) c_long;
pub extern fn llrint(f64) c_longlong;
pub extern fn llrintf(f32) c_longlong;
pub extern fn llrintl(c_longdouble) c_longlong;
pub extern fn round(f64) f64;
pub extern fn roundf(f32) f32;
pub extern fn roundl(c_longdouble) c_longdouble;
pub extern fn lround(f64) c_long;
pub extern fn lroundf(f32) c_long;
pub extern fn lroundl(c_longdouble) c_long;
pub extern fn llround(f64) c_longlong;
pub extern fn llroundf(f32) c_longlong;
pub extern fn llroundl(c_longdouble) c_longlong;
pub extern fn trunc(f64) f64;
pub extern fn truncf(f32) f32;
pub extern fn truncl(c_longdouble) c_longdouble;
pub extern fn fmodf(f32, f32) f32;
pub extern fn fmodl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn remainder(f64, f64) f64;
pub extern fn remainderf(f32, f32) f32;
pub extern fn remainderl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn remquo(f64, f64, [*c]c_int) f64;
pub extern fn remquof(f32, f32, [*c]c_int) f32;
pub extern fn remquol(c_longdouble, c_longdouble, [*c]c_int) c_longdouble;
pub extern fn copysign(f64, f64) f64;
pub extern fn copysignf(f32, f32) f32;
pub extern fn copysignl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn nan(tagp: [*c]const u8) f64;
pub extern fn nanf(tagp: [*c]const u8) f32;
pub extern fn nanl(tagp: [*c]const u8) c_longdouble;
pub extern fn nextafter(f64, f64) f64;
pub extern fn nextafterf(f32, f32) f32;
pub extern fn nextafterl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn nexttoward(f64, c_longdouble) f64;
pub extern fn nexttowardf(f32, c_longdouble) f32;
pub extern fn nexttowardl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn fdim(x: f64, y: f64) f64;
pub extern fn fdimf(x: f32, y: f32) f32;
pub extern fn fdiml(x: c_longdouble, y: c_longdouble) c_longdouble;
pub extern fn fmax(f64, f64) f64;
pub extern fn fmaxf(f32, f32) f32;
pub extern fn fmaxl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn fmin(f64, f64) f64;
pub extern fn fminf(f32, f32) f32;
pub extern fn fminl(c_longdouble, c_longdouble) c_longdouble;
pub extern fn fma(f64, f64, f64) f64;
pub extern fn fmaf(f32, f32, f32) f32;
pub extern fn fmal(c_longdouble, c_longdouble, c_longdouble) c_longdouble;
pub extern fn _copysignf(_Number: f32, _Sign: f32) f32;
pub extern fn _chgsignf(_X: f32) f32;
pub extern fn _logbf(_X: f32) f32;
pub extern fn _nextafterf(_X: f32, _Y: f32) f32;
pub extern fn _finitef(_X: f32) c_int;
pub extern fn _isnanf(_X: f32) c_int;
pub extern fn _fpclassf(_X: f32) c_int;
pub extern fn _chgsignl(c_longdouble) c_longdouble;
pub extern fn array_ix(a: [*c]const u8, idx: c_int, ix: c_int) [*c]u8;
pub extern fn incr_aname_el(p: [*c]Lextok,
ts: [*c]Rtype, tp: c_int, rv: [*c]Rtype,
ix: c_int) c_int;
pub extern fn array_sum_el(a: [*c]const u8, e: [*c]const u8) c_int;
pub extern fn array_sz(a: [*c]const u8, ix: c_int) c_int;
pub extern fn is_aname(a: [*c]const u8, ix: c_int) c_int;
pub extern fn array_unify(qin: [*c]Lextok, cid: c_int) void;
pub extern fn eval_aname(ref_p: [*c][*c]Prim, q: [*c]Lextok, ts: [*c]Rtype, ix: c_int) void;
pub extern fn ini_arrays() void;
pub extern fn prepopulate(k: c_int, ix: c_int) void;
pub extern fn rm_aname(a: [*c]const u8, one: c_int, ix: c_int) void;
pub extern fn rm_aname_el(ref_p: [*c][*c]Prim, t: [*c]Lextok, ix: c_int) void;
pub extern fn set_aname(p: [*c]const Lextok, ts: [*c]Rtype, rv: [*c]Rtype, ix: c_int) void;
pub const TList = struct_TList;
pub const struct_TList = extern struct {
    nm: [*c]u8,
    head: [*c]Prim,
    tail: [*c]Prim,
    len: c_int,
    nxt: [*c]TList,
};
pub extern fn top([*c]const u8, c_int) [*c]Prim;
pub extern fn bot([*c]const u8, c_int) [*c]Prim;
pub extern fn obtain_el(c_int) [*c]Prim;
pub extern fn pop_top([*c]const u8, c_int) void;
pub extern fn pop_bot([*c]const u8, c_int) void;
pub extern fn add_top([*c]const u8, [*c]Prim, c_int) void;
pub extern fn add_bot([*c]const u8, [*c]Prim, c_int) void;
pub extern fn unlist([*c]const u8, c_int) void;
pub extern fn ini_lists() void;
pub extern fn release_el([*c]Prim, c_int) void;
pub extern fn llength([*c]const u8, c_int) c_int;
pub const Block = struct_Block;
pub const struct_Block = extern struct {
    btyp: c_int,
    enter: [*c]Lextok,
    leave: [*c]Lextok,
    nxt: [*c]Block,
    pub const bfree = __root.bfree;
};
pub const Cstack = struct_Cstack;
pub const struct_Cstack = extern struct {
    nm: [*c]const u8,
    formals: [*c]Lextok,
    actuals: [*c]Lextok,
    ra: [*c]Lextok,
    nxt: [*c]Cstack,
};
pub const Var_nm = struct_Var_nm;
pub const struct_Var_nm = extern struct {
    rtyp: Renum,
    h2: ulong,
    nm: [*c]const u8,
    pm: [*c]Prim,
    s: [*c]u8,
    v: f32,
    cdepth: c_int,
    nxt: [*c]Var_nm,
    pub const bad_ref = __root.bad_ref;
    pub const ref = __root.bad_ref;
};
pub const REX = struct_REX;
pub const struct_REX = extern struct {
    rexpr: [*c]regex_t,
    s: [*c]u8,
    nxt: [*c]REX,
};
pub var nr_tbl: [10][*c]u8 = [10][*c]u8{
    @as([*c]u8, @constCast("0")),
    @as([*c]u8, @constCast("1")),
    @as([*c]u8, @constCast("2")),
    @as([*c]u8, @constCast("3")),
    @as([*c]u8, @constCast("4")),
    @as([*c]u8, @constCast("5")),
    @as([*c]u8, @constCast("6")),
    @as([*c]u8, @constCast("7")),
    @as([*c]u8, @constCast("8")),
    @as([*c]u8, @constCast("9")),
};
pub var re_lst: [*c]REX = null;
pub var re_free: [*c]REX = null;
pub var block: [*c][*c]Block = null;
pub var b_free: [*c][*c]Block = null;
pub var cstack: [*c][*c]Cstack = null;
pub var c_free: [*c][*c]Cstack = null;
pub var v_names: [*c][*c]Var_nm = null;
pub var v_free: [*c][*c]Var_nm = null;
pub var functions: [*c]Function = null;
pub var none: Prim = @import("std").mem.zeroes(Prim);
pub var p_tree: [*c]Lextok = null;
pub var break_out: [*c]Lextok = null;
pub var break_nm: [*c]Lextok = null;
pub var in_fct_def: [*c]Lextok = null;
pub var my_tree: [*c][*c]Lextok = null;
pub var sep: [*c]Separate = null;
pub var lab_lst: [*c]Var_nm = null;
pub var has_lock: [*c]c_int = null;
pub var nest: c_int = 0;
pub var p_lnr: c_int = 1;
pub var p_seq: c_int = 1;
pub var n_blocks: c_int = 0;
pub var a_cnt: c_int = 0;
pub var v_cnt: c_int = 0;
pub var t_stop: [*c]c_int = null;
pub export var Cdepth: [*c]c_int = null;
pub const YYEMPTY: c_int = -2;
pub const YYEOF: c_int = 0;
pub const YYerror: c_int = 256;
pub const YYUNDEF: c_int = 257;
pub const NR: c_int = 258;
pub const STRING: c_int = 259;
pub const NAME: c_int = 260;
pub const IF: c_int = 261;
pub const IF2: c_int = 262;
pub const ELSE: c_int = 263;
pub const ELIF: c_int = 264;
pub const WHILE: c_int = 265;
pub const FOR: c_int = 266;
pub const FOREACH: c_int = 267;
pub const IN: c_int = 268;
pub const PRINT: c_int = 269;
pub const ARG: c_int = 270;
pub const SKIP: c_int = 271;
pub const GOTO: c_int = 272;
pub const BREAK: c_int = 273;
pub const CONTINUE: c_int = 274;
pub const STOP: c_int = 275;
pub const NEXT_T: c_int = 276;
pub const BEGIN: c_int = 277;
pub const END: c_int = 278;
pub const SIZE: c_int = 279;
pub const RETRIEVE: c_int = 280;
pub const FUNCTION: c_int = 281;
pub const CALL: c_int = 282;
pub const ROUND: c_int = 283;
pub const BRACKET: c_int = 284;
pub const CURLY: c_int = 285;
pub const LEN: c_int = 286;
pub const MARK: c_int = 287;
pub const SEQ: c_int = 288;
pub const LNR: c_int = 289;
pub const RANGE: c_int = 290;
pub const FNM: c_int = 291;
pub const FCT: c_int = 292;
pub const ITOSTR: c_int = 293;
pub const ATOI: c_int = 294;
pub const BOUND: c_int = 295;
pub const MBND_D: c_int = 296;
pub const MBND_R: c_int = 297;
pub const NXT: c_int = 298;
pub const PRV: c_int = 299;
pub const JMP: c_int = 300;
pub const UNSET: c_int = 301;
pub const RETURN: c_int = 302;
pub const RE_MATCH: c_int = 303;
pub const FIRST_T: c_int = 304;
pub const LAST_T: c_int = 305;
pub const TXT: c_int = 306;
pub const TYP: c_int = 307;
pub const NEWTOK: c_int = 308;
pub const SUBSTR: c_int = 309;
pub const GSUB: c_int = 310;
pub const INT: c_int = 311;
pub const FLOAT: c_int = 312;
pub const SPLIT: c_int = 313;
pub const SET_RANGES: c_int = 314;
pub const CPU: c_int = 315;
pub const N_CORE: c_int = 316;
pub const SUM: c_int = 317;
pub const STRLEN: c_int = 318;
pub const STRCMP: c_int = 319;
pub const STRSTR: c_int = 320;
pub const STRRSTR: c_int = 321;
pub const A_UNIFY: c_int = 322;
pub const LOCK: c_int = 323;
pub const UNLOCK: c_int = 324;
pub const ASSERT: c_int = 325;
pub const TERSE: c_int = 326;
pub const TRUE: c_int = 327;
pub const FALSE: c_int = 328;
pub const VERBOSE: c_int = 329;
pub const FCTS: c_int = 330;
pub const MARKS: c_int = 331;
pub const SAVE: c_int = 332;
pub const RESTORE: c_int = 333;
pub const RESET: c_int = 334;
pub const SRC_LN: c_int = 335;
pub const SRC_NM: c_int = 336;
pub const HASH: c_int = 337;
pub const HASHARRAY: c_int = 338;
pub const ADD_PATTERN: c_int = 339;
pub const DEL_PATTERN: c_int = 340;
pub const IS_PATTERN: c_int = 341;
pub const CP_PSET: c_int = 342;
pub const ADD_TOP: c_int = 343;
pub const ADD_BOT: c_int = 344;
pub const POP_TOP: c_int = 345;
pub const POP_BOT: c_int = 346;
pub const TOP: c_int = 347;
pub const BOT: c_int = 348;
pub const OBTAIN_EL: c_int = 349;
pub const RELEASE_EL: c_int = 350;
pub const UNLIST: c_int = 351;
pub const LLENGTH: c_int = 352;
pub const GLOBAL: c_int = 353;
pub const LIST2SET: c_int = 354;
pub const DISAMBIGUATE: c_int = 355;
pub const WITH: c_int = 356;
pub const OPEN: c_int = 357;
pub const CLOSE: c_int = 358;
pub const GETS: c_int = 359;
pub const PUTS: c_int = 360;
pub const UNLINK: c_int = 361;
pub const EXEC: c_int = 362;
pub const OR: c_int = 363;
pub const AND: c_int = 364;
pub const B_OR: c_int = 365;
pub const B_AND: c_int = 366;
pub const B_XOR: c_int = 367;
pub const EQ: c_int = 368;
pub const NE: c_int = 369;
pub const GT: c_int = 370;
pub const LT: c_int = 371;
pub const GE: c_int = 372;
pub const LE: c_int = 373;
pub const LSH: c_int = 374;
pub const RSH: c_int = 375;
pub const EXP: c_int = 376;
pub const UMIN: c_int = 377;
pub const INCR: c_int = 378;
pub const DECR: c_int = 379;
pub const enum_yytokentype = c_int;
pub const yytoken_kind_t = enum_yytokentype;
pub const YYSYMBOL_YYEMPTY: c_int = -2;
pub const YYSYMBOL_YYEOF: c_int = 0;
pub const YYSYMBOL_YYerror: c_int = 1;
pub const YYSYMBOL_YYUNDEF: c_int = 2;
pub const YYSYMBOL_NR: c_int = 3;
pub const YYSYMBOL_STRING: c_int = 4;
pub const YYSYMBOL_NAME: c_int = 5;
pub const YYSYMBOL_IF: c_int = 6;
pub const YYSYMBOL_IF2: c_int = 7;
pub const YYSYMBOL_ELSE: c_int = 8;
pub const YYSYMBOL_ELIF: c_int = 9;
pub const YYSYMBOL_WHILE: c_int = 10;
pub const YYSYMBOL_FOR: c_int = 11;
pub const YYSYMBOL_FOREACH: c_int = 12;
pub const YYSYMBOL_IN: c_int = 13;
pub const YYSYMBOL_PRINT: c_int = 14;
pub const YYSYMBOL_ARG: c_int = 15;
pub const YYSYMBOL_SKIP: c_int = 16;
pub const YYSYMBOL_GOTO: c_int = 17;
pub const YYSYMBOL_BREAK: c_int = 18;
pub const YYSYMBOL_CONTINUE: c_int = 19;
pub const YYSYMBOL_STOP: c_int = 20;
pub const YYSYMBOL_NEXT_T: c_int = 21;
pub const YYSYMBOL_BEGIN: c_int = 22;
pub const YYSYMBOL_END: c_int = 23;
pub const YYSYMBOL_SIZE: c_int = 24;
pub const YYSYMBOL_RETRIEVE: c_int = 25;
pub const YYSYMBOL_FUNCTION: c_int = 26;
pub const YYSYMBOL_CALL: c_int = 27;
pub const YYSYMBOL_ROUND: c_int = 28;
pub const YYSYMBOL_BRACKET: c_int = 29;
pub const YYSYMBOL_CURLY: c_int = 30;
pub const YYSYMBOL_LEN: c_int = 31;
pub const YYSYMBOL_MARK: c_int = 32;
pub const YYSYMBOL_SEQ: c_int = 33;
pub const YYSYMBOL_LNR: c_int = 34;
pub const YYSYMBOL_RANGE: c_int = 35;
pub const YYSYMBOL_FNM: c_int = 36;
pub const YYSYMBOL_FCT: c_int = 37;
pub const YYSYMBOL_ITOSTR: c_int = 38;
pub const YYSYMBOL_ATOI: c_int = 39;
pub const YYSYMBOL_BOUND: c_int = 40;
pub const YYSYMBOL_MBND_D: c_int = 41;
pub const YYSYMBOL_MBND_R: c_int = 42;
pub const YYSYMBOL_NXT: c_int = 43;
pub const YYSYMBOL_PRV: c_int = 44;
pub const YYSYMBOL_JMP: c_int = 45;
pub const YYSYMBOL_UNSET: c_int = 46;
pub const YYSYMBOL_RETURN: c_int = 47;
pub const YYSYMBOL_RE_MATCH: c_int = 48;
pub const YYSYMBOL_FIRST_T: c_int = 49;
pub const YYSYMBOL_LAST_T: c_int = 50;
pub const YYSYMBOL_TXT: c_int = 51;
pub const YYSYMBOL_TYP: c_int = 52;
pub const YYSYMBOL_NEWTOK: c_int = 53;
pub const YYSYMBOL_SUBSTR: c_int = 54;
pub const YYSYMBOL_GSUB: c_int = 55;
pub const YYSYMBOL_INT: c_int = 56;
pub const YYSYMBOL_FLOAT: c_int = 57;
pub const YYSYMBOL_SPLIT: c_int = 58;
pub const YYSYMBOL_SET_RANGES: c_int = 59;
pub const YYSYMBOL_CPU: c_int = 60;
pub const YYSYMBOL_N_CORE: c_int = 61;
pub const YYSYMBOL_SUM: c_int = 62;
pub const YYSYMBOL_STRLEN: c_int = 63;
pub const YYSYMBOL_STRCMP: c_int = 64;
pub const YYSYMBOL_STRSTR: c_int = 65;
pub const YYSYMBOL_STRRSTR: c_int = 66;
pub const YYSYMBOL_A_UNIFY: c_int = 67;
pub const YYSYMBOL_LOCK: c_int = 68;
pub const YYSYMBOL_UNLOCK: c_int = 69;
pub const YYSYMBOL_ASSERT: c_int = 70;
pub const YYSYMBOL_TERSE: c_int = 71;
pub const YYSYMBOL_TRUE: c_int = 72;
pub const YYSYMBOL_FALSE: c_int = 73;
pub const YYSYMBOL_VERBOSE: c_int = 74;
pub const YYSYMBOL_FCTS: c_int = 75;
pub const YYSYMBOL_MARKS: c_int = 76;
pub const YYSYMBOL_SAVE: c_int = 77;
pub const YYSYMBOL_RESTORE: c_int = 78;
pub const YYSYMBOL_RESET: c_int = 79;
pub const YYSYMBOL_SRC_LN: c_int = 80;
pub const YYSYMBOL_SRC_NM: c_int = 81;
pub const YYSYMBOL_HASH: c_int = 82;
pub const YYSYMBOL_HASHARRAY: c_int = 83;
pub const YYSYMBOL_ADD_PATTERN: c_int = 84;
pub const YYSYMBOL_DEL_PATTERN: c_int = 85;
pub const YYSYMBOL_IS_PATTERN: c_int = 86;
pub const YYSYMBOL_CP_PSET: c_int = 87;
pub const YYSYMBOL_ADD_TOP: c_int = 88;
pub const YYSYMBOL_ADD_BOT: c_int = 89;
pub const YYSYMBOL_POP_TOP: c_int = 90;
pub const YYSYMBOL_POP_BOT: c_int = 91;
pub const YYSYMBOL_TOP: c_int = 92;
pub const YYSYMBOL_BOT: c_int = 93;
pub const YYSYMBOL_OBTAIN_EL: c_int = 94;
pub const YYSYMBOL_RELEASE_EL: c_int = 95;
pub const YYSYMBOL_UNLIST: c_int = 96;
pub const YYSYMBOL_LLENGTH: c_int = 97;
pub const YYSYMBOL_GLOBAL: c_int = 98;
pub const YYSYMBOL_LIST2SET: c_int = 99;
pub const YYSYMBOL_DISAMBIGUATE: c_int = 100;
pub const YYSYMBOL_WITH: c_int = 101;
pub const YYSYMBOL_OPEN: c_int = 102;
pub const YYSYMBOL_CLOSE: c_int = 103;
pub const YYSYMBOL_GETS: c_int = 104;
pub const YYSYMBOL_PUTS: c_int = 105;
pub const YYSYMBOL_UNLINK: c_int = 106;
pub const YYSYMBOL_EXEC: c_int = 107;
pub const YYSYMBOL_108_: c_int = 108;
pub const YYSYMBOL_OR: c_int = 109;
pub const YYSYMBOL_AND: c_int = 110;
pub const YYSYMBOL_B_OR: c_int = 111;
pub const YYSYMBOL_B_AND: c_int = 112;
pub const YYSYMBOL_B_XOR: c_int = 113;
pub const YYSYMBOL_EQ: c_int = 114;
pub const YYSYMBOL_NE: c_int = 115;
pub const YYSYMBOL_GT: c_int = 116;
pub const YYSYMBOL_LT: c_int = 117;
pub const YYSYMBOL_GE: c_int = 118;
pub const YYSYMBOL_LE: c_int = 119;
pub const YYSYMBOL_LSH: c_int = 120;
pub const YYSYMBOL_RSH: c_int = 121;
pub const YYSYMBOL_EXP: c_int = 122;
pub const YYSYMBOL_123_: c_int = 123;
pub const YYSYMBOL_124_: c_int = 124;
pub const YYSYMBOL_125_: c_int = 125;
pub const YYSYMBOL_126_: c_int = 126;
pub const YYSYMBOL_127_: c_int = 127;
pub const YYSYMBOL_128_: c_int = 128;
pub const YYSYMBOL_129_: c_int = 129;
pub const YYSYMBOL_130_: c_int = 130;
pub const YYSYMBOL_UMIN: c_int = 131;
pub const YYSYMBOL_132_: c_int = 132;
pub const YYSYMBOL_INCR: c_int = 133;
pub const YYSYMBOL_DECR: c_int = 134;
pub const YYSYMBOL_135_: c_int = 135;
pub const YYSYMBOL_136_: c_int = 136;
pub const YYSYMBOL_137_: c_int = 137;
pub const YYSYMBOL_138_: c_int = 138;
pub const YYSYMBOL_139_: c_int = 139;
pub const YYSYMBOL_140_: c_int = 140;
pub const YYSYMBOL_141_: c_int = 141;
pub const YYSYMBOL_142_: c_int = 142;
pub const YYSYMBOL_143_: c_int = 143;
pub const YYSYMBOL_144_: c_int = 144;
pub const YYSYMBOL_145_: c_int = 145;
pub const YYSYMBOL_YYACCEPT: c_int = 146;
pub const YYSYMBOL_all: c_int = 147;
pub const YYSYMBOL_c_prog: c_int = 148;
pub const YYSYMBOL_prog: c_int = 149;
pub const YYSYMBOL_cmpnd_stmnt: c_int = 150;
pub const YYSYMBOL_stmnt: c_int = 151;
pub const YYSYMBOL_152_1: c_int = 152;
pub const YYSYMBOL_opt_type: c_int = 153;
pub const YYSYMBOL_b_stmnt: c_int = 154;
pub const YYSYMBOL_src_ln: c_int = 155;
pub const YYSYMBOL_t_ref: c_int = 156;
pub const YYSYMBOL_params: c_int = 157;
pub const YYSYMBOL_actuals: c_int = 158;
pub const YYSYMBOL_glob_nm: c_int = 159;
pub const YYSYMBOL_glob_list: c_int = 160;
pub const YYSYMBOL_par_list: c_int = 161;
pub const YYSYMBOL_optelse: c_int = 162;
pub const YYSYMBOL_args: c_int = 163;
pub const YYSYMBOL_b_name: c_int = 164;
pub const YYSYMBOL_expr: c_int = 165;
pub const YYSYMBOL_n_or_s: c_int = 166;
pub const YYSYMBOL_optcond: c_int = 167;
pub const YYSYMBOL_s_ref: c_int = 168;
pub const YYSYMBOL_p_ref: c_int = 169;
pub const YYSYMBOL_p_lhs: c_int = 170;
pub const YYSYMBOL_opt_dot: c_int = 171;
pub const YYSYMBOL_e_list: c_int = 172;
pub const YYSYMBOL_fld: c_int = 173;
pub const enum_yysymbol_kind_t = c_int;
pub const yysymbol_kind_t = enum_yysymbol_kind_t;
pub const yytype_int8 = i8;
pub const yytype_int16 = c_short;
pub const yytype_uint8 = u8;
pub const yytype_uint16 = c_ushort;
pub const yy_state_t = yytype_int16;
pub const yy_state_fast_t = c_int;
pub const union_yyalloc = extern union {
    yyss_alloc: yy_state_t,
    yyvs_alloc: Lexptr,
};
pub const yytranslate: [380]yytype_uint8 = [380]yytype_uint8{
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
    129,
    2,
    145,
    2,
    127,
    2,
    2,
    138,
    139,
    125,
    123,
    142,
    124,
    135,
    126,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    140,
    141,
    2,
    108,
    2,
    2,
    132,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    143,
    2,
    144,
    130,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    136,
    2,
    137,
    128,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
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
    16,
    17,
    18,
    19,
    20,
    21,
    22,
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
    36,
    37,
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
    51,
    52,
    53,
    54,
    55,
    56,
    57,
    58,
    59,
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    67,
    68,
    69,
    70,
    71,
    72,
    73,
    74,
    75,
    76,
    77,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    85,
    86,
    87,
    88,
    89,
    90,
    91,
    92,
    93,
    94,
    95,
    96,
    97,
    98,
    99,
    100,
    101,
    102,
    103,
    104,
    105,
    106,
    107,
    109,
    110,
    111,
    112,
    113,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    131,
    133,
    134,
};
pub const yyrline: [188]yytype_int16 = [188]yytype_int16{
    0,
    167,
    167,
    169,
    171,
    172,
    180,
    185,
    191,
    192,
    198,
    202,
    202,
    220,
    221,
    223,
    224,
    226,
    227,
    228,
    229,
    234,
    235,
    236,
    237,
    242,
    243,
    244,
    245,
    246,
    247,
    248,
    249,
    250,
    251,
    252,
    253,
    254,
    255,
    256,
    257,
    259,
    264,
    270,
    271,
    272,
    273,
    274,
    275,
    277,
    278,
    279,
    280,
    281,
    283,
    284,
    285,
    286,
    287,
    288,
    290,
    291,
    293,
    294,
    295,
    296,
    297,
    299,
    300,
    302,
    303,
    306,
    307,
    309,
    310,
    313,
    314,
    317,
    318,
    319,
    322,
    323,
    326,
    327,
    330,
    331,
    332,
    333,
    334,
    335,
    336,
    337,
    338,
    339,
    340,
    341,
    342,
    343,
    344,
    345,
    346,
    347,
    348,
    349,
    350,
    351,
    352,
    353,
    354,
    355,
    356,
    357,
    358,
    359,
    365,
    367,
    368,
    369,
    370,
    371,
    372,
    373,
    374,
    375,
    376,
    377,
    378,
    379,
    380,
    381,
    382,
    383,
    384,
    385,
    386,
    387,
    388,
    389,
    390,
    391,
    392,
    393,
    394,
    395,
    396,
    397,
    398,
    399,
    400,
    401,
    402,
    403,
    405,
    406,
    408,
    409,
    410,
    412,
    413,
    415,
    416,
    417,
    418,
    420,
    429,
    430,
    442,
    443,
    455,
    456,
    458,
    459,
    460,
    461,
    462,
    463,
    464,
    465,
    466,
    467,
    468,
    469,
    470,
    471,
    472,
    473,
    474,
    475,
};
pub const yytname: [175][*c]const u8 = [175][*c]const u8{
    "\"end of file\"",
    "error",
    "\"invalid token\"",
    "NR",
    "STRING",
    "NAME",
    "IF",
    "IF2",
    "ELSE",
    "ELIF",
    "WHILE",
    "FOR",
    "FOREACH",
    "IN",
    "PRINT",
    "ARG",
    "SKIP",
    "GOTO",
    "BREAK",
    "CONTINUE",
    "STOP",
    "NEXT_T",
    "BEGIN",
    "END",
    "SIZE",
    "RETRIEVE",
    "FUNCTION",
    "CALL",
    "ROUND",
    "BRACKET",
    "CURLY",
    "LEN",
    "MARK",
    "SEQ",
    "LNR",
    "RANGE",
    "FNM",
    "FCT",
    "ITOSTR",
    "ATOI",
    "BOUND",
    "MBND_D",
    "MBND_R",
    "NXT",
    "PRV",
    "JMP",
    "UNSET",
    "RETURN",
    "RE_MATCH",
    "FIRST_T",
    "LAST_T",
    "TXT",
    "TYP",
    "NEWTOK",
    "SUBSTR",
    "GSUB",
    "INT",
    "FLOAT",
    "SPLIT",
    "SET_RANGES",
    "CPU",
    "N_CORE",
    "SUM",
    "STRLEN",
    "STRCMP",
    "STRSTR",
    "STRRSTR",
    "A_UNIFY",
    "LOCK",
    "UNLOCK",
    "ASSERT",
    "TERSE",
    "TRUE",
    "FALSE",
    "VERBOSE",
    "FCTS",
    "MARKS",
    "SAVE",
    "RESTORE",
    "RESET",
    "SRC_LN",
    "SRC_NM",
    "HASH",
    "HASHARRAY",
    "ADD_PATTERN",
    "DEL_PATTERN",
    "IS_PATTERN",
    "CP_PSET",
    "ADD_TOP",
    "ADD_BOT",
    "POP_TOP",
    "POP_BOT",
    "TOP",
    "BOT",
    "OBTAIN_EL",
    "RELEASE_EL",
    "UNLIST",
    "LLENGTH",
    "GLOBAL",
    "LIST2SET",
    "DISAMBIGUATE",
    "WITH",
    "OPEN",
    "CLOSE",
    "GETS",
    "PUTS",
    "UNLINK",
    "EXEC",
    "'='",
    "OR",
    "AND",
    "B_OR",
    "B_AND",
    "B_XOR",
    "EQ",
    "NE",
    "GT",
    "LT",
    "GE",
    "LE",
    "LSH",
    "RSH",
    "EXP",
    "'+'",
    "'-'",
    "'*'",
    "'/'",
    "'%'",
    "'~'",
    "'!'",
    "'^'",
    "UMIN",
    "'@'",
    "INCR",
    "DECR",
    "'.'",
    "'{'",
    "'}'",
    "'('",
    "')'",
    "':'",
    "';'",
    "','",
    "'['",
    "']'",
    "'#'",
    "$accept",
    "all",
    "c_prog",
    "prog",
    "cmpnd_stmnt",
    "stmnt",
    "$@1",
    "opt_type",
    "b_stmnt",
    "src_ln",
    "t_ref",
    "params",
    "actuals",
    "glob_nm",
    "glob_list",
    "par_list",
    "optelse",
    "args",
    "b_name",
    "expr",
    "n_or_s",
    "optcond",
    "s_ref",
    "p_ref",
    "p_lhs",
    "opt_dot",
    "e_list",
    "fld",
    null,
};
pub fn yysymbol_name(arg_yysymbol: yysymbol_kind_t) callconv(.c) [*c]const u8 {
    @import("std").debug.assert(arg_yysymbol >= 0);
    @import("std").debug.assert(arg_yysymbol <= 173);
    var yysymbol = arg_yysymbol;
    _ = &yysymbol;
    return yytname[@bitCast(@as(isize, @intCast(yysymbol)))];
}
pub const yypact: [465]yytype_int16 = [465]yytype_int16{
    @truncate(-@as(c_int, 115)),
    830,
    54,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 28)),
    @truncate(-@as(c_int, 73)),
    @truncate(-@as(c_int, 52)),
    @truncate(-@as(c_int, 33)),
    90,
    737,
    101,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    104,
    113,
    737,
    @truncate(-@as(c_int, 18)),
    @truncate(-@as(c_int, 17)),
    @truncate(-@as(c_int, 15)),
    @truncate(-@as(c_int, 14)),
    @truncate(-@as(c_int, 10)),
    @truncate(-@as(c_int, 7)),
    @truncate(-@as(c_int, 5)),
    @truncate(-@as(c_int, 3)),
    7,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    12,
    13,
    15,
    16,
    18,
    19,
    21,
    22,
    124,
    23,
    134,
    135,
    144,
    737,
    737,
    460,
    25,
    @truncate(-@as(c_int, 328)),
    830,
    26,
    28,
    29,
    @truncate(-@as(c_int, 88)),
    @truncate(-@as(c_int, 328)),
    737,
    830,
    737,
    737,
    737,
    147,
    @truncate(-@as(c_int, 328)),
    30,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 94)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    31,
    32,
    33,
    34,
    43,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    53,
    57,
    58,
    59,
    62,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    63,
    64,
    65,
    66,
    67,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    88,
    89,
    96,
    111,
    112,
    114,
    115,
    117,
    118,
    119,
    737,
    737,
    737,
    737,
    737,
    14,
    737,
    158,
    737,
    @truncate(-@as(c_int, 104)),
    1853,
    40,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    120,
    85,
    1853,
    737,
    385,
    127,
    142,
    737,
    143,
    737,
    737,
    154,
    503,
    503,
    254,
    287,
    291,
    292,
    737,
    297,
    174,
    @truncate(-@as(c_int, 328)),
    176,
    737,
    @truncate(-@as(c_int, 328)),
    315,
    737,
    1853,
    1853,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    29,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    460,
    @truncate(-@as(c_int, 328)),
    620,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    182,
    1853,
    180,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 112)),
    @truncate(-@as(c_int, 42)),
    1177,
    310,
    320,
    737,
    322,
    323,
    737,
    737,
    1,
    737,
    737,
    737,
    737,
    737,
    11,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    503,
    503,
    327,
    330,
    197,
    332,
    333,
    121,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1203,
    @truncate(-@as(c_int, 328)),
    1853,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    737,
    460,
    334,
    737,
    153,
    @truncate(-@as(c_int, 116)),
    @truncate(-@as(c_int, 328)),
    1229,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1255,
    @truncate(-@as(c_int, 328)),
    189,
    256,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1853,
    198,
    199,
    201,
    202,
    206,
    207,
    1281,
    208,
    204,
    124,
    829,
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    858,
    29,
    211,
    1853,
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    @truncate(-@as(c_int, 115)),
    345,
    338,
    214,
    215,
    213,
    1307,
    1333,
    220,
    217,
    219,
    887,
    916,
    1359,
    1385,
    945,
    223,
    1411,
    974,
    1003,
    1032,
    1437,
    1463,
    1061,
    224,
    245,
    246,
    248,
    @truncate(-@as(c_int, 328)),
    252,
    253,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    1874,
    1891,
    492,
    492,
    607,
    607,
    164,
    164,
    164,
    164,
    @truncate(-@as(c_int, 87)),
    @truncate(-@as(c_int, 87)),
    @truncate(-@as(c_int, 66)),
    17,
    17,
    263,
    263,
    263,
    263,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 89)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 55)),
    737,
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    737,
    2,
    2,
    737,
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    390,
    737,
    @truncate(-@as(c_int, 328)),
    257,
    1853,
    387,
    @truncate(-@as(c_int, 328)),
    258,
    394,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    737,
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    37,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    396,
    397,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    301,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    398,
    @truncate(-@as(c_int, 328)),
    1489,
    1515,
    1541,
    1567,
    269,
    460,
    264,
    @truncate(-@as(c_int, 328)),
    270,
    1593,
    1619,
    266,
    1090,
    @truncate(-@as(c_int, 328)),
    5,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    272,
    1645,
    1671,
    1119,
    1148,
    271,
    275,
    1697,
    276,
    277,
    1723,
    0,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    460,
    @truncate(-@as(c_int, 328)),
    2,
    2,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 115)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    737,
    412,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    737,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    279,
    280,
    1749,
    @truncate(-@as(c_int, 328)),
    1775,
    1801,
    281,
    1827,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
};
pub const yydefact: [465]yytype_uint8 = [465]yytype_uint8{
    0,
    0,
    0,
    2,
    82,
    0,
    0,
    0,
    15,
    0,
    0,
    56,
    57,
    59,
    58,
    0,
    0,
    55,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    60,
    61,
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
    0,
    164,
    0,
    8,
    4,
    0,
    0,
    166,
    0,
    1,
    69,
    0,
    0,
    0,
    0,
    0,
    16,
    0,
    149,
    108,
    82,
    159,
    160,
    0,
    0,
    0,
    0,
    0,
    161,
    162,
    0,
    0,
    0,
    0,
    0,
    145,
    148,
    0,
    0,
    0,
    0,
    0,
    146,
    150,
    151,
    147,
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
    0,
    0,
    0,
    0,
    23,
    166,
    80,
    143,
    144,
    22,
    0,
    25,
    54,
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
    0,
    0,
    0,
    71,
    73,
    21,
    0,
    51,
    0,
    0,
    52,
    53,
    184,
    173,
    174,
    178,
    180,
    185,
    179,
    183,
    176,
    175,
    170,
    171,
    172,
    181,
    182,
    177,
    186,
    187,
    166,
    3,
    5,
    14,
    0,
    0,
    163,
    0,
    34,
    35,
    0,
    168,
    70,
    13,
    0,
    0,
    0,
    0,
    0,
    69,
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
    105,
    106,
    104,
    107,
    138,
    139,
    0,
    140,
    81,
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
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    67,
    0,
    0,
    82,
    40,
    0,
    31,
    32,
    0,
    27,
    0,
    0,
    28,
    158,
    157,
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
    50,
    49,
    165,
    0,
    166,
    0,
    17,
    33,
    0,
    83,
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
    82,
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
    0,
    0,
    0,
    0,
    126,
    0,
    0,
    153,
    152,
    114,
    84,
    141,
    91,
    92,
    98,
    99,
    89,
    90,
    85,
    87,
    86,
    88,
    102,
    103,
    100,
    93,
    94,
    95,
    96,
    97,
    101,
    142,
    75,
    0,
    68,
    0,
    0,
    38,
    0,
    39,
    19,
    0,
    0,
    0,
    0,
    0,
    0,
    44,
    45,
    43,
    46,
    72,
    74,
    0,
    0,
    167,
    0,
    169,
    77,
    7,
    0,
    0,
    137,
    129,
    0,
    134,
    135,
    133,
    0,
    0,
    0,
    121,
    122,
    0,
    130,
    128,
    0,
    0,
    0,
    127,
    110,
    0,
    112,
    154,
    124,
    125,
    123,
    136,
    11,
    0,
    24,
    0,
    0,
    0,
    0,
    64,
    66,
    0,
    62,
    0,
    0,
    0,
    0,
    0,
    18,
    0,
    6,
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
    109,
    0,
    76,
    36,
    37,
    29,
    30,
    0,
    65,
    0,
    0,
    47,
    48,
    26,
    0,
    78,
    79,
    9,
    0,
    131,
    132,
    0,
    0,
    0,
    115,
    119,
    118,
    120,
    111,
    156,
    0,
    12,
    63,
    0,
    0,
    0,
    10,
    0,
    0,
    0,
    0,
    41,
    42,
    20,
    113,
    117,
    116,
    155,
};
pub const yypgoto: [28]yytype_int16 = [28]yytype_int16{
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 270)),
    374,
    24,
    371,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 327)),
    @truncate(-@as(c_int, 328)),
    249,
    167,
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    293,
    8,
    @truncate(-@as(c_int, 9)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 328)),
    @truncate(-@as(c_int, 97)),
    @truncate(-@as(c_int, 323)),
    9,
    @truncate(-@as(c_int, 147)),
    @truncate(-@as(c_int, 43)),
    @truncate(-@as(c_int, 164)),
};
pub const yydefgoto: [28]yytype_int16 = [28]yytype_int16{
    0,
    2,
    3,
    45,
    46,
    47,
    418,
    60,
    48,
    49,
    394,
    330,
    170,
    134,
    135,
    331,
    403,
    107,
    108,
    171,
    306,
    417,
    251,
    110,
    111,
    166,
    172,
    160,
};
pub const yytable: [2022]yytype_int16 = [2022]yytype_int16{
    109,
    266,
    355,
    356,
    446,
    281,
    282,
    392,
    115,
    50,
    51,
    5,
    174,
    264,
    396,
    6,
    282,
    395,
    395,
    210,
    167,
    1,
    179,
    334,
    64,
    65,
    335,
    55,
    215,
    252,
    270,
    165,
    271,
    140,
    141,
    228,
    229,
    230,
    231,
    232,
    233,
    410,
    411,
    234,
    179,
    168,
    169,
    175,
    176,
    55,
    385,
    71,
    72,
    386,
    52,
    50,
    51,
    229,
    230,
    231,
    232,
    233,
    50,
    51,
    234,
    56,
    211,
    216,
    217,
    218,
    219,
    328,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    57,
    270,
    234,
    387,
    205,
    206,
    207,
    208,
    209,
    59,
    212,
    272,
    214,
    450,
    451,
    297,
    298,
    395,
    395,
    58,
    112,
    238,
    241,
    113,
    53,
    244,
    54,
    246,
    247,
    55,
    250,
    250,
    114,
    352,
    116,
    117,
    257,
    118,
    119,
    304,
    305,
    261,
    120,
    133,
    109,
    121,
    432,
    122,
    434,
    123,
    44,
    393,
    447,
    137,
    138,
    1,
    231,
    232,
    233,
    124,
    44,
    234,
    448,
    139,
    125,
    126,
    177,
    127,
    128,
    265,
    129,
    130,
    268,
    131,
    132,
    136,
    161,
    213,
    165,
    453,
    164,
    163,
    178,
    180,
    181,
    182,
    183,
    279,
    280,
    235,
    284,
    285,
    286,
    287,
    288,
    184,
    290,
    291,
    292,
    293,
    294,
    295,
    296,
    250,
    250,
    185,
    50,
    283,
    332,
    186,
    187,
    188,
    50,
    289,
    189,
    190,
    191,
    192,
    193,
    194,
    308,
    309,
    310,
    311,
    312,
    313,
    314,
    315,
    316,
    317,
    318,
    319,
    320,
    321,
    322,
    323,
    324,
    325,
    326,
    327,
    195,
    196,
    237,
    425,
    216,
    217,
    218,
    219,
    197,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    198,
    199,
    234,
    200,
    201,
    214,
    202,
    203,
    204,
    236,
    253,
    449,
    354,
    216,
    217,
    218,
    219,
    242,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    243,
    245,
    234,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    254,
    248,
    234,
    333,
    255,
    256,
    216,
    217,
    218,
    219,
    258,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    259,
    260,
    234,
    262,
    269,
    270,
    274,
    388,
    275,
    389,
    277,
    278,
    390,
    391,
    338,
    299,
    397,
    398,
    300,
    301,
    302,
    303,
    329,
    340,
    341,
    400,
    342,
    343,
    344,
    345,
    347,
    348,
    353,
    357,
    358,
    406,
    359,
    360,
    361,
    407,
    408,
    409,
    364,
    55,
    365,
    371,
    379,
    412,
    216,
    217,
    218,
    219,
    415,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    380,
    381,
    234,
    382,
    61,
    62,
    239,
    383,
    384,
    234,
    399,
    402,
    401,
    404,
    339,
    405,
    413,
    414,
    416,
    419,
    424,
    430,
    426,
    64,
    65,
    66,
    67,
    435,
    427,
    440,
    441,
    443,
    444,
    456,
    458,
    459,
    463,
    162,
    452,
    68,
    69,
    173,
    433,
    349,
    276,
    454,
    455,
    0,
    263,
    70,
    71,
    72,
    0,
    0,
    457,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    0,
    0,
    98,
    0,
    99,
    142,
    143,
    144,
    145,
    146,
    147,
    148,
    149,
    150,
    151,
    0,
    0,
    152,
    153,
    154,
    155,
    156,
    157,
    61,
    62,
    63,
    100,
    0,
    158,
    159,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    240,
    64,
    65,
    66,
    67,
    0,
    106,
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
    68,
    69,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    70,
    71,
    72,
    0,
    0,
    0,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    0,
    0,
    98,
    0,
    99,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    61,
    62,
    63,
    0,
    100,
    249,
    0,
    0,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    64,
    65,
    66,
    67,
    0,
    0,
    106,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    68,
    69,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    70,
    71,
    72,
    0,
    0,
    267,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    0,
    0,
    98,
    0,
    99,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    61,
    62,
    63,
    0,
    100,
    0,
    0,
    0,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    64,
    65,
    66,
    67,
    0,
    0,
    106,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    68,
    69,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    70,
    71,
    72,
    0,
    0,
    0,
    73,
    74,
    75,
    76,
    77,
    0,
    78,
    79,
    80,
    81,
    82,
    83,
    84,
    0,
    0,
    0,
    0,
    85,
    86,
    87,
    88,
    0,
    89,
    0,
    0,
    0,
    0,
    0,
    90,
    91,
    0,
    0,
    92,
    93,
    0,
    0,
    0,
    0,
    94,
    95,
    96,
    0,
    0,
    97,
    4,
    5,
    98,
    0,
    99,
    6,
    7,
    8,
    0,
    9,
    0,
    0,
    10,
    11,
    12,
    13,
    14,
    0,
    0,
    0,
    0,
    15,
    0,
    0,
    0,
    0,
    100,
    0,
    0,
    0,
    101,
    102,
    103,
    0,
    104,
    0,
    0,
    44,
    0,
    0,
    105,
    16,
    17,
    0,
    0,
    0,
    0,
    106,
    0,
    0,
    0,
    0,
    0,
    0,
    18,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    19,
    20,
    21,
    22,
    0,
    0,
    0,
    0,
    23,
    0,
    24,
    25,
    26,
    27,
    28,
    0,
    0,
    29,
    30,
    0,
    0,
    31,
    32,
    33,
    34,
    0,
    0,
    0,
    35,
    36,
    0,
    37,
    38,
    0,
    0,
    0,
    39,
    40,
    41,
    42,
    43,
    216,
    217,
    218,
    219,
    0,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    44,
    0,
    216,
    217,
    218,
    219,
    350,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    351,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    366,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    367,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    370,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    373,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    374,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    375,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    378,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    431,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    438,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    439,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    273,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    307,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    336,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    337,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    346,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    362,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    363,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    368,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    369,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    372,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    376,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    377,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    420,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    421,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    422,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    423,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    428,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    429,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    436,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    437,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    442,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    445,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    460,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    461,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    462,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    0,
    0,
    0,
    0,
    216,
    217,
    218,
    219,
    464,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
    217,
    218,
    219,
    0,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    218,
    219,
    234,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    0,
    0,
    234,
};
pub const yycheck: [2022]yytype_int16 = [2022]yytype_int16{
    9,
    165,
    272,
    273,
    4,
    4,
    5,
    5,
    17,
    1,
    1,
    6,
    55,
    160,
    341,
    10,
    5,
    340,
    341,
    5,
    108,
    136,
    138,
    139,
    22,
    23,
    142,
    143,
    132,
    126,
    142,
    135,
    144,
    42,
    43,
    122,
    123,
    124,
    125,
    126,
    127,
    4,
    5,
    130,
    138,
    133,
    134,
    56,
    57,
    143,
    139,
    49,
    50,
    142,
    0,
    47,
    47,
    123,
    124,
    125,
    126,
    127,
    54,
    54,
    130,
    138,
    52,
    109,
    110,
    111,
    112,
    235,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    138,
    142,
    130,
    144,
    99,
    100,
    101,
    102,
    103,
    5,
    105,
    139,
    107,
    426,
    427,
    198,
    199,
    426,
    427,
    138,
    5,
    116,
    117,
    5,
    138,
    120,
    140,
    122,
    123,
    143,
    125,
    126,
    5,
    266,
    138,
    138,
    131,
    138,
    138,
    4,
    5,
    136,
    138,
    5,
    139,
    138,
    402,
    138,
    404,
    138,
    135,
    135,
    138,
    5,
    5,
    136,
    125,
    126,
    127,
    138,
    135,
    130,
    418,
    5,
    138,
    138,
    5,
    138,
    138,
    164,
    138,
    138,
    167,
    138,
    138,
    138,
    137,
    5,
    135,
    435,
    138,
    141,
    138,
    138,
    138,
    138,
    138,
    182,
    183,
    135,
    185,
    186,
    187,
    188,
    189,
    138,
    191,
    192,
    193,
    194,
    195,
    196,
    197,
    198,
    199,
    138,
    184,
    184,
    237,
    138,
    138,
    138,
    190,
    190,
    138,
    138,
    138,
    138,
    138,
    138,
    215,
    216,
    217,
    218,
    219,
    220,
    221,
    222,
    223,
    224,
    225,
    226,
    227,
    228,
    229,
    230,
    231,
    232,
    233,
    234,
    138,
    138,
    143,
    393,
    109,
    110,
    111,
    112,
    138,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    138,
    138,
    130,
    138,
    138,
    263,
    138,
    138,
    138,
    138,
    5,
    424,
    270,
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    139,
    139,
    130,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    5,
    139,
    130,
    142,
    5,
    5,
    109,
    110,
    111,
    112,
    5,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    143,
    142,
    130,
    5,
    139,
    142,
    13,
    333,
    5,
    335,
    5,
    5,
    338,
    339,
    142,
    5,
    342,
    343,
    5,
    139,
    5,
    5,
    5,
    142,
    142,
    351,
    142,
    142,
    139,
    139,
    139,
    144,
    138,
    5,
    13,
    361,
    139,
    139,
    142,
    365,
    366,
    367,
    139,
    143,
    142,
    139,
    139,
    373,
    109,
    110,
    111,
    112,
    378,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    139,
    139,
    130,
    139,
    3,
    4,
    5,
    139,
    139,
    130,
    4,
    8,
    139,
    139,
    142,
    5,
    4,
    4,
    101,
    5,
    135,
    139,
    142,
    22,
    23,
    24,
    25,
    139,
    142,
    142,
    139,
    139,
    139,
    5,
    139,
    139,
    139,
    47,
    431,
    38,
    39,
    54,
    402,
    260,
    179,
    438,
    439,
    @truncate(-@as(c_int, 1)),
    139,
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    447,
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    100,
    @truncate(-@as(c_int, 1)),
    102,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    40,
    41,
    42,
    43,
    44,
    45,
    3,
    4,
    5,
    124,
    @truncate(-@as(c_int, 1)),
    51,
    52,
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    139,
    22,
    23,
    24,
    25,
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    38,
    39,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    100,
    @truncate(-@as(c_int, 1)),
    102,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    3,
    4,
    5,
    @truncate(-@as(c_int, 1)),
    124,
    125,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    22,
    23,
    24,
    25,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    38,
    39,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    53,
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    100,
    @truncate(-@as(c_int, 1)),
    102,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    3,
    4,
    5,
    @truncate(-@as(c_int, 1)),
    124,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    22,
    23,
    24,
    25,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    38,
    39,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    48,
    49,
    50,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    54,
    55,
    56,
    57,
    58,
    @truncate(-@as(c_int, 1)),
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    71,
    72,
    73,
    74,
    @truncate(-@as(c_int, 1)),
    76,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    82,
    83,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    86,
    87,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    92,
    93,
    94,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    97,
    5,
    6,
    100,
    @truncate(-@as(c_int, 1)),
    102,
    10,
    11,
    12,
    @truncate(-@as(c_int, 1)),
    14,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    17,
    18,
    19,
    20,
    21,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    26,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    124,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    128,
    129,
    130,
    @truncate(-@as(c_int, 1)),
    132,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    138,
    46,
    47,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    145,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    59,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    67,
    68,
    69,
    70,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    75,
    @truncate(-@as(c_int, 1)),
    77,
    78,
    79,
    80,
    81,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    84,
    85,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    88,
    89,
    90,
    91,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    95,
    96,
    @truncate(-@as(c_int, 1)),
    98,
    99,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    103,
    104,
    105,
    106,
    107,
    109,
    110,
    111,
    112,
    @truncate(-@as(c_int, 1)),
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    135,
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    142,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    109,
    110,
    111,
    112,
    139,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
    110,
    111,
    112,
    @truncate(-@as(c_int, 1)),
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    111,
    112,
    130,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    @truncate(-@as(c_int, 1)),
    @truncate(-@as(c_int, 1)),
    130,
};
pub const yystos: [465]yytype_uint8 = [465]yytype_uint8{
    0,
    136,
    147,
    148,
    5,
    6,
    10,
    11,
    12,
    14,
    17,
    18,
    19,
    20,
    21,
    26,
    46,
    47,
    59,
    67,
    68,
    69,
    70,
    75,
    77,
    78,
    79,
    80,
    81,
    84,
    85,
    88,
    89,
    90,
    91,
    95,
    96,
    98,
    99,
    103,
    104,
    105,
    106,
    107,
    135,
    149,
    150,
    151,
    154,
    155,
    164,
    170,
    0,
    138,
    140,
    143,
    138,
    138,
    138,
    5,
    153,
    3,
    4,
    5,
    22,
    23,
    24,
    25,
    38,
    39,
    48,
    49,
    50,
    54,
    55,
    56,
    57,
    58,
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    71,
    72,
    73,
    74,
    76,
    82,
    83,
    86,
    87,
    92,
    93,
    94,
    97,
    100,
    102,
    124,
    128,
    129,
    130,
    132,
    138,
    145,
    163,
    164,
    165,
    169,
    170,
    5,
    5,
    5,
    165,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    5,
    159,
    160,
    138,
    5,
    5,
    5,
    165,
    165,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    40,
    41,
    42,
    43,
    44,
    45,
    51,
    52,
    173,
    137,
    149,
    141,
    138,
    135,
    171,
    108,
    133,
    134,
    158,
    165,
    172,
    151,
    172,
    165,
    165,
    5,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    138,
    165,
    165,
    165,
    165,
    165,
    5,
    52,
    165,
    5,
    165,
    132,
    109,
    110,
    111,
    112,
    114,
    115,
    116,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
    124,
    125,
    126,
    127,
    130,
    135,
    138,
    143,
    165,
    5,
    139,
    165,
    139,
    139,
    165,
    139,
    165,
    165,
    139,
    125,
    165,
    168,
    168,
    5,
    5,
    5,
    5,
    165,
    5,
    143,
    142,
    165,
    5,
    163,
    171,
    165,
    173,
    53,
    165,
    139,
    142,
    144,
    139,
    139,
    13,
    5,
    158,
    5,
    5,
    165,
    165,
    4,
    5,
    170,
    165,
    165,
    165,
    165,
    165,
    170,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    168,
    168,
    5,
    5,
    139,
    5,
    5,
    4,
    5,
    166,
    139,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    173,
    5,
    157,
    161,
    172,
    142,
    139,
    142,
    139,
    139,
    142,
    142,
    142,
    142,
    142,
    142,
    139,
    139,
    139,
    139,
    144,
    159,
    142,
    142,
    171,
    138,
    165,
    148,
    148,
    5,
    13,
    139,
    139,
    142,
    139,
    139,
    139,
    142,
    142,
    142,
    139,
    139,
    142,
    139,
    139,
    142,
    142,
    142,
    139,
    139,
    142,
    139,
    139,
    139,
    139,
    139,
    139,
    139,
    142,
    144,
    165,
    165,
    165,
    165,
    5,
    135,
    156,
    169,
    156,
    165,
    165,
    4,
    165,
    139,
    8,
    162,
    139,
    5,
    165,
    165,
    165,
    165,
    4,
    5,
    165,
    4,
    4,
    165,
    101,
    167,
    152,
    5,
    139,
    139,
    139,
    139,
    135,
    173,
    142,
    142,
    139,
    139,
    139,
    142,
    148,
    150,
    148,
    139,
    139,
    139,
    142,
    142,
    142,
    139,
    139,
    139,
    139,
    139,
    4,
    138,
    148,
    173,
    156,
    156,
    165,
    148,
    165,
    165,
    5,
    165,
    139,
    139,
    139,
    139,
    139,
    139,
    139,
};
pub const yyr1: [188]yytype_uint8 = [188]yytype_uint8{
    0,
    146,
    147,
    148,
    149,
    149,
    150,
    150,
    151,
    151,
    151,
    152,
    151,
    151,
    151,
    153,
    153,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    154,
    155,
    155,
    156,
    156,
    156,
    156,
    156,
    157,
    157,
    158,
    158,
    159,
    159,
    160,
    160,
    161,
    161,
    162,
    162,
    162,
    163,
    163,
    164,
    164,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    165,
    166,
    166,
    167,
    167,
    167,
    168,
    168,
    169,
    169,
    169,
    169,
    170,
    170,
    170,
    171,
    171,
    172,
    172,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
    173,
};
pub const yyr2: [188]yytype_int8 = [188]yytype_int8{
    0,
    2,
    1,
    3,
    1,
    2,
    6,
    5,
    1,
    7,
    8,
    0,
    7,
    3,
    2,
    0,
    1,
    3,
    5,
    4,
    8,
    2,
    2,
    2,
    5,
    2,
    6,
    3,
    3,
    6,
    6,
    3,
    3,
    4,
    2,
    2,
    6,
    6,
    4,
    4,
    3,
    8,
    8,
    4,
    4,
    4,
    4,
    6,
    6,
    3,
    3,
    2,
    2,
    2,
    2,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    3,
    1,
    2,
    1,
    0,
    1,
    0,
    1,
    1,
    3,
    1,
    3,
    1,
    3,
    0,
    2,
    2,
    1,
    2,
    1,
    4,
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
    3,
    3,
    3,
    3,
    3,
    3,
    2,
    2,
    2,
    2,
    1,
    5,
    4,
    6,
    4,
    8,
    3,
    6,
    8,
    8,
    6,
    6,
    6,
    4,
    4,
    4,
    4,
    4,
    3,
    4,
    4,
    4,
    4,
    6,
    6,
    4,
    4,
    4,
    4,
    4,
    2,
    2,
    2,
    3,
    3,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    0,
    4,
    2,
    1,
    1,
    1,
    1,
    1,
    1,
    2,
    1,
    3,
    0,
    3,
    1,
    3,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
};
pub const YYENOMEM: c_int = -2;
const enum_unnamed_3 = c_int;
pub fn yy_symbol_value_print(arg_yyo:
[*c]FILE, arg_yykind: yysymbol_kind_t,
yyvaluep: [*c]const Lexptr) callconv(.c)
void {
    @import("std").debug.assert(arg_yykind >= 0);
    @import("std").debug.assert(arg_yykind <= 173);
    var yyo = arg_yyo;
    _ = &yyo;
    var yykind = arg_yykind;
    _ = &yykind;
    _ = &yyvaluep;
    var yyoutput: [*c]FILE = yyo;
    _ = &yyoutput;
    _ = &yyoutput;
    if (!(yyvaluep != null)) return;
    _ = &yykind;
}
pub fn yy_symbol_print(arg_yyo: [*c]FILE,
arg_yykind: yysymbol_kind_t, yyvaluep:
[*c]const Lexptr) callconv(.c) void
{
    @import("std").debug.assert(arg_yykind >= 0);
    @import("std").debug.assert(arg_yykind <= 173);
    var yyo = arg_yyo;
    _ = &yyo;
    var yykind = arg_yykind;
    _ = &yykind;
    _ = &yyvaluep;
    _ = fprintf(yyo, "%s %s (", if
    (yykind < @as(c_int, 146)) @as([*c]u8,
    @constCast("token")) else @as([*c]u8,
    @constCast("nterm")), yysymbol_name(yykind));
    yy_symbol_value_print(yyo, yykind, yyvaluep);
    _ = fprintf(yyo, ")");
}
pub fn yy_stack_print(arg_yybottom: [*c]yy_state_t, arg_yytop: [*c]yy_state_t) callconv(.c) void {
    var yybottom = arg_yybottom;
    _ = &yybottom;
    var yytop = arg_yytop;
    _ = &yytop;
    _ = fprintf(__acrt_iob_func(2), "Stack now");
    while (yybottom <= yytop) : (yybottom += 1) {
        var yybot: c_int = yybottom.*;
        _ = &yybot;
        _ = fprintf(__acrt_iob_func(2), " %d", yybot);
    }
    _ = fprintf(__acrt_iob_func(2), "\n");
}
pub fn yy_reduce_print(arg_yyssp:
[*c]yy_state_t, arg_yyvsp: [*c]Lexptr,
arg_yyrule: c_int) callconv(.c) void
{
    @import("std").debug.assert(arg_yyrule >= 1);
    @import("std").debug.assert(arg_yyrule <= 187);
    var yyssp = arg_yyssp;
    _ = &yyssp;
    var yyvsp = arg_yyvsp;
    _ = &yyvsp;
    var yyrule = arg_yyrule;
    _ = &yyrule;
    var yylno: c_int = yyrline[@bitCast(@as(isize, @intCast(yyrule)))];
    _ = &yylno;
    var yynrhs: c_int = yyr2[@bitCast(@as(isize, @intCast(yyrule)))];
    _ = &yynrhs;
    var yyi: c_int = undefined;
    _ = &yyi;
    _ = fprintf(__acrt_iob_func(2),
    "Reducing stack by rule %d (line %d):\n",
    yyrule - @as(c_int, 1), yylno);
    {
        yyi = 0;
        while (yyi < yynrhs) : (yyi += 1) {
            _ = fprintf(__acrt_iob_func(2), "   $%d = ", yyi + @as(c_int, 1));
            yy_symbol_print(__acrt_iob_func(2),
        @as(yysymbol_kind_t, yystos[@bitCast(@as(isize,
        @intCast(@as(c_int, yyssp[@bitCast(@as(isize,
        @intCast((yyi + @as(c_int, 1)) -
        yynrhs)))]))))]), &yyvsp[@bitCast(@as(isize,
        @intCast((yyi + @as(c_int, 1)) -
        yynrhs)))]);
            _ = fprintf(__acrt_iob_func(2), "\n");
        }
    }
}
pub export var xxdebug: c_int = 0;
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
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__acrt_iob_func(2), "%s ", yymsg);
            yy_symbol_print(__acrt_iob_func(2), yykind, yyvaluep);
            _ = fprintf(__acrt_iob_func(2), "\n");
        }
        if (!false) break;
    }
    _ = &yykind;
}
pub export var xxchar: c_int = 0;
pub export var xxlval: Lexptr = null;
pub export var xxnerrs: c_int = 0;
pub export fn xxparse() c_int {
var __zibra_v27992_yystate: yy_state_fast_t = undefined;
var __zibra_v27999_yyerrstatus: c_int = undefined;
var __zibra_v28006_yystacksize: c_longlong = undefined;
var __zibra_v28015_yyssa: [200]yy_state_t = undefined;
var __zibra_v28023_yyss: [*c]yy_state_t = undefined;
var __zibra_v28034_yyssp: [*c]yy_state_t = undefined;
var __zibra_v28043_yyvsa: [200]Lexptr = undefined;
var __zibra_v28051_yyvs: [*c]Lexptr = undefined;
var __zibra_v28062_yyvsp: [*c]Lexptr = undefined;
var __zibra_v28069_yyn: c_int = undefined;
var __zibra_v28076_yyresult: c_int = undefined;
var __zibra_v28083_yytoken: yysymbol_kind_t = undefined;
var __zibra_v28090_yyval: Lexptr = undefined;
var __zibra_v28097_yylen: c_int = undefined;
var __zibra_v35694_yylhs: c_int = undefined;
var __zibra_v35713_yyi: c_int = undefined;
var __zibra_v28227_yysize: c_longlong = undefined;
var __zibra_v28272_yyss1: [*c]yy_state_t = undefined;
var __zibra_v28280_yyptr: [*c]union_yyalloc = undefined;
var __zibra_v28446_yynewbytes: c_longlong = undefined;
var __zibra_v28344_yynewbytes: c_longlong = undefined;
var __zibra_pc: usize = 580;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v28076_yyresult;
},
2 => {
efree(@ptrCast(@alignCast(__zibra_v28023_yyss)));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc =
if (__zibra_v28023_yyss != @as([*c]yy_state_t,
@ptrCast(@alignCast(&__zibra_v28015_yyssa))))
2 else 1; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (__zibra_v28034_yyssp != __zibra_v28023_yyss) 7 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v28034_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_v28062_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
yydestruct("Cleanup: popping", @as(yysymbol_kind_t,
yystos[@bitCast(@as(isize, @intCast(@as(c_int,
__zibra_v28034_yyssp.*))))]), __zibra_v28062_yyvsp);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (true) 11 else 4; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (!false) 4 else 8; continue :__zibra_machine;
},
10 => {
yy_stack_print(__zibra_v28023_yyss, __zibra_v28034_yyssp);
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (xxdebug != 0) 10 else 9; continue :__zibra_machine;
},
12 => {
__zibra_v28034_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v28097_yylen))));
__zibra_pc = 8; continue :__zibra_machine;
},
13 => {
__zibra_v28062_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v28097_yylen))));
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
yydestruct("Cleanup: discarding lookahead", __zibra_v28083_yytoken, &xxlval);
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v28083_yytoken =
if ((@as(c_int, 0) <= xxchar) and
(xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t,
yytranslate[@bitCast(@as(isize, @intCast(xxchar)))])
else YYSYMBOL_YYUNDEF;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (xxchar != -@as(c_int, 2)) 15 else 13; continue :__zibra_machine;
},
17 => {
__zibra_pc = 16; continue :__zibra_machine;

},
18 => {
__zibra_v28076_yyresult = 2;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
xxerror("memory exhausted");
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = 16; continue :__zibra_machine;

},
21 => {
__zibra_v28076_yyresult = 1;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_pc = 16; continue :__zibra_machine;

},
23 => {
__zibra_v28076_yyresult = 0;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_pc = 546; continue :__zibra_machine;

},
25 => {
__zibra_v27992_yystate = __zibra_v28069_yyn;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (true) 31 else 25; continue :__zibra_machine;
},
27 => {
__zibra_pc = if (!false) 25 else 26; continue :__zibra_machine;
},
28 => {
_ = fprintf(__acrt_iob_func(2), "\n");
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
yy_symbol_print(__acrt_iob_func(2),
@as(yysymbol_kind_t, yystos[@bitCast(@as(isize,
@intCast(__zibra_v28069_yyn)))]),
__zibra_v28062_yyvsp);
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
_ = fprintf(__acrt_iob_func(2), "%s ", @as([*c]u8, @constCast("Shifting")));
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_pc = if (xxdebug != 0) 30 else 27; continue :__zibra_machine;
},
32 => {
(blk: {
        const ref = &__zibra_v28062_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = xxlval;
__zibra_pc = 26; continue :__zibra_machine;
},
33 => {
__zibra_pc = if (true) 49 else 32; continue :__zibra_machine;
},
34 => {
__zibra_pc = if (true) 37 else 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (!false) 33 else 34; continue :__zibra_machine;
},
36 => {
yy_stack_print(__zibra_v28023_yyss, __zibra_v28034_yyssp);
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc = if (xxdebug != 0) 36 else 35; continue :__zibra_machine;
},
38 => {
__zibra_v27992_yystate = __zibra_v28034_yyssp.*;
__zibra_pc = 34; continue :__zibra_machine;
},
39 => {
__zibra_v28034_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v28062_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
yydestruct("Error: popping", @as(yysymbol_kind_t,
yystos[@bitCast(@as(isize, @intCast(__zibra_v27992_yystate)))]),
__zibra_v28062_yyvsp);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_pc = 21; continue :__zibra_machine;

},
43 => {
__zibra_pc = if (__zibra_v28034_yyssp == __zibra_v28023_yyss) 42 else 41; continue :__zibra_machine;
},
44 => {
__zibra_pc = if (@as(c_int, 0) < __zibra_v28069_yyn) 32 else 43; continue :__zibra_machine;
},
45 => {
__zibra_v28069_yyn = yytable[@bitCast(@as(isize, @intCast(__zibra_v28069_yyn)))];
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc =
if (((@as(c_int, 0) <= __zibra_v28069_yyn)
and (__zibra_v28069_yyn <= @as(c_int,
2021))) and (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v28069_yyn)))])
== YYSYMBOL_YYerror)) 45 else 43;
continue :__zibra_machine;
},
47 => {
__zibra_v28069_yyn += YYSYMBOL_YYerror;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_pc = if (!(__zibra_v28069_yyn == -@as(c_int, 328))) 47 else 43; continue :__zibra_machine;
},
49 => {
__zibra_v28069_yyn = yypact[@bitCast(@as(isize, @intCast(__zibra_v27992_yystate)))];
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_v27999_yyerrstatus = 3;
__zibra_pc = 33; continue :__zibra_machine;
},
51 => {
__zibra_pc = 50; continue :__zibra_machine;

},
52 => {
__zibra_v27992_yystate = __zibra_v28034_yyssp.*;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_pc = if (true) 56 else 52; continue :__zibra_machine;
},
54 => {
__zibra_pc = if (!false) 52 else 53; continue :__zibra_machine;
},
55 => {
yy_stack_print(__zibra_v28023_yyss, __zibra_v28034_yyssp);
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_pc = if (xxdebug != 0) 55 else 54; continue :__zibra_machine;
},
57 => {
__zibra_v28097_yylen = 0;
__zibra_pc = 53; continue :__zibra_machine;
},
58 => {
__zibra_v28034_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v28097_yylen))));
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v28062_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v28097_yylen))));
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
xxnerrs += 1;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_pc = 62; continue :__zibra_machine;

},
62 => {
__zibra_pc = if (false) 61 else 60; continue :__zibra_machine;
},
63 => {
__zibra_pc = 50; continue :__zibra_machine;

},
64 => {
__zibra_pc = 21; continue :__zibra_machine;

},
65 => {
__zibra_pc = if (xxchar == @as(c_int, 0)) 64 else 63; continue :__zibra_machine;
},
66 => {
xxchar = -@as(c_int, 2);
__zibra_pc = 63; continue :__zibra_machine;
},
67 => {
yydestruct("Error: discarding", __zibra_v28083_yytoken, &xxlval);
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc = if (xxchar <= @as(c_int, 0)) 65 else 67; continue :__zibra_machine;
},
69 => {
__zibra_pc = if (__zibra_v27999_yyerrstatus == @as(c_int, 3)) 68 else 63; continue :__zibra_machine;
},
70 => {
xxerror("syntax error");
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
xxnerrs += 1;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_pc = if (!(__zibra_v27999_yyerrstatus != 0)) 71 else 69; continue :__zibra_machine;
},
73 => {
__zibra_v28083_yytoken =
if (xxchar == -@as(c_int, 2)) YYSYMBOL_YYEMPTY
else if ((@as(c_int, 0) <= xxchar)
and (xxchar <= @as(c_int, 379)))
@as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize,
@intCast(xxchar)))]) else YYSYMBOL_YYUNDEF;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_pc = 546; continue :__zibra_machine;

},
75 => {
__zibra_v27992_yystate =
if (((@as(c_int, 0) <= __zibra_v35713_yyi)
and (__zibra_v35713_yyi <= @as(c_int,
2021))) and (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v35713_yyi)))])
== @as(c_int, __zibra_v28034_yyssp.*)))
@as(c_int, yytable[@bitCast(@as(isize,
@intCast(__zibra_v35713_yyi)))])
else @as(c_int, yydefgoto[@bitCast(@as(isize,
@intCast(__zibra_v35694_yylhs)))]);
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
_ = &__zibra_v35713_yyi;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v35713_yyi =
@as(c_int, yypgoto[@bitCast(@as(isize,
@intCast(__zibra_v35694_yylhs)))])
+ @as(c_int, __zibra_v28034_yyssp.*);
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = &__zibra_v35694_yylhs;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v35694_yylhs =
@as(c_int, yyr1[@bitCast(@as(isize,
@intCast(__zibra_v28069_yyn)))])
- @as(c_int, 146);
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
(blk: {
        const ref = &__zibra_v28062_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = __zibra_v28090_yyval;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v28097_yylen = 0;
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_v28034_yyssp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v28097_yylen))));
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v28062_yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(__zibra_v28097_yylen))));
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_pc = if (true) 89 else 83; continue :__zibra_machine;
},
85 => {
__zibra_pc = if (!false) 83 else 84; continue :__zibra_machine;
},
86 => {
_ = fprintf(__acrt_iob_func(2), "\n");
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
yy_symbol_print(__acrt_iob_func(2),
@as(yysymbol_kind_t, yyr1[@bitCast(@as(isize,
@intCast(__zibra_v28069_yyn)))]),
&__zibra_v28090_yyval);
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
_ = fprintf(__acrt_iob_func(2), "%s ", @as([*c]u8, @constCast("-> $$ =")));
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
__zibra_pc = if (xxdebug != 0) 88 else 85; continue :__zibra_machine;
},
90 => {
return 1;
},
91 => {
p_tree = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 90; continue :__zibra_machine;
},
92 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
93 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
94 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.c =
__zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
95 => {
__zibra_pc =
if ((__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.typ
== @as(c_int, 282)) or (__zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
1))))].*.typ == @as(c_int, 281)))
94 else 84; continue :__zibra_machine;
},
96 => {
n_blocks += 1;
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
__zibra_v28090_yyval =
new_lex(';', __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))], __zibra_v28062_yyvsp
[@as(c_int, 0)]);
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
99 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lnr = p_lnr;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= new_lex(0, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))], __zibra_v28062_yyvsp
[@as(c_int, 0)]);
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
__zibra_pc = 84; continue :__zibra_machine;
},
103 => {
n_blocks += 1;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 104; continue :__zibra_machine;
},
106 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
107 => {
__zibra_v28090_yyval =
new_lex(';', mk_for(__zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
4))))], __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))], __zibra_v28062_yyvsp
[@as(c_int, 0)], break_nm), break_out);
__zibra_pc = 84; continue :__zibra_machine;
},
108 => {
set_break();
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
a_cnt += 1;
__zibra_pc = 108; continue :__zibra_machine;
},
110 => {
v_cnt += 1;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
n_blocks += 1;
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
__zibra_v28090_yyval =
new_lex(';', mk_foreach(__zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
6))))], __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
2))))], __zibra_v28062_yyvsp[@as(c_int,
0)], break_nm), break_out);
__zibra_pc = 84; continue :__zibra_machine;
},
113 => {
set_break();
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
v_cnt += 1;
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
n_blocks += 1;
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
check_global(__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
__zibra_pc = 84; continue :__zibra_machine;
},
117 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))];
__zibra_pc = 84; continue :__zibra_machine;
},
118 => {
n_blocks += 1;
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
add_fct(__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))]);
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 6))))].*.rgt
= new_lex(';', __zibra_v28062_yyvsp
[@as(c_int, 0)], new_lex(302, null,
null));
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 6))))].*.rgt
= add_return(__zibra_v28062_yyvsp[@as(c_int,
0)]);
__zibra_pc = 119; continue :__zibra_machine;
},
122 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 6))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 119; continue :__zibra_machine;
},
123 => {
__zibra_pc =
if (__zibra_v28062_yyvsp[@as(c_int,
0)].*.typ != @as(c_int, 265)) 121
else 122; continue :__zibra_machine;
},
124 => {
__zibra_pc =
if ((!(__zibra_v28062_yyvsp[@as(c_int,
0)].*.rgt != null) or !(__zibra_v28062_yyvsp
[@as(c_int, 0)].*.rgt.*.typ != 0))
and (__zibra_v28062_yyvsp[@as(c_int,
0)].*.typ != @as(c_int, 302))) 120
else 123; continue :__zibra_machine;
},
125 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 6))))].*.lft
= new_lex(0, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
3))))]);
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
in_fct_def = null;
__zibra_pc = 125; continue :__zibra_machine;
},
127 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
128 => {
mk_lab(__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))], __zibra_v28062_yyvsp
[@as(c_int, 0)]);
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
v_cnt += 1;
__zibra_pc = 128; continue :__zibra_machine;
},
130 => {
__zibra_v28090_yyval = null;
__zibra_pc = 84; continue :__zibra_machine;
},
131 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
132 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
133 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 132; continue :__zibra_machine;
},
134 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 133; continue :__zibra_machine;
},
135 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
136 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))];
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
139 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
__zibra_pc = 84; continue :__zibra_machine;
},
141 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 140; continue :__zibra_machine;
},
142 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.lft
= new_lex(0, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
3))))]);
__zibra_pc = 141; continue :__zibra_machine;
},
143 => {
handle_global(__zibra_v28062_yyvsp[@as(c_int, 0)]);
__zibra_pc = 84; continue :__zibra_machine;
},
144 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
146 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 145; continue :__zibra_machine;
},
147 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
148 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 147; continue :__zibra_machine;
},
149 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
__zibra_pc = 84; continue :__zibra_machine;
},
150 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 150; continue :__zibra_machine;
},
152 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
153 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
155 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
158 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
159 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
160 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 159; continue :__zibra_machine;
},
161 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 160; continue :__zibra_machine;
},
162 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
163 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 162; continue :__zibra_machine;
},
164 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
166 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
167 => {
__zibra_v28090_yyval =
new_lex(282, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
1))))]);
__zibra_pc = 84; continue :__zibra_machine;
},
168 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
169 => {
__zibra_v28062_yyvsp[@as(c_int, 0)].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 168; continue :__zibra_machine;
},
170 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
171 => {
__zibra_v28062_yyvsp[@as(c_int, 0)].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 170; continue :__zibra_machine;
},
172 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
173 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 172; continue :__zibra_machine;
},
174 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 173; continue :__zibra_machine;
},
175 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
176 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 175; continue :__zibra_machine;
},
177 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
179 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 178; continue :__zibra_machine;
},
180 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = null;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
182 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = null;
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
185 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = null;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
__zibra_pc = 84; continue :__zibra_machine;
},
188 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.rgt
= new_lex(0, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
1))))]);
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))];
__zibra_pc = 188; continue :__zibra_machine;
},
190 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
__zibra_pc = 84; continue :__zibra_machine;
},
191 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.rgt
= new_lex(0, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
1))))]);
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))];
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
194 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
196 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
198 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
200 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
202 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
205 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 204; continue :__zibra_machine;
},
206 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
208 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
211 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 211; continue :__zibra_machine;
},
213 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
214 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
216 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
218 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
220 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
222 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
225 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = null;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
__zibra_v28090_yyval = null;
__zibra_pc = 84; continue :__zibra_machine;
},
228 => {
__zibra_v28090_yyval = null;
__zibra_pc = 84; continue :__zibra_machine;
},
229 => {
__zibra_v28090_yyval.*.rgt = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
230 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
__zibra_v28090_yyval.*.rgt = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
232 => {
__zibra_v28090_yyval.*.lft = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 231; continue :__zibra_machine;
},
233 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
v_cnt += 1;
__zibra_pc = 84; continue :__zibra_machine;
},
235 => {
__zibra_v28090_yyval.*.rgt = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
__zibra_v28090_yyval.*.lft = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 236; continue :__zibra_machine;
},
238 => {
__zibra_v28090_yyval = null;
__zibra_pc = 84; continue :__zibra_machine;
},
239 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
240 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
242 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
__zibra_v28090_yyval =
new_lex(270, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))], __zibra_v28062_yyvsp
[@as(c_int, 0)]);
__zibra_pc = 84; continue :__zibra_machine;
},
244 => {
v_cnt += 1;
__zibra_pc = 84; continue :__zibra_machine;
},
245 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
a_cnt += 1;
__zibra_pc = 84; continue :__zibra_machine;
},
247 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 247; continue :__zibra_machine;
},
249 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 248; continue :__zibra_machine;
},
250 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
251 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
252 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 251; continue :__zibra_machine;
},
253 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 252; continue :__zibra_machine;
},
254 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
255 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 254; continue :__zibra_machine;
},
256 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 255; continue :__zibra_machine;
},
257 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
258 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 257; continue :__zibra_machine;
},
259 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 258; continue :__zibra_machine;
},
260 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
261 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 260; continue :__zibra_machine;
},
262 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
264 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 263; continue :__zibra_machine;
},
265 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 264; continue :__zibra_machine;
},
266 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
267 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 266; continue :__zibra_machine;
},
268 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 267; continue :__zibra_machine;
},
269 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
270 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 269; continue :__zibra_machine;
},
271 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 270; continue :__zibra_machine;
},
272 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
273 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 272; continue :__zibra_machine;
},
274 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 273; continue :__zibra_machine;
},
275 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
276 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 275; continue :__zibra_machine;
},
277 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 276; continue :__zibra_machine;
},
278 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
279 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 278; continue :__zibra_machine;
},
280 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 279; continue :__zibra_machine;
},
281 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
282 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 281; continue :__zibra_machine;
},
283 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 282; continue :__zibra_machine;
},
284 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
285 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 284; continue :__zibra_machine;
},
286 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 285; continue :__zibra_machine;
},
287 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
288 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 287; continue :__zibra_machine;
},
289 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 288; continue :__zibra_machine;
},
290 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
291 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 290; continue :__zibra_machine;
},
292 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 291; continue :__zibra_machine;
},
293 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
294 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 293; continue :__zibra_machine;
},
295 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 294; continue :__zibra_machine;
},
296 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
297 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 296; continue :__zibra_machine;
},
298 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 297; continue :__zibra_machine;
},
299 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
300 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ = 367;
__zibra_pc = 299; continue :__zibra_machine;
},
301 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 300; continue :__zibra_machine;
},
302 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 301; continue :__zibra_machine;
},
303 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
304 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 303; continue :__zibra_machine;
},
305 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 304; continue :__zibra_machine;
},
306 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
307 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 306; continue :__zibra_machine;
},
308 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 307; continue :__zibra_machine;
},
309 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
310 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 309; continue :__zibra_machine;
},
311 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
312 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 311; continue :__zibra_machine;
},
313 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ = 377;
__zibra_pc = 312; continue :__zibra_machine;
},
314 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
315 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 314; continue :__zibra_machine;
},
316 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
317 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 316; continue :__zibra_machine;
},
318 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
319 => {
fixstr(__zibra_v28062_yyvsp[@as(c_int, 0)]);
__zibra_pc = 318; continue :__zibra_machine;
},
320 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
__zibra_pc = 84; continue :__zibra_machine;
},
321 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 320; continue :__zibra_machine;
},
322 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 4))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 321; continue :__zibra_machine;
},
323 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
324 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 323; continue :__zibra_machine;
},
325 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
326 => {
__zibra_v28090_yyval.*.rgt = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 325; continue :__zibra_machine;
},
327 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 326; continue :__zibra_machine;
},
328 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
329 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 328; continue :__zibra_machine;
},
330 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
__zibra_pc = 84; continue :__zibra_machine;
},
331 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.rgt
= new_lex(0, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
1))))]);
__zibra_pc = 330; continue :__zibra_machine;
},
332 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))];
__zibra_pc = 331; continue :__zibra_machine;
},
333 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
334 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.lft
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 333; continue :__zibra_machine;
},
335 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 334; continue :__zibra_machine;
},
336 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
337 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.s =
@as([*c]u8, @constCast(","));
__zibra_pc = 336; continue :__zibra_machine;
},
338 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 337; continue :__zibra_machine;
},
339 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 338; continue :__zibra_machine;
},
340 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
__zibra_pc = 84; continue :__zibra_machine;
},
341 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.s =
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.s;
__zibra_pc = 340; continue :__zibra_machine;
},
342 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 341; continue :__zibra_machine;
},
343 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))];
__zibra_pc = 342; continue :__zibra_machine;
},
344 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
__zibra_pc = 84; continue :__zibra_machine;
},
345 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 344; continue :__zibra_machine;
},
346 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 7))))].*.lft
= new_lex(0, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
3))))]);
__zibra_pc = 345; continue :__zibra_machine;
},
347 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
348 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.s =
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.s;
__zibra_pc = 347; continue :__zibra_machine;
},
349 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = null;
__zibra_pc = 348; continue :__zibra_machine;
},
350 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 349; continue :__zibra_machine;
},
351 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
352 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 351; continue :__zibra_machine;
},
353 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 352; continue :__zibra_machine;
},
354 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
355 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.s =
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.s;
__zibra_pc = 354; continue :__zibra_machine;
},
356 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = null;
__zibra_pc = 355; continue :__zibra_machine;
},
357 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 356; continue :__zibra_machine;
},
358 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
359 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 358; continue :__zibra_machine;
},
360 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
361 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 360; continue :__zibra_machine;
},
362 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
363 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 362; continue :__zibra_machine;
},
364 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
365 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 364; continue :__zibra_machine;
},
366 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
367 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 366; continue :__zibra_machine;
},
368 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
369 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
370 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 369; continue :__zibra_machine;
},
371 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
372 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 371; continue :__zibra_machine;
},
373 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
374 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 373; continue :__zibra_machine;
},
375 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
376 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 375; continue :__zibra_machine;
},
377 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
378 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 377; continue :__zibra_machine;
},
379 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 378; continue :__zibra_machine;
},
380 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
__zibra_pc = 84; continue :__zibra_machine;
},
381 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 380; continue :__zibra_machine;
},
382 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 5))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))];
__zibra_pc = 381; continue :__zibra_machine;
},
383 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
384 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 383; continue :__zibra_machine;
},
385 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = null;
__zibra_pc = 384; continue :__zibra_machine;
},
386 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
387 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 386; continue :__zibra_machine;
},
388 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
389 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 388; continue :__zibra_machine;
},
390 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
__zibra_pc = 84; continue :__zibra_machine;
},
391 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 390; continue :__zibra_machine;
},
392 => {
__zibra_v28090_yyval =
new_lex(282, __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 3))))], __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
1))))]);
__zibra_pc = 84; continue :__zibra_machine;
},
393 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
394 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 393; continue :__zibra_machine;
},
395 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
396 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 395; continue :__zibra_machine;
},
397 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
398 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 397; continue :__zibra_machine;
},
399 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
400 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.core
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 399; continue :__zibra_machine;
},
401 => {
v_cnt += 1;
__zibra_pc = 84; continue :__zibra_machine;
},
402 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 401; continue :__zibra_machine;
},
403 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 402; continue :__zibra_machine;
},
404 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))];
__zibra_pc = 403; continue :__zibra_machine;
},
405 => {
__zibra_v28090_yyval = null;
__zibra_pc = 84; continue :__zibra_machine;
},
406 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
407 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
408 => {
__zibra_v28090_yyval.*.s = @as([*c]u8, @constCast("*"));
__zibra_pc = 84; continue :__zibra_machine;
},
409 => {
__zibra_v28090_yyval = new_lex(260, null, null);
__zibra_pc = 408; continue :__zibra_machine;
},
410 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 84; continue :__zibra_machine;
},
411 => {
__zibra_v28090_yyval =
new_lex('.', __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))], __zibra_v28062_yyvsp
[@as(c_int, 0)].*.rgt);
__zibra_pc = 84; continue :__zibra_machine;
},
412 => {
__zibra_v28090_yyval =
new_lex('.', __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))], __zibra_v28062_yyvsp
[@as(c_int, 0)]);
__zibra_pc = 84; continue :__zibra_machine;
},
413 => {
__zibra_pc =
if (__zibra_v28062_yyvsp[@as(c_int,
0)].*.lft == @as([*c]Lextok, @ptrFromInt(@as(usize,
@intCast(@as(c_int, 0)))))) 411 else
412; continue :__zibra_machine;
},
414 => {
__zibra_pc =
if (__zibra_v28062_yyvsp[@as(c_int,
0)] == @as(Lexptr, @ptrFromInt(@as(usize,
@intCast(@as(c_int, 0)))))) 410 else
413; continue :__zibra_machine;
},
415 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
416 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
417 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 416; continue :__zibra_machine;
},
418 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
__zibra_pc = 417; continue :__zibra_machine;
},
419 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
420 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= new_lex('.', __zibra_v28062_yyvsp
[@bitCast(@as(isize, @intCast(-@as(c_int,
1))))], __zibra_v28062_yyvsp[@as(c_int,
0)]);
__zibra_pc = 419; continue :__zibra_machine;
},
421 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
__zibra_pc = 420; continue :__zibra_machine;
},
422 => {
__zibra_pc =
if (__zibra_v28062_yyvsp[@as(c_int,
0)] == @as(Lexptr, @ptrFromInt(@as(usize,
@intCast(@as(c_int, 0)))))) 418 else
421; continue :__zibra_machine;
},
423 => {
__zibra_v28090_yyval = null;
__zibra_pc = 84; continue :__zibra_machine;
},
424 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
425 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 424; continue :__zibra_machine;
},
426 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
__zibra_pc = 425; continue :__zibra_machine;
},
427 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 84; continue :__zibra_machine;
},
428 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.rgt
= __zibra_v28062_yyvsp[@as(c_int,
0)];
__zibra_pc = 427; continue :__zibra_machine;
},
429 => {
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 2))))].*.lft
= __zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(-@as(c_int, 1))))];
__zibra_pc = 428; continue :__zibra_machine;
},
430 => {
__zibra_pc =
if (__zibra_v28062_yyvsp[@as(c_int,
0)] == @as(Lexptr, @ptrFromInt(@as(usize,
@intCast(@as(c_int, 0)))))) 426 else
429; continue :__zibra_machine;
},
431 => {
__zibra_v28090_yyval.*.rgt = __zibra_v28062_yyvsp[@as(c_int, 0)];
__zibra_pc = 84; continue :__zibra_machine;
},
432 => {
__zibra_v28090_yyval.*.lft = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
__zibra_pc = 431; continue :__zibra_machine;
},
433 => {
__zibra_v28090_yyval = __zibra_v28062_yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
__zibra_pc = 432; continue :__zibra_machine;
},
434 => {
__zibra_pc = switch (__zibra_v28069_yyn) {
@as(c_int, 2) => 91,
@as(c_int, 3) => 92,
@as(c_int, 4) => 93,
@as(c_int, 5) => 97,
@as(c_int, 6) => 101,
@as(c_int, 7) => 105,
@as(c_int, 8) => 106,
@as(c_int, 9) => 111,
@as(c_int, 10) => 115,
@as(c_int, 11) => 116,
@as(c_int, 12) => 126,
@as(c_int, 13) => 129,
@as(c_int, 15) => 130,
@as(c_int, 16) => 131,
@as(c_int, 17) => 134,
@as(c_int, 18) => 137,
@as(c_int, 19) => 139,
@as(c_int, 20) => 142,
@as(c_int, 21) => 144,
@as(c_int, 22) => 146,
@as(c_int, 23) => 148,
@as(c_int, 24) => 151,
@as(c_int, 25) => 153,
@as(c_int, 26) => 156,
@as(c_int, 27) => 157,
@as(c_int, 28) => 158,
@as(c_int, 29) => 161,
@as(c_int, 30) => 164,
@as(c_int, 31) => 165,
@as(c_int, 32) => 166,
@as(c_int, 33) => 167,
@as(c_int, 34) => 169,
@as(c_int, 35) => 171,
@as(c_int, 36) => 174,
@as(c_int, 37) => 177,
@as(c_int, 38) => 180,
@as(c_int, 39) => 183,
@as(c_int, 40) => 186,
@as(c_int, 41) => 189,
@as(c_int, 42) => 192,
@as(c_int, 43) => 194,
@as(c_int, 44) => 196,
@as(c_int, 45) => 198,
@as(c_int, 46) => 200,
@as(c_int, 47) => 203,
@as(c_int, 48) => 206,
@as(c_int, 49) => 209,
@as(c_int, 50) => 212,
@as(c_int, 51) => 214,
@as(c_int, 52) => 216,
@as(c_int, 53) => 218,
@as(c_int, 54) => 220,
@as(c_int, 63) => 223,
@as(c_int, 65) => 226,
@as(c_int, 67) => 227,
@as(c_int, 69) => 228,
@as(c_int, 72) => 230,
@as(c_int, 74) => 233,
@as(c_int, 76) => 237,
@as(c_int, 77) => 238,
@as(c_int, 78) => 240,
@as(c_int, 79) => 242,
@as(c_int, 81) => 243,
@as(c_int, 82) => 245,
@as(c_int, 83) => 249,
@as(c_int, 84) => 250,
@as(c_int, 85) => 253,
@as(c_int, 86) => 256,
@as(c_int, 87) => 259,
@as(c_int, 88) => 262,
@as(c_int, 89) => 265,
@as(c_int, 90) => 268,
@as(c_int, 91) => 271,
@as(c_int, 92) => 274,
@as(c_int, 93) => 277,
@as(c_int, 94) => 280,
@as(c_int, 95) => 283,
@as(c_int, 96) => 286,
@as(c_int, 97) => 289,
@as(c_int, 98) => 292,
@as(c_int, 99) => 295,
@as(c_int, 100) => 298,
@as(c_int, 101) => 302,
@as(c_int, 102) => 305,
@as(c_int, 103) => 308,
@as(c_int, 104) => 310,
@as(c_int, 105) => 313,
@as(c_int, 106) => 315,
@as(c_int, 107) => 317,
@as(c_int, 108) => 319,
@as(c_int, 109) => 322,
@as(c_int, 110) => 324,
@as(c_int, 111) => 327,
@as(c_int, 112) => 329,
@as(c_int, 113) => 332,
@as(c_int, 114) => 335,
@as(c_int, 115) => 339,
@as(c_int, 116) => 343,
@as(c_int, 117) => 346,
@as(c_int, 118) => 350,
@as(c_int, 119) => 353,
@as(c_int, 120) => 357,
@as(c_int, 121) => 359,
@as(c_int, 122) => 361,
@as(c_int, 123) => 363,
@as(c_int, 124) => 365,
@as(c_int, 125) => 367,
@as(c_int, 126) => 368,
@as(c_int, 127) => 370,
@as(c_int, 128) => 372,
@as(c_int, 129) => 374,
@as(c_int, 130) => 376,
@as(c_int, 131) => 379,
@as(c_int, 132) => 382,
@as(c_int, 133) => 385,
@as(c_int, 134) => 387,
@as(c_int, 135) => 389,
@as(c_int, 136) => 391,
@as(c_int, 137) => 392,
@as(c_int, 138) => 394,
@as(c_int, 139) => 396,
@as(c_int, 140) => 398,
@as(c_int, 141) => 400,
@as(c_int, 142) => 404,
@as(c_int, 154) => 405,
@as(c_int, 155) => 406,
@as(c_int, 156) => 407,
@as(c_int, 158) => 409,
@as(c_int, 163) => 414,
@as(c_int, 164) => 415,
@as(c_int, 165) => 422,
@as(c_int, 166) => 423,
@as(c_int, 167) => 430,
@as(c_int, 169) => 433,
else => 84,
}; continue :__zibra_machine;
},
435 => {
__zibra_pc = if (true) 438 else 434; continue :__zibra_machine;
},
436 => {
__zibra_pc = if (!false) 434 else 435; continue :__zibra_machine;
},
437 => {
yy_reduce_print(__zibra_v28034_yyssp, __zibra_v28062_yyvsp, __zibra_v28069_yyn);
__zibra_pc = 436; continue :__zibra_machine;
},
438 => {
__zibra_pc = if (xxdebug != 0) 437 else 436; continue :__zibra_machine;
},
439 => {
__zibra_v28090_yyval =
__zibra_v28062_yyvsp[@bitCast(@as(isize,
@intCast(@as(c_int, 1) - __zibra_v28097_yylen)))];
__zibra_pc = 435; continue :__zibra_machine;
},
440 => {
__zibra_v28097_yylen = yyr2[@bitCast(@as(isize, @intCast(__zibra_v28069_yyn)))];
__zibra_pc = 439; continue :__zibra_machine;
},
441 => {
__zibra_pc = 440; continue :__zibra_machine;

},
442 => {
__zibra_pc = 73; continue :__zibra_machine;

},
443 => {
__zibra_pc = if (__zibra_v28069_yyn == @as(c_int, 0)) 442 else 441; continue :__zibra_machine;
},
444 => {
__zibra_v28069_yyn = yydefact[@bitCast(@as(isize, @intCast(__zibra_v27992_yystate)))];
__zibra_pc = 443; continue :__zibra_machine;
},
445 => {
__zibra_pc = 546; continue :__zibra_machine;

},
446 => {
xxchar = -@as(c_int, 2);
__zibra_pc = 445; continue :__zibra_machine;
},
447 => {
(blk: {
        const ref = &__zibra_v28062_yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = xxlval;
__zibra_pc = 446; continue :__zibra_machine;
},
448 => {
__zibra_v27992_yystate = __zibra_v28069_yyn;
__zibra_pc = 447; continue :__zibra_machine;
},
449 => {
__zibra_pc = if (true) 454 else 448; continue :__zibra_machine;
},
450 => {
__zibra_pc = if (!false) 448 else 449; continue :__zibra_machine;
},
451 => {
_ = fprintf(__acrt_iob_func(2), "\n");
__zibra_pc = 450; continue :__zibra_machine;
},
452 => {
yy_symbol_print(__acrt_iob_func(2), __zibra_v28083_yytoken, &xxlval);
__zibra_pc = 451; continue :__zibra_machine;
},
453 => {
_ = fprintf(__acrt_iob_func(2), "%s ", @as([*c]u8, @constCast("Shifting")));
__zibra_pc = 452; continue :__zibra_machine;
},
454 => {
__zibra_pc = if (xxdebug != 0) 453 else 450; continue :__zibra_machine;
},
455 => {
__zibra_v27999_yyerrstatus -= 1;
__zibra_pc = 449; continue :__zibra_machine;
},
456 => {
__zibra_pc = if (__zibra_v27999_yyerrstatus != 0) 455 else 449; continue :__zibra_machine;
},
457 => {
__zibra_pc = 440; continue :__zibra_machine;

},
458 => {
__zibra_v28069_yyn = -__zibra_v28069_yyn;
__zibra_pc = 457; continue :__zibra_machine;
},
459 => {
__zibra_pc = 73; continue :__zibra_machine;

},
460 => {
__zibra_pc = if (false) 459 else 458; continue :__zibra_machine;
},
461 => {
__zibra_pc = if (__zibra_v28069_yyn <= @as(c_int, 0)) 460 else 456; continue :__zibra_machine;
},
462 => {
__zibra_v28069_yyn = yytable[@bitCast(@as(isize, @intCast(__zibra_v28069_yyn)))];
__zibra_pc = 461; continue :__zibra_machine;
},
463 => {
__zibra_pc = 444; continue :__zibra_machine;

},
464 => {
__zibra_pc =
if (((__zibra_v28069_yyn < @as(c_int,
0)) or (@as(c_int, 2021) < __zibra_v28069_yyn))
or (@as(c_int, yycheck[@bitCast(@as(isize,
@intCast(__zibra_v28069_yyn)))])
!= __zibra_v28083_yytoken)) 463 else
462; continue :__zibra_machine;
},
465 => {
__zibra_v28069_yyn += __zibra_v28083_yytoken;
__zibra_pc = 464; continue :__zibra_machine;
},
466 => {
__zibra_pc = if (true) 469 else 465; continue :__zibra_machine;
},
467 => {
__zibra_pc = if (!false) 465 else 466; continue :__zibra_machine;
},
468 => {
_ = fprintf(__acrt_iob_func(2), "Now at end of input.\n");
__zibra_pc = 467; continue :__zibra_machine;
},
469 => {
__zibra_pc = if (xxdebug != 0) 468 else 467; continue :__zibra_machine;
},
470 => {
__zibra_v28083_yytoken = YYSYMBOL_YYEOF;
__zibra_pc = 466; continue :__zibra_machine;
},
471 => {
xxchar = 0;
__zibra_pc = 470; continue :__zibra_machine;
},
472 => {
__zibra_pc = 50; continue :__zibra_machine;

},
473 => {
__zibra_v28083_yytoken = YYSYMBOL_YYerror;
__zibra_pc = 472; continue :__zibra_machine;
},
474 => {
xxchar = 257;
__zibra_pc = 473; continue :__zibra_machine;
},
475 => {
__zibra_pc = if (true) 480 else 465; continue :__zibra_machine;
},
476 => {
__zibra_pc = if (!false) 465 else 475; continue :__zibra_machine;
},
477 => {
_ = fprintf(__acrt_iob_func(2), "\n");
__zibra_pc = 476; continue :__zibra_machine;
},
478 => {
yy_symbol_print(__acrt_iob_func(2), __zibra_v28083_yytoken, &xxlval);
__zibra_pc = 477; continue :__zibra_machine;
},
479 => {
_ = fprintf(__acrt_iob_func(2), "%s ", @as([*c]u8, @constCast("Next token is")));
__zibra_pc = 478; continue :__zibra_machine;
},
480 => {
__zibra_pc = if (xxdebug != 0) 479 else 476; continue :__zibra_machine;
},
481 => {
__zibra_v28083_yytoken =
if ((@as(c_int, 0) <= xxchar) and
(xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t,
yytranslate[@bitCast(@as(isize, @intCast(xxchar)))])
else YYSYMBOL_YYUNDEF;
__zibra_pc = 475; continue :__zibra_machine;
},
482 => {
__zibra_pc = if (xxchar == @as(c_int, 256)) 474 else 481; continue :__zibra_machine;
},
483 => {
__zibra_pc = if (xxchar <= @as(c_int, 0)) 471 else 482; continue :__zibra_machine;
},
484 => {
xxchar = xxlex();
__zibra_pc = 483; continue :__zibra_machine;
},
485 => {
__zibra_pc = if (true) 488 else 484; continue :__zibra_machine;
},
486 => {
__zibra_pc = if (!false) 484 else 485; continue :__zibra_machine;
},
487 => {
_ = fprintf(__acrt_iob_func(2), "Reading a token\n");
__zibra_pc = 486; continue :__zibra_machine;
},
488 => {
__zibra_pc = if (xxdebug != 0) 487 else 486; continue :__zibra_machine;
},
489 => {
__zibra_pc = if (xxchar == -@as(c_int, 2)) 485 else 483; continue :__zibra_machine;
},
490 => {
__zibra_pc = 444; continue :__zibra_machine;

},
491 => {
__zibra_pc = if (__zibra_v28069_yyn == -@as(c_int, 328)) 490 else 489; continue :__zibra_machine;
},
492 => {
__zibra_v28069_yyn = yypact[@bitCast(@as(isize, @intCast(__zibra_v27992_yystate)))];
__zibra_pc = 491; continue :__zibra_machine;
},
493 => {
__zibra_pc = 492; continue :__zibra_machine;

},
494 => {
__zibra_pc = 23; continue :__zibra_machine;

},
495 => {
__zibra_pc = if (__zibra_v27992_yystate == @as(c_int, 52)) 494 else 493; continue :__zibra_machine;
},
496 => {
__zibra_pc = 21; continue :__zibra_machine;

},
497 => {
__zibra_pc =
if (((__zibra_v28023_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v28006_yystacksize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))) <= __zibra_v28034_yyssp)
496 else 495; continue :__zibra_machine;
},
498 => {
__zibra_pc = if (true) 501 else 497; continue :__zibra_machine;
},
499 => {
__zibra_pc = if (!false) 497 else 498; continue :__zibra_machine;
},
500 => {
_ = fprintf(__acrt_iob_func(2), "Stack size increased to %ld\n",
@as(c_long, @truncate(__zibra_v28006_yystacksize)));
__zibra_pc = 499; continue :__zibra_machine;
},
501 => {
__zibra_pc = if (xxdebug != 0) 500 else 499; continue :__zibra_machine;
},
502 => {
__zibra_v28062_yyvsp =
(__zibra_v28051_yyvs + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v28227_yysize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 498; continue :__zibra_machine;
},
503 => {
__zibra_v28034_yyssp =
(__zibra_v28023_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v28227_yysize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))));
__zibra_pc = 502; continue :__zibra_machine;
},
504 => {
efree(@ptrCast(@alignCast(__zibra_v28272_yyss1)));
__zibra_pc = 503; continue :__zibra_machine;
},
505 => {
__zibra_pc =
if (__zibra_v28272_yyss1 != @as([*c]yy_state_t,
@ptrCast(@alignCast(&__zibra_v28015_yyssa))))
504 else 503; continue :__zibra_machine;
},
506 => {
__zibra_pc = if (true) 513 else 505; continue :__zibra_machine;
},
507 => {
__zibra_pc = if (!false) 505 else 506; continue :__zibra_machine;
},
508 => {
__zibra_v28280_yyptr += @as(usize,
@bitCast(@as(isize, @intCast(@divTrunc(__zibra_v28446_yynewbytes,
@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(@TypeOf(__zibra_v28280_yyptr.*)))))))))));
__zibra_pc = 507; continue :__zibra_machine;
},
509 => {
__zibra_v28446_yynewbytes =
(__zibra_v28006_yystacksize * @as(c_longlong,
@bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(__zibra_v28051_yyvs.*)))))))
+ (@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_longlong, 1));
__zibra_pc = 508; continue :__zibra_machine;
},
510 => {
__zibra_v28051_yyvs = &__zibra_v28280_yyptr.*.yyvs_alloc;
__zibra_pc = 509; continue :__zibra_machine;
},
511 => {
_ = __builtin.memcpy(@as(?*anyopaque,
@ptrCast(@alignCast(&__zibra_v28280_yyptr.*.yyvs_alloc))),
@as(?*const anyopaque, @ptrCast(@alignCast(__zibra_v28051_yyvs))),
@as(c_ulonglong, @bitCast(@as(c_longlong,
__zibra_v28227_yysize))) *% @sizeOf(@TypeOf(__zibra_v28051_yyvs.*)));
__zibra_pc = 510; continue :__zibra_machine;
},
512 => {
_ = &__zibra_v28446_yynewbytes;
__zibra_pc = 511; continue :__zibra_machine;
},
513 => {
__zibra_v28446_yynewbytes = undefined;
__zibra_pc = 512; continue :__zibra_machine;
},
514 => {
__zibra_pc = if (true) 521 else 506; continue :__zibra_machine;
},
515 => {
__zibra_pc = if (!false) 506 else 514; continue :__zibra_machine;
},
516 => {
__zibra_v28280_yyptr += @as(usize,
@bitCast(@as(isize, @intCast(@divTrunc(__zibra_v28344_yynewbytes,
@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(@TypeOf(__zibra_v28280_yyptr.*)))))))))));
__zibra_pc = 515; continue :__zibra_machine;
},
517 => {
__zibra_v28344_yynewbytes =
(__zibra_v28006_yystacksize * @as(c_longlong,
@bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(__zibra_v28023_yyss.*)))))))
+ (@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_longlong, 1));
__zibra_pc = 516; continue :__zibra_machine;
},
518 => {
__zibra_v28023_yyss = &__zibra_v28280_yyptr.*.yyss_alloc;
__zibra_pc = 517; continue :__zibra_machine;
},
519 => {
_ = __builtin.memcpy(@as(?*anyopaque,
@ptrCast(@alignCast(&__zibra_v28280_yyptr.*.yyss_alloc))),
@as(?*const anyopaque, @ptrCast(@alignCast(__zibra_v28023_yyss))),
@as(c_ulonglong, @bitCast(@as(c_longlong,
__zibra_v28227_yysize))) *% @sizeOf(@TypeOf(__zibra_v28023_yyss.*)));
__zibra_pc = 518; continue :__zibra_machine;
},
520 => {
_ = &__zibra_v28344_yynewbytes;
__zibra_pc = 519; continue :__zibra_machine;
},
521 => {
__zibra_v28344_yynewbytes = undefined;
__zibra_pc = 520; continue :__zibra_machine;
},
522 => {
__zibra_pc = 19; continue :__zibra_machine;

},
523 => {
__zibra_pc = if (!(__zibra_v28280_yyptr != null)) 522 else 514; continue :__zibra_machine;
},
524 => {
_ = &__zibra_v28280_yyptr;
__zibra_pc = 523; continue :__zibra_machine;
},
525 => {
__zibra_v28280_yyptr =
@as([*c]union_yyalloc, @ptrCast(@alignCast(malloc(@as(c_ulonglong,
@bitCast(@as(c_longlong, (__zibra_v28006_yystacksize
* (@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(yy_state_t)))))
+ @as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(Lexptr))))))) +
(@as(c_longlong, @bitCast(@as(c_ulonglong,
@truncate(@sizeOf(union_yyalloc)))))
- @as(c_longlong, 1)))))))));
__zibra_pc = 524; continue :__zibra_machine;
},
526 => {
_ = &__zibra_v28272_yyss1;
__zibra_pc = 525; continue :__zibra_machine;
},
527 => {
__zibra_v28272_yyss1 = __zibra_v28023_yyss;
__zibra_pc = 526; continue :__zibra_machine;
},
528 => {
__zibra_v28006_yystacksize = 32000;
__zibra_pc = 527; continue :__zibra_machine;
},
529 => {
__zibra_pc =
if (@as(c_longlong, 32000) < __zibra_v28006_yystacksize)
528 else 527; continue :__zibra_machine;
},
530 => {
__zibra_v28006_yystacksize *= 2;
__zibra_pc = 529; continue :__zibra_machine;
},
531 => {
__zibra_pc = 19; continue :__zibra_machine;

},
532 => {
__zibra_pc =
if (@as(c_longlong, 32000) <= __zibra_v28006_yystacksize)
531 else 530; continue :__zibra_machine;
},
533 => {
_ = &__zibra_v28227_yysize;
__zibra_pc = 532; continue :__zibra_machine;
},
534 => {
__zibra_v28227_yysize =
@divExact(@as(c_longlong, @bitCast(@intFromPtr(__zibra_v28034_yyssp)
-% @intFromPtr(__zibra_v28023_yyss))),
@sizeOf(yy_state_t)) + @as(c_longlong,
1);
__zibra_pc = 533; continue :__zibra_machine;
},
535 => {
__zibra_pc =
if (((__zibra_v28023_yyss + @as(usize,
@bitCast(@as(isize, @intCast(__zibra_v28006_yystacksize)))))
- @as(usize, @bitCast(@as(isize,
@intCast(@as(c_int, 1)))))) <= __zibra_v28034_yyssp)
534 else 495; continue :__zibra_machine;
},
536 => {
__zibra_pc = if (true) 539 else 535; continue :__zibra_machine;
},
537 => {
__zibra_pc = if (!false) 535 else 536; continue :__zibra_machine;
},
538 => {
yy_stack_print(__zibra_v28023_yyss, __zibra_v28034_yyssp);
__zibra_pc = 537; continue :__zibra_machine;
},
539 => {
__zibra_pc = if (xxdebug != 0) 538 else 537; continue :__zibra_machine;
},
540 => {
__zibra_v28034_yyssp.* = @as(yy_state_t, @truncate(__zibra_v27992_yystate));
__zibra_pc = 536; continue :__zibra_machine;
},
541 => {
_ = false and ((@as(c_int, 0) <=
__zibra_v27992_yystate) and (__zibra_v27992_yystate
< @as(c_int, 465)));
__zibra_pc = 540; continue :__zibra_machine;
},
542 => {
__zibra_pc = if (true) 545 else 541; continue :__zibra_machine;
},
543 => {
__zibra_pc = if (!false) 541 else 542; continue :__zibra_machine;
},
544 => {
_ = fprintf(__acrt_iob_func(2), "Entering state %d\n", __zibra_v27992_yystate);
__zibra_pc = 543; continue :__zibra_machine;
},
545 => {
__zibra_pc = if (xxdebug != 0) 544 else 543; continue :__zibra_machine;
},
546 => {
__zibra_v28034_yyssp += 1;
__zibra_pc = 542; continue :__zibra_machine;
},
547 => {
__zibra_pc = 542; continue :__zibra_machine;

},
548 => {
xxchar = -@as(c_int, 2);
__zibra_pc = 547; continue :__zibra_machine;
},
549 => {
__zibra_pc = if (true) 552 else 548; continue :__zibra_machine;
},
550 => {
__zibra_pc = if (!false) 548 else 549; continue :__zibra_machine;
},
551 => {
_ = fprintf(__acrt_iob_func(2), "Starting parse\n");
__zibra_pc = 550; continue :__zibra_machine;
},
552 => {
__zibra_pc = if (xxdebug != 0) 551 else 550; continue :__zibra_machine;
},
553 => {
_ = &__zibra_v28097_yylen;
__zibra_pc = 549; continue :__zibra_machine;
},
554 => {
__zibra_v28097_yylen = 0;
__zibra_pc = 553; continue :__zibra_machine;
},
555 => {
_ = &__zibra_v28090_yyval;
__zibra_pc = 554; continue :__zibra_machine;
},
556 => {
__zibra_v28090_yyval = undefined;
__zibra_pc = 555; continue :__zibra_machine;
},
557 => {
_ = &__zibra_v28083_yytoken;
__zibra_pc = 556; continue :__zibra_machine;
},
558 => {
__zibra_v28083_yytoken = YYSYMBOL_YYEMPTY;
__zibra_pc = 557; continue :__zibra_machine;
},
559 => {
_ = &__zibra_v28076_yyresult;
__zibra_pc = 558; continue :__zibra_machine;
},
560 => {
__zibra_v28076_yyresult = undefined;
__zibra_pc = 559; continue :__zibra_machine;
},
561 => {
_ = &__zibra_v28069_yyn;
__zibra_pc = 560; continue :__zibra_machine;
},
562 => {
__zibra_v28069_yyn = undefined;
__zibra_pc = 561; continue :__zibra_machine;
},
563 => {
_ = &__zibra_v28062_yyvsp;
__zibra_pc = 562; continue :__zibra_machine;
},
564 => {
__zibra_v28062_yyvsp = __zibra_v28051_yyvs;
__zibra_pc = 563; continue :__zibra_machine;
},
565 => {
_ = &__zibra_v28051_yyvs;
__zibra_pc = 564; continue :__zibra_machine;
},
566 => {
__zibra_v28051_yyvs = @ptrCast(@alignCast(&__zibra_v28043_yyvsa));
__zibra_pc = 565; continue :__zibra_machine;
},
567 => {
_ = &__zibra_v28043_yyvsa;
__zibra_pc = 566; continue :__zibra_machine;
},
568 => {
__zibra_v28043_yyvsa = undefined;
__zibra_pc = 567; continue :__zibra_machine;
},
569 => {
_ = &__zibra_v28034_yyssp;
__zibra_pc = 568; continue :__zibra_machine;
},
570 => {
__zibra_v28034_yyssp = __zibra_v28023_yyss;
__zibra_pc = 569; continue :__zibra_machine;
},
571 => {
_ = &__zibra_v28023_yyss;
__zibra_pc = 570; continue :__zibra_machine;
},
572 => {
__zibra_v28023_yyss = @ptrCast(@alignCast(&__zibra_v28015_yyssa));
__zibra_pc = 571; continue :__zibra_machine;
},
573 => {
_ = &__zibra_v28015_yyssa;
__zibra_pc = 572; continue :__zibra_machine;
},
574 => {
__zibra_v28015_yyssa = undefined;
__zibra_pc = 573; continue :__zibra_machine;
},
575 => {
_ = &__zibra_v28006_yystacksize;
__zibra_pc = 574; continue :__zibra_machine;
},
576 => {
__zibra_v28006_yystacksize = 200;
__zibra_pc = 575; continue :__zibra_machine;
},
577 => {
_ = &__zibra_v27999_yyerrstatus;
__zibra_pc = 576; continue :__zibra_machine;
},
578 => {
__zibra_v27999_yyerrstatus = 0;
__zibra_pc = 577; continue :__zibra_machine;
},
579 => {
_ = &__zibra_v27992_yystate;
__zibra_pc = 578; continue :__zibra_machine;
},
580 => {
__zibra_v27992_yystate = 0;
__zibra_pc = 579; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub var pfd: [*c]FILE = null;
pub const struct_Keywords = extern struct {
    s: [*c]u8,
    t: c_int,
};
pub var key: [116]struct_Keywords = [116]struct_Keywords{
    struct_Keywords{
        .s = @as([*c]u8, @constCast("open")),
        .t = 357,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("gets")),
        .t = 359,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("puts")),
        .t = 360,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("close")),
        .t = 358,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("unlink")),
        .t = 361,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("a_unify")),
        .t = 322,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("add_pattern")),
        .t = 339,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("assert")),
        .t = 325,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("atoi")),
        .t = 294,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("Begin")),
        .t = 277,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("bound")),
        .t = 295,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("bracket")),
        .t = 284,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("break")),
        .t = 273,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("continue")),
        .t = 274,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("core")),
        .t = 315,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("cpu")),
        .t = 315,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("curly")),
        .t = 285,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("del_pattern")),
        .t = 340,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("disambiguate")),
        .t = 355,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("elif")),
        .t = 264,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("else")),
        .t = 263,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("End")),
        .t = 278,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("exec")),
        .t = 362,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("false")),
        .t = 328,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("fct")),
        .t = 292,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("fcts")),
        .t = 330,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("first_t")),
        .t = 304,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("fnm")),
        .t = 291,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("for")),
        .t = 266,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("foreach")),
        .t = 267,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("function")),
        .t = 281,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("global")),
        .t = 353,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("goto")),
        .t = 272,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("gsub")),
        .t = 310,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("hash")),
        .t = 337,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("hasharray")),
        .t = 338,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("if")),
        .t = 261,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("in")),
        .t = 268,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("is_pattern")),
        .t = 341,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("itostr")),
        .t = 293,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("jmp")),
        .t = 300,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("last_t")),
        .t = 305,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("len")),
        .t = 286,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list2set")),
        .t = 354,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_add_top")),
        .t = 343,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_push")),
        .t = 343,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_add_bot")),
        .t = 344,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_append")),
        .t = 344,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_del_top")),
        .t = 345,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_pop")),
        .t = 345,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_del_bot")),
        .t = 346,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_chop")),
        .t = 346,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_get_top")),
        .t = 347,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_top")),
        .t = 347,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_get_bot")),
        .t = 348,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_bot")),
        .t = 348,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_new_tok")),
        .t = 349,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_tok")),
        .t = 349,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_rel_tok")),
        .t = 350,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_tok_rel")),
        .t = 350,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_rel")),
        .t = 351,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("list_len")),
        .t = 352,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("lnr")),
        .t = 289,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("lock")),
        .t = 323,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("marks")),
        .t = 331,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("mark")),
        .t = 287,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("match")),
        .t = 303,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("ncore")),
        .t = 316,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("ncpu")),
        .t = 316,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("newtok")),
        .t = 308,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("Next")),
        .t = 276,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("nxt")),
        .t = 298,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("p_start")),
        .t = 300,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("p_end")),
        .t = 295,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("p_bdef")),
        .t = 296,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("p_bref")),
        .t = 297,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("pattern_exists")),
        .t = 341,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("print")),
        .t = 269,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("prv")),
        .t = 299,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("pset")),
        .t = 342,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("range")),
        .t = 290,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("reset")),
        .t = 334,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("restore")),
        .t = 333,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("retrieve")),
        .t = 280,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("return")),
        .t = 302,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("round")),
        .t = 283,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("save")),
        .t = 332,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("seq")),
        .t = 288,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("set_ranges")),
        .t = 314,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("size")),
        .t = 279,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("split")),
        .t = 313,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("src_ln")),
        .t = 335,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("src_nm")),
        .t = 336,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("Stop")),
        .t = 275,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("strchr")),
        .t = 320,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("strstr")),
        .t = 320,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("strcmp")),
        .t = 319,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("strrchr")),
        .t = 321,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("strrstr")),
        .t = 321,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("strlen")),
        .t = 318,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("substr")),
        .t = 309,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("sum")),
        .t = 317,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("terse")),
        .t = 326,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("tofloat")),
        .t = 312,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("toint")),
        .t = 311,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("tostr")),
        .t = 293,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("true")),
        .t = 327,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("txt")),
        .t = 306,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("type")),
        .t = 307,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("typ")),
        .t = 307,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("unlock")),
        .t = 324,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("unset")),
        .t = 301,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("verbose")),
        .t = 329,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("while")),
        .t = 265,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("with")),
        .t = 356,
    },
    struct_Keywords{
        .s = null,
        .t = 0,
    },
};
pub var ops: [20]struct_Keywords = [20]struct_Keywords{
    struct_Keywords{
        .s = @as([*c]u8, @constCast("&&")),
        .t = 364,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("==")),
        .t = 368,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast(">=")),
        .t = 372,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast(">")),
        .t = 370,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("<=")),
        .t = 373,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("<")),
        .t = 371,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("!=")),
        .t = 369,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("||")),
        .t = 363,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("**")),
        .t = 376,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("|")),
        .t = 365,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("&")),
        .t = 366,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("^")),
        .t = 367,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("++")),
        .t = 378,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("--")),
        .t = 379,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast(">>")),
        .t = 375,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("<<")),
        .t = 374,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("@call")),
        .t = 282,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("skip")),
        .t = 271,
    },
    struct_Keywords{
        .s = @as([*c]u8, @constCast("arg")),
        .t = 270,
    },
    struct_Keywords{
        .s = null,
        .t = 0,
    },
};
pub fn hash2_cum(arg_s: [*c]const u8, seq: c_int) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    _ = &seq;
    const static_local_h = struct {
        var h: u64 = 0;
    };
    _ = &static_local_h;
    const static_local_t = struct {
        var t: u8 = 0;
    };
    _ = &static_local_t;
    if (seq == @as(c_int, 0)) {
        static_local_t.t = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        static_local_h.h =
        @as(c_ulong, 2290650863) ^ (@as(c_ulong,
        2290650863) << @intCast(@as(c_ulong,
        31)));
    } else {
        static_local_h.h ^= ((static_local_h.h
        << @intCast(@as(u64, 7))) ^ (static_local_h.h
        >> @intCast(@as(u64, @bitCast(@as(c_longlong,
        @as(c_int, 57))))))) +% @as(u64,
        ' ');
    }
    while (@as(c_int, @as(i8, @bitCast(s.*))) != @as(c_int, '\x00')) {
        static_local_h.h ^= ((static_local_h.h
        << @intCast(@as(u64, 7))) ^ (static_local_h.h
        >> @intCast(@as(u64, @bitCast(@as(c_longlong,
        @as(c_int, 57))))))) +% @as(u64,
        @bitCast(@as(c_longlong, @as(c_int,
        @as(i8, @bitCast((blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*))))));
    }
    return @truncate(((static_local_h.h
    << @intCast(@as(u64, 7))) ^ (static_local_h.h
    >> @intCast(@as(u64, @bitCast(@as(c_longlong,
    @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong,
    @as(c_int, @as(i8, @bitCast(static_local_t.t)))))));
}
pub fn hash3(arg_s: [*c]const u8) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    if (@sizeOf(ulong) == @as(c_ulonglong, 8)) {
        var h: u64 =
        @as(c_ulong, 2290650863) ^ (@as(c_ulong,
        2290650863) << @intCast(@as(c_ulong,
        31)));
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, @as(i8, @bitCast(s.*))) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(u64,
        7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong,
        @as(c_int, 57))))))) +% @as(u64,
        @bitCast(@as(c_longlong, @as(c_int,
        @as(i8, @bitCast((blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))))));
        }
        return @truncate(((h << @intCast(@as(u64,
        7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong,
        @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong,
        @as(c_int, @as(i8, @bitCast(t)))))));
    } else {
        var h: ulong = 2290650863;
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, @as(i8, @bitCast(s.*))) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(ulong,
        8))) ^ (h >> @intCast(@as(ulong,
        @bitCast(@as(c_long, @as(c_int, 24)))))))
        +% @as(ulong, @bitCast(@as(c_long,
        @as(c_int, @as(i8, @bitCast((blk:
        {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))))));
        }
        return ((h << @intCast(@as(ulong,
        7))) ^ (h >> @intCast(@as(ulong,
        @bitCast(@as(c_long, @as(c_int, 25)))))))
        ^ @as(ulong, @bitCast(@as(c_long,
        @as(c_int, @as(i8, @bitCast(t))))));
    }
    return undefined;
}
pub fn hash2(arg_s: [*c]const u8) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    if (@sizeOf(ulong) == @as(c_ulonglong, 8)) {
        var h: u64 =
        @as(c_ulong, 2290650863) ^ (@as(c_ulong,
        2290650863) << @intCast(@as(c_ulong,
        31)));
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, @as(i8, @bitCast(s.*))) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(u64,
        7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong,
        @as(c_int, 57))))))) +% @as(u64,
        @bitCast(@as(c_longlong, @as(c_int,
        @as(i8, @bitCast((blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))))));
        }
        return @truncate(((h << @intCast(@as(u64,
        7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong,
        @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong,
        @as(c_int, @as(i8, @bitCast(t)))))));
    } else {
        var h: ulong = 2290650863;
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, @as(i8, @bitCast(s.*))) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(ulong,
        8))) ^ (h >> @intCast(@as(ulong,
        @bitCast(@as(c_long, @as(c_int, 24)))))))
        +% @as(ulong, @bitCast(@as(c_long,
        @as(c_int, @as(i8, @bitCast((blk:
        {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))))));
        }
        return ((h << @intCast(@as(ulong,
        7))) ^ (h >> @intCast(@as(ulong,
        @bitCast(@as(c_long, @as(c_int, 25)))))))
        ^ @as(ulong, @bitCast(@as(c_long,
        @as(c_int, @as(i8, @bitCast(t))))));
    }
    return undefined;
}
pub fn set_break() callconv(.c) void {
    break_out = new_lex(271, null, null);
    break_nm = new_lex(260, null, null);
    break_nm.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, 8) *% @sizeOf(u8), 74)));
    _ = snprintf(break_nm.*.s, 8, "_L%d_", v_cnt);
    mk_lab(break_nm, break_out);
}
pub fn add_return(arg_p: [*c]Lextok) callconv(.c) [*c]Lextok {
    var p = arg_p;
    _ = &p;
    var e: [*c]Lextok = undefined;
    _ = &e;
    if (!(p.*.rgt != null)) {
        return p;
    }
    if (p.*.typ == @as(c_int, '=')) {
        e = new_lex(302, null, null);
        return new_lex(';', p, e);
    }
    if (p.*.rgt.*.typ == @as(c_int, ';')) {
        p.*.rgt = add_return(p.*.rgt);
    } else if (p.*.rgt.*.typ != @as(c_int, 302)) {
        e = new_lex(302, null, null);
        p.*.rgt = new_lex(';', p.*.rgt, e);
    }
    return p;
}
pub fn new_lex(arg_tp: c_int, arg_lft: [*c]Lextok, arg_rgt: [*c]Lextok) callconv(.c) [*c]Lextok {
    var tp = arg_tp;
    _ = &tp;
    var lft = arg_lft;
    _ = &lft;
    var rgt = arg_rgt;
    _ = &rgt;
    var p: [*c]Lextok = undefined;
    _ = &p;
    p = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 73)));
    p.*.typ = tp;
    p.*.lft = lft;
    p.*.rgt = rgt;
    p.*.lnr = p_lnr;
    p.*.tag = @bitCast(@as(c_short, @truncate(blk: {
        const ref = &p_seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    })));
    return blk: { const __zibra_post = p;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn replace_break(arg_b: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var out = arg_out;
    _ = &out;
    if (!(b != null)) {
        return;
    }
    if (b.*.typ == @as(c_int, 273)) {
        b.*.typ = 272;
        b.*.lft = out;
    }
    replace_break(b.*.lft, out);
    if (b.*.typ != @as(c_int, 265)) {
        replace_break(b.*.rgt, out);
    }
}
pub fn replace_continue(arg_b: [*c]Lextok, arg_stub: [*c]Lextok) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var stub = arg_stub;
    _ = &stub;
    if (!(b != null)) {
        return;
    }
    if (b.*.typ == @as(c_int, 274)) {
        b.*.typ = ';';
        b.*.lft = stub.*.lft;
        b.*.rgt = stub.*.rgt;
    }
    replace_continue(b.*.lft, stub);
    replace_continue(b.*.rgt, stub);
}
pub fn mk_foreach_token_in_pattern(arg_nm:
[*c]Lextok, arg_p: [*c]Lextok, arg_body:
[*c]Lextok, arg_out: [*c]Lextok)
callconv(.c) [*c]Lextok {
    var nm = arg_nm;
    _ = &nm;
    var p = arg_p;
    _ = &p;
    var body = arg_body;
    _ = &body;
    var out = arg_out;
    _ = &out;
    const static_local_ln = struct {
        var ln: c_int = 0;
    };
    _ = &static_local_ln;
    var from: [*c]Lextok = new_lex('.', p, new_lex(300, null, null));
    _ = &from;
    var upto: [*c]Lextok = new_lex('.', p, new_lex(295, null, null));
    _ = &upto;
    var temp: [*c]Lextok = new_lex(260, null, null);
    _ = &temp;
    temp.*.s = @as([*c]u8, @constCast("temp"));
    var init1: [*c]Lextok = new_lex('=', temp, upto);
    _ = &init1;
    var init2: [*c]Lextok = new_lex('=', nm, from);
    _ = &init2;
    var seq1: [*c]Lextok = new_lex('.', nm, new_lex(288, null, null));
    _ = &seq1;
    var seq2: [*c]Lextok = new_lex('.', temp, new_lex(288, null, null));
    _ = &seq2;
    var seq3: [*c]Lextok = new_lex('.', from, new_lex(288, null, null));
    _ = &seq3;
    var nxt: [*c]Lextok = new_lex('.', nm, new_lex(298, null, null));
    _ = &nxt;
    var cond: [*c]Lextok = new_lex(373, seq1, seq2);
    _ = &cond;
    var incr: [*c]Lextok = new_lex('=', nm, nxt);
    _ = &incr;
    var loop: [*c]Lextok = new_lex(260, null, null);
    _ = &loop;
    loop.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, 8) *% @sizeOf(u8), 74)));
    _ = snprintf(loop.*.s, 8, "_%d@_", blk: {
        const ref = &static_local_ln.ln;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    var gt: [*c]Lextok = new_lex(272, loop, null);
    _ = &gt;
    var s1: [*c]Lextok = new_lex(';', body, incr);
    _ = &s1;
    var s2: [*c]Lextok = new_lex(';', s1, gt);
    _ = &s2;
    var whl: [*c]Lextok = new_lex(265, cond, s2);
    _ = &whl;
    mk_lab(loop, whl);
    var both: [*c]Lextok = new_lex(';', init2, whl);
    _ = &both;
    var prep: [*c]Lextok = new_lex(';', init1, both);
    _ = &prep;
    var c_nxt: [*c]Lextok = new_lex('.', nm, new_lex(298, null, null));
    _ = &c_nxt;
    var c_incr: [*c]Lextok = new_lex('=', nm, c_nxt);
    _ = &c_incr;
    var c_gt: [*c]Lextok = new_lex(272, loop, null);
    _ = &c_gt;
    var c_continue: [*c]Lextok = new_lex(';', c_incr, c_gt);
    _ = &c_continue;
    replace_continue(body, c_continue);
    var zero: [*c]Lextok = new_lex(258, null, null);
    _ = &zero;
    var brk: [*c]Lextok = new_lex(272, out, null);
    _ = &brk;
    var cc: [*c]Lextok = new_lex(368, seq3, zero);
    _ = &cc;
    var ff: [*c]Lextok = new_lex(261, cc, brk);
    _ = &ff;
    var top_1: [*c]Lextok = new_lex(';', ff, prep);
    _ = &top_1;
    return top_1;
}
pub fn mk_foreach(arg_opt_type: [*c]Lextok,
arg_nm: [*c]Lextok, arg_p: [*c]Lextok,
arg_body: [*c]Lextok, arg_out: [*c]Lextok)
callconv(.c) [*c]Lextok {
    var opt_type = arg_opt_type;
    _ = &opt_type;
    var nm = arg_nm;
    _ = &nm;
    var p = arg_p;
    _ = &p;
    var body = arg_body;
    _ = &body;
    var out = arg_out;
    _ = &out;
    var whl: [*c]Lextok = undefined;
    _ = &whl;
    var seq: [*c]Lextok = undefined;
    _ = &seq;
    var cond: [*c]Lextok = undefined;
    _ = &cond;
    var asgn: [*c]Lextok = undefined;
    _ = &asgn;
    var nxt: [*c]Lextok = undefined;
    _ = &nxt;
    var zero: [*c]Lextok = undefined;
    _ = &zero;
    var loop: [*c]Lextok = undefined;
    _ = &loop;
    var s1: [*c]Lextok = undefined;
    _ = &s1;
    var s2: [*c]Lextok = undefined;
    _ = &s2;
    var gt: [*c]Lextok = undefined;
    _ = &gt;
    const static_local_ln = struct {
        var ln: c_int = 0;
    };
    _ = &static_local_ln;
    var is_set: c_int = undefined;
    _ = &is_set;
    if (opt_type != null) {
        _ = !!(opt_type.*.typ == @as(c_int, 260)) or ((blk: {
            _assert("opt_type->typ == NAME", "cobra_prog.y", 820);
            break :blk 0;
        }) != 0);
        if (strcmp(opt_type.*.s, "token") == @as(c_int, 0)) {
            opt_type = null;
        } else if (strcmp(opt_type.*.s,
        "pattern") == @as(c_int, 0)) {} else
        if ((strcmp(opt_type.*.s, "index")
        == @as(c_int, 0)) or (strcmp(opt_type.*.s,
        "element") == @as(c_int, 0))) {
            if (true) {
                return mk_for(nm, p, body, out);
            } else {
                _ =
        fprintf(__acrt_iob_func(2), "error: foreach %s (...) should be: for (...)\n",
        opt_type.*.s);
                return new_lex(275, null, null);
            }
        } else {
            _ = fprintf(__acrt_iob_func(2), "error: usage: foreach [pattern token index] (...)\n");
            return new_lex(275, null, null);
        }
    }
    if (!(p != null) or !(p.*.s != null)) {
        _ = fprintf(__acrt_iob_func(2), "foreach: bad format: missing name\n");
        return new_lex(275, null, null);
    }
    replace_break(body, out);
    is_set = is_pset(p.*.s);
    if (!(is_set != 0) and !(opt_type != null)) {
        if (p.*.typ == @as(c_int, 260)) {
            return mk_foreach_token_in_pattern(nm, p, body, out);
        }
        _ = fprintf(__acrt_iob_func(2), "error: unexpected type '%d' of '%s'\n", p.*.typ, p.*.s);
        return new_lex(275, null, null);
    }
    zero = new_lex(258, null, null);
    var a1: [*c]Lextok = new_lex(342, p, null);
    _ = &a1;
    var a2: [*c]Lextok = new_lex('=', nm, a1);
    _ = &a2;
    seq = new_lex('.', nm, new_lex(288, null, null));
    nxt = new_lex('.', nm, new_lex(298, null, null));
    cond = new_lex(370, seq, zero);
    asgn = new_lex('=', nm, nxt);
    loop = new_lex(260, null, null);
    loop.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, 8) *% @sizeOf(u8), 74)));
    _ = snprintf(loop.*.s, 8, "_@%d@_", blk: {
        const ref = &static_local_ln.ln;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    gt = new_lex(272, loop, null);
    s1 = new_lex(';', body, asgn);
    s2 = new_lex(';', s1, gt);
    whl = new_lex(265, cond, s2);
    mk_lab(loop, whl);
    var both: [*c]Lextok = new_lex(';', a2, whl);
    _ = &both;
    var c_nxt: [*c]Lextok = new_lex('.', nm, new_lex(298, null, null));
    _ = &c_nxt;
    var c_incr: [*c]Lextok = new_lex('=', nm, c_nxt);
    _ = &c_incr;
    var c_gt: [*c]Lextok = new_lex(272, loop, null);
    _ = &c_gt;
    var c_continue: [*c]Lextok = new_lex(';', c_incr, c_gt);
    _ = &c_continue;
    replace_continue(body, c_continue);
    return both;
}
pub fn mk_for(arg_nm: [*c]Lextok,
arg_ar: [*c]Lextok, arg_body: [*c]Lextok,
arg_out: [*c]Lextok) callconv(.c)
[*c]Lextok {
    var nm = arg_nm;
    _ = &nm;
    var ar = arg_ar;
    _ = &ar;
    var body = arg_body;
    _ = &body;
    var out = arg_out;
    _ = &out;
    var mrk: [*c]Lextok = undefined;
    _ = &mrk;
    var seq: [*c]Lextok = undefined;
    _ = &seq;
    var asgn1: [*c]Lextok = undefined;
    _ = &asgn1;
    var asgn2: [*c]Lextok = undefined;
    _ = &asgn2;
    var loop: [*c]Lextok = undefined;
    _ = &loop;
    var cond: [*c]Lextok = undefined;
    _ = &cond;
    var whl: [*c]Lextok = undefined;
    _ = &whl;
    var txt: [*c]Lextok = undefined;
    _ = &txt;
    var setv: [*c]Lextok = undefined;
    _ = &setv;
    var one: [*c]Lextok = undefined;
    _ = &one;
    var incr: [*c]Lextok = undefined;
    _ = &incr;
    var zero: [*c]Lextok = undefined;
    _ = &zero;
    var s1: [*c]Lextok = undefined;
    _ = &s1;
    var s2: [*c]Lextok = undefined;
    _ = &s2;
    var s3: [*c]Lextok = undefined;
    _ = &s3;
    var s4: [*c]Lextok = undefined;
    _ = &s4;
    var gt: [*c]Lextok = undefined;
    _ = &gt;
    var tt: [*c]Lextok = undefined;
    _ = &tt;
    var asgn3: [*c]Lextok = undefined;
    _ = &asgn3;
    var c_gt: [*c]Lextok = undefined;
    _ = &c_gt;
    var c_skp: [*c]Lextok = undefined;
    _ = &c_skp;
    var c_continue: [*c]Lextok = undefined;
    _ = &c_continue;
    const static_local_ln = struct {
        var ln: c_int = 0;
    };
    _ = &static_local_ln;
    var ix: c_int = 0;
    _ = &ix;
    one = new_lex(258, null, null);
    one.*.val = 1;
    zero = new_lex(258, null, null);
    replace_break(body, out);
    _ = mk_var(nm.*.s, STR, ix);
    {
        ix = 0;
        while (ix < Ncore) : (ix += 1) {
            var vn: [*c]Var_nm = mk_var("__tmp__", PTR, ix);
            _ = &vn;
            if (vn != null) {
                vn.*.rtyp = PTR;
            }
        }
    }
    tt = new_lex(260, null, null);
    tt.*.s = @as([*c]u8, @constCast("__tmp__"));
    mrk = new_lex('.', tt, new_lex(287, null, null));
    seq = new_lex('.', tt, new_lex(288, null, null));
    txt = new_lex('.', tt, new_lex(306, null, null));
    asgn1 = new_lex('=', seq, new_lex(279, null, ar));
    asgn2 = new_lex('=', mrk, zero);
    asgn3 = new_lex('=', nm, txt);
    cond = new_lex(371, mrk, seq);
    incr = new_lex('=', mrk, new_lex('+', mrk, one));
    setv = new_lex('=', txt, new_lex(280, mrk, ar));
    loop = new_lex(260, null, null);
    loop.*.s = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, 8) *% @sizeOf(u8), 74)));
    _ = snprintf(loop.*.s, 8, "_@%d_", blk: {
        const ref = &static_local_ln.ln;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
    gt = new_lex(272, loop, null);
    s1 = new_lex(';', body, gt);
    s2 = new_lex(';', incr, s1);
    s3 = new_lex(';', asgn3, s2);
    s4 = new_lex(';', setv, s3);
    whl = new_lex(265, cond, s4);
    mk_lab(loop, whl);
    s4 = new_lex(';', asgn2, whl);
    c_skp = new_lex(271, null, null);
    c_gt = new_lex(272, loop, null);
    c_continue = new_lex(';', c_skp, c_gt);
    replace_continue(body, c_continue);
    return new_lex(';', asgn1, s4);
}
pub fn check_global(arg_nm: [*c]Lextok) callconv(.c) void {
    var nm = arg_nm;
    _ = &nm;
    if ((nm != null) and (@as(?*anyopaque,
    @ptrCast(@alignCast(in_fct_def)))
    != @as(?*anyopaque, null))) {
        _ =
        fprintf(__acrt_iob_func(2), "fct def %s is nested in fct def %s\n",
        nm.*.s, in_fct_def.*.s);
        xxerror("nested function definition");
    }
    in_fct_def = nm;
}
pub fn mk_lab(arg_t: [*c]Lextok, arg_p: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var p = arg_p;
    _ = &p;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    _ = !!(p != null) or ((blk: {
        _assert("p", "cobra_prog.y", 991);
        break :blk 0;
    }) != 0);
    {
        n = lab_lst;
        while (n != null) : (n = n.*.nxt) {
            if (strcmp(n.*.nm, t.*.s) == @as(c_int, 0)) {
                if (!(no_match != 0)) {
                    var op: [*c]Lextok = @ptrCast(@alignCast(n.*.pm));
                    _ = &op;
                    if (((p != null) and (op != null)) and (op.*.lnr != p.*.lnr)) {
                        _ =
        fprintf(__acrt_iob_func(2), "line %d: warning: label '%s' redefined\n",
        p.*.lnr, t.*.s);
                    }
                }
                if (n.*.pm != @as([*c]Prim, @ptrCast(@alignCast(p)))) {
                    n.*.pm = @ptrCast(@alignCast(p));
                    n.*.cdepth = Cdepth[@as(c_int, 0)];
                }
                return;
            }
        }
    }
    n = @ptrCast(@alignCast(emalloc(@sizeOf(Var_nm), 75)));
    n.*.nm = t.*.s;
    n.*.pm = @ptrCast(@alignCast(p));
    n.*.s = if (in_fct_def != null) in_fct_def.*.s else @as([*c]u8, @constCast("global"));
    n.*.cdepth = Cdepth[@as(c_int, 0)];
    n.*.nxt = lab_lst;
    lab_lst = n;
}
pub fn find_label(arg_s: [*c]u8) callconv(.c) [*c]Lextok {
    var s = arg_s;
    _ = &s;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var scp: [*c]u8 = if (in_fct_def != null) in_fct_def.*.s else @as([*c]u8, @constCast("global"));
    _ = &scp;
    {
        n = lab_lst;
        while (n != null) : (n = n.*.nxt) {
            if (strcmp(n.*.nm, s) == @as(c_int, 0)) {
                _ =
        !!(@as(?*anyopaque, @ptrCast(@alignCast(n.*.s)))
        != @as(?*anyopaque, null)) or ((blk:
        {
                    _assert("n->s != NULL", "cobra_prog.y", 1025);
                    break :blk 0;
                }) != 0);
                if (strcmp(n.*.s, scp) == @as(c_int, 0)) {
                    return @ptrCast(@alignCast(n.*.pm));
                }
            }
        }
    }
    _ = fprintf(__acrt_iob_func(2), "error: label '%s' undefined in current scope (%s)\n", s, scp);
    return null;
}
pub fn expect(arg_if_t: c_int, arg_then_t: c_int, arg_else_t: c_int) callconv(.c) void {
    var if_t = arg_if_t;
    _ = &if_t;
    var then_t = arg_then_t;
    _ = &then_t;
    var else_t = arg_else_t;
    _ = &else_t;
    var n: c_int = undefined;
    _ = &n;
    n = fgetc(pfd);
    if (n == if_t) {
        xxlval.*.typ = then_t;
    } else {
        _ = ungetc(n, pfd);
        xxlval.*.typ = else_t;
    }
}
pub fn string() callconv(.c) void {
    var n: c_int = undefined;
    _ = &n;
    var i: c_int = 0;
    _ = &i;
    xxlval.*.typ = 259;
    xxlval.*.s = @as([*c]u8, @constCast(""));
    _ = memset(@ptrCast(@alignCast(yytext)), 0, 2048);
    while ((blk: {
        const tmp = fgetc(pfd);
        n = tmp;
        break :blk tmp;
    }) != @as(c_int, '"')) {
        if (n == @as(c_int, '\\')) {
            yytext[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ] = @bitCast(@as(i8, @truncate(n)));
            n = fgetc(pfd);
        }
        if ((n == -@as(c_int, 1)) or (i > @as(c_int, 1024))) {
            xxerror("unterminated string");
            break;
        }
        yytext[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &i;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            })))
        ] = @bitCast(@as(i8, @truncate(n)));
    }
    yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
    xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen(yytext) +% @as(usize, 1), 76)));
    _ = strcpy(xxlval.*.s, yytext);
}
pub fn fixstr(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var s: [*c]u8 = undefined;
    _ = &s;
    _ = !!(t.*.typ == @as(c_int, 259)) or ((blk: {
        _assert("t->typ == STRING", "cobra_prog.y", 1074);
        break :blk 0;
    }) != 0);
    {
        s = t.*.s;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (@as(c_int, s.*) == @as(c_int, '\\')) {
                if (@as(c_int, (s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, 't')) {
                    (blk: {
                        const ref = &s;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = ' ';
                    s.* = '\t';
                } else if (@as(c_int,
        (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, '\\')) {
                    s += 1;
                } else if (@as(c_int,
        (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, 'n')) {
                    if (@as(c_int,
        (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 2)))))).*) ==
        @as(c_int, '\x00')) {
                        (blk: {
                            const ref = &s;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk tmp;
                        }).* = '\n';
                        s.* = '\x00';
                    } else {
                        (blk: {
                            const ref = &s;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk tmp;
                        }).* = ' ';
                        s.* = '\n';
                    }
                }
            }
        }
    }
}
pub fn prog_lex() callconv(.c) c_int {
    var n: c_int = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    const static_local_deferred_if = struct {
        var deferred_if: c_int = 0;
    };
    _ = &static_local_deferred_if;
    xxlval = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 77)));
    xxlval.*.lnr = p_lnr;
    yytext[@as(c_int, 0)] = '\x00';
    if (static_local_deferred_if.deferred_if != 0) {
        xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen("if") +% @as(usize, 1), 78)));
        _ = strcpy(xxlval.*.s, "if");
        xxlval.*.typ = 261;
        static_local_deferred_if.deferred_if = 0;
    } else while (true) {
        n = fgetc(pfd);
        if (n == @as(c_int, '\n')) {
            p_lnr += 1;
            xxlval.*.lnr += 1;
        }
        if (isspace(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) {
            continue;
        }
        if (isdigit(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) {
            {
                i = 0;
                while ((isdigit(@as(uchar,
        @bitCast(@as(i8, @truncate(n)))))
        != 0) or (n == @as(c_int, '.')))
        : (i += 1) {
                    yytext[@bitCast(@as(isize, @intCast(i)))] = @bitCast(@as(i8, @truncate(n)));
                    n = fgetc(pfd);
                }
            }
            _ = ungetc(n, pfd);
            yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
            if (@as(?*anyopaque,
        @ptrCast(@alignCast(strchr(yytext,
        '.')))) != @as(?*anyopaque, null))
        {
                xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen(yytext) +% @as(usize, 1), 78)));
                _ = strcpy(xxlval.*.s, yytext);
                xxlval.*.typ = 259;
            } else {
                xxlval.*.val = atoi(yytext);
                xxlval.*.typ = 258;
            }
        } else if (isalpha(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) {
            {
                i = 0;
                while ((isalnum(@as(uchar,
        @bitCast(@as(i8, @truncate(n)))))
        != 0) or (n == @as(c_int, '_')))
        : (i += 1) {
                    yytext[@bitCast(@as(isize, @intCast(i)))] = @bitCast(@as(i8, @truncate(n)));
                    n = fgetc(pfd);
                }
            }
            _ = ungetc(n, pfd);
            yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
            if (strcmp(yytext, "elif") == @as(c_int, 0)) {
                _ = strcpy(yytext, "else");
                static_local_deferred_if.deferred_if += 1;
            }
            xxlval.*.s = @ptrCast(@alignCast(emalloc(strlen(yytext) +% @as(usize, 1), 78)));
            _ = strcpy(xxlval.*.s, yytext);
            xxlval.*.typ = 260;
            {
                i = 0;
                while (key[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
                    if (strcmp(yytext, key[@bitCast(@as(isize, @intCast(i)))].s) == @as(c_int, 0)) {
                        xxlval.*.typ = key[@bitCast(@as(isize, @intCast(i)))].t;
                        break;
                    }
                }
            }
        } else {
            if (n == @as(c_int, '#')) {
                n = fgetc(pfd);
                if ((n == @as(c_int, '\n')) or (n == @as(c_int, '\r'))) {
                    p_lnr += 1;
                    xxlval.*.lnr += 1;
                    continue;
                }
                if ((n == @as(c_int,
        '#')) or (isspace(@as(uchar, @bitCast(@as(i8,
        @truncate(n))))) != 0)) {
                    while ((blk: {
                        const tmp = fgetc(pfd);
                        n = tmp;
                        break :blk tmp;
                    }) != @as(c_int, '\n')) {
                        if (n == -@as(c_int, 1)) {
                            break;
                        }
                    }
                    p_lnr += 1;
                    xxlval.*.lnr += 1;
                    continue;
                }
                _ = ungetc(n, pfd);
                xxlval.*.typ = '#';
                break;
            }
            blk: {
                switch (n) {
                    @as(c_int, '\\') => {
                        xxlval.*.typ = fgetc(pfd);
                        break :blk;
                    },
                    @as(c_int, '"') => {
                        string();
                        break :blk;
                    },
                    @as(c_int, '>') => {
                        n = fgetc(pfd);
                        blk_1: {
                            switch (n) {
                                @as(c_int, '=') => {
                                    xxlval.*.typ = 372;
                                    break :blk_1;
                                },
                                @as(c_int, '>') => {
                                    xxlval.*.typ = 375;
                                    break :blk_1;
                                },
                                else => {
                                    xxlval.*.typ = 370;
                                    _ = ungetc(n, pfd);
                                    break :blk_1;
                                },
                            }
                        }
                        break :blk;
                    },
                    @as(c_int, '<') => {
                        n = fgetc(pfd);
                        blk_1: {
                            switch (n) {
                                @as(c_int, '=') => {
                                    xxlval.*.typ = 373;
                                    break :blk_1;
                                },
                                @as(c_int, '<') => {
                                    xxlval.*.typ = 374;
                                    break :blk_1;
                                },
                                else => {
                                    xxlval.*.typ = 371;
                                    _ = ungetc(n, pfd);
                                    break :blk_1;
                                },
                            }
                        }
                        break :blk;
                    },
                    @as(c_int, '=') => {
                        expect('=', 368, n);
                        break :blk;
                    },
                    @as(c_int, '!') => {
                        expect('=', 369, n);
                        break :blk;
                    },
                    @as(c_int, '*') => {
                        expect('*', 376, n);
                        break :blk;
                    },
                    @as(c_int, '|') => {
                        expect('|', 363, 365);
                        break :blk;
                    },
                    @as(c_int, '&') => {
                        expect('&', 364, 366);
                        break :blk;
                    },
                    @as(c_int, '+') => {
                        expect('+', 378, n);
                        break :blk;
                    },
                    @as(c_int, '-') => {
                        expect('-', 379, n);
                        break :blk;
                    },
                    else => {
                        xxlval.*.typ = n;
                        break :blk;
                    },
                }
            }
        }
        break;
    }
    return xxlval.*.typ;
}
pub fn tok2txt(arg_t: [*c]Lextok, arg_x: [*c]FILE) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    var i: c_int = undefined;
    _ = &i;
    var buf: [1024]u8 = undefined;
    _ = &buf;
    var s: [*c]u8 = undefined;
    _ = &s;
    if (!(t != null) or !(x != null)) {
        return;
    }
    if ((x != __acrt_iob_func(1)) and (x != __acrt_iob_func(2))) {
        _ = fprintf(x, "N%d:%d: ", t.*.tag, t.*.lnr);
    }
    {
        i = 0;
        while (key[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
            if (t.*.typ == key[@bitCast(@as(isize, @intCast(i)))].t) {
                _ = fprintf(x, "%s", key[@bitCast(@as(isize, @intCast(i)))].s);
                break;
            }
        }
    }
    if (!(t.*.s != null)) {
        t.*.s = @as([*c]u8, @constCast("?"));
    }
    if ((t.*.typ == @as(c_int, 260)) or (t.*.typ == @as(c_int, 259))) {
        _ =
        strncpy(@ptrCast(@alignCast(&buf)),
        t.*.s, @sizeOf(@TypeOf(buf)) -% @as(c_ulonglong,
        1));
        buf[@intCast(@sizeOf(@TypeOf(buf)) -% @as(c_ulonglong, 1))] = '\x00';
        {
            s = @ptrCast(@alignCast(&buf));
            while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
                if (@as(c_int, s.*) == @as(c_int, '\n')) {
                    s.* = ' ';
                }
            }
        }
        _ = fprintf(x, " %s", @as([*c]u8, @ptrCast(@alignCast(&buf))));
    } else if (t.*.typ == @as(c_int, 258)) {
        _ = fprintf(x, " %d", t.*.val);
    } else if (t.*.typ == @as(c_int, 282)) {
        _ = fprintf(x, "  %s()", t.*.lft.*.s);
    } else {
        if (!(key[@bitCast(@as(isize, @intCast(i)))].s != null)) {
            {
                i = 0;
                while (ops[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
                    if (t.*.typ == ops[@bitCast(@as(isize, @intCast(i)))].t) {
                        break;
                    }
                }
            }
            if (ops[@bitCast(@as(isize, @intCast(i)))].s != null) {
                _ = fprintf(x, "%s", ops[@bitCast(@as(isize, @intCast(i)))].s);
            } else if (isprint(t.*.typ) != 0) {
                if ((((t.*.typ ==
        @as(c_int, '#')) or (t.*.typ == @as(c_int,
        '@'))) and (t.*.rgt != null)) and
        (t.*.rgt.*.s != null)) {
                    _ = fprintf(x, "%s", t.*.rgt.*.s);
                } else {
                    _ = fprintf(x, "'%c'", t.*.typ);
                }
            } else {
                _ = fprintf(x, "%d", t.*.typ);
            }
        }
    }
    if ((x == __acrt_iob_func(1)) or (x == __acrt_iob_func(2))) {
        _ = fprintf(x, "\n");
    }
}
pub fn draw_ast(arg_t: [*c]Lextok, arg_x: [*c]FILE) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    if (!(t != null) or (@as(c_int, t.*.tag) != 0)) {
        return;
    }
    t.*.tag = @bitCast(@as(c_short, @truncate(blk: {
        const ref = &p_seq;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    })));
    _ = fprintf(x, "n%d [label=\"", t.*.tag);
    tok2txt(t, x);
    _ = fprintf(x, "\"];\n");
    if (t.*.lft != null) {
        draw_ast(t.*.lft, x);
        _ = fprintf(x, "n%d -> n%d [label=L];\n", t.*.tag, t.*.lft.*.tag);
    }
    if (t.*.rgt != null) {
        draw_ast(t.*.rgt, x);
        _ = fprintf(x, "n%d -> n%d [label=R];\n", t.*.tag, t.*.rgt.*.tag);
    }
}
pub fn opt_fsm(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 8)) != 0)) {
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 8))));
    }
    while ((t.*.a != null) and (t.*.a.*.typ == @as(c_int, 271))) {
        t.*.a = t.*.a.*.a;
    }
    while ((t.*.b != null) and (t.*.b.*.typ == @as(c_int, 271))) {
        t.*.b = t.*.b.*.a;
    }
    while (((t.*.a != null) and (t.*.a.*.typ == @as(c_int, ';'))) and !(t.*.a.*.b != null)) {
        t.*.a = t.*.a.*.a;
    }
    opt_fsm(t.*.a);
    opt_fsm(t.*.b);
}
pub fn draw_fsm(arg_t: [*c]Lextok, arg_x: [*c]FILE) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 4)) != 0)) {
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 4))));
    }
    if (!(@as(c_int, t.*.tag) != 0)) {
        t.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
    }
    _ = fprintf(x, "n%d [label=\"", t.*.tag);
    tok2txt(t, x);
    _ = fprintf(x, "\"];\n");
    if ((t.*.typ == @as(c_int, 276)) or (t.*.typ == @as(c_int, 275))) {
        return;
    }
    if (t.*.typ == @as(c_int, 282)) {
        if (t.*.c != null) {
            draw_fsm(t.*.c, x);
            _ = fprintf(x, "n%d -> n%d [label=nxt];\n", t.*.tag, t.*.c.*.tag);
        }
        return;
    }
    if (t.*.a != null) {
        draw_fsm(t.*.a, x);
        _ = fprintf(x, "n%d -> n%d [label=nxt];\n", t.*.tag, t.*.a.*.tag);
    }
    if (t.*.b != null) {
        draw_fsm(t.*.b, x);
        _ = fprintf(x, "n%d -> n%d [label=else];\n", t.*.tag, t.*.b.*.tag);
    }
}
pub fn dump_graph(arg_fd: [*c]FILE, arg_t: [*c]Lextok, arg_tag: [*c]u8) callconv(.c) void {
    var fd = arg_fd;
    _ = &fd;
    var t = arg_t;
    _ = &t;
    var tag = arg_tag;
    _ = &tag;
    var i: c_int = undefined;
    _ = &i;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 16)) != 0)) {
        _ = fprintf(fd, "N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(t))));
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 16))));
    }
    if (((t != null) and (t.*.s != null)) and (strchr(t.*.s, '\n') != null)) {
        if (@as(c_int, t.*.s[@as(c_int, 0)]) != @as(c_int, '\n')) {
            _ =
        fprintf(fd, "N%p [label=\"%s %d %c..<nl> ",
        @as(?*anyopaque, @ptrCast(@alignCast(t))),
        tag, if (t != null) t.*.typ else
        -@as(c_int, 1), t.*.s[@as(c_int,
        0)]);
        } else {
            _ =
        fprintf(fd, "N%p [label=\"%s %d %s ",
        @as(?*anyopaque, @ptrCast(@alignCast(t))),
        tag, if (t != null) t.*.typ else
        -@as(c_int, 1), @as([*c]u8, @constCast("...<nl>")));
        }
    } else {
        _ =
        fprintf(fd, "N%p [label=\"%s %d %s ",
        @as(?*anyopaque, @ptrCast(@alignCast(t))),
        tag, if (t != null) t.*.typ else
        -@as(c_int, 1), if ((t != null) and
        (t.*.s != null)) t.*.s else @as([*c]u8,
        @constCast("")));
    }
    {
        i = 0;
        while (key[@bitCast(@as(isize, @intCast(i)))].s != null) : (i += 1) {
            if (t.*.typ == key[@bitCast(@as(isize, @intCast(i)))].t) {
                _ = fprintf(fd, "%s", key[@bitCast(@as(isize, @intCast(i)))].s);
                break;
            }
        }
    }
    blk: {
        switch (t.*.typ) {
            @as(c_int, 258) => {
                _ = fprintf(fd, "NR %d", t.*.val);
                break :blk;
            },
            @as(c_int, 368) => {
                _ = fprintf(fd, "EQ");
                break :blk;
            },
            @as(c_int, 373) => {
                _ = fprintf(fd, "<=");
                break :blk;
            },
            @as(c_int, 372) => {
                _ = fprintf(fd, ">=");
                break :blk;
            },
            @as(c_int, 371) => {
                _ = fprintf(fd, "<");
                break :blk;
            },
            @as(c_int, 370) => {
                _ = fprintf(fd, ">");
                break :blk;
            },
            @as(c_int, '.') => {
                _ = fprintf(fd, ".");
                break :blk;
            },
            @as(c_int, ';') => {
                _ = fprintf(fd, ";");
                break :blk;
            },
            @as(c_int, '=') => {
                _ = fprintf(fd, "=");
                break :blk;
            },
            @as(c_int, 270) => {
                _ = fprintf(fd, "arg");
                break :blk;
            },
            @as(c_int, 259) => {
                _ = fprintf(fd, "str");
                break :blk;
            },
            @as(c_int, 271) => {
                _ = fprintf(fd, "skip");
                break :blk;
            },
            @as(c_int, 262) => {
                _ = fprintf(fd, "if2");
                break :blk;
            },
            @as(c_int, 261) => {
                _ = fprintf(fd, "if");
                break :blk;
            },
            @as(c_int, 272) => {
                _ = fprintf(fd, "goto");
                break :blk;
            },
            else => {},
        }
    }
    _ = fprintf(fd, "\" shape=box];\n");
    if (t.*.lft != null) {
        _ =
        fprintf(fd, "N%p -> N%p;\n", @as(?*anyopaque,
        @ptrCast(@alignCast(t))), @as(?*anyopaque,
        @ptrCast(@alignCast(t.*.lft))));
        dump_graph(fd, t.*.lft, @as([*c]u8, @constCast("L")));
    }
    if (t.*.rgt != null) {
        _ =
        fprintf(fd, "N%p -> N%p;\n", @as(?*anyopaque,
        @ptrCast(@alignCast(t))), @as(?*anyopaque,
        @ptrCast(@alignCast(t.*.rgt))));
        dump_graph(fd, t.*.rgt, @as([*c]u8, @constCast("R")));
    }
}
pub fn fix_while(arg_t: [*c]Lextok) callconv(.c) [*c]Lextok {
    var t = arg_t;
    _ = &t;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 1)) != 0)) {
        return t;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
    }
    t.*.lft = fix_while(t.*.lft);
    t.*.rgt = fix_while(t.*.rgt);
    if (t.*.typ == @as(c_int, 265)) {
        var d: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &d;
        var e: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &e;
        var f: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &f;
        var g: [*c]Lextok = @ptrCast(@alignCast(emalloc(@sizeOf(Lextok), 79)));
        _ = &g;
        d.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        d.*.lnr = t.*.lnr;
        d.*.typ = ';';
        e.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        e.*.lnr = t.*.lnr;
        e.*.typ = 271;
        f.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        f.*.lnr = t.*.lnr;
        f.*.typ = 0;
        g.*.tag = @bitCast(@as(c_short, @truncate(blk: {
            const ref = &p_seq;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })));
        g.*.lnr = t.*.lnr;
        g.*.typ = ';';
        {
            const ref = &d.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        {
            const ref = &e.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        {
            const ref = &g.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        d.*.lft = t;
        d.*.rgt = e;
        t.*.typ = 262;
        t.*.a = g;
        g.*.lft = t.*.rgt;
        g.*.rgt = t;
        t.*.rgt = f;
        f.*.lft = g;
        {
            const ref = &f.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 1))));
        }
        return d;
    }
    if (t.*.typ == @as(c_int, 261)) {
        t.*.a = t.*.rgt.*.lft;
        t.*.b = t.*.rgt.*.rgt;
    }
    return t;
}
pub fn add_fct(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    var f: [*c]Function = undefined;
    _ = &f;
    _ = !!((t.*.lft != null) and (t.*.rgt != null)) or ((blk: {
        _assert("t->lft && t->rgt", "cobra_prog.y", 1567);
        break :blk 0;
    }) != 0);
    f = @ptrCast(@alignCast(emalloc(@sizeOf(Function), 80)));
    f.*.nm = t.*.lft.*.lft;
    f.*.formal = t.*.lft.*.rgt;
    f.*.body = t.*.rgt;
    f.*.nxt = functions;
    functions = f;
}
pub fn map_var(arg_ref_p: [*c][*c]Prim,
arg_name: [*c]Lextok, arg_expr: [*c]Lextok,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var name = arg_name;
    _ = &name;
    var expr = arg_expr;
    _ = &expr;
    _ = &ix;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!(name.*.typ == @as(c_int, 260)) or ((blk: {
        _assert("name->typ == NAME", "cobra_prog.y", 1584);
        break :blk 0;
    }) != 0);
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 1585);
        break :blk 0;
    }) != 0);
    Cdepth[@bitCast(@as(isize, @intCast(ix)))] -= 1;
    eval_prog(ref_p, expr, &tmp, ix);
    Cdepth[@bitCast(@as(isize, @intCast(ix)))] += 1;
    if ((expr.*.typ == @as(c_int, 260)) and (is_aname(expr.*.s, ix) != 0)) {
        _ = fprintf(__acrt_iob_func(2), "error: the basename of an associative " ++
        "array (%s) cannot be passed as a parameter\n", expr.*.s);
        show_error(__acrt_iob_func(2), expr.*.lnr);
    }
    n = mk_var(name.*.s, @bitCast(tmp.rtyp), ix);
    if (n.*.cdepth == @as(c_int, 0)) {
        _ = fprintf(__acrt_iob_func(2), "error: parameter name '%s' clashes with " ++
        "a global variable named '%s'\n", n.*.nm, n.*.nm);
    }
    if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
        _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
            _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 1605);
            break :blk 0;
        }) != 0);
        _ =
        printf("level %d, created parameter %s of type: ",
        Cdepth[@bitCast(@as(isize, @intCast(ix)))],
        name.*.s);
        what_type(__acrt_iob_func(1), tmp.rtyp);
        _ = printf(": ");
    }
    blk: {
        switch (tmp.rtyp) {
            @as(Renum, VAL) => {
                n.*.v = tmp.val;
                if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
                    _ = printf("%f\n", tmp.val);
                }
                break :blk;
            },
            @as(Renum, STR) => {
                n.*.s = tmp.s;
                if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
                    _ = printf("%s\n", tmp.s);
                }
                break :blk;
            },
            @as(Renum, PTR) => {
                if (tmp.ptr != null) {
                    n.*.pm = tmp.ptr;
                } else {
                    n.*.pm = &none;
                    n.*.pm.*.seq = 0;
                }
                if ((sep[@bitCast(@as(isize,
        @intCast(ix)))].Verbose > @as(c_int,
        1)) and (n.*.pm.*.fnm != null)) {
                    _ = printf("%s:%d\n", n.*.pm.*.fnm, n.*.pm.*.lnr);
                }
                break :blk;
            },
            else => {
                _ =
        fprintf(__acrt_iob_func(2), "line %d: error: unknown type for %s\n",
        name.*.lnr, name.*.s);
                break :blk;
            },
        }
    }
}
pub fn set_actuals(arg_ref_p: [*c]
[*c]Prim, arg_fnm: [*c]const u8,
arg_formal: [*c]Lextok, arg_actual:
[*c]Lextok, ix: c_int) callconv(.c)
void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var fnm = arg_fnm;
    _ = &fnm;
    var formal = arg_formal;
    _ = &formal;
    var actual = arg_actual;
    _ = &actual;
    _ = &ix;
    if (!(formal != null) or !(actual != null)) {
        if (formal != null) {
            _ = fprintf(__acrt_iob_func(2), "error: %s(): missing parameter(s)\n", fnm);
        } else if (actual != null) {
            _ = fprintf(__acrt_iob_func(2), "error: %s(): too many parameters\n", fnm);
        }
        return;
    }
    if ((formal.*.lft != null) and (actual.*.lft != null)) {
        set_actuals(ref_p, fnm, formal.*.lft, actual.*.lft, ix);
    }
    if (formal.*.rgt != null) {
        if (actual.*.rgt != null) {
            map_var(ref_p, formal.*.rgt, actual.*.rgt, ix);
        } else {
            _ = fprintf(__acrt_iob_func(2), "error: actual parameter for %s() missing\n", fnm);
            show_error(__acrt_iob_func(2), formal.*.rgt.*.lnr);
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        }
    } else {
        {
            map_var(ref_p, formal, actual, ix);
        }
    }
}
pub fn find_fct(arg_t: [*c]Lextok, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var t = arg_t;
    _ = &t;
    var ix = arg_ix;
    _ = &ix;
    var f: [*c]Function = undefined;
    _ = &f;
    _ = !!(((t != null) and (t.*.lft != null)) and (t.*.lft.*.s != null)) or ((blk: {
        _assert("t && t->lft && t->lft->s", "cobra_prog.y", 1701);
        break :blk 0;
    }) != 0);
    {
        f = functions;
        while (f != null) : (f = f.*.nxt) {
            if (strcmp(f.*.nm.*.s, t.*.lft.*.s) == @as(c_int, 0)) {
                t.*.f = f;
                t.*.a = f.*.body;
                if ((t.*.a.*.typ == @as(c_int, 262)) and !(t.*.a.*.rgt.*.rgt != null)) {
                    t.*.a.*.rgt.*.rgt = new_lex(302, null, null);
                }
                if (!(f.*.has_fsm != 0)) {
                    var prev_fct: [*c]Lextok = in_fct_def;
                    _ = &prev_fct;
                    f.*.has_fsm += 1;
                    in_fct_def = t.*.lft;
                    mk_fsm(f.*.body, ix);
                    in_fct_def = prev_fct;
                    in_fct_def = null;
                }
                break;
            }
        }
    }
    if (!(f != null)) {
        _ =
        fprintf(__acrt_iob_func(2), "line %d: error: no such function '%s'\n",
        t.*.lnr, t.*.lft.*.s);
    }
}
pub fn mk_fsm(arg_t: [*c]Lextok, ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var t = arg_t;
    _ = &t;
    _ = &ix;
    var b: [*c]Block = undefined;
    _ = &b;
    if (!(t != null) or ((@as(c_int, t.*.visit) & @as(c_int, 2)) != 0)) {
        return;
    }
    {
        const ref = &t.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 2))));
    }
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 1740);
        break :blk 0;
    }) != 0);
    blk: {
        switch (t.*.typ) {
            @as(c_int, 282) => {
                if (!(t.*.c != null) and (block[@bitCast(@as(isize, @intCast(ix)))] != null)) {
                    t.*.c = block[@bitCast(@as(isize, @intCast(ix)))].*.leave;
                }
                push_context(null, t.*.c, ix, 0);
                block[@bitCast(@as(isize, @intCast(ix)))].*.btyp = 282;
                find_fct(t, ix);
                _ = pop_context(ix, 0);
                break :blk;
            },
            @as(c_int, ';') => {
                t.*.a = t.*.lft;
                push_context(t.*.lft, t.*.rgt, ix, 0);
                mk_fsm(t.*.lft, ix);
                _ = pop_context(ix, 0);
                mk_fsm(t.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 261), @as(c_int, 262) => {
                t.*.a = t.*.rgt.*.lft;
                t.*.b = t.*.rgt.*.rgt;
                if (!(t.*.b != null) and (block[@bitCast(@as(isize, @intCast(ix)))] != null)) {
                    t.*.b = block[@bitCast(@as(isize, @intCast(ix)))].*.leave;
                }
                mk_fsm(t.*.rgt.*.lft, ix);
                mk_fsm(t.*.rgt.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 263) => {
                t.*.a = t.*.rgt;
                mk_fsm(t.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 265) => {
                mk_fsm(t.*.rgt, ix);
                break :blk;
            },
            @as(c_int, 274) => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                while ((b != null) and (b.*.btyp != @as(c_int, 262))) {
                    b = b.*.nxt;
                }
                if (!(b != null)) {
                    _ =
        fprintf(__acrt_iob_func(2), "error:%d: continue outside while-loop\n",
        t.*.lnr);
                    t.*.a = new_lex(275, null, null);
                    break :blk;
                }
                t.*.a = b.*.enter;
                t.*.b = null;
                break :blk;
            },
            @as(c_int, 273) => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                while ((b != null) and (b.*.btyp != @as(c_int, 262))) {
                    b = b.*.nxt;
                }
                if (!(b != null)) {
                    _ =
        fprintf(__acrt_iob_func(2), "error:%d: break outside while-loop\n",
        t.*.lnr);
                    {
                        b = block[@bitCast(@as(isize, @intCast(ix)))];
                        while (b != null) : (b = b.*.nxt) {
                            _ =
        printf("\t%d - %2d,%2d\n", b.*.btyp,
        if (b.*.enter != null) @as(c_int,
        b.*.enter.*.tag) else @as(c_int,
        0), if (b.*.leave != null) @as(c_int,
        b.*.leave.*.tag) else @as(c_int,
        0));
                        }
                    }
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    t.*.a = new_lex(275, null, null);
                    break :blk;
                }
                t.*.a = b.*.leave;
                t.*.b = null;
                break :blk;
            },
            @as(c_int, 272) => {
                t.*.a = find_label(t.*.lft.*.s);
                if (!(t.*.a != null)) {
                    t.*.a = new_lex(275, null, null);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    show_error(__acrt_iob_func(2), t.*.lnr);
                }
                t.*.b = null;
                break :blk;
            },
            @as(c_int, 281) => {
                t.*.a = t.*.c;
                break :blk;
            },
            @as(c_int, 302) => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                while ((b != null) and (b.*.btyp != @as(c_int, 282))) {
                    b = b.*.nxt;
                }
                t.*.a = if (b != null) b.*.leave else @as([*c]Lextok, null);
                t.*.b = null;
                break :blk;
            },
            else => {
                b = block[@bitCast(@as(isize, @intCast(ix)))];
                if (!(b != null)) {
                    t.*.a = blk_1: {
                        const tmp = @as([*c]Lextok, null);
                        t.*.b = tmp;
                        break :blk_1 tmp;
                    };
                    break :blk;
                }
                if (b.*.btyp == @as(c_int, 265)) {
                    t.*.a = b.*.enter;
                } else {
                    t.*.a = b.*.leave;
                }
                break :blk;
            },
        }
    }
}
pub fn xxerror(arg_s: [*c]const u8) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    _ = printf("line %d: %s ", p_lnr, s);
    if (xxlval != null) {
        if (xxlval.*.typ == -@as(c_int, 1)) {
            _ = printf("near EOF\n");
        } else {
            tok2txt(xxlval, __acrt_iob_func(1));
        }
    } else {
        _ = printf("near '%s'\n", yytext);
    }
    sep[@as(c_int, 0)].T_stop += 1;
}
pub fn xxlex() callconv(.c) c_int {
    var n: c_int = prog_lex();
    _ = &n;
    if (p_debug == @as(c_int, 1)) {
        tok2txt(xxlval, __acrt_iob_func(1));
    }
    return n;
}
pub fn eval_eq(arg_eq: c_int, arg_a: [*c]Rtype, arg_rv: [*c]Rtype) callconv(.c) void {
    var eq = arg_eq;
    _ = &eq;
    var a = arg_a;
    _ = &a;
    var rv = arg_rv;
    _ = &rv;
    if (a.*.rtyp != rv.*.rtyp) {
        if ((((a.*.rtyp == @as(Renum,
        VAL)) and (rv.*.rtyp == @as(Renum,
        STR))) and (rv.*.s != null)) and
        (isdigit(@as(uchar, rv.*.s[@as(c_int,
        0)])) != 0)) {
            rv.*.rtyp = VAL;
            rv.*.val = @floatCast(atof(rv.*.s));
        } else if ((((rv.*.rtyp ==
        @as(Renum, VAL)) and (a.*.rtyp ==
        @as(Renum, STR))) and (a.*.s != null))
        and (isdigit(@as(uchar, a.*.s[@as(c_int,
        0)])) != 0)) {
            a.*.rtyp = VAL;
            a.*.val = @floatCast(atof(a.*.s));
        } else {
            rv.*.rtyp = VAL;
            rv.*.val = @floatFromInt(if (eq != 0) @as(c_int, 0) else @as(c_int, 1));
            return;
        }
    }
    rv.*.rtyp = VAL;
    blk: {
        switch (a.*.rtyp) {
            @as(Renum, STR) => {
                if (!(a.*.s != null)) {
                    a.*.s = @as([*c]u8, @constCast(""));
                }
                if (((((@as(c_int,
        a.*.s[@as(c_int, 0)]) == @as(c_int,
        '\\')) and (@as(c_int, a.*.s[@as(c_int,
        1)]) == @as(c_int, '\x00'))) and
        (@as(c_int, rv.*.s[@as(c_int, 0)])
        == @as(c_int, '\\'))) and (@as(c_int,
        rv.*.s[@as(c_int, 1)]) == @as(c_int,
        '\\'))) and (@as(c_int, rv.*.s[@as(c_int,
        2)]) == @as(c_int, '\x00'))) {
                    rv.*.val = @floatFromInt(if (eq != 0) @as(c_int, 1) else @as(c_int, 0));
                    break :blk;
                }
                if (eq != 0) {
                    rv.*.val = @floatFromInt(@intFromBool(strcmp(a.*.s, rv.*.s) == @as(c_int, 0)));
                } else {
                    rv.*.val = @floatFromInt(@intFromBool(strcmp(a.*.s, rv.*.s) != @as(c_int, 0)));
                }
                break :blk;
            },
            @as(Renum, VAL) => {
                if (eq != 0) {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.val == rv.*.val));
                } else {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.val != rv.*.val));
                }
                break :blk;
            },
            @as(Renum, PTR) => {
                if (eq != 0) {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.ptr == rv.*.ptr));
                } else {
                    rv.*.val = @floatFromInt(@intFromBool(a.*.ptr != rv.*.ptr));
                }
                break :blk;
            },
            else => {
                xxerror("bad eq/ne types");
                break :blk;
            },
        }
    }
}
pub export fn what_type(arg_fd: [*c]FILE, arg_t: Renum) void {
    var fd = arg_fd;
    _ = &fd;
    var t = arg_t;
    _ = &t;
    blk: {
        switch (t) {
            @as(Renum, VAL) => {
                _ = fprintf(fd, "number");
                break :blk;
            },
            @as(Renum, STR) => {
                _ = fprintf(fd, "string");
                break :blk;
            },
            @as(Renum, PTR) => {
                _ = fprintf(fd, "pointer");
                break :blk;
            },
            @as(Renum, STP) => {
                _ = fprintf(fd, "stop");
                break :blk;
            },
            @as(Renum, PRCD) => {
                _ = fprintf(fd, "proceed");
                break :blk;
            },
            else => {
                _ = fprintf(fd, "-unknown-");
                break :blk;
            },
        }
    }
}
pub fn set_var(arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 1984);
        break :blk 0;
    }) != 0);
    if (!(q.*.typ == @as(c_int, 260))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lnr, @as([*c]u8, @constCast("set_var")),
        @as([*c]u8, @constCast("q->typ == NAME")));
        tok2txt(q, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    n = mk_var(q.*.s, @bitCast(rv.*.rtyp), ix);
    if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = n.*.rtyp;
    }
    if (n.*.rtyp != rv.*.rtyp) {
        if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
            _ =
        fprintf(__acrt_iob_func(2), "\nline %d: warning: type coercion '%s'",
        q.*.lnr, q.*.s);
            _ = fprintf(__acrt_iob_func(2), " from ");
            what_type(__acrt_iob_func(2), n.*.rtyp);
            _ = fprintf(__acrt_iob_func(2), " to ");
            what_type(__acrt_iob_func(2), rv.*.rtyp);
            _ = fprintf(__acrt_iob_func(2), "\n");
        }
        n.*.rtyp = rv.*.rtyp;
    }
    if (rv.*.rtyp == n.*.rtyp) {
        blk: {
            switch (n.*.rtyp) {
                @as(Renum, STR) => {
                    n.*.s = rv.*.s;
                    break :blk;
                },
                @as(Renum, VAL) => {
                    n.*.v = rv.*.val;
                    break :blk;
                },
                @as(Renum, PTR) => {
                    if (rv.*.ptr != null) {
                        n.*.pm = rv.*.ptr;
                    } else {
                        n.*.pm = &none;
                        n.*.pm.*.seq = 0;
                    }
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
        return;
    }
    _ = fprintf(__acrt_iob_func(2), "line %d: error: variable '%s' has type '", q.*.lnr, q.*.s);
    what_type(__acrt_iob_func(2), n.*.rtyp);
    _ = fprintf(__acrt_iob_func(2), "' not '");
    what_type(__acrt_iob_func(2), rv.*.rtyp);
    _ = fprintf(__acrt_iob_func(2), "'\n");
    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
    rv.*.rtyp = STP;
}
pub fn get_var(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) [*c]Var_nm
{
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var n: [*c]Var_nm = null;
    _ = &n;
    var tmp: Rtype = undefined;
    _ = &tmp;
    if (q != null) {
        _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
            _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 2041);
            break :blk 0;
        }) != 0);
        if (q.*.typ == @as(c_int, 260)) {
            if (q.*.core != null) {
                eval_prog(ref_p, q.*.core, &tmp, ix);
                _ = !!(tmp.rtyp == @as(Renum, VAL)) or ((blk: {
                    _assert("tmp.rtyp == VAL", "cobra_prog.y", 2046);
                    break :blk 0;
                }) != 0);
                n =
        check_var(q.*.s, __zibra_cast: {
        const __zibra_value = tmp.val; break
        :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; });
            } else {
                if (q.*.s != null) {
                    n = mk_var(q.*.s, 0, ix);
                } else {
                    return n;
                }
            }
            rv.*.rtyp = n.*.rtyp;
        } else {
            if (((q.*.typ == @as(c_int,
        '[')) and (q.*.lft != null)) and
        (q.*.lft.*.typ == @as(c_int, 260)))
        {
                const static_local_vtmp = struct {
                    var vtmp: Var_nm = @import("std").mem.zeroes(Var_nm);
                };
                _ = &static_local_vtmp;
                eval_prog(ref_p, q, rv, ix);
                if (rv.*.rtyp == @as(Renum, PTR)) {
                    _ = memset(@ptrCast(@alignCast(&static_local_vtmp.vtmp)), 0, @sizeOf(Var_nm));
                    static_local_vtmp.vtmp.rtyp = PTR;
                    static_local_vtmp.vtmp.pm = rv.*.ptr;
                    static_local_vtmp.vtmp.nm = "noname";
                    return &static_local_vtmp.vtmp;
                } else {
                    const static_local_notoken = struct {
                        var notoken: Prim = @import("std").mem.zeroes(Prim);
                    };
                    _ = &static_local_notoken;
                    _ =
        memset(@ptrCast(@alignCast(&static_local_notoken.notoken)),
        0, @sizeOf(Prim));
                    static_local_vtmp.vtmp.rtyp = PTR;
                    static_local_vtmp.vtmp.pm = &static_local_notoken.notoken;
                    static_local_vtmp.vtmp.nm = "nothing";
                    return &static_local_vtmp.vtmp;
                }
            }
            if ((((q.*.lft != null)
        and (q.*.lft.*.typ == @as(c_int,
        260))) and (q.*.rgt != null)) and
        ((q.*.rgt.*.typ == @as(c_int, 300))
        or (q.*.rgt.*.typ == @as(c_int, 295))))
        {
                return get_var(ref_p, q.*.lft, rv, ix);
            }
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
            }
            _ =
        fprintf(__acrt_iob_func(2), "line %d: unexpected variable type %d, in ",
        q.*.lnr, q.*.typ);
            tok2txt(q, __acrt_iob_func(2));
            show_error(__acrt_iob_func(2), q.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        }
    }
    return n;
}
pub fn split(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    var c: Rtype = undefined;
    _ = &c;
    if (strlen(q.*.s) != @as(usize, 1)) {
        _ = fprintf(__acrt_iob_func(2), "error: split argument '%s' is not a " ++
        "single character\n", q.*.s);
        rv.*.rtyp = STP;
        return;
    }
    _ = !!((q.*.lft != null) and (q.*.rgt != null)) or ((blk: {
        _assert("q->lft && q->rgt", "cobra_prog.y", 2124);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    eval_prog(ref_p, q.*.rgt, &b, ix);
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__acrt_iob_func(2), "error: 1st arg of split is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    if (q.*.rgt.*.typ != @as(c_int, 260)) {
        _ = fprintf(__acrt_iob_func(2), "error: 2nd arg of split is not a name " ++
        "%d, but %d\n", @as(c_int, 260), q.*.rgt.*.typ);
        rv.*.rtyp = STP;
        return;
    }
    rv.*.val = @floatFromInt(do_split(a.s, q.*.rgt.*.s, q.*.s, &c, ix));
    rv.*.rtyp = VAL;
}
pub fn gsub(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    var c: Rtype = undefined;
    _ = &c;
    var cnt: c_int = 0;
    _ = &cnt;
    var p: [*c]u8 = undefined;
    _ = &p;
    var r: [*c]u8 = undefined;
    _ = &r;
    _ = !!((((q.*.lft != null) and
    (q.*.lft.*.lft != null)) and (q.*.lft.*.rgt
    != null)) and (q.*.rgt != null))
    or ((blk: {
        _assert("q->lft && q->lft->lft && q->lft->rgt && q->rgt", "cobra_prog.y", 2152);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft.*.lft, &a, ix);
    if ((a.rtyp != @as(Renum, STR)) or (strlen(a.s) == @as(usize, 0))) {
        _ = fprintf(__acrt_iob_func(2), "error: 1st arg of gsub is not a string, or empty\n");
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.lft.*.rgt, &b, ix);
    if (b.rtyp != @as(Renum, STR)) {
        _ = fprintf(__acrt_iob_func(2), "error: 2nd arg of gsub is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.rgt, &c, ix);
    if ((b.rtyp != @as(Renum, STR)) or (strlen(c.s) == @as(usize, 0))) {
        _ = fprintf(__acrt_iob_func(2), "error: 3rd arg of gsub is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    rv.*.rtyp = STR;
    p = c.s;
    while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strstr(p, a.s);
        r = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null)) {
        cnt += 1;
        p = r + strlen(a.s);
    }
    if (cnt == @as(c_int, 0)) {
        rv.*.s = c.s;
        return;
    }
    rv.*.s =
    @ptrCast(@alignCast(hmalloc((strlen(c.s)
    +% (@as(usize, @bitCast(@as(c_longlong,
    cnt))) *% (strlen(b.s) -% strlen(a.s))))
    +% @as(usize, 1), ix, 140)));
    p = c.s;
    while ((strlen(p) > @as(usize, 0)) and (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
        const tmp = strstr(p, a.s);
        r = tmp;
        break :blk tmp;
    }))) != @as(?*anyopaque, null))) {
        var d: c_int = r.*;
        _ = &d;
        r.* = '\x00';
        _ = strcat(rv.*.s, p);
        _ = strcat(rv.*.s, b.s);
        r.* = @bitCast(@as(i8, @truncate(d)));
        p = r + strlen(a.s);
    }
    if (strlen(p) > @as(usize, 0)) {
        _ = strcat(rv.*.s, p);
    }
}
pub fn strrstr(arg_haystack: [*c]const u8, arg_needle: [*c]const u8) callconv(.c) [*c]u8 {
    var haystack = arg_haystack;
    _ = &haystack;
    var needle = arg_needle;
    _ = &needle;
    var p: [*c]u8 = null;
    _ = &p;
    var q: [*c]u8 = undefined;
    _ = &q;
    while (true) {
        q = p;
        p = strstr(haystack, needle);
        if (!(p != null)) break;
    }
    return q;
}
pub fn do_common(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
arg_which: c_int, ix: c_int) callconv(.c)
void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var which = arg_which;
    _ = &which;
    _ = &ix;
    var a: Rtype = undefined;
    _ = &a;
    var ptr: [*c]u8 = undefined;
    _ = &ptr;
    if ((q.*.s == @as([*c]u8, @ptrFromInt(@as(usize,
    @intCast(@as(c_int, 0)))))) or (strlen(q.*.s)
    == @as(usize, 0))) {
        _ =
        fprintf(__acrt_iob_func(2), "error: %s bad argument '%s'\n",
        if (which == @as(c_int, 320)) @as(
        [*c]u8, @constCast("strstr")) else
        @as([*c]u8, @constCast("strrstr")),
        q.*.s);
        rv.*.rtyp = STP;
        return;
    }
    _ = !!((q.*.lft != null) and !(q.*.rgt != null)) or ((blk: {
        _assert("q->lft && !q->rgt", "cobra_prog.y", 2222);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__acrt_iob_func(2), "error: 1st arg of str[r]chr is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    if (which == @as(c_int, 320)) {
        ptr = strstr(a.s, q.*.s);
    } else {
        ptr = strrstr(a.s, q.*.s);
    }
    if (!(ptr != null)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
    } else {
        rv.*.val =
        @floatFromInt(@as(c_int, 1) + @as(c_int,
        @truncate(@divExact(@as(c_longlong,
        @bitCast(@intFromPtr(ptr) -% @intFromPtr(a.s))),
        @sizeOf(u8)))));
    }
    rv.*.rtyp = VAL;
}
pub fn do_strstr(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    do_common(ref_p, q, rv, 320, ix);
}
pub fn do_strrstr(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    do_common(ref_p, q, rv, 321, ix);
}
pub fn do_strcmp(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    _ = !!((q.*.lft != null) and (q.*.rgt != null)) or ((blk: {
        _assert("q->lft && q->rgt", "cobra_prog.y", 2260);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__acrt_iob_func(2), "error: 1st arg of strcmp is not a string\n");
        show_error(__acrt_iob_func(2), q.*.lnr);
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.rgt, &b, ix);
    if (b.rtyp != @as(Renum, STR)) {
        _ = fprintf(__acrt_iob_func(2), "error: 2nd arg of strcmp is not a string\n");
        show_error(__acrt_iob_func(2), q.*.lnr);
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        rv.*.rtyp = STP;
        return;
    }
    rv.*.rtyp = VAL;
    rv.*.val = @floatFromInt(strcmp(a.s, b.s));
}
pub fn substr(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var a: Rtype = undefined;
    _ = &a;
    var b: Rtype = undefined;
    _ = &b;
    var c: Rtype = undefined;
    _ = &c;
    _ = !!((q.*.lft != null) and (q.*.rgt != null)) or ((blk: {
        _assert("q->lft && q->rgt", "cobra_prog.y", 2288);
        break :blk 0;
    }) != 0);
    _ = !!((q.*.rgt.*.lft != null) and (q.*.rgt.*.rgt != null)) or ((blk: {
        _assert("q->rgt->lft && q->rgt->rgt", "cobra_prog.y", 2289);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft, &a, ix);
    eval_prog(ref_p, q.*.rgt.*.lft, &b, ix);
    eval_prog(ref_p, q.*.rgt.*.rgt, &c, ix);
    rv.*.rtyp = STR;
    rv.*.s = @as([*c]u8, @constCast("?"));
    if (a.rtyp != @as(Renum, STR)) {
        _ = fprintf(__acrt_iob_func(2), "error: 1st arg of substr is not a string\n");
        rv.*.rtyp = STP;
        return;
    }
    if ((b.rtyp != @as(Renum, VAL)) or (c.rtyp != @as(Renum, VAL))) {
        _ = fprintf(__acrt_iob_func(2), "error: 2nd or 3rd arg of substr is not a value\n");
        rv.*.rtyp = STP;
        return;
    }
    if (@as(f32, @floatFromInt(strlen(a.s))) <= b.val) {
        rv.*.s = @as([*c]u8, @constCast(""));
        return;
    }
    rv.*.s =
    @ptrCast(@alignCast(hmalloc(__zibra_cast:
    { const __zibra_value = (c.val +
    @as(f32, @floatFromInt(@as(c_int,
    1)))) * @as(f32, @floatFromInt(@sizeOf(u8)));
    break :__zibra_cast __zibra_unchecked:
    { @setRuntimeSafety(false); break
    :__zibra_unchecked @intFromFloat(__zibra_value);
    }; }, ix, 132)));
    _ = strncpy(rv.*.s, &a.s[@bitCast(@as(isize,
    @intCast(@as(c_int, __zibra_cast:
    { const __zibra_value = b.val; break
    :__zibra_cast __zibra_unchecked:
    { @setRuntimeSafety(false); break
    :__zibra_unchecked @intFromFloat(__zibra_value);
    }; }))))], __zibra_cast: { const
    __zibra_value = c.val; break :__zibra_cast
    __zibra_unchecked: { @setRuntimeSafety(false);
    break :__zibra_unchecked @intFromFloat(__zibra_value);
    }; });
    return;
}
pub fn nr_marks_int(arg_a: c_int, ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var a = arg_a;
    _ = &a;
    _ = &ix;
    global_n = a;
    _ = nr_marks_range(@ptrCast(@alignCast(@constCast(&ix))));
    return tokrange[@bitCast(@as(isize, @intCast(ix)))].*.param;
}
pub fn disambiguate(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]u8 {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var s = arg_s;
    _ = &s;
    _ = &ix;
    var m: [*c]u8 = undefined;
    _ = &m;
    var om: [*c]u8 = undefined;
    _ = &om;
    var os: [*c]const u8 = s;
    _ = &os;
    if (!(s != null) or (@as(c_int, s.*) == @as(c_int, '\x00'))) {
        return @as([*c]u8, @constCast(""));
    }
    om = blk: {
        const tmp = @as([*c]u8, @ptrCast(@alignCast(hmalloc(strlen(s) +% @as(usize, 1), ix, 69))));
        m = tmp;
        break :blk tmp;
    };
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        m.* = @bitCast(@as(i8, @truncate(tolower(s.*))));
        blk: {
            switch (@as(c_int, s.*)) {
                @as(c_int, '_') => {
                    m -= 1;
                    break :blk;
                },
                @as(c_int, 'O'), @as(c_int, 'o') => {
                    m.* = '0';
                    break :blk;
                },
                @as(c_int, 'I'), @as(c_int, 'l') => {
                    m.* = '1';
                    break :blk;
                },
                @as(c_int, 'S') => {
                    m.* = '5';
                    break :blk;
                },
                @as(c_int, 'Z') => {
                    m.* = '2';
                    break :blk;
                },
                @as(c_int, 'B') => {
                    m.* = '8';
                    break :blk;
                },
                @as(c_int, 'r') => {
                    if (@as(c_int,
        (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) ==
        @as(c_int, 'n')) {
                        m.* = 'm';
                        s += 1;
                    }
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
        }
        m += 1;
        s += 1;
    }
    m.* = '\x00';
    if (verbose != 0) {
        _ = printf("disambiguate: '%s' -> '%s'\n", os, om);
    }
    return om;
}
pub fn print_args(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var tfd: [*c]FILE = if (track_fd != null) track_fd else __acrt_iob_func(1);
    _ = &tfd;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 2384);
        break :blk 0;
    }) != 0);
    if (!(q != null)) {
        return;
    }
    blk: {
        switch (q.*.typ) {
            @as(c_int, 270) => {
                print_args(ref_p, q.*.lft, rv, ix);
                print_args(ref_p, q.*.rgt, rv, ix);
                return;
            },
            @as(c_int, 331) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("marks")),
        @as([*c]u8, @constCast("rv->rtyp == VAL")));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val =
        @floatFromInt(nr_marks_int(__zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }, ix));
                _ =
        fprintf(tfd, "%d", @as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                return;
            },
            @as(c_int, 311) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("toint")),
        @as([*c]u8, @constCast("rv->rtyp == STR")));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatCast(round(atof(rv.*.s)));
                _ =
        fprintf(tfd, "%d", @as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                return;
            },
            @as(c_int, 312) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("tofloat")),
        @as([*c]u8, @constCast("rv->rtyp == STR")));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatCast(atof(rv.*.s));
                _ = fprintf(tfd, "%f", rv.*.val);
                return;
            },
            @as(c_int, 279) => {
                _ =
        fprintf(tfd, "%d", if (q.*.rgt !=
        null) array_sz(q.*.rgt.*.s, ix) else
        @as(c_int, 0));
                return;
            },
            @as(c_int, 355) => {
                {
                    var n: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &n;
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.rgt.*.lnr, @as([*c]u8, @constCast("disambiguate")),
        @as([*c]u8, @constCast("rv->rtyp == STR")));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    _ = fprintf(tfd, "%s", disambiguate(n.*.s, ix));
                }
                return;
            },
            @as(c_int, 280) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("retrieve")),
        @as([*c]u8, @constCast("rv->rtyp == VAL")));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                _ =
        fprintf(tfd, "%s", array_ix(q.*.rgt.*.s,
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }, ix));
                return;
            },
            @as(c_int, 309) => {
                substr(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%s", rv.*.s);
                return;
            },
            @as(c_int, 313) => {
                split(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%s", rv.*.s);
                return;
            },
            @as(c_int, 310) => {
                gsub(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%s", rv.*.s);
                return;
            },
            @as(c_int, 320) => {
                do_strstr(ref_p, q, rv, ix);
                _ =
        fprintf(tfd, "%d", @as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                return;
            },
            @as(c_int, 321) => {
                do_strrstr(ref_p, q, rv, ix);
                _ =
        fprintf(tfd, "%d", @as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                return;
            },
            @as(c_int, 319) => {
                do_strcmp(ref_p, q, rv, ix);
                _ =
        fprintf(tfd, "%d", @as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                return;
            },
            @as(c_int, 318) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("strlen")),
        @as([*c]u8, @constCast("rv->rtyp == STR")));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.rtyp = VAL;
                rv.*.val =
        @floatFromInt(@as(c_int, @bitCast(@as(c_uint,
        @truncate(strlen(rv.*.s))))));
                break :blk;
            },
            @as(c_int, 260) => {
                if (q.*.rgt != null) {
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                } else {
                    eval_prog(ref_p, q, rv, ix);
                }
                break :blk;
            },
            else => {
                eval_prog(ref_p, q, rv, ix);
                break :blk;
            },
        }
    }
    blk: {
        switch (rv.*.rtyp) {
            @as(Renum, VAL) => {
                if (@as(f32, @floatFromInt(@as(c_int,
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }))) == rv.*.val) {
                    _ =
        fprintf(tfd, "%d", @as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                } else {
                    _ = fprintf(tfd, "%.2f", rv.*.val);
                }
                break :blk;
            },
            @as(Renum, PTR) => {
                _ = fprintf(tfd, "%p", @as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))));
                break :blk;
            },
            @as(Renum, STR) => {
                if ((rv.*.s != null) and (strchr(rv.*.s, '\\') != null)) {
                    var s: [*c]u8 = undefined;
                    _ = &s;
                    if (@as(c_int, rv.*.s[@as(c_int, 1)]) == @as(c_int, '\x00')) {
                        _ = fprintf(tfd, "\\");
                    } else {
                        var in_single: c_int = 0;
                        _ = &in_single;
                        var in_double: c_int = 0;
                        _ = &in_double;
                        {
                            s = rv.*.s;
                            while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
                                if
        ((s == rv.*.s) or (@as(c_int, (s
        - @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        @as(c_int, '\\'))) {
                                    if (@as(c_int, s.*) == @as(c_int, '"')) {
                                        in_double = @as(c_int, 1) - in_double;
                                    } else if (@as(c_int, s.*) == @as(c_int, '\'')) {
                                        in_single = @as(c_int, 1) - in_single;
                                    }
                                }
                                if
        ((((in_single != 0) or (in_double
        != 0)) or (@as(c_int, s.*) != @as(c_int,
        '\\'))) or (@as(c_int, (s + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '\\')))
        {
                                    _ = fprintf(tfd, "%c", s.*);
                                    if (@as(c_int, s.*) == @as(c_int, '\\')) {
                                        s += 1;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    _ = fprintf(tfd, "%s", rv.*.s);
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
}
pub fn format_string(arg_q: [*c]Lextok) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var s: [*c]u8 = undefined;
    _ = &s;
    while ((q != null) and (q.*.typ == @as(c_int, 270))) {
        q = q.*.lft;
    }
    if ((q != null) and (q.*.typ == @as(c_int, 259))) {
        s = q.*.s;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
            if (@as(c_int, s.*) == @as(c_int, '%')) {
                s += 1;
                while ((isdigit(s.*) != 0) or (@as(c_int, s.*) == @as(c_int, '.'))) {
                    s += 1;
                }
                if (((@as(c_int,
        s.*) == @as(c_int, 'd')) or (@as(c_int,
        s.*) == @as(c_int, 's'))) or (@as(c_int,
        s.*) == @as(c_int, 'f'))) {
                    return 1;
                }
            }
        }
    }
    return 0;
}
pub const ArgLst = struct_ArgLst;
pub const struct_ArgLst = extern struct {
    e: [*c]Lextok,
    nxt: [*c]ArgLst,
};
pub var argfrst: [*c]ArgLst = null;
pub var arglast: [*c]ArgLst = null;
pub var argcnt: c_int = 0;
pub fn addargs(arg_q: [*c]Lextok) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var n: [*c]ArgLst = undefined;
    _ = &n;
    if (q.*.typ == @as(c_int, 270)) {
        addargs(q.*.lft);
        addargs(q.*.rgt);
    } else {
        argcnt += 1;
        n = @ptrCast(@alignCast(emalloc(@sizeOf(ArgLst), 150)));
        n.*.e = q;
        if (arglast != null) {
            arglast.*.nxt = n;
            arglast = n;
        } else {
            argfrst = blk: {
                const tmp = n;
                arglast = tmp;
                break :blk tmp;
            };
        }
    }
}
pub fn print_format(arg_ref_p: [*c]
[*c]Prim, arg_q: [*c]Lextok, arg_rv:
[*c]Rtype, ix: c_int) callconv(.c)
void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var tfd: [*c]FILE = if (track_fd != null) track_fd else __acrt_iob_func(1);
    _ = &tfd;
    var w: [*c]ArgLst = undefined;
    _ = &w;
    var s: [*c]u8 = undefined;
    _ = &s;
    var minwidth: c_int = 0;
    _ = &minwidth;
    var precision: c_int = 0;
    _ = &precision;
    var fms: [64]u8 = undefined;
    _ = &fms;
    arglast = blk: {
        const tmp = @as([*c]ArgLst, null);
        argfrst = tmp;
        break :blk tmp;
    };
    argcnt = 0;
    addargs(q);
    _ = !!(((argcnt > @as(c_int,
    1)) and (argfrst.*.e != null)) and
    (argfrst.*.e.*.typ == @as(c_int,
    259))) or ((blk: {
        _assert("argcnt > 1 && argfrst->e && argfrst->e->typ == STRING", "cobra_prog.y", 2596);
        break :blk 0;
    }) != 0);
    s = argfrst.*.e.*.s;
    w = argfrst.*.nxt;
    while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
        if ((@as(c_int, s.*) == @as(c_int,
        '%')) and (@as(?*anyopaque, @ptrCast(@alignCast(w)))
        != @as(?*anyopaque, null))) {
            minwidth = 0;
            precision = 0;
            if (isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0) {
                minwidth = atoi(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                while (isdigit((s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0) {
                    s += 1;
                }
            }
            if (@as(c_int, (s + @as(usize,
        @bitCast(@as(isize, @intCast(@as(c_int,
        1)))))).*) == @as(c_int, '.')) {
                s += 1;
                if (!(isdigit((s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0)) {
                    _ = fprintf(__acrt_iob_func(2), "error: format, unexpected '.'\n");
                    show_error(__acrt_iob_func(2), q.*.lnr);
                    return;
                }
                precision = atoi(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                while (isdigit((s
        + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*) !=
        0) {
                    s += 1;
                }
            }
            if (minwidth != 0) {
                if (precision != 0) {
                    _ = sprintf(@ptrCast(@alignCast(&fms)), "%%%d.%d", minwidth, precision);
                } else {
                    _ = sprintf(@ptrCast(@alignCast(&fms)), "%%%d", minwidth);
                }
            } else if (precision != 0) {
                _ = sprintf(@ptrCast(@alignCast(&fms)), "%%.%d", precision);
            } else {
                _ = strcpy(@ptrCast(@alignCast(&fms)), "%");
            }
            blk: {
                switch (@as(c_int,
        (s + @as(usize, @bitCast(@as(isize,
        @intCast(@as(c_int, 1)))))).*)) {
                    @as(c_int, 'd') => {
                        _ = strcat(@ptrCast(@alignCast(&fms)), "d");
                        eval_prog(ref_p, w.*.e, rv, ix);
                        blk_1: {
                            switch (rv.*.rtyp) {
                                @as(Renum, VAL) => {
                                
           _ = fprintf(tfd, @ptrCast(@alignCast(&fms)),
        @as(c_int, __zibra_cast: { const
        __zibra_value = rv.*.val; break :__zibra_cast
        __zibra_unchecked: { @setRuntimeSafety(false);
        break :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                                    break :blk_1;
                                },
                                @as(Renum, STR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), atoi(rv.*.s));
                                    break :blk_1;
                                },
                                @as(Renum, PTR) => {
                                
           _ = fprintf(tfd, @ptrCast(@alignCast(&fms)),
        @as(c_long, @intCast(@intFromPtr(rv.*.ptr))));
                                    break :blk_1;
                                },
                                else => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_int, 0));
                                    break :blk_1;
                                },
                            }
                        }
                        s += 1;
                        w = w.*.nxt;
                        argcnt -= 1;
                        continue;
                    },
                    @as(c_int, 's') => {
                        _ = strcat(@ptrCast(@alignCast(&fms)), "s");
                        convert2string(ref_p, w.*.e, rv, ix);
                        _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), rv.*.s);
                        s += 1;
                        w = w.*.nxt;
                        argcnt -= 1;
                        continue;
                    },
                    @as(c_int, 'f') => {
                        _ = strcat(@ptrCast(@alignCast(&fms)), "f");
                        eval_prog(ref_p, w.*.e, rv, ix);
                        blk_1: {
                            switch (rv.*.rtyp) {
                                @as(Renum, VAL) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), rv.*.val);
                                    break :blk_1;
                                },
                                @as(Renum, STR) => {
                                
           _ = fprintf(tfd, @ptrCast(@alignCast(&fms)),
        @as(f32, @floatCast(atof(rv.*.s))));
                                    break :blk_1;
                                },
                                @as(Renum, PTR) => {
                                
           _ = fprintf(tfd, @ptrCast(@alignCast(&fms)),
        @as(c_long, @intCast(@intFromPtr(rv.*.ptr))));
                                    break :blk_1;
                                },
                                else => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_int, 0));
                                    break :blk_1;
                                },
                            }
                        }
                        s += 1;
                        w = w.*.nxt;
                        argcnt -= 1;
                        continue;
                    },
                    else => {
                        break :blk;
                    },
                }
            }
        }
        if (@as(c_int, s.*) != @as(c_int, '\x00')) {
            _ = fprintf(tfd, "%c", s.*);
        }
    }
    if (w != null) {
        _ =
        fprintf(__acrt_iob_func(2), "error: %d too many arguments for format\n",
        argcnt - @as(c_int, 1));
        show_error(__acrt_iob_func(2), q.*.lnr);
    }
}
pub fn push_context(arg_ent: [*c]Lextok,
arg_out: [*c]Lextok, arg_ix: c_int,
arg_n: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ent = arg_ent;
    _ = &ent;
    var out = arg_out;
    _ = &out;
    var ix = arg_ix;
    _ = &ix;
    var n = arg_n;
    _ = &n;
    var b: [*c]Block = undefined;
    _ = &b;
    if (false and (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2))) {
        _ =
        printf("Push(%d:%d) N%d N%d\n", ix,
        n, if (ent != null) @as(c_int, ent.*.tag)
        else -@as(c_int, 1), if (out != null)
        @as(c_int, out.*.tag) else -@as(c_int,
        1));
    }
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 2697);
        break :blk 0;
    }) != 0);
    if (b_free[@bitCast(@as(isize, @intCast(ix)))] != null) {
        b = b_free[@bitCast(@as(isize, @intCast(ix)))];
        b_free[@bitCast(@as(isize, @intCast(ix)))] = b.*.nxt;
    } else {
        if (Ncore != @as(c_int, 1)) {
            b = @ptrCast(@alignCast(hmalloc(@sizeOf(Block), ix, 133)));
        } else {
            b = @ptrCast(@alignCast(emalloc(@sizeOf(Block), 81)));
        }
    }
    if ((ent != null) and (ent.*.typ == @as(c_int, 262))) {
        b.*.btyp = 262;
    } else {
        b.*.btyp = 0;
    }
    b.*.enter = ent;
    b.*.leave = out;
    b.*.nxt = block[@bitCast(@as(isize, @intCast(ix)))];
    block[@bitCast(@as(isize, @intCast(ix)))] = b;
}
pub fn bfree(arg_b: [*c]Block, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var b = arg_b;
    _ = &b;
    var ix = arg_ix;
    _ = &ix;
    _ = !!(b != null) or ((blk: {
        _assert("b", "cobra_prog.y", 2723);
        break :blk 0;
    }) != 0);
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 2724);
        break :blk 0;
    }) != 0);
    b.*.nxt = b_free[@bitCast(@as(isize, @intCast(ix)))];
    b_free[@bitCast(@as(isize, @intCast(ix)))] = b;
}
pub fn pop_context(arg_ix: c_int, arg_n: c_int) callconv(.c) [*c]Block {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ix = arg_ix;
    _ = &ix;
    var n = arg_n;
    _ = &n;
    var b: [*c]Block = undefined;
    _ = &b;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 2734);
        break :blk 0;
    }) != 0);
    if (!(block[@bitCast(@as(isize, @intCast(ix)))] != null)) {
        return null;
    }
    b = block[@bitCast(@as(isize, @intCast(ix)))];
    if (false and (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2))) {
        _ =
        printf("\tPop(%d:%d) N%d N%d", ix,
        n, if (b.*.enter != null) @as(c_int,
        b.*.enter.*.tag) else -@as(c_int,
        1), if (b.*.leave != null) @as(c_int,
        b.*.leave.*.tag) else -@as(c_int,
        1));
        if (b.*.btyp == @as(c_int, 265)) {
            _ = printf(" <while>");
        }
        _ = printf("\n");
    }
    block[@bitCast(@as(isize, @intCast(ix)))] = block[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
    return b;
}
pub fn str2val(arg_rv: [*c]Rtype) callconv(.c) void {
    var rv = arg_rv;
    _ = &rv;
    if ((rv.*.rtyp == @as(Renum, STR)) and (isdigit(@as(uchar, rv.*.s[@as(c_int, 0)])) != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatCast(atof(rv.*.s));
    } else if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
    }
}
pub fn val2str(arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var aw: c_int = 64;
    _ = &aw;
    if (rv.*.rtyp == @as(Renum, VAL)) {
        if ((rv.*.val >= @as(f32,
        @floatFromInt(@as(c_int, 0)))) and
        (rv.*.val <= @as(f32, @floatFromInt(@as(c_int,
        9))))) if (@as(f32, @floatFromInt(@as(c_int,
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }))) == rv.*.val) {
            rv.*.s =
        nr_tbl[@bitCast(@as(isize, @intCast(@as(c_int,
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }))))];
            rv.*.rtyp = STR;
            return;
        };
        if (rv.*.val >= @as(f32, @floatFromInt(@as(c_int, 0)))) {
            if (rv.*.val < @as(f32, @floatFromInt(@as(c_int, 1000)))) {
                aw = 4;
            } else if (rv.*.val < @as(f32, @floatFromInt(@as(c_int, 10000000)))) {
                aw = 8;
            }
        }
        if (@as(f32, @floatFromInt(@as(c_int,
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }))) == rv.*.val) {
            rv.*.s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_longlong, aw)), ix, 135)));
            _ =
        snprintf(rv.*.s, @bitCast(@as(c_longlong,
        aw)), "%d", @as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
        } else {
            aw += 8;
            rv.*.s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_longlong, aw)), ix, 135)));
            _ = snprintf(rv.*.s, @bitCast(@as(c_longlong, aw)), "%f", rv.*.val);
        }
    } else if (!(rv.*.rtyp != 0)) {
        rv.*.s = @as([*c]u8, @constCast(""));
    }
    rv.*.rtyp = STR;
}
pub const R_S = struct_R_S;
pub const struct_R_S = extern struct {
    s: [*c]u8,
    nxt: [*c]R_S,
};
pub var r_str: [4096][*c]R_S = @import("std").mem.zeroes([4096][*c]R_S);
pub var r_free: [*c]R_S = null;
pub fn plus(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 2846);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if ((tmp.rtyp == @as(Renum, STP)) or (rv.*.rtyp == @as(Renum, STP))) {
        return;
    }
    if (!(tmp.rtyp != 0)) {
        tmp.rtyp = VAL;
        tmp.val = @floatFromInt(@as(c_int, 0));
    }
    if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
    }
    if ((tmp.rtyp == @as(Renum, VAL)) and (rv.*.rtyp == @as(Renum, STR))) {
        str2val(rv);
    } else if ((tmp.rtyp == @as(Renum, STR)) and (rv.*.rtyp == @as(Renum, VAL))) {
        val2str(rv, ix);
    }
    if (!(tmp.rtyp == rv.*.rtyp)) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("plus1")),
        @as([*c]u8, @constCast("tmp.rtyp == rv->rtyp")));
        tok2txt(q.*.lft, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (!((tmp.rtyp == @as(Renum, VAL)) or (tmp.rtyp == @as(Renum, STR)))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.rgt.*.lnr, @as([*c]u8, @constCast("plus2")),
        @as([*c]u8, @constCast("tmp.rtyp == VAL || tmp.rtyp == STR")));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (tmp.rtyp == @as(Renum, VAL)) {
        rv.*.val = tmp.val + rv.*.val;
    } else if (tmp.rtyp == @as(Renum, STR)) {
        var n: c_int =
        @bitCast(@as(c_uint, @truncate((strlen(tmp.s)
        +% strlen(rv.*.s)) +% @as(usize,
        1))));
        _ = &n;
        var s: [*c]u8 = undefined;
        _ = &s;
        if ((n < @as(c_int, 4096))
        and (@as(?*anyopaque, @ptrCast(@alignCast(r_str
        [@bitCast(@as(isize, @intCast(n)))])))
        != @as(?*anyopaque, null))) {
            var r_p: [*c]R_S = r_str[@bitCast(@as(isize, @intCast(n)))];
            _ = &r_p;
            s = r_str[@bitCast(@as(isize, @intCast(n)))].*.s;
            _ =
        !!(strlen(s) == @as(usize, @bitCast(@as(c_longlong,
        n - @as(c_int, 1))))) or ((blk: {
                _assert("strlen(s) == n-1", "cobra_prog.y", 2884);
                break :blk 0;
            }) != 0);
            r_str[@bitCast(@as(isize,
        @intCast(n)))] = r_str[@bitCast(@as(isize,
        @intCast(n)))].*.nxt;
            r_p.*.nxt = r_free;
            r_free = r_p;
        } else {
            s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_longlong, n)), ix, 134)));
        }
        _ = snprintf(s, @bitCast(@as(c_longlong, n)), "%s%s", tmp.s, rv.*.s);
        rv.*.s = s;
    } else {
        _ = fprintf(__acrt_iob_func(2), "line %d: error: invalid addition attempt\n", q.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
    }
}
pub fn binexp(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var tmp: Rtype = undefined;
    _ = &tmp;
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (tmp.rtyp == @as(Renum, STP)) {
        return;
    }
    str2val(&tmp);
    if (tmp.rtyp != @as(Renum, VAL)) {
        _ = printf("%d Binexp='\tlft: ", q.*.lnr);
        tok2txt(q.*.lft, __acrt_iob_func(1));
        _ = printf(" \t'**'\trgt: ");
        tok2txt(q.*.rgt, __acrt_iob_func(1));
    }
    if (!(tmp.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("Binexp")),
        @as([*c]u8, @constCast("tmp.rtyp == VAL")));
        tok2txt(q.*.lft, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == @as(Renum, STP)) {
        return;
    }
    str2val(rv);
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.rgt.*.lnr, @as([*c]u8, @constCast("Binexp")),
        @as([*c]u8, @constCast("rv->rtyp == VAL")));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    rv.*.val = @floatCast(pow(@floatCast(tmp.val), @floatCast(rv.*.val)));
}
pub fn match_anywhere(arg_ref_p:
[*c][*c]Prim, arg_q: [*c]Lextok,
arg_rv: [*c]Rtype, ix: c_int, arg_p:
[*c]Prim) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    var y: [*c]u8 = undefined;
    _ = &y;
    if (q.*.rgt.*.typ == @as(c_int, 260)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
        y = if (p != null) p.*.txt else @as([*c]u8, @constCast(""));
        while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
            const tmp = strstr(y, q.*.rgt.*.s);
            y = tmp;
            break :blk tmp;
        }))) != @as(?*anyopaque, null)) {
            rv.*.val += 1;
            y += 1;
        }
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    blk: {
        switch (rv.*.rtyp) {
            @as(Renum, STR) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                y = if (p != null) p.*.txt else @as([*c]u8, @constCast(""));
                while (@as(?*anyopaque, @ptrCast(@alignCast(blk_1: {
                    const tmp = strstr(y, rv.*.s);
                    y = tmp;
                    break :blk_1 tmp;
                }))) != @as(?*anyopaque, null)) {
                    rv.*.val += 1;
                    y += 1;
                }
                break :blk;
            },
            @as(Renum, VAL) => {
                rv.*.val =
        @floatFromInt(~@as(c_int, __zibra_cast:
        { const __zibra_value = rv.*.val;
        break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; }));
                break :blk;
            },
            else => {
                _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk_1: {
                    _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3022);
                    break :blk_1 0;
                }) != 0);
                _ = printf("bad arg to ~, saw: ");
                tok2txt(q.*.rgt, __acrt_iob_func(1));
                _ = printf("\n");
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
        }
    }
}
pub fn match_at_start(arg_ref_p:
[*c][*c]Prim, arg_q: [*c]Lextok,
arg_rv: [*c]Rtype, ix: c_int, arg_p:
[*c]Prim) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    if (q.*.rgt.*.typ == @as(c_int, 260)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
        if (strncmp(if (p != null)
        p.*.txt else @as([*c]u8, @constCast("")),
        q.*.rgt.*.s, strlen(q.*.rgt.*.s))
        == @as(c_int, 0)) {
            rv.*.val = @floatFromInt(@as(c_int, 1));
        }
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == @as(Renum, STR)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
        if (strncmp(if (p != null)
        p.*.txt else @as([*c]u8, @constCast("")),
        rv.*.s, strlen(rv.*.s)) == @as(c_int,
        0)) {
            rv.*.val = @floatFromInt(@as(c_int, 1));
        }
    } else {
        rv.*.rtyp = STP;
        _ = printf("bad arg to ^, saw: ");
        tok2txt(q.*.rgt, __acrt_iob_func(1));
        _ = printf("\n");
        _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
            _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3054);
            break :blk 0;
        }) != 0);
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
    }
}
pub fn do_and(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3064);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (!(tmp.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("lhs &&")),
        @as([*c]u8, @constCast("tmp.rtyp == VAL")));
        tok2txt(q.*.lft, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (!(tmp.val != 0)) {
        rv.*.val = @floatFromInt(@as(c_int, 0));
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (((rv.*.rtyp == @as(Renum,
    PTR)) and (@as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr)))
    != @as(?*anyopaque, null))) and (q.*.rgt.*.typ
    == @as(c_int, '['))) {
        rv.*.val = @floatFromInt(rv.*.ptr.*.mark);
        rv.*.rtyp = VAL;
    }
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.rgt.*.lnr, @as([*c]u8, @constCast("rhs &&")),
        @as([*c]u8, @constCast("rv->rtyp == VAL")));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
}
pub fn do_or(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3086);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q.*.lft, &tmp, ix);
    if (!(tmp.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("OR1")),
        @as([*c]u8, @constCast("tmp.rtyp == VAL")));
        tok2txt(q.*.lft, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (tmp.val != 0) {
        rv.*.val = @floatFromInt(@as(c_int, 1));
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.rgt.*.lnr, @as([*c]u8, @constCast("OR2")),
        @as([*c]u8, @constCast("rv->rtyp == VAL")));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
}
pub fn do_incr_decr(arg_ref_p: [*c]
[*c]Prim, arg_q: [*c]Lextok, arg_rv:
[*c]Rtype, ix: c_int, arg_p: [*c]Prim)
callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3104);
        break :blk 0;
    }) != 0);
    if (q.*.lft.*.typ == @as(c_int, '[')) {
        if (!((q.*.lft.*.lft != null) and (q.*.lft.*.lft.*.typ == @as(c_int, 260)))) {
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
            }
            _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lft.*.lnr, @as([*c]u8,
        @constCast("++/--")), @as([*c]u8,
        @constCast("LHS->lft && (LHS->lft->typ == NAME)")));
            tok2txt(q.*.lft.*.lft, __acrt_iob_func(2));
            show_error(__acrt_iob_func(2), q.*.lft.*.lft.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            return;
        }
        tmp.s = derive_string(ref_p, q.*.lft.*.rgt, ix, null);
        tmp.rtyp = STR;
        if (q.*.lft.*.core != null) {
            _ =
        fprintf(__acrt_iob_func(2), "error: invalid incr/decr of %s[%s] ^ expr\n",
        q.*.lft.*.lft.*.s, tmp.s);
            rv.*.rtyp = STP;
            show_error(__acrt_iob_func(2), q.*.lnr);
            return;
        }
        if (!(incr_aname_el(q.*.lft.*.lft, &tmp, q.*.typ, rv, ix) != 0)) {
            _ = fprintf(__acrt_iob_func(2), "error: unexpected array type: expected value\n");
            show_error(__acrt_iob_func(2), q.*.lnr);
            rv.*.rtyp = STP;
        }
        return;
    }
    if ((((q.*.lft.*.typ != @as(c_int,
    '.')) or !(q.*.lft.*.rgt != null))
    or (q.*.lft.*.rgt.*.typ != @as(c_int,
    287))) or (q.*.rgt != null)) {
        if (q.*.lft.*.typ == @as(c_int, 260)) {
            var n: [*c]Var_nm = undefined;
            _ = &n;
            n = get_var(ref_p, q.*.lft, rv, ix);
            if (n.*.rtyp == @as(Renum, 0)) {
                n.*.rtyp = VAL;
            }
            if ((n.*.rtyp == @as(Renum,
        STR)) and (isdigit(@as(uchar, n.*.s
        [@as(c_int, 0)])) != 0)) {
                n.*.rtyp = VAL;
                n.*.v = @floatCast(atof(n.*.s));
            }
            if (n.*.rtyp == @as(Renum, VAL)) {
                if (q.*.typ == @as(c_int, 378)) {
                    rv.*.val = n.*.v + @as(f32, @floatFromInt(@as(c_int, 1)));
                } else if (q.*.typ == @as(c_int, 379)) {
                    rv.*.val = n.*.v - @as(f32, @floatFromInt(@as(c_int, 1)));
                }
                n.*.v = rv.*.val;
                return;
            }
            _ = fprintf(__acrt_iob_func(2), "line %d: error: invalid use of ++ or " ++
        "--, with lhs: ", q.*.lft.*.lnr);
            tok2txt(q.*.lft, __acrt_iob_func(1));
            _ = fprintf(__acrt_iob_func(2), "\tunexpected type: ");
            what_type(__acrt_iob_func(2), n.*.rtyp);
            _ = fprintf(__acrt_iob_func(2), "\n");
        } else {
            _ = fprintf(__acrt_iob_func(2), "line %d: error: invalid use of ++ or -- " ++
        "with lhs: ", q.*.lft.*.lnr);
            tok2txt(q.*.lft, __acrt_iob_func(2));
        }
        rv.*.rtyp = STP;
        return;
    }
    eval_prog(ref_p, q.*.lft, rv, ix);
    if (!(rv.*.rtyp != 0)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
    }
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ =
        fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
        q.*.lft.*.lnr, @as([*c]u8, @constCast("INCR/DECR")),
        @as([*c]u8, @constCast("rv->rtyp == VAL")));
        tok2txt(q.*.lft, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (q.*.typ == @as(c_int, 378)) {
        rv.*.val += 1;
    } else if (q.*.typ == @as(c_int, 379)) {
        rv.*.val -= 1;
    }
    if (q.*.lft.*.lft != null) {
        var oval: c_int =
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; };
        _ = &oval;
        var n: [*c]Var_nm = get_var(ref_p, q.*.lft.*.lft, rv, ix);
        _ = &n;
        if (!(n != null)) {
            rv.*.rtyp = STP;
            return;
        }
        if (!(n.*.rtyp != 0)) {
            rv.*.rtyp = blk: {
                const tmp_1 = @as(Renum, PTR);
                n.*.rtyp = tmp_1;
                break :blk tmp_1;
            };
        }
        if (rv.*.rtyp == @as(Renum, VAL)) {
            n.*.v = @floatFromInt(oval);
            return;
        }
        if (rv.*.rtyp == @as(Renum, PTR)) {
            var z: [*c]Prim = n.*.pm;
            _ = &z;
            if (z != null) {
                z.*.mark = oval;
                return;
            }
            _ = fprintf(__acrt_iob_func(2), "line %d: error: incr/decr of invalid " ++
        "ref '%s.%s'\n", q.*.lft.*.lnr, q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
        } else {
            _ = fprintf(__acrt_iob_func(2), "line %d: error: unexpected type '", q.*.lft.*.lnr);
            what_type(__acrt_iob_func(2), rv.*.rtyp);
            _ =
        fprintf(__acrt_iob_func(2), "' in incr/decr '%s.%s'\n",
        q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
        }
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (p != null) {
        p.*.mark =
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; };
    }
}
pub fn do_assignment(arg_ref_p: [*c]
[*c]Prim, arg_q: [*c]Lextok, arg_rv:
[*c]Rtype, ix: c_int, arg_p: [*c]Prim)
callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
var __zibra_v54192_ref_p: @TypeOf(arg_ref_p) = undefined;
var __zibra_v54198_q: @TypeOf(arg_q) = undefined;
var __zibra_v54204_rv: @TypeOf(arg_rv) = undefined;
var __zibra_v54214_p: @TypeOf(arg_p) = undefined;
var __zibra_v54221_tmp: Rtype = undefined;
var __zibra_v54229_pp: [*c]Prim = undefined;
var __zibra_v54237_qq: [*c]Lextok = undefined;
var __zibra_v54244_dummy: Var_nm = undefined;
var __zibra_v56380_n: [*c]Var_nm = undefined;
var __zibra_v55539_vn: [*c]Var_nm = undefined;
var __zibra_v55239_n: [*c]Var_nm = undefined;
var __zibra_v54810_n: [*c]Var_nm = undefined;
var __zibra_pc: usize = 278;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
return;
},
4 => {
__zibra_pc =
if (((__zibra_v54214_p == tokrange
[@bitCast(@as(isize, @intCast(ix)))].*.from)
and (__zibra_v54198_q.*.rgt.*.typ
== @as(c_int, '.'))) and (__zibra_v54198_q.*.rgt.*.rgt.*.typ
== @as(c_int, 299))) 3 else 2; continue
:__zibra_machine;
},
5 => {
return;
},
6 => {
__zibra_pc =
if (((__zibra_v54214_p == tokrange
[@bitCast(@as(isize, @intCast(ix)))].*.upto)
and (__zibra_v54198_q.*.rgt.*.typ
== @as(c_int, '.'))) and (__zibra_v54198_q.*.rgt.*.rgt.*.typ
== @as(c_int, 298))) 5 else 4; continue
:__zibra_machine;
},
7 => {
__zibra_v54192_ref_p.* = __zibra_v54204_rv.*.ptr;
__zibra_pc = 0; continue :__zibra_machine;
},
8 => {
__zibra_pc =
if (!(__zibra_v54192_ref_p.* != null)
or !(__zibra_v54204_rv.*.ptr != null))
6 else 7; continue :__zibra_machine;
},
9 => {
return;
},
10 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.rgt.*.lnr);
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
tok2txt(__zibra_v54198_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v54198_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("rhs = (3)")),
@as([*c]u8, @constCast("rv->rtyp == PTR")));
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 15 else 14; continue :__zibra_machine;
},
17 => {
__zibra_pc =
if (!(__zibra_v54204_rv.*.rtyp ==
@as(Renum, PTR))) 16 else 8; continue
:__zibra_machine;
},
18 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.rgt, __zibra_v54204_rv, ix);
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
return;
},
20 => {
__zibra_v56380_n.*.v = __zibra_v54204_rv.*.val;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 19; continue :__zibra_machine;
},
22 => {
_ = fprintf(__acrt_iob_func(2), "cannot happen, unknown type in assignment\n");
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc = switch (__zibra_v56380_n.*.rtyp) {
@as(Renum, VAL) => 20,
@as(Renum, STP), @as(Renum, PRCD) => 19,
else => 22,
}; continue :__zibra_machine;
},
24 => {
return;
},
25 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
_ = fprintf(__acrt_iob_func(2), "' in '%s.%s'\n",
__zibra_v54198_q.*.lft.*.lft.*.s,
__zibra_v54198_q.*.lft.*.rgt.*.s);
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
what_type(__acrt_iob_func(2), __zibra_v54221_tmp.rtyp);
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
_ = fprintf(__acrt_iob_func(2), "line %d: error: type error in assignment to %s '",
__zibra_v54198_q.*.lft.*.lnr, __zibra_v56380_n.*.nm);
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_pc = if (__zibra_v56380_n.*.rtyp != @as(Renum, VAL)) 28 else 23; continue :__zibra_machine;
},
30 => {
return;
},
31 => {
__zibra_v56380_n.*.pm.*.mark =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v56380_n.*.pm.*.seq =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 30; continue :__zibra_machine;
},
33 => {
__zibra_v56380_n.*.pm.*.len =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 30; continue :__zibra_machine;
},
34 => {
__zibra_v56380_n.*.pm.*.round =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 30; continue :__zibra_machine;
},
35 => {
__zibra_v56380_n.*.pm.*.curly =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 30; continue :__zibra_machine;
},
36 => {
__zibra_v56380_n.*.pm.*.bracket =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 30; continue :__zibra_machine;
},
37 => {
__zibra_v56380_n.*.pm.*.lnr =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 30; continue :__zibra_machine;
},
38 => {
__zibra_pc = switch (__zibra_v54198_q.*.lft.*.rgt.*.typ) {
@as(c_int, 287) => 31,
@as(c_int, 288) => 32,
@as(c_int, 286) => 33,
@as(c_int, 283) => 34,
@as(c_int, 285) => 35,
@as(c_int, 284) => 36,
@as(c_int, 289) => 37,
else => 30,
}; continue :__zibra_machine;
},
39 => {
__zibra_pc = if (__zibra_v56380_n.*.rtyp == @as(Renum, PTR)) 38 else 29; continue :__zibra_machine;
},
40 => {
__zibra_v56380_n.*.pm.*.seq = -@as(c_int, 1);
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v56380_n.*.pm.*.len = 0;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v56380_n.*.pm.*.fnm = blk: {
                    const tmp_1 = blk_1: {
                        const tmp_2 = @as([*c]u8, @constCast(""));
                        __zibra_v56380_n.*.pm.*.typ = tmp_2;
                        break :blk_1 tmp_2;
                    };
                    __zibra_v56380_n.*.pm.*.txt = tmp_1;
                    break :blk tmp_1;
                };
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_v56380_n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 135)));
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_pc = if (!(__zibra_v56380_n.*.pm != null)) 43 else 39; continue :__zibra_machine;
},
45 => {
__zibra_v56380_n.*.rtyp = PTR;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc = if (!(__zibra_v56380_n.*.rtyp != 0)) 45 else 44; continue :__zibra_machine;
},
47 => {
return;
},
48 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (!(__zibra_v56380_n != null)) 48 else 46; continue :__zibra_machine;
},
50 => {
_ = &__zibra_v56380_n;
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
__zibra_v56380_n =
get_var(__zibra_v54192_ref_p, __zibra_v54198_q.*.lft.*.lft,
&__zibra_v54221_tmp, ix);
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_v54214_p.*.mark =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 19; continue :__zibra_machine;
},
53 => {
__zibra_v54214_p.*.lnr =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 19; continue :__zibra_machine;
},
54 => {
__zibra_v54214_p.*.seq =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 19; continue :__zibra_machine;
},
55 => {
__zibra_v54214_p.*.len =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 19; continue :__zibra_machine;
},
56 => {
__zibra_v54214_p.*.round =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 19; continue :__zibra_machine;
},
57 => {
__zibra_v54214_p.*.curly =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 19; continue :__zibra_machine;
},
58 => {
__zibra_v54214_p.*.bracket =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 19; continue :__zibra_machine;
},
59 => {
_ = printf("cannot happen -- unknown typ in assign\n");
__zibra_pc = 19; continue :__zibra_machine;
},
60 => {
__zibra_pc = switch (__zibra_v54198_q.*.lft.*.rgt.*.typ) {
@as(c_int, 287) => 52,
@as(c_int, 289) => 53,
@as(c_int, 288) => 54,
@as(c_int, 286) => 55,
@as(c_int, 283) => 56,
@as(c_int, 285) => 57,
@as(c_int, 284) => 58,
else => 59,
}; continue :__zibra_machine;
},
61 => {
__zibra_pc = if (__zibra_v54214_p != null) 60 else 19; continue :__zibra_machine;
},
62 => {
__zibra_pc = if (__zibra_v54198_q.*.lft.*.lft != null) 51 else 61; continue :__zibra_machine;
},
63 => {
return;
},
64 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.rgt.*.lnr);
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
tok2txt(__zibra_v54198_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v54198_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("rhs = (2)")),
@as([*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 69 else 68; continue :__zibra_machine;
},
71 => {
__zibra_pc =
if (!(__zibra_v54204_rv.*.rtyp ==
@as(Renum, VAL))) 70 else 62; continue
:__zibra_machine;
},
72 => {
__zibra_v54204_rv.*.val = @floatCast(atof(__zibra_v54204_rv.*.s));
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v54204_rv.*.rtyp = VAL;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
_ = printf("token: '%s'\n", __zibra_v54204_rv.*.s);
__zibra_pc = 71; continue :__zibra_machine;
},
75 => {
__zibra_pc = if (__zibra_v54204_rv.*.rtyp != @as(Renum, VAL)) 74 else 71; continue :__zibra_machine;
},
76 => {
__zibra_pc =
if ((__zibra_v54204_rv.*.rtyp ==
@as(Renum, STR)) and (isdigit(@as(uchar,
__zibra_v54204_rv.*.s[@as(c_int,
0)])) != 0)) 73 else 75; continue
:__zibra_machine;
},
77 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.rgt, __zibra_v54204_rv, ix);
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
return;
},
79 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.lft.*.lnr);
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
tok2txt(__zibra_v54198_q.*.lft.*.rgt, __acrt_iob_func(2));
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
_ = fprintf(__acrt_iob_func(2), "line %d: error: bad lhs in asgn, saw: .",
__zibra_v54198_q.*.lft.*.lnr);
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_pc =
if (((((((__zibra_v54198_q.*.lft.*.rgt.*.typ
!= @as(c_int, 287)) and (__zibra_v54198_q.*.lft.*.rgt.*.typ
!= @as(c_int, 286))) and (__zibra_v54198_q.*.lft.*.rgt.*.typ
!= @as(c_int, 283))) and (__zibra_v54198_q.*.lft.*.rgt.*.typ
!= @as(c_int, 285))) and (__zibra_v54198_q.*.lft.*.rgt.*.typ
!= @as(c_int, 284))) and (__zibra_v54198_q.*.lft.*.rgt.*.typ
!= @as(c_int, 289))) and (__zibra_v54198_q.*.lft.*.rgt.*.typ
!= @as(c_int, 288))) 82 else 77;
continue :__zibra_machine;
},
84 => {
return;
},
85 => {
__zibra_v54229_pp.*.fnm = __zibra_v54204_rv.*.s;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v54229_pp.*.typ = __zibra_v54204_rv.*.s;
__zibra_pc = 84; continue :__zibra_machine;
},
87 => {
__zibra_v54229_pp.*.txt = __zibra_v54204_rv.*.s;
__zibra_pc = 84; continue :__zibra_machine;
},
88 => {
__zibra_v54229_pp.*.lnr =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 84; continue :__zibra_machine;
},
89 => {
__zibra_v54229_pp.*.seq =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 84; continue :__zibra_machine;
},
90 => {
__zibra_v54229_pp.*.mark =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 84; continue :__zibra_machine;
},
91 => {
__zibra_v54229_pp.*.curly =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 84; continue :__zibra_machine;
},
92 => {
__zibra_v54229_pp.*.round =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 84; continue :__zibra_machine;
},
93 => {
__zibra_v54229_pp.*.bracket =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 84; continue :__zibra_machine;
},
94 => {
__zibra_v54229_pp.*.len =
__zibra_cast: { const __zibra_value
= __zibra_v54204_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 84; continue :__zibra_machine;
},
95 => {
__zibra_v54229_pp.*.jmp = __zibra_v54204_rv.*.ptr;
__zibra_pc = 84; continue :__zibra_machine;
},
96 => {
__zibra_v54229_pp.*.bound = __zibra_v54204_rv.*.ptr;
__zibra_pc = 84; continue :__zibra_machine;
},
97 => {
__zibra_v54229_pp.*.nxt = __zibra_v54204_rv.*.ptr;
__zibra_pc = 84; continue :__zibra_machine;
},
98 => {
__zibra_v54229_pp.*.prv = __zibra_v54204_rv.*.ptr;
__zibra_pc = 84; continue :__zibra_machine;
},
99 => {
__zibra_pc = 126; continue :__zibra_machine;

},
100 => {
_ = fprintf(__acrt_iob_func(2), "error: unexpected type %d\n", __zibra_v54237_qq.*.rgt.*.typ);
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_pc = switch (__zibra_v54237_qq.*.rgt.*.typ) {
@as(c_int, 291) => 85,
@as(c_int, 307) => 86,
@as(c_int, 306) => 87,
@as(c_int, 289) => 88,
@as(c_int, 288) => 89,
@as(c_int, 287) => 90,
@as(c_int, 285) => 91,
@as(c_int, 283) => 92,
@as(c_int, 284) => 93,
@as(c_int, 286) => 94,
@as(c_int, 300) => 95,
@as(c_int, 295) => 96,
@as(c_int, 298) => 97,
@as(c_int, 299) => 98,
else => 100,
}; continue :__zibra_machine;
},
102 => {
__zibra_pc = 126; continue :__zibra_machine;

},
103 => {
_ = fprintf(__acrt_iob_func(2), "error: type of rhs should be string\n");
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_pc =
if (__zibra_v54204_rv.*.rtyp != @as(Renum,
STR)) 103 else 101; continue :__zibra_machine;
},
105 => {
__zibra_pc = 126; continue :__zibra_machine;

},
106 => {
_ = fprintf(__acrt_iob_func(2), "error: type of rhs should be integer\n");
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_pc =
if (__zibra_v54204_rv.*.rtyp != @as(Renum,
VAL)) 106 else 101; continue :__zibra_machine;
},
108 => {
__zibra_pc = 126; continue :__zibra_machine;

},
109 => {
_ = fprintf(__acrt_iob_func(2), "error: type of rhs should be token ref\n");
__zibra_pc = 108; continue :__zibra_machine;
},
110 => {
__zibra_pc =
if (__zibra_v54204_rv.*.rtyp != @as(Renum,
PTR)) 109 else 101; continue :__zibra_machine;
},
111 => {
__zibra_pc = switch (__zibra_v54237_qq.*.rgt.*.typ) {
@as(c_int, 291), @as(c_int, 307), @as(c_int, 306) => 104,
@as(c_int, 289), @as(c_int, 288),
@as(c_int, 287), @as(c_int, 286),
@as(c_int, 285), @as(c_int, 283),
@as(c_int, 284) => 107,
@as(c_int, 300), @as(c_int, 295), @as(c_int, 298), @as(c_int, 299) => 110,
else => 101,
}; continue :__zibra_machine;
},
112 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.rgt, __zibra_v54204_rv, ix);
__zibra_pc = 111; continue :__zibra_machine;
},
113 => {
__zibra_pc = 129; continue :__zibra_machine;

},
114 => {
__zibra_v54237_qq = __zibra_v54237_qq.*.rgt;
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
__zibra_pc =
if (__zibra_v54237_qq.*.rgt.*.typ
== @as(c_int, '.')) 114 else 112;
continue :__zibra_machine;
},
116 => {
__zibra_pc = 126; continue :__zibra_machine;

},
117 => {
_ = fprintf(__acrt_iob_func(2), "error: pp\n");
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
__zibra_pc = if (!(__zibra_v54229_pp != null)) 117 else 115; continue :__zibra_machine;
},
119 => {
__zibra_v54229_pp = __zibra_v54229_pp.*.jmp;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v54229_pp = __zibra_v54229_pp.*.bound;
__zibra_pc = 118; continue :__zibra_machine;
},
121 => {
__zibra_v54229_pp = __zibra_v54229_pp.*.nxt;
__zibra_pc = 118; continue :__zibra_machine;
},
122 => {
__zibra_v54229_pp = __zibra_v54229_pp.*.prv;
__zibra_pc = 118; continue :__zibra_machine;
},
123 => {
return;
},
124 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 123; continue :__zibra_machine;
},
125 => {
show_error(__acrt_iob_func(2), __zibra_v54237_qq.*.lnr);
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
_ = fprintf(__acrt_iob_func(2), "error: bad dot chain on lhs of asgn\n");
__zibra_pc = 125; continue :__zibra_machine;
},
127 => {
__zibra_pc = switch (__zibra_v54237_qq.*.lft.*.typ) {
@as(c_int, 300) => 119,
@as(c_int, 295) => 120,
@as(c_int, 298) => 121,
@as(c_int, 299) => 122,
else => 126,
}; continue :__zibra_machine;
},
128 => {
__zibra_pc = if (__zibra_v54237_qq.*.lft != null) 127 else 118; continue :__zibra_machine;
},
129 => {
__zibra_pc =
if ((__zibra_v54237_qq.*.typ == @as(c_int,
'.')) and (__zibra_v54229_pp != null))
128 else 83; continue :__zibra_machine;
},
130 => {
__zibra_v54229_pp = __zibra_v55539_vn.*.pm;
__zibra_pc = 129; continue :__zibra_machine;
},
131 => {
__zibra_pc = 126; continue :__zibra_machine;

},
132 => {
_ = fprintf(__acrt_iob_func(2), "error: wrong variable type of %s (saw " ++
"%d, expecting token ref %d)\n", __zibra_v55539_vn.*.nm, __zibra_v55539_vn.*.rtyp, PTR);
__zibra_pc = 131; continue :__zibra_machine;
},
133 => {
__zibra_pc =
if (__zibra_v55539_vn.*.rtyp != @as(Renum,
PTR)) 132 else 130; continue :__zibra_machine;
},
134 => {
__zibra_pc = 126; continue :__zibra_machine;

},
135 => {
_ = fprintf(__acrt_iob_func(2), "error: no such variable\n");
__zibra_pc = 134; continue :__zibra_machine;
},
136 => {
__zibra_pc = if (!(__zibra_v55539_vn != null)) 135 else 133; continue :__zibra_machine;
},
137 => {
__zibra_v55539_vn =
get_var(__zibra_v54192_ref_p, __zibra_v54198_q.*.lft.*.lft,
__zibra_v54204_rv, ix);
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
_ = &__zibra_v55539_vn;
__zibra_pc = 137; continue :__zibra_machine;
},
139 => {
__zibra_v55539_vn = undefined;
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_pc =
if (((__zibra_v54198_q.*.lft.*.typ
== @as(c_int, '.')) and (__zibra_v54198_q.*.lft.*.lft
!= null)) and (__zibra_v54198_q.*.lft.*.lft.*.typ
== @as(c_int, 260))) 139 else 129;
continue :__zibra_machine;
},
141 => {
__zibra_v54237_qq = __zibra_v54198_q.*.lft.*.rgt;
__zibra_pc = 140; continue :__zibra_machine;
},
142 => {
__zibra_v54229_pp = __zibra_v54214_p;
__zibra_pc = 141; continue :__zibra_machine;
},
143 => {
return;
},
144 => {
__zibra_v55239_n.*.pm.*.bound = __zibra_v54204_rv.*.ptr;
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_v55239_n.*.pm.*.prv = __zibra_v54204_rv.*.ptr;
__zibra_pc = 143; continue :__zibra_machine;
},
146 => {
__zibra_v55239_n.*.pm.*.nxt = __zibra_v54204_rv.*.ptr;
__zibra_pc = 143; continue :__zibra_machine;
},
147 => {
__zibra_v55239_n.*.pm.*.jmp = __zibra_v54204_rv.*.ptr;
__zibra_pc = 143; continue :__zibra_machine;
},
148 => {
__zibra_pc = switch (__zibra_v54198_q.*.lft.*.rgt.*.typ) {
@as(c_int, 295) => 144,
@as(c_int, 299) => 145,
@as(c_int, 298) => 146,
@as(c_int, 300) => 147,
else => 143,
}; continue :__zibra_machine;
},
149 => {
__zibra_v55239_n.*.pm = __zibra_v54214_p;
__zibra_pc = 148; continue :__zibra_machine;
},
150 => {
__zibra_v55239_n = &__zibra_v54244_dummy;
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
return;
},
152 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
_ = fprintf(__acrt_iob_func(2), "' in '%s.%s'\n",
__zibra_v54198_q.*.lft.*.lft.*.s,
__zibra_v54198_q.*.lft.*.rgt.*.s);
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
what_type(__acrt_iob_func(2), __zibra_v55239_n.*.rtyp);
__zibra_pc = 153; continue :__zibra_machine;
},
155 => {
_ = fprintf(__acrt_iob_func(2), "line %d: error: type error in assignment to %s '",
__zibra_v54198_q.*.lft.*.lnr, __zibra_v55239_n.*.nm);
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
__zibra_pc =
if ((__zibra_v55239_n.*.rtyp != @as(Renum,
PTR)) or !(__zibra_v55239_n.*.pm
!= null)) 155 else 148; continue
:__zibra_machine;
},
157 => {
__zibra_v55239_n.*.rtyp = PTR;
__zibra_pc = 156; continue :__zibra_machine;
},
158 => {
__zibra_pc = if (!(__zibra_v55239_n.*.rtyp != 0)) 157 else 156; continue :__zibra_machine;
},
159 => {
__zibra_v55239_n =
get_var(__zibra_v54192_ref_p, __zibra_v54198_q.*.lft.*.lft,
&__zibra_v54221_tmp, ix);
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
__zibra_pc = if (!(__zibra_v54198_q.*.lft.*.lft != null)) 150 else 159; continue :__zibra_machine;
},
161 => {
return;
},
162 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.rgt.*.lnr);
__zibra_pc = 161; continue :__zibra_machine;
},
163 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 162; continue :__zibra_machine;
},
164 => {
tok2txt(__zibra_v54198_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
_ = fprintf(__acrt_iob_func(2), "line %d: bad rhs in asgn (type %d), saw ",
__zibra_v54198_q.*.rgt.*.lnr, __zibra_v54204_rv.*.rtyp);
__zibra_pc = 164; continue :__zibra_machine;
},
166 => {
__zibra_pc =
if (__zibra_v54204_rv.*.rtyp != @as(Renum,
PTR)) 165 else 160; continue :__zibra_machine;
},
167 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.rgt, __zibra_v54204_rv, ix);
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
_ = &__zibra_v55239_n;
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
__zibra_v55239_n = undefined;
__zibra_pc = 168; continue :__zibra_machine;
},
170 => {
__zibra_pc =
if ((((__zibra_v54198_q.*.lft.*.rgt.*.typ
== @as(c_int, 295)) or (__zibra_v54198_q.*.lft.*.rgt.*.typ
== @as(c_int, 299))) or (__zibra_v54198_q.*.lft.*.rgt.*.typ
== @as(c_int, 298))) or (__zibra_v54198_q.*.lft.*.rgt.*.typ
== @as(c_int, 300))) 169 else 142;
continue :__zibra_machine;
},
171 => {
return;
},
172 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.lft.*.lnr);
__zibra_pc = 171; continue :__zibra_machine;
},
173 => {
_ = fprintf(__acrt_iob_func(2), "' (%d) in assignment to '%s.%s'\n",
__zibra_v54204_rv.*.rtyp, __zibra_v54198_q.*.lft.*.lft.*.s,
__zibra_v54198_q.*.lft.*.rgt.*.s);
__zibra_pc = 172; continue :__zibra_machine;
},
174 => {
what_type(__acrt_iob_func(2), __zibra_v54204_rv.*.rtyp);
__zibra_pc = 173; continue :__zibra_machine;
},
175 => {
_ = fprintf(__acrt_iob_func(2), "line %d: error: unexpected type '", __zibra_v54198_q.*.lft.*.lnr);
__zibra_pc = 174; continue :__zibra_machine;
},
176 => {
return;
},
177 => {
__zibra_v54810_n.*.pm.*.len = @bitCast(@as(c_ushort, @truncate(strlen(__zibra_v54204_rv.*.s))));
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
__zibra_v54810_n.*.pm.*.txt = __zibra_v54204_rv.*.s;
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
__zibra_v54810_n.*.pm.*.typ = __zibra_v54204_rv.*.s;
__zibra_pc = 176; continue :__zibra_machine;
},
180 => {
__zibra_v54810_n.*.pm.*.fnm = __zibra_v54204_rv.*.s;
__zibra_pc = 176; continue :__zibra_machine;
},
181 => {
__zibra_pc = switch (__zibra_v54198_q.*.lft.*.rgt.*.typ) {
@as(c_int, 306) => 178,
@as(c_int, 307) => 179,
@as(c_int, 291) => 180,
else => 176,
}; continue :__zibra_machine;
},
182 => {
__zibra_pc =
if (__zibra_v54204_rv.*.rtyp == @as(Renum,
PTR)) 181 else 175; continue :__zibra_machine;
},
183 => {
__zibra_v54204_rv.*.rtyp = PTR;
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_pc = if (__zibra_v54204_rv.*.rtyp == @as(Renum, 0)) 183 else 182; continue :__zibra_machine;
},
185 => {
__zibra_v54810_n.*.pm = __zibra_v54204_rv.*.ptr;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
__zibra_v54810_n = &__zibra_v54244_dummy;
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
return;
},
188 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 188; continue :__zibra_machine;
},
190 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.lft.*.lft.*.lnr);
__zibra_pc = 189; continue :__zibra_machine;
},
191 => {
tok2txt(__zibra_v54198_q.*.lft.*.lft, __acrt_iob_func(2));
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v54198_q.*.lft.*.lft.*.lnr,
@as([*c]u8, @constCast("special")),
@as([*c]u8, @constCast("rv->rtyp == PTR")));
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 192; continue :__zibra_machine;
},
194 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 193 else 192; continue :__zibra_machine;
},
195 => {
__zibra_pc =
if (!(__zibra_v54204_rv.*.rtyp ==
@as(Renum, PTR))) 194 else 186; continue
:__zibra_machine;
},
196 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.lft.*.lft, __zibra_v54204_rv, ix);
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_v54810_n =
get_var(__zibra_v54192_ref_p, __zibra_v54198_q.*.lft.*.lft,
__zibra_v54204_rv, ix);
__zibra_pc = 184; continue :__zibra_machine;
},
198 => {
__zibra_pc = switch (__zibra_v54198_q.*.lft.*.lft.*.typ) {
@as(c_int, 278), @as(c_int, 277), @as(c_int, 304), @as(c_int, 305) => 196,
else => 197,
}; continue :__zibra_machine;
},
199 => {
_ = &__zibra_v54810_n;
__zibra_pc = 198; continue :__zibra_machine;
},
200 => {
__zibra_v54810_n = undefined;
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_v54214_p.*.len = @bitCast(@as(c_ushort, @truncate(strlen(__zibra_v54204_rv.*.s))));
__zibra_pc = 171; continue :__zibra_machine;
},
202 => {
__zibra_v54214_p.*.txt = __zibra_v54204_rv.*.s;
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
__zibra_v54214_p.*.typ = __zibra_v54204_rv.*.s;
__zibra_pc = 171; continue :__zibra_machine;
},
204 => {
__zibra_v54214_p.*.fnm = __zibra_v54204_rv.*.s;
__zibra_pc = 171; continue :__zibra_machine;
},
205 => {
__zibra_pc = switch (__zibra_v54198_q.*.lft.*.rgt.*.typ) {
@as(c_int, 306) => 202,
@as(c_int, 307) => 203,
@as(c_int, 291) => 204,
else => 171,
}; continue :__zibra_machine;
},
206 => {
__zibra_pc = if (__zibra_v54214_p != null) 205 else 171; continue :__zibra_machine;
},
207 => {
__zibra_pc = if (__zibra_v54198_q.*.lft.*.lft != null) 200 else 206; continue :__zibra_machine;
},
208 => {
return;
},
209 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.rgt.*.lnr);
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
tok2txt(__zibra_v54198_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 211; continue :__zibra_machine;
},
213 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v54198_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("rhs = (a)")),
@as([*c]u8, @constCast("rv->rtyp == STR")));
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 214 else 213; continue :__zibra_machine;
},
216 => {
__zibra_pc =
if (!(__zibra_v54204_rv.*.rtyp ==
@as(Renum, STR))) 215 else 207; continue
:__zibra_machine;
},
217 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.rgt, __zibra_v54204_rv, ix);
__zibra_pc = 216; continue :__zibra_machine;
},
218 => {
__zibra_pc =
if (((__zibra_v54198_q.*.lft.*.rgt.*.typ
== @as(c_int, 306)) or (__zibra_v54198_q.*.lft.*.rgt.*.typ
== @as(c_int, 307))) or (__zibra_v54198_q.*.lft.*.rgt.*.typ
== @as(c_int, 291))) 217 else 170;
continue :__zibra_machine;
},
219 => {
__zibra_pc = if (__zibra_v54198_q.*.lft.*.rgt != null) 218 else 18; continue :__zibra_machine;
},
220 => {
return;
},
221 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
tok2txt(__zibra_v54198_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
_ = printf("%d: bad lhs in assignment, expecting [name].[mark], saw: ", __zibra_v54198_q.*.lnr);
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
__zibra_pc =
if ((__zibra_v54198_q.*.lft.*.typ
!= @as(c_int, '.')) or ((__zibra_v54198_q.*.lft.*.lft
!= null) and !(__zibra_v54198_q.*.lft.*.rgt
!= null))) 223 else 219; continue
:__zibra_machine;
},
225 => {
return;
},
226 => {
set_var(__zibra_v54198_q.*.lft, __zibra_v54204_rv, ix);
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.rgt, __zibra_v54204_rv, ix);
__zibra_pc = 226; continue :__zibra_machine;
},
228 => {
__zibra_pc =
if (__zibra_v54198_q.*.lft.*.typ
== @as(c_int, 260)) 227 else 224;
continue :__zibra_machine;
},
229 => {
return;
},
230 => {
set_aname(__zibra_v54198_q.*.lft.*.lft, &__zibra_v54221_tmp, __zibra_v54204_rv, ix);
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
_ = fprintf(__acrt_iob_func(2), "type %d val %f %s[%s]\n",
__zibra_v54204_rv.*.rtyp, __zibra_v54204_rv.*.val,
__zibra_v54198_q.*.lft.*.lft.*.s,
__zibra_v54221_tmp.s);
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose
> @as(c_int, 2)) 231 else 230; continue
:__zibra_machine;
},
233 => {
return;
},
234 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.lnr);
__zibra_pc = 233; continue :__zibra_machine;
},
235 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
_ = fprintf(__acrt_iob_func(2), "error: invalid assignment to %s[%s] ^ expr\n",
__zibra_v54198_q.*.lft.*.lft.*.s,
__zibra_v54221_tmp.s);
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_pc = if (__zibra_v54198_q.*.lft.*.core != null) 236 else 232; continue :__zibra_machine;
},
238 => {
__zibra_v54221_tmp.rtyp = STR;
__zibra_pc = 237; continue :__zibra_machine;
},
239 => {
__zibra_v54221_tmp.s = derive_string(__zibra_v54192_ref_p, __zibra_v54198_q.*.lft.*.rgt, ix, null);
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
eval_prog(__zibra_v54192_ref_p, __zibra_v54198_q.*.rgt, __zibra_v54204_rv, ix);
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
_ = !!(__zibra_v54198_q.*.rgt != null) or ((blk: {
            _assert("RHS", "cobra_prog.y", 3252);
            break :blk 0;
        }) != 0);
__zibra_pc = 240; continue :__zibra_machine;
},
242 => {
return;
},
243 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 242; continue :__zibra_machine;
},
244 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
show_error(__acrt_iob_func(2), __zibra_v54198_q.*.lft.*.lft.*.lnr);
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
tok2txt(__zibra_v54198_q.*.lft.*.lft, __acrt_iob_func(2));
__zibra_pc = 245; continue :__zibra_machine;
},
247 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v54198_q.*.lft.*.lft.*.lnr,
@as([*c]u8, @constCast("set")), @as(
[*c]u8, @constCast("LHS->lft && (LHS->lft->typ == NAME)")));
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 247; continue :__zibra_machine;
},
249 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 248 else 247; continue :__zibra_machine;
},
250 => {
__zibra_pc =
if (!((__zibra_v54198_q.*.lft.*.lft
!= null) and (__zibra_v54198_q.*.lft.*.lft.*.typ
== @as(c_int, 260)))) 249 else 241;
continue :__zibra_machine;
},
251 => {
__zibra_pc =
if (__zibra_v54198_q.*.lft.*.typ
== @as(c_int, '[')) 250 else 228;
continue :__zibra_machine;
},
252 => {
return;
},
253 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 252; continue :__zibra_machine;
},
254 => {
_ = fprintf(__acrt_iob_func(2), "line %d: error: missing lhs in assignment",
__zibra_v54198_q.*.lnr);
__zibra_pc = 253; continue :__zibra_machine;
},
255 => {
__zibra_pc = if (!(__zibra_v54198_q.*.lft != null)) 254 else 251; continue :__zibra_machine;
},
256 => {
return;
},
257 => {
__zibra_v54204_rv.*.rtyp = STP;
__zibra_pc = 256; continue :__zibra_machine;
},
258 => {
_ = fprintf(__acrt_iob_func(2), "line %d: error: missing rhs in assignment\n",
__zibra_v54198_q.*.lnr);
__zibra_pc = 257; continue :__zibra_machine;
},
259 => {
__zibra_pc = if (!(__zibra_v54198_q.*.rgt != null)) 258 else 255; continue :__zibra_machine;
},
260 => {
_ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3237);
        break :blk 0;
    }) != 0);
__zibra_pc = 259; continue :__zibra_machine;
},
261 => {
_ = memset(@ptrCast(@alignCast(&__zibra_v54221_tmp)), 0, @sizeOf(Rtype));
__zibra_pc = 260; continue :__zibra_machine;
},
262 => {
_ = &__zibra_v54244_dummy;
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_v54244_dummy = undefined;
__zibra_pc = 262; continue :__zibra_machine;
},
264 => {
_ = &__zibra_v54237_qq;
__zibra_pc = 263; continue :__zibra_machine;
},
265 => {
__zibra_v54237_qq = undefined;
__zibra_pc = 264; continue :__zibra_machine;
},
266 => {
_ = &__zibra_v54229_pp;
__zibra_pc = 265; continue :__zibra_machine;
},
267 => {
__zibra_v54229_pp = undefined;
__zibra_pc = 266; continue :__zibra_machine;
},
268 => {
_ = &__zibra_v54221_tmp;
__zibra_pc = 267; continue :__zibra_machine;
},
269 => {
__zibra_v54221_tmp = undefined;
__zibra_pc = 268; continue :__zibra_machine;
},
270 => {
_ = &__zibra_v54214_p;
__zibra_pc = 269; continue :__zibra_machine;
},
271 => {
__zibra_v54214_p = arg_p;
__zibra_pc = 270; continue :__zibra_machine;
},
272 => {
_ = &ix;
__zibra_pc = 271; continue :__zibra_machine;
},
273 => {
_ = &__zibra_v54204_rv;
__zibra_pc = 272; continue :__zibra_machine;
},
274 => {
__zibra_v54204_rv = arg_rv;
__zibra_pc = 273; continue :__zibra_machine;
},
275 => {
_ = &__zibra_v54198_q;
__zibra_pc = 274; continue :__zibra_machine;
},
276 => {
__zibra_v54198_q = arg_q;
__zibra_pc = 275; continue :__zibra_machine;
},
277 => {
_ = &__zibra_v54192_ref_p;
__zibra_pc = 276; continue :__zibra_machine;
},
278 => {
__zibra_v54192_ref_p = arg_ref_p;
__zibra_pc = 277; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn get_field(arg_p: [*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = !!(@as(?*anyopaque, @ptrCast(@alignCast(q))) != @as(?*anyopaque, null)) or ((blk: {
        _assert("q != NULL", "cobra_prog.y", 3658);
        break :blk 0;
    }) != 0);
    if (((q.*.typ == @as(c_int, '.'))
    and (@as(?*anyopaque, @ptrCast(@alignCast(q.*.lft)))
    == @as(?*anyopaque, null))) and (@as(?*anyopaque,
    @ptrCast(@alignCast(q.*.rgt))) !=
    @as(?*anyopaque, null))) {
        q = q.*.rgt;
    }
    blk: {
        switch (q.*.typ) {
            @as(c_int, 291) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.fnm else @as([*c]u8, @constCast(""));
                break :blk;
            },
            @as(c_int, 307) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.typ else @as([*c]u8, @constCast(""));
                break :blk;
            },
            @as(c_int, 306) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.txt else @as([*c]u8, @constCast(""));
                break :blk;
            },
            @as(c_int, 289) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) p.*.lnr else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 288) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) p.*.seq else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 287) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) p.*.mark else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 285) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.curly) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 283) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.round) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 284) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.bracket) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 286) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(if (p != null) @as(c_int, p.*.len) else @as(c_int, 0));
                break :blk;
            },
            @as(c_int, 292) => {
                rv.*.rtyp = STR;
                rv.*.s = fct_which(p);
                break :blk;
            },
            @as(c_int, 300) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.jmp else p;
                break :blk;
            },
            @as(c_int, 295) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.bound else p;
                break :blk;
            },
            @as(c_int, 296) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.mbnd[@as(c_int, 0)] else p;
                break :blk;
            },
            @as(c_int, 297) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.mbnd[@as(c_int, 1)] else p;
                break :blk;
            },
            @as(c_int, 298) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.nxt else p;
                break :blk;
            },
            @as(c_int, 299) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = if (p != null) p.*.prv else p;
                break :blk;
            },
            else => {
                rv.*.rtyp = STP;
                _ =
        fprintf(__acrt_iob_func(2), "error: bad dot chain, saw type %d (%p)\n",
        q.*.typ, @as(?*anyopaque, @ptrCast(@alignCast(q.*.lft))));
                show_error(__acrt_iob_func(2), q.*.lnr);
                break :blk;
            },
        }
    }
}
pub fn do_dot(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int, arg_p: [*c]Prim) callconv(.c)
void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
var __zibra_v57648_ref_p: @TypeOf(arg_ref_p) = undefined;
var __zibra_v57654_q: @TypeOf(arg_q) = undefined;
var __zibra_v57660_rv: @TypeOf(arg_rv) = undefined;
var __zibra_v57670_p: @TypeOf(arg_p) = undefined;
var __zibra_v57720_n: [*c]Var_nm = undefined;
var __zibra_v57727_dummy: Var_nm = undefined;
var __zibra_v58244_z: [*c]Prim = undefined;
var __zibra_pc: usize = 85;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_v57660_rv.*.ptr = __zibra_v57670_p;
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
__zibra_v57660_rv.*.rtyp = PTR;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
eval_prog(__zibra_v57648_ref_p, __zibra_v57654_q.*.rgt, __zibra_v57660_rv, ix);
__zibra_pc = 0; continue :__zibra_machine;
},
4 => {
__zibra_v57660_rv.*.val = __zibra_v57720_n.*.v;
__zibra_pc = 0; continue :__zibra_machine;
},
5 => {
_ = !!(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v57720_n)))
!= @as(?*anyopaque, null)) or ((blk_1:
{
                        _assert("n != NULL", "cobra_prog.y", 3788);
                        break :blk_1 0;
                    }) != 0);
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_v57660_rv.*.s = __zibra_v57720_n.*.s;
__zibra_pc = 0; continue :__zibra_machine;
},
7 => {
__zibra_v57660_rv.*.rtyp = VAL;
__zibra_pc = 0; continue :__zibra_machine;
},
8 => {
__zibra_v57660_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
eval_prog(&__zibra_v58244_z, __zibra_v57654_q.*.rgt, __zibra_v57660_rv, ix);
__zibra_pc = 0; continue :__zibra_machine;
},
10 => {
_ = &__zibra_v58244_z;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v58244_z = __zibra_v57720_n.*.pm;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (__zibra_v57660_rv.*.ptr != null) 11 else 8; continue :__zibra_machine;
},
13 => {
__zibra_v57660_rv.*.ptr = __zibra_v57720_n.*.pm;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc = switch (__zibra_v57660_rv.*.rtyp) {
@as(Renum, VAL) => 5,
@as(Renum, STR) => 6,
@as(Renum, PTR) => 13,
else => 0,
}; continue :__zibra_machine;
},
15 => {
return;
},
16 => {
__zibra_pc = if (!(__zibra_v57720_n != null)) 15 else 14; continue :__zibra_machine;
},
17 => {
return;
},
18 => {
get_field(__zibra_v57670_p, __zibra_v57654_q, __zibra_v57660_rv);
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_pc = 33; continue :__zibra_machine;

},
20 => {
return;
},
21 => {
get_field(__zibra_v57670_p, __zibra_v57654_q, __zibra_v57660_rv);
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_pc = if (__zibra_v57654_q.*.typ != @as(c_int, '.')) 21 else 19; continue :__zibra_machine;
},
23 => {
__zibra_v57654_q = __zibra_v57654_q.*.rgt;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_v57670_p = __zibra_v57660_rv.*.ptr;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_pc = 42; continue :__zibra_machine;

},
26 => {
_ = fprintf(__acrt_iob_func(2), "%s returns non-ptr (typ %d)\n",
__zibra_v57654_q.*.lft.*.s, __zibra_v57660_rv.*.rtyp);
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_pc = if (false) 26 else 25; continue :__zibra_machine;
},
28 => {
__zibra_pc = if (__zibra_v57660_rv.*.rtyp != @as(Renum, PTR)) 27 else 24; continue :__zibra_machine;
},
29 => {
get_field(__zibra_v57670_p, __zibra_v57654_q.*.lft, __zibra_v57660_rv);
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
return;
},
31 => {
get_field(__zibra_v57670_p, __zibra_v57654_q.*.rgt, __zibra_v57660_rv);
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc = if (!(__zibra_v57654_q.*.lft != null)) 31 else 29; continue :__zibra_machine;
},
33 => {
__zibra_pc = if (__zibra_v57654_q.*.typ == @as(c_int, '.')) 32 else 18; continue :__zibra_machine;
},
34 => {
return;
},
35 => {
__zibra_v57660_rv.*.rtyp = STP;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
_ = fprintf(__acrt_iob_func(2), "error: cannot happen: no field spec\n");
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc = if (!(__zibra_v57654_q.*.rgt != null)) 36 else 33; continue :__zibra_machine;
},
38 => {
__zibra_v57654_q = __zibra_v57654_q.*.rgt;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_v57670_p = __zibra_v57720_n.*.pm;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
return;
},
41 => {
__zibra_v57660_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v57660_rv.*.rtyp = VAL;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
_ = fprintf(__acrt_iob_func(2), "%s returns non-ptr, type %d\n",
__zibra_v57654_q.*.lft.*.s, __zibra_v57720_n.*.rtyp);
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_pc = if (false) 43 else 42; continue :__zibra_machine;
},
45 => {
__zibra_pc = if (__zibra_v57720_n.*.rtyp != @as(Renum, PTR)) 44 else 39; continue :__zibra_machine;
},
46 => {
__zibra_v57720_n = get_var(__zibra_v57648_ref_p, __zibra_v57654_q.*.lft, __zibra_v57660_rv, ix);
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
return;
},
48 => {
__zibra_v57660_rv.*.rtyp = STP;
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
_ = fprintf(__acrt_iob_func(2), "error: bad dot-chain, saw type %d\n",
__zibra_v57654_q.*.lft.*.typ);
__zibra_pc = 48; continue :__zibra_machine;
},
50 => {
__zibra_pc =
if (__zibra_v57654_q.*.lft.*.typ
!= @as(c_int, 260)) 49 else 46; continue
:__zibra_machine;
},
51 => {
__zibra_v57720_n.*.pm = __zibra_v57660_rv.*.ptr;
__zibra_pc = 16; continue :__zibra_machine;
},
52 => {
__zibra_v57720_n = &__zibra_v57727_dummy;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
return;
},
54 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_v57660_rv.*.rtyp = STP;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
show_error(__acrt_iob_func(2), __zibra_v57654_q.*.lft.*.lnr);
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
tok2txt(__zibra_v57654_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v57654_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("dodot")), @as(
[*c]u8, @constCast("rv->rtyp == PTR")));
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 59 else 58; continue :__zibra_machine;
},
61 => {
__zibra_pc =
if (!(__zibra_v57660_rv.*.rtyp ==
@as(Renum, PTR))) 60 else 52; continue
:__zibra_machine;
},
62 => {
eval_prog(__zibra_v57648_ref_p, __zibra_v57654_q.*.lft, __zibra_v57660_rv, ix);
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v57720_n.*.pm = __zibra_v57660_rv.*.ptr;
__zibra_pc = 16; continue :__zibra_machine;
},
64 => {
__zibra_v57720_n = &__zibra_v57727_dummy;
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_pc = if (__zibra_v57660_rv.*.rtyp == @as(Renum, PTR)) 64 else 16; continue :__zibra_machine;
},
66 => {
eval_prog(__zibra_v57648_ref_p, __zibra_v57654_q.*.lft, __zibra_v57660_rv, ix);
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_v57720_n = get_var(__zibra_v57648_ref_p, __zibra_v57654_q.*.lft, __zibra_v57660_rv, ix);
__zibra_pc = 16; continue :__zibra_machine;
},
68 => {
__zibra_pc = switch (__zibra_v57654_q.*.lft.*.typ) {
@as(c_int, 278), @as(c_int, 277), @as(c_int, 304), @as(c_int, 305) => 62,
@as(c_int, '.') => 66,
else => 67,
}; continue :__zibra_machine;
},
69 => {
__zibra_pc =
if (__zibra_v57654_q.*.rgt.*.typ
== @as(c_int, '.')) 50 else 68; continue
:__zibra_machine;
},
70 => {
_ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
            _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3707);
            break :blk 0;
        }) != 0);
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
_ = &__zibra_v57727_dummy;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v57727_dummy = undefined;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
_ = &__zibra_v57720_n;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v57720_n = null;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_pc = if (!(__zibra_v57654_q.*.lft != null)) 3 else 74; continue :__zibra_machine;
},
76 => {
__zibra_pc =
if (!(__zibra_v57654_q.*.lft != null)
and !(__zibra_v57654_q.*.rgt != null))
2 else 75; continue :__zibra_machine;
},
77 => {
_ = &__zibra_v57670_p;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v57670_p = arg_p;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
_ = &ix;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
_ = &__zibra_v57660_rv;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v57660_rv = arg_rv;
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
_ = &__zibra_v57654_q;
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v57654_q = arg_q;
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
_ = &__zibra_v57648_ref_p;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_v57648_ref_p = arg_ref_p;
__zibra_pc = 84; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn doindent() callconv(.c) void {
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (i < nest) : (i += 1) {
            _ = printf("  ");
        }
    }
}
pub fn convert2string(arg_ref_p:
[*c][*c]Prim, arg_q: [*c]Lextok,
arg_rv: [*c]Rtype, ix: c_int) callconv(.c)
void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    _ = !!(q.*.typ != @as(c_int, ',')) or ((blk: {
        _assert("q->typ != ','", "cobra_prog.y", 3820);
        break :blk 0;
    }) != 0);
    eval_prog(ref_p, q, rv, ix);
    blk: {
        switch (rv.*.rtyp) {
            @as(Renum, STR) => {
                return;
            },
            @as(Renum, PTR) => {
                rv.*.val = @floatFromInt(rv.*.ptr.*.seq);
                rv.*.rtyp = VAL;
                val2str(rv, ix);
                return;
            },
            @as(Renum, VAL) => {
                val2str(rv, ix);
                return;
            },
            else => {
                _ =
        fprintf(__acrt_iob_func(2), "line %d: error: unexpected type of index (%d)\n",
        q.*.lnr, rv.*.rtyp);
                _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk_1: {
                    _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3839);
                    break :blk_1 0;
                }) != 0);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.s = @as([*c]u8, @constCast("?"));
                break :blk;
            },
        }
    }
    rv.*.rtyp = STR;
}
pub export fn derive_string(arg_ref_p:
[*c][*c]Prim, arg_q: [*c]Lextok,
ix: c_int, arg_usethis: [*c]const
u8) [*c]u8 {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    _ = &ix;
    var usethis = arg_usethis;
    _ = &usethis;
    var tmp: Rtype = undefined;
    _ = &tmp;
    var s: [*c]u8 = undefined;
    _ = &s;
    var t: [*c]u8 = undefined;
    _ = &t;
    var r: [*c]u8 = undefined;
    _ = &r;
    var n: c_int = undefined;
    _ = &n;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    if (q.*.typ != @as(c_int, ',')) {
        convert2string(ref_p, q, &tmp, ix);
        if ((usethis != null) and (strlen(tmp.s) < @as(usize, 512))) {
            r = @ptrCast(@alignCast(@constCast(usethis)));
        } else {
            if (tmp.rtyp == @as(Renum, VAL)) {
                r = tmp.s;
            } else {
                r = @ptrCast(@alignCast(hmalloc(strlen(tmp.s) +% @as(usize, 1), ix, 137)));
            }
        }
        _ = strcpy(r, tmp.s);
    } else {
        s = derive_string(ref_p, q.*.rgt, ix, null);
        t = derive_string(ref_p, q.*.lft, ix, null);
        if (strlen(t) == @as(usize, 0)) {
            _ = printf("%s:%d: OH NO!!, unexpected error\n", ref_p.*.*.fnm, ref_p.*.*.lnr);
        }
        n = @bitCast(@as(c_uint, @truncate((strlen(t) +% strlen(s)) +% @as(usize, 2))));
        r = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_longlong, n)), ix, 138)));
        _ = snprintf(r, @bitCast(@as(c_longlong, n)), "%s,%s", t, s);
    }
    return r;
}
pub var ncommas: c_int = 0;
pub fn count_commas(arg_p: [*c]Lextok) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    if (!(p != null)) {
        return;
    }
    if (p.*.typ == @as(c_int, ',')) {
        ncommas += 1;
    }
    count_commas(p.*.rgt);
    count_commas(p.*.lft);
}
pub fn bad_param_counts(arg_s: [*c]const
u8, arg_f: [*c]Lextok, arg_a: [*c]Lextok,
arg_ix: c_int) callconv(.c) c_int
{
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var f = arg_f;
    _ = &f;
    var a = arg_a;
    _ = &a;
    var ix = arg_ix;
    _ = &ix;
    var nf: c_int = undefined;
    _ = &nf;
    var na: c_int = undefined;
    _ = &na;
    lock_print(ix);
    ncommas = 0;
    count_commas(f);
    nf = ncommas;
    ncommas = 0;
    count_commas(a);
    na = ncommas;
    unlock_print(ix);
    if (na != nf) {
        _ =
        fprintf(__acrt_iob_func(2), "error: too %s parameters in fct call of %s()\n",
        if (na > nf) @as([*c]u8, @constCast("many"))
        else @as([*c]u8, @constCast("few")),
        s);
        show_error(__acrt_iob_func(2), a.*.lnr);
    }
    return @intFromBool(na != nf);
}
pub fn cpush(arg_ref_p: [*c][*c]Prim,
arg_s: [*c]const u8, arg_formals:
[*c]Lextok, arg_actuals: [*c]Lextok,
arg_ra: [*c]Lextok, ix: c_int) callconv(.c)
void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
var __zibra_v58914_ref_p: @TypeOf(arg_ref_p) = undefined;
var __zibra_v58920_s: @TypeOf(arg_s) = undefined;
var __zibra_v58926_formals: @TypeOf(arg_formals) = undefined;
var __zibra_v58932_actuals: @TypeOf(arg_actuals) = undefined;
var __zibra_v58938_ra: @TypeOf(arg_ra) = undefined;
var __zibra_v58950_cframe: [*c]Cstack = undefined;
const __zibra_v58956_static_local_warned = struct {
        var warned: c_int = 0;
    };
var __zibra_pc: usize = 40;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
set_actuals(__zibra_v58914_ref_p,
__zibra_v58920_s, __zibra_v58926_formals,
__zibra_v58932_actuals, ix);
__zibra_pc = 0; continue :__zibra_machine;
},
2 => {
Cdepth[@bitCast(@as(isize, @intCast(ix)))] += 1;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
cstack[@bitCast(@as(isize, @intCast(ix)))] = __zibra_v58950_cframe;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v58950_cframe.*.nxt = cstack[@bitCast(@as(isize, @intCast(ix)))];
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_v58950_cframe.*.actuals = __zibra_v58932_actuals;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_v58950_cframe.*.formals = __zibra_v58926_formals;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_v58950_cframe.*.ra = __zibra_v58938_ra;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v58950_cframe.*.nm = __zibra_v58920_s;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc = 16; continue :__zibra_machine;

},
10 => {
__zibra_pc =
if (bad_param_counts(__zibra_v58920_s,
__zibra_v58926_formals, __zibra_v58932_actuals,
ix) != 0) 9 else 8; continue :__zibra_machine;
},
11 => {
c_free[@bitCast(@as(isize, @intCast(ix)))] = c_free[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_v58950_cframe = c_free[@bitCast(@as(isize, @intCast(ix)))];
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_v58950_cframe = @ptrCast(@alignCast(hmalloc(@sizeOf(Cstack), ix, 139)));
__zibra_pc = 10; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if (c_free[@bitCast(@as(isize, @intCast(ix)))]
!= null) 12 else 13; continue :__zibra_machine;
},
15 => {
return;
},
16 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = fprintf(__acrt_iob_func(2), "error: max stackdepth of %d exceeded\n", @as(c_int, 512));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc =
if (Cdepth[@bitCast(@as(isize, @intCast(ix)))]
>= @as(c_int, 512)) 17 else 14; continue
:__zibra_machine;
},
19 => {
__zibra_pc = if (__zibra_v58950_cframe != null) 24 else 18; continue :__zibra_machine;
},
20 => {
__zibra_v58950_cframe = __zibra_v58950_cframe.*.nxt;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v58956_static_local_warned.warned = 1;
__zibra_pc = 18; continue :__zibra_machine;
},
22 => {
_ = printf("line %d: warning: recursive call of %s()\n",
if (__zibra_v58932_actuals != null)
__zibra_v58932_actuals.*.lnr else
@as(c_int, 0), __zibra_v58920_s);
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc =
if (!(__zibra_v58956_static_local_warned.warned
!= 0) and (sep[@bitCast(@as(isize,
@intCast(ix)))].Verbose > @as(c_int,
1))) 22 else 18; continue :__zibra_machine;
},
24 => {
__zibra_pc =
if (strcmp(__zibra_v58950_cframe.*.nm,
__zibra_v58920_s) == @as(c_int, 0))
23 else 20; continue :__zibra_machine;
},
25 => {
__zibra_v58950_cframe = cstack[@bitCast(@as(isize, @intCast(ix)))];
__zibra_pc = 19; continue :__zibra_machine;
},
26 => {
_ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3925);
        break :blk 0;
    }) != 0);
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = &__zibra_v58956_static_local_warned;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
_ = &__zibra_v58950_cframe;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v58950_cframe = undefined;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
_ = &ix;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
_ = &__zibra_v58938_ra;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_v58938_ra = arg_ra;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
_ = &__zibra_v58932_actuals;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v58932_actuals = arg_actuals;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
_ = &__zibra_v58926_formals;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v58926_formals = arg_formals;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
_ = &__zibra_v58920_s;
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
__zibra_v58920_s = arg_s;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = &__zibra_v58914_ref_p;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v58914_ref_p = arg_ref_p;
__zibra_pc = 39; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn cpop(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]Lextok {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var s = arg_s;
    _ = &s;
    _ = &ix;
    var c: [*c]Cstack = undefined;
    _ = &c;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3967);
        break :blk 0;
    }) != 0);
    if ((cstack[@bitCast(@as(isize,
    @intCast(ix)))] != null) and (!(s
    != null) or (strcmp(cstack[@bitCast(@as(isize,
    @intCast(ix)))].*.nm, s) == @as(c_int,
    0)))) {
        c = cstack[@bitCast(@as(isize, @intCast(ix)))];
        cstack[@bitCast(@as(isize,
        @intCast(ix)))] = cstack[@bitCast(@as(isize,
        @intCast(ix)))].*.nxt;
        c.*.nxt = c_free[@bitCast(@as(isize, @intCast(ix)))];
        c_free[@bitCast(@as(isize, @intCast(ix)))] = c;
        Cdepth[@bitCast(@as(isize, @intCast(ix)))] -= 1;
        rm_aname("", 0, ix);
        return c.*.ra;
    }
    _ = fprintf(__acrt_iob_func(2),
    "error(%d): cannot happen: POP %s fails\n",
    ix, if (s != null) s else @as([*c]const
    u8, @ptrCast(@alignCast(@as([*c]u8,
    @constCast(""))))));
    return null;
}
pub fn unwind_stack(ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    _ = &ix;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3984);
        break :blk 0;
    }) != 0);
    while (cstack[@bitCast(@as(isize, @intCast(ix)))] != null) {
        _ = cpop(null, ix);
    }
}
pub fn ref_at_type(arg_p: [*c]Prim, arg_s: [*c]const u8) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    if (strcmp(s, "no") == @as(c_int, 0)) {
        return inverse;
    }
    if (strcmp(s, "ir") == @as(c_int, 0)) {
        return inside_range;
    }
    if (strcmp(s, "and") == @as(c_int, 0)) {
        return and_mode;
    }
    if (strcmp(s, "top") == @as(c_int, 0)) {
        return top_only;
    }
    if (strcmp(s, "up") == @as(c_int, 0)) {
        return top_up;
    }
    if (!(p != null)) {
        return 0;
    }
    if (strcmp(s, "const") == @as(c_int, 0)) {
        return @intFromBool(strncmp(p.*.typ, "const", 5) == @as(c_int, 0));
    }
    return @intFromBool(strcmp(p.*.typ, s) == @as(c_int, 0));
}
pub fn prog_regstart(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var r: [*c]REX = undefined;
    _ = &r;
    var n: c_int = undefined;
    _ = &n;
    if (re_free != null) {
        r = re_free;
        re_free = r.*.nxt;
    } else {
        r = @ptrCast(@alignCast(emalloc(@sizeOf(REX), 82)));
        r.*.rexpr = @ptrCast(@alignCast(emalloc(@sizeOf(regex_t), 82)));
    }
    n = regcomp(r.*.rexpr, s, @as(c_int, 8) | @as(c_int, 1));
    if (n != @as(c_int, 0)) {
        var ebuf: [64]u8 = undefined;
        _ = &ebuf;
        _ = regerror(n, r.*.rexpr, @ptrCast(@alignCast(&ebuf)), @sizeOf(@TypeOf(ebuf)));
        _ = printf("%s\n", @as([*c]u8, @ptrCast(@alignCast(&ebuf))));
        return 0;
    }
    r.*.s = @ptrCast(@alignCast(emalloc(strlen(s) +% @as(usize, 1), 82)));
    _ = strcpy(r.*.s, s);
    r.*.nxt = re_lst;
    re_lst = r;
    return 1;
}
pub fn prog_regmatch(arg_q: [*c]const u8, arg_s: [*c]const u8) callconv(.c) c_int {
    var q = arg_q;
    _ = &q;
    var s = arg_s;
    _ = &s;
    var t: [*c]REX = undefined;
    _ = &t;
    {
        t = re_lst;
        while (t != null) : (t = t.*.nxt) {
            if (strcmp(t.*.s, s) == @as(c_int, 0)) {
                break;
            }
        }
    }
    if (!(t != null)) {
        if (!(prog_regstart(s) != 0)) {
            return 0;
        }
        t = re_lst;
    }
    return @intFromBool(regexec(t.*.rexpr, q, 0, null, 0) == @as(c_int, 0));
}
pub fn set_pre(arg_ref_p: [*c][*c]Prim,
arg_t: [*c]Lextok, arg_ix: c_int,
arg_txt: c_int) callconv(.c) [*c]u8
{
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var t = arg_t;
    _ = &t;
    var ix = arg_ix;
    _ = &ix;
    var txt = arg_txt;
    _ = &txt;
    var w: [*c]Prim = ref_p.*;
    _ = &w;
    var tmp: Rtype = undefined;
    _ = &tmp;
    var s: [*c]u8 = undefined;
    _ = &s;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!((t.*.rgt != null) and (t.*.rgt.*.typ == @as(c_int, 259))) or ((blk: {
        _assert("t->rgt && t->rgt->typ == STRING", "cobra_prog.y", 4083);
        break :blk 0;
    }) != 0);
    if (!(t.*.lft != null)) {
        if (!(w != null)) {
            return @as([*c]u8, @constCast(""));
        }
        return if (txt != 0) w.*.txt else w.*.typ;
    }
    eval_prog(ref_p, t.*.lft, &tmp, ix);
    _ = !!(tmp.rtyp == @as(Renum, STR)) or ((blk: {
        _assert("tmp.rtyp == STR", "cobra_prog.y", 4091);
        break :blk 0;
    }) != 0);
    s = @ptrCast(@alignCast(hmalloc(strlen(tmp.s) +% @as(usize, 1), ix, 140)));
    _ = strcpy(s, tmp.s);
    return s;
}
pub fn re_matches(arg_ref_p: [*c][*c]Prim, arg_t: [*c]Lextok, arg_cid: c_int) callconv(.c) c_int {
    @import("std").debug.assert(arg_cid >= 0);
    @import("std").debug.assert(arg_cid < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var t = arg_t;
    _ = &t;
    var cid = arg_cid;
    _ = &cid;
    var rr: Rtype = undefined;
    _ = &rr;
    var v: [*c]u8 = undefined;
    _ = &v;
    var s: [*c]u8 = undefined;
    _ = &s;
    var isre: c_int = 0;
    _ = &isre;
    var istxt: c_int = 1;
    _ = &istxt;
    var rv: c_int = undefined;
    _ = &rv;
    if (t.*.rgt.*.typ != @as(c_int, 259)) {
        const static_local_nt = struct {
            var nt: Lextok = @import("std").mem.zeroes(Lextok);
        };
        _ = &static_local_nt;
        const static_local_tt = struct {
            var tt: Lextok = @import("std").mem.zeroes(Lextok);
        };
        _ = &static_local_tt;
        eval_prog(ref_p, t.*.rgt, &rr, cid);
        if (rr.rtyp != @as(Renum, STR)) {
            _ = fprintf(__acrt_iob_func(2), "match: 2nd arg must be a string\n");
            return 0;
        }
        static_local_tt.tt.lft = t.*.lft;
        static_local_tt.tt.rgt = &static_local_nt.nt;
        static_local_nt.nt.typ = 259;
        static_local_nt.nt.s = rr.s;
        t = &static_local_tt.tt;
    }
    s = t.*.rgt.*.s;
    if (@as(c_int, s.*) == @as(c_int, '\\')) {
        s += 1;
    } else if (@as(c_int, s.*) == @as(c_int, '/')) {
        s += 1;
        isre += 1;
    } else if (@as(c_int, s.*) == @as(c_int, '@')) {
        s += 1;
        istxt = 0;
    }
    do_lock(cid, 7);
    v = set_pre(ref_p, t, cid, istxt);
    if (isre != 0) {
        rv = prog_regmatch(v, s);
    } else {
        if (!(istxt != 0) and (strcmp(v, "const") == @as(c_int, 0))) {
            rv = @intFromBool(strncmp(v, "const", 5) == @as(c_int, 0));
        } else {
            rv = @intFromBool(strcmp(v, s) == @as(c_int, 0));
        }
    }
    do_unlock(cid, 7);
    return rv;
}
pub fn sum_var(arg_s: [*c]const u8) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var sum: c_int = 0;
    _ = &sum;
    var h2: ulong = hash2(s);
    _ = &h2;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            {
                n = v_names[@bitCast(@as(isize, @intCast(i)))];
                while (n != null) : (n = n.*.nxt) {
                    if (n.*.h2 > h2) {
                        break;
                    }
                    if ((n.*.h2 == h2) and (strcmp(n.*.nm, s) == @as(c_int, 0))) {
                        j = 0;
                        blk: {
                            switch (n.*.rtyp) {
                                @as(Renum, VAL) => {
                                
           j = __zibra_cast: { const __zibra_value
        = n.*.v; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; };
                                    break :blk;
                                },
                                @as(Renum, STR) => {
                                    if (isdigit(@as(uchar, n.*.s[@as(c_int, 0)])) != 0) {
                                
               j = __zibra_cast: { const
        __zibra_value = atof(n.*.s); break
        :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; };
                                    } else if (strlen(n.*.s) > @as(usize, 0)) {
                                        j = 1;
                                    }
                                    break :blk;
                                },
                                @as(Renum, PTR) => {
                                    if ((n.*.pm != null) and (n.*.pm.*.lnr > @as(c_int, 0))) {
                                        j = 1;
                                    }
                                    break :blk;
                                },
                                else => {
                                    break :blk;
                                },
                            }
                        }
                        sum += j;
                    }
                }
            }
        }
    }
    return sum;
}
pub fn do_sum(arg_ref_p: [*c][*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
arg_ix: c_int) callconv(.c) c_int
{
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var ix = arg_ix;
    _ = &ix;
    var s: [*c]u8 = undefined;
    _ = &s;
    rv.*.rtyp = VAL;
    if (q.*.typ == @as(c_int, 260)) {
        return sum_var(q.*.s);
    }
    if (q.*.typ == @as(c_int, '[')) {
        s = derive_string(ref_p, q.*.rgt, ix, null);
        return array_sum_el(q.*.lft.*.s, s);
    }
    _ = fprintf(__acrt_iob_func(2), "%d: bad arg for sum, saw: ", q.*.lnr);
    tok2txt(q, __acrt_iob_func(2));
    show_error(__acrt_iob_func(2), q.*.lnr);
    rv.*.rtyp = STP;
    return 0;
}
pub fn save_int(arg_a: c_int, arg_b: [*c]u8, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    if ((((strcmp(b, "|") == @as(c_int,
    0)) or (strcmp(b, "&") == @as(c_int,
    0))) or (strcmp(b, "^") == @as(c_int,
    0))) or (strlen(b) == @as(usize,
    0))) {
        global_n = a;
        global_t = b;
        _ = save_range(@ptrCast(@alignCast(@constCast(&ix))));
        return tokrange[@bitCast(@as(isize, @intCast(ix)))].*.param;
    }
    rv.*.rtyp = STP;
    _ = printf("usage: save(n, \"\" or \"|\" or \"&\" or \"^\"\n");
    return 0;
}
pub fn restore_int(arg_a: c_int, arg_b: [*c]u8, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) c_int {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var as: [32]u8 = undefined;
    _ = &as;
    _ = sprintf(@ptrCast(@alignCast(&as)), "%d", a);
    if ((((strcmp(b, "|") == @as(c_int,
    0)) or (strcmp(b, "&") == @as(c_int,
    0))) or (strcmp(b, "^") == @as(c_int,
    0))) or (strlen(b) == @as(usize,
    0))) {
        global_n = a;
        global_t = b;
        _ = restore_range(@ptrCast(@alignCast(@constCast(&ix))));
        return tokrange[@bitCast(@as(isize, @intCast(ix)))].*.param;
    }
    rv.*.rtyp = STP;
    _ = printf("usage: restore(n, \"\" or \"|\" or \"&\" or \"^\"\n");
    return 0;
}
pub fn fcts_int(ix: c_int) callconv(.c) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    _ = &ix;
    var z: [*c]Prim = undefined;
    _ = &z;
    var n: c_int = undefined;
    _ = &n;
    if (!(flist != null)) {
        flist =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore)))
        *% @sizeOf([*c]FHtab), 83)));
        _ = fct_defs_range(@ptrCast(@alignCast(@constCast(&ix))));
    }
    {
        n = 0;
        while (n < @as(c_int, 512)) : (n += 1) {
            z =
        flist[@bitCast(@as(isize, @intCast(ix)))].*.fht
        [@bitCast(@as(isize, @intCast(n)))].*.p;
            if (z.*.jmp != null) {
                z = z.*.jmp;
                if (z.*.prv != null) {
                    z.*.prv.*.mark += 1;
                } else {
                    z.*.mark += 1;
                }
            } else {
                z.*.mark += 1;
            }
        }
    }
}
pub export fn reset_int(ix: c_int) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    _ = &ix;
    _ = clear_range(@ptrCast(@alignCast(@constCast(&ix))));
}
pub fn new_scalar(arg_s: [*c]u8, arg_ix: c_int) callconv(.c) void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var s = arg_s;
    _ = &s;
    var ix = arg_ix;
    _ = &ix;
    var g: [*c]Var_nm = mk_var(s, 0, ix);
    _ = &g;
    if (g != null) {
        if (verbose != 0) {
            _ = printf("global scalar %s\n", s);
        }
        g.*.cdepth = 0;
    } else {
        _ = fprintf(__acrt_iob_func(2), "error: global decl of %s failed, cpu %d\n", s, ix);
    }
}
pub fn new_global(arg_q: [*c]Lextok) callconv(.c) void {
    var q = arg_q;
    _ = &q;
    var i: c_int = undefined;
    _ = &i;
    if (q.*.typ != @as(c_int, 260)) {
        _ = printf("new_global: unexpected type %d\n", q.*.typ);
        return;
    }
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            if ((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, '['))) {
                new_array(q.*.s, i);
            } else {
                new_scalar(q.*.s, i);
            }
        }
    }
}
pub fn handle_global(arg_t: [*c]Lextok) callconv(.c) void {
    var t = arg_t;
    _ = &t;
    if (!(t != null)) {
        return;
    }
    handle_global(t.*.lft);
    if (t.*.typ == @as(c_int, ',')) {
        new_global(t.*.rgt);
    } else if (t.*.typ == @as(c_int, 260)) {
        new_global(t);
    }
}
pub fn bad_ref(arg_n: [*c]const Var_nm,
arg_rv: [*c]const Rtype, arg_from:
[*c]const Lextok) callconv(.c) void
{
    var n = arg_n;
    _ = &n;
    var rv = arg_rv;
    _ = &rv;
    var from = arg_from;
    _ = &from;
    if (!(n != null)) {
        _ = fprintf(__acrt_iob_func(2), "error: '%s' not found\n", from.*.s);
    } else if (rv.*.rtyp != @as(Renum, PTR)) {
        _ =
        fprintf(__acrt_iob_func(2), "error: '%s' bad token ref, type %d\n",
        from.*.s, rv.*.rtyp);
    }
}
pub fn handle_arg(arg_ref_p: [*c][*c]Prim,
arg_from: [*c]Lextok, arg_rv: [*c]Rtype,
ix: c_int) callconv(.c) [*c]Prim
{
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var from = arg_from;
    _ = &from;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    if (!(from != null)) {
        _ = fprintf(__acrt_iob_func(2), "error: add/del_pattern (internal error)\n");
        return null;
    }
    if (from.*.typ != @as(c_int, 260)) {
        eval_prog(ref_p, from, rv, ix);
        if (rv.*.rtyp == @as(Renum, PTR)) {
            return rv.*.ptr;
        }
        _ = fprintf(__acrt_iob_func(2), "error: bad add/del_pattern call\n");
        return null;
    }
    if (from.*.typ != @as(c_int, 260)) {
        _ = fprintf(__acrt_iob_func(2), "error: bad add/del_pattern command\n");
        return null;
    }
    n = get_var(ref_p, from, rv, ix);
    if ((!(n != null) or (rv.*.rtyp != @as(Renum, PTR))) or !(n.*.pm != null)) {
        bad_ref(n, rv, from);
        return null;
    }
    return n.*.pm;
}
pub fn get_cumulative(arg_ref_p:
[*c][*c]Prim, arg_q: [*c]Lextok,
arg_rv: [*c]Rtype, arg_with_start:
c_int, ix: c_int) callconv(.c) c_int
{
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var with_start = arg_with_start;
    _ = &with_start;
    _ = &ix;
    var cntr: c_int = undefined;
    _ = &cntr;
    var nb: c_int = 0;
    _ = &nb;
    var cumulative: ulong = undefined;
    _ = &cumulative;
    var na: c_int = undefined;
    _ = &na;
    var sv: c_int = 0;
    _ = &sv;
    na = array_sz(q.*.lft.*.s, ix);
    if (na <= @as(c_int, 0)) {
        return 1;
    }
    if (with_start != 0) {
        eval_prog(ref_p, q.*.rgt, rv, ix);
        if ((rv.*.rtyp == @as(Renum, STR)) and (isdigit(rv.*.s[@as(c_int, 0)]) != 0)) {
            rv.*.val = @floatFromInt(atoi(rv.*.s));
        } else if (rv.*.rtyp != @as(Renum, VAL)) {
            return 2;
        }
        sv =
        __zibra_cast: { const __zibra_value
        = rv.*.val; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; };
        nb = (na - sv) - @as(c_int, 1);
        rv.*.s = array_ix(q.*.lft.*.s, nb, ix);
        rv.*.rtyp = STR;
        _ = !!((nb >= @as(c_int, 0)) and (nb < na)) or ((blk: {
            _assert("nb >= 0 && nb < na", "cobra_prog.y", 4414);
            break :blk 0;
        }) != 0);
    }
    eval_aname(ref_p, q, rv, ix);
    _ = !!(rv.*.rtyp == @as(Renum, STR)) or ((blk: {
        _assert("rv->rtyp == STR", "cobra_prog.y", 4423);
        break :blk 0;
    }) != 0);
    cumulative = hash2_cum(rv.*.s, 0);
    {
        cntr = 1;
        while (cntr < na) : (cntr += 1) {
            nb = if (nb == @as(c_int, 0)) na - @as(c_int, 1) else nb - @as(c_int, 1);
            rv.*.s = array_ix(q.*.lft.*.s, nb, ix);
            rv.*.rtyp = STR;
            eval_aname(ref_p, q, rv, ix);
            _ = !!(rv.*.rtyp == @as(Renum, STR)) or ((blk: {
                _assert("rv->rtyp == STR", "cobra_prog.y", 4431);
                break :blk 0;
            }) != 0);
            cumulative = hash2_cum(rv.*.s, cntr);
        }
    }
    rv.*.val = @floatFromInt(cumulative);
    rv.*.rtyp = VAL;
    return 0;
}
pub fn name_to_set(arg_ref_p: [*c]
[*c]Prim, arg_q: [*c]Lextok, arg_rv:
[*c]Rtype, arg_ix: c_int) callconv(.c)
void {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var ix = arg_ix;
    _ = &ix;
    var v: [*c]Var_nm = undefined;
    _ = &v;
    var n: [*c]Lextok = q.*.lft;
    _ = &n;
    blk: {
        switch (n.*.typ) {
            @as(c_int, 259) => {
                rv.*.ptr = cp_pset(n.*.s, q.*.rgt, ix);
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 260) => {
                rv.*.ptr = cp_pset(n.*.s, q.*.rgt, ix);
                if (@as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))) == @as(?*anyopaque, null)) {
                    v = get_var(ref_p, n, rv, ix);
                    if (rv.*.rtyp == @as(Renum, STR)) {
                        rv.*.ptr = cp_pset(v.*.s, q.*.rgt, ix);
                    }
                    if ((verbose != 0) and !(rv.*.ptr != null)) {
                        _ =
        fprintf(__acrt_iob_func(2), "warning: no such set '%s'\n",
        if ((v != null) and (v.*.s != null))
        v.*.s else n.*.s);
                    }
                }
                rv.*.rtyp = PTR;
                break :blk;
            },
            else => {
                _ = fprintf(__acrt_iob_func(2), "error: pset arg is not a name, " ++
        "variable, or string'\n");
                rv.*.ptr = null;
                rv.*.rtyp = STP;
                show_error(__acrt_iob_func(2), q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            },
        }
    }
}
pub export fn set_string_type(arg_c: [*c]Lextok, arg_s: [*c]u8) void {
    var c = arg_c;
    _ = &c;
    var s = arg_s;
    _ = &s;
    if (c != null) {
        c.*.typ = 259;
        c.*.s = s;
    }
}
pub const eSIZE: c_int = 258;
pub const eNR: c_int = 259;
pub const eNAME: c_int = 260;
pub const eOR: c_int = 263;
pub const eAND: c_int = 264;
pub const eEQ: c_int = 265;
pub const eNE: c_int = 266;
pub const eGT: c_int = 267;
pub const eLT: c_int = 268;
pub const eGE: c_int = 269;
pub const eLE: c_int = 270;
pub const eUMIN: c_int = 271;
pub const enum_tok_eval = c_uint;
pub fn tok_prog2eval(arg_t: c_int) callconv(.c) c_int {
    var t = arg_t;
    _ = &t;
    blk: {
        switch (t) {
            @as(c_int, 279) => {
                t = eSIZE;
                break :blk;
            },
            @as(c_int, 258) => {
                t = eNR;
                break :blk;
            },
            @as(c_int, 260) => {
                t = eNAME;
                break :blk;
            },
            @as(c_int, 363) => {
                t = eOR;
                break :blk;
            },
            @as(c_int, 364) => {
                t = eAND;
                break :blk;
            },
            @as(c_int, 368) => {
                t = eEQ;
                break :blk;
            },
            @as(c_int, 369) => {
                t = eNE;
                break :blk;
            },
            @as(c_int, 370) => {
                t = eGT;
                break :blk;
            },
            @as(c_int, 371) => {
                t = eLT;
                break :blk;
            },
            @as(c_int, 372) => {
                t = eGE;
                break :blk;
            },
            @as(c_int, 373) => {
                t = eLE;
                break :blk;
            },
            else => {},
        }
    }
    return t;
}
pub fn convert_prog2eval(arg_p: [*c]Lextok) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    if (!(p != null)) {
        return;
    }
    p.*.typ = tok_prog2eval(p.*.typ);
    convert_prog2eval(p.*.lft);
    convert_prog2eval(p.*.rgt);
}
pub export fn slice_set(arg_x: [*c]Named, arg_constraint: [*c]Lextok, arg_commandline: c_int) void {
    var x = arg_x;
    _ = &x;
    var constraint = arg_constraint;
    _ = &constraint;
    var commandline = arg_commandline;
    _ = &commandline;
    var p: [*c]Prim = undefined;
    _ = &p;
    var last_p: [*c]Prim = null;
    _ = &last_p;
    if ((!(constraint != null) or !(x != null)) or !(x.*.cloned != null)) {
        return;
    }
    {
        p = x.*.cloned;
        while (p != null) : (p = p.*.nxt) {
            var irv: Rtype = undefined;
            _ = &irv;
            irv.val = @floatFromInt(@as(c_int, 0));
            irv.rtyp = VAL;
            if (constraint.*.typ == @as(c_int, 259)) {
                var s: [*c]Prim = p.*.jmp;
                _ = &s;
                var e: [*c]Prim = p.*.bound;
                _ = &e;
                while (s.*.seq <= e.*.seq) {
                    if (strcmp(s.*.txt, constraint.*.s) == @as(c_int, 0)) {
                        irv.val = @floatFromInt(@as(c_int, 1));
                        break;
                    }
                    s = s.*.nxt;
                }
            } else {
                if (commandline != 0) {
                    var s: [*c]Prim = p.*.jmp;
                    _ = &s;
                    var e: [*c]Prim = p.*.bound;
                    _ = &e;
                    convert_prog2eval(constraint);
                    while (s.*.seq <= e.*.seq) {
                        irv.val = @floatFromInt(evaluate(s, constraint, 0, 0));
                        if (irv.val != @as(f32, @floatFromInt(@as(c_int, 0)))) {
                            break;
                        }
                        s = s.*.nxt;
                    }
                } else {
                    var s: [*c]Prim = p.*.jmp;
                    _ = &s;
                    var e: [*c]Prim = p.*.bound;
                    _ = &e;
                    while (s.*.seq <= e.*.seq) {
                        eval_prog(&s, constraint, &irv, 0);
                        if (irv.val > @as(f32, @floatFromInt(@as(c_int, 0)))) {
                            break;
                        }
                        s = s.*.nxt;
                    }
                }
            }
            if (irv.rtyp != @as(Renum, VAL)) {
                _ = fprintf(__acrt_iob_func(2), "pset %s: bad constraint\n", x.*.nm);
                break;
            }
            if (irv.val == @as(f32, @floatFromInt(@as(c_int, 0)))) {
                if (!(last_p != null)) {
                    x.*.cloned = x.*.cloned.*.nxt;
                    if (x.*.cloned != null) {
                        x.*.cloned.*.prv = null;
                    }
                } else {
                    last_p.*.nxt = p.*.nxt;
                    if (p.*.nxt != null) {
                        p.*.nxt.*.prv = last_p;
                    }
                }
                continue;
            }
            last_p = p;
        }
    }
}
pub fn convert_list2set(arg_ref_p:
[*c][*c]Prim, arg_q: [*c]Lextok,
arg_rv: [*c]Rtype, ix: c_int) callconv(.c)
void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
var __zibra_v62682_ref_p: @TypeOf(arg_ref_p) = undefined;
var __zibra_v62688_q: @TypeOf(arg_q) = undefined;
var __zibra_v62694_rv: @TypeOf(arg_rv) = undefined;
var __zibra_v62706_lst: [*c]Var_nm = undefined;
var __zibra_v62714_nm: [*c]Prim = undefined;
var __zibra_pc: usize = 25;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_pc = if (__zibra_v62714_nm != null) 3 else 0; continue :__zibra_machine;
},
2 => {
__zibra_v62714_nm = __zibra_v62714_nm.*.nxt;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
add_pattern(__zibra_v62688_q.*.rgt.*.s,
"list2set", __zibra_v62714_nm.*.jmp,
__zibra_v62714_nm.*.bound, ix);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v62714_nm = __zibra_v62706_lst.*.pm;
__zibra_pc = 1; continue :__zibra_machine;
},
5 => {
return;
},
6 => {
__zibra_v62694_rv.*.rtyp = 275;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
show_error(__acrt_iob_func(2), __zibra_v62688_q.*.lnr);
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (__zibra_v62688_q != null) 7 else 6; continue :__zibra_machine;
},
9 => {
_ = fprintf(__acrt_iob_func(2), "error: no list '%s'\n", __zibra_v62688_q.*.lft.*.s);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_pc =
if ((!(__zibra_v62706_lst != null)
or !(__zibra_v62706_lst.*.pm != null))
or (__zibra_v62706_lst.*.rtyp !=
@as(Renum, PTR))) 9 else 4; continue
:__zibra_machine;
},
11 => {
__zibra_v62706_lst = get_var(__zibra_v62682_ref_p, __zibra_v62688_q.*.lft, __zibra_v62694_rv, ix);
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = 8; continue :__zibra_machine;

},
13 => {
_ = fprintf(__acrt_iob_func(2), "error: usage list2set listname \"setname\"\n");
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc =
if ((((!(__zibra_v62688_q != null)
or !(__zibra_v62688_q.*.lft != null))
or !(__zibra_v62688_q.*.rgt != null))
or (__zibra_v62688_q.*.rgt.*.typ
!= @as(c_int, 259))) or (__zibra_v62688_q.*.lft.*.typ
!= @as(c_int, 260))) 13 else 11;
continue :__zibra_machine;
},
15 => {
_ = &__zibra_v62714_nm;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v62714_nm = undefined;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
_ = &__zibra_v62706_lst;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v62706_lst = undefined;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
_ = &ix;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
_ = &__zibra_v62694_rv;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v62694_rv = arg_rv;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
_ = &__zibra_v62688_q;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v62688_q = arg_q;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
_ = &__zibra_v62682_ref_p;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v62682_ref_p = arg_ref_p;
__zibra_pc = 24; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn dot_chain(arg_p: [*c]Prim,
arg_q: [*c]Lextok, arg_rv: [*c]Rtype,
arg_ix: c_int) callconv(.c) void
{
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var p = arg_p;
    _ = &p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    var ix = arg_ix;
    _ = &ix;
    var pp: [*c]Prim = null;
    _ = &pp;
    _ = !!((q.*.typ == @as(c_int, '.')) and (q.*.rgt != null)) or ((blk: {
        _assert("q->typ == '.' && q->rgt", "cobra_prog.y", 4633);
        break :blk 0;
    }) != 0);
    if (q.*.lft != null) {
        blk: {
            switch (q.*.lft.*.typ) {
                @as(c_int, 300) => {
                    pp = if (p != null) p.*.jmp else p;
                    break :blk;
                },
                @as(c_int, 295) => {
                    pp = if (p != null) p.*.bound else p;
                    break :blk;
                },
                @as(c_int, 298) => {
                    pp = if (p != null) p.*.nxt else p;
                    break :blk;
                },
                @as(c_int, 299) => {
                    pp = if (p != null) p.*.prv else p;
                    break :blk;
                },
                else => {
                    _ = fprintf(__acrt_iob_func(2), "error: bad dot chain\n");
                    show_error(__acrt_iob_func(2), q.*.lnr);
                    unwind_stack(ix);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    rv.*.rtyp = STP;
                    return;
                },
            }
        }
        p = pp;
        if ((p != null) and (q.*.rgt.*.typ == @as(c_int, '.'))) {
            dot_chain(p, q.*.rgt, rv, ix);
            return;
        }
    }
    get_field(p, q.*.rgt, rv);
}
pub export fn eval_prog(arg_ref_p:
[*c][*c]Prim, arg_q: [*c]Lextok,
arg_rv: [*c]Rtype, ix: c_int) void
{
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
var __zibra_v63120_ref_p: @TypeOf(arg_ref_p) = undefined;
var __zibra_v63126_q: @TypeOf(arg_q) = undefined;
var __zibra_v63132_rv: @TypeOf(arg_rv) = undefined;
var __zibra_v63144_p: [*c]Prim = undefined;
var __zibra_v63151_tmp: Rtype = undefined;
var __zibra_v64335_a: [*c]Prim = undefined;
var __zibra_v64343_b: [*c]Prim = undefined;
var __zibra_v64749_str: [*c]u8 = undefined;
var __zibra_v65011_vn: [*c]Var_nm = undefined;
var __zibra_v65370_vn: [*c]Var_nm = undefined;
var __zibra_v65509_ofd: [*c]FILE = undefined;
var __zibra_v65627_vn1: [*c]Var_nm = undefined;
var __zibra_v65726_vn2: [*c]Var_nm = undefined;
var __zibra_v65852_tptr: [*c]u8 = undefined;
var __zibra_v65891_nlen: c_int = undefined;
var __zibra_v66030_tv: c_int = undefined;
var __zibra_v66240_tv: c_int = undefined;
var __zibra_v70535_d: [*c]Prim = undefined;
var __zibra_v70873_n: [*c]Var_nm = undefined;
var __zibra_v71449_f: [*c]Prim = undefined;
var __zibra_v71457_u: [*c]Prim = undefined;
var __zibra_v71498_tmp_nm: [*c]u8 = undefined;
var __zibra_v71551_n: [*c]Var_nm = undefined;
var __zibra_v71818_n: [*c]Var_nm = undefined;
var __zibra_v71839_h1: ulong = undefined;
var __zibra_v71783_h1: ulong = undefined;
var __zibra_v71984_n: [*c]Var_nm = undefined;
var __zibra_v72188_z: [*c]Prim = undefined;
var __zibra_v72324_from_nr: c_int = undefined;
var __zibra_v72331_upto_nr: c_int = undefined;
var __zibra_v72339_from_fnm: [*c]u8 = undefined;
var __zibra_v73168_zz: Lextok = undefined;
var __zibra_v73175_yy: Lextok = undefined;
var __zibra_v73391_n: [*c]Var_nm = undefined;
var __zibra_pc: usize = 1161;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
return;
},
1 => {
__zibra_pc = 1146; continue :__zibra_machine;

},
2 => {
_ = printf("' val %f --> str: %s\n",
__zibra_v63132_rv.*.val, if (__zibra_v63132_rv.*.rtyp
== @as(Renum, STR)) __zibra_v63132_rv.*.s
else @as([*c]u8, @constCast("")));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
what_type(__acrt_iob_func(1), __zibra_v63132_rv.*.rtyp);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
_ = printf("--end eval_prog rv: '");
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
doindent();
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug
== @as(c_int, 2)) 5 else 1; continue
:__zibra_machine;
},
7 => {
__zibra_v63126_q = null;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v63126_q = __zibra_v63126_q.*.a;
__zibra_pc = 6; continue :__zibra_machine;
},
9 => {
__zibra_v63126_q = null;
__zibra_pc = 6; continue :__zibra_machine;
},
10 => {
__zibra_pc = switch (__zibra_v63126_q.*.typ) {
@as(c_int, ';'), @as(c_int, '='),
@as(c_int, 339), @as(c_int, 340),
@as(c_int, 325), @as(c_int, 378),
@as(c_int, 379), @as(c_int, 357),
@as(c_int, 358), @as(c_int, 359),
@as(c_int, 360), @as(c_int, 361),
@as(c_int, 362), @as(c_int, 269),
@as(c_int, 273), @as(c_int, 274),
@as(c_int, 353), @as(c_int, 354),
@as(c_int, 272), @as(c_int, 271),
@as(c_int, 263), @as(c_int, 301),
@as(c_int, 281), @as(c_int, 302),
@as(c_int, 322), @as(c_int, 323),
@as(c_int, 324), @as(c_int, 330),
@as(c_int, 332), @as(c_int, 334),
@as(c_int, 335), @as(c_int, 336),
@as(c_int, 347), @as(c_int, 348),
@as(c_int, 343), @as(c_int, 344),
@as(c_int, 345), @as(c_int, 346),
@as(c_int, 349), @as(c_int, 350),
@as(c_int, 351), @as(c_int, 352),
@as(c_int, 333) => 8,
@as(c_int, 282) => 6,
else => 9,
}; continue :__zibra_machine;
},
11 => {
__zibra_pc =
if (((__zibra_v63132_rv.*.rtyp ==
@as(Renum, STP)) or (__zibra_v63132_rv.*.rtyp
== @as(Renum, PRCD))) or !(__zibra_v63126_q
!= null)) 7 else 10; continue :__zibra_machine;
},
12 => {
__zibra_v63132_rv.*.val = @floatFromInt(__zibra_v63126_q.*.val);
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 1));
__zibra_pc = 11; continue :__zibra_machine;
},
14 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
15 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@intFromBool(!(strcmp(if
(__zibra_v63144_p != null) __zibra_v63144_p.*.txt
else @as([*c]u8, @constCast("")),
__zibra_v63126_q.*.rgt.*.s) != 0)));
__zibra_pc = 11; continue :__zibra_machine;
},
16 => {
__zibra_v63132_rv.*.val = @floatFromInt(ref_at_type(__zibra_v63144_p, __zibra_v63126_q.*.rgt.*.s));
__zibra_pc = 11; continue :__zibra_machine;
},
17 => {
__zibra_v63132_rv.*.val = @floatFromInt(ix);
__zibra_pc = 11; continue :__zibra_machine;
},
18 => {
__zibra_v63132_rv.*.val = @floatFromInt(Ncore);
__zibra_pc = 11; continue :__zibra_machine;
},
19 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 11; continue :__zibra_machine;
},
20 => {
__zibra_v63132_rv.*.ptr = tokrange[@bitCast(@as(isize, @intCast(ix)))].*.from;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 11; continue :__zibra_machine;
},
22 => {
__zibra_v63132_rv.*.ptr = tokrange[@bitCast(@as(isize, @intCast(ix)))].*.upto;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 11; continue :__zibra_machine;
},
24 => {
__zibra_v63132_rv.*.ptr = prim;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 11; continue :__zibra_machine;
},
26 => {
__zibra_v63132_rv.*.ptr = plst;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_v63132_rv.*.val =
@floatFromInt(nr_marks_int(__zibra_cast:
{ const __zibra_value = __zibra_v63132_rv.*.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }, ix));
__zibra_pc = 11; continue :__zibra_machine;
},
28 => {
return;
},
29 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("marks")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 34 else 33; continue :__zibra_machine;
},
36 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 35 else 27; continue
:__zibra_machine;
},
37 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 36; continue :__zibra_machine;
},
38 => {
_ = sprintf(__zibra_v63132_rv.*.s,
"%d", @as(c_int, __zibra_cast: {
const __zibra_value = round(atof(__zibra_v63132_rv.*.s));
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }));
__zibra_pc = 11; continue :__zibra_machine;
},
39 => {
return;
},
40 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("int")), @as([*c]u8,
@constCast("rv->rtyp == STR")));
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 45 else 44; continue :__zibra_machine;
},
47 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 46 else 38; continue
:__zibra_machine;
},
48 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
_ = sprintf(__zibra_v63132_rv.*.s, "%f", atof(__zibra_v63132_rv.*.s));
__zibra_pc = 11; continue :__zibra_machine;
},
50 => {
return;
},
51 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("tofloat")), @as(
[*c]u8, @constCast("rv->rtyp == STR")));
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 56 else 55; continue :__zibra_machine;
},
58 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 57 else 49; continue
:__zibra_machine;
},
59 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v63132_rv.*.val = @floatFromInt(array_sz(__zibra_v63126_q.*.rgt.*.s, ix));
__zibra_pc = 11; continue :__zibra_machine;
},
61 => {
return;
},
62 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("size")), @as([*c]u8,
@constCast("q->rgt && q->rgt->typ == NAME")));
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 67 else 66; continue :__zibra_machine;
},
69 => {
__zibra_pc =
if (!((__zibra_v63126_q.*.rgt !=
null) and (__zibra_v63126_q.*.rgt.*.typ
== @as(c_int, 260)))) 68 else 60;
continue :__zibra_machine;
},
70 => {
__zibra_v63132_rv.*.val =
@floatFromInt(do_sum(__zibra_v63120_ref_p,
__zibra_v63126_q.*.rgt, __zibra_v63132_rv,
ix));
__zibra_pc = 11; continue :__zibra_machine;
},
71 => {
__zibra_v63132_rv.*.s =
array_ix(__zibra_v63126_q.*.rgt.*.s,
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
72 => {
__zibra_v63132_rv.*.rtyp = STR;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
return;
},
74 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("index2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 79 else 78; continue :__zibra_machine;
},
81 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 80 else 72; continue
:__zibra_machine;
},
82 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
return;
},
84 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("retrieve")),
@as([*c]u8, @constCast("q->rgt && q->rgt->typ == NAME")));
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 89 else 88; continue :__zibra_machine;
},
91 => {
__zibra_pc =
if (!((__zibra_v63126_q.*.rgt !=
null) and (__zibra_v63126_q.*.rgt.*.typ
== @as(c_int, 260)))) 90 else 82;
continue :__zibra_machine;
},
92 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
93 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 92; continue :__zibra_machine;
},
94 => {
set_ranges(__zibra_v64335_a, __zibra_v64343_b, 10);
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_v64343_b = __zibra_v63132_rv.*.ptr;
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
return;
},
97 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 97; continue :__zibra_machine;
},
99 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("set_range2")),
@as([*c]u8, @constCast("rv->rtyp == PTR")));
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 101; continue :__zibra_machine;
},
103 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 102 else 101; continue :__zibra_machine;
},
104 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, PTR))) 103 else 95; continue
:__zibra_machine;
},
105 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 104; continue :__zibra_machine;
},
106 => {
__zibra_v64335_a = __zibra_v63132_rv.*.ptr;
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
return;
},
108 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 108; continue :__zibra_machine;
},
110 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("set_range1")),
@as([*c]u8, @constCast("rv->rtyp == PTR")));
__zibra_pc = 111; continue :__zibra_machine;
},
113 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 113 else 112; continue :__zibra_machine;
},
115 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, PTR))) 114 else 106; continue
:__zibra_machine;
},
116 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
_ = &__zibra_v64343_b;
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
__zibra_v64343_b = undefined;
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
_ = &__zibra_v64335_a;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v64335_a = undefined;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
substr(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
122 => {
convert_list2set(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
123 => {
split(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
124 => {
gsub(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
125 => {
do_strstr(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
126 => {
do_strrstr(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
127 => {
do_strcmp(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
128 => {
__zibra_v63132_rv.*.val = @floatFromInt(strlen(__zibra_v63132_rv.*.s));
__zibra_pc = 11; continue :__zibra_machine;
},
129 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 128; continue :__zibra_machine;
},
130 => {
return;
},
131 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 130; continue :__zibra_machine;
},
132 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 131; continue :__zibra_machine;
},
133 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 132; continue :__zibra_machine;
},
134 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 133; continue :__zibra_machine;
},
135 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("strlen")), @as(
[*c]u8, @constCast("rv->rtyp == STR")));
__zibra_pc = 134; continue :__zibra_machine;
},
136 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 136 else 135; continue :__zibra_machine;
},
138 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 137 else 129; continue
:__zibra_machine;
},
139 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_pc = 862; continue :__zibra_machine;

},
141 => {
_ = fprintf(__acrt_iob_func(2), "error: 'open %s %s' failed\n",
__zibra_v64749_str, __zibra_v63126_q.*.lft.*.s);
__zibra_pc = 140; continue :__zibra_machine;
},
142 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v63132_rv.*.ptr)))
== @as(?*anyopaque, null)) 141 else
11; continue :__zibra_machine;
},
143 => {
__zibra_v63132_rv.*.ptr =
@ptrCast(@alignCast(fopen(@ptrCast(@alignCast(__zibra_v64749_str)),
@ptrCast(@alignCast(__zibra_v63126_q.*.lft.*.s)))));
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_pc = 862; continue :__zibra_machine;

},
146 => {
_ = fprintf(__acrt_iob_func(2), "error: the second arg to 'open' should be r, w, or a\n");
__zibra_pc = 145; continue :__zibra_machine;
},
147 => {
__zibra_pc =
if (((__zibra_v63126_q.*.lft.*.typ
!= @as(c_int, 260)) and (__zibra_v63126_q.*.lft.*.typ
!= @as(c_int, 259))) or (((strcmp(__zibra_v63126_q.*.lft.*.s,
"r") != @as(c_int, 0)) and (strcmp(__zibra_v63126_q.*.lft.*.s,
"w") != @as(c_int, 0))) and (strcmp(__zibra_v63126_q.*.lft.*.s,
"a") != @as(c_int, 0)))) 146 else
144; continue :__zibra_machine;
},
148 => {
__zibra_v64749_str = __zibra_v63132_rv.*.s;
__zibra_pc = 147; continue :__zibra_machine;
},
149 => {
__zibra_pc = 862; continue :__zibra_machine;

},
150 => {
_ = fprintf(__acrt_iob_func(2), "error: args to 'open' should be strings\n");
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp != @as(Renum,
STR)) 150 else 148; continue :__zibra_machine;
},
152 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
__zibra_v64749_str = __zibra_v63126_q.*.rgt.*.s;
__zibra_pc = 147; continue :__zibra_machine;
},
154 => {
__zibra_pc =
if (__zibra_v63126_q.*.rgt.*.typ
!= @as(c_int, 259)) 152 else 153;
continue :__zibra_machine;
},
155 => {
__zibra_pc = 862; continue :__zibra_machine;

},
156 => {
_ = fprintf(__acrt_iob_func(2), "error: missing arg to open\n");
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
__zibra_pc =
if (!(__zibra_v63126_q.*.lft != null)
or !(__zibra_v63126_q.*.rgt != null))
156 else 154; continue :__zibra_machine;
},
158 => {
_ = &__zibra_v64749_str;
__zibra_pc = 157; continue :__zibra_machine;
},
159 => {
__zibra_v64749_str = undefined;
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
__zibra_pc = 862; continue :__zibra_machine;

},
161 => {
_ = fprintf(__acrt_iob_func(2), "error: close %s failed\n", __zibra_v63126_q.*.rgt.*.s);
__zibra_pc = 160; continue :__zibra_machine;
},
162 => {
__zibra_pc =
if (__zibra_v63132_rv.*.val != @as(f32,
@floatFromInt(@as(c_int, 0)))) 161
else 11; continue :__zibra_machine;
},
163 => {
__zibra_v63132_rv.*.val = @floatFromInt(fclose(@ptrCast(@alignCast(__zibra_v65011_vn.*.pm))));
__zibra_pc = 162; continue :__zibra_machine;
},
164 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
return;
},
166 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 165; continue :__zibra_machine;
},
167 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 168; continue :__zibra_machine;
},
170 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("close")), @as(
[*c]u8, @constCast("vn != NULL")));
__zibra_pc = 169; continue :__zibra_machine;
},
171 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 170; continue :__zibra_machine;
},
172 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 171 else 170; continue :__zibra_machine;
},
173 => {
__zibra_pc =
if (!(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v65011_vn)))
!= @as(?*anyopaque, null))) 172 else
164; continue :__zibra_machine;
},
174 => {
_ = &__zibra_v65011_vn;
__zibra_pc = 173; continue :__zibra_machine;
},
175 => {
__zibra_v65011_vn = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 174; continue :__zibra_machine;
},
176 => {
__zibra_pc = 862; continue :__zibra_machine;

},
177 => {
_ = fprintf(__acrt_iob_func(2), "error: arg to 'close' must be a varname\n");
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
__zibra_pc =
if (!(__zibra_v63126_q.*.rgt != null)
or (__zibra_v63126_q.*.rgt.*.typ
!= @as(c_int, 260))) 177 else 175;
continue :__zibra_machine;
},
179 => {
__zibra_v63132_rv.*.val = @floatFromInt(unlink(@ptrCast(@alignCast(__zibra_v63132_rv.*.s))));
__zibra_pc = 11; continue :__zibra_machine;
},
180 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
__zibra_pc = 862; continue :__zibra_machine;

},
182 => {
_ = fprintf(__acrt_iob_func(2), "error: arg to 'unlink' must be a string\n");
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp != @as(Renum,
STR)) 182 else 180; continue :__zibra_machine;
},
184 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 183; continue :__zibra_machine;
},
185 => {
__zibra_pc = 862; continue :__zibra_machine;

},
186 => {
_ = fprintf(__acrt_iob_func(2), "error: arg to 'unlink' missing\n");
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
__zibra_pc = if (!(__zibra_v63126_q.*.lft != null)) 186 else 184; continue :__zibra_machine;
},
188 => {
__zibra_pc = 862; continue :__zibra_machine;

},
189 => {
_ = fprintf(__acrt_iob_func(2), "error: exec '%s' failed\n", __zibra_v63132_rv.*.s);
__zibra_pc = 188; continue :__zibra_machine;
},
190 => {
__zibra_pc =
if (__zibra_v63132_rv.*.val < @as(f32,
@floatFromInt(@as(c_int, 0)))) 189
else 11; continue :__zibra_machine;
},
191 => {
__zibra_v63132_rv.*.val = @floatFromInt(system(@ptrCast(@alignCast(__zibra_v63132_rv.*.s))));
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
__zibra_pc = 862; continue :__zibra_machine;

},
194 => {
_ = fprintf(__acrt_iob_func(2), "error: arg to 'exec' must be a string\n");
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp != @as(Renum,
STR)) 194 else 192; continue :__zibra_machine;
},
196 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_pc = 862; continue :__zibra_machine;

},
198 => {
_ = fprintf(__acrt_iob_func(2), "error: arg to 'exec' missing\n");
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
__zibra_pc = if (!(__zibra_v63126_q.*.lft != null)) 198 else 196; continue :__zibra_machine;
},
200 => {
unlock_print(ix);
__zibra_pc = 11; continue :__zibra_machine;
},
201 => {
has_lock[@bitCast(@as(isize, @intCast(ix)))] = 0;
__zibra_pc = 200; continue :__zibra_machine;
},
202 => {
track_fd = __zibra_v65509_ofd;
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
print_format(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
print_args(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 202; continue :__zibra_machine;
},
205 => {
__zibra_pc =
if (format_string(__zibra_v63126_q.*.lft)
!= 0) 203 else 204; continue :__zibra_machine;
},
206 => {
track_fd = @ptrCast(@alignCast(__zibra_v65370_vn.*.pm));
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_v65509_ofd = track_fd;
__zibra_pc = 206; continue :__zibra_machine;
},
208 => {
_ = &__zibra_v65509_ofd;
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
__zibra_v65509_ofd = undefined;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
has_lock[@bitCast(@as(isize, @intCast(ix)))] = 360;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
lock_print(ix);
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
return;
},
213 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 214; continue :__zibra_machine;
},
216 => {
tok2txt(__zibra_v63126_q, __acrt_iob_func(2));
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lnr, @as([*c]u8,
@constCast("puts")), @as([*c]u8,
@constCast("has_lock[ix] == 0")));
__zibra_pc = 216; continue :__zibra_machine;
},
218 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 218 else 217; continue :__zibra_machine;
},
220 => {
__zibra_pc =
if (!(has_lock[@bitCast(@as(isize,
@intCast(ix)))] == @as(c_int, 0)))
219 else 211; continue :__zibra_machine;
},
221 => {
__zibra_pc = 862; continue :__zibra_machine;

},
222 => {
_ = fprintf(__acrt_iob_func(2), "error: puts bad file descriptor\n");
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
__zibra_pc =
if ((@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v65370_vn)))
== @as(?*anyopaque, null)) or (__zibra_v65370_vn.*.rtyp
!= @as(Renum, PTR))) 222 else 220;
continue :__zibra_machine;
},
224 => {
_ = &__zibra_v65370_vn;
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
__zibra_v65370_vn = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
__zibra_pc = 862; continue :__zibra_machine;

},
227 => {
_ = fprintf(__acrt_iob_func(2), "error: bad syntax 'puts' command\n");
__zibra_pc = 226; continue :__zibra_machine;
},
228 => {
__zibra_pc =
if ((!(__zibra_v63126_q.*.rgt !=
null) or !(__zibra_v63126_q.*.lft
!= null)) or (__zibra_v63126_q.*.rgt.*.typ
!= @as(c_int, 260))) 227 else 225;
continue :__zibra_machine;
},
229 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
230 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
_ = strcpy(__zibra_v65726_vn2.*.s, "EOF");
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
__zibra_v65726_vn2.*.s[@bitCast(@as(isize,
@intCast(__zibra_v65891_nlen - @as(c_int,
1))))] = '\x00';
__zibra_pc = 230; continue :__zibra_machine;
},
233 => {
__zibra_pc =
if ((@as(c_int, __zibra_v65726_vn2.*.s
[@bitCast(@as(isize, @intCast(__zibra_v65891_nlen
- @as(c_int, 1))))]) == @as(c_int,
'\n')) or (@as(c_int, __zibra_v65726_vn2.*.s
[@bitCast(@as(isize, @intCast(__zibra_v65891_nlen
- @as(c_int, 1))))]) == @as(c_int,
'\r'))) 232 else 230; continue :__zibra_machine;
},
234 => {
_ = &__zibra_v65891_nlen;
__zibra_pc = 233; continue :__zibra_machine;
},
235 => {
__zibra_v65891_nlen = @bitCast(@as(c_uint, @truncate(strlen(__zibra_v65726_vn2.*.s))));
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
__zibra_pc =
if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v65852_tptr)))
== @as(?*anyopaque, null)) 231 else
235; continue :__zibra_machine;
},
237 => {
_ = &__zibra_v65852_tptr;
__zibra_pc = 236; continue :__zibra_machine;
},
238 => {
__zibra_v65852_tptr =
fgets(__zibra_v65726_vn2.*.s, 512,
@ptrCast(@alignCast(__zibra_v65627_vn1.*.pm)));
__zibra_pc = 237; continue :__zibra_machine;
},
239 => {
__zibra_v65726_vn2.*.rtyp = STR;
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
__zibra_v65726_vn2.*.s = @ptrCast(@alignCast(hmalloc(512, ix, 144)));
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
__zibra_pc =
if (strlen(__zibra_v65726_vn2.*.s)
< @as(usize, 512)) 240 else 239;
continue :__zibra_machine;
},
242 => {
return;
},
243 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 242; continue :__zibra_machine;
},
244 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 245; continue :__zibra_machine;
},
247 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("gets")), @as([*c]u8,
@constCast("vn2 != NULL")));
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 247; continue :__zibra_machine;
},
249 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 248 else 247; continue :__zibra_machine;
},
250 => {
__zibra_pc =
if (!(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v65726_vn2)))
!= @as(?*anyopaque, null))) 249 else
241; continue :__zibra_machine;
},
251 => {
_ = &__zibra_v65726_vn2;
__zibra_pc = 250; continue :__zibra_machine;
},
252 => {
__zibra_v65726_vn2 = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 251; continue :__zibra_machine;
},
253 => {
return;
},
254 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 253; continue :__zibra_machine;
},
255 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 254; continue :__zibra_machine;
},
256 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 255; continue :__zibra_machine;
},
257 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 256; continue :__zibra_machine;
},
258 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("gets")), @as([*c]u8,
@constCast("vn1 != NULL")));
__zibra_pc = 257; continue :__zibra_machine;
},
259 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 258; continue :__zibra_machine;
},
260 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 259 else 258; continue :__zibra_machine;
},
261 => {
__zibra_pc =
if (!(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v65627_vn1)))
!= @as(?*anyopaque, null))) 260 else
252; continue :__zibra_machine;
},
262 => {
_ = &__zibra_v65627_vn1;
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_v65627_vn1 = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 262; continue :__zibra_machine;
},
264 => {
__zibra_pc = 862; continue :__zibra_machine;

},
265 => {
_ = fprintf(__acrt_iob_func(2), "error: bad syntax 'gets' command\n");
__zibra_pc = 264; continue :__zibra_machine;
},
266 => {
__zibra_pc =
if (((!(__zibra_v63126_q.*.rgt !=
null) or !(__zibra_v63126_q.*.lft
!= null)) or (__zibra_v63126_q.*.rgt.*.typ
!= @as(c_int, 260))) or (__zibra_v63126_q.*.lft.*.typ
!= @as(c_int, 260))) 265 else 263;
continue :__zibra_machine;
},
267 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
268 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 267; continue :__zibra_machine;
},
269 => {
fcts_int(ix);
__zibra_pc = 268; continue :__zibra_machine;
},
270 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
271 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 270; continue :__zibra_machine;
},
272 => {
reset_int(ix);
__zibra_pc = 271; continue :__zibra_machine;
},
273 => {
__zibra_v63132_rv.*.val =
@floatFromInt(save_int(__zibra_v66030_tv,
__zibra_v63132_rv.*.s, __zibra_v63132_rv,
ix));
__zibra_pc = 11; continue :__zibra_machine;
},
274 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 273; continue :__zibra_machine;
},
275 => {
return;
},
276 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 275; continue :__zibra_machine;
},
277 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 276; continue :__zibra_machine;
},
278 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 277; continue :__zibra_machine;
},
279 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 278; continue :__zibra_machine;
},
280 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("save")), @as([*c]u8,
@constCast("rv->rtyp == STR")));
__zibra_pc = 279; continue :__zibra_machine;
},
281 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 280; continue :__zibra_machine;
},
282 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 281 else 280; continue :__zibra_machine;
},
283 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 282 else 274; continue
:__zibra_machine;
},
284 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 283; continue :__zibra_machine;
},
285 => {
__zibra_v66030_tv =
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 284; continue :__zibra_machine;
},
286 => {
return;
},
287 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 286; continue :__zibra_machine;
},
288 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 287; continue :__zibra_machine;
},
289 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 288; continue :__zibra_machine;
},
290 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 289; continue :__zibra_machine;
},
291 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("save")), @as([*c]u8,
@constCast("rv->rtyp == VAL")));
__zibra_pc = 290; continue :__zibra_machine;
},
292 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 291; continue :__zibra_machine;
},
293 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 292 else 291; continue :__zibra_machine;
},
294 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 293 else 285; continue
:__zibra_machine;
},
295 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 294; continue :__zibra_machine;
},
296 => {
_ = &__zibra_v66030_tv;
__zibra_pc = 295; continue :__zibra_machine;
},
297 => {
__zibra_v66030_tv = undefined;
__zibra_pc = 296; continue :__zibra_machine;
},
298 => {
__zibra_v63132_rv.*.val =
@floatFromInt(restore_int(__zibra_v66240_tv,
__zibra_v63132_rv.*.s, __zibra_v63132_rv,
ix));
__zibra_pc = 11; continue :__zibra_machine;
},
299 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 298; continue :__zibra_machine;
},
300 => {
return;
},
301 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 300; continue :__zibra_machine;
},
302 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 301; continue :__zibra_machine;
},
303 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 302; continue :__zibra_machine;
},
304 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 303; continue :__zibra_machine;
},
305 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("restore")), @as(
[*c]u8, @constCast("rv->rtyp == STR")));
__zibra_pc = 304; continue :__zibra_machine;
},
306 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 305; continue :__zibra_machine;
},
307 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 306 else 305; continue :__zibra_machine;
},
308 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 307 else 299; continue
:__zibra_machine;
},
309 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 308; continue :__zibra_machine;
},
310 => {
__zibra_v66240_tv =
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 309; continue :__zibra_machine;
},
311 => {
return;
},
312 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 311; continue :__zibra_machine;
},
313 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 312; continue :__zibra_machine;
},
314 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 313; continue :__zibra_machine;
},
315 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 314; continue :__zibra_machine;
},
316 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("restore")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 315; continue :__zibra_machine;
},
317 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 316; continue :__zibra_machine;
},
318 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 317 else 316; continue :__zibra_machine;
},
319 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 318 else 310; continue
:__zibra_machine;
},
320 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 319; continue :__zibra_machine;
},
321 => {
_ = &__zibra_v66240_tv;
__zibra_pc = 320; continue :__zibra_machine;
},
322 => {
__zibra_v66240_tv = undefined;
__zibra_pc = 321; continue :__zibra_machine;
},
323 => {
__zibra_v63132_rv.*.val = @floatFromInt(re_matches(__zibra_v63120_ref_p, __zibra_v63126_q, ix));
__zibra_pc = 11; continue :__zibra_machine;
},
324 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 323; continue :__zibra_machine;
},
325 => {
convert2string(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
326 => {
__zibra_v63132_rv.*.val = @floatCast(atof(__zibra_v63132_rv.*.s));
__zibra_pc = 11; continue :__zibra_machine;
},
327 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 326; continue :__zibra_machine;
},
328 => {
return;
},
329 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 328; continue :__zibra_machine;
},
330 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 329; continue :__zibra_machine;
},
331 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 330; continue :__zibra_machine;
},
332 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 331; continue :__zibra_machine;
},
333 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("atoi")), @as([*c]u8,
@constCast("rv->rtyp == STR")));
__zibra_pc = 332; continue :__zibra_machine;
},
334 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 333; continue :__zibra_machine;
},
335 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 334 else 333; continue :__zibra_machine;
},
336 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 335 else 327; continue
:__zibra_machine;
},
337 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp != @as(Renum,
VAL)) 336 else 11; continue :__zibra_machine;
},
338 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 337; continue :__zibra_machine;
},
339 => {
eval_aname(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
340 => {
__zibra_v63132_rv.*.s = derive_string(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, ix, null);
__zibra_pc = 339; continue :__zibra_machine;
},
341 => {
__zibra_v63132_rv.*.rtyp = STR;
__zibra_pc = 340; continue :__zibra_machine;
},
342 => {
convert2string(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 339; continue :__zibra_machine;
},
343 => {
return;
},
344 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 343; continue :__zibra_machine;
},
345 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 344; continue :__zibra_machine;
},
346 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 345; continue :__zibra_machine;
},
347 => {
tok2txt(__zibra_v63126_q, __acrt_iob_func(2));
__zibra_pc = 346; continue :__zibra_machine;
},
348 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lnr, @as([*c]u8,
@constCast("[")), @as([*c]u8, @constCast("q->rgt")));
__zibra_pc = 347; continue :__zibra_machine;
},
349 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 348; continue :__zibra_machine;
},
350 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 349 else 348; continue :__zibra_machine;
},
351 => {
__zibra_pc = if (!(__zibra_v63126_q.*.rgt != null)) 350 else 342; continue :__zibra_machine;
},
352 => {
return;
},
353 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 352; continue :__zibra_machine;
},
354 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 353; continue :__zibra_machine;
},
355 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 354; continue :__zibra_machine;
},
356 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 355; continue :__zibra_machine;
},
357 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, if
(__zibra_v63126_q.*.lft != null)
__zibra_v63126_q.*.lft.*.s else @as(
[*c]u8, @constCast("?")), @as([*c]u8,
@constCast("q->lft && (q->lft->typ == NAME)")));
__zibra_pc = 356; continue :__zibra_machine;
},
358 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 357; continue :__zibra_machine;
},
359 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 358 else 357; continue :__zibra_machine;
},
360 => {
__zibra_pc =
if (!((__zibra_v63126_q.*.lft !=
null) and (__zibra_v63126_q.*.lft.*.typ
== @as(c_int, 260)))) 359 else 351;
continue :__zibra_machine;
},
361 => {
__zibra_pc =
if ((__zibra_v63126_q.*.rgt != null)
and (__zibra_v63126_q.*.rgt.*.typ
== @as(c_int, ','))) 341 else 360;
continue :__zibra_machine;
},
362 => {
do_or(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
363 => {
do_and(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
364 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63151_tmp.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }) | @as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63132_rv.*.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }));
__zibra_pc = 11; continue :__zibra_machine;
},
365 => {
return;
},
366 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 365; continue :__zibra_machine;
},
367 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 366; continue :__zibra_machine;
},
368 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 367; continue :__zibra_machine;
},
369 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 368; continue :__zibra_machine;
},
370 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 369; continue :__zibra_machine;
},
371 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 370; continue :__zibra_machine;
},
372 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 371 else 370; continue :__zibra_machine;
},
373 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 372 else 364; continue
:__zibra_machine;
},
374 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 373; continue :__zibra_machine;
},
375 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 374; continue :__zibra_machine;
},
376 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 375; continue :__zibra_machine;
},
377 => {
return;
},
378 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 377; continue :__zibra_machine;
},
379 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 378; continue :__zibra_machine;
},
380 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 379; continue :__zibra_machine;
},
381 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 380; continue :__zibra_machine;
},
382 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 381; continue :__zibra_machine;
},
383 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 382; continue :__zibra_machine;
},
384 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 383 else 382; continue :__zibra_machine;
},
385 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 384 else 376; continue
:__zibra_machine;
},
386 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 385; continue :__zibra_machine;
},
387 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("|")));
__zibra_pc = 386; continue :__zibra_machine;
},
388 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 387; continue :__zibra_machine;
},
389 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 388; continue :__zibra_machine;
},
390 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 389 else 385; continue :__zibra_machine;
},
391 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 390; continue :__zibra_machine;
},
392 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 391; continue :__zibra_machine;
},
393 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 392; continue :__zibra_machine;
},
394 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63151_tmp.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }) & @as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63132_rv.*.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }));
__zibra_pc = 11; continue :__zibra_machine;
},
395 => {
return;
},
396 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 395; continue :__zibra_machine;
},
397 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 396; continue :__zibra_machine;
},
398 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 397; continue :__zibra_machine;
},
399 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 398; continue :__zibra_machine;
},
400 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 399; continue :__zibra_machine;
},
401 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 400; continue :__zibra_machine;
},
402 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 401 else 400; continue :__zibra_machine;
},
403 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 402 else 394; continue
:__zibra_machine;
},
404 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 403; continue :__zibra_machine;
},
405 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 404; continue :__zibra_machine;
},
406 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 405; continue :__zibra_machine;
},
407 => {
return;
},
408 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 407; continue :__zibra_machine;
},
409 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 408; continue :__zibra_machine;
},
410 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 409; continue :__zibra_machine;
},
411 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 410; continue :__zibra_machine;
},
412 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 411; continue :__zibra_machine;
},
413 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 412; continue :__zibra_machine;
},
414 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 413 else 412; continue :__zibra_machine;
},
415 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 414 else 406; continue
:__zibra_machine;
},
416 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 415; continue :__zibra_machine;
},
417 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("&")));
__zibra_pc = 416; continue :__zibra_machine;
},
418 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 417; continue :__zibra_machine;
},
419 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 418; continue :__zibra_machine;
},
420 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 419 else 415; continue :__zibra_machine;
},
421 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 420; continue :__zibra_machine;
},
422 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 421; continue :__zibra_machine;
},
423 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 422; continue :__zibra_machine;
},
424 => {
binexp(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
425 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63151_tmp.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }) << __zibra_shift_count(@as(c_int,
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; })));
__zibra_pc = 11; continue :__zibra_machine;
},
426 => {
return;
},
427 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 426; continue :__zibra_machine;
},
428 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 427; continue :__zibra_machine;
},
429 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 428; continue :__zibra_machine;
},
430 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 429; continue :__zibra_machine;
},
431 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 430; continue :__zibra_machine;
},
432 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 431; continue :__zibra_machine;
},
433 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 432 else 431; continue :__zibra_machine;
},
434 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 433 else 425; continue
:__zibra_machine;
},
435 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 434; continue :__zibra_machine;
},
436 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 435; continue :__zibra_machine;
},
437 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 436; continue :__zibra_machine;
},
438 => {
return;
},
439 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 438; continue :__zibra_machine;
},
440 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 439; continue :__zibra_machine;
},
441 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 440; continue :__zibra_machine;
},
442 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 441; continue :__zibra_machine;
},
443 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 442; continue :__zibra_machine;
},
444 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 443; continue :__zibra_machine;
},
445 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 444 else 443; continue :__zibra_machine;
},
446 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 445 else 437; continue
:__zibra_machine;
},
447 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 446; continue :__zibra_machine;
},
448 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("<<")));
__zibra_pc = 447; continue :__zibra_machine;
},
449 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 448; continue :__zibra_machine;
},
450 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 449; continue :__zibra_machine;
},
451 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 450 else 446; continue :__zibra_machine;
},
452 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 451; continue :__zibra_machine;
},
453 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 452; continue :__zibra_machine;
},
454 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 453; continue :__zibra_machine;
},
455 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63151_tmp.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }) >> __zibra_shift_count(@as(c_int,
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; })));
__zibra_pc = 11; continue :__zibra_machine;
},
456 => {
return;
},
457 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 456; continue :__zibra_machine;
},
458 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 457; continue :__zibra_machine;
},
459 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 458; continue :__zibra_machine;
},
460 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 459; continue :__zibra_machine;
},
461 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 460; continue :__zibra_machine;
},
462 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 461; continue :__zibra_machine;
},
463 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 462 else 461; continue :__zibra_machine;
},
464 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 463 else 455; continue
:__zibra_machine;
},
465 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 464; continue :__zibra_machine;
},
466 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 465; continue :__zibra_machine;
},
467 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 466; continue :__zibra_machine;
},
468 => {
return;
},
469 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 468; continue :__zibra_machine;
},
470 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 469; continue :__zibra_machine;
},
471 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 470; continue :__zibra_machine;
},
472 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 471; continue :__zibra_machine;
},
473 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 472; continue :__zibra_machine;
},
474 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 473; continue :__zibra_machine;
},
475 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 474 else 473; continue :__zibra_machine;
},
476 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 475 else 467; continue
:__zibra_machine;
},
477 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 476; continue :__zibra_machine;
},
478 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast(">>")));
__zibra_pc = 477; continue :__zibra_machine;
},
479 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 478; continue :__zibra_machine;
},
480 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 479; continue :__zibra_machine;
},
481 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 480 else 476; continue :__zibra_machine;
},
482 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 481; continue :__zibra_machine;
},
483 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 482; continue :__zibra_machine;
},
484 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 483; continue :__zibra_machine;
},
485 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63151_tmp.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }) ^ @as(c_int, __zibra_cast:
{ const __zibra_value = __zibra_v63132_rv.*.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; }));
__zibra_pc = 11; continue :__zibra_machine;
},
486 => {
return;
},
487 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 486; continue :__zibra_machine;
},
488 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 487; continue :__zibra_machine;
},
489 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 488; continue :__zibra_machine;
},
490 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 489; continue :__zibra_machine;
},
491 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 490; continue :__zibra_machine;
},
492 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 491; continue :__zibra_machine;
},
493 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 492 else 491; continue :__zibra_machine;
},
494 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 493 else 485; continue
:__zibra_machine;
},
495 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 494; continue :__zibra_machine;
},
496 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 495; continue :__zibra_machine;
},
497 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 496; continue :__zibra_machine;
},
498 => {
return;
},
499 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 498; continue :__zibra_machine;
},
500 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 499; continue :__zibra_machine;
},
501 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 500; continue :__zibra_machine;
},
502 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 501; continue :__zibra_machine;
},
503 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 502; continue :__zibra_machine;
},
504 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 503; continue :__zibra_machine;
},
505 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 504 else 503; continue :__zibra_machine;
},
506 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 505 else 497; continue
:__zibra_machine;
},
507 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 506; continue :__zibra_machine;
},
508 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("^")));
__zibra_pc = 507; continue :__zibra_machine;
},
509 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 508; continue :__zibra_machine;
},
510 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 509; continue :__zibra_machine;
},
511 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 510 else 506; continue :__zibra_machine;
},
512 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 511; continue :__zibra_machine;
},
513 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 512; continue :__zibra_machine;
},
514 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 513; continue :__zibra_machine;
},
515 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@intFromBool(__zibra_v63151_tmp.val
> __zibra_v63132_rv.*.val));
__zibra_pc = 11; continue :__zibra_machine;
},
516 => {
return;
},
517 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 516; continue :__zibra_machine;
},
518 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 517; continue :__zibra_machine;
},
519 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 518; continue :__zibra_machine;
},
520 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 519; continue :__zibra_machine;
},
521 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 520; continue :__zibra_machine;
},
522 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 521; continue :__zibra_machine;
},
523 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 522 else 521; continue :__zibra_machine;
},
524 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 523 else 515; continue
:__zibra_machine;
},
525 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 524; continue :__zibra_machine;
},
526 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 525; continue :__zibra_machine;
},
527 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 526; continue :__zibra_machine;
},
528 => {
return;
},
529 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 528; continue :__zibra_machine;
},
530 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 529; continue :__zibra_machine;
},
531 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 530; continue :__zibra_machine;
},
532 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 531; continue :__zibra_machine;
},
533 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 532; continue :__zibra_machine;
},
534 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 533; continue :__zibra_machine;
},
535 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 534 else 533; continue :__zibra_machine;
},
536 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 535 else 527; continue
:__zibra_machine;
},
537 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 536; continue :__zibra_machine;
},
538 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast(">")));
__zibra_pc = 537; continue :__zibra_machine;
},
539 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 538; continue :__zibra_machine;
},
540 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 539; continue :__zibra_machine;
},
541 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 540 else 536; continue :__zibra_machine;
},
542 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 541; continue :__zibra_machine;
},
543 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 542; continue :__zibra_machine;
},
544 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 543; continue :__zibra_machine;
},
545 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@intFromBool(__zibra_v63151_tmp.val
< __zibra_v63132_rv.*.val));
__zibra_pc = 11; continue :__zibra_machine;
},
546 => {
return;
},
547 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 546; continue :__zibra_machine;
},
548 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 547; continue :__zibra_machine;
},
549 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 548; continue :__zibra_machine;
},
550 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 549; continue :__zibra_machine;
},
551 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 550; continue :__zibra_machine;
},
552 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 551; continue :__zibra_machine;
},
553 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 552 else 551; continue :__zibra_machine;
},
554 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 553 else 545; continue
:__zibra_machine;
},
555 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 554; continue :__zibra_machine;
},
556 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 555; continue :__zibra_machine;
},
557 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 556; continue :__zibra_machine;
},
558 => {
return;
},
559 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 558; continue :__zibra_machine;
},
560 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 559; continue :__zibra_machine;
},
561 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 560; continue :__zibra_machine;
},
562 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 561; continue :__zibra_machine;
},
563 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 562; continue :__zibra_machine;
},
564 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 563; continue :__zibra_machine;
},
565 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 564 else 563; continue :__zibra_machine;
},
566 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 565 else 557; continue
:__zibra_machine;
},
567 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 566; continue :__zibra_machine;
},
568 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("<")));
__zibra_pc = 567; continue :__zibra_machine;
},
569 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 568; continue :__zibra_machine;
},
570 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 569; continue :__zibra_machine;
},
571 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 570 else 566; continue :__zibra_machine;
},
572 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 571; continue :__zibra_machine;
},
573 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 572; continue :__zibra_machine;
},
574 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 573; continue :__zibra_machine;
},
575 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@intFromBool(__zibra_v63151_tmp.val
>= __zibra_v63132_rv.*.val));
__zibra_pc = 11; continue :__zibra_machine;
},
576 => {
return;
},
577 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 576; continue :__zibra_machine;
},
578 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 577; continue :__zibra_machine;
},
579 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 578; continue :__zibra_machine;
},
580 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 579; continue :__zibra_machine;
},
581 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 580; continue :__zibra_machine;
},
582 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 581; continue :__zibra_machine;
},
583 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 582 else 581; continue :__zibra_machine;
},
584 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 583 else 575; continue
:__zibra_machine;
},
585 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 584; continue :__zibra_machine;
},
586 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 585; continue :__zibra_machine;
},
587 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 586; continue :__zibra_machine;
},
588 => {
return;
},
589 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 588; continue :__zibra_machine;
},
590 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 589; continue :__zibra_machine;
},
591 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 590; continue :__zibra_machine;
},
592 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 591; continue :__zibra_machine;
},
593 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 592; continue :__zibra_machine;
},
594 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 593; continue :__zibra_machine;
},
595 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 594 else 593; continue :__zibra_machine;
},
596 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 595 else 587; continue
:__zibra_machine;
},
597 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 596; continue :__zibra_machine;
},
598 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast(">=")));
__zibra_pc = 597; continue :__zibra_machine;
},
599 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 598; continue :__zibra_machine;
},
600 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 599; continue :__zibra_machine;
},
601 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 600 else 596; continue :__zibra_machine;
},
602 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 601; continue :__zibra_machine;
},
603 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 602; continue :__zibra_machine;
},
604 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 603; continue :__zibra_machine;
},
605 => {
__zibra_v63132_rv.*.val =
@floatFromInt(@intFromBool(__zibra_v63151_tmp.val
<= __zibra_v63132_rv.*.val));
__zibra_pc = 11; continue :__zibra_machine;
},
606 => {
return;
},
607 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 606; continue :__zibra_machine;
},
608 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 607; continue :__zibra_machine;
},
609 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 608; continue :__zibra_machine;
},
610 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 609; continue :__zibra_machine;
},
611 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 610; continue :__zibra_machine;
},
612 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 611; continue :__zibra_machine;
},
613 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 612 else 611; continue :__zibra_machine;
},
614 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 613 else 605; continue
:__zibra_machine;
},
615 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 614; continue :__zibra_machine;
},
616 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 615; continue :__zibra_machine;
},
617 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 616; continue :__zibra_machine;
},
618 => {
return;
},
619 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 618; continue :__zibra_machine;
},
620 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 619; continue :__zibra_machine;
},
621 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 620; continue :__zibra_machine;
},
622 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 621; continue :__zibra_machine;
},
623 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 622; continue :__zibra_machine;
},
624 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 623; continue :__zibra_machine;
},
625 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 624 else 623; continue :__zibra_machine;
},
626 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 625 else 617; continue
:__zibra_machine;
},
627 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 626; continue :__zibra_machine;
},
628 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("<=")));
__zibra_pc = 627; continue :__zibra_machine;
},
629 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 628; continue :__zibra_machine;
},
630 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 629; continue :__zibra_machine;
},
631 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 630 else 626; continue :__zibra_machine;
},
632 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 631; continue :__zibra_machine;
},
633 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 632; continue :__zibra_machine;
},
634 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 633; continue :__zibra_machine;
},
635 => {
plus(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
636 => {
__zibra_v63132_rv.*.val = __zibra_v63151_tmp.val - __zibra_v63132_rv.*.val;
__zibra_pc = 11; continue :__zibra_machine;
},
637 => {
return;
},
638 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 637; continue :__zibra_machine;
},
639 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 638; continue :__zibra_machine;
},
640 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 639; continue :__zibra_machine;
},
641 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 640; continue :__zibra_machine;
},
642 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 641; continue :__zibra_machine;
},
643 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 642; continue :__zibra_machine;
},
644 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 643 else 642; continue :__zibra_machine;
},
645 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 644 else 636; continue
:__zibra_machine;
},
646 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 645; continue :__zibra_machine;
},
647 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 646; continue :__zibra_machine;
},
648 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 647; continue :__zibra_machine;
},
649 => {
return;
},
650 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 649; continue :__zibra_machine;
},
651 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 650; continue :__zibra_machine;
},
652 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 651; continue :__zibra_machine;
},
653 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 652; continue :__zibra_machine;
},
654 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 653; continue :__zibra_machine;
},
655 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 654; continue :__zibra_machine;
},
656 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 655 else 654; continue :__zibra_machine;
},
657 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 656 else 648; continue
:__zibra_machine;
},
658 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 657; continue :__zibra_machine;
},
659 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("-")));
__zibra_pc = 658; continue :__zibra_machine;
},
660 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 659; continue :__zibra_machine;
},
661 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 660; continue :__zibra_machine;
},
662 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 661 else 657; continue :__zibra_machine;
},
663 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 662; continue :__zibra_machine;
},
664 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 663; continue :__zibra_machine;
},
665 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 664; continue :__zibra_machine;
},
666 => {
__zibra_v63132_rv.*.val = __zibra_v63151_tmp.val * __zibra_v63132_rv.*.val;
__zibra_pc = 11; continue :__zibra_machine;
},
667 => {
return;
},
668 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 667; continue :__zibra_machine;
},
669 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 668; continue :__zibra_machine;
},
670 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 669; continue :__zibra_machine;
},
671 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 670; continue :__zibra_machine;
},
672 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("binop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 671; continue :__zibra_machine;
},
673 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 672; continue :__zibra_machine;
},
674 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 673 else 672; continue :__zibra_machine;
},
675 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 674 else 666; continue
:__zibra_machine;
},
676 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 675; continue :__zibra_machine;
},
677 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 676; continue :__zibra_machine;
},
678 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 677; continue :__zibra_machine;
},
679 => {
return;
},
680 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 679; continue :__zibra_machine;
},
681 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 680; continue :__zibra_machine;
},
682 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 681; continue :__zibra_machine;
},
683 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 682; continue :__zibra_machine;
},
684 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("binop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 683; continue :__zibra_machine;
},
685 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 684; continue :__zibra_machine;
},
686 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 685 else 684; continue :__zibra_machine;
},
687 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 686 else 678; continue
:__zibra_machine;
},
688 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(1));
__zibra_pc = 687; continue :__zibra_machine;
},
689 => {
_ = printf(" \t'%s'\trgt: ", @as([*c]u8, @constCast("*")));
__zibra_pc = 688; continue :__zibra_machine;
},
690 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(1));
__zibra_pc = 689; continue :__zibra_machine;
},
691 => {
_ = printf("%d binop='\tlft: ", __zibra_v63126_q.*.lnr);
__zibra_pc = 690; continue :__zibra_machine;
},
692 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 691 else 687; continue :__zibra_machine;
},
693 => {
str2val(&__zibra_v63151_tmp);
__zibra_pc = 692; continue :__zibra_machine;
},
694 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 693; continue :__zibra_machine;
},
695 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 694; continue :__zibra_machine;
},
696 => {
__zibra_v63132_rv.*.val = __zibra_v63151_tmp.val / __zibra_v63132_rv.*.val;
__zibra_pc = 11; continue :__zibra_machine;
},
697 => {
return;
},
698 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 697; continue :__zibra_machine;
},
699 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 698; continue :__zibra_machine;
},
700 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 699; continue :__zibra_machine;
},
701 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 700; continue :__zibra_machine;
},
702 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("rbinop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL && rv->val != 0")));
__zibra_pc = 701; continue :__zibra_machine;
},
703 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 702; continue :__zibra_machine;
},
704 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 703 else 702; continue :__zibra_machine;
},
705 => {
__zibra_pc =
if (!((__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL)) and (__zibra_v63132_rv.*.val
!= @as(f32, @floatFromInt(@as(c_int,
0)))))) 704 else 696; continue :__zibra_machine;
},
706 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 705; continue :__zibra_machine;
},
707 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 706; continue :__zibra_machine;
},
708 => {
return;
},
709 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 708; continue :__zibra_machine;
},
710 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 709; continue :__zibra_machine;
},
711 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 710; continue :__zibra_machine;
},
712 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 711; continue :__zibra_machine;
},
713 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("rbinop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 712; continue :__zibra_machine;
},
714 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 713; continue :__zibra_machine;
},
715 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 714 else 713; continue :__zibra_machine;
},
716 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 715 else 707; continue
:__zibra_machine;
},
717 => {
_ = printf("rbinop='%s'\t", @as([*c]u8, @constCast("/")));
__zibra_pc = 716; continue :__zibra_machine;
},
718 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 717 else 716; continue :__zibra_machine;
},
719 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 718; continue :__zibra_machine;
},
720 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 719; continue :__zibra_machine;
},
721 => {
__zibra_v63132_rv.*.val =
@floatFromInt(__zibra_signed_remainder(@as(c_int,
__zibra_cast: { const __zibra_value
= __zibra_v63151_tmp.val; break :__zibra_cast
__zibra_unchecked: { @setRuntimeSafety(false);
break :__zibra_unchecked @intFromFloat(__zibra_value);
}; }), @as(c_int, __zibra_cast: {
const __zibra_value = __zibra_v63132_rv.*.val;
break :__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; })));
__zibra_pc = 11; continue :__zibra_machine;
},
722 => {
return;
},
723 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 722; continue :__zibra_machine;
},
724 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 723; continue :__zibra_machine;
},
725 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 724; continue :__zibra_machine;
},
726 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 725; continue :__zibra_machine;
},
727 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("rbinop2")), @as(
[*c]u8, @constCast("rv->rtyp == VAL && rv->val != 0")));
__zibra_pc = 726; continue :__zibra_machine;
},
728 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 727; continue :__zibra_machine;
},
729 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 728 else 727; continue :__zibra_machine;
},
730 => {
__zibra_pc =
if (!((__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL)) and (__zibra_v63132_rv.*.val
!= @as(f32, @floatFromInt(@as(c_int,
0)))))) 729 else 721; continue :__zibra_machine;
},
731 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 730; continue :__zibra_machine;
},
732 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 731; continue :__zibra_machine;
},
733 => {
return;
},
734 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 733; continue :__zibra_machine;
},
735 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 734; continue :__zibra_machine;
},
736 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 735; continue :__zibra_machine;
},
737 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 736; continue :__zibra_machine;
},
738 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("rbinop1")), @as(
[*c]u8, @constCast("tmp.rtyp == VAL")));
__zibra_pc = 737; continue :__zibra_machine;
},
739 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 738; continue :__zibra_machine;
},
740 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 739 else 738; continue :__zibra_machine;
},
741 => {
__zibra_pc =
if (!(__zibra_v63151_tmp.rtyp ==
@as(Renum, VAL))) 740 else 732; continue
:__zibra_machine;
},
742 => {
_ = printf("rbinop='%s'\t", @as([*c]u8, @constCast("%")));
__zibra_pc = 741; continue :__zibra_machine;
},
743 => {
__zibra_pc =
if (__zibra_v63151_tmp.rtyp != @as(Renum,
VAL)) 742 else 741; continue :__zibra_machine;
},
744 => {
__zibra_pc = if (__zibra_v63151_tmp.rtyp == @as(Renum, STP)) 11 else 743; continue :__zibra_machine;
},
745 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 744; continue :__zibra_machine;
},
746 => {
__zibra_v63132_rv.*.val = -__zibra_v63132_rv.*.val;
__zibra_pc = 11; continue :__zibra_machine;
},
747 => {
return;
},
748 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 747; continue :__zibra_machine;
},
749 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 748; continue :__zibra_machine;
},
750 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 749; continue :__zibra_machine;
},
751 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 750; continue :__zibra_machine;
},
752 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("unop")), @as([*c]u8,
@constCast("rv->rtyp == VAL")));
__zibra_pc = 751; continue :__zibra_machine;
},
753 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 752; continue :__zibra_machine;
},
754 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 753 else 752; continue :__zibra_machine;
},
755 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 754 else 746; continue
:__zibra_machine;
},
756 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 755; continue :__zibra_machine;
},
757 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 756; continue :__zibra_machine;
},
758 => {
__zibra_v63132_rv.*.val = @floatFromInt(@intFromBool(!(__zibra_v63132_rv.*.val != 0)));
__zibra_pc = 11; continue :__zibra_machine;
},
759 => {
return;
},
760 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 759; continue :__zibra_machine;
},
761 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 760; continue :__zibra_machine;
},
762 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 761; continue :__zibra_machine;
},
763 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 762; continue :__zibra_machine;
},
764 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("unop")), @as([*c]u8,
@constCast("rv->rtyp == VAL")));
__zibra_pc = 763; continue :__zibra_machine;
},
765 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 764; continue :__zibra_machine;
},
766 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 765 else 764; continue :__zibra_machine;
},
767 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 766 else 758; continue
:__zibra_machine;
},
768 => {
str2val(__zibra_v63132_rv);
__zibra_pc = 767; continue :__zibra_machine;
},
769 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 768; continue :__zibra_machine;
},
770 => {
match_anywhere(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix, __zibra_v63144_p);
__zibra_pc = 11; continue :__zibra_machine;
},
771 => {
match_at_start(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix, __zibra_v63144_p);
__zibra_pc = 11; continue :__zibra_machine;
},
772 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
773 => {
__zibra_v63132_rv.*.val = @floatFromInt(__zibra_v70535_d.*.lnr - __zibra_v63144_p.*.lnr);
__zibra_pc = 11; continue :__zibra_machine;
},
774 => {
__zibra_pc =
if (strcmp(__zibra_v70535_d.*.fnm,
__zibra_v63144_p.*.fnm) == @as(c_int,
0)) 773 else 772; continue :__zibra_machine;
},
775 => {
_ = &__zibra_v70535_d;
__zibra_pc = 774; continue :__zibra_machine;
},
776 => {
__zibra_v70535_d =
if (__zibra_v63144_p.*.bound != null)
__zibra_v63144_p.*.bound else __zibra_v63144_p.*.jmp;
__zibra_pc = 775; continue :__zibra_machine;
},
777 => {
__zibra_pc =
if ((__zibra_v63144_p != null) and
((__zibra_v63144_p.*.bound != null)
or (__zibra_v63144_p.*.jmp != null)))
776 else 772; continue :__zibra_machine;
},
778 => {
__zibra_v63132_rv.*.val =
@floatFromInt(__zibra_v63144_p.*.bound.*.lnr
- __zibra_v63144_p.*.jmp.*.lnr);
__zibra_pc = 11; continue :__zibra_machine;
},
779 => {
__zibra_pc =
if (((((((__zibra_v63144_p != null)
and (__zibra_v63144_p.*.jmp != null))
and (__zibra_v63144_p.*.bound !=
null)) and (__zibra_v63144_p.*.bound.*.seq
>= __zibra_v63144_p.*.jmp.*.seq))
and (__zibra_v63144_p.*.jmp.*.seq
> @as(c_int, 0))) and (strcmp(__zibra_v63144_p.*.jmp.*.fnm,
__zibra_v63144_p.*.bound.*.fnm) ==
@as(c_int, 0))) and (strcmp(__zibra_v63144_p.*.txt,
"Pattern") == @as(c_int, 0))) 778
else 777; continue :__zibra_machine;
},
780 => {
eval_eq(1, &__zibra_v63151_tmp, __zibra_v63132_rv);
__zibra_pc = 11; continue :__zibra_machine;
},
781 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 780; continue :__zibra_machine;
},
782 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 781; continue :__zibra_machine;
},
783 => {
eval_eq(0, &__zibra_v63151_tmp, __zibra_v63132_rv);
__zibra_pc = 11; continue :__zibra_machine;
},
784 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 783; continue :__zibra_machine;
},
785 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, &__zibra_v63151_tmp, ix);
__zibra_pc = 784; continue :__zibra_machine;
},
786 => {
do_dot(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix, __zibra_v63144_p);
__zibra_pc = 11; continue :__zibra_machine;
},
787 => {
__zibra_pc = 1146; continue :__zibra_machine;

},
788 => {
dot_chain(__zibra_v63144_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
789 => {
__zibra_pc = if (__zibra_v63126_q.*.typ == @as(c_int, '.')) 788 else 787; continue :__zibra_machine;
},
790 => {
__zibra_v63126_q = __zibra_v63126_q.*.rgt;
__zibra_pc = 789; continue :__zibra_machine;
},
791 => {
__zibra_pc =
if (!(__zibra_v63126_q.*.lft != null)
and (__zibra_v63126_q.*.rgt != null))
790 else 786; continue :__zibra_machine;
},
792 => {
unlock_print(ix);
__zibra_pc = 11; continue :__zibra_machine;
},
793 => {
has_lock[@bitCast(@as(isize, @intCast(ix)))] = 0;
__zibra_pc = 792; continue :__zibra_machine;
},
794 => {
__zibra_pc =
if (has_lock[@bitCast(@as(isize,
@intCast(ix)))] != @as(c_int, 360))
793 else 11; continue :__zibra_machine;
},
795 => {
_ = fflush(__acrt_iob_func(1));
__zibra_pc = 794; continue :__zibra_machine;
},
796 => {
print_format(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 795; continue :__zibra_machine;
},
797 => {
print_args(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 795; continue :__zibra_machine;
},
798 => {
__zibra_pc =
if (format_string(__zibra_v63126_q.*.lft)
!= 0) 796 else 797; continue :__zibra_machine;
},
799 => {
has_lock[@bitCast(@as(isize, @intCast(ix)))] = 269;
__zibra_pc = 798; continue :__zibra_machine;
},
800 => {
lock_print(ix);
__zibra_pc = 799; continue :__zibra_machine;
},
801 => {
__zibra_pc =
if (has_lock[@bitCast(@as(isize,
@intCast(ix)))] != @as(c_int, 360))
800 else 798; continue :__zibra_machine;
},
802 => {
return;
},
803 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 802; continue :__zibra_machine;
},
804 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 803; continue :__zibra_machine;
},
805 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 804; continue :__zibra_machine;
},
806 => {
tok2txt(__zibra_v63126_q, __acrt_iob_func(2));
__zibra_pc = 805; continue :__zibra_machine;
},
807 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lnr, @as([*c]u8,
@constCast("puts")), @as([*c]u8,
@constCast("has_lock[ix] != PRINT")));
__zibra_pc = 806; continue :__zibra_machine;
},
808 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 807; continue :__zibra_machine;
},
809 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 808 else 807; continue :__zibra_machine;
},
810 => {
__zibra_pc =
if (!(has_lock[@bitCast(@as(isize,
@intCast(ix)))] != @as(c_int, 269)))
809 else 801; continue :__zibra_machine;
},
811 => {
__zibra_v63132_rv.*.val = __zibra_v70873_n.*.v;
__zibra_pc = 11; continue :__zibra_machine;
},
812 => {
__zibra_v63132_rv.*.s = __zibra_v70873_n.*.s;
__zibra_pc = 11; continue :__zibra_machine;
},
813 => {
__zibra_v63132_rv.*.ptr = __zibra_v70873_n.*.pm;
__zibra_pc = 11; continue :__zibra_machine;
},
814 => {
__zibra_pc = switch (__zibra_v63132_rv.*.rtyp) {
@as(Renum, VAL) => 811,
@as(Renum, STR) => 812,
@as(Renum, PTR) => 813,
else => 11,
}; continue :__zibra_machine;
},
815 => {
_ = &__zibra_v70873_n;
__zibra_pc = 814; continue :__zibra_machine;
},
816 => {
__zibra_v70873_n = get_var(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 815; continue :__zibra_machine;
},
817 => {
get_field(__zibra_v63144_p, __zibra_v63126_q, __zibra_v63132_rv);
__zibra_pc = 11; continue :__zibra_machine;
},
818 => {
__zibra_v63132_rv.*.s = __zibra_v63126_q.*.s;
__zibra_pc = 11; continue :__zibra_machine;
},
819 => {
__zibra_v63132_rv.*.rtyp = STR;
__zibra_pc = 818; continue :__zibra_machine;
},
820 => {
do_incr_decr(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix, __zibra_v63144_p);
__zibra_pc = 11; continue :__zibra_machine;
},
821 => {
__zibra_v63144_p = __zibra_v63120_ref_p.*;
__zibra_pc = 11; continue :__zibra_machine;
},
822 => {
do_assignment(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix, __zibra_v63144_p);
__zibra_pc = 821; continue :__zibra_machine;
},
823 => {
__zibra_pc = 1146; continue :__zibra_machine;

},
824 => {
__zibra_v63126_q = __zibra_v63126_q.*.a;
__zibra_pc = 823; continue :__zibra_machine;
},
825 => {
__zibra_v63126_q.*.a = find_label(__zibra_v63126_q.*.a.*.s);
__zibra_pc = 824; continue :__zibra_machine;
},
826 => {
__zibra_pc =
if ((((__zibra_v63126_q.*.rgt !=
null) and (__zibra_v63126_q.*.rgt.*.typ
== @as(c_int, 272))) and (__zibra_v63126_q.*.a
!= null)) and (__zibra_v63126_q.*.a.*.typ
== @as(c_int, 260))) 825 else 824;
continue :__zibra_machine;
},
827 => {
_ = printf("Then\n");
__zibra_pc = 826; continue :__zibra_machine;
},
828 => {
doindent();
__zibra_pc = 827; continue :__zibra_machine;
},
829 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug
== @as(c_int, 2)) 828 else 826; continue
:__zibra_machine;
},
830 => {
__zibra_pc = 1146; continue :__zibra_machine;

},
831 => {
__zibra_v63126_q = __zibra_v63126_q.*.b;
__zibra_pc = 830; continue :__zibra_machine;
},
832 => {
__zibra_v63126_q.*.b = find_label(__zibra_v63126_q.*.b.*.s);
__zibra_pc = 831; continue :__zibra_machine;
},
833 => {
__zibra_pc =
if ((((__zibra_v63126_q.*.rgt !=
null) and (__zibra_v63126_q.*.rgt.*.typ
== @as(c_int, 272))) and (__zibra_v63126_q.*.b
!= null)) and (__zibra_v63126_q.*.b.*.typ
== @as(c_int, 260))) 832 else 831;
continue :__zibra_machine;
},
834 => {
_ = printf("Else\n");
__zibra_pc = 833; continue :__zibra_machine;
},
835 => {
doindent();
__zibra_pc = 834; continue :__zibra_machine;
},
836 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug
== @as(c_int, 2)) 835 else 833; continue
:__zibra_machine;
},
837 => {
_ = printf("Up\n");
__zibra_pc = 11; continue :__zibra_machine;
},
838 => {
doindent();
__zibra_pc = 837; continue :__zibra_machine;
},
839 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug
== @as(c_int, 2)) 838 else 11; continue
:__zibra_machine;
},
840 => {
__zibra_v63132_rv.*.rtyp = PRCD;
__zibra_pc = 839; continue :__zibra_machine;
},
841 => {
__zibra_pc = if (__zibra_v63126_q.*.b != null) 836 else 840; continue :__zibra_machine;
},
842 => {
__zibra_pc = if (__zibra_v63132_rv.*.val != 0) 829 else 841; continue :__zibra_machine;
},
843 => {
return;
},
844 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 843; continue :__zibra_machine;
},
845 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 844; continue :__zibra_machine;
},
846 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 845; continue :__zibra_machine;
},
847 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 846; continue :__zibra_machine;
},
848 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("if")), @as([*c]u8,
@constCast("rv->rtyp == VAL")));
__zibra_pc = 847; continue :__zibra_machine;
},
849 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 848; continue :__zibra_machine;
},
850 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 849 else 848; continue :__zibra_machine;
},
851 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 850 else 842; continue
:__zibra_machine;
},
852 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STP)) 11 else 851; continue :__zibra_machine;
},
853 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 852; continue :__zibra_machine;
},
854 => {
_ = printf("Up (break/return)\n");
__zibra_pc = 11; continue :__zibra_machine;
},
855 => {
doindent();
__zibra_pc = 854; continue :__zibra_machine;
},
856 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug
== @as(c_int, 2)) 855 else 11; continue
:__zibra_machine;
},
857 => {
__zibra_v63132_rv.*.rtyp = PRCD;
__zibra_pc = 856; continue :__zibra_machine;
},
858 => {
__zibra_pc = if (!(__zibra_v63126_q.*.a != null)) 857 else 11; continue :__zibra_machine;
},
859 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 11; continue :__zibra_machine;
},
860 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 859; continue :__zibra_machine;
},
861 => {
unwind_stack(ix);
__zibra_pc = 860; continue :__zibra_machine;
},
862 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 861; continue :__zibra_machine;
},
863 => {
add_pattern(__zibra_v71498_tmp_nm, null, __zibra_v71449_f, __zibra_v71457_u, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
864 => {
del_pattern(__zibra_v71498_tmp_nm, __zibra_v71449_f, __zibra_v71457_u, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
865 => {
__zibra_pc = if (__zibra_v63126_q.*.typ == @as(c_int, 339)) 863 else 864; continue :__zibra_machine;
},
866 => {
_ = printf("%s_pattern to set '%s' from %s:%d upto %s:%d\n",
if (__zibra_v63126_q.*.typ == @as(c_int,
339)) @as([*c]u8, @constCast("add"))
else @as([*c]u8, @constCast("del")),
__zibra_v71498_tmp_nm, __zibra_v71449_f.*.fnm,
__zibra_v71449_f.*.lnr, __zibra_v71457_u.*.fnm,
__zibra_v71457_u.*.lnr);
__zibra_pc = 865; continue :__zibra_machine;
},
867 => {
__zibra_pc = if (verbose != 0) 866 else 865; continue :__zibra_machine;
},
868 => {
__zibra_v71498_tmp_nm = __zibra_v63126_q.*.lft.*.s;
__zibra_pc = 867; continue :__zibra_machine;
},
869 => {
__zibra_v71498_tmp_nm = __zibra_v71551_n.*.s;
__zibra_pc = 867; continue :__zibra_machine;
},
870 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STR)) 869 else 867; continue :__zibra_machine;
},
871 => {
_ = &__zibra_v71551_n;
__zibra_pc = 870; continue :__zibra_machine;
},
872 => {
__zibra_v71551_n = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 871; continue :__zibra_machine;
},
873 => {
__zibra_pc =
if (!(is_pset(__zibra_v63126_q.*.lft.*.s)
!= 0)) 872 else 867; continue :__zibra_machine;
},
874 => {
__zibra_v71498_tmp_nm = __zibra_v63126_q.*.lft.*.s;
__zibra_pc = 873; continue :__zibra_machine;
},
875 => {
__zibra_pc = 862; continue :__zibra_machine;

},
876 => {
__zibra_pc =
if (__zibra_v63126_q.*.lft.*.typ
== @as(c_int, 260)) 874 else 875;
continue :__zibra_machine;
},
877 => {
__zibra_pc =
if (__zibra_v63126_q.*.lft.*.typ
== @as(c_int, 259)) 868 else 876;
continue :__zibra_machine;
},
878 => {
_ = &__zibra_v71498_tmp_nm;
__zibra_pc = 877; continue :__zibra_machine;
},
879 => {
__zibra_v71498_tmp_nm = @as([*c]u8, @constCast("unknown"));
__zibra_pc = 878; continue :__zibra_machine;
},
880 => {
__zibra_pc =
if ((__zibra_v71449_f != null) and
(__zibra_v71457_u != null)) 879 else
862; continue :__zibra_machine;
},
881 => {
__zibra_v71457_u =
handle_arg(__zibra_v63120_ref_p,
__zibra_v63126_q.*.rgt.*.rgt, __zibra_v63132_rv,
ix);
__zibra_pc = 880; continue :__zibra_machine;
},
882 => {
__zibra_v71449_f =
handle_arg(__zibra_v63120_ref_p,
__zibra_v63126_q.*.rgt.*.lft, __zibra_v63132_rv,
ix);
__zibra_pc = 881; continue :__zibra_machine;
},
883 => {
_ = &__zibra_v71457_u;
__zibra_pc = 882; continue :__zibra_machine;
},
884 => {
__zibra_v71457_u = undefined;
__zibra_pc = 883; continue :__zibra_machine;
},
885 => {
_ = &__zibra_v71449_f;
__zibra_pc = 884; continue :__zibra_machine;
},
886 => {
__zibra_v71449_f = undefined;
__zibra_pc = 885; continue :__zibra_machine;
},
887 => {
__zibra_pc =
if ((((__zibra_v63126_q.*.lft !=
null) and (__zibra_v63126_q.*.rgt
!= null)) and (__zibra_v63126_q.*.rgt.*.lft
!= null)) and (__zibra_v63126_q.*.rgt.*.rgt
!= null)) 886 else 862; continue
:__zibra_machine;
},
888 => {
name_to_set(__zibra_v63120_ref_p, __zibra_v63126_q, __zibra_v63132_rv, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
889 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 11; continue :__zibra_machine;
},
890 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 889; continue :__zibra_machine;
},
891 => {
unwind_stack(ix);
__zibra_pc = 890; continue :__zibra_machine;
},
892 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 891; continue :__zibra_machine;
},
893 => {
_ = fprintf(__acrt_iob_func(2), "error: hash arg %s is not an array of strings\n",
__zibra_v63126_q.*.lft.*.s);
__zibra_pc = 892; continue :__zibra_machine;
},
894 => {
__zibra_pc =
if (get_cumulative(__zibra_v63120_ref_p,
__zibra_v63126_q, __zibra_v63132_rv,
1, ix) == @as(c_int, 0)) 11 else
893; continue :__zibra_machine;
},
895 => {
__zibra_pc =
if (__zibra_v63126_q.*.lft.*.typ
== @as(c_int, 260)) 894 else 893;
continue :__zibra_machine;
},
896 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 11; continue :__zibra_machine;
},
897 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 896; continue :__zibra_machine;
},
898 => {
unwind_stack(ix);
__zibra_pc = 897; continue :__zibra_machine;
},
899 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 898; continue :__zibra_machine;
},
900 => {
_ = fprintf(__acrt_iob_func(2), "error: hash arg %s does not evaluate to " ++
"a string'\n", __zibra_v63126_q.*.lft.*.s);
__zibra_pc = 899; continue :__zibra_machine;
},
901 => {
__zibra_pc =
if (get_cumulative(__zibra_v63120_ref_p,
__zibra_v63126_q, __zibra_v63132_rv,
0, ix) == @as(c_int, 0)) 11 else
900; continue :__zibra_machine;
},
902 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 11; continue :__zibra_machine;
},
903 => {
__zibra_v63132_rv.*.val = @floatFromInt(__zibra_v71839_h1);
__zibra_pc = 902; continue :__zibra_machine;
},
904 => {
_ = &__zibra_v71839_h1;
__zibra_pc = 903; continue :__zibra_machine;
},
905 => {
__zibra_v71839_h1 = hash3(__zibra_v71818_n.*.s);
__zibra_pc = 904; continue :__zibra_machine;
},
906 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STR)) 905 else 901; continue :__zibra_machine;
},
907 => {
_ = &__zibra_v71818_n;
__zibra_pc = 906; continue :__zibra_machine;
},
908 => {
__zibra_v71818_n = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 907; continue :__zibra_machine;
},
909 => {
__zibra_pc =
if (__zibra_v63126_q.*.lft.*.typ
== @as(c_int, 260)) 908 else 900;
continue :__zibra_machine;
},
910 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 11; continue :__zibra_machine;
},
911 => {
__zibra_v63132_rv.*.val = @floatFromInt(__zibra_v71783_h1);
__zibra_pc = 910; continue :__zibra_machine;
},
912 => {
_ = &__zibra_v71783_h1;
__zibra_pc = 911; continue :__zibra_machine;
},
913 => {
__zibra_v71783_h1 = hash3(__zibra_v63132_rv.*.s);
__zibra_pc = 912; continue :__zibra_machine;
},
914 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STR)) 913 else 909; continue :__zibra_machine;
},
915 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 914; continue :__zibra_machine;
},
916 => {
__zibra_v63132_rv.*.val = @floatFromInt(setexists(__zibra_v63126_q.*.lft.*.s));
__zibra_pc = 11; continue :__zibra_machine;
},
917 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 11; continue :__zibra_machine;
},
918 => {
__zibra_v63132_rv.*.val = @floatFromInt(setexists(__zibra_v71984_n.*.s));
__zibra_pc = 917; continue :__zibra_machine;
},
919 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 917; continue :__zibra_machine;
},
920 => {
__zibra_pc =
if (__zibra_v63132_rv.*.rtyp == @as(Renum,
STR)) 918 else 919; continue :__zibra_machine;
},
921 => {
_ = &__zibra_v71984_n;
__zibra_pc = 920; continue :__zibra_machine;
},
922 => {
__zibra_v71984_n = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 921; continue :__zibra_machine;
},
923 => {
__zibra_pc =
if (__zibra_v63132_rv.*.val == @as(f32,
@floatFromInt(@as(c_int, 0)))) 922
else 11; continue :__zibra_machine;
},
924 => {
__zibra_v63132_rv.*.val = @floatFromInt(setexists(__zibra_v63126_q.*.lft.*.s));
__zibra_pc = 923; continue :__zibra_machine;
},
925 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 11; continue :__zibra_machine;
},
926 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 925; continue :__zibra_machine;
},
927 => {
unwind_stack(ix);
__zibra_pc = 926; continue :__zibra_machine;
},
928 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 927; continue :__zibra_machine;
},
929 => {
_ = fprintf(__acrt_iob_func(2), "error: arg is not a var, name, or string'\n");
__zibra_pc = 928; continue :__zibra_machine;
},
930 => {
__zibra_pc =
if (__zibra_v63126_q.*.lft.*.typ
== @as(c_int, 260)) 924 else 929;
continue :__zibra_machine;
},
931 => {
__zibra_pc =
if (__zibra_v63126_q.*.lft.*.typ
== @as(c_int, 259)) 916 else 930;
continue :__zibra_machine;
},
932 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 931; continue :__zibra_machine;
},
933 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 11; continue :__zibra_machine;
},
934 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 933; continue :__zibra_machine;
},
935 => {
unwind_stack(ix);
__zibra_pc = 934; continue :__zibra_machine;
},
936 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 935; continue :__zibra_machine;
},
937 => {
_ = fprintf(__acrt_iob_func(2), "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
ix, __zibra_v63144_p.*.seq, __zibra_v63144_p.*.lnr,
__zibra_v63126_q.*.typ);
__zibra_pc = 936; continue :__zibra_machine;
},
938 => {
__zibra_pc = if (false) 937 else 936; continue :__zibra_machine;
},
939 => {
_ = fprintf(__acrt_iob_func(2), "\n");
__zibra_pc = 938; continue :__zibra_machine;
},
940 => {
__zibra_pc = if (__zibra_v72188_z != null) 943 else 939; continue :__zibra_machine;
},
941 => {
__zibra_pc =
if (!(__zibra_v72188_z != null) or
(__zibra_v72188_z.*.lnr != __zibra_v63144_p.*.lnr))
939 else 940; continue :__zibra_machine;
},
942 => {
__zibra_v72188_z = __zibra_v72188_z.*.nxt;
__zibra_pc = 941; continue :__zibra_machine;
},
943 => {
_ = fprintf(__acrt_iob_func(2), "%s", __zibra_v72188_z.*.txt);
__zibra_pc = 942; continue :__zibra_machine;
},
944 => {
__zibra_pc =
if ((__zibra_v72188_z.*.prv != null)
and (__zibra_v72188_z.*.lnr == __zibra_v72188_z.*.prv.*.lnr))
945 else 940; continue :__zibra_machine;
},
945 => {
__zibra_v72188_z = __zibra_v72188_z.*.prv;
__zibra_pc = 944; continue :__zibra_machine;
},
946 => {
_ = &__zibra_v72188_z;
__zibra_pc = 944; continue :__zibra_machine;
},
947 => {
__zibra_v72188_z = __zibra_v63144_p;
__zibra_pc = 946; continue :__zibra_machine;
},
948 => {
_ = fprintf(__acrt_iob_func(2), "%s:%d: assertion violated at: ",
__zibra_v63144_p.*.fnm, __zibra_v63144_p.*.lnr);
__zibra_pc = 947; continue :__zibra_machine;
},
949 => {
__zibra_pc =
if (__zibra_v63132_rv.*.val == @as(f32,
@floatFromInt(@as(c_int, 0)))) 948
else 11; continue :__zibra_machine;
},
950 => {
return;
},
951 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 950; continue :__zibra_machine;
},
952 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 951; continue :__zibra_machine;
},
953 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 952; continue :__zibra_machine;
},
954 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 953; continue :__zibra_machine;
},
955 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("assert")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 954; continue :__zibra_machine;
},
956 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 955; continue :__zibra_machine;
},
957 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 956 else 955; continue :__zibra_machine;
},
958 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 957 else 949; continue
:__zibra_machine;
},
959 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 958; continue :__zibra_machine;
},
960 => {
show_line(__acrt_iob_func(1), __zibra_v72339_from_fnm,
-@as(c_int, 1), __zibra_v72324_from_nr,
__zibra_v72331_upto_nr, 0);
__zibra_pc = 11; continue :__zibra_machine;
},
961 => {
unnumbered -= 1;
__zibra_pc = 11; continue :__zibra_machine;
},
962 => {
show_line(__acrt_iob_func(1), __zibra_v72339_from_fnm,
-@as(c_int, 1), __zibra_v72324_from_nr,
__zibra_v72331_upto_nr, 0);
__zibra_pc = 961; continue :__zibra_machine;
},
963 => {
unnumbered += 1;
__zibra_pc = 962; continue :__zibra_machine;
},
964 => {
__zibra_pc = if (__zibra_v63126_q.*.typ == @as(c_int, 336)) 960 else 963; continue :__zibra_machine;
},
965 => {
__zibra_v72339_from_fnm = __zibra_v63132_rv.*.s;
__zibra_pc = 964; continue :__zibra_machine;
},
966 => {
return;
},
967 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 966; continue :__zibra_machine;
},
968 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 967; continue :__zibra_machine;
},
969 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lft.*.lnr);
__zibra_pc = 968; continue :__zibra_machine;
},
970 => {
tok2txt(__zibra_v63126_q.*.lft.*.lft, __acrt_iob_func(2));
__zibra_pc = 969; continue :__zibra_machine;
},
971 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lft.*.lnr,
@as([*c]u8, @constCast("src_ln1")),
@as([*c]u8, @constCast("rv->rtyp == STR")));
__zibra_pc = 970; continue :__zibra_machine;
},
972 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 971; continue :__zibra_machine;
},
973 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 972 else 971; continue :__zibra_machine;
},
974 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 973 else 965; continue
:__zibra_machine;
},
975 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 974; continue :__zibra_machine;
},
976 => {
return;
},
977 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 976; continue :__zibra_machine;
},
978 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 977; continue :__zibra_machine;
},
979 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.rgt.*.lnr);
__zibra_pc = 978; continue :__zibra_machine;
},
980 => {
tok2txt(__zibra_v63126_q.*.lft.*.rgt, __acrt_iob_func(2));
__zibra_pc = 979; continue :__zibra_machine;
},
981 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.rgt.*.lnr,
@as([*c]u8, @constCast("src_ln2")),
@as([*c]u8, @constCast("from_nr <= upto_nr")));
__zibra_pc = 980; continue :__zibra_machine;
},
982 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 981; continue :__zibra_machine;
},
983 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 982 else 981; continue :__zibra_machine;
},
984 => {
__zibra_pc =
if (!(__zibra_v72324_from_nr <= __zibra_v72331_upto_nr))
983 else 975; continue :__zibra_machine;
},
985 => {
__zibra_v72324_from_nr =
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 984; continue :__zibra_machine;
},
986 => {
return;
},
987 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 986; continue :__zibra_machine;
},
988 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 987; continue :__zibra_machine;
},
989 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.rgt.*.lnr);
__zibra_pc = 988; continue :__zibra_machine;
},
990 => {
tok2txt(__zibra_v63126_q.*.lft.*.rgt, __acrt_iob_func(2));
__zibra_pc = 989; continue :__zibra_machine;
},
991 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.rgt.*.lnr,
@as([*c]u8, @constCast("src_ln2")),
@as([*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 990; continue :__zibra_machine;
},
992 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 991; continue :__zibra_machine;
},
993 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 992 else 991; continue :__zibra_machine;
},
994 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 993 else 985; continue
:__zibra_machine;
},
995 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 994; continue :__zibra_machine;
},
996 => {
__zibra_v72331_upto_nr =
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 995; continue :__zibra_machine;
},
997 => {
return;
},
998 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 997; continue :__zibra_machine;
},
999 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 998; continue :__zibra_machine;
},
1000 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 999; continue :__zibra_machine;
},
1001 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 1000; continue :__zibra_machine;
},
1002 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("src_ln3")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 1001; continue :__zibra_machine;
},
1003 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 1002; continue :__zibra_machine;
},
1004 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 1003 else 1002; continue :__zibra_machine;
},
1005 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 1004 else 996;
continue :__zibra_machine;
},
1006 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 1005; continue :__zibra_machine;
},
1007 => {
return;
},
1008 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 1007; continue :__zibra_machine;
},
1009 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 1008; continue :__zibra_machine;
},
1010 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lnr);
__zibra_pc = 1009; continue :__zibra_machine;
},
1011 => {
tok2txt(__zibra_v63126_q, __acrt_iob_func(2));
__zibra_pc = 1010; continue :__zibra_machine;
},
1012 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lnr, @as([*c]u8,
@constCast("src_ln0")), @as([*c]u8,
@constCast("q->lft && q->lft->lft && q->lft->rgt && q->rgt")));
__zibra_pc = 1011; continue :__zibra_machine;
},
1013 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 1012; continue :__zibra_machine;
},
1014 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 1013 else 1012; continue :__zibra_machine;
},
1015 => {
__zibra_pc =
if (!((((__zibra_v63126_q.*.lft !=
null) and (__zibra_v63126_q.*.lft.*.lft
!= null)) and (__zibra_v63126_q.*.lft.*.rgt
!= null)) and (__zibra_v63126_q.*.rgt
!= null))) 1014 else 1006; continue
:__zibra_machine;
},
1016 => {
_ = &__zibra_v72339_from_fnm;
__zibra_pc = 1015; continue :__zibra_machine;
},
1017 => {
__zibra_v72339_from_fnm = undefined;
__zibra_pc = 1016; continue :__zibra_machine;
},
1018 => {
_ = &__zibra_v72331_upto_nr;
__zibra_pc = 1017; continue :__zibra_machine;
},
1019 => {
__zibra_v72331_upto_nr = undefined;
__zibra_pc = 1018; continue :__zibra_machine;
},
1020 => {
_ = &__zibra_v72324_from_nr;
__zibra_pc = 1019; continue :__zibra_machine;
},
1021 => {
__zibra_v72324_from_nr = undefined;
__zibra_pc = 1020; continue :__zibra_machine;
},
1022 => {
__zibra_v63132_rv.*.val = @floatFromInt(no_display);
__zibra_pc = 11; continue :__zibra_machine;
},
1023 => {
__zibra_v63132_rv.*.val = @floatFromInt(sep[@bitCast(@as(isize, @intCast(ix)))].Verbose);
__zibra_pc = 11; continue :__zibra_machine;
},
1024 => {
__zibra_v63132_rv.*.s = derive_string(__zibra_v63120_ref_p, __zibra_v63126_q, ix, null);
__zibra_pc = 11; continue :__zibra_machine;
},
1025 => {
__zibra_v63132_rv.*.rtyp = STR;
__zibra_pc = 1024; continue :__zibra_machine;
},
1026 => {
__zibra_v63132_rv.*.rtyp = PRCD;
__zibra_pc = 11; continue :__zibra_machine;
},
1027 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 1026; continue :__zibra_machine;
},
1028 => {
unwind_stack(ix);
__zibra_pc = 1027; continue :__zibra_machine;
},
1029 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 11; continue :__zibra_machine;
},
1030 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 1029; continue :__zibra_machine;
},
1031 => {
unwind_stack(ix);
__zibra_pc = 1030; continue :__zibra_machine;
},
1032 => {
_ = !!(@as(c_int, 0) != 0) or ((blk_1: {
                    _assert("0", "cobra_prog.y", 5388);
                    break :blk_1 0;
                }) != 0);
__zibra_pc = 11; continue :__zibra_machine;
},
1033 => {
__zibra_v63126_q = null;
__zibra_pc = 11; continue :__zibra_machine;
},
1034 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 1033; continue :__zibra_machine;
},
1035 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 1033; continue :__zibra_machine;
},
1036 => {
__zibra_pc = 1146; continue :__zibra_machine;

},
1037 => {
__zibra_v63126_q = __zibra_v63126_q.*.a;
__zibra_pc = 1036; continue :__zibra_machine;
},
1038 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].T_stop
!= @as(c_int, 0)) 1035 else 1037;
continue :__zibra_machine;
},
1039 => {
cpush(__zibra_v63120_ref_p, __zibra_v63126_q.*.f.*.nm.*.s,
__zibra_v63126_q.*.f.*.formal, __zibra_v63126_q.*.rgt,
__zibra_v63126_q.*.c, ix);
__zibra_pc = 1038; continue :__zibra_machine;
},
1040 => {
__zibra_pc =
if (!(__zibra_v63126_q.*.f != null)
or !(__zibra_v63126_q.*.a != null))
1034 else 1039; continue :__zibra_machine;
},
1041 => {
find_fct(__zibra_v63126_q, ix);
__zibra_pc = 1040; continue :__zibra_machine;
},
1042 => {
__zibra_pc = if (!(__zibra_v63126_q.*.f != null)) 1041 else 1040; continue :__zibra_machine;
},
1043 => {
__zibra_v63126_q.*.a = cpop(null, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
1044 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 1043; continue :__zibra_machine;
},
1045 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 1043; continue :__zibra_machine;
},
1046 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1045; continue :__zibra_machine;
},
1047 => {
__zibra_pc = if (__zibra_v63126_q.*.lft != null) 1044 else 1046; continue :__zibra_machine;
},
1048 => {
rm_aname_el(__zibra_v63120_ref_p, __zibra_v63126_q, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
1049 => {
do_lock(ix, 6);
__zibra_pc = 11; continue :__zibra_machine;
},
1050 => {
do_unlock(ix, 6);
__zibra_pc = 11; continue :__zibra_machine;
},
1051 => {
array_unify(&__zibra_v73168_zz, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
1052 => {
__zibra_v73175_yy.typ = 258;
__zibra_pc = 1051; continue :__zibra_machine;
},
1053 => {
__zibra_v73175_yy.val =
__zibra_cast: { const __zibra_value
= __zibra_v63132_rv.*.val; break
:__zibra_cast __zibra_unchecked:
{ @setRuntimeSafety(false); break
:__zibra_unchecked @intFromFloat(__zibra_value);
}; };
__zibra_pc = 1052; continue :__zibra_machine;
},
1054 => {
__zibra_v73168_zz.rgt = __zibra_v63126_q.*.rgt;
__zibra_pc = 1053; continue :__zibra_machine;
},
1055 => {
__zibra_v73168_zz.lft = &__zibra_v73175_yy;
__zibra_pc = 1054; continue :__zibra_machine;
},
1056 => {
return;
},
1057 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 1056; continue :__zibra_machine;
},
1058 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 1057; continue :__zibra_machine;
},
1059 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.lft.*.lnr);
__zibra_pc = 1058; continue :__zibra_machine;
},
1060 => {
tok2txt(__zibra_v63126_q.*.lft, __acrt_iob_func(2));
__zibra_pc = 1059; continue :__zibra_machine;
},
1061 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.lft.*.lnr, @as(
[*c]u8, @constCast("a_unify")), @as(
[*c]u8, @constCast("rv->rtyp == VAL")));
__zibra_pc = 1060; continue :__zibra_machine;
},
1062 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 1061; continue :__zibra_machine;
},
1063 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 1062 else 1061; continue :__zibra_machine;
},
1064 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, VAL))) 1063 else 1055;
continue :__zibra_machine;
},
1065 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 1064; continue :__zibra_machine;
},
1066 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 1055; continue :__zibra_machine;
},
1067 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1066; continue :__zibra_machine;
},
1068 => {
__zibra_pc = if (__zibra_v63126_q.*.lft != null) 1065 else 1067; continue :__zibra_machine;
},
1069 => {
_ = &__zibra_v73175_yy;
__zibra_pc = 1068; continue :__zibra_machine;
},
1070 => {
__zibra_v73175_yy = undefined;
__zibra_pc = 1069; continue :__zibra_machine;
},
1071 => {
_ = &__zibra_v73168_zz;
__zibra_pc = 1070; continue :__zibra_machine;
},
1072 => {
__zibra_v73168_zz = undefined;
__zibra_pc = 1071; continue :__zibra_machine;
},
1073 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 11; continue :__zibra_machine;
},
1074 => {
__zibra_v63132_rv.*.ptr.*.len = 0;
__zibra_pc = 1073; continue :__zibra_machine;
},
1075 => {
__zibra_v63132_rv.*.ptr.*.txt = blk_1: {
                    const tmp_2 = blk_2: {
                        const tmp_3 = @as([*c]u8, @constCast(""));
                        __zibra_v63132_rv.*.ptr.*.fnm = tmp_3;
                        break :blk_2 tmp_3;
                    };
                    __zibra_v63132_rv.*.ptr.*.typ = tmp_2;
                    break :blk_1 tmp_2;
                };
__zibra_pc = 1074; continue :__zibra_machine;
},
1076 => {
__zibra_v63132_rv.*.ptr.*.seq = 0;
__zibra_pc = 1075; continue :__zibra_machine;
},
1077 => {
__zibra_v63132_rv.*.ptr = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 141)));
__zibra_pc = 1076; continue :__zibra_machine;
},
1078 => {
__zibra_v63132_rv.*.s = disambiguate(__zibra_v73391_n.*.s, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
1079 => {
return;
},
1080 => {
sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
__zibra_pc = 1079; continue :__zibra_machine;
},
1081 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 1080; continue :__zibra_machine;
},
1082 => {
show_error(__acrt_iob_func(2), __zibra_v63126_q.*.rgt.*.lnr);
__zibra_pc = 1081; continue :__zibra_machine;
},
1083 => {
tok2txt(__zibra_v63126_q.*.rgt, __acrt_iob_func(2));
__zibra_pc = 1082; continue :__zibra_machine;
},
1084 => {
_ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ",
__zibra_v63126_q.*.rgt.*.lnr, @as(
[*c]u8, @constCast("disambiguate")),
@as([*c]u8, @constCast("rv->rtyp == STR")));
__zibra_pc = 1083; continue :__zibra_machine;
},
1085 => {
_ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
__zibra_pc = 1084; continue :__zibra_machine;
},
1086 => {
__zibra_pc = if (Ncore > @as(c_int, 1)) 1085 else 1084; continue :__zibra_machine;
},
1087 => {
__zibra_pc =
if (!(__zibra_v63132_rv.*.rtyp ==
@as(Renum, STR))) 1086 else 1078;
continue :__zibra_machine;
},
1088 => {
_ = &__zibra_v73391_n;
__zibra_pc = 1087; continue :__zibra_machine;
},
1089 => {
__zibra_v73391_n = get_var(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 1088; continue :__zibra_machine;
},
1090 => {
__zibra_v63132_rv.*.ptr = top(__zibra_v63126_q.*.lft.*.s, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
1091 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 1090; continue :__zibra_machine;
},
1092 => {
__zibra_v63132_rv.*.ptr = bot(__zibra_v63126_q.*.lft.*.s, ix);
__zibra_pc = 11; continue :__zibra_machine;
},
1093 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 1092; continue :__zibra_machine;
},
1094 => {
__zibra_v63132_rv.*.ptr = obtain_el(ix);
__zibra_pc = 11; continue :__zibra_machine;
},
1095 => {
__zibra_v63132_rv.*.rtyp = PTR;
__zibra_pc = 1094; continue :__zibra_machine;
},
1096 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
1097 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1096; continue :__zibra_machine;
},
1098 => {
release_el(__zibra_v63132_rv.*.ptr, ix);
__zibra_pc = 1097; continue :__zibra_machine;
},
1099 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.lft, __zibra_v63132_rv, ix);
__zibra_pc = 1098; continue :__zibra_machine;
},
1100 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
1101 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1100; continue :__zibra_machine;
},
1102 => {
pop_top(__zibra_v63126_q.*.lft.*.s, ix);
__zibra_pc = 1101; continue :__zibra_machine;
},
1103 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
1104 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1103; continue :__zibra_machine;
},
1105 => {
pop_bot(__zibra_v63126_q.*.lft.*.s, ix);
__zibra_pc = 1104; continue :__zibra_machine;
},
1106 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
1107 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1106; continue :__zibra_machine;
},
1108 => {
unlist(__zibra_v63126_q.*.lft.*.s, ix);
__zibra_pc = 1107; continue :__zibra_machine;
},
1109 => {
__zibra_v63132_rv.*.val = @floatFromInt(llength(__zibra_v63126_q.*.lft.*.s, ix));
__zibra_pc = 11; continue :__zibra_machine;
},
1110 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1109; continue :__zibra_machine;
},
1111 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
1112 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1111; continue :__zibra_machine;
},
1113 => {
add_top(__zibra_v63126_q.*.lft.*.s, __zibra_v63132_rv.*.ptr, ix);
__zibra_pc = 1112; continue :__zibra_machine;
},
1114 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 1113; continue :__zibra_machine;
},
1115 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 11; continue :__zibra_machine;
},
1116 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1115; continue :__zibra_machine;
},
1117 => {
add_bot(__zibra_v63126_q.*.lft.*.s, __zibra_v63132_rv.*.ptr, ix);
__zibra_pc = 1116; continue :__zibra_machine;
},
1118 => {
eval_prog(__zibra_v63120_ref_p, __zibra_v63126_q.*.rgt, __zibra_v63132_rv, ix);
__zibra_pc = 1117; continue :__zibra_machine;
},
1119 => {
__zibra_v63132_rv.*.rtyp = STP;
__zibra_pc = 11; continue :__zibra_machine;
},
1120 => {
tok2txt(__zibra_v63126_q, __acrt_iob_func(1));
__zibra_pc = 1119; continue :__zibra_machine;
},
1121 => {
_ = printf("line %d: cannot happen: %d (%s) ",
__zibra_v63126_q.*.lnr, __zibra_v63126_q.*.typ,
__zibra_v63126_q.*.s);
__zibra_pc = 1120; continue :__zibra_machine;
},
1122 => {
__zibra_pc = switch (__zibra_v63126_q.*.typ) {
@as(c_int, 258) => 12,
@as(c_int, 327) => 13,
@as(c_int, 328) => 14,
@as(c_int, '#') => 15,
@as(c_int, '@') => 16,
@as(c_int, 315) => 17,
@as(c_int, 316) => 18,
@as(c_int, 277) => 20,
@as(c_int, 278) => 22,
@as(c_int, 304) => 24,
@as(c_int, 305) => 26,
@as(c_int, 331) => 37,
@as(c_int, 311) => 48,
@as(c_int, 312) => 59,
@as(c_int, 279) => 69,
@as(c_int, 317) => 70,
@as(c_int, 280) => 91,
@as(c_int, 314) => 120,
@as(c_int, 309) => 121,
@as(c_int, 354) => 122,
@as(c_int, 313) => 123,
@as(c_int, 310) => 124,
@as(c_int, 320) => 125,
@as(c_int, 321) => 126,
@as(c_int, 319) => 127,
@as(c_int, 318) => 139,
@as(c_int, 357) => 159,
@as(c_int, 358) => 178,
@as(c_int, 361) => 187,
@as(c_int, 362) => 199,
@as(c_int, 360) => 228,
@as(c_int, 359) => 266,
@as(c_int, 330) => 269,
@as(c_int, 334) => 272,
@as(c_int, 332) => 297,
@as(c_int, 333) => 322,
@as(c_int, 303) => 324,
@as(c_int, 293) => 325,
@as(c_int, 294) => 338,
@as(c_int, '[') => 361,
@as(c_int, 363) => 362,
@as(c_int, 364) => 363,
@as(c_int, 365) => 393,
@as(c_int, 366) => 423,
@as(c_int, 376) => 424,
@as(c_int, 374) => 454,
@as(c_int, 375) => 484,
@as(c_int, 367) => 514,
@as(c_int, 370) => 544,
@as(c_int, 371) => 574,
@as(c_int, 372) => 604,
@as(c_int, 373) => 634,
@as(c_int, '+') => 635,
@as(c_int, '-') => 665,
@as(c_int, '*') => 695,
@as(c_int, '/') => 720,
@as(c_int, '%') => 745,
@as(c_int, 377) => 757,
@as(c_int, '!') => 769,
@as(c_int, '~') => 770,
@as(c_int, '^') => 771,
@as(c_int, 290) => 779,
@as(c_int, 368) => 782,
@as(c_int, 369) => 785,
@as(c_int, '.') => 791,
@as(c_int, 269) => 810,
@as(c_int, 260) => 816,
@as(c_int, 292), @as(c_int, 291),
@as(c_int, 307), @as(c_int, 306),
@as(c_int, 300), @as(c_int, 295),
@as(c_int, 296), @as(c_int, 297),
@as(c_int, 298), @as(c_int, 299),
@as(c_int, 283), @as(c_int, 284),
@as(c_int, 285), @as(c_int, 286),
@as(c_int, 289), @as(c_int, 287),
@as(c_int, 288) => 817,
@as(c_int, 259) => 819,
@as(c_int, 378), @as(c_int, 379) => 820,
@as(c_int, '=') => 822,
@as(c_int, 261), @as(c_int, 262) => 853,
@as(c_int, 273) => 858,
@as(c_int, ';'), @as(c_int, 274), @as(c_int, 263), @as(c_int, 271), @as(c_int, 272) => 11,
@as(c_int, 339), @as(c_int, 340) => 887,
@as(c_int, 342) => 888,
@as(c_int, 338) => 895,
@as(c_int, 337) => 915,
@as(c_int, 341) => 932,
@as(c_int, 325) => 959,
@as(c_int, 336), @as(c_int, 335) => 1021,
@as(c_int, 326) => 1022,
@as(c_int, 329) => 1023,
@as(c_int, ',') => 1025,
@as(c_int, 276) => 1028,
@as(c_int, 275) => 1031,
@as(c_int, 265) => 1032,
@as(c_int, 281) => 11,
@as(c_int, 282) => 1042,
@as(c_int, 302) => 1047,
@as(c_int, 301) => 1048,
@as(c_int, 323) => 1049,
@as(c_int, 324) => 1050,
@as(c_int, 322) => 1072,
@as(c_int, 308) => 1077,
@as(c_int, 355) => 1089,
@as(c_int, 347) => 1091,
@as(c_int, 348) => 1093,
@as(c_int, 349) => 1095,
@as(c_int, 350) => 1099,
@as(c_int, 345) => 1102,
@as(c_int, 346) => 1105,
@as(c_int, 351) => 1108,
@as(c_int, 352) => 1110,
@as(c_int, 343) => 1114,
@as(c_int, 344) => 1118,
@as(c_int, 353) => 11,
else => 1121,
}; continue :__zibra_machine;
},
1123 => {
tok2txt(__zibra_v63126_q, __acrt_iob_func(1));
__zibra_pc = 1122; continue :__zibra_machine;
},
1124 => {
_ = printf("%d | %d | %d ::%d:'%s:%d: %s:%s'\t",
__zibra_v63126_q.*.tag, if (__zibra_v63126_q.*.a
!= null) @as(c_int, __zibra_v63126_q.*.a.*.tag)
else @as(c_int, 0), if (__zibra_v63126_q.*.b
!= null) @as(c_int, __zibra_v63126_q.*.b.*.tag)
else @as(c_int, 0), __zibra_v63144_p.*.seq,
__zibra_v63144_p.*.fnm, __zibra_v63144_p.*.lnr,
__zibra_v63144_p.*.typ, __zibra_v63144_p.*.txt);
__zibra_pc = 1123; continue :__zibra_machine;
},
1125 => {
doindent();
__zibra_pc = 1124; continue :__zibra_machine;
},
1126 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug
== @as(c_int, 2)) 1125 else 1122;
continue :__zibra_machine;
},
1127 => {
unlock_other(ix);
__zibra_pc = 1126; continue :__zibra_machine;
},
1128 => {
_ = fflush(__acrt_iob_func(1));
__zibra_pc = 1127; continue :__zibra_machine;
},
1129 => {
tok2txt(__zibra_v63126_q, __acrt_iob_func(1));
__zibra_pc = 1128; continue :__zibra_machine;
},
1130 => {
_ = fprintf(__acrt_iob_func(2), "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
ix, __zibra_v63144_p.*.seq, __zibra_v63144_p.*.lnr,
__zibra_v63126_q.*.typ);
__zibra_pc = 1129; continue :__zibra_machine;
},
1131 => {
lock_other(ix);
__zibra_pc = 1130; continue :__zibra_machine;
},
1132 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose
> @as(c_int, 2)) 1131 else 1126;
continue :__zibra_machine;
},
1133 => {
p_lnr = __zibra_v63126_q.*.lnr;
__zibra_pc = 1132; continue :__zibra_machine;
},
1134 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 1133; continue :__zibra_machine;
},
1135 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1134; continue :__zibra_machine;
},
1136 => {
__zibra_v63144_p = __zibra_v63120_ref_p.*;
__zibra_pc = 1135; continue :__zibra_machine;
},
1137 => {
return;
},
1138 => {
__zibra_v63132_rv.*.val = @floatFromInt(@as(c_int, 0));
__zibra_pc = 1137; continue :__zibra_machine;
},
1139 => {
__zibra_v63132_rv.*.rtyp = VAL;
__zibra_pc = 1138; continue :__zibra_machine;
},
1140 => {
__zibra_pc = if (!(__zibra_v63132_rv.*.rtyp != 0)) 1139 else 1137; continue :__zibra_machine;
},
1141 => {
sep[@bitCast(@as(isize, @intCast(ix)))].Nest -= 1;
__zibra_pc = 1140; continue :__zibra_machine;
},
1142 => {
_ = printf("--%s\n", if (!(__zibra_v63126_q
!= null)) @as([*c]u8, @constCast("path ends"))
else @as([*c]u8, @constCast("stopped")));
__zibra_pc = 1141; continue :__zibra_machine;
},
1143 => {
doindent();
__zibra_pc = 1142; continue :__zibra_machine;
},
1144 => {
nest = sep[@bitCast(@as(isize, @intCast(ix)))].Nest;
__zibra_pc = 1143; continue :__zibra_machine;
},
1145 => {
__zibra_pc =
if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug
== @as(c_int, 2)) 1144 else 1141;
continue :__zibra_machine;
},
1146 => {
__zibra_pc =
if (!(__zibra_v63126_q != null) or
(sep[@bitCast(@as(isize, @intCast(ix)))].T_stop
!= 0)) 1145 else 1136; continue :__zibra_machine;
},
1147 => {
sep[@bitCast(@as(isize, @intCast(ix)))].Nest += 1;
__zibra_pc = 1146; continue :__zibra_machine;
},
1148 => {
_ = !!(@as(?*anyopaque, @ptrCast(@alignCast(sep))) != @as(?*anyopaque, null)) or ((blk: {
        _assert("sep != NULL", "cobra_prog.y", 4666);
        break :blk 0;
    }) != 0);
__zibra_pc = 1147; continue :__zibra_machine;
},
1149 => {
_ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 4665);
        break :blk 0;
    }) != 0);
__zibra_pc = 1148; continue :__zibra_machine;
},
1150 => {
_ = memset(@ptrCast(@alignCast(&__zibra_v63151_tmp)), 0, @sizeOf(Rtype));
__zibra_pc = 1149; continue :__zibra_machine;
},
1151 => {
_ = &__zibra_v63151_tmp;
__zibra_pc = 1150; continue :__zibra_machine;
},
1152 => {
__zibra_v63151_tmp = undefined;
__zibra_pc = 1151; continue :__zibra_machine;
},
1153 => {
_ = &__zibra_v63144_p;
__zibra_pc = 1152; continue :__zibra_machine;
},
1154 => {
__zibra_v63144_p = undefined;
__zibra_pc = 1153; continue :__zibra_machine;
},
1155 => {
_ = &ix;
__zibra_pc = 1154; continue :__zibra_machine;
},
1156 => {
_ = &__zibra_v63132_rv;
__zibra_pc = 1155; continue :__zibra_machine;
},
1157 => {
__zibra_v63132_rv = arg_rv;
__zibra_pc = 1156; continue :__zibra_machine;
},
1158 => {
_ = &__zibra_v63126_q;
__zibra_pc = 1157; continue :__zibra_machine;
},
1159 => {
__zibra_v63126_q = arg_q;
__zibra_pc = 1158; continue :__zibra_machine;
},
1160 => {
_ = &__zibra_v63120_ref_p;
__zibra_pc = 1159; continue :__zibra_machine;
},
1161 => {
__zibra_v63120_ref_p = arg_ref_p;
__zibra_pc = 1160; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn check_var(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]Var_nm {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var s = arg_s;
    _ = &s;
    _ = &ix;
    const static_local_dummy = struct {
        var dummy: Var_nm = @import("std").mem.zeroes(Var_nm);
    };
    _ = &static_local_dummy;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var g: [*c]Var_nm = &static_local_dummy.dummy;
    _ = &g;
    var h2: ulong = hash2(s);
    _ = &h2;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 5623);
        break :blk 0;
    }) != 0);
    {
        n = v_names[@bitCast(@as(isize, @intCast(ix)))];
        while (n != null) : (n = n.*.nxt) {
            if (n.*.h2 > h2) {
                break;
            }
            if ((n.*.h2 == h2) and (strcmp(n.*.nm, s) == @as(c_int, 0))) {
                if (n.*.cdepth == Cdepth[@bitCast(@as(isize, @intCast(ix)))]) {
                    return blk: { const __zibra_post = n;
                        @import("std").debug.assert(__zibra_post != null);
                        break :blk __zibra_post; };
                }
                if (n.*.cdepth == @as(c_int, 0)) {
                    g = n;
                }
            }
        }
    }
    return blk: { const __zibra_post = g;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub fn mk_var(arg_s: [*c]const u8, t: c_int, ix: c_int) callconv(.c) [*c]Var_nm {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var s = arg_s;
    _ = &s;
    _ = &t;
    _ = &ix;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var g: [*c]Var_nm = null;
    _ = &g;
    var lastn: [*c]Var_nm = null;
    _ = &lastn;
    var h2: ulong = hash2(s);
    _ = &h2;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 5646);
        break :blk 0;
    }) != 0);
    {
        n = v_names[@bitCast(@as(isize, @intCast(ix)))];
        while (n != null) : ({
            lastn = n;
            n = n.*.nxt;
        }) {
            if (n.*.h2 > h2) {
                break;
            }
            if ((n.*.h2 == h2) and (strcmp(n.*.nm, s) == @as(c_int, 0))) {
                if (n.*.cdepth == Cdepth[@bitCast(@as(isize, @intCast(ix)))]) {
                    return blk: { const __zibra_post = n;
                        @import("std").debug.assert(__zibra_post != null);
                        break :blk __zibra_post; };
                }
                if (n.*.cdepth == @as(c_int, 0)) {
                    g = n;
                }
            }
        }
    }
    if (g != null) {
        return blk: { const __zibra_post = g;
            @import("std").debug.assert(__zibra_post != null);
            break :blk __zibra_post; };
    }
    if (v_free[@bitCast(@as(isize, @intCast(ix)))] != null) {
        n = v_free[@bitCast(@as(isize, @intCast(ix)))];
        n.*.rtyp = __zibra_cast: { const __zibra_value = blk: {
            const tmp = @as(f32, @floatFromInt(@as(c_int, 0)));
            n.*.v = tmp;
            break :blk tmp;
        }; break :__zibra_cast __zibra_unchecked:
        { @setRuntimeSafety(false); break
        :__zibra_unchecked @intFromFloat(__zibra_value);
        }; };
        v_free[@bitCast(@as(isize,
        @intCast(ix)))] = v_free[@bitCast(@as(isize,
        @intCast(ix)))].*.nxt;
        if (!(n.*.pm != null) or (n.*.pm.*.seq != -@as(c_int, 7))) {
            n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 142)));
        }
    } else {
        n = @ptrCast(@alignCast(hmalloc(@sizeOf(Var_nm), ix, 143)));
        n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 143)));
    }
    n.*.pm.*.fnm = blk: {
        const tmp = blk_1: {
            const tmp_2 = @as([*c]u8, @constCast(""));
            n.*.pm.*.typ = tmp_2;
            break :blk_1 tmp_2;
        };
        n.*.pm.*.txt = tmp;
        break :blk tmp;
    };
    n.*.pm.*.len = 0;
    n.*.pm.*.seq = -@as(c_int, 7);
    n.*.nm = s;
    n.*.h2 = h2;
    n.*.rtyp = @bitCast(t);
    n.*.s = @as([*c]u8, @constCast(""));
    n.*.cdepth = Cdepth[@bitCast(@as(isize, @intCast(ix)))];
    if (lastn != null) {
        n.*.nxt = lastn.*.nxt;
        lastn.*.nxt = n;
    } else {
        n.*.nxt = v_names[@bitCast(@as(isize, @intCast(ix)))];
        v_names[@bitCast(@as(isize, @intCast(ix)))] = n;
    }
    return blk: { const __zibra_post = n;
        @import("std").debug.assert(__zibra_post != null);
        break :blk __zibra_post; };
}
pub export fn rm_var(arg_s: [*c]const u8, arg_one: c_int, ix: c_int) void {
    @import("std").debug.assert(ix >= 0);
    @import("std").debug.assert(ix < Ncore);
    var s = arg_s;
    _ = &s;
    var one = arg_one;
    _ = &one;
    _ = &ix;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var nxt: [*c]Var_nm = undefined;
    _ = &nxt;
    var lst: [*c]Var_nm = null;
    _ = &lst;
    var h2: ulong = hash2(s);
    _ = &h2;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 5704);
        break :blk 0;
    }) != 0);
    {
        n = v_names[@bitCast(@as(isize, @intCast(ix)))];
        while (n != null) : (n = nxt) {
            nxt = n.*.nxt;
            if ((one != 0) and (n.*.h2 > h2)) {
                break;
            }
            if (((((one != 0) and
        (n.*.h2 == h2)) and (strcmp(n.*.nm,
        s) == @as(c_int, 0))) and (n.*.cdepth
        == Cdepth[@bitCast(@as(isize, @intCast(ix)))]))
        or (!(one != 0) and (n.*.cdepth >
        Cdepth[@bitCast(@as(isize, @intCast(ix)))])))
        {
                if (lst != null) {
                    lst.*.nxt = nxt;
                } else {
                    v_names[@bitCast(@as(isize, @intCast(ix)))] = nxt;
                }
                n.*.nxt = v_free[@bitCast(@as(isize, @intCast(ix)))];
                v_free[@bitCast(@as(isize, @intCast(ix)))] = n;
            } else {
                lst = n;
            }
        }
    }
}
pub fn ini_vars() callconv(.c) void {
    const static_local_vmax = struct {
        var vmax: c_int = 0;
    };
    _ = &static_local_vmax;
    const static_local_nmax = struct {
        var nmax: c_int = 0;
    };
    _ = &static_local_nmax;
    var i: c_int = undefined;
    _ = &i;
    if (Ncore > static_local_vmax.vmax) {
        static_local_vmax.vmax = Ncore;
        v_names = null;
        cstack = null;
        Cdepth = null;
        t_stop = null;
    }
    if (!(v_names != null)) {
        v_names =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf([*c]Var_nm),
        84)));
        v_free =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf([*c]Var_nm),
        84)));
    }
    if (!(cstack != null)) {
        cstack =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf([*c]Cstack),
        84)));
        c_free =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf([*c]Cstack),
        84)));
    }
    if (!(Cdepth != null)) {
        Cdepth =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf(c_int),
        84)));
    }
    if (!(has_lock != null)) {
        has_lock =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf(c_int),
        84)));
    }
    if (!(t_stop != null)) {
        t_stop =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf(c_int),
        84)));
    }
    if (!(sep != null) or (static_local_nmax.nmax < (Ncore + @as(c_int, 1)))) {
        static_local_nmax.nmax = Ncore + @as(c_int, 1);
        my_tree =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf([*c]Lextok),
        84)));
        sep =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf(Separate),
        84)));
        {
            i = 0;
            while (i < (Ncore + @as(c_int, 1))) : (i += 1) {
                sep[@bitCast(@as(isize, @intCast(i)))].Nest = nest;
                sep[@bitCast(@as(isize,
        @intCast(i)))].T_stop = t_stop[@bitCast(@as(isize,
        @intCast(i)))];
            }
        }
    }
    {
        i = 0;
        while (i < (Ncore + @as(c_int, 1))) : (i += 1) {
            sep[@bitCast(@as(isize, @intCast(i)))].Verbose = verbose;
            sep[@bitCast(@as(isize, @intCast(i)))].P_debug = p_debug;
        }
    }
    ini_arrays();
    ini_lists();
}
pub fn mk_varpool() callconv(.c) void {
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    var k: c_int = undefined;
    _ = &k;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            k = v_cnt;
            {
                n = v_free[@bitCast(@as(isize, @intCast(i)))];
                while (n != null) : (n = n.*.nxt) {
                    k -= 1;
                }
            }
            while ((blk: {
                const ref = &k;
                const tmp = ref.*;
                ref.* -= 1;
                break :blk tmp;
            }) >= @as(c_int, 0)) {
                n = @ptrCast(@alignCast(emalloc(@sizeOf(Var_nm), 85)));
                n.*.pm = &none;
                none.seq = -@as(c_int, 9);
                n.*.nxt = v_free[@bitCast(@as(isize, @intCast(i)))];
                v_free[@bitCast(@as(isize, @intCast(i)))] = n;
            }
            prepopulate(a_cnt, i);
        }
    }
}
pub fn ini_blocks() callconv(.c) void {
    var b: [*c]Block = undefined;
    _ = &b;
    var have_blocks: c_int = undefined;
    _ = &have_blocks;
    var i: c_int = undefined;
    _ = &i;
    const static_local_maxb = struct {
        var maxb: c_int = 0;
    };
    _ = &static_local_maxb;
    if (!(block != null) or (Ncore > static_local_maxb.maxb)) {
        block =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf([*c]Block),
        86)));
        b_free =
        @ptrCast(@alignCast(emalloc(@as(c_ulonglong,
        @bitCast(@as(c_longlong, Ncore +
        @as(c_int, 1)))) *% @sizeOf([*c]Block),
        86)));
        if (Ncore > static_local_maxb.maxb) {
            static_local_maxb.maxb = Ncore;
        }
    } else {
        {
            i = 0;
            while (i < Ncore) : (i += 1) {
                while (@as(?*anyopaque, @ptrCast(@alignCast(blk: {
                    const tmp = pop_context(i, 5);
                    b = tmp;
                    break :blk tmp;
                }))) != @as(?*anyopaque, null)) {
                    bfree(b, i);
                    _ = printf("recover block %d\n", i);
                }
            }
        }
    }
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            have_blocks = 0;
            {
                b = b_free[@bitCast(@as(isize, @intCast(i)))];
                while (b != null) : (b = b.*.nxt) {
                    have_blocks += 1;
                }
            }
            while ((blk: {
                const ref = &have_blocks;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }) < (n_blocks + @as(c_int, 2))) {
                b = @ptrCast(@alignCast(emalloc(@sizeOf(Block), 87)));
                bfree(b, i);
            }
        }
    }
}
pub fn dup_tree(arg_p: [*c]Lextok, arg_ix: c_int) callconv(.c) [*c]Lextok {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var p = arg_p;
    _ = &p;
    var ix = arg_ix;
    _ = &ix;
    var n: [*c]Lextok = undefined;
    _ = &n;
    if (!(p != null)) {
        return null;
    }
    if ((@as(c_int, p.*.visit) & @as(c_int, 32)) != 0) {
        return p;
    }
    {
        const ref = &p.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 32))));
    }
    n = @ptrCast(@alignCast(hmalloc(@sizeOf(Lextok), ix, 88)));
    _ = memcpy(@ptrCast(@alignCast(n)), @ptrCast(@alignCast(p)), @sizeOf(Lextok));
    if (p.*.s != null) {
        n.*.s = @ptrCast(@alignCast(hmalloc(strlen(p.*.s) +% @as(usize, 1), ix, 89)));
        _ = strcpy(n.*.s, p.*.s);
    }
    n.*.a = dup_tree(p.*.a, ix);
    n.*.b = dup_tree(p.*.b, ix);
    n.*.c = dup_tree(p.*.c, ix);
    n.*.core = dup_tree(p.*.core, ix);
    n.*.lft = dup_tree(p.*.lft, ix);
    n.*.rgt = dup_tree(p.*.rgt, ix);
    return n;
}
pub fn clr_marks(arg_p: [*c]Lextok) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    if (!(p != null) or (@as(c_int, p.*.visit) == @as(c_int, 0))) {
        return;
    }
    p.*.visit = 0;
    clr_marks(p.*.a);
    clr_marks(p.*.b);
    clr_marks(p.*.c);
    clr_marks(p.*.core);
    clr_marks(p.*.lft);
    clr_marks(p.*.rgt);
}
pub export fn exec_prog(arg_q: [*c][*c]Prim, arg_ix: c_int) c_int {
    @import("std").debug.assert(arg_ix >= 0);
    @import("std").debug.assert(arg_ix < Ncore);
    var q = arg_q;
    _ = &q;
    var ix = arg_ix;
    _ = &ix;
    var rv: Rtype = undefined;
    _ = &rv;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 5889);
        break :blk 0;
    }) != 0);
    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop = 0;
    _ = memset(@ptrCast(@alignCast(&rv)), 0, @sizeOf(Rtype));
    if ((showprog == @as(c_int, 1)) and (ix == @as(c_int, 0))) {
        var fd: [*c]FILE = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
        _ = &fd;
        if (!(fd != null)) {
            _ =
        fprintf(__acrt_iob_func(2), "cannot create '%s'\n",
        @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        } else {
            _ = fprintf(fd, "digraph prog {\n");
            _ = fprintf(fd, "node [margin=0 fontsize=8];\n");
            _ = fprintf(fd, "start [shape=plaintext];\n");
            _ = fprintf(fd, "start -> N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(p_tree))));
            clr_marks(p_tree);
            dump_graph(fd, p_tree, @as([*c]u8, @constCast("U")));
            _ = fprintf(fd, "}\n");
            _ = fclose(fd);
            if (!(json_format != 0)) {
                _ = printf("wrote '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
            }
            if (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0)) {
                perror(@ptrCast(@alignCast(&ShowDot)));
            }
            exit(0);
        }
    }
    _ = !!((@as(?*anyopaque, @ptrCast(@alignCast(my_tree)))
    != @as(?*anyopaque, null)) and (@as(?*anyopaque,
    @ptrCast(@alignCast(my_tree[@bitCast(@as(isize,
    @intCast(ix)))]))) != @as(?*anyopaque,
    null))) or ((blk: {
        _assert("my_tree != NULL && my_tree[ix] != NULL", "cobra_prog.y", 5925);
        break :blk 0;
    }) != 0);
    eval_prog(q, my_tree[@bitCast(@as(isize, @intCast(ix)))], &rv, ix);
    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
        _ = printf("===%d\n", rv.rtyp);
    }
    blk: {
        switch (rv.rtyp) {
            @as(Renum, STP) => {
                return -@as(c_int, 1);
            },
            @as(Renum, PRCD) => {
                return -@as(c_int, 2);
            },
            else => {
                break :blk;
            },
        }
    }
    return __zibra_cast: { const
    __zibra_value = rv.val; break :__zibra_cast
    __zibra_unchecked: { @setRuntimeSafety(false);
    break :__zibra_unchecked @intFromFloat(__zibra_value);
    }; };
}
pub fn streamable(arg_t: [*c]Lextok) callconv(.c) c_int {
    var t = arg_t;
    _ = &t;
    if ((!(stream_override != 0)
    and (t != null)) and !((@as(c_int,
    t.*.visit) & @as(c_int, 4)) != 0))
    {
        {
            const ref = &t.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 4))));
        }
        {
            switch (t.*.typ) {
                @as(c_int, 299), @as(c_int, 300), @as(c_int, 316) => {
                    _ = fprintf(__acrt_iob_func(2), "script contains .jmp or .prv and is " ++
        "therefore not streamable:\n");
                    show_error(__acrt_iob_func(2), t.*.lnr);
                    return 0;
                },
                @as(c_int, 282) => {
                    if (!(streamable(t.*.c) != 0)) {
                        return 0;
                    }
                    if (!(streamable(t.*.lft) != 0) or !(streamable(t.*.rgt) != 0)) {
                        return 0;
                    }
                },
                else => {
                    if (!(streamable(t.*.lft) != 0) or !(streamable(t.*.rgt) != 0)) {
                        return 0;
                    }
                },
            }
        }
    }
    return 1;
}
pub export fn prep_prog(arg_nfd: [*c]FILE) c_int {
    var nfd = arg_nfd;
    _ = &nfd;
    const static_local_uniq = struct {
        var uniq: c_int = 0;
    };
    _ = &static_local_uniq;
    var ix: c_int = undefined;
    _ = &ix;
    pfd = nfd;
    n_blocks = 1;
    p_lnr = 1;
    v_cnt = 0;
    ini_vars();
    sep[@as(c_int, 0)].T_stop = 0;
    if (!(xxparse() != 0) or (sep[@as(c_int, 0)].T_stop != 0)) {
        _ = fprintf(__acrt_iob_func(2), "[%d]\n", sep[@as(c_int, 0)].T_stop);
        show_error(__acrt_iob_func(2), p_lnr);
        return 0;
    }
    mk_varpool();
    none.fnm = blk: {
        const tmp = blk_1: {
            const tmp_2 = @as([*c]u8, @constCast(""));
            none.txt = tmp_2;
            break :blk_1 tmp_2;
        };
        none.typ = tmp;
        break :blk tmp;
    };
    ini_blocks();
    if (!(showprog != 0) and ((preserve != 0) or (p_debug == @as(c_int, 3)))) {
        var x: [*c]FILE = fopen(@ptrCast(@alignCast(&CobraDot)), "a");
        _ = &x;
        if (!(x != null)) {
            _ = printf("cannot create '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        } else {
            _ = fprintf(x, "digraph X%d {\n", blk: {
                const ref = &static_local_uniq.uniq;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            });
            draw_ast(p_tree, x);
            _ = fprintf(x, "}\n");
            _ = fclose(x);
            if (preserve != 0) {
                _ = printf("wrote: %s\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
            }
            if ((p_debug == @as(c_int,
        3)) and (system(@ptrCast(@alignCast(&ShowDot)))
        < @as(c_int, 0))) {
                perror(@ptrCast(@alignCast(&ShowDot)));
            }
            _ = sleep(1);
        }
    }
    p_tree = fix_while(p_tree);
    mk_fsm(p_tree, 0);
    opt_fsm(p_tree);
    my_tree[@as(c_int, 0)] = p_tree;
    {
        ix = 1;
        while (ix < Ncore) : (ix += 1) {
            my_tree[@bitCast(@as(isize, @intCast(ix)))] = dup_tree(p_tree, ix);
            clr_marks(p_tree);
        }
    }
    if ((stream == @as(c_int, 1)) and !(streamable(p_tree) != 0)) {
        return 0;
    }
    if (!(showprog != 0) and ((preserve != 0) or (p_debug == @as(c_int, 4)))) {
        var x: [*c]FILE = fopen(@ptrCast(@alignCast(&FsmDot)), "a");
        _ = &x;
        if (!(x != null)) {
            _ = printf("cannot create '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&FsmDot))));
        } else {
            _ = fprintf(x, "digraph X%d {\n", blk: {
                const ref = &static_local_uniq.uniq;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            });
            draw_fsm(p_tree, x);
            _ = fprintf(x, "}\n");
            _ = fclose(x);
            if (preserve != 0) {
                _ = printf("wrote: %s\n", @as([*c]u8, @ptrCast(@alignCast(&FsmDot))));
            }
            if ((p_debug == @as(c_int,
        4)) and (system(@ptrCast(@alignCast(&ShowFsm)))
        < @as(c_int, 0))) {
                perror("ShowFsm");
            }
            _ = sleep(1);
            exit(0);
        }
    }
    return 1;
}
pub export fn stop_threads() void {
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (i < Ncore) : (i += 1) {
            sep[@bitCast(@as(isize, @intCast(i)))].T_stop += 1;
        }
    }
}
pub fn has_stop_cmd(arg_p: [*c]Lextok) callconv(.c) c_int {
    var p = arg_p;
    _ = &p;
    if (!(p != null) or ((@as(c_int, p.*.visit) & @as(c_int, 128)) != 0)) {
        return 0;
    }
    {
        const ref = &p.*.visit;
        ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 128))));
    }
    if (p.*.typ == @as(c_int, 275)) {
        return p.*.lnr + @as(c_int, 1);
    }
    return @intFromBool(((((has_stop_cmd(p.*.lft)
    != 0) or (has_stop_cmd(p.*.rgt) !=
    0)) or (has_stop_cmd(p.*.a) != 0))
    or (has_stop_cmd(p.*.b) != 0)) or
    (has_stop_cmd(p.*.c) != 0));
}
pub export fn has_stop() c_int {
    return has_stop_cmd(p_tree);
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
pub const re_pattern_buffer = struct_re_pattern_buffer;
pub const _exception = struct__exception;
pub const _complex = struct__complex;
pub const yytokentype = enum_yytokentype;
pub const yyalloc = union_yyalloc;
pub const Keywords = struct_Keywords;
pub const tok_eval = enum_tok_eval;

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

fn __zibra_shift_count(__zibra_count: c_int) u5 {
    // The pinned x86_64 and AArch64 C executables use 32-bit native
    // variable shifts, whose count is the low five bits. An unchecked
    // narrowing cast would introduce a new LLVM range assumption.
    comptime { if (@bitSizeOf(c_int) != 32) @compileError("unsupported C shift width"); }
    return @truncate(@as(c_uint, @bitCast(__zibra_count)));
}

fn __zibra_signed_remainder(numerator: c_int, denominator: c_int) c_int {
    @setRuntimeSafety(false); // Emit the original C signed remainder operation.
    return @rem(numerator, denominator);
}
