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

struct _exception;
#pragma pack(push,_CRT_PACKING)
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;
  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;
  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;
  extern double * __imp__HUGE;
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };
  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__attribute__((__cdecl__)) *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__attribute__((__cdecl__)) *)(struct _exception *));
  double __attribute__((__cdecl__)) sin(double _X);
  double __attribute__((__cdecl__)) cos(double _X);
  double __attribute__((__cdecl__)) tan(double _X);
  double __attribute__((__cdecl__)) sinh(double _X);
  double __attribute__((__cdecl__)) cosh(double _X);
  double __attribute__((__cdecl__)) tanh(double _X);
  double __attribute__((__cdecl__)) asin(double _X);
  double __attribute__((__cdecl__)) acos(double _X);
  double __attribute__((__cdecl__)) atan(double _X);
  double __attribute__((__cdecl__)) atan2(double _Y,double _X);
  double __attribute__((__cdecl__)) exp(double _X);
  double __attribute__((__cdecl__)) log(double _X);
  double __attribute__((__cdecl__)) log10(double _X);
  double __attribute__((__cdecl__)) pow(double _X,double _Y);
  double __attribute__((__cdecl__)) sqrt(double _X);
  double __attribute__((__cdecl__)) ceil(double _X);
  double __attribute__((__cdecl__)) floor(double _X);
  extern float __attribute__((__cdecl__)) fabsf (float x);
  extern long double __attribute__((__cdecl__)) fabsl (long double);
  extern double __attribute__((__cdecl__)) fabs (double _X);
  double __attribute__((__cdecl__)) ldexp(double _X,int _Y);
  double __attribute__((__cdecl__)) frexp(double _X,int *_Y);
  double __attribute__((__cdecl__)) modf(double _X,double *_Y);
  double __attribute__((__cdecl__)) fmod(double _X,double _Y);
  void __attribute__((__cdecl__)) sincos (double __x, double *p_sin, double *p_cos);
  void __attribute__((__cdecl__)) sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __attribute__((__cdecl__)) sincosf (float __x, float *p_sin, float *p_cos);
  struct _complex {
    double x;
    double y;
  };
  double __attribute__((__cdecl__)) _cabs(struct _complex _ComplexA);
  double __attribute__((__cdecl__)) _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _j0(double _X);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _j1(double _X);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _y0(double _X);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _y1(double _X);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _yn(int _X,double _Y);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _matherr (struct _exception *);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _logb (double);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __attribute__((__cdecl__)) _scalb (double, long);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _finite (double);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fpclass (double);
  __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isnan (double);
typedef float float_t;
typedef double double_t;
  extern int __attribute__((__cdecl__)) __fpclassifyl (long double);
  extern int __attribute__((__cdecl__)) __fpclassifyf (float);
  extern int __attribute__((__cdecl__)) __fpclassify (double);
  extern int __attribute__((__cdecl__)) __isnan (double);
  extern int __attribute__((__cdecl__)) __isnanf (float);
  extern int __attribute__((__cdecl__)) __isnanl (long double);
  extern int __attribute__((__cdecl__)) __signbit (double);
  extern int __attribute__((__cdecl__)) __signbitf (float);
  extern int __attribute__((__cdecl__)) __signbitl (long double);
  extern float __attribute__((__cdecl__)) sinf(float _X);
  extern long double __attribute__((__cdecl__)) sinl(long double);
  extern float __attribute__((__cdecl__)) cosf(float _X);
  extern long double __attribute__((__cdecl__)) cosl(long double);
  extern float __attribute__((__cdecl__)) tanf(float _X);
  extern long double __attribute__((__cdecl__)) tanl(long double);
  extern float __attribute__((__cdecl__)) asinf(float _X);
  extern long double __attribute__((__cdecl__)) asinl(long double);
  extern float __attribute__((__cdecl__)) acosf (float);
  extern long double __attribute__((__cdecl__)) acosl (long double);
  extern float __attribute__((__cdecl__)) atanf (float);
  extern long double __attribute__((__cdecl__)) atanl (long double);
  extern float __attribute__((__cdecl__)) atan2f (float, float);
  extern long double __attribute__((__cdecl__)) atan2l (long double, long double);
  extern float __attribute__((__cdecl__)) sinhf(float _X);
  extern long double __attribute__((__cdecl__)) sinhl(long double);
  extern float __attribute__((__cdecl__)) coshf(float _X);
  extern long double __attribute__((__cdecl__)) coshl(long double);
  extern float __attribute__((__cdecl__)) tanhf(float _X);
  extern long double __attribute__((__cdecl__)) tanhl(long double);
  extern double __attribute__((__cdecl__)) acosh (double);
  extern float __attribute__((__cdecl__)) acoshf (float);
  extern long double __attribute__((__cdecl__)) acoshl (long double);
  extern double __attribute__((__cdecl__)) asinh (double);
  extern float __attribute__((__cdecl__)) asinhf (float);
  extern long double __attribute__((__cdecl__)) asinhl (long double);
  extern double __attribute__((__cdecl__)) atanh (double);
  extern float __attribute__((__cdecl__)) atanhf (float);
  extern long double __attribute__((__cdecl__)) atanhl (long double);
  extern float __attribute__((__cdecl__)) expf(float _X);
  extern long double __attribute__((__cdecl__)) expl(long double);
  extern double __attribute__((__cdecl__)) exp2(double);
  extern float __attribute__((__cdecl__)) exp2f(float);
  extern long double __attribute__((__cdecl__)) exp2l(long double);
  extern double __attribute__((__cdecl__)) expm1(double);
  extern float __attribute__((__cdecl__)) expm1f(float);
  extern long double __attribute__((__cdecl__)) expm1l(long double);
  extern float frexpf(float _X,int *_Y);
  extern long double __attribute__((__cdecl__)) frexpl(long double,int *);
  extern int __attribute__((__cdecl__)) ilogb (double);
  extern int __attribute__((__cdecl__)) ilogbf (float);
  extern int __attribute__((__cdecl__)) ilogbl (long double);
  extern float __attribute__((__cdecl__)) ldexpf(float _X,int _Y);
  extern long double __attribute__((__cdecl__)) ldexpl (long double, int);
  extern float __attribute__((__cdecl__)) logf (float);
  extern long double __attribute__((__cdecl__)) logl(long double);
  extern float __attribute__((__cdecl__)) log10f (float);
  extern long double __attribute__((__cdecl__)) log10l(long double);
  extern double __attribute__((__cdecl__)) log1p(double);
  extern float __attribute__((__cdecl__)) log1pf(float);
  extern long double __attribute__((__cdecl__)) log1pl(long double);
  extern double __attribute__((__cdecl__)) log2 (double);
  extern float __attribute__((__cdecl__)) log2f (float);
  extern long double __attribute__((__cdecl__)) log2l (long double);
  extern double __attribute__((__cdecl__)) logb (double);
  extern float __attribute__((__cdecl__)) logbf (float);
  extern long double __attribute__((__cdecl__)) logbl (long double);
  extern float __attribute__((__cdecl__)) modff (float, float*);
  extern long double __attribute__((__cdecl__)) modfl (long double, long double*);
  extern double __attribute__((__cdecl__)) scalbn (double, int);
  extern float __attribute__((__cdecl__)) scalbnf (float, int);
  extern long double __attribute__((__cdecl__)) scalbnl (long double, int);
  extern double __attribute__((__cdecl__)) scalbln (double, long);
  extern float __attribute__((__cdecl__)) scalblnf (float, long);
  extern long double __attribute__((__cdecl__)) scalblnl (long double, long);
  extern double __attribute__((__cdecl__)) cbrt (double);
  extern float __attribute__((__cdecl__)) cbrtf (float);
  extern long double __attribute__((__cdecl__)) cbrtl (long double);
  extern double __attribute__((__cdecl__)) hypot (double, double) ;
  extern float __attribute__((__cdecl__)) hypotf (float x, float y);
  extern long double __attribute__((__cdecl__)) hypotl (long double, long double);
  extern float __attribute__((__cdecl__)) powf(float _X,float _Y);
  extern long double __attribute__((__cdecl__)) powl (long double, long double);
  extern float __attribute__((__cdecl__)) sqrtf (float);
  extern long double sqrtl(long double);
  extern double __attribute__((__cdecl__)) erf (double);
  extern float __attribute__((__cdecl__)) erff (float);
  extern long double __attribute__((__cdecl__)) erfl (long double);
  extern double __attribute__((__cdecl__)) erfc (double);
  extern float __attribute__((__cdecl__)) erfcf (float);
  extern long double __attribute__((__cdecl__)) erfcl (long double);
  extern double __attribute__((__cdecl__)) lgamma (double);
  extern float __attribute__((__cdecl__)) lgammaf (float);
  extern long double __attribute__((__cdecl__)) lgammal (long double);
  extern int signgam;
  extern double __attribute__((__cdecl__)) tgamma (double);
  extern float __attribute__((__cdecl__)) tgammaf (float);
  extern long double __attribute__((__cdecl__)) tgammal (long double);
  extern float __attribute__((__cdecl__)) ceilf (float);
  extern long double __attribute__((__cdecl__)) ceill (long double);
  extern float __attribute__((__cdecl__)) floorf (float);
  extern long double __attribute__((__cdecl__)) floorl (long double);
  extern double __attribute__((__cdecl__)) nearbyint ( double);
  extern float __attribute__((__cdecl__)) nearbyintf (float);
  extern long double __attribute__((__cdecl__)) nearbyintl (long double);
extern double __attribute__((__cdecl__)) rint (double);
extern float __attribute__((__cdecl__)) rintf (float);
extern long double __attribute__((__cdecl__)) rintl (long double);
extern long __attribute__((__cdecl__)) lrint (double);
extern long __attribute__((__cdecl__)) lrintf (float);
extern long __attribute__((__cdecl__)) lrintl (long double);
__extension__ long long __attribute__((__cdecl__)) llrint (double);
__extension__ long long __attribute__((__cdecl__)) llrintf (float);
__extension__ long long __attribute__((__cdecl__)) llrintl (long double);
  extern double __attribute__((__cdecl__)) round (double);
  extern float __attribute__((__cdecl__)) roundf (float);
  extern long double __attribute__((__cdecl__)) roundl (long double);
  extern long __attribute__((__cdecl__)) lround (double);
  extern long __attribute__((__cdecl__)) lroundf (float);
  extern long __attribute__((__cdecl__)) lroundl (long double);
  __extension__ long long __attribute__((__cdecl__)) llround (double);
  __extension__ long long __attribute__((__cdecl__)) llroundf (float);
  __extension__ long long __attribute__((__cdecl__)) llroundl (long double);
  extern double __attribute__((__cdecl__)) trunc (double);
  extern float __attribute__((__cdecl__)) truncf (float);
  extern long double __attribute__((__cdecl__)) truncl (long double);
  extern float __attribute__((__cdecl__)) fmodf (float, float);
  extern long double __attribute__((__cdecl__)) fmodl (long double, long double);
  extern double __attribute__((__cdecl__)) remainder (double, double);
  extern float __attribute__((__cdecl__)) remainderf (float, float);
  extern long double __attribute__((__cdecl__)) remainderl (long double, long double);
  extern double __attribute__((__cdecl__)) remquo(double, double, int *);
  extern float __attribute__((__cdecl__)) remquof(float, float, int *);
  extern long double __attribute__((__cdecl__)) remquol(long double, long double, int *);
  extern double __attribute__((__cdecl__)) copysign (double, double);
  extern float __attribute__((__cdecl__)) copysignf (float, float);
  extern long double __attribute__((__cdecl__)) copysignl (long double, long double);
  extern double __attribute__((__cdecl__)) nan(const char *tagp);
  extern float __attribute__((__cdecl__)) nanf(const char *tagp);
  extern long double __attribute__((__cdecl__)) nanl(const char *tagp);
  extern double __attribute__((__cdecl__)) nextafter (double, double);
  extern float __attribute__((__cdecl__)) nextafterf (float, float);
  extern long double __attribute__((__cdecl__)) nextafterl (long double, long double);
  extern double __attribute__((__cdecl__)) nexttoward (double, long double);
  extern float __attribute__((__cdecl__)) nexttowardf (float, long double);
  extern long double __attribute__((__cdecl__)) nexttowardl (long double, long double);
  extern double __attribute__((__cdecl__)) fdim (double x, double y);
  extern float __attribute__((__cdecl__)) fdimf (float x, float y);
  extern long double __attribute__((__cdecl__)) fdiml (long double x, long double y);
  extern double __attribute__((__cdecl__)) fmax (double, double);
  extern float __attribute__((__cdecl__)) fmaxf (float, float);
  extern long double __attribute__((__cdecl__)) fmaxl (long double, long double);
  extern double __attribute__((__cdecl__)) fmin (double, double);
  extern float __attribute__((__cdecl__)) fminf (float, float);
  extern long double __attribute__((__cdecl__)) fminl (long double, long double);
  extern double __attribute__((__cdecl__)) fma (double, double, double);
  extern float __attribute__((__cdecl__)) fmaf (float, float, float);
  extern long double __attribute__((__cdecl__)) fmal (long double, long double, long double);
   __attribute__ ((__dllimport__)) float __attribute__((__cdecl__)) _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __attribute__((__cdecl__)) _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __attribute__((__cdecl__)) _logbf(float _X);
   __attribute__ ((__dllimport__)) float __attribute__((__cdecl__)) _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _finitef(float _X);
   __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __attribute__((__cdecl__)) _fpclassf(float _X);
   extern long double __attribute__((__cdecl__)) _chgsignl (long double);
#pragma pack(pop)
extern int *Cdepth;
extern char *array_ix(const char *a, const int idx, const int ix);
extern char *derive_string(Prim **, Lextok *, const int, const char *);
extern int incr_aname_el(Lextok *p, Rtype *ts, const int tp, Rtype *rv, const int ix);
extern int array_sum_el(const char *a, const char *e);
extern int array_sz(const char *a, const int ix);
extern int is_aname(const char *a, const int ix);
extern uint hasher(const char *s);
extern void array_unify(Lextok *qin, const int cid);
extern void eval_aname(Prim **ref_p, Lextok *q, Rtype *ts, const int ix);
extern void eval_prog(Prim **, Lextok *, Rtype *, const int);
extern void ini_arrays(void);
extern void prepopulate(int k, const int ix);
extern void rm_aname(const char *a, int one, const int ix);
extern void rm_aname_el(Prim **ref_p, Lextok *t, const int ix);
extern void rm_var(const char *s, int one, const int ix);
extern void set_aname(const Lextok *p, Rtype *ts, Rtype *rv, const int ix);
extern void what_type(FILE *, Renum);
typedef struct TList TList;
struct TList {
 char *nm;
 Prim *head;
 Prim *tail;
 int len;
 TList *nxt;
};
extern Prim *top(const char *, const int);
extern Prim *bot(const char *, const int);
extern Prim *obtain_el(const int);
extern void pop_top(const char *, const int);
extern void pop_bot(const char *, const int);
extern void add_top(const char *, Prim *, const int);
extern void add_bot(const char *, Prim *, const int);
extern void unlist(const char *, const int);
extern void ini_lists(void);
extern void release_el(Prim *, const int);
extern int llength(const char *, const int);
typedef struct Block Block;
typedef struct Cstack Cstack;
typedef struct Var_nm Var_nm;
typedef struct REX REX;
struct Block {
 int btyp;
 Lextok *enter;
 Lextok *leave;
 Block *nxt;
};
struct Cstack {
 const char *nm;
 Lextok *formals;
 Lextok *actuals;
 Lextok *ra;
 Cstack *nxt;
};
struct REX {
 regex_t *rexpr;
 char *s;
 REX *nxt;
};
struct Var_nm {
 Renum rtyp;
 ulong h2;
 const char *nm;
  Prim *pm;
  char *s;
  float v;
 int cdepth;
 Var_nm *nxt;
};
static char *nr_tbl[] = {
 "0", "1", "2", "3", "4",
 "5", "6", "7", "8", "9"
};
static REX *re_lst;
static REX *re_free;
static Block **block;
static Block **b_free;
static Cstack **cstack;
static Cstack **c_free;
static Var_nm **v_names;
static Var_nm **v_free;
static Function *functions;
static Prim none;
static Lextok *p_tree;
static Lextok *break_out;
static Lextok *break_nm;
static Lextok *in_fct_def;
static Lextok **my_tree;
static Separate *sep;
static Var_nm *lab_lst;
static int *has_lock;
static int nest;
static int p_lnr = 1;
static int p_seq = 1;
static int n_blocks;
static int a_cnt;
static int v_cnt;
static int *t_stop;
static Block *pop_context(int, int);
static Lextok *mk_for(Lextok *, Lextok *, Lextok *, Lextok *);
static Lextok *mk_foreach(Lextok *, Lextok *, Lextok *, Lextok *, Lextok *);
static Lextok *new_lex(int, Lextok *, Lextok *);
static Var_nm *mk_var(const char *, const int, const int);
static Var_nm *check_var(const char *, const int);
static void set_break(void);
static Lextok *add_return(Lextok *);
static char *strrstr(const char *, const char *);
static int xxlex(void);
static void add_fct(Lextok *);
static void check_global(Lextok *);
static void dump_graph(FILE *, Lextok *, char *);
static void fixstr(Lextok *);
static void handle_global(Lextok *);
static void mk_fsm(Lextok *, const int);
static void mk_lab(Lextok *, Lextok *);
static void push_context(Lextok *, Lextok *, int, int);
static void tok2txt(Lextok *, FILE *);
static void xxerror(const char *);
int *Cdepth;
extern int xxdebug;
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,
    YYerror = 256,
    YYUNDEF = 257,
    NR = 258,
    STRING = 259,
    NAME = 260,
    IF = 261,
    IF2 = 262,
    ELSE = 263,
    ELIF = 264,
    WHILE = 265,
    FOR = 266,
    FOREACH = 267,
    IN = 268,
    PRINT = 269,
    ARG = 270,
    SKIP = 271,
    GOTO = 272,
    BREAK = 273,
    CONTINUE = 274,
    STOP = 275,
    NEXT_T = 276,
    BEGIN = 277,
    END = 278,
    SIZE = 279,
    RETRIEVE = 280,
    FUNCTION = 281,
    CALL = 282,
    ROUND = 283,
    BRACKET = 284,
    CURLY = 285,
    LEN = 286,
    MARK = 287,
    SEQ = 288,
    LNR = 289,
    RANGE = 290,
    FNM = 291,
    FCT = 292,
    ITOSTR = 293,
    ATOI = 294,
    BOUND = 295,
    MBND_D = 296,
    MBND_R = 297,
    NXT = 298,
    PRV = 299,
    JMP = 300,
    UNSET = 301,
    RETURN = 302,
    RE_MATCH = 303,
    FIRST_T = 304,
    LAST_T = 305,
    TXT = 306,
    TYP = 307,
    NEWTOK = 308,
    SUBSTR = 309,
    GSUB = 310,
    INT = 311,
    FLOAT = 312,
    SPLIT = 313,
    SET_RANGES = 314,
    CPU = 315,
    N_CORE = 316,
    SUM = 317,
    STRLEN = 318,
    STRCMP = 319,
    STRSTR = 320,
    STRRSTR = 321,
    A_UNIFY = 322,
    LOCK = 323,
    UNLOCK = 324,
    ASSERT = 325,
    TERSE = 326,
    TRUE = 327,
    FALSE = 328,
    VERBOSE = 329,
    FCTS = 330,
    MARKS = 331,
    SAVE = 332,
    RESTORE = 333,
    RESET = 334,
    SRC_LN = 335,
    SRC_NM = 336,
    HASH = 337,
    HASHARRAY = 338,
    ADD_PATTERN = 339,
    DEL_PATTERN = 340,
    IS_PATTERN = 341,
    CP_PSET = 342,
    ADD_TOP = 343,
    ADD_BOT = 344,
    POP_TOP = 345,
    POP_BOT = 346,
    TOP = 347,
    BOT = 348,
    OBTAIN_EL = 349,
    RELEASE_EL = 350,
    UNLIST = 351,
    LLENGTH = 352,
    GLOBAL = 353,
    LIST2SET = 354,
    DISAMBIGUATE = 355,
    WITH = 356,
    OPEN = 357,
    CLOSE = 358,
    GETS = 359,
    PUTS = 360,
    UNLINK = 361,
    EXEC = 362,
    OR = 363,
    AND = 364,
    B_OR = 365,
    B_AND = 366,
    B_XOR = 367,
    EQ = 368,
    NE = 369,
    GT = 370,
    LT = 371,
    GE = 372,
    LE = 373,
    LSH = 374,
    RSH = 375,
    EXP = 376,
    UMIN = 377,
    INCR = 378,
    DECR = 379
  };
  typedef enum yytokentype yytoken_kind_t;
extern Lexptr xxlval;
int xxparse (void);

enum yysymbol_kind_t
{
  YYSYMBOL_YYEMPTY = -2,
  YYSYMBOL_YYEOF = 0,
  YYSYMBOL_YYerror = 1,
  YYSYMBOL_YYUNDEF = 2,
  YYSYMBOL_NR = 3,
  YYSYMBOL_STRING = 4,
  YYSYMBOL_NAME = 5,
  YYSYMBOL_IF = 6,
  YYSYMBOL_IF2 = 7,
  YYSYMBOL_ELSE = 8,
  YYSYMBOL_ELIF = 9,
  YYSYMBOL_WHILE = 10,
  YYSYMBOL_FOR = 11,
  YYSYMBOL_FOREACH = 12,
  YYSYMBOL_IN = 13,
  YYSYMBOL_PRINT = 14,
  YYSYMBOL_ARG = 15,
  YYSYMBOL_SKIP = 16,
  YYSYMBOL_GOTO = 17,
  YYSYMBOL_BREAK = 18,
  YYSYMBOL_CONTINUE = 19,
  YYSYMBOL_STOP = 20,
  YYSYMBOL_NEXT_T = 21,
  YYSYMBOL_BEGIN = 22,
  YYSYMBOL_END = 23,
  YYSYMBOL_SIZE = 24,
  YYSYMBOL_RETRIEVE = 25,
  YYSYMBOL_FUNCTION = 26,
  YYSYMBOL_CALL = 27,
  YYSYMBOL_ROUND = 28,
  YYSYMBOL_BRACKET = 29,
  YYSYMBOL_CURLY = 30,
  YYSYMBOL_LEN = 31,
  YYSYMBOL_MARK = 32,
  YYSYMBOL_SEQ = 33,
  YYSYMBOL_LNR = 34,
  YYSYMBOL_RANGE = 35,
  YYSYMBOL_FNM = 36,
  YYSYMBOL_FCT = 37,
  YYSYMBOL_ITOSTR = 38,
  YYSYMBOL_ATOI = 39,
  YYSYMBOL_BOUND = 40,
  YYSYMBOL_MBND_D = 41,
  YYSYMBOL_MBND_R = 42,
  YYSYMBOL_NXT = 43,
  YYSYMBOL_PRV = 44,
  YYSYMBOL_JMP = 45,
  YYSYMBOL_UNSET = 46,
  YYSYMBOL_RETURN = 47,
  YYSYMBOL_RE_MATCH = 48,
  YYSYMBOL_FIRST_T = 49,
  YYSYMBOL_LAST_T = 50,
  YYSYMBOL_TXT = 51,
  YYSYMBOL_TYP = 52,
  YYSYMBOL_NEWTOK = 53,
  YYSYMBOL_SUBSTR = 54,
  YYSYMBOL_GSUB = 55,
  YYSYMBOL_INT = 56,
  YYSYMBOL_FLOAT = 57,
  YYSYMBOL_SPLIT = 58,
  YYSYMBOL_SET_RANGES = 59,
  YYSYMBOL_CPU = 60,
  YYSYMBOL_N_CORE = 61,
  YYSYMBOL_SUM = 62,
  YYSYMBOL_STRLEN = 63,
  YYSYMBOL_STRCMP = 64,
  YYSYMBOL_STRSTR = 65,
  YYSYMBOL_STRRSTR = 66,
  YYSYMBOL_A_UNIFY = 67,
  YYSYMBOL_LOCK = 68,
  YYSYMBOL_UNLOCK = 69,
  YYSYMBOL_ASSERT = 70,
  YYSYMBOL_TERSE = 71,
  YYSYMBOL_TRUE = 72,
  YYSYMBOL_FALSE = 73,
  YYSYMBOL_VERBOSE = 74,
  YYSYMBOL_FCTS = 75,
  YYSYMBOL_MARKS = 76,
  YYSYMBOL_SAVE = 77,
  YYSYMBOL_RESTORE = 78,
  YYSYMBOL_RESET = 79,
  YYSYMBOL_SRC_LN = 80,
  YYSYMBOL_SRC_NM = 81,
  YYSYMBOL_HASH = 82,
  YYSYMBOL_HASHARRAY = 83,
  YYSYMBOL_ADD_PATTERN = 84,
  YYSYMBOL_DEL_PATTERN = 85,
  YYSYMBOL_IS_PATTERN = 86,
  YYSYMBOL_CP_PSET = 87,
  YYSYMBOL_ADD_TOP = 88,
  YYSYMBOL_ADD_BOT = 89,
  YYSYMBOL_POP_TOP = 90,
  YYSYMBOL_POP_BOT = 91,
  YYSYMBOL_TOP = 92,
  YYSYMBOL_BOT = 93,
  YYSYMBOL_OBTAIN_EL = 94,
  YYSYMBOL_RELEASE_EL = 95,
  YYSYMBOL_UNLIST = 96,
  YYSYMBOL_LLENGTH = 97,
  YYSYMBOL_GLOBAL = 98,
  YYSYMBOL_LIST2SET = 99,
  YYSYMBOL_DISAMBIGUATE = 100,
  YYSYMBOL_WITH = 101,
  YYSYMBOL_OPEN = 102,
  YYSYMBOL_CLOSE = 103,
  YYSYMBOL_GETS = 104,
  YYSYMBOL_PUTS = 105,
  YYSYMBOL_UNLINK = 106,
  YYSYMBOL_EXEC = 107,
  YYSYMBOL_108_ = 108,
  YYSYMBOL_OR = 109,
  YYSYMBOL_AND = 110,
  YYSYMBOL_B_OR = 111,
  YYSYMBOL_B_AND = 112,
  YYSYMBOL_B_XOR = 113,
  YYSYMBOL_EQ = 114,
  YYSYMBOL_NE = 115,
  YYSYMBOL_GT = 116,
  YYSYMBOL_LT = 117,
  YYSYMBOL_GE = 118,
  YYSYMBOL_LE = 119,
  YYSYMBOL_LSH = 120,
  YYSYMBOL_RSH = 121,
  YYSYMBOL_EXP = 122,
  YYSYMBOL_123_ = 123,
  YYSYMBOL_124_ = 124,
  YYSYMBOL_125_ = 125,
  YYSYMBOL_126_ = 126,
  YYSYMBOL_127_ = 127,
  YYSYMBOL_128_ = 128,
  YYSYMBOL_129_ = 129,
  YYSYMBOL_130_ = 130,
  YYSYMBOL_UMIN = 131,
  YYSYMBOL_132_ = 132,
  YYSYMBOL_INCR = 133,
  YYSYMBOL_DECR = 134,
  YYSYMBOL_135_ = 135,
  YYSYMBOL_136_ = 136,
  YYSYMBOL_137_ = 137,
  YYSYMBOL_138_ = 138,
  YYSYMBOL_139_ = 139,
  YYSYMBOL_140_ = 140,
  YYSYMBOL_141_ = 141,
  YYSYMBOL_142_ = 142,
  YYSYMBOL_143_ = 143,
  YYSYMBOL_144_ = 144,
  YYSYMBOL_145_ = 145,
  YYSYMBOL_YYACCEPT = 146,
  YYSYMBOL_all = 147,
  YYSYMBOL_c_prog = 148,
  YYSYMBOL_prog = 149,
  YYSYMBOL_cmpnd_stmnt = 150,
  YYSYMBOL_stmnt = 151,
  YYSYMBOL_152_1 = 152,
  YYSYMBOL_opt_type = 153,
  YYSYMBOL_b_stmnt = 154,
  YYSYMBOL_src_ln = 155,
  YYSYMBOL_t_ref = 156,
  YYSYMBOL_params = 157,
  YYSYMBOL_actuals = 158,
  YYSYMBOL_glob_nm = 159,
  YYSYMBOL_glob_list = 160,
  YYSYMBOL_par_list = 161,
  YYSYMBOL_optelse = 162,
  YYSYMBOL_args = 163,
  YYSYMBOL_b_name = 164,
  YYSYMBOL_expr = 165,
  YYSYMBOL_n_or_s = 166,
  YYSYMBOL_optcond = 167,
  YYSYMBOL_s_ref = 168,
  YYSYMBOL_p_ref = 169,
  YYSYMBOL_p_lhs = 170,
  YYSYMBOL_opt_dot = 171,
  YYSYMBOL_e_list = 172,
  YYSYMBOL_fld = 173
};
typedef enum yysymbol_kind_t yysymbol_kind_t;
typedef signed char yytype_int8;
typedef short yytype_int16;
typedef unsigned char yytype_uint8;
typedef unsigned short yytype_uint16;
typedef yytype_int16 yy_state_t;
typedef int yy_state_fast_t;
union yyalloc
{
  yy_state_t yyss_alloc;
  Lexptr yyvs_alloc;
};
static const yytype_uint8 yytranslate[] =
{
       0, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 129, 2, 145, 2, 127, 2, 2,
     138, 139, 125, 123, 142, 124, 135, 126, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 140, 141,
       2, 108, 2, 2, 132, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 143, 2, 144, 130, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 136, 2, 137, 128, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 1, 2, 3, 4,
       5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
      15, 16, 17, 18, 19, 20, 21, 22, 23, 24,
      25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
      35, 36, 37, 38, 39, 40, 41, 42, 43, 44,
      45, 46, 47, 48, 49, 50, 51, 52, 53, 54,
      55, 56, 57, 58, 59, 60, 61, 62, 63, 64,
      65, 66, 67, 68, 69, 70, 71, 72, 73, 74,
      75, 76, 77, 78, 79, 80, 81, 82, 83, 84,
      85, 86, 87, 88, 89, 90, 91, 92, 93, 94,
      95, 96, 97, 98, 99, 100, 101, 102, 103, 104,
     105, 106, 107, 109, 110, 111, 112, 113, 114, 115,
     116, 117, 118, 119, 120, 121, 122, 131, 133, 134
};
static const yytype_int16 yyrline[] =
{
       0, 167, 167, 169, 171, 172, 180, 185, 191, 192,
     198, 202, 202, 220, 221, 223, 224, 226, 227, 228,
     229, 234, 235, 236, 237, 242, 243, 244, 245, 246,
     247, 248, 249, 250, 251, 252, 253, 254, 255, 256,
     257, 259, 264, 270, 271, 272, 273, 274, 275, 277,
     278, 279, 280, 281, 283, 284, 285, 286, 287, 288,
     290, 291, 293, 294, 295, 296, 297, 299, 300, 302,
     303, 306, 307, 309, 310, 313, 314, 317, 318, 319,
     322, 323, 326, 327, 330, 331, 332, 333, 334, 335,
     336, 337, 338, 339, 340, 341, 342, 343, 344, 345,
     346, 347, 348, 349, 350, 351, 352, 353, 354, 355,
     356, 357, 358, 359, 365, 367, 368, 369, 370, 371,
     372, 373, 374, 375, 376, 377, 378, 379, 380, 381,
     382, 383, 384, 385, 386, 387, 388, 389, 390, 391,
     392, 393, 394, 395, 396, 397, 398, 399, 400, 401,
     402, 403, 405, 406, 408, 409, 410, 412, 413, 415,
     416, 417, 418, 420, 429, 430, 442, 443, 455, 456,
     458, 459, 460, 461, 462, 463, 464, 465, 466, 467,
     468, 469, 470, 471, 472, 473, 474, 475
};
static const char *yysymbol_name (yysymbol_kind_t yysymbol) __attribute__ ((__unused__));
static const char *const yytname[] =
{
  "\"end of file\"", "error", "\"invalid token\"", "NR", "STRING", "NAME",
  "IF", "IF2", "ELSE", "ELIF", "WHILE", "FOR", "FOREACH", "IN", "PRINT",
  "ARG", "SKIP", "GOTO", "BREAK", "CONTINUE", "STOP", "NEXT_T", "BEGIN",
  "END", "SIZE", "RETRIEVE", "FUNCTION", "CALL", "ROUND", "BRACKET",
  "CURLY", "LEN", "MARK", "SEQ", "LNR", "RANGE", "FNM", "FCT", "ITOSTR",
  "ATOI", "BOUND", "MBND_D", "MBND_R", "NXT", "PRV", "JMP", "UNSET",
  "RETURN", "RE_MATCH", "FIRST_T", "LAST_T", "TXT", "TYP", "NEWTOK",
  "SUBSTR", "GSUB", "INT", "FLOAT", "SPLIT", "SET_RANGES", "CPU", "N_CORE",
  "SUM", "STRLEN", "STRCMP", "STRSTR", "STRRSTR", "A_UNIFY", "LOCK",
  "UNLOCK", "ASSERT", "TERSE", "TRUE", "FALSE", "VERBOSE", "FCTS", "MARKS",
  "SAVE", "RESTORE", "RESET", "SRC_LN", "SRC_NM", "HASH", "HASHARRAY",
  "ADD_PATTERN", "DEL_PATTERN", "IS_PATTERN", "CP_PSET", "ADD_TOP",
  "ADD_BOT", "POP_TOP", "POP_BOT", "TOP", "BOT", "OBTAIN_EL", "RELEASE_EL",
  "UNLIST", "LLENGTH", "GLOBAL", "LIST2SET", "DISAMBIGUATE", "WITH",
  "OPEN", "CLOSE", "GETS", "PUTS", "UNLINK", "EXEC", "'='", "OR", "AND",
  "B_OR", "B_AND", "B_XOR", "EQ", "NE", "GT", "LT", "GE", "LE", "LSH",
  "RSH", "EXP", "'+'", "'-'", "'*'", "'/'", "'%'", "'~'", "'!'", "'^'",
  "UMIN", "'@'", "INCR", "DECR", "'.'", "'{'", "'}'", "'('", "')'", "':'",
  "';'", "','", "'['", "']'", "'#'", "$accept", "all", "c_prog", "prog",
  "cmpnd_stmnt", "stmnt", "$@1", "opt_type", "b_stmnt", "src_ln", "t_ref",
  "params", "actuals", "glob_nm", "glob_list", "par_list", "optelse",
  "args", "b_name", "expr", "n_or_s", "optcond", "s_ref", "p_ref", "p_lhs",
  "opt_dot", "e_list", "fld", ((void*)0)
};
static const char *
yysymbol_name (yysymbol_kind_t yysymbol)
{
  return yytname[yysymbol];
}
static const yytype_int16 yypact[] =
{
    -115, 830, 54, -328, -28, -73, -52, -33, 90, 737,
     101, -328, -328, -328, -328, 104, 113, 737, -18, -17,
     -15, -14, -10, -7, -5, -3, 7, -328, -328, 12,
      13, 15, 16, 18, 19, 21, 22, 124, 23, 134,
     135, 144, 737, 737, 460, 25, -328, 830, 26, 28,
      29, -88, -328, 737, 830, 737, 737, 737, 147, -328,
      30, -328, -328, -94, -328, -328, 31, 32, 33, 34,
      43, -328, -328, 53, 57, 58, 59, 62, -328, -328,
      63, 64, 65, 66, 67, -328, -328, -328, -328, 88,
      89, 96, 111, 112, 114, 115, 117, 118, 119, 737,
     737, 737, 737, 737, 14, 737, 158, 737, -104, 1853,
      40, -328, -328, 120, 85, 1853, 737, 385, 127, 142,
     737, 143, 737, 737, 154, 503, 503, 254, 287, 291,
     292, 737, 297, 174, -328, 176, 737, -328, 315, 737,
    1853, 1853, -328, -328, -328, -328, -328, -328, -328, -328,
    -328, -328, -328, -328, -328, -328, -328, -328, -328, -328,
      29, -328, -328, -328, 737, 460, -328, 620, -328, -328,
     182, 1853, 180, -328, -112, -42, 1177, 310, 320, 737,
     322, 323, 737, 737, 1, 737, 737, 737, 737, 737,
      11, 737, 737, 737, 737, 737, 737, 737, 503, 503,
     327, 330, 197, 332, 333, 121, -328, -328, -328, -328,
    -328, -328, 1203, -328, 1853, 737, 737, 737, 737, 737,
     737, 737, 737, 737, 737, 737, 737, 737, 737, 737,
     737, 737, 737, 737, 737, 460, 334, 737, 153, -116,
    -328, 1229, -328, -328, 1255, -328, 189, 256, -328, -328,
    1853, 198, 199, 201, 202, 206, 207, 1281, 208, 204,
     124, 829, -328, 737, -328, 858, 29, 211, 1853, -328,
     737, -328, -115, -115, 345, 338, 214, 215, 213, 1307,
    1333, 220, 217, 219, 887, 916, 1359, 1385, 945, 223,
    1411, 974, 1003, 1032, 1437, 1463, 1061, 224, 245, 246,
     248, -328, 252, 253, -328, -328, -328, -328, -328, 1874,
    1891, 492, 492, 607, 607, 164, 164, 164, 164, -87,
     -87, -66, 17, 17, 263, 263, 263, 263, -328, -328,
     -89, -328, -55, 737, -328, 737, -328, -328, 737, 737,
       2, 2, 737, 737, -328, -328, -328, -328, -328, -328,
     390, 737, -328, 257, 1853, 387, -328, 258, 394, -328,
    -328, 737, -328, -328, -328, 737, 737, 737, -328, -328,
      37, -328, -328, 737, 396, 397, -328, -328, 737, -328,
     301, -328, -328, -328, -328, -328, 398, -328, 1489, 1515,
    1541, 1567, 269, 460, 264, -328, 270, 1593, 1619, 266,
    1090, -328, 5, -328, -115, 272, 1645, 1671, 1119, 1148,
     271, 275, 1697, 276, 277, 1723, 0, -328, -115, -328,
    -328, -328, -328, -328, 460, -328, 2, 2, -328, -328,
    -328, 737, -328, -328, -328, -115, -328, -328, 737, 737,
     412, -328, -328, -328, -328, -328, -328, 737, -328, -328,
     279, 280, 1749, -328, 1775, 1801, 281, 1827, -328, -328,
    -328, -328, -328, -328, -328
};
static const yytype_uint8 yydefact[] =
{
       0, 0, 0, 2, 82, 0, 0, 0, 15, 0,
       0, 56, 57, 59, 58, 0, 0, 55, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 60, 61, 0,
       0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 164, 0, 8, 4, 0, 0,
     166, 0, 1, 69, 0, 0, 0, 0, 0, 16,
       0, 149, 108, 82, 159, 160, 0, 0, 0, 0,
       0, 161, 162, 0, 0, 0, 0, 0, 145, 148,
       0, 0, 0, 0, 0, 146, 150, 151, 147, 0,
       0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 23, 166, 80,
     143, 144, 22, 0, 25, 54, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 71, 73, 21, 0, 51, 0, 0,
      52, 53, 184, 173, 174, 178, 180, 185, 179, 183,
     176, 175, 170, 171, 172, 181, 182, 177, 186, 187,
     166, 3, 5, 14, 0, 0, 163, 0, 34, 35,
       0, 168, 70, 13, 0, 0, 0, 0, 0, 69,
       0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 105, 106, 104, 107,
     138, 139, 0, 140, 81, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 67, 0, 0, 82,
      40, 0, 31, 32, 0, 27, 0, 0, 28, 158,
     157, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 50, 49, 165, 0, 166, 0, 17, 33,
       0, 83, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 82, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 126, 0, 0, 153, 152, 114, 84, 141, 91,
      92, 98, 99, 89, 90, 85, 87, 86, 88, 102,
     103, 100, 93, 94, 95, 96, 97, 101, 142, 75,
       0, 68, 0, 0, 38, 0, 39, 19, 0, 0,
       0, 0, 0, 0, 44, 45, 43, 46, 72, 74,
       0, 0, 167, 0, 169, 77, 7, 0, 0, 137,
     129, 0, 134, 135, 133, 0, 0, 0, 121, 122,
       0, 130, 128, 0, 0, 0, 127, 110, 0, 112,
     154, 124, 125, 123, 136, 11, 0, 24, 0, 0,
       0, 0, 64, 66, 0, 62, 0, 0, 0, 0,
       0, 18, 0, 6, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 109, 0, 76,
      36, 37, 29, 30, 0, 65, 0, 0, 47, 48,
      26, 0, 78, 79, 9, 0, 131, 132, 0, 0,
       0, 115, 119, 118, 120, 111, 156, 0, 12, 63,
       0, 0, 0, 10, 0, 0, 0, 0, 41, 42,
      20, 113, 117, 116, 155
};
static const yytype_int16 yypgoto[] =
{
    -328, -328, -270, 374, 24, 371, -328, -328, -328, -328,
    -327, -328, 249, 167, -328, -328, -328, 293, 8, -9,
    -328, -328, -97, -323, 9, -147, -43, -164
};
static const yytype_int16 yydefgoto[] =
{
       0, 2, 3, 45, 46, 47, 418, 60, 48, 49,
     394, 330, 170, 134, 135, 331, 403, 107, 108, 171,
     306, 417, 251, 110, 111, 166, 172, 160
};
static const yytype_int16 yytable[] =
{
     109, 266, 355, 356, 446, 281, 282, 392, 115, 50,
      51, 5, 174, 264, 396, 6, 282, 395, 395, 210,
     167, 1, 179, 334, 64, 65, 335, 55, 215, 252,
     270, 165, 271, 140, 141, 228, 229, 230, 231, 232,
     233, 410, 411, 234, 179, 168, 169, 175, 176, 55,
     385, 71, 72, 386, 52, 50, 51, 229, 230, 231,
     232, 233, 50, 51, 234, 56, 211, 216, 217, 218,
     219, 328, 220, 221, 222, 223, 224, 225, 226, 227,
     228, 229, 230, 231, 232, 233, 57, 270, 234, 387,
     205, 206, 207, 208, 209, 59, 212, 272, 214, 450,
     451, 297, 298, 395, 395, 58, 112, 238, 241, 113,
      53, 244, 54, 246, 247, 55, 250, 250, 114, 352,
     116, 117, 257, 118, 119, 304, 305, 261, 120, 133,
     109, 121, 432, 122, 434, 123, 44, 393, 447, 137,
     138, 1, 231, 232, 233, 124, 44, 234, 448, 139,
     125, 126, 177, 127, 128, 265, 129, 130, 268, 131,
     132, 136, 161, 213, 165, 453, 164, 163, 178, 180,
     181, 182, 183, 279, 280, 235, 284, 285, 286, 287,
     288, 184, 290, 291, 292, 293, 294, 295, 296, 250,
     250, 185, 50, 283, 332, 186, 187, 188, 50, 289,
     189, 190, 191, 192, 193, 194, 308, 309, 310, 311,
     312, 313, 314, 315, 316, 317, 318, 319, 320, 321,
     322, 323, 324, 325, 326, 327, 195, 196, 237, 425,
     216, 217, 218, 219, 197, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 198,
     199, 234, 200, 201, 214, 202, 203, 204, 236, 253,
     449, 354, 216, 217, 218, 219, 242, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 243, 245, 234, 226, 227, 228, 229, 230, 231,
     232, 233, 254, 248, 234, 333, 255, 256, 216, 217,
     218, 219, 258, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 259, 260, 234,
     262, 269, 270, 274, 388, 275, 389, 277, 278, 390,
     391, 338, 299, 397, 398, 300, 301, 302, 303, 329,
     340, 341, 400, 342, 343, 344, 345, 347, 348, 353,
     357, 358, 406, 359, 360, 361, 407, 408, 409, 364,
      55, 365, 371, 379, 412, 216, 217, 218, 219, 415,
     220, 221, 222, 223, 224, 225, 226, 227, 228, 229,
     230, 231, 232, 233, 380, 381, 234, 382, 61, 62,
     239, 383, 384, 234, 399, 402, 401, 404, 339, 405,
     413, 414, 416, 419, 424, 430, 426, 64, 65, 66,
      67, 435, 427, 440, 441, 443, 444, 456, 458, 459,
     463, 162, 452, 68, 69, 173, 433, 349, 276, 454,
     455, 0, 263, 70, 71, 72, 0, 0, 457, 73,
      74, 75, 76, 77, 0, 78, 79, 80, 81, 82,
      83, 84, 0, 0, 0, 0, 85, 86, 87, 88,
       0, 89, 0, 0, 0, 0, 0, 90, 91, 0,
       0, 92, 93, 0, 0, 0, 0, 94, 95, 96,
       0, 0, 97, 0, 0, 98, 0, 99, 142, 143,
     144, 145, 146, 147, 148, 149, 150, 151, 0, 0,
     152, 153, 154, 155, 156, 157, 61, 62, 63, 100,
       0, 158, 159, 101, 102, 103, 0, 104, 0, 0,
      44, 0, 0, 105, 240, 64, 65, 66, 67, 0,
     106, 0, 0, 0, 0, 0, 0, 0, 0, 0,
       0, 68, 69, 0, 0, 0, 0, 0, 0, 0,
       0, 70, 71, 72, 0, 0, 0, 73, 74, 75,
      76, 77, 0, 78, 79, 80, 81, 82, 83, 84,
       0, 0, 0, 0, 85, 86, 87, 88, 0, 89,
       0, 0, 0, 0, 0, 90, 91, 0, 0, 92,
      93, 0, 0, 0, 0, 94, 95, 96, 0, 0,
      97, 0, 0, 98, 0, 99, 220, 221, 222, 223,
     224, 225, 226, 227, 228, 229, 230, 231, 232, 233,
       0, 0, 234, 61, 62, 63, 0, 100, 249, 0,
       0, 101, 102, 103, 0, 104, 0, 0, 44, 0,
       0, 105, 64, 65, 66, 67, 0, 0, 106, 0,
       0, 0, 0, 0, 0, 0, 0, 0, 68, 69,
       0, 0, 0, 0, 0, 0, 0, 0, 70, 71,
      72, 0, 0, 267, 73, 74, 75, 76, 77, 0,
      78, 79, 80, 81, 82, 83, 84, 0, 0, 0,
       0, 85, 86, 87, 88, 0, 89, 0, 0, 0,
       0, 0, 90, 91, 0, 0, 92, 93, 0, 0,
       0, 0, 94, 95, 96, 0, 0, 97, 0, 0,
      98, 0, 99, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
      61, 62, 63, 0, 100, 0, 0, 0, 101, 102,
     103, 0, 104, 0, 0, 44, 0, 0, 105, 64,
      65, 66, 67, 0, 0, 106, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 68, 69, 0, 0, 0,
       0, 0, 0, 0, 0, 70, 71, 72, 0, 0,
       0, 73, 74, 75, 76, 77, 0, 78, 79, 80,
      81, 82, 83, 84, 0, 0, 0, 0, 85, 86,
      87, 88, 0, 89, 0, 0, 0, 0, 0, 90,
      91, 0, 0, 92, 93, 0, 0, 0, 0, 94,
      95, 96, 0, 0, 97, 4, 5, 98, 0, 99,
       6, 7, 8, 0, 9, 0, 0, 10, 11, 12,
      13, 14, 0, 0, 0, 0, 15, 0, 0, 0,
       0, 100, 0, 0, 0, 101, 102, 103, 0, 104,
       0, 0, 44, 0, 0, 105, 16, 17, 0, 0,
       0, 0, 106, 0, 0, 0, 0, 0, 0, 18,
       0, 0, 0, 0, 0, 0, 0, 19, 20, 21,
      22, 0, 0, 0, 0, 23, 0, 24, 25, 26,
      27, 28, 0, 0, 29, 30, 0, 0, 31, 32,
      33, 34, 0, 0, 0, 35, 36, 0, 37, 38,
       0, 0, 0, 39, 40, 41, 42, 43, 216, 217,
     218, 219, 0, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 0, 0, 234,
       0, 0, 0, 0, 0, 44, 0, 216, 217, 218,
     219, 350, 220, 221, 222, 223, 224, 225, 226, 227,
     228, 229, 230, 231, 232, 233, 0, 0, 234, 0,
       0, 0, 0, 0, 0, 0, 216, 217, 218, 219,
     351, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
       0, 0, 0, 0, 0, 216, 217, 218, 219, 366,
     220, 221, 222, 223, 224, 225, 226, 227, 228, 229,
     230, 231, 232, 233, 0, 0, 234, 0, 0, 0,
       0, 0, 0, 0, 216, 217, 218, 219, 367, 220,
     221, 222, 223, 224, 225, 226, 227, 228, 229, 230,
     231, 232, 233, 0, 0, 234, 0, 0, 0, 0,
       0, 0, 0, 216, 217, 218, 219, 370, 220, 221,
     222, 223, 224, 225, 226, 227, 228, 229, 230, 231,
     232, 233, 0, 0, 234, 0, 0, 0, 0, 0,
       0, 0, 216, 217, 218, 219, 373, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 0, 0, 234, 0, 0, 0, 0, 0, 0,
       0, 216, 217, 218, 219, 374, 220, 221, 222, 223,
     224, 225, 226, 227, 228, 229, 230, 231, 232, 233,
       0, 0, 234, 0, 0, 0, 0, 0, 0, 0,
     216, 217, 218, 219, 375, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 0,
       0, 234, 0, 0, 0, 0, 0, 0, 0, 216,
     217, 218, 219, 378, 220, 221, 222, 223, 224, 225,
     226, 227, 228, 229, 230, 231, 232, 233, 0, 0,
     234, 0, 0, 0, 0, 0, 0, 0, 216, 217,
     218, 219, 431, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 0, 0, 234,
       0, 0, 0, 0, 0, 0, 0, 216, 217, 218,
     219, 438, 220, 221, 222, 223, 224, 225, 226, 227,
     228, 229, 230, 231, 232, 233, 0, 0, 234, 0,
       0, 0, 0, 0, 0, 0, 216, 217, 218, 219,
     439, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
       0, 0, 216, 217, 218, 219, 273, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 0, 0, 234, 0, 0, 0, 0, 216, 217,
     218, 219, 307, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 0, 0, 234,
       0, 0, 0, 0, 216, 217, 218, 219, 336, 220,
     221, 222, 223, 224, 225, 226, 227, 228, 229, 230,
     231, 232, 233, 0, 0, 234, 0, 0, 0, 0,
     216, 217, 218, 219, 337, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 0,
       0, 234, 0, 0, 0, 0, 216, 217, 218, 219,
     346, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
       0, 0, 216, 217, 218, 219, 362, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 0, 0, 234, 0, 0, 0, 0, 216, 217,
     218, 219, 363, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 0, 0, 234,
       0, 0, 0, 0, 216, 217, 218, 219, 368, 220,
     221, 222, 223, 224, 225, 226, 227, 228, 229, 230,
     231, 232, 233, 0, 0, 234, 0, 0, 0, 0,
     216, 217, 218, 219, 369, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 0,
       0, 234, 0, 0, 0, 0, 216, 217, 218, 219,
     372, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
       0, 0, 216, 217, 218, 219, 376, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 0, 0, 234, 0, 0, 0, 0, 216, 217,
     218, 219, 377, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 0, 0, 234,
       0, 0, 0, 0, 216, 217, 218, 219, 420, 220,
     221, 222, 223, 224, 225, 226, 227, 228, 229, 230,
     231, 232, 233, 0, 0, 234, 0, 0, 0, 0,
     216, 217, 218, 219, 421, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 0,
       0, 234, 0, 0, 0, 0, 216, 217, 218, 219,
     422, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
       0, 0, 216, 217, 218, 219, 423, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 0, 0, 234, 0, 0, 0, 0, 216, 217,
     218, 219, 428, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 0, 0, 234,
       0, 0, 0, 0, 216, 217, 218, 219, 429, 220,
     221, 222, 223, 224, 225, 226, 227, 228, 229, 230,
     231, 232, 233, 0, 0, 234, 0, 0, 0, 0,
     216, 217, 218, 219, 436, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 0,
       0, 234, 0, 0, 0, 0, 216, 217, 218, 219,
     437, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
       0, 0, 216, 217, 218, 219, 442, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 0, 0, 234, 0, 0, 0, 0, 216, 217,
     218, 219, 445, 220, 221, 222, 223, 224, 225, 226,
     227, 228, 229, 230, 231, 232, 233, 0, 0, 234,
       0, 0, 0, 0, 216, 217, 218, 219, 460, 220,
     221, 222, 223, 224, 225, 226, 227, 228, 229, 230,
     231, 232, 233, 0, 0, 234, 0, 0, 0, 0,
     216, 217, 218, 219, 461, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 0,
       0, 234, 0, 0, 0, 0, 216, 217, 218, 219,
     462, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 0, 0, 234, 0, 0,
       0, 0, 216, 217, 218, 219, 464, 220, 221, 222,
     223, 224, 225, 226, 227, 228, 229, 230, 231, 232,
     233, 0, 0, 234, 217, 218, 219, 0, 220, 221,
     222, 223, 224, 225, 226, 227, 228, 229, 230, 231,
     232, 233, 218, 219, 234, 220, 221, 222, 223, 224,
     225, 226, 227, 228, 229, 230, 231, 232, 233, 0,
       0, 234
};
static const yytype_int16 yycheck[] =
{
       9, 165, 272, 273, 4, 4, 5, 5, 17, 1,
       1, 6, 55, 160, 341, 10, 5, 340, 341, 5,
     108, 136, 138, 139, 22, 23, 142, 143, 132, 126,
     142, 135, 144, 42, 43, 122, 123, 124, 125, 126,
     127, 4, 5, 130, 138, 133, 134, 56, 57, 143,
     139, 49, 50, 142, 0, 47, 47, 123, 124, 125,
     126, 127, 54, 54, 130, 138, 52, 109, 110, 111,
     112, 235, 114, 115, 116, 117, 118, 119, 120, 121,
     122, 123, 124, 125, 126, 127, 138, 142, 130, 144,
      99, 100, 101, 102, 103, 5, 105, 139, 107, 426,
     427, 198, 199, 426, 427, 138, 5, 116, 117, 5,
     138, 120, 140, 122, 123, 143, 125, 126, 5, 266,
     138, 138, 131, 138, 138, 4, 5, 136, 138, 5,
     139, 138, 402, 138, 404, 138, 135, 135, 138, 5,
       5, 136, 125, 126, 127, 138, 135, 130, 418, 5,
     138, 138, 5, 138, 138, 164, 138, 138, 167, 138,
     138, 138, 137, 5, 135, 435, 138, 141, 138, 138,
     138, 138, 138, 182, 183, 135, 185, 186, 187, 188,
     189, 138, 191, 192, 193, 194, 195, 196, 197, 198,
     199, 138, 184, 184, 237, 138, 138, 138, 190, 190,
     138, 138, 138, 138, 138, 138, 215, 216, 217, 218,
     219, 220, 221, 222, 223, 224, 225, 226, 227, 228,
     229, 230, 231, 232, 233, 234, 138, 138, 143, 393,
     109, 110, 111, 112, 138, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, 138,
     138, 130, 138, 138, 263, 138, 138, 138, 138, 5,
     424, 270, 109, 110, 111, 112, 139, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, 139, 139, 130, 120, 121, 122, 123, 124, 125,
     126, 127, 5, 139, 130, 142, 5, 5, 109, 110,
     111, 112, 5, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, 143, 142, 130,
       5, 139, 142, 13, 333, 5, 335, 5, 5, 338,
     339, 142, 5, 342, 343, 5, 139, 5, 5, 5,
     142, 142, 351, 142, 142, 139, 139, 139, 144, 138,
       5, 13, 361, 139, 139, 142, 365, 366, 367, 139,
     143, 142, 139, 139, 373, 109, 110, 111, 112, 378,
     114, 115, 116, 117, 118, 119, 120, 121, 122, 123,
     124, 125, 126, 127, 139, 139, 130, 139, 3, 4,
       5, 139, 139, 130, 4, 8, 139, 139, 142, 5,
       4, 4, 101, 5, 135, 139, 142, 22, 23, 24,
      25, 139, 142, 142, 139, 139, 139, 5, 139, 139,
     139, 47, 431, 38, 39, 54, 402, 260, 179, 438,
     439, -1, 139, 48, 49, 50, -1, -1, 447, 54,
      55, 56, 57, 58, -1, 60, 61, 62, 63, 64,
      65, 66, -1, -1, -1, -1, 71, 72, 73, 74,
      -1, 76, -1, -1, -1, -1, -1, 82, 83, -1,
      -1, 86, 87, -1, -1, -1, -1, 92, 93, 94,
      -1, -1, 97, -1, -1, 100, -1, 102, 28, 29,
      30, 31, 32, 33, 34, 35, 36, 37, -1, -1,
      40, 41, 42, 43, 44, 45, 3, 4, 5, 124,
      -1, 51, 52, 128, 129, 130, -1, 132, -1, -1,
     135, -1, -1, 138, 139, 22, 23, 24, 25, -1,
     145, -1, -1, -1, -1, -1, -1, -1, -1, -1,
      -1, 38, 39, -1, -1, -1, -1, -1, -1, -1,
      -1, 48, 49, 50, -1, -1, -1, 54, 55, 56,
      57, 58, -1, 60, 61, 62, 63, 64, 65, 66,
      -1, -1, -1, -1, 71, 72, 73, 74, -1, 76,
      -1, -1, -1, -1, -1, 82, 83, -1, -1, 86,
      87, -1, -1, -1, -1, 92, 93, 94, -1, -1,
      97, -1, -1, 100, -1, 102, 114, 115, 116, 117,
     118, 119, 120, 121, 122, 123, 124, 125, 126, 127,
      -1, -1, 130, 3, 4, 5, -1, 124, 125, -1,
      -1, 128, 129, 130, -1, 132, -1, -1, 135, -1,
      -1, 138, 22, 23, 24, 25, -1, -1, 145, -1,
      -1, -1, -1, -1, -1, -1, -1, -1, 38, 39,
      -1, -1, -1, -1, -1, -1, -1, -1, 48, 49,
      50, -1, -1, 53, 54, 55, 56, 57, 58, -1,
      60, 61, 62, 63, 64, 65, 66, -1, -1, -1,
      -1, 71, 72, 73, 74, -1, 76, -1, -1, -1,
      -1, -1, 82, 83, -1, -1, 86, 87, -1, -1,
      -1, -1, 92, 93, 94, -1, -1, 97, -1, -1,
     100, -1, 102, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
       3, 4, 5, -1, 124, -1, -1, -1, 128, 129,
     130, -1, 132, -1, -1, 135, -1, -1, 138, 22,
      23, 24, 25, -1, -1, 145, -1, -1, -1, -1,
      -1, -1, -1, -1, -1, 38, 39, -1, -1, -1,
      -1, -1, -1, -1, -1, 48, 49, 50, -1, -1,
      -1, 54, 55, 56, 57, 58, -1, 60, 61, 62,
      63, 64, 65, 66, -1, -1, -1, -1, 71, 72,
      73, 74, -1, 76, -1, -1, -1, -1, -1, 82,
      83, -1, -1, 86, 87, -1, -1, -1, -1, 92,
      93, 94, -1, -1, 97, 5, 6, 100, -1, 102,
      10, 11, 12, -1, 14, -1, -1, 17, 18, 19,
      20, 21, -1, -1, -1, -1, 26, -1, -1, -1,
      -1, 124, -1, -1, -1, 128, 129, 130, -1, 132,
      -1, -1, 135, -1, -1, 138, 46, 47, -1, -1,
      -1, -1, 145, -1, -1, -1, -1, -1, -1, 59,
      -1, -1, -1, -1, -1, -1, -1, 67, 68, 69,
      70, -1, -1, -1, -1, 75, -1, 77, 78, 79,
      80, 81, -1, -1, 84, 85, -1, -1, 88, 89,
      90, 91, -1, -1, -1, 95, 96, -1, 98, 99,
      -1, -1, -1, 103, 104, 105, 106, 107, 109, 110,
     111, 112, -1, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, -1, -1, 130,
      -1, -1, -1, -1, -1, 135, -1, 109, 110, 111,
     112, 142, 114, 115, 116, 117, 118, 119, 120, 121,
     122, 123, 124, 125, 126, 127, -1, -1, 130, -1,
      -1, -1, -1, -1, -1, -1, 109, 110, 111, 112,
     142, 114, 115, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
      -1, -1, -1, -1, -1, 109, 110, 111, 112, 142,
     114, 115, 116, 117, 118, 119, 120, 121, 122, 123,
     124, 125, 126, 127, -1, -1, 130, -1, -1, -1,
      -1, -1, -1, -1, 109, 110, 111, 112, 142, 114,
     115, 116, 117, 118, 119, 120, 121, 122, 123, 124,
     125, 126, 127, -1, -1, 130, -1, -1, -1, -1,
      -1, -1, -1, 109, 110, 111, 112, 142, 114, 115,
     116, 117, 118, 119, 120, 121, 122, 123, 124, 125,
     126, 127, -1, -1, 130, -1, -1, -1, -1, -1,
      -1, -1, 109, 110, 111, 112, 142, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, -1, -1, 130, -1, -1, -1, -1, -1, -1,
      -1, 109, 110, 111, 112, 142, 114, 115, 116, 117,
     118, 119, 120, 121, 122, 123, 124, 125, 126, 127,
      -1, -1, 130, -1, -1, -1, -1, -1, -1, -1,
     109, 110, 111, 112, 142, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, -1,
      -1, 130, -1, -1, -1, -1, -1, -1, -1, 109,
     110, 111, 112, 142, 114, 115, 116, 117, 118, 119,
     120, 121, 122, 123, 124, 125, 126, 127, -1, -1,
     130, -1, -1, -1, -1, -1, -1, -1, 109, 110,
     111, 112, 142, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, -1, -1, 130,
      -1, -1, -1, -1, -1, -1, -1, 109, 110, 111,
     112, 142, 114, 115, 116, 117, 118, 119, 120, 121,
     122, 123, 124, 125, 126, 127, -1, -1, 130, -1,
      -1, -1, -1, -1, -1, -1, 109, 110, 111, 112,
     142, 114, 115, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
      -1, -1, 109, 110, 111, 112, 139, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, -1, -1, 130, -1, -1, -1, -1, 109, 110,
     111, 112, 139, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, -1, -1, 130,
      -1, -1, -1, -1, 109, 110, 111, 112, 139, 114,
     115, 116, 117, 118, 119, 120, 121, 122, 123, 124,
     125, 126, 127, -1, -1, 130, -1, -1, -1, -1,
     109, 110, 111, 112, 139, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, -1,
      -1, 130, -1, -1, -1, -1, 109, 110, 111, 112,
     139, 114, 115, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
      -1, -1, 109, 110, 111, 112, 139, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, -1, -1, 130, -1, -1, -1, -1, 109, 110,
     111, 112, 139, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, -1, -1, 130,
      -1, -1, -1, -1, 109, 110, 111, 112, 139, 114,
     115, 116, 117, 118, 119, 120, 121, 122, 123, 124,
     125, 126, 127, -1, -1, 130, -1, -1, -1, -1,
     109, 110, 111, 112, 139, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, -1,
      -1, 130, -1, -1, -1, -1, 109, 110, 111, 112,
     139, 114, 115, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
      -1, -1, 109, 110, 111, 112, 139, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, -1, -1, 130, -1, -1, -1, -1, 109, 110,
     111, 112, 139, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, -1, -1, 130,
      -1, -1, -1, -1, 109, 110, 111, 112, 139, 114,
     115, 116, 117, 118, 119, 120, 121, 122, 123, 124,
     125, 126, 127, -1, -1, 130, -1, -1, -1, -1,
     109, 110, 111, 112, 139, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, -1,
      -1, 130, -1, -1, -1, -1, 109, 110, 111, 112,
     139, 114, 115, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
      -1, -1, 109, 110, 111, 112, 139, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, -1, -1, 130, -1, -1, -1, -1, 109, 110,
     111, 112, 139, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, -1, -1, 130,
      -1, -1, -1, -1, 109, 110, 111, 112, 139, 114,
     115, 116, 117, 118, 119, 120, 121, 122, 123, 124,
     125, 126, 127, -1, -1, 130, -1, -1, -1, -1,
     109, 110, 111, 112, 139, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, -1,
      -1, 130, -1, -1, -1, -1, 109, 110, 111, 112,
     139, 114, 115, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
      -1, -1, 109, 110, 111, 112, 139, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, -1, -1, 130, -1, -1, -1, -1, 109, 110,
     111, 112, 139, 114, 115, 116, 117, 118, 119, 120,
     121, 122, 123, 124, 125, 126, 127, -1, -1, 130,
      -1, -1, -1, -1, 109, 110, 111, 112, 139, 114,
     115, 116, 117, 118, 119, 120, 121, 122, 123, 124,
     125, 126, 127, -1, -1, 130, -1, -1, -1, -1,
     109, 110, 111, 112, 139, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, -1,
      -1, 130, -1, -1, -1, -1, 109, 110, 111, 112,
     139, 114, 115, 116, 117, 118, 119, 120, 121, 122,
     123, 124, 125, 126, 127, -1, -1, 130, -1, -1,
      -1, -1, 109, 110, 111, 112, 139, 114, 115, 116,
     117, 118, 119, 120, 121, 122, 123, 124, 125, 126,
     127, -1, -1, 130, 110, 111, 112, -1, 114, 115,
     116, 117, 118, 119, 120, 121, 122, 123, 124, 125,
     126, 127, 111, 112, 130, 114, 115, 116, 117, 118,
     119, 120, 121, 122, 123, 124, 125, 126, 127, -1,
      -1, 130
};
static const yytype_uint8 yystos[] =
{
       0, 136, 147, 148, 5, 6, 10, 11, 12, 14,
      17, 18, 19, 20, 21, 26, 46, 47, 59, 67,
      68, 69, 70, 75, 77, 78, 79, 80, 81, 84,
      85, 88, 89, 90, 91, 95, 96, 98, 99, 103,
     104, 105, 106, 107, 135, 149, 150, 151, 154, 155,
     164, 170, 0, 138, 140, 143, 138, 138, 138, 5,
     153, 3, 4, 5, 22, 23, 24, 25, 38, 39,
      48, 49, 50, 54, 55, 56, 57, 58, 60, 61,
      62, 63, 64, 65, 66, 71, 72, 73, 74, 76,
      82, 83, 86, 87, 92, 93, 94, 97, 100, 102,
     124, 128, 129, 130, 132, 138, 145, 163, 164, 165,
     169, 170, 5, 5, 5, 165, 138, 138, 138, 138,
     138, 138, 138, 138, 138, 138, 138, 138, 138, 138,
     138, 138, 138, 5, 159, 160, 138, 5, 5, 5,
     165, 165, 28, 29, 30, 31, 32, 33, 34, 35,
      36, 37, 40, 41, 42, 43, 44, 45, 51, 52,
     173, 137, 149, 141, 138, 135, 171, 108, 133, 134,
     158, 165, 172, 151, 172, 165, 165, 5, 138, 138,
     138, 138, 138, 138, 138, 138, 138, 138, 138, 138,
     138, 138, 138, 138, 138, 138, 138, 138, 138, 138,
     138, 138, 138, 138, 138, 165, 165, 165, 165, 165,
       5, 52, 165, 5, 165, 132, 109, 110, 111, 112,
     114, 115, 116, 117, 118, 119, 120, 121, 122, 123,
     124, 125, 126, 127, 130, 135, 138, 143, 165, 5,
     139, 165, 139, 139, 165, 139, 165, 165, 139, 125,
     165, 168, 168, 5, 5, 5, 5, 165, 5, 143,
     142, 165, 5, 163, 171, 165, 173, 53, 165, 139,
     142, 144, 139, 139, 13, 5, 158, 5, 5, 165,
     165, 4, 5, 170, 165, 165, 165, 165, 165, 170,
     165, 165, 165, 165, 165, 165, 165, 168, 168, 5,
       5, 139, 5, 5, 4, 5, 166, 139, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 173, 5,
     157, 161, 172, 142, 139, 142, 139, 139, 142, 142,
     142, 142, 142, 142, 139, 139, 139, 139, 144, 159,
     142, 142, 171, 138, 165, 148, 148, 5, 13, 139,
     139, 142, 139, 139, 139, 142, 142, 142, 139, 139,
     142, 139, 139, 142, 142, 142, 139, 139, 142, 139,
     139, 139, 139, 139, 139, 139, 142, 144, 165, 165,
     165, 165, 5, 135, 156, 169, 156, 165, 165, 4,
     165, 139, 8, 162, 139, 5, 165, 165, 165, 165,
       4, 5, 165, 4, 4, 165, 101, 167, 152, 5,
     139, 139, 139, 139, 135, 173, 142, 142, 139, 139,
     139, 142, 148, 150, 148, 139, 139, 139, 142, 142,
     142, 139, 139, 139, 139, 139, 4, 138, 148, 173,
     156, 156, 165, 148, 165, 165, 5, 165, 139, 139,
     139, 139, 139, 139, 139
};
static const yytype_uint8 yyr1[] =
{
       0, 146, 147, 148, 149, 149, 150, 150, 151, 151,
     151, 152, 151, 151, 151, 153, 153, 154, 154, 154,
     154, 154, 154, 154, 154, 154, 154, 154, 154, 154,
     154, 154, 154, 154, 154, 154, 154, 154, 154, 154,
     154, 154, 154, 154, 154, 154, 154, 154, 154, 154,
     154, 154, 154, 154, 154, 154, 154, 154, 154, 154,
     155, 155, 156, 156, 156, 156, 156, 157, 157, 158,
     158, 159, 159, 160, 160, 161, 161, 162, 162, 162,
     163, 163, 164, 164, 165, 165, 165, 165, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 165, 165,
     165, 165, 165, 165, 165, 165, 165, 165, 165, 165,
     165, 165, 166, 166, 167, 167, 167, 168, 168, 169,
     169, 169, 169, 170, 170, 170, 171, 171, 172, 172,
     173, 173, 173, 173, 173, 173, 173, 173, 173, 173,
     173, 173, 173, 173, 173, 173, 173, 173
};
static const yytype_int8 yyr2[] =
{
       0, 2, 1, 3, 1, 2, 6, 5, 1, 7,
       8, 0, 7, 3, 2, 0, 1, 3, 5, 4,
       8, 2, 2, 2, 5, 2, 6, 3, 3, 6,
       6, 3, 3, 4, 2, 2, 6, 6, 4, 4,
       3, 8, 8, 4, 4, 4, 4, 6, 6, 3,
       3, 2, 2, 2, 2, 1, 1, 1, 1, 1,
       1, 1, 1, 3, 1, 2, 1, 0, 1, 0,
       1, 1, 3, 1, 3, 1, 3, 0, 2, 2,
       1, 2, 1, 4, 3, 3, 3, 3, 3, 3,
       3, 3, 3, 3, 3, 3, 3, 3, 3, 3,
       3, 3, 3, 3, 2, 2, 2, 2, 1, 5,
       4, 6, 4, 8, 3, 6, 8, 8, 6, 6,
       6, 4, 4, 4, 4, 4, 3, 4, 4, 4,
       4, 6, 6, 4, 4, 4, 4, 4, 2, 2,
       2, 3, 3, 1, 1, 1, 1, 1, 1, 1,
       1, 1, 1, 1, 0, 4, 2, 1, 1, 1,
       1, 1, 1, 2, 1, 3, 0, 3, 1, 3,
       1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
       1, 1, 1, 1, 1, 1, 1, 1
};
enum { YYENOMEM = -2 };
static void
yy_symbol_value_print (FILE *yyo,
                       yysymbol_kind_t yykind, Lexptr const * const yyvaluep)
{
  FILE *yyoutput = yyo;
  ((void) (yyoutput));
  if (!yyvaluep)
    return;
  ((void) (yykind));
}
static void
yy_symbol_print (FILE *yyo,
                 yysymbol_kind_t yykind, Lexptr const * const yyvaluep)
{
  fprintf (yyo, "%s %s (",
             yykind < 146 ? "token" : "nterm", yysymbol_name (yykind));
  yy_symbol_value_print (yyo, yykind, yyvaluep);
  fprintf (yyo, ")");
}
static void
yy_stack_print (yy_state_t *yybottom, yy_state_t *yytop)
{
  fprintf ((__acrt_iob_func(2)), "Stack now");
  for (; yybottom <= yytop; yybottom++)
    {
      int yybot = *yybottom;
      fprintf ((__acrt_iob_func(2)), " %d", yybot);
    }
  fprintf ((__acrt_iob_func(2)), "\n");
}
static void
yy_reduce_print (yy_state_t *yyssp, Lexptr *yyvsp,
                 int yyrule)
{
  int yylno = yyrline[yyrule];
  int yynrhs = yyr2[yyrule];
  int yyi;
  fprintf ((__acrt_iob_func(2)), "Reducing stack by rule %d (line %d):\n",
             yyrule - 1, yylno);
  for (yyi = 0; yyi < yynrhs; yyi++)
    {
      fprintf ((__acrt_iob_func(2)), "   $%d = ", yyi + 1);
      yy_symbol_print ((__acrt_iob_func(2)),
                       ((yysymbol_kind_t) (yystos[+yyssp[yyi + 1 - yynrhs]])),
                       &yyvsp[(yyi + 1) - (yynrhs)]);
      fprintf ((__acrt_iob_func(2)), "\n");
    }
}
int xxdebug;
static void
yydestruct (const char *yymsg,
            yysymbol_kind_t yykind, Lexptr *yyvaluep)
{
  ((void) (yyvaluep));
  if (!yymsg)
    yymsg = "Deleting";
  do { if (xxdebug) { fprintf ((__acrt_iob_func(2)), "%s ", yymsg); yy_symbol_print ((__acrt_iob_func(2)), yykind, yyvaluep); fprintf ((__acrt_iob_func(2)), "\n"); } } while (0);
  ((void) (yykind));
}
int xxchar;
Lexptr xxlval;
int xxnerrs;
int
xxparse (void)
{
    yy_state_fast_t yystate = 0;
    int yyerrstatus = 0;
    long long int yystacksize = 200;
    yy_state_t yyssa[200];
    yy_state_t *yyss = yyssa;
    yy_state_t *yyssp = yyss;
    Lexptr yyvsa[200];
    Lexptr *yyvs = yyvsa;
    Lexptr *yyvsp = yyvs;
  int yyn;
  int yyresult;
  yysymbol_kind_t yytoken = YYSYMBOL_YYEMPTY;
  Lexptr yyval;
  int yylen = 0;
  do { if (xxdebug) fprintf ((__acrt_iob_func(2)), "Starting parse\n"); } while (0);
  xxchar = -2;
  __zibra_goto("yysetstate");
__zibra_label("yynewstate");
  yyssp++;
__zibra_label("yysetstate");
  do { if (xxdebug) fprintf ((__acrt_iob_func(2)), "Entering state %d\n", yystate); } while (0);
  ((void) (0 && (0 <= yystate && yystate < 465)));
  *yyssp = ((yy_state_t) (yystate));
  do { if (xxdebug) yy_stack_print ((yyss), (yyssp)); } while (0);
  if (yyss + yystacksize - 1 <= yyssp)
    {
      long long int yysize = yyssp - yyss + 1;
      if (32000 <= yystacksize)
        __zibra_goto("yyexhaustedlab");
      yystacksize *= 2;
      if (32000 < yystacksize)
        yystacksize = 32000;
      {
        yy_state_t *yyss1 = yyss;
        union yyalloc *yyptr =
          ((union yyalloc *) (malloc (((long long unsigned int) (((yystacksize) * (((long long int) (sizeof (yy_state_t))) + ((long long int) (sizeof (Lexptr)))) + (((long long int) (sizeof (union yyalloc))) - 1)))))));
        if (! yyptr)
          __zibra_goto("yyexhaustedlab");
        do { long long int yynewbytes; __builtin_memcpy (&yyptr->yyss_alloc, yyss, ((long long unsigned int) ((yysize))) * sizeof (*(yyss))); yyss = &yyptr->yyss_alloc; yynewbytes = yystacksize * ((long long int) (sizeof (*yyss))) + (((long long int) (sizeof (union yyalloc))) - 1); yyptr += yynewbytes / ((long long int) (sizeof (*yyptr))); } while (0);
        do { long long int yynewbytes; __builtin_memcpy (&yyptr->yyvs_alloc, yyvs, ((long long unsigned int) ((yysize))) * sizeof (*(yyvs))); yyvs = &yyptr->yyvs_alloc; yynewbytes = yystacksize * ((long long int) (sizeof (*yyvs))) + (((long long int) (sizeof (union yyalloc))) - 1); yyptr += yynewbytes / ((long long int) (sizeof (*yyptr))); } while (0);
        if (yyss1 != yyssa)
          efree (yyss1);
      }
      yyssp = yyss + yysize - 1;
      yyvsp = yyvs + yysize - 1;
      do { if (xxdebug) fprintf ((__acrt_iob_func(2)), "Stack size increased to %ld\n", ((long) (yystacksize))); } while (0);
      if (yyss + yystacksize - 1 <= yyssp)
        __zibra_goto("yyabortlab");
    }
  if (yystate == 52)
    __zibra_goto("yyacceptlab");
  __zibra_goto("yybackup");
__zibra_label("yybackup");
  yyn = yypact[yystate];
  if (((yyn) == (-328)))
    __zibra_goto("yydefault");
  if (xxchar == -2)
    {
      do { if (xxdebug) fprintf ((__acrt_iob_func(2)), "Reading a token\n"); } while (0);
      xxchar = xxlex ();
    }
  if (xxchar <= 0)
    {
      xxchar = 0;
      yytoken = YYSYMBOL_YYEOF;
      do { if (xxdebug) fprintf ((__acrt_iob_func(2)), "Now at end of input.\n"); } while (0);
    }
  else if (xxchar == 256)
    {
      xxchar = 257;
      yytoken = YYSYMBOL_YYerror;
      __zibra_goto("yyerrlab1");
    }
  else
    {
      yytoken = (0 <= (xxchar) && (xxchar) <= 379 ? ((yysymbol_kind_t) (yytranslate[xxchar])) : YYSYMBOL_YYUNDEF);
      do { if (xxdebug) { fprintf ((__acrt_iob_func(2)), "%s ", "Next token is"); yy_symbol_print ((__acrt_iob_func(2)), yytoken, &xxlval); fprintf ((__acrt_iob_func(2)), "\n"); } } while (0);
    }
  yyn += yytoken;
  if (yyn < 0 || 2021 < yyn || yycheck[yyn] != yytoken)
    __zibra_goto("yydefault");
  yyn = yytable[yyn];
  if (yyn <= 0)
    {
      if (0)
        __zibra_goto("yyerrlab");
      yyn = -yyn;
      __zibra_goto("yyreduce");
    }
  if (yyerrstatus)
    yyerrstatus--;
  do { if (xxdebug) { fprintf ((__acrt_iob_func(2)), "%s ", "Shifting"); yy_symbol_print ((__acrt_iob_func(2)), yytoken, &xxlval); fprintf ((__acrt_iob_func(2)), "\n"); } } while (0);
  yystate = yyn;
  *++yyvsp = xxlval;
  xxchar = -2;
  __zibra_goto("yynewstate");
__zibra_label("yydefault");
  yyn = yydefact[yystate];
  if (yyn == 0)
    __zibra_goto("yyerrlab");
  __zibra_goto("yyreduce");
__zibra_label("yyreduce");
  yylen = yyr2[yyn];
  yyval = yyvsp[1-yylen];
  do { if (xxdebug) yy_reduce_print (yyssp, yyvsp, yyn); } while (0);
  switch (yyn)
    {
  case 2:
 { p_tree = yyvsp[0]; return 1; }
 break;
  case 3:
 { yyval = yyvsp[-1]; }
 break;
  case 4:
 { yyval = yyvsp[0]; }
 break;
  case 5:
 { yyval = new_lex(';', yyvsp[-1], yyvsp[0]);
      n_blocks++;
      if (yyvsp[-1]->typ == 282
      || yyvsp[-1]->typ == 281)
      { yyvsp[-1]->c = yyvsp[0];
      }
    }
 break;
  case 6:
 {
      yyvsp[-5]->lft = yyvsp[-3];
      yyvsp[-5]->rgt = new_lex(0, yyvsp[-1], yyvsp[0]);
      yyvsp[-5]->lnr = p_lnr;
      yyval = yyvsp[-5]; }
 break;
  case 7:
 {
      yyvsp[-4]->lft = yyvsp[-2];
      yyvsp[-4]->rgt = yyvsp[0];
      n_blocks++;
      yyval = yyvsp[-4]; }
 break;
  case 8:
 { yyval = yyvsp[0]; }
 break;
  case 9:
 {
      n_blocks++; v_cnt++; a_cnt++;
      set_break();
      yyval = new_lex(';', mk_for(yyvsp[-4], yyvsp[-2], yyvsp[0], break_nm), break_out); }
 break;
  case 10:
 {
       n_blocks++; v_cnt++;
       set_break();
       yyval = new_lex(';', mk_foreach(yyvsp[-6], yyvsp[-4], yyvsp[-2], yyvsp[0], break_nm), break_out); }
 break;
  case 11:
 { check_global(yyvsp[-3]); }
 break;
  case 12:
 {
      in_fct_def = (Lextok *) 0;
      yyvsp[-6]->lft = new_lex(0, yyvsp[-5], yyvsp[-3]);
      if ((!yyvsp[0]->rgt || !yyvsp[0]->rgt->typ)
      && yyvsp[0]->typ != 302)
      { yyvsp[-6]->rgt = new_lex(';', yyvsp[0], new_lex(302, 0, 0));
      } else
      { if (yyvsp[0]->typ != 265)
    { yyvsp[-6]->rgt = add_return(yyvsp[0]);
    } else
    { yyvsp[-6]->rgt = yyvsp[0];
      } }
      add_fct(yyvsp[-6]);
      n_blocks++;
      yyval = yyvsp[-6];
   }
 break;
  case 13:
 { v_cnt++; mk_lab(yyvsp[-2], yyvsp[0]); yyval = yyvsp[0]; }
 break;
  case 15:
 { yyval = 0; }
 break;
  case 16:
 { yyval = yyvsp[0]; }
 break;
  case 17:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 18:
 { yyvsp[-3]->lft = yyvsp[-4]; yyvsp[-3]->rgt = yyvsp[-2]; yyval = yyvsp[-3]; }
 break;
  case 19:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 20:
 {
    yyvsp[-7]->lft = new_lex(0, yyvsp[-5], yyvsp[-3]);
    yyvsp[-7]->rgt = yyvsp[-1];
    yyval = yyvsp[-7];
   }
 break;
  case 21:
 { yyval = yyvsp[-1]; handle_global(yyvsp[0]); }
 break;
  case 22:
 { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 23:
 { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 24:
 {
      yyvsp[-4]->lft = yyvsp[-3];
      yyvsp[-4]->rgt = yyvsp[-1];
      yyval = yyvsp[-4];
   }
 break;
  case 25:
 { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 26:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 27:
 { yyval = yyvsp[-2]; }
 break;
  case 28:
 { yyval = yyvsp[-2]; }
 break;
  case 29:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 30:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 31:
 { yyval = yyvsp[-2]; }
 break;
  case 32:
 { yyval = yyvsp[-2]; }
 break;
  case 33:
 { yyval = new_lex(282, yyvsp[-3], yyvsp[-1]); }
 break;
  case 34:
 { yyvsp[0]->lft = yyvsp[-1]; yyval = yyvsp[0]; }
 break;
  case 35:
 { yyvsp[0]->lft = yyvsp[-1]; yyval = yyvsp[0]; }
 break;
  case 36:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 37:
 { yyvsp[-5]->lft = yyvsp[-1]; yyvsp[-5]->rgt = yyvsp[-3]; yyval = yyvsp[-5]; }
 break;
  case 38:
 { yyvsp[-3]->lft = 0; yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 39:
 { yyvsp[-3]->lft = yyvsp[-1]; yyvsp[-3]->rgt = 0; yyval = yyvsp[-3]; }
 break;
  case 40:
 { yyvsp[-2]->lft = 0; yyvsp[-2]->rgt = 0; yyval = yyvsp[-2]; }
 break;
  case 41:
 {
    yyvsp[-7]->lft = yyvsp[-5];
    yyvsp[-7]->rgt = new_lex(0, yyvsp[-3], yyvsp[-1]);
    yyval = yyvsp[-7];
   }
 break;
  case 42:
 {
    yyvsp[-7]->lft = yyvsp[-5];
    yyvsp[-7]->rgt = new_lex(0, yyvsp[-3], yyvsp[-1]);
    yyval = yyvsp[-7];
   }
 break;
  case 43:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
 break;
  case 44:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
 break;
  case 45:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
 break;
  case 46:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
 break;
  case 47:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 48:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 49:
 { yyvsp[-2]->rgt = yyvsp[-1]; yyvsp[-2]->lft = yyvsp[0]; yyval = yyvsp[-2]; }
 break;
  case 50:
 { yyvsp[-2]->rgt = yyvsp[-1]; yyvsp[-2]->lft = yyvsp[0]; yyval = yyvsp[-2]; }
 break;
  case 51:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 52:
 { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 53:
 { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 54:
 { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 63:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 65:
 { yyvsp[-1]->lft = 0; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 67:
 { yyval = 0; }
 break;
  case 69:
 { yyval = 0; }
 break;
  case 72:
 { yyval = yyvsp[-2]; yyval->rgt = yyvsp[-1]; }
 break;
  case 74:
 { yyval = yyvsp[-1]; yyval->lft = yyvsp[-2]; yyval->rgt = yyvsp[0]; }
 break;
  case 76:
 { yyval = yyvsp[-1]; yyval->lft = yyvsp[-2]; yyval->rgt = yyvsp[0]; v_cnt++; }
 break;
  case 77:
 { yyval = 0; }
 break;
  case 78:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 79:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 81:
 { yyval = new_lex(270, yyvsp[-1], yyvsp[0]); }
 break;
  case 82:
 { yyval = yyvsp[0]; v_cnt++; }
 break;
  case 83:
 { yyvsp[-2]->lft = yyvsp[-3]; yyvsp[-2]->rgt = yyvsp[-1]; yyval = yyvsp[-2]; a_cnt++; }
 break;
  case 84:
 { yyval = yyvsp[-1]; }
 break;
  case 85:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 86:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 87:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 88:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 89:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 90:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 91:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 92:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 93:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 94:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 95:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 96:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 97:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 98:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 99:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 100:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 101:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyvsp[-1]->typ = 367; yyval = yyvsp[-1]; }
 break;
  case 102:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 103:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 104:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 105:
 { yyvsp[-1]->typ = 377; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 106:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 107:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 108:
 { fixstr(yyvsp[0]); yyval = yyvsp[0]; }
 break;
  case 109:
 { yyvsp[-4]->lft = yyvsp[-2]; yyvsp[-4]->rgt = yyvsp[0]; yyval = yyvsp[-4]; }
 break;
  case 110:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 111:
 { yyvsp[-5]->lft = yyvsp[-3]; yyval->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 112:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 113:
 {
      yyvsp[-7]->lft = yyvsp[-5];
      yyvsp[-7]->rgt = new_lex(0, yyvsp[-3], yyvsp[-1]);
      yyval = yyvsp[-7];
    }
 break;
  case 114:
 { yyvsp[-2]->rgt = yyvsp[-1]; yyvsp[-2]->lft = yyvsp[0]; yyval = yyvsp[-2]; }
 break;
  case 115:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyvsp[-5]->s = ","; yyval = yyvsp[-5]; }
 break;
  case 116:
 { yyvsp[-7]->lft = yyvsp[-5]; yyvsp[-7]->rgt = yyvsp[-1]; yyvsp[-7]->s = yyvsp[-3]->s; yyval = yyvsp[-7]; }
 break;
  case 117:
 { yyvsp[-7]->lft = new_lex(0, yyvsp[-5], yyvsp[-3]); yyvsp[-7]->rgt = yyvsp[-1]; yyval = yyvsp[-7]; }
 break;
  case 118:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = 0; yyvsp[-5]->s = yyvsp[-1]->s; yyval = yyvsp[-5]; }
 break;
  case 119:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 120:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = 0; yyvsp[-5]->s = yyvsp[-1]->s; yyval = yyvsp[-5]; }
 break;
  case 121:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 122:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 123:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
 break;
  case 124:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 125:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 126:
 { yyval = yyvsp[-2]; }
 break;
  case 127:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 128:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 129:
 { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 130:
 { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 131:
 { yyvsp[-5]->rgt = yyvsp[-3]; yyvsp[-5]->lft = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 132:
 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
 break;
  case 133:
 { yyvsp[-3]->lft = 0; yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 134:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 135:
 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 136:
 { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 137:
 { yyval = new_lex(282, yyvsp[-3], yyvsp[-1]); }
 break;
  case 138:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 139:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 140:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 141:
 { yyvsp[-2]->core = yyvsp[0]; yyval = yyvsp[-2]; }
 break;
  case 142:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; v_cnt++; }
 break;
  case 154:
 { yyval = 0; }
 break;
  case 155:
 { yyval = yyvsp[-1]; }
 break;
  case 156:
 { yyval = yyvsp[0]; }
 break;
  case 158:
 { yyval = new_lex(260, 0, 0); yyval->s = "*"; }
 break;
  case 163:
 { if (yyvsp[0] == 0)
      { yyval = yyvsp[-1];
      } else
      { if (yyvsp[0]->lft == 0)
     { yyval = new_lex('.', yyvsp[-1], yyvsp[0]->rgt);
     } else
     { yyval = new_lex('.', yyvsp[-1], yyvsp[0]);
      } }
    }
 break;
  case 164:
 { yyval = yyvsp[0]; }
 break;
  case 165:
 {
      if (yyvsp[0] == 0)
      { yyvsp[-2]->lft = 0;
     yyvsp[-2]->rgt = yyvsp[-1];
     yyval = yyvsp[-2];
      } else
      { yyvsp[-2]->lft = 0;
     yyvsp[-2]->rgt = new_lex('.', yyvsp[-1], yyvsp[0]);
     yyval = yyvsp[-2];
    } }
 break;
  case 166:
 { yyval = 0; }
 break;
  case 167:
 {
      if (yyvsp[0] == 0)
      { yyvsp[-2]->lft = 0;
     yyvsp[-2]->rgt = yyvsp[-1];
     yyval = yyvsp[-2];
      } else
      { yyvsp[-2]->lft = yyvsp[-1];
     yyvsp[-2]->rgt = yyvsp[0];
     yyval = yyvsp[-2];
    } }
 break;
  case 169:
 { yyval = yyvsp[-1]; yyval->lft = yyvsp[-2]; yyval->rgt = yyvsp[0]; }
 break;

      default: break;
    }
  do { if (xxdebug) { fprintf ((__acrt_iob_func(2)), "%s ", "-> $$ ="); yy_symbol_print ((__acrt_iob_func(2)), ((yysymbol_kind_t) (yyr1[yyn])), &yyval); fprintf ((__acrt_iob_func(2)), "\n"); } } while (0);
  (yyvsp -= (yylen), yyssp -= (yylen));
  yylen = 0;
  *++yyvsp = yyval;
  {
    const int yylhs = yyr1[yyn] - 146;
    const int yyi = yypgoto[yylhs] + *yyssp;
    yystate = (0 <= yyi && yyi <= 2021 && yycheck[yyi] == *yyssp
               ? yytable[yyi]
               : yydefgoto[yylhs]);
  }
  __zibra_goto("yynewstate");
__zibra_label("yyerrlab");
  yytoken = xxchar == -2 ? YYSYMBOL_YYEMPTY : (0 <= (xxchar) && (xxchar) <= 379 ? ((yysymbol_kind_t) (yytranslate[xxchar])) : YYSYMBOL_YYUNDEF);
  if (!yyerrstatus)
    {
      ++xxnerrs;
      xxerror ("syntax error");
    }
  if (yyerrstatus == 3)
    {
      if (xxchar <= 0)
        {
          if (xxchar == 0)
            __zibra_goto("yyabortlab");
        }
      else
        {
          yydestruct ("Error: discarding",
                      yytoken, &xxlval);
          xxchar = -2;
        }
    }
  __zibra_goto("yyerrlab1");
__zibra_label("yyerrorlab");
  if (0)
    __zibra_goto("yyerrorlab");
  ++xxnerrs;
  (yyvsp -= (yylen), yyssp -= (yylen));
  yylen = 0;
  do { if (xxdebug) yy_stack_print ((yyss), (yyssp)); } while (0);
  yystate = *yyssp;
  __zibra_goto("yyerrlab1");
__zibra_label("yyerrlab1");
  yyerrstatus = 3;
  for (;;)
    {
      yyn = yypact[yystate];
      if (!((yyn) == (-328)))
        {
          yyn += YYSYMBOL_YYerror;
          if (0 <= yyn && yyn <= 2021 && yycheck[yyn] == YYSYMBOL_YYerror)
            {
              yyn = yytable[yyn];
              if (0 < yyn)
                break;
            }
        }
      if (yyssp == yyss)
        __zibra_goto("yyabortlab");
      yydestruct ("Error: popping",
                  ((yysymbol_kind_t) (yystos[yystate])), yyvsp);
      (yyvsp -= (1), yyssp -= (1));
      yystate = *yyssp;
      do { if (xxdebug) yy_stack_print ((yyss), (yyssp)); } while (0);
    }
  *++yyvsp = xxlval;
  do { if (xxdebug) { fprintf ((__acrt_iob_func(2)), "%s ", "Shifting"); yy_symbol_print ((__acrt_iob_func(2)), ((yysymbol_kind_t) (yystos[yyn])), yyvsp); fprintf ((__acrt_iob_func(2)), "\n"); } } while (0);
  yystate = yyn;
  __zibra_goto("yynewstate");
__zibra_label("yyacceptlab");
  yyresult = 0;
  __zibra_goto("yyreturnlab");
__zibra_label("yyabortlab");
  yyresult = 1;
  __zibra_goto("yyreturnlab");
__zibra_label("yyexhaustedlab");
  xxerror ("memory exhausted");
  yyresult = 2;
  __zibra_goto("yyreturnlab");
__zibra_label("yyreturnlab");
  if (xxchar != -2)
    {
      yytoken = (0 <= (xxchar) && (xxchar) <= 379 ? ((yysymbol_kind_t) (yytranslate[xxchar])) : YYSYMBOL_YYUNDEF);
      yydestruct ("Cleanup: discarding lookahead",
                  yytoken, &xxlval);
    }
  (yyvsp -= (yylen), yyssp -= (yylen));
  do { if (xxdebug) yy_stack_print ((yyss), (yyssp)); } while (0);
  while (yyssp != yyss)
    {
      yydestruct ("Cleanup: popping",
                  ((yysymbol_kind_t) (yystos[+*yyssp])), yyvsp);
      (yyvsp -= (1), yyssp -= (1));
    }
  if (yyss != yyssa)
    efree (yyss);
  return yyresult;
}

static FILE *pfd;
static struct Keywords {
 char *s; int t;
} key[] = {
 { "open", 357 },
 { "gets", 359 },
 { "puts", 360 },
 { "close", 358 },
 { "unlink", 361 },
 { "a_unify", 322 },
 { "add_pattern", 339 },
 { "assert", 325 },
 { "atoi", 294 },
 { "Begin", 277 },
 { "bound", 295 },
 { "bracket", 284 },
 { "break", 273 },
 { "continue", 274 },
 { "core", 315 },
 { "cpu", 315 },
 { "curly", 285 },
 { "del_pattern", 340 },
 { "disambiguate", 355 },
 { "elif", 264 },
 { "else", 263 },
 { "End", 278 },
 { "exec", 362 },
 { "false", 328 },
 { "fct", 292 },
 { "fcts", 330 },
 { "first_t", 304 },
 { "fnm", 291 },
 { "for", 266 },
 { "foreach", 267 },
 { "function", 281 },
 { "global", 353 },
 { "goto", 272 },
 { "gsub", 310 },
 { "hash", 337 },
 { "hasharray", 338 },
 { "if", 261 },
 { "in", 268 },
 { "is_pattern", 341 },
 { "itostr", 293 },
 { "jmp", 300 },
 { "last_t", 305 },
 { "len", 286 },
 { "list2set", 354 },
 { "list_add_top", 343 }, { "list_push", 343 },
 { "list_add_bot", 344 }, { "list_append", 344 },
 { "list_del_top", 345 }, { "list_pop", 345 },
 { "list_del_bot", 346 }, { "list_chop", 346 },
 { "list_get_top", 347 }, { "list_top", 347 },
 { "list_get_bot", 348 }, { "list_bot", 348 },
 { "list_new_tok", 349 }, { "list_tok", 349 },
 { "list_rel_tok", 350 }, { "list_tok_rel", 350 },
 { "list_rel", 351 },
 { "list_len", 352 },
 { "lnr", 289 },
 { "lock", 323 },
 { "marks", 331 },
 { "mark", 287 },
 { "match", 303 },
 { "ncore", 316 },
 { "ncpu", 316 },
 { "newtok", 308 },
 { "Next", 276 },
 { "nxt", 298 },
 { "p_start", 300 },
 { "p_end", 295 },
 { "p_bdef", 296 },
 { "p_bref", 297 },
 { "pattern_exists", 341 },
 { "print", 269 },
 { "prv", 299 },
 { "pset", 342 },
 { "range", 290 },
 { "reset", 334 },
 { "restore", 333 },
 { "retrieve", 280 },
 { "return", 302 },
 { "round", 283 },
 { "save", 332 },
 { "seq", 288 },
 { "set_ranges", 314 },
 { "size", 279 },
 { "split", 313 },
 { "src_ln", 335 },
 { "src_nm", 336 },
 { "Stop", 275 },
 { "strchr", 320 },
 { "strstr", 320 },
 { "strcmp", 319 },
 { "strrchr", 321 },
 { "strrstr", 321 },
 { "strlen", 318 },
 { "substr", 309 },
 { "sum", 317 },
 { "terse", 326 },
 { "tofloat", 312 },
 { "toint", 311 },
 { "tostr", 293 },
 { "true", 327 },
 { "txt", 306 },
 { "type", 307 },
 { "typ", 307 },
 { "unlock", 324 },
 { "unset", 301 },
 { "verbose", 329 },
 { "while", 265 },
 { "with", 356 },
 { 0, 0 }
};
static struct Keywords ops[] = {
 { "&&", 364 },
 { "==", 368 },
 { ">=", 372 },
 { ">", 370 },
 { "<=", 373 },
 { "<", 371 },
 { "!=", 369 },
 { "||", 363 },
 { "**", 376 },
 { "|", 365 },
 { "&", 366 },
 { "^", 367 },
 { "++", 378 },
 { "--", 379 },
 { ">>", 375 },
 { "<<", 374 },
 { "@call", 282 },
 { "skip", 271 },
 { "arg", 270 },
 { 0, 0}
};
static ulong
hash2_cum(const char *s, const int seq)
{ static uint64_t h = 0;
 static char t = 0;
 if (seq == 0)
 { t = *s++;
  h = 0x88888EEFL ^ (0x88888EEFL << 31);
 } else
 { h ^= ((h << 7) ^ (h >> (57))) + ' ';
 }
 while (*s != '\0')
 { h ^= ((h << 7) ^ (h >> (57))) + *s++;
 }
 return ((h << 7) ^ (h >> (57))) ^ t;
}
static ulong
hash3(const char *s)
{
 if (sizeof(ulong) == 8)
 { uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
  const char t = *s++;
  while (*s != '\0')
  {
   h ^= ((h << 7) ^ (h >> (57))) + *s++;
  }
  return ((h << 7) ^ (h >> (57))) ^ t;
 } else
 { ulong h = 0x88888EEFL;
  const char t = *s++;
  while (*s != '\0')
  { h ^= ((h << 8) ^ (h >> (24))) + *s++;
  }
  return ((h << 7) ^ (h >> (25))) ^ t;
 }
}
static ulong
hash2(const char *s)
{
 if (sizeof(ulong) == 8)
 { uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
  const char t = *s++;
  while (*s != '\0')
  { h ^= ((h << 7) ^ (h >> (57))) + *s++;
  }
  return ((h << 7) ^ (h >> (57))) ^ t;
 } else
 { ulong h = 0x88888EEFL;
  const char t = *s++;
  while (*s != '\0')
  { h ^= ((h << 8) ^ (h >> (24))) + *s++;
  }
  return ((h << 7) ^ (h >> (25))) ^ t;
 }
}
static void
set_break(void)
{
 break_out = new_lex(271, 0, 0);
 break_nm = new_lex(260, 0, 0);
 break_nm->s = (char *) emalloc(8*sizeof(char), 74);
 snprintf(break_nm->s, 8, "_L%d_", v_cnt);
 mk_lab(break_nm, break_out);
}
static Lextok *
add_return(Lextok *p)
{ Lextok *e;
 if (!p->rgt)
 { return p;
 }
 if (p->typ == '=')
 { e = new_lex(302, 0, 0);
  return new_lex(';', p, e);
 }
 if (p->rgt->typ == ';')
 { p->rgt = add_return(p->rgt);
 } else if (p->rgt->typ != 302)
 { e = new_lex(302, 0, 0);
  p->rgt = new_lex(';', p->rgt, e);
 }
 return p;
}
static Lextok *
new_lex(int tp, Lextok *lft, Lextok *rgt)
{ Lextok *p;
 p = (Lextok *) emalloc(sizeof(Lextok), 73);
 p->typ = tp;
 p->lft = lft;
 p->rgt = rgt;
 p->lnr = p_lnr;
 p->tag = p_seq++;
 return p;
}
static void
replace_break(Lextok *b, Lextok *out)
{
 if (!b)
 { return;
 }
 if (b->typ == 273)
 { b->typ = 272;
  b->lft = out;
 }
 replace_break(b->lft, out);
 if (b->typ != 265)
 { replace_break(b->rgt, out);
 }
}
static void
replace_continue(Lextok *b, Lextok *stub)
{
 if (!b)
 { return;
 }
 if (b->typ == 274)
 { b->typ = ';';
  b->lft = stub->lft;
  b->rgt = stub->rgt;
 }
 replace_continue(b->lft, stub);
 replace_continue(b->rgt, stub);
}
static Lextok *
mk_foreach_token_in_pattern(Lextok *nm, Lextok *p, Lextok *body, Lextok *out)
{ static int ln = 0;
 Lextok *from = new_lex('.', p, new_lex(300, 0, 0));
 Lextok *upto = new_lex('.', p, new_lex(295, 0, 0));
 Lextok *temp = new_lex(260, 0, 0); temp->s = "temp";
 Lextok *init1 = new_lex('=', temp, upto);
 Lextok *init2 = new_lex('=', nm, from);
 Lextok *seq1 = new_lex('.', nm, new_lex(288, 0, 0));
 Lextok *seq2 = new_lex('.', temp, new_lex(288, 0, 0));
 Lextok *seq3 = new_lex('.', from, new_lex(288, 0, 0));
 Lextok *nxt = new_lex('.', nm, new_lex(298, 0, 0));
 Lextok *cond = new_lex(373, seq1, seq2);
 Lextok *incr = new_lex('=', nm, nxt);
 Lextok *loop = new_lex(260, 0, 0);
 loop->s = (char *) emalloc(8*sizeof(char), 74);
 snprintf(loop->s, 8, "_%d@_", ln++);
 Lextok *gt = new_lex(272, loop, 0);
 Lextok *s1 = new_lex(';', body, incr);
 Lextok *s2 = new_lex(';', s1, gt);
 Lextok *whl = new_lex(265, cond, s2);
 mk_lab(loop, whl);
 Lextok *both = new_lex(';', init2, whl);
 Lextok *prep = new_lex(';', init1, both);
 Lextok *c_nxt = new_lex('.', nm, new_lex(298, 0, 0));
 Lextok *c_incr = new_lex('=', nm, c_nxt);
 Lextok *c_gt = new_lex(272, loop, 0);
 Lextok *c_continue = new_lex(';', c_incr, c_gt);
 replace_continue(body, c_continue);
 Lextok *zero = new_lex(258, 0, 0);
 Lextok *brk = new_lex(272, out, 0);
 Lextok *cc = new_lex(368, seq3, zero);
 Lextok *ff = new_lex(261, cc, brk);
 Lextok *top = new_lex(';', ff, prep);
 return top;
}
static Lextok *
mk_foreach(Lextok *opt_type, Lextok *nm, Lextok *p, Lextok *body, Lextok *out)
{ Lextok *whl, *seq, *cond, *asgn, *nxt, *zero, *loop;
 Lextok *s1, *s2, *gt;
 static int ln = 0;
 int is_set;
 if (opt_type)
 { (void) ((!!(opt_type->typ == 260)) || (_assert("opt_type->typ == NAME","cobra_prog.y",820),0));
  if (strcmp(opt_type->s, "token") == 0)
  { opt_type = 0;
  } else if (strcmp(opt_type->s, "pattern") == 0)
  { ;
  } else if (strcmp(opt_type->s, "index") == 0
         || strcmp(opt_type->s, "element") == 0)
  {
   if (1)
   { return mk_for(nm, p, body, out);
   } else
   { fprintf((__acrt_iob_func(2)), "error: foreach %s (...) should be: for (...)\n",
     opt_type->s);
    return new_lex(275, 0, 0);
   }
  } else
  { fprintf((__acrt_iob_func(2)), "error: usage: foreach [pattern token index] (...)\n");
   return new_lex(275, 0, 0);
 } }
 if (!p || !p->s)
 { fprintf((__acrt_iob_func(2)), "foreach: bad format: missing name\n");
  return new_lex(275, 0, 0);
 }
 replace_break(body, out);
 is_set = is_pset(p->s);
 if (!is_set && !opt_type)
 { if (p->typ == 260)
  { return mk_foreach_token_in_pattern(nm, p, body, out);
  }
  fprintf((__acrt_iob_func(2)), "error: unexpected type '%d' of '%s'\n", p->typ, p->s);
  return new_lex(275, 0, 0);
 }
 zero = new_lex(258, 0, 0);
 Lextok *a1 = new_lex(342, p, 0);
 Lextok *a2 = new_lex('=', nm, a1);
 seq = new_lex('.', nm, new_lex(288, 0, 0));
 nxt = new_lex('.', nm, new_lex(298, 0, 0));
 cond = new_lex(370, seq, zero);
 asgn = new_lex('=', nm, nxt);
 loop = new_lex(260, 0, 0);
 loop->s = (char *) emalloc(8*sizeof(char), 74);
 snprintf(loop->s, 8, "_@%d@_", ln++);
 gt = new_lex(272, loop, 0);
 s1 = new_lex(';', body, asgn);
 s2 = new_lex(';', s1, gt);
 whl = new_lex(265, cond, s2);
 mk_lab(loop, whl);
 Lextok *both = new_lex(';', a2, whl);
 Lextok *c_nxt = new_lex('.', nm, new_lex(298, 0, 0));
 Lextok *c_incr = new_lex('=', nm, c_nxt);
 Lextok *c_gt = new_lex(272, loop, 0);
 Lextok *c_continue = new_lex(';', c_incr, c_gt);
 replace_continue(body, c_continue);
 return both;
}
static Lextok *
mk_for(Lextok *nm, Lextok *ar, Lextok *body, Lextok *out)
{ Lextok *mrk, *seq, *asgn1, *asgn2, *loop;
 Lextok *cond, *whl, *txt;
 Lextok *setv, *one, *incr, *zero;
 Lextok *s1, *s2, *s3, *s4, *gt;
 Lextok *tt, *asgn3, *c_gt, *c_skp, *c_continue;
 static int ln = 0;
 int ix = 0;
 one = new_lex(258, 0, 0); one->val = 1;
 zero = new_lex(258, 0, 0);
 replace_break(body, out);
 (void) mk_var(nm->s, STR, ix);
 for (ix = 0; ix < Ncore; ix++)
 { Var_nm *vn = mk_var("__tmp__", PTR, ix);
  if (vn) { vn->rtyp = PTR; }
 }
 tt = new_lex(260, 0, 0); tt->s = "__tmp__";
 mrk = new_lex('.', tt, new_lex(287, 0, 0));
 seq = new_lex('.', tt, new_lex(288, 0, 0));
 txt = new_lex('.', tt, new_lex(306, 0, 0));
 asgn1 = new_lex('=', seq, new_lex(279, 0, ar));
 asgn2 = new_lex('=', mrk, zero);
 asgn3 = new_lex('=', nm, txt);
 cond = new_lex(371, mrk, seq);
 incr = new_lex('=', mrk, new_lex('+', mrk, one));
 setv = new_lex('=', txt, new_lex(280, mrk, ar));
 loop = new_lex(260, 0, 0);
 loop->s = (char *) emalloc(8*sizeof(char), 74);
 snprintf(loop->s, 8, "_@%d_", ln++);
 gt = new_lex(272, loop, 0);
 s1 = new_lex(';', body, gt);
 s2 = new_lex(';', incr, s1);
 s3 = new_lex(';', asgn3, s2);
 s4 = new_lex(';', setv, s3);
 whl = new_lex(265, cond, s4);
 mk_lab(loop, whl);
 s4 = new_lex(';', asgn2, whl);
 c_skp = new_lex(271, 0, 0);
 c_gt = new_lex(272, loop, 0);
 c_continue = new_lex(';', c_skp, c_gt);
 replace_continue(body, c_continue);
 return new_lex(';', asgn1, s4);
}
static void
check_global(Lextok *nm)
{
 if (nm
 && in_fct_def != ((void*)0))
 { fprintf((__acrt_iob_func(2)), "fct def %s is nested in fct def %s\n",
   nm->s, in_fct_def->s);
  xxerror("nested function definition");
 }
 in_fct_def = nm;
}
static void
mk_lab(Lextok *t, Lextok *p)
{ Var_nm *n;
 (void) ((!!(p)) || (_assert("p","cobra_prog.y",991),0));
 for (n = lab_lst; n; n = n->nxt)
 { if (strcmp(n->nm, t->s) == 0)
  { if (!no_match)
   { Lextok *op = (Lextok *) n->pm;
    if (p
    && op
    && op->lnr != p->lnr)
    { fprintf((__acrt_iob_func(2)), "line %d: warning: label '%s' redefined\n",
      p->lnr, t->s);
   } }
   if (n->pm != (Prim *) p)
   { n->pm = (Prim *) p;
    n->cdepth = Cdepth[0];
   }
   return;
 } }
 n = (Var_nm *) emalloc(sizeof(Var_nm), 75);
 n->nm = t->s;
 n->pm = (Prim *) p;
 n->s = in_fct_def?in_fct_def->s:"global";
 n->cdepth = Cdepth[0];
 n->nxt = lab_lst;
 lab_lst = n;
}
static Lextok *
find_label(char *s)
{ Var_nm *n;
 char *scp = in_fct_def?in_fct_def->s:"global";
 for (n = lab_lst; n; n = n->nxt)
 { if (strcmp(n->nm, s) == 0)
  {
   (void) ((!!(n->s != ((void*)0))) || (_assert("n->s != NULL","cobra_prog.y",1025),0));
   if (strcmp(n->s, scp) == 0)
   { return (Lextok *) n->pm;
   }
 } }
 fprintf((__acrt_iob_func(2)), "error: label '%s' undefined in current scope (%s)\n", s, scp);
 return (Lextok *) 0;
}
static void
expect(int if_t, int then_t, int else_t)
{ int n;
 n = fgetc(pfd);
 if (n == if_t)
 { xxlval->typ = then_t;
 } else
 { ungetc(n, pfd);
  xxlval->typ = else_t;
 }
}
static void
string(void)
{ int n, i = 0;
 xxlval->typ = 259;
 xxlval->s = "";
 memset(yytext, 0, 2048);
 while ((n = fgetc(pfd)) != '"')
 { if (n == '\\')
  { yytext[i++] = (char) n;
   n = fgetc(pfd);
  }
  if (n == (-1) || i > 1024)
  { xxerror("unterminated string");
   break;
  }
  yytext[i++] = (char) n;
 }
 yytext[i] = '\0';
 xxlval->s = emalloc(strlen(yytext)+1, 76);
 strcpy(xxlval->s, yytext);
}
static void
fixstr(Lextok *t)
{ char *s;
 (void) ((!!(t->typ == 259)) || (_assert("t->typ == STRING","cobra_prog.y",1074),0));
 for (s = t->s; *s != '\0'; s++)
 { if (*s == '\\')
  { if (*(s+1) == 't')
   { *s++ = ' ';
    *s = '\t';
   } else if (*(s+1) == '\\')
   { s++;
   } else if (*(s+1) == 'n')
   { if (*(s+2) == '\0')
    { *s++ = '\n';
     *s = '\0';
    } else
    { *s++ = ' ';
     *s = '\n';
 } } } }
}
static int
prog_lex(void)
{ int n, i;
 static int deferred_if = 0;
 xxlval = (Lextok *) emalloc(sizeof(Lextok), 77);
 xxlval->lnr = p_lnr;
 yytext[0] = '\0';
 if (deferred_if)
 { xxlval->s = emalloc(strlen("if")+1, 78);
  strcpy(xxlval->s, "if");
  xxlval->typ = 261;
  deferred_if = 0;
 } else
 for (;;)
 { n = fgetc(pfd);
  if (n == '\n')
  { p_lnr++;
   xxlval->lnr++;
  }
  if (isspace((uchar) n))
  { continue;
  }
  if (isdigit((uchar) n))
  {
   for (i = 0; isdigit((uchar) n) || n == '.'; i++)
   { yytext[i] = (char) n;
    n = fgetc(pfd);
   }
   ungetc(n, pfd);
   yytext[i] = '\0';
   if (strchr(yytext, '.') != ((void*)0))
   { xxlval->s = emalloc(strlen(yytext)+1, 78);
    strcpy(xxlval->s, yytext);
    xxlval->typ = 259;
   } else
   { xxlval->val = atoi(yytext);
    xxlval->typ = 258;
   }
  } else if (isalpha((uchar) n))
  { for (i = 0; isalnum((uchar) n) || n == '_'; i++)
   { yytext[i] = (char) n;
    n = fgetc(pfd);
   }
   ungetc(n, pfd);
   yytext[i] = '\0';
   if (strcmp(yytext, "elif") == 0)
   { strcpy(yytext, "else");
    deferred_if++;
   }
   xxlval->s = emalloc(strlen(yytext)+1, 78);
   strcpy(xxlval->s, yytext);
   xxlval->typ = 260;
   for (i = 0; key[i].s; i++)
   { if (strcmp(yytext, key[i].s) == 0)
    { xxlval->typ = key[i].t;
     break;
   } }
  } else
  { if (n == '#')
   { n = fgetc(pfd);
    if (n == '\n' || n == '\r')
    { p_lnr++;
     xxlval->lnr++;
     continue;
    }
    if (n == '#' || isspace((uchar) n))
    { while ((n = fgetc(pfd)) != '\n')
     { if (n == (-1))
      { break;
     } }
     p_lnr++;
     xxlval->lnr++;
     continue;
    }
    ungetc(n, pfd);
    xxlval->typ = '#';
    break;
   }
   switch (n) {
   case '\\': xxlval->typ = fgetc(pfd); break;
   case '"': string(); break;
   case '>':
      n = fgetc(pfd);
      switch (n) {
      case '=': xxlval->typ = 372; break;
      case '>': xxlval->typ = 375; break;
      default: xxlval->typ = 370; ungetc(n, pfd); break;
      }
      break;
   case '<':
      n = fgetc(pfd);
      switch (n) {
      case '=': xxlval->typ = 373; break;
      case '<': xxlval->typ = 374; break;
      default: xxlval->typ = 371; ungetc(n, pfd); break;
      }
      break;
   case '=': expect('=', 368, n); break;
   case '!': expect('=', 369, n); break;
   case '*': expect('*', 376, n); break;
   case '|': expect('|', 363, 365); break;
   case '&': expect('&', 364, 366); break;
   case '+': expect('+', 378, n); break;
   case '-': expect('-', 379, n); break;
   default : xxlval->typ = n; break;
  } }
  break;
 }
 return xxlval->typ;
}
static void
tok2txt(Lextok *t, FILE *x)
{ int i;
 char buf[1024], *s;
 if (!t || !x)
 { return;
 }
 if (x != (__acrt_iob_func(1)) && x != (__acrt_iob_func(2)))
 { fprintf(x, "N%d:%d: ", t->tag, t->lnr);
 }
 for (i = 0; key[i].s; i++)
 { if (t->typ == key[i].t)
  { fprintf(x, "%s", key[i].s);
   break;
 } }
 if (!t->s) { t->s = "?"; }
 if (t->typ == 260 || t->typ == 259)
 { strncpy(buf, t->s, sizeof(buf)-1);
  buf[sizeof(buf)-1] = '\0';
  for (s = buf; *s != '\0'; s++)
  { if (*s == '\n')
   { *s = ' ';
  } }
  fprintf(x, " %s", buf);
 } else if (t->typ == 258)
 { fprintf(x, " %d", t->val);
 } else if (t->typ == 282)
 { fprintf(x, "  %s()", t->lft->s);
 } else
 { if (!key[i].s)
  { for (i = 0; ops[i].s; i++)
   { if (t->typ == ops[i].t)
    { break;
   } }
   if (ops[i].s)
   { fprintf(x, "%s", ops[i].s);
   } else if (isprint(t->typ))
   { if ((t->typ == '#'
    || t->typ == '@')
    && t->rgt && t->rgt->s)
    { fprintf(x, "%s", t->rgt->s);
    } else
    { fprintf(x, "'%c'", t->typ);
    }
   } else
   { fprintf(x, "%d", t->typ);
 } } }
 if (x == (__acrt_iob_func(1)) || x == (__acrt_iob_func(2)))
 { fprintf(x, "\n");
 }
}
static void
draw_ast(Lextok *t, FILE *x)
{
 if (!t || t->tag)
 { return;
 }
 t->tag = p_seq++;
 fprintf(x, "n%d [label=\"", t->tag);
 tok2txt(t, x);
 fprintf(x, "\"];\n");
 if (t->lft)
 { draw_ast(t->lft, x);
  fprintf(x, "n%d -> n%d [label=L];\n", t->tag, t->lft->tag);
 }
 if (t->rgt)
 { draw_ast(t->rgt, x);
  fprintf(x, "n%d -> n%d [label=R];\n", t->tag, t->rgt->tag);
 }
}
static void
opt_fsm(Lextok *t)
{
 if (!t || (t->visit & 8))
 { return;
 }
 t->visit |= 8;
 while (t->a && t->a->typ == 271)
 { t->a = t->a->a;
 }
 while (t->b && t->b->typ == 271)
 { t->b = t->b->a;
 }
 while (t->a && t->a->typ == ';' && !t->a->b)
 { t->a = t->a->a;
 }
 opt_fsm(t->a);
 opt_fsm(t->b);
}
static void
draw_fsm(Lextok *t, FILE *x)
{
 if (!t || (t->visit & 4))
 { return;
 }
 t->visit |= 4;
 if (!t->tag)
 { t->tag = p_seq++;
 }
 fprintf(x, "n%d [label=\"", t->tag);
 tok2txt(t, x);
 fprintf(x, "\"];\n");
 if (t->typ == 276 || t->typ == 275)
 { return;
 }
 if (t->typ == 282)
 { if (t->c)
  { draw_fsm(t->c, x);
   fprintf(x, "n%d -> n%d [label=nxt];\n", t->tag, t->c->tag);
  }
  return;
 }
 if (t->a)
 { draw_fsm(t->a, x);
  fprintf(x, "n%d -> n%d [label=nxt];\n", t->tag, t->a->tag);
 }
 if (t->b)
 { draw_fsm(t->b, x);
  fprintf(x, "n%d -> n%d [label=else];\n", t->tag, t->b->tag);
 }
}
static void
dump_graph(FILE *fd, Lextok *t, char *tag)
{ int i;
 if (!t || (t->visit&16))
 { fprintf(fd, "N%p;\n", (void *) t);
  return;
 }
 t->visit |= 16;
 if (t && t->s && strchr(t->s, '\n'))
 { if (t->s[0] != '\n')
  { fprintf(fd, "N%p [label=\"%s %d %c..<nl> ", (void *) t, tag, t?t->typ:-1, t->s[0]);
  } else
  { fprintf(fd, "N%p [label=\"%s %d %s ", (void *) t, tag, t?t->typ:-1, "...<nl>");
  }
 } else
 { fprintf(fd, "N%p [label=\"%s %d %s ", (void *) t, tag, t?t->typ:-1, t && t->s?t->s:"");
 }
        for (i = 0; key[i].s; i++)
        { if (t->typ == key[i].t)
                { fprintf(fd, "%s", key[i].s);
                        break;
        } }
 switch (t->typ) {
 case 258: fprintf(fd, "NR %d", t->val); break;
 case 368: fprintf(fd, "EQ"); break;
 case 373: fprintf(fd, "<="); break;
 case 372: fprintf(fd, ">="); break;
 case 371: fprintf(fd, "<"); break;
 case 370: fprintf(fd, ">"); break;
 case '.': fprintf(fd, "."); break;
 case ';': fprintf(fd, ";"); break;
 case '=': fprintf(fd, "="); break;
 case 270: fprintf(fd, "arg"); break;
 case 259: fprintf(fd, "str"); break;
 case 271: fprintf(fd, "skip"); break;
 case 262: fprintf(fd, "if2"); break;
 case 261: fprintf(fd, "if"); break;
 case 272: fprintf(fd, "goto"); break;
 }
 fprintf(fd, "\" shape=box];\n");
 if (t->lft)
 { fprintf(fd, "N%p -> N%p;\n", (void *) t, (void *) t->lft);
  dump_graph(fd, t->lft, "L");
 }
 if (t->rgt)
 { fprintf(fd, "N%p -> N%p;\n", (void *) t, (void *) t->rgt);
  dump_graph(fd, t->rgt, "R");
 }
}
static Lextok *
fix_while(Lextok *t)
{
 if (!t || (t->visit & 1))
 { return t;
 }
 t->visit |= 1;
 t->lft = fix_while(t->lft);
 t->rgt = fix_while(t->rgt);
 if (t->typ == 265)
 { Lextok *d = (Lextok *) emalloc(sizeof(Lextok), 79);
  Lextok *e = (Lextok *) emalloc(sizeof(Lextok), 79);
  Lextok *f = (Lextok *) emalloc(sizeof(Lextok), 79);
  Lextok *g = (Lextok *) emalloc(sizeof(Lextok), 79);
  d->tag = p_seq++; d->lnr = t->lnr; d->typ = ';';
  e->tag = p_seq++; e->lnr = t->lnr; e->typ = 271;
  f->tag = p_seq++; f->lnr = t->lnr; f->typ = 0;
  g->tag = p_seq++; g->lnr = t->lnr; g->typ = ';';
  d->visit |= 1;
  e->visit |= 1;
  g->visit |= 1;
  d->lft = t;
  d->rgt = e;
  t->typ = 262;
  t->a = g;
  g->lft = t->rgt;
  g->rgt = t;
  t->rgt = f;
  f->lft = g;
  f->visit |= 1;
  return d;
 }
 if (t->typ == 261)
 { t->a = t->rgt->lft;
  t->b = t->rgt->rgt;
 }
 return t;
}
static void
add_fct(Lextok *t)
{ Function *f;
 (void) ((!!(t->lft && t->rgt)) || (_assert("t->lft && t->rgt","cobra_prog.y",1567),0));
 f = (Function *) emalloc(sizeof(Function), 80);
 f->nm = t->lft->lft;
 f->formal = t->lft->rgt;
 f->body = t->rgt;
 f->nxt = functions;
 functions = f;
}
static void
map_var(Prim **ref_p, Lextok *name, Lextok *expr, const int ix)
{ Var_nm *n;
 Rtype tmp;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(name->typ == 260)) || (_assert("name->typ == NAME","cobra_prog.y",1584),0));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",1585),0));
 Cdepth[ix]--;
 eval_prog(ref_p, expr, &tmp, ix);
 Cdepth[ix]++;
 if (expr->typ == 260 && is_aname(expr->s, ix))
 { fprintf((__acrt_iob_func(2)), "error: the basename of an associative array (%s) cannot be passed as a parameter\n",
   expr->s);
  show_error((__acrt_iob_func(2)), expr->lnr);
 }
 n = mk_var(name->s, tmp.rtyp, ix);
 if (n->cdepth == 0)
 { fprintf((__acrt_iob_func(2)), "error: parameter name '%s' clashes with a global variable named '%s'\n",
   n->nm, n->nm);
 }
 if (sep[ix].Verbose>1)
 { (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",1605),0));
  printf("level %d, created parameter %s of type: ",
   Cdepth[ix], name->s);
  what_type((__acrt_iob_func(1)), tmp.rtyp);
  printf(": ");
 }
 switch (tmp.rtyp) {
 case VAL:
  n->v = tmp.val;
  if (sep[ix].Verbose>1)
  {
   printf("%f\n", tmp.val);
  }
  break;
 case STR:
  n->s = tmp.s;
  if (sep[ix].Verbose>1)
  { printf("%s\n", tmp.s);
  }
  break;
 case PTR:
  if (tmp.ptr)
  { n->pm = tmp.ptr;
  } else
  { n->pm = &none;
   n->pm->seq = 0;
  }
  if (sep[ix].Verbose>1 && n->pm->fnm)
  { printf("%s:%d\n",
    n->pm->fnm, n->pm->lnr);
  }
  break;
 default:
  fprintf((__acrt_iob_func(2)), "line %d: error: unknown type for %s\n",
   name->lnr, name->s);
  break;
 }
}
static void
set_actuals(Prim **ref_p, const char *fnm, Lextok *formal, Lextok *actual, const int ix)
{
 if (!formal || !actual)
 { if (formal)
  { fprintf((__acrt_iob_func(2)), "error: %s(): missing parameter(s)\n", fnm);
  } else if (actual)
  { fprintf((__acrt_iob_func(2)), "error: %s(): too many parameters\n", fnm);
  }
  return;
 }
 if (formal->lft && actual->lft)
 { set_actuals(ref_p, fnm, formal->lft, actual->lft, ix);
 }
 if (formal->rgt)
 { if (actual->rgt)
  { map_var(ref_p, formal->rgt, actual->rgt, ix);
  } else
  { fprintf((__acrt_iob_func(2)), "error: actual parameter for %s() missing\n", fnm);
   show_error((__acrt_iob_func(2)), formal->rgt->lnr);
   sep[ix].T_stop++;
  }
 } else
 {
  { map_var(ref_p, formal, actual, ix);
  }
 }
}
static void
find_fct(Lextok *t, int ix)
{ Function *f;
 (void) ((!!(t && t->lft && t->lft->s)) || (_assert("t && t->lft && t->lft->s","cobra_prog.y",1701),0));
 for (f = functions; f; f = f->nxt)
 { if (strcmp(f->nm->s, t->lft->s) == 0)
  { t->f = f;
   t->a = f->body;
   if (t->a->typ == 262
   && !t->a->rgt->rgt)
   { t->a->rgt->rgt = new_lex(302, 0, 0);
   }
   if (!f->has_fsm)
   { Lextok *prev_fct = in_fct_def;
    f->has_fsm++;
    in_fct_def = t->lft;
    mk_fsm(f->body, ix);
    in_fct_def = prev_fct;
    in_fct_def = (Lextok *) 0;
   }
   break;
 } }
 if (!f)
 { fprintf((__acrt_iob_func(2)), "line %d: error: no such function '%s'\n",
   t->lnr, t->lft->s);
 }
}
static void
mk_fsm(Lextok *t, const int ix)
{ Block *b;
 if (!t || (t->visit & 2))
 { return;
 }
 t->visit |= 2;
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",1740),0));
 switch (t->typ) {
 case 282:
  if (!t->c && block[ix])
  { t->c = block[ix]->leave;
  }
  push_context(0, t->c, ix, 0);
  block[ix]->btyp = 282;
   find_fct(t, ix);
  (void) pop_context(ix, 0);
  break;
 case ';':
  t->a = t->lft;
  push_context(t->lft, t->rgt, ix, 0);
   mk_fsm(t->lft, ix);
  (void) pop_context(ix, 0);
  mk_fsm(t->rgt, ix);
  break;
 case 261:
 case 262:
  t->a = t->rgt->lft;
  t->b = t->rgt->rgt;
  if (!t->b && block[ix])
  { t->b = block[ix]->leave;
  }
  mk_fsm(t->rgt->lft, ix);
  mk_fsm(t->rgt->rgt, ix);
  break;
 case 263:
  t->a = t->rgt;
  mk_fsm(t->rgt, ix);
  break;
 case 265:
  mk_fsm(t->rgt, ix);
  break;
 case 274:
  b = block[ix];
  while (b && b->btyp != 262)
  { b = b->nxt;
  }
  if (!b)
  { fprintf((__acrt_iob_func(2)), "error:%d: continue outside while-loop\n", t->lnr);
   t->a = new_lex(275, 0, 0);
   break;
  }
  t->a = b->enter;
  t->b = 0;
  break;
 case 273:
  b = block[ix];
  while (b && b->btyp != 262)
  { b = b->nxt;
  }
  if (!b)
  { fprintf((__acrt_iob_func(2)), "error:%d: break outside while-loop\n", t->lnr);
   for (b = block[ix]; b; b = b->nxt)
   { printf("\t%d - %2d,%2d\n",
     b->btyp,
     b->enter?b->enter->tag:0,
     b->leave?b->leave->tag:0);
   }
   sep[ix].T_stop++;
   t->a = new_lex(275, 0, 0);
   break;
  }
  t->a = b->leave;
  t->b = 0;
  break;
 case 272:
  t->a = find_label(t->lft->s);
  if (!t->a)
  { t->a = new_lex(275, 0, 0);
   sep[ix].T_stop++;
   show_error((__acrt_iob_func(2)), t->lnr);
  }
  t->b = 0;
  break;
 case 281:
  t->a = t->c;
  break;
 case 302:
  b = block[ix];
  while (b && b->btyp != 282)
  { b = b->nxt;
  }
  t->a = b?b->leave:0;
  t->b = 0;
  break;
 default:
  b = block[ix];
  if (!b)
  { t->a = t->b = 0;
   break;
  }
  if (b->btyp == 265)
  { t->a = b->enter;
  } else
  { t->a = b->leave;
  }
  break;
 }
}
static void
xxerror(const char *s)
{
 printf("line %d: %s ", p_lnr, s);
 if (xxlval)
 { if (xxlval->typ == (-1))
  { printf("near EOF\n");
  } else
  { tok2txt(xxlval, (__acrt_iob_func(1)));
  }
 } else
 { printf("near '%s'\n", yytext);
 }
 sep[0].T_stop++;
}
static int
xxlex(void)
{ int n = prog_lex();
 if (p_debug == 1)
 { tok2txt(xxlval, (__acrt_iob_func(1)));
 }
 return n;
}
static void
eval_eq(int eq, Rtype *a, Rtype *rv)
{
 if (a->rtyp != rv->rtyp)
 {
  if (a->rtyp == VAL
  && rv->rtyp == STR
  && rv->s
  && isdigit((uchar) rv->s[0]))
  { rv->rtyp = VAL;
   rv->val = atof(rv->s);
  } else if (rv->rtyp == VAL
  && a->rtyp == STR
  && a->s
  && isdigit((uchar) a->s[0]))
  { a->rtyp = VAL;
   a->val = atof(a->s);
  } else
  { rv->rtyp = VAL;
   rv->val = eq?0:1;
   return;
  }
 }
 rv->rtyp = VAL;
 switch (a->rtyp) {
 case STR:
  if (!a->s)
  { a->s = "";
  }
  if (a->s[0] == '\\' && a->s[1] == '\0'
  && rv->s[0] == '\\' && rv->s[1] == '\\' && rv->s[2] == '\0')
  { rv->val = (eq)?1:0;
   break;
  }
  if (eq)
  { rv->val = (strcmp(a->s, rv->s) == 0);
  } else
  { rv->val = (strcmp(a->s, rv->s) != 0);
  }
  break;
 case VAL:
  if (eq)
  { rv->val = (a->val == rv->val);
  } else
  { rv->val = (a->val != rv->val);
  }
  break;
 case PTR:
  if (eq)
  { rv->val = (a->ptr == rv->ptr);
  } else
  { rv->val = (a->ptr != rv->ptr);
  }
  break;
 default:
  xxerror("bad eq/ne types");
  break;
 }
}
void
what_type(FILE *fd, Renum t)
{
 switch (t) {
 case VAL:
  fprintf(fd, "number");
  break;
 case STR:
  fprintf(fd, "string");
  break;
 case PTR:
  fprintf(fd, "pointer");
  break;
 case STP:
  fprintf(fd, "stop");
  break;
 case PRCD:
  fprintf(fd, "proceed");
  break;
 default:
  fprintf(fd, "-unknown-");
  break;
 }
}
static void
set_var(Lextok *q, Rtype *rv, const int ix)
{ Var_nm *n;
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",1984),0));
 if (!(q->typ == 260)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lnr, "set_var", "q->typ == NAME"); tok2txt(q, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 n = mk_var(q->s, rv->rtyp, ix);
 if (!rv->rtyp)
 { rv->rtyp = n->rtyp;
 }
 if (n->rtyp != rv->rtyp)
 { if (sep[ix].Verbose>1)
  { fprintf((__acrt_iob_func(2)), "\nline %d: warning: type coercion '%s'",
    q->lnr, q->s);
   fprintf((__acrt_iob_func(2)), " from "); what_type((__acrt_iob_func(2)), n->rtyp);
   fprintf((__acrt_iob_func(2)), " to "); what_type((__acrt_iob_func(2)), rv->rtyp);
   fprintf((__acrt_iob_func(2)), "\n");
  }
  n->rtyp = rv->rtyp;
 }
 if (rv->rtyp == n->rtyp)
 { switch (n->rtyp) {
  case STR:
   n->s = rv->s;
   break;
  case VAL:
   n->v = rv->val;
   break;
  case PTR:
   if (rv->ptr)
   { n->pm = rv->ptr;
   } else
   { n->pm = &none;
    n->pm->seq = 0;
   }
   break;
  default:
   break;
  }
  return;
 }
 fprintf((__acrt_iob_func(2)), "line %d: error: variable '%s' has type '",
  q->lnr, q->s);
 what_type((__acrt_iob_func(2)), n->rtyp);
 fprintf((__acrt_iob_func(2)), "' not '");
 what_type((__acrt_iob_func(2)), rv->rtyp);
 fprintf((__acrt_iob_func(2)), "'\n");
 sep[ix].T_stop++;
 rv->rtyp = STP;
}
static Var_nm *
get_var(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Var_nm *n = 0;
 Rtype tmp;
 if (q)
 { (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",2041),0));
  if (q->typ == 260)
  { if (q->core)
   { eval_prog(ref_p, q->core, &tmp, ix);
    (void) ((!!(tmp.rtyp == VAL)) || (_assert("tmp.rtyp == VAL","cobra_prog.y",2046),0));
    n = check_var(q->s, tmp.val);
   } else
   { if (q->s)
    { n = mk_var(q->s, 0, ix);
    } else
    { return n;
   } }
   rv->rtyp = n->rtyp;
  } else
  { if (q->typ == '['
   && q->lft
   && q->lft->typ == 260)
   { static Var_nm vtmp;
    eval_prog(ref_p, q, rv, ix);
    if (rv->rtyp == PTR)
    {
     memset(&vtmp, 0, sizeof(Var_nm));
     vtmp.rtyp = PTR;
     vtmp.pm = rv->ptr;
     vtmp.nm = "noname";
     return &vtmp;
    } else
    { static Prim notoken;
     memset(&notoken, 0, sizeof(Prim));
     vtmp.rtyp = PTR;
     vtmp.pm = &notoken;
     vtmp.nm = "nothing";
     return &vtmp;
    }
   }
   if (q->lft
   && q->lft->typ == 260
   && q->rgt
   && (q->rgt->typ == 300 || q->rgt->typ == 295))
   {
    return get_var(ref_p, q->lft, rv, ix);
   }
   if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix);
   fprintf((__acrt_iob_func(2)), "line %d: unexpected variable type %d, in ", q->lnr, q->typ);
   tok2txt(q, (__acrt_iob_func(2)));
   show_error((__acrt_iob_func(2)), q->lnr);
   rv->rtyp = STP;
   sep[ix].T_stop++;
  }
 }
 return n;
}
static void
split(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
 Rtype a, b, c;
 if (strlen(q->s) != 1)
 { fprintf((__acrt_iob_func(2)), "error: split argument '%s' is not a single character\n", q->s);
  rv->rtyp = STP;
  return;
 }
 (void) ((!!(q->lft && q->rgt)) || (_assert("q->lft && q->rgt","cobra_prog.y",2124),0));
 eval_prog(ref_p, q->lft, &a, ix);
 eval_prog(ref_p, q->rgt, &b, ix);
 if (a.rtyp != STR)
 { fprintf((__acrt_iob_func(2)), "error: 1st arg of split is not a string\n");
  rv->rtyp = STP;
  return;
 }
 if (q->rgt->typ != 260)
 { fprintf((__acrt_iob_func(2)), "error: 2nd arg of split is not a name %d, but %d\n", 260, q->rgt->typ);
  rv->rtyp = STP;
  return;
 }
 rv->val = do_split(a.s, q->rgt->s, q->s, &c, ix);
 rv->rtyp = VAL;
}
static void
gsub(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
 Rtype a, b, c;
 int cnt = 0;
 char *p, *r;
 (void) ((!!(q->lft && q->lft->lft && q->lft->rgt && q->rgt)) || (_assert("q->lft && q->lft->lft && q->lft->rgt && q->rgt","cobra_prog.y",2152),0));
 eval_prog(ref_p, q->lft->lft, &a, ix);
 if (a.rtyp != STR || strlen(a.s) == 0)
 { fprintf((__acrt_iob_func(2)), "error: 1st arg of gsub is not a string, or empty\n");
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->lft->rgt, &b, ix);
 if (b.rtyp != STR)
 { fprintf((__acrt_iob_func(2)), "error: 2nd arg of gsub is not a string\n");
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->rgt, &c, ix);
 if (b.rtyp != STR || strlen(c.s) == 0)
 { fprintf((__acrt_iob_func(2)), "error: 3rd arg of gsub is not a string\n");
  rv->rtyp = STP;
  return;
 }
 rv->rtyp = STR;
 p = c.s;
 while ((r = strstr(p, a.s)) != ((void*)0))
 { cnt++;
  p = r + strlen(a.s);
 }
 if (cnt == 0)
 { rv->s = c.s;
  return;
 }
 rv->s = (char *) hmalloc(strlen(c.s) + cnt * (strlen(b.s) - strlen(a.s)) + 1, ix, 140);
 p = c.s;
 while (strlen(p) > 0 && (r = strstr(p, a.s)) != ((void*)0))
 { int d = *r;
  *r = '\0';
  strcat(rv->s, p);
  strcat(rv->s, b.s);
  *r = d;
  p = r + strlen(a.s);
 }
 if (strlen(p) > 0)
 { strcat(rv->s, p);
 }
}
static char *
strrstr(const char *haystack, const char *needle)
{ char *p = ((void*)0), *q;
 do { q = p;
  p = strstr(haystack, needle);
 } while (p);
 return q;
}
static void
do_common(Prim **ref_p, Lextok *q, Rtype *rv, int which, const int ix)
{ Rtype a;
 char *ptr;
 if (q->s == 0 || strlen(q->s) == 0)
 { fprintf((__acrt_iob_func(2)), "error: %s bad argument '%s'\n",
   (which == 320)?"strstr":"strrstr", q->s);
  rv->rtyp = STP;
  return;
 }
 (void) ((!!(q->lft && !q->rgt)) || (_assert("q->lft && !q->rgt","cobra_prog.y",2222),0));
 eval_prog(ref_p, q->lft, &a, ix);
 if (a.rtyp != STR)
 { fprintf((__acrt_iob_func(2)), "error: 1st arg of str[r]chr is not a string\n");
  rv->rtyp = STP;
  return;
 }
 if (which == 320)
 { ptr = strstr(a.s, q->s);
 } else
 { ptr = strrstr(a.s, q->s);
 }
 if (!ptr)
 { rv->val = 0;
 } else
 { rv->val = 1 + (int) (ptr - a.s);
 }
 rv->rtyp = VAL;
}
static void
do_strstr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
 do_common(ref_p, q, rv, 320, ix);
}
static void
do_strrstr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
 do_common(ref_p, q, rv, 321, ix);
}
static void
do_strcmp(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Rtype a, b;
 (void) ((!!(q->lft && q->rgt)) || (_assert("q->lft && q->rgt","cobra_prog.y",2260),0));
 eval_prog(ref_p, q->lft, &a, ix);
 if (a.rtyp != STR)
 { fprintf((__acrt_iob_func(2)), "error: 1st arg of strcmp is not a string\n");
  show_error((__acrt_iob_func(2)), q->lnr);
  sep[ix].T_stop++;
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->rgt, &b, ix);
 if (b.rtyp != STR)
 { fprintf((__acrt_iob_func(2)), "error: 2nd arg of strcmp is not a string\n");
  show_error((__acrt_iob_func(2)), q->lnr);
  sep[ix].T_stop++;
  rv->rtyp = STP;
  return;
 }
 rv->rtyp = VAL;
 rv->val = strcmp(a.s, b.s);
}
static void
substr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
 Rtype a, b, c;
 (void) ((!!(q->lft && q->rgt)) || (_assert("q->lft && q->rgt","cobra_prog.y",2288),0));
 (void) ((!!(q->rgt->lft && q->rgt->rgt)) || (_assert("q->rgt->lft && q->rgt->rgt","cobra_prog.y",2289),0));
 eval_prog(ref_p, q->lft, &a, ix);
 eval_prog(ref_p, q->rgt->lft, &b, ix);
 eval_prog(ref_p, q->rgt->rgt, &c, ix);
 rv->rtyp = STR;
 rv->s = "?";
 if (a.rtyp != STR)
 { fprintf((__acrt_iob_func(2)), "error: 1st arg of substr is not a string\n");
  rv->rtyp = STP;
  return;
 }
 if (b.rtyp != VAL
 || c.rtyp != VAL)
 { fprintf((__acrt_iob_func(2)), "error: 2nd or 3rd arg of substr is not a value\n");
  rv->rtyp = STP;
  return;
 }
 if (strlen(a.s) <= b.val)
 { rv->s = "";
  return;
 }
 rv->s = (char *) hmalloc((c.val+1) * sizeof(char), ix, 132);
 strncpy(rv->s, &a.s[(int) b.val], c.val);
 return;
}
static int
nr_marks_int(int a, const int ix)
{
 global_n = a;
 nr_marks_range((void *) &ix);
 return tokrange[ix]->param;
}
static char *
disambiguate(const char *s, const int ix)
{ char *m, *om;
 const char *os = s;
 if (!s || *s == '\0') { return ""; }
 om = m = (char *) hmalloc(strlen(s)+1, ix, 69);
 while (*s != '\0')
 { *m = (char) tolower((int) *s);
  switch (*s) {
  case '_':
   m--;
   break;
  case 'O':
  case 'o':
   *m = '0';
   break;
  case 'I':
  case 'l':
   *m = '1';
   break;
  case 'S':
   *m = '5';
   break;
  case 'Z':
   *m = '2';
   break;
  case 'B':
   *m = '8';
   break;
  case 'r':
   if (*(s+1) == 'n')
   { *m = 'm';
    s++;
   }
   break;
  default:
   break;
  }
  m++;
  s++;
 }
 *m = '\0';
 if (verbose)
 { printf("disambiguate: '%s' -> '%s'\n", os, om);
 }
 return om;
}
static void
print_args(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ FILE *tfd = (track_fd) ? track_fd : (__acrt_iob_func(1));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",2384),0));
 if (!q)
 { return;
 }
 switch (q->typ) {
 case 270:
  print_args(ref_p, q->lft, rv, ix);
  print_args(ref_p, q->rgt, rv, ix);
  return;
 case 331:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "marks", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = nr_marks_int((int) rv->val, ix);
  fprintf(tfd, "%d", (int) rv->val);
  return;
 case 311:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "toint", "rv->rtyp == STR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = (float) round(atof(rv->s));
  fprintf(tfd, "%d", (int) rv->val);
  return;
 case 312:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "tofloat", "rv->rtyp == STR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = (float) atof(rv->s);
  fprintf(tfd, "%f", rv->val);
  return;
 case 279:
  fprintf(tfd, "%d", q->rgt?array_sz(q->rgt->s, ix):0);
  return;
 case 355:
  { Var_nm *n = get_var(ref_p, q->rgt, rv, ix);
    if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "disambiguate", "rv->rtyp == STR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    fprintf(tfd, "%s", disambiguate((char *) n->s, ix));
  }
  return;
 case 280:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "retrieve", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  fprintf(tfd, "%s", array_ix(q->rgt->s, (int) rv->val, ix));
  return;
 case 309:
  substr(ref_p, q, rv, ix);
  fprintf(tfd, "%s", rv->s);
  return;
 case 313:
  split(ref_p, q, rv, ix);
  fprintf(tfd, "%s", rv->s);
  return;
 case 310:
  gsub(ref_p, q, rv, ix);
  fprintf(tfd, "%s", rv->s);
  return;
 case 320:
  do_strstr(ref_p, q, rv, ix);
  fprintf(tfd, "%d", (int) rv->val);
  return;
 case 321:
  do_strrstr(ref_p, q, rv, ix);
  fprintf(tfd, "%d", (int) rv->val);
  return;
 case 319:
  do_strcmp(ref_p, q, rv, ix);
  fprintf(tfd, "%d", (int) rv->val);
  return;
 case 318:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "strlen", "rv->rtyp == STR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->rtyp = VAL;
  rv->val = (int) strlen(rv->s);
  break;
 case 260:
  if (q->rgt)
  { eval_prog(ref_p, q->rgt, rv, ix);
  } else
  { eval_prog(ref_p, q, rv, ix);
  }
  break;
 default:
  eval_prog(ref_p, q, rv, ix);
  break;
 }
 switch (rv->rtyp) {
 case VAL:
  if (((int) rv->val) == rv->val)
  { fprintf(tfd, "%d", (int) rv->val);
  } else
  { fprintf(tfd, "%.2f", rv->val);
  }
  break;
 case PTR:
  fprintf(tfd, "%p", (void *) rv->ptr);
  break;
 case STR:
  if (rv->s && strchr(rv->s, '\\'))
  { char *s;
    if (rv->s[1] == '\0')
    { fprintf(tfd, "\\");
    } else
    { int in_single = 0;
   int in_double = 0;
   for (s = rv->s; *s != '\0'; s++)
     { if (s == rv->s
    || *(s-1) != '\\')
    { if (*s == '"')
     { in_double = 1 - in_double;
     } else if (*s == '\'')
     { in_single = 1 - in_single;
    } }
    if (in_single
    || in_double
    || *s != '\\'
    || *(s+1) == '\\')
    { fprintf(tfd, "%c", *s);
     if (*s == '\\')
     { s++;
     }
    } } }
  } else
  { fprintf(tfd, "%s", rv->s);
  }
  break;
 default:
  break;
 }
}
static int
format_string(Lextok *q)
{ char *s;
 while (q && q->typ == 270)
 { q = q->lft;
 }
 if (q
 && q->typ == 259)
 for (s = q->s; *s != '\0'; s++)
 { if (*s == '%')
  { s++;
   while (isdigit((int) *s)
      || *s == '.')
   { s++;
   }
   if (*s == 'd'
   || *s == 's'
   || *s == 'f')
   { return 1;
 } } }
 return 0;
}
typedef struct ArgLst ArgLst;
struct ArgLst {
 Lextok *e;
 ArgLst *nxt;
};
static ArgLst *argfrst;
static ArgLst *arglast;
static int argcnt;
static void
addargs(Lextok *q)
{ ArgLst *n;
 if (q->typ == 270)
 { addargs(q->lft);
  addargs(q->rgt);
 } else
 { argcnt++;
  n = (ArgLst *) emalloc(sizeof(ArgLst), 150);
  n->e = q;
  if (arglast)
  { arglast->nxt = n;
   arglast = n;
  } else
  { argfrst = arglast = n;
 } }
}
static void convert2string(Prim **, Lextok *, Rtype *, const int);
static void
print_format(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ FILE *tfd = (track_fd) ? track_fd : (__acrt_iob_func(1));
 ArgLst *w;
 char *s;
 int minwidth = 0;
 int precision = 0;
 char fms[64];
 arglast = argfrst = (ArgLst *) 0;
 argcnt = 0;
 addargs(q);
 (void) ((!!(argcnt > 1 && argfrst->e && argfrst->e->typ == 259)) || (_assert("argcnt > 1 && argfrst->e && argfrst->e->typ == STRING","cobra_prog.y",2596),0));
 s = argfrst->e->s;
 w = argfrst->nxt;
 for ( ; *s != '\0'; s++)
 { if (*s == '%' && w != ((void*)0))
  { minwidth = 0;
   precision = 0;
    if (isdigit((int) *(s+1)))
   { minwidth = atoi(s+1);
    while (isdigit((int) *(s+1)))
    { s++;
   } }
   if (*(s+1) == '.')
   { s++;
    if (!isdigit((int) *(s+1)))
    { fprintf((__acrt_iob_func(2)), "error: format, unexpected '.'\n");
     show_error((__acrt_iob_func(2)), q->lnr);
     return;
    }
    precision = atoi(s+1);
    while (isdigit((int) *(s+1)))
    { s++;
   } }
   if (minwidth)
   { if (precision)
    { sprintf(fms, "%%%d.%d", minwidth, precision);
    } else
    { sprintf(fms, "%%%d", minwidth);
    }
   } else if (precision)
   { sprintf(fms, "%%.%d", precision);
   } else
   { strcpy(fms, "%");
   }
   switch (*(s+1)) {
   case 'd':
    strcat(fms, "d");
    eval_prog(ref_p, w->e, rv, ix);
    switch (rv->rtyp) {
    case VAL: fprintf(tfd, fms, (int) rv->val); break;
    case STR: fprintf(tfd, fms, (int) atoi(rv->s)); break;
    case PTR: fprintf(tfd, fms, (long) rv->ptr); break;
    default: fprintf(tfd, fms, 0); break;
    }
    s++;
    w = w->nxt;
    argcnt--;
    continue;
   case 's':
    strcat(fms, "s");
    convert2string(ref_p, w->e, rv, ix);
    fprintf(tfd, fms, rv->s);
    s++;
    w = w->nxt;
    argcnt--;
    continue;
   case 'f':
    strcat(fms, "f");
    eval_prog(ref_p, w->e, rv, ix);
    switch (rv->rtyp) {
    case VAL: fprintf(tfd, fms, (float) rv->val); break;
    case STR: fprintf(tfd, fms, (float) atof(rv->s)); break;
    case PTR: fprintf(tfd, fms, (long) rv->ptr); break;
    default: fprintf(tfd, fms, 0); break;
    }
    s++;
    w = w->nxt;
    argcnt--;
    continue;
   default:
    break;
  } }
  if (*s != '\0')
  { fprintf(tfd, "%c", *s);
  }
 }
 if (w)
 { fprintf((__acrt_iob_func(2)), "error: %d too many arguments for format\n", argcnt-1);
  show_error((__acrt_iob_func(2)), q->lnr);
 }
}
static void
push_context(Lextok *ent, Lextok *out, int ix, int n)
{ Block *b;
 if (0 && sep[ix].P_debug == 2)
 { printf("Push(%d:%d) N%d N%d\n", ix, n,
   ent?ent->tag:-1,
   out?out->tag:-1);
 }
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",2697),0));
 if (b_free[ix])
 { b = b_free[ix];
  b_free[ix] = b->nxt;
 } else
 { if (Ncore != 1)
  { b = (Block *) hmalloc(sizeof(Block), ix, 133);
  } else
  { b = (Block *) emalloc(sizeof(Block), 81);
 } }
 if (ent && ent->typ == 262)
 { b->btyp = 262;
 } else
 { b->btyp = 0;
 }
 b->enter = ent;
 b->leave = out;
 b->nxt = block[ix];
 block[ix] = b;
}
static void
bfree(Block *b, int ix)
{
 (void) ((!!(b)) || (_assert("b","cobra_prog.y",2723),0));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",2724),0));
 b->nxt = b_free[ix];
 b_free[ix] = b;
}
static Block *
pop_context(int ix, int n)
{ Block *b;
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",2734),0));
 if (!block[ix])
 { return (Block *) 0;
 }
 b = block[ix];
 if (0 && sep[ix].P_debug == 2)
 { printf("	Pop(%d:%d) N%d N%d", ix, n,
   b->enter?b->enter->tag:-1,
   b->leave?b->leave->tag:-1);
  if (b->btyp == 265)
  { printf(" <while>");
  }
  printf("\n");
 }
 block[ix] = block[ix]->nxt;
 return b;
}
static void
str2val(Rtype *rv)
{
 if (rv->rtyp == STR
 && isdigit((uchar) rv->s[0]))
 { rv->rtyp = VAL;
  rv->val = atof(rv->s);
 } else if (!rv->rtyp)
 { rv->rtyp = VAL;
  rv->val = 0;
 }
}
static void
val2str(Rtype *rv, const int ix)
{ int aw = 64;
 if (rv->rtyp == VAL)
 { if (rv->val >= 0 && rv->val <= 9)
  if (((int) rv->val) == rv->val)
  { rv->s = nr_tbl[(int) rv->val];
   rv->rtyp = STR;
                        return;
                }
                if (rv->val >= 0)
                { if (rv->val < 1000)
                        { aw = 4;
                        } else if (rv->val < 10000000)
                        { aw = 8;
                } }
  if (((int) rv->val) == rv->val)
  { rv->s = (char *) hmalloc(aw, ix, 135);
   snprintf(rv->s, aw, "%d", (int) rv->val);
  } else
  { aw += 8;
   rv->s = (char *) hmalloc(aw, ix, 135);
   snprintf(rv->s, aw, "%f", rv->val);
  }
 } else if (!rv->rtyp)
 { rv->s = "";
 }
 rv->rtyp = STR;
}
typedef struct R_S R_S;
struct R_S {
 char *s;
 R_S *nxt;
};
static R_S *r_str[4096];
static R_S *r_free;
static void
plus(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Rtype tmp;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",2846),0));
 eval_prog(ref_p, q->lft, &tmp, ix);
 eval_prog(ref_p, q->rgt, rv, ix);
 if (tmp.rtyp == STP
 || rv->rtyp == STP)
 { return;
 }
 if (!tmp.rtyp)
 { tmp.rtyp = VAL;
  tmp.val = 0;
 }
 if (!rv->rtyp)
 { rv->rtyp = VAL;
  rv->val = 0;
 }
 if (tmp.rtyp == VAL
 && rv->rtyp == STR)
 { str2val(rv);
 } else if (tmp.rtyp == STR
 && rv->rtyp == VAL)
 { val2str(rv, ix);
 }
 if (!(tmp.rtyp == rv->rtyp)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "plus1", "tmp.rtyp == rv->rtyp"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (!(tmp.rtyp == VAL || tmp.rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "plus2", "tmp.rtyp == VAL || tmp.rtyp == STR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (tmp.rtyp == VAL)
 { rv->val = tmp.val + rv->val;
 } else if (tmp.rtyp == STR)
 { int n = strlen(tmp.s) + strlen(rv->s) + 1;
  char *s;
  if (n < 4096 && r_str[n] != ((void*)0))
  { R_S *r_p = r_str[n];
   s = r_str[n]->s;
   (void) ((!!(strlen(s) == n-1)) || (_assert("strlen(s) == n-1","cobra_prog.y",2884),0));
   r_str[n] = r_str[n]->nxt;
   r_p->nxt = r_free;
   r_free = r_p;
  } else
  { s = (char *) hmalloc(n, ix, 134);
  }
  snprintf(s, n, "%s%s", tmp.s, rv->s);
  rv->s = s;
 } else
 { fprintf((__acrt_iob_func(2)), "line %d: error: invalid addition attempt\n", q->lnr);
  rv->rtyp = STP;
  sep[ix].T_stop++;
 }
}
static void
Binexp(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Rtype tmp;
 eval_prog(ref_p, q->lft, &tmp, ix);
 if (tmp.rtyp == STP) { return; }
 str2val(&tmp);
 if (tmp.rtyp != VAL)
 { printf("%d Binexp='	lft: ", q->lnr);
  tok2txt(q->lft, (__acrt_iob_func(1)));
  printf(" 	'**'	rgt: ");
  tok2txt(q->rgt, (__acrt_iob_func(1)));
 }
 if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "Binexp", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 eval_prog(ref_p, q->rgt, rv, ix);
 if (rv->rtyp == STP) { return; }
 str2val(rv);
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "Binexp", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 rv->val = (float) pow( (double) tmp.val, (double) rv->val);
}
static void
match_anywhere(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{ char *y;
 if (q->rgt->typ == 260)
 { rv->val = 0;
  y = p?p->txt:"";
  while ((y = strstr(y, q->rgt->s)) != ((void*)0))
  { rv->val++;
   y++;
  }
  return;
 }
 eval_prog(ref_p, q->rgt, rv, ix);
 switch (rv->rtyp) {
 case STR:
  rv->rtyp = VAL;
  rv->val = 0;
  y = p?p->txt:"";
  while ((y = strstr(y, rv->s)) != ((void*)0))
  { rv->val++;
   y++;
  }
  break;
 case VAL:
  rv->val = ~((int)(rv->val));
  break;
 default:
  (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3022),0));
    printf("bad arg to ~, saw: ");
  tok2txt(q->rgt, (__acrt_iob_func(1)));
  printf("\n");
  sep[ix].T_stop++;
  rv->rtyp = STP;
  break;
 }
}
static void
match_at_start(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{
 if (q->rgt->typ == 260)
 { rv->val = 0;
  if (strncmp(p?p->txt:"", q->rgt->s, strlen(q->rgt->s)) == 0)
  { rv->val = 1;
  }
  return;
 }
 eval_prog(ref_p, q->rgt, rv, ix);
 if (rv->rtyp == STR)
 { rv->rtyp = VAL;
  rv->val = 0;
  if (strncmp(p?p->txt:"", rv->s, strlen(rv->s)) == 0)
  { rv->val = 1;
  }
 } else
 { rv->rtyp = STP;
    printf("bad arg to ^, saw: ");
  tok2txt(q->rgt, (__acrt_iob_func(1)));
  printf("\n");
  (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3054),0));
  sep[ix].T_stop++;
 }
}
static void
do_and(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Rtype tmp;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3064),0));
 eval_prog(ref_p, q->lft, &tmp, ix);
 if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "lhs &&", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (!tmp.val)
 { rv->val = 0;
  return;
 }
 eval_prog(ref_p, q->rgt, rv, ix);
 if (rv->rtyp == PTR
 && rv->ptr != ((void*)0)
 && q->rgt->typ == '[')
 { rv->val = rv->ptr->mark;
  rv->rtyp = VAL;
 }
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs &&", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
}
static void
do_or(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Rtype tmp;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3086),0));
 eval_prog(ref_p, q->lft, &tmp, ix);
 if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "OR1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (tmp.val)
 { rv->val = 1;
  return;
 }
 eval_prog(ref_p, q->rgt, rv, ix);
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "OR2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
}
static void
do_incr_decr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{ Rtype tmp;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3104),0));
 if (q->lft->typ == '[')
 { if (!(q->lft->lft && (q->lft->lft->typ == 260))) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lft->lnr, "++/--", "LHS->lft && (LHS->lft->typ == NAME)"); tok2txt(q->lft->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  tmp.s = derive_string(ref_p, q->lft->rgt, ix, 0);
  tmp.rtyp = STR;
  if (q->lft->core)
  { fprintf((__acrt_iob_func(2)), "error: invalid incr/decr of %s[%s] ^ expr\n",
    q->lft->lft->s, tmp.s);
   rv->rtyp = STP;
   show_error((__acrt_iob_func(2)), q->lnr);
   return;
  }
  if (!incr_aname_el(q->lft->lft, &tmp, q->typ, rv, ix))
  { fprintf((__acrt_iob_func(2)), "error: unexpected array type: expected value\n");
   show_error((__acrt_iob_func(2)), q->lnr);
   rv->rtyp = STP;
  }
  return;
 }
 if (q->lft->typ != '.'
 || !q->lft->rgt
 || q->lft->rgt->typ != 287
 || q->rgt)
 { if (q->lft->typ == 260)
  { Var_nm *n;
   n = get_var(ref_p, q->lft, rv, ix);
   if (n->rtyp == 0)
   { n->rtyp = VAL;
   }
   if (n->rtyp == STR && isdigit((uchar) n->s[0]))
   { n->rtyp = VAL;
    n->v = atof(n->s);
   }
   if (n->rtyp == VAL)
   { if (q->typ == 378)
    { rv->val = n->v + 1;
    } else if (q->typ == 379)
    { rv->val = n->v - 1;
    }
    n->v = rv->val;
    return;
   }
   fprintf((__acrt_iob_func(2)), "line %d: error: invalid use of ++ or --, with lhs: ",
    q->lft->lnr);
   tok2txt(q->lft, (__acrt_iob_func(1)));
   fprintf((__acrt_iob_func(2)), "	unexpected type: ");
   what_type((__acrt_iob_func(2)), n->rtyp);
   fprintf((__acrt_iob_func(2)), "\n");
  } else
  { fprintf((__acrt_iob_func(2)), "line %d: error: invalid use of ++ or -- with lhs: ",
    q->lft->lnr);
   tok2txt(q->lft, (__acrt_iob_func(2)));
  }
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->lft, rv, ix);
 if (!rv->rtyp)
 { rv->rtyp = VAL;
  rv->val = 0;
 }
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "INCR/DECR", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (q->typ == 378)
 { rv->val++;
 } else if (q->typ == 379)
 { rv->val--;
 }
 if (q->lft->lft)
 { int oval = rv->val;
  Var_nm *n = get_var(ref_p, q->lft->lft, rv, ix);
  if (!n)
  { rv->rtyp = STP;
   return;
  }
  if (!n->rtyp)
  { rv->rtyp = n->rtyp = PTR;
  }
  if (rv->rtyp == VAL)
  { n->v = oval;
   return;
  }
  if (rv->rtyp == PTR)
  { Prim *z = n->pm;
   if (z)
   { z->mark = oval;
    return;
   }
   fprintf((__acrt_iob_func(2)), "line %d: error: incr/decr of invalid ref '%s.%s'\n",
    q->lft->lnr, q->lft->lft->s, q->lft->rgt->s);
  } else
  { fprintf((__acrt_iob_func(2)), "line %d: error: unexpected type '", q->lft->lnr);
   what_type((__acrt_iob_func(2)), rv->rtyp);
   fprintf((__acrt_iob_func(2)), "' in incr/decr '%s.%s'\n",
    q->lft->lft->s, q->lft->rgt->s);
  }
  rv->rtyp = STP;
  sep[ix].T_stop++;
  return;
 }
 if (p)
 { p->mark = rv->val;
 }
}
static void
do_assignment(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{ Rtype tmp;
 Prim *pp;
 Lextok *qq;
 Var_nm dummy;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3237),0));
 if (!q->rgt)
 { fprintf((__acrt_iob_func(2)), "line %d: error: missing rhs in assignment\n", q->lnr);
  rv->rtyp = STP;
  return;
 }
 if (!q->lft)
 { fprintf((__acrt_iob_func(2)), "line %d: error: missing lhs in assignment", q->lnr);
  rv->rtyp = STP;
  return;
 }
 if (q->lft->typ == '[')
 { if (!(q->lft->lft && (q->lft->lft->typ == 260))) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lft->lnr, "set", "LHS->lft && (LHS->lft->typ == NAME)"); tok2txt(q->lft->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  (void) ((!!(q->rgt)) || (_assert("RHS","cobra_prog.y",3252),0));
  eval_prog(ref_p, q->rgt, rv, ix);
  tmp.s = derive_string(ref_p, q->lft->rgt, ix, 0);
  tmp.rtyp = STR;
  if (q->lft->core)
  { fprintf((__acrt_iob_func(2)), "error: invalid assignment to %s[%s] ^ expr\n",
    q->lft->lft->s, tmp.s);
   rv->rtyp = STP;
   show_error((__acrt_iob_func(2)), q->lnr);
   return;
  }
  if (sep[ix].Verbose>2)
  {
   fprintf((__acrt_iob_func(2)), "type %d val %f %s[%s]\n",
    rv->rtyp, rv->val, q->lft->lft->s, tmp.s);
  }
  set_aname(q->lft->lft, &tmp, rv, ix);
  return;
 }
 if (q->lft->typ == 260)
 { eval_prog(ref_p, q->rgt, rv, ix);
  set_var(q->lft, rv, ix);
  return;
 }
 if (q->lft->typ != '.' || (q->lft->lft && !q->lft->rgt))
 { printf("%d: bad lhs in assignment, expecting [name].[mark], saw: ",
   q->lnr);
  tok2txt(q->lft, (__acrt_iob_func(1)));
  rv->rtyp = STP;
  return;
 }
 if (q->lft->rgt)
 { if (q->lft->rgt->typ == 306
  || q->lft->rgt->typ == 307
  || q->lft->rgt->typ == 291)
  { eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs = (a)", "rv->rtyp == STR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   if (q->lft->lft)
   { Var_nm *n;
    switch (q->lft->lft->typ) {
    case 278:
    case 277:
    case 304:
    case 305:
     eval_prog(ref_p, q->lft->lft, rv, ix);
     if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lft->lnr, "special", "rv->rtyp == PTR"); tok2txt(q->lft->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
     n = &dummy;
     n->pm = rv->ptr;
     break;
    default:
     n = get_var(ref_p, q->lft->lft, rv, ix);
     break;
    }
    if (rv->rtyp == 0)
    { rv->rtyp = PTR;
    }
    if (rv->rtyp == PTR)
    { switch (q->lft->rgt->typ) {
     case 306:
      n->pm->txt = rv->s;
      n->pm->len = strlen(rv->s);
      break;
     case 307:
      n->pm->typ = rv->s;
      break;
     case 291:
      n->pm->fnm = rv->s;
      break;
     }
     return;
    }
    fprintf((__acrt_iob_func(2)), "line %d: error: unexpected type '", q->lft->lnr);
    what_type((__acrt_iob_func(2)), rv->rtyp);
    fprintf((__acrt_iob_func(2)), "' (%d) in assignment to '%s.%s'\n",
     rv->rtyp, q->lft->lft->s, q->lft->rgt->s);
    show_error((__acrt_iob_func(2)), q->lft->lnr);
   } else if (p)
   { switch (q->lft->rgt->typ) {
    case 306:
     p->txt = rv->s;
     p->len = strlen(rv->s);
     break;
    case 307:
     p->typ = rv->s;
     break;
    case 291:
     p->fnm = rv->s;
     break;
   } }
   return;
   }
  if (q->lft->rgt->typ == 295
  || q->lft->rgt->typ == 299
  || q->lft->rgt->typ == 298
  || q->lft->rgt->typ == 300)
  { Var_nm *n;
   eval_prog(ref_p, q->rgt, rv, ix);
   if (rv->rtyp != PTR)
   { fprintf((__acrt_iob_func(2)), "line %d: bad rhs in asgn (type %d), saw ", q->rgt->lnr, rv->rtyp);
    tok2txt(q->rgt, (__acrt_iob_func(2)));
    rv->rtyp = STP;
    show_error((__acrt_iob_func(2)), q->rgt->lnr);
    return;
   }
   if (!q->lft->lft)
   { n = &dummy;
    n->pm = p;
   } else
   { n = get_var(ref_p, q->lft->lft, &tmp, ix);
    if (!n->rtyp)
    { n->rtyp = PTR;
    }
    if (n->rtyp != PTR || !n->pm)
    { fprintf((__acrt_iob_func(2)), "line %d: error: type error in assignment to %s '",
      q->lft->lnr, n->nm);
     what_type((__acrt_iob_func(2)), n->rtyp);
     fprintf((__acrt_iob_func(2)), "' in '%s.%s'\n", q->lft->lft->s, q->lft->rgt->s);
     rv->rtyp = STP;
     return;
   } }
   switch (q->lft->rgt->typ) {
   case 295:
    n->pm->bound = rv->ptr;
    break;
   case 299:
    n->pm->prv = rv->ptr;
    break;
   case 298:
    n->pm->nxt = rv->ptr;
    break;
   case 300:
    n->pm->jmp = rv->ptr;
    break;
   }
   return;
  }
  pp = p;
  qq = q->lft->rgt;
  if (q->lft->typ == '.'
  && q->lft->lft
  && q->lft->lft->typ == 260)
  { Var_nm *vn;
   vn = get_var(ref_p, q->lft->lft, rv, ix);
   if (!vn)
   { fprintf((__acrt_iob_func(2)), "error: no such variable\n");
    __zibra_goto("bad");
   }
   if (vn->rtyp != PTR)
   { fprintf((__acrt_iob_func(2)), "error: wrong variable type of %s (saw %d, expecting token ref %d)\n",
     vn->nm, vn->rtyp, PTR);
    __zibra_goto("bad");
   }
   pp = (Prim *) vn->pm;
  }
__zibra_label("more");
  if (qq->typ == '.' && pp)
  { if (qq->lft)
   { switch (qq->lft->typ) {
    case 300: pp = pp->jmp; break;
    case 295: pp = pp->bound; break;
    case 298: pp = pp->nxt; break;
    case 299: pp = pp->prv; break;
    default:
__zibra_label("bad"); fprintf((__acrt_iob_func(2)), "error: bad dot chain on lhs of asgn\n");
     show_error((__acrt_iob_func(2)), qq->lnr);
     rv->rtyp = STP;
     return;
   } }
   if (!pp)
   { fprintf((__acrt_iob_func(2)), "error: pp\n");
    __zibra_goto("bad");
   }
   if (qq->rgt->typ == '.')
   { qq = qq->rgt;
    __zibra_goto("more");
   }
   eval_prog(ref_p, q->rgt, rv, ix);
   switch (qq->rgt->typ) {
   case 291: case 307: case 306:
    if (rv->rtyp != STR)
    { fprintf((__acrt_iob_func(2)), "error: type of rhs should be string\n");
     __zibra_goto("bad");
    }
    break;
   case 289: case 288: case 287: case 286:
   case 285: case 283: case 284:
    if (rv->rtyp != VAL)
    { fprintf((__acrt_iob_func(2)), "error: type of rhs should be integer\n");
     __zibra_goto("bad");
    }
    break;
   case 300: case 295: case 298: case 299:
    if (rv->rtyp != PTR)
    { fprintf((__acrt_iob_func(2)), "error: type of rhs should be token ref\n");
     __zibra_goto("bad");
    }
    break;
   }
   switch (qq->rgt->typ) {
   case 291: pp->fnm = rv->s; break;
   case 307: pp->typ = rv->s; break;
   case 306: pp->txt = rv->s; break;
   case 289: pp->lnr = rv->val; break;
   case 288: pp->seq = rv->val; break;
   case 287: pp->mark = rv->val; break;
   case 285: pp->curly = rv->val; break;
   case 283: pp->round = rv->val; break;
   case 284: pp->bracket = rv->val; break;
   case 286: pp->len = rv->val; break;
   case 300: pp->jmp = rv->ptr; break;
   case 295: pp->bound = rv->ptr; break;
   case 298: pp->nxt = rv->ptr; break;
   case 299: pp->prv = rv->ptr; break;
   default: fprintf((__acrt_iob_func(2)), "error: unexpected type %d\n", qq->rgt->typ);
     __zibra_goto("bad");
   }
   return;
  }
  if (q->lft->rgt->typ != 287
  && q->lft->rgt->typ != 286
  && q->lft->rgt->typ != 283
  && q->lft->rgt->typ != 285
  && q->lft->rgt->typ != 284
  && q->lft->rgt->typ != 289
  && q->lft->rgt->typ != 288)
  { fprintf((__acrt_iob_func(2)), "line %d: error: bad lhs in asgn, saw: .",q->lft->lnr);
   tok2txt(q->lft->rgt, (__acrt_iob_func(2)));
   show_error((__acrt_iob_func(2)), q->lft->lnr);
   rv->rtyp = STP;
   return;
  }
  eval_prog(ref_p, q->rgt, rv, ix);
  if (rv->rtyp == STR && isdigit((uchar) rv->s[0]))
  { rv->rtyp = VAL;
   rv->val = atof(rv->s);
  } else if (rv->rtyp != VAL)
  { printf("token: '%s'\n", rv->s);
  }
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs = (2)", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  if (q->lft->lft)
  { Var_nm *n = get_var(ref_p, q->lft->lft, &tmp, ix);
   if (!n)
   { rv->rtyp = STP;
    return;
   }
   if (!n->rtyp)
   { n->rtyp = PTR;
   }
   if (!n->pm)
   { n->pm = (Prim *) hmalloc(sizeof(Prim), ix, 135);
    n->pm->fnm = n->pm->txt = n->pm->typ = "";
    n->pm->len = 0;
    n->pm->seq = -1;
   }
   if (n->rtyp == PTR)
   { switch (q->lft->rgt->typ) {
    case 287:
     n->pm->mark = rv->val;
     break;
    case 288:
     n->pm->seq = rv->val;
     break;
    case 286:
     n->pm->len = rv->val;
     break;
    case 283:
     n->pm->round = rv->val;
     break;
    case 285:
     n->pm->curly = rv->val;
     break;
    case 284:
     n->pm->bracket = rv->val;
     break;
    case 289:
     n->pm->lnr = rv->val;
     break;
    }
    return;
   }
   if (n->rtyp != VAL)
   { fprintf((__acrt_iob_func(2)), "line %d: error: type error in assignment to %s '",
     q->lft->lnr, n->nm);
    what_type((__acrt_iob_func(2)), tmp.rtyp);
    fprintf((__acrt_iob_func(2)), "' in '%s.%s'\n", q->lft->lft->s, q->lft->rgt->s);
    rv->rtyp = STP;
    return;
   }
   switch (n->rtyp) {
   case VAL:
    n->v = rv->val;
    break;
   case STP:
   case PRCD:
    break;
   case STR:
   case PTR:
   default:
    fprintf((__acrt_iob_func(2)), "cannot happen, unknown type in assignment\n");
    rv->rtyp = STP;
    break;
   }
  } else if (p)
  { switch (q->lft->rgt->typ) {
   case 287:
    p->mark = rv->val;
    break;
   case 289:
    p->lnr = rv->val;
    break;
   case 288:
    p->seq = rv->val;
    break;
   case 286:
    p->len = rv->val;
    break;
   case 283:
    p->round = rv->val;
    break;
   case 285:
    p->curly = rv->val;
    break;
   case 284:
    p->bracket = rv->val;
    break;
   default:
    printf("cannot happen -- unknown typ in assign\n");
    break;
  } }
  return;
 }
 eval_prog(ref_p, q->rgt, rv, ix);
 if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs = (3)", "rv->rtyp == PTR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (!(*ref_p) || !rv->ptr)
 { if (p == tokrange[ix]->upto
  && q->rgt->typ == '.'
  && q->rgt->rgt->typ == 298)
  {
   return;
  }
  if (p == tokrange[ix]->from
  && q->rgt->typ == '.'
  && q->rgt->rgt->typ == 299)
  {
   return;
  }
  sep[ix].T_stop++;
  rv->rtyp = STP;
 } else
 { *ref_p = rv->ptr;
 }
}
static void
get_field(Prim *p, Lextok *q, Rtype *rv)
{
 (void) ((!!(q != ((void*)0))) || (_assert("q != NULL","cobra_prog.y",3658),0));
 if (q->typ == '.'
 && q->lft == ((void*)0)
 && q->rgt != ((void*)0))
 { q = q->rgt;
 }
 switch (q->typ) {
 case 291: rv->rtyp = STR; rv->s = p?p->fnm:""; break;
 case 307: rv->rtyp = STR; rv->s = p?p->typ:""; break;
 case 306: rv->rtyp = STR; rv->s = p?p->txt:""; break;
 case 289: rv->rtyp = VAL; rv->val = p?p->lnr:0; break;
 case 288: rv->rtyp = VAL; rv->val = p?p->seq:0; break;
 case 287: rv->rtyp = VAL; rv->val = p?p->mark:0; break;
 case 285: rv->rtyp = VAL; rv->val = p?p->curly:0; break;
 case 283: rv->rtyp = VAL; rv->val = p?p->round:0; break;
 case 284: rv->rtyp = VAL; rv->val = p?p->bracket:0; break;
 case 286: rv->rtyp = VAL; rv->val = p?p->len:0; break;
 case 292: rv->rtyp = STR; rv->s = fct_which(p); break;
 case 300: rv->rtyp = PTR; rv->ptr = p?p->jmp:p; break;
 case 295: rv->rtyp = PTR; rv->ptr = p?p->bound:p; break;
 case 296: rv->rtyp = PTR; rv->ptr = p?p->mbnd[0]:p; break;
 case 297: rv->rtyp = PTR; rv->ptr = p?p->mbnd[1]:p; break;
 case 298: rv->rtyp = PTR; rv->ptr = p?p->nxt:p; break;
 case 299: rv->rtyp = PTR; rv->ptr = p?p->prv:p; break;
 default:
       rv->rtyp = STP;
       fprintf((__acrt_iob_func(2)), "error: bad dot chain, saw type %d (%p)\n", q->typ, (void *) q->lft);
       show_error((__acrt_iob_func(2)), q->lnr);
       break;
 }
}
static void
do_dot(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{
 if (!q->lft && !q->rgt)
 { rv->rtyp = PTR;
  rv->ptr = p;
 } else if (!q->lft)
 { eval_prog(ref_p, q->rgt, rv, ix);
 } else
 { Var_nm *n = 0, dummy;
  (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3707),0));
  if (q->rgt->typ == '.')
  { if (q->lft->typ != 260)
   { fprintf((__acrt_iob_func(2)), "error: bad dot-chain, saw type %d\n", q->lft->typ);
    rv->rtyp = STP;
    return;
   }
   n = get_var(ref_p, q->lft, rv, ix);
   if (n->rtyp != PTR)
   { if (0)
    { fprintf((__acrt_iob_func(2)), "%s returns non-ptr, type %d\n",
      q->lft->s, n->rtyp);
    }
__zibra_label("fallback"); rv->rtyp = VAL;
    rv->val = 0;
    return;
   }
   p = (Prim *) n->pm;
   q = q->rgt;
   if (!q->rgt)
   { fprintf((__acrt_iob_func(2)), "error: cannot happen: no field spec\n");
    rv->rtyp = STP;
    return;
   }
__zibra_label("again"); if (q->typ == '.')
   { if (!q->lft)
    { get_field(p, q->rgt, rv);
     return;
    }
    get_field(p, q->lft, rv);
    if (rv->rtyp != PTR)
    { if (0)
     { fprintf((__acrt_iob_func(2)), "%s returns non-ptr (typ %d)\n",
       q->lft->s, rv->rtyp);
     }
     __zibra_goto("fallback");
    }
    p = rv->ptr;
    q = q->rgt;
    if (q->typ != '.')
    { get_field(p, q, rv);
     return;
    }
    __zibra_goto("again");
   }
   get_field(p, q, rv);
   return;
  } else
  { switch (q->lft->typ) {
   case 278:
   case 277:
   case 304:
   case 305:
    eval_prog(ref_p, q->lft, rv, ix);
    if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "dodot", "rv->rtyp == PTR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    n = &dummy;
    n->pm = rv->ptr;
    break;
   case '.':
    eval_prog(ref_p, q->lft, rv, ix);
    if (rv->rtyp == PTR)
    { n = &dummy;
     n->pm = rv->ptr;
    }
    break;
   default:
    n = get_var(ref_p, q->lft, rv, ix);
    break;
  } }
  if (!n)
  { return;
  }
  switch (rv->rtyp) {
  case VAL:
   (void) ((!!(n != ((void*)0))) || (_assert("n != NULL","cobra_prog.y",3788),0));
   rv->val = n->v;
   break;
  case STR:
   rv->s = (char *) n->s;
   break;
  case PTR:
   rv->ptr = n->pm;
   if (rv->ptr)
   { Prim *z = n->pm;
    eval_prog(&z, q->rgt, rv, ix);
    break;
   }
   rv->val = 0;
   rv->rtyp = VAL;
   break;
  default:
   break;
 } }
}
static void
doindent(void)
{ int i;
 for (i = 0; i < nest; i++)
 { printf("  ");
 }
}
static void
convert2string(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
 (void) ((!!(q->typ != ',')) || (_assert("q->typ != ','","cobra_prog.y",3820),0));
 eval_prog(ref_p, q, rv, ix);
 switch (rv->rtyp) {
 case STR:
  return;
 case PTR:
  rv->val = rv->ptr->seq;
  rv->rtyp = VAL;
 case VAL:
  val2str(rv, ix);
  return;
 case STP:
 case PRCD:
 default:
  fprintf((__acrt_iob_func(2)), "line %d: error: unexpected type of index (%d)\n",
   q->lnr, rv->rtyp);
  (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3839),0));
  sep[ix].T_stop++;
  rv->s = "?";
  break;
 }
 rv->rtyp = STR;
}
char *
derive_string(Prim **ref_p, Lextok *q, const int ix, const char *usethis)
{ Rtype tmp;
 char *s, *t, *r;
 int n;
 memset(&tmp, 0, sizeof(Rtype));
 if (q->typ != ',')
 { convert2string(ref_p, q, &tmp, ix);
  if (usethis && strlen(tmp.s) < 512)
  { r = (char *) usethis;
  } else
  { if (tmp.rtyp == VAL)
   { r = tmp.s;
   } else
   { r = (char *) hmalloc(strlen(tmp.s) + 1, ix, 137);
  } }
  strcpy(r, tmp.s);
 } else
 { s = derive_string(ref_p, q->rgt, ix, 0);
  t = derive_string(ref_p, q->lft, ix, 0);
  if (strlen(t) == 0) { printf("%s:%d: OH NO!!, unexpected error\n", (*ref_p)->fnm, (*ref_p)->lnr); }
  n = strlen(t)+strlen(s)+2;
  r = (char *) hmalloc(n, ix, 138);
  snprintf(r, n, "%s,%s", t, s);
 }
 return r;
}
static int ncommas;
static void
count_commas(Lextok *p)
{
 if (!p)
 { return;
 }
 if (p->typ == ',')
 { ncommas++;
 }
 count_commas(p->rgt);
 count_commas(p->lft);
}
static int
bad_param_counts(const char *s, Lextok *f, Lextok *a, int ix)
{ int nf, na;
 lock_print(ix);
  ncommas = 0;
  count_commas(f);
  nf = ncommas;
  ncommas = 0;
  count_commas(a);
  na = ncommas;
 unlock_print(ix);
 if (na != nf)
 { fprintf((__acrt_iob_func(2)), "error: too %s parameters in fct call of %s()\n",
   (na>nf)?"many":"few", s);
  show_error((__acrt_iob_func(2)), a->lnr);
 }
 return (na != nf);
}
static void
cpush(Prim **ref_p, const char *s, Lextok *formals, Lextok *actuals, Lextok *ra, const int ix)
{ Cstack *cframe;
 static int warned = 0;
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3925),0));
 for (cframe = cstack[ix]; cframe; cframe = cframe->nxt)
 { if (strcmp(cframe->nm, s) == 0)
  { if (!warned && sep[ix].Verbose>1)
   { printf("line %d: warning: recursive call of %s()\n",
     actuals?actuals->lnr:0, s);
    warned = 1;
   }
   break;
 } }
 if (Cdepth[ix] >= 512)
 { fprintf((__acrt_iob_func(2)), "error: max stackdepth of %d exceeded\n", 512);
__zibra_label("giveup"); sep[ix].T_stop++;
  return;
 }
 if (c_free[ix])
 { cframe = c_free[ix];
  c_free[ix] = c_free[ix]->nxt;
 } else
 { cframe = (Cstack *) hmalloc(sizeof(Cstack), ix, 139);
 }
 if (bad_param_counts(s, formals, actuals, ix))
 { __zibra_goto("giveup");
 }
 cframe->nm = s;
 cframe->ra = ra;
 cframe->formals = formals;
 cframe->actuals = actuals;
 cframe->nxt = cstack[ix];
 cstack[ix] = cframe;
 Cdepth[ix]++;
 set_actuals(ref_p, s, formals, actuals, ix);
}
static Lextok *
cpop(const char *s, const int ix)
{ Cstack *c;
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3967),0));
 if (cstack[ix] && (!s || strcmp(cstack[ix]->nm, s) == 0))
 { c = cstack[ix];
  cstack[ix] = cstack[ix]->nxt;
  c->nxt = c_free[ix];
  c_free[ix] = c;
  Cdepth[ix]--;
  rm_aname("", 0, ix);
  return c->ra;
 }
 fprintf((__acrt_iob_func(2)), "error(%d): cannot happen: POP %s fails\n", ix, s?s:"");
 return 0;
}
static void
unwind_stack(const int ix)
{
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",3984),0));
 while (cstack[ix])
 { (void) cpop(0, ix);
 }
}
static int
ref_at_type(Prim *p, const char *s)
{
 if (strcmp(s, "no") == 0)
 { return inverse;
 }
 if (strcmp(s, "ir") == 0)
 { return inside_range;
 }
 if (strcmp(s, "and") == 0)
 { return and_mode;
 }
 if (strcmp(s, "top") == 0)
 { return top_only;
 }
 if (strcmp(s, "up") == 0)
 { return top_up;
 }
 if (!p)
 { return 0;
 }
 if (strcmp(s, "const") == 0)
 { return (strncmp(p->typ, "const", 5) == 0);
 }
 return (strcmp(p->typ, s) == 0);
}
static int
prog_regstart(const char *s)
{ REX *r;
 int n;
 if (re_free)
 { r = re_free;
  re_free = r->nxt;
 } else
 { r = (REX *) emalloc(sizeof(REX), 82);
  r->rexpr = (regex_t *) emalloc(sizeof(regex_t), 82);
 }
 n = regcomp(r->rexpr, s, 8|1);
 if (n != 0)
 { char ebuf[64];
  regerror(n, r->rexpr, ebuf, sizeof(ebuf));
  printf("%s\n", ebuf);
  return 0;
 }
 r->s = (char *) emalloc(strlen(s)+1, 82);
 strcpy(r->s, s);
 r->nxt = re_lst;
 re_lst = r;
 return 1;
}
static int
prog_regmatch(const char *q, const char *s)
{ REX *t;
 for (t = re_lst; t; t = t->nxt)
 { if (strcmp(t->s, s) == 0)
  { break;
 } }
 if (!t)
 { if (!prog_regstart(s))
  { return 0;
  }
  t = re_lst;
 }
 return (regexec(t->rexpr, q, 0,0,0) == 0);
}
static char *
set_pre(Prim **ref_p, Lextok *t, int ix, int txt)
{ Prim *w = *ref_p;
 Rtype tmp;
 char *s;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(t->rgt && t->rgt->typ == 259)) || (_assert("t->rgt && t->rgt->typ == STRING","cobra_prog.y",4083),0));
 if (!t->lft)
 { if (!w)
  { return "";
  }
  return txt?w->txt:w->typ;
 }
 eval_prog(ref_p, t->lft, &tmp, ix);
 (void) ((!!(tmp.rtyp == STR)) || (_assert("tmp.rtyp == STR","cobra_prog.y",4091),0));
 s = (char *) hmalloc(strlen(tmp.s)+1, ix, 140);
 strcpy(s, tmp.s);
 return s;
}
static int
re_matches(Prim **ref_p, Lextok *t, int cid)
{ Rtype rr;
 char *v;
 char *s;
 int isre = 0;
 int istxt = 1;
 int rv;
 if (t->rgt->typ != 259)
 { static Lextok nt, tt;
  eval_prog(ref_p, t->rgt, &rr, cid);
  if (rr.rtyp != STR)
  { fprintf((__acrt_iob_func(2)), "match: 2nd arg must be a string\n");
   return 0;
  }
  tt.lft = t->lft;
  tt.rgt = &nt;
  nt.typ = 259;
  nt.s = rr.s;
  t = &tt;
 }
 s = t->rgt->s;
 if (*s == '\\')
 { s++;
 } else if (*s == '/')
 { s++;
  isre++;
 } else if (*s == '@')
 { s++;
  istxt = 0;
 }
 do_lock(cid, 7);
 v = set_pre(ref_p, t, cid, istxt);
 if (isre)
 { rv = prog_regmatch(v, s);
 } else
 { if (!istxt
  && strcmp(v, "const") == 0)
  { rv = (strncmp(v, "const", 5) == 0);
  } else
  { rv = (strcmp(v, s) == 0);
 } }
 do_unlock(cid, 7);
 return rv;
}
static int
sum_var(const char *s)
{ Var_nm *n;
 int i, j, sum = 0;
 ulong h2 = hash2(s);
 for (i = 0; i < Ncore; i++)
 { for (n = v_names[i]; n; n = n->nxt)
  { if (n->h2 > h2)
   { break;
   }
   if (n->h2 == h2
   && strcmp(n->nm, s) == 0)
   { j = 0;
    switch (n->rtyp) {
    case VAL:
     j = n->v;
     break;
    case STR:
     if (isdigit((uchar) n->s[0]))
     {
      j = atof(n->s);
     } else if (strlen(n->s) > 0)
     { j = 1;
     }
     break;
    case PTR:
     if (n->pm && n->pm->lnr > 0)
     { j = 1;
     }
     break;
    default:
     break;
    }
    sum += j;
 } } }
 return sum;
}
static int
do_sum(Prim **ref_p, Lextok *q, Rtype *rv, int ix)
{ char *s;
 rv->rtyp = VAL;
 if (q->typ == 260)
 { return sum_var(q->s);
 }
 if (q->typ == '[')
 { s = derive_string(ref_p, q->rgt, ix, 0);
  return array_sum_el(q->lft->s, s);
 }
 fprintf((__acrt_iob_func(2)), "%d: bad arg for sum, saw: ", q->lnr);
 tok2txt(q, (__acrt_iob_func(2)));
 show_error((__acrt_iob_func(2)), q->lnr);
 rv->rtyp = STP;
 return 0;
}
static int
save_int(int a, char *b, Rtype *rv, const int ix)
{
 if (strcmp(b, "|") == 0
 || strcmp(b, "&") == 0
 || strcmp(b, "^") == 0
 || strlen(b) == 0)
 { global_n = a;
  global_t = b;
  save_range((void *) &ix);
  return tokrange[ix]->param;
 }
 rv->rtyp = STP;
 printf("usage: save(n, \"\" or \"|\" or \"&\" or \"^\"\n");
 return 0;
}
static int
restore_int(int a, char *b, Rtype *rv, const int ix)
{ char as[32];
 sprintf(as, "%d", a);
 if (strcmp(b, "|") == 0
 || strcmp(b, "&") == 0
 || strcmp(b, "^") == 0
 || strlen(b) == 0)
 { global_n = a;
  global_t = b;
  restore_range((void *) &ix);
  return tokrange[ix]->param;
 }
 rv->rtyp = STP;
 printf("usage: restore(n, \"\" or \"|\" or \"&\" or \"^\"\n");
 return 0;
}
static void
fcts_int(const int ix)
{ Prim *z;
 int n;
 if (!flist)
 { flist = (FHtab **) emalloc(Ncore * sizeof(FHtab *), 83);
  fct_defs_range((void *) &ix);
 }
 for (n = 0; n < 512; n++)
 { z = flist[ix]->fht[n]->p;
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
void
reset_int(const int ix)
{
 (void) clear_range((void *) &ix);
}
static void
new_scalar(char *s, int ix)
{ Var_nm *g = mk_var(s, 0, ix);
 if (g)
 { if (verbose)
  { printf("global scalar %s\n", s);
  }
  g->cdepth = 0;
 } else
 { fprintf((__acrt_iob_func(2)), "error: global decl of %s failed, cpu %d\n", s, ix);
 }
}
static void
new_global(Lextok *q)
{ int i;
 if (q->typ != 260)
 { printf("new_global: unexpected type %d\n", q->typ);
  return;
 }
 for (i = 0; i < Ncore; i++)
 { if (q->rgt && q->rgt->typ == '[')
  { new_array(q->s, i);
  } else
  { new_scalar(q->s, i);
 } }
}
static void
handle_global(Lextok *t)
{
 if (!t)
 { return;
 }
 handle_global(t->lft);
 if (t->typ == ',')
 { new_global(t->rgt);
 } else if (t->typ == 260)
 { new_global(t);
 }
}
static void
bad_ref(const Var_nm *n, const Rtype *rv, const Lextok *from)
{
 if (!n)
 { fprintf((__acrt_iob_func(2)), "error: '%s' not found\n", from->s);
 } else if (rv->rtyp != PTR)
 { fprintf((__acrt_iob_func(2)), "error: '%s' bad token ref, type %d\n",
   from->s, rv->rtyp);
 }
}
static Prim *
handle_arg(Prim **ref_p, Lextok *from, Rtype *rv, const int ix)
{ Var_nm *n;
 if (!from)
 { fprintf((__acrt_iob_func(2)), "error: add/del_pattern (internal error)\n");
  return ((void*)0);
 }
 if (from->typ != 260)
 { eval_prog(ref_p, from, rv, ix);
  if (rv->rtyp == PTR)
  { return rv->ptr;
  }
  fprintf((__acrt_iob_func(2)), "error: bad add/del_pattern call\n");
  return ((void*)0);
 }
 if (from->typ != 260)
 { fprintf((__acrt_iob_func(2)), "error: bad add/del_pattern command\n");
  return ((void*)0);
 }
 n = get_var(ref_p, from, rv, ix);
 if (!n || rv->rtyp != PTR || !n->pm)
 { bad_ref(n, rv, from);
  return ((void*)0);
 }
 return n->pm;
}
static int
get_cumulative(Prim **ref_p, Lextok *q, Rtype *rv, int with_start, const int ix)
{ int cntr, nb = 0;
 ulong cumulative;
 int na, sv = 0;
 na = array_sz(q->lft->s, ix);
 if (na <= 0)
 { return 1;
 }
 if (with_start)
 { eval_prog(ref_p, q->rgt, rv, ix);
  if (rv->rtyp == STR && isdigit((int) (rv->s[0])))
  { rv->val = atoi(rv->s);
  } else if (rv->rtyp != VAL)
  { return 2;
  }
  sv = rv->val;
  nb = na-sv-1;
  rv->s = array_ix(q->lft->s, nb, ix);
  rv->rtyp = STR;
  (void) ((!!(nb >= 0 && nb < na)) || (_assert("nb >= 0 && nb < na","cobra_prog.y",4414),0));
 }
 eval_aname(ref_p, q, rv, ix);
 (void) ((!!(rv->rtyp == STR)) || (_assert("rv->rtyp == STR","cobra_prog.y",4423),0));
 cumulative = hash2_cum(rv->s, 0);
 for (cntr = 1; cntr < na; cntr++)
 { nb = (nb == 0)? na-1 : nb-1;
  rv->s = array_ix(q->lft->s, nb, ix);
  rv->rtyp = STR;
  eval_aname(ref_p, q, rv, ix);
  (void) ((!!(rv->rtyp == STR)) || (_assert("rv->rtyp == STR","cobra_prog.y",4431),0));
  cumulative = hash2_cum(rv->s, cntr);
 }
 rv->val = cumulative;
 rv->rtyp = VAL;
 return 0;
}
static void
name_to_set(Prim **ref_p, Lextok *q, Rtype *rv, int ix)
{ Var_nm *v;
 Lextok *n = q->lft;
 switch (n->typ) {
 case 259:
  rv->ptr = cp_pset(n->s, q->rgt, ix);;
  rv->rtyp = PTR;
  break;
 case 260:
  rv->ptr = cp_pset(n->s, q->rgt, ix);
  if (rv->ptr == ((void*)0))
  { v = get_var(ref_p, n, rv, ix);
   if (rv->rtyp == STR)
   { rv->ptr = cp_pset(v->s, q->rgt, ix);
   }
   if (verbose && !rv->ptr)
   { fprintf((__acrt_iob_func(2)), "warning: no such set '%s'\n", (v && v->s)?v->s:n->s);
  } }
  rv->rtyp = PTR;
  break;
 default:
  fprintf((__acrt_iob_func(2)), "error: pset arg is not a name, variable, or string'\n");
  rv->ptr = ((void*)0);
  rv->rtyp = STP;
  show_error((__acrt_iob_func(2)), q->lnr);
  unwind_stack(ix);
  sep[ix].T_stop++;
 }
}
void
set_string_type(Lextok *c, char *s)
{
 if (c)
 { c->typ = 259;
  c->s = s;
 }
}
enum tok_eval {
 eSIZE = 258,
 eNR = 259,
 eNAME = 260,
 eOR = 263,
 eAND = 264,
 eEQ = 265,
 eNE = 266,
 eGT = 267,
 eLT = 268,
 eGE = 269,
 eLE = 270,
 eUMIN = 271
};
static int
tok_prog2eval(int t)
{
 switch (t) {
 case 279: t = eSIZE; break;
 case 258: t = eNR; break;
 case 260: t = eNAME; break;
 case 363: t = eOR; break;
 case 364: t = eAND; break;
 case 368: t = eEQ; break;
 case 369: t = eNE; break;
 case 370: t = eGT; break;
 case 371: t = eLT; break;
 case 372: t = eGE; break;
 case 373: t = eLE; break;
 }
 return t;
}
static void
convert_prog2eval(Lextok *p)
{
 if (!p)
 { return;
 }
 p->typ = tok_prog2eval(p->typ);
 convert_prog2eval(p->lft);
 convert_prog2eval(p->rgt);
}
void
slice_set(Named *x, Lextok *constraint, int commandline)
{ Prim *p, *last_p = (Prim *) 0;
 if (!constraint
 || !x
 || !x->cloned)
 { return;
 }
 for (p = x->cloned; p; p = p->nxt)
 { Rtype irv;
  irv.val = 0;
  irv.rtyp = VAL;
  if (constraint->typ == 259)
  { Prim *s = p->jmp;
   Prim *e = p->bound;
   while (s->seq <= e->seq)
   { if (strcmp(s->txt, constraint->s) == 0)
    { irv.val = 1;
     break;
    }
    s = s->nxt;
   }
  } else
  { if (commandline)
   { Prim *s = p->jmp;
    Prim *e = p->bound;
    convert_prog2eval(constraint);
    while (s->seq <= e->seq)
    { irv.val = evaluate(s, constraint, 0, 0);
     if (irv.val != 0)
     { break;
     }
     s = s->nxt;
    }
   } else
   { Prim *s = p->jmp;
    Prim *e = p->bound;
    while (s->seq <= e->seq)
    { eval_prog(&s, constraint, &irv, 0);
     if (irv.val > 0)
     { break;
     }
     s = s->nxt;
  } } }
  if (irv.rtyp != VAL)
  { fprintf((__acrt_iob_func(2)), "pset %s: bad constraint\n", x->nm);
   break;
  }
  if (irv.val == 0)
  { if (!last_p)
   { x->cloned = x->cloned->nxt;
    if (x->cloned)
    { x->cloned->prv = (Prim *) 0;
    }
   } else
   { last_p->nxt = p->nxt;
    if (p->nxt)
    { p->nxt->prv = last_p;
   } }
   continue;
  }
  last_p = p;
 }
}
static void
convert_list2set(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Var_nm *lst;
 Prim *nm;
 if (!q
 || !q->lft
 || !q->rgt
 || q->rgt->typ != 259
 || q->lft->typ != 260)
 { fprintf((__acrt_iob_func(2)), "error: usage list2set listname \"setname\"\n");
  __zibra_goto("out");
 }
 lst = get_var(ref_p, q->lft, rv, ix);
 if (!lst
 || !lst->pm
 || lst->rtyp != PTR)
 { fprintf((__acrt_iob_func(2)), "error: no list '%s'\n", q->lft->s);
__zibra_label("out"); if (q)
  { show_error((__acrt_iob_func(2)), q->lnr);
  }
  rv->rtyp = 275;
  return;
 }
 for (nm = lst->pm; nm; nm = nm->nxt)
 { add_pattern(q->rgt->s, "list2set", nm->jmp, nm->bound, ix);
 }
}
static void
dot_chain(Prim *p, Lextok *q, Rtype *rv, int ix)
{ Prim *pp = (Prim *) 0;
 (void) ((!!(q->typ == '.' && q->rgt)) || (_assert("q->typ == '.' && q->rgt","cobra_prog.y",4633),0));
 if (q->lft)
 { switch (q->lft->typ) {
  case 300: pp = p?p->jmp:p; break;
  case 295: pp = p?p->bound:p; break;
  case 298: pp = p?p->nxt:p; break;
  case 299: pp = p?p->prv:p; break;
  default:
   fprintf((__acrt_iob_func(2)), "error: bad dot chain\n");
   show_error((__acrt_iob_func(2)), q->lnr);
   unwind_stack(ix);
   sep[ix].T_stop++;
   rv->rtyp = STP;
   return;
  }
  p = pp;
  if (p && q->rgt->typ == '.')
  { dot_chain(p, q->rgt, rv, ix);
   return;
  }
 }
 get_field(p, q->rgt, rv);
}
void
eval_prog(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Prim *p;
 Rtype tmp;
 memset(&tmp, 0, sizeof(Rtype));
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",4665),0));
 (void) ((!!(sep != ((void*)0))) || (_assert("sep != NULL","cobra_prog.y",4666),0));
 sep[ix].Nest++;
__zibra_label("next");
 if (!q || sep[ix].T_stop)
 { if (sep[ix].P_debug == 2)
  { nest = sep[ix].Nest;
   doindent();
   printf("--%s\n", !q?"path ends":"stopped");
  }
  sep[ix].Nest--;
  if (!rv->rtyp)
  { rv->rtyp = VAL;
   rv->val = 0;
  }
  return;
 }
 p = *ref_p;
 rv->rtyp = VAL;
 rv->val = 0;
 p_lnr = q->lnr;
 if (sep[ix].Verbose > 2)
 { lock_other(ix);
  fprintf((__acrt_iob_func(2)), "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
   ix, p->seq, p->lnr, q->typ);
  tok2txt(q, (__acrt_iob_func(1)));
  fflush((__acrt_iob_func(1)));
  unlock_other(ix);
 }
 if (sep[ix].P_debug == 2)
 { doindent();
  printf("%d | %d | %d ::%d:'%s:%d: %s:%s'\t",
   q->tag,
   q->a?q->a->tag:0,
   q->b?q->b->tag:0,
   p->seq, p->fnm, p->lnr,
   p->typ, p->txt);
  tok2txt(q, (__acrt_iob_func(1)));
 }
 switch (q->typ) {
 case 258: rv->val = q->val; break;
 case 327: rv->val = 1; break;
 case 328: rv->val = 0; break;
 case '#': rv->val = !strcmp(p?p->txt:"", q->rgt->s); break;
 case '@': rv->val = ref_at_type(p, q->rgt->s); break;
 case 315: rv->val = ix; break;
 case 316: rv->val = Ncore; break;
 case 277: rv->ptr = tokrange[ix]->from; rv->rtyp = PTR; break;
 case 278: rv->ptr = tokrange[ix]->upto; rv->rtyp = PTR; break;
 case 304: rv->ptr = prim; rv->rtyp = PTR; break;
 case 305: rv->ptr = plst; rv->rtyp = PTR; break;
 case 331:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "marks", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = nr_marks_int((int) rv->val, ix);
  break;
 case 311:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "int", "rv->rtyp == STR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  sprintf(rv->s, "%d", (int) round(atof(rv->s)));
  break;
 case 312:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "tofloat", "rv->rtyp == STR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  sprintf(rv->s, "%f", atof(rv->s));
  break;
 case 279:
  if (!(q->rgt && q->rgt->typ == 260)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "size", "q->rgt && q->rgt->typ == NAME"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = array_sz(q->rgt->s, ix);
  break;
 case 317:
  rv->val = do_sum(ref_p, q->rgt, rv, ix);
  break;
 case 280:
  if (!(q->rgt && q->rgt->typ == 260)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "retrieve", "q->rgt && q->rgt->typ == NAME"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "index2", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->rtyp = STR;
  rv->s = array_ix(q->rgt->s, (int) rv->val, ix);
  break;
 case 314:
  { Prim *a, *b;
   eval_prog(ref_p, q->lft, rv, ix);
   if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "set_range1", "rv->rtyp == PTR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   a = rv->ptr;
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "set_range2", "rv->rtyp == PTR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   b = rv->ptr;
   set_ranges(a, b, 10);
  }
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 309:
  substr(ref_p, q, rv, ix);
  break;
 case 354:
  convert_list2set(ref_p, q, rv, ix);
  break;
 case 313:
  split(ref_p, q, rv, ix);
  break;
 case 310:
  gsub(ref_p, q, rv, ix);
  break;
 case 320:
  do_strstr(ref_p, q, rv, ix);
  break;
 case 321:
  do_strrstr(ref_p, q, rv, ix);
  break;
 case 319:
  do_strcmp(ref_p, q, rv, ix);
  break;
 case 318:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "strlen", "rv->rtyp == STR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->rtyp = VAL;
  rv->val = strlen(rv->s);
  break;
 case 357:
  { char *str;
    if (!q->lft || !q->rgt)
    { fprintf((__acrt_iob_func(2)), "error: missing arg to open\n");
   __zibra_goto("error_case");
    }
    if (q->rgt->typ != 259)
    { eval_prog(ref_p, q->rgt, rv, ix);
   if (rv->rtyp != STR)
   { fprintf((__acrt_iob_func(2)), "error: args to 'open' should be strings\n");
    __zibra_goto("error_case");
   }
   str = rv->s;
    } else
    { str = q->rgt->s;
    }
    if ((q->lft->typ != 260
    && q->lft->typ != 259)
    || (strcmp(q->lft->s, "r") != 0
    && strcmp(q->lft->s, "w") != 0
    && strcmp(q->lft->s, "a") != 0))
    { fprintf((__acrt_iob_func(2)), "error: the second arg to 'open' should be r, w, or a\n");
   __zibra_goto("error_case");
    }
    rv->rtyp = PTR;
    rv->ptr = (Prim *) fopen((const char *) str, (const char *) q->lft->s);
    if (rv->ptr == ((void*)0))
    { fprintf((__acrt_iob_func(2)), "error: 'open %s %s' failed\n", str, q->lft->s);
   __zibra_goto("error_case");
    }
  }
  break;
 case 358:
  if (!q->rgt
  || q->rgt->typ != 260)
  { fprintf((__acrt_iob_func(2)), "error: arg to 'close' must be a varname\n");
   __zibra_goto("error_case");
  }
  { Var_nm *vn = get_var(ref_p, q->rgt, rv, ix);
    if (!(vn != ((void*)0))) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "close", "vn != NULL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    rv->rtyp = VAL;
    rv->val = fclose((FILE *) vn->pm);
    if (rv->val != 0)
    { fprintf((__acrt_iob_func(2)), "error: close %s failed\n", q->rgt->s);
   __zibra_goto("error_case");
  }
  }
  break;
 case 361:
  if (!q->lft)
  { fprintf((__acrt_iob_func(2)), "error: arg to 'unlink' missing\n");
   __zibra_goto("error_case");
  }
  eval_prog(ref_p, q->lft, rv, ix);
  if (rv->rtyp != STR)
  { fprintf((__acrt_iob_func(2)), "error: arg to 'unlink' must be a string\n");
   __zibra_goto("error_case");
  }
  rv->rtyp = VAL;
  rv->val = unlink((const char *) rv->s);
  break;
 case 362:
  if (!q->lft)
  { fprintf((__acrt_iob_func(2)), "error: arg to 'exec' missing\n");
   __zibra_goto("error_case");
  }
  eval_prog(ref_p, q->lft, rv, ix);
  if (rv->rtyp != STR)
  { fprintf((__acrt_iob_func(2)), "error: arg to 'exec' must be a string\n");
   __zibra_goto("error_case");
  }
  rv->rtyp = VAL;
  rv->val = system((const char *) rv->s);
  if (rv->val < 0)
  { fprintf((__acrt_iob_func(2)), "error: exec '%s' failed\n", rv->s);
   __zibra_goto("error_case");
  }
  break;
 case 360:
  if (!q->rgt
  || !q->lft
  || q->rgt->typ != 260)
  { fprintf((__acrt_iob_func(2)), "error: bad syntax 'puts' command\n");
   __zibra_goto("error_case");
  }
  { Var_nm *vn = get_var(ref_p, q->rgt, rv, ix);
    if (vn == ((void*)0) || vn->rtyp != PTR)
    { fprintf((__acrt_iob_func(2)), "error: puts bad file descriptor\n");
   __zibra_goto("error_case");
    }
    if (!(has_lock[ix] == 0)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lnr, "puts", "has_lock[ix] == 0"); tok2txt(q, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    lock_print(ix);
    has_lock[ix] = 360;
     FILE *ofd;
     ofd = track_fd;
     track_fd = (FILE *) vn->pm;
     if (format_string(q->lft))
     { print_format(ref_p, q->lft, rv, ix);
     } else
     { print_args(ref_p, q->lft, rv, ix);
     }
     track_fd = ofd;
    has_lock[ix] = 0;
    unlock_print(ix);
  }
  break;
 case 359:
  if (!q->rgt
  || !q->lft
  || q->rgt->typ != 260
  || q->lft->typ != 260)
  { fprintf((__acrt_iob_func(2)), "error: bad syntax 'gets' command\n");
   __zibra_goto("error_case");
  }
  { Var_nm *vn1 = get_var(ref_p, q->rgt, rv, ix);
    if (!(vn1 != ((void*)0))) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "gets", "vn1 != NULL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    Var_nm *vn2 = get_var(ref_p, q->lft, rv, ix);
    if (!(vn2 != ((void*)0))) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "gets", "vn2 != NULL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    if (strlen(vn2->s) < 512)
    { vn2->s = (char *) hmalloc(512, ix, 144);
    }
    vn2->rtyp = STR;
    char *tptr = fgets(vn2->s, 512, (FILE *) vn1->pm);
    if (tptr == ((void*)0))
    { strcpy(vn2->s, "EOF");
    } else
    { int nlen = strlen(vn2->s);
     if (vn2->s[nlen-1] == '\n'
   || vn2->s[nlen-1] == '\r')
   { vn2->s[nlen-1] = '\0';
    } }
    rv->rtyp = VAL;
    rv->val = 0;
  }
  break;
 case 330:
  fcts_int(ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 334:
  reset_int(ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 332:
  { int tv;
   eval_prog(ref_p, q->lft, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "save", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   tv = rv->val;
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "save", "rv->rtyp == STR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   rv->rtyp = VAL;
   rv->val = save_int(tv, rv->s, rv, ix);
  }
  break;
 case 333:
  { int tv;
   eval_prog(ref_p, q->lft, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "restore", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   tv = rv->val;
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "restore", "rv->rtyp == STR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   rv->rtyp = VAL;
   rv->val = restore_int(tv, rv->s, rv, ix);
  }
  break;
 case 303:
  rv->rtyp = VAL;
  rv->val = re_matches(ref_p, q, ix);
  break;
 case 293:
  convert2string(ref_p, q->lft, rv, ix);
  break;
 case 294:
  eval_prog(ref_p, q->lft, rv, ix);
  if (rv->rtyp != VAL)
  { if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "atoi", "rv->rtyp == STR"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   rv->rtyp = VAL;
   rv->val = atof(rv->s);
  }
  break;
 case '[':
  if (q->rgt && q->rgt->typ == ',')
  { rv->rtyp = STR;
   rv->s = derive_string(ref_p, q->rgt, ix, 0);
  } else
  { if (!(q->lft && (q->lft->typ == 260))) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, q->lft?q->lft->s:"?", "q->lft && (q->lft->typ == NAME)"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   if (!(q->rgt)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lnr, "[", "q->rgt"); tok2txt(q, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   convert2string(ref_p, q->rgt, rv, ix);
  }
  eval_aname(ref_p, q, rv, ix);
  break;
 case 363: do_or( ref_p, q, rv, ix); break;
 case 364: do_and(ref_p, q, rv, ix); break;
 case 365: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "|"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) | ((int)rv->val); break;
 case 366: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "&"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) & ((int)rv->val); break;
 case 376: Binexp(ref_p, q, rv, ix); break;
 case 374: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "<<"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) << ((int)rv->val); break;
 case 375: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", ">>"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) >> ((int)rv->val); break;
 case 367: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "^"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) ^ ((int)rv->val); break;
 case 370: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", ">"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val > rv->val; break;
 case 371: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "<"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val < rv->val; break;
 case 372: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", ">="); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val >= rv->val; break;
 case 373: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "<="); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val <= rv->val; break;
 case '+': plus(ref_p, q, rv, ix); break;
 case '-': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "-"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val - rv->val; break;
 case '*': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, (__acrt_iob_func(1))); printf(" 	'%s'	rgt: ", "*"); tok2txt(q->rgt, (__acrt_iob_func(1))); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val * rv->val; break;
 case '/': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } if (tmp.rtyp != VAL) { printf("rbinop='%s'\t", "/"); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "rbinop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } if (!(rv->rtyp == VAL && rv->val != 0)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "rbinop2", "rv->rtyp == VAL && rv->val != 0"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val / rv->val; break;
 case '%': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } if (tmp.rtyp != VAL) { printf("rbinop='%s'\t", "%"); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "rbinop1", "tmp.rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } if (!(rv->rtyp == VAL && rv->val != 0)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "rbinop2", "rv->rtyp == VAL && rv->val != 0"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) % ((int)rv->val); break;
 case 377: eval_prog(ref_p, q->rgt, rv, ix); str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "unop", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = - rv->val; break;
 case '!': eval_prog(ref_p, q->rgt, rv, ix); str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "unop", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ! rv->val; break;
 case '~': match_anywhere(ref_p, q, rv, ix, p); break;
 case '^': match_at_start(ref_p, q, rv, ix, p); break;
 case 290:
    if (p
    && p->jmp
    && p->bound
    && p->bound->seq >= p->jmp->seq
    && p->jmp->seq > 0
    && strcmp(p->jmp->fnm, p->bound->fnm) == 0
    && strcmp(p->txt, "Pattern") == 0)
    { rv->val = p->bound->lnr - p->jmp->lnr;
   break;
    }
    if (p && (p->bound || p->jmp))
    { Prim *d = p->bound?p->bound:p->jmp;
   if (strcmp(d->fnm, p->fnm) == 0)
   { rv->val = d->lnr - p->lnr;
    break;
    } }
    rv->val = 0;
    break;
 case 368: eval_prog(ref_p, q->lft, &tmp, ix);
   eval_prog(ref_p, q->rgt, rv, ix);
   eval_eq(1, &tmp, rv);
   break;
 case 369: eval_prog(ref_p, q->lft, &tmp, ix);
   eval_prog(ref_p, q->rgt, rv, ix);
   eval_eq(0, &tmp, rv);
   break;
 case '.':
   if (!q->lft && q->rgt)
   { q = q->rgt;
   if (q->typ == '.')
   { dot_chain(p, q, rv, ix);
    break;
   }
   __zibra_goto("next");
   }
   do_dot(ref_p, q, rv, ix, p);
   break;
 case 269:
  if (!(has_lock[ix] != 269)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lnr, "puts", "has_lock[ix] != PRINT"); tok2txt(q, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  if (has_lock[ix] != 360)
  { lock_print(ix);
   has_lock[ix] = 269;
  }
  if (format_string(q->lft))
  { print_format(ref_p, q->lft, rv, ix);
  } else
  { print_args(ref_p, q->lft, rv, ix);
  }
  fflush((__acrt_iob_func(1)));
  if (has_lock[ix] != 360)
  { has_lock[ix] = 0;
   unlock_print(ix);
  }
  break;
 case 260:
  { Var_nm *n = get_var(ref_p, q, rv, ix);
    switch (rv->rtyp) {
    case VAL:
   rv->val = n->v;
   break;
    case STR:
   rv->s = (char *) n->s;
   break;
    case PTR:
   rv->ptr = n->pm;
   break;
    default:
   break;
    }
  }
  break;
 case 292: case 291: case 307:
 case 306: case 300: case 295:
 case 296: case 297: case 298:
 case 299: case 283: case 284:
 case 285: case 286: case 289:
 case 287: case 288:
  get_field(p, q, rv);
  break;
 case 259: rv->rtyp = STR; rv->s = q->s; break;
 case 378:
 case 379: do_incr_decr(ref_p, q, rv, ix, p); break;
 case '=': do_assignment(ref_p, q, rv, ix, p); p = *ref_p; break;
 case 261:
 case 262:
  eval_prog(ref_p, q->lft, rv, ix);
  if (rv->rtyp == STP)
  { break;
  }
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "if", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  if (rv->val)
  { if (sep[ix].P_debug == 2)
   { doindent();
    printf("Then\n");
   }
   if (q->rgt && q->rgt->typ == 272
   && q->a && q->a->typ == 260)
   {
    q->a = find_label(q->a->s);
   }
   q = q->a;
   __zibra_goto("next");
  } else if (q->b)
  { if (sep[ix].P_debug == 2)
   { doindent();
    printf("Else\n");
   }
   if (q->rgt && q->rgt->typ == 272
   && q->b && q->b->typ == 260)
   {
    q->b = find_label(q->b->s);
   }
   q = q->b;
   __zibra_goto("next");
  } else
  { rv->rtyp = PRCD;
   if (sep[ix].P_debug == 2)
   { doindent();
    printf("Up\n");
  } }
  break;
 case 273:
  if (!q->a)
  { rv->rtyp = PRCD;
   if (sep[ix].P_debug == 2)
   { doindent();
    printf("Up (break/return)\n");
  } }
 case ';':
 case 274:
 case 263:
 case 271:
 case 272:
  break;
 case 339:
 case 340:
  if (q->lft
  && q->rgt
  && q->rgt->lft
  && q->rgt->rgt)
  { Prim *f, *u;
   f = handle_arg(ref_p, q->rgt->lft, rv, ix);
   u = handle_arg(ref_p, q->rgt->rgt, rv, ix);
   if (f && u)
   { char *tmp_nm = "unknown";
    if (q->lft->typ == 259)
    { tmp_nm = q->lft->s;
    } else if (q->lft->typ == 260)
    { tmp_nm = q->lft->s;
     if (!is_pset(q->lft->s))
     { Var_nm *n = get_var(ref_p, q->lft, rv, ix);
      if (rv->rtyp == STR)
      { tmp_nm = n->s;
      }
     }
    } else
    { __zibra_goto("error_case");
    }
    if (verbose)
    { printf("%s_pattern to set '%s' from %s:%d upto %s:%d\n",
      (q->typ == 339) ? "add" : "del",
      tmp_nm, f->fnm, f->lnr, u->fnm, u->lnr);
    }
    if (q->typ == 339)
    { add_pattern(tmp_nm, 0, f, u, ix);
    } else
    { del_pattern(tmp_nm, f, u, ix);
    }
    break;
   }
  }
 __zibra_label("error_case");
  show_error((__acrt_iob_func(2)), q->lnr);
  unwind_stack(ix);
  sep[ix].T_stop++;
  rv->rtyp = STP;
  break;
 case 342:
  name_to_set(ref_p, q, rv, ix);
  break;
 case 338:
  if (q->lft->typ == 260)
  {
   if (get_cumulative(ref_p, q, rv, 1, ix) == 0)
   { break;
  } }
  fprintf((__acrt_iob_func(2)), "error: hash arg %s is not an array of strings\n", q->lft->s);
  show_error((__acrt_iob_func(2)), q->lnr);
  unwind_stack(ix);
  sep[ix].T_stop++;
  rv->rtyp = STP;
  break;
 case 337:
  eval_prog(ref_p, q->lft, rv, ix);
  if (rv->rtyp == STR)
  { ulong h1 = hash3(rv->s);
   rv->val = h1;
   rv->rtyp = VAL;
   break;
  }
  if (q->lft->typ == 260)
  { Var_nm *n = get_var(ref_p, q->lft, rv, ix);
   if (rv->rtyp == STR)
   { ulong h1 = hash3(n->s);
    rv->val = h1;
    rv->rtyp = VAL;
    break;
   }
   if (get_cumulative(ref_p, q, rv, 0, ix) == 0)
   { break;
  } }
  fprintf((__acrt_iob_func(2)), "error: hash arg %s does not evaluate to a string'\n", q->lft->s);
  show_error((__acrt_iob_func(2)), q->lnr);
  unwind_stack(ix);
  sep[ix].T_stop++;
  rv->rtyp = STP;
  break;
 case 341:
  rv->rtyp = VAL;
  if (q->lft->typ == 259)
  { rv->val = setexists(q->lft->s);
  } else if (q->lft->typ == 260)
  { rv->val = setexists(q->lft->s);
   if (rv->val == 0)
   { Var_nm *n = get_var(ref_p, q->lft, rv, ix);
    if (rv->rtyp == STR)
    { rv->val = setexists(n->s);
    } else
    { rv->val = 0;
    }
    rv->rtyp = VAL;
   }
  } else
  { fprintf((__acrt_iob_func(2)), "error: arg is not a var, name, or string'\n");
   show_error((__acrt_iob_func(2)), q->lnr);
   unwind_stack(ix);
   sep[ix].T_stop++;
   rv->rtyp = STP;
  }
  break;
 case 325:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "assert", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  if (rv->val == 0)
  { fprintf((__acrt_iob_func(2)), "%s:%d: assertion violated at: ",
    p->fnm, p->lnr);
   Prim *z = p;
   while (z->prv && z->lnr == z->prv->lnr) { z = z->prv; }
   while (z)
   { fprintf((__acrt_iob_func(2)), "%s", z->txt);
    z = z->nxt;
    if (!z || z->lnr != p->lnr)
    { break;
   } }
   fprintf((__acrt_iob_func(2)), "\n");
   if (0) fprintf((__acrt_iob_func(2)), "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
    ix, p->seq, p->lnr, q->typ);
   show_error((__acrt_iob_func(2)), q->lnr);
   unwind_stack(ix);
   sep[ix].T_stop++;
   rv->rtyp = STP;
   break;
  }
  break;
 case 336:
 case 335:
  { int from_nr, upto_nr;
   char *from_fnm;
   if (!(q->lft && q->lft->lft && q->lft->rgt && q->rgt)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lnr, "src_ln0", "q->lft && q->lft->lft && q->lft->rgt && q->rgt"); tok2txt(q, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "src_ln3", "rv->rtyp == VAL"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   upto_nr = rv->val;
   eval_prog(ref_p, q->lft->rgt, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->rgt->lnr, "src_ln2", "rv->rtyp == VAL"); tok2txt(q->lft->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   from_nr = rv->val;
   if (!(from_nr <= upto_nr)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->rgt->lnr, "src_ln2", "from_nr <= upto_nr"); tok2txt(q->lft->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   eval_prog(ref_p, q->lft->lft, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lft->lnr, "src_ln1", "rv->rtyp == STR"); tok2txt(q->lft->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   from_fnm = rv->s;
   if (q->typ == 336)
   { show_line((__acrt_iob_func(1)), from_fnm, -1, from_nr, upto_nr, 0);
   } else
   { unnumbered++;
    show_line((__acrt_iob_func(1)), from_fnm, -1, from_nr, upto_nr, 0);
    unnumbered--;
   }
  }
  break;
 case 326:
  rv->val = no_display;
  break;
 case 329:
  rv->val = sep[ix].Verbose;
  break;
 case ',':
  rv->rtyp = STR;
  rv->s = derive_string(ref_p, q, ix, 0);
  break;
 case 276: unwind_stack(ix); sep[ix].T_stop++; rv->rtyp = PRCD; break;
 case 275: unwind_stack(ix); sep[ix].T_stop++; rv->rtyp = STP; break;
 case 265:
  (void) ((!!(0)) || (_assert("0","cobra_prog.y",5388),0));
  break;
 case 281:
  break;
 case 282:
  if (!q->f)
  { find_fct(q, ix);
  }
  if (!q->f || !q->a)
  { rv->rtyp = STP;
  } else
  { cpush(ref_p, q->f->nm->s, q->f->formal, q->rgt, q->c, ix);
   if (sep[ix].T_stop != 0)
   { rv->rtyp = STP;
   } else
   { q = q->a;
    __zibra_goto("next");
  } }
  q = 0;
  break;
 case 302:
  if (q->lft)
  { eval_prog(ref_p, q->lft, rv, ix);
  } else
  { rv->rtyp = VAL;
   rv->val = 0;
  }
  q->a = cpop(0, ix);
  break;
 case 301:
  rm_aname_el(ref_p, q, ix);
  break;
 case 323:
  do_lock(ix, 6);
  break;
 case 324:
  do_unlock(ix, 6);
  break;
 case 322:
  { Lextok zz, yy;
    if (q->lft)
    { eval_prog(ref_p, q->lft, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->lft->lnr, "a_unify", "rv->rtyp == VAL"); tok2txt(q->lft, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    } else
    { rv->rtyp = VAL;
   rv->val = 0;
    }
    zz.lft = &yy;
    zz.rgt = q->rgt;
    yy.val = rv->val;
    yy.typ = 258;
    array_unify(&zz, ix);
  }
  break;
 case 308:
  rv->ptr = (Prim *) hmalloc(sizeof(Prim), ix, 141);
  rv->ptr->seq = 0;
  rv->ptr->txt = rv->ptr->typ = rv->ptr->fnm = "";
  rv->ptr->len = 0;
  rv->rtyp = PTR;
  break;
 case 355:
  { Var_nm *n = get_var(ref_p, q->rgt, rv, ix);
    if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf((__acrt_iob_func(2)), "(%d) ", ix); fprintf((__acrt_iob_func(2)), "line %d: %s: expected %s, in ", q->rgt->lnr, "disambiguate", "rv->rtyp == STR"); tok2txt(q->rgt, (__acrt_iob_func(2))); show_error((__acrt_iob_func(2)), q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    rv->s = disambiguate((char *) n->s, ix);
  }
  break;
 case 347:
  rv->rtyp = PTR;
  rv->ptr = top(q->lft->s, ix);
  break;
 case 348:
  rv->rtyp = PTR;
  rv->ptr = bot(q->lft->s, ix);
  break;
 case 349:
  rv->rtyp = PTR;
  rv->ptr = obtain_el(ix);
  break;
 case 350:
  eval_prog(ref_p, q->lft, rv, ix);
  release_el(rv->ptr, ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 345:
  pop_top(q->lft->s, ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 346:
  pop_bot(q->lft->s, ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 351:
  unlist(q->lft->s, ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 352:
  rv->rtyp = VAL;
  rv->val = llength(q->lft->s, ix);
  break;
 case 343:
  eval_prog(ref_p, q->rgt, rv, ix);
  add_top(q->lft->s, rv->ptr, ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 344:
  eval_prog(ref_p, q->rgt, rv, ix);
  add_bot(q->lft->s, rv->ptr, ix);
  rv->rtyp = VAL;
  rv->val = 0;
  break;
 case 353:
  break;
 case 266:
 default:
  printf("line %d: cannot happen: %d (%s) ", q->lnr, q->typ, q->s);
  tok2txt(q, (__acrt_iob_func(1)));
  rv->rtyp = STP;
  break;
 }
 if (rv->rtyp == STP
 || rv->rtyp == PRCD
 || !q)
 { q = 0;
 } else
 { switch (q->typ) {
  case ';':
  case '=':
  case 339:
  case 340:
  case 325:
  case 378:
  case 379:
  case 357:
  case 358:
  case 359:
  case 360:
  case 361:
  case 362:
  case 269:
  case 273:
  case 274:
  case 353:
  case 354:
  case 272:
  case 271:
  case 263:
  case 301:
  case 281:
  case 302:
  case 322:
  case 323:
  case 324:
  case 330:
  case 332:
  case 334:
  case 335:
  case 336:
  case 347:
  case 348:
  case 343:
  case 344:
  case 345:
  case 346:
  case 349:
  case 350:
  case 351:
  case 352:
  case 333:
   q = q->a;
   break;
  case 282:
   break;
  default:
   q = 0;
   break;
  }
 }
 if (sep[ix].P_debug == 2)
 { doindent();
  printf("--end eval_prog rv: '");
  what_type((__acrt_iob_func(1)), rv->rtyp);
  printf("' val %f --> str: %s\n",
   rv->val, (rv->rtyp == STR)?rv->s:"");
 }
 __zibra_goto("next");
}
static Var_nm *
check_var(const char *s, const int ix)
{ static Var_nm dummy;
 Var_nm *n, *g = &dummy;
 ulong h2 = hash2(s);
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",5623),0));
 for (n = v_names[ix]; n; n = n->nxt)
 { if (n->h2 > h2)
  { break;
  }
  if (n->h2 == h2
  && strcmp(n->nm, s) == 0)
  { if (n->cdepth == Cdepth[ix])
   { return n;
   }
   if (n->cdepth == 0)
   { g = n;
 } } }
 return g;
}
static Var_nm *
mk_var(const char *s, const int t, const int ix)
{ Var_nm *n, *g = (Var_nm *) 0;
 Var_nm *lastn = ((void*)0);
 ulong h2 = hash2(s);
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",5646),0));
 for (n = v_names[ix]; n; lastn = n, n = n->nxt)
 { if (n->h2 > h2)
  { break;
  }
  if (n->h2 == h2
  && strcmp(n->nm, s) == 0)
  { if (n->cdepth == Cdepth[ix])
   { return n;
   }
   if (n->cdepth == 0)
   { g = n;
 } } }
 if (g)
 {
  return g;
 }
 if (v_free[ix])
 { n = v_free[ix];
  n->rtyp = n->v = 0;
  v_free[ix] = v_free[ix]->nxt;
  if (!n->pm
  || n->pm->seq != -7)
  { n->pm = (Prim *) hmalloc(sizeof(Prim), ix, 142);
  }
 } else
 { n = (Var_nm *) hmalloc(sizeof(Var_nm), ix, 143);
  n->pm = (Prim *) hmalloc(sizeof(Prim), ix, 143);
 }
 n->pm->fnm = n->pm->txt = n->pm->typ = "";
 n->pm->len = 0;
 n->pm->seq = -7;
 n->nm = s;
 n->h2 = h2;
 n->rtyp = t;
 n->s = "";
 n->cdepth = Cdepth[ix];
 if (lastn)
 { n->nxt = lastn->nxt;
  lastn->nxt = n;
 } else
 { n->nxt = v_names[ix];
  v_names[ix] = n;
 }
 return n;
}
void
rm_var(const char *s, int one, const int ix)
{ Var_nm *n, *nxt, *lst = (Var_nm *) 0;
 ulong h2 = hash2(s);
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",5704),0));
 for (n = v_names[ix]; n; n = nxt)
 { nxt = n->nxt;
  if (one && n->h2 > h2)
  { break;
  }
  if ((one && n->h2 == h2 && strcmp(n->nm, s) == 0
    && n->cdepth == Cdepth[ix])
  || (!one && n->cdepth > Cdepth[ix]))
  { if (lst)
   { lst->nxt = nxt;
   } else
   { v_names[ix] = nxt;
   }
   n->nxt = v_free[ix];
   v_free[ix] = n;
  } else
  { lst = n;
 } }
}
static void
ini_vars(void)
{ static int vmax = 0;
 static int nmax = 0;
 int i;
 if (Ncore > vmax)
 { vmax = Ncore;
  v_names = (Var_nm **) 0;
  cstack = (Cstack **) 0;
  Cdepth = (int *) 0;
  t_stop = (int *) 0;
 }
 if (!v_names)
 { v_names = (Var_nm **) emalloc((Ncore+1) * sizeof(Var_nm *), 84);
  v_free = (Var_nm **) emalloc((Ncore+1) * sizeof(Var_nm *), 84);
 }
 if (!cstack)
 { cstack = (Cstack **) emalloc((Ncore+1) * sizeof(Cstack *), 84);
  c_free = (Cstack **) emalloc((Ncore+1) * sizeof(Cstack *), 84);
 }
 if (!Cdepth)
 { Cdepth = (int *) emalloc((Ncore+1) * sizeof(int), 84);
 }
 if (!has_lock)
 { has_lock = (int *) emalloc((Ncore+1) * sizeof(int), 84);
 }
 if (!t_stop)
 { t_stop = (int *) emalloc((Ncore+1) * sizeof(int), 84);
 }
 if (!sep || nmax < (Ncore+1))
 { nmax = (Ncore+1);
  my_tree = (Lextok **) emalloc((Ncore+1) * sizeof(Lextok *), 84);
  sep = (Separate *) emalloc((Ncore+1) * sizeof(Separate), 84);
  for (i = 0; i < (Ncore+1); i++)
  { sep[i].Nest = nest;
   sep[i].T_stop = t_stop[i];
 } }
 for (i = 0; i < (Ncore+1); i++)
 { sep[i].Verbose = verbose;
  sep[i].P_debug = p_debug;
 }
 ini_arrays();
 ini_lists();
}
static void
mk_varpool(void)
{ Var_nm *n;
 int i, k;
 for (i = 0; i < Ncore; i++)
 { k = v_cnt;
  for (n = v_free[i]; n; n = n->nxt)
  { k--;
  }
  while (k-- >= 0)
  { n = (Var_nm *) emalloc(sizeof(Var_nm), 85);
   n->pm = &none;
   none.seq = -9;
   n->nxt = v_free[i];
   v_free[i] = n;
  }
  prepopulate(a_cnt, i);
 }
}
static void
ini_blocks(void)
{ Block *b;
 int have_blocks, i;
 static int maxb = 0;
 if (!block || Ncore > maxb)
 { block = (Block **) emalloc((Ncore+1) * sizeof(Block *), 86);
  b_free = (Block **) emalloc((Ncore+1) * sizeof(Block *), 86);
  if (Ncore > maxb)
  { maxb = Ncore;
  }
 } else
 { for (i = 0; i < Ncore; i++)
  { while ((b = pop_context(i, 5)) != ((void*)0))
   { bfree(b, i);
    printf("recover block %d\n", i);
 } } }
 for (i = 0; i < Ncore; i++)
 { have_blocks = 0;
  for (b = b_free[i]; b; b = b->nxt)
  { have_blocks++;
  }
  while (have_blocks++ < n_blocks + 2)
  { b = (Block *) emalloc(sizeof(Block), 87);
   bfree(b, i);
 } }
}
static Lextok *
dup_tree(Lextok *p, int ix)
{ Lextok *n;
 if (!p)
 { return ((void*)0);
 }
 if (p->visit & 32)
 { return p;
 }
 p->visit |= 32;
 n = (Lextok *) hmalloc(sizeof(Lextok), ix, 88);
 memcpy(n, p, sizeof(Lextok));
 if (p->s)
 { n->s = (char *) hmalloc(strlen(p->s)+1, ix, 89);
  strcpy(n->s, p->s);
 }
 n->a = dup_tree(p->a, ix);
 n->b = dup_tree(p->b, ix);
 n->c = dup_tree(p->c, ix);
 n->core = dup_tree(p->core, ix);
 n->lft = dup_tree(p->lft, ix);
 n->rgt = dup_tree(p->rgt, ix);
 return n;
}
static void
clr_marks(Lextok *p)
{
 if (!p || p->visit == 0)
 { return;
 }
 p->visit = 0;
 clr_marks(p->a);
 clr_marks(p->b);
 clr_marks(p->c);
 clr_marks(p->core);
 clr_marks(p->lft);
 clr_marks(p->rgt);
}
int
exec_prog(Prim **q, int ix)
{ Rtype rv;
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","cobra_prog.y",5889),0));
 sep[ix].T_stop = 0;
 memset(&rv, 0, sizeof(Rtype));
 if (showprog == 1 && ix == 0)
 { FILE *fd = fopen(CobraDot, "a");
  if (!fd)
  { fprintf((__acrt_iob_func(2)), "cannot create '%s'\n", CobraDot);
  } else
  { fprintf(fd, "digraph prog {\n");
   fprintf(fd, "node [margin=0 fontsize=8];\n");
   fprintf(fd, "start [shape=plaintext];\n");
   fprintf(fd, "start -> N%p;\n", (void *) p_tree);
   clr_marks(p_tree);
   dump_graph(fd, p_tree, "U");
   fprintf(fd, "}\n");
   fclose(fd);
   if (!json_format)
   { printf("wrote '%s'\n", CobraDot);
   }
   if (system(ShowDot) < 0)
   { perror(ShowDot);
   }
   exit(0);
  }
 }
 (void) ((!!(my_tree != ((void*)0) && my_tree[ix] != ((void*)0))) || (_assert("my_tree != NULL && my_tree[ix] != NULL","cobra_prog.y",5925),0));
 eval_prog(q, my_tree[ix], &rv, ix);
 if (sep[ix].P_debug == 2)
 { printf("===%d\n", rv.rtyp);
 }
 switch (rv.rtyp) {
 case STP:
  return -1;
 case PRCD:
  return -2;
 default:
  break;
 }
 return rv.val;
}
static int
streamable(Lextok *t)
{
 if (!stream_override
 && t
 && !(t->visit & 4))
 { t->visit |= 4;
  switch (t->typ) {
  case 299:
  case 300:
  case 316:
   fprintf((__acrt_iob_func(2)), "script contains .jmp or .prv and is therefore not streamable:\n");
   show_error((__acrt_iob_func(2)), t->lnr);
   return 0;
  case 282:
   if (!streamable(t->c))
   { return 0;
   }
  default:
   if (!streamable(t->lft)
   || !streamable(t->rgt))
   { return 0;
 } } }
 return 1;
}
int
prep_prog(FILE *nfd)
{ static int uniq = 0;
 int ix;
 pfd = nfd;
 n_blocks = 1;
 p_lnr = 1;
 v_cnt = 0;
 ini_vars();
 sep[0].T_stop = 0;
 if (!xxparse() || sep[0].T_stop)
 { fprintf((__acrt_iob_func(2)), "[%d]\n", sep[0].T_stop);
  show_error((__acrt_iob_func(2)), p_lnr);
  return 0;
 }
 mk_varpool();
 none.fnm = none.typ = none.txt = "";
 ini_blocks();
 if (!showprog && (preserve || p_debug == 3))
 { FILE *x = fopen(CobraDot, "a");
  if (!x)
  { printf("cannot create '%s'\n", CobraDot);
  } else
  { fprintf(x, "digraph X%d {\n", uniq++);
   draw_ast(p_tree, x);
   fprintf(x, "}\n");
   fclose(x);
   if (preserve)
   { printf("wrote: %s\n", CobraDot);
   }
   if (p_debug == 3 && system(ShowDot) < 0)
   { perror(ShowDot);
   }
   sleep(1);
 } }
 p_tree = fix_while(p_tree);
 mk_fsm(p_tree, 0);
 opt_fsm(p_tree);
 my_tree[0] = p_tree;
 for (ix = 1; ix < Ncore; ix++)
 { my_tree[ix] = dup_tree(p_tree, ix);
  clr_marks(p_tree);
 }
 if (stream == 1
 && !streamable(p_tree))
 { return 0;
 }
 if (!showprog && (preserve || p_debug == 4))
 { FILE *x = fopen(FsmDot, "a");
  if (!x)
  { printf("cannot create '%s'\n", FsmDot);
  } else
  { fprintf(x, "digraph X%d {\n", uniq++);
   draw_fsm(p_tree, x);
   fprintf(x, "}\n");
   fclose(x);
   if (preserve)
   { printf("wrote: %s\n", FsmDot);
   }
   if (p_debug == 4 && system(ShowFsm) < 0)
   { perror("ShowFsm");
   }
   sleep(1);
   exit(0);
 } }
 return 1;
}
void
stop_threads(void)
{ int i;
 for (i = 0; i < Ncore; i++)
 { sep[i].T_stop++;
 }
}
static int
has_stop_cmd(Lextok *p)
{
 if (!p || (p->visit & 128))
 { return 0;
 }
 p->visit |= 128;
 if (p->typ == 275)
 { return p->lnr+1;
 }
 return has_stop_cmd(p->lft)
 || has_stop_cmd(p->rgt)
 || has_stop_cmd(p->a)
 || has_stop_cmd(p->b)
 || has_stop_cmd(p->c);
}
int
has_stop(void)
{
 return has_stop_cmd(p_tree);
}
