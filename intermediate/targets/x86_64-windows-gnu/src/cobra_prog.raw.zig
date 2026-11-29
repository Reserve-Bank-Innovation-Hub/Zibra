const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __zibra_goto([*c]const u8) void;
pub extern fn __zibra_label([*c]const u8) void;
pub extern fn __zibra_debugbreak() void;
pub extern fn __zibra_fastfail(c_uint) void;
pub const __builtin_va_list = [*c]u8;
pub const __gnuc_va_list = __builtin_va_list;
pub const va_list = __gnuc_va_list;
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:10:101: warning: cdecl calling convention ignored on inline function
pub inline fn __debugbreak() void {
    __zibra_debugbreak();
}
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:15:132: warning: cdecl calling convention ignored on inline function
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:185:105: warning: cdecl calling convention ignored on inline function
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:207:105: warning: cdecl calling convention ignored on inline function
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
pub extern fn _findfirst32i64(_Filename: [*c]const u8, _FindData: [*c]struct__finddata32i64_t) isize;
pub extern fn _findfirst64(_Filename: [*c]const u8, _FindData: [*c]struct___finddata64_t) isize;
pub extern fn _findfirst64i32(_Filename: [*c]const u8, _FindData: [*c]struct__finddata64i32_t) isize;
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
pub extern fn _sopen_s(_FileHandle: [*c]c_int, _Filename: [*c]const u8, _OpenFlag: c_int, _ShareFlag: c_int, _PermissionMode: c_int) errno_t;
pub extern fn _open(_Filename: [*c]const u8, _OpenFlag: c_int, ...) c_int;
pub extern fn _sopen(_Filename: [*c]const u8, _OpenFlag: c_int, _ShareFlag: c_int, ...) c_int;
pub extern fn _waccess(_Filename: [*c]const wchar_t, _AccessMode: c_int) c_int;
pub extern fn _waccess_s(_Filename: [*c]const wchar_t, _AccessMode: c_int) errno_t;
pub extern fn _wchmod(_Filename: [*c]const wchar_t, _Mode: c_int) c_int;
pub extern fn _wcreat(_Filename: [*c]const wchar_t, _PermissionMode: c_int) c_int;
pub extern fn _wfindfirst32(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata32_t) isize;
pub extern fn _wfindnext32(_FindHandle: isize, _FindData: [*c]struct__wfinddata32_t) c_int;
pub extern fn _wunlink(_Filename: [*c]const wchar_t) c_int;
pub extern fn _wrename(_OldFilename: [*c]const wchar_t, _NewFilename: [*c]const wchar_t) c_int;
pub extern fn _wmktemp(_TemplateName: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wmktemp_s(_TemplateName: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wfindfirst32i64(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata32i64_t) isize;
pub extern fn _wfindfirst64i32(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata64i32_t) isize;
pub extern fn _wfindfirst64(_Filename: [*c]const wchar_t, _FindData: [*c]struct__wfinddata64_t) isize;
pub extern fn _wfindnext32i64(_FindHandle: isize, _FindData: [*c]struct__wfinddata32i64_t) c_int;
pub extern fn _wfindnext64i32(_FindHandle: isize, _FindData: [*c]struct__wfinddata64i32_t) c_int;
pub extern fn _wfindnext64(_FindHandle: isize, _FindData: [*c]struct__wfinddata64_t) c_int;
pub extern fn _wsopen_s(_FileHandle: [*c]c_int, _Filename: [*c]const wchar_t, _OpenFlag: c_int, _ShareFlag: c_int, _PermissionFlag: c_int) errno_t;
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
pub extern fn __mingw_vsscanf(noalias _Str: [*c]const u8, noalias Format: [*c]const u8, argp: va_list) c_int;
pub extern fn __mingw_scanf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __mingw_vscanf(noalias Format: [*c]const u8, argp: va_list) c_int;
pub extern fn __mingw_fscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __mingw_vfscanf(noalias fp: [*c]FILE, noalias Format: [*c]const u8, argp: va_list) c_int;
pub extern fn __mingw_vsnprintf(noalias _DstBuf: [*c]u8, _MaxCount: usize, noalias _Format: [*c]const u8, _ArgList: va_list) c_int;
pub extern fn __mingw_snprintf(noalias s: [*c]u8, n: usize, noalias format: [*c]const u8, ...) c_int;
pub extern fn __mingw_printf(noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vprintf(noalias [*c]const u8, va_list) c_int;
pub extern fn __mingw_fprintf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vfprintf(noalias [*c]FILE, noalias [*c]const u8, va_list) c_int;
pub extern fn __mingw_sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vsprintf(noalias [*c]u8, noalias [*c]const u8, va_list) c_int;
pub extern fn __mingw_asprintf(noalias [*c][*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn __mingw_vasprintf(noalias [*c][*c]u8, noalias [*c]const u8, va_list) c_int;
pub extern fn __ms_sscanf(noalias _Src: [*c]const u8, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __ms_vsscanf(noalias _Str: [*c]const u8, noalias _Format: [*c]const u8, argp: va_list) c_int;
pub extern fn __ms_scanf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __ms_vscanf(noalias _Format: [*c]const u8, argp: va_list) c_int;
pub extern fn __ms_fscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn __ms_vfscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, argp: va_list) c_int;
pub extern fn __ms_printf(noalias [*c]const u8, ...) c_int;
pub extern fn __ms_vprintf(noalias [*c]const u8, va_list) c_int;
pub extern fn __ms_fprintf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn __ms_vfprintf(noalias [*c]FILE, noalias [*c]const u8, va_list) c_int;
pub extern fn __ms_sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn __ms_vsprintf(noalias [*c]u8, noalias [*c]const u8, va_list) c_int;
pub extern fn __ms_snprintf(noalias [*c]u8, usize, noalias [*c]const u8, ...) c_int;
pub extern fn __ms_vsnprintf(noalias [*c]u8, usize, noalias [*c]const u8, va_list) c_int;
pub extern fn __stdio_common_vsprintf(options: c_ulonglong, str: [*c]u8, len: usize, format: [*c]const u8, locale: _locale_t, valist: va_list) c_int;
pub extern fn __stdio_common_vfprintf(options: c_ulonglong, file: [*c]FILE, format: [*c]const u8, locale: _locale_t, valist: va_list) c_int;
pub extern fn __stdio_common_vsscanf(options: c_ulonglong, input: [*c]const u8, length: usize, format: [*c]const u8, locale: _locale_t, valist: va_list) c_int;
pub extern fn __stdio_common_vfscanf(options: c_ulonglong, file: [*c]FILE, format: [*c]const u8, locale: _locale_t, valist: va_list) c_int;
pub extern fn fprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn printf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias _Dest: [*c]u8, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn vfprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, _ArgList: va_list) c_int;
pub extern fn vprintf(noalias _Format: [*c]const u8, _ArgList: va_list) c_int;
pub extern fn vsprintf(noalias _Dest: [*c]u8, noalias _Format: [*c]const u8, _Args: va_list) c_int;
pub extern fn fscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn scanf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias _Src: [*c]const u8, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn vfscanf(__stream: [*c]FILE, __format: [*c]const u8, __local_argv: __builtin_va_list) c_int;
pub extern fn vsscanf(noalias __source: [*c]const u8, noalias __format: [*c]const u8, __local_argv: __builtin_va_list) c_int;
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
pub extern fn fread(noalias _DstBuf: ?*anyopaque, _ElementSize: usize, _Count: usize, noalias _File: [*c]FILE) usize;
pub extern fn freopen(noalias _Filename: [*c]const u8, noalias _Mode: [*c]const u8, noalias _File: [*c]FILE) [*c]FILE;
pub extern fn freopen64(noalias _Filename: [*c]const u8, noalias _Mode: [*c]const u8, noalias _File: [*c]FILE) [*c]FILE;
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
pub extern fn fwrite(noalias _Str: ?*const anyopaque, _Size: usize, _Count: usize, noalias _File: [*c]FILE) usize;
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
pub extern fn setvbuf(noalias _File: [*c]FILE, noalias _Buf: [*c]u8, _Mode: c_int, _Size: usize) c_int;
pub extern fn _scprintf(noalias _Format: [*c]const u8, ...) c_int;
pub extern fn _snscanf(noalias _Src: [*c]const u8, _MaxCount: usize, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn _vscprintf(noalias _Format: [*c]const u8, _ArgList: va_list) c_int;
pub extern fn tmpfile() [*c]FILE;
pub extern fn tmpfile64() [*c]FILE;
pub extern fn tmpnam(_Buffer: [*c]u8) [*c]u8;
pub extern fn ungetc(_Ch: c_int, _File: [*c]FILE) c_int;
pub extern fn _vsnprintf(noalias _Dest: [*c]u8, _Count: usize, noalias _Format: [*c]const u8, _Args: va_list) c_int;
pub extern fn _snprintf(noalias _Dest: [*c]u8, _Count: usize, noalias _Format: [*c]const u8, ...) c_int;
pub extern fn vsnprintf(noalias __stream: [*c]u8, __n: usize, noalias __format: [*c]const u8, __local_argv: va_list) c_int;
pub extern fn snprintf(noalias __stream: [*c]u8, __n: usize, noalias __format: [*c]const u8, ...) c_int;
pub extern fn _set_printf_count_output(_Value: c_int) c_int;
pub extern fn _get_printf_count_output() c_int;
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
pub extern fn __ms_swscanf(noalias _Src: [*c]const wchar_t, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __ms_vswscanf(noalias _Src: [*c]const wchar_t, noalias _Format: [*c]const wchar_t, va_list) c_int;
pub extern fn __ms_wscanf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __ms_vwscanf(noalias _Format: [*c]const wchar_t, va_list) c_int;
pub extern fn __ms_fwscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __ms_vfwscanf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, va_list) c_int;
pub extern fn __ms_fwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __ms_wprintf(noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn __ms_vfwprintf(noalias _File: [*c]FILE, noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn __ms_vwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn __ms_swprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, ...) c_int;
pub extern fn __ms_vswprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, va_list) c_int;
pub extern fn __ms_snwprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, ...) c_int;
pub extern fn __ms_vsnwprintf(noalias [*c]wchar_t, usize, noalias [*c]const wchar_t, va_list) c_int;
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
pub extern fn snwprintf(noalias s: [*c]wchar_t, n: usize, noalias format: [*c]const wchar_t, ...) c_int;
pub extern fn vsnwprintf(noalias s: [*c]wchar_t, n: usize, noalias format: [*c]const wchar_t, arg: va_list) c_int;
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
pub extern fn _vscwprintf(noalias _Format: [*c]const wchar_t, _ArgList: va_list) c_int;
pub extern fn _swprintf(noalias _Dest: [*c]wchar_t, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn _vswprintf(noalias _Dest: [*c]wchar_t, noalias _Format: [*c]const wchar_t, _Args: va_list) c_int;
pub extern fn _wtempnam(_Directory: [*c]const wchar_t, _FilePrefix: [*c]const wchar_t) [*c]wchar_t;
pub extern fn _snwscanf(noalias _Src: [*c]const wchar_t, _MaxCount: usize, noalias _Format: [*c]const wchar_t, ...) c_int;
pub extern fn _wfdopen(_FileHandle: c_int, _Mode: [*c]const wchar_t) [*c]FILE;
pub extern fn _wfopen(noalias _Filename: [*c]const wchar_t, noalias _Mode: [*c]const wchar_t) [*c]FILE;
pub extern fn _wfreopen(noalias _Filename: [*c]const wchar_t, noalias _Mode: [*c]const wchar_t, noalias _OldFile: [*c]FILE) [*c]FILE;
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
pub extern fn _fread_nolock(noalias _DstBuf: ?*anyopaque, _ElementSize: usize, _Count: usize, noalias _File: [*c]FILE) usize;
pub extern fn _fseek_nolock(_File: [*c]FILE, _Offset: c_long, _Origin: c_int) c_int;
pub extern fn _ftell_nolock(_File: [*c]FILE) c_long;
pub extern fn _fseeki64_nolock(_File: [*c]FILE, _Offset: c_longlong, _Origin: c_int) c_int;
pub extern fn _ftelli64_nolock(_File: [*c]FILE) c_longlong;
pub extern fn _fwrite_nolock(noalias _DstBuf: ?*const anyopaque, _Size: usize, _Count: usize, noalias _File: [*c]FILE) usize;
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
pub extern fn __mingw_str_wide_utf8(wptr: [*c]const wchar_t, mbptr: [*c][*c]u8, buflen: [*c]usize) c_int;
pub extern fn __mingw_str_utf8_wide(mbptr: [*c]const u8, wptr: [*c][*c]wchar_t, buflen: [*c]usize) c_int;
pub extern fn __mingw_str_free(ptr: ?*anyopaque) void;
pub extern fn _wspawnl(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnle(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnlp(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnlpe(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wspawnv(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnve(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnvp(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wspawnvpe(_Mode: c_int, _Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub extern fn _spawnv(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8) isize;
pub extern fn _spawnve(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8, _Env: [*c]const [*c]const u8) isize;
pub extern fn _spawnvp(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8) isize;
pub extern fn _spawnvpe(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8, _Env: [*c]const [*c]const u8) isize;
pub extern fn clearerr_s(_File: [*c]FILE) errno_t;
pub extern fn fread_s(_DstBuf: ?*anyopaque, _DstSize: usize, _ElementSize: usize, _Count: usize, _File: [*c]FILE) usize;
pub extern fn __stdio_common_vsprintf_s(_Options: c_ulonglong, _Str: [*c]u8, _Len: usize, _Format: [*c]const u8, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vsprintf_p(_Options: c_ulonglong, _Str: [*c]u8, _Len: usize, _Format: [*c]const u8, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vsnprintf_s(_Options: c_ulonglong, _Str: [*c]u8, _Len: usize, _MaxCount: usize, _Format: [*c]const u8, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vfprintf_s(_Options: c_ulonglong, _File: [*c]FILE, _Format: [*c]const u8, _Locale: _locale_t, _ArgList: va_list) c_int;
pub extern fn __stdio_common_vfprintf_p(_Options: c_ulonglong, _File: [*c]FILE, _Format: [*c]const u8, _Locale: _locale_t, _ArgList: va_list) c_int;
pub fn _vfscanf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub fn vfscanf_s(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfscanf_s_l(_File, _Format, null, _ArgList);
}
pub fn _vscanf_s_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _fscanf_s_l(_File: [*c]FILE, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__fscanf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn fscanf_s(_File: [*c]FILE, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va_fscanf_s(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _scanf_s_l(_Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__scanf_s_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn scanf_s(_Format: [*c]const u8, ...) c_int;
pub fn __zibra_va_scanf_s(arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vfscanf_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub fn _vscanf_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfscanf_l(__acrt_iob_func(0), _Format, _Locale, _ArgList);
}
pub extern fn _fscanf_l(_File: [*c]FILE, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__fscanf_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _scanf_l(_Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__scanf_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsscanf_s_l(arg__Src: [*c]const u8, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsscanf(1, _Src, @bitCast(@as(c_longlong, -@as(c_int, 1))), _Format, _Locale, _ArgList);
}
pub fn vsscanf_s(arg__Src: [*c]const u8, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsscanf_s_l(_Src, _Format, null, _ArgList);
}
pub extern fn _sscanf_s_l(_Src: [*c]const u8, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__sscanf_s_l(arg__Src: [*c]const u8, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn sscanf_s(_Src: [*c]const u8, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va_sscanf_s(arg__Src: [*c]const u8, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsscanf_l(arg__Src: [*c]const u8, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Src = arg__Src;
    _ = &_Src;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsscanf(0, _Src, @bitCast(@as(c_longlong, -@as(c_int, 1))), _Format, _Locale, _ArgList);
}
pub extern fn _sscanf_l(_Src: [*c]const u8, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__sscanf_l(arg__Src: [*c]const u8, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _snscanf_s_l(_Src: [*c]const u8, _MaxCount: usize, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__snscanf_s_l(arg__Src: [*c]const u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _snscanf_s(_Src: [*c]const u8, _MaxCount: usize, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va__snscanf_s(arg__Src: [*c]const u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _snscanf_l(_Src: [*c]const u8, _MaxCount: usize, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__snscanf_l(arg__Src: [*c]const u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vfprintf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfprintf_s(__local_stdio_printf_options().*, _File, _Format, _Locale, _ArgList);
}
pub fn vfprintf_s(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_s_l(_File, _Format, null, _ArgList);
}
pub fn _vprintf_s_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _fprintf_s_l(_File: [*c]FILE, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__fprintf_s_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _printf_s_l(_Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__printf_s_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn fprintf_s(_File: [*c]FILE, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va_fprintf_s(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn printf_s(_Format: [*c]const u8, ...) c_int;
pub fn __zibra_va_printf_s(arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsnprintf_c_l(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vsprintf(__local_stdio_printf_options().*, _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _vsnprintf_c(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _snprintf_c_l(_DstBuf: [*c]u8, _MaxCount: usize, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__snprintf_c_l(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _snprintf_c(_DstBuf: [*c]u8, _MaxCount: usize, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va__snprintf_c(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsnprintf_s_l(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vsnprintf_s(__local_stdio_printf_options().*, _DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn vsnprintf_s(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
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
pub fn _vsnprintf_s(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _snprintf_s_l(_DstBuf: [*c]u8, _DstSize: usize, _MaxCount: usize, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__snprintf_s_l(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _snprintf_s(_DstBuf: [*c]u8, _DstSize: usize, _MaxCount: usize, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va__snprintf_s(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__MaxCount: usize, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsprintf_s_l(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vsprintf_s(__local_stdio_printf_options().*, _DstBuf, _DstSize, _Format, _Locale, _ArgList);
}
pub fn vsprintf_s(arg__DstBuf: [*c]u8, arg__Size: usize, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _sprintf_s_l(_DstBuf: [*c]u8, _DstSize: usize, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__sprintf_s_l(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn sprintf_s(_DstBuf: [*c]u8, _DstSize: usize, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va_sprintf_s(arg__DstBuf: [*c]u8, arg__DstSize: usize, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vfprintf_p_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfprintf_p(__local_stdio_printf_options().*, _File, _Format, _Locale, _ArgList);
}
pub fn _vfprintf_p(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_p_l(_File, _Format, null, _ArgList);
}
pub fn _vprintf_p_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _fprintf_p_l(_File: [*c]FILE, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__fprintf_p_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
    _Ret = __stdio_common_vfprintf_p(__local_stdio_printf_options().*, _File, _Format, _Locale, _ArgList);
    _ = @as(c_int, 0);
    return _Ret;
}
pub extern fn _fprintf_p(_File: [*c]FILE, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va__fprintf_p(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _printf_p_l(_Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__printf_p_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _printf_p(_Format: [*c]const u8, ...) c_int;
pub fn __zibra_va__printf_p(arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsprintf_p_l(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
    return __stdio_common_vsprintf_p(__local_stdio_printf_options().*, _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
}
pub fn _vsprintf_p(arg__Dst: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _sprintf_p_l(_DstBuf: [*c]u8, _MaxCount: usize, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__sprintf_p_l(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _sprintf_p(_Dst: [*c]u8, _MaxCount: usize, _Format: [*c]const u8, ...) c_int;
pub fn __zibra_va__sprintf_p(arg__Dst: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vscprintf_p_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _scprintf_p_l(_Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__scprintf_p_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _scprintf_p(_Format: [*c]const u8, ...) c_int;
pub fn __zibra_va__scprintf_p(arg__Format: [*c]const u8, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vfprintf_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _File = arg__File;
    _ = &_File;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vfprintf(__local_stdio_printf_options().*, _File, _Format, _Locale, _ArgList);
}
pub fn _vprintf_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vfprintf_l(__acrt_iob_func(1), _Format, _Locale, _ArgList);
}
pub extern fn _fprintf_l(_File: [*c]FILE, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__fprintf_l(arg__File: [*c]FILE, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn _printf_l(_Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__printf_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsnprintf_l(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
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
pub extern fn _snprintf_l(_DstBuf: [*c]u8, _MaxCount: usize, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__snprintf_l(arg__DstBuf: [*c]u8, arg__MaxCount: usize, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vsprintf_l(arg__DstBuf: [*c]u8, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _DstBuf = arg__DstBuf;
    _ = &_DstBuf;
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return _vsnprintf_l(_DstBuf, @bitCast(@as(c_longlong, -@as(c_int, 1))), _Format, _Locale, _ArgList);
}
pub extern fn _sprintf_l(_DstBuf: [*c]u8, _Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__sprintf_l(arg__DstBuf: [*c]u8, arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub fn _vscprintf_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg__ArgList: va_list) callconv(.c) c_int {
    var _Format = arg__Format;
    _ = &_Format;
    var _Locale = arg__Locale;
    _ = &_Locale;
    var _ArgList = arg__ArgList;
    _ = &_ArgList;
    return __stdio_common_vsprintf(2, null, 0, _Format, _Locale, _ArgList);
}
pub extern fn _scprintf_l(_Format: [*c]const u8, _Locale: _locale_t, ...) c_int;
pub fn __zibra_va__scprintf_l(arg__Format: [*c]const u8, arg__Locale: _locale_t, arg___zibra_incoming_varargs: __builtin_va_list) callconv(.c) c_int {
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
pub extern fn freopen_s(_File: [*c][*c]FILE, _Filename: [*c]const u8, _Mode: [*c]const u8, _Stream: [*c]FILE) errno_t;
pub extern fn gets_s([*c]u8, rsize_t) [*c]u8;
pub extern fn tmpfile_s(_File: [*c][*c]FILE) errno_t;
pub extern fn tmpnam_s([*c]u8, rsize_t) errno_t;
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
pub extern fn _fwscanf_s_l(_File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn fwscanf_s(_File: [*c]FILE, _Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn _wscanf_s_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn wscanf_s(_Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn _swscanf_s_l(_Src: [*c]const wchar_t, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn swscanf_s(_Src: [*c]const wchar_t, _Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn _snwscanf_s_l(_Src: [*c]const wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn _snwscanf_s(_Src: [*c]const wchar_t, _MaxCount: usize, _Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn _fwprintf_s_l(_File: [*c]FILE, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn _wprintf_s_l(_Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn fwprintf_s(_File: [*c]FILE, _Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn wprintf_s(_Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn _swprintf_s_l(_DstBuf: [*c]wchar_t, _DstSize: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn swprintf_s(_DstBuf: [*c]wchar_t, _DstSize: usize, _Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn _snwprintf_s_l(_DstBuf: [*c]wchar_t, _DstSize: usize, _MaxCount: usize, _Format: [*c]const wchar_t, _Locale: _locale_t, ...) c_int;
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
pub extern fn _snwprintf_s(_DstBuf: [*c]wchar_t, _DstSize: usize, _MaxCount: usize, _Format: [*c]const wchar_t, ...) c_int;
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
pub extern fn _fread_nolock_s(_DstBuf: ?*anyopaque, _DstSize: usize, _ElementSize: usize, _Count: usize, _File: [*c]FILE) usize;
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:1684:108: warning: cdecl calling convention ignored on inline function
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
pub extern fn _rotl64(_Val: c_ulonglong, _Shift: c_int) c_ulonglong;
pub extern fn _rotr64(Value: c_ulonglong, Shift: c_int) c_ulonglong;
pub extern fn _rotr(_Val: c_uint, _Shift: c_int) c_uint;
pub extern fn _rotl(_Val: c_uint, _Shift: c_int) c_uint;
pub extern fn _searchenv(_Filename: [*c]const u8, _EnvVar: [*c]const u8, _ResultPath: [*c]u8) void;
pub extern fn _splitpath(_FullPath: [*c]const u8, _Drive: [*c]u8, _Dir: [*c]u8, _Filename: [*c]u8, _Ext: [*c]u8) void;
pub extern fn _swab(_Buf1: [*c]u8, _Buf2: [*c]u8, _SizeInBytes: c_int) void;
pub extern fn _wfullpath(_FullPath: [*c]wchar_t, _Path: [*c]const wchar_t, _SizeInWords: usize) [*c]wchar_t;
pub extern fn _wmakepath(_ResultPath: [*c]wchar_t, _Drive: [*c]const wchar_t, _Dir: [*c]const wchar_t, _Filename: [*c]const wchar_t, _Ext: [*c]const wchar_t) void;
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
pub extern fn _beginthread(_StartAddress: _beginthread_proc_type, _StackSize: c_uint, _ArgList: ?*anyopaque) usize;
pub extern fn _endthread() noreturn;
pub extern fn _beginthreadex(_Security: ?*anyopaque, _StackSize: c_uint, _StartAddress: _beginthreadex_proc_type, _ArgList: ?*anyopaque, _InitFlag: c_uint, _ThrdAddr: [*c]c_uint) usize;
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
pub extern fn _execve(_Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8, _Env: [*c]const [*c]const u8) isize;
pub extern fn _execvp(_Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8) isize;
pub extern fn _execvpe(_Filename: [*c]const u8, _ArgList: [*c]const [*c]const u8, _Env: [*c]const [*c]const u8) isize;
pub extern fn _spawnl(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _spawnle(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _spawnlp(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _spawnlpe(_Mode: c_int, _Filename: [*c]const u8, _ArgList: [*c]const u8, ...) isize;
pub extern fn _wexecl(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexecle(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexeclp(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexeclpe(_Filename: [*c]const wchar_t, _ArgList: [*c]const wchar_t, ...) isize;
pub extern fn _wexecv(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecve(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecvp(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t) isize;
pub extern fn _wexecvpe(_Filename: [*c]const wchar_t, _ArgList: [*c]const [*c]const wchar_t, _Env: [*c]const [*c]const wchar_t) isize;
pub extern fn _loaddll(_Filename: [*c]u8) isize;
pub extern fn _unloaddll(_Handle: isize) c_int;
pub extern fn _getdllprocaddr(_Handle: isize, _ProcedureName: [*c]u8, _Ordinal: isize) ?*const fn () callconv(.c) c_int;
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
pub extern fn execve(_Filename: [*c]const u8, _ArgList: [*c]const [*c]u8, _Env: [*c]const [*c]u8) c_int;
pub extern fn execvp(_Filename: [*c]const u8, _ArgList: [*c]const [*c]u8) c_int;
pub extern fn execvpe(_Filename: [*c]const u8, _ArgList: [*c]const [*c]u8, _Env: [*c]const [*c]u8) c_int;
pub extern fn spawnv(c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]u8) isize;
pub extern fn spawnve(c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]u8, _Env: [*c]const [*c]u8) isize;
pub extern fn spawnvp(c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]u8) isize;
pub extern fn spawnvpe(c_int, _Filename: [*c]const u8, _ArgList: [*c]const [*c]u8, _Env: [*c]const [*c]u8) isize;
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
pub extern fn ftime([*c]struct_timeb) c_int;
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
pub extern fn _get_tzname(_ReturnValue: [*c]usize, _Buffer: [*c]u8, _SizeInBytes: usize, _Index: c_int) errno_t;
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
pub extern fn strftime(noalias _Buf: [*c]u8, _SizeInBytes: usize, noalias _Format: [*c]const u8, noalias _Tm: [*c]const struct_tm) usize;
pub extern fn _strftime_l(noalias _Buf: [*c]u8, _Max_size: usize, noalias _Format: [*c]const u8, noalias _Tm: [*c]const struct_tm, _Locale: _locale_t) usize;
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
pub extern fn _wctime32_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _Time: [*c]const __time32_t) errno_t;
pub extern fn wcsftime(noalias _Buf: [*c]wchar_t, _SizeInWords: usize, noalias _Format: [*c]const wchar_t, noalias _Tm: [*c]const struct_tm) usize;
pub extern fn _wcsftime_l(noalias _Buf: [*c]wchar_t, _SizeInWords: usize, noalias _Format: [*c]const wchar_t, noalias _Tm: [*c]const struct_tm, _Locale: _locale_t) usize;
pub extern fn _wstrdate(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wstrdate_s(_Buf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wstrtime(_Buffer: [*c]wchar_t) [*c]wchar_t;
pub extern fn _wstrtime_s(_Buf: [*c]wchar_t, _SizeInWords: usize) errno_t;
pub extern fn _wctime64(_Time: [*c]const __time64_t) [*c]wchar_t;
pub extern fn _wctime64_s(_Buf: [*c]wchar_t, _SizeInWords: usize, _Time: [*c]const __time64_t) errno_t;
pub extern fn _wctime(_Time: [*c]const time_t) [*c]wchar_t;
pub extern fn _wctime_s(_Buffer: [*c]wchar_t, _SizeInWords: usize, _Time: [*c]const time_t) errno_t;
pub extern fn time(_Time: [*c]time_t) time_t;
pub extern fn timespec_get(_Ts: [*c]struct_timespec, _Base: c_int) c_int;
pub extern fn difftime(_Time1: time_t, _Time2: time_t) f64;
pub extern fn localtime(_Time: [*c]const time_t) [*c]struct_tm;
pub extern fn localtime_s(_Tm: [*c]struct_tm, _Time: [*c]const time_t) errno_t;
pub extern fn gmtime(_Time: [*c]const time_t) [*c]struct_tm;
pub extern fn gmtime_s(_Tm: [*c]struct_tm, _Time: [*c]const time_t) errno_t;
pub extern fn ctime(_Time: [*c]const time_t) [*c]u8;
pub extern fn ctime_s(_Buf: [*c]u8, _SizeInBytes: usize, _Time: [*c]const time_t) errno_t;
pub extern fn mktime(_Tm: [*c]struct_tm) time_t;
pub extern fn _mkgmtime(_Tm: [*c]struct_tm) time_t;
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
pub extern fn nanosleep32(request: [*c]const struct__timespec32, remain: [*c]struct__timespec32) c_int;
pub extern fn nanosleep64(request: [*c]const struct__timespec64, remain: [*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2298:85: warning: cdecl calling convention ignored on inline function
pub inline fn nanosleep(arg_request: [*c]const struct_timespec, arg_remain: [*c]struct_timespec) c_int {
    var request = arg_request;
    _ = &request;
    var remain = arg_remain;
    _ = &remain;
    return nanosleep64(@ptrCast(@alignCast(request)), @ptrCast(@alignCast(remain)));
}
pub extern fn clock_nanosleep32(clock_id: clockid_t, flags: c_int, request: [*c]const struct__timespec32, remain: [*c]struct__timespec32) c_int;
pub extern fn clock_nanosleep64(clock_id: clockid_t, flags: c_int, request: [*c]const struct__timespec64, remain: [*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2304:85: warning: cdecl calling convention ignored on inline function
pub inline fn clock_nanosleep(arg_clock_id: clockid_t, arg_flags: c_int, arg_request: [*c]const struct_timespec, arg_remain: [*c]struct_timespec) c_int {
    var clock_id = arg_clock_id;
    _ = &clock_id;
    var flags = arg_flags;
    _ = &flags;
    var request = arg_request;
    _ = &request;
    var remain = arg_remain;
    _ = &remain;
    return clock_nanosleep64(clock_id, flags, @ptrCast(@alignCast(request)), @ptrCast(@alignCast(remain)));
}
pub extern fn clock_getres32(clock_id: clockid_t, res: [*c]struct__timespec32) c_int;
pub extern fn clock_getres64(clock_id: clockid_t, res: [*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2310:85: warning: cdecl calling convention ignored on inline function
pub inline fn clock_getres(arg_clock_id: clockid_t, arg_res: [*c]struct_timespec) c_int {
    var clock_id = arg_clock_id;
    _ = &clock_id;
    var res = arg_res;
    _ = &res;
    return clock_getres64(clock_id, @ptrCast(@alignCast(res)));
}
pub extern fn clock_gettime32(clock_id: clockid_t, tp: [*c]struct__timespec32) c_int;
pub extern fn clock_gettime64(clock_id: clockid_t, tp: [*c]struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2316:85: warning: cdecl calling convention ignored on inline function
pub inline fn clock_gettime(arg_clock_id: clockid_t, arg_tp: [*c]struct_timespec) c_int {
    var clock_id = arg_clock_id;
    _ = &clock_id;
    var tp = arg_tp;
    _ = &tp;
    return clock_gettime64(clock_id, @ptrCast(@alignCast(tp)));
}
pub extern fn clock_settime32(clock_id: clockid_t, tp: [*c]const struct__timespec32) c_int;
pub extern fn clock_settime64(clock_id: clockid_t, tp: [*c]const struct__timespec64) c_int;
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:2322:85: warning: cdecl calling convention ignored on inline function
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
pub extern fn pthread_attr_setschedparam(attr: [*c]pthread_attr_t, param: [*c]const struct_sched_param) c_int;
pub extern fn pthread_attr_getschedparam(attr: [*c]const pthread_attr_t, param: [*c]struct_sched_param) c_int;
pub extern fn pthread_getschedparam(thread: pthread_t, pol: [*c]c_int, param: [*c]struct_sched_param) c_int;
pub extern fn pthread_setschedparam(thread: pthread_t, pol: c_int, param: [*c]const struct_sched_param) c_int;
pub extern fn pthread_attr_setschedpolicy(attr: [*c]pthread_attr_t, pol: c_int) c_int;
pub extern fn pthread_attr_getschedpolicy(attr: [*c]const pthread_attr_t, pol: [*c]c_int) c_int;
pub const pthread_spinlock_t = isize;
pub const pthread_mutex_t = isize;
pub const pthread_cond_t = isize;
pub const pthread_rwlock_t = isize;
pub const pthread_barrier_t = ?*anyopaque;
pub extern var _pthread_key_dest: [*c]?*const fn (?*anyopaque) callconv(.c) void;
pub extern fn pthread_key_create(key: [*c]pthread_key_t, dest: ?*const fn (?*anyopaque) callconv(.c) void) c_int;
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
pub extern fn pthread_create(th: [*c]pthread_t, attr: [*c]const pthread_attr_t, func: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque, arg: ?*anyopaque) c_int;
pub extern fn pthread_join(t: pthread_t, res: [*c]?*anyopaque) c_int;
pub extern fn pthread_detach(t: pthread_t) c_int;
pub extern fn pthread_setname_np(thread: pthread_t, name: [*c]const u8) c_int;
pub extern fn pthread_getname_np(thread: pthread_t, name: [*c]u8, len: usize) c_int;
pub extern fn pthread_rwlock_init(rwlock_: [*c]pthread_rwlock_t, attr: [*c]const pthread_rwlockattr_t) c_int;
pub extern fn pthread_rwlock_wrlock(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedwrlock32(rwlock: [*c]pthread_rwlock_t, ts: [*c]const struct__timespec32) c_int;
pub extern fn pthread_rwlock_timedwrlock64(rwlock: [*c]pthread_rwlock_t, ts: [*c]const struct__timespec64) c_int;
pub inline fn pthread_rwlock_timedwrlock(arg_rwlock: [*c]pthread_rwlock_t, arg_ts: [*c]const struct_timespec) c_int {
    var rwlock = arg_rwlock;
    _ = &rwlock;
    var ts = arg_ts;
    _ = &ts;
    return pthread_rwlock_timedwrlock64(rwlock, @ptrCast(@alignCast(ts)));
}
pub extern fn pthread_rwlock_rdlock(l: [*c]pthread_rwlock_t) c_int;
pub extern fn pthread_rwlock_timedrdlock32(l: [*c]pthread_rwlock_t, ts: [*c]const struct__timespec32) c_int;
pub extern fn pthread_rwlock_timedrdlock64(l: [*c]pthread_rwlock_t, ts: [*c]const struct__timespec64) c_int;
pub inline fn pthread_rwlock_timedrdlock(arg_l: [*c]pthread_rwlock_t, arg_ts: [*c]const struct_timespec) c_int {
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
pub extern fn pthread_cond_timedwait32(cv: [*c]pthread_cond_t, external_mutex: [*c]pthread_mutex_t, t: [*c]const struct__timespec32) c_int;
pub extern fn pthread_cond_timedwait64(cv: [*c]pthread_cond_t, external_mutex: [*c]pthread_mutex_t, t: [*c]const struct__timespec64) c_int;
pub inline fn pthread_cond_timedwait(arg_cv: [*c]pthread_cond_t, arg_external_mutex: [*c]pthread_mutex_t, arg_t: [*c]const struct_timespec) c_int {
    var cv = arg_cv;
    _ = &cv;
    var external_mutex = arg_external_mutex;
    _ = &external_mutex;
    var t = arg_t;
    _ = &t;
    return pthread_cond_timedwait64(cv, external_mutex, @ptrCast(@alignCast(t)));
}
pub extern fn pthread_cond_timedwait32_relative_np(cv: [*c]pthread_cond_t, external_mutex: [*c]pthread_mutex_t, t: [*c]const struct__timespec32) c_int;
pub extern fn pthread_cond_timedwait64_relative_np(cv: [*c]pthread_cond_t, external_mutex: [*c]pthread_mutex_t, t: [*c]const struct__timespec64) c_int;
pub inline fn pthread_cond_timedwait_relative_np(arg_cv: [*c]pthread_cond_t, arg_external_mutex: [*c]pthread_mutex_t, arg_t: [*c]const struct_timespec) c_int {
    var cv = arg_cv;
    _ = &cv;
    var external_mutex = arg_external_mutex;
    _ = &external_mutex;
    var t = arg_t;
    _ = &t;
    return pthread_cond_timedwait64_relative_np(cv, external_mutex, @ptrCast(@alignCast(t)));
}
pub extern fn pthread_mutex_lock(m: [*c]pthread_mutex_t) c_int;
pub extern fn pthread_mutex_timedlock32(m: [*c]pthread_mutex_t, ts: [*c]const struct__timespec32) c_int;
pub extern fn pthread_mutex_timedlock64(m: [*c]pthread_mutex_t, ts: [*c]const struct__timespec64) c_int;
pub inline fn pthread_mutex_timedlock(arg_m: [*c]pthread_mutex_t, arg_ts: [*c]const struct_timespec) c_int {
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
pub extern fn pthread_barrier_init(b: [*c]pthread_barrier_t, attr: ?*const anyopaque, count: c_uint) c_int;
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
pub extern fn pthread_attr_getstack(attr: [*c]const pthread_attr_t, stack: [*c]?*anyopaque, size: [*c]usize) c_int;
pub extern fn pthread_attr_setstack(attr: [*c]pthread_attr_t, stack: ?*anyopaque, size: usize) c_int;
pub extern fn pthread_attr_getstackaddr(attr: [*c]const pthread_attr_t, stack: [*c]?*anyopaque) c_int;
pub extern fn pthread_attr_setstackaddr(attr: [*c]pthread_attr_t, stack: ?*anyopaque) c_int;
pub extern fn pthread_attr_getstacksize(attr: [*c]const pthread_attr_t, size: [*c]usize) c_int;
pub extern fn pthread_attr_setstacksize(attr: [*c]pthread_attr_t, size: usize) c_int;
pub extern fn pthread_mutexattr_init(a: [*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_destroy(a: [*c]pthread_mutexattr_t) c_int;
pub extern fn pthread_mutexattr_gettype(a: [*c]const pthread_mutexattr_t, @"type": [*c]c_int) c_int;
pub extern fn pthread_mutexattr_settype(a: [*c]pthread_mutexattr_t, @"type": c_int) c_int;
pub extern fn pthread_mutexattr_getpshared(a: [*c]const pthread_mutexattr_t, @"type": [*c]c_int) c_int;
pub extern fn pthread_mutexattr_setpshared(a: [*c]pthread_mutexattr_t, @"type": c_int) c_int;
pub extern fn pthread_mutexattr_getprotocol(a: [*c]const pthread_mutexattr_t, @"type": [*c]c_int) c_int;
pub extern fn pthread_mutexattr_setprotocol(a: [*c]pthread_mutexattr_t, @"type": c_int) c_int;
pub extern fn pthread_mutexattr_getprioceiling(a: [*c]const pthread_mutexattr_t, prio: [*c]c_int) c_int;
pub extern fn pthread_mutexattr_setprioceiling(a: [*c]pthread_mutexattr_t, prio: c_int) c_int;
pub extern fn pthread_getconcurrency() c_int;
pub extern fn pthread_setconcurrency(new_level: c_int) c_int;
pub extern fn pthread_condattr_destroy(a: [*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_init(a: [*c]pthread_condattr_t) c_int;
pub extern fn pthread_condattr_getpshared(a: [*c]const pthread_condattr_t, s: [*c]c_int) c_int;
pub extern fn pthread_condattr_setpshared(a: [*c]pthread_condattr_t, s: c_int) c_int;
pub extern fn pthread_condattr_getclock(attr: [*c]const pthread_condattr_t, clock_id: [*c]clockid_t) c_int;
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
pub extern fn regexec(noalias [*c]const regex_t, noalias [*c]const u8, usize, noalias [*c]regmatch_t, c_int) c_int;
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
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:3000:11: warning: struct demoted to opaque type - has bitfield
const struct_unnamed_2 = opaque {};
// intermediate/targets/x86_64-windows-gnu/src/cobra_prog.c:3003:7: warning: union demoted to opaque type - has opaque field
pub const union___mingw_ldbl_type_t = opaque {};
pub const __mingw_ldbl_type_t = union___mingw_ldbl_type_t;
pub extern var __imp__HUGE: [*c]f64;
pub extern fn __mingw_raise_matherr(typ: c_int, name: [*c]const u8, a1: f64, a2: f64, rslt: f64) void;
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
pub extern fn incr_aname_el(p: [*c]Lextok, ts: [*c]Rtype, tp: c_int, rv: [*c]Rtype, ix: c_int) c_int;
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
    @constCast("0"),
    @constCast("1"),
    @constCast("2"),
    @constCast("3"),
    @constCast("4"),
    @constCast("5"),
    @constCast("6"),
    @constCast("7"),
    @constCast("8"),
    @constCast("9"),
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
pub fn yy_symbol_value_print(arg_yyo: [*c]FILE, arg_yykind: yysymbol_kind_t, yyvaluep: [*c]const Lexptr) callconv(.c) void {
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
pub fn yy_symbol_print(arg_yyo: [*c]FILE, arg_yykind: yysymbol_kind_t, yyvaluep: [*c]const Lexptr) callconv(.c) void {
    var yyo = arg_yyo;
    _ = &yyo;
    var yykind = arg_yykind;
    _ = &yykind;
    _ = &yyvaluep;
    _ = fprintf(yyo, "%s %s (", if (yykind < @as(c_int, 146)) @constCast("token") else @constCast("nterm"), yysymbol_name(yykind));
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
pub fn yy_reduce_print(arg_yyssp: [*c]yy_state_t, arg_yyvsp: [*c]Lexptr, arg_yyrule: c_int) callconv(.c) void {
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
    _ = fprintf(__acrt_iob_func(2), "Reducing stack by rule %d (line %d):\n", yyrule - @as(c_int, 1), yylno);
    {
        yyi = 0;
        while (yyi < yynrhs) : (yyi += 1) {
            _ = fprintf(__acrt_iob_func(2), "   $%d = ", yyi + @as(c_int, 1));
            yy_symbol_print(__acrt_iob_func(2), @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(@as(c_int, yyssp[@bitCast(@as(isize, @intCast((yyi + @as(c_int, 1)) - yynrhs)))]))))]), &yyvsp[@bitCast(@as(isize, @intCast((yyi + @as(c_int, 1)) - yynrhs)))]);
            _ = fprintf(__acrt_iob_func(2), "\n");
        }
    }
}
pub export var xxdebug: c_int = 0;
pub fn yydestruct(arg_yymsg: [*c]const u8, arg_yykind: yysymbol_kind_t, arg_yyvaluep: [*c]Lexptr) callconv(.c) void {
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
    var yystate: yy_state_fast_t = 0;
    _ = &yystate;
    var yyerrstatus: c_int = 0;
    _ = &yyerrstatus;
    var yystacksize: c_longlong = 200;
    _ = &yystacksize;
    var yyssa: [200]yy_state_t = undefined;
    _ = &yyssa;
    var yyss: [*c]yy_state_t = @ptrCast(@alignCast(&yyssa));
    _ = &yyss;
    var yyssp: [*c]yy_state_t = yyss;
    _ = &yyssp;
    var yyvsa: [200]Lexptr = undefined;
    _ = &yyvsa;
    var yyvs: [*c]Lexptr = @ptrCast(@alignCast(&yyvsa));
    _ = &yyvs;
    var yyvsp: [*c]Lexptr = yyvs;
    _ = &yyvsp;
    var yyn: c_int = undefined;
    _ = &yyn;
    var yyresult: c_int = undefined;
    _ = &yyresult;
    var yytoken: yysymbol_kind_t = YYSYMBOL_YYEMPTY;
    _ = &yytoken;
    var yyval: Lexptr = undefined;
    _ = &yyval;
    var yylen: c_int = 0;
    _ = &yylen;
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__acrt_iob_func(2), "Starting parse\n");
        }
        if (!false) break;
    }
    xxchar = -@as(c_int, 2);
    __zibra_goto("yysetstate");
    __zibra_label("yynewstate");
    yyssp += 1;
    __zibra_label("yysetstate");
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__acrt_iob_func(2), "Entering state %d\n", yystate);
        }
        if (!false) break;
    }
    _ = false and ((@as(c_int, 0) <= yystate) and (yystate < @as(c_int, 465)));
    yyssp.* = @as(yy_state_t, @truncate(yystate));
    while (true) {
        if (xxdebug != 0) {
            yy_stack_print(yyss, yyssp);
        }
        if (!false) break;
    }
    if (((yyss + @as(usize, @bitCast(@as(isize, @intCast(yystacksize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))) <= yyssp) {
        var yysize: c_longlong = @divExact(@as(c_longlong, @bitCast(@intFromPtr(yyssp) -% @intFromPtr(yyss))), @sizeOf(yy_state_t)) + @as(c_longlong, 1);
        _ = &yysize;
        if (@as(c_longlong, 32000) <= yystacksize) {
            __zibra_goto("yyexhaustedlab");
        }
        yystacksize *= 2;
        if (@as(c_longlong, 32000) < yystacksize) {
            yystacksize = 32000;
        }
        {
            var yyss1: [*c]yy_state_t = yyss;
            _ = &yyss1;
            var yyptr: [*c]union_yyalloc = @as([*c]union_yyalloc, @ptrCast(@alignCast(malloc(@as(c_ulonglong, @bitCast(@as(c_longlong, (yystacksize * (@as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(yy_state_t))))) + @as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(Lexptr))))))) + (@as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(union_yyalloc))))) - @as(c_longlong, 1)))))))));
            _ = &yyptr;
            if (!(yyptr != null)) {
                __zibra_goto("yyexhaustedlab");
            }
            while (true) {
                var yynewbytes: c_longlong = undefined;
                _ = &yynewbytes;
                _ = __builtin.memcpy(@as(?*anyopaque, @ptrCast(@alignCast(&yyptr.*.yyss_alloc))), @as(?*const anyopaque, @ptrCast(@alignCast(yyss))), @as(c_ulonglong, @bitCast(@as(c_longlong, yysize))) *% @sizeOf(@TypeOf(yyss.*)));
                yyss = &yyptr.*.yyss_alloc;
                yynewbytes = (yystacksize * @as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(yyss.*))))))) + (@as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(union_yyalloc))))) - @as(c_longlong, 1));
                yyptr += @as(usize, @bitCast(@as(isize, @intCast(@divTrunc(yynewbytes, @as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(yyptr.*)))))))))));
                if (!false) break;
            }
            while (true) {
                var yynewbytes: c_longlong = undefined;
                _ = &yynewbytes;
                _ = __builtin.memcpy(@as(?*anyopaque, @ptrCast(@alignCast(&yyptr.*.yyvs_alloc))), @as(?*const anyopaque, @ptrCast(@alignCast(yyvs))), @as(c_ulonglong, @bitCast(@as(c_longlong, yysize))) *% @sizeOf(@TypeOf(yyvs.*)));
                yyvs = &yyptr.*.yyvs_alloc;
                yynewbytes = (yystacksize * @as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(yyvs.*))))))) + (@as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(union_yyalloc))))) - @as(c_longlong, 1));
                yyptr += @as(usize, @bitCast(@as(isize, @intCast(@divTrunc(yynewbytes, @as(c_longlong, @bitCast(@as(c_ulonglong, @truncate(@sizeOf(@TypeOf(yyptr.*)))))))))));
                if (!false) break;
            }
            if (yyss1 != @as([*c]yy_state_t, @ptrCast(@alignCast(&yyssa)))) {
                efree(@ptrCast(@alignCast(yyss1)));
            }
        }
        yyssp = (yyss + @as(usize, @bitCast(@as(isize, @intCast(yysize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yyvsp = (yyvs + @as(usize, @bitCast(@as(isize, @intCast(yysize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__acrt_iob_func(2), "Stack size increased to %ld\n", @as(c_long, @truncate(yystacksize)));
            }
            if (!false) break;
        }
        if (((yyss + @as(usize, @bitCast(@as(isize, @intCast(yystacksize))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))) <= yyssp) {
            __zibra_goto("yyabortlab");
        }
    }
    if (yystate == @as(c_int, 52)) {
        __zibra_goto("yyacceptlab");
    }
    __zibra_goto("yybackup");
    __zibra_label("yybackup");
    yyn = yypact[@bitCast(@as(isize, @intCast(yystate)))];
    if (yyn == -@as(c_int, 328)) {
        __zibra_goto("yydefault");
    }
    if (xxchar == -@as(c_int, 2)) {
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__acrt_iob_func(2), "Reading a token\n");
            }
            if (!false) break;
        }
        xxchar = xxlex();
    }
    if (xxchar <= @as(c_int, 0)) {
        xxchar = 0;
        yytoken = YYSYMBOL_YYEOF;
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__acrt_iob_func(2), "Now at end of input.\n");
            }
            if (!false) break;
        }
    } else if (xxchar == @as(c_int, 256)) {
        xxchar = 257;
        yytoken = YYSYMBOL_YYerror;
        __zibra_goto("yyerrlab1");
    } else {
        yytoken = if ((@as(c_int, 0) <= xxchar) and (xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(xxchar)))]) else YYSYMBOL_YYUNDEF;
        while (true) {
            if (xxdebug != 0) {
                _ = fprintf(__acrt_iob_func(2), "%s ", @constCast("Next token is"));
                yy_symbol_print(__acrt_iob_func(2), yytoken, &xxlval);
                _ = fprintf(__acrt_iob_func(2), "\n");
            }
            if (!false) break;
        }
    }
    yyn += yytoken;
    if (((yyn < @as(c_int, 0)) or (@as(c_int, 2021) < yyn)) or (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyn)))]) != yytoken)) {
        __zibra_goto("yydefault");
    }
    yyn = yytable[@bitCast(@as(isize, @intCast(yyn)))];
    if (yyn <= @as(c_int, 0)) {
        if (false) {
            __zibra_goto("yyerrlab");
        }
        yyn = -yyn;
        __zibra_goto("yyreduce");
    }
    if (yyerrstatus != 0) {
        yyerrstatus -= 1;
    }
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__acrt_iob_func(2), "%s ", @constCast("Shifting"));
            yy_symbol_print(__acrt_iob_func(2), yytoken, &xxlval);
            _ = fprintf(__acrt_iob_func(2), "\n");
        }
        if (!false) break;
    }
    yystate = yyn;
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = xxlval;
    xxchar = -@as(c_int, 2);
    __zibra_goto("yynewstate");
    __zibra_label("yydefault");
    yyn = yydefact[@bitCast(@as(isize, @intCast(yystate)))];
    if (yyn == @as(c_int, 0)) {
        __zibra_goto("yyerrlab");
    }
    __zibra_goto("yyreduce");
    __zibra_label("yyreduce");
    yylen = yyr2[@bitCast(@as(isize, @intCast(yyn)))];
    yyval = yyvsp[@bitCast(@as(isize, @intCast(@as(c_int, 1) - yylen)))];
    while (true) {
        if (xxdebug != 0) {
            yy_reduce_print(yyssp, yyvsp, yyn);
        }
        if (!false) break;
    }
    blk: {
        switch (yyn) {
            @as(c_int, 2) => {
                {
                    p_tree = yyvsp[@as(c_int, 0)];
                    return 1;
                }
            },
            @as(c_int, 3) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 4) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 5) => {
                {
                    yyval = new_lex(';', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                    n_blocks += 1;
                    if ((yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ == @as(c_int, 282)) or (yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ == @as(c_int, 281))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.c = yyvsp[@as(c_int, 0)];
                    }
                }
                break :blk;
            },
            @as(c_int, 6) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lnr = p_lnr;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 7) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.rgt = yyvsp[@as(c_int, 0)];
                    n_blocks += 1;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                }
                break :blk;
            },
            @as(c_int, 8) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 9) => {
                {
                    n_blocks += 1;
                    v_cnt += 1;
                    a_cnt += 1;
                    set_break();
                    yyval = new_lex(';', mk_for(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))], yyvsp[@as(c_int, 0)], break_nm), break_out);
                }
                break :blk;
            },
            @as(c_int, 10) => {
                {
                    n_blocks += 1;
                    v_cnt += 1;
                    set_break();
                    yyval = new_lex(';', mk_foreach(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))], yyvsp[@as(c_int, 0)], break_nm), break_out);
                }
                break :blk;
            },
            @as(c_int, 11) => {
                {
                    check_global(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                }
                break :blk;
            },
            @as(c_int, 12) => {
                {
                    in_fct_def = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.lft = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                    if ((!(yyvsp[@as(c_int, 0)].*.rgt != null) or !(yyvsp[@as(c_int, 0)].*.rgt.*.typ != 0)) and (yyvsp[@as(c_int, 0)].*.typ != @as(c_int, 302))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.rgt = new_lex(';', yyvsp[@as(c_int, 0)], new_lex(302, null, null));
                    } else {
                        if (yyvsp[@as(c_int, 0)].*.typ != @as(c_int, 265)) {
                            yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.rgt = add_return(yyvsp[@as(c_int, 0)]);
                        } else {
                            yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))].*.rgt = yyvsp[@as(c_int, 0)];
                        }
                    }
                    add_fct(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))]);
                    n_blocks += 1;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 6))))];
                }
                break :blk;
            },
            @as(c_int, 13) => {
                {
                    v_cnt += 1;
                    mk_lab(yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))], yyvsp[@as(c_int, 0)]);
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 15) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 16) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 17) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 18) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 19) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 20) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 21) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    handle_global(yyvsp[@as(c_int, 0)]);
                }
                break :blk;
            },
            @as(c_int, 22) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 23) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 24) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                }
                break :blk;
            },
            @as(c_int, 25) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 26) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 27) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 28) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 29) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 30) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 31) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 32) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 33) => {
                {
                    yyval = new_lex(282, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                }
                break :blk;
            },
            @as(c_int, 34) => {
                {
                    yyvsp[@as(c_int, 0)].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 35) => {
                {
                    yyvsp[@as(c_int, 0)].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 36) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 37) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 38) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 39) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = null;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 40) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = null;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 41) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 42) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 43) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 44) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 45) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 46) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 47) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 48) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 49) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 50) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 51) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 52) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 53) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 54) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 63) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 65) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 67) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 69) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 72) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 74) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval.*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 76) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval.*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@as(c_int, 0)];
                    v_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 77) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 78) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 79) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 81) => {
                {
                    yyval = new_lex(270, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                }
                break :blk;
            },
            @as(c_int, 82) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                    v_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 83) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    a_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 84) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 85) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 86) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 87) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 88) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 89) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 90) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 91) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 92) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 93) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 94) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 95) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 96) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 97) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 98) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 99) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 100) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 101) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ = 367;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 102) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 103) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 104) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 105) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.typ = 377;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 106) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 107) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 108) => {
                {
                    fixstr(yyvsp[@as(c_int, 0)]);
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 109) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 4))))];
                }
                break :blk;
            },
            @as(c_int, 110) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 111) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyval.*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 112) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 113) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 114) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 115) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.s = @constCast(",");
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 116) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.s = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.s;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 117) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.lft = new_lex(0, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))]);
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 7))))];
                }
                break :blk;
            },
            @as(c_int, 118) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.s = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.s;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 119) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 120) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.s = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.s;
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 121) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 122) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 123) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 124) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 125) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 126) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 127) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 128) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 129) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 130) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 131) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 132) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 5))))];
                }
                break :blk;
            },
            @as(c_int, 133) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = null;
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 134) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 135) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 136) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))];
                }
                break :blk;
            },
            @as(c_int, 137) => {
                {
                    yyval = new_lex(282, yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 3))))], yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]);
                }
                break :blk;
            },
            @as(c_int, 138) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 139) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 140) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 141) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.core = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                }
                break :blk;
            },
            @as(c_int, 142) => {
                {
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))].*.rgt = yyvsp[@as(c_int, 0)];
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    v_cnt += 1;
                }
                break :blk;
            },
            @as(c_int, 154) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 155) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                }
                break :blk;
            },
            @as(c_int, 156) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 158) => {
                {
                    yyval = new_lex(260, null, null);
                    yyval.*.s = @constCast("*");
                }
                break :blk;
            },
            @as(c_int, 163) => {
                {
                    if (yyvsp[@as(c_int, 0)] == @as(Lexptr, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    } else {
                        if (yyvsp[@as(c_int, 0)].*.lft == @as([*c]Lextok, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                            yyval = new_lex('.', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)].*.rgt);
                        } else {
                            yyval = new_lex('.', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                        }
                    }
                }
                break :blk;
            },
            @as(c_int, 164) => {
                {
                    yyval = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            @as(c_int, 165) => {
                {
                    if (yyvsp[@as(c_int, 0)] == @as(Lexptr, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    } else {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = new_lex('.', yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))], yyvsp[@as(c_int, 0)]);
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    }
                }
                break :blk;
            },
            @as(c_int, 166) => {
                {
                    yyval = null;
                }
                break :blk;
            },
            @as(c_int, 167) => {
                {
                    if (yyvsp[@as(c_int, 0)] == @as(Lexptr, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = null;
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    } else {
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                        yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))].*.rgt = yyvsp[@as(c_int, 0)];
                        yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    }
                }
                break :blk;
            },
            @as(c_int, 169) => {
                {
                    yyval = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))];
                    yyval.*.lft = yyvsp[@bitCast(@as(isize, @intCast(-@as(c_int, 2))))];
                    yyval.*.rgt = yyvsp[@as(c_int, 0)];
                }
                break :blk;
            },
            else => {
                break :blk;
            },
        }
    }
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__acrt_iob_func(2), "%s ", @constCast("-> $$ ="));
            yy_symbol_print(__acrt_iob_func(2), @as(yysymbol_kind_t, yyr1[@bitCast(@as(isize, @intCast(yyn)))]), &yyval);
            _ = fprintf(__acrt_iob_func(2), "\n");
        }
        if (!false) break;
    }
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yylen = 0;
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = yyval;
    {
        const yylhs: c_int = @as(c_int, yyr1[@bitCast(@as(isize, @intCast(yyn)))]) - @as(c_int, 146);
        _ = &yylhs;
        const yyi: c_int = @as(c_int, yypgoto[@bitCast(@as(isize, @intCast(yylhs)))]) + @as(c_int, yyssp.*);
        _ = &yyi;
        yystate = if (((@as(c_int, 0) <= yyi) and (yyi <= @as(c_int, 2021))) and (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyi)))]) == @as(c_int, yyssp.*))) @as(c_int, yytable[@bitCast(@as(isize, @intCast(yyi)))]) else @as(c_int, yydefgoto[@bitCast(@as(isize, @intCast(yylhs)))]);
    }
    __zibra_goto("yynewstate");
    __zibra_label("yyerrlab");
    yytoken = if (xxchar == -@as(c_int, 2)) YYSYMBOL_YYEMPTY else if ((@as(c_int, 0) <= xxchar) and (xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(xxchar)))]) else YYSYMBOL_YYUNDEF;
    if (!(yyerrstatus != 0)) {
        xxnerrs += 1;
        xxerror("syntax error");
    }
    if (yyerrstatus == @as(c_int, 3)) {
        if (xxchar <= @as(c_int, 0)) {
            if (xxchar == @as(c_int, 0)) {
                __zibra_goto("yyabortlab");
            }
        } else {
            yydestruct("Error: discarding", yytoken, &xxlval);
            xxchar = -@as(c_int, 2);
        }
    }
    __zibra_goto("yyerrlab1");
    __zibra_label("yyerrorlab");
    if (false) {
        __zibra_goto("yyerrorlab");
    }
    xxnerrs += 1;
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yylen = 0;
    while (true) {
        if (xxdebug != 0) {
            yy_stack_print(yyss, yyssp);
        }
        if (!false) break;
    }
    yystate = yyssp.*;
    __zibra_goto("yyerrlab1");
    __zibra_label("yyerrlab1");
    yyerrstatus = 3;
    while (true) {
        yyn = yypact[@bitCast(@as(isize, @intCast(yystate)))];
        if (!(yyn == -@as(c_int, 328))) {
            yyn += YYSYMBOL_YYerror;
            if (((@as(c_int, 0) <= yyn) and (yyn <= @as(c_int, 2021))) and (@as(c_int, yycheck[@bitCast(@as(isize, @intCast(yyn)))]) == YYSYMBOL_YYerror)) {
                yyn = yytable[@bitCast(@as(isize, @intCast(yyn)))];
                if (@as(c_int, 0) < yyn) break;
            }
        }
        if (yyssp == yyss) {
            __zibra_goto("yyabortlab");
        }
        yydestruct("Error: popping", @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(yystate)))]), yyvsp);
        yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yystate = yyssp.*;
        while (true) {
            if (xxdebug != 0) {
                yy_stack_print(yyss, yyssp);
            }
            if (!false) break;
        }
    }
    (blk: {
        const ref = &yyvsp;
        ref.* += 1;
        break :blk ref.*;
    }).* = xxlval;
    while (true) {
        if (xxdebug != 0) {
            _ = fprintf(__acrt_iob_func(2), "%s ", @constCast("Shifting"));
            yy_symbol_print(__acrt_iob_func(2), @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(yyn)))]), yyvsp);
            _ = fprintf(__acrt_iob_func(2), "\n");
        }
        if (!false) break;
    }
    yystate = yyn;
    __zibra_goto("yynewstate");
    __zibra_label("yyacceptlab");
    yyresult = 0;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyabortlab");
    yyresult = 1;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyexhaustedlab");
    xxerror("memory exhausted");
    yyresult = 2;
    __zibra_goto("yyreturnlab");
    __zibra_label("yyreturnlab");
    if (xxchar != -@as(c_int, 2)) {
        yytoken = if ((@as(c_int, 0) <= xxchar) and (xxchar <= @as(c_int, 379))) @as(yysymbol_kind_t, yytranslate[@bitCast(@as(isize, @intCast(xxchar)))]) else YYSYMBOL_YYUNDEF;
        yydestruct("Cleanup: discarding lookahead", yytoken, &xxlval);
    }
    yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    yyssp -= @as(usize, @bitCast(@as(isize, @intCast(yylen))));
    while (true) {
        if (xxdebug != 0) {
            yy_stack_print(yyss, yyssp);
        }
        if (!false) break;
    }
    while (yyssp != yyss) {
        yydestruct("Cleanup: popping", @as(yysymbol_kind_t, yystos[@bitCast(@as(isize, @intCast(@as(c_int, yyssp.*))))]), yyvsp);
        yyvsp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
        yyssp -= @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
    }
    if (yyss != @as([*c]yy_state_t, @ptrCast(@alignCast(&yyssa)))) {
        efree(@ptrCast(@alignCast(yyss)));
    }
    return yyresult;
}
pub var pfd: [*c]FILE = null;
pub const struct_Keywords = extern struct {
    s: [*c]u8,
    t: c_int,
};
pub var key: [116]struct_Keywords = [116]struct_Keywords{
    struct_Keywords{
        .s = @constCast("open"),
        .t = 357,
    },
    struct_Keywords{
        .s = @constCast("gets"),
        .t = 359,
    },
    struct_Keywords{
        .s = @constCast("puts"),
        .t = 360,
    },
    struct_Keywords{
        .s = @constCast("close"),
        .t = 358,
    },
    struct_Keywords{
        .s = @constCast("unlink"),
        .t = 361,
    },
    struct_Keywords{
        .s = @constCast("a_unify"),
        .t = 322,
    },
    struct_Keywords{
        .s = @constCast("add_pattern"),
        .t = 339,
    },
    struct_Keywords{
        .s = @constCast("assert"),
        .t = 325,
    },
    struct_Keywords{
        .s = @constCast("atoi"),
        .t = 294,
    },
    struct_Keywords{
        .s = @constCast("Begin"),
        .t = 277,
    },
    struct_Keywords{
        .s = @constCast("bound"),
        .t = 295,
    },
    struct_Keywords{
        .s = @constCast("bracket"),
        .t = 284,
    },
    struct_Keywords{
        .s = @constCast("break"),
        .t = 273,
    },
    struct_Keywords{
        .s = @constCast("continue"),
        .t = 274,
    },
    struct_Keywords{
        .s = @constCast("core"),
        .t = 315,
    },
    struct_Keywords{
        .s = @constCast("cpu"),
        .t = 315,
    },
    struct_Keywords{
        .s = @constCast("curly"),
        .t = 285,
    },
    struct_Keywords{
        .s = @constCast("del_pattern"),
        .t = 340,
    },
    struct_Keywords{
        .s = @constCast("disambiguate"),
        .t = 355,
    },
    struct_Keywords{
        .s = @constCast("elif"),
        .t = 264,
    },
    struct_Keywords{
        .s = @constCast("else"),
        .t = 263,
    },
    struct_Keywords{
        .s = @constCast("End"),
        .t = 278,
    },
    struct_Keywords{
        .s = @constCast("exec"),
        .t = 362,
    },
    struct_Keywords{
        .s = @constCast("false"),
        .t = 328,
    },
    struct_Keywords{
        .s = @constCast("fct"),
        .t = 292,
    },
    struct_Keywords{
        .s = @constCast("fcts"),
        .t = 330,
    },
    struct_Keywords{
        .s = @constCast("first_t"),
        .t = 304,
    },
    struct_Keywords{
        .s = @constCast("fnm"),
        .t = 291,
    },
    struct_Keywords{
        .s = @constCast("for"),
        .t = 266,
    },
    struct_Keywords{
        .s = @constCast("foreach"),
        .t = 267,
    },
    struct_Keywords{
        .s = @constCast("function"),
        .t = 281,
    },
    struct_Keywords{
        .s = @constCast("global"),
        .t = 353,
    },
    struct_Keywords{
        .s = @constCast("goto"),
        .t = 272,
    },
    struct_Keywords{
        .s = @constCast("gsub"),
        .t = 310,
    },
    struct_Keywords{
        .s = @constCast("hash"),
        .t = 337,
    },
    struct_Keywords{
        .s = @constCast("hasharray"),
        .t = 338,
    },
    struct_Keywords{
        .s = @constCast("if"),
        .t = 261,
    },
    struct_Keywords{
        .s = @constCast("in"),
        .t = 268,
    },
    struct_Keywords{
        .s = @constCast("is_pattern"),
        .t = 341,
    },
    struct_Keywords{
        .s = @constCast("itostr"),
        .t = 293,
    },
    struct_Keywords{
        .s = @constCast("jmp"),
        .t = 300,
    },
    struct_Keywords{
        .s = @constCast("last_t"),
        .t = 305,
    },
    struct_Keywords{
        .s = @constCast("len"),
        .t = 286,
    },
    struct_Keywords{
        .s = @constCast("list2set"),
        .t = 354,
    },
    struct_Keywords{
        .s = @constCast("list_add_top"),
        .t = 343,
    },
    struct_Keywords{
        .s = @constCast("list_push"),
        .t = 343,
    },
    struct_Keywords{
        .s = @constCast("list_add_bot"),
        .t = 344,
    },
    struct_Keywords{
        .s = @constCast("list_append"),
        .t = 344,
    },
    struct_Keywords{
        .s = @constCast("list_del_top"),
        .t = 345,
    },
    struct_Keywords{
        .s = @constCast("list_pop"),
        .t = 345,
    },
    struct_Keywords{
        .s = @constCast("list_del_bot"),
        .t = 346,
    },
    struct_Keywords{
        .s = @constCast("list_chop"),
        .t = 346,
    },
    struct_Keywords{
        .s = @constCast("list_get_top"),
        .t = 347,
    },
    struct_Keywords{
        .s = @constCast("list_top"),
        .t = 347,
    },
    struct_Keywords{
        .s = @constCast("list_get_bot"),
        .t = 348,
    },
    struct_Keywords{
        .s = @constCast("list_bot"),
        .t = 348,
    },
    struct_Keywords{
        .s = @constCast("list_new_tok"),
        .t = 349,
    },
    struct_Keywords{
        .s = @constCast("list_tok"),
        .t = 349,
    },
    struct_Keywords{
        .s = @constCast("list_rel_tok"),
        .t = 350,
    },
    struct_Keywords{
        .s = @constCast("list_tok_rel"),
        .t = 350,
    },
    struct_Keywords{
        .s = @constCast("list_rel"),
        .t = 351,
    },
    struct_Keywords{
        .s = @constCast("list_len"),
        .t = 352,
    },
    struct_Keywords{
        .s = @constCast("lnr"),
        .t = 289,
    },
    struct_Keywords{
        .s = @constCast("lock"),
        .t = 323,
    },
    struct_Keywords{
        .s = @constCast("marks"),
        .t = 331,
    },
    struct_Keywords{
        .s = @constCast("mark"),
        .t = 287,
    },
    struct_Keywords{
        .s = @constCast("match"),
        .t = 303,
    },
    struct_Keywords{
        .s = @constCast("ncore"),
        .t = 316,
    },
    struct_Keywords{
        .s = @constCast("ncpu"),
        .t = 316,
    },
    struct_Keywords{
        .s = @constCast("newtok"),
        .t = 308,
    },
    struct_Keywords{
        .s = @constCast("Next"),
        .t = 276,
    },
    struct_Keywords{
        .s = @constCast("nxt"),
        .t = 298,
    },
    struct_Keywords{
        .s = @constCast("p_start"),
        .t = 300,
    },
    struct_Keywords{
        .s = @constCast("p_end"),
        .t = 295,
    },
    struct_Keywords{
        .s = @constCast("p_bdef"),
        .t = 296,
    },
    struct_Keywords{
        .s = @constCast("p_bref"),
        .t = 297,
    },
    struct_Keywords{
        .s = @constCast("pattern_exists"),
        .t = 341,
    },
    struct_Keywords{
        .s = @constCast("print"),
        .t = 269,
    },
    struct_Keywords{
        .s = @constCast("prv"),
        .t = 299,
    },
    struct_Keywords{
        .s = @constCast("pset"),
        .t = 342,
    },
    struct_Keywords{
        .s = @constCast("range"),
        .t = 290,
    },
    struct_Keywords{
        .s = @constCast("reset"),
        .t = 334,
    },
    struct_Keywords{
        .s = @constCast("restore"),
        .t = 333,
    },
    struct_Keywords{
        .s = @constCast("retrieve"),
        .t = 280,
    },
    struct_Keywords{
        .s = @constCast("return"),
        .t = 302,
    },
    struct_Keywords{
        .s = @constCast("round"),
        .t = 283,
    },
    struct_Keywords{
        .s = @constCast("save"),
        .t = 332,
    },
    struct_Keywords{
        .s = @constCast("seq"),
        .t = 288,
    },
    struct_Keywords{
        .s = @constCast("set_ranges"),
        .t = 314,
    },
    struct_Keywords{
        .s = @constCast("size"),
        .t = 279,
    },
    struct_Keywords{
        .s = @constCast("split"),
        .t = 313,
    },
    struct_Keywords{
        .s = @constCast("src_ln"),
        .t = 335,
    },
    struct_Keywords{
        .s = @constCast("src_nm"),
        .t = 336,
    },
    struct_Keywords{
        .s = @constCast("Stop"),
        .t = 275,
    },
    struct_Keywords{
        .s = @constCast("strchr"),
        .t = 320,
    },
    struct_Keywords{
        .s = @constCast("strstr"),
        .t = 320,
    },
    struct_Keywords{
        .s = @constCast("strcmp"),
        .t = 319,
    },
    struct_Keywords{
        .s = @constCast("strrchr"),
        .t = 321,
    },
    struct_Keywords{
        .s = @constCast("strrstr"),
        .t = 321,
    },
    struct_Keywords{
        .s = @constCast("strlen"),
        .t = 318,
    },
    struct_Keywords{
        .s = @constCast("substr"),
        .t = 309,
    },
    struct_Keywords{
        .s = @constCast("sum"),
        .t = 317,
    },
    struct_Keywords{
        .s = @constCast("terse"),
        .t = 326,
    },
    struct_Keywords{
        .s = @constCast("tofloat"),
        .t = 312,
    },
    struct_Keywords{
        .s = @constCast("toint"),
        .t = 311,
    },
    struct_Keywords{
        .s = @constCast("tostr"),
        .t = 293,
    },
    struct_Keywords{
        .s = @constCast("true"),
        .t = 327,
    },
    struct_Keywords{
        .s = @constCast("txt"),
        .t = 306,
    },
    struct_Keywords{
        .s = @constCast("type"),
        .t = 307,
    },
    struct_Keywords{
        .s = @constCast("typ"),
        .t = 307,
    },
    struct_Keywords{
        .s = @constCast("unlock"),
        .t = 324,
    },
    struct_Keywords{
        .s = @constCast("unset"),
        .t = 301,
    },
    struct_Keywords{
        .s = @constCast("verbose"),
        .t = 329,
    },
    struct_Keywords{
        .s = @constCast("while"),
        .t = 265,
    },
    struct_Keywords{
        .s = @constCast("with"),
        .t = 356,
    },
    struct_Keywords{
        .s = null,
        .t = 0,
    },
};
pub var ops: [20]struct_Keywords = [20]struct_Keywords{
    struct_Keywords{
        .s = @constCast("&&"),
        .t = 364,
    },
    struct_Keywords{
        .s = @constCast("=="),
        .t = 368,
    },
    struct_Keywords{
        .s = @constCast(">="),
        .t = 372,
    },
    struct_Keywords{
        .s = @constCast(">"),
        .t = 370,
    },
    struct_Keywords{
        .s = @constCast("<="),
        .t = 373,
    },
    struct_Keywords{
        .s = @constCast("<"),
        .t = 371,
    },
    struct_Keywords{
        .s = @constCast("!="),
        .t = 369,
    },
    struct_Keywords{
        .s = @constCast("||"),
        .t = 363,
    },
    struct_Keywords{
        .s = @constCast("**"),
        .t = 376,
    },
    struct_Keywords{
        .s = @constCast("|"),
        .t = 365,
    },
    struct_Keywords{
        .s = @constCast("&"),
        .t = 366,
    },
    struct_Keywords{
        .s = @constCast("^"),
        .t = 367,
    },
    struct_Keywords{
        .s = @constCast("++"),
        .t = 378,
    },
    struct_Keywords{
        .s = @constCast("--"),
        .t = 379,
    },
    struct_Keywords{
        .s = @constCast(">>"),
        .t = 375,
    },
    struct_Keywords{
        .s = @constCast("<<"),
        .t = 374,
    },
    struct_Keywords{
        .s = @constCast("@call"),
        .t = 282,
    },
    struct_Keywords{
        .s = @constCast("skip"),
        .t = 271,
    },
    struct_Keywords{
        .s = @constCast("arg"),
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
        static_local_h.h = @as(c_ulong, 2290650863) ^ (@as(c_ulong, 2290650863) << @intCast(@as(c_ulong, 31)));
    } else {
        static_local_h.h ^= ((static_local_h.h << @intCast(@as(u64, 7))) ^ (static_local_h.h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, ' ');
    }
    while (@as(c_int, s.*) != @as(c_int, '\x00')) {
        static_local_h.h ^= ((static_local_h.h << @intCast(@as(u64, 7))) ^ (static_local_h.h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, @bitCast(@as(c_longlong, @as(c_int, (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*))));
    }
    return @truncate(((static_local_h.h << @intCast(@as(u64, 7))) ^ (static_local_h.h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong, @as(c_int, static_local_t.t)))));
}
pub fn hash3(arg_s: [*c]const u8) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    if (@sizeOf(ulong) == @as(c_ulonglong, 8)) {
        var h: u64 = @as(c_ulong, 2290650863) ^ (@as(c_ulong, 2290650863) << @intCast(@as(c_ulong, 31)));
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, @bitCast(@as(c_longlong, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return @truncate(((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong, @as(c_int, t)))));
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
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(ulong, 8))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 24))))))) +% @as(ulong, @bitCast(@as(c_long, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return ((h << @intCast(@as(ulong, 7))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 25))))))) ^ @as(ulong, @bitCast(@as(c_long, @as(c_int, t))));
    }
    return undefined;
}
pub fn hash2(arg_s: [*c]const u8) callconv(.c) ulong {
    var s = arg_s;
    _ = &s;
    if (@sizeOf(ulong) == @as(c_ulonglong, 8)) {
        var h: u64 = @as(c_ulong, 2290650863) ^ (@as(c_ulong, 2290650863) << @intCast(@as(c_ulong, 31)));
        _ = &h;
        const t: u8 = (blk: {
            const ref = &s;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
        _ = &t;
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) +% @as(u64, @bitCast(@as(c_longlong, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return @truncate(((h << @intCast(@as(u64, 7))) ^ (h >> @intCast(@as(u64, @bitCast(@as(c_longlong, @as(c_int, 57))))))) ^ @as(u64, @bitCast(@as(c_longlong, @as(c_int, t)))));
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
        while (@as(c_int, s.*) != @as(c_int, '\x00')) {
            h ^= ((h << @intCast(@as(ulong, 8))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 24))))))) +% @as(ulong, @bitCast(@as(c_long, @as(c_int, (blk: {
                const ref = &s;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*))));
        }
        return ((h << @intCast(@as(ulong, 7))) ^ (h >> @intCast(@as(ulong, @bitCast(@as(c_long, @as(c_int, 25))))))) ^ @as(ulong, @bitCast(@as(c_long, @as(c_int, t))));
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
    return p;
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
pub fn mk_foreach_token_in_pattern(arg_nm: [*c]Lextok, arg_p: [*c]Lextok, arg_body: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) [*c]Lextok {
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
    temp.*.s = @constCast("temp");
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
pub fn mk_foreach(arg_opt_type: [*c]Lextok, arg_nm: [*c]Lextok, arg_p: [*c]Lextok, arg_body: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) [*c]Lextok {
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
        } else if (strcmp(opt_type.*.s, "pattern") == @as(c_int, 0)) {} else if ((strcmp(opt_type.*.s, "index") == @as(c_int, 0)) or (strcmp(opt_type.*.s, "element") == @as(c_int, 0))) {
            if (true) {
                return mk_for(nm, p, body, out);
            } else {
                _ = fprintf(__acrt_iob_func(2), "error: foreach %s (...) should be: for (...)\n", opt_type.*.s);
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
pub fn mk_for(arg_nm: [*c]Lextok, arg_ar: [*c]Lextok, arg_body: [*c]Lextok, arg_out: [*c]Lextok) callconv(.c) [*c]Lextok {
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
    tt.*.s = @constCast("__tmp__");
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
    if ((nm != null) and (@as(?*anyopaque, @ptrCast(@alignCast(in_fct_def))) != @as(?*anyopaque, null))) {
        _ = fprintf(__acrt_iob_func(2), "fct def %s is nested in fct def %s\n", nm.*.s, in_fct_def.*.s);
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
                        _ = fprintf(__acrt_iob_func(2), "line %d: warning: label '%s' redefined\n", p.*.lnr, t.*.s);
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
    n.*.s = if (in_fct_def != null) in_fct_def.*.s else @constCast("global");
    n.*.cdepth = Cdepth[@as(c_int, 0)];
    n.*.nxt = lab_lst;
    lab_lst = n;
}
pub fn find_label(arg_s: [*c]u8) callconv(.c) [*c]Lextok {
    var s = arg_s;
    _ = &s;
    var n: [*c]Var_nm = undefined;
    _ = &n;
    var scp: [*c]u8 = if (in_fct_def != null) in_fct_def.*.s else @constCast("global");
    _ = &scp;
    {
        n = lab_lst;
        while (n != null) : (n = n.*.nxt) {
            if (strcmp(n.*.nm, s) == @as(c_int, 0)) {
                _ = !!(@as(?*anyopaque, @ptrCast(@alignCast(n.*.s))) != @as(?*anyopaque, null)) or ((blk: {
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
    xxlval.*.s = @constCast("");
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
                if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, 't')) {
                    (blk: {
                        const ref = &s;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).* = ' ';
                    s.* = '\t';
                } else if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '\\')) {
                    s += 1;
                } else if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, 'n')) {
                    if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))).*) == @as(c_int, '\x00')) {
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
                while ((isdigit(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) or (n == @as(c_int, '.'))) : (i += 1) {
                    yytext[@bitCast(@as(isize, @intCast(i)))] = @bitCast(@as(i8, @truncate(n)));
                    n = fgetc(pfd);
                }
            }
            _ = ungetc(n, pfd);
            yytext[@bitCast(@as(isize, @intCast(i)))] = '\x00';
            if (@as(?*anyopaque, @ptrCast(@alignCast(strchr(yytext, '.')))) != @as(?*anyopaque, null)) {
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
                while ((isalnum(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0) or (n == @as(c_int, '_'))) : (i += 1) {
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
                if ((n == @as(c_int, '#')) or (isspace(@as(uchar, @bitCast(@as(i8, @truncate(n))))) != 0)) {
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
        t.*.s = @constCast("?");
    }
    if ((t.*.typ == @as(c_int, 260)) or (t.*.typ == @as(c_int, 259))) {
        _ = strncpy(@ptrCast(@alignCast(&buf)), t.*.s, @sizeOf(@TypeOf(buf)) -% @as(c_ulonglong, 1));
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
                if ((((t.*.typ == @as(c_int, '#')) or (t.*.typ == @as(c_int, '@'))) and (t.*.rgt != null)) and (t.*.rgt.*.s != null)) {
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
            _ = fprintf(fd, "N%p [label=\"%s %d %c..<nl> ", @as(?*anyopaque, @ptrCast(@alignCast(t))), tag, if (t != null) t.*.typ else -@as(c_int, 1), t.*.s[@as(c_int, 0)]);
        } else {
            _ = fprintf(fd, "N%p [label=\"%s %d %s ", @as(?*anyopaque, @ptrCast(@alignCast(t))), tag, if (t != null) t.*.typ else -@as(c_int, 1), @constCast("...<nl>"));
        }
    } else {
        _ = fprintf(fd, "N%p [label=\"%s %d %s ", @as(?*anyopaque, @ptrCast(@alignCast(t))), tag, if (t != null) t.*.typ else -@as(c_int, 1), if ((t != null) and (t.*.s != null)) t.*.s else @constCast(""));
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
        _ = fprintf(fd, "N%p -> N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(t))), @as(?*anyopaque, @ptrCast(@alignCast(t.*.lft))));
        dump_graph(fd, t.*.lft, @constCast("L"));
    }
    if (t.*.rgt != null) {
        _ = fprintf(fd, "N%p -> N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(t))), @as(?*anyopaque, @ptrCast(@alignCast(t.*.rgt))));
        dump_graph(fd, t.*.rgt, @constCast("R"));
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
pub fn map_var(arg_ref_p: [*c][*c]Prim, arg_name: [*c]Lextok, arg_expr: [*c]Lextok, ix: c_int) callconv(.c) void {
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
        _ = fprintf(__acrt_iob_func(2), "error: the basename of an associative array (%s) cannot be passed as a parameter\n", expr.*.s);
        show_error(__acrt_iob_func(2), expr.*.lnr);
    }
    n = mk_var(name.*.s, @bitCast(tmp.rtyp), ix);
    if (n.*.cdepth == @as(c_int, 0)) {
        _ = fprintf(__acrt_iob_func(2), "error: parameter name '%s' clashes with a global variable named '%s'\n", n.*.nm, n.*.nm);
    }
    if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) {
        _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
            _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 1605);
            break :blk 0;
        }) != 0);
        _ = printf("level %d, created parameter %s of type: ", Cdepth[@bitCast(@as(isize, @intCast(ix)))], name.*.s);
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
                if ((sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1)) and (n.*.pm.*.fnm != null)) {
                    _ = printf("%s:%d\n", n.*.pm.*.fnm, n.*.pm.*.lnr);
                }
                break :blk;
            },
            else => {
                _ = fprintf(__acrt_iob_func(2), "line %d: error: unknown type for %s\n", name.*.lnr, name.*.s);
                break :blk;
            },
        }
    }
}
pub fn set_actuals(arg_ref_p: [*c][*c]Prim, arg_fnm: [*c]const u8, arg_formal: [*c]Lextok, arg_actual: [*c]Lextok, ix: c_int) callconv(.c) void {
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
        _ = fprintf(__acrt_iob_func(2), "line %d: error: no such function '%s'\n", t.*.lnr, t.*.lft.*.s);
    }
}
pub fn mk_fsm(arg_t: [*c]Lextok, ix: c_int) callconv(.c) void {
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
                    _ = fprintf(__acrt_iob_func(2), "error:%d: continue outside while-loop\n", t.*.lnr);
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
                    _ = fprintf(__acrt_iob_func(2), "error:%d: break outside while-loop\n", t.*.lnr);
                    {
                        b = block[@bitCast(@as(isize, @intCast(ix)))];
                        while (b != null) : (b = b.*.nxt) {
                            _ = printf("\t%d - %2d,%2d\n", b.*.btyp, if (b.*.enter != null) @as(c_int, b.*.enter.*.tag) else @as(c_int, 0), if (b.*.leave != null) @as(c_int, b.*.leave.*.tag) else @as(c_int, 0));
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
        if ((((a.*.rtyp == @as(Renum, VAL)) and (rv.*.rtyp == @as(Renum, STR))) and (rv.*.s != null)) and (isdigit(@as(uchar, rv.*.s[@as(c_int, 0)])) != 0)) {
            rv.*.rtyp = VAL;
            rv.*.val = @floatCast(atof(rv.*.s));
        } else if ((((rv.*.rtyp == @as(Renum, VAL)) and (a.*.rtyp == @as(Renum, STR))) and (a.*.s != null)) and (isdigit(@as(uchar, a.*.s[@as(c_int, 0)])) != 0)) {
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
                    a.*.s = @constCast("");
                }
                if (((((@as(c_int, a.*.s[@as(c_int, 0)]) == @as(c_int, '\\')) and (@as(c_int, a.*.s[@as(c_int, 1)]) == @as(c_int, '\x00'))) and (@as(c_int, rv.*.s[@as(c_int, 0)]) == @as(c_int, '\\'))) and (@as(c_int, rv.*.s[@as(c_int, 1)]) == @as(c_int, '\\'))) and (@as(c_int, rv.*.s[@as(c_int, 2)]) == @as(c_int, '\x00'))) {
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lnr, @constCast("set_var"), @constCast("q->typ == NAME"));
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
            _ = fprintf(__acrt_iob_func(2), "\nline %d: warning: type coercion '%s'", q.*.lnr, q.*.s);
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
pub fn get_var(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) [*c]Var_nm {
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
                n = check_var(q.*.s, @intFromFloat(tmp.val));
            } else {
                if (q.*.s != null) {
                    n = mk_var(q.*.s, 0, ix);
                } else {
                    return n;
                }
            }
            rv.*.rtyp = n.*.rtyp;
        } else {
            if (((q.*.typ == @as(c_int, '[')) and (q.*.lft != null)) and (q.*.lft.*.typ == @as(c_int, 260))) {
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
                    _ = memset(@ptrCast(@alignCast(&static_local_notoken.notoken)), 0, @sizeOf(Prim));
                    static_local_vtmp.vtmp.rtyp = PTR;
                    static_local_vtmp.vtmp.pm = &static_local_notoken.notoken;
                    static_local_vtmp.vtmp.nm = "nothing";
                    return &static_local_vtmp.vtmp;
                }
            }
            if ((((q.*.lft != null) and (q.*.lft.*.typ == @as(c_int, 260))) and (q.*.rgt != null)) and ((q.*.rgt.*.typ == @as(c_int, 300)) or (q.*.rgt.*.typ == @as(c_int, 295)))) {
                return get_var(ref_p, q.*.lft, rv, ix);
            }
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
            }
            _ = fprintf(__acrt_iob_func(2), "line %d: unexpected variable type %d, in ", q.*.lnr, q.*.typ);
            tok2txt(q, __acrt_iob_func(2));
            show_error(__acrt_iob_func(2), q.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        }
    }
    return n;
}
pub fn split(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
        _ = fprintf(__acrt_iob_func(2), "error: split argument '%s' is not a single character\n", q.*.s);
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
        _ = fprintf(__acrt_iob_func(2), "error: 2nd arg of split is not a name %d, but %d\n", @as(c_int, 260), q.*.rgt.*.typ);
        rv.*.rtyp = STP;
        return;
    }
    rv.*.val = @floatFromInt(do_split(a.s, q.*.rgt.*.s, q.*.s, &c, ix));
    rv.*.rtyp = VAL;
}
pub fn gsub(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
    _ = !!((((q.*.lft != null) and (q.*.lft.*.lft != null)) and (q.*.lft.*.rgt != null)) and (q.*.rgt != null)) or ((blk: {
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
    rv.*.s = @ptrCast(@alignCast(hmalloc((strlen(c.s) +% (@as(usize, @bitCast(@as(c_longlong, cnt))) *% (strlen(b.s) -% strlen(a.s)))) +% @as(usize, 1), ix, 140)));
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
pub fn do_common(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_which: c_int, ix: c_int) callconv(.c) void {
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
    if ((q.*.s == @as([*c]u8, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) or (strlen(q.*.s) == @as(usize, 0))) {
        _ = fprintf(__acrt_iob_func(2), "error: %s bad argument '%s'\n", if (which == @as(c_int, 320)) @constCast("strstr") else @constCast("strrstr"), q.*.s);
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
        rv.*.val = @floatFromInt(@as(c_int, 1) + @as(c_int, @truncate(@divExact(@as(c_longlong, @bitCast(@intFromPtr(ptr) -% @intFromPtr(a.s))), @sizeOf(u8)))));
    }
    rv.*.rtyp = VAL;
}
pub fn do_strstr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    do_common(ref_p, q, rv, 320, ix);
}
pub fn do_strrstr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    do_common(ref_p, q, rv, 321, ix);
}
pub fn do_strcmp(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
pub fn substr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
    rv.*.s = @constCast("?");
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
        rv.*.s = @constCast("");
        return;
    }
    rv.*.s = @ptrCast(@alignCast(hmalloc(@intFromFloat((c.val + @as(f32, @floatFromInt(@as(c_int, 1)))) * @as(f32, @floatFromInt(@sizeOf(u8)))), ix, 132)));
    _ = strncpy(rv.*.s, &a.s[@bitCast(@as(isize, @intCast(@as(c_int, @intFromFloat(b.val)))))], @intFromFloat(c.val));
    return;
}
pub fn nr_marks_int(arg_a: c_int, ix: c_int) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    _ = &ix;
    global_n = a;
    _ = nr_marks_range(@ptrCast(@alignCast(@constCast(&ix))));
    return tokrange[@bitCast(@as(isize, @intCast(ix)))].*.param;
}
pub fn disambiguate(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]u8 {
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
        return @constCast("");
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
                    if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, 'n')) {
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
pub fn print_args(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("marks"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(nr_marks_int(@intFromFloat(rv.*.val), ix));
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 311) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("toint"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatCast(round(atof(rv.*.s)));
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 312) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("tofloat"), @constCast("rv->rtyp == STR"));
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
                _ = fprintf(tfd, "%d", if (q.*.rgt != null) array_sz(q.*.rgt.*.s, ix) else @as(c_int, 0));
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
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("disambiguate"), @constCast("rv->rtyp == STR"));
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
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("retrieve"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                _ = fprintf(tfd, "%s", array_ix(q.*.rgt.*.s, @intFromFloat(rv.*.val), ix));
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
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 321) => {
                do_strrstr(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 319) => {
                do_strcmp(ref_p, q, rv, ix);
                _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
                return;
            },
            @as(c_int, 318) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("strlen"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, @bitCast(@as(c_uint, @truncate(strlen(rv.*.s))))));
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
                if (@as(f32, @floatFromInt(@as(c_int, @intFromFloat(rv.*.val)))) == rv.*.val) {
                    _ = fprintf(tfd, "%d", @as(c_int, @intFromFloat(rv.*.val)));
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
                                if ((s == rv.*.s) or (@as(c_int, (s - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != @as(c_int, '\\'))) {
                                    if (@as(c_int, s.*) == @as(c_int, '"')) {
                                        in_double = @as(c_int, 1) - in_double;
                                    } else if (@as(c_int, s.*) == @as(c_int, '\'')) {
                                        in_single = @as(c_int, 1) - in_single;
                                    }
                                }
                                if ((((in_single != 0) or (in_double != 0)) or (@as(c_int, s.*) != @as(c_int, '\\'))) or (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '\\'))) {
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
                if (((@as(c_int, s.*) == @as(c_int, 'd')) or (@as(c_int, s.*) == @as(c_int, 's'))) or (@as(c_int, s.*) == @as(c_int, 'f'))) {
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
pub fn print_format(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
    _ = !!(((argcnt > @as(c_int, 1)) and (argfrst.*.e != null)) and (argfrst.*.e.*.typ == @as(c_int, 259))) or ((blk: {
        _assert("argcnt > 1 && argfrst->e && argfrst->e->typ == STRING", "cobra_prog.y", 2596);
        break :blk 0;
    }) != 0);
    s = argfrst.*.e.*.s;
    w = argfrst.*.nxt;
    while (@as(c_int, s.*) != @as(c_int, '\x00')) : (s += 1) {
        if ((@as(c_int, s.*) == @as(c_int, '%')) and (@as(?*anyopaque, @ptrCast(@alignCast(w))) != @as(?*anyopaque, null))) {
            minwidth = 0;
            precision = 0;
            if (isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0) {
                minwidth = atoi(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                while (isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0) {
                    s += 1;
                }
            }
            if (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) == @as(c_int, '.')) {
                s += 1;
                if (!(isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0)) {
                    _ = fprintf(__acrt_iob_func(2), "error: format, unexpected '.'\n");
                    show_error(__acrt_iob_func(2), q.*.lnr);
                    return;
                }
                precision = atoi(s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
                while (isdigit((s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*) != 0) {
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
                switch (@as(c_int, (s + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))).*)) {
                    @as(c_int, 'd') => {
                        _ = strcat(@ptrCast(@alignCast(&fms)), "d");
                        eval_prog(ref_p, w.*.e, rv, ix);
                        blk_1: {
                            switch (rv.*.rtyp) {
                                @as(Renum, VAL) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_int, @intFromFloat(rv.*.val)));
                                    break :blk_1;
                                },
                                @as(Renum, STR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), atoi(rv.*.s));
                                    break :blk_1;
                                },
                                @as(Renum, PTR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_long, @intCast(@intFromPtr(rv.*.ptr))));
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
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(f32, @floatCast(atof(rv.*.s))));
                                    break :blk_1;
                                },
                                @as(Renum, PTR) => {
                                    _ = fprintf(tfd, @ptrCast(@alignCast(&fms)), @as(c_long, @intCast(@intFromPtr(rv.*.ptr))));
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
        _ = fprintf(__acrt_iob_func(2), "error: %d too many arguments for format\n", argcnt - @as(c_int, 1));
        show_error(__acrt_iob_func(2), q.*.lnr);
    }
}
pub fn push_context(arg_ent: [*c]Lextok, arg_out: [*c]Lextok, arg_ix: c_int, arg_n: c_int) callconv(.c) void {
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
        _ = printf("Push(%d:%d) N%d N%d\n", ix, n, if (ent != null) @as(c_int, ent.*.tag) else -@as(c_int, 1), if (out != null) @as(c_int, out.*.tag) else -@as(c_int, 1));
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
        _ = printf("\tPop(%d:%d) N%d N%d", ix, n, if (b.*.enter != null) @as(c_int, b.*.enter.*.tag) else -@as(c_int, 1), if (b.*.leave != null) @as(c_int, b.*.leave.*.tag) else -@as(c_int, 1));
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
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var aw: c_int = 64;
    _ = &aw;
    if (rv.*.rtyp == @as(Renum, VAL)) {
        if ((rv.*.val >= @as(f32, @floatFromInt(@as(c_int, 0)))) and (rv.*.val <= @as(f32, @floatFromInt(@as(c_int, 9))))) if (@as(f32, @floatFromInt(@as(c_int, @intFromFloat(rv.*.val)))) == rv.*.val) {
            rv.*.s = nr_tbl[@bitCast(@as(isize, @intCast(@as(c_int, @intFromFloat(rv.*.val)))))];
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
        if (@as(f32, @floatFromInt(@as(c_int, @intFromFloat(rv.*.val)))) == rv.*.val) {
            rv.*.s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_longlong, aw)), ix, 135)));
            _ = snprintf(rv.*.s, @bitCast(@as(c_longlong, aw)), "%d", @as(c_int, @intFromFloat(rv.*.val)));
        } else {
            aw += 8;
            rv.*.s = @ptrCast(@alignCast(hmalloc(@bitCast(@as(c_longlong, aw)), ix, 135)));
            _ = snprintf(rv.*.s, @bitCast(@as(c_longlong, aw)), "%f", rv.*.val);
        }
    } else if (!(rv.*.rtyp != 0)) {
        rv.*.s = @constCast("");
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
pub fn plus(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("plus1"), @constCast("tmp.rtyp == rv->rtyp"));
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("plus2"), @constCast("tmp.rtyp == VAL || tmp.rtyp == STR"));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (tmp.rtyp == @as(Renum, VAL)) {
        rv.*.val = tmp.val + rv.*.val;
    } else if (tmp.rtyp == @as(Renum, STR)) {
        var n: c_int = @bitCast(@as(c_uint, @truncate((strlen(tmp.s) +% strlen(rv.*.s)) +% @as(usize, 1))));
        _ = &n;
        var s: [*c]u8 = undefined;
        _ = &s;
        if ((n < @as(c_int, 4096)) and (@as(?*anyopaque, @ptrCast(@alignCast(r_str[@bitCast(@as(isize, @intCast(n)))]))) != @as(?*anyopaque, null))) {
            var r_p: [*c]R_S = r_str[@bitCast(@as(isize, @intCast(n)))];
            _ = &r_p;
            s = r_str[@bitCast(@as(isize, @intCast(n)))].*.s;
            _ = !!(strlen(s) == @as(usize, @bitCast(@as(c_longlong, n - @as(c_int, 1))))) or ((blk: {
                _assert("strlen(s) == n-1", "cobra_prog.y", 2884);
                break :blk 0;
            }) != 0);
            r_str[@bitCast(@as(isize, @intCast(n)))] = r_str[@bitCast(@as(isize, @intCast(n)))].*.nxt;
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
pub fn Binexp(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("Binexp"), @constCast("tmp.rtyp == VAL"));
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("Binexp"), @constCast("rv->rtyp == VAL"));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    rv.*.val = @floatCast(pow(@floatCast(tmp.val), @floatCast(rv.*.val)));
}
pub fn match_anywhere(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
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
        y = if (p != null) p.*.txt else @constCast("");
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
                y = if (p != null) p.*.txt else @constCast("");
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
                rv.*.val = @floatFromInt(~@as(c_int, @intFromFloat(rv.*.val)));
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
pub fn match_at_start(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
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
        if (strncmp(if (p != null) p.*.txt else @constCast(""), q.*.rgt.*.s, strlen(q.*.rgt.*.s)) == @as(c_int, 0)) {
            rv.*.val = @floatFromInt(@as(c_int, 1));
        }
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == @as(Renum, STR)) {
        rv.*.rtyp = VAL;
        rv.*.val = @floatFromInt(@as(c_int, 0));
        if (strncmp(if (p != null) p.*.txt else @constCast(""), rv.*.s, strlen(rv.*.s)) == @as(c_int, 0)) {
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
pub fn do_and(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("lhs &&"), @constCast("tmp.rtyp == VAL"));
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
    if (((rv.*.rtyp == @as(Renum, PTR)) and (@as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))) != @as(?*anyopaque, null))) and (q.*.rgt.*.typ == @as(c_int, '['))) {
        rv.*.val = @floatFromInt(rv.*.ptr.*.mark);
        rv.*.rtyp = VAL;
    }
    if (!(rv.*.rtyp == @as(Renum, VAL))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs &&"), @constCast("rv->rtyp == VAL"));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
}
pub fn do_or(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("OR1"), @constCast("tmp.rtyp == VAL"));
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("OR2"), @constCast("rv->rtyp == VAL"));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
}
pub fn do_incr_decr(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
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
            _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("++/--"), @constCast("LHS->lft && (LHS->lft->typ == NAME)"));
            tok2txt(q.*.lft.*.lft, __acrt_iob_func(2));
            show_error(__acrt_iob_func(2), q.*.lft.*.lft.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            return;
        }
        tmp.s = derive_string(ref_p, q.*.lft.*.rgt, ix, null);
        tmp.rtyp = STR;
        if (q.*.lft.*.core != null) {
            _ = fprintf(__acrt_iob_func(2), "error: invalid incr/decr of %s[%s] ^ expr\n", q.*.lft.*.lft.*.s, tmp.s);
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
    if ((((q.*.lft.*.typ != @as(c_int, '.')) or !(q.*.lft.*.rgt != null)) or (q.*.lft.*.rgt.*.typ != @as(c_int, 287))) or (q.*.rgt != null)) {
        if (q.*.lft.*.typ == @as(c_int, 260)) {
            var n: [*c]Var_nm = undefined;
            _ = &n;
            n = get_var(ref_p, q.*.lft, rv, ix);
            if (n.*.rtyp == @as(Renum, 0)) {
                n.*.rtyp = VAL;
            }
            if ((n.*.rtyp == @as(Renum, STR)) and (isdigit(@as(uchar, n.*.s[@as(c_int, 0)])) != 0)) {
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
            _ = fprintf(__acrt_iob_func(2), "line %d: error: invalid use of ++ or --, with lhs: ", q.*.lft.*.lnr);
            tok2txt(q.*.lft, __acrt_iob_func(1));
            _ = fprintf(__acrt_iob_func(2), "\tunexpected type: ");
            what_type(__acrt_iob_func(2), n.*.rtyp);
            _ = fprintf(__acrt_iob_func(2), "\n");
        } else {
            _ = fprintf(__acrt_iob_func(2), "line %d: error: invalid use of ++ or -- with lhs: ", q.*.lft.*.lnr);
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
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("INCR/DECR"), @constCast("rv->rtyp == VAL"));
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
        var oval: c_int = @intFromFloat(rv.*.val);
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
            _ = fprintf(__acrt_iob_func(2), "line %d: error: incr/decr of invalid ref '%s.%s'\n", q.*.lft.*.lnr, q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
        } else {
            _ = fprintf(__acrt_iob_func(2), "line %d: error: unexpected type '", q.*.lft.*.lnr);
            what_type(__acrt_iob_func(2), rv.*.rtyp);
            _ = fprintf(__acrt_iob_func(2), "' in incr/decr '%s.%s'\n", q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
        }
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (p != null) {
        p.*.mark = @intFromFloat(rv.*.val);
    }
}
pub fn do_assignment(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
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
    var pp: [*c]Prim = undefined;
    _ = &pp;
    var qq: [*c]Lextok = undefined;
    _ = &qq;
    var dummy: Var_nm = undefined;
    _ = &dummy;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3237);
        break :blk 0;
    }) != 0);
    if (!(q.*.rgt != null)) {
        _ = fprintf(__acrt_iob_func(2), "line %d: error: missing rhs in assignment\n", q.*.lnr);
        rv.*.rtyp = STP;
        return;
    }
    if (!(q.*.lft != null)) {
        _ = fprintf(__acrt_iob_func(2), "line %d: error: missing lhs in assignment", q.*.lnr);
        rv.*.rtyp = STP;
        return;
    }
    if (q.*.lft.*.typ == @as(c_int, '[')) {
        if (!((q.*.lft.*.lft != null) and (q.*.lft.*.lft.*.typ == @as(c_int, 260)))) {
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
            }
            _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("set"), @constCast("LHS->lft && (LHS->lft->typ == NAME)"));
            tok2txt(q.*.lft.*.lft, __acrt_iob_func(2));
            show_error(__acrt_iob_func(2), q.*.lft.*.lft.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            return;
        }
        _ = !!(q.*.rgt != null) or ((blk: {
            _assert("RHS", "cobra_prog.y", 3252);
            break :blk 0;
        }) != 0);
        eval_prog(ref_p, q.*.rgt, rv, ix);
        tmp.s = derive_string(ref_p, q.*.lft.*.rgt, ix, null);
        tmp.rtyp = STR;
        if (q.*.lft.*.core != null) {
            _ = fprintf(__acrt_iob_func(2), "error: invalid assignment to %s[%s] ^ expr\n", q.*.lft.*.lft.*.s, tmp.s);
            rv.*.rtyp = STP;
            show_error(__acrt_iob_func(2), q.*.lnr);
            return;
        }
        if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 2)) {
            _ = fprintf(__acrt_iob_func(2), "type %d val %f %s[%s]\n", rv.*.rtyp, rv.*.val, q.*.lft.*.lft.*.s, tmp.s);
        }
        set_aname(q.*.lft.*.lft, &tmp, rv, ix);
        return;
    }
    if (q.*.lft.*.typ == @as(c_int, 260)) {
        eval_prog(ref_p, q.*.rgt, rv, ix);
        set_var(q.*.lft, rv, ix);
        return;
    }
    if ((q.*.lft.*.typ != @as(c_int, '.')) or ((q.*.lft.*.lft != null) and !(q.*.lft.*.rgt != null))) {
        _ = printf("%d: bad lhs in assignment, expecting [name].[mark], saw: ", q.*.lnr);
        tok2txt(q.*.lft, __acrt_iob_func(1));
        rv.*.rtyp = STP;
        return;
    }
    if (q.*.lft.*.rgt != null) {
        if (((q.*.lft.*.rgt.*.typ == @as(c_int, 306)) or (q.*.lft.*.rgt.*.typ == @as(c_int, 307))) or (q.*.lft.*.rgt.*.typ == @as(c_int, 291))) {
            eval_prog(ref_p, q.*.rgt, rv, ix);
            if (!(rv.*.rtyp == @as(Renum, STR))) {
                if (Ncore > @as(c_int, 1)) {
                    _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                }
                _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs = (a)"), @constCast("rv->rtyp == STR"));
                tok2txt(q.*.rgt, __acrt_iob_func(2));
                show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                rv.*.rtyp = STP;
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                return;
            }
            if (q.*.lft.*.lft != null) {
                var n: [*c]Var_nm = undefined;
                _ = &n;
                blk: {
                    switch (q.*.lft.*.lft.*.typ) {
                        @as(c_int, 278), @as(c_int, 277), @as(c_int, 304), @as(c_int, 305) => {
                            eval_prog(ref_p, q.*.lft.*.lft, rv, ix);
                            if (!(rv.*.rtyp == @as(Renum, PTR))) {
                                if (Ncore > @as(c_int, 1)) {
                                    _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                                }
                                _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("special"), @constCast("rv->rtyp == PTR"));
                                tok2txt(q.*.lft.*.lft, __acrt_iob_func(2));
                                show_error(__acrt_iob_func(2), q.*.lft.*.lft.*.lnr);
                                rv.*.rtyp = STP;
                                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                                return;
                            }
                            n = &dummy;
                            n.*.pm = rv.*.ptr;
                            break :blk;
                        },
                        else => {
                            n = get_var(ref_p, q.*.lft.*.lft, rv, ix);
                            break :blk;
                        },
                    }
                }
                if (rv.*.rtyp == @as(Renum, 0)) {
                    rv.*.rtyp = PTR;
                }
                if (rv.*.rtyp == @as(Renum, PTR)) {
                    blk: {
                        switch (q.*.lft.*.rgt.*.typ) {
                            @as(c_int, 306) => {
                                n.*.pm.*.txt = rv.*.s;
                                n.*.pm.*.len = @bitCast(@as(c_ushort, @truncate(strlen(rv.*.s))));
                                break :blk;
                            },
                            @as(c_int, 307) => {
                                n.*.pm.*.typ = rv.*.s;
                                break :blk;
                            },
                            @as(c_int, 291) => {
                                n.*.pm.*.fnm = rv.*.s;
                                break :blk;
                            },
                            else => {},
                        }
                    }
                    return;
                }
                _ = fprintf(__acrt_iob_func(2), "line %d: error: unexpected type '", q.*.lft.*.lnr);
                what_type(__acrt_iob_func(2), rv.*.rtyp);
                _ = fprintf(__acrt_iob_func(2), "' (%d) in assignment to '%s.%s'\n", rv.*.rtyp, q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
                show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
            } else if (p != null) {
                blk: {
                    switch (q.*.lft.*.rgt.*.typ) {
                        @as(c_int, 306) => {
                            p.*.txt = rv.*.s;
                            p.*.len = @bitCast(@as(c_ushort, @truncate(strlen(rv.*.s))));
                            break :blk;
                        },
                        @as(c_int, 307) => {
                            p.*.typ = rv.*.s;
                            break :blk;
                        },
                        @as(c_int, 291) => {
                            p.*.fnm = rv.*.s;
                            break :blk;
                        },
                        else => {},
                    }
                }
            }
            return;
        }
        if ((((q.*.lft.*.rgt.*.typ == @as(c_int, 295)) or (q.*.lft.*.rgt.*.typ == @as(c_int, 299))) or (q.*.lft.*.rgt.*.typ == @as(c_int, 298))) or (q.*.lft.*.rgt.*.typ == @as(c_int, 300))) {
            var n: [*c]Var_nm = undefined;
            _ = &n;
            eval_prog(ref_p, q.*.rgt, rv, ix);
            if (rv.*.rtyp != @as(Renum, PTR)) {
                _ = fprintf(__acrt_iob_func(2), "line %d: bad rhs in asgn (type %d), saw ", q.*.rgt.*.lnr, rv.*.rtyp);
                tok2txt(q.*.rgt, __acrt_iob_func(2));
                rv.*.rtyp = STP;
                show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                return;
            }
            if (!(q.*.lft.*.lft != null)) {
                n = &dummy;
                n.*.pm = p;
            } else {
                n = get_var(ref_p, q.*.lft.*.lft, &tmp, ix);
                if (!(n.*.rtyp != 0)) {
                    n.*.rtyp = PTR;
                }
                if ((n.*.rtyp != @as(Renum, PTR)) or !(n.*.pm != null)) {
                    _ = fprintf(__acrt_iob_func(2), "line %d: error: type error in assignment to %s '", q.*.lft.*.lnr, n.*.nm);
                    what_type(__acrt_iob_func(2), n.*.rtyp);
                    _ = fprintf(__acrt_iob_func(2), "' in '%s.%s'\n", q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
                    rv.*.rtyp = STP;
                    return;
                }
            }
            blk: {
                switch (q.*.lft.*.rgt.*.typ) {
                    @as(c_int, 295) => {
                        n.*.pm.*.bound = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 299) => {
                        n.*.pm.*.prv = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 298) => {
                        n.*.pm.*.nxt = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 300) => {
                        n.*.pm.*.jmp = rv.*.ptr;
                        break :blk;
                    },
                    else => {},
                }
            }
            return;
        }
        pp = p;
        qq = q.*.lft.*.rgt;
        if (((q.*.lft.*.typ == @as(c_int, '.')) and (q.*.lft.*.lft != null)) and (q.*.lft.*.lft.*.typ == @as(c_int, 260))) {
            var vn: [*c]Var_nm = undefined;
            _ = &vn;
            vn = get_var(ref_p, q.*.lft.*.lft, rv, ix);
            if (!(vn != null)) {
                _ = fprintf(__acrt_iob_func(2), "error: no such variable\n");
                __zibra_goto("bad");
            }
            if (vn.*.rtyp != @as(Renum, PTR)) {
                _ = fprintf(__acrt_iob_func(2), "error: wrong variable type of %s (saw %d, expecting token ref %d)\n", vn.*.nm, vn.*.rtyp, PTR);
                __zibra_goto("bad");
            }
            pp = vn.*.pm;
        }
        __zibra_label("more");
        if ((qq.*.typ == @as(c_int, '.')) and (pp != null)) {
            if (qq.*.lft != null) {
                blk: {
                    switch (qq.*.lft.*.typ) {
                        @as(c_int, 300) => {
                            pp = pp.*.jmp;
                            break :blk;
                        },
                        @as(c_int, 295) => {
                            pp = pp.*.bound;
                            break :blk;
                        },
                        @as(c_int, 298) => {
                            pp = pp.*.nxt;
                            break :blk;
                        },
                        @as(c_int, 299) => {
                            pp = pp.*.prv;
                            break :blk;
                        },
                        else => {
                            __zibra_label("bad");
                            _ = fprintf(__acrt_iob_func(2), "error: bad dot chain on lhs of asgn\n");
                            show_error(__acrt_iob_func(2), qq.*.lnr);
                            rv.*.rtyp = STP;
                            return;
                        },
                    }
                }
            }
            if (!(pp != null)) {
                _ = fprintf(__acrt_iob_func(2), "error: pp\n");
                __zibra_goto("bad");
            }
            if (qq.*.rgt.*.typ == @as(c_int, '.')) {
                qq = qq.*.rgt;
                __zibra_goto("more");
            }
            eval_prog(ref_p, q.*.rgt, rv, ix);
            blk: {
                switch (qq.*.rgt.*.typ) {
                    @as(c_int, 291), @as(c_int, 307), @as(c_int, 306) => {
                        if (rv.*.rtyp != @as(Renum, STR)) {
                            _ = fprintf(__acrt_iob_func(2), "error: type of rhs should be string\n");
                            __zibra_goto("bad");
                        }
                        break :blk;
                    },
                    @as(c_int, 289), @as(c_int, 288), @as(c_int, 287), @as(c_int, 286), @as(c_int, 285), @as(c_int, 283), @as(c_int, 284) => {
                        if (rv.*.rtyp != @as(Renum, VAL)) {
                            _ = fprintf(__acrt_iob_func(2), "error: type of rhs should be integer\n");
                            __zibra_goto("bad");
                        }
                        break :blk;
                    },
                    @as(c_int, 300), @as(c_int, 295), @as(c_int, 298), @as(c_int, 299) => {
                        if (rv.*.rtyp != @as(Renum, PTR)) {
                            _ = fprintf(__acrt_iob_func(2), "error: type of rhs should be token ref\n");
                            __zibra_goto("bad");
                        }
                        break :blk;
                    },
                    else => {},
                }
            }
            blk: {
                switch (qq.*.rgt.*.typ) {
                    @as(c_int, 291) => {
                        pp.*.fnm = rv.*.s;
                        break :blk;
                    },
                    @as(c_int, 307) => {
                        pp.*.typ = rv.*.s;
                        break :blk;
                    },
                    @as(c_int, 306) => {
                        pp.*.txt = rv.*.s;
                        break :blk;
                    },
                    @as(c_int, 289) => {
                        pp.*.lnr = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 288) => {
                        pp.*.seq = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 287) => {
                        pp.*.mark = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 285) => {
                        pp.*.curly = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 283) => {
                        pp.*.round = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 284) => {
                        pp.*.bracket = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 286) => {
                        pp.*.len = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 300) => {
                        pp.*.jmp = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 295) => {
                        pp.*.bound = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 298) => {
                        pp.*.nxt = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, 299) => {
                        pp.*.prv = rv.*.ptr;
                        break :blk;
                    },
                    else => {
                        _ = fprintf(__acrt_iob_func(2), "error: unexpected type %d\n", qq.*.rgt.*.typ);
                        __zibra_goto("bad");
                    },
                }
            }
            return;
        }
        if (((((((q.*.lft.*.rgt.*.typ != @as(c_int, 287)) and (q.*.lft.*.rgt.*.typ != @as(c_int, 286))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 283))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 285))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 284))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 289))) and (q.*.lft.*.rgt.*.typ != @as(c_int, 288))) {
            _ = fprintf(__acrt_iob_func(2), "line %d: error: bad lhs in asgn, saw: .", q.*.lft.*.lnr);
            tok2txt(q.*.lft.*.rgt, __acrt_iob_func(2));
            show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
            rv.*.rtyp = STP;
            return;
        }
        eval_prog(ref_p, q.*.rgt, rv, ix);
        if ((rv.*.rtyp == @as(Renum, STR)) and (isdigit(@as(uchar, rv.*.s[@as(c_int, 0)])) != 0)) {
            rv.*.rtyp = VAL;
            rv.*.val = @floatCast(atof(rv.*.s));
        } else if (rv.*.rtyp != @as(Renum, VAL)) {
            _ = printf("token: '%s'\n", rv.*.s);
        }
        if (!(rv.*.rtyp == @as(Renum, VAL))) {
            if (Ncore > @as(c_int, 1)) {
                _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
            }
            _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs = (2)"), @constCast("rv->rtyp == VAL"));
            tok2txt(q.*.rgt, __acrt_iob_func(2));
            show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
            rv.*.rtyp = STP;
            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
            return;
        }
        if (q.*.lft.*.lft != null) {
            var n: [*c]Var_nm = get_var(ref_p, q.*.lft.*.lft, &tmp, ix);
            _ = &n;
            if (!(n != null)) {
                rv.*.rtyp = STP;
                return;
            }
            if (!(n.*.rtyp != 0)) {
                n.*.rtyp = PTR;
            }
            if (!(n.*.pm != null)) {
                n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 135)));
                n.*.pm.*.fnm = blk: {
                    const tmp_1 = blk_1: {
                        const tmp_2 = @constCast("");
                        n.*.pm.*.typ = tmp_2;
                        break :blk_1 tmp_2;
                    };
                    n.*.pm.*.txt = tmp_1;
                    break :blk tmp_1;
                };
                n.*.pm.*.len = 0;
                n.*.pm.*.seq = -@as(c_int, 1);
            }
            if (n.*.rtyp == @as(Renum, PTR)) {
                blk: {
                    switch (q.*.lft.*.rgt.*.typ) {
                        @as(c_int, 287) => {
                            n.*.pm.*.mark = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 288) => {
                            n.*.pm.*.seq = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 286) => {
                            n.*.pm.*.len = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 283) => {
                            n.*.pm.*.round = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 285) => {
                            n.*.pm.*.curly = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 284) => {
                            n.*.pm.*.bracket = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        @as(c_int, 289) => {
                            n.*.pm.*.lnr = @intFromFloat(rv.*.val);
                            break :blk;
                        },
                        else => {},
                    }
                }
                return;
            }
            if (n.*.rtyp != @as(Renum, VAL)) {
                _ = fprintf(__acrt_iob_func(2), "line %d: error: type error in assignment to %s '", q.*.lft.*.lnr, n.*.nm);
                what_type(__acrt_iob_func(2), tmp.rtyp);
                _ = fprintf(__acrt_iob_func(2), "' in '%s.%s'\n", q.*.lft.*.lft.*.s, q.*.lft.*.rgt.*.s);
                rv.*.rtyp = STP;
                return;
            }
            blk: {
                switch (n.*.rtyp) {
                    @as(Renum, VAL) => {
                        n.*.v = rv.*.val;
                        break :blk;
                    },
                    @as(Renum, STP), @as(Renum, PRCD) => {
                        break :blk;
                    },
                    else => {
                        _ = fprintf(__acrt_iob_func(2), "cannot happen, unknown type in assignment\n");
                        rv.*.rtyp = STP;
                        break :blk;
                    },
                }
            }
        } else if (p != null) {
            blk: {
                switch (q.*.lft.*.rgt.*.typ) {
                    @as(c_int, 287) => {
                        p.*.mark = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 289) => {
                        p.*.lnr = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 288) => {
                        p.*.seq = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 286) => {
                        p.*.len = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 283) => {
                        p.*.round = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 285) => {
                        p.*.curly = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    @as(c_int, 284) => {
                        p.*.bracket = @intFromFloat(rv.*.val);
                        break :blk;
                    },
                    else => {
                        _ = printf("cannot happen -- unknown typ in assign\n");
                        break :blk;
                    },
                }
            }
        }
        return;
    }
    eval_prog(ref_p, q.*.rgt, rv, ix);
    if (!(rv.*.rtyp == @as(Renum, PTR))) {
        if (Ncore > @as(c_int, 1)) {
            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
        }
        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rhs = (3)"), @constCast("rv->rtyp == PTR"));
        tok2txt(q.*.rgt, __acrt_iob_func(2));
        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
        rv.*.rtyp = STP;
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (!(ref_p.* != null) or !(rv.*.ptr != null)) {
        if (((p == tokrange[@bitCast(@as(isize, @intCast(ix)))].*.upto) and (q.*.rgt.*.typ == @as(c_int, '.'))) and (q.*.rgt.*.rgt.*.typ == @as(c_int, 298))) {
            return;
        }
        if (((p == tokrange[@bitCast(@as(isize, @intCast(ix)))].*.from) and (q.*.rgt.*.typ == @as(c_int, '.'))) and (q.*.rgt.*.rgt.*.typ == @as(c_int, 299))) {
            return;
        }
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        rv.*.rtyp = STP;
    } else {
        ref_p.* = rv.*.ptr;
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
    if (((q.*.typ == @as(c_int, '.')) and (@as(?*anyopaque, @ptrCast(@alignCast(q.*.lft))) == @as(?*anyopaque, null))) and (@as(?*anyopaque, @ptrCast(@alignCast(q.*.rgt))) != @as(?*anyopaque, null))) {
        q = q.*.rgt;
    }
    blk: {
        switch (q.*.typ) {
            @as(c_int, 291) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.fnm else @constCast("");
                break :blk;
            },
            @as(c_int, 307) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.typ else @constCast("");
                break :blk;
            },
            @as(c_int, 306) => {
                rv.*.rtyp = STR;
                rv.*.s = if (p != null) p.*.txt else @constCast("");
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
                _ = fprintf(__acrt_iob_func(2), "error: bad dot chain, saw type %d (%p)\n", q.*.typ, @as(?*anyopaque, @ptrCast(@alignCast(q.*.lft))));
                show_error(__acrt_iob_func(2), q.*.lnr);
                break :blk;
            },
        }
    }
}
pub fn do_dot(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int, arg_p: [*c]Prim) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p = arg_p;
    _ = &p;
    if (!(q.*.lft != null) and !(q.*.rgt != null)) {
        rv.*.rtyp = PTR;
        rv.*.ptr = p;
    } else if (!(q.*.lft != null)) {
        eval_prog(ref_p, q.*.rgt, rv, ix);
    } else {
        var n: [*c]Var_nm = null;
        _ = &n;
        var dummy: Var_nm = undefined;
        _ = &dummy;
        _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
            _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3707);
            break :blk 0;
        }) != 0);
        if (q.*.rgt.*.typ == @as(c_int, '.')) {
            if (q.*.lft.*.typ != @as(c_int, 260)) {
                _ = fprintf(__acrt_iob_func(2), "error: bad dot-chain, saw type %d\n", q.*.lft.*.typ);
                rv.*.rtyp = STP;
                return;
            }
            n = get_var(ref_p, q.*.lft, rv, ix);
            if (n.*.rtyp != @as(Renum, PTR)) {
                if (false) {
                    _ = fprintf(__acrt_iob_func(2), "%s returns non-ptr, type %d\n", q.*.lft.*.s, n.*.rtyp);
                }
                __zibra_label("fallback");
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                return;
            }
            p = n.*.pm;
            q = q.*.rgt;
            if (!(q.*.rgt != null)) {
                _ = fprintf(__acrt_iob_func(2), "error: cannot happen: no field spec\n");
                rv.*.rtyp = STP;
                return;
            }
            __zibra_label("again");
            if (q.*.typ == @as(c_int, '.')) {
                if (!(q.*.lft != null)) {
                    get_field(p, q.*.rgt, rv);
                    return;
                }
                get_field(p, q.*.lft, rv);
                if (rv.*.rtyp != @as(Renum, PTR)) {
                    if (false) {
                        _ = fprintf(__acrt_iob_func(2), "%s returns non-ptr (typ %d)\n", q.*.lft.*.s, rv.*.rtyp);
                    }
                    __zibra_goto("fallback");
                }
                p = rv.*.ptr;
                q = q.*.rgt;
                if (q.*.typ != @as(c_int, '.')) {
                    get_field(p, q, rv);
                    return;
                }
                __zibra_goto("again");
            }
            get_field(p, q, rv);
            return;
        } else {
            blk: {
                switch (q.*.lft.*.typ) {
                    @as(c_int, 278), @as(c_int, 277), @as(c_int, 304), @as(c_int, 305) => {
                        eval_prog(ref_p, q.*.lft, rv, ix);
                        if (!(rv.*.rtyp == @as(Renum, PTR))) {
                            if (Ncore > @as(c_int, 1)) {
                                _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                            }
                            _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("dodot"), @constCast("rv->rtyp == PTR"));
                            tok2txt(q.*.lft, __acrt_iob_func(2));
                            show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                            rv.*.rtyp = STP;
                            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                            return;
                        }
                        n = &dummy;
                        n.*.pm = rv.*.ptr;
                        break :blk;
                    },
                    @as(c_int, '.') => {
                        eval_prog(ref_p, q.*.lft, rv, ix);
                        if (rv.*.rtyp == @as(Renum, PTR)) {
                            n = &dummy;
                            n.*.pm = rv.*.ptr;
                        }
                        break :blk;
                    },
                    else => {
                        n = get_var(ref_p, q.*.lft, rv, ix);
                        break :blk;
                    },
                }
            }
        }
        if (!(n != null)) {
            return;
        }
        blk: {
            switch (rv.*.rtyp) {
                @as(Renum, VAL) => {
                    _ = !!(@as(?*anyopaque, @ptrCast(@alignCast(n))) != @as(?*anyopaque, null)) or ((blk_1: {
                        _assert("n != NULL", "cobra_prog.y", 3788);
                        break :blk_1 0;
                    }) != 0);
                    rv.*.val = n.*.v;
                    break :blk;
                },
                @as(Renum, STR) => {
                    rv.*.s = n.*.s;
                    break :blk;
                },
                @as(Renum, PTR) => {
                    rv.*.ptr = n.*.pm;
                    if (rv.*.ptr != null) {
                        var z: [*c]Prim = n.*.pm;
                        _ = &z;
                        eval_prog(&z, q.*.rgt, rv, ix);
                        break :blk;
                    }
                    rv.*.val = @floatFromInt(@as(c_int, 0));
                    rv.*.rtyp = VAL;
                    break :blk;
                },
                else => {
                    break :blk;
                },
            }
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
pub fn convert2string(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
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
                _ = fprintf(__acrt_iob_func(2), "line %d: error: unexpected type of index (%d)\n", q.*.lnr, rv.*.rtyp);
                _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk_1: {
                    _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3839);
                    break :blk_1 0;
                }) != 0);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.s = @constCast("?");
                break :blk;
            },
        }
    }
    rv.*.rtyp = STR;
}
pub export fn derive_string(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, ix: c_int, arg_usethis: [*c]const u8) [*c]u8 {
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
pub fn bad_param_counts(arg_s: [*c]const u8, arg_f: [*c]Lextok, arg_a: [*c]Lextok, arg_ix: c_int) callconv(.c) c_int {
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
        _ = fprintf(__acrt_iob_func(2), "error: too %s parameters in fct call of %s()\n", if (na > nf) @constCast("many") else @constCast("few"), s);
        show_error(__acrt_iob_func(2), a.*.lnr);
    }
    return @intFromBool(na != nf);
}
pub fn cpush(arg_ref_p: [*c][*c]Prim, arg_s: [*c]const u8, arg_formals: [*c]Lextok, arg_actuals: [*c]Lextok, arg_ra: [*c]Lextok, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var s = arg_s;
    _ = &s;
    var formals = arg_formals;
    _ = &formals;
    var actuals = arg_actuals;
    _ = &actuals;
    var ra = arg_ra;
    _ = &ra;
    _ = &ix;
    var cframe: [*c]Cstack = undefined;
    _ = &cframe;
    const static_local_warned = struct {
        var warned: c_int = 0;
    };
    _ = &static_local_warned;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3925);
        break :blk 0;
    }) != 0);
    {
        cframe = cstack[@bitCast(@as(isize, @intCast(ix)))];
        while (cframe != null) : (cframe = cframe.*.nxt) {
            if (strcmp(cframe.*.nm, s) == @as(c_int, 0)) {
                if (!(static_local_warned.warned != 0) and (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 1))) {
                    _ = printf("line %d: warning: recursive call of %s()\n", if (actuals != null) actuals.*.lnr else @as(c_int, 0), s);
                    static_local_warned.warned = 1;
                }
                break;
            }
        }
    }
    if (Cdepth[@bitCast(@as(isize, @intCast(ix)))] >= @as(c_int, 512)) {
        _ = fprintf(__acrt_iob_func(2), "error: max stackdepth of %d exceeded\n", @as(c_int, 512));
        __zibra_label("giveup");
        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
        return;
    }
    if (c_free[@bitCast(@as(isize, @intCast(ix)))] != null) {
        cframe = c_free[@bitCast(@as(isize, @intCast(ix)))];
        c_free[@bitCast(@as(isize, @intCast(ix)))] = c_free[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
    } else {
        cframe = @ptrCast(@alignCast(hmalloc(@sizeOf(Cstack), ix, 139)));
    }
    if (bad_param_counts(s, formals, actuals, ix) != 0) {
        __zibra_goto("giveup");
    }
    cframe.*.nm = s;
    cframe.*.ra = ra;
    cframe.*.formals = formals;
    cframe.*.actuals = actuals;
    cframe.*.nxt = cstack[@bitCast(@as(isize, @intCast(ix)))];
    cstack[@bitCast(@as(isize, @intCast(ix)))] = cframe;
    Cdepth[@bitCast(@as(isize, @intCast(ix)))] += 1;
    set_actuals(ref_p, s, formals, actuals, ix);
}
pub fn cpop(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]Lextok {
    var s = arg_s;
    _ = &s;
    _ = &ix;
    var c: [*c]Cstack = undefined;
    _ = &c;
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 3967);
        break :blk 0;
    }) != 0);
    if ((cstack[@bitCast(@as(isize, @intCast(ix)))] != null) and (!(s != null) or (strcmp(cstack[@bitCast(@as(isize, @intCast(ix)))].*.nm, s) == @as(c_int, 0)))) {
        c = cstack[@bitCast(@as(isize, @intCast(ix)))];
        cstack[@bitCast(@as(isize, @intCast(ix)))] = cstack[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
        c.*.nxt = c_free[@bitCast(@as(isize, @intCast(ix)))];
        c_free[@bitCast(@as(isize, @intCast(ix)))] = c;
        Cdepth[@bitCast(@as(isize, @intCast(ix)))] -= 1;
        rm_aname("", 0, ix);
        return c.*.ra;
    }
    _ = fprintf(__acrt_iob_func(2), "error(%d): cannot happen: POP %s fails\n", ix, if (s != null) s else @as([*c]const u8, @ptrCast(@alignCast(@constCast("")))));
    return null;
}
pub fn unwind_stack(ix: c_int) callconv(.c) void {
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
pub fn set_pre(arg_ref_p: [*c][*c]Prim, arg_t: [*c]Lextok, arg_ix: c_int, arg_txt: c_int) callconv(.c) [*c]u8 {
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
            return @constCast("");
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
                                    j = @intFromFloat(n.*.v);
                                    break :blk;
                                },
                                @as(Renum, STR) => {
                                    if (isdigit(@as(uchar, n.*.s[@as(c_int, 0)])) != 0) {
                                        j = @intFromFloat(atof(n.*.s));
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
pub fn do_sum(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_ix: c_int) callconv(.c) c_int {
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
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    if ((((strcmp(b, "|") == @as(c_int, 0)) or (strcmp(b, "&") == @as(c_int, 0))) or (strcmp(b, "^") == @as(c_int, 0))) or (strlen(b) == @as(usize, 0))) {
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
    if ((((strcmp(b, "|") == @as(c_int, 0)) or (strcmp(b, "&") == @as(c_int, 0))) or (strcmp(b, "^") == @as(c_int, 0))) or (strlen(b) == @as(usize, 0))) {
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
    _ = &ix;
    var z: [*c]Prim = undefined;
    _ = &z;
    var n: c_int = undefined;
    _ = &n;
    if (!(flist != null)) {
        flist = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore))) *% @sizeOf([*c]FHtab), 83)));
        _ = fct_defs_range(@ptrCast(@alignCast(@constCast(&ix))));
    }
    {
        n = 0;
        while (n < @as(c_int, 512)) : (n += 1) {
            z = flist[@bitCast(@as(isize, @intCast(ix)))].*.fht[@bitCast(@as(isize, @intCast(n)))].*.p;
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
    _ = &ix;
    _ = clear_range(@ptrCast(@alignCast(@constCast(&ix))));
}
pub fn new_scalar(arg_s: [*c]u8, arg_ix: c_int) callconv(.c) void {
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
pub fn bad_ref(arg_n: [*c]const Var_nm, arg_rv: [*c]const Rtype, arg_from: [*c]const Lextok) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    var rv = arg_rv;
    _ = &rv;
    var from = arg_from;
    _ = &from;
    if (!(n != null)) {
        _ = fprintf(__acrt_iob_func(2), "error: '%s' not found\n", from.*.s);
    } else if (rv.*.rtyp != @as(Renum, PTR)) {
        _ = fprintf(__acrt_iob_func(2), "error: '%s' bad token ref, type %d\n", from.*.s, rv.*.rtyp);
    }
}
pub fn handle_arg(arg_ref_p: [*c][*c]Prim, arg_from: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) [*c]Prim {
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
pub fn get_cumulative(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_with_start: c_int, ix: c_int) callconv(.c) c_int {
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
        sv = @intFromFloat(rv.*.val);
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
pub fn name_to_set(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_ix: c_int) callconv(.c) void {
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
                        _ = fprintf(__acrt_iob_func(2), "warning: no such set '%s'\n", if ((v != null) and (v.*.s != null)) v.*.s else n.*.s);
                    }
                }
                rv.*.rtyp = PTR;
                break :blk;
            },
            else => {
                _ = fprintf(__acrt_iob_func(2), "error: pset arg is not a name, variable, or string'\n");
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
pub fn convert_list2set(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) callconv(.c) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var lst: [*c]Var_nm = undefined;
    _ = &lst;
    var nm: [*c]Prim = undefined;
    _ = &nm;
    if ((((!(q != null) or !(q.*.lft != null)) or !(q.*.rgt != null)) or (q.*.rgt.*.typ != @as(c_int, 259))) or (q.*.lft.*.typ != @as(c_int, 260))) {
        _ = fprintf(__acrt_iob_func(2), "error: usage list2set listname \"setname\"\n");
        __zibra_goto("out");
    }
    lst = get_var(ref_p, q.*.lft, rv, ix);
    if ((!(lst != null) or !(lst.*.pm != null)) or (lst.*.rtyp != @as(Renum, PTR))) {
        _ = fprintf(__acrt_iob_func(2), "error: no list '%s'\n", q.*.lft.*.s);
        __zibra_label("out");
        if (q != null) {
            show_error(__acrt_iob_func(2), q.*.lnr);
        }
        rv.*.rtyp = 275;
        return;
    }
    {
        nm = lst.*.pm;
        while (nm != null) : (nm = nm.*.nxt) {
            add_pattern(q.*.rgt.*.s, "list2set", nm.*.jmp, nm.*.bound, ix);
        }
    }
}
pub fn dot_chain(arg_p: [*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, arg_ix: c_int) callconv(.c) void {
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
pub export fn eval_prog(arg_ref_p: [*c][*c]Prim, arg_q: [*c]Lextok, arg_rv: [*c]Rtype, ix: c_int) void {
    var ref_p = arg_ref_p;
    _ = &ref_p;
    var q = arg_q;
    _ = &q;
    var rv = arg_rv;
    _ = &rv;
    _ = &ix;
    var p: [*c]Prim = undefined;
    _ = &p;
    var tmp: Rtype = undefined;
    _ = &tmp;
    _ = memset(@ptrCast(@alignCast(&tmp)), 0, @sizeOf(Rtype));
    _ = !!((ix >= @as(c_int, 0)) and (ix < Ncore)) or ((blk: {
        _assert("ix >= 0 && ix < Ncore", "cobra_prog.y", 4665);
        break :blk 0;
    }) != 0);
    _ = !!(@as(?*anyopaque, @ptrCast(@alignCast(sep))) != @as(?*anyopaque, null)) or ((blk: {
        _assert("sep != NULL", "cobra_prog.y", 4666);
        break :blk 0;
    }) != 0);
    sep[@bitCast(@as(isize, @intCast(ix)))].Nest += 1;
    __zibra_label("next");
    if (!(q != null) or (sep[@bitCast(@as(isize, @intCast(ix)))].T_stop != 0)) {
        if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
            nest = sep[@bitCast(@as(isize, @intCast(ix)))].Nest;
            doindent();
            _ = printf("--%s\n", if (!(q != null)) @constCast("path ends") else @constCast("stopped"));
        }
        sep[@bitCast(@as(isize, @intCast(ix)))].Nest -= 1;
        if (!(rv.*.rtyp != 0)) {
            rv.*.rtyp = VAL;
            rv.*.val = @floatFromInt(@as(c_int, 0));
        }
        return;
    }
    p = ref_p.*;
    rv.*.rtyp = VAL;
    rv.*.val = @floatFromInt(@as(c_int, 0));
    p_lnr = q.*.lnr;
    if (sep[@bitCast(@as(isize, @intCast(ix)))].Verbose > @as(c_int, 2)) {
        lock_other(ix);
        _ = fprintf(__acrt_iob_func(2), "%d: [seq %d ln %d] EVAL_PROG typ %3d ", ix, p.*.seq, p.*.lnr, q.*.typ);
        tok2txt(q, __acrt_iob_func(1));
        _ = fflush(__acrt_iob_func(1));
        unlock_other(ix);
    }
    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
        doindent();
        _ = printf("%d | %d | %d ::%d:'%s:%d: %s:%s'\t", q.*.tag, if (q.*.a != null) @as(c_int, q.*.a.*.tag) else @as(c_int, 0), if (q.*.b != null) @as(c_int, q.*.b.*.tag) else @as(c_int, 0), p.*.seq, p.*.fnm, p.*.lnr, p.*.typ, p.*.txt);
        tok2txt(q, __acrt_iob_func(1));
    }
    blk: {
        switch (q.*.typ) {
            @as(c_int, 258) => {
                rv.*.val = @floatFromInt(q.*.val);
                break :blk;
            },
            @as(c_int, 327) => {
                rv.*.val = @floatFromInt(@as(c_int, 1));
                break :blk;
            },
            @as(c_int, 328) => {
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, '#') => {
                rv.*.val = @floatFromInt(@intFromBool(!(strcmp(if (p != null) p.*.txt else @constCast(""), q.*.rgt.*.s) != 0)));
                break :blk;
            },
            @as(c_int, '@') => {
                rv.*.val = @floatFromInt(ref_at_type(p, q.*.rgt.*.s));
                break :blk;
            },
            @as(c_int, 315) => {
                rv.*.val = @floatFromInt(ix);
                break :blk;
            },
            @as(c_int, 316) => {
                rv.*.val = @floatFromInt(Ncore);
                break :blk;
            },
            @as(c_int, 277) => {
                rv.*.ptr = tokrange[@bitCast(@as(isize, @intCast(ix)))].*.from;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 278) => {
                rv.*.ptr = tokrange[@bitCast(@as(isize, @intCast(ix)))].*.upto;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 304) => {
                rv.*.ptr = prim;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 305) => {
                rv.*.ptr = plst;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 331) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("marks"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(nr_marks_int(@intFromFloat(rv.*.val), ix));
                break :blk;
            },
            @as(c_int, 311) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("int"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                _ = sprintf(rv.*.s, "%d", @as(c_int, @intFromFloat(round(atof(rv.*.s)))));
                break :blk;
            },
            @as(c_int, 312) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("tofloat"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                _ = sprintf(rv.*.s, "%f", atof(rv.*.s));
                break :blk;
            },
            @as(c_int, 279) => {
                if (!((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 260)))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("size"), @constCast("q->rgt && q->rgt->typ == NAME"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(array_sz(q.*.rgt.*.s, ix));
                break :blk;
            },
            @as(c_int, 317) => {
                rv.*.val = @floatFromInt(do_sum(ref_p, q.*.rgt, rv, ix));
                break :blk;
            },
            @as(c_int, 280) => {
                if (!((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 260)))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("retrieve"), @constCast("q->rgt && q->rgt->typ == NAME"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("index2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.rtyp = STR;
                rv.*.s = array_ix(q.*.rgt.*.s, @intFromFloat(rv.*.val), ix);
                break :blk;
            },
            @as(c_int, 314) => {
                {
                    var a: [*c]Prim = undefined;
                    _ = &a;
                    var b: [*c]Prim = undefined;
                    _ = &b;
                    eval_prog(ref_p, q.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, PTR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("set_range1"), @constCast("rv->rtyp == PTR"));
                        tok2txt(q.*.lft, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    a = rv.*.ptr;
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, PTR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("set_range2"), @constCast("rv->rtyp == PTR"));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    b = rv.*.ptr;
                    set_ranges(a, b, 10);
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 309) => {
                substr(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 354) => {
                convert_list2set(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 313) => {
                split(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 310) => {
                gsub(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 320) => {
                do_strstr(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 321) => {
                do_strrstr(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 319) => {
                do_strcmp(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 318) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, STR))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("strlen"), @constCast("rv->rtyp == STR"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(strlen(rv.*.s));
                break :blk;
            },
            @as(c_int, 357) => {
                {
                    var str: [*c]u8 = undefined;
                    _ = &str;
                    if (!(q.*.lft != null) or !(q.*.rgt != null)) {
                        _ = fprintf(__acrt_iob_func(2), "error: missing arg to open\n");
                        __zibra_goto("error_case");
                    }
                    if (q.*.rgt.*.typ != @as(c_int, 259)) {
                        eval_prog(ref_p, q.*.rgt, rv, ix);
                        if (rv.*.rtyp != @as(Renum, STR)) {
                            _ = fprintf(__acrt_iob_func(2), "error: args to 'open' should be strings\n");
                            __zibra_goto("error_case");
                        }
                        str = rv.*.s;
                    } else {
                        str = q.*.rgt.*.s;
                    }
                    if (((q.*.lft.*.typ != @as(c_int, 260)) and (q.*.lft.*.typ != @as(c_int, 259))) or (((strcmp(q.*.lft.*.s, "r") != @as(c_int, 0)) and (strcmp(q.*.lft.*.s, "w") != @as(c_int, 0))) and (strcmp(q.*.lft.*.s, "a") != @as(c_int, 0)))) {
                        _ = fprintf(__acrt_iob_func(2), "error: the second arg to 'open' should be r, w, or a\n");
                        __zibra_goto("error_case");
                    }
                    rv.*.rtyp = PTR;
                    rv.*.ptr = @ptrCast(@alignCast(fopen(@ptrCast(@alignCast(str)), @ptrCast(@alignCast(q.*.lft.*.s)))));
                    if (@as(?*anyopaque, @ptrCast(@alignCast(rv.*.ptr))) == @as(?*anyopaque, null)) {
                        _ = fprintf(__acrt_iob_func(2), "error: 'open %s %s' failed\n", str, q.*.lft.*.s);
                        __zibra_goto("error_case");
                    }
                }
                break :blk;
            },
            @as(c_int, 358) => {
                if (!(q.*.rgt != null) or (q.*.rgt.*.typ != @as(c_int, 260))) {
                    _ = fprintf(__acrt_iob_func(2), "error: arg to 'close' must be a varname\n");
                    __zibra_goto("error_case");
                }
                {
                    var vn: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &vn;
                    if (!(@as(?*anyopaque, @ptrCast(@alignCast(vn))) != @as(?*anyopaque, null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("close"), @constCast("vn != NULL"));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(fclose(@ptrCast(@alignCast(vn.*.pm))));
                    if (rv.*.val != @as(f32, @floatFromInt(@as(c_int, 0)))) {
                        _ = fprintf(__acrt_iob_func(2), "error: close %s failed\n", q.*.rgt.*.s);
                        __zibra_goto("error_case");
                    }
                }
                break :blk;
            },
            @as(c_int, 361) => {
                if (!(q.*.lft != null)) {
                    _ = fprintf(__acrt_iob_func(2), "error: arg to 'unlink' missing\n");
                    __zibra_goto("error_case");
                }
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp != @as(Renum, STR)) {
                    _ = fprintf(__acrt_iob_func(2), "error: arg to 'unlink' must be a string\n");
                    __zibra_goto("error_case");
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(unlink(@ptrCast(@alignCast(rv.*.s))));
                break :blk;
            },
            @as(c_int, 362) => {
                if (!(q.*.lft != null)) {
                    _ = fprintf(__acrt_iob_func(2), "error: arg to 'exec' missing\n");
                    __zibra_goto("error_case");
                }
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp != @as(Renum, STR)) {
                    _ = fprintf(__acrt_iob_func(2), "error: arg to 'exec' must be a string\n");
                    __zibra_goto("error_case");
                }
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(system(@ptrCast(@alignCast(rv.*.s))));
                if (rv.*.val < @as(f32, @floatFromInt(@as(c_int, 0)))) {
                    _ = fprintf(__acrt_iob_func(2), "error: exec '%s' failed\n", rv.*.s);
                    __zibra_goto("error_case");
                }
                break :blk;
            },
            @as(c_int, 360) => {
                if ((!(q.*.rgt != null) or !(q.*.lft != null)) or (q.*.rgt.*.typ != @as(c_int, 260))) {
                    _ = fprintf(__acrt_iob_func(2), "error: bad syntax 'puts' command\n");
                    __zibra_goto("error_case");
                }
                {
                    var vn: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &vn;
                    if ((@as(?*anyopaque, @ptrCast(@alignCast(vn))) == @as(?*anyopaque, null)) or (vn.*.rtyp != @as(Renum, PTR))) {
                        _ = fprintf(__acrt_iob_func(2), "error: puts bad file descriptor\n");
                        __zibra_goto("error_case");
                    }
                    if (!(has_lock[@bitCast(@as(isize, @intCast(ix)))] == @as(c_int, 0))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lnr, @constCast("puts"), @constCast("has_lock[ix] == 0"));
                        tok2txt(q, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    lock_print(ix);
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 360;
                    var ofd: [*c]FILE = undefined;
                    _ = &ofd;
                    ofd = track_fd;
                    track_fd = @ptrCast(@alignCast(vn.*.pm));
                    if (format_string(q.*.lft) != 0) {
                        print_format(ref_p, q.*.lft, rv, ix);
                    } else {
                        print_args(ref_p, q.*.lft, rv, ix);
                    }
                    track_fd = ofd;
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 0;
                    unlock_print(ix);
                }
                break :blk;
            },
            @as(c_int, 359) => {
                if (((!(q.*.rgt != null) or !(q.*.lft != null)) or (q.*.rgt.*.typ != @as(c_int, 260))) or (q.*.lft.*.typ != @as(c_int, 260))) {
                    _ = fprintf(__acrt_iob_func(2), "error: bad syntax 'gets' command\n");
                    __zibra_goto("error_case");
                }
                {
                    var vn1: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &vn1;
                    if (!(@as(?*anyopaque, @ptrCast(@alignCast(vn1))) != @as(?*anyopaque, null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("gets"), @constCast("vn1 != NULL"));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    var vn2: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                    _ = &vn2;
                    if (!(@as(?*anyopaque, @ptrCast(@alignCast(vn2))) != @as(?*anyopaque, null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("gets"), @constCast("vn2 != NULL"));
                        tok2txt(q.*.lft, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    if (strlen(vn2.*.s) < @as(usize, 512)) {
                        vn2.*.s = @ptrCast(@alignCast(hmalloc(512, ix, 144)));
                    }
                    vn2.*.rtyp = STR;
                    var tptr: [*c]u8 = fgets(vn2.*.s, 512, @ptrCast(@alignCast(vn1.*.pm)));
                    _ = &tptr;
                    if (@as(?*anyopaque, @ptrCast(@alignCast(tptr))) == @as(?*anyopaque, null)) {
                        _ = strcpy(vn2.*.s, "EOF");
                    } else {
                        var nlen: c_int = @bitCast(@as(c_uint, @truncate(strlen(vn2.*.s))));
                        _ = &nlen;
                        if ((@as(c_int, vn2.*.s[@bitCast(@as(isize, @intCast(nlen - @as(c_int, 1))))]) == @as(c_int, '\n')) or (@as(c_int, vn2.*.s[@bitCast(@as(isize, @intCast(nlen - @as(c_int, 1))))]) == @as(c_int, '\r'))) {
                            vn2.*.s[@bitCast(@as(isize, @intCast(nlen - @as(c_int, 1))))] = '\x00';
                        }
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(@as(c_int, 0));
                }
                break :blk;
            },
            @as(c_int, 330) => {
                fcts_int(ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 334) => {
                reset_int(ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 332) => {
                {
                    var tv: c_int = undefined;
                    _ = &tv;
                    eval_prog(ref_p, q.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("save"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.lft, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    tv = @intFromFloat(rv.*.val);
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("save"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(save_int(tv, rv.*.s, rv, ix));
                }
                break :blk;
            },
            @as(c_int, 333) => {
                {
                    var tv: c_int = undefined;
                    _ = &tv;
                    eval_prog(ref_p, q.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("restore"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.lft, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    tv = @intFromFloat(rv.*.val);
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("restore"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(restore_int(tv, rv.*.s, rv, ix));
                }
                break :blk;
            },
            @as(c_int, 303) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(re_matches(ref_p, q, ix));
                break :blk;
            },
            @as(c_int, 293) => {
                convert2string(ref_p, q.*.lft, rv, ix);
                break :blk;
            },
            @as(c_int, 294) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp != @as(Renum, VAL)) {
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("atoi"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.lft, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatCast(atof(rv.*.s));
                }
                break :blk;
            },
            @as(c_int, '[') => {
                if ((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, ','))) {
                    rv.*.rtyp = STR;
                    rv.*.s = derive_string(ref_p, q.*.rgt, ix, null);
                } else {
                    if (!((q.*.lft != null) and (q.*.lft.*.typ == @as(c_int, 260)))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, if (q.*.lft != null) q.*.lft.*.s else @constCast("?"), @constCast("q->lft && (q->lft->typ == NAME)"));
                        tok2txt(q.*.lft, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    if (!(q.*.rgt != null)) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lnr, @constCast("["), @constCast("q->rgt"));
                        tok2txt(q, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    convert2string(ref_p, q.*.rgt, rv, ix);
                }
                eval_aname(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 363) => {
                do_or(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 364) => {
                do_and(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 365) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("|"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) | @as(c_int, @intFromFloat(rv.*.val)));
                break :blk;
            },
            @as(c_int, 366) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("&"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) & @as(c_int, @intFromFloat(rv.*.val)));
                break :blk;
            },
            @as(c_int, 376) => {
                Binexp(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 374) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("<<"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) << @intCast(@as(c_int, @intFromFloat(rv.*.val))));
                break :blk;
            },
            @as(c_int, 375) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast(">>"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) >> @intCast(@as(c_int, @intFromFloat(rv.*.val))));
                break :blk;
            },
            @as(c_int, 367) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("^"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@as(c_int, @intFromFloat(tmp.val)) ^ @as(c_int, @intFromFloat(rv.*.val)));
                break :blk;
            },
            @as(c_int, 370) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast(">"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val > rv.*.val));
                break :blk;
            },
            @as(c_int, 371) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("<"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val < rv.*.val));
                break :blk;
            },
            @as(c_int, 372) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast(">="));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val >= rv.*.val));
                break :blk;
            },
            @as(c_int, 373) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("<="));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(tmp.val <= rv.*.val));
                break :blk;
            },
            @as(c_int, '+') => {
                plus(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, '-') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("-"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = tmp.val - rv.*.val;
                break :blk;
            },
            @as(c_int, '*') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(&tmp);
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("%d binop='\tlft: ", q.*.lnr);
                    tok2txt(q.*.lft, __acrt_iob_func(1));
                    _ = printf(" \t'%s'\trgt: ", @constCast("*"));
                    tok2txt(q.*.rgt, __acrt_iob_func(1));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("binop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("binop2"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = tmp.val * rv.*.val;
                break :blk;
            },
            @as(c_int, '/') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("rbinop='%s'\t", @constCast("/"));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("rbinop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (!((rv.*.rtyp == @as(Renum, VAL)) and (rv.*.val != @as(f32, @floatFromInt(@as(c_int, 0)))))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rbinop2"), @constCast("rv->rtyp == VAL && rv->val != 0"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = tmp.val / rv.*.val;
                break :blk;
            },
            @as(c_int, '%') => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                if (tmp.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (tmp.rtyp != @as(Renum, VAL)) {
                    _ = printf("rbinop='%s'\t", @constCast("%"));
                }
                if (!(tmp.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("rbinop1"), @constCast("tmp.rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                eval_prog(ref_p, q.*.rgt, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (!((rv.*.rtyp == @as(Renum, VAL)) and (rv.*.val != @as(f32, @floatFromInt(@as(c_int, 0)))))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("rbinop2"), @constCast("rv->rtyp == VAL && rv->val != 0"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(__helpers.signed_remainder(@as(c_int, @intFromFloat(tmp.val)), @as(c_int, @intFromFloat(rv.*.val))));
                break :blk;
            },
            @as(c_int, 377) => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("unop"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = -rv.*.val;
                break :blk;
            },
            @as(c_int, '!') => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                str2val(rv);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("unop"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.rgt, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                rv.*.val = @floatFromInt(@intFromBool(!(rv.*.val != 0)));
                break :blk;
            },
            @as(c_int, '~') => {
                match_anywhere(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, '^') => {
                match_at_start(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, 290) => {
                if (((((((p != null) and (p.*.jmp != null)) and (p.*.bound != null)) and (p.*.bound.*.seq >= p.*.jmp.*.seq)) and (p.*.jmp.*.seq > @as(c_int, 0))) and (strcmp(p.*.jmp.*.fnm, p.*.bound.*.fnm) == @as(c_int, 0))) and (strcmp(p.*.txt, "Pattern") == @as(c_int, 0))) {
                    rv.*.val = @floatFromInt(p.*.bound.*.lnr - p.*.jmp.*.lnr);
                    break :blk;
                }
                if ((p != null) and ((p.*.bound != null) or (p.*.jmp != null))) {
                    var d: [*c]Prim = if (p.*.bound != null) p.*.bound else p.*.jmp;
                    _ = &d;
                    if (strcmp(d.*.fnm, p.*.fnm) == @as(c_int, 0)) {
                        rv.*.val = @floatFromInt(d.*.lnr - p.*.lnr);
                        break :blk;
                    }
                }
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 368) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                eval_prog(ref_p, q.*.rgt, rv, ix);
                eval_eq(1, &tmp, rv);
                break :blk;
            },
            @as(c_int, 369) => {
                eval_prog(ref_p, q.*.lft, &tmp, ix);
                eval_prog(ref_p, q.*.rgt, rv, ix);
                eval_eq(0, &tmp, rv);
                break :blk;
            },
            @as(c_int, '.') => {
                if (!(q.*.lft != null) and (q.*.rgt != null)) {
                    q = q.*.rgt;
                    if (q.*.typ == @as(c_int, '.')) {
                        dot_chain(p, q, rv, ix);
                        break :blk;
                    }
                    __zibra_goto("next");
                }
                do_dot(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, 269) => {
                if (!(has_lock[@bitCast(@as(isize, @intCast(ix)))] != @as(c_int, 269))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lnr, @constCast("puts"), @constCast("has_lock[ix] != PRINT"));
                    tok2txt(q, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                if (has_lock[@bitCast(@as(isize, @intCast(ix)))] != @as(c_int, 360)) {
                    lock_print(ix);
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 269;
                }
                if (format_string(q.*.lft) != 0) {
                    print_format(ref_p, q.*.lft, rv, ix);
                } else {
                    print_args(ref_p, q.*.lft, rv, ix);
                }
                _ = fflush(__acrt_iob_func(1));
                if (has_lock[@bitCast(@as(isize, @intCast(ix)))] != @as(c_int, 360)) {
                    has_lock[@bitCast(@as(isize, @intCast(ix)))] = 0;
                    unlock_print(ix);
                }
                break :blk;
            },
            @as(c_int, 260) => {
                {
                    var n: [*c]Var_nm = get_var(ref_p, q, rv, ix);
                    _ = &n;
                    blk_1: {
                        switch (rv.*.rtyp) {
                            @as(Renum, VAL) => {
                                rv.*.val = n.*.v;
                                break :blk_1;
                            },
                            @as(Renum, STR) => {
                                rv.*.s = n.*.s;
                                break :blk_1;
                            },
                            @as(Renum, PTR) => {
                                rv.*.ptr = n.*.pm;
                                break :blk_1;
                            },
                            else => {
                                break :blk_1;
                            },
                        }
                    }
                }
                break :blk;
            },
            @as(c_int, 292), @as(c_int, 291), @as(c_int, 307), @as(c_int, 306), @as(c_int, 300), @as(c_int, 295), @as(c_int, 296), @as(c_int, 297), @as(c_int, 298), @as(c_int, 299), @as(c_int, 283), @as(c_int, 284), @as(c_int, 285), @as(c_int, 286), @as(c_int, 289), @as(c_int, 287), @as(c_int, 288) => {
                get_field(p, q, rv);
                break :blk;
            },
            @as(c_int, 259) => {
                rv.*.rtyp = STR;
                rv.*.s = q.*.s;
                break :blk;
            },
            @as(c_int, 378), @as(c_int, 379) => {
                do_incr_decr(ref_p, q, rv, ix, p);
                break :blk;
            },
            @as(c_int, '=') => {
                do_assignment(ref_p, q, rv, ix, p);
                p = ref_p.*;
                break :blk;
            },
            @as(c_int, 261), @as(c_int, 262) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp == @as(Renum, STP)) {
                    break :blk;
                }
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("if"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                if (rv.*.val != 0) {
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Then\n");
                    }
                    if ((((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 272))) and (q.*.a != null)) and (q.*.a.*.typ == @as(c_int, 260))) {
                        q.*.a = find_label(q.*.a.*.s);
                    }
                    q = q.*.a;
                    __zibra_goto("next");
                } else if (q.*.b != null) {
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Else\n");
                    }
                    if ((((q.*.rgt != null) and (q.*.rgt.*.typ == @as(c_int, 272))) and (q.*.b != null)) and (q.*.b.*.typ == @as(c_int, 260))) {
                        q.*.b = find_label(q.*.b.*.s);
                    }
                    q = q.*.b;
                    __zibra_goto("next");
                } else {
                    rv.*.rtyp = PRCD;
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Up\n");
                    }
                }
                break :blk;
            },
            @as(c_int, 273) => {
                if (!(q.*.a != null)) {
                    rv.*.rtyp = PRCD;
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
                        doindent();
                        _ = printf("Up (break/return)\n");
                    }
                }
                break :blk;
            },
            @as(c_int, ';'), @as(c_int, 274), @as(c_int, 263), @as(c_int, 271), @as(c_int, 272) => {
                break :blk;
            },
            @as(c_int, 339), @as(c_int, 340) => {
                if ((((q.*.lft != null) and (q.*.rgt != null)) and (q.*.rgt.*.lft != null)) and (q.*.rgt.*.rgt != null)) {
                    var f: [*c]Prim = undefined;
                    _ = &f;
                    var u: [*c]Prim = undefined;
                    _ = &u;
                    f = handle_arg(ref_p, q.*.rgt.*.lft, rv, ix);
                    u = handle_arg(ref_p, q.*.rgt.*.rgt, rv, ix);
                    if ((f != null) and (u != null)) {
                        var tmp_nm: [*c]u8 = @constCast("unknown");
                        _ = &tmp_nm;
                        if (q.*.lft.*.typ == @as(c_int, 259)) {
                            tmp_nm = q.*.lft.*.s;
                        } else if (q.*.lft.*.typ == @as(c_int, 260)) {
                            tmp_nm = q.*.lft.*.s;
                            if (!(is_pset(q.*.lft.*.s) != 0)) {
                                var n: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                                _ = &n;
                                if (rv.*.rtyp == @as(Renum, STR)) {
                                    tmp_nm = n.*.s;
                                }
                            }
                        } else {
                            __zibra_goto("error_case");
                        }
                        if (verbose != 0) {
                            _ = printf("%s_pattern to set '%s' from %s:%d upto %s:%d\n", if (q.*.typ == @as(c_int, 339)) @constCast("add") else @constCast("del"), tmp_nm, f.*.fnm, f.*.lnr, u.*.fnm, u.*.lnr);
                        }
                        if (q.*.typ == @as(c_int, 339)) {
                            add_pattern(tmp_nm, null, f, u, ix);
                        } else {
                            del_pattern(tmp_nm, f, u, ix);
                        }
                        break :blk;
                    }
                }
                __zibra_label("error_case");
                show_error(__acrt_iob_func(2), q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 342) => {
                name_to_set(ref_p, q, rv, ix);
                break :blk;
            },
            @as(c_int, 338) => {
                if (q.*.lft.*.typ == @as(c_int, 260)) {
                    if (get_cumulative(ref_p, q, rv, 1, ix) == @as(c_int, 0)) {
                        break :blk;
                    }
                }
                _ = fprintf(__acrt_iob_func(2), "error: hash arg %s is not an array of strings\n", q.*.lft.*.s);
                show_error(__acrt_iob_func(2), q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 337) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (rv.*.rtyp == @as(Renum, STR)) {
                    var h1: ulong = hash3(rv.*.s);
                    _ = &h1;
                    rv.*.val = @floatFromInt(h1);
                    rv.*.rtyp = VAL;
                    break :blk;
                }
                if (q.*.lft.*.typ == @as(c_int, 260)) {
                    var n: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                    _ = &n;
                    if (rv.*.rtyp == @as(Renum, STR)) {
                        var h1: ulong = hash3(n.*.s);
                        _ = &h1;
                        rv.*.val = @floatFromInt(h1);
                        rv.*.rtyp = VAL;
                        break :blk;
                    }
                    if (get_cumulative(ref_p, q, rv, 0, ix) == @as(c_int, 0)) {
                        break :blk;
                    }
                }
                _ = fprintf(__acrt_iob_func(2), "error: hash arg %s does not evaluate to a string'\n", q.*.lft.*.s);
                show_error(__acrt_iob_func(2), q.*.lnr);
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 341) => {
                rv.*.rtyp = VAL;
                if (q.*.lft.*.typ == @as(c_int, 259)) {
                    rv.*.val = @floatFromInt(setexists(q.*.lft.*.s));
                } else if (q.*.lft.*.typ == @as(c_int, 260)) {
                    rv.*.val = @floatFromInt(setexists(q.*.lft.*.s));
                    if (rv.*.val == @as(f32, @floatFromInt(@as(c_int, 0)))) {
                        var n: [*c]Var_nm = get_var(ref_p, q.*.lft, rv, ix);
                        _ = &n;
                        if (rv.*.rtyp == @as(Renum, STR)) {
                            rv.*.val = @floatFromInt(setexists(n.*.s));
                        } else {
                            rv.*.val = @floatFromInt(@as(c_int, 0));
                        }
                        rv.*.rtyp = VAL;
                    }
                } else {
                    _ = fprintf(__acrt_iob_func(2), "error: arg is not a var, name, or string'\n");
                    show_error(__acrt_iob_func(2), q.*.lnr);
                    unwind_stack(ix);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    rv.*.rtyp = STP;
                }
                break :blk;
            },
            @as(c_int, 325) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                if (!(rv.*.rtyp == @as(Renum, VAL))) {
                    if (Ncore > @as(c_int, 1)) {
                        _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                    }
                    _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("assert"), @constCast("rv->rtyp == VAL"));
                    tok2txt(q.*.lft, __acrt_iob_func(2));
                    show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                    rv.*.rtyp = STP;
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    return;
                }
                if (rv.*.val == @as(f32, @floatFromInt(@as(c_int, 0)))) {
                    _ = fprintf(__acrt_iob_func(2), "%s:%d: assertion violated at: ", p.*.fnm, p.*.lnr);
                    var z: [*c]Prim = p;
                    _ = &z;
                    while ((z.*.prv != null) and (z.*.lnr == z.*.prv.*.lnr)) {
                        z = z.*.prv;
                    }
                    while (z != null) {
                        _ = fprintf(__acrt_iob_func(2), "%s", z.*.txt);
                        z = z.*.nxt;
                        if (!(z != null) or (z.*.lnr != p.*.lnr)) {
                            break;
                        }
                    }
                    _ = fprintf(__acrt_iob_func(2), "\n");
                    if (false) {
                        _ = fprintf(__acrt_iob_func(2), "%d: [seq %d ln %d] EVAL_PROG typ %3d ", ix, p.*.seq, p.*.lnr, q.*.typ);
                    }
                    show_error(__acrt_iob_func(2), q.*.lnr);
                    unwind_stack(ix);
                    sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                    rv.*.rtyp = STP;
                    break :blk;
                }
                break :blk;
            },
            @as(c_int, 336), @as(c_int, 335) => {
                {
                    var from_nr: c_int = undefined;
                    _ = &from_nr;
                    var upto_nr: c_int = undefined;
                    _ = &upto_nr;
                    var from_fnm: [*c]u8 = undefined;
                    _ = &from_fnm;
                    if (!((((q.*.lft != null) and (q.*.lft.*.lft != null)) and (q.*.lft.*.rgt != null)) and (q.*.rgt != null))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lnr, @constCast("src_ln0"), @constCast("q->lft && q->lft->lft && q->lft->rgt && q->rgt"));
                        tok2txt(q, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    eval_prog(ref_p, q.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("src_ln3"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    upto_nr = @intFromFloat(rv.*.val);
                    eval_prog(ref_p, q.*.lft.*.rgt, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, VAL))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.rgt.*.lnr, @constCast("src_ln2"), @constCast("rv->rtyp == VAL"));
                        tok2txt(q.*.lft.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    from_nr = @intFromFloat(rv.*.val);
                    if (!(from_nr <= upto_nr)) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.rgt.*.lnr, @constCast("src_ln2"), @constCast("from_nr <= upto_nr"));
                        tok2txt(q.*.lft.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    eval_prog(ref_p, q.*.lft.*.lft, rv, ix);
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lft.*.lnr, @constCast("src_ln1"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.lft.*.lft, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.lft.*.lft.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    from_fnm = rv.*.s;
                    if (q.*.typ == @as(c_int, 336)) {
                        show_line(__acrt_iob_func(1), from_fnm, -@as(c_int, 1), from_nr, upto_nr, 0);
                    } else {
                        unnumbered += 1;
                        show_line(__acrt_iob_func(1), from_fnm, -@as(c_int, 1), from_nr, upto_nr, 0);
                        unnumbered -= 1;
                    }
                }
                break :blk;
            },
            @as(c_int, 326) => {
                rv.*.val = @floatFromInt(no_display);
                break :blk;
            },
            @as(c_int, 329) => {
                rv.*.val = @floatFromInt(sep[@bitCast(@as(isize, @intCast(ix)))].Verbose);
                break :blk;
            },
            @as(c_int, ',') => {
                rv.*.rtyp = STR;
                rv.*.s = derive_string(ref_p, q, ix, null);
                break :blk;
            },
            @as(c_int, 276) => {
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = PRCD;
                break :blk;
            },
            @as(c_int, 275) => {
                unwind_stack(ix);
                sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                rv.*.rtyp = STP;
                break :blk;
            },
            @as(c_int, 265) => {
                _ = !!(@as(c_int, 0) != 0) or ((blk_1: {
                    _assert("0", "cobra_prog.y", 5388);
                    break :blk_1 0;
                }) != 0);
                break :blk;
            },
            @as(c_int, 281) => {
                break :blk;
            },
            @as(c_int, 282) => {
                if (!(q.*.f != null)) {
                    find_fct(q, ix);
                }
                if (!(q.*.f != null) or !(q.*.a != null)) {
                    rv.*.rtyp = STP;
                } else {
                    cpush(ref_p, q.*.f.*.nm.*.s, q.*.f.*.formal, q.*.rgt, q.*.c, ix);
                    if (sep[@bitCast(@as(isize, @intCast(ix)))].T_stop != @as(c_int, 0)) {
                        rv.*.rtyp = STP;
                    } else {
                        q = q.*.a;
                        __zibra_goto("next");
                    }
                }
                q = null;
                break :blk;
            },
            @as(c_int, 302) => {
                if (q.*.lft != null) {
                    eval_prog(ref_p, q.*.lft, rv, ix);
                } else {
                    rv.*.rtyp = VAL;
                    rv.*.val = @floatFromInt(@as(c_int, 0));
                }
                q.*.a = cpop(null, ix);
                break :blk;
            },
            @as(c_int, 301) => {
                rm_aname_el(ref_p, q, ix);
                break :blk;
            },
            @as(c_int, 323) => {
                do_lock(ix, 6);
                break :blk;
            },
            @as(c_int, 324) => {
                do_unlock(ix, 6);
                break :blk;
            },
            @as(c_int, 322) => {
                {
                    var zz: Lextok = undefined;
                    _ = &zz;
                    var yy: Lextok = undefined;
                    _ = &yy;
                    if (q.*.lft != null) {
                        eval_prog(ref_p, q.*.lft, rv, ix);
                        if (!(rv.*.rtyp == @as(Renum, VAL))) {
                            if (Ncore > @as(c_int, 1)) {
                                _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                            }
                            _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.lft.*.lnr, @constCast("a_unify"), @constCast("rv->rtyp == VAL"));
                            tok2txt(q.*.lft, __acrt_iob_func(2));
                            show_error(__acrt_iob_func(2), q.*.lft.*.lnr);
                            rv.*.rtyp = STP;
                            sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                            return;
                        }
                    } else {
                        rv.*.rtyp = VAL;
                        rv.*.val = @floatFromInt(@as(c_int, 0));
                    }
                    zz.lft = &yy;
                    zz.rgt = q.*.rgt;
                    yy.val = @intFromFloat(rv.*.val);
                    yy.typ = 258;
                    array_unify(&zz, ix);
                }
                break :blk;
            },
            @as(c_int, 308) => {
                rv.*.ptr = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 141)));
                rv.*.ptr.*.seq = 0;
                rv.*.ptr.*.txt = blk_1: {
                    const tmp_2 = blk_2: {
                        const tmp_3 = @constCast("");
                        rv.*.ptr.*.fnm = tmp_3;
                        break :blk_2 tmp_3;
                    };
                    rv.*.ptr.*.typ = tmp_2;
                    break :blk_1 tmp_2;
                };
                rv.*.ptr.*.len = 0;
                rv.*.rtyp = PTR;
                break :blk;
            },
            @as(c_int, 355) => {
                {
                    var n: [*c]Var_nm = get_var(ref_p, q.*.rgt, rv, ix);
                    _ = &n;
                    if (!(rv.*.rtyp == @as(Renum, STR))) {
                        if (Ncore > @as(c_int, 1)) {
                            _ = fprintf(__acrt_iob_func(2), "(%d) ", ix);
                        }
                        _ = fprintf(__acrt_iob_func(2), "line %d: %s: expected %s, in ", q.*.rgt.*.lnr, @constCast("disambiguate"), @constCast("rv->rtyp == STR"));
                        tok2txt(q.*.rgt, __acrt_iob_func(2));
                        show_error(__acrt_iob_func(2), q.*.rgt.*.lnr);
                        rv.*.rtyp = STP;
                        sep[@bitCast(@as(isize, @intCast(ix)))].T_stop += 1;
                        return;
                    }
                    rv.*.s = disambiguate(n.*.s, ix);
                }
                break :blk;
            },
            @as(c_int, 347) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = top(q.*.lft.*.s, ix);
                break :blk;
            },
            @as(c_int, 348) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = bot(q.*.lft.*.s, ix);
                break :blk;
            },
            @as(c_int, 349) => {
                rv.*.rtyp = PTR;
                rv.*.ptr = obtain_el(ix);
                break :blk;
            },
            @as(c_int, 350) => {
                eval_prog(ref_p, q.*.lft, rv, ix);
                release_el(rv.*.ptr, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 345) => {
                pop_top(q.*.lft.*.s, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 346) => {
                pop_bot(q.*.lft.*.s, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 351) => {
                unlist(q.*.lft.*.s, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 352) => {
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(llength(q.*.lft.*.s, ix));
                break :blk;
            },
            @as(c_int, 343) => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                add_top(q.*.lft.*.s, rv.*.ptr, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 344) => {
                eval_prog(ref_p, q.*.rgt, rv, ix);
                add_bot(q.*.lft.*.s, rv.*.ptr, ix);
                rv.*.rtyp = VAL;
                rv.*.val = @floatFromInt(@as(c_int, 0));
                break :blk;
            },
            @as(c_int, 353) => {
                break :blk;
            },
            else => {
                _ = printf("line %d: cannot happen: %d (%s) ", q.*.lnr, q.*.typ, q.*.s);
                tok2txt(q, __acrt_iob_func(1));
                rv.*.rtyp = STP;
                break :blk;
            },
        }
    }
    if (((rv.*.rtyp == @as(Renum, STP)) or (rv.*.rtyp == @as(Renum, PRCD))) or !(q != null)) {
        q = null;
    } else {
        blk: {
            switch (q.*.typ) {
                @as(c_int, ';'), @as(c_int, '='), @as(c_int, 339), @as(c_int, 340), @as(c_int, 325), @as(c_int, 378), @as(c_int, 379), @as(c_int, 357), @as(c_int, 358), @as(c_int, 359), @as(c_int, 360), @as(c_int, 361), @as(c_int, 362), @as(c_int, 269), @as(c_int, 273), @as(c_int, 274), @as(c_int, 353), @as(c_int, 354), @as(c_int, 272), @as(c_int, 271), @as(c_int, 263), @as(c_int, 301), @as(c_int, 281), @as(c_int, 302), @as(c_int, 322), @as(c_int, 323), @as(c_int, 324), @as(c_int, 330), @as(c_int, 332), @as(c_int, 334), @as(c_int, 335), @as(c_int, 336), @as(c_int, 347), @as(c_int, 348), @as(c_int, 343), @as(c_int, 344), @as(c_int, 345), @as(c_int, 346), @as(c_int, 349), @as(c_int, 350), @as(c_int, 351), @as(c_int, 352), @as(c_int, 333) => {
                    q = q.*.a;
                    break :blk;
                },
                @as(c_int, 282) => {
                    break :blk;
                },
                else => {
                    q = null;
                    break :blk;
                },
            }
        }
    }
    if (sep[@bitCast(@as(isize, @intCast(ix)))].P_debug == @as(c_int, 2)) {
        doindent();
        _ = printf("--end eval_prog rv: '");
        what_type(__acrt_iob_func(1), rv.*.rtyp);
        _ = printf("' val %f --> str: %s\n", rv.*.val, if (rv.*.rtyp == @as(Renum, STR)) rv.*.s else @constCast(""));
    }
    __zibra_goto("next");
}
pub fn check_var(arg_s: [*c]const u8, ix: c_int) callconv(.c) [*c]Var_nm {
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
                    return n;
                }
                if (n.*.cdepth == @as(c_int, 0)) {
                    g = n;
                }
            }
        }
    }
    return g;
}
pub fn mk_var(arg_s: [*c]const u8, t: c_int, ix: c_int) callconv(.c) [*c]Var_nm {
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
                    return n;
                }
                if (n.*.cdepth == @as(c_int, 0)) {
                    g = n;
                }
            }
        }
    }
    if (g != null) {
        return g;
    }
    if (v_free[@bitCast(@as(isize, @intCast(ix)))] != null) {
        n = v_free[@bitCast(@as(isize, @intCast(ix)))];
        n.*.rtyp = @intFromFloat(blk: {
            const tmp = @as(f32, @floatFromInt(@as(c_int, 0)));
            n.*.v = tmp;
            break :blk tmp;
        });
        v_free[@bitCast(@as(isize, @intCast(ix)))] = v_free[@bitCast(@as(isize, @intCast(ix)))].*.nxt;
        if (!(n.*.pm != null) or (n.*.pm.*.seq != -@as(c_int, 7))) {
            n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 142)));
        }
    } else {
        n = @ptrCast(@alignCast(hmalloc(@sizeOf(Var_nm), ix, 143)));
        n.*.pm = @ptrCast(@alignCast(hmalloc(@sizeOf(Prim), ix, 143)));
    }
    n.*.pm.*.fnm = blk: {
        const tmp = blk_1: {
            const tmp_2 = @constCast("");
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
    n.*.s = @constCast("");
    n.*.cdepth = Cdepth[@bitCast(@as(isize, @intCast(ix)))];
    if (lastn != null) {
        n.*.nxt = lastn.*.nxt;
        lastn.*.nxt = n;
    } else {
        n.*.nxt = v_names[@bitCast(@as(isize, @intCast(ix)))];
        v_names[@bitCast(@as(isize, @intCast(ix)))] = n;
    }
    return n;
}
pub export fn rm_var(arg_s: [*c]const u8, arg_one: c_int, ix: c_int) void {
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
            if (((((one != 0) and (n.*.h2 == h2)) and (strcmp(n.*.nm, s) == @as(c_int, 0))) and (n.*.cdepth == Cdepth[@bitCast(@as(isize, @intCast(ix)))])) or (!(one != 0) and (n.*.cdepth > Cdepth[@bitCast(@as(isize, @intCast(ix)))]))) {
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
        v_names = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Var_nm), 84)));
        v_free = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Var_nm), 84)));
    }
    if (!(cstack != null)) {
        cstack = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Cstack), 84)));
        c_free = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Cstack), 84)));
    }
    if (!(Cdepth != null)) {
        Cdepth = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf(c_int), 84)));
    }
    if (!(has_lock != null)) {
        has_lock = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf(c_int), 84)));
    }
    if (!(t_stop != null)) {
        t_stop = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf(c_int), 84)));
    }
    if (!(sep != null) or (static_local_nmax.nmax < (Ncore + @as(c_int, 1)))) {
        static_local_nmax.nmax = Ncore + @as(c_int, 1);
        my_tree = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Lextok), 84)));
        sep = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf(Separate), 84)));
        {
            i = 0;
            while (i < (Ncore + @as(c_int, 1))) : (i += 1) {
                sep[@bitCast(@as(isize, @intCast(i)))].Nest = nest;
                sep[@bitCast(@as(isize, @intCast(i)))].T_stop = t_stop[@bitCast(@as(isize, @intCast(i)))];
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
        block = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Block), 86)));
        b_free = @ptrCast(@alignCast(emalloc(@as(c_ulonglong, @bitCast(@as(c_longlong, Ncore + @as(c_int, 1)))) *% @sizeOf([*c]Block), 86)));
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
            _ = fprintf(__acrt_iob_func(2), "cannot create '%s'\n", @as([*c]u8, @ptrCast(@alignCast(&CobraDot))));
        } else {
            _ = fprintf(fd, "digraph prog {\n");
            _ = fprintf(fd, "node [margin=0 fontsize=8];\n");
            _ = fprintf(fd, "start [shape=plaintext];\n");
            _ = fprintf(fd, "start -> N%p;\n", @as(?*anyopaque, @ptrCast(@alignCast(p_tree))));
            clr_marks(p_tree);
            dump_graph(fd, p_tree, @constCast("U"));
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
    _ = !!((@as(?*anyopaque, @ptrCast(@alignCast(my_tree))) != @as(?*anyopaque, null)) and (@as(?*anyopaque, @ptrCast(@alignCast(my_tree[@bitCast(@as(isize, @intCast(ix)))]))) != @as(?*anyopaque, null))) or ((blk: {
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
    return @intFromFloat(rv.val);
}
pub fn streamable(arg_t: [*c]Lextok) callconv(.c) c_int {
    var t = arg_t;
    _ = &t;
    if ((!(stream_override != 0) and (t != null)) and !((@as(c_int, t.*.visit) & @as(c_int, 4)) != 0)) {
        {
            const ref = &t.*.visit;
            ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) | @as(c_int, 4))));
        }
        {
            switch (t.*.typ) {
                @as(c_int, 299), @as(c_int, 300), @as(c_int, 316) => {
                    _ = fprintf(__acrt_iob_func(2), "script contains .jmp or .prv and is therefore not streamable:\n");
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
            const tmp_2 = @constCast("");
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
            if ((p_debug == @as(c_int, 3)) and (system(@ptrCast(@alignCast(&ShowDot))) < @as(c_int, 0))) {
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
            if ((p_debug == @as(c_int, 4)) and (system(@ptrCast(@alignCast(&ShowFsm))) < @as(c_int, 0))) {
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
    return @intFromBool(((((has_stop_cmd(p.*.lft) != 0) or (has_stop_cmd(p.*.rgt) != 0)) or (has_stop_cmd(p.*.a) != 0)) or (has_stop_cmd(p.*.b) != 0)) or (has_stop_cmd(p.*.c) != 0));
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
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `LL`");
// <builtin>:129:9
pub const __INTMAX_C = __helpers.ll_suffix;
pub const __UINTMAX_TYPE__ = c_ulonglong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `ULL`");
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
pub const __INT64_C = __helpers.ll_suffix;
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
pub const __UINT16_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:183:9
pub const __UINT32_C = __helpers.u_suffix;
pub const __UINT32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulonglong;
pub const __UINT64_FMTo__ = "llo";
pub const __UINT64_FMTu__ = "llu";
pub const __UINT64_FMTx__ = "llx";
pub const __UINT64_FMTX__ = "llX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `ULL`");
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
