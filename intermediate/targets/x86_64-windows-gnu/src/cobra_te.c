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

typedef struct Range Range;
typedef struct PrimStack PrimStack;
typedef struct Snapshot Snapshot;
typedef struct Trans Trans;
typedef struct State State;
typedef struct List List;
typedef struct ThreadLocal_te ThreadLocal_te;
struct Range {
 char *pat;
 Range *or;
};
struct PrimStack {
 Prim *t;
 uint type;
 uint i_state;
 PrimStack *nxt;
};
struct Snapshot {
 int n;
 PrimStack *p;
};
struct Trans {
 int match;
 int dest;
 int cond;
 char *pat;
 char *saveas;
 char *recall;
 Range *or;
 regex_t *t;
 Trans *nxt;
};
struct State {
 int seq;
 int accept;
 Store **bindings;
 Trans *trans;
 State *nxt;
};
struct List {
 State *s;
 List *nxt;
};
struct ThreadLocal_te {
 int fullmatch;
 int current;
 List *curstates[3];
 List *freelist;
 State *free_state;
 Store *free_stored;
 Store *e_bindings;
 PrimStack *prim_free;
 PrimStack *prim_stack;
 Snapshot **snap_pop;
 Snapshot **snapshot;
 Prim *tcur;
 Prim *q_now;
 Match *t_matches;
};
extern ThreadLocal_te *thrl;
extern Prim *prim;
extern FILE *track_fd;
extern Match *matches;
extern Match *old_matches;
extern char *yytext;
extern int across_file_match;
extern int case_insensitive;
extern int has_suppress_tags;
extern int lcount;
extern int tcount;
extern int tgrep;
extern void clear_bounds(Prim *);
typedef struct Nd_Stack Nd_Stack;
typedef struct Node Node;
typedef struct Op_Stack Op_Stack;
typedef struct Rlst Rlst;
typedef struct Fnm Fnm;
ThreadLocal_te *thrl;
struct Node {
 int type;
 char *tok;
 Node *nxt;
 Nd_Stack *succ;
};
struct Fnm {
 char *s;
 int n;
};
struct Op_Stack {
 int op;
 Op_Stack *lst;
};
struct Nd_Stack {
 int seq;
 int cloned;
 int visited;
 Node *n;
 int cond;
 Nd_Stack *lft;
 Nd_Stack *rgt;
 Nd_Stack *nxt;
 Nd_Stack *pend;
};
struct Rlst {
 char *s;
 regex_t *trex;
 Rlst *nxt;
};
Lextok *constraints[256];
static Fnm *Fcount;
static Nd_Stack *nd_stack;
static Nd_Stack *expand_q;
static Node *tokens;
static Node *rev_pol;
static Node *rev_end;
static Op_Stack *op_stack;
static State *states;
static Rlst *re_list;
static char SetName[256];
static char *pattern_filter;
static int nr_states;
static int nrtok = 1;
static int opened;
static int closed;
static int Seq = 1;
static int ncalls;
static int nerrors;
static int has_positions;
static int Topmode;
static int fi;
static Nd_Stack *clone_nd_stack(Nd_Stack *);
static int check_constraints(Nd_Stack *);
static void free_list(int, const int ix);
static void mk_active(Store *, Store *, int, int, int, int);
static void mk_states(int);
static void mk_trans(int n, int match, char *pat, int dest, int cond);
static void show_state(FILE *, Nd_Stack *);
static void clone_set(Named *, Lextok *);
static void pe_search(Prim *, Prim *, int);
static void
reinit_te(void)
{ int i;
 int ix;
 for (ix = 0; ix < Ncore; ix++)
 { for (i = 0; i < 3; i++)
  { free_list(i, ix);
  }
  thrl[ix].current = 0;
 }
 nd_stack = (Nd_Stack *) 0;
 expand_q = (Nd_Stack *) 0;
 tokens = (Node *) 0;
 rev_pol = (Node *) 0;
 rev_end = (Node *) 0;
 op_stack = (Op_Stack *) 0;
 for (i = 0; i < Ncore; i++)
 { thrl[i].q_now = (Prim *) 0;
 }
 states = (State *) 0;
 nr_states = 0;
 nrtok = 1;
 Seq = 1;
 clr_matches(1);
 old_matches = matches;
 matches = (Match *) 0;
 for (i = 0; i < Ncore; i++)
 { thrl[i].tcur = prim;
 }
}
static void
list_states(char *tag, int n, int ix)
{ List *c;
 Trans *t;
 printf("%s", tag);
 for (c = thrl[ix].curstates[n]; c; c = c->nxt)
 { if (c->s)
  { for (t = c->s->trans; t; t = t->nxt)
   { printf("%d->%d%s%s ", c->s->seq, t->dest, c->s->bindings[ix]?"*":" ",
     c->s->accept?"+":" ");
    printf("[m=%d, p=%s] ", t->match, t->pat);
    if (t->nxt)
    { printf("\n%s", tag);
   } }
   if (c->s->bindings[ix])
   { Store *bnd = c->s->bindings[ix];
    while (bnd)
    { printf("<%s::%s> ", bnd->name, bnd->text);
     bnd = bnd->nxt;
   } }
   if (c->nxt)
   { printf("\n%s", tag);
  } }
 }
 printf("\n");
}
static void
te_error(const char *s)
{
 fprintf((__acrt_iob_func(2)), "error: %s...\n", s);
 if (cobra_texpr)
 { stop_timer(0, 0, "te");
  noreturn();
 }
 nerrors++;
}
static regex_t *
te_regstart(const char *s, const int unusedcaller, const int ix)
{ static Rlst *r;
 int n;
 int mylock = 0;
 if (!have_lock(ix))
 { do_lock(ix, 8);
  mylock = 1;
 }
 for (r = re_list; r; r = r->nxt)
 { if (strcmp(r->s, s) == 0)
  { if (mylock)
   { do_unlock(ix, 8);
   }
   return r->trex;
 } }
 r = (Rlst *) emalloc(sizeof(Rlst), 90);
 r->trex = (regex_t *) emalloc(sizeof(regex_t), 90);
 r->s = (char *) emalloc(strlen(s)+1, 110);
 strcpy(r->s, s);
 n = regcomp(r->trex, s, 8|1);
 if (n != 0)
 { static char ebuf[128];
  regerror(n, r->trex, ebuf, sizeof(ebuf));
  fprintf((__acrt_iob_func(2)), "error: regcomp on input '%s' returned: %d\n", s, n);
  if (mylock)
  { do_unlock(ix, 8);
  }
  te_error(ebuf);
  return 0;
 }
 r->nxt = re_list;
 re_list = r;
 if (mylock)
 { do_unlock(ix, 8);
 }
 return r->trex;
}
static void
te_regstop(void)
{
 do_lock(0, 9);
 while (re_list)
 { regfree(re_list->trex);
  re_list = re_list->nxt;
 }
 do_unlock(0, 9);
}
static void
show_transition(FILE *fd, Nd_Stack *from, Nd_Stack *to)
{
 if (to)
 { if (to->n
  && to->n->tok
  && strlen(to->n->tok) == 0)
  { show_transition(fd, from, to->n->succ);
  } else
  { fprintf(fd, "\tN%d -> N%d;\n", from->seq, to->seq);
   show_state(fd, to);
  }
 } else
 { fprintf(fd, "\tN%d -> accept;\n", from->seq);
 }
}
static void
show_state(FILE *fd, Nd_Stack *now)
{
 if (!now || (now->visited&1))
 { return;
 }
 now->visited |= 1;
 if (now->n)
 { (void) ((!!(now->n->tok)) || (_assert("now->n->tok","reference/upstream/src/cobra_te.c",282),0));
  fprintf(fd, "\tN%d [label=\"%s (%d)\" shape=box];\n",
   now->seq, now->n->tok, now->seq);
  show_transition(fd, now, now->n->succ);
 } else
 { (void) ((!!(now->lft)) || (_assert("now->lft","reference/upstream/src/cobra_te.c",287),0));
  fprintf(fd, "\tN%d [label=\"choice (%d)\" shape=circle];\n",
   now->seq, now->seq);
  show_transition(fd, now, now->lft);
  show_transition(fd, now, now->rgt);
 }
}
static int
merge_constraint(Nd_Stack *from, Nd_Stack *to)
{ int rv = 1;
 if (!to)
 { return rv;
 }
 if (to->n
 && to->n->tok)
 { if (strlen(to->n->tok) == 0)
  { return merge_constraint(from, to->n->succ);
  }
  if (*(to->n->tok) == '<'
  && isdigit((int) *(to->n->tok + 1)))
  { from->cond = atoi(to->n->tok + 1);
   if (verbose)
   { printf("S%d -> S%d (-> S%d) :: %s -- attach constraint <%d>\n",
     from->seq, to->seq,
     to->n->succ?to->n->succ->seq:-1,
     to->n->tok, from->cond);
   }
   if (from->cond < 0
   || from->cond > 256
   || !constraints[from->cond]
   || !to->n->succ)
   { if (!to->n->succ)
    { if (0)
     { fprintf((__acrt_iob_func(2)), "error: cannot handle the <%d> that follows '%s'\n",
       from->cond, from->n?from->n->tok:"?");
     }
    } else
    { fprintf((__acrt_iob_func(2)), "error: undefined constraint %d %s %s\n",
      from->cond,
      (to->n->succ)?"":"(bad position for <n>)",
      (from->n)?"":"(.*)");
     from->cond = 0;
     return 0;
   } }
   if (verbose == 2)
   { __zibra_goto("db");
   }
   if (from->n)
   { from->n->succ = to->n->succ;
   } else
   { if (from->rgt && from->rgt->seq == to->seq)
    { from->rgt = to->n->succ;
     if (from->lft)
     { from->lft->cond = from->cond;
     }
    } else
    { fprintf((__acrt_iob_func(2)), "warning: state %d has no node associated with it\n",
      from->seq);
     fprintf((__acrt_iob_func(2)), "lft: %d, rgt: %d -- to: %d\n",
      from->lft?from->lft->seq:-1,
      from->rgt?from->rgt->seq:-1,
      to->seq);
   } }
__zibra_label("db"); to = to->n->succ;
 } }
 return check_constraints(to);
}
static int
check_constraints(Nd_Stack *now)
{
 int rv = 1;
 if (!now || (now->visited&8))
 { return rv;
 }
 now->visited |= 8;
 if (now->n)
 { rv = merge_constraint(now, now->n->succ);
 } else
 { rv = merge_constraint(now, now->lft)
  && merge_constraint(now, now->rgt);
 }
 return rv;
}
static void
show_fsm(void)
{ FILE *fd = fopen(CobraDot, "a");
 if (!fd)
 { fprintf((__acrt_iob_func(2)), "cannot create '%s'\n", CobraDot);
  return;
 }
 fprintf(fd, "digraph re {\n");
 fprintf(fd, "\tnode [margin=0 fontsize=8];\n");
 fprintf(fd, "\tstart [shape=plaintext];\n");
 fprintf(fd, "\taccept [shape=doublecircle label=\"accept (%d)\"];\n", Seq+1);
 fprintf(fd, "\tstart -> N%d;\n", nd_stack->seq);
 show_state(fd, nd_stack);
 fprintf(fd, "}\n");
 fclose(fd);
 if (preserve
 && !json_format)
 { printf("wrote '%s'\n", CobraDot);
 }
 if (system(ShowDot) < 0)
 { perror(ShowDot);
 }
}
static void
to_expand(Nd_Stack *t)
{
 if (t && !(t->visited&4))
 { t->pend = expand_q;
  expand_q = t;
 }
}
static int
add_token(char *s)
{ Node *n;
 if (0 && strcmp(s, "^") == 0)
 { te_error("invalid use of ^");
 }
 for (n = tokens; n; n = n->nxt)
 { if (n->type > 513
  && strcmp(n->tok, s) == 0)
  { return n->type;
 } }
 n = (Node *) emalloc(sizeof(Node), 91);
 n->type = 513 + nrtok++;
 n->tok = (char *) emalloc(strlen(s)+1, 91);
 strcpy(n->tok, s);
 n->nxt = tokens;
 tokens = n;
 return n->type;
}
static void
nnode(int op, char *s)
{ Node *t;
 t = (Node *) emalloc(sizeof(Node), 92);
 t->type = op;
 if (s)
 { t->tok = (char *) emalloc(strlen(s)+1, 92);
  strcpy(t->tok, s);
 }
 if (!rev_end)
 { rev_pol = rev_end = t;
 } else
 { rev_end->nxt = t;
  rev_end = t;
 }
}
static void
emit_operator(int op)
{
 nnode(op, ((void*)0));
}
static void
emit_operand(int n, char *s)
{
 nnode(n, s);
}
static void
show_re(void)
{ Node *t;
 for (t = rev_pol; t; t = t->nxt)
 { if (t->tok)
  { printf("%s ", t->tok);
  } else if (t->type != 512)
  { printf("%c ", t->type);
  } else
  { printf(". ");
 } }
 printf("\n");
}
static int
higher_precedence(int a, int b)
{
 switch (a) {
 case '(':
  break;
 case ')':
  return 1;
 case '*':
 case '+':
 case '?':
  return (b == 512 || b == '|');
 case 512:
  return (b == '|');
 case '|':
  break;
 default:
  te_error("cannot happen, precedence");
  break;
 }
 return 0;
}
static int
is_metasymbol(char b)
{
 switch (b) {
 case '(':
 case ')':
 case '*':
 case '+':
 case '?':
 case '|':
 case '.':
  return 1;
 case '\\':
 default:
  break;
 }
 return 0;
}
static char *
new_operand(char *s)
{ char tmp, *b = s;
 if (*s == '.')
 { b++;
 } else
 { if (*b == '['
  || (*b == '^' && *(b+1)=='['))
  { while (*b != ']' && *b != '\0')
   { if (*b == '\\')
    { b++;
    }
    b++;
   }
   if (*b == '\0')
   { te_error("missing ]");
   }
   b++;
  } else
  while (*b != '\0'
  && *b != ' '
  && *b != '\t')
  { if (!is_metasymbol(*b))
   { if (*b == '\\')
    { b++;
    }
    b++;
   } else
   { break;
   }
 } }
 tmp = *b;
 *b = '\0';
 emit_operand(add_token(s), s);
 *b = tmp;
 return --b;
}
static void
new_operator(int s)
{ Op_Stack *e;
 if (s == ')')
 { while (op_stack && op_stack->op != '(')
  { emit_operator(op_stack->op);
   op_stack = op_stack->lst;
  }
  if (op_stack)
  { (void) ((!!(op_stack->op == '(')) || (_assert("op_stack->op == '('","reference/upstream/src/cobra_te.c",588),0));
   op_stack = op_stack->lst;
  }
 } else
 { e = (Op_Stack *) emalloc(sizeof(Op_Stack), 93);
  e->op = s;
  while (op_stack && higher_precedence(op_stack->op, s))
  { emit_operator(op_stack->op);
   op_stack = op_stack->lst;
  }
  if (!op_stack)
  { op_stack = e;
  } else
  { e->lst = op_stack;
   op_stack = e;
 } }
}
static int
soe(char *s)
{
 s++;
 while (*s == ' ' || *s == '\t')
 { s++;
 }
 return !(*s == '\0' ||
   *s == '*' ||
   *s == '+' ||
   *s == '?' ||
   *s == '|' ||
   *s == ')');
}
static void
reverse_polish(char *s)
{
 for ( ; *s != '\0'; s++)
 {
  switch (*s) {
  case '(':
  case '|':
   new_operator(*s);
   break;
  case '*':
   while (*(s+1) == '*')
   { s++;
   }
  case '+':
  case '?':
  case ')':
   new_operator(*s);
   if (soe(s))
   { new_operator(512);
   }
   break;
  case ' ':
  case '\t':
   break;
  case '.':
  default:
   s = new_operand(s);
   if (soe(s))
   { new_operator(512);
   }
   break;
 } }
 while (op_stack)
 { emit_operator(op_stack->op);
  op_stack = op_stack->lst;
 }
}
static Nd_Stack *
mk_el(Node *n, char *caller)
{ Nd_Stack *t;
 t = (Nd_Stack *) emalloc(sizeof(Nd_Stack), 94);
 t->seq = Seq++;
 t->n = n;
 if (verbose>1)
 { printf("---mk_el %d -- tok '%s' typ %d (%s)\n",
   t->seq,
   t->n?t->n->tok:"---",
   t->n?t->n->type:0,
   caller);
 }
 return t;
}
static void
push(Nd_Stack *t)
{
 t->nxt = nd_stack;
 nd_stack = t;
 if (verbose>1)
 { printf("\tpush (%s)	<seq %d succ %d, r %d, l %d>\n",
   t->n?t->n->tok:"---",
   t->seq,
   t->n && t->n->succ ? t->n->succ->seq : 0,
   t->rgt?t->rgt->seq:0,
   t->lft?t->lft->seq:0);
 }
}
static void
strip_backslash(Node *n)
{ char *q, *p = n->tok;
 if (*p != '/')
 while (p)
 { q = ++p;
  if ((p = strstr(q, "\\+")) != ((void*)0)
  || (p = strstr(q, "\\*")) != ((void*)0))
  { strcpy(p, p+1);
 } }
}
static void
push_node(Node *n)
{ Nd_Stack *t;
 strip_backslash(n);
 t = mk_el(n, "push_node");
 push(t);
}
static Nd_Stack *
pop(void)
{ Nd_Stack *t;
 if (!nd_stack)
 { te_error("cannot happen, nd_stack (did you forget to escape meta-symbols?)");
 }
 t = nd_stack;
 nd_stack = nd_stack->nxt;
 t->nxt = ((void*)0);
 if (verbose>1 && t->n)
 { printf("\tpop (%s) <seq %d succ %d>\n",
   t->n->tok, t->seq, t->n->succ?t->n->succ->seq:0);
 }
 return t;
}
static void
push_or(Nd_Stack *a, Nd_Stack *b)
{ Nd_Stack *t;
 t = mk_el(((void*)0), "push_or");
 t->lft = a;
 t->rgt = b;
 push(t);
}
static void
clear_visit(Nd_Stack *t)
{
 if (t)
 { if (verbose>1)
  { printf("---clear-visit %d\n", t->seq);
  }
  t->visited = 0;
  clear_visit(t->lft);
  clear_visit(t->rgt);
 }
}
static void
loop_back(Nd_Stack *a, Nd_Stack *t, int caller)
{
 (void) ((!!(a != ((void*)0))) || (_assert("a != NULL","reference/upstream/src/cobra_te.c",803),0));
 if (verbose>1)
 { printf("---connect %d '%s' (succ %d) -> %d (succ %d) <caller %d>\n",
   a->seq, a->n?a->n->tok:"",
   a->n && a->n->succ?a->n->succ->seq:0,
   t?t->seq:0,
   t->n && t->n->succ?t->n->succ->seq:0,
   caller);
 }
 if (a->visited&2)
 { if (verbose>1)
  { printf("!	%d previously visited!\n", a->seq);
  }
  return;
 }
 a->visited |= 2;
 if (a->n)
 { if (!a->n->succ)
  { a->n->succ = t;
   if (verbose>1)
   { printf("=\t%d successor is now %d\n",
     a->seq, t->seq);
   }
  } else
  { int z = a->seq;
   if (verbose>1)
   { printf(">\t%d has successor %d, find tail\n",
     z, a->n->succ->seq);
   }
   int cntr = 0;
   while (a && (a->rgt || a->n) && cntr++ < 100)
   { if (a->rgt)
    {
     a = a->rgt;
    } else if (a->n && a->n->succ)
    {
     a = a->n->succ;
    } else if (a->n)
    {
     if (a->seq != t->seq)
     { a->n->succ = t;
                     ;
     }
     return;
    } else if (a->seq == z)
    { fprintf((__acrt_iob_func(2)), "error: loopback cycle on S%d\n", z);
     return;
   } }
                  ;
   if (!a || cntr >= 100)
   { fprintf((__acrt_iob_func(2)), "error: cannot find end of chain, fsm incomplete (%d)\n", cntr);
    return;
  } }
 } else
 {
  (void) ((!!(a->lft != ((void*)0))) || (_assert("a->lft != NULL","reference/upstream/src/cobra_te.c",861),0));
  if (verbose>1)
  { printf("Cnode -- loopback lft\n");
  }
  loop_back(a->lft, t, 2);
  if (verbose>1)
  { printf("Cnode -- return from loopback lft\n");
  }
  if (!a->rgt)
  { a->rgt = t;
   if (verbose>1)
   { printf("Cnode	-- %d attached to rgt of %d\n",
     t?t->seq:-1, a->seq);
   }
  } else
  { if (a->rgt->seq == t->seq)
   { if (verbose>1)
    { printf("Cnode -- %d rgt already set correctly to %d\n",
      a->seq, t->seq);
    }
    return;
   }
   if (verbose>1)
   { printf("Cnode -- loopback rgt\n");
   }
   if (verbose>1)
   { printf("Cnode	-- %d rgt already set to %d, loopback rgt (wanted %d %p)\n",
     a->seq, a->rgt->seq, t->seq, (void *) a->rgt->pend);
   }
   loop_back(a->rgt, t, 3);
   if (verbose>1)
   { printf("Cnode -- return from loopback rgt\n");
   }
   if (verbose>1)
   { printf("\tCnode -- return from loopback rgt\n");
 } } }
}
static void
push_star(Nd_Stack *a)
{ Nd_Stack *t;
 clear_visit(a);
 t = mk_el(((void*)0), "push_star");
 loop_back(a, t, 4);
 t->lft = a;
 t->rgt = ((void*)0);
 push(t);
}
static Nd_Stack *
epsilon(void)
{ Nd_Stack *t;
 t = mk_el((Node *) emalloc(sizeof(Node), 95), "epsilon");
 t->n->type = add_token("epsilon");
 t->n->tok = "";
 return t;
}
static void
prep_transitions(Nd_Stack *t, int src, int special)
{ char *s;
 int dst, match = 1;
__zibra_label("again"); if (t->n)
 { s = t->n->tok;
  if (!s)
  { fprintf((__acrt_iob_func(2)), "cobra: bad expression\n");
   memusage();
   noreturn();
  }
  if (*s == '^')
  { s++;
   if (*s == '.')
   { te_error("cannot negate '.'");
   } else
   { match = 0;
  } }
  if (*s == '\\'
  && *(s+1) != '"')
  { s++;
  }
  dst = t->n->succ?t->n->succ->seq:Seq+1;
  if (special)
  {
   dst = special;
  }
  if (strcmp(s, ".") == 0)
  { mk_trans(src, 1, 0, dst, t->cond);
  } else
  { mk_trans(src, match, s, dst, t->cond);
  }
  to_expand(t->n->succ);
 } else
 { if (t->lft && t->lft->lft)
  { if (verbose>1)
   { printf("Cnode Pair S%d S%d\n",
     t->seq, t->lft->seq);
   }
   special = src;
  }
  prep_transitions(t->lft, src, special);
  special = 0;
  if (t->rgt)
  { t = t->rgt;
   __zibra_goto("again");
  } else
  { mk_trans(src, 0, 0, Seq+1, t->cond);
 } }
}
static void
prep_state(Nd_Stack *t)
{
 (void) ((!!(t)) || (_assert("t","reference/upstream/src/cobra_te.c",994),0));
 if (t->visited&4)
 { return;
 }
 t->visited |= 4;
 prep_transitions(t, t->seq, 0);
}
static void
prep_initial(Nd_Stack *t, int into, int ix)
{ int idone = 0;
 (void) ((!!(!t->n)) || (_assert("!t->n","reference/upstream/src/cobra_te.c",1006),0));
 if (t->lft->n)
 { mk_active(0, 0, t->seq, t->seq, into, ix);
  idone++;
 } else
 { prep_initial(t->lft, into, ix);
 }
 if (t->rgt)
 { if (t->rgt->n)
  { if (!idone)
   { mk_active(0, 0, t->seq, t->seq, into, ix);
   }
  } else
  { prep_initial(t->rgt, into, ix);
  }
 } else
 { mk_active(0, 0, Seq+1, Seq+1, into, ix);
 }
}
static Node *
clone_node(Node *t)
{ Node *e;
 if (!t)
 { return (Node *) 0;
 }
 e = (Node *) emalloc(sizeof(Node), 96);
 e->type = t->type;
 e->tok = t->tok;
 e->succ = clone_nd_stack(t->succ);
 return e;
}
static Nd_Stack *
clone_nd_stack(Nd_Stack *t)
{ Nd_Stack *n;
 if (!t)
 { return (Nd_Stack *) 0;
 }
 if (verbose)
 { printf("---clone stack (creating seq %d)\n", Seq);
 }
 if (t->cloned)
 { return t;
 }
 t->cloned++;
 n = (Nd_Stack *) emalloc(sizeof(Nd_Stack), 97);
 n->seq = Seq++;
 n->n = clone_node(t->n);
 n->lft = clone_nd_stack(t->lft);
 n->rgt = clone_nd_stack(t->rgt);
 return n;
}
static void
thompson(char *s)
{ Node *re, *re_nxt;
 Nd_Stack *a, *b;
 reverse_polish(s);
 if (verbose > 2)
 { show_re();
  return;
 }
 for (re = rev_pol; re; re = re_nxt)
 { re_nxt = re->nxt;
  re->nxt = ((void*)0);
  if (verbose>1)
  { switch (re->type) {
   case '*':
   case '+':
   case '?':
   case '|':
    printf("<'%c'>\n", re->type);
    break;
   case 512:
    printf("<'CONCAT'>\n");
    break;
   default:
    break;
  } }
  switch (re->type) {
  case '|':
   a = pop();
   b = pop();
   push_or(a, b);
   break;
  case '*':
   a = pop();
   push_star(a);
   break;
  case '+':
   a = pop();
   b = clone_nd_stack(a);
   push_star(b);
   b = pop();
   clear_visit(a);
   loop_back(a, b, 5);
   push(a);
   break;
  case '?':
   a = pop();
   push_or(a, epsilon());
   break;
  case 512:
   a = pop();
   b = pop();
   clear_visit(b);
   loop_back(b, a, 6);
   push(b);
   break;
  default:
   push_node(re);
   break;
 } }
}
static void
mk_fsa(void)
{ Nd_Stack *p;
 int cnt = 0;
 int ix;
 mk_states(Seq+1);
                  ;
 to_expand(nd_stack);
 while (expand_q)
 { p = expand_q;
  if (p->pend
  && p->seq == p->pend->seq
  && p->pend->visited == 4)
  { expand_q = (Nd_Stack *) 0;
   if (verbose)
   { printf("===>glitch in the matrix S%d\n", p->seq);
   }
   p->pend->visited &= ~4;
   prep_state(p->pend);
   break;
  }
  expand_q = p->pend;
  prep_state(p);
  cnt++;
  (void) ((!!(cnt < 10000)) || (_assert("cnt < 10000","reference/upstream/src/cobra_te.c",1160),0));
 }
 if (nd_stack->n)
 { for (ix = 0; ix < Ncore; ix++)
  { mk_active(0, 0, 1, 1, 0, ix);
  }
 } else
 { for (ix = 0; ix < Ncore; ix++)
  { prep_initial(nd_stack, 0, ix);
 } }
}
static void
mk_states(int nr)
{ int i, ix;
 nr_states = nr;
 states = (State *) emalloc(sizeof(State)*(nr+1), 98);
 states[nr].accept = 1;
 for (i = 0; i <= nr; i++)
 { states[i].seq = i;
  states[i].bindings = (Store **) emalloc(Ncore * sizeof(Store *), 98);
 }
 for (ix = 0; ix < Ncore; ix++)
 { thrl[ix].snapshot = (Snapshot **) emalloc(sizeof(Snapshot *)*(nr+1), 98);
  thrl[ix].snap_pop = (Snapshot **) emalloc(sizeof(Snapshot *)*(nr+1), 98);
  for (i = 0; i < nr+1; i++)
  { thrl[ix].snapshot[i] = (Snapshot *) emalloc(sizeof(Snapshot), 98);
   thrl[ix].snap_pop[i] = (Snapshot *) emalloc(sizeof(Snapshot), 98);
  }
 }
}
static void
copy_snapshot(int from, int into, int ix)
{
 if (from == into)
 { return;
 }
 (void) ((!!(from >= 0 && from <= Seq+1)) || (_assert("from >= 0 && from <= Seq+1","reference/upstream/src/cobra_te.c",1202),0));
 (void) ((!!(into >= 0 && into <= Seq+1)) || (_assert("into >= 0 && into <= Seq+1","reference/upstream/src/cobra_te.c",1203),0));
 memcpy(thrl[ix].snapshot[into], thrl[ix].snapshot[from], sizeof(Snapshot));
}
static Range *
new_range(char *s, Range *r)
{ Range *n;
 n = (Range *) emalloc(sizeof(Range), 99);
 n->pat = (char *) emalloc(strlen(s)+1, 99);
 strcpy(n->pat, s);
 n->or = r;
 { char *q = s;
  while (*q != '\0')
  { if (*q == ':'
   && isalpha((uchar) *(q-1))
   && (isalpha((uchar) *(q+1))
     || *(q+1) == '@'))
   { fprintf((__acrt_iob_func(2)), "error: cannot use bound var defs inside a [ ... ] range\n");
    nerrors++;
   }
   q++;
  }
 }
 return n;
}
static Range *
range(char *s)
{ Range *r = (Range *) 0;
 char *a, *b, c;
 (void) ((!!(*s == '[')) || (_assert("*s == '['","reference/upstream/src/cobra_te.c",1242),0));
 for (b = s+1; ; b++)
 { while (*b == ' ' || *b == '\t')
  { b++;
  }
  a = b;
  while (*b != ' '
         && *b != '\t'
         && *b != ']'
         && *b != '\0')
  { b++;
  }
  if (b > a)
  { c = *b;
   *b = '\0';
   r = new_range(a, r);
   *b-- = c;
  } else
  { break;
 } }
 return r;
}
static void
mk_trans(int src, int match, char *pat, int dest, int cond)
{ Trans *t;
 char *b, *g;
 (void) ((!!(src >= 0 && src < nr_states)) || (_assert("src >= 0 && src < nr_states","reference/upstream/src/cobra_te.c",1272),0));
 (void) ((!!(states != ((void*)0))) || (_assert("states != NULL","reference/upstream/src/cobra_te.c",1273),0));
 t = (Trans *) emalloc(sizeof(Trans), 100);
 if (pat
 && *pat != '['
 && (b = strchr(pat, ':')) != ((void*)0))
 { if (b > pat && *(b-1) == '\\')
  { int n = strlen(pat)+1;
   g = emalloc(n*sizeof(char), 101);
   *(b-1) = '\0';
   strncpy(g, pat, n);
   strncat(g, b, n);
   pat = g;
  } else if (*(b+1) != '\0')
  { if (b == pat)
   { pat = b+1;
    t->recall = pat;
   } else
   { *b++ = '\0';
    t->saveas = pat;
    pat = b;
 } } }
 if (pat
 && *pat == '/'
 && strlen(pat) > 1)
 {
  t->t = te_regstart(pat+1, 1, 0);
  if (!t->t)
  { return;
  }
 }
 if (pat != 0 && strcmp(pat, "|\\|") == 0)
 { strcpy(pat, "||");
 }
 t->cond = cond;
 t->match = match;
 t->pat = pat;
 t->dest = dest;
 t->nxt = states[src].trans;
 states[src].trans = t;
 if (pat
 && *pat == '[')
 { t->or = range(pat);
 }
 if (verbose > 1)
 { printf("N%d - %s%s -> N%d;\n",
   src,
   match?"":"!",
   pat?pat:"-nil-",
   dest);
 }
}
static Store *
get_store(Store *n, int ix)
{ Store *b;
 if (thrl[ix].free_stored)
 { b = thrl[ix].free_stored;
  thrl[ix].free_stored = thrl[ix].free_stored->nxt;
  b->bdef = (Prim *) 0;
  b->ref = (Prim *) 0;
  b->aref = (Prim *) 0;
 } else
 { b = (Store *) (void *) ((Ncore==1)?emalloc(sizeof(Store),102):hmalloc(sizeof(Store),ix,102));
 }
 if (n)
 { b->name = n->name;
  b->text = n->text;
  b->bdef = n->bdef;
  b->ref = n->ref;
  b->aref = n->aref;
 }
 return b;
}
Prim *
bound_prim(const char *s, int ix)
{ Store *b;
 (void) ((!!(ix >= 0 && ix < Ncore)) || (_assert("ix >= 0 && ix < Ncore","reference/upstream/src/cobra_te.c",1361),0));
 if (thrl)
 for (b = thrl[ix].e_bindings; b; b = b->nxt)
 { if (strcmp(s, b->name) == 0)
  { return b->bdef;
 } }
 return (Prim *) ((void*)0);
}
char *
bound_text(const char *s, int ix)
{ Store *b;
 (void) ((!!(thrl)) || (_assert("thrl","reference/upstream/src/cobra_te.c",1374),0));
 for (b = thrl[ix].e_bindings; b; b = b->nxt)
 { if (strcmp(s, b->name) == 0)
  { return b->text;
 } }
 return "";
}
static void
leave_state(int src, int into, int ix)
{ List *c, *lc = ((void*)0);
 Store *b, *nxt_b;
 (void) ((!!(states != ((void*)0))) || (_assert("states != NULL","reference/upstream/src/cobra_te.c",1387),0));
 (void) ((!!(into >= 0 && into < 3)) || (_assert("into >= 0 && into < 3","reference/upstream/src/cobra_te.c",1388),0));
 for (c = thrl[ix].curstates[into]; c; lc = c, c = c->nxt)
 { (void) ((!!(c->s)) || (_assert("c->s","reference/upstream/src/cobra_te.c",1391),0));
  if (c->s->seq != src)
  { continue;
  }
  for (b = c->s->bindings[ix]; b; b = nxt_b)
  { nxt_b = b->nxt;
   b->nxt = thrl[ix].free_stored;
   thrl[ix].free_stored = b;
  }
  c->s->bindings[ix] = 0;
  if (c->s != &states[c->s->seq])
  { c->s->nxt = thrl[ix].free_state;
   thrl[ix].free_state = c->s;
  }
  c->s = 0;
  if (lc)
  { lc->nxt = c->nxt;
  } else
  { thrl[ix].curstates[into] = c->nxt;
  }
  c->nxt = thrl[ix].freelist;
  thrl[ix].freelist = c;
  break;
 }
}
static void
mk_active(Store *bnd, Store *new, int orig, int src, int into, int ix)
{ List *c;
 Store *b, *n;
 (void) ((!!(orig >= 0 && orig <= nr_states)) || (_assert("orig >= 0 && orig <= nr_states","reference/upstream/src/cobra_te.c",1432),0));
 (void) ((!!(src >= 0 && src <= nr_states)) || (_assert("src >= 0 && src <= nr_states","reference/upstream/src/cobra_te.c",1433),0));
 (void) ((!!(states != ((void*)0))) || (_assert("states != NULL","reference/upstream/src/cobra_te.c",1434),0));
 (void) ((!!(into >= 0 && into < 3)) || (_assert("into >= 0 && into < 3","reference/upstream/src/cobra_te.c",1435),0));
 copy_snapshot(orig, src, ix);
 for (c = thrl[ix].curstates[into]; c; c = c->nxt)
 { (void) ((!!(c->s)) || (_assert("c->s","reference/upstream/src/cobra_te.c",1440),0));
  if (c->s->seq == src)
  { if (!bnd && !new)
   { return;
   }
   if (new)
   { for (n = c->s->bindings[ix]; n; n = n->nxt)
    { if (strcmp(new->name, n->name) == 0
     && strcmp(new->text, n->text) == 0)
     { break;
    } }
    if (!n)
    { Store *x = get_store(new, ix);
     x->nxt = c->s->bindings[ix];
     c->s->bindings[ix] = x;
   } }
   for (b = bnd; b; b = b->nxt)
   { for (n = c->s->bindings[ix]; n; n = n->nxt)
    { if (strcmp(b->name, n->name) == 0
     && strcmp(b->text, n->text) == 0)
     { break;
    } }
    if (!n)
    { Store *x = get_store(b, ix);
     x->nxt = c->s->bindings[ix];
     c->s->bindings[ix] = x;
   } }
   return;
 } }
 if (thrl[ix].freelist)
 { c = thrl[ix].freelist;
  thrl[ix].freelist = thrl[ix].freelist->nxt;
  c->nxt = (List *) 0;
 } else
 { c = (List *) (void *) ((Ncore==1)?emalloc(sizeof(List),103):hmalloc(sizeof(List),ix,103));
 }
 if (!bnd && !new)
 { c->s = &states[src];
 } else
 { State *ns;
  if (thrl[ix].free_state)
  { c->s = thrl[ix].free_state;
   thrl[ix].free_state = thrl[ix].free_state->nxt;
   c->s->nxt = 0;
  } else
  { c->s = (State *) (void *) ((Ncore==1)?emalloc(sizeof(State),104):hmalloc(sizeof(State),ix,104));
   c->s->bindings = (Store **) (void *) ((Ncore==1)?emalloc(Ncore * sizeof(Store *),104):hmalloc(Ncore * sizeof(Store *),ix,104));
  }
  ns = &states[src];
  c->s->seq = ns->seq;
  c->s->accept = ns->accept;
  c->s->trans = ns->trans;
  c->s->nxt = ns->nxt;
  c->s->bindings[ix] = ns->bindings[ix];
  if (new)
  { n = get_store(new, ix);
   n->nxt = c->s->bindings[ix];
   c->s->bindings[ix] = n;
  }
  for (b = bnd; b; b = b->nxt)
  { n = get_store(b, ix);
   n->nxt = c->s->bindings[ix];
   c->s->bindings[ix] = n;
 } }
 c->nxt = thrl[ix].curstates[into];
 thrl[ix].curstates[into] = c;
 if (verbose)
 { list_states("			", into, ix);
 }
}
static void
copy_list(int src, int ix, int dst)
{ List *c;
 (void) ((!!(src >= 0 && src < 3)) || (_assert("src >= 0 && src < 3","reference/upstream/src/cobra_te.c",1528),0));
 for (c = thrl[ix].curstates[src]; c; c = c->nxt)
 { mk_active(c->s->bindings[ix], 0, c->s->seq, c->s->seq, dst, ix);
 }
}
static void
free_list(int n, int ix)
{ List *c, *nxt_s;
 Store *b, *nxt_b;
 (void) ((!!(n >= 0 && n < 3)) || (_assert("n >= 0 && n < 3","reference/upstream/src/cobra_te.c",1539),0));
 for (c = thrl[ix].curstates[n]; c; c = nxt_s)
 { nxt_s = c->nxt;
  c->nxt = thrl[ix].freelist;
  thrl[ix].freelist = c;
  for (b = c->s->bindings[ix]; b; b = nxt_b)
  { nxt_b = b->nxt;
   b->nxt = thrl[ix].free_stored;
   thrl[ix].free_stored = b;
  }
  c->s->bindings[ix] = 0;
  if (states && c->s != &states[c->s->seq])
  { c->s->nxt = thrl[ix].free_state;
   thrl[ix].free_state = c->s;
  }
  c->s = 0;
 }
 thrl[ix].curstates[n] = 0;
}
static int
is_accepting(Store *b, int s, int ix)
{
 if (states[s].accept)
 { add_match(thrl[ix].tcur, thrl[ix].q_now, b, 1, ix);
  if (verbose)
  { printf("%s:%d..", thrl[ix].tcur->fnm, thrl[ix].tcur->lnr);
   if (strcmp(thrl[ix].tcur->fnm, thrl[ix].q_now->fnm) != 0)
   { printf("%s:", thrl[ix].q_now->fnm);
   }
   printf("%d: matches (state %d) bindings: %p\n",
    thrl[ix].q_now->lnr, s, (void *) b);
  }
  free_list(1 - thrl[ix].current, ix);
  copy_list(2, ix, 1 - thrl[ix].current);
  thrl[ix].fullmatch = 1;
  return 1;
 }
 return 0;
}
static Store *
saveas(State *s, char *name, char *text, int ix)
{ Store *b;
 for (b = s->bindings[ix]; b; b = b->nxt)
 { if (strcmp(b->name, name) == 0
  && strcmp(b->text, text) == 0)
  { return (Store *) 0;
 } }
 b = get_store(0, ix);
 b->name = name;
 b->text = text;
 b->bdef = thrl[ix].q_now;
 b->nxt = (Store *) 0;
 return b;
}
static int
recall(State *s, Trans *t, char *text, int ix)
{ Store *b, *c;
 char *name = t->recall;
 if (t->match)
 { for (b = s->bindings[ix]; b; b = b->nxt)
  { if (strcmp(b->name, name) == 0
   && strcmp(b->text, text) == 0)
   { b->ref = thrl[ix].q_now;
    thrl[ix].q_now->bound = b->aref;
    b->aref = thrl[ix].q_now;
    if (verbose)
    { printf(">> matching var %s : %s\n", name, text);
     printf(">> other bindings:\t");
     for (c = s->bindings[ix]; c; c = c->nxt)
     { if (c != b)
      { printf("%s :: %s ", c->name, c->text);
     } }
     printf("<<\n");
    }
    return 1;
  } }
  return 0;
 } else
 { int matched = 0;
  int not_matched = 0;
  for (b = s->bindings[ix]; b; b = b->nxt)
  { if (strcmp(b->name, name) == 0
   && strcmp(b->text, text) == 0)
   { matched++;
   } else
   { not_matched++;
  } }
  if (matched > 0
  && not_matched > 0)
  { c = ((void*)0);
   for (b = s->bindings[ix]; b; b = b->nxt)
   { if (strcmp(b->name, name) == 0
    && strcmp(b->text, text) == 0)
    { if (c)
     { c->nxt = b->nxt;
     } else
     { s->bindings[ix] = b->nxt;
     }
     if (--matched <= 0)
     { break;
     }
    } else
    { c = b;
  } } }
  return (not_matched > 0);
 }
}
static void
move2free(PrimStack *n, int ix)
{
 if (n)
 { PrimStack *m = n;
  while (m->nxt)
  { m = m->nxt;
  }
  m->nxt = thrl[ix].prim_free;
  thrl[ix].prim_free = n;
 }
}
static void
clr_stacks(int ix)
{
 move2free(thrl[ix].prim_stack, ix);
 thrl[ix].prim_stack = (PrimStack *) 0;
 List *c;
 int d;
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { d = c->s->seq;
  (void) ((!!(d >= 0 && d <= Seq)) || (_assert("d >= 0 && d <= Seq","reference/upstream/src/cobra_te.c",1689),0));
  (void) ((!!(thrl[ix].snapshot[d] != ((void*)0))) || (_assert("thrl[ix].snapshot[d] != NULL","reference/upstream/src/cobra_te.c",1690),0));
  thrl[ix].snapshot[d]->p = (PrimStack *) 0;
  thrl[ix].snapshot[d]->n = 0;
 }
}
static PrimStack *
get_prim(int ix)
{ PrimStack *n;
 if (thrl[ix].prim_free)
 { n = thrl[ix].prim_free;
  n->type = n->i_state = 0;
  thrl[ix].prim_free = thrl[ix].prim_free->nxt;
 } else
 { n = (PrimStack *) (void *) ((Ncore==1)?emalloc(sizeof(PrimStack),109):hmalloc(sizeof(PrimStack),ix,109));
 }
 n->t = thrl[ix].q_now;
 return n;
}
static void
mark_prim(int d, int m, int ix)
{
 thrl[ix].prim_stack->type |= m;
 (void) ((!!(d >= 0 && d <= Seq)) || (_assert("d >= 0 && d <= Seq","reference/upstream/src/cobra_te.c",1718),0));
 (void) ((!!(thrl[ix].snapshot[d]->p != ((void*)0))) || (_assert("thrl[ix].snapshot[d]->p != NULL","reference/upstream/src/cobra_te.c",1719),0));
 thrl[ix].snapshot[d]->p->type |= m;
}
static int
check_match(int d, int m, int old, int ix)
{
 (void) ((!!(d >= 0 && d <= Seq)) || (_assert("d >= 0 && d <= Seq","reference/upstream/src/cobra_te.c",1727),0));
 if (thrl[ix].snap_pop[d]->p == ((void*)0))
 { if (verbose)
  { fprintf((__acrt_iob_func(2)), "assert fails: snap_pop[d]->p == NULL\n");
  }
  return old;
 }
 (void) ((!!(thrl[ix].snap_pop[d]->p != ((void*)0))) || (_assert("thrl[ix].snap_pop[d]->p != NULL","reference/upstream/src/cobra_te.c",1736),0));
 if (((thrl[ix].snap_pop[d]->p->type & m) == (uint) m) != (old == 0))
 { if (verbose)
  { printf("\n%s:%d: MATCH  new: %s <%d>  old: %s <%d>  -- %d %d --)\n",
    thrl[ix].q_now->fnm, thrl[ix].q_now->lnr,
    (thrl[ix].snap_pop[d]->p->type & m)?"match ":"mismatch",
    thrl[ix].snap_pop[d]->p->type,
    old?"mismatch":"match",
    thrl[ix].prim_free->i_state,
    d, (1<<d));
  }
  return !(thrl[ix].snap_pop[d]->p->type & m);
 }
 return old;
}
static void
push_prim(int ix)
{ PrimStack *n;
 List *c;
 int d;
 n = get_prim(ix);
 n->nxt = thrl[ix].prim_stack;
 thrl[ix].prim_stack = n;
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { if (!c->s)
  { fprintf((__acrt_iob_func(2)), "push_prim: error\n");
  } else
  { d = c->s->seq;
   (void) ((!!(d >= 0 && d <= Seq)) || (_assert("d >= 0 && d <= Seq","reference/upstream/src/cobra_te.c",1769),0));
   n = get_prim(ix);
   n->nxt = thrl[ix].snapshot[d]->p;
   thrl[ix].snapshot[d]->p = n;
   thrl[ix].snapshot[d]->n += 1;
   if (verbose)
   { printf("Push_prim %s >>> %d\n", n->t->txt, d);
 } } }
}
static void
pop_prim(int ix)
{ PrimStack *n = thrl[ix].prim_stack;
 List *c;
 if (!n)
 { return;
 }
 thrl[ix].prim_stack = n->nxt;
 n->nxt = thrl[ix].prim_free;
 thrl[ix].prim_free = n;
 int d;
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { if (!c->s)
  { fprintf((__acrt_iob_func(2)), "pop_prim:%d: error\n", ix);
  } else
  { d = c->s->seq;
   (void) ((!!(d >= 0 && d <= Seq)) || (_assert("d >= 0 && d <= Seq","reference/upstream/src/cobra_te.c",1799),0));
   n = thrl[ix].snapshot[d]->p;
   if (n)
   { thrl[ix].snapshot[d]->p = n->nxt;
    thrl[ix].snap_pop[d]->p = n;
    thrl[ix].snapshot[d]->n -= 1;
    if (verbose)
    { printf("Pop_prim %s <<< %d\n", n->t->txt, d);
    }
   } else if (0)
   { printf("bad Pop:%d: state %d\n", ix, d);
 } } }
}
static int
check_level(int ix)
{ int rv = 0;
 switch (thrl[ix].q_now->txt[0]) {
 case '}':
 case ')':
 case ']':
  if (!thrl[ix].prim_stack
  || !thrl[ix].prim_stack->t)
  { break;
  }
  if (thrl[ix].prim_stack->t->jmp == thrl[ix].q_now)
  { rv = 2;
  } else
  { rv = 1;
  }
  pop_prim(ix);
  break;
 case '{':
 case '(':
 case '[':
  push_prim(ix);
  break;
 default:
  break;
 }
 return rv;
}
void
clr_matches(int which)
{ Match *m, *nm;
 m = (which == 0) ? matches : old_matches;
 for (; m; m = nm)
 { nm = m->nxt;
  put_match(m);
 }
 if (which == 0)
 { matches = (Match *) 0;
 } else
 { old_matches = (Match *) 0;
 }
}
static Match *
free_m(Match *m)
{ Match *nm;
 nm = m->nxt;
 put_match(m);
 return nm;
}
static void
modify_match(void)
{ Match *m, *prv;
 Prim *q;
__zibra_label("again");
 prv = (Match *) 0;
 for (m = matches; m; prv = m, m = m->nxt)
 { if (!m->from
  || !m->upto)
  { continue;
  }
  for (q = m->from; q && q->seq <= m->upto->seq; q = q->nxt)
  { if (q->mark)
   { continue;
   }
   if (!prv)
   { matches = free_m(m);
   } else
   { prv->nxt = free_m(m);
   }
   __zibra_goto("again");
 } }
}
static void
patterns_show(Named *q, int cnt)
{ FILE *fd = track_fd?track_fd:(__acrt_iob_func(1));
 Match *r;
 int sz = 0;
 if (!q)
 { return;
 }
 for (r = q->m; r; r = r->nxt)
 { sz++;
 }
 if (!gui)
 { if (cnt >= 0)
  { fprintf(fd, "%3d: ", cnt);
  }
  fprintf(fd, "%s, %d patterns", q->nm, sz);
 }
 if (q->msg && strlen(q->msg) > 0)
 { if (gui)
  { fprintf(fd, "%d title %s = %s",
    cnt, q->nm, q->msg);
  } else
  { fprintf(fd, " :: %s", q->msg);
 } }
 fprintf(fd, "\n");
}
static int
patterns_reversed(Named *q, int cnt)
{
 if (!q)
 { return cnt;
 }
 cnt = patterns_reversed(q->nxt, cnt);
 patterns_show(q, cnt);
 return cnt+1;
}
static void
reverse_delete(Named *q)
{ Match *r;
 if (q)
 { reverse_delete(q->nxt);
  r = q->m;
  while (r)
  { r = free_m(r);
 } }
}
static void
set_report(FILE *fd, int n, const char *s)
{
 fprintf(fd, "%d pattern%s stored in set %s\n", n, n==1?"":"s", s);
}
static int
matches2marks(int doclear)
{ Match *m;
 Prim *p;
 int loc_cnt;
 loc_cnt = 0;
 for (m = matches; m; m = m->nxt)
 { p = m->from;
  if (p)
  { p->bound = m->upto;
   if (!p->mark)
   { loc_cnt++;
   }
   p->mark |= 2;
   for (; p; p = p->nxt)
   { if (!p->mark)
    { loc_cnt++;
    }
    p->mark |= 1;
    if (p == m->upto)
    { p->mark |= 8;
     break;
 } } } }
 if (doclear)
 { clr_matches(0);
 }
 return loc_cnt;
}
static int
preserve_matches(void)
{ int p;
 if (!matches)
 { return 0;
 }
 p = do_markups((const char *) SetName);
 if (strlen(SetName) > 0 && p > 0)
 { new_named_set(SetName);
  matches = (Match *) 0;
  if (gui)
  {
  } else if (!json_format && !no_match && !no_display)
  { set_report((__acrt_iob_func(1)), p, SetName);
  }
  return p;
 }
 return matches2marks(1);
}
static
char *
tp_desc(char *t)
{
 if (t && *t != '\0')
 { return t;
 }
 return " ";
}
static void
show_curstate(int rx, int ix)
{ List *c;
 PrimStack *p;
 Store *b;
 printf("%d/%d %d :: %s :: %s :: ", thrl[ix].tcur->lnr,
  thrl[ix].q_now->lnr, rx, thrl[ix].tcur->txt, thrl[ix].q_now->txt);
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { State *s = c->s;
  printf("S%d%s | ", s->seq, s->accept?"*":"");
  for (b = s->bindings[ix]; b; b = b->nxt)
  { printf("<%s::%s> ", b->name, b->text);
  }
 }
 for (p = thrl[ix].prim_stack; p; p = p->nxt)
 { printf("%s... ", p->t?p->t->txt:"?...");
 }
 printf("\n");
}
static void
pattern_matched(Named *curset, int which, int N, int M)
{ Match *m;
 int r, n = 0, p = 0, a, b;
 int first_entry = 1;
 FILE *fd = track_fd?track_fd:(__acrt_iob_func(1));
 char *t;
 int notsamefile = 0;
 int ttag = 0;
 if (verbose)
 { fprintf((__acrt_iob_func(2)), "genmatch>%s\n", curset?curset->nm:"??");
 }
 for (m = matches; m; m = m->nxt)
 { if (!m->from
  || !m->upto)
  { continue;
  }
  if (pattern_filter != ((void*)0)
  && strcmp(pattern_filter, m->from->fnm) != 0)
  { continue;
  }
  if (has_suppress_tags
  && matches_suppress(m->from, m->msg))
  { if (verbose)
   { fprintf((__acrt_iob_func(2)), "%s:%d: warning suppressed by tag match\n",
     m->from->fnm, m->from->lnr);
   }
   continue;
  }
  if (m->from->seq > m->upto->seq)
  { Prim *tmp = m->from;
   m->from = m->upto;
   m->upto = tmp;
  }
  if (strcmp(m->from->fnm, m->upto->fnm) == 0)
  { r = m->upto->lnr - m->from->lnr;
  } else
  { Prim *tmp;
   notsamefile = 1;
   int ln = m->from->lnr;
   r = 1;
   for (tmp = m->from; tmp && tmp->seq <= m->upto->seq; tmp = tmp->nxt)
   { if (tmp->lnr != ln)
    { ln = tmp->lnr;
     r++;
   } }
  }
  if (N >= 0)
  { if (M < 0)
   { if (r < which || r > N)
    { continue;
    }
   } else
   { if (r < N || r > M)
    { continue;
  } } }
  n++;
  if ((N < 0 || M > 0)
  && which != 0
  && n != which)
  { continue;
  }
  if (gui && pattern_filter)
  { fprintf(fd, "tagged %d %d %d %s\n",
    m->from->lnr, m->upto->lnr,
    r, curset->nm);
   continue;
  }
  p++;
  if (json_format)
  { if (m->msg)
   { strncpy(json_msg, m->msg, sizeof(json_msg)-1);
   } else if (strcmp(m->from->fnm, m->upto->fnm) == 0)
   { sprintf(json_msg, "lines %d..%d",
     m->from->lnr, m->upto->lnr);
   } else
   { sprintf(json_msg, "%s:%d..%s:%d",
     m->from->fnm, m->from->lnr,
     m->upto->fnm, m->upto->lnr);
   }
   memset(bvars, 0, sizeof(bvars));
   if (m->bind)
   { Bound *u = m->bind;
    while (u)
    { char vb[512];
     memset(vb, 0, sizeof(vb));
     if (u->bdef
     && u->ref
     && strcmp(u->bdef->txt, u->ref->txt) == 0)
     { snprintf(vb, sizeof(vb), "%s (ln %d..%d)",
       u->bdef->txt, u->bdef->lnr, u->ref->lnr);
      if (strlen(bvars) + strlen(vb) + 3 < sizeof(bvars))
      { if (bvars[0] != '\0')
       { strcat(bvars, ", ");
       }
       strcat(bvars, vb);
     } }
     u = u->nxt;
   } }
   t = curset->msg?curset->msg:curset->nm;
   if (!opened)
   { fprintf(fd, "[\n");
    opened = 1;
    first_entry = 1;
    closed = 0;
   } else if (closed)
   { fprintf(fd, ",[\n");
    opened = 1;
    first_entry = 1;
    closed = 0;
   }
   json_match(curset->nm, t, json_msg, m->from, m->upto, first_entry);
   first_entry = 0;
  } else
  {
   if (p == 1 && curset->msg)
   { fprintf(fd, "%s=== %s ===\n",
     gui?"\n":"",
     curset->msg);
   }
   if (p > 1 && !unnumbered && !tgrep)
   { fprintf(fd, "\n");
   }
   if (!unnumbered)
   { fprintf(fd, "%d: ", n);
    if (Nfiles > 1)
    { fprintf(fd, "%s:", m->from?m->from->fnm : "?");
    }
    fprintf(fd, "%d", m->from?m->from->lnr:0);
    if ((m->from
    && m->upto
    && m->from->lnr != m->upto->lnr)
    || notsamefile)
    { fprintf(fd, "..%s%d",
      notsamefile?"*":"",
      m->upto?m->upto->lnr:0);
    }
    if (r > 0)
    { fprintf(fd, " (%d lines)\n", r);
    }
   } else
   {
   }
   if (m->bind)
   { Bound *q;
    int heading = 0;
    ttag = 0;
    if (m->bind->bdef
                          )
    { heading++;
     fprintf(fd, "\tbound variable matches:");
     fprintf(fd, " %s: (ln %d)",
      m->bind->bdef->txt, m->bind->bdef->lnr);
     if (m->bind->ref)
     {
       fprintf(fd, " :%s (ln %d)",
      m->bind->ref->txt, m->bind->ref->lnr);
       ttag = m->bind->ref->lnr;
       if (m->bind->aref->bound)
       { Prim *g;
      fprintf(fd, " [also: ");
      for (g = m->bind->aref->bound; g; g = g->bound)
      { fprintf(fd, "ln %d%s", g->lnr, g->bound?", ":"");
      }
      fprintf(fd, "]");
     } }
     fprintf(fd, "\n");
    }
    for (q = m->bind->nxt; q; q = q->nxt)
    { if (q->nxt == q)
     { q->nxt = 0;
      fprintf((__acrt_iob_func(2)), "internal error: pattern_matched\n");
     }
     if (!q->bdef
     || !q->ref)
     { continue;
     }
     if (!heading)
     { heading++;
      fprintf(fd, "\tbound variable matches:");
     }
     fprintf(fd, ", %s: (ln %d)",
      q->bdef->txt, q->bdef->lnr);
     fprintf(fd, ", :%s (ln %d)",
      q->ref->txt, q->ref->lnr);
     fprintf(fd, "\n");
    }
   }
   if (!tgrep && (unnumbered || r == 0))
   { fprintf(fd, "\n");
   }
   a = m->from->lnr;
   b = m->upto->lnr;
   if (no_display && r > 5)
   { if (gui)
    { show_line(fd, m->from->fnm, 0, a, a+2, 0);
     fprintf(fd, "...\n");
     show_line(fd, m->upto->fnm, 0, b-2, b, 0);
    } else
    { show_line(fd, m->from->fnm, 0, a, a+1, 0);
     fprintf(fd, "...\n");
     if (notsamefile)
     { char *bnm = strrchr(m->upto->fnm, '/');
      fprintf(fd, "%s", bnm?bnm:m->upto->fnm);
     }
     show_line(fd, m->upto->fnm, 0, b-1, b, 0);
    }
   } else
   {
    if (r == 0 && gui)
    { int omark = m->from->mark;
     m->from->mark = 1;
     switch (display_mode) {
     case 1:
      list("0", "");
      break;
     case 3:
      reproduce(n, "0");
      break;
     case 2:
     default:
      show_line(fd, m->from->fnm, 0, a-5, a+5, a);
      break;
     }
     m->from->mark = omark;
    } else
    { if (strcmp(m->from->fnm, m->upto->fnm) == 0)
     { int req = 0;
      if (tgrep && !unnumbered && a == b)
      { unnumbered = req = 1;
      }
      show_line(fd, m->from->fnm, 0, a, b, ttag);
      if (req)
      { unnumbered = req = 0;
      }
     } else
     { show_line(fd, m->from->fnm, 0, a-1, a+5, a);
      fprintf(fd, " ...");
      if (notsamefile)
      { char *bnm = strrchr(m->upto->fnm, '/');
       fprintf(fd, "%s", bnm?bnm:m->upto->fnm);
      }
      fprintf(fd, "\n");
      show_line(fd, m->upto->fnm, 0, b-5, b+1, a);
    } }
  } }
  if (which != 0
  && n == which)
  { break;
  }
 }
 if (opened && p > 0)
 { fprintf(fd, "]\n");
  closed = 1;
 }
 if (!gui && !no_display && !tgrep)
 { fprintf(fd, "\n%d pattern%s\n", p, p!=1?"s":"");
 }
 fflush(fd);
}
static void
pattern_full(int which, int N, int M)
{ Prim *p;
 int r = 0, n = 0, k;
 int lst, bv = 0;
 int hits = 0;
 int total = 0;
 FILE *fd = track_fd?track_fd:(__acrt_iob_func(1));
 Prim *ttcur;
 for (ttcur = prim; ttcur; ttcur = ttcur?ttcur->nxt:0)
 { if (!(ttcur->mark & 2))
  { continue;
  }
  if (!ttcur->bound)
  { fprintf(fd, "%s:%d: bound not set, skipping\n",
    ttcur->fnm, ttcur->lnr);
   continue;
  }
  if (pattern_filter != ((void*)0)
  && strcmp(pattern_filter, ttcur->fnm) != 0)
  { continue;
  }
  total++;
  if (N >= 0)
  { k = ttcur->lnr;
   for (p = ttcur, r = 1; p; p = p->nxt)
   { if (p->lnr != k)
    { k = p->lnr;
     r++;
    }
    if (p == ttcur->bound)
    { break;
   } }
   if (M < 0)
   { if (r < which || r > N)
    { continue;
    }
   } else
   { if (r < N || r > M)
    { continue;
  } } }
  n++;
  if ((N < 0 || M > 0)
  && which != 0
  && n != which)
  { continue;
  }
  hits++;
  lst = ttcur->lnr;
  fprintf(fd, "%s:%d..", ttcur->fnm, lst);
  if (strcmp(ttcur->fnm, ttcur->bound->fnm) != 0)
  { fprintf(fd, "%s:", ttcur->bound->fnm);
  }
  fprintf(fd, "%d", ttcur->bound->lnr);
  if (r > 0)
  { fprintf(fd, " (%d lines)\n", r);
  } else
  { fprintf(fd, "\n");
  }
  for (p = ttcur; p; p = p->nxt)
  { if (p->mark & 4)
   { fprintf(fd, "bound var '%s', line %d\n", p->txt, p->lnr);
    bv = p->lnr;
   }
   if (p == ttcur->bound)
   { break;
  } }
  if (no_display && ttcur->bound->lnr+4 > lst)
  { show_line(fd, ttcur->fnm, 0, lst, lst+1, bv);
   fprintf(fd, "...\n");
   show_line(fd, ttcur->fnm, 0, ttcur->bound->lnr-1, ttcur->bound->lnr, bv);
  } else
  { show_line(fd, ttcur->fnm, 0, lst, ttcur->bound->lnr, bv);
  }
  if (which != 0
  && N < 0
  && M < 0)
  { break;
 } }
 if (which == 0
 || M < 0)
 { fprintf(fd, "%d of %d patterns printed\n", hits, total);
 }
}
static void
dp_usage(const char *s, int nr)
{
 printf("dp: unrecognized option '%s'", s);
 if (nr)
 { printf(" (nr=%d)", nr);
 }
 printf("\n");
 dp_help();
}
static void
dp_all(int a, int b, int c)
{ Match *pm = matches;
 Named *x;
 for (x = namedset; x; x = x->nxt)
 { matches = x->m;
  if (matches)
  { pattern_matched(x, a, b, c);
 } }
 matches = pm;
}
static void
strip_escapes(char *c)
{
 while (*c != '\0')
 { if (*c == '\\')
  { *c = ' ';
   if (*(c+1) == '|'
   && *(c+2) == '\\'
   && *(c+3) == '|')
   { *(c+1) = '|';
    *(c+2) = '|';
    *(c+3) = ' ';
  } }
  c++;
 }
}
static Lextok *
parse_constraint(char *c)
{ char *ob = b_cmd;
 char *oy = yytext;
 Lextok *rv = ((void*)0);
 strip_escapes(c);
 b_cmd = yytext = c;
 rv = prep_eval();
 b_cmd = ob;
 yytext = oy;
 return rv;
}
static void
store_constraint(int n, Lextok *p)
{
 if (n < 0 || n >= 256)
 { fprintf((__acrt_iob_func(2)), "error: constraint %d out of range (max %d)\n",
   n, 256);
  return;
 }
 if (constraints[n]
 && p != constraints[n]
 && verbose
 && !json_format
 && !no_match
 && !no_display)
 { fprintf((__acrt_iob_func(2)), "warning: constraint %d redefined\n", n);
 }
 constraints[n] = p;
}
static int
is_brace(const char t)
{
 switch (t) {
 case '{':
 case '}':
 case '(':
 case ')':
 case '[':
 case ']':
  return 1;
 default:
  break;
 }
 return 0;
}
static int
get_positions(char *t)
{ int n;
 while (*t != '\0')
 { if ((*t == '<' || *t == '@')
  && isdigit((int) *(t+1)))
  { if (*t == '@'
   && is_brace(*(t-1)))
   { t++;
    continue;
   }
   n = atoi(t+1);
   if (n >= 256
   || n < 0)
   { printf("error: bad position or constraint nr %d\n", n);
    return -1;
   }
   break;
  }
  t++;
 }
 return (*t == '<');
}
static char *
get_constraints(char *t)
{ char *s, *r, *v, *c, *d;
 int nr, nest;
 Lextok *p;
 for (s = t; *s != '\0'; s++)
 { if (*s == '@'
  && isdigit((int) *(s+1))
  && !is_brace(*(s-1)))
  { break;
 } }
 if (*s == '\0')
 { for (nr = 0; nr < 256; nr++)
  { constraints[nr] = 0;
  }
  return t;
 }
 v = r = (char *) emalloc(strlen(t)+1, 110);
 for (s = t; *s != '\0'; s++)
 { if (*s != '@'
  || is_brace(*(s-1))
  || !isdigit((int) *(s+1)))
  { *v++ = *s;
  } else
  { s++;
   nr = atoi(s);
   while (isdigit((int) *s)
   || (((int) *s) == ' ' || ((int) *s) == '\t'))
   { s++;
   }
   if (*s == '\\')
   { s++;
   }
   if (*s != '(' || !strchr(s, ')'))
   { fprintf((__acrt_iob_func(2)), "error: missing '(...)' after @%d, saw '%c'\n", nr, *s);
    r = ((void*)0);
    break;
   }
   c = d = (char *) emalloc(strlen(s)+1, 110);
   nest = 0;
   while (*s != '\0' && (*s != ')' || nest > 1))
   { if (*s == '(')
    { nest++;
    } else if (*s == ')')
    { nest--;
    }
    *d++ = *s++;
   }
   if (*(d-1) == '\\')
   { *(d-1) = ')';
   } else
   { *d++ = ')';
   }
   *d = '\0';
   fflush((__acrt_iob_func(1)));
   *(d-1) = '\0';
   p = parse_constraint(c+1);
   if (p)
   { store_constraint(nr, p);
    if (verbose>1)
    { printf("constraint %d = '%s' -- parses: %p\n",
      nr, c+1, (void *) p);
    }
   } else
   { if (verbose)
    { fprintf((__acrt_iob_func(2)), "constraint %d (%s) fails to parse\n", nr, c+1);
    }
    r = ((void*)0);
    break;
 } } }
 return r;
}
static Bound *
clone_bound(Bound *b)
{ Bound *r, *n;
 Bound *cloned = (Bound *) 0;
 for (r = b; r; r = r->nxt)
 { n = get_bound();
  n->bdef = r->bdef;
  n->ref = r->ref;
  n->aref = r->aref;
  n->nxt = cloned;
  cloned = n;
 }
 return cloned;
}
static void
set_union(Match *a, Match *b)
{ Match *m, *p, *q = a;
 Named *n;
 Match *om = matches;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
__zibra_label("L"); for (m = q; m; m = m->nxt)
 { p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 if (q == a)
 { q = b;
  __zibra_goto("L");
 }
 matches = om;
 if (gui)
 { printf("%d matches stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((__acrt_iob_func(1)), cnt, SetName);
 }
}
static int
has_element(Match *b, Match *m)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (n->from == m->from
  && n->upto == m->upto)
  { return 1;
 } }
 return 0;
}
static void
set_difference(Match *a, Match *b, int how)
{ Match *m, *p;
 Named *n;
 Match *om = matches;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (has_element(b, m) == how)
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d matches stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((__acrt_iob_func(2)), cnt, SetName);
 }
}
static void
copy_set(const char *s)
{ Match *m, *p;
 Named *n, *x;
 Match *om = matches;
 int cnt = 0;
 x = findset(s, 0);
 (void) ((!!(x)) || (_assert("x","reference/upstream/src/cobra_te.c",2764),0));
 matches = (Match *) 0;
 new_named_set(SetName);
 matches = om;
 n = namedset;
 n->msg = x->msg;
 for (m = x->m; m; m = m->nxt)
 { p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((__acrt_iob_func(2)), cnt, SetName);
 }
}
static int
a_contains_b(Match *a, Match *b)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (n->from >= a->from
  && n->upto <= a->upto)
  { return 1;
 } }
 return 0;
}
static int
a_meets_b(Match *a, Match *b)
{ Match *n;
 Prim *p;
 if (!a->upto)
 { return 0;
 }
 p = a->upto->nxt;
 for (n = b; n; n = n->nxt)
 { if (n->from == p)
  { return 1;
 } }
 return 0;
}
static int
a_precedes_b(Match *a, Match *b)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (n->upto
  && n->upto < a->from)
  { return 1;
 } }
 return 0;
}
static int
a_overlaps_b(Match *a, Match *b)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (a->from < n->from
  && a->upto >= n->from
  && a->upto <= n->upto)
  { return 1;
 } }
 return 0;
}
static void
set_during(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_contains_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((__acrt_iob_func(2)), cnt, SetName);
 }
}
static void
set_meets(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_meets_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((__acrt_iob_func(2)), cnt, SetName);
 }
}
static void
set_precedes(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_precedes_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((__acrt_iob_func(2)), cnt, SetName);
 }
}
static void
set_overlaps(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_overlaps_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((__acrt_iob_func(2)), cnt, SetName);
 }
}
static void
strip_quotes(char *s)
{
 if (*s == '"' || *s == '\'')
 { memcpy(s, s+1, strlen(s));
 }
 while (*s != '\0')
 { if (*s == '"' || *s == '\'')
  { if (*(s+1) == '\0')
   { *s = '\0';
    break;
   } else
   { *s = ' ';
  } }
  s++;
 }
}
static void
new_subset(const char *s, Prim *lst)
{ Prim *nm;
 for (nm = lst; nm; nm = nm->nxt)
 { add_pattern(s, "subset", nm->jmp, nm->bound, 0);
 }
}
static void
set_slice(const char *Target, const char *Source, char *Constraint)
{ Lextok c, *d;
 Named *x;
 x = findset(Source, 1);
 if (!x)
 { return;
 }
 while (*Constraint == ' ' || *Constraint == '\t')
 { Constraint++;
 }
 if (*Constraint == '(')
 { d = parse_constraint(Constraint);
 } else
 { set_string_type(&c, Constraint);
  d = &c;
 }
 clone_set(x, d);
 slice_set(x, d, 1);
 new_subset(Target, x->cloned);
}
static void
clone_set(Named *x, Lextok *constraint)
{ Prim *q = ((void*)0);
 Match *y;
 Prim *r;
 Bound *b;
 int n;
 if (x->cloned
 && constraint == ((void*)0)
 && x->constraint == 0)
 { return;
 }
 for (y = x->m; y; y = y->nxt)
 { r = (Prim *) emalloc(sizeof(Prim), 144);
  r->txt = "Pattern";
  r->typ = x->nm;
  r->fnm = y->from?y->from->fnm:"fnm";
  r->lnr = y->from?y->from->lnr:0;
  r->seq = Seq++;
  r->jmp = y->from;
  r->bound = y->upto;
  if (y->bind)
  { n = 0;
   for (b = y->bind; b && n < 4; b = b->nxt)
   { if (b->bdef && b->ref)
    { r->mbnd[n++] = b->bdef;
     r->mbnd[n++] = b->ref;
    }
    if (b == b->nxt)
    { b->nxt = 0;
     fprintf((__acrt_iob_func(2)), "internal error: clone_set\n");
  } } }
  r->nxt = q;
  if (q)
  { q->prv = r;
  }
  q = r;
 }
 x->cloned = q;
 x->constraint = (constraint != ((void*)0));
}
static Prim *
clone_all(Lextok *constraint, int ix)
{ Named *x;
 Prim *t, *h = ((void*)0);
 for (x = namedset; x; x = x->nxt)
 { clone_set(x, constraint);
  if (x->cloned)
  { if (h)
   { t = x->cloned;
    while (t->nxt)
    { t = t->nxt;
    }
    t->nxt = h;
   }
   h = x->cloned;
   x->cloned = ((void*)0);
 } }
 if (!h)
 { h = (Prim *) hmalloc(sizeof(Prim), ix, 143);
  h->seq = 0;
 }
 return h;
}
static void
pe_search_range(Prim *from, Prim *upto, int ix)
{
 pe_search(from, upto, ix);
}
static void *
pe_search_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 pe_search_range(from, upto, *i);
 return ((void*)0);
}
static void
pe_search(Prim *from, Prim *upto, int ix)
{ List *c;
 Trans *t;
 State *s;
 Trans dummy;
 char *m;
 char *p;
 int anychange = 0;
 int mustbreak = 0;
 int rx;
 int tmx;
 memset(&dummy, 0, sizeof(Trans));
 for (thrl[ix].tcur = from;
  thrl[ix].tcur && thrl[ix].tcur->seq <= upto->seq;
  thrl[ix].tcur = thrl[ix].tcur->nxt)
 {
  if (Topmode && thrl[ix].tcur->mark == 0)
  { continue;
  }
  free_list(thrl[ix].current, ix);
  free_list(1 - thrl[ix].current, ix);
  copy_list(2, ix, thrl[ix].current);
  clr_stacks(ix);
  if (stream == 1
  && thrl[ix].tcur->seq + 100 > plst->seq)
  { Prim *place = thrl[ix].tcur;
   if (add_stream(thrl[ix].tcur))
   { thrl[ix].tcur = place;
   } else
   { stream = 2;
  } }
  for (thrl[ix].q_now = thrl[ix].tcur; thrl[ix].q_now; thrl[ix].q_now = thrl[ix].q_now->nxt)
  {
   if (!across_file_match
   && thrl[ix].q_now->fnm != thrl[ix].tcur->fnm)
   { if (verbose)
    { printf("stop match attempt at file boundary\n");
    }
    break;
   }
   anychange = 0;
   if (*(thrl[ix].q_now->txt+1) == '\0')
   { rx = check_level(ix);
   } else
   { rx = 0;
   }
   if (verbose)
   { show_curstate(rx, ix);
   }
   for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
   { s = c->s;
    if (!has_positions
    && s->seq < 256
    && constraints[s->seq])
    {
     thrl[ix].e_bindings = s->bindings[ix];
     if (!evaluate(thrl[ix].q_now, constraints[s->seq], 1, ix))
     { if (verbose)
      { printf("S%d: constraint does not hold\n", s->seq);
      }
      continue;
    } }
    for (t = s->trans; t; t = t->nxt)
    { if (verbose)
     { printf("\tcheck %d->%d	%s, pat: '%s',  %s,  %s\t:: nxt S%d",
       s->seq, t->dest,
       t->match?"match":"-nomatch-",
       t->pat?t->pat:" -nopat- ",
       t->recall?"recall":"-norecall-",
       t->or?"or":"no_or",
       (c->nxt && c->nxt->s)?c->nxt->s->seq:-1);
      if (t->cond)
      { printf(" <constraint %d>\n", t->cond);
      } else
      { printf("\n");
     } }
     if (has_positions
     && t->cond)
     { thrl[ix].e_bindings = s->bindings[ix];
      if (!evaluate(thrl[ix].q_now, constraints[t->cond], 1, ix))
      { if (verbose)
       { printf("\tconstraint %d fails (S%d -> S%d) <%s>\n",
         t->cond, s->seq, t->dest, thrl[ix].q_now->txt);
       }
       continue;
      } else if (verbose)
      { printf("\t%s:%d: '%s' constraint %d holds (%d) (S%d -> S%d)\n",
        thrl[ix].q_now->fnm, thrl[ix].q_now->lnr, thrl[ix].q_now->txt,
        t->cond,
        (thrl[ix].q_now->jmp?thrl[ix].q_now->jmp->lnr:0) - thrl[ix].q_now->lnr,
        s->seq, t->dest);
     } }
     if (!t->pat)
     { if (!t->match)
      { if (thrl[ix].q_now->prv)
       { thrl[ix].q_now = thrl[ix].q_now->prv;
       } else
       { fprintf((__acrt_iob_func(2)), "%s:%d: re error for . (s%d->s%d) <%p>\n",
        thrl[ix].tcur->fnm, thrl[ix].tcur->lnr,
        s->seq, t->dest,
        (void *) t->nxt);
         break;
       }
      } else
      {
       if (thrl[ix].q_now->txt[0] == '{'
       || thrl[ix].q_now->txt[0] == '('
       || thrl[ix].q_now->txt[0] == '[')
       { if (verbose)
        { printf("\timplicit . match of %s\n",
          thrl[ix].q_now->txt);
        }
        (void) ((!!(thrl[ix].prim_stack)) || (_assert("thrl[ix].prim_stack","reference/upstream/src/cobra_te.c",3317),0));
        mark_prim(c->s->seq, 1, ix);
        if ((ulong) Seq < 8*sizeof(uint))
        { thrl[ix].prim_stack->i_state |= (1 << s->seq);
        } else
        { thrl[ix].prim_stack->i_state = s->seq;
        }
       } else if (rx)
       { int mismatch;
        if (verbose)
        { printf("\timplicit . match of '%s' :: ",
          thrl[ix].q_now->txt);
        }
        (void) ((!!(thrl[ix].prim_free)) || (_assert("thrl[ix].prim_free","reference/upstream/src/cobra_te.c",3331),0));
        if ((ulong) Seq < 8*sizeof(uint))
        { mismatch = !(thrl[ix].prim_free->i_state & (1 << s->seq));
        } else
        { mismatch = (thrl[ix].prim_free->i_state != (uint) s->seq);
        }
        mismatch = check_match(s->seq, 1, mismatch, ix);
        if (!(thrl[ix].prim_free->type & 1)
        || mismatch)
        {
         if (verbose)
         { printf("rejected [%d %d %d]\n",
           thrl[ix].prim_free->type,
           thrl[ix].prim_free->i_state,
           s->seq);
         }
         continue;
        } else
        { if (verbose)
         { printf("accepted (%d)\n",
           thrl[ix].prim_free->type);
      } } } }
      mk_active(s->bindings[ix], 0, s->seq, t->dest, 1-thrl[ix].current, ix);
      anychange = 1;
      if (is_accepting(s->bindings[ix], t->dest, ix))
      {
       __zibra_goto("L");
      }
      continue;
     }
     if (t->recall)
     {
      if (recall(c->s, t, thrl[ix].q_now->txt, ix))
      { if (!t->match
       && (thrl[ix].q_now->txt[0] == '{'
         || thrl[ix].q_now->txt[0] == '('
         || thrl[ix].q_now->txt[0] == '['))
       { if (verbose)
        { printf("\timplicit ^ match of %s\n",
          thrl[ix].q_now->txt);
        }
        (void) ((!!(thrl[ix].prim_stack)) || (_assert("thrl[ix].prim_stack","reference/upstream/src/cobra_te.c",3385),0));
        mark_prim(c->s->seq, 1, ix);
        if ((ulong) Seq < 8*sizeof(uint))
        { thrl[ix].prim_stack->i_state |= (1 << s->seq);
        } else
        { thrl[ix].prim_stack->i_state = s->seq;
        }
       }
       if (!t->match && rx)
       { int mismatch;
        if (verbose)
        { printf("\timplicit ^ MATCH of '%s' :: ",
          thrl[ix].q_now->txt);
        }
        (void) ((!!(thrl[ix].prim_free)) || (_assert("thrl[ix].prim_free","reference/upstream/src/cobra_te.c",3400),0));
        if ((ulong) Seq < 8*sizeof(uint))
        { mismatch = !(thrl[ix].prim_free->i_state & (1 << s->seq));
        } else
        { mismatch = (thrl[ix].prim_free->i_state != (ulong) s->seq);
        }
        mismatch = check_match(s->seq, 1, mismatch, ix);
        if (!(thrl[ix].prim_free->type & 1)
        || mismatch)
        {
         if (verbose)
         { printf("rejected.\n");
         }
         continue;
        }
        if (verbose)
        { printf("accepted (%d)\n",
          thrl[ix].prim_free->type);
        }
       }
       mk_active(s->bindings[ix], 0, s->seq, t->dest, 1-thrl[ix].current, ix);
       anychange = 1;
       if (is_accepting(s->bindings[ix], t->dest, ix))
       {
        __zibra_goto("L");
      } }
      continue;
     }
     if (t->or)
     { Range *r;
      if (t->match)
      { for (r = t->or; r; r = r->or)
       { if (*(r->pat) == '@')
        { m = tp_desc(thrl[ix].q_now->typ);
         p = r->pat+1;
        } else
        { m = thrl[ix].q_now->txt;
         p = r->pat;
         if (strcmp(p, ".") == 0)
         { __zibra_goto("is_match");
         }
        }
        if (*p == '/'
        && strlen(p) > 1)
        { regex_t *z = te_regstart(p+1, 2, ix);
         tmx = z?regexec((z), (m), 0,0,0):0;
        } else if (*p == '\\')
        { tmx = strcmp(m, p+1);
        } else
        { if (*(r->pat) == '@'
         && strcmp(p, "const") == 0)
         { tmx = strncmp(m, "const", 5);
         } else
         { tmx = strcmp(m, p);
        } }
        if (tmx == 0)
        { if (verbose)
         { printf("regex matches -> accept\n");
         }
         __zibra_goto("is_match");
        }
        if (*p == ':' && *(p+1) != '\0')
        { dummy.recall = (p+1);
         if (verbose)
         { printf("\tbound var ref '%s' vs '%s'\n",
           p, m);
         }
         if (recall(c->s, &dummy, m, ix))
         { if (verbose)
          { printf(" matched\n");
          }
          __zibra_goto("is_match");
         } else if (verbose)
         { printf(" not matched\n");
         }
        } else if (strcmp(m, p) == 0)
        { __zibra_goto("is_match");
       } }
       continue;
      } else
      { for (r = t->or; r; r = r->or)
       { if (*(r->pat) == '@')
        { m = tp_desc(thrl[ix].q_now->typ);
         p = r->pat+1;
         if (strcmp(m, p) == 0
         || (strcmp(p, "const") == 0
         && strncmp(m, "const", 5) == 0))
         { break;
         }
        } else
        { m = thrl[ix].q_now->txt;
         p = r->pat;
         if (*p == '/'
         && strlen(p) > 1)
         { regex_t *z = te_regstart(p+1, 3, ix);
          tmx = z?regexec((z), (m), 0,0,0):0;
         } else if (*p == '\\')
         { tmx = strcmp(m, p+1);
         } else
         { tmx = strcmp(m, p);
         }
         if (tmx == 0)
         { if (verbose)
          { printf("regex matches -> reject\n");
          }
          break;
         }
         if (*p == ':' && *(p+1) != '\0')
         { dummy.recall = (p+1);
          if (verbose)
          { printf("\tbound var ^'%s' vs '%s'\t",
            p, m);
          }
          if (recall(c->s, &dummy, m, ix))
          { if (verbose)
           { printf(" matching\n");
           }
           continue;
          } else if (verbose)
          { printf(" not matching\n");
          }
          break;
         } else if (strcmp(m, p) == 0)
         { break;
       } } }
       if (r)
       { continue;
       }
       __zibra_goto("is_match");
     } }
     if (*(t->pat) == '@')
     { m = tp_desc(thrl[ix].q_now->typ);
      p = t->pat+1;
     } else
     { m = thrl[ix].q_now->txt;
      p = t->pat;
      if (p[1] == '@' && isdigit((int) p[2]))
      { int nr = atoi(&p[2]);
       switch (p[0]) {
       case '{':
        if (thrl[ix].q_now->curly == nr)
        { p = "{";
        }
        break;
       case '(':
        if (thrl[ix].q_now->round == nr)
        { p = "(";
        }
        break;
       case '[':
        if (thrl[ix].q_now->bracket == nr)
        { p = "[";
        }
        break;
       default:
        break;
       }
      }
     }
     if (*p == '/'
     && strlen(p) > 1)
     {
      tmx = regexec((t->t), (m), 0,0,0);
     } else if (*p == '\\')
     { tmx = strcmp(m, p+1);
     } else
     { if (*(t->pat) == '@'
      && strcmp(p, "const") == 0)
      { tmx = strncmp(m, "const", 5);
      } else
      { tmx = strcmp(m, p);
     } }
     if (t->match != (tmx != 0))
     { if (*(m+1) == '\0')
      {
       if (t->match)
       { if (*m == '{' || *m == '(' || *m == '[')
        {
         if (verbose)
         { printf("\texplicit match of %s\n", m);
         }
         (void) ((!!(thrl[ix].prim_stack)) || (_assert("thrl[ix].prim_stack","reference/upstream/src/cobra_te.c",3608),0));
         mark_prim(c->s->seq, 2, ix);
        }
        if (rx)
        {
         if (verbose)
         { printf("\texplicit match of '%s' :: ", m);
         }
         (void) ((!!(thrl[ix].prim_free)) || (_assert("thrl[ix].prim_free","reference/upstream/src/cobra_te.c",3617),0));
         if (!(thrl[ix].prim_free->type & 2))
         {
          if (verbose)
          { printf("rejected..\n");
          }
          continue;
         }
         if (verbose)
         { printf("accepted\n");
         }
         if (rx == 2)
         { mustbreak = 1;
          leave_state(c->s->seq, 1-thrl[ix].current, ix);
      } } } }
  __zibra_label("is_match");
      if (t->saveas)
      { Store *b;
       b = saveas(s, t->saveas, thrl[ix].q_now->txt, ix);
       if (verbose)
       { printf("==%s:%d: New Binding: %s -> %s (%p)\n",
         thrl[ix].q_now->fnm, thrl[ix].q_now->lnr,
         t->saveas, thrl[ix].q_now->txt, (void *) b);
       }
       mk_active(s->bindings[ix], b, s->seq, t->dest, 1-thrl[ix].current, ix);
      } else
      { mk_active(s->bindings[ix], 0, s->seq, t->dest, 1-thrl[ix].current, ix);
      }
      anychange = 1;
      if (is_accepting(s->bindings[ix], t->dest, ix))
      { if (verbose)
       { printf("\t\tgoto L (%d -> %d) anychange: %d\n",
         s->seq, t->dest, anychange);
       }
       __zibra_goto("L");
      }
     }
     if (mustbreak)
     { mustbreak = 0;
      break;
     }
    }
   }
  __zibra_label("L"); mustbreak = 0;
   free_list(thrl[ix].current, ix);
   if (anychange)
   { thrl[ix].current = 1 - thrl[ix].current;
    if (thrl[ix].fullmatch)
    { thrl[ix].fullmatch = 0;
     break;
    }
   } else
   { break;
   }
  }
 }
}
int
json_convert(const char *s)
{ Named *ns;
 Match *m;
 int n = 0;
 ns = findset(s, 1);
 if (ns && ns->m)
 { m = matches;
  matches = ns->m;
  (void) do_markups(s);
  n = matches2marks(0);
  matches = m;
 }
 return n;
}
void
undo_matches(void)
{ Match *tmp;
 tmp = matches;
 matches = old_matches;
 old_matches = tmp;
}
void
patterns_create(void)
{ Match *om = matches;
 Match *p;
 Prim *w;
 int p_cnt = 0;
 int m_cnt = 0;
 matches = (Match *) 0;
 for (w = prim; w; w = w?w->nxt:w)
 { if (w->mark == 0)
  { continue;
  }
  m_cnt++;
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = w;
  while (w && w->mark)
  { w = w->nxt;
   m_cnt++;
  }
  p->upto = (w && w->prv)?w->prv:plst;
  p->nxt = matches;
  matches = p;
  p_cnt++;
 }
 if (p_cnt > 0)
 { new_named_set(SetName);
 }
 matches = om;
 if (gui)
 { printf("%d matches stored in %s (patterns_create)\n", p_cnt, SetName);
 } else
 { if (verbose
  || (!json_format
   && !no_match
   && !no_display))
  { printf("%d marks -> %d patterns stored in %s\n", m_cnt, p_cnt, SetName);
 } }
}
void
patterns_json(char *s)
{ Named *q;
 Match *m;
 char *t;
 int first_entry = 1;
 q = findset(s, 0);
 if (!q)
 { if (!json_format && !no_display && !no_match)
  { fprintf((__acrt_iob_func(2)), "pattern set '%s' not found\n", s);
  }
  return;
 }
 for (m = q->m; m; m = m->nxt)
 { if (has_suppress_tags
  && matches_suppress(m->from, m->msg))
  { if (verbose)
   { fprintf((__acrt_iob_func(2)), "%s:%d: warning suppressed by tag match\n",
     m->from->fnm, m->from->lnr);
   }
   continue;
  }
  if (m->msg)
  { strncpy(json_msg, m->msg, sizeof(json_msg)-1);
  } else if (strcmp(m->from->fnm, m->upto->fnm) == 0)
  { sprintf(json_msg, "lines %d..%d",
    m->from->lnr, m->upto->lnr);
  } else
  { sprintf(json_msg, "%s:%d..%s:%d",
    m->from->fnm, m->from->lnr,
    m->upto->fnm, m->upto->lnr);
  }
  t = q->msg?q->msg:q->nm;
  json_match(s, t, json_msg, m->from, m->upto, first_entry);
  first_entry = 0;
 }
}
void
patterns_list(char *s)
{
 if (strlen(s) > 0)
 { patterns_show(findset(s, 1), -1);
 } else
 { (void) patterns_reversed(namedset, 1);
 }
}
void
patterns_rename(char *s)
{ Named *q;
 char *p = s;
 if (!s)
 { fprintf((__acrt_iob_func(2)), "usage: ps rename A B\n");
  return;
 }
 while (*p != ' ' && *p != '\0')
 { p++;
 }
 if (*p == ' ')
 { *p = '\0';
  p++;
 } else
 { fprintf((__acrt_iob_func(2)), "usage: ps rename A B\n");
  return;
 }
 q = findset(s, 1);
 if (q)
 { if (strlen(p) > strlen(s))
  { q->nm = (char *) emalloc(strlen(p)+1, 145);
  }
  strcpy(q->nm, p);
 }
}
void
patterns_delete(void)
{ Named *q, *pq = ((void*)0);
 Match *r;
 if (strcmp(SetName, "*") == 0
 || strcmp(SetName, "all") == 0)
 { reverse_delete(namedset);
  namedset = 0;
  return;
 }
 for (q = namedset; q; pq = q, q = q->nxt)
 { if (strcmp(q->nm, SetName) == 0
  && strlen(SetName) == strlen(q->nm))
  { if (pq)
   { pq->nxt = q->nxt;
   } else
   { namedset = q->nxt;
   }
   q->nxt = ((void*)0);
   r = q->m;
   while (r)
   { r = free_m(r);
   }
   if (!json_format && !no_match && !no_display)
   { printf("pattern set '%s' deleted\n", SetName);
   }
   return;
 } }
 if (!json_format && !no_match && !no_display)
 { fprintf((__acrt_iob_func(2)), "pattern set '%s' not found\n", SetName);
 }
}
void
dp_help(void)
{
 printf("dp *			# display all results from all current pattern sets\n");
 printf("dp setname		# display all results of one specific pattern set\n");
 printf("dp [setname *] n		# display only the n-th match\n");
 printf("dp [setname *] N M	# display only matches from N to M lines long\n");
 printf("dp [setname *] n N M	# display only the n-th match within the given length range\n");
 printf("dp filter file.c	# restrict output of dp commands to matches in file.c\n");
 printf("dp filter off		# remove filter from dp output\n");
 printf("dp help			# print this message\n");
 printf("when used in 'terse' mode dp prints only the first and last 2 lines of each multi-line match\n");
}
void
patterns_display(const char *te)
{ int j = 0;
 int nr, a, b, c;
 Named *ns;
 Match *pm = matches;
 char nm[512];
 while (te[j] == ' ' || te[j] == '\t')
 { j++;
 }
 if (strncmp(te, "help", strlen("help")) == 0
 || strcmp(te, "?") == 0)
 { dp_help();
  return;
 }
 if (strncmp(te, "filter", strlen("filter")) == 0)
 { FILE *tfd;
  int k = j + strlen("filter");
  nr = sscanf(&te[k], "%s", nm);
  if (nr != 1)
  { fprintf((__acrt_iob_func(2)), "usage: dp filter filename.c\n");
   return;
  }
  if (strcmp(nm, "off") == 0)
  { pattern_filter = ((void*)0);
   return;
  }
  if ((tfd = fopen(nm, "r")) == ((void*)0))
  { fprintf((__acrt_iob_func(2)), "error: no such file '%s'\n", nm);
   return;
  }
  fclose(tfd);
  pattern_filter = (char *) emalloc(strlen(nm)+1, 143);
  strcpy(pattern_filter, nm);
  return;
 }
 if (isalpha((uchar) te[j]) || te[j] == '*' || te[j] == '_')
 { a = b = c = 0;
  nr = sscanf(&te[j], "%s %d %d %d", nm, &a, &b, &c);
  switch (nr) {
  case 1: a = 0;
  case 2: b = -1;
  case 3: c = -1;
  case 4:
   if (te[j] == '*')
   { dp_all(a, b, c);
    break;
   }
   ns = findset(nm, 1);
   if (ns && ns->m)
   { matches = ns->m;
    pattern_matched(ns, a, b, c);
    matches = pm;
   }
   break;
  default:
   dp_usage(&te[j], nr);
   break;
  }
 } else if (isdigit((int) te[j]))
 { nr = sscanf(&te[j], "%d %d %d", &a, &b, &c);
  switch (nr) {
  case 1: b = -1;
  case 2: c = -1;
  case 3: pattern_full(a, b, c);
    break;
  default: dp_usage(&te[j], nr);
    break;
  }
 } else if (te[j] == '\0')
 { pattern_full(0, -1, -1);
 } else
 { dp_usage(&te[j], 0);
 }
}
void
setname(char *s)
{
 strncpy(SetName, s, sizeof(SetName)-1);
}
void
set_operation(char *s)
{ int nr;
 char name1[512];
 char name2[512];
 char op, *x;
 Named *ns1, *ns2;
 Match *m1, *m2;
 if (strlen(SetName) == 0)
 { printf("no target set name define\n");
  return;
 }
 x = strchr(s, '(');
 if (x != ((void*)0))
 { strcpy(name2, x);
 }
 strip_quotes(SetName);
 strip_quotes(s);
 while (isspace((uchar) *s))
 { s++;
 }
 if (!isalpha((uchar) *s))
 { printf("bad setname '%s'\n", s);
  return;
 }
 if (strstr(s, " with ") != ((void*)0))
 { if (x)
  { nr = sscanf(s, "%s with", name1);
   nr++;
  } else
  { nr = sscanf(s, "%s with %s", name1, name2);
  }
  if (nr != 2)
  { printf("error: usage: ps A = B with [\"string\" or (expr)]\n");
   return;
  }
  set_slice(SetName, name1, name2);
  return;
 }
 nr = sscanf(s, "%s %c %s", name1, &op, name2);
 if (nr != 3
 || !isalpha((uchar) name1[0])
 || !isalpha((uchar) name2[0]))
 { printf("error: undefined set operation '%s'\n", s);
  return;
 }
 ns1 = findset(name1, 0);
 ns2 = findset(name2, 0);
 m1 = ns1?ns1->m:0;
 m2 = ns2?ns2->m:0;
 switch (op) {
 case '+':
 case '|':
  if (!m1 || !m2)
  { if (m1)
   { copy_set(name1);
   } else if (m2)
   { copy_set(name2);
   }
   break;
  }
  set_union(m1, m2);
  break;
 case '\\':
 case '-':
 case '^':
  if (!m1)
  { break;
  }
  if (!m2)
  { copy_set(name1);
   break;
  }
  set_difference(m1, m2, 1);
  break;
 case '&':
  if (!m1 || !m2)
  { break;
  }
  set_difference(m1, m2, 0);
  break;
 case 'd':
 case '*':
  if (!m1 || !m2)
  { break;
  }
  set_during(m1, m2);
  break;
 case 'm':
  if (!m1 || !m2)
  { break;
  }
  set_meets(m1, m2);
  break;
 case '<':
  if (!m1 || !m2)
  { break;
  }
  set_precedes(m1, m2);
  break;
 case '>':
  if (!m1 || !m2)
  { break;
  }
  set_precedes(m2, m1);
  break;
 case '(':
  if (!m1 || !m2)
  { break;
  }
  set_overlaps(m1, m2);
  break;
 case ')':
  if (!m1 || !m2)
  { break;
  }
  set_overlaps(m2, m1);
  break;
 default:
  printf("unrecognized set operation '%c'\n", op);
  break;
 }
 return;
}
int
is_pset(const char *s)
{ Named *x;
 x = findset(s, 0);
 return (x != ((void*)0));
}
Prim *
cp_pset(char *s, Lextok *constraint, int ix)
{ Named *x;
 if (!s)
 { if (verbose)
  { fprintf((__acrt_iob_func(2)), "no set reference given\n");
  }
  return 0;
 }
 if (strcmp(s, "*") == 0)
 { return clone_all(constraint, ix);
 }
 x = findset(s, 0);
 if (!x || !x->m)
 { if (verbose)
  { fprintf((__acrt_iob_func(2)), "warning: cp_pset: no such (or empty) set '%s'\n", s);
  }
  return 0;
 }
 clone_set(x, constraint);
 slice_set(x, constraint, 0);
 return x->cloned;
}
void
pe_help(void)
{
 printf("pe [&] [setname:] pattern_expr [constraint]*\n");
 printf(" where pattern_expr is a regex on token names, optionally\n");
 printf(" containing name bindings and/or position references\n");
 printf(" position_reference: < [0-9]+ >\n");
 printf(" constraint        : @ [0-9]+ ( token_expr )\n");
 printf(" the token_expr in a constraint is as defined in the query language\n");
 printf(" but it can also contain bound variable references\n");
}
static void
map_to_lowercase(void)
{ Prim *r;
 char *s;
 for (r = prim; r && r != plst; r = r->nxt)
 { for (s = r->txt; *s != '\0'; s++)
  { *s = tolower((int) *s);
 } }
}
void
cobra_te(char *te, int and, int inv, int topmode)
{ char *p;
 int ix;
 int n_cnt;
 static int lastN;
 if (inv)
 { printf("the qualifier 'no' is not supported for pattern searches\n");
  return;
 }
 if (!te)
 { return;
 }
 if (strcmp(te, "help") == 0
 || strcmp(te, "?") == 0
 || strcmp(te, "\\?") == 0)
 { pe_help();
  return;
 }
 has_positions = get_positions(te);
 if (has_positions < 0)
 { return;
 }
 if (lastN < Ncore || !thrl)
 { thrl = (ThreadLocal_te *) emalloc(Ncore * sizeof(ThreadLocal_te), 69);
  lastN = Ncore;
 } else
 { memset(thrl, 0, Ncore * sizeof(ThreadLocal_te));
 }
 te = get_constraints(te);
 if (!te)
 { return;
 }
 start_timer(0);
 glob_te = te;
 for (p = te; *p != '\0'; p++)
 { if (*p == '^')
  { char *q;
   if (*(p+1) == '.')
   { fprintf((__acrt_iob_func(2)), "error: cannot negate '.'\n");
    return;
   }
   if (*(p+1) == '(')
   { fprintf((__acrt_iob_func(2)), "error: cannot negated a ( ... ) grouping\n");
    return;
   }
   q = p+1;
   while (isalpha((uchar) *q))
   { q++;
   }
   if (q != p+1 && *q == ':')
   { fprintf((__acrt_iob_func(2)), "error: cannot negate a bound var definition\n");
    return;
  } }
  if (*p == ':'
  && isalpha((uchar) *(p-1)))
  { if (*(p+1) == '^')
   { fprintf((__acrt_iob_func(2)), "error: cannot bind a negation\n");
    return;
   }
   if (*(p+1) == '[')
   { fprintf((__acrt_iob_func(2)), "error: cannot bind to a [ ... ] range\n");
    return;
  } }
  if (*p != ':'
  || p <= te+1)
  { continue;
  }
  if (*(p+1) != '@'
  && *(p+1) != ' '
  && *(p-1) != ' '
  && *(p-1) != '^'
  && *(p-1) != '[')
  { fprintf((__acrt_iob_func(2)), "warning: is a space missing before : in '%c:%c'?\n",
    *(p-1), *(p+1));
  }
  if (*(p+2) == ','
  && *(p-1) == ' '
  && isalpha((int)*(p+1)))
  { fprintf((__acrt_iob_func(2)), "warning: is a space missing before , in '%c:%c,'?\n",
    *(p-1), *(p+1));
 } }
 if (!eol && strstr(te, "EOL"))
 { char *q1 = strstr(te, "define");
  char *q2 = strstr(te, "EOL");
  if (!no_cpp)
  { fprintf((__acrt_iob_func(2)), "error: -cpp removes preprocessing directives\n");
   fprintf((__acrt_iob_func(2)), "       cannot check '%s'\n", te);
   return;
  }
  if (!q1)
  { fprintf((__acrt_iob_func(2)), "error: expression requires -eol flag\n");
   return;
  }
  if (q1 > q2)
  { fprintf((__acrt_iob_func(2)), "error: define should precede EOL marker\n");
   fprintf((__acrt_iob_func(2)), "       cannot check '%s'\n", te);
   return;
 } }
 if (!__zibra_eof && strstr(te, "EOF"))
 { fprintf((__acrt_iob_func(2)), "error: use of EOF requires -eof cmdln arg\n");
  return;
 }
 if (ncalls++ > 0)
 { reinit_te();
  nerrors = 0;
 }
 if (verbose)
 { printf("IN: '%s'\n", te);
 }
 thompson(te);
 if (!nd_stack || nerrors > 0)
 { te_regstop();
  stop_timer(0, 0, "te");
  return;
 }
 if (nd_stack->nxt)
 { Nd_Stack *q = nd_stack;
  if (verbose)
  { while (q)
   { fprintf((__acrt_iob_func(2)), "\tseq %d\n", q->seq);
    fprintf((__acrt_iob_func(2)), "\tvis %d\n", q->visited);
    fprintf((__acrt_iob_func(2)), "\tn   %s\n", q->n?q->n->tok:"--");
    fprintf((__acrt_iob_func(2)), "\tlft %p\n", (void *) q->lft);
    fprintf((__acrt_iob_func(2)), "\trgt %p\n", (void *) q->rgt);
    fprintf((__acrt_iob_func(2)), "\tpnd %p\n", (void *) q->pend);
    fprintf((__acrt_iob_func(2)), "---\n");
    q = q->nxt;
  } }
  fprintf((__acrt_iob_func(2)), "cobra: error in expression\n");
  noreturn();
 }
 if (has_positions)
 {
  if (!check_constraints(nd_stack))
  { return;
 } }
 if (p_debug)
 {
  show_fsm();
  stop_timer(0, 0, "te");
  return;
 }
 mk_fsa();
 if (nerrors > 0)
 { return;
 }
 for (ix = 0; ix < Ncore; ix++)
 { copy_list(thrl[ix].current, ix, 2);
 }
 if (stream == 1)
 { while (add_stream(0))
  { if (plst && plst->seq > stream_lim)
   { break;
 } } }
 prune_if_zero();
 Topmode = topmode;
 if (case_insensitive == 1)
 { case_insensitive++;
  map_to_lowercase();
 }
 p_matched = 0;
 if (Ncore > 1)
 { run_threads(pe_search_run);
 } else
 { pe_search(prim, plst, 0);
 }
 te_regstop();
 if (tgrep && (tcount || lcount) && !Fcount)
 { if (!Fcount)
  { Fcount = (Fnm *) emalloc(Nfiles * sizeof(Fnm), 100);
  } else
  { memset(Fcount, 0, Nfiles * sizeof(Fnm));
  }
 }
 for (ix = 0; ix < Ncore; ix++)
 { Match *m, *om;
  for (m = thrl[ix].t_matches; m; m = om)
  { om = m->nxt;
   m->nxt = matches;
   matches = m;
   if (tgrep && (tcount || lcount))
   { for (fi = 0; fi < Nfiles; fi++)
      { if (Fcount[fi].s)
    { if (strcmp(Fcount[fi].s, m->from->fnm) == 0)
     { Fcount[fi].n++;
      break;
     }
     continue;
    }
    Fcount[fi].s = m->from->fnm;
    Fcount[fi].n = 1;
    break;
 } } } }
 if (!cobra_texpr)
 { if (and)
  { modify_match();
  }
  n_cnt = preserve_matches();
  set_cnt(n_cnt);
  if (n_cnt)
  { if (json_format)
   { if (!no_display && !no_match)
    { json(te);
    }
    clr_matches(0);
   }
   else if (!no_display && no_match && !tgrep)
   { printf("%d token%s marked (%d pattern%s)\n",
     n_cnt, n_cnt==1?"":"s",
     p_matched, p_matched==1?"":"s");
   }
   if (tgrep && tcount)
   { for (fi = 0; fi < Nfiles; fi++)
    { if (Fcount[fi].s)
     { printf("%s:%d\n",
       Fcount[fi].s, Fcount[fi].n);
    } }
   } else if (tgrep && lcount)
   { for (fi = 0; fi < Nfiles; fi++)
    { if (Fcount[fi].s)
     { printf("%s\n", Fcount[fi].s);
  } } } }
 } else if (stream <= 0)
 { if (preserve_matches() > 0)
  { if (json_format)
   { json(te);
   } else
   { pattern_full(0, -1, -1);
   }
  } else
  { if (json_format)
   { if (nr_json > 0)
    { printf("]\n");
     closed = 1;
    }
   } else if (!no_display && !no_match)
   { printf("0 patterns matched\n");
  } }
 } else
 { if (json_format)
  { if (nr_json > 0)
   { printf("]\n");
    closed = 1;
   }
  } else if (!no_display && !no_match)
  { printf("%d pattern%s matched\n",
    p_matched, p_matched==1?"":"s");
 } }
 stop_timer(0, 0, "te");
}
