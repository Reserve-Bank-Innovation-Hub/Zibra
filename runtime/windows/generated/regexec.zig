// Generated translation, modified by Zibra on 2026-11-02.
// Sources: runtime/windows/reference/regex/regexec.c and pinned Zig target headers.
// Official translate-c plus checked control-flow/ABI repairs; see PROVENANCE.md and LICENSES/.
const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

inline fn __zibra_debugbreak() void { asm volatile ("int $3"); }
inline fn __zibra_fastfail(code: c_uint) void { asm volatile ("int $0x29" : : [code] "{ecx}" (code)); }
pub const __builtin_va_list = [*c]u8;
pub const __gnuc_va_list = __builtin_va_list;
pub const va_list = __gnuc_va_list;
// intermediate/windows-regex/regexec.c:10:101: warning: cdecl calling convention ignored on inline function
pub inline fn __debugbreak() void {
    __zibra_debugbreak();
}
// intermediate/windows-regex/regexec.c:15:132: warning: cdecl calling convention ignored on inline function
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
// intermediate/windows-regex/regexec.c:139:108: warning: cdecl calling convention ignored on inline function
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
// intermediate/windows-regex/regexec.c:514:105: warning: cdecl calling convention ignored on inline function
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
// intermediate/windows-regex/regexec.c:536:105: warning: cdecl calling convention ignored on inline function
pub inline fn wcsnlen_s(arg__src: [*c]const wchar_t, arg__count: usize) usize {
    var _src = arg__src;
    _ = &_src;
    var _count = arg__count;
    _ = &_count;
    return if (_src != null) wcsnlen(_src, _count) else @as(usize, 0);
}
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
pub extern fn _wassert(_Message: [*c]const wchar_t, _File: [*c]const wchar_t, _Line: c_uint) void;
pub extern fn _assert(_Message: [*c]const u8, _File: [*c]const u8, _Line: c_uint) void;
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
    while (@as(c_int, classes.*) != @as(c_int, @as(tre_ctype_t, @bitCast(@as(c_short, @truncate(@as(c_int, 0))))))) if ((!(icase != 0) and (iswctype(wc, classes.*) != 0)) or ((icase != 0) and ((iswctype(towupper(wc), classes.*) != 0) or (iswctype(towlower(wc), classes.*) != 0)))) return 1 else {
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
var __zibra_v10035_tnfa_1: @TypeOf(arg_tnfa_1) = undefined;
var __zibra_v10041_string: @TypeOf(arg_string) = undefined;
var __zibra_v10047_match_tags: @TypeOf(arg_match_tags) = undefined;
var __zibra_v10053_eflags: @TypeOf(arg_eflags) = undefined;
var __zibra_v10059_match_end_ofs: @TypeOf(arg_match_end_ofs) = undefined;
var __zibra_v10066_prev_c: tre_char_t = undefined;
var __zibra_v10073_next_c: tre_char_t = undefined;
var __zibra_v10081_str_byte: [*c]const u8 = undefined;
var __zibra_v10090_pos: regoff_t = undefined;
var __zibra_v10100_pos_add_next: regoff_t = undefined;
var __zibra_v10107_reg_notbol: c_int = undefined;
var __zibra_v10118_reg_noteol: c_int = undefined;
var __zibra_v10129_reg_newline: c_int = undefined;
var __zibra_v10142_ret: reg_errcode_t = undefined;
var __zibra_v10150_buf: [*c]u8 = undefined;
var __zibra_v10158_trans_i: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v10166_reach: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v10174_reach_next: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v10182_reach_i: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v10190_reach_next_i: [*c]tre_tnfa_reach_t = undefined;
var __zibra_v10198_reach_pos: [*c]tre_reach_pos_t = undefined;
var __zibra_v10206_tag_i: [*c]c_int = undefined;
var __zibra_v10213_num_tags: c_int = undefined;
var __zibra_v10220_i: c_int = undefined;
var __zibra_v10227_match_eo: regoff_t = undefined;
var __zibra_v10237_new_match: c_int = undefined;
var __zibra_v10245_tmp_tags: [*c]regoff_t = undefined;
var __zibra_v10253_tmp_iptr: [*c]regoff_t = undefined;
var __zibra_v11715_skip: c_int = undefined;
var __zibra_v11741_end: c_int = undefined;
var __zibra_v11756_start: c_int = undefined;
var __zibra_v10276_tbytes: usize = undefined;
var __zibra_v10283_rbytes: usize = undefined;
var __zibra_v10290_pbytes: usize = undefined;
var __zibra_v10297_xbytes: usize = undefined;
var __zibra_v10304_total_bytes: usize = undefined;
var __zibra_v10312_tmp_buf: [*c]u8 = undefined;
var __zibra_pc: usize = 245;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v10142_ret;
},
2 => {
free(@ptrCast(@alignCast(__zibra_v10150_buf)));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v10142_ret = if (__zibra_v10227_match_eo >= @as(regoff_t, 0)) @as(c_int, 0) else @as(c_int, 1);
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v10059_match_end_ofs.* = __zibra_v10227_match_eo;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (true) 125 else 4; continue :__zibra_machine;
},
6 => {
__zibra_v10190_reach_next_i.*.state = null;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = if (__zibra_v10182_reach_i.*.state != null) 50 else 6; continue :__zibra_machine;
},
8 => {
__zibra_v10182_reach_i += 1;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (__zibra_v10158_trans_i.*.state != null) 49 else 8; continue :__zibra_machine;
},
10 => {
__zibra_v10158_trans_i += 1;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v10190_reach_next_i += 1;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (__zibra_v10220_i < __zibra_v10213_num_tags) 14 else 11; continue :__zibra_machine;
},
13 => {
__zibra_v10220_i += 1;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v10047_match_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))] = __zibra_v10190_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))];
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v10220_i = 0;
__zibra_pc = 12; continue :__zibra_machine;
},
16 => {
__zibra_v10237_new_match = 1;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v10227_match_eo = __zibra_v10090_pos;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_pc = if ((__zibra_v10190_reach_next_i.*.state == __zibra_v10035_tnfa_1.*.final) and ((__zibra_v10227_match_eo == @as(regoff_t, -@as(c_int, 1))) or ((__zibra_v10213_num_tags > @as(c_int, 0)) and (__zibra_v10190_reach_next_i.*.tags[@as(c_int, 0)] <= __zibra_v10047_match_tags[@as(c_int, 0)])))) 17 else 11; continue :__zibra_machine;
},
19 => {
__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].tags = &__zibra_v10190_reach_next_i.*.tags;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].pos = __zibra_v10090_pos;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v10245_tmp_tags = __zibra_v10253_tmp_iptr;
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v10190_reach_next_i.*.tags = __zibra_v10245_tmp_tags;
__zibra_pc = 21; continue :__zibra_machine;
},
23 => {
__zibra_v10253_tmp_iptr = __zibra_v10190_reach_next_i.*.tags;
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_v10190_reach_next_i.*.state = __zibra_v10158_trans_i.*.state;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v10245_tmp_tags = __zibra_v10253_tmp_iptr;
__zibra_pc = 10; continue :__zibra_machine;
},
26 => {
__zibra_pc = if (__zibra_v10220_i < __zibra_v10213_num_tags) 28 else 25; continue :__zibra_machine;
},
27 => {
__zibra_v10220_i += 1;
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
__zibra_v10047_match_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))] = __zibra_v10245_tmp_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))];
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v10220_i = 0;
__zibra_pc = 26; continue :__zibra_machine;
},
30 => {
__zibra_v10237_new_match = 1;
__zibra_pc = 29; continue :__zibra_machine;
},
31 => {
__zibra_v10227_match_eo = __zibra_v10090_pos;
__zibra_pc = 30; continue :__zibra_machine;
},
32 => {
__zibra_pc = if (__zibra_v10158_trans_i.*.state == __zibra_v10035_tnfa_1.*.final) 31 else 25; continue :__zibra_machine;
},
33 => {
__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].tags.* = __zibra_v10245_tmp_tags;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v10253_tmp_iptr = __zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].tags.*;
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (tre_tag_order(__zibra_v10213_num_tags, __zibra_v10035_tnfa_1.*.tag_directions, __zibra_v10245_tmp_tags, __zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].tags.*) != 0) 34 else 10; continue :__zibra_machine;
},
36 => {
_ = @as(c_int, 0);
__zibra_pc = 35; continue :__zibra_machine;
},
37 => {
__zibra_pc = if (__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].pos < __zibra_v10090_pos) 24 else 36; continue :__zibra_machine;
},
38 => {
__zibra_pc = if (__zibra_v10206_tag_i.* >= @as(c_int, 0)) 41 else 37; continue :__zibra_machine;
},
39 => {
__zibra_v10206_tag_i += 1;
__zibra_pc = 38; continue :__zibra_machine;
},
40 => {
__zibra_v10245_tmp_tags[@bitCast(@as(isize, @intCast(__zibra_v10206_tag_i.*)))] = __zibra_v10090_pos;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_pc = if (__zibra_v10206_tag_i.* < __zibra_v10213_num_tags) 40 else 39; continue :__zibra_machine;
},
42 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10206_tag_i))) != @as(?*anyopaque, null)) 38 else 37; continue :__zibra_machine;
},
43 => {
__zibra_v10206_tag_i = __zibra_v10158_trans_i.*.tags;
__zibra_pc = 42; continue :__zibra_machine;
},
44 => {
__zibra_pc = if (__zibra_v10220_i < __zibra_v10213_num_tags) 46 else 43; continue :__zibra_machine;
},
45 => {
__zibra_v10220_i += 1;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v10245_tmp_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))] = __zibra_v10182_reach_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))];
__zibra_pc = 45; continue :__zibra_machine;
},
47 => {
__zibra_v10220_i = 0;
__zibra_pc = 44; continue :__zibra_machine;
},
48 => {
__zibra_pc = if ((__zibra_v10158_trans_i.*.assertions != 0) and ((((((((((__zibra_v10158_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v10090_pos > @as(regoff_t, 0)) or (__zibra_v10107_reg_notbol != 0))) and ((@as(c_int, __zibra_v10066_prev_c) != @as(c_int, '\u{a}')) or !(__zibra_v10129_reg_newline != 0))) or ((((__zibra_v10158_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((@as(c_int, __zibra_v10073_next_c) != @as(c_int, '\u{0}')) or (__zibra_v10118_reg_noteol != 0))) and ((@as(c_int, __zibra_v10073_next_c) != @as(c_int, '\u{a}')) or !(__zibra_v10129_reg_newline != 0)))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or !((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or ((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v10090_pos != @as(regoff_t, 0)) and (@as(c_int, __zibra_v10073_next_c) != @as(c_int, '\u{0}'))) and (@intFromBool((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) == @intFromBool((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)))))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v10090_pos == @as(regoff_t, 0)) or (@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{0}'))) or (@intFromBool((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) != @intFromBool((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)))))) or ((((((__zibra_v10158_trans_i.*.assertions & @as(c_int, 4)) != 0) and !((__zibra_v10035_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(__zibra_v10066_prev_c, __zibra_v10158_trans_i.*.u.class) != 0)) or (((((__zibra_v10158_trans_i.*.assertions & @as(c_int, 4)) != 0) and ((__zibra_v10035_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(towlower(__zibra_v10066_prev_c), __zibra_v10158_trans_i.*.u.class) != 0)) and !(iswctype(towupper(__zibra_v10066_prev_c), __zibra_v10158_trans_i.*.u.class) != 0))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 8)) != 0) and (tre_neg_char_classes_match(__zibra_v10158_trans_i.*.neg_classes, __zibra_v10066_prev_c, __zibra_v10035_tnfa_1.*.cflags & @as(c_int, 2)) != 0))))) 10 else 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if ((@as(c_int, __zibra_v10158_trans_i.*.code_min) <= @as(c_int, __zibra_v10066_prev_c)) and (@as(c_int, __zibra_v10158_trans_i.*.code_max) >= @as(c_int, __zibra_v10066_prev_c))) 48 else 10; continue :__zibra_machine;
},
50 => {
__zibra_v10158_trans_i = __zibra_v10182_reach_i.*.state;
__zibra_pc = 9; continue :__zibra_machine;
},
51 => {
__zibra_v10182_reach_i = __zibra_v10166_reach;
__zibra_pc = 7; continue :__zibra_machine;
},
52 => {
__zibra_v10190_reach_next_i = __zibra_v10174_reach_next;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v10174_reach_next = __zibra_v10182_reach_i;
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_v10166_reach = __zibra_v10174_reach_next;
__zibra_pc = 53; continue :__zibra_machine;
},
55 => {
__zibra_v10182_reach_i = __zibra_v10166_reach;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v10190_reach_next_i.*.state = null;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_pc = if (__zibra_v10182_reach_i.*.state != null) 77 else 56; continue :__zibra_machine;
},
58 => {
__zibra_v10182_reach_i += 1;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v10190_reach_next_i += 1;
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v10182_reach_i.*.tags = __zibra_v10253_tmp_iptr;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v10190_reach_next_i.*.tags = __zibra_v10182_reach_i.*.tags;
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
__zibra_v10253_tmp_iptr = __zibra_v10190_reach_next_i.*.tags;
__zibra_pc = 61; continue :__zibra_machine;
},
63 => {
__zibra_v10190_reach_next_i.*.state = __zibra_v10182_reach_i.*.state;
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_pc = if (!(__zibra_v11715_skip != 0)) 63 else 58; continue :__zibra_machine;
},
65 => {
__zibra_pc = if (__zibra_v10035_tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))] >= @as(c_int, 0)) 74 else 64; continue :__zibra_machine;
},
66 => {
__zibra_v10220_i += 2;
__zibra_pc = 65; continue :__zibra_machine;
},
67 => {
__zibra_v11715_skip = 1;
__zibra_pc = 64; continue :__zibra_machine;
},
68 => {
__zibra_v11715_skip = 1;
__zibra_pc = 64; continue :__zibra_machine;
},
69 => {
__zibra_pc = if ((__zibra_v10182_reach_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v11756_start)))] == __zibra_v10047_match_tags[@bitCast(@as(isize, @intCast(__zibra_v11756_start)))]) and (__zibra_v10182_reach_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v11741_end)))] < __zibra_v10047_match_tags[@bitCast(@as(isize, @intCast(__zibra_v11741_end)))])) 68 else 66; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (__zibra_v11741_end >= __zibra_v10213_num_tags) 67 else 69; continue :__zibra_machine;
},
71 => {
_ = &__zibra_v11756_start;
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v11756_start = __zibra_v10035_tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i + @as(c_int, 1))))];
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
_ = &__zibra_v11741_end;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
__zibra_v11741_end = __zibra_v10035_tnfa_1.*.minimal_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))];
__zibra_pc = 73; continue :__zibra_machine;
},
75 => {
__zibra_v10220_i = 0;
__zibra_pc = 65; continue :__zibra_machine;
},
76 => {
_ = &__zibra_v11715_skip;
__zibra_pc = 75; continue :__zibra_machine;
},
77 => {
__zibra_v11715_skip = 0;
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_v10182_reach_i = __zibra_v10166_reach;
__zibra_pc = 57; continue :__zibra_machine;
},
79 => {
__zibra_v10190_reach_next_i = __zibra_v10174_reach_next;
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_v10237_new_match = 0;
__zibra_pc = 79; continue :__zibra_machine;
},
81 => {
__zibra_pc = if ((__zibra_v10035_tnfa_1.*.num_minimals != 0) and (__zibra_v10237_new_match != 0)) 80 else 52; continue :__zibra_machine;
},
82 => {
__zibra_v10174_reach_next = __zibra_v10182_reach_i;
__zibra_pc = 81; continue :__zibra_machine;
},
83 => {
__zibra_v10166_reach = __zibra_v10174_reach_next;
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
__zibra_v10182_reach_i = __zibra_v10166_reach;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_pc = if (true) 94 else 84; continue :__zibra_machine;
},
86 => {
__zibra_pc = if (!false) 84 else 85; continue :__zibra_machine;
},
87 => {
__zibra_v10081_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v10100_pos_add_next))));
__zibra_pc = 86; continue :__zibra_machine;
},
88 => {
__zibra_pc = 2; continue :__zibra_machine;

},
89 => {
__zibra_v10142_ret = 1;
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_v10100_pos_add_next += 1;
__zibra_pc = 87; continue :__zibra_machine;
},
91 => {
__zibra_pc = if (__zibra_v10100_pos_add_next < @as(regoff_t, 0)) 89 else 90; continue :__zibra_machine;
},
92 => {
__zibra_pc = if ((blk: {
                const tmp = @as(regoff_t, mbtowc(&__zibra_v10073_next_c, __zibra_v10081_str_byte, 5));
                __zibra_v10100_pos_add_next = tmp;
                break :blk tmp;
            }) <= @as(regoff_t, 0)) 91 else 87; continue :__zibra_machine;
},
93 => {
__zibra_v10090_pos += __zibra_v10100_pos_add_next;
__zibra_pc = 92; continue :__zibra_machine;
},
94 => {
__zibra_v10066_prev_c = __zibra_v10073_next_c;
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_pc = if (!(@as(c_int, __zibra_v10073_next_c) != 0)) 4 else 85; continue :__zibra_machine;
},
96 => {
__zibra_v10190_reach_next_i.*.state = null;
__zibra_pc = 95; continue :__zibra_machine;
},
97 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10158_trans_i.*.state))) != @as(?*anyopaque, null)) 122 else 96; continue :__zibra_machine;
},
98 => {
__zibra_v10158_trans_i += 1;
__zibra_pc = 97; continue :__zibra_machine;
},
99 => {
__zibra_v10190_reach_next_i += 1;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].tags = &__zibra_v10190_reach_next_i.*.tags;
__zibra_pc = 99; continue :__zibra_machine;
},
101 => {
__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].pos = __zibra_v10090_pos;
__zibra_pc = 100; continue :__zibra_machine;
},
102 => {
__zibra_pc = if (__zibra_v10220_i < __zibra_v10213_num_tags) 104 else 101; continue :__zibra_machine;
},
103 => {
__zibra_v10220_i += 1;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v10047_match_tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))] = __zibra_v10190_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))];
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v10220_i = 0;
__zibra_pc = 102; continue :__zibra_machine;
},
106 => {
__zibra_v10237_new_match = 1;
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v10227_match_eo = __zibra_v10090_pos;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_pc = if (__zibra_v10190_reach_next_i.*.state == __zibra_v10035_tnfa_1.*.final) 107 else 101; continue :__zibra_machine;
},
109 => {
__zibra_pc = if (__zibra_v10206_tag_i.* >= @as(c_int, 0)) 112 else 108; continue :__zibra_machine;
},
110 => {
__zibra_v10206_tag_i += 1;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_v10190_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v10206_tag_i.*)))] = __zibra_v10090_pos;
__zibra_pc = 110; continue :__zibra_machine;
},
112 => {
__zibra_pc = if (__zibra_v10206_tag_i.* < __zibra_v10213_num_tags) 111 else 110; continue :__zibra_machine;
},
113 => {
__zibra_pc = if (__zibra_v10206_tag_i != null) 109 else 108; continue :__zibra_machine;
},
114 => {
__zibra_v10206_tag_i = __zibra_v10158_trans_i.*.tags;
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
__zibra_pc = if (__zibra_v10220_i < __zibra_v10213_num_tags) 117 else 114; continue :__zibra_machine;
},
116 => {
__zibra_v10220_i += 1;
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_v10190_reach_next_i.*.tags[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))] = -@as(c_int, 1);
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
__zibra_v10220_i = 0;
__zibra_pc = 115; continue :__zibra_machine;
},
119 => {
__zibra_v10190_reach_next_i.*.state = __zibra_v10158_trans_i.*.state;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v10158_trans_i += 1;
__zibra_pc = 97; continue :__zibra_machine;
},
121 => {
__zibra_pc = if ((__zibra_v10158_trans_i.*.assertions != 0) and (((((((((__zibra_v10158_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v10090_pos > @as(regoff_t, 0)) or (__zibra_v10107_reg_notbol != 0))) and ((@as(c_int, __zibra_v10066_prev_c) != @as(c_int, '\u{a}')) or !(__zibra_v10129_reg_newline != 0))) or ((((__zibra_v10158_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((@as(c_int, __zibra_v10073_next_c) != @as(c_int, '\u{0}')) or (__zibra_v10118_reg_noteol != 0))) and ((@as(c_int, __zibra_v10073_next_c) != @as(c_int, '\u{a}')) or !(__zibra_v10129_reg_newline != 0)))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or !((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or ((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v10090_pos != @as(regoff_t, 0)) and (@as(c_int, __zibra_v10073_next_c) != @as(c_int, '\u{0}'))) and (@intFromBool((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) == @intFromBool((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)))))) or (((__zibra_v10158_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v10090_pos == @as(regoff_t, 0)) or (@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{0}'))) or (@intFromBool((@as(c_int, __zibra_v10066_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10066_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) != @intFromBool((@as(c_int, __zibra_v10073_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v10073_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))))) 120 else 119; continue :__zibra_machine;
},
122 => {
__zibra_pc = if (__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10158_trans_i.*.state_id)))].pos < __zibra_v10090_pos) 121 else 98; continue :__zibra_machine;
},
123 => {
__zibra_v10158_trans_i = __zibra_v10035_tnfa_1.*.initial;
__zibra_pc = 97; continue :__zibra_machine;
},
124 => {
__zibra_pc = if ((__zibra_v10213_num_tags == @as(c_int, 0)) or (__zibra_v10190_reach_next_i == __zibra_v10174_reach_next)) 4 else 95; continue :__zibra_machine;
},
125 => {
__zibra_pc = if (__zibra_v10227_match_eo < @as(regoff_t, 0)) 123 else 124; continue :__zibra_machine;
},
126 => {
__zibra_v10190_reach_next_i = __zibra_v10174_reach_next;
__zibra_pc = 5; continue :__zibra_machine;
},
127 => {
__zibra_v10090_pos = 0;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
__zibra_pc = if (true) 137 else 127; continue :__zibra_machine;
},
129 => {
__zibra_pc = if (!false) 127 else 128; continue :__zibra_machine;
},
130 => {
__zibra_v10081_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v10100_pos_add_next))));
__zibra_pc = 129; continue :__zibra_machine;
},
131 => {
__zibra_pc = 2; continue :__zibra_machine;

},
132 => {
__zibra_v10142_ret = 1;
__zibra_pc = 131; continue :__zibra_machine;
},
133 => {
__zibra_v10100_pos_add_next += 1;
__zibra_pc = 130; continue :__zibra_machine;
},
134 => {
__zibra_pc = if (__zibra_v10100_pos_add_next < @as(regoff_t, 0)) 132 else 133; continue :__zibra_machine;
},
135 => {
__zibra_pc = if ((blk: {
            const tmp = @as(regoff_t, mbtowc(&__zibra_v10073_next_c, __zibra_v10081_str_byte, 5));
            __zibra_v10100_pos_add_next = tmp;
            break :blk tmp;
        }) <= @as(regoff_t, 0)) 134 else 130; continue :__zibra_machine;
},
136 => {
__zibra_v10090_pos += __zibra_v10100_pos_add_next;
__zibra_pc = 135; continue :__zibra_machine;
},
137 => {
__zibra_v10066_prev_c = __zibra_v10073_next_c;
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_pc = if (__zibra_v10220_i < __zibra_v10035_tnfa_1.*.num_states) 140 else 128; continue :__zibra_machine;
},
139 => {
__zibra_v10220_i += 1;
__zibra_pc = 138; continue :__zibra_machine;
},
140 => {
__zibra_v10198_reach_pos[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))].pos = -@as(c_int, 1);
__zibra_pc = 139; continue :__zibra_machine;
},
141 => {
__zibra_v10220_i = 0;
__zibra_pc = 138; continue :__zibra_machine;
},
142 => {
__zibra_pc = if (__zibra_v10220_i < __zibra_v10035_tnfa_1.*.num_states) 147 else 141; continue :__zibra_machine;
},
143 => {
__zibra_v10220_i += 1;
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
__zibra_v10312_tmp_buf += __zibra_v10297_xbytes;
__zibra_pc = 143; continue :__zibra_machine;
},
145 => {
__zibra_v10174_reach_next[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))].tags = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10312_tmp_buf)))));
__zibra_pc = 144; continue :__zibra_machine;
},
146 => {
__zibra_v10312_tmp_buf += __zibra_v10297_xbytes;
__zibra_pc = 145; continue :__zibra_machine;
},
147 => {
__zibra_v10166_reach[@bitCast(@as(isize, @intCast(__zibra_v10220_i)))].tags = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10312_tmp_buf)))));
__zibra_pc = 146; continue :__zibra_machine;
},
148 => {
__zibra_v10220_i = 0;
__zibra_pc = 142; continue :__zibra_machine;
},
149 => {
__zibra_v10312_tmp_buf += if ((@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulonglong, 0);
__zibra_pc = 148; continue :__zibra_machine;
},
150 => {
__zibra_v10312_tmp_buf += __zibra_v10290_pbytes;
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
__zibra_v10198_reach_pos = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10312_tmp_buf)))));
__zibra_pc = 150; continue :__zibra_machine;
},
152 => {
__zibra_v10312_tmp_buf += if ((@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulonglong, 0);
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
__zibra_v10312_tmp_buf += __zibra_v10283_rbytes;
__zibra_pc = 152; continue :__zibra_machine;
},
154 => {
__zibra_v10166_reach = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10312_tmp_buf)))));
__zibra_pc = 153; continue :__zibra_machine;
},
155 => {
__zibra_v10312_tmp_buf += if ((@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulonglong, 0);
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
__zibra_v10312_tmp_buf += __zibra_v10283_rbytes;
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
__zibra_v10174_reach_next = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10312_tmp_buf)))));
__zibra_pc = 156; continue :__zibra_machine;
},
158 => {
__zibra_v10312_tmp_buf += if ((@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) != 0) @sizeOf(c_long) -% (@as(c_ulonglong, @bitCast(@as(c_longlong, @as(c_long, @intCast(@intFromPtr(__zibra_v10312_tmp_buf)))))) % @sizeOf(c_long)) else @as(c_ulonglong, 0);
__zibra_pc = 157; continue :__zibra_machine;
},
159 => {
__zibra_v10312_tmp_buf = __zibra_v10150_buf + __zibra_v10276_tbytes;
__zibra_pc = 158; continue :__zibra_machine;
},
160 => {
__zibra_v10245_tmp_tags = @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10150_buf)))));
__zibra_pc = 159; continue :__zibra_machine;
},
161 => {
return 12;
},
162 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v10150_buf))) == @as(?*anyopaque, null)) 161 else 160; continue :__zibra_machine;
},
163 => {
__zibra_v10150_buf = @ptrCast(@alignCast(calloc(__zibra_v10304_total_bytes, 1)));
__zibra_pc = 162; continue :__zibra_machine;
},
164 => {
__zibra_v10304_total_bytes = ((((@sizeOf(c_long) -% @as(c_ulonglong, 1)) *% @as(c_ulonglong, 4)) +% ((__zibra_v10283_rbytes +% (__zibra_v10297_xbytes *% @as(usize, @bitCast(@as(c_longlong, __zibra_v10035_tnfa_1.*.num_states))))) *% @as(usize, 2))) +% __zibra_v10276_tbytes) +% __zibra_v10290_pbytes;
__zibra_pc = 163; continue :__zibra_machine;
},
165 => {
__zibra_v10297_xbytes = @sizeOf(regoff_t) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10213_num_tags)));
__zibra_pc = 164; continue :__zibra_machine;
},
166 => {
__zibra_v10290_pbytes = @sizeOf(@TypeOf(__zibra_v10198_reach_pos.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10035_tnfa_1.*.num_states)));
__zibra_pc = 165; continue :__zibra_machine;
},
167 => {
__zibra_v10283_rbytes = @sizeOf(@TypeOf(__zibra_v10174_reach_next.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10035_tnfa_1.*.num_states + @as(c_int, 1))));
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
__zibra_v10276_tbytes = @sizeOf(@TypeOf(__zibra_v10245_tmp_tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10213_num_tags)));
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
return 12;
},
170 => {
__zibra_pc = if (@as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10035_tnfa_1.*.num_states))) > (@as(c_ulonglong, 18446744073709551615) / (@as(c_ulonglong, 8) *% @sizeOf(@TypeOf(__zibra_v10198_reach_pos.*))))) 169 else 168; continue :__zibra_machine;
},
171 => {
return 12;
},
172 => {
__zibra_pc = if (@as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10035_tnfa_1.*.num_states + @as(c_int, 1)))) > (@as(c_ulonglong, 18446744073709551615) / (@as(c_ulonglong, 8) *% @sizeOf(@TypeOf(__zibra_v10174_reach_next.*))))) 171 else 170; continue :__zibra_machine;
},
173 => {
return 12;
},
174 => {
__zibra_pc = if (@as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10213_num_tags))) > (@as(c_ulonglong, 18446744073709551615) / ((@as(c_ulonglong, 8) *% @sizeOf(regoff_t)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v10035_tnfa_1.*.num_states)))))) 173 else 172; continue :__zibra_machine;
},
175 => {
_ = &__zibra_v10312_tmp_buf;
__zibra_pc = 174; continue :__zibra_machine;
},
176 => {
__zibra_v10312_tmp_buf = undefined;
__zibra_pc = 175; continue :__zibra_machine;
},
177 => {
_ = &__zibra_v10304_total_bytes;
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
__zibra_v10304_total_bytes = undefined;
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
_ = &__zibra_v10297_xbytes;
__zibra_pc = 178; continue :__zibra_machine;
},
180 => {
__zibra_v10297_xbytes = undefined;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
_ = &__zibra_v10290_pbytes;
__zibra_pc = 180; continue :__zibra_machine;
},
182 => {
__zibra_v10290_pbytes = undefined;
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
_ = &__zibra_v10283_rbytes;
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_v10283_rbytes = undefined;
__zibra_pc = 183; continue :__zibra_machine;
},
185 => {
_ = &__zibra_v10276_tbytes;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
__zibra_v10276_tbytes = undefined;
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
__zibra_v10213_num_tags = 0;
__zibra_pc = 186; continue :__zibra_machine;
},
188 => {
__zibra_v10213_num_tags = __zibra_v10035_tnfa_1.*.num_tags;
__zibra_pc = 186; continue :__zibra_machine;
},
189 => {
__zibra_pc = if (!(__zibra_v10047_match_tags != null)) 187 else 188; continue :__zibra_machine;
},
190 => {
_ = &__zibra_v10253_tmp_iptr;
__zibra_pc = 189; continue :__zibra_machine;
},
191 => {
__zibra_v10253_tmp_iptr = undefined;
__zibra_pc = 190; continue :__zibra_machine;
},
192 => {
_ = &__zibra_v10245_tmp_tags;
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
__zibra_v10245_tmp_tags = null;
__zibra_pc = 192; continue :__zibra_machine;
},
194 => {
_ = &__zibra_v10237_new_match;
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_v10237_new_match = 0;
__zibra_pc = 194; continue :__zibra_machine;
},
196 => {
_ = &__zibra_v10227_match_eo;
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_v10227_match_eo = -@as(c_int, 1);
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
_ = &__zibra_v10220_i;
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
__zibra_v10220_i = undefined;
__zibra_pc = 198; continue :__zibra_machine;
},
200 => {
_ = &__zibra_v10213_num_tags;
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_v10213_num_tags = undefined;
__zibra_pc = 200; continue :__zibra_machine;
},
202 => {
_ = &__zibra_v10206_tag_i;
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
__zibra_v10206_tag_i = undefined;
__zibra_pc = 202; continue :__zibra_machine;
},
204 => {
_ = &__zibra_v10198_reach_pos;
__zibra_pc = 203; continue :__zibra_machine;
},
205 => {
__zibra_v10198_reach_pos = undefined;
__zibra_pc = 204; continue :__zibra_machine;
},
206 => {
_ = &__zibra_v10190_reach_next_i;
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_v10190_reach_next_i = undefined;
__zibra_pc = 206; continue :__zibra_machine;
},
208 => {
_ = &__zibra_v10182_reach_i;
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
__zibra_v10182_reach_i = undefined;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
_ = &__zibra_v10174_reach_next;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
__zibra_v10174_reach_next = undefined;
__zibra_pc = 210; continue :__zibra_machine;
},
212 => {
_ = &__zibra_v10166_reach;
__zibra_pc = 211; continue :__zibra_machine;
},
213 => {
__zibra_v10166_reach = undefined;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
_ = &__zibra_v10158_trans_i;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_v10158_trans_i = undefined;
__zibra_pc = 214; continue :__zibra_machine;
},
216 => {
_ = &__zibra_v10150_buf;
__zibra_pc = 215; continue :__zibra_machine;
},
217 => {
__zibra_v10150_buf = undefined;
__zibra_pc = 216; continue :__zibra_machine;
},
218 => {
_ = &__zibra_v10142_ret;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_v10142_ret = undefined;
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
_ = &__zibra_v10129_reg_newline;
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_v10129_reg_newline = __zibra_v10035_tnfa_1.*.cflags & @as(c_int, 4);
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
_ = &__zibra_v10118_reg_noteol;
__zibra_pc = 221; continue :__zibra_machine;
},
223 => {
__zibra_v10118_reg_noteol = __zibra_v10053_eflags & @as(c_int, 2);
__zibra_pc = 222; continue :__zibra_machine;
},
224 => {
_ = &__zibra_v10107_reg_notbol;
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
__zibra_v10107_reg_notbol = __zibra_v10053_eflags & @as(c_int, 1);
__zibra_pc = 224; continue :__zibra_machine;
},
226 => {
_ = &__zibra_v10100_pos_add_next;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
__zibra_v10100_pos_add_next = 1;
__zibra_pc = 226; continue :__zibra_machine;
},
228 => {
_ = &__zibra_v10090_pos;
__zibra_pc = 227; continue :__zibra_machine;
},
229 => {
__zibra_v10090_pos = -@as(c_int, 1);
__zibra_pc = 228; continue :__zibra_machine;
},
230 => {
_ = &__zibra_v10081_str_byte;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
__zibra_v10081_str_byte = @ptrCast(@alignCast(__zibra_v10041_string));
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
_ = &__zibra_v10073_next_c;
__zibra_pc = 231; continue :__zibra_machine;
},
233 => {
__zibra_v10073_next_c = 0;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
_ = &__zibra_v10066_prev_c;
__zibra_pc = 233; continue :__zibra_machine;
},
235 => {
__zibra_v10066_prev_c = 0;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
_ = &__zibra_v10059_match_end_ofs;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v10059_match_end_ofs = arg_match_end_ofs;
__zibra_pc = 236; continue :__zibra_machine;
},
238 => {
_ = &__zibra_v10053_eflags;
__zibra_pc = 237; continue :__zibra_machine;
},
239 => {
__zibra_v10053_eflags = arg_eflags;
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
_ = &__zibra_v10047_match_tags;
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
__zibra_v10047_match_tags = arg_match_tags;
__zibra_pc = 240; continue :__zibra_machine;
},
242 => {
_ = &__zibra_v10041_string;
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
__zibra_v10041_string = arg_string;
__zibra_pc = 242; continue :__zibra_machine;
},
244 => {
_ = &__zibra_v10035_tnfa_1;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
__zibra_v10035_tnfa_1 = arg_tnfa_1;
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
var __zibra_v12962_tnfa_1: @TypeOf(arg_tnfa_1) = undefined;
var __zibra_v12968_string: @TypeOf(arg_string) = undefined;
var __zibra_v12974_match_tags: @TypeOf(arg_match_tags) = undefined;
var __zibra_v12980_eflags: @TypeOf(arg_eflags) = undefined;
var __zibra_v12986_match_end_ofs: @TypeOf(arg_match_end_ofs) = undefined;
var __zibra_v12993_prev_c: tre_char_t = undefined;
var __zibra_v13000_next_c: tre_char_t = undefined;
var __zibra_v13008_str_byte: [*c]const u8 = undefined;
var __zibra_v13017_pos: regoff_t = undefined;
var __zibra_v13024_pos_add_next: regoff_t = undefined;
var __zibra_v13031_reg_notbol: c_int = undefined;
var __zibra_v13042_reg_noteol: c_int = undefined;
var __zibra_v13053_reg_newline: c_int = undefined;
var __zibra_v13066_next_c_start: c_int = undefined;
var __zibra_v13074_str_byte_start: [*c]const u8 = undefined;
var __zibra_v13081_pos_start: regoff_t = undefined;
var __zibra_v13091_match_eo: regoff_t = undefined;
var __zibra_v13102_next_tags: [*c]c_int = undefined;
var __zibra_v13110_tags: [*c]regoff_t = undefined;
var __zibra_v13118_state: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v13126_states_seen: [*c]c_int = undefined;
var __zibra_v13133_mem: tre_mem_t = undefined;
var __zibra_v13143_stack: tre_backtrack_t = undefined;
var __zibra_v13151_trans_i: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v13159_pmatch: [*c]regmatch_t = undefined;
var __zibra_v13166_ret: c_int = undefined;
var __zibra_v14371_next_state: [*c]tre_tnfa_transition_t = undefined;
var __zibra_v14378_empty_br_match: c_int = undefined;
var __zibra_v15896_i: c_int = undefined;
var __zibra_v15757_tmp: [*c]c_int = undefined;
var __zibra_v15510_i: c_int = undefined;
var __zibra_v15524_s: tre_backtrack_t = undefined;
var __zibra_v14494_so: regoff_t = undefined;
var __zibra_v14501_eo: regoff_t = undefined;
var __zibra_v14508_bt: c_int = undefined;
var __zibra_v14518_bt_len: regoff_t = undefined;
var __zibra_v14525_result: c_int = undefined;
var __zibra_v14420_i: c_int = undefined;
var __zibra_v14273_tmp: [*c]c_int = undefined;
var __zibra_v14026_i: c_int = undefined;
var __zibra_v14040_s: tre_backtrack_t = undefined;
var __zibra_v13335_i: c_int = undefined;
var __zibra_pc: usize = 320;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v13166_ret;
},
2 => {
free(@ptrCast(@alignCast(__zibra_v13126_states_seen)));
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc = if (__zibra_v13126_states_seen != null) 2 else 1; continue :__zibra_machine;
},
4 => {
free(@ptrCast(@alignCast(__zibra_v13159_pmatch)));
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = if (__zibra_v13159_pmatch != null) 4 else 3; continue :__zibra_machine;
},
6 => {
free(@ptrCast(@alignCast(__zibra_v13110_tags)));
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = if (__zibra_v13110_tags != null) 6 else 5; continue :__zibra_machine;
},
8 => {
__tre_mem_destroy(__zibra_v13133_mem);
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_v12986_match_end_ofs.* = __zibra_v13091_match_eo;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_v13166_ret = if (__zibra_v13091_match_eo >= @as(regoff_t, 0)) @as(c_int, 0) else @as(c_int, 1);
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_pc = if (true) 158 else 10; continue :__zibra_machine;
},
12 => {
__zibra_pc = if (__zibra_v13102_next_tags.* >= @as(c_int, 0)) 13 else 11; continue :__zibra_machine;
},
13 => {
__zibra_v13110_tags[
                    @bitCast(@as(isize, @intCast((blk: {
                        const ref = &__zibra_v13102_next_tags;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*)))
                ] = __zibra_v13017_pos;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_pc = if (__zibra_v13102_next_tags != null) 12 else 11; continue :__zibra_machine;
},
15 => {
__zibra_v13118_state = __zibra_v14371_next_state;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
__zibra_pc = if (true) 29 else 11; continue :__zibra_machine;
},
17 => {
__zibra_pc = if (!false) 11 else 16; continue :__zibra_machine;
},
18 => {
__zibra_v13143_stack = __zibra_v13143_stack.*.prev;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_pc = if (__zibra_v15896_i < __zibra_v12962_tnfa_1.*.num_tags) 21 else 18; continue :__zibra_machine;
},
20 => {
__zibra_v15896_i += 1;
__zibra_pc = 19; continue :__zibra_machine;
},
21 => {
__zibra_v13110_tags[@bitCast(@as(isize, @intCast(__zibra_v15896_i)))] = __zibra_v13143_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v15896_i)))];
__zibra_pc = 20; continue :__zibra_machine;
},
22 => {
__zibra_v15896_i = 0;
__zibra_pc = 19; continue :__zibra_machine;
},
23 => {
__zibra_v13000_next_c = @bitCast(@as(c_short, @truncate(__zibra_v13143_stack.*.item.next_c)));
__zibra_pc = 22; continue :__zibra_machine;
},
24 => {
__zibra_v13118_state = __zibra_v13143_stack.*.item.state;
__zibra_pc = 23; continue :__zibra_machine;
},
25 => {
__zibra_v13008_str_byte = __zibra_v13143_stack.*.item.str_byte;
__zibra_pc = 24; continue :__zibra_machine;
},
26 => {
__zibra_v13017_pos = __zibra_v13143_stack.*.item.pos;
__zibra_pc = 25; continue :__zibra_machine;
},
27 => {
_ = @as(c_int, 0);
__zibra_pc = 26; continue :__zibra_machine;
},
28 => {
_ = &__zibra_v15896_i;
__zibra_pc = 27; continue :__zibra_machine;
},
29 => {
__zibra_v15896_i = undefined;
__zibra_pc = 28; continue :__zibra_machine;
},
30 => {
__zibra_v13126_states_seen[@bitCast(@as(isize, @intCast(__zibra_v13143_stack.*.item.state_id)))] = 0;
__zibra_pc = 16; continue :__zibra_machine;
},
31 => {
__zibra_pc = if ((__zibra_v13143_stack.*.item.state.*.assertions & @as(c_int, 256)) != 0) 30 else 16; continue :__zibra_machine;
},
32 => {
__zibra_pc = 245; continue :__zibra_machine;

},
33 => {
__zibra_v13008_str_byte = __zibra_v13074_str_byte_start;
__zibra_pc = 32; continue :__zibra_machine;
},
34 => {
__zibra_v13000_next_c = @bitCast(@as(c_short, @truncate(__zibra_v13066_next_c_start)));
__zibra_pc = 33; continue :__zibra_machine;
},
35 => {
__zibra_pc = if (@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{0}')) 10 else 34; continue :__zibra_machine;
},
36 => {
__zibra_pc = if (__zibra_v13091_match_eo < @as(regoff_t, 0)) 35 else 10; continue :__zibra_machine;
},
37 => {
__zibra_pc = if (__zibra_v13143_stack.*.prev != null) 31 else 36; continue :__zibra_machine;
},
38 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v14371_next_state))) != @as(?*anyopaque, null)) 15 else 37; continue :__zibra_machine;
},
39 => {
__zibra_pc = if (__zibra_v13151_trans_i.*.state != null) 92 else 38; continue :__zibra_machine;
},
40 => {
__zibra_v13151_trans_i += 1;
__zibra_pc = 39; continue :__zibra_machine;
},
41 => {
__zibra_v13102_next_tags = __zibra_v13151_trans_i.*.tags;
__zibra_pc = 40; continue :__zibra_machine;
},
42 => {
__zibra_v14371_next_state = __zibra_v13151_trans_i.*.state;
__zibra_pc = 41; continue :__zibra_machine;
},
43 => {
__zibra_pc = if ((__zibra_v15757_tmp != null) and (__zibra_v15757_tmp.* >= @as(c_int, 0))) 45 else 40; continue :__zibra_machine;
},
44 => {
__zibra_v15757_tmp += 1;
__zibra_pc = 43; continue :__zibra_machine;
},
45 => {
__zibra_v13143_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v15757_tmp.*)))] = __zibra_v13017_pos;
__zibra_pc = 44; continue :__zibra_machine;
},
46 => {
__zibra_v15757_tmp = __zibra_v13151_trans_i.*.tags;
__zibra_pc = 43; continue :__zibra_machine;
},
47 => {
_ = &__zibra_v15757_tmp;
__zibra_pc = 46; continue :__zibra_machine;
},
48 => {
__zibra_v15757_tmp = undefined;
__zibra_pc = 47; continue :__zibra_machine;
},
49 => {
__zibra_pc = if (true) 89 else 48; continue :__zibra_machine;
},
50 => {
__zibra_pc = if (!false) 48 else 49; continue :__zibra_machine;
},
51 => {
__zibra_pc = if (__zibra_v15510_i < __zibra_v12962_tnfa_1.*.num_tags) 53 else 50; continue :__zibra_machine;
},
52 => {
__zibra_v15510_i += 1;
__zibra_pc = 51; continue :__zibra_machine;
},
53 => {
__zibra_v13143_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v15510_i)))] = __zibra_v13110_tags[@bitCast(@as(isize, @intCast(__zibra_v15510_i)))];
__zibra_pc = 52; continue :__zibra_machine;
},
54 => {
__zibra_v15510_i = 0;
__zibra_pc = 51; continue :__zibra_machine;
},
55 => {
__zibra_v13143_stack.*.item.next_c = __zibra_v13000_next_c;
__zibra_pc = 54; continue :__zibra_machine;
},
56 => {
__zibra_v13143_stack.*.item.state_id = __zibra_v13151_trans_i.*.state_id;
__zibra_pc = 55; continue :__zibra_machine;
},
57 => {
__zibra_v13143_stack.*.item.state = __zibra_v13151_trans_i.*.state;
__zibra_pc = 56; continue :__zibra_machine;
},
58 => {
__zibra_v13143_stack.*.item.str_byte = __zibra_v13008_str_byte;
__zibra_pc = 57; continue :__zibra_machine;
},
59 => {
__zibra_v13143_stack.*.item.pos = __zibra_v13017_pos;
__zibra_pc = 58; continue :__zibra_machine;
},
60 => {
__zibra_v13143_stack = __zibra_v15524_s;
__zibra_pc = 59; continue :__zibra_machine;
},
61 => {
__zibra_v13143_stack.*.next = __zibra_v15524_s;
__zibra_pc = 60; continue :__zibra_machine;
},
62 => {
return 12;
},
63 => {
free(@ptrCast(@alignCast(__zibra_v13126_states_seen)));
__zibra_pc = 62; continue :__zibra_machine;
},
64 => {
__zibra_pc = if (__zibra_v13126_states_seen != null) 63 else 62; continue :__zibra_machine;
},
65 => {
free(@ptrCast(@alignCast(__zibra_v13159_pmatch)));
__zibra_pc = 64; continue :__zibra_machine;
},
66 => {
__zibra_pc = if (__zibra_v13159_pmatch != null) 65 else 64; continue :__zibra_machine;
},
67 => {
free(@ptrCast(@alignCast(__zibra_v13110_tags)));
__zibra_pc = 66; continue :__zibra_machine;
},
68 => {
__zibra_pc = if (__zibra_v13110_tags != null) 67 else 66; continue :__zibra_machine;
},
69 => {
__tre_mem_destroy(__zibra_v13133_mem);
__zibra_pc = 68; continue :__zibra_machine;
},
70 => {
__zibra_pc = if (!(__zibra_v15524_s.*.item.tags != null)) 69 else 61; continue :__zibra_machine;
},
71 => {
__zibra_v15524_s.*.item.tags = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v13133_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v13110_tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v12962_tnfa_1.*.num_tags))))));
__zibra_pc = 70; continue :__zibra_machine;
},
72 => {
__zibra_v15524_s.*.next = null;
__zibra_pc = 71; continue :__zibra_machine;
},
73 => {
__zibra_v15524_s.*.prev = __zibra_v13143_stack;
__zibra_pc = 72; continue :__zibra_machine;
},
74 => {
return 12;
},
75 => {
free(@ptrCast(@alignCast(__zibra_v13126_states_seen)));
__zibra_pc = 74; continue :__zibra_machine;
},
76 => {
__zibra_pc = if (__zibra_v13126_states_seen != null) 75 else 74; continue :__zibra_machine;
},
77 => {
free(@ptrCast(@alignCast(__zibra_v13159_pmatch)));
__zibra_pc = 76; continue :__zibra_machine;
},
78 => {
__zibra_pc = if (__zibra_v13159_pmatch != null) 77 else 76; continue :__zibra_machine;
},
79 => {
free(@ptrCast(@alignCast(__zibra_v13110_tags)));
__zibra_pc = 78; continue :__zibra_machine;
},
80 => {
__zibra_pc = if (__zibra_v13110_tags != null) 79 else 78; continue :__zibra_machine;
},
81 => {
__tre_mem_destroy(__zibra_v13133_mem);
__zibra_pc = 80; continue :__zibra_machine;
},
82 => {
__zibra_pc = if (!(__zibra_v15524_s != null)) 81 else 73; continue :__zibra_machine;
},
83 => {
__zibra_v15524_s = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v13133_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v15524_s.*)))));
__zibra_pc = 82; continue :__zibra_machine;
},
84 => {
_ = &__zibra_v15524_s;
__zibra_pc = 83; continue :__zibra_machine;
},
85 => {
__zibra_v15524_s = undefined;
__zibra_pc = 84; continue :__zibra_machine;
},
86 => {
__zibra_v13143_stack = __zibra_v13143_stack.*.next;
__zibra_pc = 59; continue :__zibra_machine;
},
87 => {
__zibra_pc = if (!(__zibra_v13143_stack.*.next != null)) 85 else 86; continue :__zibra_machine;
},
88 => {
_ = &__zibra_v15510_i;
__zibra_pc = 87; continue :__zibra_machine;
},
89 => {
__zibra_v15510_i = undefined;
__zibra_pc = 88; continue :__zibra_machine;
},
90 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v14371_next_state))) == @as(?*anyopaque, null)) 42 else 49; continue :__zibra_machine;
},
91 => {
__zibra_pc = if ((__zibra_v13151_trans_i.*.assertions != 0) and ((((((((((__zibra_v13151_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v13017_pos > @as(regoff_t, 0)) or (__zibra_v13031_reg_notbol != 0))) and ((@as(c_int, __zibra_v12993_prev_c) != @as(c_int, '\u{a}')) or !(__zibra_v13053_reg_newline != 0))) or ((((__zibra_v13151_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((@as(c_int, __zibra_v13000_next_c) != @as(c_int, '\u{0}')) or (__zibra_v13042_reg_noteol != 0))) and ((@as(c_int, __zibra_v13000_next_c) != @as(c_int, '\u{a}')) or !(__zibra_v13053_reg_newline != 0)))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or !((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or ((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v13017_pos != @as(regoff_t, 0)) and (@as(c_int, __zibra_v13000_next_c) != @as(c_int, '\u{0}'))) and (@intFromBool((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) == @intFromBool((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)))))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v13017_pos == @as(regoff_t, 0)) or (@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{0}'))) or (@intFromBool((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) != @intFromBool((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)))))) or ((((((__zibra_v13151_trans_i.*.assertions & @as(c_int, 4)) != 0) and !((__zibra_v12962_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(__zibra_v12993_prev_c, __zibra_v13151_trans_i.*.u.class) != 0)) or (((((__zibra_v13151_trans_i.*.assertions & @as(c_int, 4)) != 0) and ((__zibra_v12962_tnfa_1.*.cflags & @as(c_int, 2)) != 0)) and !(iswctype(towlower(__zibra_v12993_prev_c), __zibra_v13151_trans_i.*.u.class) != 0)) and !(iswctype(towupper(__zibra_v12993_prev_c), __zibra_v13151_trans_i.*.u.class) != 0))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 8)) != 0) and (tre_neg_char_classes_match(__zibra_v13151_trans_i.*.neg_classes, __zibra_v12993_prev_c, __zibra_v12962_tnfa_1.*.cflags & @as(c_int, 2)) != 0))))) 40 else 90; continue :__zibra_machine;
},
92 => {
__zibra_pc = if ((@as(c_int, __zibra_v13151_trans_i.*.code_min) <= @as(c_int, __zibra_v12993_prev_c)) and (@as(c_int, __zibra_v13151_trans_i.*.code_max) >= @as(c_int, __zibra_v12993_prev_c))) 91 else 40; continue :__zibra_machine;
},
93 => {
__zibra_v13151_trans_i = __zibra_v13118_state;
__zibra_pc = 39; continue :__zibra_machine;
},
94 => {
__zibra_v14371_next_state = null;
__zibra_pc = 93; continue :__zibra_machine;
},
95 => {
__zibra_pc = if (true) 104 else 94; continue :__zibra_machine;
},
96 => {
__zibra_pc = if (!false) 94 else 95; continue :__zibra_machine;
},
97 => {
__zibra_v13008_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v13024_pos_add_next))));
__zibra_pc = 96; continue :__zibra_machine;
},
98 => {
__zibra_pc = 8; continue :__zibra_machine;

},
99 => {
__zibra_v13166_ret = 1;
__zibra_pc = 98; continue :__zibra_machine;
},
100 => {
__zibra_v13024_pos_add_next += 1;
__zibra_pc = 97; continue :__zibra_machine;
},
101 => {
__zibra_pc = if (__zibra_v13024_pos_add_next < @as(regoff_t, 0)) 99 else 100; continue :__zibra_machine;
},
102 => {
__zibra_pc = if ((blk: {
                        const tmp = @as(regoff_t, mbtowc(&__zibra_v13000_next_c, __zibra_v13008_str_byte, 5));
                        __zibra_v13024_pos_add_next = tmp;
                        break :blk tmp;
                    }) <= @as(regoff_t, 0)) 101 else 97; continue :__zibra_machine;
},
103 => {
__zibra_v13017_pos += __zibra_v13024_pos_add_next;
__zibra_pc = 102; continue :__zibra_machine;
},
104 => {
__zibra_v12993_prev_c = __zibra_v13000_next_c;
__zibra_pc = 103; continue :__zibra_machine;
},
105 => {
__zibra_v13017_pos += __zibra_v14518_bt_len - @as(regoff_t, 1);
__zibra_pc = 95; continue :__zibra_machine;
},
106 => {
__zibra_v13008_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v14518_bt_len - @as(regoff_t, 1)))));
__zibra_pc = 105; continue :__zibra_machine;
},
107 => {
__zibra_v13126_states_seen[@bitCast(@as(isize, @intCast(__zibra_v13151_trans_i.*.state_id)))] = __zibra_v14378_empty_br_match;
__zibra_pc = 106; continue :__zibra_machine;
},
108 => {
__zibra_pc = 37; continue :__zibra_machine;

},
109 => {
__zibra_pc = if ((__zibra_v14378_empty_br_match != 0) and (__zibra_v13126_states_seen[@bitCast(@as(isize, @intCast(__zibra_v13151_trans_i.*.state_id)))] != 0)) 108 else 107; continue :__zibra_machine;
},
110 => {
__zibra_v14378_empty_br_match = 1;
__zibra_pc = 109; continue :__zibra_machine;
},
111 => {
__zibra_pc = if (__zibra_v14518_bt_len == @as(regoff_t, 0)) 110 else 109; continue :__zibra_machine;
},
112 => {
__zibra_pc = 37; continue :__zibra_machine;

},
113 => {
__zibra_pc = if (__zibra_v14525_result == @as(c_int, 0)) 111 else 112; continue :__zibra_machine;
},
114 => {
__zibra_v14525_result = strncmp(@as([*c]const u8, @ptrCast(@alignCast(__zibra_v12968_string))) + @as(usize, @bitCast(@as(isize, @intCast(__zibra_v14494_so)))), __zibra_v13008_str_byte - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), @bitCast(@as(c_longlong, __zibra_v14518_bt_len)));
__zibra_pc = 113; continue :__zibra_machine;
},
115 => {
__zibra_v14518_bt_len = __zibra_v14501_eo - __zibra_v14494_so;
__zibra_pc = 114; continue :__zibra_machine;
},
116 => {
__zibra_v14501_eo = __zibra_v13159_pmatch[@bitCast(@as(isize, @intCast(__zibra_v14508_bt)))].rm_eo;
__zibra_pc = 115; continue :__zibra_machine;
},
117 => {
__zibra_v14494_so = __zibra_v13159_pmatch[@bitCast(@as(isize, @intCast(__zibra_v14508_bt)))].rm_so;
__zibra_pc = 116; continue :__zibra_machine;
},
118 => {
tre_fill_pmatch(@bitCast(@as(c_longlong, __zibra_v14508_bt + @as(c_int, 1))), __zibra_v13159_pmatch, __zibra_v12962_tnfa_1.*.cflags & ~@as(c_int, 8), __zibra_v12962_tnfa_1, __zibra_v13110_tags, __zibra_v13017_pos);
__zibra_pc = 117; continue :__zibra_machine;
},
119 => {
_ = &__zibra_v14525_result;
__zibra_pc = 118; continue :__zibra_machine;
},
120 => {
__zibra_v14525_result = undefined;
__zibra_pc = 119; continue :__zibra_machine;
},
121 => {
_ = &__zibra_v14518_bt_len;
__zibra_pc = 120; continue :__zibra_machine;
},
122 => {
__zibra_v14518_bt_len = undefined;
__zibra_pc = 121; continue :__zibra_machine;
},
123 => {
_ = &__zibra_v14508_bt;
__zibra_pc = 122; continue :__zibra_machine;
},
124 => {
__zibra_v14508_bt = __zibra_v13151_trans_i.*.u.backref;
__zibra_pc = 123; continue :__zibra_machine;
},
125 => {
_ = &__zibra_v14501_eo;
__zibra_pc = 124; continue :__zibra_machine;
},
126 => {
__zibra_v14501_eo = undefined;
__zibra_pc = 125; continue :__zibra_machine;
},
127 => {
_ = &__zibra_v14494_so;
__zibra_pc = 126; continue :__zibra_machine;
},
128 => {
__zibra_v14494_so = undefined;
__zibra_pc = 127; continue :__zibra_machine;
},
129 => {
__zibra_pc = if (true) 138 else 94; continue :__zibra_machine;
},
130 => {
__zibra_pc = if (!false) 94 else 129; continue :__zibra_machine;
},
131 => {
__zibra_v13008_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v13024_pos_add_next))));
__zibra_pc = 130; continue :__zibra_machine;
},
132 => {
__zibra_pc = 8; continue :__zibra_machine;

},
133 => {
__zibra_v13166_ret = 1;
__zibra_pc = 132; continue :__zibra_machine;
},
134 => {
__zibra_v13024_pos_add_next += 1;
__zibra_pc = 131; continue :__zibra_machine;
},
135 => {
__zibra_pc = if (__zibra_v13024_pos_add_next < @as(regoff_t, 0)) 133 else 134; continue :__zibra_machine;
},
136 => {
__zibra_pc = if ((blk: {
                    const tmp = @as(regoff_t, mbtowc(&__zibra_v13000_next_c, __zibra_v13008_str_byte, 5));
                    __zibra_v13024_pos_add_next = tmp;
                    break :blk tmp;
                }) <= @as(regoff_t, 0)) 135 else 131; continue :__zibra_machine;
},
137 => {
__zibra_v13017_pos += __zibra_v13024_pos_add_next;
__zibra_pc = 136; continue :__zibra_machine;
},
138 => {
__zibra_v12993_prev_c = __zibra_v13000_next_c;
__zibra_pc = 137; continue :__zibra_machine;
},
139 => {
__zibra_pc = 37; continue :__zibra_machine;

},
140 => {
__zibra_pc = if (@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{0}')) 139 else 129; continue :__zibra_machine;
},
141 => {
__zibra_pc = if ((__zibra_v13151_trans_i.*.state != null) and ((__zibra_v13151_trans_i.*.assertions & @as(c_int, 256)) != 0)) 128 else 140; continue :__zibra_machine;
},
142 => {
__zibra_v13151_trans_i = __zibra_v13118_state;
__zibra_pc = 141; continue :__zibra_machine;
},
143 => {
__zibra_v14378_empty_br_match = 0;
__zibra_pc = 142; continue :__zibra_machine;
},
144 => {
__zibra_pc = 37; continue :__zibra_machine;

},
145 => {
__zibra_pc = if (__zibra_v14420_i < __zibra_v12962_tnfa_1.*.num_tags) 147 else 144; continue :__zibra_machine;
},
146 => {
__zibra_v14420_i += 1;
__zibra_pc = 145; continue :__zibra_machine;
},
147 => {
__zibra_v12974_match_tags[@bitCast(@as(isize, @intCast(__zibra_v14420_i)))] = __zibra_v13110_tags[@bitCast(@as(isize, @intCast(__zibra_v14420_i)))];
__zibra_pc = 146; continue :__zibra_machine;
},
148 => {
__zibra_v14420_i = 0;
__zibra_pc = 145; continue :__zibra_machine;
},
149 => {
__zibra_pc = if (__zibra_v12974_match_tags != null) 148 else 144; continue :__zibra_machine;
},
150 => {
__zibra_v13091_match_eo = __zibra_v13017_pos;
__zibra_pc = 149; continue :__zibra_machine;
},
151 => {
_ = &__zibra_v14420_i;
__zibra_pc = 150; continue :__zibra_machine;
},
152 => {
__zibra_v14420_i = undefined;
__zibra_pc = 151; continue :__zibra_machine;
},
153 => {
__zibra_pc = if ((__zibra_v13091_match_eo < __zibra_v13017_pos) or (((__zibra_v13091_match_eo == __zibra_v13017_pos) and (__zibra_v12974_match_tags != null)) and (tre_tag_order(__zibra_v12962_tnfa_1.*.num_tags, __zibra_v12962_tnfa_1.*.tag_directions, __zibra_v13110_tags, __zibra_v12974_match_tags) != 0))) 152 else 144; continue :__zibra_machine;
},
154 => {
__zibra_pc = if (__zibra_v13118_state == __zibra_v12962_tnfa_1.*.final) 153 else 143; continue :__zibra_machine;
},
155 => {
_ = &__zibra_v14378_empty_br_match;
__zibra_pc = 154; continue :__zibra_machine;
},
156 => {
__zibra_v14378_empty_br_match = undefined;
__zibra_pc = 155; continue :__zibra_machine;
},
157 => {
_ = &__zibra_v14371_next_state;
__zibra_pc = 156; continue :__zibra_machine;
},
158 => {
__zibra_v14371_next_state = undefined;
__zibra_pc = 157; continue :__zibra_machine;
},
159 => {
__zibra_pc = 37; continue :__zibra_machine;

},
160 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v13118_state))) == @as(?*anyopaque, null)) 159 else 11; continue :__zibra_machine;
},
161 => {
__zibra_pc = if (__zibra_v13102_next_tags.* >= @as(c_int, 0)) 163 else 160; continue :__zibra_machine;
},
162 => {
__zibra_v13102_next_tags += 1;
__zibra_pc = 161; continue :__zibra_machine;
},
163 => {
__zibra_v13110_tags[@bitCast(@as(isize, @intCast(__zibra_v13102_next_tags.*)))] = __zibra_v13017_pos;
__zibra_pc = 162; continue :__zibra_machine;
},
164 => {
__zibra_pc = if (__zibra_v13102_next_tags != null) 161 else 160; continue :__zibra_machine;
},
165 => {
__zibra_pc = if (__zibra_v13151_trans_i.*.state != null) 216 else 164; continue :__zibra_machine;
},
166 => {
__zibra_v13151_trans_i += 1;
__zibra_pc = 165; continue :__zibra_machine;
},
167 => {
__zibra_v13102_next_tags = __zibra_v13151_trans_i.*.tags;
__zibra_pc = 166; continue :__zibra_machine;
},
168 => {
__zibra_v13118_state = __zibra_v13151_trans_i.*.state;
__zibra_pc = 167; continue :__zibra_machine;
},
169 => {
__zibra_pc = if (__zibra_v14273_tmp.* >= @as(c_int, 0)) 170 else 166; continue :__zibra_machine;
},
170 => {
__zibra_v13143_stack.*.item.tags[
                            @bitCast(@as(isize, @intCast((blk: {
                                const ref = &__zibra_v14273_tmp;
                                const tmp_1 = ref.*;
                                ref.* += 1;
                                break :blk tmp_1;
                            }).*)))
                        ] = __zibra_v13017_pos;
__zibra_pc = 169; continue :__zibra_machine;
},
171 => {
__zibra_pc = if (__zibra_v14273_tmp != null) 169 else 166; continue :__zibra_machine;
},
172 => {
_ = &__zibra_v14273_tmp;
__zibra_pc = 171; continue :__zibra_machine;
},
173 => {
__zibra_v14273_tmp = __zibra_v13151_trans_i.*.tags;
__zibra_pc = 172; continue :__zibra_machine;
},
174 => {
__zibra_pc = if (true) 214 else 173; continue :__zibra_machine;
},
175 => {
__zibra_pc = if (!false) 173 else 174; continue :__zibra_machine;
},
176 => {
__zibra_pc = if (__zibra_v14026_i < __zibra_v12962_tnfa_1.*.num_tags) 178 else 175; continue :__zibra_machine;
},
177 => {
__zibra_v14026_i += 1;
__zibra_pc = 176; continue :__zibra_machine;
},
178 => {
__zibra_v13143_stack.*.item.tags[@bitCast(@as(isize, @intCast(__zibra_v14026_i)))] = __zibra_v13110_tags[@bitCast(@as(isize, @intCast(__zibra_v14026_i)))];
__zibra_pc = 177; continue :__zibra_machine;
},
179 => {
__zibra_v14026_i = 0;
__zibra_pc = 176; continue :__zibra_machine;
},
180 => {
__zibra_v13143_stack.*.item.next_c = __zibra_v13000_next_c;
__zibra_pc = 179; continue :__zibra_machine;
},
181 => {
__zibra_v13143_stack.*.item.state_id = __zibra_v13151_trans_i.*.state_id;
__zibra_pc = 180; continue :__zibra_machine;
},
182 => {
__zibra_v13143_stack.*.item.state = __zibra_v13151_trans_i.*.state;
__zibra_pc = 181; continue :__zibra_machine;
},
183 => {
__zibra_v13143_stack.*.item.str_byte = __zibra_v13008_str_byte;
__zibra_pc = 182; continue :__zibra_machine;
},
184 => {
__zibra_v13143_stack.*.item.pos = __zibra_v13017_pos;
__zibra_pc = 183; continue :__zibra_machine;
},
185 => {
__zibra_v13143_stack = __zibra_v14040_s;
__zibra_pc = 184; continue :__zibra_machine;
},
186 => {
__zibra_v13143_stack.*.next = __zibra_v14040_s;
__zibra_pc = 185; continue :__zibra_machine;
},
187 => {
return 12;
},
188 => {
free(@ptrCast(@alignCast(__zibra_v13126_states_seen)));
__zibra_pc = 187; continue :__zibra_machine;
},
189 => {
__zibra_pc = if (__zibra_v13126_states_seen != null) 188 else 187; continue :__zibra_machine;
},
190 => {
free(@ptrCast(@alignCast(__zibra_v13159_pmatch)));
__zibra_pc = 189; continue :__zibra_machine;
},
191 => {
__zibra_pc = if (__zibra_v13159_pmatch != null) 190 else 189; continue :__zibra_machine;
},
192 => {
free(@ptrCast(@alignCast(__zibra_v13110_tags)));
__zibra_pc = 191; continue :__zibra_machine;
},
193 => {
__zibra_pc = if (__zibra_v13110_tags != null) 192 else 191; continue :__zibra_machine;
},
194 => {
__tre_mem_destroy(__zibra_v13133_mem);
__zibra_pc = 193; continue :__zibra_machine;
},
195 => {
__zibra_pc = if (!(__zibra_v14040_s.*.item.tags != null)) 194 else 186; continue :__zibra_machine;
},
196 => {
__zibra_v14040_s.*.item.tags = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v13133_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v13110_tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v12962_tnfa_1.*.num_tags))))));
__zibra_pc = 195; continue :__zibra_machine;
},
197 => {
__zibra_v14040_s.*.next = null;
__zibra_pc = 196; continue :__zibra_machine;
},
198 => {
__zibra_v14040_s.*.prev = __zibra_v13143_stack;
__zibra_pc = 197; continue :__zibra_machine;
},
199 => {
return 12;
},
200 => {
free(@ptrCast(@alignCast(__zibra_v13126_states_seen)));
__zibra_pc = 199; continue :__zibra_machine;
},
201 => {
__zibra_pc = if (__zibra_v13126_states_seen != null) 200 else 199; continue :__zibra_machine;
},
202 => {
free(@ptrCast(@alignCast(__zibra_v13159_pmatch)));
__zibra_pc = 201; continue :__zibra_machine;
},
203 => {
__zibra_pc = if (__zibra_v13159_pmatch != null) 202 else 201; continue :__zibra_machine;
},
204 => {
free(@ptrCast(@alignCast(__zibra_v13110_tags)));
__zibra_pc = 203; continue :__zibra_machine;
},
205 => {
__zibra_pc = if (__zibra_v13110_tags != null) 204 else 203; continue :__zibra_machine;
},
206 => {
__tre_mem_destroy(__zibra_v13133_mem);
__zibra_pc = 205; continue :__zibra_machine;
},
207 => {
__zibra_pc = if (!(__zibra_v14040_s != null)) 206 else 198; continue :__zibra_machine;
},
208 => {
__zibra_v14040_s = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v13133_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v14040_s.*)))));
__zibra_pc = 207; continue :__zibra_machine;
},
209 => {
_ = &__zibra_v14040_s;
__zibra_pc = 208; continue :__zibra_machine;
},
210 => {
__zibra_v14040_s = undefined;
__zibra_pc = 209; continue :__zibra_machine;
},
211 => {
__zibra_v13143_stack = __zibra_v13143_stack.*.next;
__zibra_pc = 184; continue :__zibra_machine;
},
212 => {
__zibra_pc = if (!(__zibra_v13143_stack.*.next != null)) 210 else 211; continue :__zibra_machine;
},
213 => {
_ = &__zibra_v14026_i;
__zibra_pc = 212; continue :__zibra_machine;
},
214 => {
__zibra_v14026_i = undefined;
__zibra_pc = 213; continue :__zibra_machine;
},
215 => {
__zibra_pc = if (@as(?*anyopaque, @ptrCast(@alignCast(__zibra_v13118_state))) == @as(?*anyopaque, null)) 168 else 174; continue :__zibra_machine;
},
216 => {
__zibra_pc = if ((__zibra_v13151_trans_i.*.assertions != 0) and (((((((((__zibra_v13151_trans_i.*.assertions & @as(c_int, 1)) != 0) and ((__zibra_v13017_pos > @as(regoff_t, 0)) or (__zibra_v13031_reg_notbol != 0))) and ((@as(c_int, __zibra_v12993_prev_c) != @as(c_int, '\u{a}')) or !(__zibra_v13053_reg_newline != 0))) or ((((__zibra_v13151_trans_i.*.assertions & @as(c_int, 2)) != 0) and ((@as(c_int, __zibra_v13000_next_c) != @as(c_int, '\u{0}')) or (__zibra_v13042_reg_noteol != 0))) and ((@as(c_int, __zibra_v13000_next_c) != @as(c_int, '\u{a}')) or !(__zibra_v13053_reg_newline != 0)))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 16)) != 0) and (((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or !((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 32)) != 0) and (!((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) or ((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 64)) != 0) and (((__zibra_v13017_pos != @as(regoff_t, 0)) and (@as(c_int, __zibra_v13000_next_c) != @as(c_int, '\u{0}'))) and (@intFromBool((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) == @intFromBool((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)))))) or (((__zibra_v13151_trans_i.*.assertions & @as(c_int, 128)) != 0) and (((__zibra_v13017_pos == @as(regoff_t, 0)) or (@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{0}'))) or (@intFromBool((@as(c_int, __zibra_v12993_prev_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v12993_prev_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0)) != @intFromBool((@as(c_int, __zibra_v13000_next_c) == @as(c_int, '\u{5f}')) or (iswctype(__zibra_v13000_next_c, @bitCast(@as(c_short, @truncate(((@as(c_int, 256) | @as(c_int, 1)) | @as(c_int, 2)) | @as(c_int, 4))))) != 0))))))) 166 else 215; continue :__zibra_machine;
},
217 => {
__zibra_v13151_trans_i = __zibra_v12962_tnfa_1.*.initial;
__zibra_pc = 165; continue :__zibra_machine;
},
218 => {
__zibra_v13102_next_tags = null;
__zibra_pc = 217; continue :__zibra_machine;
},
219 => {
__zibra_v13074_str_byte_start = __zibra_v13008_str_byte;
__zibra_pc = 218; continue :__zibra_machine;
},
220 => {
__zibra_v13066_next_c_start = __zibra_v13000_next_c;
__zibra_pc = 219; continue :__zibra_machine;
},
221 => {
__zibra_v13081_pos_start = __zibra_v13017_pos;
__zibra_pc = 220; continue :__zibra_machine;
},
222 => {
__zibra_pc = if (true) 231 else 221; continue :__zibra_machine;
},
223 => {
__zibra_pc = if (!false) 221 else 222; continue :__zibra_machine;
},
224 => {
__zibra_v13008_str_byte += @as(usize, @bitCast(@as(isize, @intCast(__zibra_v13024_pos_add_next))));
__zibra_pc = 223; continue :__zibra_machine;
},
225 => {
__zibra_pc = 8; continue :__zibra_machine;

},
226 => {
__zibra_v13166_ret = 1;
__zibra_pc = 225; continue :__zibra_machine;
},
227 => {
__zibra_v13024_pos_add_next += 1;
__zibra_pc = 224; continue :__zibra_machine;
},
228 => {
__zibra_pc = if (__zibra_v13024_pos_add_next < @as(regoff_t, 0)) 226 else 227; continue :__zibra_machine;
},
229 => {
__zibra_pc = if ((blk: {
            const tmp = @as(regoff_t, mbtowc(&__zibra_v13000_next_c, __zibra_v13008_str_byte, 5));
            __zibra_v13024_pos_add_next = tmp;
            break :blk tmp;
        }) <= @as(regoff_t, 0)) 228 else 224; continue :__zibra_machine;
},
230 => {
__zibra_v13017_pos += __zibra_v13024_pos_add_next;
__zibra_pc = 229; continue :__zibra_machine;
},
231 => {
__zibra_v12993_prev_c = __zibra_v13000_next_c;
__zibra_pc = 230; continue :__zibra_machine;
},
232 => {
__zibra_v13017_pos = __zibra_v13081_pos_start;
__zibra_pc = 222; continue :__zibra_machine;
},
233 => {
__zibra_v13118_state = null;
__zibra_pc = 232; continue :__zibra_machine;
},
234 => {
__zibra_pc = if (__zibra_v13335_i < __zibra_v12962_tnfa_1.*.num_states) 236 else 233; continue :__zibra_machine;
},
235 => {
__zibra_v13335_i += 1;
__zibra_pc = 234; continue :__zibra_machine;
},
236 => {
__zibra_v13126_states_seen[@bitCast(@as(isize, @intCast(__zibra_v13335_i)))] = 0;
__zibra_pc = 235; continue :__zibra_machine;
},
237 => {
__zibra_v13335_i = 0;
__zibra_pc = 234; continue :__zibra_machine;
},
238 => {
__zibra_pc = if (__zibra_v13335_i < __zibra_v12962_tnfa_1.*.num_tags) 242 else 237; continue :__zibra_machine;
},
239 => {
__zibra_v13335_i += 1;
__zibra_pc = 238; continue :__zibra_machine;
},
240 => {
__zibra_v12974_match_tags[@bitCast(@as(isize, @intCast(__zibra_v13335_i)))] = -@as(c_int, 1);
__zibra_pc = 239; continue :__zibra_machine;
},
241 => {
__zibra_pc = if (__zibra_v12974_match_tags != null) 240 else 239; continue :__zibra_machine;
},
242 => {
__zibra_v13110_tags[@bitCast(@as(isize, @intCast(__zibra_v13335_i)))] = -@as(c_int, 1);
__zibra_pc = 241; continue :__zibra_machine;
},
243 => {
__zibra_v13335_i = 0;
__zibra_pc = 238; continue :__zibra_machine;
},
244 => {
_ = &__zibra_v13335_i;
__zibra_pc = 243; continue :__zibra_machine;
},
245 => {
__zibra_v13335_i = undefined;
__zibra_pc = 244; continue :__zibra_machine;
},
246 => {
__zibra_pc = 8; continue :__zibra_machine;

},
247 => {
__zibra_v13166_ret = 12;
__zibra_pc = 246; continue :__zibra_machine;
},
248 => {
__zibra_pc = if (!(__zibra_v13126_states_seen != null)) 247 else 245; continue :__zibra_machine;
},
249 => {
__zibra_v13126_states_seen = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v13126_states_seen.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v12962_tnfa_1.*.num_states))))));
__zibra_pc = 248; continue :__zibra_machine;
},
250 => {
__zibra_pc = if (__zibra_v12962_tnfa_1.*.num_states != 0) 249 else 245; continue :__zibra_machine;
},
251 => {
__zibra_pc = 8; continue :__zibra_machine;

},
252 => {
__zibra_v13166_ret = 12;
__zibra_pc = 251; continue :__zibra_machine;
},
253 => {
__zibra_pc = if (!(__zibra_v13159_pmatch != null)) 252 else 250; continue :__zibra_machine;
},
254 => {
__zibra_v13159_pmatch = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v13159_pmatch.*)) *% @as(c_ulonglong, __zibra_v12962_tnfa_1.*.num_submatches))));
__zibra_pc = 253; continue :__zibra_machine;
},
255 => {
__zibra_pc = if (__zibra_v12962_tnfa_1.*.num_submatches != 0) 254 else 250; continue :__zibra_machine;
},
256 => {
__zibra_pc = 8; continue :__zibra_machine;

},
257 => {
__zibra_v13166_ret = 12;
__zibra_pc = 256; continue :__zibra_machine;
},
258 => {
__zibra_pc = if (!(__zibra_v13110_tags != null)) 257 else 255; continue :__zibra_machine;
},
259 => {
__zibra_v13110_tags = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(__zibra_v13110_tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, __zibra_v12962_tnfa_1.*.num_tags))))));
__zibra_pc = 258; continue :__zibra_machine;
},
260 => {
__zibra_pc = if (__zibra_v12962_tnfa_1.*.num_tags != 0) 259 else 255; continue :__zibra_machine;
},
261 => {
__zibra_v13143_stack.*.next = null;
__zibra_pc = 260; continue :__zibra_machine;
},
262 => {
__zibra_v13143_stack.*.prev = null;
__zibra_pc = 261; continue :__zibra_machine;
},
263 => {
__zibra_pc = 8; continue :__zibra_machine;

},
264 => {
__zibra_v13166_ret = 12;
__zibra_pc = 263; continue :__zibra_machine;
},
265 => {
__zibra_pc = if (!(__zibra_v13143_stack != null)) 264 else 262; continue :__zibra_machine;
},
266 => {
__zibra_v13143_stack = @ptrCast(@alignCast(__tre_mem_alloc_impl(__zibra_v13133_mem, 0, null, 0, @sizeOf(@TypeOf(__zibra_v13143_stack.*)))));
__zibra_pc = 265; continue :__zibra_machine;
},
267 => {
return 12;
},
268 => {
__zibra_pc = if (!(__zibra_v13133_mem != null)) 267 else 266; continue :__zibra_machine;
},
269 => {
_ = &__zibra_v13166_ret;
__zibra_pc = 268; continue :__zibra_machine;
},
270 => {
__zibra_v13166_ret = undefined;
__zibra_pc = 269; continue :__zibra_machine;
},
271 => {
_ = &__zibra_v13159_pmatch;
__zibra_pc = 270; continue :__zibra_machine;
},
272 => {
__zibra_v13159_pmatch = null;
__zibra_pc = 271; continue :__zibra_machine;
},
273 => {
_ = &__zibra_v13151_trans_i;
__zibra_pc = 272; continue :__zibra_machine;
},
274 => {
__zibra_v13151_trans_i = undefined;
__zibra_pc = 273; continue :__zibra_machine;
},
275 => {
_ = &__zibra_v13143_stack;
__zibra_pc = 274; continue :__zibra_machine;
},
276 => {
__zibra_v13143_stack = undefined;
__zibra_pc = 275; continue :__zibra_machine;
},
277 => {
_ = &__zibra_v13133_mem;
__zibra_pc = 276; continue :__zibra_machine;
},
278 => {
__zibra_v13133_mem = __tre_mem_new_impl(0, null);
__zibra_pc = 277; continue :__zibra_machine;
},
279 => {
_ = &__zibra_v13126_states_seen;
__zibra_pc = 278; continue :__zibra_machine;
},
280 => {
__zibra_v13126_states_seen = null;
__zibra_pc = 279; continue :__zibra_machine;
},
281 => {
_ = &__zibra_v13118_state;
__zibra_pc = 280; continue :__zibra_machine;
},
282 => {
__zibra_v13118_state = undefined;
__zibra_pc = 281; continue :__zibra_machine;
},
283 => {
_ = &__zibra_v13110_tags;
__zibra_pc = 282; continue :__zibra_machine;
},
284 => {
__zibra_v13110_tags = null;
__zibra_pc = 283; continue :__zibra_machine;
},
285 => {
_ = &__zibra_v13102_next_tags;
__zibra_pc = 284; continue :__zibra_machine;
},
286 => {
__zibra_v13102_next_tags = undefined;
__zibra_pc = 285; continue :__zibra_machine;
},
287 => {
_ = &__zibra_v13091_match_eo;
__zibra_pc = 286; continue :__zibra_machine;
},
288 => {
__zibra_v13091_match_eo = -@as(c_int, 1);
__zibra_pc = 287; continue :__zibra_machine;
},
289 => {
_ = &__zibra_v13081_pos_start;
__zibra_pc = 288; continue :__zibra_machine;
},
290 => {
__zibra_v13081_pos_start = -@as(c_int, 1);
__zibra_pc = 289; continue :__zibra_machine;
},
291 => {
_ = &__zibra_v13074_str_byte_start;
__zibra_pc = 290; continue :__zibra_machine;
},
292 => {
__zibra_v13074_str_byte_start = undefined;
__zibra_pc = 291; continue :__zibra_machine;
},
293 => {
_ = &__zibra_v13066_next_c_start;
__zibra_pc = 292; continue :__zibra_machine;
},
294 => {
__zibra_v13066_next_c_start = undefined;
__zibra_pc = 293; continue :__zibra_machine;
},
295 => {
_ = &__zibra_v13053_reg_newline;
__zibra_pc = 294; continue :__zibra_machine;
},
296 => {
__zibra_v13053_reg_newline = __zibra_v12962_tnfa_1.*.cflags & @as(c_int, 4);
__zibra_pc = 295; continue :__zibra_machine;
},
297 => {
_ = &__zibra_v13042_reg_noteol;
__zibra_pc = 296; continue :__zibra_machine;
},
298 => {
__zibra_v13042_reg_noteol = __zibra_v12980_eflags & @as(c_int, 2);
__zibra_pc = 297; continue :__zibra_machine;
},
299 => {
_ = &__zibra_v13031_reg_notbol;
__zibra_pc = 298; continue :__zibra_machine;
},
300 => {
__zibra_v13031_reg_notbol = __zibra_v12980_eflags & @as(c_int, 1);
__zibra_pc = 299; continue :__zibra_machine;
},
301 => {
_ = &__zibra_v13024_pos_add_next;
__zibra_pc = 300; continue :__zibra_machine;
},
302 => {
__zibra_v13024_pos_add_next = 1;
__zibra_pc = 301; continue :__zibra_machine;
},
303 => {
_ = &__zibra_v13017_pos;
__zibra_pc = 302; continue :__zibra_machine;
},
304 => {
__zibra_v13017_pos = 0;
__zibra_pc = 303; continue :__zibra_machine;
},
305 => {
_ = &__zibra_v13008_str_byte;
__zibra_pc = 304; continue :__zibra_machine;
},
306 => {
__zibra_v13008_str_byte = @ptrCast(@alignCast(__zibra_v12968_string));
__zibra_pc = 305; continue :__zibra_machine;
},
307 => {
_ = &__zibra_v13000_next_c;
__zibra_pc = 306; continue :__zibra_machine;
},
308 => {
__zibra_v13000_next_c = 0;
__zibra_pc = 307; continue :__zibra_machine;
},
309 => {
_ = &__zibra_v12993_prev_c;
__zibra_pc = 308; continue :__zibra_machine;
},
310 => {
__zibra_v12993_prev_c = 0;
__zibra_pc = 309; continue :__zibra_machine;
},
311 => {
_ = &__zibra_v12986_match_end_ofs;
__zibra_pc = 310; continue :__zibra_machine;
},
312 => {
__zibra_v12986_match_end_ofs = arg_match_end_ofs;
__zibra_pc = 311; continue :__zibra_machine;
},
313 => {
_ = &__zibra_v12980_eflags;
__zibra_pc = 312; continue :__zibra_machine;
},
314 => {
__zibra_v12980_eflags = arg_eflags;
__zibra_pc = 313; continue :__zibra_machine;
},
315 => {
_ = &__zibra_v12974_match_tags;
__zibra_pc = 314; continue :__zibra_machine;
},
316 => {
__zibra_v12974_match_tags = arg_match_tags;
__zibra_pc = 315; continue :__zibra_machine;
},
317 => {
_ = &__zibra_v12968_string;
__zibra_pc = 316; continue :__zibra_machine;
},
318 => {
__zibra_v12968_string = arg_string;
__zibra_pc = 317; continue :__zibra_machine;
},
319 => {
_ = &__zibra_v12962_tnfa_1;
__zibra_pc = 318; continue :__zibra_machine;
},
320 => {
__zibra_v12962_tnfa_1 = arg_tnfa_1;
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
        tags = @ptrCast(@alignCast(malloc(@sizeOf(@TypeOf(tags.*)) *% @as(c_ulonglong, @bitCast(@as(c_longlong, tnfa_1.*.num_tags))))));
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
pub const re_pattern_buffer = struct_re_pattern_buffer;
pub const tnfa_transition = struct_tnfa_transition;
pub const tre_submatch_data = struct_tre_submatch_data;
pub const tnfa = struct_tnfa;
pub const tre_list = struct_tre_list;
pub const tre_mem_struct = struct_tre_mem_struct;
pub const tre_backtrack_struct = struct_tre_backtrack_struct;

extern fn @"llvm.va_start.p0"(*anyopaque) callconv(.c) void;
extern fn @"llvm.va_end.p0"(*anyopaque) callconv(.c) void;
