extern void __zibra_goto(const char *);
extern void __zibra_label(const char *);
extern void __zibra_debugbreak(void);
extern void __zibra_fastfail(unsigned int);
#pragma pack(push,_CRT_PACKING)
  typedef __builtin_va_list __gnuc_va_list;
  typedef __gnuc_va_list va_list;
#pragma pack(pop)
void __attribute__((__cdecl__)) __debugbreak(void);
extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) void __attribute__((__cdecl__)) __debugbreak(void)
{
  __zibra_debugbreak();
}
void __attribute__((__cdecl__)) __attribute__ ((__noreturn__)) __fastfail(unsigned int _Code);
extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) void __attribute__((__cdecl__)) __attribute__ ((__noreturn__)) __fastfail(unsigned int _Code)
{
  __zibra_fastfail(_Code);
  __builtin_unreachable();
}
const char *__mingw_get_crt_info (void);
#pragma pack(push,_CRT_PACKING)
__extension__ typedef unsigned long long size_t;
__extension__ typedef long long ssize_t;
typedef size_t rsize_t;
__extension__ typedef long long intptr_t;
__extension__ typedef unsigned long long uintptr_t;
__extension__ typedef long long ptrdiff_t;
typedef unsigned short wchar_t;
typedef unsigned short wint_t;
typedef unsigned short wctype_t;
typedef int errno_t;
typedef long __time32_t;
__extension__ typedef long long __time64_t;
typedef __time64_t time_t;
__attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _invalid_parameter_noinfo(void);
__attribute__ ((__dllimport__)) __attribute__ ((__noreturn__)) void __attribute__((__cdecl__)) _invalid_parameter_noinfo_noreturn(void);
__attribute__ ((__dllimport__)) __attribute__ ((__noreturn__)) void __attribute__((__cdecl__)) _invoke_watson(const wchar_t *expression, const wchar_t *function_name, const wchar_t *file_name, unsigned int line_number, long long unsigned int reserved);
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;
typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;
typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;
#pragma pack(pop)
 __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _memccpy(void *_Dst,const void *_Src,int _Val,size_t _MaxCount);
                void *__attribute__((__cdecl__)) memchr(const void *_Buf ,int _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _memicmp(const void *_Buf1,const void *_Buf2,size_t _Size);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _memicmp_l(const void *_Buf1,const void *_Buf2,size_t _Size,_locale_t _Locale);
  int __attribute__((__cdecl__)) memcmp(const void *_Buf1,const void *_Buf2,size_t _Size);
  void * __attribute__((__cdecl__)) memcpy(void * __restrict__ _Dst,const void * __restrict__ _Src,size_t _Size) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) memcpy_s (void *_dest,size_t _numberOfElements,const void *_src,size_t _count);
  void * __attribute__((__cdecl__)) mempcpy (void *_Dst, const void *_Src, size_t _Size);
  void * __attribute__((__cdecl__)) memset(void *_Dst,int _Val,size_t _Size);
  void * __attribute__((__cdecl__)) memccpy(void *_Dst,const void *_Src,int _Val,size_t _Size) ;
  int __attribute__((__cdecl__)) memicmp(const void *_Buf1,const void *_Buf2,size_t _Size) ;
 char * __attribute__((__cdecl__)) _strset(char *_Str,int _Val) ;
  char * __attribute__((__cdecl__)) _strset_l(char *_Str,int _Val,_locale_t _Locale) ;
  char * __attribute__((__cdecl__)) strcpy(char * __restrict__ _Dest,const char * __restrict__ _Source);
  char * __attribute__((__cdecl__)) strcat(char * __restrict__ _Dest,const char * __restrict__ _Source);
  int __attribute__((__cdecl__)) strcmp(const char *_Str1,const char *_Str2);
  size_t __attribute__((__cdecl__)) strlen(const char *_Str);
  size_t __attribute__((__cdecl__)) strnlen(const char *_Str,size_t _MaxCount);
  void *__attribute__((__cdecl__)) memmove(void *_Dst,const void *_Src,size_t _Size) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strdup(const char *_Src);
                char *__attribute__((__cdecl__)) strchr(const char *_Str,int _Val);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _stricmp(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strcmpi(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _stricmp_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) strcoll(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strcoll_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _stricoll(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _stricoll_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strncoll (const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strncoll_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strnicoll (const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strnicoll_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  size_t __attribute__((__cdecl__)) strcspn(const char *_Str,const char *_Control);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strerror(const char *_ErrMsg) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) strerror(int) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strlwr(char *_String) ;
  char *strlwr_l(char *_String,_locale_t _Locale) ;
  char *__attribute__((__cdecl__)) strncat(char * __restrict__ _Dest,const char * __restrict__ _Source,size_t _Count) ;
  int __attribute__((__cdecl__)) strncmp(const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strnicmp(const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _strnicmp_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  char *strncpy(char * __restrict__ _Dest,const char * __restrict__ _Source,size_t _Count) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strnset(char *_Str,int _Val,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strnset_l(char *str,int c,size_t count,_locale_t _Locale) ;
                char *__attribute__((__cdecl__)) strpbrk(const char *_Str,const char *_Control);
                char *__attribute__((__cdecl__)) strrchr(const char *_Str,int _Ch);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strrev(char *_Str);
  size_t __attribute__((__cdecl__)) strspn(const char *_Str,const char *_Control);
                char *__attribute__((__cdecl__)) strstr(const char *_Str,const char *_SubStr);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) strtok(char * __restrict__ _Str,const char * __restrict__ _Delim) ;
  char *strtok_r(char * __restrict__ _Str, const char * __restrict__ _Delim, char ** __restrict__ __last);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strupr(char *_String) ;
  __attribute__ ((__dllimport__)) char *_strupr_l(char *_String,_locale_t _Locale) ;
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) strxfrm(char * __restrict__ _Dst,const char * __restrict__ _Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _strxfrm_l(char * __restrict__ _Dst,const char * __restrict__ _Src,size_t _MaxCount,_locale_t _Locale);
  char *__attribute__((__cdecl__)) strdup(const char *_Src) ;
  int __attribute__((__cdecl__)) strcmpi(const char *_Str1,const char *_Str2) ;
  int __attribute__((__cdecl__)) stricmp(const char *_Str1,const char *_Str2) ;
  char *__attribute__((__cdecl__)) strlwr(char *_Str) ;
  int __attribute__((__cdecl__)) strnicmp(const char *_Str1,const char *_Str,size_t _MaxCount) ;
  int __attribute__((__cdecl__)) strncasecmp (const char *, const char *, size_t);
  int __attribute__((__cdecl__)) strcasecmp (const char *, const char *);
  char *__attribute__((__cdecl__)) strnset(char *_Str,int _Val,size_t _MaxCount) ;
  char *__attribute__((__cdecl__)) strrev(char *_Str) ;
  char *__attribute__((__cdecl__)) strset(char *_Str,int _Val) ;
  char *__attribute__((__cdecl__)) strupr(char *_Str) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcsdup(const wchar_t *_Str);
  wchar_t *__attribute__((__cdecl__)) wcscat(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source) ;
                wchar_t *__attribute__((__cdecl__)) wcschr(const wchar_t *_Str,wchar_t _Ch);
  int __attribute__((__cdecl__)) wcscmp(const wchar_t *_Str1,const wchar_t *_Str2);
  wchar_t *__attribute__((__cdecl__)) wcscpy(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source) ;
  size_t __attribute__((__cdecl__)) wcscspn(const wchar_t *_Str,const wchar_t *_Control);
  size_t __attribute__((__cdecl__)) wcslen(const wchar_t *_Str);
  size_t __attribute__((__cdecl__)) wcsnlen(const wchar_t *_Src,size_t _MaxCount);
  wchar_t *wcsncat(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count) ;
  int __attribute__((__cdecl__)) wcsncmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  wchar_t *wcsncpy(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count) ;
  wchar_t *__attribute__((__cdecl__)) _wcsncpy_l(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count,_locale_t _Locale) ;
                wchar_t *__attribute__((__cdecl__)) wcspbrk(const wchar_t *_Str,const wchar_t *_Control);
                wchar_t *__attribute__((__cdecl__)) wcsrchr(const wchar_t *_Str,wchar_t _Ch);
  size_t __attribute__((__cdecl__)) wcsspn(const wchar_t *_Str,const wchar_t *_Control);
                wchar_t *__attribute__((__cdecl__)) wcsstr(const wchar_t *_Str,const wchar_t *_SubStr);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) wcstok(wchar_t * __restrict__ _Str,const wchar_t * __restrict__ _Delim,wchar_t ** __restrict__ _Ptr) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcstok(wchar_t * __restrict__ _Str,const wchar_t * __restrict__ _Delim) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcserror(int _ErrNum) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) __wcserror(const wchar_t *_Str) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsicmp(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsicmp_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsnicmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsnicmp_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcsnset(wchar_t *_Str,wchar_t _Val,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcsrev(wchar_t *_Str);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcsset(wchar_t *_Str,wchar_t _Val) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcslwr(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) wchar_t *_wcslwr_l(wchar_t *_String,_locale_t _Locale) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcsupr(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) wchar_t *_wcsupr_l(wchar_t *_String,_locale_t _Locale) ;
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) wcsxfrm(wchar_t * __restrict__ _Dst,const wchar_t * __restrict__ _Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _wcsxfrm_l(wchar_t * __restrict__ _Dst,const wchar_t * __restrict__ _Src,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) wcscoll(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcscoll_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsicoll(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsicoll_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsncoll(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsncoll_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsnicoll(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcsnicoll_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);
  wchar_t *__attribute__((__cdecl__)) wcsdup(const wchar_t *_Str) ;
  int __attribute__((__cdecl__)) wcsicmp(const wchar_t *_Str1,const wchar_t *_Str2) ;
  int __attribute__((__cdecl__)) wcsnicmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount) ;
  wchar_t *__attribute__((__cdecl__)) wcsnset(wchar_t *_Str,wchar_t _Val,size_t _MaxCount) ;
  wchar_t *__attribute__((__cdecl__)) wcsrev(wchar_t *_Str) ;
  wchar_t *__attribute__((__cdecl__)) wcsset(wchar_t *_Str,wchar_t _Val) ;
  wchar_t *__attribute__((__cdecl__)) wcslwr(wchar_t *_Str) ;
  wchar_t *__attribute__((__cdecl__)) wcsupr(wchar_t *_Str) ;
  int __attribute__((__cdecl__)) wcsicoll(const wchar_t *_Str1,const wchar_t *_Str2) ;
 __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strset_s(char *_Dst,size_t _DstSize,int _Value);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strerror_s(char *_Buf,size_t _SizeInBytes,const char *_ErrMsg);
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) strerror_s(char *_Buf,size_t _SizeInBytes,int _ErrNum);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strlwr_s(char *_Str,size_t _Size);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strlwr_s_l(char *_Str,size_t _Size,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strnset_s(char *_Str,size_t _Size,int _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strupr_s(char *_Str,size_t _Size);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strupr_s_l(char *_Str,size_t _Size,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) strncat_s(char *_Dst,size_t _DstSizeInChars,const char *_Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strncat_s_l(char *_Dst,size_t _DstSizeInChars,const char *_Src,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) strcpy_s(char *_Dst, rsize_t _SizeInBytes, const char *_Src);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) strncpy_s(char *_Dst, size_t _DstSizeInChars, const char *_Src, size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _strncpy_s_l(char *_Dst, size_t _DstSizeInChars, const char *_Src, size_t _MaxCount, _locale_t _Locale);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) strtok_s(char *_Str,const char *_Delim,char **_Context);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strtok_s_l(char *_Str,const char *_Delim,char **_Context,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) strcat_s(char *_Dst, rsize_t _SizeInBytes, const char * _Src);
  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) size_t __attribute__((__cdecl__)) strnlen_s(const char * _src, size_t _count) {
    return _src ? strnlen(_src, _count) : 0;
  }
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) memmove_s(void *_dest,size_t _numberOfElements,const void *_src,size_t _count);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) wcstok_s(wchar_t *_Str,const wchar_t *_Delim,wchar_t **_Context);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcserror_s(wchar_t *_Buf,size_t _SizeInWords,int _ErrNum);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) __wcserror_s(wchar_t *_Buffer,size_t _SizeInWords,const wchar_t *_ErrMsg);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsnset_s(wchar_t *_Dst,size_t _DstSizeInWords,wchar_t _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsset_s(wchar_t *_Str,size_t _SizeInWords,wchar_t _Val);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcslwr_s(wchar_t *_Str,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcslwr_s_l(wchar_t *_Str,size_t _SizeInWords,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsupr_s(wchar_t *_Str,size_t _Size);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsupr_s_l(wchar_t *_Str,size_t _Size,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) wcscpy_s(wchar_t *_Dst, rsize_t _SizeInWords, const wchar_t *_Src);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) wcscat_s(wchar_t * _Dst, rsize_t _SizeInWords, const wchar_t *_Src);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) wcsncat_s(wchar_t *_Dst,size_t _DstSizeInChars,const wchar_t *_Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsncat_s_l(wchar_t *_Dst,size_t _DstSizeInChars,const wchar_t *_Src,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) wcsncpy_s(wchar_t *_Dst, size_t _DstSizeInChars, const wchar_t *_Src, size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsncpy_s_l(wchar_t *_Dst, size_t _DstSizeInChars, const wchar_t *_Src, size_t _MaxCount, _locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wcstok_s_l(wchar_t *_Str,const wchar_t *_Delim,wchar_t **_Context,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsset_s_l(wchar_t *_Str,size_t _SizeInChars,wchar_t _Val,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcsnset_s_l(wchar_t *_Str,size_t _SizeInChars,wchar_t _Val, size_t _Count,_locale_t _Locale);
  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) size_t __attribute__((__cdecl__)) wcsnlen_s(const wchar_t * _src, size_t _count) {
    return _src ? wcsnlen(_src, _count) : 0;
  }
#pragma pack(push,_CRT_PACKING)
__attribute__ ((__dllimport__)) char* __attribute__((__cdecl__)) _getcwd (char*, int);
  typedef unsigned long _fsize_t;
  struct _finddata32_t {
    unsigned attrib;
    __time32_t time_create;
    __time32_t time_access;
    __time32_t time_write;
    _fsize_t size;
    char name[260];
  };
  struct _finddata32i64_t {
    unsigned attrib;
    __time32_t time_create;
    __time32_t time_access;
    __time32_t time_write;
    __extension__ long long size;
    char name[260];
  };
  struct _finddata64i32_t {
    unsigned attrib;
    __time64_t time_create;
    __time64_t time_access;
    __time64_t time_write;
    _fsize_t size;
    char name[260];
  };
  struct __finddata64_t {
    unsigned attrib;
    __time64_t time_create;
    __time64_t time_access;
    __time64_t time_write;
    __extension__ long long size;
    char name[260];
  };
  struct _wfinddata32_t {
    unsigned attrib;
    __time32_t time_create;
    __time32_t time_access;
    __time32_t time_write;
    _fsize_t size;
    wchar_t name[260];
  };
  struct _wfinddata32i64_t {
    unsigned attrib;
    __time32_t time_create;
    __time32_t time_access;
    __time32_t time_write;
    __extension__ long long size;
    wchar_t name[260];
  };
  struct _wfinddata64i32_t {
    unsigned attrib;
    __time64_t time_create;
    __time64_t time_access;
    __time64_t time_write;
    _fsize_t size;
    wchar_t name[260];
  };
  struct _wfinddata64_t {
    unsigned attrib;
    __time64_t time_create;
    __time64_t time_access;
    __time64_t time_write;
    __extension__ long long size;
    wchar_t name[260];
  };
 typedef long _off_t;
  typedef long off32_t;
  __extension__ typedef long long _off64_t;
  __extension__ typedef long long off64_t;
typedef off32_t off_t;
 __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _access(const char *_Filename,int _AccessMode);
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _access_s(const char *_Filename,int _AccessMode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _chmod(const char *_Filename,int _Mode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _chsize(int _FileHandle,long _Size) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _chsize_s (int _FileHandle,long long _Size);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _close(int _FileHandle);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _commit(int _FileHandle);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _creat(const char *_Filename,int _PermissionMode) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _dup(int _FileHandle);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _dup2(int _FileHandleSrc,int _FileHandleDst);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _eof(int _FileHandle);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _filelength(int _FileHandle);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _findfirst32(const char *_Filename,struct _finddata32_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _findnext32(intptr_t _FindHandle,struct _finddata32_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _findclose(intptr_t _FindHandle);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isatty(int _FileHandle);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _locking(int _FileHandle,int _LockMode,long _NumOfBytes);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _lseek(int _FileHandle,long _Offset,int _Origin);
  _off64_t lseek64(int fd,_off64_t offset, int whence);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _mktemp(char *_TemplateName) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _mktemp_s (char *_TemplateName,size_t _Size);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _pipe(int *_PtHandles,unsigned int _PipeSize,int _TextMode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _read(int _FileHandle,void *_DstBuf,unsigned int _MaxCharCount);
  int __attribute__((__cdecl__)) remove(const char *_Filename);
  int __attribute__((__cdecl__)) rename(const char *_OldFilename,const char *_NewFilename);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _unlink(const char *_Filename);
  int __attribute__((__cdecl__)) unlink(const char *_Filename) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _setmode(int _FileHandle,int _Mode);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _tell(int _FileHandle);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _umask(int _Mode) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _umask_s (int _NewMode,int *_OldMode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _write(int _FileHandle,const void *_Buf,unsigned int _MaxCharCount);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _filelengthi64(int _FileHandle);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _findfirst32i64(const char *_Filename,struct _finddata32i64_t *_FindData);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _findfirst64(const char *_Filename,struct __finddata64_t *_FindData);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _findfirst64i32(const char *_Filename,struct _finddata64i32_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _findnext32i64(intptr_t _FindHandle,struct _finddata32i64_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _findnext64(intptr_t _FindHandle,struct __finddata64_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _findnext64i32(intptr_t _FindHandle,struct _finddata64i32_t *_FindData);
  __extension__ long long __attribute__((__cdecl__)) _lseeki64(int _FileHandle,long long _Offset,int _Origin);
  __extension__ long long __attribute__((__cdecl__)) _telli64(int _FileHandle);
  int __attribute__((__cdecl__)) chdir (const char *) ;
  char *__attribute__((__cdecl__)) getcwd (char *, int) ;
  int __attribute__((__cdecl__)) mkdir (const char *) ;
  char *__attribute__((__cdecl__)) mktemp(char *) ;
  int __attribute__((__cdecl__)) rmdir (const char*) ;
  int __attribute__((__cdecl__)) chmod (const char *, int) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _sopen_s(int *_FileHandle,const char *_Filename,int _OpenFlag,int _ShareFlag,int _PermissionMode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _open(const char *_Filename,int _OpenFlag,...) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _sopen(const char *_Filename,int _OpenFlag,int _ShareFlag,...) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _waccess(const wchar_t *_Filename,int _AccessMode);
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _waccess_s (const wchar_t *_Filename,int _AccessMode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wchmod(const wchar_t *_Filename,int _Mode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wcreat(const wchar_t *_Filename,int _PermissionMode) ;
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wfindfirst32(const wchar_t *_Filename,struct _wfinddata32_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wfindnext32(intptr_t _FindHandle,struct _wfinddata32_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wunlink(const wchar_t *_Filename);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wrename(const wchar_t *_OldFilename,const wchar_t *_NewFilename);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wmktemp(wchar_t *_TemplateName) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _wmktemp_s (wchar_t *_TemplateName, size_t _SizeInWords);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wfindfirst32i64(const wchar_t *_Filename,struct _wfinddata32i64_t *_FindData);
  intptr_t __attribute__((__cdecl__)) _wfindfirst64i32(const wchar_t *_Filename,struct _wfinddata64i32_t *_FindData);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wfindfirst64(const wchar_t *_Filename,struct _wfinddata64_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wfindnext32i64(intptr_t _FindHandle,struct _wfinddata32i64_t *_FindData);
  int __attribute__((__cdecl__)) _wfindnext64i32(intptr_t _FindHandle,struct _wfinddata64i32_t *_FindData);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wfindnext64(intptr_t _FindHandle,struct _wfinddata64_t *_FindData);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wsopen_s(int *_FileHandle,const wchar_t *_Filename,int _OpenFlag,int _ShareFlag,int _PermissionFlag);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wopen(const wchar_t *_Filename,int _OpenFlag,...) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wsopen(const wchar_t *_Filename,int _OpenFlag,int _ShareFlag,...) ;
  int __attribute__((__cdecl__)) __lock_fhandle(int _Filehandle);
  void __attribute__((__cdecl__)) _unlock_fhandle(int _Filehandle);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _get_osfhandle(int _FileHandle);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _open_osfhandle(intptr_t _OSFileHandle,int _Flags);
  int __attribute__((__cdecl__)) access(const char *_Filename,int _AccessMode) ;
  int __attribute__((__cdecl__)) chmod(const char *_Filename,int _AccessMode) ;
  int __attribute__((__cdecl__)) chsize(int _FileHandle,long _Size) ;
  int __attribute__((__cdecl__)) close(int _FileHandle) ;
  int __attribute__((__cdecl__)) creat(const char *_Filename,int _PermissionMode) ;
  int __attribute__((__cdecl__)) creat64(const char *_Filename,int _PermissionMode);
  int __attribute__((__cdecl__)) dup(int _FileHandle) ;
  int __attribute__((__cdecl__)) dup2(int _FileHandleSrc,int _FileHandleDst) ;
  int __attribute__((__cdecl__)) eof(int _FileHandle) ;
  long __attribute__((__cdecl__)) filelength(int _FileHandle) ;
  int __attribute__((__cdecl__)) isatty(int _FileHandle) ;
  int __attribute__((__cdecl__)) locking(int _FileHandle,int _LockMode,long _NumOfBytes) ;
  off_t __attribute__((__cdecl__)) lseek(int _FileHandle,off_t _Offset,int _Origin)
                                    ;
  char *__attribute__((__cdecl__)) mktemp(char *_TemplateName) ;
  int __attribute__((__cdecl__)) open(const char *_Filename,int _OpenFlag,...) ;
  int __attribute__((__cdecl__)) open64(const char *_Filename,int _OpenFlag,...);
  int __attribute__((__cdecl__)) read(int _FileHandle,void *_DstBuf,unsigned int _MaxCharCount) ;
  int __attribute__((__cdecl__)) setmode(int _FileHandle,int _Mode) ;
  int __attribute__((__cdecl__)) sopen(const char *_Filename,int _OpenFlag,int _ShareFlag,...) ;
  long __attribute__((__cdecl__)) tell(int _FileHandle) ;
  int __attribute__((__cdecl__)) umask(int _Mode) ;
  int __attribute__((__cdecl__)) write(int _Filehandle,const void *_Buf,unsigned int _MaxCharCount) ;
#pragma pack(pop)
unsigned long long* __attribute__((__cdecl__)) __local_stdio_printf_options(void);
unsigned long long* __attribute__((__cdecl__)) __local_stdio_scanf_options(void);

#pragma pack(push,_CRT_PACKING)
  struct _iobuf {
    void *_Placeholder;
  };
  typedef struct _iobuf FILE;
__attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) __acrt_iob_func(unsigned index);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) __iob_func(void);
  __extension__ typedef long long fpos_t;
extern
  __attribute__((__format__(__scanf__, 2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__(__scanf__, 2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);
extern
  __attribute__((__format__(__scanf__, 1,2))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__(__scanf__, 1,0))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_vscanf(const char * __restrict__ Format, va_list argp);
extern
  __attribute__((__format__(__scanf__, 2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__(__scanf__, 2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);
extern
  __attribute__((__format__(__printf__,3,0))) __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __mingw_vsnprintf(char * __restrict__ _DstBuf,size_t _MaxCount,const char * __restrict__ _Format,
                               va_list _ArgList);
extern
  __attribute__((__format__(__printf__,3,4))) __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __mingw_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
extern
  __attribute__((__format__(__printf__,1,2))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__,1,0))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__,2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__,2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__,2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__,2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__,2,3))) __attribute__((nonnull (1,2)))
  int __attribute__((__cdecl__)) __mingw_asprintf(char ** __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__,2,0))) __attribute__((nonnull (1,2)))
  int __attribute__((__cdecl__)) __mingw_vasprintf(char ** __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__scanf__, 2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...)
  __asm__("sscanf");
extern
  __attribute__((__format__(__scanf__, 2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_vsscanf(const char * __restrict__ _Str,const char * __restrict__ _Format,va_list argp)
  __asm__("vsscanf");
extern
  __attribute__((__format__(__scanf__, 1,2))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_scanf(const char * __restrict__ _Format,...)
  __asm__("scanf");
extern
  __attribute__((__format__(__scanf__, 1,0))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_vscanf(const char * __restrict__ _Format,va_list argp)
  __asm__("vscanf");
extern
  __attribute__((__format__(__scanf__, 2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...)
  __asm__("fscanf");
extern
  __attribute__((__format__(__scanf__, 2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_vfscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,va_list argp)
  __asm__("vfscanf");
extern
  __attribute__((__format__(__printf__, 1,2))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_printf(const char * __restrict__ , ... )
  __asm__("printf") __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__, 1,0))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_vprintf (const char * __restrict__ , va_list)
  __asm__("vprintf") __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__, 2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_fprintf (FILE * __restrict__ , const char * __restrict__ , ...)
  __asm__("fprintf") __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__, 2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list)
  __asm__("vfprintf") __attribute__ ((__nothrow__))
;
extern
  __attribute__((__format__(__printf__, 2,3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_sprintf (char * __restrict__ , const char * __restrict__ , ...)
  __asm__("sprintf") __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__, 2,0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_vsprintf (char * __restrict__ , const char * __restrict__ , va_list)
  __asm__("vsprintf") __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__, 3,4))) __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __ms_snprintf (char * __restrict__ , size_t , const char * __restrict__ , ...)
  __asm__("snprintf") __attribute__ ((__nothrow__));
extern
  __attribute__((__format__(__printf__, 3,0))) __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __ms_vsnprintf (char * __restrict__ , size_t , const char * __restrict__ , va_list)
  __asm__("vsnprintf") __attribute__ ((__nothrow__));
  int __attribute__((__cdecl__)) __stdio_common_vsprintf(unsigned long long options, char *str, size_t len, const char *format, _locale_t locale, va_list valist);
  int __attribute__((__cdecl__)) __stdio_common_vfprintf(unsigned long long options, FILE *file, const char *format, _locale_t locale, va_list valist);
  int __attribute__((__cdecl__)) __stdio_common_vsscanf(unsigned long long options, const char *input, size_t length, const char *format, _locale_t locale, va_list valist);
  int __attribute__((__cdecl__)) __stdio_common_vfscanf(unsigned long long options, FILE *file, const char *format, _locale_t locale, va_list valist);
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"
  __attribute__((__format__ (__printf__, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) fprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
  __attribute__((__format__ (__printf__, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) printf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (__printf__, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) sprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (__printf__, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) vfprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (__printf__, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) vprintf(const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (__printf__, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) vsprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,va_list _Args) ;
  __attribute__((__format__ (__scanf__, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
  __attribute__((__format__ (__scanf__, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) scanf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (__scanf__, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
  __attribute__((__format__ (__scanf__, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vfscanf (FILE *__stream, const char *__format, __builtin_va_list __local_argv);
  __attribute__((__format__ (__scanf__, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vsscanf (const char * __restrict__ __source, const char * __restrict__ __format, __builtin_va_list __local_argv);
  __attribute__((__format__ (__scanf__, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int vscanf(const char *__format, __builtin_va_list __local_argv);
#pragma GCC diagnostic pop
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _filbuf(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _flsbuf(int _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _fsopen(const char *_Filename,const char *_Mode,int _ShFlag);
  void __attribute__((__cdecl__)) clearerr(FILE *_File);
  int __attribute__((__cdecl__)) fclose(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fcloseall(void);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _fdopen(int _FileHandle,const char *_Mode);
  int __attribute__((__cdecl__)) feof(FILE *_File);
  int __attribute__((__cdecl__)) ferror(FILE *_File);
  int __attribute__((__cdecl__)) fflush(FILE *_File);
  int __attribute__((__cdecl__)) fgetc(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fgetchar(void);
  int __attribute__((__cdecl__)) fgetpos(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  int __attribute__((__cdecl__)) fgetpos64(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  char *__attribute__((__cdecl__)) fgets(char * __restrict__ _Buf,int _MaxCount,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fileno(FILE *_File);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _tempnam(const char *_DirName,const char *_FilePrefix);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _flushall(void);
  FILE *__attribute__((__cdecl__)) fopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode) ;
  FILE *__attribute__((__cdecl__)) fopen64(const char * __restrict__ filename,const char * __restrict__ mode);
  int __attribute__((__cdecl__)) fputc(int _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fputchar(int _Ch);
  int __attribute__((__cdecl__)) fputs(const char * __restrict__ _Str,FILE * __restrict__ _File);
  size_t __attribute__((__cdecl__)) fread(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  FILE *__attribute__((__cdecl__)) freopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode,FILE * __restrict__ _File) ;
  FILE *__attribute__((__cdecl__)) freopen64(const char * __restrict__ _Filename,const char * __restrict__ _Mode,FILE * __restrict__ _File);
  int __attribute__((__cdecl__)) fsetpos(FILE *_File,const fpos_t *_Pos);
  int __attribute__((__cdecl__)) fsetpos64(FILE *_File,const fpos_t *_Pos);
  int __attribute__((__cdecl__)) fseek(FILE *_File,long _Offset,int _Origin);
  long __attribute__((__cdecl__)) ftell(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fseeki64(FILE *_File,long long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _ftelli64(FILE *_File);
  int __attribute__((__cdecl__)) fseeko(FILE *_File, _off_t _Offset, int _Origin);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) fseeko64(FILE *_File, _off64_t _Offset, int _Origin);
  _off_t __attribute__((__cdecl__)) ftello(FILE *_File);
  __attribute__ ((__dllimport__)) _off64_t __attribute__((__cdecl__)) ftello64(FILE *_File);
  size_t __attribute__((__cdecl__)) fwrite(const void * __restrict__ _Str,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  int __attribute__((__cdecl__)) getc(FILE *_File);
  int __attribute__((__cdecl__)) getchar(void);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _getmaxstdio(void);
  char *__attribute__((__cdecl__)) gets(char *_Buffer)
    __attribute__((__warning__("Using gets() is always unsafe - use fgets() instead")))
;
  int __attribute__((__cdecl__)) _getw(FILE *_File);
  void __attribute__((__cdecl__)) perror(const char *_ErrMsg);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _pclose(FILE *_File);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _popen(const char *_Command,const char *_Mode);
  int __attribute__((__cdecl__)) putc(int _Ch,FILE *_File);
  int __attribute__((__cdecl__)) putchar(int _Ch);
  int __attribute__((__cdecl__)) puts(const char *_Str);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _putw(int _Word,FILE *_File);
  void __attribute__((__cdecl__)) rewind(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _rmtmp(void);
  void __attribute__((__cdecl__)) setbuf(FILE * __restrict__ _File,char * __restrict__ _Buffer) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _setmaxstdio(int _Max);
  __attribute__ ((__dllimport__)) unsigned int __attribute__((__cdecl__)) _set_output_format(unsigned int _Format);
  __attribute__ ((__dllimport__)) unsigned int __attribute__((__cdecl__)) _get_output_format(void);
  int __attribute__((__cdecl__)) setvbuf(FILE * __restrict__ _File,char * __restrict__ _Buf,int _Mode,size_t _Size);
  __attribute__ ((__pure__))
  __attribute__((__format__ (__printf__, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) _scprintf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (__scanf__, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) _snscanf(const char * __restrict__ _Src,size_t _MaxCount,const char * __restrict__ _Format,...) ;
  __attribute__ ((__pure__))
  __attribute__((__format__(__printf__, 1,0))) __attribute__ ((__nonnull__ (1)))
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _vscprintf(const char * __restrict__ _Format,va_list _ArgList);
  FILE *__attribute__((__cdecl__)) tmpfile(void) ;
  FILE *__attribute__((__cdecl__)) tmpfile64(void);
  char *__attribute__((__cdecl__)) tmpnam(char *_Buffer);
  int __attribute__((__cdecl__)) ungetc(int _Ch,FILE *_File);
  __attribute__((__format__ (__printf__, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) _vsnprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,va_list _Args) ;
  __attribute__((__format__ (__printf__, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) _snprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,...) ;
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"
  __attribute__((__format__ (__printf__, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int vsnprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, va_list __local_argv);
  __attribute__((__format__ (__printf__, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int snprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, ...);
#pragma GCC diagnostic pop
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _set_printf_count_output(int _Value);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _get_printf_count_output(void);
                                                     __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_vswscanf (const wchar_t * __restrict__ _Str,const wchar_t * __restrict__ Format,va_list argp);
                                                     __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_wscanf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_vwscanf(const wchar_t * __restrict__ Format, va_list argp);
                                                     __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_vfwscanf (FILE * __restrict__ fp, const wchar_t * __restrict__ Format,va_list argp);
                                                      __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                      __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_wprintf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __mingw_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __mingw_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                      __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __mingw_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
                                                      __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __mingw_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
                                                      __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __mingw_swprintf(wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , ...);
                                                      __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __mingw_vswprintf(wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ ,va_list);
                                                    __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...)
  __asm__("swscanf");
                                                    __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_vswscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,va_list)
  __asm__("vswscanf");
                                                    __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_wscanf(const wchar_t * __restrict__ _Format,...)
  __asm__("wscanf");
                                                    __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_vwscanf(const wchar_t * __restrict__ _Format, va_list)
  __asm__("vwscanf");
                                                    __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...)
  __asm__("fwscanf");
                                                    __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_vfwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list)
  __asm__("vfwscanf");
                                                     __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_wprintf(const wchar_t * __restrict__ _Format,...)
  __asm__("wprintf");
                                                    __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) __ms_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList)
  __asm__("vfwprintf");
                                                    __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) __ms_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList)
  __asm__("vwprintf");
                                                     __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __ms_swprintf(wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , ...)
  __asm__("swprintf");
                                                     __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __ms_vswprintf(wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ ,va_list)
  __asm__("vswprintf");
                                                     __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __ms_snwprintf(wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , ...)
  __asm__("snwprintf");
                                                     __attribute__ ((__nonnull__ (3)))
  int __attribute__((__cdecl__)) __ms_vsnwprintf(wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list)
  __asm__("vsnwprintf");
  int __attribute__((__cdecl__)) __stdio_common_vswprintf(unsigned long long options, wchar_t *str, size_t len, const wchar_t *format, _locale_t locale, va_list valist);
  int __attribute__((__cdecl__)) __stdio_common_vfwprintf(unsigned long long options, FILE *file, const wchar_t *format, _locale_t locale, va_list valist);
  int __attribute__((__cdecl__)) __stdio_common_vswscanf(unsigned long long options, const wchar_t *input, size_t length, const wchar_t *format, _locale_t locale, va_list valist);
  int __attribute__((__cdecl__)) __stdio_common_vfwscanf(unsigned long long options, FILE *file, const wchar_t *format, _locale_t locale, va_list valist);
  int __attribute__((__cdecl__)) fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
  int __attribute__((__cdecl__)) swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
  int __attribute__((__cdecl__)) wscanf(const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) vfwscanf(FILE *__stream, const wchar_t *__format, va_list __local_argv);
  __attribute__ ((__nonnull__ (2)))
  int __attribute__((__cdecl__)) vswscanf(const wchar_t * __restrict__ __source, const wchar_t * __restrict__ __format, va_list __local_argv);
  __attribute__ ((__nonnull__ (1)))
  int __attribute__((__cdecl__)) vwscanf(const wchar_t *__format, va_list __local_argv);
  int __attribute__((__cdecl__)) fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
  int __attribute__((__cdecl__)) wprintf(const wchar_t * __restrict__ _Format,...);
  int __attribute__((__cdecl__)) vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
  int __attribute__((__cdecl__)) vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
  int __attribute__((__cdecl__)) swprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,...);
  int __attribute__((__cdecl__)) vswprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,va_list _Args);
  int __attribute__((__cdecl__)) snwprintf(wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
  int __attribute__((__cdecl__)) vsnwprintf(wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, va_list arg);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _wfsopen(const wchar_t *_Filename,const wchar_t *_Mode,int _ShFlag);
  wint_t __attribute__((__cdecl__)) fgetwc(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) _fgetwchar(void);
  wint_t __attribute__((__cdecl__)) fputwc(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) _fputwchar(wchar_t _Ch);
  wint_t __attribute__((__cdecl__)) getwc(FILE *_File);
  wint_t __attribute__((__cdecl__)) getwchar(void);
  wint_t __attribute__((__cdecl__)) putwc(wchar_t _Ch,FILE *_File);
  wint_t __attribute__((__cdecl__)) putwchar(wchar_t _Ch);
  wint_t __attribute__((__cdecl__)) ungetwc(wint_t _Ch,FILE *_File);
  wchar_t *__attribute__((__cdecl__)) fgetws(wchar_t * __restrict__ _Dst,int _SizeInWords,FILE * __restrict__ _File);
  int __attribute__((__cdecl__)) fputws(const wchar_t * __restrict__ _Str,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _getws(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _putws(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _scwprintf(const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _snwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,...) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _vsnwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,va_list _Args) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _vscwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _swprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _vswprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,va_list _Args);
 __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wtempnam(const wchar_t *_Directory,const wchar_t *_FilePrefix);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _snwscanf(const wchar_t * __restrict__ _Src,size_t _MaxCount,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _wfdopen(int _FileHandle ,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _wfopen(const wchar_t * __restrict__ _Filename,const wchar_t *__restrict__ _Mode) ;
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _wfreopen(const wchar_t * __restrict__ _Filename,const wchar_t * __restrict__ _Mode,FILE * __restrict__ _OldFile) ;
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _wperror(const wchar_t *_ErrMsg);
  __attribute__ ((__dllimport__)) FILE *__attribute__((__cdecl__)) _wpopen(const wchar_t *_Command,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wremove(const wchar_t *_Filename);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wtmpnam(wchar_t *_Buffer);
  __attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) _fgetwc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) _fputwc_nolock(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) _ungetwc_nolock(wint_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fgetc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fputc_nolock(int _Char, FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _getc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _putc_nolock(int _Char, FILE *_File);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _lock_file(FILE *_File);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _unlock_file(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fclose_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fflush_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _fread_nolock(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fseek_nolock(FILE *_File,long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _ftell_nolock(FILE *_File);
  __extension__ __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fseeki64_nolock(FILE *_File,long long _Offset,int _Origin);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _ftelli64_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _fwrite_nolock(const void * __restrict__ _DstBuf,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _ungetc_nolock(int _Ch,FILE *_File);
  char *__attribute__((__cdecl__)) tempnam(const char *_Directory,const char *_FilePrefix) ;
  int __attribute__((__cdecl__)) fcloseall(void) ;
  FILE *__attribute__((__cdecl__)) fdopen(int _FileHandle,const char *_Format) ;
  int __attribute__((__cdecl__)) fgetchar(void) ;
  int __attribute__((__cdecl__)) fileno(FILE *_File) ;
  int __attribute__((__cdecl__)) flushall(void) ;
  int __attribute__((__cdecl__)) fputchar(int _Ch) ;
  int __attribute__((__cdecl__)) getw(FILE *_File) ;
  int __attribute__((__cdecl__)) putw(int _Ch,FILE *_File) ;
  int __attribute__((__cdecl__)) rmtmp(void) ;
int __attribute__((__cdecl__)) __mingw_str_wide_utf8 (const wchar_t * const wptr, char **mbptr, size_t * buflen);
int __attribute__((__cdecl__)) __mingw_str_utf8_wide (const char *const mbptr, wchar_t ** wptr, size_t * buflen);
void __attribute__((__cdecl__)) __mingw_str_free(void *ptr);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnl(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnle(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnlp(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnlpe(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnv(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnve(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnvp(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wspawnvpe(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnv(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnve(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnvp(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnvpe(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);
#pragma pack(pop)
 __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) clearerr_s(FILE *_File);
  size_t __attribute__((__cdecl__)) fread_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
  int __attribute__((__cdecl__)) __stdio_common_vsprintf_s(unsigned long long _Options, char *_Str, size_t _Len, const char *_Format, _locale_t _Locale, va_list _ArgList);
  int __attribute__((__cdecl__)) __stdio_common_vsprintf_p(unsigned long long _Options, char *_Str, size_t _Len, const char *_Format, _locale_t _Locale, va_list _ArgList);
  int __attribute__((__cdecl__)) __stdio_common_vsnprintf_s(unsigned long long _Options, char *_Str, size_t _Len, size_t _MaxCount, const char *_Format, _locale_t _Locale, va_list _ArgList);
  int __attribute__((__cdecl__)) __stdio_common_vfprintf_s(unsigned long long _Options, FILE *_File, const char *_Format, _locale_t _Locale, va_list _ArgList);
  int __attribute__((__cdecl__)) __stdio_common_vfprintf_p(unsigned long long _Options, FILE *_File, const char *_Format, _locale_t _Locale, va_list _ArgList);
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfscanf_s_l(FILE *_File, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vfscanf(0x0001ULL, _File, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vfscanf_s(FILE *_File, const char *_Format, va_list _ArgList)
  {
    return _vfscanf_s_l(_File, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vscanf_s_l(const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vfscanf_s_l((__acrt_iob_func(0)), _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vscanf_s(const char *_Format, va_list _ArgList)
  {
    return _vfscanf_s_l((__acrt_iob_func(0)), _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fscanf_s_l(FILE *_File, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fscanf_s_l(FILE *_File, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfscanf_s_l(_File, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) fscanf_s(FILE *_File, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_fscanf_s(FILE *_File, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfscanf_s_l(_File, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _scanf_s_l(const char *_Format, _locale_t _Locale ,...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__scanf_s_l(const char *_Format, _locale_t _Locale ,__builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfscanf_s_l((__acrt_iob_func(0)), _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) scanf_s(const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_scanf_s(const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfscanf_s_l((__acrt_iob_func(0)), _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfscanf_l(FILE *_File, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vfscanf(0, _File, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vscanf_l(const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vfscanf_l((__acrt_iob_func(0)), _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fscanf_l(FILE *_File, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fscanf_l(FILE *_File, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfscanf_l(_File, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _scanf_l(const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__scanf_l(const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfscanf_l((__acrt_iob_func(0)), _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsscanf_s_l(const char *_Src, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsscanf(0x0001ULL, _Src, (size_t)-1, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vsscanf_s(const char *_Src, const char *_Format, va_list _ArgList)
  {
    return _vsscanf_s_l(_Src, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _sscanf_s_l(const char *_Src, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__sscanf_s_l(const char *_Src, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsscanf_s_l(_Src, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) sscanf_s(const char *_Src, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_sscanf_s(const char *_Src, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsscanf_s_l(_Src, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsscanf_l(const char *_Src, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsscanf(0, _Src, (size_t)-1, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _sscanf_l(const char *_Src, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__sscanf_l(const char *_Src, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsscanf_l(_Src, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snscanf_s_l(const char *_Src, size_t _MaxCount, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snscanf_s_l(const char *_Src, size_t _MaxCount, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = __stdio_common_vsscanf(0x0001ULL, _Src, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snscanf_s(const char *_Src, size_t _MaxCount, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snscanf_s(const char *_Src, size_t _MaxCount, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = __stdio_common_vsscanf(0x0001ULL, _Src, _MaxCount, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snscanf_l(const char *_Src, size_t _MaxCount, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snscanf_l(const char *_Src, size_t _MaxCount, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = __stdio_common_vsscanf(0, _Src, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfprintf_s_l(FILE *_File, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vfprintf_s((*__local_stdio_printf_options()), _File, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vfprintf_s(FILE *_File, const char *_Format, va_list _ArgList)
  {
    return _vfprintf_s_l(_File, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vprintf_s_l(const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vfprintf_s_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vprintf_s(const char *_Format, va_list _ArgList)
  {
    return _vfprintf_s_l((__acrt_iob_func(1)), _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fprintf_s_l(FILE *_File, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fprintf_s_l(FILE *_File, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_s_l(_File, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _printf_s_l(const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__printf_s_l(const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_s_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) fprintf_s(FILE *_File, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_fprintf_s(FILE *_File, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_s_l(_File, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) printf_s(const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_printf_s(const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_s_l((__acrt_iob_func(1)), _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnprintf_c_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsprintf((*__local_stdio_printf_options()), _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnprintf_c(char *_DstBuf, size_t _MaxCount, const char *_Format, va_list _ArgList)
  {
    return _vsnprintf_c_l(_DstBuf, _MaxCount, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snprintf_c_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snprintf_c_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnprintf_c_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snprintf_c(char *_DstBuf, size_t _MaxCount, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snprintf_c(char *_DstBuf, size_t _MaxCount, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnprintf_c_l(_DstBuf, _MaxCount, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnprintf_s_l(char *_DstBuf, size_t _DstSize, size_t _MaxCount, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsnprintf_s((*__local_stdio_printf_options()), _DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vsnprintf_s(char *_DstBuf, size_t _DstSize, size_t _MaxCount, const char *_Format, va_list _ArgList)
  {
    return _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnprintf_s(char *_DstBuf, size_t _DstSize, size_t _MaxCount, const char *_Format, va_list _ArgList)
  {
    return _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snprintf_s_l(char *_DstBuf, size_t _DstSize, size_t _MaxCount, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snprintf_s_l(char *_DstBuf, size_t _DstSize, size_t _MaxCount, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snprintf_s(char *_DstBuf, size_t _DstSize, size_t _MaxCount, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snprintf_s(char *_DstBuf, size_t _DstSize, size_t _MaxCount, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsprintf_s_l(char *_DstBuf, size_t _DstSize, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsprintf_s((*__local_stdio_printf_options()), _DstBuf, _DstSize, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vsprintf_s(char *_DstBuf, size_t _Size, const char *_Format, va_list _ArgList)
  {
    return _vsprintf_s_l(_DstBuf, _Size, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _sprintf_s_l(char *_DstBuf, size_t _DstSize, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__sprintf_s_l(char *_DstBuf, size_t _DstSize, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsprintf_s_l(_DstBuf, _DstSize, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) sprintf_s(char *_DstBuf, size_t _DstSize, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_sprintf_s(char *_DstBuf, size_t _DstSize, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsprintf_s_l(_DstBuf, _DstSize, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfprintf_p_l(FILE *_File, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vfprintf_p((*__local_stdio_printf_options()), _File, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfprintf_p(FILE *_File, const char *_Format, va_list _ArgList)
  {
    return _vfprintf_p_l(_File, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vprintf_p_l(const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vfprintf_p_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vprintf_p(const char *_Format, va_list _ArgList)
  {
    return _vfprintf_p_l((__acrt_iob_func(1)), _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fprintf_p_l(FILE *_File, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fprintf_p_l(FILE *_File, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = __stdio_common_vfprintf_p((*__local_stdio_printf_options()), _File, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fprintf_p(FILE *_File, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fprintf_p(FILE *_File, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_p_l(_File, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _printf_p_l(const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__printf_p_l(const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_p_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _printf_p(const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__printf_p(const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_p_l((__acrt_iob_func(1)), _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsprintf_p_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsprintf_p((*__local_stdio_printf_options()), _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsprintf_p(char *_Dst, size_t _MaxCount, const char *_Format, va_list _ArgList)
  {
    return _vsprintf_p_l(_Dst, _MaxCount, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _sprintf_p_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__sprintf_p_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsprintf_p_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _sprintf_p(char *_Dst, size_t _MaxCount, const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__sprintf_p(char *_Dst, size_t _MaxCount, const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsprintf_p_l(_Dst, _MaxCount, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vscprintf_p_l(const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsprintf_p(0x0002ULL, ((void *)0), 0, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vscprintf_p(const char *_Format, va_list _ArgList)
  {
    return _vscprintf_p_l(_Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _scprintf_p_l(const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__scprintf_p_l(const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vscprintf_p_l(_Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _scprintf_p(const char *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__scprintf_p(const char *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vscprintf_p_l(_Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfprintf_l(FILE *_File, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vfprintf((*__local_stdio_printf_options()), _File, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vprintf_l(const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vfprintf_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fprintf_l(FILE *_File, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fprintf_l(FILE *_File, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_l(_File, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _printf_l(const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__printf_l(const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfprintf_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnprintf_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsprintf(0x0001ULL, _DstBuf, _MaxCount, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snprintf_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snprintf_l(char *_DstBuf, size_t _MaxCount, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnprintf_l(_DstBuf, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsprintf_l(char *_DstBuf, const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vsnprintf_l(_DstBuf, (size_t)-1, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _sprintf_l(char *_DstBuf, const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__sprintf_l(char *_DstBuf, const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsprintf_l(_DstBuf, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vscprintf_l(const char *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsprintf(0x0002ULL, ((void *)0), 0, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _scprintf_l(const char *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__scprintf_l(const char *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vscprintf_l(_Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) fopen_s(FILE **_File,const char *_Filename,const char *_Mode);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) freopen_s(FILE** _File, const char *_Filename, const char *_Mode, FILE *_Stream);
  __attribute__ ((__dllimport__)) char* __attribute__((__cdecl__)) gets_s(char*,rsize_t);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) tmpfile_s(FILE **_File);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) tmpnam_s(char*,rsize_t);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _getws_s(wchar_t *_Str,size_t _SizeInWords);
  int __attribute__((__cdecl__)) __stdio_common_vswprintf_s(unsigned long long _Options, wchar_t *_Str, size_t _Len, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList);
  int __attribute__((__cdecl__)) __stdio_common_vsnwprintf_s(unsigned long long _Options, wchar_t *_Str, size_t _Len, size_t _MaxCount, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList);
  int __attribute__((__cdecl__)) __stdio_common_vfwprintf_s(unsigned long long _Options, FILE *_File, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList);
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfwscanf_s_l(FILE *_File, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vfwscanf((*__local_stdio_scanf_options()) | 0x0001ULL, _File, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vfwscanf_s(FILE* _File, const wchar_t *_Format, va_list _ArgList)
  {
    return _vfwscanf_s_l(_File, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vwscanf_s_l(const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vfwscanf_s_l((__acrt_iob_func(0)), _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vwscanf_s(const wchar_t *_Format, va_list _ArgList)
  {
    return _vfwscanf_s_l((__acrt_iob_func(0)), _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fwscanf_s_l(FILE *_File, const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fwscanf_s_l(FILE *_File, const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwscanf_s_l(_File, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) fwscanf_s(FILE *_File, const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_fwscanf_s(FILE *_File, const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwscanf_s_l(_File, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _wscanf_s_l(const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__wscanf_s_l(const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwscanf_s_l((__acrt_iob_func(0)), _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) wscanf_s(const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_wscanf_s(const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwscanf_s_l((__acrt_iob_func(0)), _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vswscanf_s_l(const wchar_t *_Src, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vswscanf((*__local_stdio_scanf_options()) | 0x0001ULL, _Src, (size_t)-1, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vswscanf_s(const wchar_t *_Src, const wchar_t *_Format, va_list _ArgList)
  {
    return _vswscanf_s_l(_Src, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _swscanf_s_l(const wchar_t *_Src, const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__swscanf_s_l(const wchar_t *_Src, const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vswscanf_s_l(_Src, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) swscanf_s(const wchar_t *_Src, const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_swscanf_s(const wchar_t *_Src, const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vswscanf_s_l(_Src, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnwscanf_s_l(const wchar_t *_Src, size_t _MaxCount, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vswscanf((*__local_stdio_scanf_options()) | 0x0001ULL, _Src, _MaxCount, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snwscanf_s_l(const wchar_t *_Src, size_t _MaxCount, const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snwscanf_s_l(const wchar_t *_Src, size_t _MaxCount, const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnwscanf_s_l(_Src, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snwscanf_s(const wchar_t *_Src, size_t _MaxCount, const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snwscanf_s(const wchar_t *_Src, size_t _MaxCount, const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnwscanf_s_l(_Src, _MaxCount, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vfwprintf_s_l(FILE *_File, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vfwprintf_s((*__local_stdio_printf_options()), _File, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vwprintf_s_l(const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return _vfwprintf_s_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vfwprintf_s(FILE *_File, const wchar_t *_Format, va_list _ArgList)
  {
    return _vfwprintf_s_l(_File, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vwprintf_s(const wchar_t *_Format, va_list _ArgList)
  {
    return _vfwprintf_s_l((__acrt_iob_func(1)), _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _fwprintf_s_l(FILE *_File, const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__fwprintf_s_l(FILE *_File, const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwprintf_s_l(_File, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _wprintf_s_l(const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__wprintf_s_l(const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwprintf_s_l((__acrt_iob_func(1)), _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) fwprintf_s(FILE *_File, const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_fwprintf_s(FILE *_File, const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwprintf_s_l(_File, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) wprintf_s(const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_wprintf_s(const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vfwprintf_s_l((__acrt_iob_func(1)), _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vswprintf_s_l(wchar_t *_DstBuf, size_t _DstSize, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vswprintf_s((*__local_stdio_printf_options()), _DstBuf, _DstSize, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) vswprintf_s(wchar_t *_DstBuf, size_t _DstSize, const wchar_t *_Format, va_list _ArgList)
  {
    return _vswprintf_s_l(_DstBuf, _DstSize, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _swprintf_s_l(wchar_t *_DstBuf, size_t _DstSize, const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__swprintf_s_l(wchar_t *_DstBuf, size_t _DstSize, const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vswprintf_s_l(_DstBuf, _DstSize, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) swprintf_s(wchar_t *_DstBuf, size_t _DstSize, const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va_swprintf_s(wchar_t *_DstBuf, size_t _DstSize, const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vswprintf_s_l(_DstBuf, _DstSize, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnwprintf_s_l(wchar_t *_DstBuf, size_t _DstSize, size_t _MaxCount, const wchar_t *_Format, _locale_t _Locale, va_list _ArgList)
  {
    return __stdio_common_vsnwprintf_s((*__local_stdio_printf_options()), _DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _vsnwprintf_s(wchar_t *_DstBuf, size_t _DstSize, size_t _MaxCount, const wchar_t *_Format, va_list _ArgList)
  {
    return _vsnwprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, ((void *)0), _ArgList);
  }
  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snwprintf_s_l(wchar_t *_DstBuf, size_t _DstSize, size_t _MaxCount, const wchar_t *_Format, _locale_t _Locale, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snwprintf_s_l(wchar_t *_DstBuf, size_t _DstSize, size_t _MaxCount, const wchar_t *_Format, _locale_t _Locale, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnwprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, _Locale, _ArgList);
    ((void)0);
    return _Ret;
  }

  static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) _snwprintf_s(wchar_t *_DstBuf, size_t _DstSize, size_t _MaxCount, const wchar_t *_Format, ...)
  ;
static __attribute__ ((__unused__)) __inline__ __attribute__((__cdecl__)) int __attribute__((__cdecl__)) __zibra_va__snwprintf_s(wchar_t *_DstBuf, size_t _DstSize, size_t _MaxCount, const wchar_t *_Format, __builtin_va_list __zibra_incoming_varargs)
  {
    __builtin_va_list _ArgList;
    int _Ret;
    (_ArgList = __zibra_incoming_varargs);
    _Ret = _vsnwprintf_s_l(_DstBuf, _DstSize, _MaxCount, _Format, ((void *)0), _ArgList);
    ((void)0);
    return _Ret;
  }

  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wfopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wfreopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode,FILE *_OldFile);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wtmpnam_s(wchar_t *_DstBuf,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _fread_nolock_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
 __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wdupenv_s(wchar_t **_Buffer,size_t *_BufferSizeInWords,const wchar_t *_VarName);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _itow_s (int _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ltow_s (long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ultow_s (unsigned long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wgetenv_s(size_t *_ReturnSize,wchar_t *_DstBuf,size_t _DstSizeInWords,const wchar_t *_VarName);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _i64tow_s(long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ui64tow_s(unsigned long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wmakepath_s(wchar_t *_PathResult,size_t _SizeInWords,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wputenv_s(const wchar_t *_Name,const wchar_t *_Value);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wsearchenv_s(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wsplitpath_s(const wchar_t *_FullPath,wchar_t *_Drive,size_t _DriveSizeInWords,wchar_t *_Dir,size_t _DirSizeInWords,wchar_t *_Filename,size_t _FilenameSizeInWords,wchar_t *_Ext,size_t _ExtSizeInWords);
#pragma pack(push,_CRT_PACKING)
  typedef int (__attribute__((__cdecl__)) *_onexit_t)(void);
  typedef struct _div_t {
    int quot;
    int rem;
  } div_t;
  typedef struct _ldiv_t {
    long quot;
    long rem;
  } ldiv_t;
#pragma pack(4)
  typedef struct {
    unsigned char ld[10];
  } _LDOUBLE;
#pragma pack()
  typedef struct {
    double x;
  } _CRT_DOUBLE;
  typedef struct {
    float f;
  } _CRT_FLOAT;
  typedef struct {
    long double x;
  } _LONGDOUBLE;
#pragma pack(4)
  typedef struct {
    unsigned char ld12[12];
  } _LDBL12;
#pragma pack()
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) ___mb_cur_max_func(void);
  typedef void (__attribute__((__cdecl__)) *_purecall_handler)(void);
  __attribute__ ((__dllimport__)) _purecall_handler __attribute__((__cdecl__)) _set_purecall_handler(_purecall_handler _Handler);
  __attribute__ ((__dllimport__)) _purecall_handler __attribute__((__cdecl__)) _get_purecall_handler(void);
  typedef void (__attribute__((__cdecl__)) *_invalid_parameter_handler)(const wchar_t *,const wchar_t *,const wchar_t *,unsigned int,uintptr_t);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __attribute__((__cdecl__)) _set_invalid_parameter_handler(_invalid_parameter_handler _Handler);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __attribute__((__cdecl__)) _get_invalid_parameter_handler(void);
  __attribute__ ((__dllimport__)) extern int *__attribute__((__cdecl__)) _errno(void);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _set_errno(int _Value);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _get_errno(int *_Value);
  __attribute__ ((__dllimport__)) unsigned long *__attribute__((__cdecl__)) __doserrno(void);
  errno_t __attribute__((__cdecl__)) _set_doserrno(unsigned long _Value);
  errno_t __attribute__((__cdecl__)) _get_doserrno(unsigned long *_Value);
  __attribute__ ((__dllimport__)) char **__attribute__((__cdecl__)) __sys_errlist(void);
  __attribute__ ((__dllimport__)) int *__attribute__((__cdecl__)) __sys_nerr(void);
  __attribute__ ((__dllimport__)) char ***__attribute__((__cdecl__)) __p___argv(void);
  __attribute__ ((__dllimport__)) int *__attribute__((__cdecl__)) __p__fmode(void);
  __attribute__ ((__dllimport__)) int *__attribute__((__cdecl__)) __p___argc(void);
  __attribute__ ((__dllimport__)) wchar_t ***__attribute__((__cdecl__)) __p___wargv(void);
  __attribute__ ((__dllimport__)) char **__attribute__((__cdecl__)) __p__pgmptr(void);
  __attribute__ ((__dllimport__)) wchar_t **__attribute__((__cdecl__)) __p__wpgmptr(void);
  errno_t __attribute__((__cdecl__)) _get_pgmptr(char **_Value);
  errno_t __attribute__((__cdecl__)) _get_wpgmptr(wchar_t **_Value);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _set_fmode(int _Mode);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _get_fmode(int *_PMode);
  __attribute__ ((__dllimport__)) char ***__attribute__((__cdecl__)) __p__environ(void);
  __attribute__ ((__dllimport__)) wchar_t ***__attribute__((__cdecl__)) __p__wenviron(void);
  __attribute__ ((__dllimport__)) unsigned int *__attribute__((__cdecl__)) __p__osplatform(void);
  __attribute__ ((__dllimport__)) unsigned int *__attribute__((__cdecl__)) __p__osver(void);
  __attribute__ ((__dllimport__)) unsigned int *__attribute__((__cdecl__)) __p__winver(void);
  __attribute__ ((__dllimport__)) unsigned int *__attribute__((__cdecl__)) __p__winmajor(void);
  __attribute__ ((__dllimport__)) unsigned int *__attribute__((__cdecl__)) __p__winminor(void);
  errno_t __attribute__((__cdecl__)) _get_osplatform(unsigned int *_Value);
  errno_t __attribute__((__cdecl__)) _get_osver(unsigned int *_Value);
  errno_t __attribute__((__cdecl__)) _get_winver(unsigned int *_Value);
  errno_t __attribute__((__cdecl__)) _get_winmajor(unsigned int *_Value);
  errno_t __attribute__((__cdecl__)) _get_winminor(unsigned int *_Value);
  void __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) exit(int _Code) __attribute__ ((__noreturn__));
  void __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) _exit(int _Code) __attribute__ ((__noreturn__));
  void __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) quick_exit(int _Code) __attribute__ ((__noreturn__));
  void __attribute__((__cdecl__)) _Exit(int) __attribute__ ((__noreturn__));
  void __attribute__((__cdecl__)) __attribute__ ((__noreturn__)) abort(void);
  __attribute__ ((__dllimport__)) unsigned int __attribute__((__cdecl__)) _set_abort_behavior(unsigned int _Flags,unsigned int _Mask);
  int __attribute__((__cdecl__)) abs(int _X);
  long __attribute__((__cdecl__)) labs(long _X);
  __extension__ long long __attribute__((__cdecl__)) _abs64(long long);
  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) long long __attribute__((__cdecl__)) _abs64(long long x) {
    return __builtin_llabs(x);
  }
  int __attribute__((__cdecl__)) atexit(void (__attribute__((__cdecl__)) *)(void));
  int __attribute__((__cdecl__)) at_quick_exit(void (__attribute__((__cdecl__)) *)(void));
  double __attribute__((__cdecl__)) atof(const char *_String);
  double __attribute__((__cdecl__)) _atof_l(const char *_String,_locale_t _Locale);
  int __attribute__((__cdecl__)) atoi(const char *_Str);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _atoi_l(const char *_Str,_locale_t _Locale);
  long __attribute__((__cdecl__)) atol(const char *_Str);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _atol_l(const char *_Str,_locale_t _Locale);
  void *__attribute__((__cdecl__)) bsearch(const void *_Key,const void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__attribute__((__cdecl__)) *_PtFuncCompare)(const void *,const void *));
  void __attribute__((__cdecl__)) qsort(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__attribute__((__cdecl__)) *_PtFuncCompare)(const void *,const void *));
  unsigned short __attribute__((__cdecl__)) _byteswap_ushort(unsigned short _Short);
  unsigned long __attribute__((__cdecl__)) _byteswap_ulong (unsigned long _Long);
  __extension__ unsigned long long __attribute__((__cdecl__)) _byteswap_uint64(unsigned long long _Int64);
  div_t __attribute__((__cdecl__)) div(int _Numerator,int _Denominator);
  char *__attribute__((__cdecl__)) getenv(const char *_VarName) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _itoa(int _Value,char *_Dest,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _i64toa(long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _ui64toa(unsigned long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _atoi64(const char *_String);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _atoi64_l(const char *_String,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _strtoi64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _strtoi64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __attribute__((__cdecl__)) _strtoui64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __attribute__((__cdecl__)) _strtoui64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  ldiv_t __attribute__((__cdecl__)) ldiv(long _Numerator,long _Denominator);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _ltoa(long _Value,char *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) mblen(const char *_Ch,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _mblen_l(const char *_Ch,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _mbstrlen(const char *_Str);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _mbstrlen_l(const char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _mbstrnlen(const char *_Str,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _mbstrnlen_l(const char *_Str,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) mbtowc(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _mbtowc_l(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) mbstowcs(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _mbstowcs_l(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale);
  int __attribute__((__cdecl__)) mkstemp(char *_TemplateName);
  char *__attribute__((__cdecl__)) mkdtemp(char *_TemplateName);
  int __attribute__((__cdecl__)) rand(void);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _set_error_mode(int _Mode);
  void __attribute__((__cdecl__)) srand(unsigned int _Seed);
  double __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) strtod(const char * __restrict__ _Str,char ** __restrict__ _EndPtr);
  float __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) strtof(const char * __restrict__ nptr, char ** __restrict__ endptr);
  long double __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) strtold(const char * __restrict__ , char ** __restrict__ );
  extern double __attribute__((__cdecl__)) __attribute__ ((__nothrow__))
  __strtod (const char * __restrict__ , char ** __restrict__);
  float __attribute__((__cdecl__)) __mingw_strtof (const char * __restrict__, char ** __restrict__);
  double __attribute__((__cdecl__)) __mingw_strtod (const char * __restrict__, char ** __restrict__);
  long double __attribute__((__cdecl__)) __mingw_strtold(const char * __restrict__, char ** __restrict__);
  __attribute__ ((__dllimport__)) float __attribute__((__cdecl__)) _strtof_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,_locale_t _Locale);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _strtod_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,_locale_t _Locale);
  long __attribute__((__cdecl__)) strtol(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _strtol_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __attribute__((__cdecl__)) strtoul(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __attribute__((__cdecl__)) _strtoul_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  int __attribute__((__cdecl__)) system(const char *_Command);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _ultoa(unsigned long _Value,char *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) wctomb(char *_MbCh,wchar_t _WCh) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wctomb_l(char *_MbCh,wchar_t _WCh,_locale_t _Locale) ;
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) wcstombs(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _wcstombs_l(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale) ;
  void *__attribute__((__cdecl__)) calloc(size_t _NumOfElements,size_t _SizeOfElements);
  void __attribute__((__cdecl__)) free(void *_Memory);
  void *__attribute__((__cdecl__)) malloc(size_t _Size);
  void *__attribute__((__cdecl__)) realloc(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _aligned_free(void *_Memory);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _aligned_malloc(size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _aligned_offset_malloc(size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _aligned_realloc(void *_Memory,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _aligned_offset_realloc(void *_Memory,size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _recalloc(void *_Memory,size_t _Count,size_t _Size);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _aligned_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _aligned_offset_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _aligned_msize(void *_Memory,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _itow(int _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _ltow(long _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _ultow(unsigned long _Value,wchar_t *_Dest,int _Radix) ;
  double __attribute__((__cdecl__)) __mingw_wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __attribute__((__cdecl__)) __mingw_wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);
  long double __attribute__((__cdecl__)) __mingw_wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);
  double __attribute__((__cdecl__)) wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __attribute__((__cdecl__)) wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);
  long double __attribute__((__cdecl__)) wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _wcstod_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,_locale_t _Locale);
  __attribute__ ((__dllimport__)) float __attribute__((__cdecl__)) _wcstof_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,_locale_t _Locale);
  long __attribute__((__cdecl__)) wcstol(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _wcstol_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __attribute__((__cdecl__)) wcstoul(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __attribute__((__cdecl__)) _wcstoul_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wgetenv(const wchar_t *_VarName) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wsystem(const wchar_t *_Command);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _wtof(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _wtof_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wtoi(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wtoi_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _wtol(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) long __attribute__((__cdecl__)) _wtol_l(const wchar_t *_Str,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _i64tow(long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _ui64tow(unsigned long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _wtoi64(const wchar_t *_Str);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _wtoi64_l(const wchar_t *_Str,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _wcstoi64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __attribute__((__cdecl__)) _wcstoi64_l(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __attribute__((__cdecl__)) _wcstoui64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __attribute__((__cdecl__)) _wcstoui64_l(const wchar_t *_Str ,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _putenv(const char *_EnvString);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _wputenv(const wchar_t *_EnvString);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _fullpath(char *_FullPath,const char *_Path,size_t _SizeInBytes);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _atodbl(_CRT_DOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _atoldbl(_LDOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _atoflt(_CRT_FLOAT *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _atodbl_l(_CRT_DOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _atoldbl_l(_LDOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _atoflt_l(_CRT_FLOAT *_Result,char *_Str,_locale_t _Locale);
unsigned long __attribute__((__cdecl__)) _lrotl(unsigned long,int);
unsigned long __attribute__((__cdecl__)) _lrotr(unsigned long,int);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _makepath(char *_Path,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  _onexit_t __attribute__((__cdecl__)) _onexit(_onexit_t _Func);
  __extension__ unsigned long long __attribute__((__cdecl__)) _rotl64(unsigned long long _Val,int _Shift);
  __extension__ unsigned long long __attribute__((__cdecl__)) _rotr64(unsigned long long Value,int Shift);
  unsigned int __attribute__((__cdecl__)) _rotr(unsigned int _Val,int _Shift);
  unsigned int __attribute__((__cdecl__)) _rotl(unsigned int _Val,int _Shift);
  __extension__ unsigned long long __attribute__((__cdecl__)) _rotr64(unsigned long long _Val,int _Shift);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _searchenv(const char *_Filename,const char *_EnvVar,char *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _splitpath(const char *_FullPath,char *_Drive,char *_Dir,char *_Filename,char *_Ext) ;
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _swab(char *_Buf1,char *_Buf2,int _SizeInBytes);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wfullpath(wchar_t *_FullPath,const wchar_t *_Path,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _wmakepath(wchar_t *_ResultPath,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _wsearchenv(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _wsplitpath(const wchar_t *_FullPath,wchar_t *_Drive,wchar_t *_Dir,wchar_t *_Filename,wchar_t *_Ext) ;
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _beep(unsigned _Frequency,unsigned _Duration) __attribute__ ((__deprecated__));
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _seterrormode(int _Mode) __attribute__ ((__deprecated__));
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _sleep(unsigned long _Duration) __attribute__ ((__deprecated__));
  char *__attribute__((__cdecl__)) ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  char *__attribute__((__cdecl__)) fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  char *__attribute__((__cdecl__)) gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  char *__attribute__((__cdecl__)) itoa(int _Val,char *_DstBuf,int _Radix) ;
  char *__attribute__((__cdecl__)) ltoa(long _Val,char *_DstBuf,int _Radix) ;
  int __attribute__((__cdecl__)) putenv(const char *_EnvString) ;
  void __attribute__((__cdecl__)) swab(char *_Buf1,char *_Buf2,int _SizeInBytes) ;
  char *__attribute__((__cdecl__)) ultoa(unsigned long _Val,char *_Dstbuf,int _Radix) ;
  _onexit_t __attribute__((__cdecl__)) onexit(_onexit_t _Func);
  typedef struct { __extension__ long long quot, rem; } lldiv_t;
  __extension__ lldiv_t __attribute__((__cdecl__)) lldiv(long long, long long);
  __extension__ long long __attribute__((__cdecl__)) llabs(long long);
  __extension__ long long __attribute__((__cdecl__)) strtoll(const char * __restrict__, char ** __restrict, int);
  __extension__ unsigned long long __attribute__((__cdecl__)) strtoull(const char * __restrict__, char ** __restrict__, int);
  __extension__ long long __attribute__((__cdecl__)) atoll (const char *);
#pragma pack(pop)
 __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _dupenv_s(char **_PBuffer,size_t *_PBufferSizeInBytes,const char *_VarName);
  __attribute__ ((__dllimport__)) void * __attribute__((__cdecl__)) bsearch_s(const void *_Key,const void *_Base,rsize_t _NumOfElements,rsize_t _SizeOfElements,int (__attribute__((__cdecl__)) * _PtFuncCompare)(void *, const void *, const void *), void *_Context);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) getenv_s(size_t *_ReturnSize,char *_DstBuf,rsize_t _DstSize,const char *_VarName);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _itoa_s(int _Value,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _i64toa_s(long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ui64toa_s(unsigned long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ltoa_s(long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) mbstowcs_s(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _mbstowcs_s_l(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ultoa_s(unsigned long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) wctomb_s(int *_SizeConverted,char *_MbCh,rsize_t _SizeInBytes,wchar_t _WCh);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wctomb_s_l(int *_SizeConverted,char *_MbCh,size_t _SizeInBytes,wchar_t _WCh,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) wcstombs_s(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _wcstombs_s_l(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ecvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDights,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _fcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDec,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _gcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDigits);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _makepath_s(char *_PathResult,size_t _Size,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _putenv_s(const char *_Name,const char *_Value);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _searchenv_s(const char *_Filename,const char *_EnvVar,char *_ResultPath,size_t _SizeInBytes);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _splitpath_s(const char *_FullPath,char *_Drive,size_t _DriveSize,char *_Dir,size_t _DirSize,char *_Filename,size_t _FilenameSize,char *_Ext,size_t _ExtSize);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) qsort_s(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__attribute__((__cdecl__)) *_PtFuncCompare)(void *,const void *,const void *),void *_Context);
#pragma pack(push,_CRT_PACKING)
  typedef struct _heapinfo {
    int *_pentry;
    size_t _size;
    int _useflag;
  } _HEAPINFO;
  __attribute__ ((__dllimport__)) unsigned int *__attribute__((__cdecl__)) __p__amblksiz(void);
void * __mingw_aligned_malloc (size_t _Size, size_t _Alignment);
void __mingw_aligned_free (void *_Memory);
void * __mingw_aligned_offset_realloc (void *_Memory, size_t _Size, size_t _Alignment, size_t _Offset);
void * __mingw_aligned_offset_malloc (size_t, size_t, size_t);
void * __mingw_aligned_realloc (void *_Memory, size_t _Size, size_t _Offset);
size_t __mingw_aligned_msize (void *memblock, size_t alignment, size_t offset);
static __inline__ void *__attribute__((__always_inline__, __nodebug__,
                                       __malloc__, __alloc_size__(1),
                                       __alloc_align__(2)))
_mm_malloc(size_t __size, size_t __align) {
  if (__align == 1) {
    return malloc(__size);
  }
  if (!(__align & (__align - 1)) && __align < sizeof(void *))
    __align = sizeof(void *);
  void *__mallocedMemory;
  __mallocedMemory = __mingw_aligned_malloc(__size, __align);
  return __mallocedMemory;
}
static __inline__ void __attribute__((__always_inline__, __nodebug__))
_mm_free(void *__p)
{
  __mingw_aligned_free(__p);
}
 __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _resetstkoflw (void);
  __attribute__ ((__dllimport__)) unsigned long __attribute__((__cdecl__)) _set_malloc_crt_max_wait(unsigned long _NewValue);
  __attribute__ ((__dllimport__)) void *__attribute__((__cdecl__)) _expand(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _msize(void *_Memory);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _get_sbh_threshold(void);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _set_sbh_threshold(size_t _NewValue);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _set_amblksiz(size_t _Value);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _get_amblksiz(size_t *_Value);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _heapadd(void *_Memory,size_t _Size);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _heapchk(void);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _heapmin(void);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _heapset(unsigned int _Fill);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _heapwalk(_HEAPINFO *_EntryInfo);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _heapused(size_t *_Used,size_t *_Commit);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _get_heap_handle(void);
  static __inline void *_MarkAllocaS(void *_Ptr,unsigned int _Marker) {
    if(_Ptr) {
      *((unsigned int*)_Ptr) = _Marker;
      _Ptr = (char*)_Ptr + 16;
    }
    return _Ptr;
  }
  static __inline void __attribute__((__cdecl__)) _freea(void *_Memory) {
    unsigned int _Marker;
    if(_Memory) {
      _Memory = (char*)_Memory - 16;
      _Marker = *(unsigned int *)_Memory;
      if(_Marker==0xDDDD) {
 free(_Memory);
      }
    }
  }
#pragma pack(pop)
typedef unsigned short wchar_t;
typedef signed char int8_t;
typedef unsigned char uint8_t;
typedef short int16_t;
typedef unsigned short uint16_t;
typedef int int32_t;
typedef unsigned uint32_t;
__extension__ typedef long long int64_t;
__extension__ typedef unsigned long long uint64_t;
typedef signed char int_least8_t;
typedef unsigned char uint_least8_t;
typedef short int_least16_t;
typedef unsigned short uint_least16_t;
typedef int int_least32_t;
typedef unsigned uint_least32_t;
__extension__ typedef long long int_least64_t;
__extension__ typedef unsigned long long uint_least64_t;
typedef signed char int_fast8_t;
typedef unsigned char uint_fast8_t;
typedef short int_fast16_t;
typedef unsigned short uint_fast16_t;
typedef int int_fast32_t;
typedef unsigned int uint_fast32_t;
__extension__ typedef long long int_fast64_t;
__extension__ typedef unsigned long long uint_fast64_t;
__extension__ typedef long long intmax_t;
__extension__ typedef unsigned long long uintmax_t;

 typedef int sig_atomic_t;
  typedef void (__attribute__((__cdecl__)) *__p_sig_fn_t)(int);
  extern void **__attribute__((__cdecl__)) __pxcptinfoptrs(void);
  __p_sig_fn_t __attribute__((__cdecl__)) signal(int _SigNum,__p_sig_fn_t _Func);
  int __attribute__((__cdecl__)) raise(int _SigNum);
__attribute__ ((__dllimport__)) const unsigned short* __attribute__((__cdecl__)) __pctype_func(void);
__attribute__ ((__dllimport__)) const wctype_t * __attribute__((__cdecl__)) __pwctype_func(void);
extern __attribute__ ((__dllimport__)) const unsigned short *_wctype;
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswctype(wint_t _C,wctype_t _Type);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswalnum(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswalpha(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswblank(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswcntrl(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswdigit(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswgraph(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswlower(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswprint(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswpunct(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswspace(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswupper(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswxdigit(wint_t _C);
__attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) towlower(wint_t _C);
__attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) towupper(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswctype_l(wint_t _C,wctype_t _Type,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswalnum_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswalpha_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswblank_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswcntrl_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswdigit_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswgraph_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswlower_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswprint_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswpunct_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswspace_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswupper_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswxdigit_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) _towlower_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) wint_t __attribute__((__cdecl__)) _towupper_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) __iswcsym(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) __iswcsymf(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iswascii(wint_t _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) is_wctype(wint_t _C,wctype_t _Type);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isleadbyte(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswcsym_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iswcsymf_l(wint_t _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isleadbyte_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isalnum(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isalpha(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isblank(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) iscntrl(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isdigit(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isgraph(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) islower(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isprint(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) ispunct(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isspace(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isupper(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) isxdigit(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) tolower(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) toupper(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isalnum_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isalpha_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isblank_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _iscntrl_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isdigit_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isgraph_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _islower_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isprint_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _ispunct_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isspace_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isupper_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isxdigit_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _tolower_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _toupper_l(int _C,_locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) __isascii(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) __toascii(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _tolower(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _toupper(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isctype(int _C,int _Type);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) __iscsym(int _C);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) __iscsymf(int _C);
int __attribute__((__cdecl__)) _iscsym_l(wint_t _C, _locale_t _Locale);
int __attribute__((__cdecl__)) _iscsymf_l(wint_t _C, _locale_t _Locale);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isctype_l(int _C,int _Type,_locale_t _Locale);
typedef enum _crt_app_type {
    _crt_unknown_app,
    _crt_console_app,
    _crt_gui_app
} _crt_app_type;
__attribute__ ((__dllimport__)) _crt_app_type __attribute__((__cdecl__)) _query_app_type(void);
__attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _set_app_type(_crt_app_type _Type);
typedef enum _crt_argv_mode {
    _crt_argv_no_arguments,
    _crt_argv_unexpanded_arguments,
    _crt_argv_expanded_arguments
} _crt_argv_mode;
__attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _configure_narrow_argv(_crt_argv_mode mode);
__attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _configure_wide_argv(_crt_argv_mode mode);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _initialize_narrow_environment(void);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _initialize_wide_environment(void);
__attribute__ ((__dllimport__)) char** __attribute__((__cdecl__)) _get_initial_narrow_environment(void);
__attribute__ ((__dllimport__)) wchar_t** __attribute__((__cdecl__)) _get_initial_wide_environment(void);
__attribute__ ((__dllimport__)) char* __attribute__((__cdecl__)) _get_narrow_winmain_command_line(void);
__attribute__ ((__dllimport__)) wchar_t* __attribute__((__cdecl__)) _get_wide_winmain_command_line(void);
__attribute__ ((__dllimport__)) char **__attribute__((__cdecl__)) __p__acmdln(void);
__attribute__ ((__dllimport__)) wchar_t **__attribute__((__cdecl__)) __p__wcmdln(void);
typedef void (__attribute__((__cdecl__)) *_PVFV)(void);
typedef int (__attribute__((__cdecl__)) *_PIFV)(void);
typedef void (__attribute__((__cdecl__)) *_PVFI)(int);
__attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _initterm(_PVFV* _First, _PVFV* _Last);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _initterm_e(_PIFV* _First, _PIFV* _Last);
typedef struct _onexit_table_t {
    _PVFV* _first;
    _PVFV* _last;
    _PVFV* _end;
} _onexit_table_t;
typedef int (__attribute__((__cdecl__)) *_onexit_t)(void);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _initialize_onexit_table(_onexit_table_t*);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _register_onexit_function(_onexit_table_t*,_onexit_t);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _execute_onexit_table(_onexit_table_t*);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _crt_atexit(_PVFV func);
__attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _crt_at_quick_exit(_PVFV func);
typedef unsigned short _ino_t;
typedef unsigned short ino_t;
typedef unsigned int _dev_t;
typedef unsigned int dev_t;
__extension__
typedef long long _pid_t;
typedef _pid_t pid_t;
typedef unsigned short _mode_t;
typedef _mode_t mode_t;
typedef unsigned int useconds_t;
struct timespec {
  time_t tv_sec;
  long tv_nsec;
};
struct itimerspec {
  struct timespec it_interval;
  struct timespec it_value;
};
__extension__
typedef unsigned long long _sigset_t;
 typedef void (__attribute__((__cdecl__)) *_beginthread_proc_type)(void *);
  typedef unsigned (__attribute__((__stdcall__)) *_beginthreadex_proc_type)(void *);
  __attribute__ ((__dllimport__)) uintptr_t __attribute__((__cdecl__)) _beginthread(_beginthread_proc_type _StartAddress,unsigned _StackSize,void *_ArgList);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _endthread(void) __attribute__ ((__noreturn__));
  __attribute__ ((__dllimport__)) uintptr_t __attribute__((__cdecl__)) _beginthreadex(void *_Security,unsigned _StackSize,_beginthreadex_proc_type _StartAddress,void *_ArgList,unsigned _InitFlag,unsigned *_ThrdAddr);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _endthreadex(unsigned _Retval) __attribute__ ((__noreturn__));
  typedef void (__attribute__((__stdcall__)) *_tls_callback_type)(void*,unsigned long,void*);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _register_thread_local_exe_atexit_callback(_tls_callback_type callback);
  void __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) _cexit(void);
  void __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) _c_exit(void);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _getpid(void);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _cwait(int *_TermStat,intptr_t _ProcHandle,int _Action);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execl(const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execle(const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execlp(const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execlpe(const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execv(const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execve(const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execvp(const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _execvpe(const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnl(int _Mode,const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnle(int _Mode,const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnlp(int _Mode,const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _spawnlpe(int _Mode,const char *_Filename,const char *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexecl(const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexecle(const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexeclp(const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexeclpe(const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexecv(const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexecve(const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexecvp(const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) _wexecvpe(const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  intptr_t __attribute__((__cdecl__)) _loaddll(char *_Filename);
  int __attribute__((__cdecl__)) _unloaddll(intptr_t _Handle);
  int (__attribute__((__cdecl__)) *__attribute__((__cdecl__)) _getdllprocaddr(intptr_t _Handle,char *_ProcedureName,intptr_t _Ordinal))(void);
  int __attribute__((__cdecl__)) getpid(void) ;
  intptr_t __attribute__((__cdecl__)) cwait(int *_TermStat,intptr_t _ProcHandle,int _Action) ;
  int __attribute__((__cdecl__)) execl(const char *_Filename,const char *_ArgList,...) ;
  int __attribute__((__cdecl__)) execle(const char *_Filename,const char *_ArgList,...) ;
  int __attribute__((__cdecl__)) execlp(const char *_Filename,const char *_ArgList,...) ;
  int __attribute__((__cdecl__)) execlpe(const char *_Filename,const char *_ArgList,...) ;
  intptr_t __attribute__((__cdecl__)) spawnl(int,const char *_Filename,const char *_ArgList,...) ;
  intptr_t __attribute__((__cdecl__)) spawnle(int,const char *_Filename,const char *_ArgList,...) ;
  intptr_t __attribute__((__cdecl__)) spawnlp(int,const char *_Filename,const char *_ArgList,...) ;
  intptr_t __attribute__((__cdecl__)) spawnlpe(int,const char *_Filename,const char *_ArgList,...) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) execv(const char *_Filename,char *const _ArgList[]) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) execve(const char *_Filename,char *const _ArgList[],char *const _Env[]) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) execvp(const char *_Filename,char *const _ArgList[]) ;
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) execvpe(const char *_Filename,char *const _ArgList[],char *const _Env[]) ;
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) spawnv(int,const char *_Filename,char *const _ArgList[]) ;
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) spawnve(int,const char *_Filename,char *const _ArgList[],char *const _Env[]) ;
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) spawnvp(int,const char *_Filename,char *const _ArgList[]) ;
  __attribute__ ((__dllimport__)) intptr_t __attribute__((__cdecl__)) spawnvpe(int,const char *_Filename,char *const _ArgList[],char *const _Env[]) ;
extern int optind;
extern int optopt;
extern int opterr;
extern char *optarg;
extern int getopt(int nargc, char * const *nargv, const char *options);
unsigned int __attribute__((__cdecl__)) sleep (unsigned int);
int __attribute__((__cdecl__)) __attribute__ ((__nothrow__)) usleep(useconds_t);
int ftruncate(int, off_t)
;
int ftruncate64(int, _off64_t);
int truncate(const char *, off_t)
;
int truncate64(const char *, _off64_t);
__attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _wassert(const wchar_t *_Message,const wchar_t *_File,unsigned _Line);
void __attribute__((__cdecl__)) _assert (const char *_Message, const char *_File, unsigned _Line);
typedef long long int ptrdiff_t;
typedef long long unsigned int size_t;
#pragma pack(push,_CRT_PACKING)
  struct __timeb32 {
    __time32_t time;
    unsigned short millitm;
    short timezone;
    short dstflag;
  };
  struct timeb {
    time_t time;
    unsigned short millitm;
    short timezone;
    short dstflag;
  };
  struct __timeb64 {
    __time64_t time;
    unsigned short millitm;
    short timezone;
    short dstflag;
  };
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _ftime64(struct __timeb64 *_Time);
  __attribute__ ((__dllimport__)) void __attribute__((__cdecl__)) _ftime32(struct __timeb32 *_Time);
struct _timespec32 {
  __time32_t tv_sec;
  long tv_nsec;
};
struct _timespec64 {
  __time64_t tv_sec;
  long tv_nsec;
};
  int __attribute__((__cdecl__)) ftime (struct timeb *) __asm__("ftime64");
#pragma pack(pop)
 __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ftime32_s(struct __timeb32 *_Time);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _ftime64_s(struct __timeb64 *_Time);

#pragma pack(push,_CRT_PACKING)
  typedef long clock_t;
  struct tm {
    int tm_sec;
    int tm_min;
    int tm_hour;
    int tm_mday;
    int tm_mon;
    int tm_year;
    int tm_wday;
    int tm_yday;
    int tm_isdst;
  };
  __attribute__ ((__dllimport__)) int *__attribute__((__cdecl__)) __daylight(void);
  __attribute__ ((__dllimport__)) long *__attribute__((__cdecl__)) __dstbias(void);
  __attribute__ ((__dllimport__)) long *__attribute__((__cdecl__)) __timezone(void);
  __attribute__ ((__dllimport__)) char **__attribute__((__cdecl__)) __tzname(void);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _get_daylight(int *_Daylight);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _get_dstbias(long *_Daylight_savings_bias);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _get_timezone(long *_Timezone);
  __attribute__ ((__dllimport__)) errno_t __attribute__((__cdecl__)) _get_tzname(size_t *_ReturnValue,char *_Buffer,size_t _SizeInBytes,int _Index);
  char *__attribute__((__cdecl__)) asctime(const struct tm *_Tm) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) asctime_s (char *_Buf,size_t _SizeInWords,const struct tm *_Tm);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _ctime32(const __time32_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _ctime32_s (char *_Buf,size_t _SizeInBytes,const __time32_t *_Time);
  clock_t __attribute__((__cdecl__)) clock(void);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _difftime32(__time32_t _Time1,__time32_t _Time2);
  __attribute__ ((__dllimport__)) struct tm *__attribute__((__cdecl__)) _gmtime32(const __time32_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _gmtime32_s (struct tm *_Tm,const __time32_t *_Time);
  __attribute__ ((__dllimport__)) struct tm *__attribute__((__cdecl__)) _localtime32(const __time32_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _localtime32_s (struct tm *_Tm,const __time32_t *_Time);
  size_t __attribute__((__cdecl__)) strftime(char * __restrict__ _Buf,size_t _SizeInBytes,const char * __restrict__ _Format,const struct tm * __restrict__ _Tm) __attribute__((__format__ (strftime, 3, 0)));
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _strftime_l(char * __restrict__ _Buf,size_t _Max_size,const char * __restrict__ _Format,const struct tm * __restrict__ _Tm,_locale_t _Locale);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strdate(char *_Buffer) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _strdate_s (char *_Buf,size_t _SizeInBytes);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _strtime(char *_Buffer) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _strtime_s (char *_Buf ,size_t _SizeInBytes);
  __attribute__ ((__dllimport__)) __time32_t __attribute__((__cdecl__)) _time32(__time32_t *_Time);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _timespec32_get(struct _timespec32 *_Ts, int _Base);
  __attribute__ ((__dllimport__)) __time32_t __attribute__((__cdecl__)) _mktime32(struct tm *_Tm);
  __attribute__ ((__dllimport__)) __time32_t __attribute__((__cdecl__)) _mkgmtime32(struct tm *_Tm);
  void __attribute__((__cdecl__)) tzset(void) ;
  void __attribute__((__cdecl__)) _tzset(void);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _difftime64(__time64_t _Time1,__time64_t _Time2);
  __attribute__ ((__dllimport__)) char *__attribute__((__cdecl__)) _ctime64(const __time64_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _ctime64_s (char *_Buf,size_t _SizeInBytes,const __time64_t *_Time);
  __attribute__ ((__dllimport__)) struct tm *__attribute__((__cdecl__)) _gmtime64(const __time64_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _gmtime64_s (struct tm *_Tm,const __time64_t *_Time);
  __attribute__ ((__dllimport__)) struct tm *__attribute__((__cdecl__)) _localtime64(const __time64_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _localtime64_s (struct tm *_Tm,const __time64_t *_Time);
  __attribute__ ((__dllimport__)) __time64_t __attribute__((__cdecl__)) _mktime64(struct tm *_Tm);
  __attribute__ ((__dllimport__)) __time64_t __attribute__((__cdecl__)) _mkgmtime64(struct tm *_Tm);
  __attribute__ ((__dllimport__)) __time64_t __attribute__((__cdecl__)) _time64(__time64_t *_Time);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _timespec64_get(struct _timespec64 *_Ts, int _Base);
  unsigned __attribute__((__cdecl__)) _getsystime(struct tm *_Tm);
  unsigned __attribute__((__cdecl__)) _setsystime(struct tm *_Tm,unsigned _MilliSec);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wasctime(const struct tm *_Tm);
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _wasctime_s (wchar_t *_Buf,size_t _SizeInWords,const struct tm *_Tm);
  wchar_t *__attribute__((__cdecl__)) _wctime32(const __time32_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _wctime32_s (wchar_t *_Buf,size_t _SizeInWords,const __time32_t *_Time);
  size_t __attribute__((__cdecl__)) wcsftime(wchar_t * __restrict__ _Buf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,const struct tm * __restrict__ _Tm);
  __attribute__ ((__dllimport__)) size_t __attribute__((__cdecl__)) _wcsftime_l(wchar_t * __restrict__ _Buf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,const struct tm * __restrict__ _Tm,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wstrdate(wchar_t *_Buffer) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _wstrdate_s (wchar_t *_Buf,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wstrtime(wchar_t *_Buffer) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _wstrtime_s (wchar_t *_Buf,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) wchar_t *__attribute__((__cdecl__)) _wctime64(const __time64_t *_Time) ;
  __attribute__((dllimport)) errno_t __attribute__((__cdecl__)) _wctime64_s (wchar_t *_Buf,size_t _SizeInWords,const __time64_t *_Time);
  wchar_t *__attribute__((__cdecl__)) _wctime(const time_t *_Time) __asm__("_wctime64") ;
  errno_t __attribute__((__cdecl__)) _wctime_s (wchar_t *_Buffer,size_t _SizeInWords,const time_t *_Time) __asm__("_wctime64_s");
time_t __attribute__((__cdecl__)) time(time_t *_Time) __asm__("_time64");
int __attribute__((__cdecl__)) timespec_get(struct timespec* _Ts, int _Base) __asm__("_timespec64_get");
double __attribute__((__cdecl__)) difftime(time_t _Time1,time_t _Time2) __asm__("_difftime64");
struct tm *__attribute__((__cdecl__)) localtime(const time_t *_Time) __asm__("_localtime64");
errno_t __attribute__((__cdecl__)) localtime_s(struct tm *_Tm,const time_t *_Time) __asm__("_localtime64_s");
struct tm *__attribute__((__cdecl__)) gmtime(const time_t *_Time) __asm__("_gmtime64");
errno_t __attribute__((__cdecl__)) gmtime_s(struct tm *_Tm, const time_t *_Time) __asm__("_gmtime64_s");
char *__attribute__((__cdecl__)) ctime(const time_t *_Time) __asm__("_ctime64");
errno_t __attribute__((__cdecl__)) ctime_s(char *_Buf,size_t _SizeInBytes,const time_t *_Time) __asm__("_ctime64_s");
time_t __attribute__((__cdecl__)) mktime(struct tm *_Tm) __asm__("_mktime64");
time_t __attribute__((__cdecl__)) _mkgmtime(struct tm *_Tm) __asm__("_mkgmtime64");
  __attribute__ ((__dllimport__)) extern int daylight __attribute__ ((__deprecated__("Only provided for source compatibility; this variable might " "not always be accurate when linking to UCRT.")));
  __attribute__ ((__dllimport__)) extern long timezone __attribute__ ((__deprecated__("Only provided for source compatibility; this variable might " "not always be accurate when linking to UCRT.")));
  __attribute__ ((__dllimport__)) extern char *tzname[2] __attribute__ ((__deprecated__("Only provided for source compatibility; this variable might " "not always be accurate when linking to UCRT.")));
  void __attribute__((__cdecl__)) tzset(void) ;
struct timeval
{
 long tv_sec;
 long tv_usec;
};
struct timezone {
  int tz_minuteswest;
  int tz_dsttime;
};
  extern int __attribute__((__cdecl__)) mingw_gettimeofday (struct timeval *p, struct timezone *z);
#pragma pack(pop)
typedef int clockid_t;
 int __attribute__((__cdecl__)) nanosleep32(const struct _timespec32 *request, struct _timespec32 *remain);
               int __attribute__((__cdecl__)) nanosleep64(const struct _timespec64 *request, struct _timespec64 *remain);
static __inline__ __attribute__((__always_inline__)) int __attribute__((__cdecl__)) nanosleep(const struct timespec *request, struct timespec *remain)
{
  return nanosleep64 ((struct _timespec64 *)request, (struct _timespec64 *)remain);
}
               int __attribute__((__cdecl__)) clock_nanosleep32(clockid_t clock_id, int flags, const struct _timespec32 *request, struct _timespec32 *remain);
               int __attribute__((__cdecl__)) clock_nanosleep64(clockid_t clock_id, int flags, const struct _timespec64 *request, struct _timespec64 *remain);
static __inline__ __attribute__((__always_inline__)) int __attribute__((__cdecl__)) clock_nanosleep(clockid_t clock_id, int flags, const struct timespec *request, struct timespec *remain)
{
  return clock_nanosleep64 (clock_id, flags, (struct _timespec64 *)request, (struct _timespec64 *)remain);
}
               int __attribute__((__cdecl__)) clock_getres32(clockid_t clock_id, struct _timespec32 *res);
               int __attribute__((__cdecl__)) clock_getres64(clockid_t clock_id, struct _timespec64 *res);
static __inline__ __attribute__((__always_inline__)) int __attribute__((__cdecl__)) clock_getres(clockid_t clock_id, struct timespec *res)
{
  return clock_getres64 (clock_id, (struct _timespec64 *)res);
}
               int __attribute__((__cdecl__)) clock_gettime32(clockid_t clock_id, struct _timespec32 *tp);
               int __attribute__((__cdecl__)) clock_gettime64(clockid_t clock_id, struct _timespec64 *tp);
static __inline__ __attribute__((__always_inline__)) int __attribute__((__cdecl__)) clock_gettime(clockid_t clock_id, struct timespec *tp)
{
  return clock_gettime64 (clock_id, (struct _timespec64 *)tp);
}
               int __attribute__((__cdecl__)) clock_settime32(clockid_t clock_id, const struct _timespec32 *tp);
               int __attribute__((__cdecl__)) clock_settime64(clockid_t clock_id, const struct _timespec64 *tp);
static __inline__ __attribute__((__always_inline__)) int __attribute__((__cdecl__)) clock_settime(clockid_t clock_id, const struct timespec *tp)
{
  return clock_settime64 (clock_id, (struct _timespec64 *)tp);
}
struct sched_param {
  int sched_priority;
};
               int sched_yield(void);
               int sched_get_priority_min(int pol);
               int sched_get_priority_max(int pol);
               int sched_getscheduler(pid_t pid);
               int sched_setscheduler(pid_t pid, int pol, const struct sched_param *param);
 void * pthread_timechange_handler_np(void * dummy);
               int pthread_delay32_np (const struct _timespec32 *interval);
               int pthread_delay64_np (const struct _timespec64 *interval);
static __inline__ __attribute__((__always_inline__)) int pthread_delay_np (const struct timespec *interval)
{
  return pthread_delay64_np ((const struct _timespec64 *) interval);
}
               int pthread_num_processors_np(void);
               int pthread_set_num_processors_np(int n);
typedef long pthread_once_t;
typedef unsigned pthread_mutexattr_t;
typedef unsigned pthread_key_t;
typedef void *pthread_barrierattr_t;
typedef int pthread_condattr_t;
typedef int pthread_rwlockattr_t;
typedef uintptr_t pthread_t;
typedef struct _pthread_cleanup _pthread_cleanup;
struct _pthread_cleanup
{
    void (*func)(void *);
    void *arg;
    _pthread_cleanup *next;
};
typedef struct pthread_attr_t pthread_attr_t;
struct pthread_attr_t
{
    unsigned p_state;
    void *stack;
    size_t s_size;
    struct sched_param param;
};
               int pthread_attr_setschedparam(pthread_attr_t *attr, const struct sched_param *param);
               int pthread_attr_getschedparam(const pthread_attr_t *attr, struct sched_param *param);
               int pthread_getschedparam(pthread_t thread, int *pol, struct sched_param *param);
               int pthread_setschedparam(pthread_t thread, int pol, const struct sched_param *param);
               int pthread_attr_setschedpolicy (pthread_attr_t *attr, int pol);
               int pthread_attr_getschedpolicy (const pthread_attr_t *attr, int *pol);
typedef intptr_t pthread_spinlock_t;
typedef intptr_t pthread_mutex_t;
typedef intptr_t pthread_cond_t;
typedef intptr_t pthread_rwlock_t;
typedef void *pthread_barrier_t;
               extern void (**_pthread_key_dest)(void *);
               int pthread_key_create(pthread_key_t *key, void (* dest)(void *));
               int pthread_key_delete(pthread_key_t key);
               void * pthread_getspecific(pthread_key_t key);
               int pthread_setspecific(pthread_key_t key, const void *value);
               pthread_t pthread_self(void);
               int pthread_once(pthread_once_t *o, void (*func)(void));
               void pthread_testcancel(void);
               int pthread_equal(pthread_t t1, pthread_t t2);
               void pthread_tls_init(void);
               void _pthread_cleanup_dest(pthread_t t);
               int pthread_get_concurrency(int *val);
               int pthread_set_concurrency(int val);
               void pthread_exit(void *res);
               void _pthread_invoke_cancel(void);
               int pthread_cancel(pthread_t t);
               int pthread_kill(pthread_t t, int sig);
               unsigned _pthread_get_state(const pthread_attr_t *attr, unsigned flag);
               int _pthread_set_state(pthread_attr_t *attr, unsigned flag, unsigned val);
               int pthread_setcancelstate(int state, int *oldstate);
               int pthread_setcanceltype(int type, int *oldtype);
               unsigned __attribute__((__stdcall__)) pthread_create_wrapper(void *args);
               int pthread_create(pthread_t *th, const pthread_attr_t *attr, void *(* func)(void *), void *arg);
               int pthread_join(pthread_t t, void **res);
               int pthread_detach(pthread_t t);
               int pthread_setname_np(pthread_t thread, const char *name);
               int pthread_getname_np(pthread_t thread, char *name, size_t len);
               int pthread_rwlock_init(pthread_rwlock_t *rwlock_, const pthread_rwlockattr_t *attr);
               int pthread_rwlock_wrlock(pthread_rwlock_t *l);
               int pthread_rwlock_timedwrlock32(pthread_rwlock_t *rwlock, const struct _timespec32 *ts);
               int pthread_rwlock_timedwrlock64(pthread_rwlock_t *rwlock, const struct _timespec64 *ts);
static __inline__ __attribute__((__always_inline__)) int pthread_rwlock_timedwrlock(pthread_rwlock_t *rwlock, const struct timespec *ts)
{
  return pthread_rwlock_timedwrlock64 (rwlock, (const struct _timespec64 *) ts);
}
               int pthread_rwlock_rdlock(pthread_rwlock_t *l);
               int pthread_rwlock_timedrdlock32(pthread_rwlock_t *l, const struct _timespec32 *ts);
               int pthread_rwlock_timedrdlock64(pthread_rwlock_t *l, const struct _timespec64 *ts);
static __inline__ __attribute__((__always_inline__)) int pthread_rwlock_timedrdlock(pthread_rwlock_t *l, const struct timespec *ts)
{
  return pthread_rwlock_timedrdlock64 (l, (const struct _timespec64 *) ts);
}
               int pthread_rwlock_unlock(pthread_rwlock_t *l);
               int pthread_rwlock_tryrdlock(pthread_rwlock_t *l);
               int pthread_rwlock_trywrlock(pthread_rwlock_t *l);
               int pthread_rwlock_destroy (pthread_rwlock_t *l);
               int pthread_cond_init(pthread_cond_t *cv, const pthread_condattr_t *a);
               int pthread_cond_destroy(pthread_cond_t *cv);
               int pthread_cond_signal (pthread_cond_t *cv);
               int pthread_cond_broadcast (pthread_cond_t *cv);
               int pthread_cond_wait (pthread_cond_t *cv, pthread_mutex_t *external_mutex);
               int pthread_cond_timedwait32(pthread_cond_t *cv, pthread_mutex_t *external_mutex, const struct _timespec32 *t);
               int pthread_cond_timedwait64(pthread_cond_t *cv, pthread_mutex_t *external_mutex, const struct _timespec64 *t);
static __inline__ __attribute__((__always_inline__)) int pthread_cond_timedwait(pthread_cond_t *cv, pthread_mutex_t *external_mutex, const struct timespec *t)
{
  return pthread_cond_timedwait64 (cv, external_mutex, (const struct _timespec64 *) t);
}
               int pthread_cond_timedwait32_relative_np(pthread_cond_t *cv, pthread_mutex_t *external_mutex, const struct _timespec32 *t);
               int pthread_cond_timedwait64_relative_np(pthread_cond_t *cv, pthread_mutex_t *external_mutex, const struct _timespec64 *t);
static __inline__ __attribute__((__always_inline__)) int pthread_cond_timedwait_relative_np(pthread_cond_t *cv, pthread_mutex_t *external_mutex, const struct timespec *t)
{
  return pthread_cond_timedwait64_relative_np (cv, external_mutex, (const struct _timespec64 *) t);
}
               int pthread_mutex_lock(pthread_mutex_t *m);
               int pthread_mutex_timedlock32(pthread_mutex_t *m, const struct _timespec32 *ts);
               int pthread_mutex_timedlock64(pthread_mutex_t *m, const struct _timespec64 *ts);
static __inline__ __attribute__((__always_inline__)) int pthread_mutex_timedlock(pthread_mutex_t *m, const struct timespec *ts)
{
  return pthread_mutex_timedlock64 (m, (const struct _timespec64 *) ts);
}
               int pthread_mutex_unlock(pthread_mutex_t *m);
               int pthread_mutex_trylock(pthread_mutex_t *m);
               int pthread_mutex_init(pthread_mutex_t *m, const pthread_mutexattr_t *a);
               int pthread_mutex_destroy(pthread_mutex_t *m);
               int pthread_barrier_destroy(pthread_barrier_t *b);
               int pthread_barrier_init(pthread_barrier_t *b, const void *attr, unsigned int count);
               int pthread_barrier_wait(pthread_barrier_t *b);
               int pthread_spin_init(pthread_spinlock_t *l, int pshared);
               int pthread_spin_destroy(pthread_spinlock_t *l);
               int pthread_spin_lock(pthread_spinlock_t *l);
               int pthread_spin_trylock(pthread_spinlock_t *l);
               int pthread_spin_unlock(pthread_spinlock_t *l);
               int pthread_attr_init(pthread_attr_t *attr);
               int pthread_attr_destroy(pthread_attr_t *attr);
               int pthread_attr_setdetachstate(pthread_attr_t *a, int flag);
               int pthread_attr_getdetachstate(const pthread_attr_t *a, int *flag);
               int pthread_attr_setinheritsched(pthread_attr_t *a, int flag);
               int pthread_attr_getinheritsched(const pthread_attr_t *a, int *flag);
               int pthread_attr_setscope(pthread_attr_t *a, int flag);
               int pthread_attr_getscope(const pthread_attr_t *a, int *flag);
               int pthread_attr_getstack(const pthread_attr_t *attr, void **stack, size_t *size);
               int pthread_attr_setstack(pthread_attr_t *attr, void *stack, size_t size);
               int pthread_attr_getstackaddr(const pthread_attr_t *attr, void **stack);
               int pthread_attr_setstackaddr(pthread_attr_t *attr, void *stack);
               int pthread_attr_getstacksize(const pthread_attr_t *attr, size_t *size);
               int pthread_attr_setstacksize(pthread_attr_t *attr, size_t size);
               int pthread_mutexattr_init(pthread_mutexattr_t *a);
               int pthread_mutexattr_destroy(pthread_mutexattr_t *a);
               int pthread_mutexattr_gettype(const pthread_mutexattr_t *a, int *type);
               int pthread_mutexattr_settype(pthread_mutexattr_t *a, int type);
               int pthread_mutexattr_getpshared(const pthread_mutexattr_t *a, int *type);
               int pthread_mutexattr_setpshared(pthread_mutexattr_t * a, int type);
               int pthread_mutexattr_getprotocol(const pthread_mutexattr_t *a, int *type);
               int pthread_mutexattr_setprotocol(pthread_mutexattr_t *a, int type);
               int pthread_mutexattr_getprioceiling(const pthread_mutexattr_t *a, int * prio);
               int pthread_mutexattr_setprioceiling(pthread_mutexattr_t *a, int prio);
               int pthread_getconcurrency(void);
               int pthread_setconcurrency(int new_level);
               int pthread_condattr_destroy(pthread_condattr_t *a);
               int pthread_condattr_init(pthread_condattr_t *a);
               int pthread_condattr_getpshared(const pthread_condattr_t *a, int *s);
               int pthread_condattr_setpshared(pthread_condattr_t *a, int s);
               int pthread_condattr_getclock (const pthread_condattr_t *attr,
       clockid_t *clock_id);
               int pthread_condattr_setclock(pthread_condattr_t *attr,
       clockid_t clock_id);
               int pthread_barrierattr_init(void **attr);
               int pthread_barrierattr_destroy(void **attr);
               int pthread_barrierattr_setpshared(void **attr, int s);
               int pthread_barrierattr_getpshared(void **attr, int *s);
               struct _pthread_cleanup ** pthread_getclean (void);
               void * pthread_gethandle (pthread_t t);
               void * pthread_getevent (void);
               int _pthread_tryjoin (pthread_t t, void **res);
               int pthread_rwlockattr_destroy(pthread_rwlockattr_t *a);
               int pthread_rwlockattr_getpshared(pthread_rwlockattr_t *a, int *s);
               int pthread_rwlockattr_init(pthread_rwlockattr_t *a);
               int pthread_rwlockattr_setpshared(pthread_rwlockattr_t *a, int s);

typedef struct Prim Prim;
typedef struct TokRange TokRange;
typedef unsigned char uchar;
struct Prim {
 char *fnm;
 char *typ;
 char *txt;
 int lnr;
 int seq;
 int mark;
 short curly;
 short round;
 short bracket;
 short len;
 Prim *nxt;
 Prim *prv;
 short mset[4];
 Prim *mbnd[4];
 Prim *bound;
 Prim *jmp;
};
struct TokRange {
 int seq;
 int param;
 Prim *from;
 Prim *upto;
};
extern Prim *cur;
extern Prim *plst;
extern Prim *prim;
extern char *cobra_commands;
extern char *cobra_target;
extern char *cobra_texpr;
extern char json_msg[1024];
extern int json_convert(const char *);
extern void json(const char *);
extern void json_match(const char *, const char *, const char *, const Prim *, const Prim *, int);
extern void add_pattern(const char *, const char *, Prim *, Prim *, int);
extern void del_pattern(const char *, Prim *, Prim *, int);
extern char *cobra_bfnm(void);
extern char *cobra_fnm(void);
extern char *cobra_txt(void);
extern char *cobra_typ(void);
extern int cobra_lnr(void);
extern int cobra_nxt(void);
extern int cobra_prv(void);
extern int cobra_rewind(void);
extern void cobra_main(void);
extern void cobra_tag(Prim *);
extern void cobra_range(Prim *, Prim *);
extern void *emalloc(size_t, const int);
extern void lock_print(int);
extern void unlock_print(int);
extern void do_lock(const int, const int);
extern void do_unlock(const int, const int);
extern void clear_seen(void);
extern void set_links(void);
extern void ini_timers(void);
extern void start_timer(int);
extern void stop_timer(int, int, const char *);
extern size_t *hmalloc(size_t, const int, const int);
extern int ada;
extern int count;
extern int cplusplus;
extern int java;
extern int json_format;
extern int json_plus;
extern int Ncore;
extern int Nfiles;
extern int no_cpp;
extern int no_headers;
extern int no_match;
extern int no_display;
extern int p_debug;
extern int verbose;
extern int with_comments;
extern int runtimes;
extern char *progname;
extern char *backend;
typedef struct ArgList ArgList;
typedef struct Files Files;
typedef struct Stack Stack;
typedef struct Typedef Typedef;
typedef struct Match Match;
typedef struct Named Named;
typedef struct Bound Bound;
typedef struct Store Store;
struct ArgList {
 char *s;
 char *nm;
 ArgList *nxt;
};
struct Bound {
 Prim *bdef;
 Prim *ref;
 Prim *aref;
 Bound *nxt;
};
struct Files {
 int imbalance;
 char *s;
 char *pp;
 Prim *first_token;
 Prim *last_token;
 Files *nxt;
};
struct Match {
 char *msg;
 Prim *from;
 Prim *upto;
 Bound *bind;
 Match *nxt;
};
struct Named {
 char *nm;
 char *msg;
 Prim *cloned;
 Match *m;
 Named *nxt;
 int constraint;
};
struct Stack {
 const char *nm;
 int na;
 char *sa[8];
 Stack *nxt;
};
struct Store {
 char *name;
 char *text;
 Prim *bdef;
 Prim *ref;
 Prim *aref;
 Store *nxt;
};
struct Typedef {
 int level;
 Stack *lst;
 Typedef *up;
};
enum TokenStream {
 CMNT = 1,
 SRC
};
extern Named *namedset;
extern pthread_t *t_id;
extern Prim *cur;
extern Prim *plst;
extern Prim *prim;
extern char *C_BASE;
extern char *cobra_texpr;
extern char *glob_te;
extern char *scrub_caption;
extern char bvars[1024];
extern char json_msg[1024];
extern int json_plus;
extern int Ctok;
extern int Ncore;
extern int Nfiles;
extern int ada;
extern int all_headers;
extern int count;
extern int cplusplus;
extern int gui;
extern int html;
extern int java;
extern int json_format;
extern int json_plus;
extern int no_cpp;
extern int no_cpp_sticks;
extern int no_display;
extern int no_headers;
extern int no_match;
extern int nr_json;
extern int p_debug;
extern int p_matched;
extern int parse_macros;
extern int preserve;
extern int python;
extern int scrub;
extern int stream;
extern int stream_lim;
extern int stream_margin;
extern int unnumbered;
extern int verbose;
extern Files *findfile(const char *);
extern Named *findset(const char *, int);
extern int add_file(char *, int, int);
extern int c_lex(int);
extern int check_run(void);
extern int do_markups(const char *);
extern int is_pset(const char *);
extern int json_convert(const char *);
extern int listfiles(int, const char *);
extern int mkstemp(char *);
extern int sanitycheck(int);
extern size_t *hmalloc(size_t, const int, const int);
extern void *emalloc(size_t, const int);
extern void add_eof(int);
extern void add_match(Prim *, Prim *, Store *, const int, const int);
extern void add_pattern(const char *, const char *, Prim *, Prim *, int);
extern void basic_prim(const char *s, int cid);
extern void clr_matches(int);
extern void cobra_main(void);
extern void del_pattern(const char *, Prim *, Prim *, int);
extern void do_lock(const int, const int);
extern void do_unlock(const int, const int);
extern void efree(void *);
extern void ini_heap(void);
extern void ini_lock(void);
extern void ini_par(void);
extern void ini_pre(int);
extern void ini_timers(void);
extern void json_import(const char *, int);
extern void json_match(const char *, const char *, const char *, const Prim *, const Prim *, int);
extern void lock_other(int);
extern void lock_print(int);
extern void memusage(void);
extern void new_named_set(const char *);
extern void post_process(int);
extern void prep_pre(void);
extern void prune_if_zero(void);
extern void recycle_token(Prim *, Prim *);
extern void remember(const char *, int, int);
extern void set_ranges(Prim *, Prim *, int);
extern void show_line(FILE *, const char *, int, int, int, int);
extern void start_timer(int);
extern void stop_timer(int, int, const char *);
extern void strip_comments_and_renumber(int);
extern void t_lex(int);
extern void unlock_other(int);
extern void unlock_print(int);
typedef unsigned int uint;
typedef long unsigned int ulong;
typedef struct Cmd Cmd;
typedef struct Commands Commands;
typedef struct FList FList;
typedef struct FHtab FHtab;
typedef struct Function Function;
typedef struct History History;
typedef struct Lextok Lextok;
typedef struct Qual Qual;
typedef struct Script Script;
typedef Lextok *Lexptr;
struct Lextok {
 int typ;
 int val;
 int lnr;
 unsigned short tag;
 unsigned short visit;
 char *s;
 Lextok *a, *b, *c;
 Lextok *core;
 Function *f;
 Lextok *lft;
 Lextok *rgt;
};
struct FList {
 int visited;
 int marked;
 char *nm;
 char *ns;
 char *detail;
 Prim *p;
 const Prim *q;
 FList *matched;
 FList *calls;
 FList *nxt;
};
struct FHtab {
 FList **fht;
};
struct History {
 char *s;
 History *nxt;
 History *prv;
};
struct Cmd {
 char *cmd;
 char *work;
 Cmd *nxt;
};
struct Script {
 char *nm;
 ArgList *arg;
 Cmd *txt;
 Script *nxt;
};
struct Qual {
 const char *s;
 int *param;
};
struct Commands {
 char *cmd;
 void (*f)(char *, char *);
 char *explanation;
 int n;
};
struct Function {
 Lextok *nm;
 Lextok *formal;
 Lextok *body;
 int has_fsm;
 Function *nxt;
};
enum Renum { UNDEF = 0, VAL = 1, STR, PTR, STP, PRCD };
typedef enum Renum Renum;
typedef struct Rtype Rtype;
typedef struct Separate Separate;
struct Rtype {
 Renum rtyp;
 float val;
 char *s;
 Prim *ptr;
};
struct Separate {
 int Verbose;
 int P_debug;
 int Nest;
 int T_stop;
 char spacer[4096];
};
extern TokRange **tokrange;
extern char *C_TMP;
extern char *b_cmd;
extern char *cobra_commands;
extern char *cobra_target;
extern char *global_t;
extern char *yytext;
extern char CobraDot[64];
extern char FsmDot[64];
extern char ShowDot[128];
extern char ShowFsm[128];
extern int and_mode;
extern int case_insensitive;
extern int display_mode;
extern int echo;
extern int __zibra_eof;
extern int eol;
extern int global_n;
extern int inside_range;
extern int inverse;
extern int json_format;
extern int json_plus;
extern int no_caller_info;
extern int no_echo;
extern int read_stdin;
extern int runtimes;
extern int showprog;
extern int solo;
extern int stream;
extern int stream_override;
extern int lcount;
extern int tcount;
extern int tgrep;
extern int top_only;
extern int top_up;
extern int view_mode;
extern Prim *cur;
extern Prim *plst;
extern Prim *prim;
extern FHtab **flist;
extern ArgList *cl_var;
extern Bound *get_bound(void);
extern FILE *track_fd;
extern FList *find_match_str(char *);
extern Files *seenbefore(const char *, int);
extern Lextok *prep_eval(void);
extern Prim *bound_prim(const char *, int);
extern Prim *cp_pset(char *, Lextok *, int);
extern char *bound_text(const char *, int);
extern char *check_args(char *, const char *);
extern char *cobra_bfnm(void);
extern char *cobra_fnm(void);
extern char *cobra_txt(void);
extern char *cobra_typ(void);
extern char *fct_which(const Prim *);
extern char *pattern(char *);
extern char *unquoted(char *);
extern int add_stream(Prim *);
extern int cobra_lnr(void);
extern int cobra_nxt(void);
extern int cobra_prv(void);
extern int cobra_rewind(void);
extern int do_eval(const Prim *, const int);
extern int do_split(char *, const char *, const char *, Rtype *, const int);
extern int evaluate(const Prim *, const Lextok *, const int, const int);
extern int exec_prog(Prim **, int);
extern int has_stop(void);
extern int have_lock(const int);
extern int is_comments_or_source(void);
extern int matches_suppress(const Prim *, const char *);
extern int nr_marks(const int);
extern int prep_prog(FILE *);
extern int regex_match(const int, const char *);
extern int setexists(const char *);
extern int setexists(const char *s);
extern int xxparse(void);
extern uint hasher(const char *);
extern void *clear_range(void *);
extern void *fct_defs_range(void *);
extern void *nr_marks_range(void *);
extern void *restore_range(void *);
extern void *save_range(void *);
extern void Nthreads_set(int);
extern void cfg(char *from_f, char *to_f);
extern void clear_file_list(void);
extern void clear_seen(void);
extern void cobra_range(Prim *, Prim *);
extern void cobra_tag(Prim *);
extern void cobra_te(char *, int, int, int);
extern void comments_or_source(int);
extern void context(char *, char *);
extern void declarations(void);
extern void do_typedefs(int);
extern void dogrep(const char *);
extern void dp_help(void);
extern void dump_tree(Lextok *, int);
extern void eval_prog(Prim **, Lextok *, Rtype *, const int);
extern void fcg(char *from_f, char *to_f);
extern void fct_defs(void);
extern void findfunction(char *, char *);
extern void fix_imbalance(void);
extern void handle_html(void);
extern void json(const char *);
extern void list(char *, char *);
extern void list_checkers(void);
extern void list_stats(void);
extern void new_array(char *, int);
extern void noreturn(void);
extern void patterns_create(void);
extern void patterns_delete(void);
extern void patterns_display(const char *);
extern void patterns_json(char *);
extern void patterns_list(char *);
extern void patterns_rename(char *);
extern void pe_help(void);
extern void put_bound(Bound *);
extern void put_match(Match *);
extern void report_memory_use(void);
extern void reproduce(const int, const char *);
extern void rescan(void);
extern void reset_int(const int);
extern void run_bup_threads(void *(*f)(void*));
extern void run_threads(void *(*f)(void*));
extern void set_cnt(const int);
extern void set_links(void);
extern void set_operation(char *);
extern void set_ranges(Prim *, Prim *, int);
extern void set_regex(char *);
extern void set_string_type(Lextok *, char *);
extern void set_textmode(void);
extern void set_tmpname(char *, const char *, const int);
extern void setname(char *);
extern void show_error(FILE *, int);
extern void slice_set(Named *, Lextok *, int);
extern void stop_threads(void);
extern void undo_matches(void);
extern void var_links(char *, char *);
extern void what_type(FILE *, Renum);
extern void wrap_stats(void);
typedef ptrdiff_t regoff_t;
typedef struct re_pattern_buffer {
 size_t re_nsub;
 void *__opaque, *__padding[4];
 size_t __nsub2;
 char __padding2;
} regex_t;
typedef struct {
 regoff_t rm_so;
 regoff_t rm_eo;
} regmatch_t;
int regcomp(regex_t *__restrict, const char *__restrict, int);
int regexec(const regex_t *__restrict, const char *__restrict, size_t, regmatch_t *__restrict, int);
void regfree(regex_t *);
size_t regerror(int, const regex_t *__restrict, char *__restrict, size_t);

char *b_cmd;
char CobraDot[64];
char FsmDot[64];
char ShowDot[128];
char ShowFsm[128];
char *yytext;
char *global_t;
int global_n;
int inside_range;
int inverse;
int and_mode;
int display_mode;
int view_mode;
int top_only;
int top_up;
int no_caller_info;
static FILE *prog_fd;
static const char *C_MAIN = "main";
static char CobraProg[32];
static char *ScriptArg[8];
static char *dflt = "";
static char ebuf[64];
static char *global_s;
static char *prefix;
static char *suffix;
static char specialcase[2048];
static FHtab **flst[2];
static History *h_last;
static int cnt;
static int did_prep;
static int inscript;
static int NrArgs;
static int p_stop;
static int raw;
static int re_set[16];
static int source;
static int nowindow = 1;
static int clearbounds;
static regex_t rex[16];
static Script *scripts;
static Script *s_tail;
static Stack *stack;
static Stack *free_stack;
static int one_line(char *);
static void back(char *, char *);
static void contains(char *, char *);
static void clear(char *, char *);
static void ctokens(int);
static void display(char *, char *);
static void eval(char *, char *);
static void extend(char *, char *);
static void fcts(char *, char *);
static void findtype(char *, char *);
static void help(char *, char *);
static void history(char *, char *);
static void jump(char *, char *);
static void mark(char *, char *);
static void inspect(char *, char *);
static void next(char *, char *);
static void prep(char *, char *);
static void prog(FILE *);
static void readf(char *, char *);
static void xchange(char *);
static void show_scripts(char *, char *);
static void stretch(char *, char *);
static void undo(char *, char *);
static void with_eval(char *);
static Commands table[] = {
  { "mark", mark, "[q] p [p2..] mark tokens matching p (optionally followed by p2 etc)", 1 },
  { "next", next, "[p]      move marks forward one step, or to a token matching p", 1 },
  { "back", back, "[p]      move marks back one step, or to a token matching p", 1 },
  { "view", show_scripts, "         list names of known scripts", 2 },
  { "stretch", stretch, "[q] p [p2] add range from current marks upto token matching p", 1 },
  { "scripts", show_scripts, "         list names of known scripts", 2 },
  { "inspect", inspect, "fnm lnr  show the lexical tokens on this line", 1 },
  { "jump", jump, "         move marks to end of range, if specified", 1 },
  { "contains", contains, "[q] p [p2]  clear marked ranges not containing token(s)", 1 },
  { "extend", extend, "p [p2]   select those marked items followed by p [and p2]", 1 },
  { "reset", clear, "         clear marks and ranges", 1 },
  { "with", eval, "(expr)   same as m & (expr): select marks with expr non-zero", 1 },
  { "append", readf, "f.c      append f.c to data structure", 1 },
  { "history", history, "         list history of commands", 1 },
  { "list", list, "[n]      print a numbered list of marked tokens", 1 },
  { "display", display, "[n [n2]] display all or a specific marked item from list", 1 },
  { "pre", prep, "[n [n2]] like display, but show preprocessed code", 1 },
  { "symbols", var_links, "        link identifiers to likely place of declaration", 2 },
  { "undo", undo, "         undo effect of last operation on marks and ranges", 1 },
  { "ff", findfunction, "s        find the source text for function s", 2 },
  { "ft", findtype, "s        find the source text for struct s", 2 },
  { "fcg", fcg, "[s] [t]  print function call graph [from fct s] [to fct t]", 3 },
  { "fcts", fcts, "         print list of all functions defined", 3 },
  { "?", help, "[s]      print this list, or type help", 1 },
  { 0, 0, "end of list", 0 }
};
static Qual qual[] = {
  { "no", &inverse },
  { "ir", &inside_range },
  { "and", &and_mode },
  { "&", &and_mode },
  { "top", &top_only },
  { "up", &top_up },
  { 0, 0 }
};
static void
fcts(char *used1, char *unused2)
{ FList *f;
 FHtab *g;
 Prim *z;
 int n;
 static int o_caller_info = 0;
 (void) ((!!(no_cpp == 0 || no_cpp == 1)) || (_assert("no_cpp == 0 || no_cpp == 1","reference/upstream/src/cobra_lib.c",133),0));
 flist = flst[no_cpp];
 if (used1
 && strcmp(used1, "0") == 0)
 { no_caller_info = 1;
 }
 if (!flist
 || (o_caller_info == 1 && no_caller_info == 0))
 { o_caller_info = no_caller_info;
  fct_defs();
  if (!flist)
  { return;
  }
  flst[no_cpp] = flist;
 }
 g = flist[0];
 for (n = 0; n < 512; n++)
 for (f = g->fht[n]; f; f = f->nxt)
 { cnt++;
  if (verbose > 1)
  { printf("%3d %s:%d-%d: %s\n",
    cnt,
    f->p->fnm,
    f->p->lnr,
    (f->q && f->q->jmp)?f->q->jmp->lnr:f->p->lnr,
    f->detail);
  }
  z = f->p;
  if (z->jmp)
  { z = z->jmp;
   if (z->prv)
   { z->prv->mark++;
   } else
   { z->mark++;
   }
  } else
  { z->mark++;
 } }
}
static int
regstart(const int p, char *is)
{ char *s = is;
 int n;
 (void) ((!!(is && p >= 0 && p < 16)) || (_assert("is && p >= 0 && p < MAX_RE","reference/upstream/src/cobra_lib.c",182),0));
 if (re_set[p] != 0)
 { regfree(&rex[p]);
  re_set[p] = 0;
 }
 while (*s == ' ')
 { s++;
 }
 n = strlen(s) - 1;
 while (n > 0 && s[n] == ' ')
 { s[n] = '\0';
  n--;
 }
 n = regcomp(&rex[p], s, 8|1);
 if (n != 0)
 { regerror(n, &rex[p], ebuf, sizeof(ebuf));
  printf("%s\n", ebuf);
  return 0;
 }
 re_set[p] = 1;
 return 1;
}
static int
regmark(const Prim *ref, const Prim *q, const char *s, const int p)
{
 (void) ((!!(p >= 0 && p < 16)) || (_assert("p >= 0 && p < MAX_RE","reference/upstream/src/cobra_lib.c",209),0));
 if (*s == '$' && *(s+1) == '$')
 { if (ref->bound && ref->bound->seq < ref->seq)
  { return (regexec(&rex[p], ref->bound->txt, 0,0,0) == 0);
  } else
  { return (regexec(&rex[p], ref->txt, 0,0,0) == 0);
 } }
 return (regexec(&rex[p], q->txt, 0,0,0) == 0);
}
static void
regstop(void)
{ int p;
 for (p = 0; p < 16; p++)
 { if (re_set[p])
  { regfree(&rex[p]);
   re_set[p] = 0;
 } }
}
static int
apply(const Prim *ref, const Prim *q, const char *s, int unused)
{
 switch (*s) {
 case '\\':
  s++;
  break;
 case '@':
  if (strcmp(s+1, "const") == 0)
  { return (strncmp(q->typ, "const", 5) == 0);
  }
  return (strcmp(q->typ, ++s) == 0);
 case '$':
  if (*(s+1) == '$')
  { if (ref->bound && ref->bound->seq < ref->seq)
   { return (q != ref && strcmp(ref->bound->txt, q->txt) == 0);
   } else
   { return (q != ref && strcmp(q->txt, ref->txt) == 0);
  } }
  break;
 default:
  break;
 }
 return (strcmp(q->txt, s) == 0);
}
static int
r_apply(const Prim *ref, const Prim *p, char *s, const int w)
{
 if (!p)
 { return 0;
 }
 if (*s == '(')
 {
  if (did_prep == 1)
  { return do_eval(p, 0);
 } }
 (void) ((!!(w >= 0 && w < 16)) || (_assert("w >= 0 && w < MAX_RE","reference/upstream/src/cobra_lib.c",271),0));
 if (w > 1 && *s == '/' && re_set[w] == 0)
 { regstart(w, s+1);
 }
 return ((*s != '/' && apply(ref, p, s, w))
 || (*s == '/' && re_set[w] && regmark(ref, p, s, w)));
}
void
reproduce(const int seq, const char *s)
{ Prim *q = cur;
 Prim *r = cur;
 Prim *z = (cur->bound && cur->bound->seq > cur->seq)?cur->bound:cur->jmp;
 int i, n = atoi(s) + 1;
 static char src[1024];
 static char tag[1024];
 FILE *fd = track_fd ? track_fd : (__acrt_iob_func(1));
 static char totag[2];
 if (z == cur->bound)
 { strcpy(totag, "-");
 } else
 { strcpy(totag, "^");
 }
 do {
  cur = (cur)?cur->prv:0;
 } while (cur && cur != r && cur->lnr > q->lnr - n
 && strcmp(cur->fnm, q->fnm) == 0);
 if (!cur)
 { cur = prim;
 }
 r = (Prim *) 0;
 if (cur != q)
 { cur = cur->nxt;
 }
 while (cur && cur->lnr < q->lnr + n
 && !p_stop
 && strcmp(cur->fnm, q->fnm) == 0)
 {
  if (!r || r->lnr != cur->lnr)
  { if (r)
   { fprintf(fd, "%s\n", src);
    if (strchr(tag, totag[0]))
    { fprintf(fd, "%s\n", tag);
   } }
   if (cobra_texpr)
   { snprintf(src, sizeof(src), "  %3d  ", cobra_lnr());
    snprintf(tag, sizeof(tag), " ");
   } else
   { if (scrub)
    { snprintf(src, sizeof(src), "%s:%d: %.2s  ",
       cobra_fnm(), cobra_lnr(),
       (q->lnr == cur->lnr && n > 1)?"> ":"  ");
     memset(tag, ' ', strlen(src));
     tag[strlen(src)] = '\0';
    } else if (unnumbered)
    { strcpy(src, "");
     strcpy(tag, "");
    } else
    { snprintf(src, sizeof(src), "%3d: %.2s%3d  ", seq,
       (q->lnr == cur->lnr && n > 1)?"> ":"  ",
       cobra_lnr());
     snprintf(tag, sizeof(tag), "%3d: ", seq);
     if (!tgrep)
     { fprintf(fd, "\n");
     }
     for (i = 5; i < strlen(src); i++)
     { tag[i] = ' ';
     }
     tag[i] = '\0';
   } }
   r = cur;
  }
  if (strlen(src) + strlen(cobra_txt()) + 1 < sizeof(src))
  { strcat(src, cobra_txt());
   strcat(src, " ");
   for (i = 0; i < strlen(cobra_txt()); i++)
   { if (cur->mark)
    { strcat(tag, ".");
    } else if ((cur > q && cur <= z))
    { strcat(tag, totag);
    } else
    { strcat(tag, " ");
   } }
   strcat(tag, " ");
  }
  cur = (cur)?cur->nxt:0;
 }
 fprintf(fd, "%s\n", src);
 if (strchr(tag, totag[0])
 || strchr(tag, '.'))
 { fprintf(fd, "%s\n", tag);
 }
 cur = q;
}
static int
same_level(const Prim *a, const Prim *b)
{
 if (strcmp(a->txt, "{") == 0)
 { if (strcmp(b->txt, "}") != 0)
  { return (a->curly == b->curly-1);
  }
  return (a->curly == b->curly);
 }
 if (strcmp(a->txt, "(") == 0)
 { if (strcmp(b->txt, ")") != 0)
  { return (a->round == b->round-1);
  }
  return (a->round == b->round);
 }
 if (strcmp(a->txt, "[") == 0)
 { if (strcmp(b->txt, "]") != 0)
  { return (a->bracket == b->bracket-1);
  }
  return (a->bracket == b->bracket);
 }
 return (a->curly == b->curly);
}
static int
one_up(const Prim *a, const Prim *b)
{
 if (strcmp(a->txt, "{") == 0)
 { return (a->curly == b->curly + 1);
 }
 if (strcmp(a->txt, "(") == 0)
 { return (a->round == b->round + 1);
 }
 if (strcmp(a->txt, "[") == 0)
 { return (a->bracket == b->bracket + 1);
 }
 return (a->curly == b->curly + 1);
}
static void
add_history(const char *s)
{ History *h;
 if (h_last
 && strcmp(h_last->s, s) == 0)
 { return;
 }
 h = (History *) emalloc(sizeof(History), 45);
 h->s = (char *) emalloc(strlen(s)+1, 46);
 strcpy(h->s, s);
 if (h_last)
 { h_last->nxt = h;
 }
 h->prv = h_last;
 h_last = h;
}
static void
rev_print(const History *h)
{
 if (h)
 { rev_print(h->prv);
  printf("%3d: %s\n", ++cnt, h->s);
 }
}
static char *
nextarg(char *in)
{ int i, n;
 if (*in == '\0')
 { return in;
 }
 while (!isspace((uchar) *in) && *in != '\0')
 { if (*in == '\\'
  && *(in+1) != '\0')
  { in++;
  }
  in++;
 }
 while (isspace((uchar) *in))
 { *in++ = '\0';
 }
 for (i = 0; qual[i].s; i++)
 { n = strlen(qual[i].s);
  (void) ((!!(n < 2048)) || (_assert("n < MAXYYTEXT","reference/upstream/src/cobra_lib.c",481),0));
  if (strncmp(in, qual[i].s, n) == 0
  && (isspace((uchar) in[n]) || in[n] == '\0'))
  { *qual[i].param = 1;
   return nextarg(in);
 } }
 return in;
}
static const char *
skipwhite(const char *c)
{
 while (isspace((uchar) *c))
 { c++;
 }
 return c;
}
static char *
trimline(char *buf)
{ char *c;
 if (!prog_fd)
 { if (((c = strchr(buf, '#')) != ((void*)0)
  && c > buf && isspace((uchar) *(c-1)))
  || ((c = strrchr(buf, '#')) != ((void*)0)
  && c > buf && isspace((uchar) *(c-1)))
  || (c = strchr(buf, '\n')) != ((void*)0))
  { do {
    *c-- = '\0';
   } while (c >= buf && isspace((uchar) *c));
 } }
 return (char *) skipwhite(buf);
}
static void *
backup_range(void *arg)
{ Prim *q;
 TokRange *r;
 int e, n, *i = (int *) arg;
 if (verbose == 1)
 { printf("i=%d from %d upto %d (%p -- %p)\n",
   *i, tokrange[*i]->from->seq, tokrange[*i]->upto->seq,
   (void *) tokrange[*i]->from, (void *) tokrange[*i]->upto);
  (void) ((!!(*i >= 0 && *i < Ncore && tokrange[*i])) || (_assert("*i >= 0 && *i < Ncore && tokrange[*i]","reference/upstream/src/cobra_lib.c",533),0));
  (void) ((!!(tokrange[*i]->from && tokrange[*i]->upto)) || (_assert("tokrange[*i]->from && tokrange[*i]->upto","reference/upstream/src/cobra_lib.c",534),0));
 }
 n = global_n;
 r = tokrange[*i];
 if (r && r->from && r->upto)
 { e = r->upto?r->upto->seq:plst->seq;
  for (q = r->from; q && q->seq <= e; q = q->nxt)
  { q->mset[n] = (short) q->mark;
   q->mbnd[n] = q->bound;
 } }
 return ((void*)0);
}
static void
backup(int n)
{
 (void) ((!!(n >= 0 && n < 4)) || (_assert("n >= 0 && n < 4","reference/upstream/src/cobra_lib.c",553),0));
 if (Ncore == 1)
 { for (cur = prim; cur; cur = cur->nxt)
  { cur->mset[n] = (short) cur->mark;
   cur->mbnd[n] = cur->bound;
  }
 } else
 { global_n = n;
  run_threads(backup_range);
 }
}
void *
save_range(void *arg)
{ int *i = (int *) arg;
 Prim *r, *from, *upto;
 int n, local_cnt = 0;
 char *t = global_t;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 n = global_n;
 if (*t == '|')
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mark && !r->mset[n])
   { r->mset[n] = (short) r->mark;
    local_cnt++;
    if (r->bound)
    { r->mbnd[n] = r->bound;
  } } }
 } else if (*t == '&')
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mset[n])
   { if (!r->mark)
    { r->mset[n] = 0;
     r->mbnd[n] = (Prim *) 0;
    } else
    { local_cnt++;
  } } }
 } else if (*t == '^')
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mset[n])
   { if (r->mark)
    { r->mset[n] = 0;
     r->mbnd[n] = (Prim *) 0;
    } else
    { local_cnt++;
  } } }
 } else
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { r->mset[n] = (short) r->mark;
   r->mbnd[n] = r->bound;
   if (r->mark)
   { local_cnt++;
 } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static int
save(const char *s, const char *t)
{ const char *tmp;
 int n;
 if (*s)
 { switch (*s) {
  case '&':
  case '|':
  case '^':
   tmp = t;
   t = s;
   s = tmp;
   break;
  default:
   break;
 } }
 if (!*s || !isdigit((uchar) *s))
 { printf("invalid command - save n or >n with n: 1..3\n");
  return 0;
 }
 n = atoi(s);
 if (n < 1 || n > 3)
 { printf("invalid set - save 1..3\n");
  return 0;
 }
 global_t = (char *) t;
 global_n = n;
 run_threads(save_range);
 return cnt;
}
void *
clear_range(void *arg)
{ Prim *q;
 TokRange *z;
 int *i = (int *) arg;
 z = tokrange[*i];
 if (verbose == 1)
 { (void) ((!!(*i >= 0 && *i < Ncore && z)) || (_assert("*i >= 0 && *i < Ncore && z","reference/upstream/src/cobra_lib.c",663),0));
  (void) ((!!(z->from && z->upto)) || (_assert("z->from && z->upto","reference/upstream/src/cobra_lib.c",664),0));
  printf("core %d: from %d upto %d (%p -- %p)\n",
   *i, z->from->seq, z->upto->seq,
   (void *) z->from, (void *) z->upto);
 }
 for (q = tokrange[*i]->from; q && q->seq <= tokrange[*i]->upto->seq; q = q->nxt)
 { q->mset[0] = (short) q->mark;
  q->mark = 0;
  if (clearbounds)
  { q->mbnd[0] = q->bound;
   q->bound = 0;
 } }
 return ((void*)0);
}
static void
clear(char *f, char *unused)
{
 if (strcmp(f, "all") == 0)
 { clearbounds = 1;
  clear_seen();
 }
 run_threads(clear_range);
 clr_matches(0);
 cnt = clearbounds = 0;
}
void *
restore_range(void *arg)
{ int *i = (int *) arg;
 Prim *r, *from, *upto;
 int n, local_cnt = 0;
 char *t = global_t;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 n = global_n;
 if (*t == '|')
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (!r->mark && r->mset[n])
   { r->mark = (int) r->mset[n];
    local_cnt++;
    if (r->mbnd[n])
    { r->bound = r->mbnd[n];
  } } }
 } else if (*t == '&')
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mark)
   { if (!r->mset[n])
    { r->mark = 0;
     r->bound = (Prim *) 0;
    } else
    { local_cnt++;
  } } }
 } else if (*t == '^')
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mark)
   { if (r->mset[n])
    { r->mark = 0;
     r->bound = (Prim *) 0;
    } else
    { local_cnt++;
  } } }
 } else
 {
  for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { r->mark = (int) r->mset[n];
   r->bound = r->mbnd[n];
   if (r->mark)
   { local_cnt++;
 } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static int
restore(const char *s, const char *t)
{ const char *tmp;
 int n;
 if (*s)
 { switch (*s) {
  case '&':
  case '|':
  case '^':
   tmp = t;
   t = s;
   s = tmp;
   break;
  default:
   break;
 } }
 if (!*s || !isdigit((uchar) *s))
 { printf("invalid command - restore n or <n with n: 1..3\n");
  return 0;
 }
 n = atoi(s);
 if (n < 1 || n > 3)
 { printf("invalid set - restore 1..3\n");
  return 0;
 }
 global_t = (char *) t;
 global_n = n;
 run_threads(restore_range);
 return cnt;
}
static int
push_stack(const char *s)
{ Stack *t;
 int i;
 for (t = stack; t; t = t->nxt)
 { if (t->nm == s)
  { fprintf((__acrt_iob_func(2)), "error: script is recursive %s\n", s);
   return 0;
 } }
 if (free_stack)
 { t = free_stack;
  free_stack = free_stack->nxt;
 } else
 { t = (Stack *) emalloc(sizeof(Stack), 47);
 }
 t->nm = s;
 t->nxt = stack;
 t->na = NrArgs;
 for (i = 0; i < NrArgs; i++)
 { t->sa[i] = ScriptArg[i];
 }
 stack = t;
 return 1;
}
static int
pop_stack(const char *s)
{ Stack *t = stack;
 int i;
 if (!t || t->nm != s)
 { fprintf((__acrt_iob_func(2)), "error: stack error %s - %s\n",
   s, t?t->nm:"");
  return 0;
 }
 stack = stack->nxt;
 NrArgs = t->na;
 for (i = 0; i < NrArgs; i++)
 { ScriptArg[i] = t->sa[i];
 }
 t->nxt = free_stack;
 free_stack = t;
 return 1;
}
static void *
findtype_range(void *arg)
{ int *i = (int *) arg;
 Prim *q, *r, *from, *upto;
 char *s = global_s;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (r->round > 0
  || r->bracket > 0
  || strcmp(r->txt, "struct") != 0
  || strcmp(r->nxt->txt, s) != 0)
  { continue;
  }
  for (q = r->nxt; q; q = q->nxt)
  { if (strcmp(q->txt, ";") == 0)
   {
    break;
   }
   if (strcmp(q->txt, "{") == 0)
   { for (r = q; r; r = r->nxt)
    { r->mark = 1;
     if (r == q->jmp)
     { break;
    } }
    local_cnt++;
    break;
 } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
void
run_threads(void *(*f)(void*))
{ int i;
 if (tokrange == ((void*)0))
 { fprintf((__acrt_iob_func(2)), "error: no tokens\n");
  return;
 }
 if (Ncore == 1)
 { i = 0;
  start_timer(0);
  (void) f((void *)&i);
  stop_timer(0, 0, "A");
  cnt = tokrange[0]->param;
 } else
 { for (i = 0; i < Ncore; i++)
  { start_timer(i);
   tokrange[i]->param = 0;
   (void) pthread_create(&t_id[i], 0, f,
    (void *) &(tokrange[i]->seq));
  }
  for (i = cnt = 0; i < Ncore; i++)
  { (void) pthread_join(t_id[i], 0);
   stop_timer(i, 0, "B");
   cnt += tokrange[i]->param;
 } }
}
void
run_bup_threads(void *(*f)(void*))
{
 if (!read_stdin)
 { if (verbose>1)
  { printf("backup\n");
  }
  backup(0);
  if (verbose>1)
  { printf("prog\n");
 } }
 run_threads(f);
 regstop();
 if (verbose>1)
 { printf("---\n");
 }
}
static void
findtype(char *s, char *t)
{
 global_s = s;
 global_t = t;
 run_bup_threads(findtype_range);
}
static void
browse(char *s, char *t)
{ static Files *f = (Files *) 0;
 static int floc = 1;
 static char *lastcall = (char *) 0;
 int n = 1;
 if (isdigit((uchar) *t))
 { n = atoi(t);
 } else if (isdigit((uchar) *s))
 { n = atoi(s);
  s = t;
 }
 if (strlen(s) > 0)
 { f = seenbefore(s, 1);
  floc = n;
 } else if (n > 1)
 { floc = n;
 } else
 { floc += 21;
 }
 if (!f)
 { printf("no such file '%s'\n", s);
  return;
 }
 cur = f->first_token;
 if (strlen(f->s) > 0
 && (!lastcall || strcmp(lastcall, f->s) != 0))
 { lastcall = (char *) emalloc(strlen(f->s)+1, 48);
  strcpy(lastcall, f->s);
  s = f->s;
 } else if (strlen(s) == 0 || strlen(f->s) == 0)
 { s = lastcall;
 }
 show_line((__acrt_iob_func(1)), s, 0, floc, floc+20, 1);
}
static ArgList *
parse_args(const char *s)
{ ArgList *a = ((void*)0), *t, *last=0;
 int i;
 char b[1024];
 s = skipwhite(s);
 while (strlen(s) > 0)
 { t = (ArgList *) emalloc(sizeof(ArgList), 49);
  for (i = 0; (isalnum((uchar) *s) || *s == '_') && i < sizeof(b)-1; i++)
  { b[i] = *s++;
  }
  b[i] = '\0';
  t->nm = emalloc(strlen(b) + 1, 50);
  strcpy(t->nm, b);
  if (!a)
  { a = t;
  } else
  { last->nxt = t;
  }
  last = t;
  s = skipwhite(s);
  if (*s != '\0')
  { if (*s != ',')
   { fprintf((__acrt_iob_func(2)), "error: expecting ',' saw: '%c'\n", *s);
    break;
   }
   s = skipwhite(s+1);
 } }
 return a;
}
static void
show_scripts(char *unused1, char *unused2)
{ Script *s;
 ArgList *a;
 int n;
 for (s = scripts; s; s = s->nxt)
 { printf(" %s", s->nm);
  n = 0;
  for (a = s->arg; a; a = a->nxt)
  { if (n++ > 0)
   { printf(", ");
   } else
   { printf("(");
   }
   printf("%s", a->nm);
  }
  printf("%s", (n>0)?")\n":"\n");
 }
}
static int
one_script(FILE *fd, const char *nm, char *buf, const int sz)
{ Script *s;
 Cmd *x, *last = 0;
 char *c;
 c = strchr(nm, '(');
 if (c != ((void*)0))
 { *c = '\0';
 }
 for (s = scripts; s; s = s->nxt)
 { if (strcmp(s->nm, nm) == 0)
  { break;
 } }
 if (!s)
 { s = (Script *) emalloc(sizeof(Script), 51);
  if (!scripts)
  { scripts = s_tail = s;
  } else
  { s_tail->nxt = s;
   s_tail = s;
 } }
 s->nm = (char *) emalloc(strlen(nm)+1, 52);
 strcpy(s->nm, nm);
 if (c != ((void*)0))
 { *c = '(';
 }
 c = strchr(buf, '#');
 if (c != ((void*)0) && (c == buf || *(c-1) != '\\'))
 { *c = '\0';
 }
 c = strchr(buf, '(');
 if (c != ((void*)0))
 { char *d;
  d = strchr(c, ')');
  if (d == ((void*)0))
  { fprintf((__acrt_iob_func(2)), "error: missing ')' in '%s'\n", buf);
  } else
  { *d = '\0';
   if (d > c+1)
   { s->arg = parse_args(c+1);
   }
 } }
 while (fgets(buf, sz, fd))
 { if (strncmp(buf, "def", 3) == 0)
  { return 1;
  }
  if (strncmp(buf, "end", 3) == 0)
  { strcpy(buf, "");
   return 1;
  }
  c = buf;
  x = (Cmd *) emalloc(sizeof(Cmd), 53);
  x->cmd = (char *) emalloc(strlen(c)+1, 54);
  strcpy(x->cmd, c);
  x->work = (char *) emalloc(strlen(c)+1, 55);
  strcpy(x->work, "");
  if (last)
  { last->nxt = x;
   last = x;
  } else
  { s->txt = x;
   last = x;
 } }
 return 0;
}
static void
check_list(ArgList *lst, char *c, char *s, int len)
{ ArgList *n;
 int cntr = len;
 while (strlen(c) > 0)
 { for (n = lst; n; n = n->nxt)
  { if (strncmp(c, n->nm, strlen(n->nm)) == 0
   && !isalnum((uchar) c[strlen(n->nm)])
   && c[strlen(n->nm)] != '_')
   {
    if (n->s && strlen(n->s) > 0)
    { snprintf(s, len, "%s", n->s);
     s += strlen(n->s);
     len -= strlen(n->s);
    }
    c += strlen(n->nm);
    break;
  } }
  if (!n)
  { do {
    if (cntr-- <= 0)
    { *s = '\0';
     strcat(s, c);
     return;
    }
    *s++ = *c++;
   } while (isalnum((uchar) *(c-1)) || *(c-1) == '_');
 } }
 *s = '\0';
}
static int
cnt_delta(ArgList *lst, const char *c, int *len)
{ ArgList *n;
 const char *s, *t;
 int hit = 0;
 for (n = lst; n; n = n->nxt)
 { s = c;
  while ((t = strstr(s, n->nm)) != ((void*)0))
  { if (!n->s)
   { *len += 2 - strlen(n->nm);
   } else
   { *len += strlen(n->s) - strlen(n->nm);
   }
   s = t + strlen(n->nm);
   hit++;
 } }
 return hit;
}
static char *
replace_args(char *c, ArgList *a)
{ char *s, *t;
 int len = strlen(c)+1;
 int len2 = len;
 if (cnt_delta(cl_var, c, &len) +
     cnt_delta(a, c, &len2) == 0)
 { s = (char *) emalloc(len * sizeof(char), 56);
  strcpy(s, c);
  return s;
 }
 if (len2 > len)
 { len = len2;
 }
 (void) ((!!(len > 0)) || (_assert("len > 0","reference/upstream/src/cobra_lib.c",1174),0));
 s = t = (char *) emalloc(len * sizeof(char), 57);
 if (cl_var != ((void*)0))
 { check_list(cl_var, c, s, len);
  c = s;
  s = t = (char *) emalloc(len * sizeof(char), 58);
 }
 check_list(a, c, s, len);
 return t;
}
static void
do_script(char *fnd, char *a, char *b)
{ Script *s;
 ArgList *x;
 Cmd *c;
 char *n;
 char *f = (char *) skipwhite(fnd);
 char *z;
 int i;
 if (!scripts)
 { printf("no such command: '%s' (no scripts defined)\n", f);
  return;
 }
 i = strlen(fnd)+strlen(a)+strlen(b)+3;
 z = (char *) emalloc(i*sizeof(char), 59);
 snprintf(z, i, "%s %s %s", f, a, b);
 if ((n = strchr(z, '(')) != ((void*)0))
 { *n++ = ' ';
  while ((f = strchr(n, ',')) != ((void*)0))
  { *f++ = ' ';
   n = f;
  }
  if ((n = strchr(n, ')')) != ((void*)0))
  { *n = '\0';
 } }
 f = z;
 if (!push_stack(f))
 { return;
 }
 n = f;
 for (NrArgs = 0; NrArgs < 8; NrArgs++)
 { ScriptArg[NrArgs] = nextarg(n);
  if (strlen(ScriptArg[NrArgs]) == 0)
  { break;
  }
  n = ScriptArg[NrArgs];
 }
 n = nextarg(n);
 if (NrArgs >= 8 && strlen(n) > 0)
 { fprintf((__acrt_iob_func(2)), "error: max nr of script args is %d (ignoring: '%s')\n",
   8, n);
 }
 inscript++;
 for (s = scripts; s; s = s->nxt)
 { if (strcmp(s->nm, f) == 0)
  { if (echo || verbose == 1)
   { printf(":%s\n", s->nm);
   }
   for (i = 0, x = s->arg; x; i++)
   { x = x->nxt;
   }
   if (i != NrArgs)
   { fprintf((__acrt_iob_func(2)), "error: '%s' takes %d arguments, saw %d\n",
     f, i, NrArgs);
    break;
   }
   for (i = 0, x = s->arg; i < NrArgs; i++)
   { x->s = ScriptArg[i];
    x = x->nxt;
   }
   for ( ; x; x = x->nxt)
   { x->s = "";
   }
   for (c = s->txt; c; c = c->nxt)
   { if (!no_match)
    { printf("\t%s", c->cmd);
    }
    c->work = replace_args(c->cmd, s->arg);
    (void) one_line(trimline(c->work));
   }
   break;
 } }
 inscript--;
 if (!pop_stack(f))
 { return;
 }
 if (!s)
 { printf("no such command: '%s'\n", f);
 }
}
static int
try_read(const char *s)
{ FILE *fd;
 char *c, buf[1024];
 char a[1024], b[1024];
 int n;
 if ((fd = fopen(s, "r")) == ((void*)0))
 { return 0;
 }
 if (strchr(s, '/') && !no_match && verbose)
 { printf("reading: %s\n", s);
 }
 while (fgets(buf, sizeof(buf), fd))
 {
 __zibra_label("nxt"); c = trimline(buf);
  if (strlen(c) == 0)
  { continue;
  } else if (strncmp(c, "quiet on", strlen("quiet on")) == 0)
  { no_match = 1;
  } else if (strncmp(c, "quiet off", strlen("quiet off")) == 0)
  { no_match = 0;
  } else if (strncmp(c, "def", 3) == 0)
  { c = (char *) skipwhite(c+3);
   n = sscanf(c, "%s %s", a, b);
   if (n <= 0 || n > 2)
   { fprintf((__acrt_iob_func(2)), "error: bad format for 'def:' '%s'\n", buf);
    strcpy(a, "none");
   }
   if (!no_match && n > 0)
   { printf("script '%s'", a);
    if (n == 2 && strstr(b, "-n") && !no_cpp)
    { printf("\trequires -n");
    }
    printf("\n");
   }
   if (one_script(fd, a, buf, sizeof(buf)))
   { __zibra_goto("nxt");
   }
  } else
  { if (!one_line(c))
   { fflush((__acrt_iob_func(1)));
    break;
 } } }
 fclose(fd);
 return 1;
}
static void
read_scripts(void)
{ char *buf;
 int n;
 if (!cobra_target)
 { return;
 }
 if (try_read(cobra_target))
 { return;
 }
 n = strlen(C_BASE) + 1 +
  strlen(cobra_target) + 1 +
  strlen(C_MAIN) +
  strlen(".cobra") + 1;
 buf = (char *) emalloc(n*sizeof(char), 60);
 snprintf(buf, n, "%s/%s", C_BASE, cobra_target);
 if (strstr(cobra_target, ".cobra") == ((void*)0)
 && strstr(cobra_target, ".def") == ((void*)0))
 { strcat(buf, ".cobra");
 }
 if (!try_read(buf))
 {
  snprintf(buf, n, "%s/%s/%s",
   C_BASE, C_MAIN, cobra_target);
  if (strstr(cobra_target, ".cobra") == ((void*)0)
  && strstr(cobra_target, ".def") == ((void*)0))
  { strcat(buf, ".cobra");
  }
  if (!try_read(buf))
  { printf("cobra: cannot find '%s'\n", cobra_target);
 } }
 efree(buf);
}
static void
addscriptfile(char *bc)
{ char *oprim = cobra_target;
 cobra_target = nextarg(bc);
 read_scripts();
 cobra_target = oprim;
}
static void
set_default(char *d)
{
 if (strlen(d) < 2048)
 { dflt = (char *) emalloc(strlen(d)+1, 61);
  strcpy(dflt, d);
 } else
 { printf("default command too long: %s\n", d);
 }
}
static int
prep_print(char *s)
{ char *t;
 while (*s && !isspace((uchar) *s))
 { s++;
 }
 s = (char *) skipwhite(s);
 if (*s == '"')
 { t = ++s;
  while (*t)
  { if (*t == '\\')
   { *t = ' ';
   }
   if (*t++ == '"')
   { break;
  } }
  if (*(t-1) != '"')
  { fprintf((__acrt_iob_func(2)), "error: missing closing double-quote\n");
   return 0;
  }
  *(t-1) = '\0';
  prefix = s;
  suffix = t;
 } else
 { prefix = t = s;
  while (*t && !isspace((uchar) *t))
  { t++;
  }
  if (isspace((uchar) *t))
  { *t++ = '\0';
  }
  suffix = (char *) skipwhite(t);
 }
 return 1;
}
typedef struct Map Map;
struct Map {
 char *txt;
 char *typ;
 Map *nxt;
};
static Map *remap[256];
static void *
map_range(void *arg)
{ int *i = (int *) arg;
 Prim *r, *from, *upto;
 int h, local_cnt = 0;
 Map *m;
 char *ptr;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { h = 0;
  ptr = r->txt;
  while (*ptr != '\0')
  { h += (int) *ptr++;
  }
  for (m = remap[h&255]; m; m = m->nxt)
  { if (strcmp(m->txt, r->txt) == 0)
   { r->typ = m->typ;
    local_cnt++;
 } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
load_map(char *s)
{ FILE *fd;
 char buf[1024];
 char a[1024], b[1024], *ptr;
 int h;
 if ((fd = fopen(s, "r")) == ((void*)0))
 { int formatted_file_name = strlen(s) + strlen(C_BASE) + 2;
  if (formatted_file_name < sizeof(a))
  { snprintf(a, sizeof(a), "%s/%s", C_BASE, s);
   fd = fopen(a, "r");
  } else
  { fprintf((__acrt_iob_func(2)), "error: name too long '%s/%s'\n", C_BASE, s);
  }
  if (fd == ((void*)0))
  { fprintf((__acrt_iob_func(2)), "error: no such file '%s'\n", s);
   return;
 } }
 while (fgets(buf, sizeof(buf), fd))
 { if (sscanf(buf, "%s %s", a, b) != 2)
  { fprintf((__acrt_iob_func(2)), "error: bad map input '%s'\n", buf);
   break;
  }
  h = 0;
  ptr = a;
  while (*ptr != '\0')
  { h += (int) *ptr++;
  }
  Map *m = (Map *) emalloc(sizeof(Map), 62);
  m->txt = (char *) emalloc(strlen(a)+1, 63);
  strcpy(m->txt, a);
  m->typ = (char *) emalloc(strlen(b)+1, 64);
  strcpy(m->typ, b);
  m->nxt = remap[h&255];
  remap[h&255] = m;
 }
 fclose(fd);
 run_threads(map_range);
}
static int
starts_with_qualifier(const char *s)
{ int i, n;
 for (i = 0; s && qual[i].s; i++)
 { n = strlen(qual[i].s);
  if (strncmp(s, qual[i].s, n) == 0
  && isspace((uchar) s[n]))
  { return 1;
 } }
 return 0;
}
static char *
check_for_setname(char *s)
{ char *t = s;
 static int NN = 1;
 static char NM[16];
 if (isalpha((uchar) *t))
 { do {
   t++;
  } while (isalnum((uchar) *t) || *t == '_');
  if (*t == ':')
  { if (*(t+1) == ' ' || *(t+1) == '\t')
   { *t++ = '\0';
    setname(s);
    return t;
   }
 } }
 if (!cobra_commands)
 { sprintf(NM, "SN%d", NN++);
  setname(NM);
 } else
 { setname("");
 }
 return s;
}
static char *
check_qualifiers(char *s)
{ int i, n;
 if (!s || *s == '\0')
 { return s;
 }
 s = (char *) skipwhite(s);
 if (*s == '\\')
 { if (starts_with_qualifier(s+1))
  { return (s+1);
  } else
  { return s;
 } }
 s = check_for_setname(s);
 for (i = 0; s && qual[i].s; i++)
 { n = strlen(qual[i].s);
  if (strncmp(s, qual[i].s, n) == 0
  && isspace((uchar) s[n]))
  { *qual[i].param = 1;
   s = check_qualifiers(s+n);
 } }
 if (s
 && (inside_range
 || top_up))
 { fprintf((__acrt_iob_func(2)), "error: no support for ir or top in this context\n");
  return ((void*)0);
 }
 if (s && and_mode && inverse)
 { fprintf((__acrt_iob_func(2)), "error: cannot combine & and no\n");
  return ((void*)0);
 }
 return s;
}
static void
popup_window(const char *fnm, const int lnr)
{ char buf[1024];
 static int warned = 0;
 if ((strlen("window.tcl")
    + strlen(fnm) + 8 + 6) < sizeof(buf))
 { snprintf(buf, sizeof(buf), "window.tcl %s %d &",
   fnm, lnr);
  if (system(buf) != 0 && !warned)
  { printf("command '%s' failed\n", buf);
   warned++;
  }
 } else
 { fprintf((__acrt_iob_func(2)), "error: filename '%s' too long\n", fnm);
 }
}
static void
set_ncore(int n)
{
 if (n < 1)
 { printf("ncore cannot be %d\n", n);
  return;
 }
 if (n == Ncore)
 { ctokens(0);
  return;
 }
 if (solo)
 { int w = 1;
  cur = prim;
  while (cur->nxt && w < n)
  { w++;
   cur = cur->nxt;
  }
  if (cur->nxt)
  { cur->nxt = ((void*)0);
  } else
  { while (cur != ((void*)0) && w < n)
   { cur->nxt = (Prim *) hmalloc(sizeof(Prim), 0, 0);
    cur->nxt->txt = cur->typ = cur->fnm = "";
    cur->nxt->seq = w;
    cur->nxt->prv = cur;
    cur = cur->nxt;
    w++;
  } }
  plst = cur;
  cur = prim;
  count = n;
 }
 Nthreads_set(n);
 ctokens(1);
 ini_lock();
 ini_heap();
 ini_timers();
}
static void
ps_help(void)
{
 printf("ps caption n message	# add (or replace) a caption to an existing pattern set 'n'\n");
 printf("ps convert n		# convert a pattern set 'n' into basic token markings\n");
 printf("ps create n		# convert basic token markings into a pattern set named 'n'\n");
 printf("ps delete n		# delete pattern set 'n'\n");
 printf("ps list [n]		# list a specific or all pattern sets, and their membership\n");
 printf("ps rename n newname	# renames an existing pattern set n to newname\n");
 printf("ps json	n		# show matches from set n in json format\n");
 printf("ps n1 = n2 & n3         # define n1 as the intersection of n2 and n3\n");
 printf("ps n1 = n2 + n3         # define n1 as the union of n2 and n3\n");
 printf("ps n1 = n2 - n3         # define n1 as the difference of n2 and n3\n");
 printf("ps n1 = n2 * n3         # matches in n2 that contain at least one match in n3\n");
 printf("ps n1 = n2 m n3         # matches where the start of n3 meets the end of n2\n");
 printf("ps n1 = n2 < n3         # matches in n2 that precede those in n3\n");
 printf("ps n1 = n2 > n3         # matches in n2 that follow those in n3\n");
 printf("ps n1 = n2 with (expr)	# define n1 as the subset of n2 with only matches that comply with the token expression\n");
 printf("ps n1 = n2 with \"constraint\"	# define n1 as the subset of n2 with only matches that contain the string 'constraint'\n");
 printf("ps help			# print this message\n");
}
static void
patterns_caption(char *s)
{ Named *x;
 char *t = s;
 while (*t != '\0' && !isspace((int) *t))
 { t++;
 }
 if (!isspace((int) *t))
 { fprintf((__acrt_iob_func(2)), "error: bad format\n");
  return;
 }
 *t = '\0';
 x = findset(s, 0);
 if (!x)
 { if ((!json_format && !no_display && !no_match) && verbose)
  { fprintf((__acrt_iob_func(2)), "warning: no such set '%s'\n", s);
  }
  return;
 }
 t++;
 if (!x->msg
 || strlen(x->msg) < strlen(t))
 { x->msg = (char *) emalloc(strlen(t)+1, 100);
 }
 strcpy(x->msg, t);
}
static int
pre_scan(char *bc)
{ char *a, *b;
 if (prog_fd)
 { if ((a = strstr(bc, "%}")) != ((void*)0))
  { *a = ' ';
   fprintf(prog_fd, "%s\n", bc);
 __zibra_label("L"); fclose(prog_fd);
   if ((prog_fd = fopen(CobraProg, "r")) == ((void*)0))
   { printf("cannot open %s\n", CobraProg);
    return 1;
   }
   prog(prog_fd);
   fclose(prog_fd);
   prog_fd = ((void*)0);
   if (preserve && !showprog)
   { printf("wrote: %s\n", CobraProg);
   }
  } else
  { fprintf(prog_fd, "%s\n", bc);
  }
  return 1;
 }
 switch (*bc) {
 case 'i':
  if (strncmp(bc, "import", strlen("import")) == 0)
  { bc += strlen("import") - 1;
   bc--;
  } else
  { break;
  }
 case '.':
  addscriptfile(++bc);
  return 1;
 case ':':
  do_script(++bc, "", "");
  return 1;
 case '!':
  { char *c = check_args(bc+1, C_BASE);
   if (!c || system(c) < 0)
   { printf("error\n");
  } }
  return 1;
 case '%':
  if (*(bc+1) != '{')
  { break;
  }
  if ((prog_fd = fopen(CobraProg, "w")) == ((void*)0))
  { printf("cannot create %s\n", CobraProg);
   return 1;
  }
  a = strstr(bc+1, "%}");
  if (a != ((void*)0))
  { *a = '\0';
   fprintf(prog_fd, "%s\n}\n", bc+1);
   __zibra_goto("L");
  } else
  { fprintf(prog_fd, "%s\n", bc+1);
  }
  return 1;
 case 's':
  if (strncmp(bc, "save ", strlen("save ")) == 0)
  { bc += strlen("save") - 1;
   while (isspace((uchar) *bc))
   { bc++;
   }
   bc--;
  } else if (strncmp(bc, "setlinks", strlen("setlinks")) == 0)
  { set_links();
   return 1;
  } else if (strncmp(bc, "seed ", 5) == 0)
  { a = nextarg(bc);
   json_import(a, 0);
   return 1;
  } else if (strncmp(bc, "source", 6) == 0)
  { comments_or_source(0);
   cur = prim;
   return 1;
  } else if (strncmp(bc, "stream", 6) == 0)
  { char *qtr;
   if (!read_stdin)
   { printf("stream command ignored in non-streaming mode\n");
    return 1;
   }
   if ((qtr = strstr(bc, "mode=")) != ((void*)0))
   { qtr += 5;
    if (strncmp(qtr, "text", 4) != 0)
    { printf("mode: unrecognized setting\n");
    } else
    { set_textmode();
   } }
   if ((qtr = strstr(bc, "limit=")) != ((void*)0))
   { qtr += 6;
    stream_lim = atoi(qtr);
    printf("stream limit: %d lines\n", stream_lim);
   }
   if ((qtr = strstr(bc, "margin=")) != ((void*)0))
   { qtr += 7;
    stream_margin = atoi(qtr);
    printf("stream margin: %d lines\n", stream_margin);
   }
   return 1;
  } else
  { break;
  }
 case '>':
  bc++;
  switch (*bc) {
  case '*':
  case '&': b = "&"; bc++; break;
  case '+':
  case '|': b = "|"; bc++; break;
  case '-':
  case '^': b = "^"; bc++; break;
  case '=': bc++;
  default: b = "="; break;
  }
  if (isdigit((uchar) *bc))
  { a = bc;
  } else
  { a = nextarg(bc);
  }
  (void) save(a, b);
  return 1;
 case 't':
  if (strncmp(bc, "terse", 5) == 0)
  { if (strstr(&bc[5], "on"))
   { no_display = 1;
   } else if (strstr(&bc[5], "off"))
   { no_display = 0;
   } else
   { no_display = 1 - no_display;
   }
   return 1;
  }
  if (!isspace((uchar) *(bc+1))
  && strncmp(bc, "track", strlen("track")) != 0)
  { break;
  }
  if (strstr(bc, "stop") != ((void*)0))
  { if (track_fd != ((void*)0))
   { fflush(track_fd);
    fclose(track_fd);
    track_fd = ((void*)0);
   }
   return 1;
  }
  a = strstr(bc, "start");
  if (!a)
  { printf("usage: t[rack] start filename\n");
   printf("   or: t[rack] stop\n");
   return 1;
  }
  a = (char *) skipwhite(a+strlen("start"));
  if (strlen(a) == 0)
  { printf("usage: t[rack] start filename\n");
   return 1;
  }
  if ((b = strchr(a, ' ')) != ((void*)0))
  { *b = '\0';
  }
  if ((b = strchr(a, '\t')) != ((void*)0))
  { *b = '\0';
  }
  if (track_fd != ((void*)0))
  { fclose(track_fd);
  }
  if ((track_fd = fopen(a, "r")) != ((void*)0))
  { fclose(track_fd);
   track_fd = ((void*)0);
   fprintf((__acrt_iob_func(2)), "warning: '%s' exists\n", a);
   fprintf((__acrt_iob_func(2)), "first do:  !rm %s\n", a);
   return 1;
  }
  if ((track_fd = fopen(a, "w")) == ((void*)0))
  { fprintf((__acrt_iob_func(2)), "cannot create '%s'\n", a);
  }
  return 1;
 case 'p':
  if (strncmp(bc, "pat ", 4) == 0)
  {
   a = check_qualifiers(bc+3);
   __zibra_goto("same");
  }
  if (strncmp(bc, "pe ", 3) == 0)
  {
   a = check_qualifiers(bc+2);
__zibra_label("same"); if (a)
   { regstop();
    cobra_te(pattern(a), and_mode, inverse, top_only);
   }
   return 1;
  }
  if (strncmp(bc, "ps ", 3) == 0)
  { a = nextarg(bc);
   if (strncmp(a, "create", 6) == 0)
   { b = nextarg(a);
    if (*b != '\0')
    { setname(b);
     patterns_create();
     setname("");
     return 1;
    }
    printf("usage: ps create name\n");
    break;
   } else if (strncmp(a, "delete", 6) == 0)
   { b = nextarg(a);
    if (*b != '\0')
    { setname(b);
     patterns_delete();
     setname("");
     return 1;
    }
    printf("usage: ps delete name\n");
    break;
   } else if (strncmp(a, "help", 4) == 0
    || strcmp(a, "?") == 0)
   { ps_help();
    return 1;
   } else if (strncmp(a, "caption", 7) == 0)
   { patterns_caption(nextarg(a));
    return 1;
   } else if (strncmp(a, "json", 4) == 0)
   { patterns_json(nextarg(a));
    return 1;
   } else if (strncmp(a, "list", 4) == 0)
   { patterns_list(nextarg(a));
    return 1;
   } else if (strncmp(a, "convert", 7) == 0)
   { cnt = json_convert(nextarg(a));
    return 1;
   } else if (strncmp(a, "rename", 6) == 0)
   { patterns_rename(nextarg(a));
    return 1;
   } else if (strncmp(a, "exists", 6) == 0)
   { char *s = nextarg(a);
    if (!setexists(s))
    { fprintf((__acrt_iob_func(2)), "Stop: set '%s' does not exist or is empty\n", s);
     return 0;
    }
    return 1;
   } else if (*a != '\0')
   { b = a;
    while (!isspace((uchar) *b))
    { b++;
    }
    *b++ = '\0';
    while (isspace((uchar) *b))
    { b++;
    }
    if (*b == '=')
    { setname(a);
     set_operation(nextarg(b));
     setname("");
    } else
    { printf("usage: ps name = name [& + - * m < >] name\n");
    }
    return 1;
   }
   printf("usage: ps [create delete list exists [name]]\n");
   break;
  }
  break;
 case 'r':
  if (strncmp(bc, "requires", 8) == 0)
  { int ma, mi, na, nb, ma2, mi2;
   na = sscanf("Version 5.4 - 13 April 2026", "Version %d.%d", &ma, &mi);
   nb = sscanf(bc, "requires %d.%d", &ma2, &mi2);
   if (na != 2 || nb != 2)
   { fprintf((__acrt_iob_func(2)), "error, usage, e.g.: 'requires 3.8'\n");
    return 1;
   }
   if (ma < ma2
   || (ma == ma2 && mi < mi2))
   { fprintf((__acrt_iob_func(2)), "error: requires Cobra Version %d.%d -- have %d.%d\n",
     ma2, mi2, ma, mi);
    return 0;
   }
   return 1;
  }
  if (strncmp(bc, "runtimes", 8) == 0)
  { if (strstr(&bc[5], "on"))
   { runtimes = 1;
   } else if (strstr(&bc[5], "off"))
   { runtimes = 0;
   } else
   { runtimes = 1 - runtimes;
   }
   return 1;
  } else if (strncmp(bc, "restore", strlen("restore")) == 0)
  { bc += strlen("restore");
   while (isspace((uchar) *bc))
   { bc++;
   }
   bc--;
  } else if (strncmp(bc, "re ", 3) == 0)
  {
   a = check_qualifiers(bc+3);
   cobra_te(unquoted(a), and_mode, inverse, top_only);
   return 1;
  } else
  { break;
  }
 case '<':
  bc++;
  switch (*bc) {
  case '*':
  case '&': b = "&"; bc++; break;
  case '+':
  case '|': b = "|"; bc++; break;
  case '-':
  case '^': b = "^"; bc++; break;
  case '=': bc++;
  default: b = "="; break;
  }
  if (isdigit((uchar) *bc))
  { a = bc;
  } else
  { a = nextarg(bc);
  }
  (void) restore(a, b);
  if (!inscript && !no_match)
  { printf("%d match%s\n", cnt, (cnt==1)?"":"es");
  }
  return 1;
 case 'B':
  if (strlen(bc) > 1 && !isspace((uchar) *(bc+1)))
  { break;
  }
  a = nextarg(bc);
  b = nextarg(a);
  browse(a, b);
  return 1;
 case 'V':
  if (!isspace((uchar) *(bc+1)))
  { break;
  }
  a = nextarg(bc);
  b = nextarg(a);
  popup_window(a, atoi(b));
  return 1;
 case 'F':
  if (strlen(bc) > 1 && !isspace((uchar) *(bc+1)))
  { break;
  }
  (void) listfiles(1, nextarg(bc));
  return 1;
 case 'G':
  if (!isspace((uchar) *(bc+1)))
  { break;
  }
  dogrep(nextarg(bc));
  return 1;
 case 'h':
  if (strncmp(bc, "help", strlen("help")) == 0)
  { char *p = strchr(bc, ' ');
   if (p)
   { help(++p, "");
   } else
   { help("", "");
   }
   return 1;
  }
  if (strcmp(bc, "html") == 0)
  { handle_html();
   return 1;
  }
  break;
 case 'c':
  if (strncmp(bc, "comments", strlen("comments")) == 0)
  { comments_or_source(1);
   cur = prim;
   return 1;
  }
  if (strncmp(bc, "context", strlen("context")) == 0)
  { context(nextarg(bc), "");
   return 1;
  }
  if (strncmp(bc, "cfg", 3) == 0
  && (((uchar) bc[3]) == ' ' || ((uchar) bc[3]) == '\t'))
  { clear("marks", 0);
   cfg(nextarg(bc), "");
   return 1;
  }
  if (strncmp(bc, "cpp", 3) == 0
  && (((uchar) bc[3]) == ' ' || ((uchar) bc[3]) == '\t'))
  { xchange(nextarg(bc));
   return 1;
  }
  break;
 case 'd':
  if (strncmp(bc, "dp ", 3) == 0)
  { patterns_display(nextarg(bc));
   return 1;
  }
  if (strncmp(bc, "declarations", strlen("declarations")) == 0)
  { declarations();
   return 1;
  }
  if (strncmp(bc, "default", strlen("default")) == 0)
  { set_default(nextarg(bc));
   return 1;
  }
  break;
 case 'f':
  if (strncmp(bc, "fix", strlen("fix")) == 0)
  { fix_imbalance();
   return 1;
  }
  break;
 case 'l':
  if (strncmp(bc, "lib", strlen("lib")) == 0)
  { list_checkers();
   return 1;
  }
  break;
 case 'm':
  if (strncmp(bc, "map", strlen("map")) == 0
  && (((uchar) bc[3]) == ' ' || ((uchar) bc[3]) == '\t'))
  { load_map(nextarg(bc));
   if (!inscript && !no_match)
   { printf("%d match%s\n", cnt, (cnt==1)?"":"es");
   }
   return 1;
  }
  if (strncmp(bc, "mode", strlen("mode")) == 0
  && (((uchar) bc[4]) == ' ' || ((uchar) bc[4]) == '\t'))
  { char *s = nextarg(bc);
   if (strncmp(s, "tok", 3) == 0)
   { display_mode = 1;
   } else if (strncmp(s, "src", 3) == 0)
   { display_mode = 2;
   } else if (strncmp(s, "pre", 3) == 0)
   { display_mode = 3;
   } else
   { fprintf((__acrt_iob_func(2)), "usage: mode tok|src|pre\n");
   }
   return 1;
  }
  break;
 case 'n':
  if (strncmp(bc, "ncore", strlen("ncore")) == 0)
  { char *s = nextarg(bc);
   if (isdigit((uchar) *s))
   { set_ncore(atoi(s));
    return 1;
  } }
  if (strncmp(bc, "nowindow", strlen("nowindow")) == 0)
  { nowindow = 1;
   return 1;
  }
  break;
 case '=':
  if (prep_print(bc))
  { (void) nr_marks(0);
   if (cnt == 0)
   { return 1;
   }
   view_mode = 1;
   if (suffix && strlen(suffix) > 0)
   { backup(0);
    with_eval(suffix);
    if (cnt < 0)
    { printf("%s %d\n", prefix, -cnt-1);
    }
    undo("", "");
   } else if (prefix && *prefix == '(')
   { suffix = prefix;
    prefix = "value";
    backup(0);
    with_eval(suffix);
    if (cnt < 0)
    { printf("%s %d\n", prefix, -cnt-1);
    }
    undo("", "");
   } else
   { if (!no_match || cnt > 0)
    { if (scrub)
     { scrub_caption = emalloc(strlen(prefix)+1, 65);
      strcpy(scrub_caption, prefix);
     } else if (!track_fd)
     { printf("%s %d\n",
       prefix, cnt);
     } else
     { fprintf(track_fd, "%s %d\n",
       prefix, cnt);
   } } }
   view_mode = 0;
  }
  return 1;
 case 'e':
 case 'w':
  if (strncmp(bc, "window", strlen("window")) == 0)
  { nowindow = 0;
   return 1;
  }
  if (strncmp(bc, "w", 1) == 0
  || strncmp(bc, "eval", strlen("eval")) == 0)
  {
   while (*bc && !isspace((uchar) *bc))
   { bc++;
   }
   and_mode = 1;
   with_eval(bc);
   if (cnt == -1)
   { reset_int(0);
   }
   if (cnt < 0)
   { if (!no_match)
    { printf("value: %d\n", -cnt-1);
    }
   } else if (!inscript && !no_match)
   { printf("%d match%s\n", cnt, (cnt==1)?"":"es");
   }
   return 1;
  }
  break;
 case 'u':
  if (strncmp(bc, "unmark", strlen("unmark")) == 0)
  { a = nextarg(bc);
   b = nextarg(a);
   inverse = 1;
   mark(a, b);
   inverse = 0;
   return 1;
  }
  break;
 case 'q':
  if (strncmp(bc, "quiet", strlen("quiet")) == 0)
  { if (strstr(&bc[5], "on"))
   { no_match = 1;
   } else if (strstr(&bc[5], "off"))
   { no_match = 0;
   } else
   { no_match = 1 - no_match;
   }
   return 1;
  }
  if (strcmp(bc, "quit") == 0
  || strcmp(bc, "q") == 0)
  { return 0;
  }
  break;
 case 'v':
  if (strncmp(bc, "verbose", strlen("verbose")) == 0)
  { if (strstr(&bc[7], "on"))
   { verbose++;
   } else if (strstr(&bc[7], "off"))
   { if (verbose > 0)
    { verbose--;
    }
   } else
   { printf("usage: verbose [on|off]\n");
   }
   return 1;
  }
  break;
 case 'j':
  if (strncmp(bc, "json_format", strlen("json_format")) == 0)
  { if (strstr(&bc[11], "off"))
   { json_format = 0;
   } else
   { json_format = 1;
   }
   return 1;
  }
  if (strncmp(bc, "json_plus", strlen("json_plus")) == 0)
  { if (strstr(&bc[11], "off"))
   { json_plus = json_format = 0;
   } else
   { json_plus = json_format = 1;
   }
   return 1;
  }
  if (strncmp(bc, "json", 4) == 0)
  { (void) nr_marks(0);
   json_plus = (bc[4] == '+');
   if (cnt > 0)
   { if (strlen(bc) > strlen("json "))
    { char *z = bc + strlen("json ") + json_plus;
     if (!strchr(z, ' ') && findset(z, 0))
     { patterns_json(z);
      return 1;
     }
     json(z);
    } else
    { json(" ");
   } }
   return 1;
  }
  break;
 default:
  break;
 }
 return 2;
}
static int
one_command(char *bc)
{ char *a, *b;
 int i, n;
 static int dfd = 0;
 static char s[16];
 if (strlen(bc) == 0
 && strlen(dflt) > 0)
 { strncpy(bc, dflt, 2048);
 }
 if (strcmp(bc, "%{") != 0 && !prog_fd)
 { inverse = inside_range = 0;
  and_mode = top_only = top_up = 0;
 }
 prefix = suffix = 0;
 did_prep = cnt = 0;
 if (dfd != 0)
 { strcat(bc, "\n");
  if (write(dfd, bc, strlen(bc)) != strlen(bc))
  { perror("write");
   close(dfd);
   dfd = 0;
   return 1;
  }
  if (strncmp(bc, "end", 3) == 0)
  { close(dfd);
   dfd = 0;
   (void) try_read(s);
   unlink(s);
  }
  return 1;
 }
 if (strncmp(bc, "def", 3) == 0
 && (bc[3] == ' ' || bc[3] == '\t'))
 { strcpy(s, "/tmp/_c_XXXXXX");
  if ((dfd = mkstemp(s)) < 0)
  { fprintf((__acrt_iob_func(2)), "error: cannot create tmp file for script definition\n");
   return 1;
  }
  strcat(bc, "\n");
  if (write(dfd, bc, strlen(bc)) != strlen(bc))
  { perror("write");
   close(dfd);
   dfd = 0;
  }
  return 1;
 }
 switch (pre_scan(bc)) {
 case 0: return 0;
 case 1: return 1;
 default: break;
 }
 a = nextarg(bc);
 b = nextarg(a);
 n = strlen(bc);
 if (*a == '(' && *b == '(')
 { printf("can have only one expression per command\n");
  return 1;
 }
 for (i = 0; n > 0 && table[i].cmd; i++)
 { if (strncmp(bc, table[i].cmd, n) == 0)
  { if (n < table[i].n)
   { fprintf((__acrt_iob_func(2)), "error: ambiguous, need");
    fprintf((__acrt_iob_func(2)), " at least %d chars\n",
     table[i].n);
    break;
   }
   if (strcmp(bc, "scripts") == 0
   && strcmp(table[i].cmd, "stretch") == 0)
   { continue;
   }
   int xx = strlen(b);
   int yy = strlen(a);
   if (xx == 0
   && yy > 2
   && *a == '('
   && a[yy-1] == ')')
   { a[yy-1] = '\0';
    __zibra_goto("X");
   }
   if (xx > 2
   && *a == '('
   && b[xx-1] == ')'
   && strlen(a) + xx < 2048 -2)
   { b[xx-1] = ' ';
   __zibra_label("X"); snprintf(specialcase, sizeof(specialcase), "%s %s)", a, b);
     a = specialcase;
    *b = '\0';
    { char *ob = b_cmd;
     char *oy = yytext;
     b_cmd = yytext = specialcase;
     if (prep_eval())
     { did_prep = 1;
     } else
     { did_prep = -1;
     }
     b_cmd = ob;
     yytext = oy;
   } }
   table[i].f(a, b);
   if (*bc != 'a'
   && *bc != 'd'
   && *bc != 'h'
   && *bc != 'i'
   && *bc != 'l'
   && *bc != 'p'
   && (*bc != 'r'
    || (strncmp(bc, "re", 2) == 0
    && strncmp(bc, "reset", 5) != 0))
   && *bc != '?'
   && *bc != '>'
   && !inscript
   && !no_match)
   { printf("%d match%s\n", cnt, (cnt==1)?"":"es");
   }
   break;
 } }
 if (!table[i].cmd && n > 0)
 { do_script(bc, a, b);
 }
 return 1;
}
static int
one_line(char *buf)
{ char *r, *z;
 if (verbose>1)
 { printf("one_line: '%s'\n", buf);
 }
 if ((r = strchr(buf, '\n')) != ((void*)0))
 { *r = '\0';
 }
 b_cmd = (char *) skipwhite(buf);
 if (!prog_fd)
 { if (*b_cmd != '!'
  && (r = strchr(b_cmd, '#')) != ((void*)0)
  && (r == b_cmd || *(r-1) != '\\'))
  { z = strstr(b_cmd, "%{");
   if (!z || z > r)
   { *r = '\0';
  } }
  if (strcmp(b_cmd, "%{") != 0)
  { add_history(b_cmd);
 } }
 do { r = b_cmd;
  if (*r == '!' || prog_fd)
  { r = ((void*)0);
  } else
  { char *ep = ((void*)0);
   char *sp = strstr(r, "%{");
   if (sp)
   { ep = strstr(sp, "%}");
   }
   while ((r = strchr(r, ';')) != ((void*)0))
   { if (sp
    && r > sp
    && (!ep || r < ep))
    { r++;
     continue;
    }
    if (*(r-1) == '\\')
    { for (z = r-1; *z; z++)
     { *z = *(z+1);
     }
    } else
    { *r++ = '\0';
     r = (char *) skipwhite(r);
     break;
  } } }
  if (verbose>1)
  { printf("one_command: '%s' -- '%s'\n",
    b_cmd, r?r:"");
  }
  if (!one_command(b_cmd))
  { return 0;
  }
  fflush((__acrt_iob_func(1)));
  b_cmd = r;
 } while (r && strlen(r) > 0);
 return 1;
}
void
list(char *s, char *t)
{ char *lstfnm = ((void*)0);
 int lstlnr = 0;
 int hit = 0, n = 0, tlnr = 0;
 int lastn = -1, plus = 0, lcnt = 0;
 char *c, *lastfnm = "";
 FILE *fd = (track_fd) ? track_fd : (__acrt_iob_func(1));
 if (strcmp(s, "*") != 0)
 { if (strchr(s, '-'))
  {
  } else
  { n = (*s)?atoi(s):0;
 } }
 if (*t)
 { if (*t == '+')
  { plus++;
   t++;
  }
  tlnr = atoi(t);
  if (!raw && !source)
  { fprintf((__acrt_iob_func(2)), "error: usage list [n]\n");
   return;
 } }
 if (no_display)
 { return;
 }
 for (cur = prim; !p_stop && cur; cur = cur?cur->nxt:0)
 { if (!cur->mark)
  { lstfnm = ((void*)0);
   continue;
  }
  if (cobra_lnr() == lastn
  && strcmp(lastfnm, cobra_bfnm()) == 0)
  { continue;
  }
  lastfnm = cobra_bfnm();
  lastn = cobra_lnr();
  lcnt++;
  if (n != 0 && lcnt != n)
  { continue;
  }
  if (!scrub
  && (!lstfnm
  || strcmp(lstfnm, cobra_bfnm()) != 0))
  { if (!unnumbered
   && !raw)
   { if (Nfiles > 1)
      { fprintf(fd, "%s:", cobra_bfnm());
      }
      fprintf(fd, "%d", lastn);
      if (cur->bound)
      { char *z = strrchr(cur->bound->fnm, '/');
    z = (z)?z+1:cur->bound->fnm;
    if (!(tgrep
    && lastn == cur->bound->lnr
    && strcmp(cobra_bfnm(), z) == 0))
    { fprintf(fd, "<->%s:%d\n", z, cur->bound->lnr);
    }
      } else
      { fprintf(fd, ":\n");
      }
   }
   lstfnm = cobra_bfnm();
   hit = 0;
  }
  if (raw)
  { reproduce(lcnt, (*t)?t:"0");
  }
  if (!scrub
  && hit
  && (tlnr > 0 || lstlnr+1 != cobra_lnr()))
  { if (verbose && !gui)
   { fprintf(fd, "\n");
   }
  } else
  { hit++;
  }
  lstlnr = cobra_lnr();
  if (raw)
  { continue;
  }
  if (source
  && cur
  && strlen(cur->fnm) > 0
  && strcmp(cur->fnm, "stdin") != 0)
  { if (tlnr < 0)
   { show_line(fd, cobra_fnm(), lcnt, lastn+tlnr, lastn, lastn);
   } else if (plus)
   { show_line(fd, cobra_fnm(), lcnt, lastn, lastn+tlnr, lastn);
   } else
   { show_line(fd, cobra_fnm(), lcnt, lastn-tlnr, lastn+tlnr, lastn);
   }
   if (n != 0
   && !nowindow
   && !cobra_texpr)
   { popup_window(cobra_fnm(), cobra_lnr());
   }
  } else
  { if (scrub)
   { fprintf(fd, "%s:%d: ", cobra_fnm(), cobra_lnr());
   } else
   { if (!cobra_texpr && !unnumbered)
    { fprintf(fd, "%3d: ", lcnt);
    }
    if (gui)
    { fprintf(fd, "%s:%05d:  ", cobra_fnm(), cobra_lnr());
   } }
   if (count < 500000)
   { c = fct_which(cur);
    if (!scrub && c && !cobra_texpr && !unnumbered)
    { if (strcmp(c, "global") == 0)
     { printf("  ");
     }
     if (!tgrep)
     { fprintf(fd, "%12s%s:\t",
       c, strcmp(c, "global")?"()":"");
   } } }
   if (scrub)
   { fprintf(fd, "'%s'\n", cobra_txt());
   } else
   { if (!cobra_texpr && !unnumbered)
    { fprintf(fd, " %5d", cobra_lnr());
    }
    fprintf(fd, " \t%s", cobra_txt());
    if (cobra_texpr)
    { Prim *q = cur->nxt;
     while (q && q->mark && q->lnr == cur->lnr)
     { fprintf(fd, " %s", q->txt);
      q = q->nxt;
    } }
    fprintf(fd, "\n");
  } }
  if (n != 0)
  { break;
 } }
 p_stop = 0;
}
static void
display(char *s, char *t)
{
 source = 1;
 list(s, t);
 source = 0;
}
static void
prep(char *s, char *t)
{
 raw = 1;
 list(s, t);
 raw = 0;
}
static void *
undo_range(void *arg)
{ int *i = (int *) arg;
 Prim *of, *r, *from, *upto;
 int om, local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { om = r->mark;
  r->mark = (int) r->mset[0];
  r->mset[0] = (short) om;
  of = r->bound;
  r->bound = r->mbnd[0];
  r->mbnd[0] = of;
  if (r->mark)
  { local_cnt++;
 } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
undo(char *s, char *t)
{
 if (*s || *t)
 { fprintf((__acrt_iob_func(2)), "warning: undo takes no arguments\n");
 }
 run_threads(undo_range);
 undo_matches();
}
static char *
preamble(char *s, int n)
{ static int warned = 0;
 if (*s == '/')
 { (void) regstart(n, s+1);
 } else if (strcmp(s, "@cmnt") == 0)
 { if (no_cpp == 0)
  { if (!(warned&1))
   { warned |= 1;
    fprintf((__acrt_iob_func(2)), "error: -cpp removed @cmnt tokens\n");
   }
  } else if (is_comments_or_source() == (int) SRC)
  { if (!(warned&2))
   { warned |= 2;
    fprintf((__acrt_iob_func(2)), "error: to see @cmnt tokens, use the 'comments' command first\n");
 } } }
 return s;
}
void *
nr_marks_range(void *arg)
{ int *i = (int *) arg;
 Prim *r, *from, *upto;
 int local_cnt = 0;
 int n = global_n;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 if (from == ((void*)0)
 || upto == ((void*)0))
 { return ((void*)0);
 }
 if (n == 0)
 { for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mark)
   { local_cnt++;
  } }
 } else
 { for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mset[n])
   { local_cnt++;
 } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void *
contains_range(void *arg)
{ int *i = (int *) arg;
 Prim *q, *r, *stop, *from, *upto;
 char *s = global_s;
 char *t = global_t;
 int found;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (r->mark <= 0)
  { continue;
  }
  r->mark = 0;
  if (!r->jmp && !r->bound)
  { continue;
  }
  stop = (r->bound && r->bound->seq > r->seq)?r->bound:r->jmp;
  if (!stop)
  { continue;
  }
  found = 0;
  for (q = r->nxt; q && q->seq < stop->seq; q = q->nxt)
  {
   if ((top_up && one_up(r, q))
   || (!top_up && (!top_only || same_level(r, q))))
   { if (r_apply(r, q, s, 0)
    && (!*t || r_apply(r, q->nxt, t, 1)))
    { found = 1;
     if (and_mode && !inverse)
     { local_cnt++;
      q->mark = -1;
     }
     if (!and_mode)
     { break;
  } } } }
  if (( found && !inverse)
  || (!found && inverse))
  { if (!and_mode || inverse)
   { local_cnt++;
    r->mark++;
 } } }
 tokrange[*i]->param = local_cnt;
 if (and_mode && !inverse && local_cnt > 0)
 { for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (r->mark < 0)
   { r->mark = -(r->mark);
 } } }
 return ((void*)0);
}
static void
contains(char *s, char *t)
{
 if (inside_range)
 { fprintf((__acrt_iob_func(2)), "error: c[ontains]: unsupported qualifier\n");
  return;
 }
 if (python && top_only)
 { fprintf((__acrt_iob_func(2)), "error: the qualifier 'top' is not supported in python mode\n");
 }
 if (!*s)
 { fprintf((__acrt_iob_func(2)), "error: invalid query -- missing pattern\n");
  return;
 }
 global_s = preamble(s, 0);
 global_t = preamble(t, 1);
 run_bup_threads(contains_range);
}
static void *
extend_range(void *arg)
{ int *i = (int *) arg;
 Prim *q, *r, *from, *upto;
 char *s = global_s;
 char *t = global_t;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (!r->mark)
  { continue;
  }
  r->mark = 0;
  q = r;
  r = r->nxt;
  if (!r)
  { break;
  }
  if (r_apply(r, r, s, 0))
  { if (*t && !r_apply(q, r->nxt, t, 1))
   { continue;
   }
   local_cnt++;
   q->mark++;
  }
  r = r->prv;
 }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
extend(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf((__acrt_iob_func(2)), "error: e[xtend] does not support qualifiers\n");
  return;
 }
 if (!*s)
 { printf("invalid query - extend\n");
  return;
 }
 global_s = preamble(s, 0);
 global_t = preamble(t, 1);
 run_bup_threads(extend_range);
}
static void *
stretch_range(void *arg)
{ int *i = (int *) arg;
 Prim *q, *r, *from, *upto;
 char *s = global_s;
 char *t = global_t;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (!r->mark)
  { continue;
  }
  for (q = r->nxt; q; q = q->nxt)
  { if (inside_range
   && q->curly == 0)
   { q = (Prim *) 0;
    break;
   }
   if ((top_up && one_up(r, q))
   || (!top_up && (!top_only || same_level(r, q))))
   { if (r_apply(r, q, s, 0)
    && (!*t || r_apply(r, q->nxt, t, 1)))
    { local_cnt++;
     r->bound = q;
     q->bound = r;
     if (0)
     { printf("%s:%d -> %s:%d\n",
      r->fnm, r->lnr, q->fnm, q->lnr);
     }
     break;
  } } }
  if (!q)
  { r->mark = 0;
 } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
stretch(char *s, char *t)
{
 if (inverse || and_mode)
 { fprintf((__acrt_iob_func(2)), "error: s[tretch]: unsupported qualifier\n");
  return;
 }
 if (!*s)
 { fprintf((__acrt_iob_func(2)), "invalid query - s[tretch] (missing arg)\n");
  return;
 }
 global_s = preamble(s, 0);
 global_t = preamble(t, 1);
 run_bup_threads(stretch_range);
}
static int
t_chain(const Prim *ref, const Prim *p, char *s, const int w)
{ char *t, mb[1024];
 int rv;
 strcpy(mb, s);
 t = nextarg(mb);
 rv = r_apply(ref, p, mb, w);
 if (rv != 0 && *t != '\0')
 { rv = t_chain(ref, p->nxt, t, w+1);
 }
 return rv;
}
static void *
mark_range(void *arg)
{ int *i = (int *) arg;
 Prim *q, *r, *stop, *from, *upto;
 char *s = global_s;
 char *t = global_t;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 if (inside_range)
 { if (and_mode)
  { for (r = upto; r && r->seq >= from->seq; r = r->prv)
   { if (!r->mark)
    { continue;
    }
    if (r->bound && r->bound->seq > r->seq)
    { stop = r->bound;
    } else
    { stop = r->jmp;
    }
    if (!stop)
    { break;
    }
    for (q = r->nxt; q && q->seq < stop->seq; q = q->nxt)
    { if (!q->mark)
     { continue;
     }
     if (!r_apply(r, q, s, 0)
     || (*t && !t_chain(r, q->nxt, t, 1)))
     { q->mark = 0;
     } else
     { local_cnt++;
   } } }
  } else
  { for (r = upto; r && r->seq >= from->seq; r = r->prv)
   { if (!r->mark)
    { continue;
    }
    if (r->bound && r->bound->seq > r->seq)
    { stop = r->bound;
    } else
    { stop = r->jmp;
    }
    if (!stop)
    { break;
    }
    r->mark = 0;
    for (q = r->nxt; q && q->seq < stop->seq; q = q->nxt)
    { if (r_apply(r, q, s, 0))
     {
      if (*t && !t_chain(r, q->nxt, t, 1))
      { continue;
      }
      local_cnt++;
      q->mark = 1;
  } } } }
 } else
 { if (and_mode)
  { for (r = from; r && r->seq <= upto->seq; r = r->nxt)
   { if (!r->mark)
    { continue;
    }
    if (!r_apply(r, r, s, 0)
    || (*t && !t_chain(r, r->nxt, t, 1)))
    { r->mark = 0;
    } else
    { local_cnt++;
   } }
  } else
  {
   for (r = from; r && r->seq <= upto->seq; r = r->nxt)
   { if (r_apply(r, r, s, 0)
    && (( inverse && r->mark)
    || (!inverse && !r->mark)))
    {
     if (!(*t && !t_chain(r, r->nxt, t, 1)))
     { if (inverse)
      { r->mark = 0;
      } else
      { r->mark = 1;
    } } }
    if (r->mark)
    { local_cnt++;
   } }
 } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
mark(char *s, char *t)
{
 if (top_only || top_up)
 { fprintf((__acrt_iob_func(2)), "error: m[ark] does not support qualifiers top or up\n");
  return;
 }
 if (inverse)
 { if (inside_range)
  { fprintf((__acrt_iob_func(2)), "error: m[ark]: cannot combine 'not' and 'ir'\n");
   return;
  }
  if (and_mode)
  { fprintf((__acrt_iob_func(2)), "error: m[ark]: cannot combine 'not' and '&'\n");
   return;
 } }
 if (!*s)
 { fprintf((__acrt_iob_func(2)), "invalid query - mark '%s' - '%s'\n", s, t);
  return;
 }
 regstop();
 global_s = preamble(s, 0);
 global_t = preamble(t, 1);
 run_bup_threads(mark_range);
}
static void *
inspect_range(void *arg)
{ int *i = (int *) arg;
 Prim *r, *from, *upto;
 int local_cnt = 0;
 int lnr;
 int a, b;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 lnr = atoi(global_t);
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (strcmp(r->fnm, global_s) == 0
  && r->lnr == lnr)
  { a = strlen(r->txt);
   b = strlen(r->typ);
   printf("%s ", r->txt);
   while (a++ < b)
   { printf(" ");
   }
   local_cnt = 1;
 } }
 if (!local_cnt)
 { return ((void*)0);
 }
 printf("\n");
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (strcmp(r->fnm, global_s) == 0
  && r->lnr == lnr)
  { a = strlen(r->txt);
   b = strlen(r->typ);
   printf("%s ", r->typ);
   while (b++ < a)
   { printf(" ");
   }
   local_cnt++;
 } }
 printf("\n");
 tokrange[*i]->param = 0;
 return ((void*)0);
}
static void
inspect(char *fnm, char *lnr)
{
 if (inverse || inside_range || and_mode)
 { fprintf((__acrt_iob_func(2)), "error: i[nspect] does not take qualifiers\n");
  return;
 }
 if (!*fnm || !*lnr)
 { fprintf((__acrt_iob_func(2)), "invalid query -- i[nspect] fnm lnr\n");
  return;
 }
 global_s = preamble(fnm, 0);
 global_t = preamble(lnr, 1);
 run_bup_threads(inspect_range);
}
static void *
jump_range(void *arg)
{ int *i = (int *) arg;
 Prim *q = ((void*)0), *r, *dest, *from, *upto;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (!r->mark)
  { continue;
  }
  dest = (r->bound && r->bound->seq > r->seq) ? r->bound : r->jmp;
  if (dest && r->mset[0] == (short) r->mark)
  { q = dest;
  } else if (r->jmp && r->mset[0] == (short) r->mark)
  { q = r->jmp;
  } else
  { continue;
  }
  q->mark = r->mark;
  r->mark = 0;
  local_cnt++;
 }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
jump(char *s, char *t)
{
 if (*s || *t)
 { printf("invalid query - j[ump] (redundant args)\n");
  return;
 }
 run_bup_threads(jump_range);
}
static void *
next_range(void *arg)
{ int *i = (int *) arg;
 Prim *q, *r, *from, *upto;
 char *s = global_s;
 char *t = global_t;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = upto; r && r->seq >= from->seq; r = r->prv)
 { if (!r->mark)
  { continue;
  }
  r->mark = 0;
  if (*s)
  { for (q = r; q; q = q->nxt)
   { if (r_apply(r, q, s, 0)
    && (!*t || r_apply(r, q->nxt, t, 1)))
    { local_cnt++;
     q->mark = 1;
     break;
   } }
  } else
  { if (r->nxt)
   { r->nxt->mark = 1;
    local_cnt++;
 } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
next(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf((__acrt_iob_func(2)), "error: n[ext] does not support qualifiers\n");
  return;
 }
 global_s = preamble(s, 0);
 global_t = preamble(t, 1);
 run_bup_threads(next_range);
}
static void *
back_range(void *arg)
{ int *i = (int *) arg;
 Prim *q, *r, *from, *upto;
 char *s = global_s;
 char *t = global_t;
 int local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { if (!r->mark)
  { continue;
  }
  r->mark = 0;
  if (*s)
  { for (q = r->prv; q && q->seq >= prim->seq; q = q->prv)
   { if (r_apply(r, q, s, 0)
    && (!*t || r_apply(r, q->nxt, t, 1)))
    { q->mark = 1;
     local_cnt++;
     break;
   } }
  } else
  { if (r->prv)
   { r->prv->mark = 1;
    local_cnt++;
 } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
back(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf((__acrt_iob_func(2)), "error: b[ack] does not support qualifiers\n");
  return;
 }
 global_s = preamble(s, 0);
 global_t = preamble(t, 1);
 run_bup_threads(back_range);
}
static void
readf(char *s, char *t)
{ char *as;
 if (!*s || *t)
 { printf("invalid command - append f.c\n");
  return;
 }
 ini_pre(0);
 as = (char *) emalloc(strlen(s)+1, 66);
 strcpy(as, s);
 if (add_file(as, 0, 1))
 { do_typedefs(0);
  if (gui && !prim)
  { post_process(1);
  } else
  { post_process(0);
  }
  strip_comments_and_renumber(0);
  if (html)
  { handle_html();
  }
  ctokens(1);
  if (gui)
  { printf("opened file %s\n", s);
 } }
}
static void
history(char *unused1, char *unused2)
{
 cnt = 0;
 rev_print(h_last);
}
static void *
prog_range(void *arg)
{ int *i = (int *) arg;
 Prim *r, *from, *upto;
 int j = 0, local_cnt = 0;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 if (upto)
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 { j = exec_prog(&r, *i);
  if (stream == 1)
  { if (r->seq + 100 > upto->seq)
   { Prim *place = r;
    if (add_stream(r))
    { r = place;
     upto = plst;
    } else
    { stream = 0;
     if (verbose)
     { printf("exhausted input\n");
  } } } }
  if (j == -2)
  { continue;
  }
  if (j == -1)
  { break;
  }
  local_cnt += j;
 }
 tokrange[*i]->param = local_cnt;
 if (verbose>1)
 { printf("cpu%d\n", *i);
  fflush((__acrt_iob_func(1)));
 }
 wrap_stats();
 list_stats();
 return ((void*)0);
}
static void
prog(FILE *fd)
{
 if (prep_prog(fd))
 {
  if (stream == 1)
  { static int script_nr = 0;
   static int first_has_stop = -1;
   script_nr++;
   if (script_nr == 1)
   { while (add_stream(0))
    { if (plst && plst->seq > stream_lim)
     { break;
    } }
    first_has_stop = has_stop();
   }
   if (script_nr > 1 && first_has_stop == 0)
   { fprintf((__acrt_iob_func(2)), "error: saw multiple scripts (can only stream one)\n");
    fprintf((__acrt_iob_func(2)), "error: and initial script does not end with STOP\n");
   }
   if (verbose)
   { printf("cobra: running script #%d\n", script_nr);
  } }
  run_bup_threads(prog_range);
  if (verbose>1)
  { printf("\n");
  }
 }
}
static void *
eval_range(void *arg)
{ int *i = (int *) arg;
 Prim *r, *from, *upto;
 int local_cnt = 0, x;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 if (and_mode)
 { for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (!r->mark)
   { continue;
   }
   r->mark = 0;
   if ((x = do_eval(r, 0)) != 0)
   { r->mark = 1;
    local_cnt++;
    if (prefix)
    { printf("%s:%d\t%s %d\n",
      r->fnm, r->lnr,
      prefix, x);
  } } }
 } else
 { for (r = from; r && r->seq <= upto->seq; r = r->nxt)
  { if (view_mode)
   { if (!r->mark)
    { continue;
    }
    x = do_eval(r, 0);
    printf("%s:%d\t%s %d\n",
     r->fnm, r->lnr,
     prefix?prefix:"", x);
    continue;
   }
   if (r->mark)
   { continue;
   }
   if ((x = do_eval(r, 0)) != 0)
   { r->mark = 1;
    local_cnt++;
    if (prefix)
    { printf("%s:%d\t%s %d\n",
      r->fnm, r->lnr,
      prefix, x);
 } } } }
 tokrange[*i]->param = local_cnt;
 return ((void*)0);
}
static void
eval(char *s, char *unused)
{ char *ob = b_cmd;
 char *oy = yytext;
 if (inverse || top_only || top_up || inside_range)
 { fprintf((__acrt_iob_func(2)), "error: w[ith]/eval does not support qualifiers\n");
  return;
 }
 if (!*s)
 { fprintf((__acrt_iob_func(2)), "error: w[ith]/eval missing argument\n");
  return;
 }
 b_cmd = yytext = s;
 if (prep_eval())
 { if (!strchr(s, '.'))
  { cnt = -(do_eval(0, 0) + 1);
  } else if (strstr(s, "size"))
  { fprintf((__acrt_iob_func(2)), "error: dot equation contains size()\n");
  } else
  { run_bup_threads(eval_range);
 } }
 b_cmd = ob;
 yytext = oy;
}
static void
with_eval(char *s)
{
 while (isspace((uchar) *s))
 { s++;
 }
 if (verbose == 1)
 { printf("eval: '%s'\n", s);
 }
 if (*s == '(')
 { int ln = strlen(s)-1;
  (void) ((!!(ln < 2048 -2)) || (_assert("ln < MAXYYTEXT-2","reference/upstream/src/cobra_lib.c",3572),0));
  if (s[ln] != ')')
  { fprintf((__acrt_iob_func(2)), "error: missing ) at end of '%s'\n", s);
   return;
  }
  s[ln++] = ' ';
  s[ln++] = ')';
  s[ln] = '\0';
 }
 eval(s, 0);
}
static void
help(char *s, char *unused)
{ int i;
 int j = 0;
 if (strcmp(s, "ps") == 0)
 { ps_help();
  return;
 }
 if (strcmp(s, "dp") == 0)
 { dp_help();
  return;
 }
 if (strcmp(s, "pe") == 0)
 { pe_help();
  return;
 }
 printf("Command Summary\n");
 printf("q is a qualifier (see below), s, t, and f are strings\n");
 printf("p and p2 are strings or expressions matching the text of a token\n");
 printf("short-hand / full-text / arguments / explanation\n");
 for (i = 0; table[i].cmd; i++)
 { if (table[i].n > 1)
  { continue;
  }
  if (!*s
  || strstr(table[i].cmd, s))
  { printf(" %c  %8s  %s\n",
    table[i].cmd[0],
    table[i].cmd,
    table[i].explanation);
   j++;
 } }
 if (*s)
 { if (j)
  { return;
 } }
 printf(" %c  %8s  %s\n", 'q', "quit", "         end cobra session");
 printf("\n");
 printf("  %8s  %c %s\n", ">n", ' ', "        save marks and ranges in set n: 1..3");
 printf("  %8s  %c %s\n", ">=n", ' ', "        same as >n");
 printf("  %8s  %c %s\n", "<n", ' ', "        restore marks and ranges from set n: 1..3");
 printf("  %8s  %c %s\n", "<=n", ' ', "        same as <n");
 printf("  %8s  %c %s\n", "<|n", ' ', "        or <+n, add marks and ranges from set n (union)");
 printf("  %8s  %c %s\n", "<&n", ' ', "        or <*n, keep only marks and ranges also in set n (intersect)");
 printf("  %8s  %c %s\n", "<^n", ' ', "        or <-n, keep only marks and ranges not in set n (subtract)");
 printf("  %8s  %c %s\n", ": s", ' ', "        execute the script named s (cf cmdline arg -f)");
 printf("  %8s  %c %s\n", ". f", ' ', "        same as 'import f'");
 printf("  %8s  %c %s\n", "import f", ' ', "        load and execute commands from file f (cf cmdline arg -f)");
 printf("  %8s  %c %s\n", "! c", ' ', "        execute command(s) c in a background shell");
 printf("  %8s  %c %s\n", "%{  ...  %}", ' ', "     execute an inline Cobra program");
 printf("  %8s  %c %s\n", "def ... end", ' ', "     define a named script");
 printf("\nAdditional commands that cannot be abbreviated:\n");
 printf("  %8s  %c %s\n", "cfg", ' ', "fct         show control-flow graph for function fct (cf fcg)");
 printf("  %8s  %c %s\n", "comments", ' ', "            switch to the comments token sequence (cf source)");
 printf("  %8s  %c %s\n", "context", ' ', "fct         show callers and callees of function fct");
 printf("  %8s  %c %s\n", "cpp", ' ', "off|on    disable/re-enable preprocessing");
 printf("  %8s  %c %s\n", "default", ' ', "c         set c as the default command on empty line (eg 'default !date'");
 printf("  %8s  %c %s\n", "fcts", ' ', "          mark all fct definitions");
 printf("  %8s  %c %s\n", "fcg", ' ', "[f|*] [g] show fct call graph [from fct f] [to fct g]");
 printf("  %8s  %c %s\n", "ff", ' ', "fct         find and display function fct");
 printf("  %8s  %c %s\n", "ft", ' ', "t         mark the definition of structure type t");
 printf("  %8s  %c %s\n", "json", ' ', "[msg]     print results of a pattern search (pe) in json format");
 printf("  %8s  %c %s\n", "ncore", ' ', "n         set the number of cores to use to n");
 printf("  %8s  %c %s\n", "quiet", ' ', "on|off    more/less verbose in script executions");
 printf("  %8s  %c %s\n", "save", ' ', "n         alternative syntax for: >n");
 printf("  %8s  %c %s\n", "re", ' ', "expr      match a token expression (cf commandline option -e expr)");
 printf("  %8s  %c %s\n", "pat", ' ', "[Name:] pattern   match a pattern (optionally stored in set 'Name')");
 printf("  %8s  %c %s\n", "pe", ' ', "[Name:] pattern   same as pat or pattern (pe=pattern expression)");
 printf("  %8s  %c %s\n", "pe", ' ', "A: B [+-&] C pe set union, difference, or intersection of B and C, stored in A");
 printf("  %8s  %c %s\n", "restore", ' ', "n         alternative syntax for: <n");
 printf("  %8s  %c %s\n", "seed" , ' ', "fnm       seed markings by reading JSON formatted Cobra output file fnm");
 printf("  %8s  %c %s\n", "setlinks", ' ', "          set .bound field for if/else/switch/case/break stmnts");
 printf("  %8s  %c %s\n", "source", ' ', "            switch to the source code token sequence (cf comments)");
 printf("  %8s  %c %s\n", "stream" , ' ', "[mode=text] [limit=N] [margin=N] when streaming input from stdin");
 printf("  %8s  %c %s\n", "terse", ' ', "on|off    enable/disable display of details with d/l/p");
 printf("  %8s  %c %s\n", "track", ' ', "start fnm|stop temporarily divert all output to fnm");
 printf("  %8s  %c %s\n", "unmark", ' ', "p [p2]    alternative syntax for: mark no p [p2]");
 printf("  %8s  %c %s\n", "verbose", ' ', "on|off    increas/decrease verbosity");
 printf("  %8s  %c %s\n", "view", ' ', "          list known command script names (also 'scripts')");
 printf("  %8s  %c %s\n", "=", ' ', "[string [(expr)]    print nr of matches, with optional string/expr");
 printf("\nFile Browsing\n");
 printf("  B file.c		browse file.c, starting at line 1\n");
 printf("  B file.c N		browse file.c, starting at line N\n");
 printf("  B N			continue browsing, moving to line N\n");
 printf("  B			continue browsing, advancing 20 lines\n");
 printf("  V file [N]		view the file with a popup tcl/tk window\n");
 printf("  F			list all currently open files\n");
 printf("  F name		print the full name of filenames containing name\n");
 printf("  G expr		grep -e \"expr\" in the source of all current files\n");
 printf("\nQualifiers\n");
 printf("  in the above list [q] refers to an option qualifier, see below\n");
 printf("  p, and p2 can be strings or regular expressions\n");
 printf("  regular expressions must start with a forward slash '/'\n");
 printf("  n, n1, and n2 are integer numbers, and s is a string\n");
 printf("  qualifiers [q] can be:\n");
 printf("    no  -- to find non-matches (supported in: contains and mark)\n");
 printf("    ir  -- restrict to matching in ranges (supported in: mark, stretch)\n");
 printf("    &   -- (or 'and') restrict to marks that also match a new pattern (mark)\n");
 printf("    top -- restrict to matching at same nesting level as mark (contains, stretch)\n");
 printf("    up  -- restrict to matching one nesting level up as mark (contains, stretch)\n");
 printf("\nToken Patterns\n");
 printf("  token-names can be identifiers, operators, keywords, or tokens\n");
 printf("\nToken Types\n");
 printf("  names starting with @ are considered typenames, with the following meaning:\n");
 printf("    @cpp (preprocessor directive)\n");
 printf("    @modifier  (long, short, signed, unsigned)\n");
 printf("    @qualifier (const, volatile)\n");
 printf("    @storage   (static, extern, register, auto)\n");
 printf("    @type      (int, char, float, double, void)\n");
 printf("    @ident (identifier), @chr, @str (string), @key (C keyword), @oper (operator)\n");
 printf("    @const (or more specific: @const_int, @const_hex, @const_oct, const_flt, const_bin),\n");
 printf("    @cmnt (see Comment Handling below)\n");
 printf("  struct, union, and enum are categorized as @key (i.e., keywords)\n");
 printf("  commands can be separated by newlines or semi-colons\n");
 printf("\nComment Handling\n");
 printf("  Comments (counting as white-space) are removed from the main token sequence, but\n");
 printf("  preserved in a separate token sequence. You can switch to that token seqience\n");
 printf("  with the 'comments' command, and switch back to the main sequence with the 'source'\n");
 printf("  command\n");
 printf("  (unless -cpp preprocessing is defined, which removes all comments\n");
 printf("  or when reading streaming input from stdin, which leaves all comments in place\n");
 printf("  all comment tokens keep their filename and linenumber attributes\n");
 printf("  the comment tokens also contain a .bound field that points to the sucessor token in\n");
 printf("  the original source text (which could of course still be another comment)\n");
 printf("  if starting cobra without the -cpp flag and you later enable preprocessing\n");
 printf("  with a 'cpp on' command, the separate token stream is preserved and remains accessible\n");
 printf("\nExpressions\n");
 printf("  expressions are boolean clauses enclosed in round braces\n");
 printf("  e.g.: mark (a <= b && (.lnr < 100 || .fnm == cobra_lib.c))\n");
 printf("  the usual arithmetic and boolean operators can be used.\n");
 printf("  operands can be constants or .len, .curly, .round, .bracket, .fct or .fnm\n");
 printf("\nSpecial Symbols\n");
 printf("  the symbol $$ refers to the text of the current token,\n");
 printf("  which can be useful with mark ir in scripts\n");
}
static void
ctokens(int talk)
{
 if (talk
 && !no_match
 && !cobra_commands
 && !cobra_target
 && !cobra_texpr)
 { printf("%d core%s, %d files, %d tokens\n",
   Ncore, (Ncore > 1)?"s":"", Nfiles, count);
 }
 set_ranges(prim, plst, 3);
}
static void
ihandler(int unused)
{
 p_stop++;
 stop_threads();
 printf("\ninterrupt\n: ");
 fflush((__acrt_iob_func(1)));
}
static void
done(void)
{
 if (!preserve)
 { unlink(CobraProg);
  unlink(CobraDot);
  unlink(FsmDot);
  clear_file_list();
 }
 if (track_fd != ((void*)0))
 { fclose(track_fd);
 }
 memusage();
}
static void
cleanup(int unused)
{
 printf("interrupted\n");
 done();
 exit(1);
}
int
check_run(void)
{
 return try_read(".cobra_run");
}
void
set_cnt(const int n)
{
 cnt = n;
}
void
show_error(FILE *fd, int p_lnr)
{ char buf[2048];
 int lns = 0;
 (void) ((!!(prog_fd)) || (_assert("prog_fd","reference/upstream/src/cobra_lib.c",3812),0));
 rewind(prog_fd);
 while (fgets(buf, sizeof(buf), prog_fd))
 { lns++;
  fprintf(fd, "%c%2d %s",
   (lns==p_lnr)?'>':' ',
   lns, buf);
 }
}
void
set_regex(char *s)
{
 if (re_set[0])
 { fprintf((__acrt_iob_func(2)), "error: too many regular expressions in eval (%s)\n", s);
  return;
 }
 (void) regstart(0, s);
}
int
regex_match(const int n, const char *s)
{
 (void) ((!!(n >= 0 && n < 16)) || (_assert("n >= 0 && n < MAX_RE","reference/upstream/src/cobra_lib.c",3836),0));
 if (!re_set[n])
 { return 0;
 }
 return regexec(&rex[n], s, 0,0,0);
}
int
nr_marks(const int n)
{
 if (n >= 0 && n <=3)
 { global_n = n;
  run_threads(nr_marks_range);
  return cnt;
 }
 printf("expr: invalid query - size 1..3\n");
 return -1;
}
struct termios { unsigned int c_iflag, c_lflag, __windows_mode; };
int tcgetattr(int, struct termios *);
int tcsetattr(int, int, const struct termios *);

static struct termios n_tio;
static void
re_enable(void)
{
 n_tio.c_lflag |= (2u | 8u);
 n_tio.c_iflag &= ~128u;
 tcsetattr(0, 0, &n_tio);
 if (system("stty sane") < 0)
 { fprintf((__acrt_iob_func(2)), "cobra: could not reset stty\n");
 }
}
void
noreturn(void)
{
 fprintf((__acrt_iob_func(2)), "cobra: fatal error\n");
 re_enable();
 exit(1);
}
void
cobra_main(void)
{ int ch, i, n, m;
 History *h_ptr = (History *) 0;
 char buf[2048];
 ctokens(1);
 if (cobra_target && cobra_texpr)
 { printf("cobra: cannot specify both -f and -expr or -pattern\n");
  return;
 }
 set_tmpname(CobraProg, "cobra_prg", sizeof(CobraProg));
 set_tmpname(CobraDot, "cobra_dot", sizeof(CobraDot));
 set_tmpname(FsmDot, "cobra_fsm", sizeof(FsmDot));
 signal(2, cleanup);
 snprintf(ShowDot, sizeof(ShowDot), "%s %s%s &", "dotty", C_TMP, CobraDot);
 snprintf(ShowFsm, sizeof(ShowFsm), "%s %s%s &", "dotty", C_TMP, FsmDot);
 yytext = (char *) emalloc(2048*sizeof(char), 67);
 if (cobra_texpr)
 { cobra_te(cobra_texpr, 0, 0, 0);
  done();
  return;
 }
 if (cobra_target)
 { no_match = 1;
  read_scripts();
  if (!cobra_commands)
  { done();
   return;
 } }
 if (cobra_commands)
 { if (strlen(cobra_commands) >= sizeof(buf))
  { printf("cobra: command too long (max %d chars)\n",
    (int) sizeof(buf));
   done();
   return;
  }
  if (verbose>1)
  { printf("execute cobra commands\n");
  }
  strcpy(buf, cobra_commands);
  (void) one_line(trimline(buf));
  done();
  return;
 }
 if (!gui)
 { tcgetattr(0, &n_tio);
  n_tio.c_lflag &= (~2u & ~8u);
  n_tio.c_lflag |= (1u);
  tcsetattr(0, 0, &n_tio);
  signal(2, ihandler);
  atexit(re_enable);
 }
 for (;;)
 {
  if (gui)
  { printf("Ready: \n");
     fflush((__acrt_iob_func(1)));
     if (!fgets(buf, sizeof(buf), (__acrt_iob_func(0))))
     { break;
     }
  } else
  { if (!prog_fd && !no_echo)
     { printf("%c: ", 13);
     }
     n = 0;
     memset(buf, 0, sizeof(buf));
     do {
   m = 0;
   signal(2, (__p_sig_fn_t)1);
   ch = fgetc((__acrt_iob_func(0)));
   signal(2, ihandler);
   buf[n++] = (char) ch;
   switch (ch) {
   case 127:
   case 8:
    buf[--n] = '\0';
__zibra_label("erase"); if (n > 0)
    { buf[--n] = '\0';
     m = 1;
    }
    break;
   case 21:
    n = 0;
    m = strlen(buf);
    memset(buf, 0, sizeof(buf));
    break;
   case 23:
    buf[--n] = '\0';
    m = strlen(buf);
    while (n >= 0 && buf[n] != ' ')
    { buf[n--] = '\0';
    }
    if (n > 0)
    { n++;
    }
    break;
   case 27:
    buf[--n] = '\0';
    if (fgetc((__acrt_iob_func(0))) != 91)
    { continue;
    }
    switch (fgetc((__acrt_iob_func(0)))) {
    case 65:
     if (h_ptr && h_ptr->prv)
     { h_ptr = h_ptr->prv;
     } else if (!h_ptr)
     { h_ptr = h_last;
     }
     break;
    case 66:
     if (h_ptr)
     { if (h_ptr->nxt)
      { h_ptr = h_ptr->nxt;
      } else
      { n = 0;
       m = strlen(buf);
       memset(buf, 0, sizeof(buf));
       h_ptr = 0;
       __zibra_goto("X");
     } }
     break;
    case 67:
     continue;
    case 68:
     __zibra_goto("erase");
    default:
     break;
    }
    if (h_ptr
    && strlen(h_ptr->s) < sizeof(buf))
    { m = strlen(buf);
     memset(buf, 0, sizeof(buf));
     snprintf(buf, sizeof(buf), "%s", h_ptr->s);
     n = strlen(buf);
    } else
    { continue;
    }
    break;
   case (-1):
    __zibra_goto("out");
   default:
    if (!no_echo)
    { putchar(ch);
    }
    __zibra_goto("Y");
    break;
   }
    __zibra_label("X"); printf("%c%s %s", 13, prog_fd?"":":", buf);
   for (i = 0; i < m; i++)
   { putchar(' ');
   }
   for (i = 0; i < m; i++)
   { putchar(8);
   }
    __zibra_label("Y"); ;
    } while (ch != '\n' && n < sizeof(buf) && p_stop < 10);
  }
  if (!one_line(trimline(buf)))
  { break;
  }
  h_ptr = (History *) 0;
  p_stop = 0;
 }
__zibra_label("out");
 if (!gui)
 { re_enable();
 }
 done();
}
static void
xchange(char *s)
{ static Prim *o_prim, *o_plst, *tmp;
 static int o_count = 0, o_tmp;
 if (is_comments_or_source() == (int) CMNT)
 {
  fprintf((__acrt_iob_func(2)), "warning: switching back to source stream\n");
  comments_or_source(0);
  cur = prim;
 }
 if (s)
 { if (strcmp(s, "off") == 0)
  { if (no_cpp)
   { return;
   }
  } else if (strcmp(s, "on") == 0)
  { if (!no_cpp)
   { return;
   }
  } else
  { printf("%s flag '%s' (expecting on or off)\n",
    strlen(s)>0?"unrecognized":"missing", s);
   return;
  }
 } else
 { printf("missing flag, expecting on or off\n");
  return;
 }
 if (no_cpp && no_cpp_sticks)
 { static int warned;
  if (!warned)
  { fprintf((__acrt_iob_func(2)), "error: cpp was disabled on the command-line\n");
   warned=1;
  }
  return;
 }
 no_cpp = 1 - no_cpp;
 if (!no_match)
 { printf("preprocessing: %s\n",
   no_cpp?"disabled":"enabled");
 }
 if (!o_prim || !o_plst)
 { int oncore = Ncore;
  o_prim = prim;
  o_plst = plst;
  o_count = count;
  prim = plst = (Prim *) 0;
  count = 0;
  if (Ncore > 1)
  { set_ncore(1);
  }
  rescan();
  if (oncore != Ncore)
  { set_ncore(oncore);
  }
 } else
 { tmp = o_prim;
  o_prim = prim;
  prim = tmp;
  tmp = o_plst;
  o_plst = plst;
  plst = tmp;
  o_tmp = count;
  count = o_count;
  o_count = o_tmp;
 }
 ctokens(1);
 fct_defs();
}
