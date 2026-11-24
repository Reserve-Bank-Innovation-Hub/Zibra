// Generated translation, modified by Zibra on 2026-11-02.
// Sources: runtime/windows/reference/regex/regcomp.c and pinned Zig target headers.
// Official translate-c plus checked control-flow/ABI repairs; see PROVENANCE.md and LICENSES/.
const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

inline fn __zibra_preserve_return() c_int { return 1; }
inline fn __zibra_debugbreak() void { asm volatile ("int $3"); }
inline fn __zibra_fastfail(code: c_uint) void { asm volatile ("int $0x29" : : [code] "{ecx}" (code)); }
pub const __builtin_va_list = [*c]u8;
pub const __gnuc_va_list = __builtin_va_list;
pub const va_list = __gnuc_va_list;
// intermediate/windows-regex/regcomp.c:11:101: warning: cdecl calling convention ignored on inline function
pub inline fn __debugbreak() void {
    __zibra_debugbreak();
}
// intermediate/windows-regex/regcomp.c:16:132: warning: cdecl calling convention ignored on inline function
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
pub extern fn _invoke_watson(expression: [*c]const wchar_t, function_name: [*c]const wchar_t, file_name: [*c]const wchar_t, line_number: c_uint, reserved: c_ulonglong) noreturn;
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
pub extern fn _memccpy(_Dst: ?*anyopaque, _Src: ?*const anyopaque, _Val: c_int, _MaxCount: usize) ?*anyopaque;
pub extern fn memchr(_Buf: ?*const anyopaque, _Val: c_int, _MaxCount: usize) ?*anyopaque;
pub extern fn _memicmp(_Buf1: ?*const anyopaque, _Buf2: ?*const anyopaque, _Size: usize) c_int;
pub extern fn _memicmp_l(_Buf1: ?*const anyopaque, _Buf2: ?*const anyopaque, _Size: usize, _Locale: _locale_t) c_int;
pub extern fn memcmp(_Buf1: ?*const anyopaque, _Buf2: ?*const anyopaque, _Size: usize) c_int;
pub extern fn memcpy(noalias _Dst: ?*anyopaque, noalias _Src: ?*const anyopaque, _Size: usize) ?*anyopaque;
pub extern fn memcpy_s(_dest: ?*anyopaque, _numberOfElements: usize, _src: ?*const anyopaque, _count: usize) errno_t;
pub extern fn mempcpy(_Dst: ?*anyopaque, _Src: ?*const anyopaque, _Size: usize) ?*anyopaque;
pub extern fn memset(_Dst: ?*anyopaque, _Val: c_int, _Size: usize) ?*anyopaque;
pub extern fn memccpy(_Dst: ?*anyopaque, _Src: ?*const anyopaque, _Val: c_int, _Size: usize) ?*anyopaque;
pub extern fn memicmp(_Buf1: ?*const anyopaque, _Buf2: ?*const anyopaque, _Size: usize) c_int;
pub extern fn _strset(_Str: [*c]u8, _Val: c_int) [*c]u8;
pub extern fn _strset_l(_Str: [*c]u8, _Val: c_int, _Locale: _locale_t) [*c]u8;
pub extern fn strcpy(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8) [*c]u8;
pub extern fn strcat(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8) [*c]u8;
pub extern fn strcmp(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn strlen(_Str: [*c]const u8) usize;
pub extern fn strnlen(_Str: [*c]const u8, _MaxCount: usize) usize;
pub extern fn memmove(_Dst: ?*anyopaque, _Src: ?*const anyopaque, _Size: usize) ?*anyopaque;
pub extern fn _strdup(_Src: [*c]const u8) [*c]u8;
pub extern fn strchr(_Str: [*c]const u8, _Val: c_int) [*c]u8;
pub extern fn _stricmp(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _strcmpi(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _stricmp_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _Locale: _locale_t) c_int;
pub extern fn strcoll(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _strcoll_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _Locale: _locale_t) c_int;
pub extern fn _stricoll(_Str1: [*c]const u8, _Str2: [*c]const u8) c_int;
pub extern fn _stricoll_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _Locale: _locale_t) c_int;
pub extern fn _strncoll(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _strncoll_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) c_int;
pub extern fn _strnicoll(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _strnicoll_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) c_int;
pub extern fn strcspn(_Str: [*c]const u8, _Control: [*c]const u8) usize;
pub extern fn _strerror(_ErrMsg: [*c]const u8) [*c]u8;
pub extern fn strerror(c_int) [*c]u8;
pub extern fn _strlwr(_String: [*c]u8) [*c]u8;
pub extern fn strlwr_l(_String: [*c]u8, _Locale: _locale_t) [*c]u8;
pub extern fn strncat(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8, _Count: usize) [*c]u8;
pub extern fn strncmp(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _strnicmp(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _strnicmp_l(_Str1: [*c]const u8, _Str2: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) c_int;
pub extern fn strncpy(noalias _Dest: [*c]u8, noalias _Source: [*c]const u8, _Count: usize) [*c]u8;
pub extern fn _strnset(_Str: [*c]u8, _Val: c_int, _MaxCount: usize) [*c]u8;
pub extern fn _strnset_l(str: [*c]u8, c: c_int, count: usize, _Locale: _locale_t) [*c]u8;
pub extern fn strpbrk(_Str: [*c]const u8, _Control: [*c]const u8) [*c]u8;
pub extern fn strrchr(_Str: [*c]const u8, _Ch: c_int) [*c]u8;
pub extern fn _strrev(_Str: [*c]u8) [*c]u8;
pub extern fn strspn(_Str: [*c]const u8, _Control: [*c]const u8) usize;
pub extern fn strstr(_Str: [*c]const u8, _SubStr: [*c]const u8) [*c]u8;
pub extern fn strtok(noalias _Str: [*c]u8, noalias _Delim: [*c]const u8) [*c]u8;
pub extern fn strtok_r(noalias _Str: [*c]u8, noalias _Delim: [*c]const u8, noalias __last: [*c][*c]u8) [*c]u8;
pub extern fn _strupr(_String: [*c]u8) [*c]u8;
pub extern fn _strupr_l(_String: [*c]u8, _Locale: _locale_t) [*c]u8;
pub extern fn strxfrm(noalias _Dst: [*c]u8, noalias _Src: [*c]const u8, _MaxCount: usize) usize;
pub extern fn _strxfrm_l(noalias _Dst: [*c]u8, noalias _Src: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) usize;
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
pub extern fn wcsncat(noalias _Dest: [*c]wchar_t, noalias _Source: [*c]const wchar_t, _Count: usize) [*c]wchar_t;
pub extern fn wcsncmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn wcsncpy(noalias _Dest: [*c]wchar_t, noalias _Source: [*c]const wchar_t, _Count: usize) [*c]wchar_t;
pub extern fn _wcsncpy_l(noalias _Dest: [*c]wchar_t, noalias _Source: [*c]const wchar_t, _Count: usize, _Locale: _locale_t) [*c]wchar_t;
pub extern fn wcspbrk(_Str: [*c]const wchar_t, _Control: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcsrchr(_Str: [*c]const wchar_t, _Ch: wchar_t) [*c]wchar_t;
pub extern fn wcsspn(_Str: [*c]const wchar_t, _Control: [*c]const wchar_t) usize;
pub extern fn wcsstr(_Str: [*c]const wchar_t, _SubStr: [*c]const wchar_t) [*c]wchar_t;
pub extern fn wcstok(noalias _Str: [*c]wchar_t, noalias _Delim: [*c]const wchar_t, noalias _Ptr: [*c][*c]wchar_t) [*c]wchar_t;
pub extern fn _wcstok(noalias _Str: [*c]wchar_t, noalias _Delim: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _wcserror(_ErrNum: c_int) [*c]wchar_t;
pub extern fn __wcserror(_Str: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _wcsicmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn _wcsicmp_l(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _Locale: _locale_t) c_int;
pub extern fn _wcsnicmp(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn _wcsnicmp_l(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize, _Locale: _locale_t) c_int;
pub extern fn _wcsnset(_Str: [*c]wchar_t, _Val: wchar_t, _MaxCount: usize) [*c]wchar_t;
pub extern fn _wcsrev(_Str: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wcsset(_Str: [*c]wchar_t, _Val: wchar_t) [*c]wchar_t;
pub extern fn _wcslwr(_String: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wcslwr_l(_String: [*c]wchar_t, _Locale: _locale_t) [*c]wchar_t;
pub extern fn _wcsupr(_String: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wcsupr_l(_String: [*c]wchar_t, _Locale: _locale_t) [*c]wchar_t;
pub extern fn wcsxfrm(noalias _Dst: [*c]wchar_t, noalias _Src: [*c]const wchar_t, _MaxCount: usize) usize;
pub extern fn _wcsxfrm_l(noalias _Dst: [*c]wchar_t, noalias _Src: [*c]const wchar_t, _MaxCount: usize, _Locale: _locale_t) usize;
pub extern fn wcscoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn _wcscoll_l(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _Locale: _locale_t) c_int;
pub extern fn _wcsicoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t) c_int;
pub extern fn _wcsicoll_l(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _Locale: _locale_t) c_int;
pub extern fn _wcsncoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn _wcsncoll_l(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize, _Locale: _locale_t) c_int;
pub extern fn _wcsnicoll(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize) c_int;
pub extern fn _wcsnicoll_l(_Str1: [*c]const wchar_t, _Str2: [*c]const wchar_t, _MaxCount: usize, _Locale: _locale_t) c_int;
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
pub extern fn strncat_s(_Dst: [*c]u8, _DstSizeInChars: usize, _Src: [*c]const u8, _MaxCount: usize) errno_t;
pub extern fn _strncat_s_l(_Dst: [*c]u8, _DstSizeInChars: usize, _Src: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) errno_t;
pub extern fn strcpy_s(_Dst: [*c]u8, _SizeInBytes: rsize_t, _Src: [*c]const u8) errno_t;
pub extern fn strncpy_s(_Dst: [*c]u8, _DstSizeInChars: usize, _Src: [*c]const u8, _MaxCount: usize) errno_t;
pub extern fn _strncpy_s_l(_Dst: [*c]u8, _DstSizeInChars: usize, _Src: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) errno_t;
pub extern fn strtok_s(_Str: [*c]u8, _Delim: [*c]const u8, _Context: [*c][*c]u8) [*c]u8;
pub extern fn _strtok_s_l(_Str: [*c]u8, _Delim: [*c]const u8, _Context: [*c][*c]u8, _Locale: _locale_t) [*c]u8;
pub extern fn strcat_s(_Dst: [*c]u8, _SizeInBytes: rsize_t, _Src: [*c]const u8) errno_t;
// intermediate/windows-regex/regcomp.c:186:105: warning: cdecl calling convention ignored on inline function
pub inline fn strnlen_s(arg__src: [*c]const u8, arg__count: usize) usize {
    var _src = arg__src;
    _ = &_src;
    var _count = arg__count;
    _ = &_count;
    return if (_src != null) strnlen(_src, _count) else @as(usize, 0);
}
pub extern fn memmove_s(_dest: ?*anyopaque, _numberOfElements: usize, _src: ?*const anyopaque, _count: usize) errno_t;
pub extern fn wcstok_s(_Str: [*c]wchar_t, _Delim: [*c]const wchar_t, _Context: [*c][*c]wchar_t) [*c]wchar_t;
pub extern fn _wcserror_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _ErrNum: c_int) errno_t;
pub extern fn __wcserror_s(_Buffer: [*c]wchar_t, _SizeInWords: usize, _ErrMsg: [*c]const wchar_t) errno_t;
pub extern fn _wcsnset_s(_Dst: [*c]wchar_t, _DstSizeInWords: usize, _Val: wchar_t, _MaxCount: usize) errno_t;
pub extern fn _wcsset_s(_Str: [*c]wchar_t, _SizeInWords: usize, _Val: wchar_t) errno_t;
pub extern fn _wcslwr_s(_Str: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wcslwr_s_l(_Str: [*c]wchar_t, _SizeInWords: usize, _Locale: _locale_t) errno_t;
pub extern fn _wcsupr_s(_Str: [*c]wchar_t, _Size: usize) errno_t;
pub extern fn _wcsupr_s_l(_Str: [*c]wchar_t, _Size: usize, _Locale: _locale_t) errno_t;
pub extern fn wcscpy_s(_Dst: [*c]wchar_t, _SizeInWords: rsize_t, _Src: [*c]const wchar_t) errno_t;
pub extern fn wcscat_s(_Dst: [*c]wchar_t, _SizeInWords: rsize_t, _Src: [*c]const wchar_t) errno_t;
pub extern fn wcsncat_s(_Dst: [*c]wchar_t, _DstSizeInChars: usize, _Src: [*c]const wchar_t, _MaxCount: usize) errno_t;
pub extern fn _wcsncat_s_l(_Dst: [*c]wchar_t, _DstSizeInChars: usize, _Src: [*c]const wchar_t, _MaxCount: usize, _Locale: _locale_t) errno_t;
pub extern fn wcsncpy_s(_Dst: [*c]wchar_t, _DstSizeInChars: usize, _Src: [*c]const wchar_t, _MaxCount: usize) errno_t;
pub extern fn _wcsncpy_s_l(_Dst: [*c]wchar_t, _DstSizeInChars: usize, _Src: [*c]const wchar_t, _MaxCount: usize, _Locale: _locale_t) errno_t;
pub extern fn _wcstok_s_l(_Str: [*c]wchar_t, _Delim: [*c]const wchar_t, _Context: [*c][*c]wchar_t, _Locale: _locale_t) [*c]wchar_t;
pub extern fn _wcsset_s_l(_Str: [*c]wchar_t, _SizeInChars: usize, _Val: wchar_t, _Locale: _locale_t) errno_t;
pub extern fn _wcsnset_s_l(_Str: [*c]wchar_t, _SizeInChars: usize, _Val: wchar_t, _Count: usize, _Locale: _locale_t) errno_t;
// intermediate/windows-regex/regcomp.c:208:105: warning: cdecl calling convention ignored on inline function
pub inline fn wcsnlen_s(arg__src: [*c]const wchar_t, arg__count: usize) usize {
    var _src = arg__src;
    _ = &_src;
    var _count = arg__count;
    _ = &_count;
    return if (_src != null) wcsnlen(_src, _count) else @as(usize, 0);
}
pub extern fn _wdupenv_s(_Buffer: [*c][*c]wchar_t, _BufferSizeInWords: [*c]usize, _VarName: [*c]const wchar_t) errno_t;
pub extern fn _itow_s(_Val: c_int, _DstBuf: [*c]wchar_t, _SizeInWords: usize, _Radix: c_int) errno_t;
pub extern fn _ltow_s(_Val: c_long, _DstBuf: [*c]wchar_t, _SizeInWords: usize, _Radix: c_int) errno_t;
pub extern fn _ultow_s(_Val: c_ulong, _DstBuf: [*c]wchar_t, _SizeInWords: usize, _Radix: c_int) errno_t;
pub extern fn _wgetenv_s(_ReturnSize: [*c]usize, _DstBuf: [*c]wchar_t, _DstSizeInWords: usize, _VarName: [*c]const wchar_t) errno_t;
pub extern fn _i64tow_s(_Val: c_longlong, _DstBuf: [*c]wchar_t, _SizeInWords: usize, _Radix: c_int) errno_t;
pub extern fn _ui64tow_s(_Val: c_ulonglong, _DstBuf: [*c]wchar_t, _SizeInWords: usize, _Radix: c_int) errno_t;
pub extern fn _wmakepath_s(_PathResult: [*c]wchar_t, _SizeInWords: usize, _Drive: [*c]const wchar_t, _Dir: [*c]const wchar_t, _Filename: [*c]const wchar_t, _Ext: [*c]const wchar_t) errno_t;
pub extern fn _wputenv_s(_Name: [*c]const wchar_t, _Value: [*c]const wchar_t) errno_t;
pub extern fn _wsearchenv_s(_Filename: [*c]const wchar_t, _EnvVar: [*c]const wchar_t, _ResultPath: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wsplitpath_s(_FullPath: [*c]const wchar_t, _Drive: [*c]wchar_t, _DriveSizeInWords: usize, _Dir: [*c]wchar_t, _DirSizeInWords: usize, _Filename: [*c]wchar_t, _FilenameSizeInWords: usize, _Ext: [*c]wchar_t, _ExtSizeInWords: usize) errno_t;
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
pub const _invalid_parameter_handler = ?*const fn ([*c]const wchar_t, [*c]const wchar_t, [*c]const wchar_t, c_uint, usize) callconv(.c) void;
pub extern fn _set_invalid_parameter_handler(_Handler: _invalid_parameter_handler) _invalid_parameter_handler;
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
// intermediate/windows-regex/regcomp.c:297:108: warning: cdecl calling convention ignored on inline function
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
pub extern fn bsearch(_Key: ?*const anyopaque, _Base: ?*const anyopaque, _NumOfElements: usize, _SizeOfElements: usize, _PtFuncCompare: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) ?*anyopaque;
pub extern fn qsort(_Base: ?*anyopaque, _NumOfElements: usize, _SizeOfElements: usize, _PtFuncCompare: ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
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
pub extern fn _strtoi64_l(_String: [*c]const u8, _EndPtr: [*c][*c]u8, _Radix: c_int, _Locale: _locale_t) c_longlong;
pub extern fn _strtoui64(_String: [*c]const u8, _EndPtr: [*c][*c]u8, _Radix: c_int) c_ulonglong;
pub extern fn _strtoui64_l(_String: [*c]const u8, _EndPtr: [*c][*c]u8, _Radix: c_int, _Locale: _locale_t) c_ulonglong;
pub extern fn ldiv(_Numerator: c_long, _Denominator: c_long) ldiv_t;
pub extern fn _ltoa(_Value: c_long, _Dest: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn mblen(_Ch: [*c]const u8, _MaxCount: usize) c_int;
pub extern fn _mblen_l(_Ch: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) c_int;
pub extern fn _mbstrlen(_Str: [*c]const u8) usize;
pub extern fn _mbstrlen_l(_Str: [*c]const u8, _Locale: _locale_t) usize;
pub extern fn _mbstrnlen(_Str: [*c]const u8, _MaxCount: usize) usize;
pub extern fn _mbstrnlen_l(_Str: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) usize;
pub extern fn mbtowc(noalias _DstCh: [*c]wchar_t, noalias _SrcCh: [*c]const u8, _SrcSizeInBytes: usize) c_int;
pub extern fn _mbtowc_l(noalias _DstCh: [*c]wchar_t, noalias _SrcCh: [*c]const u8, _SrcSizeInBytes: usize, _Locale: _locale_t) c_int;
pub extern fn mbstowcs(noalias _Dest: [*c]wchar_t, noalias _Source: [*c]const u8, _MaxCount: usize) usize;
pub extern fn _mbstowcs_l(noalias _Dest: [*c]wchar_t, noalias _Source: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) usize;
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
pub extern fn _strtof_l(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8, _Locale: _locale_t) f32;
pub extern fn _strtod_l(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8, _Locale: _locale_t) f64;
pub extern fn strtol(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8, _Radix: c_int) c_long;
pub extern fn _strtol_l(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8, _Radix: c_int, _Locale: _locale_t) c_long;
pub extern fn strtoul(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8, _Radix: c_int) c_ulong;
pub extern fn _strtoul_l(noalias _Str: [*c]const u8, noalias _EndPtr: [*c][*c]u8, _Radix: c_int, _Locale: _locale_t) c_ulong;
pub extern fn system(_Command: [*c]const u8) c_int;
pub extern fn _ultoa(_Value: c_ulong, _Dest: [*c]u8, _Radix: c_int) [*c]u8;
pub extern fn wctomb(_MbCh: [*c]u8, _WCh: wchar_t) c_int;
pub extern fn _wctomb_l(_MbCh: [*c]u8, _WCh: wchar_t, _Locale: _locale_t) c_int;
pub extern fn wcstombs(noalias _Dest: [*c]u8, noalias _Source: [*c]const wchar_t, _MaxCount: usize) usize;
pub extern fn _wcstombs_l(noalias _Dest: [*c]u8, noalias _Source: [*c]const wchar_t, _MaxCount: usize, _Locale: _locale_t) usize;
pub extern fn calloc(_NumOfElements: usize, _SizeOfElements: usize) ?*anyopaque;
pub extern fn free(_Memory: ?*anyopaque) void;
pub extern fn malloc(_Size: usize) ?*anyopaque;
pub extern fn realloc(_Memory: ?*anyopaque, _NewSize: usize) ?*anyopaque;
pub extern fn _aligned_free(_Memory: ?*anyopaque) void;
pub extern fn _aligned_malloc(_Size: usize, _Alignment: usize) ?*anyopaque;
pub extern fn _aligned_offset_malloc(_Size: usize, _Alignment: usize, _Offset: usize) ?*anyopaque;
pub extern fn _aligned_realloc(_Memory: ?*anyopaque, _Size: usize, _Alignment: usize) ?*anyopaque;
pub extern fn _aligned_offset_realloc(_Memory: ?*anyopaque, _Size: usize, _Alignment: usize, _Offset: usize) ?*anyopaque;
pub extern fn _recalloc(_Memory: ?*anyopaque, _Count: usize, _Size: usize) ?*anyopaque;
pub extern fn _aligned_recalloc(_Memory: ?*anyopaque, _Count: usize, _Size: usize, _Alignment: usize) ?*anyopaque;
pub extern fn _aligned_offset_recalloc(_Memory: ?*anyopaque, _Count: usize, _Size: usize, _Alignment: usize, _Offset: usize) ?*anyopaque;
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
pub extern fn _wcstod_l(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t, _Locale: _locale_t) f64;
pub extern fn _wcstof_l(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t, _Locale: _locale_t) f32;
pub extern fn wcstol(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t, _Radix: c_int) c_long;
pub extern fn _wcstol_l(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t, _Radix: c_int, _Locale: _locale_t) c_long;
pub extern fn wcstoul(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t, _Radix: c_int) c_ulong;
pub extern fn _wcstoul_l(noalias _Str: [*c]const wchar_t, noalias _EndPtr: [*c][*c]wchar_t, _Radix: c_int, _Locale: _locale_t) c_ulong;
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
pub extern fn _wcstoi64(_Str: [*c]const wchar_t, _EndPtr: [*c][*c]wchar_t, _Radix: c_int) c_longlong;
pub extern fn _wcstoi64_l(_Str: [*c]const wchar_t, _EndPtr: [*c][*c]wchar_t, _Radix: c_int, _Locale: _locale_t) c_longlong;
pub extern fn _wcstoui64(_Str: [*c]const wchar_t, _EndPtr: [*c][*c]wchar_t, _Radix: c_int) c_ulonglong;
pub extern fn _wcstoui64_l(_Str: [*c]const wchar_t, _EndPtr: [*c][*c]wchar_t, _Radix: c_int, _Locale: _locale_t) c_ulonglong;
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
pub extern fn _makepath(_Path: [*c]u8, _Drive: [*c]const u8, _Dir: [*c]const u8, _Filename: [*c]const u8, _Ext: [*c]const u8) void;
pub extern fn _onexit(_Func: _onexit_t) _onexit_t;
pub extern fn perror(_ErrMsg: [*c]const u8) void;
pub extern fn _rotl64(_Val: c_ulonglong, _Shift: c_int) c_ulonglong;
pub extern fn _rotr64(Value: c_ulonglong, Shift: c_int) c_ulonglong;
pub extern fn _rotr(_Val: c_uint, _Shift: c_int) c_uint;
pub extern fn _rotl(_Val: c_uint, _Shift: c_int) c_uint;
pub extern fn _searchenv(_Filename: [*c]const u8, _EnvVar: [*c]const u8, _ResultPath: [*c]u8) void;
pub extern fn _splitpath(_FullPath: [*c]const u8, _Drive: [*c]u8, _Dir: [*c]u8, _Filename: [*c]u8, _Ext: [*c]u8) void;
pub extern fn _swab(_Buf1: [*c]u8, _Buf2: [*c]u8, _SizeInBytes: c_int) void;
pub extern fn _wfullpath(_FullPath: [*c]wchar_t, _Path: [*c]const wchar_t, _SizeInWords: usize) [*c]wchar_t;
pub extern fn _wmakepath(_ResultPath: [*c]wchar_t, _Drive: [*c]const wchar_t, _Dir: [*c]const wchar_t, _Filename: [*c]const wchar_t, _Ext: [*c]const wchar_t) void;
pub extern fn _wperror(_ErrMsg: [*c]const wchar_t) void;
pub extern fn _wsearchenv(_Filename: [*c]const wchar_t, _EnvVar: [*c]const wchar_t, _ResultPath: [*c]wchar_t) void;
pub extern fn _wsplitpath(_FullPath: [*c]const wchar_t, _Drive: [*c]wchar_t, _Dir: [*c]wchar_t, _Filename: [*c]wchar_t, _Ext: [*c]wchar_t) void;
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
pub extern fn _dupenv_s(_PBuffer: [*c][*c]u8, _PBufferSizeInBytes: [*c]usize, _VarName: [*c]const u8) errno_t;
pub extern fn bsearch_s(_Key: ?*const anyopaque, _Base: ?*const anyopaque, _NumOfElements: rsize_t, _SizeOfElements: rsize_t, _PtFuncCompare: ?*const fn (?*anyopaque, ?*const anyopaque, ?*const anyopaque) callconv(.c) c_int, _Context: ?*anyopaque) ?*anyopaque;
pub extern fn getenv_s(_ReturnSize: [*c]usize, _DstBuf: [*c]u8, _DstSize: rsize_t, _VarName: [*c]const u8) errno_t;
pub extern fn _itoa_s(_Value: c_int, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn _i64toa_s(_Val: c_longlong, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn _ui64toa_s(_Val: c_ulonglong, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn _ltoa_s(_Val: c_long, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn mbstowcs_s(_PtNumOfCharConverted: [*c]usize, _DstBuf: [*c]wchar_t, _SizeInWords: usize, _SrcBuf: [*c]const u8, _MaxCount: usize) errno_t;
pub extern fn _mbstowcs_s_l(_PtNumOfCharConverted: [*c]usize, _DstBuf: [*c]wchar_t, _SizeInWords: usize, _SrcBuf: [*c]const u8, _MaxCount: usize, _Locale: _locale_t) errno_t;
pub extern fn _ultoa_s(_Val: c_ulong, _DstBuf: [*c]u8, _Size: usize, _Radix: c_int) errno_t;
pub extern fn wctomb_s(_SizeConverted: [*c]c_int, _MbCh: [*c]u8, _SizeInBytes: rsize_t, _WCh: wchar_t) errno_t;
pub extern fn _wctomb_s_l(_SizeConverted: [*c]c_int, _MbCh: [*c]u8, _SizeInBytes: usize, _WCh: wchar_t, _Locale: _locale_t) errno_t;
pub extern fn wcstombs_s(_PtNumOfCharConverted: [*c]usize, _Dst: [*c]u8, _DstSizeInBytes: usize, _Src: [*c]const wchar_t, _MaxCountInBytes: usize) errno_t;
pub extern fn _wcstombs_s_l(_PtNumOfCharConverted: [*c]usize, _Dst: [*c]u8, _DstSizeInBytes: usize, _Src: [*c]const wchar_t, _MaxCountInBytes: usize, _Locale: _locale_t) errno_t;
pub extern fn _ecvt_s(_DstBuf: [*c]u8, _Size: usize, _Val: f64, _NumOfDights: c_int, _PtDec: [*c]c_int, _PtSign: [*c]c_int) errno_t;
pub extern fn _fcvt_s(_DstBuf: [*c]u8, _Size: usize, _Val: f64, _NumOfDec: c_int, _PtDec: [*c]c_int, _PtSign: [*c]c_int) errno_t;
pub extern fn _gcvt_s(_DstBuf: [*c]u8, _Size: usize, _Val: f64, _NumOfDigits: c_int) errno_t;
pub extern fn _makepath_s(_PathResult: [*c]u8, _Size: usize, _Drive: [*c]const u8, _Dir: [*c]const u8, _Filename: [*c]const u8, _Ext: [*c]const u8) errno_t;
pub extern fn _putenv_s(_Name: [*c]const u8, _Value: [*c]const u8) errno_t;
pub extern fn _searchenv_s(_Filename: [*c]const u8, _EnvVar: [*c]const u8, _ResultPath: [*c]u8, _SizeInBytes: usize) errno_t;
pub extern fn _splitpath_s(_FullPath: [*c]const u8, _Drive: [*c]u8, _DriveSize: usize, _Dir: [*c]u8, _DirSize: usize, _Filename: [*c]u8, _FilenameSize: usize, _Ext: [*c]u8, _ExtSize: usize) errno_t;
pub extern fn qsort_s(_Base: ?*anyopaque, _NumOfElements: usize, _SizeOfElements: usize, _PtFuncCompare: ?*const fn (?*anyopaque, ?*const anyopaque, ?*const anyopaque) callconv(.c) c_int, _Context: ?*anyopaque) void;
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
pub extern fn __mingw_aligned_offset_realloc(_Memory: ?*anyopaque, _Size: usize, _Alignment: usize, _Offset: usize) ?*anyopaque;
pub extern fn __mingw_aligned_offset_malloc(usize, usize, usize) ?*anyopaque;
pub extern fn __mingw_aligned_realloc(_Memory: ?*anyopaque, _Size: usize, _Offset: usize) ?*anyopaque;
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
pub fn _MarkAllocaS(arg__Ptr: ?*anyopaque, arg__Marker: c_uint) callconv(.c) ?*anyopaque {
    var _Ptr = arg__Ptr;
    _ = &_Ptr;
    var _Marker = arg__Marker;
    _ = &_Marker;
    if (_Ptr != null) {
        @as([*c]c_uint, @ptrCast(@alignCast(_Ptr))).* = _Marker;
        _Ptr = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(_Ptr))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 16)))))));
    }
    return _Ptr;
}
pub fn _freea(arg__Memory: ?*anyopaque) callconv(.c) void {
    var _Memory = arg__Memory;
    _ = &_Memory;
    var _Marker: c_uint = undefined;
    _ = &_Marker;
    if (_Memory != null) {
        _Memory = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(_Memory))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 16)))))));
        _Marker = @as([*c]c_uint, @ptrCast(@alignCast(_Memory))).*;
        if (_Marker == @as(c_uint, 56797)) {
            free(_Memory);
        }
    }
}
pub const regoff_t = ptrdiff_t;
pub const struct_re_pattern_buffer = extern struct {
    re_nsub: usize,
    __opaque: ?*anyopaque,
    __padding: [4]?*anyopaque,
    __nsub2: usize,
    __padding2: u8,
    pub const regexec = __root.regexec;
    pub const regcomp = __root.regcomp;
    pub const regfree = __root.regfree;
};
pub const regex_t = struct_re_pattern_buffer;
pub const regmatch_t = extern struct {
    rm_so: regoff_t,
    rm_eo: regoff_t,
};
pub extern fn regexec(noalias [*c]const regex_t, noalias [*c]const u8, usize, noalias [*c]regmatch_t, c_int) c_int;
pub extern fn regerror(c_int, noalias [*c]const regex_t, noalias [*c]u8, usize) usize;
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
pub extern fn __local_stdio_printf_options() [*c]c_ulonglong;
pub extern fn __local_stdio_scanf_options() [*c]c_ulonglong;
pub extern fn _cgetws(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _cputws(_String: [*c]const wchar_t) c_int;
pub extern fn _getwch() wint_t;
pub extern fn _getwche() wint_t;
pub extern fn _putwch(_WCh: wchar_t) wint_t;
pub extern fn _ungetwch(_WCh: wint_t) wint_t;
pub extern fn _getwch_nolock() wint_t;
pub extern fn _getwche_nolock() wint_t;
pub extern fn _putwch_nolock(_WCh: wchar_t) wint_t;
pub extern fn _ungetwch_nolock(_WCh: wint_t) wint_t;
pub extern fn __conio_common_vcwprintf(_Options: c_ulonglong, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __conio_common_vcwprintf_p(_Options: c_ulonglong, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __conio_common_vcwprintf_s(_Options: c_ulonglong, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __conio_common_vcwscanf(_Options: c_ulonglong, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub fn _vcwprintf(noalias arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __conio_common_vcwprintf(__local_stdio_printf_options().*, _Format, null, _ArgList);
}
pub fn _cwprintf(noalias _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__cwprintf(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__cwprintf(noalias arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vcwprintf(_Format, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _cwscanf(noalias _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__cwscanf(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__cwscanf(noalias arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = __conio_common_vcwscanf(__local_stdio_scanf_options().*, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _cwscanf_l(noalias _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__cwscanf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__cwscanf_l(noalias arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = __conio_common_vcwscanf(__local_stdio_scanf_options().*, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vcwprintf_p(noalias arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __conio_common_vcwprintf_p(__local_stdio_printf_options().*, _Format, null, _ArgList);
}
pub fn _cwprintf_p(noalias _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__cwprintf_p(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__cwprintf_p(noalias arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vcwprintf_p(_Format, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vcwprintf_l(noalias arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __conio_common_vcwprintf(__local_stdio_printf_options().*, _Format, _Locale, _ArgList);
}
pub fn _cwprintf_l(noalias _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__cwprintf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__cwprintf_l(noalias arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vcwprintf_l(_Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vcwprintf_p_l(noalias arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __conio_common_vcwprintf_p(__local_stdio_printf_options().*, _Format, _Locale, _ArgList);
}
pub fn _cwprintf_p_l(noalias _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__cwprintf_p_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__cwprintf_p_l(noalias arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vcwprintf_p_l(_Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub extern fn _cgetws_s(_Buffer: [*c]wchar_t, _SizeInWords: usize, _SizeRead: [*c]usize) errno_t;
pub extern fn _cwprintf_s(_Format: [*c]const wchar_t, ...) c_int;
pub extern fn _cwprintf_s_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
pub extern fn _vcwprintf_s(_Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn _vcwprintf_s_l(_Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn _cwscanf_s(_Format: [*c]const wchar_t, ...) c_int;
pub extern fn _cwscanf_s_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
pub const struct__iobuf = extern struct {
    _Placeholder: ?*anyopaque,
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
    pub const _vfwscanf_l = __root._vfwscanf_l;
    pub const _fwscanf_l = __root._fwscanf_l;
    pub const __zibra_va__fwscanf_l = __root.__zibra_va__fwscanf_l;
    pub const _vfwprintf_p_l = __root._vfwprintf_p_l;
    pub const _vfwprintf_p = __root._vfwprintf_p;
    pub const _fwprintf_p_l = __root._fwprintf_p_l;
    pub const __zibra_va__fwprintf_p_l = __root.__zibra_va__fwprintf_p_l;
    pub const _fwprintf_p = __root._fwprintf_p;
    pub const __zibra_va__fwprintf_p = __root.__zibra_va__fwprintf_p;
    pub const _vfwprintf_l = __root._vfwprintf_l;
    pub const _fwprintf_l = __root._fwprintf_l;
    pub const __zibra_va__fwprintf_l = __root.__zibra_va__fwprintf_l;
    pub const _fgetwc_nolock = __root._fgetwc_nolock;
    pub const fwide = __root.fwide;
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
    pub const l = __root._vfwscanf_l;
    pub const p = __root._vfwprintf_p;
    pub const nolock = __root._fgetwc_nolock;
    pub const s = __root.vfwscanf_s;
};
pub const FILE = struct__iobuf;
pub extern fn __acrt_iob_func(index: c_uint) [*c]FILE;
pub extern fn __iob_func() [*c]FILE;
pub const _fsize_t = c_ulong;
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
pub extern fn _wgetcwd(_DstBuf: [*c]wchar_t, _SizeInWords: c_int) [*c]wchar_t;
pub extern fn _wgetdcwd(_Drive: c_int, _DstBuf: [*c]wchar_t, _SizeInWords: c_int) [*c]wchar_t;
pub extern fn _wgetdcwd_nolock(_Drive: c_int, _DstBuf: [*c]wchar_t, _SizeInWords: c_int) [*c]wchar_t;
pub extern fn _wchdir(_Path: [*c]const wchar_t) c_int;
pub extern fn _wmkdir(_Path: [*c]const wchar_t) c_int;
pub extern fn _wrmdir(_Path: [*c]const wchar_t) c_int;
pub extern fn _waccess(_Filename: [*c]const wchar_t, _AccessMode: c_int) c_int;
pub extern fn _wchmod(_Filename: [*c]const wchar_t, _Mode: c_int) c_int;
pub extern fn _wcreat(_Filename: [*c]const wchar_t, _PermissionMode: c_int) c_int;
pub extern fn _wfindfirst32(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata32_t) isize;
pub extern fn _wfindnext32(_FindHandle: isize, _FindData: [*c]struct__wfinddata32_t) c_int;
pub extern fn _wunlink(_Filename: [*c]const wchar_t) c_int;
pub extern fn _wrename(_OldFilename: [*c]const wchar_t, _NewFilename: [*c]const wchar_t) c_int;
pub extern fn _wmktemp(_TemplateName: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wfindfirst32i64(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata32i64_t) isize;
pub extern fn _wfindfirst64i32(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata64i32_t) isize;
pub extern fn _wfindfirst64(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata64_t) isize;
pub extern fn _wfindnext32i64(_FindHandle: isize, _FindData: [*c]struct__wfinddata32i64_t) c_int;
pub extern fn _wfindnext64i32(_FindHandle: isize, _FindData: [*c]struct__wfinddata64i32_t) c_int;
pub extern fn _wfindnext64(_FindHandle: isize, _FindData: [*c]struct__wfinddata64_t) c_int;
pub extern fn _wsopen_s(_FileHandle: [*c]c_int, _Filename: [*c]const wchar_t, _OpenFlag: c_int, _ShareFlag: c_int, _PermissionFlag: c_int) errno_t;
pub extern fn _wopen(_Filename: [*c]const wchar_t, _OpenFlag: c_int, ...) c_int;
pub extern fn _wsopen(_Filename: [*c]const wchar_t, _OpenFlag: c_int, _ShareFlag: c_int, ...) c_int;
pub extern fn _wsetlocale(_Category: c_int, _Locale: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _wcreate_locale(_Category: c_int, _Locale: [*c]const wchar_t) _locale_t;
pub extern fn _wexecl(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexecle(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexeclp(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexeclpe(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexecv(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecve(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecvp(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecvpe(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnl(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnle(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnlp(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnlpe(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnv(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnve(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnvp(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnvpe(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub const _ino_t = c_ushort;
pub const ino_t = c_ushort;
pub const _dev_t = c_uint;
pub const dev_t = c_uint;
pub const _off_t = c_long;
pub const off32_t = c_long;
pub const _off64_t = c_longlong;
pub const off64_t = c_longlong;
pub const off_t = off32_t;
pub const struct__stat32 = extern struct {
    st_dev: _dev_t,
    st_ino: _ino_t,
    st_mode: c_ushort,
    st_nlink: c_short,
    st_uid: c_short,
    st_gid: c_short,
    st_rdev: _dev_t,
    st_size: _off_t,
    st_atime: __time32_t,
    st_mtime: __time32_t,
    st_ctime: __time32_t,
};
pub const struct__stat32i64 = extern struct {
    st_dev: _dev_t,
    st_ino: _ino_t,
    st_mode: c_ushort,
    st_nlink: c_short,
    st_uid: c_short,
    st_gid: c_short,
    st_rdev: _dev_t,
    st_size: c_longlong,
    st_atime: __time32_t,
    st_mtime: __time32_t,
    st_ctime: __time32_t,
};
pub const struct__stat64i32 = extern struct {
    st_dev: _dev_t,
    st_ino: _ino_t,
    st_mode: c_ushort,
    st_nlink: c_short,
    st_uid: c_short,
    st_gid: c_short,
    st_rdev: _dev_t,
    st_size: _off_t,
    st_atime: __time64_t,
    st_mtime: __time64_t,
    st_ctime: __time64_t,
};
pub const struct__stat64 = extern struct {
    st_dev: _dev_t,
    st_ino: _ino_t,
    st_mode: c_ushort,
    st_nlink: c_short,
    st_uid: c_short,
    st_gid: c_short,
    st_rdev: _dev_t,
    st_size: c_longlong,
    st_atime: __time64_t,
    st_mtime: __time64_t,
    st_ctime: __time64_t,
};
pub extern fn _wstat32(_Name: [*c]const wchar_t, _Stat: [*c]struct__stat32) c_int;
pub extern fn _wstat32i64(_Name: [*c]const wchar_t, _Stat: [*c]struct__stat32i64) c_int;
pub extern fn _wstat64i32(_Name: [*c]const wchar_t, _Stat: [*c]struct__stat64i32) c_int;
pub extern fn _wstat64(_Name: [*c]const wchar_t, _Stat: [*c]struct__stat64) c_int;
pub extern fn __stdio_common_vswprintf_p(_Options: c_ulonglong, _Str: [*c]wchar_t, _Len: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vfwprintf_p(_Options: c_ulonglong, _File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __mingw_swscanf(noalias _Src: [*c]const wchar_t, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vswscanf(noalias _Str: [*c]const wchar_t, noalias Format: [*c]const wchar_t, argp: va_list) c_int;
pub extern fn __mingw_wscanf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vwscanf(noalias Format: [*c]const wchar_t, argp: va_list) c_int;
pub extern fn __mingw_fwscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vfwscanf(noalias fp: [*c]FILE, noalias Format: [*c]const wchar_t, argp: va_list) c_int;
pub extern fn __mingw_fwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_wprintf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vfwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn __mingw_vwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn __mingw_snwprintf(noalias s: [*c]wchar_t, n: usize, noalias format: [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vsnwprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, va_list) c_int;
pub extern fn __mingw_swprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, ...) c_int;
pub extern fn __mingw_vswprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, va_list) c_int;
pub const __ms_swscanf = @extern(*const fn (noalias _Src: [*c]const wchar_t, noalias _Format: [*c]const wchar_t, ...) callconv(.c) c_int, .{ .name = "swscanf" });
pub const __ms_vswscanf = @extern(*const fn (noalias _Src: [*c]const wchar_t, noalias _Format: [*c]const wchar_t, va_list) callconv(.c) c_int, .{ .name = "vswscanf" });
pub const __ms_wscanf = @extern(*const fn (noalias _Format: [*c]const wchar_t, ...) callconv(.c) c_int, .{ .name = "wscanf" });
pub const __ms_vwscanf = @extern(*const fn (noalias _Format: [*c]const wchar_t, va_list) callconv(.c) c_int, .{ .name = "vwscanf" });
pub const __ms_fwscanf = @extern(*const fn (noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) callconv(.c) c_int, .{ .name = "fwscanf" });
pub const __ms_vfwscanf = @extern(*const fn (noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, va_list) callconv(.c) c_int, .{ .name = "vfwscanf" });
pub extern fn __ms_fwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub const __ms_wprintf = @extern(*const fn (noalias _Format: [*c]const wchar_t, ...) callconv(.c) c_int, .{ .name = "wprintf" });
pub const __ms_vfwprintf = @extern(*const fn (noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, _ArgList: va_list) callconv(.c) c_int, .{ .name = "vfwprintf" });
pub const __ms_vwprintf = @extern(*const fn (noalias _Format: [*c]const wchar_t, _ArgList: va_list) callconv(.c) c_int, .{ .name = "vwprintf" });
pub const __ms_swprintf = @extern(*const fn (noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, ...) callconv(.c) c_int, .{ .name = "swprintf" });
pub const __ms_vswprintf = @extern(*const fn (noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, va_list) callconv(.c) c_int, .{ .name = "vswprintf" });
pub const __ms_snwprintf = @extern(*const fn (noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, ...) callconv(.c) c_int, .{ .name = "snwprintf" });
pub const __ms_vsnwprintf = @extern(*const fn (noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, va_list) callconv(.c) c_int, .{ .name = "vsnwprintf" });
pub extern fn __stdio_common_vswprintf(options: c_ulonglong, str: [*c]wchar_t, len: usize, format: [*c]const wchar_t, locale: _locale_t, valist: va_list) c_int;
pub extern fn __stdio_common_vfwprintf(options: c_ulonglong, file: [*c]FILE, format: [*c]const wchar_t, locale: _locale_t, valist: va_list) c_int;
pub extern fn __stdio_common_vswscanf(options: c_ulonglong, input: [*c]const wchar_t, length: usize, format: [*c]const wchar_t, locale: _locale_t, valist: va_list) c_int;
pub extern fn __stdio_common_vfwscanf(options: c_ulonglong, file: [*c]FILE, format: [*c]const wchar_t, locale: _locale_t, valist: va_list) c_int;
pub extern fn fwscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn swscanf(noalias _Src: [*c]const wchar_t, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn wscanf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn vfwscanf(__stream: [*c]FILE, __format: [*c]const wchar_t, __local_argv: va_list) c_int;
pub extern fn vswscanf(noalias __source: [*c]const wchar_t, noalias __format: [*c]const wchar_t, __local_argv: va_list) c_int;
pub extern fn vwscanf(__format: [*c]const wchar_t, __local_argv: va_list) c_int;
pub extern fn fwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn wprintf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn vfwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn vwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn swprintf(noalias _Dest: [*c]wchar_t, _Count: usize, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn vswprintf(noalias _Dest: [*c]wchar_t, _Count: usize, noalias _Format: [*c]const wchar_t, _Args: va_list) c_int;
pub extern fn _wfsopen(_Filename: [*c]const wchar_t, _Mode: [*c]const wchar_t, _ShFlag: c_int) [*c]FILE;
pub extern fn fgetwc(_File: [*c]FILE) wint_t;
pub extern fn _fgetwchar() wint_t;
pub extern fn fputwc(_Ch: wchar_t, _File: [*c]FILE) wint_t;
pub extern fn _fputwchar(_Ch: wchar_t) wint_t;
pub extern fn getwc(_File: [*c]FILE) wint_t;
pub extern fn getwchar() wint_t;
pub extern fn putwc(_Ch: wchar_t, _File: [*c]FILE) wint_t;
pub extern fn putwchar(_Ch: wchar_t) wint_t;
pub extern fn ungetwc(_Ch: wint_t, _File: [*c]FILE) wint_t;
pub extern fn fgetws(noalias _Dst: [*c]wchar_t, _SizeInWords: c_int, noalias _File: [*c]FILE) [*c]wchar_t;
pub extern fn fputws(noalias _Str: [*c]const wchar_t, noalias _File: [*c]FILE) c_int;
pub extern fn _getws(_String: [*c]wchar_t) [*c]wchar_t;
pub extern fn _putws(_Str: [*c]const wchar_t) c_int;
pub extern fn _scwprintf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn _snwprintf(noalias _Dest: [*c]wchar_t, _Count: usize, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn _vsnwprintf(noalias _Dest: [*c]wchar_t, _Count: usize, noalias _Format: [*c]const wchar_t, _Args: va_list) c_int;
pub extern fn snwprintf(noalias s: [*c]wchar_t, n: usize, noalias format: [*c]const wchar_t, ...) c_int;
pub extern fn vsnwprintf(noalias s: [*c]wchar_t, n: usize, noalias format: [*c]const wchar_t, arg: va_list) c_int;
pub fn _vfwscanf_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfwscanf(__local_stdio_scanf_options().*, _File, _Format, _Locale, _ArgList);
}
pub fn _vwscanf_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwscanf_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
}
pub fn _fwscanf_l(_File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwscanf_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwscanf_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vfwscanf_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _wscanf_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__wscanf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__wscanf_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vfwscanf_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsnwscanf_l(arg__Src: [*c]const wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vswscanf(__local_stdio_scanf_options().*, _Src, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _snwscanf_l(_Src: [*c]const wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwscanf_l(_Src, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwscanf_l(arg__Src: [*c]const wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vsnwscanf_l(_Src, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _snwscanf(_Src: [*c]const wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwscanf(_Src, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwscanf(arg__Src: [*c]const wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vsnwscanf_l(_Src, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vswscanf_l(arg__Src: [*c]const wchar_t, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vswscanf(__local_stdio_scanf_options().*, _Src, @bitCast(@as(c_longlong, -@as(c_int, 1))), _Format, _Locale, _ArgList);
}
pub fn _swscanf_l(_Src: [*c]const wchar_t, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swscanf_l(_Src, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swscanf_l(arg__Src: [*c]const wchar_t, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vswscanf_l(_Src, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vfwprintf_p_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfwprintf_p(__local_stdio_printf_options().*, _File, _Format, _Locale, _ArgList);
}
pub fn _vwprintf_p_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_p_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub fn _vfwprintf_p(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_p_l(_File, _Format, null, _ArgList);
}
pub fn _vwprintf_p(arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_p_l(__acrt_iob_func(1), _Format, null, _ArgList);
}
pub fn _fwprintf_p_l(_File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwprintf_p_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwprintf_p_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vfwprintf_p_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _wprintf_p_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__wprintf_p_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__wprintf_p_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vfwprintf_p_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _fwprintf_p(_File: [*c]FILE, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwprintf_p(_File, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwprintf_p(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vfwprintf_p_l(_File, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _wprintf_p(_Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__wprintf_p(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__wprintf_p(arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vfwprintf_p_l(__acrt_iob_func(1), _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vfwprintf_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfwprintf(__local_stdio_printf_options().*, _File, _Format, _Locale, _ArgList);
}
pub fn _vwprintf_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub fn _fwprintf_l(_File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwprintf_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwprintf_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vfwprintf_l(_File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _wprintf_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__wprintf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__wprintf_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vfwprintf_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vswprintf_p_l(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vswprintf_p(__local_stdio_printf_options().*, _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _vswprintf_p(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _MaxCount = arg__MaxCount;
    _ = &_MaxCount;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vswprintf_p_l(_DstBuf, _MaxCount, _Format, null, _ArgList);
}
pub fn _swprintf_p_l(_DstBuf: [*c]wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swprintf_p_l(_DstBuf, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swprintf_p_l(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vswprintf_p_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _swprintf_p(_DstBuf: [*c]wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swprintf_p(_DstBuf, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swprintf_p(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vswprintf_p_l(_DstBuf, _MaxCount, _Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vsnwprintf_l(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vswprintf(__local_stdio_printf_options().* | @as(c_ulonglong, 1), _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _snwprintf_l(_DstBuf: [*c]wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwprintf_l(_DstBuf, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwprintf_l(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vsnwprintf_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vscwprintf_p_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vswprintf_p(__local_stdio_printf_options().* | @as(c_ulonglong, 2), null, 0, _Format, _Locale, _ArgList);
}
pub fn _vscwprintf_p(arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vscwprintf_p_l(_Format, null, _ArgList);
}
pub fn _scwprintf_p_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scwprintf_p_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scwprintf_p_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vscwprintf_p_l(_Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _scwprintf_p(_Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scwprintf_p(_Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scwprintf_p(arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var __zibra_incoming_varargs = arg___zibra_incoming_varargs;
    _ = &__zibra_incoming_varargs;
    var _ArgList: __builtin_va_list = undefined;
    _ = &_ArgList;
    var _Ret: c_int = undefined;
    _ = &_Ret;
    _ArgList = __zibra_incoming_varargs;
    _Ret = _vscwprintf_p_l(_Format, null, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vscwprintf_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vswprintf(__local_stdio_printf_options().* | @as(c_ulonglong, 2), null, 0, _Format, _Locale, _ArgList);
}
pub extern fn _vscwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub fn _scwprintf_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__scwprintf_l(_Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__scwprintf_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vscwprintf_l(_Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn _vswprintf_c_l(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vswprintf(__local_stdio_printf_options().*, _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn __vswprintf_l(arg__DstBuf: [*c]wchar_t, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vswprintf_c_l(_DstBuf, @bitCast(@as(c_longlong, -@as(c_int, 1))), _Format, _Locale, _ArgList);
}
pub fn _vswprintf_l(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return _vswprintf_c_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
}
pub extern fn _vswprintf(noalias _Dest: [*c]wchar_t, noalias _Format: [*c]const wchar_t, _Args: va_list) c_int;
pub fn _swprintf_c_l(_DstBuf: [*c]wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swprintf_c_l(_DstBuf, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swprintf_c_l(arg__DstBuf: [*c]wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vswprintf_c_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub fn __swprintf_l(_DstBuf: [*c]wchar_t, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va___swprintf_l(_DstBuf, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va___swprintf_l(arg__DstBuf: [*c]wchar_t, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = _vswprintf_c_l(_DstBuf, @bitCast(@as(c_longlong, -@as(c_int, 1))), _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub extern fn _swprintf(noalias _Dest: [*c]wchar_t, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn _wtempnam(_Directory: [*c]const wchar_t, _FilePrefix: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _wfdopen(_FileHandle: c_int, _Mode: [*c]const wchar_t) [*c]FILE;
pub extern fn _wfopen(noalias _Filename: [*c]const wchar_t, noalias _Mode: [*c]const wchar_t) [*c]FILE;
pub extern fn _wfreopen(noalias _Filename: [*c]const wchar_t, noalias _Mode: [*c]const wchar_t, noalias _OldFile: [*c]FILE) [*c]FILE;
pub extern fn _wpopen(_Command: [*c]const wchar_t, _Mode: [*c]const wchar_t) [*c]FILE;
pub extern fn _wremove(_Filename: [*c]const wchar_t) c_int;
pub extern fn _wtmpnam(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _fgetwc_nolock(_File: [*c]FILE) wint_t;
pub extern fn _fputwc_nolock(_Ch: wchar_t, _File: [*c]FILE) wint_t;
pub extern fn _ungetwc_nolock(_Ch: wint_t, _File: [*c]FILE) wint_t;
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
    pub const _wasctime = __root._wasctime;
    pub const wasctime = __root._wasctime;
};
pub extern fn _wasctime(_Tm: [*c]const struct_tm) [*c]wchar_t;
pub extern fn _wasctime_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _Tm: [*c]const struct_tm) errno_t;
pub extern fn _wctime32(_Time: [*c]const __time32_t) [*c]wchar_t;
pub extern fn _wctime32_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _Time: [*c]const __time32_t) errno_t;
pub extern fn wcsftime(noalias _Buf: [*c]wchar_t, _SizeInWords: usize, noalias _Format: [*c]const wchar_t, noalias _Tm: [*c]const struct_tm) usize;
pub extern fn _wcsftime_l(noalias _Buf: [*c]wchar_t, _SizeInWords: usize, noalias _Format: [*c]const wchar_t, noalias _Tm: [*c]const struct_tm, _Locale: _locale_t) usize;
pub extern fn _wstrdate(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wstrdate_s(_Buf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wstrtime(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wstrtime_s(_Buf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wctime64(_Time: [*c]const __time64_t) [*c]wchar_t;
pub extern fn _wctime64_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _Time: [*c]const __time64_t) errno_t;
pub const _wctime = @extern(*const fn (_Time: [*c]const time_t) callconv(.c) [*c]wchar_t, .{ .name = "_wctime64" });
pub const _wctime_s = @extern(*const fn (_Buffer: [*c]wchar_t, _SizeInWords: usize, _Time: [*c]const time_t) callconv(.c) errno_t, .{ .name = "_wctime64_s" });
pub const struct__Mbstatet = extern struct {
    _Wchar: c_ulong,
    _Byte: c_ushort,
    _State: c_ushort,
    pub const mbsinit = __root.mbsinit;
};
pub const _Mbstatet = struct__Mbstatet;
pub const mbstate_t = _Mbstatet;
pub const _Wint_t = wchar_t;
pub extern fn btowc(c_int) wint_t;
pub extern fn mbsinit(ps: [*c]const mbstate_t) c_int;
pub extern fn mbrlen(noalias _Ch: [*c]const u8, _SizeInBytes: usize, noalias _State: [*c]mbstate_t) usize;
pub extern fn mbrtowc(noalias _DstCh: [*c]wchar_t, noalias _SrcCh: [*c]const u8, _SizeInBytes: usize, noalias _State: [*c]mbstate_t) usize;
pub extern fn mbsrtowcs(noalias _Dest: [*c]wchar_t, noalias _PSrc: [*c][*c]const u8, _Count: usize, noalias _State: [*c]mbstate_t) usize;
pub extern fn wcrtomb(noalias _Dest: [*c]u8, _Source: wchar_t, noalias _State: [*c]mbstate_t) usize;
pub extern fn wcsrtombs(noalias _Dest: [*c]u8, noalias _PSource: [*c][*c]const wchar_t, _Count: usize, noalias _State: [*c]mbstate_t) usize;
pub extern fn wctob(_WCh: wint_t) c_int;
pub extern fn wmemset(s: [*c]wchar_t, c: wchar_t, n: usize) [*c]wchar_t;
pub extern fn wmemchr(s: [*c]const wchar_t, c: wchar_t, n: usize) [*c]wchar_t;
pub extern fn wmemcmp(s1: [*c]const wchar_t, s2: [*c]const wchar_t, n: usize) c_int;
pub extern fn wmemcpy(noalias s1: [*c]wchar_t, noalias s2: [*c]const wchar_t, n: usize) [*c]wchar_t;
pub extern fn wmempcpy(_Dst: [*c]wchar_t, _Src: [*c]const wchar_t, _Size: usize) [*c]wchar_t;
pub extern fn wmemmove(s1: [*c]wchar_t, s2: [*c]const wchar_t, n: usize) [*c]wchar_t;
pub extern fn fwide(stream: [*c]FILE, mode: c_int) c_int;
pub extern fn wcstoll(noalias nptr: [*c]const wchar_t, noalias endptr: [*c][*c]wchar_t, base: c_int) c_longlong;
pub extern fn wcstoull(noalias nptr: [*c]const wchar_t, noalias endptr: [*c][*c]wchar_t, base: c_int) c_ulonglong;
pub extern fn __mingw_str_wide_utf8(wptr: [*c]const wchar_t, mbptr: [*c][*c]u8, buflen: [*c]usize) c_int;
pub extern fn __mingw_str_utf8_wide(mbptr: [*c]const u8, wptr: [*c][*c]wchar_t, buflen: [*c]usize) c_int;
pub extern fn __mingw_str_free(ptr: ?*anyopaque) void;
pub extern fn _waccess_s(_Filename: [*c]const wchar_t, _AccessMode: c_int) errno_t;
pub extern fn _wmktemp_s(_TemplateName: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _getws_s(_Str: [*c]wchar_t, _SizeInWords: usize) [*c]wchar_t;
pub extern fn __stdio_common_vswprintf_s(_Options: c_ulonglong, _Str: [*c]wchar_t, _Len: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vsnwprintf_s(_Options: c_ulonglong, _Str: [*c]wchar_t, _Len: usize, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vfwprintf_s(_Options: c_ulonglong, _File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, _ArgList: va_list) c_int;
pub fn _vfwscanf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfwscanf(__local_stdio_scanf_options().* | @as(c_ulonglong, 1), _File, _Format, _Locale, _ArgList);
}
pub fn vfwscanf_s(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwscanf_s_l(_File, _Format, null, _ArgList);
}
pub fn _vwscanf_s_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub fn _fwscanf_s_l(_File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwscanf_s_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwscanf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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

pub fn __zibra_va_fwscanf_s(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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

pub fn __zibra_va__wscanf_s_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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

pub fn __zibra_va_wscanf_s(arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vswscanf_s_l(arg__Src: [*c]const wchar_t, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vswscanf(__local_stdio_scanf_options().* | @as(c_ulonglong, 1), _Src, @bitCast(@as(c_longlong, -@as(c_int, 1))), _Format, _Locale, _ArgList);
}
pub fn vswscanf_s(arg__Src: [*c]const wchar_t, arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vswscanf_s_l(_Src, _Format, null, _ArgList);
}
pub fn _swscanf_s_l(_Src: [*c]const wchar_t, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swscanf_s_l(_Src, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swscanf_s_l(arg__Src: [*c]const wchar_t, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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

pub fn __zibra_va_swscanf_s(arg__Src: [*c]const wchar_t, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsnwscanf_s_l(arg__Src: [*c]const wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vswscanf(__local_stdio_scanf_options().* | @as(c_ulonglong, 1), _Src, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _snwscanf_s_l(_Src: [*c]const wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwscanf_s_l(_Src, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwscanf_s_l(arg__Src: [*c]const wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _snwscanf_s(_Src: [*c]const wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwscanf_s(_Src, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwscanf_s(arg__Src: [*c]const wchar_t, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vfwprintf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfwprintf_s(__local_stdio_printf_options().*, _File, _Format, _Locale, _ArgList);
}
pub fn _vwprintf_s_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfwprintf_s_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub fn vfwprintf_s(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub fn _fwprintf_s_l(_File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__fwprintf_s_l(_File, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__fwprintf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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

pub fn __zibra_va__wprintf_s_l(arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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

pub fn __zibra_va_fwprintf_s(arg__File: [*c]FILE, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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

pub fn __zibra_va_wprintf_s(arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vswprintf_s_l(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vswprintf_s(__local_stdio_printf_options().*, _DstBuf, _DstSize, _Format, _Locale, _ArgList);
}
pub fn vswprintf_s(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub fn _swprintf_s_l(_DstBuf: [*c]wchar_t, _DstSize: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__swprintf_s_l(_DstBuf, _DstSize, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__swprintf_s_l(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn swprintf_s(_DstBuf: [*c]wchar_t, _DstSize: usize, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va_swprintf_s(_DstBuf, _DstSize, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va_swprintf_s(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsnwprintf_s_l(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vsnwprintf_s(__local_stdio_printf_options().*, _DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _vsnwprintf_s(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub fn _snwprintf_s_l(_DstBuf: [*c]wchar_t, _DstSize: usize, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, _Locale, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwprintf_s_l(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _snwprintf_s(_DstBuf: [*c]wchar_t, _DstSize: usize, _MaxCount: usize, _Format: [*c]const wchar_t, ...) callconv(.c) c_int {
    var __zibra_ap: [*c]u8 = undefined;
    @"llvm.va_start.p0"(@ptrCast(&__zibra_ap));
    defer @"llvm.va_end.p0"(@ptrCast(&__zibra_ap));
    return __zibra_va__snwprintf_s(_DstBuf, _DstSize, _MaxCount, _Format, @ptrCast(__zibra_ap));
}

pub fn __zibra_va__snwprintf_s(arg__DstBuf: [*c]wchar_t, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const wchar_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _wfopen_s(_File: [*c][*c]FILE, _Filename: [*c]const wchar_t, _Mode: [*c]const wchar_t) errno_t;
pub extern fn _wfreopen_s(_File: [*c][*c]FILE, _Filename: [*c]const wchar_t, _Mode: [*c]const wchar_t, _OldFile: [*c]FILE) errno_t;
pub extern fn _wtmpnam_s(_DstBuf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn mbsrtowcs_s(_Retval: [*c]usize, _Dst: [*c]wchar_t, _SizeInWords: usize, _PSrc: [*c][*c]const u8, _N: usize, _State: [*c]mbstate_t) errno_t;
pub extern fn wcrtomb_s(_Retval: [*c]usize, _Dst: [*c]u8, _SizeInBytes: usize, _Ch: wchar_t, _State: [*c]mbstate_t) errno_t;
pub extern fn wcsrtombs_s(_Retval: [*c]usize, _Dst: [*c]u8, _SizeInBytes: usize, _Src: [*c][*c]const wchar_t, _Size: usize, _State: [*c]mbstate_t) errno_t;
pub extern fn wmemcpy_s(_dest: [*c]wchar_t, _numberOfElements: usize, _src: [*c]const wchar_t, _count: usize) errno_t;
pub extern fn wmemmove_s(_dest: [*c]wchar_t, _numberOfElements: usize, _src: [*c]const wchar_t, _count: usize) errno_t;
pub const wctrans_t = wchar_t;
pub extern fn towctrans(wint_t, wctrans_t) wint_t;
pub extern fn wctrans([*c]const u8) wctrans_t;
pub extern fn wctype([*c]const u8) wctype_t;
pub const reg_errcode_t = c_int;
pub const tre_char_t = wchar_t;
pub const tre_cint_t = wint_t;
pub const tre_ctype_t = wctype_t;
pub const tre_tnfa_transition_t = struct_tnfa_transition;
const union_unnamed_1 = extern union {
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
    u: union_unnamed_1,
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
    pub const tre_ast_new_node = __root.tre_ast_new_node;
    pub const tre_ast_new_literal = __root.tre_ast_new_literal;
    pub const tre_ast_new_iter = __root.tre_ast_new_iter;
    pub const tre_ast_new_union = __root.tre_ast_new_union;
    pub const tre_ast_new_catenation = __root.tre_ast_new_catenation;
    pub const tre_add_tag_left = __root.tre_add_tag_left;
    pub const tre_add_tag_right = __root.tre_add_tag_right;
    pub const tre_add_tags = __root.tre_add_tags;
    pub const tre_copy_ast = __root.tre_copy_ast;
    pub const tre_expand_ast = __root.tre_expand_ast;
    pub const tre_set_empty = __root.tre_set_empty;
    pub const tre_set_one = __root.tre_set_one;
    pub const tre_set_union = __root.tre_set_union;
    pub const tre_compute_nfl = __root.tre_compute_nfl;
    pub const impl = __root.__tre_mem_alloc_impl;
    pub const destroy = __root.__tre_mem_destroy;
    pub const node = __root.tre_ast_new_node;
    pub const literal = __root.tre_ast_new_literal;
    pub const iter = __root.tre_ast_new_iter;
    pub const @"union" = __root.tre_ast_new_union;
    pub const catenation = __root.tre_ast_new_catenation;
    pub const left = __root.tre_add_tag_left;
    pub const right = __root.tre_add_tag_right;
    pub const tags = __root.tre_add_tags;
    pub const ast = __root.tre_copy_ast;
    pub const empty = __root.tre_set_empty;
    pub const one = __root.tre_set_one;
    pub const nfl = __root.tre_compute_nfl;
};
pub const tre_mem_t = [*c]struct_tre_mem_struct;
pub extern fn __tre_mem_new_impl(provided: c_int, provided_block: ?*anyopaque) tre_mem_t;
pub extern fn __tre_mem_alloc_impl(mem: tre_mem_t, provided: c_int, provided_block: ?*anyopaque, zero: c_int, size: usize) ?*anyopaque;
pub extern fn __tre_mem_destroy(mem: tre_mem_t) void;
pub extern fn _wassert(_Message: [*c]const wchar_t, _File: [*c]const wchar_t, _Line: c_uint) void;
pub extern fn _assert(_Message: [*c]const u8, _File: [*c]const u8, _Line: c_uint) void;
pub const tre_pos_and_tags_t = extern struct {
    position: c_int,
    code_min: c_int,
    code_max: c_int,
    tags: [*c]c_int,
    assertions: c_int,
    class: tre_ctype_t,
    neg_classes: [*c]tre_ctype_t,
    backref: c_int,
    pub const tre_make_trans = __root.tre_make_trans;
    pub const trans = __root.tre_make_trans;
};
pub const LITERAL: c_int = 0;
pub const CATENATION: c_int = 1;
pub const ITERATION: c_int = 2;
pub const UNION: c_int = 3;
pub const tre_ast_type_t = c_uint;
pub const tre_ast_node_t = extern struct {
    type: tre_ast_type_t,
    obj: ?*anyopaque,
    nullable: c_int,
    submatch_id: c_int,
    num_submatches: c_int,
    num_tags: c_int,
    firstpos: [*c]tre_pos_and_tags_t,
    lastpos: [*c]tre_pos_and_tags_t,
    pub const tre_ast_to_tnfa = __root.tre_ast_to_tnfa;
};
pub const tre_literal_t = extern struct {
    code_min: c_long,
    code_max: c_long,
    position: c_int,
    class: tre_ctype_t,
    neg_classes: [*c]tre_ctype_t,
};
pub const tre_catenation_t = extern struct {
    left: [*c]tre_ast_node_t,
    right: [*c]tre_ast_node_t,
};
pub const tre_iteration_t = extern struct {
    arg: [*c]tre_ast_node_t,
    min: c_int,
    max: c_int,
    minimal: c_uint,
};
pub const tre_union_t = extern struct {
    left: [*c]tre_ast_node_t,
    right: [*c]tre_ast_node_t,
};
pub fn tre_ast_new_node(arg_mem: tre_mem_t, arg_type: c_int, arg_obj: ?*anyopaque) callconv(.c) [*c]tre_ast_node_t {
    var mem = arg_mem;
    _ = &mem;
    var @"type" = arg_type;
    _ = &@"type";
    var obj = arg_obj;
    _ = &obj;
    var node: [*c]tre_ast_node_t = undefined;
    node = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(node.*)))));
    _ = &node;
    if (!(node != null) or !(obj != null)) return null;
    node.*.obj = obj;
    node.*.type = @bitCast(@"type");
    node.*.nullable = -@as(c_int, 1);
    node.*.submatch_id = -@as(c_int, 1);
    return node;
}
pub fn tre_ast_new_literal(arg_mem: tre_mem_t, arg_code_min: c_int, arg_code_max: c_int, arg_position: c_int) callconv(.c) [*c]tre_ast_node_t {
    var mem = arg_mem;
    _ = &mem;
    var code_min = arg_code_min;
    _ = &code_min;
    var code_max = arg_code_max;
    _ = &code_max;
    var position = arg_position;
    _ = &position;
    var node: [*c]tre_ast_node_t = undefined;
    _ = &node;
    var lit: [*c]tre_literal_t = undefined;
    _ = &lit;
    lit = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(lit.*)))));
    node = tre_ast_new_node(mem, LITERAL, @ptrCast(@alignCast(lit)));
    if (!(node != null)) return null;
    lit.*.code_min = code_min;
    lit.*.code_max = code_max;
    lit.*.position = position;
    return node;
}
pub fn tre_ast_new_iter(arg_mem: tre_mem_t, arg_arg: [*c]tre_ast_node_t, arg_min: c_int, arg_max: c_int, arg_minimal: c_int) callconv(.c) [*c]tre_ast_node_t {
    var mem = arg_mem;
    _ = &mem;
    var arg = arg_arg;
    _ = &arg;
    var min = arg_min;
    _ = &min;
    var max = arg_max;
    _ = &max;
    var minimal = arg_minimal;
    _ = &minimal;
    var node: [*c]tre_ast_node_t = undefined;
    _ = &node;
    var iter: [*c]tre_iteration_t = undefined;
    _ = &iter;
    iter = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(iter.*)))));
    node = tre_ast_new_node(mem, ITERATION, @ptrCast(@alignCast(iter)));
    if (!(node != null)) return null;
    iter.*.arg = arg;
    iter.*.min = min;
    iter.*.max = max;
    iter.*.minimal = @as(c_uint, @bitCast(@as(c_int, minimal))) & @as(c_uint, 1);
    node.*.num_submatches = arg.*.num_submatches;
    return node;
}
pub fn tre_ast_new_union(arg_mem: tre_mem_t, arg_left: [*c]tre_ast_node_t, arg_right: [*c]tre_ast_node_t) callconv(.c) [*c]tre_ast_node_t {
    var mem = arg_mem;
    _ = &mem;
    var left = arg_left;
    _ = &left;
    var right = arg_right;
    _ = &right;
    var node: [*c]tre_ast_node_t = undefined;
    _ = &node;
    var un: [*c]tre_union_t = undefined;
    _ = &un;
    if (!(left != null)) return right;
    un = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(un.*)))));
    node = tre_ast_new_node(mem, UNION, @ptrCast(@alignCast(un)));
    if (!(node != null) or !(right != null)) return null;
    un.*.left = left;
    un.*.right = right;
    node.*.num_submatches = left.*.num_submatches + right.*.num_submatches;
    return node;
}
pub fn tre_ast_new_catenation(arg_mem: tre_mem_t, arg_left: [*c]tre_ast_node_t, arg_right: [*c]tre_ast_node_t) callconv(.c) [*c]tre_ast_node_t {
    var mem = arg_mem;
    _ = &mem;
    var left = arg_left;
    _ = &left;
    var right = arg_right;
    _ = &right;
    var node: [*c]tre_ast_node_t = undefined;
    _ = &node;
    var cat: [*c]tre_catenation_t = undefined;
    _ = &cat;
    if (!(left != null)) return right;
    cat = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(cat.*)))));
    node = tre_ast_new_node(mem, CATENATION, @ptrCast(@alignCast(cat)));
    if (!(node != null)) return null;
    cat.*.left = left;
    cat.*.right = right;
    node.*.num_submatches = left.*.num_submatches + right.*.num_submatches;
    return node;
}
pub const union_tre_stack_item = extern union {
    voidptr_value: ?*anyopaque,
    int_value: c_int,
};
pub const struct_tre_stack_rec = extern struct {
    size: c_int,
    max_size: c_int,
    increment: c_int,
    ptr: c_int,
    stack: [*c]union_tre_stack_item,
    pub const tre_stack_destroy = __root.tre_stack_destroy;
    pub const tre_stack_num_objects = __root.tre_stack_num_objects;
    pub const tre_stack_push = __root.tre_stack_push;
    pub const tre_stack_push_int = __root.tre_stack_push_int;
    pub const tre_stack_push_voidptr = __root.tre_stack_push_voidptr;
    pub const tre_stack_pop_int = __root.tre_stack_pop_int;
    pub const tre_stack_pop_voidptr = __root.tre_stack_pop_voidptr;
    pub const tre_match_empty = __root.tre_match_empty;
    pub const destroy = __root.tre_stack_destroy;
    pub const objects = __root.tre_stack_num_objects;
    pub const push = __root.tre_stack_push;
    pub const int = __root.tre_stack_push_int;
    pub const voidptr = __root.tre_stack_push_voidptr;
    pub const empty = __root.tre_match_empty;
};
pub const tre_stack_t = struct_tre_stack_rec;
pub fn tre_stack_new(arg_size: c_int, arg_max_size: c_int, arg_increment: c_int) callconv(.c) [*c]tre_stack_t {
    var size = arg_size;
    _ = &size;
    var max_size = arg_max_size;
    _ = &max_size;
    var increment = arg_increment;
    _ = &increment;
    var s: [*c]tre_stack_t = undefined;
    _ = &s;
    s = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(s.*)))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(s))) != @as(?*anyopaque, null)) {
        s.*.stack = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(s.*.stack.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, size))))));
        if (@as(?*anyopaque, @ptrCast(@alignCast(s.*.stack))) == @as(?*anyopaque, null)) {
            free(@ptrCast(@alignCast(s)));
            return null;
        }
        s.*.size = size;
        s.*.max_size = max_size;
        s.*.increment = increment;
        s.*.ptr = 0;
    }
    return s;
}
pub fn tre_stack_destroy(arg_s: [*c]tre_stack_t) callconv(.c) void {
    var s = arg_s;
    _ = &s;
    free(@ptrCast(@alignCast(s.*.stack)));
    free(@ptrCast(@alignCast(s)));
}
pub fn tre_stack_num_objects(arg_s: [*c]tre_stack_t) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    return s.*.ptr;
}
pub fn tre_stack_push(arg_s: [*c]tre_stack_t, arg_value: union_tre_stack_item) callconv(.c) reg_errcode_t {
    var s = arg_s;
    _ = &s;
    var value = arg_value;
    _ = &value;
    if (s.*.ptr < s.*.size) {
        s.*.stack[@bitCast(@as(isize, @intCast(s.*.ptr)))] = value;
        s.*.ptr += 1;
    } else {
        if (s.*.size >= s.*.max_size) {
            return 12;
        } else {
            var new_buffer: [*c]union_tre_stack_item = undefined;
            _ = &new_buffer;
            var new_size: c_int = undefined;
            _ = &new_size;
            new_size = s.*.size + s.*.increment;
            if (new_size > s.*.max_size) {
                new_size = s.*.max_size;
            }
            new_buffer = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(s.*.stack)), @sizeOf(@TypeOf(new_buffer.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, new_size))))));
            if (@as(?*anyopaque, @ptrCast(@alignCast(new_buffer))) == @as(?*anyopaque, null)) {
                return 12;
            }
            _ = @as(c_int, 0);
            s.*.size = new_size;
            s.*.stack = new_buffer;
            _ = tre_stack_push(s, value);
        }
    }
    return 0;
}
pub fn tre_stack_push_int(arg_s: [*c]tre_stack_t, arg_value: c_int) callconv(.c) reg_errcode_t {
    var s = arg_s;
    _ = &s;
    var value = arg_value;
    _ = &value;
    var item: union_tre_stack_item = undefined;
    _ = &item;
    item.int_value = value;
    return tre_stack_push(s, item);
}
pub fn tre_stack_push_voidptr(arg_s: [*c]tre_stack_t, arg_value: ?*anyopaque) callconv(.c) reg_errcode_t {
    var s = arg_s;
    _ = &s;
    var value = arg_value;
    _ = &value;
    var item: union_tre_stack_item = undefined;
    _ = &item;
    item.voidptr_value = value;
    return tre_stack_push(s, item);
}
pub fn tre_stack_pop_int(arg_s: [*c]tre_stack_t) callconv(.c) c_int {
    var s = arg_s;
    _ = &s;
    return s.*.stack[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &s.*.ptr;
            ref.* -= 1;
            break :blk ref.*;
        })))
    ].int_value;
}
pub fn tre_stack_pop_voidptr(arg_s: [*c]tre_stack_t) callconv(.c) ?*anyopaque {
    var s = arg_s;
    _ = &s;
    return s.*.stack[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &s.*.ptr;
            ref.* -= 1;
            break :blk ref.*;
        })))
    ].voidptr_value;
}
pub const tre_parse_ctx_t = extern struct {
    mem: tre_mem_t,
    stack: [*c]tre_stack_t,
    n: [*c]tre_ast_node_t,
    s: [*c]const u8,
    start: [*c]const u8,
    submatch_id: c_int,
    position: c_int,
    max_backref: c_int,
    cflags: c_int,
    pub const parse_bracket_terms = __root.parse_bracket_terms;
    pub const parse_bracket = __root.parse_bracket;
    pub const marksub = __root.marksub;
    pub const parse_atom = __root.parse_atom;
    pub const tre_parse = __root.tre_parse;
    pub const terms = __root.parse_bracket_terms;
    pub const bracket = __root.parse_bracket;
    pub const atom = __root.parse_atom;
    pub const parse = __root.tre_parse;
};
const struct_unnamed_2 = extern struct {
    c: u8,
    expansion: [*c]const u8,
};
pub const tre_macros: [13]struct_unnamed_2 = [13]struct_unnamed_2{
    struct_unnamed_2{
        .c = 't',
        .expansion = "\t",
    },
    struct_unnamed_2{
        .c = 'n',
        .expansion = "\n",
    },
    struct_unnamed_2{
        .c = 'r',
        .expansion = "\r",
    },
    struct_unnamed_2{
        .c = 'f',
        .expansion = "\x0c",
    },
    struct_unnamed_2{
        .c = 'a',
        .expansion = "\x07",
    },
    struct_unnamed_2{
        .c = 'e',
        .expansion = "\x1b",
    },
    struct_unnamed_2{
        .c = 'w',
        .expansion = "[[:alnum:]_]",
    },
    struct_unnamed_2{
        .c = 'W',
        .expansion = "[^[:alnum:]_]",
    },
    struct_unnamed_2{
        .c = 's',
        .expansion = "[[:space:]]",
    },
    struct_unnamed_2{
        .c = 'S',
        .expansion = "[^[:space:]]",
    },
    struct_unnamed_2{
        .c = 'd',
        .expansion = "[[:digit:]]",
    },
    struct_unnamed_2{
        .c = 'D',
        .expansion = "[^[:digit:]]",
    },
    struct_unnamed_2{
        .c = 0,
        .expansion = null,
    },
};
pub fn tre_expand_macro(arg_s: [*c]const u8) callconv(.c) [*c]const u8 {
    var s = arg_s;
    _ = &s;
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while ((@as(c_int, tre_macros[@bitCast(@as(isize, @intCast(i)))].c) != 0) and (@as(c_int, tre_macros[@bitCast(@as(isize, @intCast(i)))].c) != @as(c_int, s.*))) : (i += 1) {}
    }
    return tre_macros[@bitCast(@as(isize, @intCast(i)))].expansion;
}
pub fn tre_compare_lit(arg_a: ?*const anyopaque, arg_b: ?*const anyopaque) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var la: [*c]const [*c]const tre_literal_t = @ptrCast(@alignCast(a));
    _ = &la;
    var lb: [*c]const [*c]const tre_literal_t = @ptrCast(@alignCast(b));
    _ = &lb;
    return @truncate(la[@as(c_int, 0)].*.code_min - lb[@as(c_int, 0)].*.code_min);
}
pub const struct_literals = extern struct {
    mem: tre_mem_t,
    a: [*c][*c]tre_literal_t,
    len: c_int,
    cap: c_int,
    pub const tre_new_lit = __root.tre_new_lit;
    pub const add_icase_literals = __root.add_icase_literals;
    pub const lit = __root.tre_new_lit;
};
pub fn tre_new_lit(arg_p: [*c]struct_literals) callconv(.c) [*c]tre_literal_t {
    var p = arg_p;
    _ = &p;
    var a: [*c][*c]tre_literal_t = undefined;
    _ = &a;
    if (p.*.len >= p.*.cap) {
        if (p.*.cap >= (@as(c_int, 1) << @intCast(@as(c_int, 15)))) return null;
        p.*.cap *= 2;
        a = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(p.*.a)), @as(c_ulonglong, @bitCast(@as(c_longlong, p.*.cap))) *% @sizeOf(@TypeOf(p.*.a.*)))));
        if (!(a != null)) return null;
        p.*.a = a;
    }
    a = p.*.a + @as(usize, @bitCast(@as(isize, @intCast(blk: {
        const ref = &p.*.len;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    }))));
    a.* = @ptrCast(@alignCast(__tre_mem_alloc_impl(p.*.mem, 0, null, 1, @sizeOf(@TypeOf(a.*.*)))));
    return a.*;
}
pub fn add_icase_literals(arg_ls: [*c]struct_literals, arg_min: c_int, arg_max: c_int) callconv(.c) c_int {
    var ls = arg_ls;
    _ = &ls;
    var min = arg_min;
    _ = &min;
    var max = arg_max;
    _ = &max;
    var lit: [*c]tre_literal_t = undefined;
    _ = &lit;
    var b: c_int = undefined;
    _ = &b;
    var e: c_int = undefined;
    _ = &e;
    var c: c_int = undefined;
    _ = &c;
    {
        c = min;
        while (c <= max) {
            if (iswctype(@bitCast(@as(c_short, @truncate(c))), 2) != 0) {
                b = blk: {
                    const tmp = @as(c_int, towupper(@bitCast(@as(c_short, @truncate(c)))));
                    e = tmp;
                    break :blk tmp;
                };
                {
                    c += 1;
                    e += 1;
                    while (c <= max) : ({
                        c += 1;
                        e += 1;
                    }) if (@as(c_int, towupper(@bitCast(@as(c_short, @truncate(c))))) != e) break;
                }
            } else if (iswctype(@bitCast(@as(c_short, @truncate(c))), 1) != 0) {
                b = blk: {
                    const tmp = @as(c_int, towlower(@bitCast(@as(c_short, @truncate(c)))));
                    e = tmp;
                    break :blk tmp;
                };
                {
                    c += 1;
                    e += 1;
                    while (c <= max) : ({
                        c += 1;
                        e += 1;
                    }) if (@as(c_int, towlower(@bitCast(@as(c_short, @truncate(c))))) != e) break;
                }
            } else {
                c += 1;
                continue;
            }
            lit = tre_new_lit(ls);
            if (!(lit != null)) return -@as(c_int, 1);
            lit.*.code_min = b;
            lit.*.code_max = e - @as(c_int, 1);
            lit.*.position = -@as(c_int, 1);
        }
    }
    return 0;
}
pub const struct_neg = extern struct {
    negate: c_int,
    len: c_int,
    a: [64]tre_ctype_t,
};
pub fn parse_bracket_terms(arg_ctx: [*c]tre_parse_ctx_t, arg_s: [*c]const u8, arg_ls: [*c]struct_literals, arg_neg_1: [*c]struct_neg) callconv(.c) reg_errcode_t {
    var ctx = arg_ctx;
    _ = &ctx;
    var s = arg_s;
    _ = &s;
    var ls = arg_ls;
    _ = &ls;
    var neg_1 = arg_neg_1;
    _ = &neg_1;
    var start: [*c]const u8 = s;
    _ = &start;
    var class: tre_ctype_t = undefined;
    _ = &class;
    var min: c_int = undefined;
    _ = &min;
    var max: c_int = undefined;
    _ = &max;
    var wc: wchar_t = undefined;
    _ = &wc;
    var len: c_int = undefined;
    _ = &len;
    while (true) {
        class = 0;
        len = mbtowc(&wc, s, @bitCast(@as(c_longlong, -@as(c_int, 1))));
        if (len <= @as(c_int, 0)) return if (s.* != 0) @as(c_int, 2) else @as(c_int, 7);
        if ((@as(c_int, s.*) == @as(c_int, ']')) and (s != start)) {
            ctx.*.s = s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
            return 0;
        }
        if ((((@as(c_int, s.*) == @as(c_int, '-')) and (s != start)) and (@as(c_int, s[@as(c_int, 1)]) != @as(c_int, ']'))) and ((@as(c_int, s[@as(c_int, 1)]) != @as(c_int, '-')) or (@as(c_int, s[@as(c_int, 2)]) == @as(c_int, ']')))) return 11;
        if ((@as(c_int, s.*) == @as(c_int, '[')) and ((@as(c_int, s[@as(c_int, 1)]) == @as(c_int, '.')) or (@as(c_int, s[@as(c_int, 1)]) == @as(c_int, '=')))) return 3;
        if ((@as(c_int, s.*) == @as(c_int, '[')) and (@as(c_int, s[@as(c_int, 1)]) == @as(c_int, ':'))) {
            var tmp: [15]u8 = undefined;
            _ = &tmp;
            s += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))));
            {
                len = 0;
                while ((len < @as(c_int, 14)) and (@as(c_int, s[@bitCast(@as(isize, @intCast(len)))]) != 0)) : (len += 1) {
                    if (@as(c_int, s[@bitCast(@as(isize, @intCast(len)))]) == @as(c_int, ':')) {
                        _ = memcpy(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&tmp))))), @ptrCast(@alignCast(s)), @bitCast(@as(c_longlong, len)));
                        tmp[@bitCast(@as(isize, @intCast(len)))] = 0;
                        class = wctype(@ptrCast(@alignCast(&tmp)));
                        break;
                    }
                }
            }
            if (!(@as(c_int, class) != 0) or (@as(c_int, s[@bitCast(@as(isize, @intCast(len + @as(c_int, 1))))]) != @as(c_int, ']'))) return 4;
            min = 0;
            max = 1114111;
            s += @as(usize, @bitCast(@as(isize, @intCast(len + @as(c_int, 2)))));
        } else {
            min = blk: {
                const tmp = @as(c_int, wc);
                max = tmp;
                break :blk tmp;
            };
            s += @as(usize, @bitCast(@as(isize, @intCast(len))));
            if ((@as(c_int, s.*) == @as(c_int, '-')) and (@as(c_int, s[@as(c_int, 1)]) != @as(c_int, ']'))) {
                s += 1;
                len = mbtowc(&wc, s, @bitCast(@as(c_longlong, -@as(c_int, 1))));
                max = wc;
                if ((len <= @as(c_int, 0)) or (min > max)) return 11;
                s += @as(usize, @bitCast(@as(isize, @intCast(len))));
            }
        }
        if ((@as(c_int, class) != 0) and (neg_1.*.negate != 0)) {
            if (neg_1.*.len >= @as(c_int, 64)) return 12;
            neg_1.*.a[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &neg_1.*.len;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ] = class;
        } else {
            var lit: [*c]tre_literal_t = tre_new_lit(ls);
            _ = &lit;
            if (!(lit != null)) return 12;
            lit.*.code_min = min;
            lit.*.code_max = max;
            lit.*.class = class;
            lit.*.position = -@as(c_int, 1);
            if (((ctx.*.cflags & @as(c_int, 2)) != 0) and !(@as(c_int, class) != 0)) if (add_icase_literals(ls, min, max) != 0) return 12;
        }
    }
    return undefined;
}
pub fn parse_bracket(arg_ctx: [*c]tre_parse_ctx_t, arg_s: [*c]const u8) callconv(.c) reg_errcode_t {
var __zibra_v12444_ctx: @TypeOf(arg_ctx) = undefined;
var __zibra_v12450_s: @TypeOf(arg_s) = undefined;
var __zibra_v12457_i: c_int = undefined;
var __zibra_v12464_max: c_int = undefined;
var __zibra_v12471_min: c_int = undefined;
var __zibra_v12478_negmax: c_int = undefined;
var __zibra_v12485_negmin: c_int = undefined;
var __zibra_v12493_node: [*c]tre_ast_node_t = undefined;
var __zibra_v12501_n: [*c]tre_ast_node_t = undefined;
var __zibra_v12509_nc: [*c]tre_ctype_t = undefined;
var __zibra_v12517_lit: [*c]tre_literal_t = undefined;
var __zibra_v12524_ls: struct_literals = undefined;
var __zibra_v12531_neg_1: struct_neg = undefined;
var __zibra_v12538_err: reg_errcode_t = undefined;
var __zibra_pc: usize = 89;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v12538_err;
},
2 => {
__zibra_v12444_ctx.*.n = __zibra_v12493_node;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v12444_ctx.*.position += 1;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
free(@ptrCast(@alignCast(__zibra_v12524_ls.a)));
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (__zibra_v12457_i < __zibra_v12524_ls.len) 22 else 4; continue :__zibra_machine;
},
6 => {
__zibra_v12457_i += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_v12538_err = 12;
__zibra_pc = 4; continue :__zibra_machine;
},
8 => {
__zibra_pc = if (!(__zibra_v12493_node != null)) 7 else 6; continue :__zibra_machine;
},
9 => {
__zibra_v12493_node = tre_ast_new_union(__zibra_v12444_ctx.*.mem, __zibra_v12493_node, __zibra_v12501_n);
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_v12501_n = tre_ast_new_node(__zibra_v12444_ctx.*.mem, LITERAL, @ptrCast(@alignCast(__zibra_v12517_lit)));
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v12517_lit.*.neg_classes = __zibra_v12509_nc;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_v12517_lit.*.position = __zibra_v12444_ctx.*.position;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_v12485_negmin = __zibra_v12464_max + @as(c_int, 1);
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v12517_lit.*.code_max = __zibra_v12478_negmax;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v12517_lit.*.code_min = __zibra_v12485_negmin;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_v12478_negmax = __zibra_v12471_min - @as(c_int, 1);
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v12485_negmin = if ((__zibra_v12464_max + @as(c_int, 1)) >= __zibra_v12485_negmin) __zibra_v12464_max + @as(c_int, 1) else __zibra_v12485_negmin;
__zibra_pc = 6; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (__zibra_v12471_min <= __zibra_v12485_negmin) 17 else 16; continue :__zibra_machine;
},
19 => {
__zibra_pc = if (__zibra_v12531_neg_1.negate != 0) 18 else 12; continue :__zibra_machine;
},
20 => {
__zibra_v12464_max = @truncate(__zibra_v12517_lit.*.code_max);
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v12471_min = @truncate(__zibra_v12517_lit.*.code_min);
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v12517_lit = __zibra_v12524_ls.a[@bitCast(@as(isize, @intCast(__zibra_v12457_i)))];
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v12457_i = 0;
__zibra_pc = 5; continue :__zibra_machine;
},
24 => {
__zibra_v12478_negmax = blk: {
        const tmp = @as(c_int, 0);
        __zibra_v12485_negmin = tmp;
        break :blk tmp;
    };
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v12509_nc[@bitCast(@as(isize, @intCast(__zibra_v12531_neg_1.len)))] = 0;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
_ = memcpy(@ptrCast(@alignCast(__zibra_v12509_nc)), @ptrCast(@alignCast(@as([*c]tre_ctype_t, @ptrCast(@alignCast(&__zibra_v12531_neg_1.a))))), @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v12531_neg_1.len))) *% @sizeOf(@TypeOf(@as([*c]tre_ctype_t, @ptrCast(@alignCast(&__zibra_v12531_neg_1.a))).*)));
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_pc = 4; continue :__zibra_machine;

},
28 => {
__zibra_v12538_err = 12;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_pc = if (!(__zibra_v12509_nc != null)) 28 else 26; continue :__zibra_machine;
},
30 => {
__zibra_v12509_nc = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v12444_ctx.*.mem, 0, null, 0, @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v12531_neg_1.len + @as(c_int, 1)))) *% @sizeOf(@TypeOf(@as([*c]tre_ctype_t, @ptrCast(@alignCast(&__zibra_v12531_neg_1.a))).*)))));
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_pc = if (__zibra_v12531_neg_1.len != 0) 30 else 24; continue :__zibra_machine;
},
32 => {
__zibra_v12517_lit.*.position = -@as(c_int, 1);
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_v12517_lit.*.code_max = @as(c_int, 1114111) + @as(c_int, 1);
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v12517_lit.*.code_min = @as(c_int, 1114111) + @as(c_int, 1);
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = 4; continue :__zibra_machine;

},
36 => {
__zibra_v12538_err = 12;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc = if (!(__zibra_v12517_lit != null)) 36 else 34; continue :__zibra_machine;
},
38 => {
__zibra_v12517_lit = tre_new_lit(&__zibra_v12524_ls);
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
qsort(@ptrCast(@alignCast(__zibra_v12524_ls.a)), @bitCast(@as(c_longlong, __zibra_v12524_ls.len)), @sizeOf(@TypeOf(__zibra_v12524_ls.a.*)), tre_compare_lit);
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v12517_lit.*.position = -@as(c_int, 1);
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v12517_lit.*.code_max = '\n';
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v12517_lit.*.code_min = '\n';
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_pc = 4; continue :__zibra_machine;

},
44 => {
__zibra_v12538_err = 12;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_pc = if (!(__zibra_v12517_lit != null)) 44 else 42; continue :__zibra_machine;
},
46 => {
__zibra_v12517_lit = tre_new_lit(&__zibra_v12524_ls);
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
__zibra_pc = if ((__zibra_v12444_ctx.*.cflags & @as(c_int, 4)) != 0) 46 else 39; continue :__zibra_machine;
},
48 => {
__zibra_pc = if (__zibra_v12531_neg_1.negate != 0) 47 else 24; continue :__zibra_machine;
},
49 => {
__zibra_pc = 4; continue :__zibra_machine;

},
50 => {
__zibra_pc = if (__zibra_v12538_err != @as(c_int, 0)) 49 else 48; continue :__zibra_machine;
},
51 => {
__zibra_v12538_err = parse_bracket_terms(__zibra_v12444_ctx, __zibra_v12450_s, &__zibra_v12524_ls, &__zibra_v12531_neg_1);
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_v12450_s += 1;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_pc = if (__zibra_v12531_neg_1.negate != 0) 52 else 51; continue :__zibra_machine;
},
54 => {
__zibra_v12531_neg_1.negate = @intFromBool(@as(c_int, __zibra_v12450_s.*) == @as(c_int, '^'));
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_v12531_neg_1.len = 0;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
return 12;
},
57 => {
__zibra_pc = if (!(__zibra_v12524_ls.a != null)) 56 else 55; continue :__zibra_machine;
},
58 => {
__zibra_v12524_ls.a = @ptrCast(@alignCast(malloc(@as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v12524_ls.cap))) *% @sizeOf(@TypeOf(__zibra_v12524_ls.a.*)))));
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v12524_ls.cap = 32;
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v12524_ls.len = 0;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v12524_ls.mem = __zibra_v12444_ctx.*.mem;
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
_ = &__zibra_v12538_err;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v12538_err = undefined;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
_ = &__zibra_v12531_neg_1;
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v12531_neg_1 = undefined;
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
_ = &__zibra_v12524_ls;
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_v12524_ls = undefined;
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
_ = &__zibra_v12517_lit;
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
__zibra_v12517_lit = undefined;
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
_ = &__zibra_v12509_nc;
__zibra_pc = 69; continue :__zibra_machine;
},
71 => {
__zibra_v12509_nc = null;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
_ = &__zibra_v12501_n;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v12501_n = undefined;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
_ = &__zibra_v12493_node;
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v12493_node = null;
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
_ = &__zibra_v12485_negmin;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v12485_negmin = undefined;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = &__zibra_v12478_negmax;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v12478_negmax = undefined;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
_ = &__zibra_v12471_min;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v12471_min = undefined;
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
_ = &__zibra_v12464_max;
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v12464_max = undefined;
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
_ = &__zibra_v12457_i;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_v12457_i = undefined;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
_ = &__zibra_v12450_s;
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
__zibra_v12450_s = arg_s;
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
_ = &__zibra_v12444_ctx;
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
__zibra_v12444_ctx = arg_ctx;
__zibra_pc = 88; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn parse_dup_count(arg_s: [*c]const u8, arg_n: [*c]c_int) callconv(.c) [*c]const u8 {
    var s = arg_s;
    _ = &s;
    var n = arg_n;
    _ = &n;
    n.* = -@as(c_int, 1);
    if (!(isdigit(s.*) != 0)) return s;
    n.* = 0;
    while (true) {
        n.* = (@as(c_int, 10) * n.*) + (@as(c_int, s.*) - @as(c_int, '0'));
        s += 1;
        if (!(isdigit(s.*) != 0) or (n.* > @as(c_int, 255))) break;
    }
    return s;
}
pub fn parse_dup(arg_s: [*c]const u8, arg_ere: c_int, arg_pmin: [*c]c_int, arg_pmax: [*c]c_int) callconv(.c) [*c]const u8 {
    var s = arg_s;
    _ = &s;
    var ere = arg_ere;
    _ = &ere;
    var pmin = arg_pmin;
    _ = &pmin;
    var pmax = arg_pmax;
    _ = &pmax;
    var min: c_int = undefined;
    _ = &min;
    var max: c_int = undefined;
    _ = &max;
    s = parse_dup_count(s, &min);
    if (@as(c_int, s.*) == @as(c_int, ',')) {
        s = parse_dup_count(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), &max);
    } else {
        max = min;
    }
    if (((((((max < min) and (max >= @as(c_int, 0))) or (max > @as(c_int, 255))) or (min > @as(c_int, 255))) or (min < @as(c_int, 0))) or (!(ere != 0) and (@as(c_int, (blk: {
        const ref = &s;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    }).*) != @as(c_int, '\\')))) or (@as(c_int, (blk: {
        const ref = &s;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    }).*) != @as(c_int, '}'))) return null;
    pmin.* = min;
    pmax.* = max;
    return s;
}
pub fn hexval(arg_c: c_uint) callconv(.c) c_int {
    var c = arg_c;
    _ = &c;
    if ((c -% @as(c_uint, '0')) < @as(c_uint, 10)) return @bitCast(@as(c_uint, @truncate(c -% @as(c_uint, '0'))));
    c |= 32;
    if ((c -% @as(c_uint, 'a')) < @as(c_uint, 6)) return @bitCast(@as(c_uint, @truncate((c -% @as(c_uint, 'a')) +% @as(c_uint, 10))));
    return -@as(c_int, 1);
}
pub fn marksub(arg_ctx: [*c]tre_parse_ctx_t, arg_node: [*c]tre_ast_node_t, arg_subid: c_int) callconv(.c) reg_errcode_t {
    var ctx = arg_ctx;
    _ = &ctx;
    var node = arg_node;
    _ = &node;
    var subid = arg_subid;
    _ = &subid;
    if (node.*.submatch_id >= @as(c_int, 0)) {
        var n: [*c]tre_ast_node_t = tre_ast_new_literal(ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
        _ = &n;
        if (!(n != null)) return 12;
        n = tre_ast_new_catenation(ctx.*.mem, n, node);
        if (!(n != null)) return 12;
        n.*.num_submatches = node.*.num_submatches;
        node = n;
    }
    node.*.submatch_id = subid;
    node.*.num_submatches += 1;
    ctx.*.n = node;
    return 0;
}
pub fn parse_atom(arg_ctx: [*c]tre_parse_ctx_t, arg_s: [*c]const u8) callconv(.c) reg_errcode_t {
var __zibra_v13488_ctx: @TypeOf(arg_ctx) = undefined;
var __zibra_v13494_s: @TypeOf(arg_s) = undefined;
var __zibra_v13501_len: c_int = undefined;
var __zibra_v13508_ere: c_int = undefined;
var __zibra_v13522_p: [*c]const u8 = undefined;
var __zibra_v13530_node: [*c]tre_ast_node_t = undefined;
var __zibra_v13537_wc: wchar_t = undefined;
var __zibra_v13734_i: c_int = undefined;
var __zibra_v13741_v: c_int = undefined;
var __zibra_v13748_c: c_int = undefined;
var __zibra_v13951_val: c_int = undefined;
var __zibra_v14069_val: c_int = undefined;
var __zibra_v14152_val: c_int = undefined;
var __zibra_v13589_err: reg_errcode_t = undefined;
var __zibra_v14237_tmp1: [*c]tre_ast_node_t = undefined;
var __zibra_v14245_tmp2: [*c]tre_ast_node_t = undefined;
var __zibra_v14663_tmp1: [*c]tre_ast_node_t = undefined;
var __zibra_v14671_tmp2: [*c]tre_ast_node_t = undefined;
var __zibra_pc: usize = 131;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return 0;
},
2 => {
__zibra_v13488_ctx.*.s = __zibra_v13494_s;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v13488_ctx.*.n = __zibra_v13530_node;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
return 12;
},
5 => {
__zibra_pc = if (!(__zibra_v13530_node != null)) 4 else 3; continue :__zibra_machine;
},
6 => {
return parse_bracket(__zibra_v13488_ctx, __zibra_v13494_s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
},
7 => {
__zibra_v13494_s += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
8 => {
return 5;
},
9 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 2), 64, -@as(c_int, 1));
__zibra_pc = 7; continue :__zibra_machine;
},
10 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 2), 128, -@as(c_int, 1));
__zibra_pc = 7; continue :__zibra_machine;
},
11 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 2), 16, -@as(c_int, 1));
__zibra_pc = 7; continue :__zibra_machine;
},
12 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 2), 32, -@as(c_int, 1));
__zibra_pc = 7; continue :__zibra_machine;
},
13 => {
__zibra_v13494_s -= 1;
__zibra_pc = 7; continue :__zibra_machine;
},
14 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, __zibra_v13741_v, __zibra_v13741_v, blk_2: {
                                const ref = &__zibra_v13488_ctx.*.position;
                                const tmp = ref.*;
                                ref.* += 1;
                                break :blk_2 tmp;
                            });
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v13494_s += 1;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
return 9;
},
17 => {
__zibra_pc = if (@as(c_int, __zibra_v13494_s.*) != @as(c_int, '}')) 16 else 15; continue :__zibra_machine;
},
18 => {
__zibra_pc = if (__zibra_v13501_len == @as(c_int, 8)) 17 else 14; continue :__zibra_machine;
},
19 => {
__zibra_v13494_s += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v13734_i))));
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_pc = if ((__zibra_v13734_i < __zibra_v13501_len) and (__zibra_v13741_v < @as(c_int, 1114112))) 24 else 19; continue :__zibra_machine;
},
21 => {
__zibra_v13734_i += 1;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v13741_v = (@as(c_int, 16) * __zibra_v13741_v) + __zibra_v13748_c;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (__zibra_v13748_c < @as(c_int, 0)) 19 else 22; continue :__zibra_machine;
},
24 => {
__zibra_v13748_c = hexval(__zibra_v13494_s[@bitCast(@as(isize, @intCast(__zibra_v13734_i)))]);
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v13734_i = 0;
__zibra_pc = 20; continue :__zibra_machine;
},
26 => {
__zibra_v13494_s += 1;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
__zibra_v13501_len = 8;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_pc = if (@as(c_int, __zibra_v13494_s.*) == @as(c_int, '{')) 27 else 25; continue :__zibra_machine;
},
29 => {
__zibra_v13501_len = 2;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
_ = &__zibra_v13748_c;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_v13748_c = undefined;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
_ = &__zibra_v13741_v;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_v13741_v = 0;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
_ = &__zibra_v13734_i;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_v13734_i = undefined;
__zibra_pc = 34; continue :__zibra_machine;
},
36 => {
__zibra_v13494_s += 1;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v13488_ctx.*.max_backref = if (__zibra_v13951_val >= __zibra_v13488_ctx.*.max_backref) __zibra_v13951_val else __zibra_v13488_ctx.*.max_backref;
__zibra_pc = 7; continue :__zibra_machine;
},
38 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 4), __zibra_v13951_val, blk_2: {
                                    const ref = &__zibra_v13488_ctx.*.position;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk_2 tmp;
                                });
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
_ = &__zibra_v13951_val;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v13951_val = @as(c_int, __zibra_v13494_s.*) - @as(c_int, '0');
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_pc = 116; continue :__zibra_machine;

},
42 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0) and ((@as(c_uint, __zibra_v13494_s.*) -% @as(c_uint, '1')) < @as(c_uint, 9))) 40 else 41; continue :__zibra_machine;
},
43 => {
__zibra_pc = 5; continue :__zibra_machine;

},
44 => {
__zibra_v13494_s -= 1;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0)) 45 else 42; continue :__zibra_machine;
},
47 => {
return 13;
},
48 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0)) 47 else 46; continue :__zibra_machine;
},
49 => {
__zibra_v13488_ctx.*.max_backref = if (__zibra_v14069_val >= __zibra_v13488_ctx.*.max_backref) __zibra_v14069_val else __zibra_v13488_ctx.*.max_backref;
__zibra_pc = 7; continue :__zibra_machine;
},
50 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 4), __zibra_v14069_val, blk_2: {
                                    const ref = &__zibra_v13488_ctx.*.position;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk_2 tmp;
                                });
__zibra_pc = 49; continue :__zibra_machine;
},
51 => {
_ = &__zibra_v14069_val;
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_v14069_val = @as(c_int, __zibra_v13494_s.*) - @as(c_int, '0');
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_pc = 116; continue :__zibra_machine;

},
54 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0) and ((@as(c_uint, __zibra_v13494_s.*) -% @as(c_uint, '1')) < @as(c_uint, 9))) 52 else 53; continue :__zibra_machine;
},
55 => {
__zibra_pc = 5; continue :__zibra_machine;

},
56 => {
__zibra_v13494_s -= 1;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0)) 57 else 54; continue :__zibra_machine;
},
59 => {
__zibra_v13488_ctx.*.max_backref = if (__zibra_v14152_val >= __zibra_v13488_ctx.*.max_backref) __zibra_v14152_val else __zibra_v13488_ctx.*.max_backref;
__zibra_pc = 7; continue :__zibra_machine;
},
60 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 4), __zibra_v14152_val, blk_2: {
                                    const ref = &__zibra_v13488_ctx.*.position;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk_2 tmp;
                                });
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
_ = &__zibra_v14152_val;
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_v14152_val = @as(c_int, __zibra_v13494_s.*) - @as(c_int, '0');
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_pc = 116; continue :__zibra_machine;

},
64 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0) and ((@as(c_uint, __zibra_v13494_s.*) -% @as(c_uint, '1')) < @as(c_uint, 9))) 62 else 63; continue :__zibra_machine;
},
65 => {
__zibra_pc = switch (@as(c_int, (blk_2: {
                        const ref = &__zibra_v13494_s;
                        ref.* += 1;
                        break :blk_2 ref.*;
                    }).*)) {
@as(c_int, 0) => 8,
@as(c_int, 'b') => 9,
@as(c_int, 'B') => 10,
@as(c_int, '<') => 11,
@as(c_int, '>') => 12,
@as(c_int, 'x') => 36,
@as(c_int, '{'), @as(c_int, '+'), @as(c_int, '?') => 48,
@as(c_int, '|') => 58,
else => 64,
}; continue :__zibra_machine;
},
66 => {
return __zibra_v13589_err;
},
67 => {
__zibra_v13488_ctx.*.s = __zibra_v13494_s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))));
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
_ = &__zibra_v13589_err;
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
__zibra_v13589_err = parse_atom(__zibra_v13488_ctx, __zibra_v13522_p);
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (__zibra_v13522_p != null) 69 else 65; continue :__zibra_machine;
},
71 => {
__zibra_v13522_p = tre_expand_macro(__zibra_v13494_s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v13494_s += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
73 => {
__zibra_v13530_node = tre_ast_new_union(__zibra_v13488_ctx.*.mem, __zibra_v14237_tmp1, __zibra_v14245_tmp2);
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v13530_node = null;
__zibra_pc = 72; continue :__zibra_machine;
},
75 => {
__zibra_pc = if ((__zibra_v14237_tmp1 != null) and (__zibra_v14245_tmp2 != null)) 73 else 74; continue :__zibra_machine;
},
76 => {
__zibra_v14245_tmp2 = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, @as(c_int, '\n') + @as(c_int, 1), 1114111, blk_1: {
                        const ref = &__zibra_v13488_ctx.*.position;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    });
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v14237_tmp1 = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, 0, @as(c_int, '\n') - @as(c_int, 1), blk_1: {
                        const ref = &__zibra_v13488_ctx.*.position;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    });
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
_ = &__zibra_v14245_tmp2;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v14245_tmp2 = undefined;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
_ = &__zibra_v14237_tmp1;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v14237_tmp1 = undefined;
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, 0, 1114111, blk_1: {
                        const ref = &__zibra_v13488_ctx.*.position;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp;
                    });
__zibra_pc = 72; continue :__zibra_machine;
},
83 => {
__zibra_pc = if ((__zibra_v13488_ctx.*.cflags & @as(c_int, 4)) != 0) 81 else 82; continue :__zibra_machine;
},
84 => {
__zibra_v13494_s += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
85 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 2), 1, -@as(c_int, 1));
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_pc = 116; continue :__zibra_machine;

},
87 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0) and (__zibra_v13494_s != __zibra_v13488_ctx.*.start)) 86 else 85; continue :__zibra_machine;
},
88 => {
__zibra_v13494_s += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
89 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 2), 2, -@as(c_int, 1));
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_pc = 116; continue :__zibra_machine;

},
91 => {
__zibra_pc = if ((!(__zibra_v13508_ere != 0) and (@as(c_int, __zibra_v13494_s[@as(c_int, 1)]) != 0)) and ((@as(c_int, __zibra_v13494_s[@as(c_int, 1)]) != @as(c_int, '\\')) or ((@as(c_int, __zibra_v13494_s[@as(c_int, 2)]) != @as(c_int, ')')) and (@as(c_int, __zibra_v13494_s[@as(c_int, 2)]) != @as(c_int, '|'))))) 90 else 89; continue :__zibra_machine;
},
92 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
__zibra_pc = 5; continue :__zibra_machine;
},
93 => {
__zibra_pc = 116; continue :__zibra_machine;

},
94 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0)) 93 else 92; continue :__zibra_machine;
},
95 => {
return 13;
},
96 => {
__zibra_pc = if (__zibra_v13508_ere != 0) 95 else 94; continue :__zibra_machine;
},
97 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
__zibra_pc = 5; continue :__zibra_machine;
},
98 => {
__zibra_pc = 116; continue :__zibra_machine;

},
99 => {
__zibra_pc = if (!(__zibra_v13508_ere != 0)) 98 else 97; continue :__zibra_machine;
},
100 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
__zibra_pc = 5; continue :__zibra_machine;
},
101 => {
__zibra_v13494_s += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v13501_len))));
__zibra_pc = 5; continue :__zibra_machine;
},
102 => {
__zibra_v13488_ctx.*.position += 1;
__zibra_pc = 101; continue :__zibra_machine;
},
103 => {
__zibra_v13530_node = tre_ast_new_union(__zibra_v13488_ctx.*.mem, __zibra_v14663_tmp1, __zibra_v14671_tmp2);
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v13530_node = null;
__zibra_pc = 102; continue :__zibra_machine;
},
105 => {
__zibra_pc = if ((__zibra_v14663_tmp1 != null) and (__zibra_v14671_tmp2 != null)) 103 else 104; continue :__zibra_machine;
},
106 => {
__zibra_v14671_tmp2 = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, towlower(__zibra_v13537_wc), towlower(__zibra_v13537_wc), __zibra_v13488_ctx.*.position);
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v14663_tmp1 = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, towupper(__zibra_v13537_wc), towupper(__zibra_v13537_wc), __zibra_v13488_ctx.*.position);
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
_ = &__zibra_v14671_tmp2;
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
__zibra_v14671_tmp2 = undefined;
__zibra_pc = 108; continue :__zibra_machine;
},
110 => {
_ = &__zibra_v14663_tmp1;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_v14663_tmp1 = undefined;
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
__zibra_v13530_node = tre_ast_new_literal(__zibra_v13488_ctx.*.mem, __zibra_v13537_wc, __zibra_v13537_wc, __zibra_v13488_ctx.*.position);
__zibra_pc = 102; continue :__zibra_machine;
},
113 => {
__zibra_pc = if (((__zibra_v13488_ctx.*.cflags & @as(c_int, 2)) != 0) and ((iswctype(__zibra_v13537_wc, 1) != 0) or (iswctype(__zibra_v13537_wc, 2) != 0))) 111 else 112; continue :__zibra_machine;
},
114 => {
return 2;
},
115 => {
__zibra_pc = if (__zibra_v13501_len < @as(c_int, 0)) 114 else 113; continue :__zibra_machine;
},
116 => {
__zibra_v13501_len = mbtowc(&__zibra_v13537_wc, __zibra_v13494_s, @bitCast(@as(c_longlong, -@as(c_int, 1))));
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_pc = switch (@as(c_int, __zibra_v13494_s.*)) {
@as(c_int, '[') => 6,
@as(c_int, '\\') => 71,
@as(c_int, '.') => 83,
@as(c_int, '^') => 87,
@as(c_int, '$') => 91,
@as(c_int, '*'), @as(c_int, '{'), @as(c_int, '+'), @as(c_int, '?') => 96,
@as(c_int, '|') => 99,
@as(c_int, 0) => 100,
else => 116,
}; continue :__zibra_machine;
},
118 => {
_ = &__zibra_v13537_wc;
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
__zibra_v13537_wc = undefined;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
_ = &__zibra_v13530_node;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
__zibra_v13530_node = undefined;
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
_ = &__zibra_v13522_p;
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
__zibra_v13522_p = undefined;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
_ = &__zibra_v13508_ere;
__zibra_pc = 123; continue :__zibra_machine;
},
125 => {
__zibra_v13508_ere = __zibra_v13488_ctx.*.cflags & @as(c_int, 1);
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
_ = &__zibra_v13501_len;
__zibra_pc = 125; continue :__zibra_machine;
},
127 => {
__zibra_v13501_len = undefined;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
_ = &__zibra_v13494_s;
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_v13494_s = arg_s;
__zibra_pc = 128; continue :__zibra_machine;
},
130 => {
_ = &__zibra_v13488_ctx;
__zibra_pc = 129; continue :__zibra_machine;
},
131 => {
__zibra_v13488_ctx = arg_ctx;
__zibra_pc = 130; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn tre_parse(arg_ctx: [*c]tre_parse_ctx_t) callconv(.c) reg_errcode_t {
var __zibra_v14797_ctx: @TypeOf(arg_ctx) = undefined;
var __zibra_v14805_nbranch: [*c]tre_ast_node_t = undefined;
var __zibra_v14813_nunion: [*c]tre_ast_node_t = undefined;
var __zibra_v14820_ere: c_int = undefined;
var __zibra_v14834_s: [*c]const u8 = undefined;
var __zibra_v14843_subid: c_int = undefined;
var __zibra_v14850_depth: c_int = undefined;
var __zibra_v14857_err: reg_errcode_t = undefined;
var __zibra_v14865_stack: [*c]tre_stack_t = undefined;
var __zibra_v15653_c: c_int = undefined;
var __zibra_v15199_min: c_int = undefined;
var __zibra_v15206_max: c_int = undefined;
var __zibra_pc: usize = 110;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return undefined;
},
2 => {
__zibra_pc = if (true) 88 else 1; continue :__zibra_machine;
},
3 => {
__zibra_v14797_ctx.*.start = __zibra_v14834_s;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v14834_s += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))));
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_v14797_ctx.*.start = __zibra_v14834_s;
__zibra_pc = 2; continue :__zibra_machine;
},
6 => {
__zibra_v14834_s += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = 33; continue :__zibra_machine;

},
8 => {
__zibra_v14813_nunion = @ptrCast(@alignCast(tre_stack_pop_voidptr(__zibra_v14865_stack)));
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_v14805_nbranch = @ptrCast(@alignCast(tre_stack_pop_voidptr(__zibra_v14865_stack)));
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
return 8;
},
11 => {
__zibra_pc = if (!(__zibra_v15653_c != 0) or (__zibra_v14850_depth < @as(c_int, 0))) 10 else 9; continue :__zibra_machine;
},
12 => {
return 0;
},
13 => {
__zibra_v14797_ctx.*.submatch_id = __zibra_v14843_subid;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc = if (!(__zibra_v15653_c != 0) and (__zibra_v14850_depth < @as(c_int, 0))) 13 else 11; continue :__zibra_machine;
},
15 => {
return __zibra_v14857_err;
},
16 => {
__zibra_pc = if (__zibra_v14857_err != @as(c_int, 0)) 15 else 14; continue :__zibra_machine;
},
17 => {
__zibra_v14857_err = marksub(__zibra_v14797_ctx, __zibra_v14813_nunion, tre_stack_pop_int(__zibra_v14865_stack));
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v14850_depth -= 1;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_v14834_s += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))));
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
return 8;
},
21 => {
__zibra_pc = if (!(__zibra_v14850_depth != 0)) 20 else 19; continue :__zibra_machine;
},
22 => {
__zibra_v14834_s += 1;
__zibra_pc = 18; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (__zibra_v15653_c == @as(c_int, ')')) 22 else 18; continue :__zibra_machine;
},
24 => {
__zibra_pc = if (__zibra_v15653_c == @as(c_int, '\\')) 21 else 23; continue :__zibra_machine;
},
25 => {
__zibra_pc = if (__zibra_v15653_c == @as(c_int, '|')) 6 else 24; continue :__zibra_machine;
},
26 => {
__zibra_pc = if ((__zibra_v15653_c == @as(c_int, '\\')) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) == @as(c_int, '|'))) 4 else 25; continue :__zibra_machine;
},
27 => {
__zibra_v14805_nbranch = null;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_v14813_nunion = tre_ast_new_union(__zibra_v14797_ctx.*.mem, __zibra_v14813_nunion, __zibra_v14805_nbranch);
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
_ = &__zibra_v15653_c;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v15653_c = __zibra_v14834_s.*;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_pc = if ((((((__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '|'))) or (((__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, ')'))) and (__zibra_v14850_depth != 0))) or ((!(__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '\\'))) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) == @as(c_int, ')')))) or ((!(__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '\\'))) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) == @as(c_int, '|')))) or !(@as(c_int, __zibra_v14834_s.*) != 0)) 30 else 2; continue :__zibra_machine;
},
32 => {
__zibra_v14805_nbranch = tre_ast_new_catenation(__zibra_v14797_ctx.*.mem, __zibra_v14805_nbranch, __zibra_v14797_ctx.*.n);
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_pc = if (true) 61 else 32; continue :__zibra_machine;
},
34 => {
return 12;
},
35 => {
__zibra_pc = if (!(__zibra_v14797_ctx.*.n != null)) 34 else 33; continue :__zibra_machine;
},
36 => {
__zibra_v14797_ctx.*.n = tre_ast_new_literal(__zibra_v14797_ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v14797_ctx.*.n = tre_ast_new_iter(__zibra_v14797_ctx.*.mem, __zibra_v14797_ctx.*.n, __zibra_v15199_min, __zibra_v15206_max, 0);
__zibra_pc = 35; continue :__zibra_machine;
},
38 => {
__zibra_pc = if (__zibra_v15206_max == @as(c_int, 0)) 36 else 37; continue :__zibra_machine;
},
39 => {
return 10;
},
40 => {
__zibra_pc = if (!(__zibra_v14834_s != null)) 39 else 38; continue :__zibra_machine;
},
41 => {
__zibra_v14834_s = parse_dup(__zibra_v14834_s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), __zibra_v14820_ere, &__zibra_v15199_min, &__zibra_v15206_max);
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v14834_s += 1;
__zibra_pc = 38; continue :__zibra_machine;
},
43 => {
__zibra_v15206_max = 1;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_pc = if (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '?')) 43 else 42; continue :__zibra_machine;
},
45 => {
__zibra_v15199_min = 1;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_pc = if (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '+')) 45 else 44; continue :__zibra_machine;
},
47 => {
__zibra_v15206_max = -@as(c_int, 1);
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v15199_min = 0;
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '{')) 41 else 48; continue :__zibra_machine;
},
50 => {
__zibra_pc = if ((!(__zibra_v14820_ere != 0) and (__zibra_v14834_s == (__zibra_v14797_ctx.*.start + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))))) and (@as(c_int, __zibra_v14834_s[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]) == @as(c_int, '^'))) 32 else 49; continue :__zibra_machine;
},
51 => {
__zibra_v14834_s += 1;
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_pc = if (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '\\')) 51 else 50; continue :__zibra_machine;
},
53 => {
__zibra_pc = if ((((@as(c_int, __zibra_v14834_s.*) == @as(c_int, '\\')) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) != @as(c_int, '+'))) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) != @as(c_int, '?'))) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) != @as(c_int, '{'))) 32 else 52; continue :__zibra_machine;
},
54 => {
__zibra_pc = if ((@as(c_int, __zibra_v14834_s.*) == @as(c_int, '\\')) and (__zibra_v14820_ere != 0)) 32 else 53; continue :__zibra_machine;
},
55 => {
__zibra_pc = if (((@as(c_int, __zibra_v14834_s.*) != @as(c_int, '+')) and (@as(c_int, __zibra_v14834_s.*) != @as(c_int, '?'))) and (@as(c_int, __zibra_v14834_s.*) != @as(c_int, '{'))) 32 else 54; continue :__zibra_machine;
},
56 => {
__zibra_pc = if (!(__zibra_v14820_ere != 0)) 32 else 55; continue :__zibra_machine;
},
57 => {
__zibra_pc = if ((@as(c_int, __zibra_v14834_s.*) != @as(c_int, '\\')) and (@as(c_int, __zibra_v14834_s.*) != @as(c_int, '*'))) 56 else 54; continue :__zibra_machine;
},
58 => {
_ = &__zibra_v15206_max;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v15206_max = undefined;
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
_ = &__zibra_v15199_min;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v15199_min = undefined;
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
return 12;
},
63 => {
__zibra_pc = if (!(__zibra_v14797_ctx.*.n != null)) 62 else 33; continue :__zibra_machine;
},
64 => {
__zibra_v14797_ctx.*.n = tre_ast_new_literal(__zibra_v14797_ctx.*.mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_v14834_s = __zibra_v14797_ctx.*.s;
__zibra_pc = 33; continue :__zibra_machine;
},
66 => {
return __zibra_v14857_err;
},
67 => {
__zibra_pc = if (__zibra_v14857_err != @as(c_int, 0)) 66 else 65; continue :__zibra_machine;
},
68 => {
__zibra_v14857_err = parse_atom(__zibra_v14797_ctx, __zibra_v14834_s);
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
__zibra_pc = if (((!(__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '\\'))) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) == @as(c_int, ')'))) or (((__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, ')'))) and (__zibra_v14850_depth != 0))) 64 else 68; continue :__zibra_machine;
},
70 => {
__zibra_v14797_ctx.*.start = __zibra_v14834_s;
__zibra_pc = 2; continue :__zibra_machine;
},
71 => {
__zibra_v14805_nbranch = blk: {
                const tmp = @as([*c]tre_ast_node_t, null);
                __zibra_v14813_nunion = tmp;
                break :blk tmp;
            };
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v14850_depth += 1;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v14834_s += 1;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_pc = if (!(__zibra_v14820_ere != 0)) 73 else 72; continue :__zibra_machine;
},
75 => {
__zibra_v14834_s += 1;
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_pc = if (true) 79 else 75; continue :__zibra_machine;
},
77 => {
__zibra_pc = if (!false) 75 else 76; continue :__zibra_machine;
},
78 => {
return __zibra_v14857_err;
},
79 => {
__zibra_pc = if ((blk: {
                    const tmp = tre_stack_push_int(__zibra_v14865_stack, blk_1: {
                        const ref = &__zibra_v14843_subid;
                        const tmp_2 = ref.*;
                        ref.* += 1;
                        break :blk_1 tmp_2;
                    });
                    __zibra_v14857_err = tmp;
                    break :blk tmp;
                }) != @as(c_int, 0)) 78 else 77; continue :__zibra_machine;
},
80 => {
__zibra_pc = if (true) 83 else 76; continue :__zibra_machine;
},
81 => {
__zibra_pc = if (!false) 76 else 80; continue :__zibra_machine;
},
82 => {
return __zibra_v14857_err;
},
83 => {
__zibra_pc = if ((blk: {
                    const tmp = tre_stack_push_voidptr(__zibra_v14865_stack, @ptrCast(@alignCast(__zibra_v14805_nbranch)));
                    __zibra_v14857_err = tmp;
                    break :blk tmp;
                }) != @as(c_int, 0)) 82 else 81; continue :__zibra_machine;
},
84 => {
__zibra_pc = if (true) 87 else 80; continue :__zibra_machine;
},
85 => {
__zibra_pc = if (!false) 80 else 84; continue :__zibra_machine;
},
86 => {
return __zibra_v14857_err;
},
87 => {
__zibra_pc = if ((blk: {
                    const tmp = tre_stack_push_voidptr(__zibra_v14865_stack, @ptrCast(@alignCast(__zibra_v14813_nunion)));
                    __zibra_v14857_err = tmp;
                    break :blk tmp;
                }) != @as(c_int, 0)) 86 else 85; continue :__zibra_machine;
},
88 => {
__zibra_pc = if (((!(__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '\\'))) and (@as(c_int, __zibra_v14834_s[@as(c_int, 1)]) == @as(c_int, '('))) or ((__zibra_v14820_ere != 0) and (@as(c_int, __zibra_v14834_s.*) == @as(c_int, '(')))) 84 else 69; continue :__zibra_machine;
},
89 => {
__zibra_pc = if (true) 92 else 2; continue :__zibra_machine;
},
90 => {
__zibra_pc = if (!false) 2 else 89; continue :__zibra_machine;
},
91 => {
return __zibra_v14857_err;
},
92 => {
__zibra_pc = if ((blk: {
            const tmp = tre_stack_push_int(__zibra_v14865_stack, blk_1: {
                const ref = &__zibra_v14843_subid;
                const tmp_2 = ref.*;
                ref.* += 1;
                break :blk_1 tmp_2;
            });
            __zibra_v14857_err = tmp;
            break :blk tmp;
        }) != @as(c_int, 0)) 91 else 90; continue :__zibra_machine;
},
93 => {
_ = &__zibra_v14865_stack;
__zibra_pc = 89; continue :__zibra_machine;
},
94 => {
__zibra_v14865_stack = __zibra_v14797_ctx.*.stack;
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
_ = &__zibra_v14857_err;
__zibra_pc = 94; continue :__zibra_machine;
},
96 => {
__zibra_v14857_err = undefined;
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
_ = &__zibra_v14850_depth;
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_v14850_depth = 0;
__zibra_pc = 97; continue :__zibra_machine;
},
99 => {
_ = &__zibra_v14843_subid;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v14843_subid = 0;
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
_ = &__zibra_v14834_s;
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_v14834_s = __zibra_v14797_ctx.*.start;
__zibra_pc = 101; continue :__zibra_machine;
},
103 => {
_ = &__zibra_v14820_ere;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v14820_ere = __zibra_v14797_ctx.*.cflags & @as(c_int, 1);
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
_ = &__zibra_v14813_nunion;
__zibra_pc = 104; continue :__zibra_machine;
},
106 => {
__zibra_v14813_nunion = null;
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
_ = &__zibra_v14805_nbranch;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_v14805_nbranch = null;
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
_ = &__zibra_v14797_ctx;
__zibra_pc = 108; continue :__zibra_machine;
},
110 => {
__zibra_v14797_ctx = arg_ctx;
__zibra_pc = 109; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub fn tre_add_tag_left(arg_mem: tre_mem_t, arg_node: [*c]tre_ast_node_t, arg_tag_id: c_int) callconv(.c) reg_errcode_t {
    var mem = arg_mem;
    _ = &mem;
    var node = arg_node;
    _ = &node;
    var tag_id = arg_tag_id;
    _ = &tag_id;
    var c: [*c]tre_catenation_t = undefined;
    _ = &c;
    c = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 0, @sizeOf(@TypeOf(c.*)))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(c))) == @as(?*anyopaque, null)) return 12;
    c.*.left = tre_ast_new_literal(mem, -@as(c_int, 3), tag_id, -@as(c_int, 1));
    if (@as(?*anyopaque, @ptrCast(@alignCast(c.*.left))) == @as(?*anyopaque, null)) return 12;
    c.*.right = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 0, @sizeOf(tre_ast_node_t))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(c.*.right))) == @as(?*anyopaque, null)) return 12;
    c.*.right.*.obj = node.*.obj;
    c.*.right.*.type = node.*.type;
    c.*.right.*.nullable = -@as(c_int, 1);
    c.*.right.*.submatch_id = -@as(c_int, 1);
    c.*.right.*.firstpos = null;
    c.*.right.*.lastpos = null;
    c.*.right.*.num_tags = 0;
    c.*.right.*.num_submatches = 0;
    node.*.obj = @ptrCast(@alignCast(c));
    node.*.type = CATENATION;
    return 0;
}
pub fn tre_add_tag_right(arg_mem: tre_mem_t, arg_node: [*c]tre_ast_node_t, arg_tag_id: c_int) callconv(.c) reg_errcode_t {
    var mem = arg_mem;
    _ = &mem;
    var node = arg_node;
    _ = &node;
    var tag_id = arg_tag_id;
    _ = &tag_id;
    var c: [*c]tre_catenation_t = undefined;
    _ = &c;
    c = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 0, @sizeOf(@TypeOf(c.*)))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(c))) == @as(?*anyopaque, null)) return 12;
    c.*.right = tre_ast_new_literal(mem, -@as(c_int, 3), tag_id, -@as(c_int, 1));
    if (@as(?*anyopaque, @ptrCast(@alignCast(c.*.right))) == @as(?*anyopaque, null)) return 12;
    c.*.left = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 0, @sizeOf(tre_ast_node_t))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(c.*.left))) == @as(?*anyopaque, null)) return 12;
    c.*.left.*.obj = node.*.obj;
    c.*.left.*.type = node.*.type;
    c.*.left.*.nullable = -@as(c_int, 1);
    c.*.left.*.submatch_id = -@as(c_int, 1);
    c.*.left.*.firstpos = null;
    c.*.left.*.lastpos = null;
    c.*.left.*.num_tags = 0;
    c.*.left.*.num_submatches = 0;
    node.*.obj = @ptrCast(@alignCast(c));
    node.*.type = CATENATION;
    return 0;
}
pub const ADDTAGS_RECURSE: c_int = 0;
pub const ADDTAGS_AFTER_ITERATION: c_int = 1;
pub const ADDTAGS_AFTER_UNION_LEFT: c_int = 2;
pub const ADDTAGS_AFTER_UNION_RIGHT: c_int = 3;
pub const ADDTAGS_AFTER_CAT_LEFT: c_int = 4;
pub const ADDTAGS_AFTER_CAT_RIGHT: c_int = 5;
pub const ADDTAGS_SET_SUBMATCH_END: c_int = 6;
pub const tre_addtags_symbol_t = c_uint;
pub const tre_tag_states_t = extern struct {
    tag: c_int,
    next_tag: c_int,
};
pub fn tre_purge_regset(arg_regset: [*c]c_int, arg_tnfa_1: [*c]tre_tnfa_t, arg_tag: c_int) callconv(.c) void {
    var regset = arg_regset;
    _ = &regset;
    var tnfa_1 = arg_tnfa_1;
    _ = &tnfa_1;
    var tag = arg_tag;
    _ = &tag;
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (regset[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {
            var id: c_int = @divTrunc(regset[@bitCast(@as(isize, @intCast(i)))], @as(c_int, 2));
            _ = &id;
            var start: c_int = @intFromBool(!(__helpers.signedRemainder(regset[@bitCast(@as(isize, @intCast(i)))], @as(c_int, 2)) != 0));
            _ = &start;
            if (start != 0) {
                tnfa_1.*.submatch_data[@bitCast(@as(isize, @intCast(id)))].so_tag = tag;
            } else {
                tnfa_1.*.submatch_data[@bitCast(@as(isize, @intCast(id)))].eo_tag = tag;
            }
        }
    }
    regset[@as(c_int, 0)] = -@as(c_int, 1);
}
pub fn tre_add_tags(arg_mem: tre_mem_t, arg_stack: [*c]tre_stack_t, arg_tree: [*c]tre_ast_node_t, arg_tnfa_1: [*c]tre_tnfa_t) callconv(.c) reg_errcode_t {
    var mem = arg_mem;
    _ = &mem;
    var stack = arg_stack;
    _ = &stack;
    var tree = arg_tree;
    _ = &tree;
    var tnfa_1 = arg_tnfa_1;
    _ = &tnfa_1;
    var status: reg_errcode_t = 0;
    _ = &status;
    var symbol: tre_addtags_symbol_t = undefined;
    _ = &symbol;
    var node: [*c]tre_ast_node_t = tree;
    _ = &node;
    var bottom: c_int = tre_stack_num_objects(stack);
    _ = &bottom;
    var first_pass: c_int = @intFromBool((@as(?*anyopaque, @ptrCast(@alignCast(mem))) == @as(?*anyopaque, null)) or (@as(?*anyopaque, @ptrCast(@alignCast(tnfa_1))) == @as(?*anyopaque, null)));
    _ = &first_pass;
    var regset: [*c]c_int = undefined;
    _ = &regset;
    var orig_regset: [*c]c_int = undefined;
    _ = &orig_regset;
    var num_tags: c_int = 0;
    _ = &num_tags;
    var num_minimals: c_int = 0;
    _ = &num_minimals;
    var tag: c_int = 0;
    _ = &tag;
    var next_tag: c_int = 1;
    _ = &next_tag;
    var parents: [*c]c_int = undefined;
    _ = &parents;
    var minimal_tag: c_int = -@as(c_int, 1);
    _ = &minimal_tag;
    var saved_states: [*c]tre_tag_states_t = undefined;
    _ = &saved_states;
    var direction: tre_tag_direction_t = TRE_TAG_MINIMIZE;
    _ = &direction;
    if (!(first_pass != 0)) {
        tnfa_1.*.end_tag = 0;
        tnfa_1.*.minimal_tags[@as(c_int, 0)] = -@as(c_int, 1);
    }
    regset = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(regset.*)) *% @as(c_ulonglong, (tnfa_1.*.num_submatches +% @as(c_uint, 1)) *% @as(c_uint, 2)))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(regset))) == @as(?*anyopaque, null)) return 12;
    regset[@as(c_int, 0)] = -@as(c_int, 1);
    orig_regset = regset;
    parents = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(parents.*)) *% @as(c_ulonglong, tnfa_1.*.num_submatches +% @as(c_uint, 1)))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(parents))) == @as(?*anyopaque, null)) {
        free(@ptrCast(@alignCast(regset)));
        return 12;
    }
    parents[@as(c_int, 0)] = -@as(c_int, 1);
    saved_states = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(saved_states.*)) *% @as(c_ulonglong, tnfa_1.*.num_submatches +% @as(c_uint, 1)))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(saved_states))) == @as(?*anyopaque, null)) {
        free(@ptrCast(@alignCast(regset)));
        free(@ptrCast(@alignCast(parents)));
        return 12;
    } else {
        var i: c_uint = undefined;
        _ = &i;
        {
            i = 0;
            while (i <= tnfa_1.*.num_submatches) : (i +%= 1) {
                saved_states[i].tag = -@as(c_int, 1);
            }
        }
    }
    while (true) {
        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
        if (!false) break;
    }
    while (true) {
        status = tre_stack_push_int(stack, ADDTAGS_RECURSE);
        if (!false) break;
    }
    while (tre_stack_num_objects(stack) > bottom) {
        if (status != @as(c_int, 0)) break;
        symbol = @bitCast(tre_stack_pop_int(stack));
        blk: {
            switch (symbol) {
                @as(tre_addtags_symbol_t, ADDTAGS_SET_SUBMATCH_END) => {
                    {
                        var id: c_int = tre_stack_pop_int(stack);
                        _ = &id;
                        var i: c_int = undefined;
                        _ = &i;
                        {
                            i = 0;
                            while (regset[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                        }
                        regset[@bitCast(@as(isize, @intCast(i)))] = (id * @as(c_int, 2)) + @as(c_int, 1);
                        regset[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = -@as(c_int, 1);
                        {
                            i = 0;
                            while (parents[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                        }
                        parents[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))] = -@as(c_int, 1);
                        break :blk;
                    }
                },
                @as(tre_addtags_symbol_t, ADDTAGS_RECURSE) => {
                    node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                    if (node.*.submatch_id >= @as(c_int, 0)) {
                        var id: c_int = node.*.submatch_id;
                        _ = &id;
                        var i: c_int = undefined;
                        _ = &i;
                        {
                            i = 0;
                            while (regset[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                        }
                        regset[@bitCast(@as(isize, @intCast(i)))] = id * @as(c_int, 2);
                        regset[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = -@as(c_int, 1);
                        if (!(first_pass != 0)) {
                            {
                                i = 0;
                                while (parents[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                            }
                            tnfa_1.*.submatch_data[@bitCast(@as(isize, @intCast(id)))].parents = null;
                            if (i > @as(c_int, 0)) {
                                var p: [*c]c_int = undefined;
                                p = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(p.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, i + @as(c_int, 1)))))));
                                _ = &p;
                                if (@as(?*anyopaque, @ptrCast(@alignCast(p))) == @as(?*anyopaque, null)) {
                                    status = 12;
                                    break :blk;
                                }
                                _ = @as(c_int, 0);
                                tnfa_1.*.submatch_data[@bitCast(@as(isize, @intCast(id)))].parents = p;
                                {
                                    i = 0;
                                    while (parents[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {
                                        p[@bitCast(@as(isize, @intCast(i)))] = parents[@bitCast(@as(isize, @intCast(i)))];
                                    }
                                }
                                p[@bitCast(@as(isize, @intCast(i)))] = -@as(c_int, 1);
                            }
                        }
                        {
                            status = tre_stack_push_int(stack, node.*.submatch_id);
                            if (status != @as(c_int, 0)) break :blk;
                        }
                        {
                            status = tre_stack_push_int(stack, ADDTAGS_SET_SUBMATCH_END);
                            if (status != @as(c_int, 0)) break :blk;
                        }
                    }
                    blk_1: {
                        switch (node.*.type) {
                            @as(tre_ast_type_t, LITERAL) => {
                                {
                                    var lit: [*c]tre_literal_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &lit;
                                    if (!(lit.*.code_min < @as(c_long, 0)) or (lit.*.code_min == @as(c_long, -@as(c_int, 4)))) {
                                        var i: c_int = undefined;
                                        _ = &i;
                                        if (regset[@as(c_int, 0)] >= @as(c_int, 0)) {
                                            if (!(first_pass != 0)) {
                                                status = tre_add_tag_left(mem, node, tag);
                                                tnfa_1.*.tag_directions[@bitCast(@as(isize, @intCast(tag)))] = direction;
                                                if (minimal_tag >= @as(c_int, 0)) {
                                                    {
                                                        i = 0;
                                                        while (tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                                                    }
                                                    tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] = tag;
                                                    tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = minimal_tag;
                                                    tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))] = -@as(c_int, 1);
                                                    minimal_tag = -@as(c_int, 1);
                                                    num_minimals += 1;
                                                }
                                                tre_purge_regset(regset, tnfa_1, tag);
                                            } else {
                                                node.*.num_tags = 1;
                                            }
                                            regset[@as(c_int, 0)] = -@as(c_int, 1);
                                            tag = next_tag;
                                            num_tags += 1;
                                            next_tag += 1;
                                        }
                                    } else {
                                        _ = @as(c_int, 0);
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, CATENATION) => {
                                {
                                    var cat: [*c]tre_catenation_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &cat;
                                    var left: [*c]tre_ast_node_t = cat.*.left;
                                    _ = &left;
                                    var right: [*c]tre_ast_node_t = cat.*.right;
                                    _ = &right;
                                    var reserved_tag: c_int = -@as(c_int, 1);
                                    _ = &reserved_tag;
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_AFTER_CAT_RIGHT);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, next_tag + left.*.num_tags);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    if ((left.*.num_tags > @as(c_int, 0)) and (right.*.num_tags > @as(c_int, 0))) {
                                        reserved_tag = next_tag;
                                        next_tag += 1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, reserved_tag);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_AFTER_CAT_LEFT);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(left)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                }
                                break :blk_1;
                            },
                            @as(tre_ast_type_t, ITERATION) => {
                                {
                                    var iter: [*c]tre_iteration_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &iter;
                                    if (first_pass != 0) {
                                        {
                                            status = tre_stack_push_int(stack, @intFromBool((@as(c_uint, @bitCast(@as(c_int, @intFromBool(regset[@as(c_int, 0)] >= @as(c_int, 0))))) != 0) or (iter.*.minimal != 0)));
                                            if (status != @as(c_int, 0)) break :blk_1;
                                        }
                                    } else {
                                        {
                                            status = tre_stack_push_int(stack, tag);
                                            if (status != @as(c_int, 0)) break :blk_1;
                                        }
                                        {
                                            status = tre_stack_push_int(stack, @bitCast(@as(c_uint, @truncate(iter.*.minimal))));
                                            if (status != @as(c_int, 0)) break :blk_1;
                                        }
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_AFTER_ITERATION);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(iter.*.arg)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    if ((@as(c_uint, @bitCast(@as(c_int, @intFromBool(regset[@as(c_int, 0)] >= @as(c_int, 0))))) != 0) or (iter.*.minimal != 0)) {
                                        if (!(first_pass != 0)) {
                                            var i: c_int = undefined;
                                            _ = &i;
                                            status = tre_add_tag_left(mem, node, tag);
                                            if (iter.*.minimal != 0) {
                                                tnfa_1.*.tag_directions[@bitCast(@as(isize, @intCast(tag)))] = TRE_TAG_MAXIMIZE;
                                            } else {
                                                tnfa_1.*.tag_directions[@bitCast(@as(isize, @intCast(tag)))] = direction;
                                            }
                                            if (minimal_tag >= @as(c_int, 0)) {
                                                {
                                                    i = 0;
                                                    while (tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                                                }
                                                tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] = tag;
                                                tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = minimal_tag;
                                                tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))] = -@as(c_int, 1);
                                                minimal_tag = -@as(c_int, 1);
                                                num_minimals += 1;
                                            }
                                            tre_purge_regset(regset, tnfa_1, tag);
                                        }
                                        regset[@as(c_int, 0)] = -@as(c_int, 1);
                                        tag = next_tag;
                                        num_tags += 1;
                                        next_tag += 1;
                                    }
                                    direction = TRE_TAG_MINIMIZE;
                                }
                                break :blk_1;
                            },
                            @as(tre_ast_type_t, UNION) => {
                                {
                                    var uni: [*c]tre_union_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &uni;
                                    var left: [*c]tre_ast_node_t = uni.*.left;
                                    _ = &left;
                                    var right: [*c]tre_ast_node_t = uni.*.right;
                                    _ = &right;
                                    var left_tag: c_int = undefined;
                                    _ = &left_tag;
                                    var right_tag: c_int = undefined;
                                    _ = &right_tag;
                                    if (regset[@as(c_int, 0)] >= @as(c_int, 0)) {
                                        left_tag = next_tag;
                                        right_tag = next_tag + @as(c_int, 1);
                                    } else {
                                        left_tag = tag;
                                        right_tag = next_tag;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, right_tag);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, left_tag);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(regset)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, @intFromBool(regset[@as(c_int, 0)] >= @as(c_int, 0)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(left)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_AFTER_UNION_RIGHT);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_AFTER_UNION_LEFT);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(left)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, ADDTAGS_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    if (regset[@as(c_int, 0)] >= @as(c_int, 0)) {
                                        if (!(first_pass != 0)) {
                                            var i: c_int = undefined;
                                            _ = &i;
                                            status = tre_add_tag_left(mem, node, tag);
                                            tnfa_1.*.tag_directions[@bitCast(@as(isize, @intCast(tag)))] = direction;
                                            if (minimal_tag >= @as(c_int, 0)) {
                                                {
                                                    i = 0;
                                                    while (tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                                                }
                                                tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] = tag;
                                                tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = minimal_tag;
                                                tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))] = -@as(c_int, 1);
                                                minimal_tag = -@as(c_int, 1);
                                                num_minimals += 1;
                                            }
                                            tre_purge_regset(regset, tnfa_1, tag);
                                        }
                                        regset[@as(c_int, 0)] = -@as(c_int, 1);
                                        tag = next_tag;
                                        num_tags += 1;
                                        next_tag += 1;
                                    }
                                    if (node.*.num_submatches > @as(c_int, 0)) {
                                        next_tag += 1;
                                        tag = next_tag;
                                        next_tag += 1;
                                    }
                                    break :blk_1;
                                }
                            },
                            else => {},
                        }
                    }
                    if (node.*.submatch_id >= @as(c_int, 0)) {
                        var i: c_int = undefined;
                        _ = &i;
                        {
                            i = 0;
                            while (parents[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                        }
                        parents[@bitCast(@as(isize, @intCast(i)))] = node.*.submatch_id;
                        parents[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = -@as(c_int, 1);
                    }
                    break :blk;
                },
                @as(tre_addtags_symbol_t, ADDTAGS_AFTER_ITERATION) => {
                    {
                        var minimal: c_int = 0;
                        _ = &minimal;
                        var enter_tag: c_int = undefined;
                        _ = &enter_tag;
                        node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                        if (first_pass != 0) {
                            node.*.num_tags = @as([*c]tre_iteration_t, @ptrCast(@alignCast(node.*.obj))).*.arg.*.num_tags + tre_stack_pop_int(stack);
                            minimal_tag = -@as(c_int, 1);
                        } else {
                            minimal = tre_stack_pop_int(stack);
                            enter_tag = tre_stack_pop_int(stack);
                            if (minimal != 0) {
                                minimal_tag = enter_tag;
                            }
                        }
                        if (!(first_pass != 0)) {
                            if (minimal != 0) {
                                direction = TRE_TAG_MINIMIZE;
                            } else {
                                direction = TRE_TAG_MAXIMIZE;
                            }
                        }
                        break :blk;
                    }
                },
                @as(tre_addtags_symbol_t, ADDTAGS_AFTER_CAT_LEFT) => {
                    {
                        var new_tag: c_int = tre_stack_pop_int(stack);
                        _ = &new_tag;
                        next_tag = tre_stack_pop_int(stack);
                        if (new_tag >= @as(c_int, 0)) {
                            tag = new_tag;
                        }
                        break :blk;
                    }
                },
                @as(tre_addtags_symbol_t, ADDTAGS_AFTER_CAT_RIGHT) => {
                    node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                    if (first_pass != 0) {
                        node.*.num_tags = @as([*c]tre_catenation_t, @ptrCast(@alignCast(node.*.obj))).*.left.*.num_tags + @as([*c]tre_catenation_t, @ptrCast(@alignCast(node.*.obj))).*.right.*.num_tags;
                    }
                    break :blk;
                },
                @as(tre_addtags_symbol_t, ADDTAGS_AFTER_UNION_LEFT) => {
                    while (regset.* >= @as(c_int, 0)) {
                        regset += 1;
                    }
                    break :blk;
                },
                @as(tre_addtags_symbol_t, ADDTAGS_AFTER_UNION_RIGHT) => {
                    {
                        var added_tags: c_int = undefined;
                        _ = &added_tags;
                        var tag_left: c_int = undefined;
                        _ = &tag_left;
                        var tag_right: c_int = undefined;
                        _ = &tag_right;
                        var left: [*c]tre_ast_node_t = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                        _ = &left;
                        var right: [*c]tre_ast_node_t = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                        _ = &right;
                        node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                        added_tags = tre_stack_pop_int(stack);
                        if (first_pass != 0) {
                            node.*.num_tags = ((@as([*c]tre_union_t, @ptrCast(@alignCast(node.*.obj))).*.left.*.num_tags + @as([*c]tre_union_t, @ptrCast(@alignCast(node.*.obj))).*.right.*.num_tags) + added_tags) + (if (node.*.num_submatches > @as(c_int, 0)) @as(c_int, 2) else @as(c_int, 0));
                        }
                        regset = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                        tag_left = tre_stack_pop_int(stack);
                        tag_right = tre_stack_pop_int(stack);
                        if (node.*.num_submatches > @as(c_int, 0)) {
                            if (!(first_pass != 0)) {
                                status = tre_add_tag_right(mem, left, tag_left);
                                tnfa_1.*.tag_directions[@bitCast(@as(isize, @intCast(tag_left)))] = TRE_TAG_MAXIMIZE;
                                if (status == @as(c_int, 0)) {
                                    status = tre_add_tag_right(mem, right, tag_right);
                                }
                                tnfa_1.*.tag_directions[@bitCast(@as(isize, @intCast(tag_right)))] = TRE_TAG_MAXIMIZE;
                            }
                            num_tags += 2;
                        }
                        direction = TRE_TAG_MAXIMIZE;
                        break :blk;
                    }
                },
                else => {
                    _ = @as(c_int, 0);
                    break :blk;
                },
            }
        }
    }
    if (!(first_pass != 0)) {
        tre_purge_regset(regset, tnfa_1, tag);
    }
    if (!(first_pass != 0) and (minimal_tag >= @as(c_int, 0))) {
        var i: c_int = undefined;
        _ = &i;
        {
            i = 0;
            while (tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
        }
        tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i)))] = tag;
        tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = minimal_tag;
        tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))] = -@as(c_int, 1);
        minimal_tag = -@as(c_int, 1);
        num_minimals += 1;
    }
    _ = @as(c_int, 0);
    tnfa_1.*.end_tag = num_tags;
    tnfa_1.*.num_tags = num_tags;
    tnfa_1.*.num_minimals = num_minimals;
    free(@ptrCast(@alignCast(orig_regset)));
    free(@ptrCast(@alignCast(parents)));
    free(@ptrCast(@alignCast(saved_states)));
    return status;
}
pub const COPY_RECURSE: c_int = 0;
pub const COPY_SET_RESULT_PTR: c_int = 1;
pub const tre_copyast_symbol_t = c_uint;
pub fn tre_copy_ast(arg_mem: tre_mem_t, arg_stack: [*c]tre_stack_t, arg_ast: [*c]tre_ast_node_t, arg_flags: c_int, arg_pos_add: [*c]c_int, arg_tag_directions: [*c]tre_tag_direction_t, arg_copy: [*c][*c]tre_ast_node_t, arg_max_pos: [*c]c_int) callconv(.c) reg_errcode_t {
    var mem = arg_mem;
    _ = &mem;
    var stack = arg_stack;
    _ = &stack;
    var ast = arg_ast;
    _ = &ast;
    var flags = arg_flags;
    _ = &flags;
    var pos_add = arg_pos_add;
    _ = &pos_add;
    var tag_directions = arg_tag_directions;
    _ = &tag_directions;
    var copy = arg_copy;
    _ = &copy;
    var max_pos = arg_max_pos;
    _ = &max_pos;
    var status: reg_errcode_t = 0;
    _ = &status;
    var bottom: c_int = tre_stack_num_objects(stack);
    _ = &bottom;
    var num_copied: c_int = 0;
    _ = &num_copied;
    var first_tag: c_int = 1;
    _ = &first_tag;
    var result: [*c][*c]tre_ast_node_t = copy;
    _ = &result;
    var symbol: tre_copyast_symbol_t = undefined;
    _ = &symbol;
    while (true) {
        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(ast)));
        if (!false) break;
    }
    while (true) {
        status = tre_stack_push_int(stack, COPY_RECURSE);
        if (!false) break;
    }
    while ((status == @as(c_int, 0)) and (tre_stack_num_objects(stack) > bottom)) {
        var node: [*c]tre_ast_node_t = undefined;
        _ = &node;
        if (status != @as(c_int, 0)) break;
        symbol = @bitCast(tre_stack_pop_int(stack));
        blk: {
            switch (symbol) {
                @as(tre_copyast_symbol_t, COPY_SET_RESULT_PTR) => {
                    result = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                    break :blk;
                },
                @as(tre_copyast_symbol_t, COPY_RECURSE) => {
                    node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
                    blk_1: {
                        switch (node.*.type) {
                            @as(tre_ast_type_t, LITERAL) => {
                                {
                                    var lit: [*c]tre_literal_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &lit;
                                    var pos: c_int = lit.*.position;
                                    _ = &pos;
                                    var min: c_int = @truncate(lit.*.code_min);
                                    _ = &min;
                                    var max: c_int = @truncate(lit.*.code_max);
                                    _ = &max;
                                    if (!(lit.*.code_min < @as(c_long, 0)) or (lit.*.code_min == @as(c_long, -@as(c_int, 4)))) {
                                        pos += pos_add.*;
                                        num_copied += 1;
                                    } else if ((lit.*.code_min == @as(c_long, -@as(c_int, 3))) and ((flags & @as(c_int, 1)) != 0)) {
                                        min = -@as(c_int, 1);
                                        max = blk_2: {
                                            const tmp = -@as(c_int, 1);
                                            pos = tmp;
                                            break :blk_2 tmp;
                                        };
                                    } else if (((lit.*.code_min == @as(c_long, -@as(c_int, 3))) and ((flags & @as(c_int, 2)) != 0)) and (first_tag != 0)) {
                                        tag_directions[@bitCast(@as(isize, @intCast(max)))] = TRE_TAG_MAXIMIZE;
                                        first_tag = 0;
                                    }
                                    result.* = tre_ast_new_literal(mem, min, max, pos);
                                    if (@as(?*anyopaque, @ptrCast(@alignCast(result.*))) == @as(?*anyopaque, null)) {
                                        status = 12;
                                    } else {
                                        var p: [*c]tre_literal_t = @ptrCast(@alignCast(result.*.*.obj));
                                        _ = &p;
                                        p.*.class = lit.*.class;
                                        p.*.neg_classes = lit.*.neg_classes;
                                    }
                                    if (pos > max_pos.*) {
                                        max_pos.* = pos;
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, UNION) => {
                                {
                                    var uni: [*c]tre_union_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &uni;
                                    var tmp: [*c]tre_union_t = undefined;
                                    _ = &tmp;
                                    result.* = tre_ast_new_union(mem, uni.*.left, uni.*.right);
                                    if (@as(?*anyopaque, @ptrCast(@alignCast(result.*))) == @as(?*anyopaque, null)) {
                                        status = 12;
                                        break :blk_1;
                                    }
                                    tmp = @ptrCast(@alignCast(result.*.*.obj));
                                    result = &tmp.*.left;
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(uni.*.right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, COPY_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(&tmp.*.right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, COPY_SET_RESULT_PTR);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(uni.*.left)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, COPY_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, CATENATION) => {
                                {
                                    var cat: [*c]tre_catenation_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &cat;
                                    var tmp: [*c]tre_catenation_t = undefined;
                                    _ = &tmp;
                                    result.* = tre_ast_new_catenation(mem, cat.*.left, cat.*.right);
                                    if (@as(?*anyopaque, @ptrCast(@alignCast(result.*))) == @as(?*anyopaque, null)) {
                                        status = 12;
                                        break :blk_1;
                                    }
                                    tmp = @ptrCast(@alignCast(result.*.*.obj));
                                    tmp.*.left = null;
                                    tmp.*.right = null;
                                    result = &tmp.*.left;
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(cat.*.right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, COPY_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(&tmp.*.right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, COPY_SET_RESULT_PTR);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(cat.*.left)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, COPY_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, ITERATION) => {
                                {
                                    var iter: [*c]tre_iteration_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &iter;
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(iter.*.arg)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, COPY_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    result.* = tre_ast_new_iter(mem, iter.*.arg, iter.*.min, iter.*.max, @bitCast(@as(c_uint, @truncate(iter.*.minimal))));
                                    if (@as(?*anyopaque, @ptrCast(@alignCast(result.*))) == @as(?*anyopaque, null)) {
                                        status = 12;
                                        break :blk_1;
                                    }
                                    iter = @ptrCast(@alignCast(result.*.*.obj));
                                    result = &iter.*.arg;
                                    break :blk_1;
                                }
                            },
                            else => {
                                _ = @as(c_int, 0);
                                break :blk_1;
                            },
                        }
                    }
                    break :blk;
                },
                else => {},
            }
        }
    }
    pos_add.* += num_copied;
    return status;
}
pub const EXPAND_RECURSE: c_int = 0;
pub const EXPAND_AFTER_ITER: c_int = 1;
pub const tre_expand_ast_symbol_t = c_uint;
pub fn tre_expand_ast(arg_mem: tre_mem_t, arg_stack: [*c]tre_stack_t, arg_ast: [*c]tre_ast_node_t, arg_position: [*c]c_int, arg_tag_directions: [*c]tre_tag_direction_t) callconv(.c) reg_errcode_t {
    var mem = arg_mem;
    _ = &mem;
    var stack = arg_stack;
    _ = &stack;
    var ast = arg_ast;
    _ = &ast;
    var position = arg_position;
    _ = &position;
    var tag_directions = arg_tag_directions;
    _ = &tag_directions;
    var status: reg_errcode_t = 0;
    _ = &status;
    var bottom: c_int = tre_stack_num_objects(stack);
    _ = &bottom;
    var pos_add: c_int = 0;
    _ = &pos_add;
    var pos_add_total: c_int = 0;
    _ = &pos_add_total;
    var max_pos: c_int = 0;
    _ = &max_pos;
    var iter_depth: c_int = 0;
    _ = &iter_depth;
    {
        var _status: reg_errcode_t = undefined;
        _ = &_status;
        _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(ast)));
        if (_status != @as(c_int, 0)) return _status;
    }
    {
        var _status: reg_errcode_t = undefined;
        _ = &_status;
        _status = tre_stack_push_int(stack, EXPAND_RECURSE);
        if (_status != @as(c_int, 0)) return _status;
    }
    while ((status == @as(c_int, 0)) and (tre_stack_num_objects(stack) > bottom)) {
        var node: [*c]tre_ast_node_t = undefined;
        _ = &node;
        var symbol: tre_expand_ast_symbol_t = undefined;
        _ = &symbol;
        if (status != @as(c_int, 0)) break;
        symbol = @bitCast(tre_stack_pop_int(stack));
        node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
        blk: {
            switch (symbol) {
                @as(tre_expand_ast_symbol_t, EXPAND_RECURSE) => {
                    blk_1: {
                        switch (node.*.type) {
                            @as(tre_ast_type_t, LITERAL) => {
                                {
                                    var lit: [*c]tre_literal_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &lit;
                                    if (!(lit.*.code_min < @as(c_long, 0)) or (lit.*.code_min == @as(c_long, -@as(c_int, 4)))) {
                                        lit.*.position += pos_add;
                                        if (lit.*.position > max_pos) {
                                            max_pos = lit.*.position;
                                        }
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, UNION) => {
                                {
                                    var uni: [*c]tre_union_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &uni;
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(uni.*.right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, EXPAND_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(uni.*.left)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, EXPAND_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, CATENATION) => {
                                {
                                    var cat: [*c]tre_catenation_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &cat;
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(cat.*.right)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, EXPAND_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(cat.*.left)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, EXPAND_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, ITERATION) => {
                                {
                                    var iter: [*c]tre_iteration_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &iter;
                                    {
                                        status = tre_stack_push_int(stack, pos_add);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, EXPAND_AFTER_ITER);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(iter.*.arg)));
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    {
                                        status = tre_stack_push_int(stack, EXPAND_RECURSE);
                                        if (status != @as(c_int, 0)) break :blk_1;
                                    }
                                    if ((iter.*.min > @as(c_int, 1)) or (iter.*.max > @as(c_int, 1))) {
                                        pos_add = 0;
                                    }
                                    iter_depth += 1;
                                    break :blk_1;
                                }
                            },
                            else => {
                                _ = @as(c_int, 0);
                                break :blk_1;
                            },
                        }
                    }
                    break :blk;
                },
                @as(tre_expand_ast_symbol_t, EXPAND_AFTER_ITER) => {
                    {
                        var iter: [*c]tre_iteration_t = @ptrCast(@alignCast(node.*.obj));
                        _ = &iter;
                        var pos_add_last: c_int = undefined;
                        _ = &pos_add_last;
                        pos_add = tre_stack_pop_int(stack);
                        pos_add_last = pos_add;
                        if ((iter.*.min > @as(c_int, 1)) or (iter.*.max > @as(c_int, 1))) {
                            var seq1: [*c]tre_ast_node_t = null;
                            _ = &seq1;
                            var seq2: [*c]tre_ast_node_t = null;
                            _ = &seq2;
                            var j: c_int = undefined;
                            _ = &j;
                            var pos_add_save: c_int = pos_add;
                            _ = &pos_add_save;
                            {
                                j = 0;
                                while (j < iter.*.min) : (j += 1) {
                                    var copy: [*c]tre_ast_node_t = undefined;
                                    _ = &copy;
                                    var flags: c_int = if ((j + @as(c_int, 1)) < iter.*.min) @as(c_int, 1) else @as(c_int, 2);
                                    _ = &flags;
                                    pos_add_save = pos_add;
                                    status = tre_copy_ast(mem, stack, iter.*.arg, flags, &pos_add, tag_directions, &copy, &max_pos);
                                    if (status != @as(c_int, 0)) return status;
                                    if (@as(?*anyopaque, @ptrCast(@alignCast(seq1))) != @as(?*anyopaque, null)) {
                                        seq1 = tre_ast_new_catenation(mem, seq1, copy);
                                    } else {
                                        seq1 = copy;
                                    }
                                    if (@as(?*anyopaque, @ptrCast(@alignCast(seq1))) == @as(?*anyopaque, null)) return 12;
                                }
                            }
                            if (iter.*.max == -@as(c_int, 1)) {
                                pos_add_save = pos_add;
                                status = tre_copy_ast(mem, stack, iter.*.arg, 0, &pos_add, null, &seq2, &max_pos);
                                if (status != @as(c_int, 0)) return status;
                                seq2 = tre_ast_new_iter(mem, seq2, 0, -@as(c_int, 1), 0);
                                if (@as(?*anyopaque, @ptrCast(@alignCast(seq2))) == @as(?*anyopaque, null)) return 12;
                            } else {
                                {
                                    j = iter.*.min;
                                    while (j < iter.*.max) : (j += 1) {
                                        var tmp: [*c]tre_ast_node_t = undefined;
                                        _ = &tmp;
                                        var copy: [*c]tre_ast_node_t = undefined;
                                        _ = &copy;
                                        pos_add_save = pos_add;
                                        status = tre_copy_ast(mem, stack, iter.*.arg, 0, &pos_add, null, &copy, &max_pos);
                                        if (status != @as(c_int, 0)) return status;
                                        if (@as(?*anyopaque, @ptrCast(@alignCast(seq2))) != @as(?*anyopaque, null)) {
                                            seq2 = tre_ast_new_catenation(mem, copy, seq2);
                                        } else {
                                            seq2 = copy;
                                        }
                                        if (@as(?*anyopaque, @ptrCast(@alignCast(seq2))) == @as(?*anyopaque, null)) return 12;
                                        tmp = tre_ast_new_literal(mem, -@as(c_int, 1), -@as(c_int, 1), -@as(c_int, 1));
                                        if (@as(?*anyopaque, @ptrCast(@alignCast(tmp))) == @as(?*anyopaque, null)) return 12;
                                        seq2 = tre_ast_new_union(mem, tmp, seq2);
                                        if (@as(?*anyopaque, @ptrCast(@alignCast(seq2))) == @as(?*anyopaque, null)) return 12;
                                    }
                                }
                            }
                            pos_add = pos_add_save;
                            if (@as(?*anyopaque, @ptrCast(@alignCast(seq1))) == @as(?*anyopaque, null)) {
                                seq1 = seq2;
                            } else if (@as(?*anyopaque, @ptrCast(@alignCast(seq2))) != @as(?*anyopaque, null)) {
                                seq1 = tre_ast_new_catenation(mem, seq1, seq2);
                            }
                            if (@as(?*anyopaque, @ptrCast(@alignCast(seq1))) == @as(?*anyopaque, null)) return 12;
                            node.*.obj = seq1.*.obj;
                            node.*.type = seq1.*.type;
                        }
                        iter_depth -= 1;
                        pos_add_total += pos_add - pos_add_last;
                        if (iter_depth == @as(c_int, 0)) {
                            pos_add = pos_add_total;
                        }
                        break :blk;
                    }
                },
                else => {
                    _ = @as(c_int, 0);
                    break :blk;
                },
            }
        }
    }
    position.* += pos_add_total;
    if (max_pos > position.*) {
        position.* = max_pos;
    }
    return status;
}
pub fn tre_set_empty(arg_mem: tre_mem_t) callconv(.c) [*c]tre_pos_and_tags_t {
    var mem = arg_mem;
    _ = &mem;
    var new_set: [*c]tre_pos_and_tags_t = undefined;
    _ = &new_set;
    new_set = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(new_set.*)))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(new_set))) == @as(?*anyopaque, null)) return null;
    new_set[@as(c_int, 0)].position = -@as(c_int, 1);
    new_set[@as(c_int, 0)].code_min = -@as(c_int, 1);
    new_set[@as(c_int, 0)].code_max = -@as(c_int, 1);
    return new_set;
}
pub fn tre_set_one(arg_mem: tre_mem_t, arg_position: c_int, arg_code_min: c_int, arg_code_max: c_int, arg_class: tre_ctype_t, arg_neg_classes: [*c]tre_ctype_t, arg_backref: c_int) callconv(.c) [*c]tre_pos_and_tags_t {
    var mem = arg_mem;
    _ = &mem;
    var position = arg_position;
    _ = &position;
    var code_min = arg_code_min;
    _ = &code_min;
    var code_max = arg_code_max;
    _ = &code_max;
    var class = arg_class;
    _ = &class;
    var neg_classes = arg_neg_classes;
    _ = &neg_classes;
    var backref = arg_backref;
    _ = &backref;
    var new_set: [*c]tre_pos_and_tags_t = undefined;
    _ = &new_set;
    new_set = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(new_set.*)) *% @as(c_ulonglong, 2))));
    if (@as(?*anyopaque, @ptrCast(@alignCast(new_set))) == @as(?*anyopaque, null)) return null;
    new_set[@as(c_int, 0)].position = position;
    new_set[@as(c_int, 0)].code_min = code_min;
    new_set[@as(c_int, 0)].code_max = code_max;
    new_set[@as(c_int, 0)].class = class;
    new_set[@as(c_int, 0)].neg_classes = neg_classes;
    new_set[@as(c_int, 0)].backref = backref;
    new_set[@as(c_int, 1)].position = -@as(c_int, 1);
    new_set[@as(c_int, 1)].code_min = -@as(c_int, 1);
    new_set[@as(c_int, 1)].code_max = -@as(c_int, 1);
    return new_set;
}
pub fn tre_set_union(arg_mem: tre_mem_t, arg_set1: [*c]tre_pos_and_tags_t, arg_set2: [*c]tre_pos_and_tags_t, arg_tags: [*c]c_int, arg_assertions: c_int) callconv(.c) [*c]tre_pos_and_tags_t {
    var mem = arg_mem;
    _ = &mem;
    var set1 = arg_set1;
    _ = &set1;
    var set2 = arg_set2;
    _ = &set2;
    var tags = arg_tags;
    _ = &tags;
    var assertions = arg_assertions;
    _ = &assertions;
    var s1: c_int = undefined;
    _ = &s1;
    var s2: c_int = undefined;
    _ = &s2;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var new_set: [*c]tre_pos_and_tags_t = undefined;
    _ = &new_set;
    var new_tags: [*c]c_int = undefined;
    _ = &new_tags;
    var num_tags: c_int = undefined;
    _ = &num_tags;
    {
        num_tags = 0;
        while ((@as(?*anyopaque, @ptrCast(@alignCast(tags))) != @as(?*anyopaque, null)) and (tags[@bitCast(@as(isize, @intCast(num_tags)))] >= @as(c_int, 0))) : (num_tags += 1) {}
    }
    {
        s1 = 0;
        while (set1[@bitCast(@as(isize, @intCast(s1)))].position >= @as(c_int, 0)) : (s1 += 1) {}
    }
    {
        s2 = 0;
        while (set2[@bitCast(@as(isize, @intCast(s2)))].position >= @as(c_int, 0)) : (s2 += 1) {}
    }
    new_set = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 1, @sizeOf(@TypeOf(new_set.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, (s1 + s2) + @as(c_int, 1)))))));
    if (!(new_set != null)) return null;
    {
        s1 = 0;
        while (set1[@bitCast(@as(isize, @intCast(s1)))].position >= @as(c_int, 0)) : (s1 += 1) {
            new_set[@bitCast(@as(isize, @intCast(s1)))].position = set1[@bitCast(@as(isize, @intCast(s1)))].position;
            new_set[@bitCast(@as(isize, @intCast(s1)))].code_min = set1[@bitCast(@as(isize, @intCast(s1)))].code_min;
            new_set[@bitCast(@as(isize, @intCast(s1)))].code_max = set1[@bitCast(@as(isize, @intCast(s1)))].code_max;
            new_set[@bitCast(@as(isize, @intCast(s1)))].assertions = set1[@bitCast(@as(isize, @intCast(s1)))].assertions | assertions;
            new_set[@bitCast(@as(isize, @intCast(s1)))].class = set1[@bitCast(@as(isize, @intCast(s1)))].class;
            new_set[@bitCast(@as(isize, @intCast(s1)))].neg_classes = set1[@bitCast(@as(isize, @intCast(s1)))].neg_classes;
            new_set[@bitCast(@as(isize, @intCast(s1)))].backref = set1[@bitCast(@as(isize, @intCast(s1)))].backref;
            if ((@as(?*anyopaque, @ptrCast(@alignCast(set1[@bitCast(@as(isize, @intCast(s1)))].tags))) == @as(?*anyopaque, null)) and (@as(?*anyopaque, @ptrCast(@alignCast(tags))) == @as(?*anyopaque, null))) {
                new_set[@bitCast(@as(isize, @intCast(s1)))].tags = null;
            } else {
                {
                    i = 0;
                    while ((@as(?*anyopaque, @ptrCast(@alignCast(set1[@bitCast(@as(isize, @intCast(s1)))].tags))) != @as(?*anyopaque, null)) and (set1[@bitCast(@as(isize, @intCast(s1)))].tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0))) : (i += 1) {}
                }
                new_tags = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 0, @sizeOf(@TypeOf(new_tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, (i + num_tags) + @as(c_int, 1)))))));
                if (@as(?*anyopaque, @ptrCast(@alignCast(new_tags))) == @as(?*anyopaque, null)) return null;
                {
                    j = 0;
                    while (j < i) : (j += 1) {
                        new_tags[@bitCast(@as(isize, @intCast(j)))] = set1[@bitCast(@as(isize, @intCast(s1)))].tags[@bitCast(@as(isize, @intCast(j)))];
                    }
                }
                {
                    i = 0;
                    while (i < num_tags) : (i += 1) {
                        new_tags[@bitCast(@as(isize, @intCast(j + i)))] = tags[@bitCast(@as(isize, @intCast(i)))];
                    }
                }
                new_tags[@bitCast(@as(isize, @intCast(j + i)))] = -@as(c_int, 1);
                new_set[@bitCast(@as(isize, @intCast(s1)))].tags = new_tags;
            }
        }
    }
    {
        s2 = 0;
        while (set2[@bitCast(@as(isize, @intCast(s2)))].position >= @as(c_int, 0)) : (s2 += 1) {
            new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].position = set2[@bitCast(@as(isize, @intCast(s2)))].position;
            new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].code_min = set2[@bitCast(@as(isize, @intCast(s2)))].code_min;
            new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].code_max = set2[@bitCast(@as(isize, @intCast(s2)))].code_max;
            new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].assertions = set2[@bitCast(@as(isize, @intCast(s2)))].assertions;
            new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].class = set2[@bitCast(@as(isize, @intCast(s2)))].class;
            new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].neg_classes = set2[@bitCast(@as(isize, @intCast(s2)))].neg_classes;
            new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].backref = set2[@bitCast(@as(isize, @intCast(s2)))].backref;
            if (@as(?*anyopaque, @ptrCast(@alignCast(set2[@bitCast(@as(isize, @intCast(s2)))].tags))) == @as(?*anyopaque, null)) {
                new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].tags = null;
            } else {
                {
                    i = 0;
                    while (set2[@bitCast(@as(isize, @intCast(s2)))].tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) {}
                }
                new_tags = @ptrCast(@alignCast(__tre_mem_alloc_impl(mem, 0, null, 0, @sizeOf(@TypeOf(new_tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, i + @as(c_int, 1)))))));
                if (@as(?*anyopaque, @ptrCast(@alignCast(new_tags))) == @as(?*anyopaque, null)) return null;
                {
                    j = 0;
                    while (j < i) : (j += 1) {
                        new_tags[@bitCast(@as(isize, @intCast(j)))] = set2[@bitCast(@as(isize, @intCast(s2)))].tags[@bitCast(@as(isize, @intCast(j)))];
                    }
                }
                new_tags[@bitCast(@as(isize, @intCast(j)))] = -@as(c_int, 1);
                new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].tags = new_tags;
            }
        }
    }
    new_set[@bitCast(@as(isize, @intCast(s1 + s2)))].position = -@as(c_int, 1);
    return new_set;
}
pub fn tre_match_empty(arg_stack: [*c]tre_stack_t, arg_node: [*c]tre_ast_node_t, arg_tags: [*c]c_int, arg_assertions: [*c]c_int, arg_num_tags_seen: [*c]c_int) callconv(.c) reg_errcode_t {
    var stack = arg_stack;
    _ = &stack;
    var node = arg_node;
    _ = &node;
    var tags = arg_tags;
    _ = &tags;
    var assertions = arg_assertions;
    _ = &assertions;
    var num_tags_seen = arg_num_tags_seen;
    _ = &num_tags_seen;
    var lit: [*c]tre_literal_t = undefined;
    _ = &lit;
    var uni: [*c]tre_union_t = undefined;
    _ = &uni;
    var cat: [*c]tre_catenation_t = undefined;
    _ = &cat;
    var iter: [*c]tre_iteration_t = undefined;
    _ = &iter;
    var i: c_int = undefined;
    _ = &i;
    var bottom: c_int = tre_stack_num_objects(stack);
    _ = &bottom;
    var status: reg_errcode_t = 0;
    _ = &status;
    if (num_tags_seen != null) {
        num_tags_seen.* = 0;
    }
    status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
    while ((status == @as(c_int, 0)) and (tre_stack_num_objects(stack) > bottom)) {
        node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
        blk: {
            switch (node.*.type) {
                @as(tre_ast_type_t, LITERAL) => {
                    lit = @ptrCast(@alignCast(node.*.obj));
                    blk_1: {
                        switch (lit.*.code_min) {
                            @as(c_long, -@as(c_int, 3)) => {
                                if (lit.*.code_max >= @as(c_long, 0)) {
                                    if (@as(?*anyopaque, @ptrCast(@alignCast(tags))) != @as(?*anyopaque, null)) {
                                        {
                                            i = 0;
                                            while (tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) : (i += 1) if (@as(c_long, tags[@bitCast(@as(isize, @intCast(i)))]) == lit.*.code_max) break;
                                        }
                                        if (tags[@bitCast(@as(isize, @intCast(i)))] < @as(c_int, 0)) {
                                            tags[@bitCast(@as(isize, @intCast(i)))] = @truncate(lit.*.code_max);
                                            tags[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] = -@as(c_int, 1);
                                        }
                                    }
                                    if (num_tags_seen != null) {
                                        num_tags_seen.* += 1;
                                    }
                                }
                                break :blk_1;
                            },
                            @as(c_long, -@as(c_int, 2)) => {
                                _ = @as(c_int, 0);
                                if (@as(?*anyopaque, @ptrCast(@alignCast(assertions))) != @as(?*anyopaque, null)) {
                                    {
                                        const ref = &assertions.*;
                                        ref.* = @truncate(@as(c_long, ref.*) | lit.*.code_max);
                                    }
                                }
                                break :blk_1;
                            },
                            @as(c_long, -@as(c_int, 1)) => {
                                break :blk_1;
                            },
                            else => {
                                _ = @as(c_int, 0);
                                break :blk_1;
                            },
                        }
                    }
                    break :blk;
                },
                @as(tre_ast_type_t, UNION) => {
                    uni = @ptrCast(@alignCast(node.*.obj));
                    if (uni.*.left.*.nullable != 0) {
                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(uni.*.left)));
                        if (status != @as(c_int, 0)) break :blk;
                    } else if (uni.*.right.*.nullable != 0) {
                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(uni.*.right)));
                        if (status != @as(c_int, 0)) break :blk;
                    } else {
                        _ = @as(c_int, 0);
                    }
                    break :blk;
                },
                @as(tre_ast_type_t, CATENATION) => {
                    cat = @ptrCast(@alignCast(node.*.obj));
                    _ = @as(c_int, 0);
                    _ = @as(c_int, 0);
                    {
                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(cat.*.left)));
                        if (status != @as(c_int, 0)) break :blk;
                    }
                    {
                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(cat.*.right)));
                        if (status != @as(c_int, 0)) break :blk;
                    }
                    break :blk;
                },
                @as(tre_ast_type_t, ITERATION) => {
                    iter = @ptrCast(@alignCast(node.*.obj));
                    if (iter.*.arg.*.nullable != 0) {
                        status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(iter.*.arg)));
                        if (status != @as(c_int, 0)) break :blk;
                    }
                    break :blk;
                },
                else => {
                    _ = @as(c_int, 0);
                    break :blk;
                },
            }
        }
    }
    return status;
}
pub const NFL_RECURSE: c_int = 0;
pub const NFL_POST_UNION: c_int = 1;
pub const NFL_POST_CATENATION: c_int = 2;
pub const NFL_POST_ITERATION: c_int = 3;
pub const tre_nfl_stack_symbol_t = c_uint;
pub fn tre_compute_nfl(arg_mem: tre_mem_t, arg_stack: [*c]tre_stack_t, arg_tree: [*c]tre_ast_node_t) callconv(.c) reg_errcode_t {
    var mem = arg_mem;
    _ = &mem;
    var stack = arg_stack;
    _ = &stack;
    var tree = arg_tree;
    _ = &tree;
    var bottom: c_int = tre_stack_num_objects(stack);
    _ = &bottom;
    {
        var _status: reg_errcode_t = undefined;
        _ = &_status;
        _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(tree)));
        if (_status != @as(c_int, 0)) return _status;
    }
    {
        var _status: reg_errcode_t = undefined;
        _ = &_status;
        _status = tre_stack_push_int(stack, NFL_RECURSE);
        if (_status != @as(c_int, 0)) return _status;
    }
    while (tre_stack_num_objects(stack) > bottom) {
        var symbol: tre_nfl_stack_symbol_t = undefined;
        _ = &symbol;
        var node: [*c]tre_ast_node_t = undefined;
        _ = &node;
        symbol = @bitCast(tre_stack_pop_int(stack));
        node = @ptrCast(@alignCast(tre_stack_pop_voidptr(stack)));
        blk: {
            switch (symbol) {
                @as(tre_nfl_stack_symbol_t, NFL_RECURSE) => {
                    blk_1: {
                        switch (node.*.type) {
                            @as(tre_ast_type_t, LITERAL) => {
                                {
                                    var lit: [*c]tre_literal_t = @ptrCast(@alignCast(node.*.obj));
                                    _ = &lit;
                                    if (lit.*.code_min == @as(c_long, -@as(c_int, 4))) {
                                        node.*.nullable = 0;
                                        node.*.firstpos = tre_set_one(mem, lit.*.position, 0, 1114111, 0, null, -@as(c_int, 1));
                                        if (!(node.*.firstpos != null)) return 12;
                                        node.*.lastpos = tre_set_one(mem, lit.*.position, 0, 1114111, 0, null, @truncate(lit.*.code_max));
                                        if (!(node.*.lastpos != null)) return 12;
                                    } else if (lit.*.code_min < @as(c_long, 0)) {
                                        node.*.nullable = 1;
                                        node.*.firstpos = tre_set_empty(mem);
                                        if (!(node.*.firstpos != null)) return 12;
                                        node.*.lastpos = tre_set_empty(mem);
                                        if (!(node.*.lastpos != null)) return 12;
                                    } else {
                                        node.*.nullable = 0;
                                        node.*.firstpos = tre_set_one(mem, lit.*.position, @truncate(lit.*.code_min), @truncate(lit.*.code_max), 0, null, -@as(c_int, 1));
                                        if (!(node.*.firstpos != null)) return 12;
                                        node.*.lastpos = tre_set_one(mem, lit.*.position, @truncate(lit.*.code_min), @truncate(lit.*.code_max), lit.*.class, lit.*.neg_classes, -@as(c_int, 1));
                                        if (!(node.*.lastpos != null)) return 12;
                                    }
                                    break :blk_1;
                                }
                            },
                            @as(tre_ast_type_t, UNION) => {
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_POST_UNION);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(@as([*c]tre_union_t, @ptrCast(@alignCast(node.*.obj))).*.right)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_RECURSE);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(@as([*c]tre_union_t, @ptrCast(@alignCast(node.*.obj))).*.left)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_RECURSE);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                break :blk_1;
                            },
                            @as(tre_ast_type_t, CATENATION) => {
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_POST_CATENATION);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(@as([*c]tre_catenation_t, @ptrCast(@alignCast(node.*.obj))).*.right)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_RECURSE);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(@as([*c]tre_catenation_t, @ptrCast(@alignCast(node.*.obj))).*.left)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_RECURSE);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                break :blk_1;
                            },
                            @as(tre_ast_type_t, ITERATION) => {
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(node)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_POST_ITERATION);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_voidptr(stack, @ptrCast(@alignCast(@as([*c]tre_iteration_t, @ptrCast(@alignCast(node.*.obj))).*.arg)));
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                {
                                    var _status: reg_errcode_t = undefined;
                                    _ = &_status;
                                    _status = tre_stack_push_int(stack, NFL_RECURSE);
                                    if (_status != @as(c_int, 0)) return _status;
                                }
                                break :blk_1;
                            },
                            else => {},
                        }
                    }
                    break :blk;
                },
                @as(tre_nfl_stack_symbol_t, NFL_POST_UNION) => {
                    {
                        var uni: [*c]tre_union_t = @ptrCast(@alignCast(node.*.obj));
                        _ = &uni;
                        node.*.nullable = @intFromBool((uni.*.left.*.nullable != 0) or (uni.*.right.*.nullable != 0));
                        node.*.firstpos = tre_set_union(mem, uni.*.left.*.firstpos, uni.*.right.*.firstpos, null, 0);
                        if (!(node.*.firstpos != null)) return 12;
                        node.*.lastpos = tre_set_union(mem, uni.*.left.*.lastpos, uni.*.right.*.lastpos, null, 0);
                        if (!(node.*.lastpos != null)) return 12;
                        break :blk;
                    }
                },
                @as(tre_nfl_stack_symbol_t, NFL_POST_ITERATION) => {
                    {
                        var iter: [*c]tre_iteration_t = @ptrCast(@alignCast(node.*.obj));
                        _ = &iter;
                        if ((iter.*.min == @as(c_int, 0)) or (iter.*.arg.*.nullable != 0)) {
                            node.*.nullable = 1;
                        } else {
                            node.*.nullable = 0;
                        }
                        node.*.firstpos = iter.*.arg.*.firstpos;
                        node.*.lastpos = iter.*.arg.*.lastpos;
                        break :blk;
                    }
                },
                @as(tre_nfl_stack_symbol_t, NFL_POST_CATENATION) => {
                    {
                        var num_tags: c_int = undefined;
                        _ = &num_tags;
                        var tags: [*c]c_int = undefined;
                        _ = &tags;
                        var assertions: c_int = undefined;
                        _ = &assertions;
                        var status: reg_errcode_t = undefined;
                        _ = &status;
                        var cat: [*c]tre_catenation_t = @ptrCast(@alignCast(node.*.obj));
                        _ = &cat;
                        node.*.nullable = @intFromBool((cat.*.left.*.nullable != 0) and (cat.*.right.*.nullable != 0));
                        if (cat.*.left.*.nullable != 0) {
                            status = tre_match_empty(stack, cat.*.left, null, null, &num_tags);
                            if (status != @as(c_int, 0)) return status;
                            tags = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, num_tags + @as(c_int, 1)))))));
                            if (!(tags != null)) return 12;
                            tags[@as(c_int, 0)] = -@as(c_int, 1);
                            assertions = 0;
                            status = tre_match_empty(stack, cat.*.left, tags, &assertions, null);
                            if (status != @as(c_int, 0)) {
                                free(@ptrCast(@alignCast(tags)));
                                return status;
                            }
                            node.*.firstpos = tre_set_union(mem, cat.*.right.*.firstpos, cat.*.left.*.firstpos, tags, assertions);
                            free(@ptrCast(@alignCast(tags)));
                            if (!(node.*.firstpos != null)) return 12;
                        } else {
                            node.*.firstpos = cat.*.left.*.firstpos;
                        }
                        if (cat.*.right.*.nullable != 0) {
                            status = tre_match_empty(stack, cat.*.right, null, null, &num_tags);
                            if (status != @as(c_int, 0)) return status;
                            tags = @ptrCast(@alignCast(malloc(@sizeOf(c_int) *% @as(c_ulonglong, @bitCast(@as(c_longlong, num_tags + @as(c_int, 1)))))));
                            if (!(tags != null)) return 12;
                            tags[@as(c_int, 0)] = -@as(c_int, 1);
                            assertions = 0;
                            status = tre_match_empty(stack, cat.*.right, tags, &assertions, null);
                            if (status != @as(c_int, 0)) {
                                free(@ptrCast(@alignCast(tags)));
                                return status;
                            }
                            node.*.lastpos = tre_set_union(mem, cat.*.left.*.lastpos, cat.*.right.*.lastpos, tags, assertions);
                            free(@ptrCast(@alignCast(tags)));
                            if (!(node.*.lastpos != null)) return 12;
                        } else {
                            node.*.lastpos = cat.*.right.*.lastpos;
                        }
                        break :blk;
                    }
                },
                else => {
                    _ = @as(c_int, 0);
                    break :blk;
                },
            }
        }
    }
    return 0;
}
pub fn tre_make_trans(arg_p1: [*c]tre_pos_and_tags_t, arg_p2: [*c]tre_pos_and_tags_t, arg_transitions: [*c]tre_tnfa_transition_t, arg_counts: [*c]c_int, arg_offs: [*c]c_int) callconv(.c) reg_errcode_t {
    var p1 = arg_p1;
    _ = &p1;
    var p2 = arg_p2;
    _ = &p2;
    var transitions = arg_transitions;
    _ = &transitions;
    var counts = arg_counts;
    _ = &counts;
    var offs = arg_offs;
    _ = &offs;
    var orig_p2: [*c]tre_pos_and_tags_t = p2;
    _ = &orig_p2;
    var trans: [*c]tre_tnfa_transition_t = undefined;
    _ = &trans;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var k: c_int = undefined;
    _ = &k;
    var l: c_int = undefined;
    _ = &l;
    var dup: c_int = undefined;
    _ = &dup;
    var prev_p2_pos: c_int = undefined;
    _ = &prev_p2_pos;
    if (@as(?*anyopaque, @ptrCast(@alignCast(transitions))) != @as(?*anyopaque, null)) {
        while (p1.*.position >= @as(c_int, 0)) {
            p2 = orig_p2;
            prev_p2_pos = -@as(c_int, 1);
            while (p2.*.position >= @as(c_int, 0)) {
                if (p2.*.position == prev_p2_pos) {
                    p2 += 1;
                    continue;
                }
                prev_p2_pos = p2.*.position;
                trans = transitions + @as(usize, @bitCast(@as(isize, @intCast(offs[@bitCast(@as(isize, @intCast(p1.*.position)))]))));
                while (@as(?*anyopaque, @ptrCast(@alignCast(trans.*.state))) != @as(?*anyopaque, null)) {
                    trans += 1;
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(trans.*.state))) == @as(?*anyopaque, null)) {
                    (trans + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*.state = null;
                }
                trans.*.code_min = @bitCast(@as(c_short, @truncate(p1.*.code_min)));
                trans.*.code_max = @bitCast(@as(c_short, @truncate(p1.*.code_max)));
                trans.*.state = transitions + @as(usize, @bitCast(@as(isize, @intCast(offs[@bitCast(@as(isize, @intCast(p2.*.position)))]))));
                trans.*.state_id = p2.*.position;
                trans.*.assertions = ((p1.*.assertions | p2.*.assertions) | (if (p1.*.class != 0) @as(c_int, 4) else @as(c_int, 0))) | (if (@as(?*anyopaque, @ptrCast(@alignCast(p1.*.neg_classes))) != @as(?*anyopaque, null)) @as(c_int, 8) else @as(c_int, 0));
                if (p1.*.backref >= @as(c_int, 0)) {
                    _ = @as(c_int, 0);
                    _ = @as(c_int, 0);
                    trans.*.u.backref = p1.*.backref;
                    trans.*.assertions |= 256;
                } else {
                    trans.*.u.class = p1.*.class;
                }
                if (@as(?*anyopaque, @ptrCast(@alignCast(p1.*.neg_classes))) != @as(?*anyopaque, null)) {
                    {
                        i = 0;
                        while (@as(c_int, p1.*.neg_classes[@bitCast(@as(isize, @intCast(i)))]) != @as(c_int, @as(tre_ctype_t, @bitCast(@as(c_short, @truncate(@as(c_int, 0))))))) : (i += 1) {}
                    }
                    trans.*.neg_classes = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(trans.*.neg_classes.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, i + @as(c_int, 1)))))));
                    if (@as(?*anyopaque, @ptrCast(@alignCast(trans.*.neg_classes))) == @as(?*anyopaque, null)) return 12;
                    {
                        i = 0;
                        while (@as(c_int, p1.*.neg_classes[@bitCast(@as(isize, @intCast(i)))]) != @as(c_int, @as(tre_ctype_t, @bitCast(@as(c_short, @truncate(@as(c_int, 0))))))) : (i += 1) {
                            trans.*.neg_classes[@bitCast(@as(isize, @intCast(i)))] = p1.*.neg_classes[@bitCast(@as(isize, @intCast(i)))];
                        }
                    }
                    trans.*.neg_classes[@bitCast(@as(isize, @intCast(i)))] = @bitCast(@as(c_short, @truncate(@as(c_int, 0))));
                } else {
                    trans.*.neg_classes = null;
                }
                i = 0;
                if (@as(?*anyopaque, @ptrCast(@alignCast(p1.*.tags))) != @as(?*anyopaque, null)) while (p1.*.tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) {
                    i += 1;
                };
                j = 0;
                if (@as(?*anyopaque, @ptrCast(@alignCast(p2.*.tags))) != @as(?*anyopaque, null)) while (p2.*.tags[@bitCast(@as(isize, @intCast(j)))] >= @as(c_int, 0)) {
                    j += 1;
                };
                if (@as(?*anyopaque, @ptrCast(@alignCast(trans.*.tags))) != @as(?*anyopaque, null)) {
                    free(@ptrCast(@alignCast(trans.*.tags)));
                }
                trans.*.tags = null;
                if ((i + j) > @as(c_int, 0)) {
                    trans.*.tags = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(trans.*.tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, (i + j) + @as(c_int, 1)))))));
                    if (!(trans.*.tags != null)) return 12;
                    i = 0;
                    if (@as(?*anyopaque, @ptrCast(@alignCast(p1.*.tags))) != @as(?*anyopaque, null)) while (p1.*.tags[@bitCast(@as(isize, @intCast(i)))] >= @as(c_int, 0)) {
                        trans.*.tags[@bitCast(@as(isize, @intCast(i)))] = p1.*.tags[@bitCast(@as(isize, @intCast(i)))];
                        i += 1;
                    };
                    l = i;
                    j = 0;
                    if (@as(?*anyopaque, @ptrCast(@alignCast(p2.*.tags))) != @as(?*anyopaque, null)) while (p2.*.tags[@bitCast(@as(isize, @intCast(j)))] >= @as(c_int, 0)) {
                        dup = 0;
                        {
                            k = 0;
                            while (k < i) : (k += 1) if (trans.*.tags[@bitCast(@as(isize, @intCast(k)))] == p2.*.tags[@bitCast(@as(isize, @intCast(j)))]) {
                                dup = 1;
                                break;
                            };
                        }
                        if (!(dup != 0)) {
                            trans.*.tags[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &l;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ] = p2.*.tags[@bitCast(@as(isize, @intCast(j)))];
                        }
                        j += 1;
                    };
                    trans.*.tags[@bitCast(@as(isize, @intCast(l)))] = -@as(c_int, 1);
                }
                p2 += 1;
            }
            p1 += 1;
        }
    } else while (p1.*.position >= @as(c_int, 0)) {
        p2 = orig_p2;
        while (p2.*.position >= @as(c_int, 0)) {
            counts[@bitCast(@as(isize, @intCast(p1.*.position)))] += 1;
            p2 += 1;
        }
        p1 += 1;
    }
    return 0;
}
pub fn tre_ast_to_tnfa(arg_node: [*c]tre_ast_node_t, arg_transitions: [*c]tre_tnfa_transition_t, arg_counts: [*c]c_int, arg_offs: [*c]c_int) callconv(.c) reg_errcode_t {
    var node = arg_node;
    _ = &node;
    var transitions = arg_transitions;
    _ = &transitions;
    var counts = arg_counts;
    _ = &counts;
    var offs = arg_offs;
    _ = &offs;
    var uni: [*c]tre_union_t = undefined;
    _ = &uni;
    var cat: [*c]tre_catenation_t = undefined;
    _ = &cat;
    var iter: [*c]tre_iteration_t = undefined;
    _ = &iter;
    var errcode: reg_errcode_t = 0;
    _ = &errcode;
    blk: {
        switch (node.*.type) {
            @as(tre_ast_type_t, LITERAL) => {
                break :blk;
            },
            @as(tre_ast_type_t, UNION) => {
                uni = @ptrCast(@alignCast(node.*.obj));
                errcode = tre_ast_to_tnfa(uni.*.left, transitions, counts, offs);
                if (errcode != @as(c_int, 0)) return errcode;
                errcode = tre_ast_to_tnfa(uni.*.right, transitions, counts, offs);
                break :blk;
            },
            @as(tre_ast_type_t, CATENATION) => {
                cat = @ptrCast(@alignCast(node.*.obj));
                errcode = tre_make_trans(cat.*.left.*.lastpos, cat.*.right.*.firstpos, transitions, counts, offs);
                if (errcode != @as(c_int, 0)) return errcode;
                errcode = tre_ast_to_tnfa(cat.*.left, transitions, counts, offs);
                if (errcode != @as(c_int, 0)) return errcode;
                errcode = tre_ast_to_tnfa(cat.*.right, transitions, counts, offs);
                break :blk;
            },
            @as(tre_ast_type_t, ITERATION) => {
                iter = @ptrCast(@alignCast(node.*.obj));
                _ = @as(c_int, 0);
                if (iter.*.max == -@as(c_int, 1)) {
                    _ = @as(c_int, 0);
                    errcode = tre_make_trans(iter.*.arg.*.lastpos, iter.*.arg.*.firstpos, transitions, counts, offs);
                    if (errcode != @as(c_int, 0)) return errcode;
                }
                errcode = tre_ast_to_tnfa(iter.*.arg, transitions, counts, offs);
                break :blk;
            },
            else => {},
        }
    }
    return errcode;
}
pub export fn regcomp(noalias arg_preg: [*c]regex_t, noalias arg_regex: [*c]const u8, arg_cflags: c_int) c_int {
var __zibra_v25313_preg: @TypeOf(arg_preg) = undefined;
var __zibra_v25319_regex: @TypeOf(arg_regex) = undefined;
var __zibra_v25325_cflags: @TypeOf(arg_cflags) = undefined;
var __zibra_v25333_stack: [*c]tre_stack_t = undefined;
var __zibra_v25341_tree: [*c]tre_ast_node_t = undefined;
var __zibra_v25349_tmp_ast_l: [*c]tre_ast_node_t = undefined;
var __zibra_v25357_tmp_ast_r: [*c]tre_ast_node_t = undefined;
var __zibra_v25365_p: [*c]tre_pos_and_tags_t = undefined;
var __zibra_v25373_counts: [*c]c_int = undefined;
var __zibra_v25381_offs: [*c]c_int = undefined;
var __zibra_v25388_i: c_int = undefined;
var __zibra_v25395_add: c_int = undefined;
var __zibra_v25403_transitions: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v25411_initial: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v25419_tnfa_1: [*c]tre_tnfa_t = undefined;
var __zibra_v25427_submatch_data: [*c]tre_submatch_data_t = undefined;
var __zibra_v25435_tag_directions: [*c]tre_tag_direction_t = undefined;
var __zibra_v25442_errcode: reg_errcode_t = undefined;
var __zibra_v25449_mem: tre_mem_t = undefined;
var __zibra_v25456_parse_ctx: tre_parse_ctx_t = undefined;
var __zibra_v26525_j: c_int = undefined;
var __zibra_pc: usize = 248;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v25442_errcode;
},
2 => {
regfree(__zibra_v25313_preg);
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v25313_preg.*.__opaque = @ptrCast(@alignCast(__zibra_v25419_tnfa_1));
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
free(@ptrCast(@alignCast(__zibra_v25381_offs)));
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25381_offs))) != @as(?*anyopaque, null)) 4 else 3; continue :__zibra_machine;
},
6 => {
free(@ptrCast(@alignCast(__zibra_v25373_counts)));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25373_counts))) != @as(?*anyopaque, null)) 6 else 5; continue :__zibra_machine;
},
8 => {
tre_stack_destroy(__zibra_v25333_stack);
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25333_stack))) != @as(?*anyopaque, null)) 8 else 7; continue :__zibra_machine;
},
10 => {
__tre_mem_destroy(__zibra_v25449_mem);
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
return 0;
},
12 => {
__zibra_pc = if (__zibra_preserve_return() != 0) 11 else 10; continue :__zibra_machine;
},
13 => {
__zibra_v25313_preg.*.__opaque = @ptrCast(@alignCast(__zibra_v25419_tnfa_1));
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
free(@ptrCast(@alignCast(__zibra_v25381_offs)));
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
free(@ptrCast(@alignCast(__zibra_v25373_counts)));
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
tre_stack_destroy(__zibra_v25333_stack);
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__tre_mem_destroy(__zibra_v25449_mem);
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v25419_tnfa_1.*.cflags = __zibra_v25325_cflags;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_v25419_tnfa_1.*.num_states = __zibra_v25456_parse_ctx.position;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v25419_tnfa_1.*.final = __zibra_v25403_transitions + @as(usize, @bitCast(@as(isize, @intCast(__zibra_v25381_offs[@bitCast(@as(isize, @intCast(__zibra_v25341_tree.*.lastpos[@as(c_int, 0)].position)))]))));
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v25419_tnfa_1.*.num_transitions = @bitCast(@as(c_int, __zibra_v25395_add));
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].state = null;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_pc = if (__zibra_v25365_p.*.position >= @as(c_int, 0)) 43 else 22; continue :__zibra_machine;
},
24 => {
__zibra_v25365_p += 1;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v25388_i += 1;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].assertions = __zibra_v25365_p.*.assertions;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = memcpy(@ptrCast(@alignCast(__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].tags)), @ptrCast(@alignCast(__zibra_v25365_p.*.tags)), @sizeOf(@TypeOf(__zibra_v25365_p.*.tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v26525_j + @as(c_int, 1)))));
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_pc = if (true) 32 else 27; continue :__zibra_machine;
},
29 => {
__zibra_pc = if (!false) 27 else 28; continue :__zibra_machine;
},
30 => {
__zibra_pc = 10; continue :__zibra_machine;

},
31 => {
__zibra_pc = if (true) 30 else 29; continue :__zibra_machine;
},
32 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 31; continue :__zibra_machine;
},
33 => {
__zibra_pc = if (!(__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].tags != null)) 28 else 27; continue :__zibra_machine;
},
34 => {
__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].tags = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v25365_p.*.tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v26525_j + @as(c_int, 1)))))));
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (__zibra_v25365_p.*.tags[@bitCast(@as(isize, @intCast(__zibra_v26525_j)))] >= @as(c_int, 0)) 36 else 34; continue :__zibra_machine;
},
36 => {
__zibra_v26525_j += 1;
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_v26525_j = 0;
__zibra_pc = 35; continue :__zibra_machine;
},
38 => {
_ = &__zibra_v26525_j;
__zibra_pc = 37; continue :__zibra_machine;
},
39 => {
__zibra_v26525_j = undefined;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_pc = if (__zibra_v25365_p.*.tags != null) 39 else 26; continue :__zibra_machine;
},
41 => {
__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].tags = null;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].state_id = __zibra_v25365_p.*.position;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_v25411_initial[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))].state = __zibra_v25403_transitions + @as(usize, @bitCast(@as(isize, @intCast(__zibra_v25381_offs[@bitCast(@as(isize, @intCast(__zibra_v25365_p.*.position)))]))));
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_v25365_p = __zibra_v25341_tree.*.firstpos;
__zibra_pc = 23; continue :__zibra_machine;
},
45 => {
__zibra_v25388_i = 0;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v25419_tnfa_1.*.initial = __zibra_v25411_initial;
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
__zibra_pc = if (true) 51 else 46; continue :__zibra_machine;
},
48 => {
__zibra_pc = if (!false) 46 else 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = 10; continue :__zibra_machine;

},
50 => {
__zibra_pc = if (true) 49 else 48; continue :__zibra_machine;
},
51 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 50; continue :__zibra_machine;
},
52 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25411_initial))) == @as(?*anyopaque, null)) 47 else 46; continue :__zibra_machine;
},
53 => {
__zibra_v25411_initial = @ptrCast(@alignCast(calloc(@as(c_uint, @bitCast(@as(c_int, __zibra_v25388_i))) +% @as(c_uint, 1), @sizeOf(tre_tnfa_transition_t))));
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_pc = if (__zibra_v25365_p.*.position >= @as(c_int, 0)) 56 else 53; continue :__zibra_machine;
},
55 => {
__zibra_v25365_p += 1;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v25388_i += 1;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_v25388_i = 0;
__zibra_pc = 54; continue :__zibra_machine;
},
58 => {
__zibra_v25365_p = __zibra_v25341_tree.*.firstpos;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v25419_tnfa_1.*.firstpos_chars = null;
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_pc = if (true) 64 else 59; continue :__zibra_machine;
},
61 => {
__zibra_pc = if (!false) 59 else 60; continue :__zibra_machine;
},
62 => {
__zibra_pc = 10; continue :__zibra_machine;

},
63 => {
__zibra_pc = if (true) 62 else 61; continue :__zibra_machine;
},
64 => {
__zibra_v25442_errcode = __zibra_v25442_errcode;
__zibra_pc = 63; continue :__zibra_machine;
},
65 => {
__zibra_pc = if (__zibra_v25442_errcode != @as(c_int, 0)) 60 else 59; continue :__zibra_machine;
},
66 => {
__zibra_v25442_errcode = tre_ast_to_tnfa(__zibra_v25341_tree, __zibra_v25403_transitions, __zibra_v25373_counts, __zibra_v25381_offs);
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_v25419_tnfa_1.*.num_transitions = @bitCast(@as(c_int, __zibra_v25395_add));
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_v25419_tnfa_1.*.transitions = __zibra_v25403_transitions;
__zibra_pc = 67; continue :__zibra_machine;
},
69 => {
__zibra_pc = if (true) 73 else 68; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (!false) 68 else 69; continue :__zibra_machine;
},
71 => {
__zibra_pc = 10; continue :__zibra_machine;

},
72 => {
__zibra_pc = if (true) 71 else 70; continue :__zibra_machine;
},
73 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25403_transitions))) == @as(?*anyopaque, null)) 69 else 68; continue :__zibra_machine;
},
75 => {
__zibra_v25403_transitions = @ptrCast(@alignCast(calloc(@as(c_uint, @bitCast(@as(c_int, __zibra_v25395_add))) +% @as(c_uint, 1), @sizeOf(@TypeOf(__zibra_v25403_transitions.*)))));
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_pc = if (__zibra_v25388_i < __zibra_v25456_parse_ctx.position) 80 else 75; continue :__zibra_machine;
},
77 => {
__zibra_v25388_i += 1;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v25373_counts[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))] = 0;
__zibra_pc = 77; continue :__zibra_machine;
},
79 => {
__zibra_v25395_add += __zibra_v25373_counts[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))] + @as(c_int, 1);
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_v25381_offs[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))] = __zibra_v25395_add;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_v25388_i = 0;
__zibra_pc = 76; continue :__zibra_machine;
},
82 => {
__zibra_v25395_add = 0;
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
_ = tre_ast_to_tnfa(__zibra_v25341_tree, null, __zibra_v25373_counts, null);
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_pc = if (__zibra_v25388_i < __zibra_v25456_parse_ctx.position) 86 else 83; continue :__zibra_machine;
},
85 => {
__zibra_v25388_i += 1;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v25373_counts[@bitCast(@as(isize, @intCast(__zibra_v25388_i)))] = 0;
__zibra_pc = 85; continue :__zibra_machine;
},
87 => {
__zibra_v25388_i = 0;
__zibra_pc = 84; continue :__zibra_machine;
},
88 => {
__zibra_pc = if (true) 92 else 87; continue :__zibra_machine;
},
89 => {
__zibra_pc = if (!false) 87 else 88; continue :__zibra_machine;
},
90 => {
__zibra_pc = 10; continue :__zibra_machine;

},
91 => {
__zibra_pc = if (true) 90 else 89; continue :__zibra_machine;
},
92 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 91; continue :__zibra_machine;
},
93 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25381_offs))) == @as(?*anyopaque, null)) 88 else 87; continue :__zibra_machine;
},
94 => {
__zibra_v25381_offs = @ptrCast(@alignCast(malloc(@sizeOf(c_int) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v25456_parse_ctx.position))))));
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_pc = if (true) 99 else 94; continue :__zibra_machine;
},
96 => {
__zibra_pc = if (!false) 94 else 95; continue :__zibra_machine;
},
97 => {
__zibra_pc = 10; continue :__zibra_machine;

},
98 => {
__zibra_pc = if (true) 97 else 96; continue :__zibra_machine;
},
99 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25373_counts))) == @as(?*anyopaque, null)) 95 else 94; continue :__zibra_machine;
},
101 => {
__zibra_v25373_counts = @ptrCast(@alignCast(malloc(@sizeOf(c_int) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v25456_parse_ctx.position))))));
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_pc = if (true) 106 else 101; continue :__zibra_machine;
},
103 => {
__zibra_pc = if (!false) 101 else 102; continue :__zibra_machine;
},
104 => {
__zibra_pc = 10; continue :__zibra_machine;

},
105 => {
__zibra_pc = if (true) 104 else 103; continue :__zibra_machine;
},
106 => {
__zibra_v25442_errcode = __zibra_v25442_errcode;
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_pc = if (__zibra_v25442_errcode != @as(c_int, 0)) 102 else 101; continue :__zibra_machine;
},
108 => {
__zibra_v25442_errcode = tre_compute_nfl(__zibra_v25449_mem, __zibra_v25333_stack, __zibra_v25341_tree);
__zibra_pc = 107; continue :__zibra_machine;
},
109 => {
__zibra_pc = if (true) 113 else 108; continue :__zibra_machine;
},
110 => {
__zibra_pc = if (!false) 108 else 109; continue :__zibra_machine;
},
111 => {
__zibra_pc = 10; continue :__zibra_machine;

},
112 => {
__zibra_pc = if (true) 111 else 110; continue :__zibra_machine;
},
113 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 112; continue :__zibra_machine;
},
114 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25341_tree))) == @as(?*anyopaque, null)) 109 else 108; continue :__zibra_machine;
},
115 => {
__zibra_v25341_tree = tre_ast_new_catenation(__zibra_v25449_mem, __zibra_v25349_tmp_ast_l, __zibra_v25357_tmp_ast_r);
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
__zibra_pc = if (true) 120 else 115; continue :__zibra_machine;
},
117 => {
__zibra_pc = if (!false) 115 else 116; continue :__zibra_machine;
},
118 => {
__zibra_pc = 10; continue :__zibra_machine;

},
119 => {
__zibra_pc = if (true) 118 else 117; continue :__zibra_machine;
},
120 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25357_tmp_ast_r))) == @as(?*anyopaque, null)) 116 else 115; continue :__zibra_machine;
},
122 => {
__zibra_v25357_tmp_ast_r = tre_ast_new_literal(__zibra_v25449_mem, 0, 0, blk: {
        const ref = &__zibra_v25456_parse_ctx.position;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    });
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
__zibra_v25349_tmp_ast_l = __zibra_v25341_tree;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
__zibra_pc = if (true) 128 else 123; continue :__zibra_machine;
},
125 => {
__zibra_pc = if (!false) 123 else 124; continue :__zibra_machine;
},
126 => {
__zibra_pc = 10; continue :__zibra_machine;

},
127 => {
__zibra_pc = if (true) 126 else 125; continue :__zibra_machine;
},
128 => {
__zibra_v25442_errcode = __zibra_v25442_errcode;
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_pc = if (__zibra_v25442_errcode != @as(c_int, 0)) 124 else 123; continue :__zibra_machine;
},
130 => {
__zibra_v25442_errcode = tre_expand_ast(__zibra_v25449_mem, __zibra_v25333_stack, __zibra_v25341_tree, &__zibra_v25456_parse_ctx.position, __zibra_v25435_tag_directions);
__zibra_pc = 129; continue :__zibra_machine;
},
131 => {
__zibra_pc = if (true) 135 else 130; continue :__zibra_machine;
},
132 => {
__zibra_pc = if (!false) 130 else 131; continue :__zibra_machine;
},
133 => {
__zibra_pc = 10; continue :__zibra_machine;

},
134 => {
__zibra_pc = if (true) 133 else 132; continue :__zibra_machine;
},
135 => {
__zibra_v25442_errcode = __zibra_v25442_errcode;
__zibra_pc = 134; continue :__zibra_machine;
},
136 => {
__zibra_pc = if (__zibra_v25442_errcode != @as(c_int, 0)) 131 else 130; continue :__zibra_machine;
},
137 => {
__zibra_v25442_errcode = tre_add_tags(__zibra_v25449_mem, __zibra_v25333_stack, __zibra_v25341_tree, __zibra_v25419_tnfa_1);
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_v25419_tnfa_1.*.submatch_data = __zibra_v25427_submatch_data;
__zibra_pc = 137; continue :__zibra_machine;
},
139 => {
__zibra_pc = if (true) 143 else 138; continue :__zibra_machine;
},
140 => {
__zibra_pc = if (!false) 138 else 139; continue :__zibra_machine;
},
141 => {
__zibra_pc = 10; continue :__zibra_machine;

},
142 => {
__zibra_pc = if (true) 141 else 140; continue :__zibra_machine;
},
143 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25427_submatch_data))) == @as(?*anyopaque, null)) 139 else 138; continue :__zibra_machine;
},
145 => {
__zibra_v25427_submatch_data = @ptrCast(@alignCast(calloc(@as(c_uint, @bitCast(@as(c_int, __zibra_v25456_parse_ctx.submatch_id))), @sizeOf(@TypeOf(__zibra_v25427_submatch_data.*)))));
__zibra_pc = 144; continue :__zibra_machine;
},
146 => {
__zibra_pc = if (true) 150 else 145; continue :__zibra_machine;
},
147 => {
__zibra_pc = if (!false) 145 else 146; continue :__zibra_machine;
},
148 => {
__zibra_pc = 10; continue :__zibra_machine;

},
149 => {
__zibra_pc = if (true) 148 else 147; continue :__zibra_machine;
},
150 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25419_tnfa_1.*.minimal_tags))) == @as(?*anyopaque, null)) 146 else 145; continue :__zibra_machine;
},
152 => {
__zibra_v25419_tnfa_1.*.minimal_tags = @ptrCast(@alignCast(calloc((@as(c_uint, @bitCast(@as(c_int, __zibra_v25419_tnfa_1.*.num_tags))) *% @as(c_uint, 2)) +% @as(c_uint, 1), @sizeOf(@TypeOf(__zibra_v25419_tnfa_1.*.minimal_tags.*)))));
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
_ = memset(@ptrCast(@alignCast(__zibra_v25435_tag_directions)), -@as(c_int, 1), @sizeOf(@TypeOf(__zibra_v25435_tag_directions.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v25419_tnfa_1.*.num_tags + @as(c_int, 1)))));
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
__zibra_v25419_tnfa_1.*.tag_directions = __zibra_v25435_tag_directions;
__zibra_pc = 153; continue :__zibra_machine;
},
155 => {
__zibra_pc = if (true) 159 else 154; continue :__zibra_machine;
},
156 => {
__zibra_pc = if (!false) 154 else 155; continue :__zibra_machine;
},
157 => {
__zibra_pc = 10; continue :__zibra_machine;

},
158 => {
__zibra_pc = if (true) 157 else 156; continue :__zibra_machine;
},
159 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25435_tag_directions))) == @as(?*anyopaque, null)) 155 else 154; continue :__zibra_machine;
},
161 => {
__zibra_v25435_tag_directions = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v25435_tag_directions.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v25419_tnfa_1.*.num_tags + @as(c_int, 1)))))));
__zibra_pc = 160; continue :__zibra_machine;
},
162 => {
__zibra_pc = if (__zibra_v25419_tnfa_1.*.num_tags > @as(c_int, 0)) 161 else 152; continue :__zibra_machine;
},
163 => {
__zibra_pc = if (true) 167 else 162; continue :__zibra_machine;
},
164 => {
__zibra_pc = if (!false) 162 else 163; continue :__zibra_machine;
},
165 => {
__zibra_pc = 10; continue :__zibra_machine;

},
166 => {
__zibra_pc = if (true) 165 else 164; continue :__zibra_machine;
},
167 => {
__zibra_v25442_errcode = __zibra_v25442_errcode;
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
__zibra_pc = if (__zibra_v25442_errcode != @as(c_int, 0)) 163 else 162; continue :__zibra_machine;
},
169 => {
__zibra_v25442_errcode = tre_add_tags(null, __zibra_v25333_stack, __zibra_v25341_tree, __zibra_v25419_tnfa_1);
__zibra_pc = 168; continue :__zibra_machine;
},
170 => {
__zibra_pc = if ((__zibra_v25419_tnfa_1.*.have_backrefs != 0) or !((__zibra_v25325_cflags & @as(c_int, 8)) != 0)) 169 else 130; continue :__zibra_machine;
},
171 => {
__zibra_v25419_tnfa_1.*.num_submatches = @bitCast(@as(c_int, __zibra_v25456_parse_ctx.submatch_id));
__zibra_pc = 170; continue :__zibra_machine;
},
172 => {
__zibra_v25419_tnfa_1.*.have_approx = 0;
__zibra_pc = 171; continue :__zibra_machine;
},
173 => {
__zibra_v25419_tnfa_1.*.have_backrefs = @intFromBool(__zibra_v25456_parse_ctx.max_backref >= @as(c_int, 0));
__zibra_pc = 172; continue :__zibra_machine;
},
174 => {
__zibra_pc = if (true) 178 else 173; continue :__zibra_machine;
},
175 => {
__zibra_pc = if (!false) 173 else 174; continue :__zibra_machine;
},
176 => {
__zibra_pc = 10; continue :__zibra_machine;

},
177 => {
__zibra_pc = if (true) 176 else 175; continue :__zibra_machine;
},
178 => {
__zibra_v25442_errcode = 12;
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v25419_tnfa_1))) == @as(?*anyopaque, null)) 174 else 173; continue :__zibra_machine;
},
180 => {
__zibra_v25419_tnfa_1 = @ptrCast(@alignCast(calloc(1, @sizeOf(tre_tnfa_t))));
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
__zibra_pc = if (true) 185 else 180; continue :__zibra_machine;
},
182 => {
__zibra_pc = if (!false) 180 else 181; continue :__zibra_machine;
},
183 => {
__zibra_pc = 10; continue :__zibra_machine;

},
184 => {
__zibra_pc = if (true) 183 else 182; continue :__zibra_machine;
},
185 => {
__zibra_v25442_errcode = 6;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
__zibra_pc = if (__zibra_v25456_parse_ctx.max_backref > @as(c_int, @bitCast(@as(c_uint, @truncate(__zibra_v25313_preg.*.re_nsub))))) 181 else 180; continue :__zibra_machine;
},
187 => {
__zibra_v25341_tree = __zibra_v25456_parse_ctx.n;
__zibra_pc = 186; continue :__zibra_machine;
},
188 => {
__zibra_v25313_preg.*.re_nsub = @bitCast(@as(c_longlong, __zibra_v25456_parse_ctx.submatch_id - @as(c_int, 1)));
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_pc = if (true) 193 else 188; continue :__zibra_machine;
},
190 => {
__zibra_pc = if (!false) 188 else 189; continue :__zibra_machine;
},
191 => {
__zibra_pc = 10; continue :__zibra_machine;

},
192 => {
__zibra_pc = if (true) 191 else 190; continue :__zibra_machine;
},
193 => {
__zibra_v25442_errcode = __zibra_v25442_errcode;
__zibra_pc = 192; continue :__zibra_machine;
},
194 => {
__zibra_pc = if (__zibra_v25442_errcode != @as(c_int, 0)) 189 else 188; continue :__zibra_machine;
},
195 => {
__zibra_v25442_errcode = tre_parse(&__zibra_v25456_parse_ctx);
__zibra_pc = 194; continue :__zibra_machine;
},
196 => {
__zibra_v25456_parse_ctx.max_backref = -@as(c_int, 1);
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_v25456_parse_ctx.cflags = __zibra_v25325_cflags;
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
__zibra_v25456_parse_ctx.start = __zibra_v25319_regex;
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
__zibra_v25456_parse_ctx.stack = __zibra_v25333_stack;
__zibra_pc = 198; continue :__zibra_machine;
},
200 => {
__zibra_v25456_parse_ctx.mem = __zibra_v25449_mem;
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
_ = memset(@ptrCast(@alignCast(&__zibra_v25456_parse_ctx)), 0, @sizeOf(@TypeOf(__zibra_v25456_parse_ctx)));
__zibra_pc = 200; continue :__zibra_machine;
},
202 => {
return 12;
},
203 => {
tre_stack_destroy(__zibra_v25333_stack);
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
__zibra_pc = if (!(__zibra_v25449_mem != null)) 203 else 201; continue :__zibra_machine;
},
205 => {
__zibra_v25449_mem = __tre_mem_new_impl(0, null);
__zibra_pc = 204; continue :__zibra_machine;
},
206 => {
return 12;
},
207 => {
__zibra_pc = if (!(__zibra_v25333_stack != null)) 206 else 205; continue :__zibra_machine;
},
208 => {
__zibra_v25333_stack = tre_stack_new(512, 1024000, 128);
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
_ = &__zibra_v25456_parse_ctx;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
__zibra_v25456_parse_ctx = undefined;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
_ = &__zibra_v25449_mem;
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
__zibra_v25449_mem = undefined;
__zibra_pc = 211; continue :__zibra_machine;
},
213 => {
_ = &__zibra_v25442_errcode;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
__zibra_v25442_errcode = undefined;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
_ = &__zibra_v25435_tag_directions;
__zibra_pc = 214; continue :__zibra_machine;
},
216 => {
__zibra_v25435_tag_directions = null;
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
_ = &__zibra_v25427_submatch_data;
__zibra_pc = 216; continue :__zibra_machine;
},
218 => {
__zibra_v25427_submatch_data = undefined;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
_ = &__zibra_v25419_tnfa_1;
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
__zibra_v25419_tnfa_1 = null;
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
_ = &__zibra_v25411_initial;
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
__zibra_v25411_initial = undefined;
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
_ = &__zibra_v25403_transitions;
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
__zibra_v25403_transitions = undefined;
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
_ = &__zibra_v25395_add;
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
__zibra_v25395_add = 0;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
_ = &__zibra_v25388_i;
__zibra_pc = 226; continue :__zibra_machine;
},
228 => {
__zibra_v25388_i = undefined;
__zibra_pc = 227; continue :__zibra_machine;
},
229 => {
_ = &__zibra_v25381_offs;
__zibra_pc = 228; continue :__zibra_machine;
},
230 => {
__zibra_v25381_offs = null;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
_ = &__zibra_v25373_counts;
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
__zibra_v25373_counts = null;
__zibra_pc = 231; continue :__zibra_machine;
},
233 => {
_ = &__zibra_v25365_p;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
__zibra_v25365_p = undefined;
__zibra_pc = 233; continue :__zibra_machine;
},
235 => {
_ = &__zibra_v25357_tmp_ast_r;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
__zibra_v25357_tmp_ast_r = undefined;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
_ = &__zibra_v25349_tmp_ast_l;
__zibra_pc = 236; continue :__zibra_machine;
},
238 => {
__zibra_v25349_tmp_ast_l = undefined;
__zibra_pc = 237; continue :__zibra_machine;
},
239 => {
_ = &__zibra_v25341_tree;
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
__zibra_v25341_tree = undefined;
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
_ = &__zibra_v25333_stack;
__zibra_pc = 240; continue :__zibra_machine;
},
242 => {
__zibra_v25333_stack = undefined;
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
_ = &__zibra_v25325_cflags;
__zibra_pc = 242; continue :__zibra_machine;
},
244 => {
__zibra_v25325_cflags = arg_cflags;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
_ = &__zibra_v25319_regex;
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
__zibra_v25319_regex = arg_regex;
__zibra_pc = 245; continue :__zibra_machine;
},
247 => {
_ = &__zibra_v25313_preg;
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
__zibra_v25313_preg = arg_preg;
__zibra_pc = 247; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn regfree(arg_preg: [*c]regex_t) void {
    var preg = arg_preg;
    _ = &preg;
    var tnfa_1: [*c]tre_tnfa_t = undefined;
    _ = &tnfa_1;
    var i: c_uint = undefined;
    _ = &i;
    var trans: [*c]tre_tnfa_transition_t = undefined;
    _ = &trans;
    tnfa_1 = @ptrCast(@alignCast(preg.*.__opaque));
    if (!(tnfa_1 != null)) return;
    {
        i = 0;
        while (i < tnfa_1.*.num_transitions) : (i +%= 1) if (tnfa_1.*.transitions[i].state != null) {
            if (tnfa_1.*.transitions[i].tags != null) {
                free(@ptrCast(@alignCast(tnfa_1.*.transitions[i].tags)));
            }
            if (tnfa_1.*.transitions[i].neg_classes != null) {
                free(@ptrCast(@alignCast(tnfa_1.*.transitions[i].neg_classes)));
            }
        };
    }
    if (tnfa_1.*.transitions != null) {
        free(@ptrCast(@alignCast(tnfa_1.*.transitions)));
    }
    if (tnfa_1.*.initial != null) {
        {
            trans = tnfa_1.*.initial;
            while (trans.*.state != null) : (trans += 1) {
                if (trans.*.tags != null) {
                    free(@ptrCast(@alignCast(trans.*.tags)));
                }
            }
        }
        free(@ptrCast(@alignCast(tnfa_1.*.initial)));
    }
    if (tnfa_1.*.submatch_data != null) {
        {
            i = 0;
            while (i < tnfa_1.*.num_submatches) : (i +%= 1) if (tnfa_1.*.submatch_data[i].parents != null) {
                free(@ptrCast(@alignCast(tnfa_1.*.submatch_data[i].parents)));
            };
        }
        free(@ptrCast(@alignCast(tnfa_1.*.submatch_data)));
    }
    if (tnfa_1.*.tag_directions != null) {
        free(@ptrCast(@alignCast(tnfa_1.*.tag_directions)));
    }
    if (tnfa_1.*.firstpos_chars != null) {
        free(@ptrCast(@alignCast(tnfa_1.*.firstpos_chars)));
    }
    if (tnfa_1.*.minimal_tags != null) {
        free(@ptrCast(@alignCast(tnfa_1.*.minimal_tags)));
    }
    free(@ptrCast(@alignCast(tnfa_1)));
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
pub const __declspec = @compileError("unable to translate C expr: unexpected token '__attribute__'");
// <builtin>:34:9
pub const _cdecl = @compileError("unable to translate macro: undefined identifier `__cdecl__`");
// <builtin>:35:9
pub const __cdecl = @compileError("unable to translate macro: undefined identifier `__cdecl__`");
// <builtin>:36:9
pub const _stdcall = @compileError("unable to translate macro: undefined identifier `__stdcall__`");
// <builtin>:37:9
pub const __stdcall = @compileError("unable to translate macro: undefined identifier `__stdcall__`");
// <builtin>:38:9
pub const _fastcall = @compileError("unable to translate macro: undefined identifier `__fastcall__`");
// <builtin>:39:9
pub const __fastcall = @compileError("unable to translate macro: undefined identifier `__fastcall__`");
// <builtin>:40:9
pub const _thiscall = @compileError("unable to translate macro: undefined identifier `__thiscall__`");
// <builtin>:41:9
pub const __thiscall = @compileError("unable to translate macro: undefined identifier `__thiscall__`");
// <builtin>:42:9
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:50:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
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
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = @as(c_long, 2147483647);
pub const __LONG_WIDTH__ = @as(c_int, 32);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 16);
pub const __WINT_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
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
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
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
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `LL`");
// <builtin>:129:9
pub const __INTMAX_C = __helpers.LL_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulonglong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `ULL`");
// <builtin>:132:9
pub const __UINTMAX_C = __helpers.ULL_SUFFIX;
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
pub const __INT64_TYPE__ = c_longlong;
pub const __INT64_FMTd__ = "lld";
pub const __INT64_FMTi__ = "lli";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `LL`");
// <builtin>:158:9
pub const __INT64_C = __helpers.LL_SUFFIX;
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
// <builtin>:183:9
pub const __UINT32_C = __helpers.U_SUFFIX;
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulonglong;
pub const __UINT64_FMTo__ = "llo";
pub const __UINT64_FMTu__ = "llu";
pub const __UINT64_FMTx__ = "llx";
pub const __UINT64_FMTX__ = "llX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `ULL`");
// <builtin>:192:9
pub const __UINT64_C = __helpers.ULL_SUFFIX;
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
pub const _div_t = struct__div_t;
pub const _ldiv_t = struct__ldiv_t;
pub const _heapinfo = struct__heapinfo;
pub const re_pattern_buffer = struct_re_pattern_buffer;
pub const _iobuf = struct__iobuf;
pub const _wfinddata32_t = struct__wfinddata32_t;
pub const _wfinddata32i64_t = struct__wfinddata32i64_t;
pub const _wfinddata64i32_t = struct__wfinddata64i32_t;
pub const _wfinddata64_t = struct__wfinddata64_t;
pub const _stat32 = struct__stat32;
pub const _stat32i64 = struct__stat32i64;
pub const _stat64i32 = struct__stat64i32;
pub const _stat64 = struct__stat64;
pub const tm = struct_tm;
pub const tnfa_transition = struct_tnfa_transition;
pub const tre_submatch_data = struct_tre_submatch_data;
pub const tnfa = struct_tnfa;
pub const tre_list = struct_tre_list;
pub const tre_mem_struct = struct_tre_mem_struct;
pub const tre_stack_item = union_tre_stack_item;
pub const tre_stack_rec = struct_tre_stack_rec;
pub const literals = struct_literals;
pub const neg = struct_neg;

extern fn @"llvm.va_start.p0"(*anyopaque) callconv(.c) void;
extern fn @"llvm.va_end.p0"(*anyopaque) callconv(.c) void;
