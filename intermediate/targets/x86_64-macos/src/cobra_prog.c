extern void __zibra_goto(const char *);
extern void __zibra_label(const char *);
extern double __zibra_inf(void);
extern long double __zibra_fabsl(long double);
extern long double __zibra_infl(void);
extern int __snprintf_chk(char *, unsigned long, int, unsigned long, const char *, ...);
extern unsigned long __zibra_object_size(const void *, int);
extern void *__memset_chk(void *, int, unsigned long, unsigned long);
extern char *__strcpy_chk(char *, const char *, unsigned long);
extern char *__strncpy_chk(char *, const char *, unsigned long, unsigned long);
extern char *__strcat_chk(char *, const char *, unsigned long);
extern int __sprintf_chk(char *, int, unsigned long, const char *, ...);
extern void *__memcpy_chk(void *, const void *, unsigned long, unsigned long);



typedef signed char __int8_t;
typedef unsigned char __uint8_t;
typedef short __int16_t;
typedef unsigned short __uint16_t;
typedef int __int32_t;
typedef unsigned int __uint32_t;
typedef long long __int64_t;
typedef unsigned long long __uint64_t;
typedef long __darwin_intptr_t;
typedef unsigned int __darwin_natural_t;
typedef int __darwin_ct_rune_t;
typedef union {
 char __mbstate8[128];
 long long _mbstateL;
} __mbstate_t;
typedef __mbstate_t __darwin_mbstate_t;
typedef long int __darwin_ptrdiff_t;
typedef long unsigned int __darwin_size_t;
typedef __builtin_va_list __darwin_va_list;
typedef int __darwin_wchar_t;
typedef __darwin_wchar_t __darwin_rune_t;
typedef int __darwin_wint_t;
typedef unsigned long __darwin_clock_t;
typedef __uint32_t __darwin_socklen_t;
typedef long __darwin_ssize_t;
typedef long __darwin_time_t;
typedef __int64_t __darwin_blkcnt_t;
typedef __int32_t __darwin_blksize_t;
typedef __int32_t __darwin_dev_t;
typedef unsigned int __darwin_fsblkcnt_t;
typedef unsigned int __darwin_fsfilcnt_t;
typedef __uint32_t __darwin_gid_t;
typedef __uint32_t __darwin_id_t;
typedef __uint64_t __darwin_ino64_t;
typedef __darwin_ino64_t __darwin_ino_t;
typedef __darwin_natural_t __darwin_mach_port_name_t;
typedef __darwin_mach_port_name_t __darwin_mach_port_t;
typedef __uint16_t __darwin_mode_t;
typedef __int64_t __darwin_off_t;
typedef __int32_t __darwin_pid_t;
typedef __uint32_t __darwin_sigset_t;
typedef __int32_t __darwin_suseconds_t;
typedef __uint32_t __darwin_uid_t;
typedef __uint32_t __darwin_useconds_t;
typedef unsigned char __darwin_uuid_t[16];
typedef char __darwin_uuid_string_t[37];
struct __darwin_pthread_handler_rec {
 void (*__routine)(void *);
 void *__arg;
 struct __darwin_pthread_handler_rec *__next;
};
struct _opaque_pthread_attr_t {
 long __sig;
 char __opaque[56];
};
struct _opaque_pthread_cond_t {
 long __sig;
 char __opaque[40];
};
struct _opaque_pthread_condattr_t {
 long __sig;
 char __opaque[8];
};
struct _opaque_pthread_mutex_t {
 long __sig;
 char __opaque[56];
};
struct _opaque_pthread_mutexattr_t {
 long __sig;
 char __opaque[8];
};
struct _opaque_pthread_once_t {
 long __sig;
 char __opaque[8];
};
struct _opaque_pthread_rwlock_t {
 long __sig;
 char __opaque[192];
};
struct _opaque_pthread_rwlockattr_t {
 long __sig;
 char __opaque[16];
};
struct _opaque_pthread_t {
 long __sig;
 struct __darwin_pthread_handler_rec *__cleanup_stack;
 char __opaque[8176];
};
typedef struct _opaque_pthread_attr_t __darwin_pthread_attr_t;
typedef struct _opaque_pthread_cond_t __darwin_pthread_cond_t;
typedef struct _opaque_pthread_condattr_t __darwin_pthread_condattr_t;
typedef unsigned long __darwin_pthread_key_t;
typedef struct _opaque_pthread_mutex_t __darwin_pthread_mutex_t;
typedef struct _opaque_pthread_mutexattr_t __darwin_pthread_mutexattr_t;
typedef struct _opaque_pthread_once_t __darwin_pthread_once_t;
typedef struct _opaque_pthread_rwlock_t __darwin_pthread_rwlock_t;
typedef struct _opaque_pthread_rwlockattr_t __darwin_pthread_rwlockattr_t;
typedef struct _opaque_pthread_t *__darwin_pthread_t;
typedef int __darwin_nl_item;
typedef int __darwin_wctrans_t;
typedef __uint32_t __darwin_wctype_t;
typedef signed char int8_t;
typedef short int16_t;
typedef int int32_t;
typedef long long int64_t;

typedef unsigned char u_int8_t;
typedef unsigned short u_int16_t;
typedef unsigned int u_int32_t;
typedef unsigned long long u_int64_t;
typedef int64_t register_t;
typedef __darwin_intptr_t intptr_t;
typedef unsigned long uintptr_t;
typedef u_int64_t user_addr_t;
typedef u_int64_t user_size_t;
typedef int64_t user_ssize_t;
typedef int64_t user_long_t;
typedef u_int64_t user_ulong_t;
typedef int64_t user_time_t;
typedef int64_t user_off_t;
typedef u_int64_t syscall_arg_t;
typedef __darwin_va_list va_list;
typedef __darwin_size_t size_t;

int renameat(int, const char *, int, const char *) __attribute__((availability(macosx,introduced=10.10)));
int renamex_np(const char *, const char *, unsigned int) __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int renameatx_np(int, const char *, int, const char *, unsigned int) __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int printf(const char * restrict, ...) __attribute__((__format__ (__printf__, 1, 2)));
typedef __darwin_off_t fpos_t;
struct __sbuf {
 unsigned char * _base;
 int _size;
};
struct __sFILEX;
typedef struct __sFILE {
 unsigned char * _p;
 int _r;
 int _w;
 short _flags;
 short _file;
 struct __sbuf _bf;
 int _lbfsize;
 void *_cookie;
 int (* _Nullable _close)(void *);
 int (* _Nullable _read) (void *, char *, int __n);
 fpos_t (* _Nullable _seek) (void *, fpos_t, int);
 int (* _Nullable _write)(void *, const char *, int __n);
 struct __sbuf _ub;
 struct __sFILEX *_extra;
 int _ur;
 unsigned char _ubuf[3];
 unsigned char _nbuf[1];
 struct __sbuf _lb;
 int _blksize;
 fpos_t _offset;
} FILE;
extern FILE *__stdinp __attribute__((__swift_attr__("nonisolated(unsafe)")));
extern FILE *__stdoutp __attribute__((__swift_attr__("nonisolated(unsafe)")));
extern FILE *__stderrp __attribute__((__swift_attr__("nonisolated(unsafe)")));
void clearerr(FILE *);
int fclose(FILE *);
int feof(FILE *);
int ferror(FILE *);
int fflush(FILE *);
int fgetc(FILE *);
int fgetpos(FILE * restrict, fpos_t *);
char * fgets(char * restrict , int __size, FILE *);
FILE *fopen(const char * restrict __filename, const char * restrict __mode) __asm("_" "fopen" );
int fprintf(FILE * restrict, const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3)));
int fputc(int, FILE *);
int fputs(const char * restrict, FILE * restrict) __asm("_" "fputs" );
size_t fread(void * restrict __ptr, size_t __size, size_t __nitems, FILE * restrict __stream);
FILE *freopen(const char * restrict, const char * restrict,
     FILE * restrict) __asm("_" "freopen" );
int fscanf(FILE * restrict, const char * restrict, ...) __attribute__((__format__ (__scanf__, 2, 3)));
int fseek(FILE *, long, int);
int fsetpos(FILE *, const fpos_t *);
long ftell(FILE *);
size_t fwrite(const void * restrict __ptr, size_t __size, size_t __nitems, FILE * restrict __stream) __asm("_" "fwrite" );
int getc(FILE *);
int getchar(void);
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of gets(3), it is highly recommended that you use fgets(3) instead.")))
char * gets(char *) ;
void perror(const char *) __attribute__((__cold__));
int putc(int, FILE *);
int putchar(int);
int puts(const char *);
int remove(const char *);
int rename (const char *__old, const char *__new);
void rewind(FILE *);
int scanf(const char * restrict, ...) __attribute__((__format__ (__scanf__, 1, 2)));
void setbuf(FILE * restrict, char * restrict );
int setvbuf(FILE * restrict, char * restrict , int, size_t __size);
__attribute__((__availability__(swift, unavailable, message="Use snprintf instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.")))
int sprintf(char * restrict , const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3))) ;
int sscanf(const char * restrict, const char * restrict, ...) __attribute__((__format__ (__scanf__, 2, 3)));
FILE *tmpfile(void);
__attribute__((__availability__(swift, unavailable, message="Use mkstemp(3) instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tmpnam(3), it is highly recommended that you use mkstemp(3) instead.")))
char * tmpnam(char *);
int ungetc(int, FILE *);
int vfprintf(FILE * restrict, const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0)));
int vprintf(const char * restrict, va_list) __attribute__((__format__ (__printf__, 1, 0)));
__attribute__((__availability__(swift, unavailable, message="Use vsnprintf instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use vsnprintf(3) instead.")))
int vsprintf(char * restrict , const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0))) ;
char * ctermid(char *);
FILE *fdopen(int, const char *) __asm("_" "fdopen" );
int fileno(FILE *);
int pclose(FILE *) __attribute__((__availability__(swift, unavailable, message="Use posix_spawn APIs or NSTask instead. (On iOS, process spawning is unavailable.)")));
FILE *popen(const char *, const char *) __asm("_" "popen" ) __attribute__((__availability__(swift, unavailable, message="Use posix_spawn APIs or NSTask instead. (On iOS, process spawning is unavailable.)")));
int __srget(FILE *);
int __svfscanf(FILE *, const char *, va_list) __attribute__((__format__ (__scanf__, 2, 0)));
int __swbuf(int, FILE *);
inline __attribute__ ((__always_inline__)) int __sputc(int _c, FILE *_p) {
 if (--_p->_w >= 0 || (_p->_w >= _p->_lbfsize && (char)_c != '\n'))
  return (*_p->_p++ = _c);
 else
  return (__swbuf(_c, _p));
}
void flockfile(FILE *);
int ftrylockfile(FILE *);
void funlockfile(FILE *);
int getc_unlocked(FILE *);
int getchar_unlocked(void);
int putc_unlocked(int, FILE *);
int putchar_unlocked(int);
int getw(FILE *);
int putw(int, FILE *);
__attribute__((__availability__(swift, unavailable, message="Use mkstemp(3) instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead.")))
char * tempnam(const char *__dir, const char *__prefix) __asm("_" "tempnam" );
typedef __darwin_off_t off_t;
int fseeko(FILE * __stream, off_t __offset, int __whence);
off_t ftello(FILE * __stream);
int snprintf(char * restrict __str, size_t __size, const char * restrict __format, ...) __attribute__((__format__ (__printf__, 3, 4)));
int vfscanf(FILE * restrict __stream, const char * restrict __format, va_list) __attribute__((__format__ (__scanf__, 2, 0)));
int vscanf(const char * restrict __format, va_list) __attribute__((__format__ (__scanf__, 1, 0)));
int vsnprintf(char * restrict __str, size_t __size, const char * restrict __format, va_list) __attribute__((__format__ (__printf__, 3, 0)));
int vsscanf(const char * restrict __str, const char * restrict __format, va_list) __attribute__((__format__ (__scanf__, 2, 0)));
typedef __darwin_ssize_t ssize_t;
int dprintf(int, const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3))) __attribute__((availability(macosx,introduced=10.7)));
int vdprintf(int, const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0))) __attribute__((availability(macosx,introduced=10.7)));
ssize_t getdelim(char * *restrict __linep, size_t * restrict __linecapp, int __delimiter, FILE * restrict __stream) __attribute__((availability(macosx,introduced=10.7)));
ssize_t getline(char * *restrict __linep, size_t * restrict __linecapp, FILE * restrict __stream) __attribute__((availability(macosx,introduced=10.7)));
FILE *fmemopen(void * restrict __buf , size_t __size, const char * restrict __mode) __attribute__((availability(macos,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
FILE *open_memstream(char * *__bufp, size_t *__sizep) __attribute__((availability(macos,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
extern const int sys_nerr;
extern const char *const sys_errlist[];
int asprintf(char * *restrict, const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3)));
char * ctermid_r(char *);
char * fgetln(FILE *, size_t *__len);
const char *fmtcheck(const char *, const char *) __attribute__((format_arg(2)));
int fpurge(FILE *);
void setbuffer(FILE *, char *, int __size);
int setlinebuf(FILE *);
int vasprintf(char * *restrict, const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0)));
FILE *funopen(const void *,
     int (* _Nullable)(void *, char *, int __n),
     int (* _Nullable)(void *, const char *, int __n),
     fpos_t (* _Nullable)(void *, fpos_t, int),
     int (* _Nullable)(void *));
extern int __snprintf_chk (char * restrict , size_t __maxlen, int, size_t,
     const char * restrict, ...);
extern int __vsnprintf_chk (char * restrict , size_t __maxlen, int, size_t,
     const char * restrict, va_list);
extern int __sprintf_chk (char * restrict , int, size_t,
     const char * restrict, ...);
extern int __vsprintf_chk (char * restrict , int, size_t,
     const char * restrict, va_list);
typedef enum {
 P_ALL,
 P_PID,
 P_PGID
} idtype_t;
typedef __darwin_pid_t pid_t;
typedef __darwin_id_t id_t;
typedef int sig_atomic_t;
struct __darwin_i386_thread_state
{
    unsigned int __eax;
    unsigned int __ebx;
    unsigned int __ecx;
    unsigned int __edx;
    unsigned int __edi;
    unsigned int __esi;
    unsigned int __ebp;
    unsigned int __esp;
    unsigned int __ss;
    unsigned int __eflags;
    unsigned int __eip;
    unsigned int __cs;
    unsigned int __ds;
    unsigned int __es;
    unsigned int __fs;
    unsigned int __gs;
};
struct __darwin_fp_control
{
    unsigned short __invalid :1,
        __denorm :1,
    __zdiv :1,
    __ovrfl :1,
    __undfl :1,
    __precis :1,
      :2,
    __pc :2,
    __rc :2,
             :1,
      :3;
};
typedef struct __darwin_fp_control __darwin_fp_control_t;
struct __darwin_fp_status
{
    unsigned short __invalid :1,
        __denorm :1,
    __zdiv :1,
    __ovrfl :1,
    __undfl :1,
    __precis :1,
    __stkflt :1,
    __errsumm :1,
    __c0 :1,
    __c1 :1,
    __c2 :1,
    __tos :3,
    __c3 :1,
    __busy :1;
};
typedef struct __darwin_fp_status __darwin_fp_status_t;
struct __darwin_mmst_reg
{
 char __mmst_reg[10];
 char __mmst_rsrv[6];
};
struct __darwin_xmm_reg
{
 char __xmm_reg[16];
};
struct __darwin_ymm_reg
{
 char __ymm_reg[32];
};
struct __darwin_zmm_reg
{
 char __zmm_reg[64];
};
struct __darwin_opmask_reg
{
 char __opmask_reg[8];
};
struct __darwin_i386_float_state
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 char __fpu_rsrv4[14*16];
 int __fpu_reserved1;
};
struct __darwin_i386_avx_state
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 char __fpu_rsrv4[14*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
};
struct __darwin_i386_avx512_state
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 char __fpu_rsrv4[14*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
 struct __darwin_opmask_reg __fpu_k0;
 struct __darwin_opmask_reg __fpu_k1;
 struct __darwin_opmask_reg __fpu_k2;
 struct __darwin_opmask_reg __fpu_k3;
 struct __darwin_opmask_reg __fpu_k4;
 struct __darwin_opmask_reg __fpu_k5;
 struct __darwin_opmask_reg __fpu_k6;
 struct __darwin_opmask_reg __fpu_k7;
 struct __darwin_ymm_reg __fpu_zmmh0;
 struct __darwin_ymm_reg __fpu_zmmh1;
 struct __darwin_ymm_reg __fpu_zmmh2;
 struct __darwin_ymm_reg __fpu_zmmh3;
 struct __darwin_ymm_reg __fpu_zmmh4;
 struct __darwin_ymm_reg __fpu_zmmh5;
 struct __darwin_ymm_reg __fpu_zmmh6;
 struct __darwin_ymm_reg __fpu_zmmh7;
};
struct __darwin_i386_exception_state
{
 __uint16_t __trapno;
 __uint16_t __cpu;
 __uint32_t __err;
 __uint32_t __faultvaddr;
};
struct __darwin_x86_debug_state32
{
 unsigned int __dr0;
 unsigned int __dr1;
 unsigned int __dr2;
 unsigned int __dr3;
 unsigned int __dr4;
 unsigned int __dr5;
 unsigned int __dr6;
 unsigned int __dr7;
};
struct __x86_instruction_state
{
        int __insn_stream_valid_bytes;
        int __insn_offset;
 int __out_of_synch;
        __uint8_t __insn_bytes[(2448 - 64 - 4)];
 __uint8_t __insn_cacheline[64];
};
struct __last_branch_record
{
 __uint64_t __from_ip;
 __uint64_t __to_ip;
 __uint32_t __mispredict : 1,
   __tsx_abort : 1,
   __in_tsx : 1,
   __cycle_count: 16,
   __reserved : 13;
};
struct __last_branch_state
{
        int __lbr_count;
 __uint32_t __lbr_supported_tsx : 1,
     __lbr_supported_cycle_count : 1,
     __reserved : 30;
 struct __last_branch_record __lbrs[32];
};
struct __x86_pagein_state
{
 int __pagein_error;
};
struct __darwin_x86_thread_state64
{
 __uint64_t __rax;
 __uint64_t __rbx;
 __uint64_t __rcx;
 __uint64_t __rdx;
 __uint64_t __rdi;
 __uint64_t __rsi;
 __uint64_t __rbp;
 __uint64_t __rsp;
 __uint64_t __r8;
 __uint64_t __r9;
 __uint64_t __r10;
 __uint64_t __r11;
 __uint64_t __r12;
 __uint64_t __r13;
 __uint64_t __r14;
 __uint64_t __r15;
 __uint64_t __rip;
 __uint64_t __rflags;
 __uint64_t __cs;
 __uint64_t __fs;
 __uint64_t __gs;
};
struct __darwin_x86_thread_full_state64
{
 struct __darwin_x86_thread_state64 __ss64;
 __uint64_t __ds;
 __uint64_t __es;
 __uint64_t __ss;
 __uint64_t __gsbase;
};
struct __darwin_x86_float_state64
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 struct __darwin_xmm_reg __fpu_xmm8;
 struct __darwin_xmm_reg __fpu_xmm9;
 struct __darwin_xmm_reg __fpu_xmm10;
 struct __darwin_xmm_reg __fpu_xmm11;
 struct __darwin_xmm_reg __fpu_xmm12;
 struct __darwin_xmm_reg __fpu_xmm13;
 struct __darwin_xmm_reg __fpu_xmm14;
 struct __darwin_xmm_reg __fpu_xmm15;
 char __fpu_rsrv4[6*16];
 int __fpu_reserved1;
};
struct __darwin_x86_avx_state64
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 struct __darwin_xmm_reg __fpu_xmm8;
 struct __darwin_xmm_reg __fpu_xmm9;
 struct __darwin_xmm_reg __fpu_xmm10;
 struct __darwin_xmm_reg __fpu_xmm11;
 struct __darwin_xmm_reg __fpu_xmm12;
 struct __darwin_xmm_reg __fpu_xmm13;
 struct __darwin_xmm_reg __fpu_xmm14;
 struct __darwin_xmm_reg __fpu_xmm15;
 char __fpu_rsrv4[6*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
 struct __darwin_xmm_reg __fpu_ymmh8;
 struct __darwin_xmm_reg __fpu_ymmh9;
 struct __darwin_xmm_reg __fpu_ymmh10;
 struct __darwin_xmm_reg __fpu_ymmh11;
 struct __darwin_xmm_reg __fpu_ymmh12;
 struct __darwin_xmm_reg __fpu_ymmh13;
 struct __darwin_xmm_reg __fpu_ymmh14;
 struct __darwin_xmm_reg __fpu_ymmh15;
};
struct __darwin_x86_avx512_state64
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 struct __darwin_xmm_reg __fpu_xmm8;
 struct __darwin_xmm_reg __fpu_xmm9;
 struct __darwin_xmm_reg __fpu_xmm10;
 struct __darwin_xmm_reg __fpu_xmm11;
 struct __darwin_xmm_reg __fpu_xmm12;
 struct __darwin_xmm_reg __fpu_xmm13;
 struct __darwin_xmm_reg __fpu_xmm14;
 struct __darwin_xmm_reg __fpu_xmm15;
 char __fpu_rsrv4[6*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
 struct __darwin_xmm_reg __fpu_ymmh8;
 struct __darwin_xmm_reg __fpu_ymmh9;
 struct __darwin_xmm_reg __fpu_ymmh10;
 struct __darwin_xmm_reg __fpu_ymmh11;
 struct __darwin_xmm_reg __fpu_ymmh12;
 struct __darwin_xmm_reg __fpu_ymmh13;
 struct __darwin_xmm_reg __fpu_ymmh14;
 struct __darwin_xmm_reg __fpu_ymmh15;
 struct __darwin_opmask_reg __fpu_k0;
 struct __darwin_opmask_reg __fpu_k1;
 struct __darwin_opmask_reg __fpu_k2;
 struct __darwin_opmask_reg __fpu_k3;
 struct __darwin_opmask_reg __fpu_k4;
 struct __darwin_opmask_reg __fpu_k5;
 struct __darwin_opmask_reg __fpu_k6;
 struct __darwin_opmask_reg __fpu_k7;
 struct __darwin_ymm_reg __fpu_zmmh0;
 struct __darwin_ymm_reg __fpu_zmmh1;
 struct __darwin_ymm_reg __fpu_zmmh2;
 struct __darwin_ymm_reg __fpu_zmmh3;
 struct __darwin_ymm_reg __fpu_zmmh4;
 struct __darwin_ymm_reg __fpu_zmmh5;
 struct __darwin_ymm_reg __fpu_zmmh6;
 struct __darwin_ymm_reg __fpu_zmmh7;
 struct __darwin_ymm_reg __fpu_zmmh8;
 struct __darwin_ymm_reg __fpu_zmmh9;
 struct __darwin_ymm_reg __fpu_zmmh10;
 struct __darwin_ymm_reg __fpu_zmmh11;
 struct __darwin_ymm_reg __fpu_zmmh12;
 struct __darwin_ymm_reg __fpu_zmmh13;
 struct __darwin_ymm_reg __fpu_zmmh14;
 struct __darwin_ymm_reg __fpu_zmmh15;
 struct __darwin_zmm_reg __fpu_zmm16;
 struct __darwin_zmm_reg __fpu_zmm17;
 struct __darwin_zmm_reg __fpu_zmm18;
 struct __darwin_zmm_reg __fpu_zmm19;
 struct __darwin_zmm_reg __fpu_zmm20;
 struct __darwin_zmm_reg __fpu_zmm21;
 struct __darwin_zmm_reg __fpu_zmm22;
 struct __darwin_zmm_reg __fpu_zmm23;
 struct __darwin_zmm_reg __fpu_zmm24;
 struct __darwin_zmm_reg __fpu_zmm25;
 struct __darwin_zmm_reg __fpu_zmm26;
 struct __darwin_zmm_reg __fpu_zmm27;
 struct __darwin_zmm_reg __fpu_zmm28;
 struct __darwin_zmm_reg __fpu_zmm29;
 struct __darwin_zmm_reg __fpu_zmm30;
 struct __darwin_zmm_reg __fpu_zmm31;
};
struct __darwin_x86_exception_state64
{
    __uint16_t __trapno;
    __uint16_t __cpu;
    __uint32_t __err;
    __uint64_t __faultvaddr;
};
struct __darwin_x86_debug_state64
{
 __uint64_t __dr0;
 __uint64_t __dr1;
 __uint64_t __dr2;
 __uint64_t __dr3;
 __uint64_t __dr4;
 __uint64_t __dr5;
 __uint64_t __dr6;
 __uint64_t __dr7;
};
struct __darwin_x86_cpmu_state64
{
 __uint64_t __ctrs[16];
};
struct __darwin_mcontext32
{
 struct __darwin_i386_exception_state __es;
 struct __darwin_i386_thread_state __ss;
 struct __darwin_i386_float_state __fs;
};
struct __darwin_mcontext_avx32
{
 struct __darwin_i386_exception_state __es;
 struct __darwin_i386_thread_state __ss;
 struct __darwin_i386_avx_state __fs;
};
struct __darwin_mcontext_avx512_32
{
 struct __darwin_i386_exception_state __es;
 struct __darwin_i386_thread_state __ss;
 struct __darwin_i386_avx512_state __fs;
};
struct __darwin_mcontext64
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_state64 __ss;
 struct __darwin_x86_float_state64 __fs;
};
struct __darwin_mcontext64_full
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_full_state64 __ss;
 struct __darwin_x86_float_state64 __fs;
};
struct __darwin_mcontext_avx64
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_state64 __ss;
 struct __darwin_x86_avx_state64 __fs;
};
struct __darwin_mcontext_avx64_full
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_full_state64 __ss;
 struct __darwin_x86_avx_state64 __fs;
};
struct __darwin_mcontext_avx512_64
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_state64 __ss;
 struct __darwin_x86_avx512_state64 __fs;
};
struct __darwin_mcontext_avx512_64_full
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_full_state64 __ss;
 struct __darwin_x86_avx512_state64 __fs;
};
typedef struct __darwin_mcontext64 *mcontext_t;

typedef __darwin_pthread_attr_t pthread_attr_t;

struct __darwin_sigaltstack
{
 void *ss_sp;
 __darwin_size_t ss_size;
 int ss_flags;
};
typedef struct __darwin_sigaltstack stack_t;
struct __darwin_ucontext
{
 int uc_onstack;
 __darwin_sigset_t uc_sigmask;
 struct __darwin_sigaltstack uc_stack;
 struct __darwin_ucontext *uc_link;
 __darwin_size_t uc_mcsize;
 struct __darwin_mcontext64 *uc_mcontext;
};
typedef struct __darwin_ucontext ucontext_t;
typedef __darwin_sigset_t sigset_t;
typedef __darwin_uid_t uid_t;

union sigval {
 int sival_int;
 void *sival_ptr;
};
struct sigevent {
 int sigev_notify;
 int sigev_signo;
 union sigval sigev_value;
 void (*sigev_notify_function)(union sigval);
 pthread_attr_t *sigev_notify_attributes;
};
typedef struct __siginfo {
 int si_signo;
 int si_errno;
 int si_code;
 pid_t si_pid;
 uid_t si_uid;
 int si_status;
 void *si_addr;
 union sigval si_value;
 long si_band;
 unsigned long __pad[7];
} siginfo_t;
union __sigaction_u {
 void (*__sa_handler)(int);
 void (*__sa_sigaction)(int, struct __siginfo *,
     void *);
};
struct __sigaction {
 union __sigaction_u __sigaction_u;
 void (*sa_tramp)(void *, int, int, siginfo_t *, void *);
 sigset_t sa_mask;
 int sa_flags;
};
struct sigaction {
 union __sigaction_u __sigaction_u;
 sigset_t sa_mask;
 int sa_flags;
};
typedef void (*sig_t)(int);
struct sigvec {
 void (*sv_handler)(int);
 int sv_mask;
 int sv_flags;
};
struct sigstack {
 char *ss_sp;
 int ss_onstack;
};
void(*signal(int, void (*)(int)))(int);
typedef unsigned char uint8_t;
typedef unsigned short uint16_t;
typedef unsigned int uint32_t;
typedef unsigned long long uint64_t;
typedef int8_t int_least8_t;
typedef int16_t int_least16_t;
typedef int32_t int_least32_t;
typedef int64_t int_least64_t;
typedef uint8_t uint_least8_t;
typedef uint16_t uint_least16_t;
typedef uint32_t uint_least32_t;
typedef uint64_t uint_least64_t;
typedef int8_t int_fast8_t;
typedef int16_t int_fast16_t;
typedef int32_t int_fast32_t;
typedef int64_t int_fast64_t;
typedef uint8_t uint_fast8_t;
typedef uint16_t uint_fast16_t;
typedef uint32_t uint_fast32_t;
typedef uint64_t uint_fast64_t;
typedef long int intmax_t;
typedef long unsigned int uintmax_t;
struct timeval
{
 __darwin_time_t tv_sec;
 __darwin_suseconds_t tv_usec;
};
typedef __uint64_t rlim_t;
struct rusage {
 struct timeval ru_utime;
 struct timeval ru_stime;
 long ru_maxrss;
 long ru_ixrss;
 long ru_idrss;
 long ru_isrss;
 long ru_minflt;
 long ru_majflt;
 long ru_nswap;
 long ru_inblock;
 long ru_oublock;
 long ru_msgsnd;
 long ru_msgrcv;
 long ru_nsignals;
 long ru_nvcsw;
 long ru_nivcsw;
};
typedef void *rusage_info_t;
struct rusage_info_v0 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
};
struct rusage_info_v1 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
};
struct rusage_info_v2 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
};
struct rusage_info_v3 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
};
struct rusage_info_v4 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
 uint64_t ri_logical_writes;
 uint64_t ri_lifetime_max_phys_footprint;
 uint64_t ri_instructions;
 uint64_t ri_cycles;
 uint64_t ri_billed_energy;
 uint64_t ri_serviced_energy;
 uint64_t ri_interval_max_phys_footprint;
 uint64_t ri_runnable_time;
};
struct rusage_info_v5 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
 uint64_t ri_logical_writes;
 uint64_t ri_lifetime_max_phys_footprint;
 uint64_t ri_instructions;
 uint64_t ri_cycles;
 uint64_t ri_billed_energy;
 uint64_t ri_serviced_energy;
 uint64_t ri_interval_max_phys_footprint;
 uint64_t ri_runnable_time;
 uint64_t ri_flags;
};
struct rusage_info_v6 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
 uint64_t ri_logical_writes;
 uint64_t ri_lifetime_max_phys_footprint;
 uint64_t ri_instructions;
 uint64_t ri_cycles;
 uint64_t ri_billed_energy;
 uint64_t ri_serviced_energy;
 uint64_t ri_interval_max_phys_footprint;
 uint64_t ri_runnable_time;
 uint64_t ri_flags;
 uint64_t ri_user_ptime;
 uint64_t ri_system_ptime;
 uint64_t ri_pinstructions;
 uint64_t ri_pcycles;
 uint64_t ri_energy_nj;
 uint64_t ri_penergy_nj;
 uint64_t ri_secure_time_in_system;
 uint64_t ri_secure_ptime_in_system;
 uint64_t ri_neural_footprint;
 uint64_t ri_lifetime_max_neural_footprint;
 uint64_t ri_interval_max_neural_footprint;
 uint64_t ri_conclave_footprint;
 uint64_t ri_page_wait_time_mach;
 uint64_t ri_page_cache_hits;
 uint64_t ri_reserved[6];
};
typedef struct rusage_info_v6 rusage_info_current;
struct rlimit {
 rlim_t rlim_cur;
 rlim_t rlim_max;
};
struct proc_rlimit_control_wakeupmon {
 uint32_t wm_flags;
 int32_t wm_rate;
};
int getpriority(int, id_t);
int getiopolicy_np(int, int) __attribute__((availability(macosx,introduced=10.5)));
int getrlimit(int, struct rlimit *) __asm("_" "getrlimit" );
int getrusage(int, struct rusage *);
int setpriority(int, id_t, int);
int setiopolicy_np(int, int, int) __attribute__((availability(macosx,introduced=10.5)));
int setrlimit(int, const struct rlimit *) __asm("_" "setrlimit" );
static inline
__uint16_t
_OSSwapInt16(
 __uint16_t _data
 )
{
 return (__uint16_t)((_data << 8) | (_data >> 8));
}
static inline
__uint32_t
_OSSwapInt32(
 __uint32_t _data
 )
{
 return __builtin_bswap32(_data);
}
static inline
__uint64_t
_OSSwapInt64(
 __uint64_t _data
 )
{
 return __builtin_bswap64(_data);
}
union wait {
 int w_status;
 struct {
  unsigned int w_Termsig:7,
      w_Coredump:1,
      w_Retcode:8,
      w_Filler:16;
 } w_T;
 struct {
  unsigned int w_Stopval:8,
      w_Stopsig:8,
      w_Filler:16;
 } w_S;
};
pid_t wait(int *) __asm("_" "wait" );
pid_t waitpid(pid_t, int *, int) __asm("_" "waitpid" );
int waitid(idtype_t, id_t, siginfo_t *, int) __asm("_" "waitid" );
pid_t wait3(int *, int, struct rusage *);
pid_t wait4(pid_t, int *, int, struct rusage *);

void * alloca(size_t __size);
typedef __darwin_ct_rune_t ct_rune_t;
typedef __darwin_rune_t rune_t;
typedef __darwin_wchar_t wchar_t;
typedef struct {
 int quot;
 int rem;
} div_t;
typedef struct {
 long quot;
 long rem;
} ldiv_t;
typedef struct {
 long long quot;
 long long rem;
} lldiv_t;
extern int __mb_cur_max;
typedef unsigned long long malloc_type_id_t;
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_malloc(size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_calloc(size_t count, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1,2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void malloc_type_free(void * ptr, malloc_type_id_t type_id);
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_realloc(void * ptr, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_valloc(size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_aligned_alloc(size_t alignment, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_align(1))) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
int malloc_type_posix_memalign(void * *memptr, size_t alignment, size_t size, malloc_type_id_t type_id) ;
typedef struct _malloc_zone_t malloc_zone_t;
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_malloc(malloc_zone_t *zone, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_calloc(malloc_zone_t *zone, size_t count, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2,3)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void malloc_type_zone_free(malloc_zone_t *zone, void * ptr, malloc_type_id_t type_id);
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_realloc(malloc_zone_t *zone, void * ptr, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(3)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_valloc(malloc_zone_t *zone, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_memalign(malloc_zone_t *zone, size_t alignment, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_align(2))) __attribute__((alloc_size(3)));
void * malloc(size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1))) ;
void * calloc(size_t __count, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1,2))) ;
void free(void * );
void * realloc(void * __ptr, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2))) ;
void * reallocf(void * __ptr, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
void * valloc(size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1))) ;
void * aligned_alloc(size_t __alignment, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_align(1))) __attribute__((alloc_size(2))) __attribute__((availability(macosx,introduced=10.15))) __attribute__((availability(ios,introduced=13.0))) __attribute__((availability(tvos,introduced=13.0))) __attribute__((availability(watchos,introduced=6.0)));
int posix_memalign(void * *__memptr, size_t __alignment, size_t __size) __attribute__((availability(macosx,introduced=10.6)));
void abort(void) __attribute__((__cold__)) __attribute__((__noreturn__));
int abs(int) __attribute__((__const__));
int atexit(void (* _Nonnull)(void));
int at_quick_exit(void (*)(void));
double atof(const char *);
int atoi(const char *);
long atol(const char *);
long long
  atoll(const char *);
void *bsearch(const void *__key, const void * __base, size_t __nel,
     size_t __width, int (* _Nonnull __compar)(const void *, const void *));
div_t div(int, int) __attribute__((__const__));
void exit(int) __attribute__((__noreturn__));
char * getenv(const char *);
long labs(long) __attribute__((__const__));
ldiv_t ldiv(long, long) __attribute__((__const__));
long long
  llabs(long long);
lldiv_t lldiv(long long, long long);
int mblen(const char * __s, size_t __n);
size_t mbstowcs(wchar_t * restrict , const char * restrict, size_t __n);
int mbtowc(wchar_t * restrict, const char * restrict , size_t __n);
void qsort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *));
void quick_exit(int) __attribute__((__noreturn__));
int rand(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
void srand(unsigned) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
double strtod(const char *, char * *) __asm("_" "strtod" );
float strtof(const char *, char * *) __asm("_" "strtof" );
long strtol(const char *__str, char * *__endptr, int __base);
long double
  strtold(const char *, char * *);
long long
  strtoll(const char *__str, char * *__endptr, int __base);
unsigned long
  strtoul(const char *__str, char * *__endptr, int __base);
unsigned long long
  strtoull(const char *__str, char * *__endptr, int __base);
__attribute__((__availability__(swift, unavailable, message="Use posix_spawn APIs or NSTask instead. (On iOS, process spawning is unavailable.)")))
__attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,unavailable)))
__attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
int system(const char *) __asm("_" "system" );
size_t wcstombs(char * restrict , const wchar_t * restrict, size_t __n);
int wctomb(char *, wchar_t);
void _Exit(int) __attribute__((__noreturn__));
long a64l(const char *);
double drand48(void);
char * ecvt(double, int, int *restrict, int *restrict);
double erand48(unsigned short[3]);
char * fcvt(double, int, int *restrict, int *restrict);
char * gcvt(double, int, char *) ;
int getsubopt(char * *, char * const *, char * *);
int grantpt(int);
char *
  initstate(unsigned, char *, size_t __size);
long jrand48(unsigned short[3]) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
char *l64a(long);
void lcong48(unsigned short[7]);
long lrand48(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of mktemp(3), it is highly recommended that you use mkstemp(3) instead.")))
char * mktemp(char *);
int mkstemp(char *);
long mrand48(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
long nrand48(unsigned short[3]) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
int posix_openpt(int);
char * ptsname(int);
int ptsname_r(int fildes, char * buffer, size_t buflen) __attribute__((availability(macos,introduced=10.13.4))) __attribute__((availability(ios,introduced=11.3))) __attribute__((availability(tvos,introduced=11.3))) __attribute__((availability(watchos,introduced=4.3)));
int putenv(char *) __asm("_" "putenv" );
long random(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
int rand_r(unsigned *) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
char * realpath(const char * restrict, char * restrict ) __asm("_" "realpath" "$DARWIN_EXTSN");
unsigned short * seed48(unsigned short[3]);
int setenv(const char * __name, const char * __value, int __overwrite) __asm("_" "setenv" );
void setkey(const char *) __asm("_" "setkey" );
char * setstate(const char *);
void srand48(long);
void srandom(unsigned);
int unlockpt(int);
int unsetenv(const char *) __asm("_" "unsetenv" );
typedef __darwin_dev_t dev_t;
typedef __darwin_mode_t mode_t;
uint32_t arc4random(void);
void arc4random_addrandom(unsigned char * , int __datlen)
    __attribute__((availability(macosx,introduced=10.0))) __attribute__((availability(macosx,deprecated=10.12,message="use arc4random_stir")))
    __attribute__((availability(ios,introduced=2.0))) __attribute__((availability(ios,deprecated=10.0,message="use arc4random_stir")))
    __attribute__((availability(tvos,introduced=2.0))) __attribute__((availability(tvos,deprecated=10.0,message="use arc4random_stir")))
    __attribute__((availability(watchos,introduced=1.0))) __attribute__((availability(watchos,deprecated=3.0,message="use arc4random_stir")));
void arc4random_buf(void * __buf, size_t __nbytes) __attribute__((availability(macosx,introduced=10.7)));
void arc4random_stir(void);
uint32_t
  arc4random_uniform(uint32_t __upper_bound) __attribute__((availability(macosx,introduced=10.7)));
int atexit_b(void (^ _Nonnull)(void)) __attribute__((availability(macosx,introduced=10.6)));
void *bsearch_b(const void *__key, const void * __base, size_t __nel,
     size_t __width, int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
char * cgetcap(char *, const char *, int);
int cgetclose(void);
int cgetent(char * *, char * *, const char *);
int cgetfirst(char * *, char * *);
int cgetmatch(const char *, const char *);
int cgetnext(char * *, char * *);
int cgetnum(char *, const char *, long *);
int cgetset(const char *);
int cgetstr(char *, const char *, char * *);
int cgetustr(char *, const char *, char * *);
int daemon(int, int) __asm("_" "daemon" "$1050") __attribute__((availability(macosx,introduced=10.0,deprecated=10.5,message="Use posix_spawn APIs instead."))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
char * devname(dev_t, mode_t);
char * devname_r(dev_t, mode_t, char * buf, int len);
char * getbsize(int *, long *);
int getloadavg(double [], int __nelem);
const char
 *getprogname(void);
void setprogname(const char *);
int heapsort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *));
int heapsort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
int mergesort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *));
int mergesort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
void psort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *))
     __attribute__((availability(macosx,introduced=10.6)));
void psort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
void psort_r(void * __base, size_t __nel, size_t __width, void *,
     int (* _Nonnull __compar)(void *, const void *, const void *))
     __attribute__((availability(macosx,introduced=10.6)));
void qsort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
void qsort_r(void * __base, size_t __nel, size_t __width, void *,
     int (* _Nonnull __compar)(void *, const void *, const void *));
int radixsort(const unsigned char * * __base, int __nel, const unsigned char * __table,
     unsigned __endbyte);
int rpmatch(const char *)
 __attribute__((availability(macos,introduced=10.15))) __attribute__((availability(ios,introduced=13.0))) __attribute__((availability(tvos,introduced=13.0))) __attribute__((availability(watchos,introduced=6.0)));
int sradixsort(const unsigned char * * __base, int __nel, const unsigned char * __table,
     unsigned __endbyte);
void sranddev(void);
void srandomdev(void);
long long
 strtonum(const char *__numstr, long long __minval, long long __maxval, const char * *__errstrp)
 __attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=14.0))) __attribute__((availability(tvos,introduced=14.0))) __attribute__((availability(watchos,introduced=7.0)));
long long
  strtoq(const char *__str, char * *__endptr, int __base);
unsigned long long
  strtouq(const char *__str, char * *__endptr, int __base);
extern char * suboptarg;

void *
  memchr(const void * __s, int __c, size_t __n);
int memcmp(const void * __s1, const void * __s2,
  size_t __n);
void *
  memcpy(void * __dst, const void * __src,
  size_t __n);
void *
  memmove(void * __dst,
  const void * __src, size_t __len);
void *
  memset(void * __b, int __c, size_t __len);
char *
  strcat(char * __s1, const char *__s2)
                                  ;
char * strchr(const char *__s, int __c);
int strcmp(const char *__s1, const char *__s2);
int strcoll(const char *__s1, const char *__s2);
char *
  strcpy(char * __dst, const char *__src)
                                  ;
size_t strcspn(const char *__s, const char *__charset);
char * strerror(int __errnum) __asm("_" "strerror" );
size_t strlen(const char *__s);
char *
  strncat(char * __s1,
  const char * __s2, size_t __n)
                                  ;
int strncmp(const char * __s1,
  const char * __s2, size_t __n);
char *
  strncpy(char * __dst,
        const char * __src, size_t __n)
                                        ;
char * strpbrk(const char *__s, const char *__charset);
char * strrchr(const char *__s, int __c);
size_t strspn(const char *__s, const char *__charset);
char * strstr(const char *__big, const char *__little);
char * strtok(char * __str, const char *__sep);
size_t strxfrm(char * __s1, const char *__s2, size_t __n);
char *
        strtok_r(char * __str, const char *__sep,
        char * *__lasts);
int strerror_r(int __errnum, char * __strerrbuf,
        size_t __buflen);
char * strdup(const char *__s1);
void *
        memccpy(void * __dst, const void * __src,
        int __c, size_t __n);
char *
        stpcpy(char * __dst, const char *__src) ;
char *
        stpncpy(char * __dst,
        const char * __src, size_t __n)
        __attribute__((availability(macosx,introduced=10.7)))
                                        ;
char * strndup(const char * __s1, size_t __n) __attribute__((availability(macosx,introduced=10.7)));
size_t strnlen(const char * __s1, size_t __n) __attribute__((availability(macosx,introduced=10.7)));
char * strsignal(int __sig);
void *
        memmem(const void * __big, size_t __big_len,
        const void * __little, size_t __little_len) __attribute__((availability(macosx,introduced=10.7)));
void memset_pattern4(void * __b, const void * __pattern4, size_t __len) __attribute__((availability(macosx,introduced=10.5)));
void memset_pattern8(void * __b, const void * __pattern8, size_t __len) __attribute__((availability(macosx,introduced=10.5)));
void memset_pattern16(void * __b, const void * __pattern16, size_t __len) __attribute__((availability(macosx,introduced=10.5)));
char *
        strcasestr(const char *__big, const char *__little);
__attribute__((availability(macosx,introduced=15.4))) __attribute__((availability(ios,introduced=18.4)))
__attribute__((availability(tvos,introduced=18.4))) __attribute__((availability(watchos,introduced=11.4)))
char *
        strchrnul(const char *__s, int __c);
char *
        strnstr(const char * __big, const char *__little, size_t __len);
size_t strlcat(char * __dst, const char *__source, size_t __size);
size_t strlcpy(char * __dst, const char *__source, size_t __size);
void strmode(int __mode, char * __bp);
char *
        strsep(char * *__stringp, const char *__delim);
void swab(const void * restrict, void * restrict, ssize_t __len);
__attribute__((availability(macosx,introduced=10.12.1))) __attribute__((availability(ios,introduced=10.1)))
__attribute__((availability(tvos,introduced=10.0.1))) __attribute__((availability(watchos,introduced=3.1)))
int timingsafe_bcmp(const void * __b1, const void * __b2, size_t __len);
__attribute__((availability(macosx,introduced=11.0))) __attribute__((availability(ios,introduced=14.0)))
__attribute__((availability(tvos,introduced=14.0))) __attribute__((availability(watchos,introduced=7.0)))
int strsignal_r(int __sig, char * __strsignalbuf, size_t __buflen);
int bcmp(const void *, const void *, size_t __n) ;
void bcopy(const void *, void *, size_t __n) ;
void bzero(void *, size_t __n) ;
char * index(const char *, int) ;
char * rindex(const char *, int) ;
int ffs(int);
int strcasecmp(const char *, const char *);
int strncasecmp(const char *, const char *, size_t);
int ffsl(long) __attribute__((availability(macosx,introduced=10.5)));
int ffsll(long long) __attribute__((availability(macosx,introduced=10.9)));
int fls(int) __attribute__((availability(macosx,introduced=10.5)));
int flsl(long) __attribute__((availability(macosx,introduced=10.5)));
int flsll(long long) __attribute__((availability(macosx,introduced=10.9)));
typedef __darwin_pthread_t pthread_t;
extern const char *const sys_signame[32];
extern const char *const sys_siglist[32];
int raise(int);
void (* _Nullable bsd_signal(int, void (* _Nullable)(int)))(int);
int kill(pid_t, int) __asm("_" "kill" );
int killpg(pid_t, int) __asm("_" "killpg" );
int pthread_kill(pthread_t, int);
int pthread_sigmask(int, const sigset_t *, sigset_t *) __asm("_" "pthread_sigmask" );
int sigaction(int, const struct sigaction * restrict,
     struct sigaction * restrict);
int sigaddset(sigset_t *, int);
int sigaltstack(const stack_t * restrict, stack_t * restrict) __asm("_" "sigaltstack" ) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int sigdelset(sigset_t *, int);
int sigemptyset(sigset_t *);
int sigfillset(sigset_t *);
int sighold(int);
int sigignore(int);
int siginterrupt(int, int);
int sigismember(const sigset_t *, int);
int sigpause(int) __asm("_" "sigpause" );
int sigpending(sigset_t *);
int sigprocmask(int, const sigset_t * restrict, sigset_t * restrict);
int sigrelse(int);
void (* _Nullable sigset(int, void (* _Nullable)(int)))(int);
int sigsuspend(const sigset_t *) __asm("_" "sigsuspend" );
int sigwait(const sigset_t * restrict, int * restrict) __asm("_" "sigwait" );
void psignal(int, const char *);
int sigblock(int);
int sigsetmask(int);
int sigvec(int, struct sigvec *, struct sigvec *);
inline __attribute__ ((__always_inline__)) unsigned int
__sigbits(int __signo)
{
 if (__signo == 0 || __signo > 32)
  return (0);
 return (1U << (__signo - 1));
}
typedef __darwin_wint_t wint_t;
typedef struct {
 __darwin_rune_t __min;
 __darwin_rune_t __max;
 __darwin_rune_t __map;
 __uint32_t * __types;
} _RuneEntry;
typedef struct {
 int __nranges;
 _RuneEntry * __ranges;
} _RuneRange;
typedef struct {
 char __name[14];
 __uint32_t __mask;
} _RuneCharClass;
typedef struct {
 char __magic[8];
 char __encoding[32];
 __darwin_rune_t (*__sgetrune)(const char * __string, __darwin_size_t __n, char const * *);
 int (*__sputrune)(__darwin_rune_t, char * __string, __darwin_size_t __n, char * *);
 __darwin_rune_t __invalid_rune;
 __uint32_t __runetype[(1 <<8 )];
 __darwin_rune_t __maplower[(1 <<8 )];
 __darwin_rune_t __mapupper[(1 <<8 )];
 _RuneRange __runetype_ext;
 _RuneRange __maplower_ext;
 _RuneRange __mapupper_ext;
 void * __variable;
 int __variable_len;
 int __ncharclasses;
 _RuneCharClass * __charclasses;
} _RuneLocale;
extern _RuneLocale _DefaultRuneLocale;
extern _RuneLocale *_CurrentRuneLocale;
unsigned long ___runetype(__darwin_ct_rune_t);
__darwin_ct_rune_t ___tolower(__darwin_ct_rune_t);
__darwin_ct_rune_t ___toupper(__darwin_ct_rune_t);
inline int
isascii(int _c)
{
 return ((_c & ~0x7F) == 0);
}
int __maskrune(__darwin_ct_rune_t, unsigned long);
inline int
__istype(__darwin_ct_rune_t _c, unsigned long _f)
{
 return (isascii(_c) ? !!(_DefaultRuneLocale.__runetype[_c] & _f)
  : !!__maskrune(_c, _f));
}
inline __darwin_ct_rune_t
__isctype(__darwin_ct_rune_t _c, unsigned long _f)
{
 return (_c < 0 || _c >= (1 <<8 )) ? 0 :
  !!(_DefaultRuneLocale.__runetype[_c] & _f);
}
__darwin_ct_rune_t __toupper(__darwin_ct_rune_t);
__darwin_ct_rune_t __tolower(__darwin_ct_rune_t);
inline int
__wcwidth(__darwin_ct_rune_t _c)
{
 unsigned int _x;
 if (_c == 0)
  return (0);
 _x = (unsigned int)__maskrune(_c, 0xe0000000L|0x00040000L);
 if ((_x & 0xe0000000L) != 0)
  return ((_x & 0xe0000000L) >> 30);
 return ((_x & 0x00040000L) != 0 ? 1 : -1);
}
inline int
isalnum(int _c)
{
 return (__istype(_c, 0x00000100L|0x00000400L));
}
inline int
isalpha(int _c)
{
 return (__istype(_c, 0x00000100L));
}
inline int
isblank(int _c)
{
 return (__istype(_c, 0x00020000L));
}
inline int
iscntrl(int _c)
{
 return (__istype(_c, 0x00000200L));
}
inline int
isdigit(int _c)
{
 return (__isctype(_c, 0x00000400L));
}
inline int
isgraph(int _c)
{
 return (__istype(_c, 0x00000800L));
}
inline int
islower(int _c)
{
 return (__istype(_c, 0x00001000L));
}
inline int
isprint(int _c)
{
 return (__istype(_c, 0x00040000L));
}
inline int
ispunct(int _c)
{
 return (__istype(_c, 0x00002000L));
}
inline int
isspace(int _c)
{
 return (__istype(_c, 0x00004000L));
}
inline int
isupper(int _c)
{
 return (__istype(_c, 0x00008000L));
}
inline int
isxdigit(int _c)
{
 return (__isctype(_c, 0x00010000L));
}
inline int
toascii(int _c)
{
 return (_c & 0x7F);
}
inline int
tolower(int _c)
{
        return (__tolower(_c));
}
inline int
toupper(int _c)
{
        return (__toupper(_c));
}
inline int
digittoint(int _c)
{
 return (__maskrune(_c, 0x0F));
}
inline int
ishexnumber(int _c)
{
 return (__istype(_c, 0x00010000L));
}
inline int
isideogram(int _c)
{
 return (__istype(_c, 0x00080000L));
}
inline int
isnumber(int _c)
{
 return (__istype(_c, 0x00000400L));
}
inline int
isphonogram(int _c)
{
 return (__istype(_c, 0x00200000L));
}
inline int
isrune(int _c)
{
 return (__istype(_c, 0xFFFFFFF0L));
}
inline int
isspecial(int _c)
{
 return (__istype(_c, 0x00100000L));
}
struct accessx_descriptor {
 unsigned int ad_name_offset;
 int ad_flags;
 int ad_pad[2];
};
int getattrlistbulk(int, void *, void *, size_t, uint64_t) __attribute__((availability(macosx,introduced=10.10)));
int getattrlistat(int, const char *, void *, void *, size_t, unsigned long) __attribute__((availability(macosx,introduced=10.10)));
int setattrlistat(int, const char *, void *, void *, size_t, uint32_t) __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
ssize_t freadlink(int, char * restrict, size_t) __attribute__((availability(macos,introduced=13.0))) __attribute__((availability(ios,introduced=16.0))) __attribute__((availability(tvos,introduced=16.0))) __attribute__((availability(watchos,introduced=9.0)));
typedef __darwin_gid_t gid_t;
int faccessat(int, const char *, int, int) __attribute__((availability(macosx,introduced=10.10)));
int fchownat(int, const char *, uid_t, gid_t, int) __attribute__((availability(macosx,introduced=10.10)));
int linkat(int, const char *, int, const char *, int) __attribute__((availability(macosx,introduced=10.10)));
ssize_t readlinkat(int, const char *, char *, size_t) __attribute__((availability(macosx,introduced=10.10)));
int symlinkat(const char *, int, const char *) __attribute__((availability(macosx,introduced=10.10)));
int unlinkat(int, const char *, int) __attribute__((availability(macosx,introduced=10.10)));
__attribute__((availability(macos,introduced=27.0))) __attribute__((availability(ios,introduced=27.0))) __attribute__((availability(tvos,introduced=27.0))) __attribute__((availability(watchos,introduced=27.0))) __attribute__((availability(visionos,introduced=27.0)))
int dup3(int, int, int);
__attribute__((availability(macos,introduced=27.0))) __attribute__((availability(ios,introduced=27.0))) __attribute__((availability(tvos,introduced=27.0))) __attribute__((availability(watchos,introduced=27.0))) __attribute__((availability(visionos,introduced=27.0)))
int pipe2(int [2], int);
typedef __darwin_useconds_t useconds_t;
void _exit(int) __attribute__((__noreturn__));
int access(const char *, int);
unsigned int
  alarm(unsigned int);
int chdir(const char *);
int chown(const char *, uid_t, gid_t);
int close(int) __asm("_" "close" );
int dup(int);
int dup2(int, int);
int execl(const char * __path, const char * __arg0, ...) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execle(const char * __path, const char * __arg0, ...) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execlp(const char * __file, const char * __arg0, ...) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execv(const char * __path, char * const * __argv) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execve(const char * __file, char * const * __argv, char * const * __envp) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execvp(const char * __file, char * const * __argv) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
pid_t fork(void) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
long fpathconf(int, int);
char * getcwd(char *, size_t __size);
gid_t getegid(void);
uid_t geteuid(void);
gid_t getgid(void);
int getgroups(int __gidsetsize, gid_t []);
char * getlogin(void);
pid_t getpgrp(void);
pid_t getpid(void);
pid_t getppid(void);
uid_t getuid(void);
int isatty(int);
int link(const char *, const char *);
off_t lseek(int, off_t, int);
long pathconf(const char *, int);
int pause(void) __asm("_" "pause" );
int pipe(int [2]);
ssize_t read(int, void *, size_t __nbyte) __asm("_" "read" );
int rmdir(const char *);
int setgid(gid_t);
int setpgid(pid_t, pid_t);
pid_t setsid(void);
int setuid(uid_t);
unsigned int
  sleep(unsigned int) __asm("_" "sleep" );
long sysconf(int);
pid_t tcgetpgrp(int);
int tcsetpgrp(int, pid_t);
char * ttyname(int);
int ttyname_r(int, char *, size_t __len) __asm("_" "ttyname_r" );
int unlink(const char *);
ssize_t write(int __fd, const void * __buf, size_t __nbyte) __asm("_" "write" );
size_t confstr(int, char *, size_t __len) __asm("_" "confstr" );
int getopt(int __argc, char * const [], const char *) __asm("_" "getopt" );
extern char *optarg;
extern int optind, opterr, optopt;
__attribute__((__deprecated__)) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
void * brk(const void *);
int chroot(const char *) ;
char * crypt(const char *, const char *);
void encrypt(char *, int) __asm("_" "encrypt" );
int fchdir(int);
long gethostid(void);
pid_t getpgid(pid_t);
pid_t getsid(pid_t);
int getdtablesize(void) ;
int getpagesize(void) __attribute__((__const__)) ;
char * getpass(const char *) ;
char * getwd(char *) ;
int lchown(const char *, uid_t, gid_t) __asm("_" "lchown" );
int lockf(int, int, off_t) __asm("_" "lockf" );
int nice(int) __asm("_" "nice" );
ssize_t pread(int __fd, void * __buf, size_t __nbyte, off_t __offset) __asm("_" "pread" );
ssize_t pwrite(int __fd, const void * __buf, size_t __nbyte, off_t __offset) __asm("_" "pwrite" );
__attribute__((__deprecated__)) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
void * sbrk(int);
pid_t setpgrp(void) __asm("_" "setpgrp" );
int setregid(gid_t, gid_t) __asm("_" "setregid" );
int setreuid(uid_t, uid_t) __asm("_" "setreuid" );
void swab(const void * restrict , void * restrict , ssize_t __nbytes);
void sync(void);
int truncate(const char *, off_t);
useconds_t ualarm(useconds_t, useconds_t);
int usleep(useconds_t) __asm("_" "usleep" );
__attribute__((__deprecated__("Use posix_spawn or fork")))
pid_t vfork(void) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int fsync(int) __asm("_" "fsync" );
int ftruncate(int, off_t);
int getlogin_r(char *, size_t __namelen);
int fchown(int, uid_t, gid_t);
int gethostname(char *, size_t __namelen);
ssize_t readlink(const char * restrict, char * restrict, size_t __bufsize);
int setegid(gid_t);
int seteuid(uid_t);
int symlink(const char *, const char *);
typedef struct fd_set {
 __int32_t fds_bits[((((1024) % ((sizeof(__int32_t) * 8))) == 0) ? ((1024) / ((sizeof(__int32_t) * 8))) : (((1024) / ((sizeof(__int32_t) * 8))) + 1))];
} fd_set;
int __darwin_check_fd_set_overflow(int, const void *, int) __attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=14.0))) __attribute__((availability(tvos,introduced=14.0))) __attribute__((availability(watchos,introduced=7.0)));
inline __attribute__ ((__always_inline__)) int
__darwin_check_fd_set(int _a, const void *_b)
{
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunguarded-availability-new"
 if ((uintptr_t)&__darwin_check_fd_set_overflow != (uintptr_t) 0) {
  return __darwin_check_fd_set_overflow(_a, _b, 0);
 } else {
  return 1;
 }
#pragma clang diagnostic pop
}
inline __attribute__ ((__always_inline__)) int
__darwin_fd_isset(int _fd, const struct fd_set *_p)
{
 if (__darwin_check_fd_set(_fd, (const void *) _p)) {
  return _p->fds_bits[(unsigned long)_fd / (sizeof(__int32_t) * 8)] & ((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % (sizeof(__int32_t) * 8))));
 }
 return 0;
}
inline __attribute__ ((__always_inline__)) void
__darwin_fd_set(int _fd, struct fd_set *const _p)
{
 if (__darwin_check_fd_set(_fd, (const void *) _p)) {
  (_p->fds_bits[(unsigned long)_fd / (sizeof(__int32_t) * 8)] |= ((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % (sizeof(__int32_t) * 8)))));
 }
}
inline __attribute__ ((__always_inline__)) void
__darwin_fd_clr(int _fd, struct fd_set *const _p)
{
 if (__darwin_check_fd_set(_fd, (const void *) _p)) {
  (_p->fds_bits[(unsigned long)_fd / (sizeof(__int32_t) * 8)] &= ~((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % (sizeof(__int32_t) * 8)))));
 }
}
struct timespec
{
 __darwin_time_t tv_sec;
 long tv_nsec;
};
typedef __darwin_time_t time_t;
typedef __darwin_suseconds_t suseconds_t;
int pselect(int, fd_set * restrict, fd_set * restrict,
    fd_set * restrict, const struct timespec * restrict,
    const sigset_t * restrict)
__asm("_" "pselect" "$1050")
;
int select(int, fd_set * restrict, fd_set * restrict,
    fd_set * restrict, struct timeval * restrict)
__asm("_" "select" "$1050")
;
typedef __darwin_uuid_t uuid_t;
void _Exit(int) __attribute__((__noreturn__));
int accessx_np(const struct accessx_descriptor *, size_t __sz, int *, uid_t);
int acct(const char *);
int add_profil(char *, size_t __bufsiz, unsigned long, unsigned int) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
void endusershell(void);
int execvP(const char * __file, const char * __searchpath, char * const * __argv) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
char * fflagstostr(unsigned long);
int getdomainname(char *, int __namelen);
int getgrouplist(const char *, int, int *, int *__ngroups);
int gethostuuid(uuid_t, const struct timespec *) __attribute__((availability(macos,introduced=10.5))) __attribute__((availability(ios,unavailable))) __attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable)));

mode_t getmode(const void *, mode_t);
int getpeereid(int, uid_t *, gid_t *);
int getsgroups_np(int *, uuid_t);
char * getusershell(void);
int getwgroups_np(int *, uuid_t);
int initgroups(const char *, int);
int issetugid(void);
char * mkdtemp(char *);
int mknod(const char *, mode_t, dev_t);
int mkpath_np(const char *path, mode_t omode) __attribute__((availability(macosx,introduced=10.8)));
int mkpathat_np(int dfd, const char *path, mode_t omode)
  __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int mkstemp(char *);
int mkstemps(char *, int);
char * mktemp(char *);
int mkostemp(char * path, int oflags)
  __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int mkostemps(char * path, int slen, int oflags)
  __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int mkstemp_dprotected_np(char * path, int dpclass, int dpflags)
  __attribute__((availability(macosx,unavailable))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
char * mkdtempat_np(int dfd, char * path)
  __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0)))
  __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int mkstempsat_np(int dfd, char * path, int slen)
  __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0)))
  __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int mkostempsat_np(int dfd, char * path, int slen, int oflags)
  __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0)))
  __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int nfssvc(int, void *);
int profil(char *, size_t __bufsiz, unsigned long, unsigned int);
__attribute__((__deprecated__("Use of per-thread security contexts is error-prone and discouraged.")))
int pthread_setugid_np(uid_t, gid_t);
int pthread_getugid_np(uid_t *, gid_t *);
int reboot(int);
int revoke(const char *);
__attribute__((__deprecated__)) int rcmd(char * *, int, const char *, const char *, const char *, int *);
__attribute__((__deprecated__)) int rcmd_af(char * *, int, const char *, const char *, const char *, int *,
  int);
__attribute__((__deprecated__)) int rresvport(int *);
__attribute__((__deprecated__)) int rresvport_af(int *, int);
__attribute__((__deprecated__)) int iruserok(unsigned long, int, const char *, const char *);
__attribute__((__deprecated__)) int iruserok_sa(const void *, int, int, const char *, const char *);
__attribute__((__deprecated__)) int ruserok(const char *, int, const char *, const char *);
int setdomainname(const char *, int __namelen);
int setgroups(int, const gid_t *);
void sethostid(long);
int sethostname(const char *, int __namelen);
void setkey(const char *) __asm("_" "setkey" );
int setlogin(const char *);
void *setmode(const char *) __asm("_" "setmode" );
int setrgid(gid_t);
int setruid(uid_t);
int setsgroups_np(int, const uuid_t);
void setusershell(void);
int setwgroups_np(int, const uuid_t);
int strtofflags(char * *, unsigned long *, unsigned long *);
int swapon(const char *);
int ttyslot(void);
int undelete(const char *);
int unwhiteout(const char *);
void * valloc(size_t __size);
__attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
__attribute__((availability(ios,deprecated=10.0,message="syscall(2) is unsupported; " "please switch to a supported interface. For SYS_kdebug_trace use kdebug_signpost().")))
__attribute__((availability(macosx,deprecated=10.12,message="syscall(2) is unsupported; " "please switch to a supported interface. For SYS_kdebug_trace use kdebug_signpost().")))
int syscall(int, ...);
extern char *suboptarg;
int getsubopt(char * *, char * const *, char * *);
int fgetattrlist(int,void*,void *,size_t __attrBufSize,unsigned int) __attribute__((availability(macosx,introduced=10.6)));
int fsetattrlist(int,void*,void *,size_t __attrBufSize,unsigned int) __attribute__((availability(macosx,introduced=10.6)));
int getattrlist(const char*,void*,void *,size_t __attrBufSize,unsigned int) __asm("_" "getattrlist" );
int setattrlist(const char*,void*,void *,size_t __attrBufSize,unsigned int) __asm("_" "setattrlist" );
int exchangedata(const char*,const char*,unsigned int) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int getdirentriesattr(int,void*,void *,size_t __attrBufSize,unsigned int*,unsigned int*,unsigned int*,unsigned int) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
struct fssearchblock;
struct searchstate;
int searchfs(const char *, struct fssearchblock *, unsigned long *, unsigned int, unsigned int, struct searchstate *) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int fsctl(const char *,unsigned long,void *,unsigned int);
int ffsctl(int,unsigned long,void *,unsigned int) __attribute__((availability(macosx,introduced=10.6)));
int fsync_volume_np(int, int) __attribute__((availability(macosx,introduced=10.8)));
int sync_volume_np(const char *, int) __attribute__((availability(macosx,introduced=10.8)));
extern int optreset;
void __assert_rtn(const char *, const char *, int, const char *) __attribute__((__noreturn__)) __attribute__((__cold__)) __attribute__((__disable_tail_calls__));
#pragma clang assume_nonnull begin
#pragma clang assume_nonnull end
struct sched_param { int sched_priority; char __opaque[4]; };
extern int sched_yield(void);
extern int sched_get_priority_min(int);
extern int sched_get_priority_max(int);
typedef __darwin_clock_t clock_t;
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
 long tm_gmtoff;
 char * tm_zone;
};
extern char * tzname[];
extern int getdate_err;
extern long timezone __asm("_" "timezone" );
extern int daylight;
char * asctime(const struct tm *);
clock_t clock(void) __asm("_" "clock" );
char * ctime(const time_t *);
double difftime(time_t, time_t);
struct tm *getdate(const char *);
struct tm *gmtime(const time_t *);
struct tm *localtime(const time_t *);
time_t mktime(struct tm *) __asm("_" "mktime" );
size_t strftime(char * restrict, size_t __maxsize, const char * restrict, const struct tm * restrict) __asm("_" "strftime" );
char * strptime(const char * restrict, const char * restrict, struct tm * restrict) __asm("_" "strptime" );
time_t time(time_t *);
void tzset(void);
char * asctime_r(const struct tm * restrict, char * restrict );
char * ctime_r(const time_t *, char *);
struct tm *gmtime_r(const time_t * restrict, struct tm * restrict);
struct tm *localtime_r(const time_t * restrict, struct tm * restrict);
time_t posix2time(time_t);
void tzsetwall(void);
time_t time2posix(time_t);
time_t timelocal(struct tm * const);
time_t timegm(struct tm * const);
int nanosleep(const struct timespec *__rqtp, struct timespec *__rmtp) __asm("_" "nanosleep" );
typedef enum {
_CLOCK_REALTIME __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 0,
_CLOCK_MONOTONIC __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 6,
_CLOCK_MONOTONIC_RAW __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 4,
_CLOCK_MONOTONIC_RAW_APPROX __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 5,
_CLOCK_UPTIME_RAW __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 8,
_CLOCK_UPTIME_RAW_APPROX __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 9,
_CLOCK_PROCESS_CPUTIME_ID __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 12,
_CLOCK_THREAD_CPUTIME_ID __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 16
} clockid_t;
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)))
int clock_getres(clockid_t __clock_id, struct timespec *__res);
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)))
int clock_gettime(clockid_t __clock_id, struct timespec *__tp);
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)))
__uint64_t clock_gettime_nsec_np(clockid_t __clock_id);
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,unavailable)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable)))
int clock_settime(clockid_t __clock_id, const struct timespec *__tp);
__attribute__((availability(macos,introduced=10.15))) __attribute__((availability(ios,introduced=13.0))) __attribute__((availability(tvos,introduced=13.0))) __attribute__((availability(watchos,introduced=6.0)))
int timespec_get(struct timespec *ts, int base);
typedef __darwin_pthread_cond_t pthread_cond_t;
typedef __darwin_pthread_condattr_t pthread_condattr_t;
typedef __darwin_pthread_key_t pthread_key_t;
typedef __darwin_pthread_mutex_t pthread_mutex_t;
typedef __darwin_pthread_mutexattr_t pthread_mutexattr_t;
typedef __darwin_pthread_once_t pthread_once_t;
typedef __darwin_pthread_rwlock_t pthread_rwlock_t;
typedef __darwin_pthread_rwlockattr_t pthread_rwlockattr_t;
enum { QOS_CLASS_USER_INTERACTIVE __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x21, QOS_CLASS_USER_INITIATED __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x19, QOS_CLASS_DEFAULT __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x15, QOS_CLASS_UTILITY __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x11, QOS_CLASS_BACKGROUND __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x09, QOS_CLASS_UNSPECIFIED __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x00, }; typedef unsigned int qos_class_t;
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
qos_class_t
qos_class_self(void);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
qos_class_t
qos_class_main(void);
#pragma clang assume_nonnull begin
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_attr_set_qos_class_np(pthread_attr_t *__attr,
  qos_class_t __qos_class, int __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_attr_get_qos_class_np(pthread_attr_t * restrict __attr,
  qos_class_t * _Nullable restrict __qos_class,
  int * _Nullable restrict __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_set_qos_class_self_np(qos_class_t __qos_class,
  int __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_get_qos_class_np(pthread_t __pthread,
  qos_class_t * _Nullable restrict __qos_class,
  int * _Nullable restrict __relative_priority);
typedef struct pthread_override_s* pthread_override_t;
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
pthread_override_t
pthread_override_qos_class_start_np(pthread_t __pthread,
  qos_class_t __qos_class, int __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_override_qos_class_end_np(pthread_override_t __override);
#pragma clang assume_nonnull end
typedef __darwin_mach_port_t mach_port_t;
#pragma clang assume_nonnull begin
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_atfork(void (* _Nullable)(void), void (* _Nullable)(void),
  void (* _Nullable)(void));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_destroy(pthread_attr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getdetachstate(const pthread_attr_t *, int *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getguardsize(const pthread_attr_t * restrict, size_t * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getinheritsched(const pthread_attr_t * restrict, int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getschedparam(const pthread_attr_t * restrict,
  struct sched_param * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getschedpolicy(const pthread_attr_t * restrict, int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getscope(const pthread_attr_t * restrict, int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getstack(const pthread_attr_t * restrict,
  void * _Nullable * _Nonnull restrict, size_t * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getstackaddr(const pthread_attr_t * restrict,
  void * _Nullable * _Nonnull restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getstacksize(const pthread_attr_t * restrict, size_t * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_init(pthread_attr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setdetachstate(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setguardsize(pthread_attr_t *, size_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setinheritsched(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setschedparam(pthread_attr_t * restrict,
  const struct sched_param * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setschedpolicy(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setscope(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setstack(pthread_attr_t *, void *, size_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setstackaddr(pthread_attr_t *, void *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setstacksize(pthread_attr_t *, size_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cancel(pthread_t) __asm("_" "pthread_cancel" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_broadcast(pthread_cond_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_destroy(pthread_cond_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_init(
  pthread_cond_t * restrict,
  const pthread_condattr_t * _Nullable restrict)
  __asm("_" "pthread_cond_init" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_signal(pthread_cond_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_cond_timedwait(
  pthread_cond_t * restrict, pthread_mutex_t * restrict,
  const struct timespec * _Nullable restrict)
  __asm("_" "pthread_cond_timedwait" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_cond_wait(pthread_cond_t * restrict,
  pthread_mutex_t * restrict) __asm("_" "pthread_cond_wait" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_destroy(pthread_condattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_init(pthread_condattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_getpshared(const pthread_condattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_setpshared(pthread_condattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_create(pthread_t _Nullable * _Nonnull restrict,
  const pthread_attr_t * _Nullable restrict,
  void * _Nullable (* _Nonnull)(void * _Nullable),
  void * _Nullable restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_detach(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_equal(pthread_t _Nullable, pthread_t _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Thread lifecycle is owned by Swift Concurrency runtime" "\")")))
void pthread_exit(void * _Nullable) __attribute__((__noreturn__));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_getconcurrency(void);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_getschedparam(pthread_t , int * _Nullable restrict,
  struct sched_param * _Nullable restrict);
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task Local Values instead" "\")")))
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
void* _Nullable pthread_getspecific(pthread_key_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_join(pthread_t , void * _Nullable * _Nullable)
  __asm("_" "pthread_join" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_key_create(pthread_key_t *, void (* _Nullable)(void *));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_key_delete(pthread_key_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_destroy(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_getprioceiling(const pthread_mutex_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_init(pthread_mutex_t * restrict,
  const pthread_mutexattr_t * _Nullable restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use OSAllocatedUnfairLock's withLock or NSLock for async-safe scoped locking" "\")")))
int pthread_mutex_lock(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_setprioceiling(pthread_mutex_t * restrict, int,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use OSAllocatedUnfairLock's withLockIfAvailable or NSLock for async-safe scoped locking" "\")")))
int pthread_mutex_trylock(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use OSAllocatedUnfairLock's withLock or NSLock for async-safe scoped locking" "\")")))
int pthread_mutex_unlock(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_destroy(pthread_mutexattr_t *) __asm("_" "pthread_mutexattr_destroy" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_getprioceiling(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_getprotocol(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_getpshared(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_gettype(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.13.4))) __attribute__((availability(ios,introduced=11.3))) __attribute__((availability(watchos,introduced=4.3))) __attribute__((availability(tvos,introduced=11.3)))
int pthread_mutexattr_getpolicy_np(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_init(pthread_mutexattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_setprioceiling(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_setprotocol(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_setpshared(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_settype(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.7))) __attribute__((availability(ios,introduced=5.0)))
int pthread_mutexattr_setpolicy_np(pthread_mutexattr_t *, int);
__attribute__((availability(swift,unavailable,message="Use lazily initialized globals instead")))
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_once(pthread_once_t *, void (* _Nonnull)(void));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlock_destroy(pthread_rwlock_t * ) __asm("_" "pthread_rwlock_destroy" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlock_init(pthread_rwlock_t * restrict,
  const pthread_rwlockattr_t * _Nullable restrict)
  __asm("_" "pthread_rwlock_init" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_rdlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_rdlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_tryrdlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_tryrdlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_trywrlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_trywrlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_wrlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_wrlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_unlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_unlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_destroy(pthread_rwlockattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_getpshared(const pthread_rwlockattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_init(pthread_rwlockattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_setpshared(pthread_rwlockattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
pthread_t pthread_self(void);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task cancellation instead" "\")")))
int pthread_setcancelstate(int , int * _Nullable)
  __asm("_" "pthread_setcancelstate" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task cancellation instead" "\")")))
int pthread_setcanceltype(int , int * _Nullable)
  __asm("_" "pthread_setcanceltype" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_setconcurrency(int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_setschedparam(pthread_t, int, const struct sched_param *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task Local Values instead" "\")")))
int pthread_setspecific(pthread_key_t , const void * _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task cancellation instead" "\")")))
void pthread_testcancel(void) __asm("_" "pthread_testcancel" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_is_threaded_np(void);
__attribute__((availability(macos,introduced=10.6))) __attribute__((availability(ios,introduced=3.2)))
int pthread_threadid_np(pthread_t _Nullable,__uint64_t* _Nullable);
__attribute__((availability(macos,introduced=10.6))) __attribute__((availability(ios,introduced=3.2)))
int pthread_getname_np(pthread_t,char*,size_t);
__attribute__((availability(macos,introduced=10.6))) __attribute__((availability(ios,introduced=3.2)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Thread lifecycle is owned by Swift Concurrency runtime" "\")")))
int pthread_setname_np(const char*);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_main_np(void);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
mach_port_t pthread_mach_thread_np(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
size_t pthread_get_stacksize_np(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
void* pthread_get_stackaddr_np(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_signal_thread_np(pthread_cond_t *, pthread_t _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_cond_timedwait_relative_np(pthread_cond_t *, pthread_mutex_t *,
  const struct timespec * _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_create_suspended_np(
  pthread_t _Nullable * _Nonnull, const pthread_attr_t * _Nullable,
  void * _Nullable (* _Nonnull)(void * _Nullable), void * _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_kill(pthread_t, int);
__attribute__((availability(macos,introduced=10.5))) __attribute__((availability(ios,introduced=2.0)))
_Nullable pthread_t pthread_from_mach_thread_np(mach_port_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_sigmask(int, const sigset_t * _Nullable, sigset_t * _Nullable)
  __asm("_" "pthread_sigmask" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task.yield(), or await a condition instead of spinning" "\")")))
void pthread_yield_np(void);
__attribute__((availability(macos,introduced=11.0)))
__attribute__((availability(ios,unavailable))) __attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable)))
void pthread_jit_write_protect_np(int enabled);
__attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=17.4)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable))) __attribute__((availability(visionos,unavailable)))
int pthread_jit_write_protect_supported_np(void);
typedef int (*pthread_jit_write_callback_t)(void * _Nullable ctx);
__attribute__((availability(macos,introduced=11.4))) __attribute__((availability(ios,introduced=17.4)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable))) __attribute__((availability(visionos,unavailable)))
__attribute__((availability(swift,unavailable,message="This interface cannot be safely used from Swift")))
int pthread_jit_write_with_callback_np(
  pthread_jit_write_callback_t _Nonnull callback, void * _Nullable ctx);
__attribute__((availability(macos,introduced=12.1))) __attribute__((availability(ios,introduced=17.4)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable))) __attribute__((availability(visionos,unavailable)))
void pthread_jit_write_freeze_callbacks_np(void);
__attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=14.2))) __attribute__((availability(tvos,introduced=14.2))) __attribute__((availability(watchos,introduced=7.1)))
int
pthread_cpu_number_np(size_t *cpu_number_out);
#pragma clang assume_nonnull end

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
extern int eof;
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
typedef __darwin_off_t regoff_t;
typedef struct {
 int re_magic;
 size_t re_nsub;
 const char * re_endp;
 struct re_guts *re_g;
} regex_t;
typedef struct {
 regoff_t rm_so;
 regoff_t rm_eo;
} regmatch_t;
int regcomp(regex_t * restrict, const char * restrict, int) __asm("_" "regcomp" );
size_t regerror(int, const regex_t * restrict, char * restrict, size_t __errbuf_size) __attribute__((__cold__));
int regexec(const regex_t * restrict, const char * restrict, size_t __nmatch,
  regmatch_t __pmatch[ restrict ], int);
void regfree(regex_t *);
int regncomp(regex_t * restrict, const char * restrict, size_t __len, int)
  __attribute__((availability(macosx,introduced=10.8)));
int regnexec(const regex_t * restrict, const char * restrict, size_t __len,
  size_t __nmatch, regmatch_t __pmatch[ restrict ], int)
  __attribute__((availability(macosx,introduced=10.8)));
int regwcomp(regex_t * restrict, const wchar_t * restrict, int)
  __attribute__((availability(macosx,introduced=10.8)));
int regwexec(const regex_t * restrict, const wchar_t * restrict, size_t __nmatch,
  regmatch_t __pmatch[ restrict ], int)
  __attribute__((availability(macosx,introduced=10.8)));
int regwncomp(regex_t * restrict, const wchar_t * restrict, size_t __len, int)
  __attribute__((availability(macosx,introduced=10.8)));
int regwnexec(const regex_t * restrict, const wchar_t * restrict,
  size_t __len, size_t __nmatch, regmatch_t __pmatch[ restrict ], int)
  __attribute__((availability(macosx,introduced=10.8)));
 typedef float float_t;
    typedef double double_t;
extern int __math_errhandling(void);
extern int __fpclassifyf(float);
extern int __fpclassifyd(double);
extern int __fpclassifyl(long double);
inline __attribute__ ((__always_inline__)) int __inline_isfinitef(float);
inline __attribute__ ((__always_inline__)) int __inline_isfinited(double);
inline __attribute__ ((__always_inline__)) int __inline_isfinitel(long double);
inline __attribute__ ((__always_inline__)) int __inline_isinff(float);
inline __attribute__ ((__always_inline__)) int __inline_isinfd(double);
inline __attribute__ ((__always_inline__)) int __inline_isinfl(long double);
inline __attribute__ ((__always_inline__)) int __inline_isnanf(float);
inline __attribute__ ((__always_inline__)) int __inline_isnand(double);
inline __attribute__ ((__always_inline__)) int __inline_isnanl(long double);
inline __attribute__ ((__always_inline__)) int __inline_isnormalf(float);
inline __attribute__ ((__always_inline__)) int __inline_isnormald(double);
inline __attribute__ ((__always_inline__)) int __inline_isnormall(long double);
inline __attribute__ ((__always_inline__)) int __inline_signbitf(float);
inline __attribute__ ((__always_inline__)) int __inline_signbitd(double);
inline __attribute__ ((__always_inline__)) int __inline_signbitl(long double);
inline __attribute__ ((__always_inline__)) int __inline_isfinitef(float __x) {
    return __x == __x && __builtin_fabsf(__x) != __builtin_inff();
}
inline __attribute__ ((__always_inline__)) int __inline_isfinited(double __x) {
    return __x == __x && __builtin_fabs(__x) != __zibra_inf();
}
inline __attribute__ ((__always_inline__)) int __inline_isfinitel(long double __x) {
    return __x == __x && __zibra_fabsl(__x) != __zibra_infl();
}
inline __attribute__ ((__always_inline__)) int __inline_isinff(float __x) {
    return __builtin_fabsf(__x) == __builtin_inff();
}
inline __attribute__ ((__always_inline__)) int __inline_isinfd(double __x) {
    return __builtin_fabs(__x) == __zibra_inf();
}
inline __attribute__ ((__always_inline__)) int __inline_isinfl(long double __x) {
    return __zibra_fabsl(__x) == __zibra_infl();
}
inline __attribute__ ((__always_inline__)) int __inline_isnanf(float __x) {
    return __x != __x;
}
inline __attribute__ ((__always_inline__)) int __inline_isnand(double __x) {
    return __x != __x;
}
inline __attribute__ ((__always_inline__)) int __inline_isnanl(long double __x) {
    return __x != __x;
}
inline __attribute__ ((__always_inline__)) int __inline_signbitf(float __x) {
    union { float __f; unsigned int __u; } __u;
    __u.__f = __x;
    return (int)(__u.__u >> 31);
}
inline __attribute__ ((__always_inline__)) int __inline_signbitd(double __x) {
    union { double __f; unsigned long long __u; } __u;
    __u.__f = __x;
    return (int)(__u.__u >> 63);
}
inline __attribute__ ((__always_inline__)) int __inline_signbitl(long double __x) {
    union {
        long double __ld;
        struct{ unsigned long long __m; unsigned short __sexp; } __p;
    } __u;
    __u.__ld = __x;
    return (int)(__u.__p.__sexp >> 15);
}
inline __attribute__ ((__always_inline__)) int __inline_isnormalf(float __x) {
    return __inline_isfinitef(__x) && __builtin_fabsf(__x) >= 1.17549435e-38F;
}
inline __attribute__ ((__always_inline__)) int __inline_isnormald(double __x) {
    return __inline_isfinited(__x) && __builtin_fabs(__x) >= 2.2250738585072014e-308;
}
inline __attribute__ ((__always_inline__)) int __inline_isnormall(long double __x) {
    return __inline_isfinitel(__x) && __zibra_fabsl(__x) >= 3.36210314311209350626e-4932L;
}
extern float acosf(float);
extern double acos(double);
extern long double acosl(long double);
extern float asinf(float);
extern double asin(double);
extern long double asinl(long double);
extern float atanf(float);
extern double atan(double);
extern long double atanl(long double);
extern float atan2f(float, float);
extern double atan2(double, double);
extern long double atan2l(long double, long double);
extern float cosf(float);
extern double cos(double);
extern long double cosl(long double);
extern float sinf(float);
extern double sin(double);
extern long double sinl(long double);
extern float tanf(float);
extern double tan(double);
extern long double tanl(long double);
extern float acoshf(float);
extern double acosh(double);
extern long double acoshl(long double);
extern float asinhf(float);
extern double asinh(double);
extern long double asinhl(long double);
extern float atanhf(float);
extern double atanh(double);
extern long double atanhl(long double);
extern float coshf(float);
extern double cosh(double);
extern long double coshl(long double);
extern float sinhf(float);
extern double sinh(double);
extern long double sinhl(long double);
extern float tanhf(float);
extern double tanh(double);
extern long double tanhl(long double);
extern float expf(float);
extern double exp(double);
extern long double expl(long double);
extern float exp2f(float);
extern double exp2(double);
extern long double exp2l(long double);
extern float expm1f(float);
extern double expm1(double);
extern long double expm1l(long double);
extern float logf(float);
extern double log(double);
extern long double logl(long double);
extern float log10f(float);
extern double log10(double);
extern long double log10l(long double);
extern float log2f(float);
extern double log2(double);
extern long double log2l(long double);
extern float log1pf(float);
extern double log1p(double);
extern long double log1pl(long double);
extern float logbf(float);
extern double logb(double);
extern long double logbl(long double);
extern float modff(float, float *);
extern double modf(double, double *);
extern long double modfl(long double, long double *);
extern float ldexpf(float, int);
extern double ldexp(double, int);
extern long double ldexpl(long double, int);
extern float frexpf(float, int *);
extern double frexp(double, int *);
extern long double frexpl(long double, int *);
extern int ilogbf(float);
extern int ilogb(double);
extern int ilogbl(long double);
extern float scalbnf(float, int);
extern double scalbn(double, int);
extern long double scalbnl(long double, int);
extern float scalblnf(float, long int);
extern double scalbln(double, long int);
extern long double scalblnl(long double, long int);
extern float fabsf(float);
extern double fabs(double);
extern long double fabsl(long double);
extern float cbrtf(float);
extern double cbrt(double);
extern long double cbrtl(long double);
extern float hypotf(float, float);
extern double hypot(double, double);
extern long double hypotl(long double, long double);
extern float powf(float, float);
extern double pow(double, double);
extern long double powl(long double, long double);
extern float sqrtf(float);
extern double sqrt(double);
extern long double sqrtl(long double);
extern float erff(float);
extern double erf(double);
extern long double erfl(long double);
extern float erfcf(float);
extern double erfc(double);
extern long double erfcl(long double);
extern float lgammaf(float);
extern double lgamma(double);
extern long double lgammal(long double);
extern float tgammaf(float);
extern double tgamma(double);
extern long double tgammal(long double);
extern float ceilf(float);
extern double ceil(double);
extern long double ceill(long double);
extern float floorf(float);
extern double floor(double);
extern long double floorl(long double);
extern float nearbyintf(float);
extern double nearbyint(double);
extern long double nearbyintl(long double);
extern float rintf(float);
extern double rint(double);
extern long double rintl(long double);
extern long int lrintf(float);
extern long int lrint(double);
extern long int lrintl(long double);
extern float roundf(float);
extern double round(double);
extern long double roundl(long double);
extern long int lroundf(float);
extern long int lround(double);
extern long int lroundl(long double);
extern long long int llrintf(float);
extern long long int llrint(double);
extern long long int llrintl(long double);
extern long long int llroundf(float);
extern long long int llround(double);
extern long long int llroundl(long double);
extern float truncf(float);
extern double trunc(double);
extern long double truncl(long double);
extern float fmodf(float, float);
extern double fmod(double, double);
extern long double fmodl(long double, long double);
extern float remainderf(float, float);
extern double remainder(double, double);
extern long double remainderl(long double, long double);
extern float remquof(float, float, int *);
extern double remquo(double, double, int *);
extern long double remquol(long double, long double, int *);
extern float copysignf(float, float);
extern double copysign(double, double);
extern long double copysignl(long double, long double);
extern float nanf(const char *);
extern double nan(const char *);
extern long double nanl(const char *);
extern float nextafterf(float, float);
extern double nextafter(double, double);
extern long double nextafterl(long double, long double);
extern double nexttoward(double, long double);
extern float nexttowardf(float, long double);
extern long double nexttowardl(long double, long double);
extern float fdimf(float, float);
extern double fdim(double, double);
extern long double fdiml(long double, long double);
extern float fmaxf(float, float);
extern double fmax(double, double);
extern long double fmaxl(long double, long double);
extern float fminf(float, float);
extern double fmin(double, double);
extern long double fminl(long double, long double);
extern float fmaf(float, float, float);
extern double fma(double, double, double);
extern long double fmal(long double, long double, long double);
extern float __inff(void)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,message="use `(float)INFINITY` instead"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern double __inf(void)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,message="use `INFINITY` instead"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern long double __infl(void)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,message="use `(long double)INFINITY` instead"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern float __nan(void)
__attribute__((availability(macos,introduced=10.0,deprecated=10.14,message="use `NAN` instead"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern float __exp10f(float) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
extern double __exp10(double) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
inline __attribute__ ((__always_inline__)) void __sincosf(float __x, float *__sinp, float *__cosp);
inline __attribute__ ((__always_inline__)) void __sincos(double __x, double *__sinp, double *__cosp);
extern float __cospif(float) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
extern double __cospi(double) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
extern float __sinpif(float) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
extern double __sinpi(double) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
extern float __tanpif(float) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
extern double __tanpi(double) __attribute__((availability(macos,introduced=10.9))) __attribute__((availability(ios,introduced=7.0)));
extern _Float16 __fabsf16(_Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __hypotf16(_Float16, _Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __sqrtf16(_Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __ceilf16(_Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __floorf16(_Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __rintf16(_Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __roundf16(_Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __truncf16(_Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __copysignf16(_Float16, _Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __nextafterf16(_Float16, _Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __fmaxf16(_Float16, _Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __fminf16(_Float16, _Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
extern _Float16 __fmaf16(_Float16, _Float16, _Float16) __attribute__((availability(macos,introduced=15.0))) __attribute__((availability(ios,introduced=18.0))) __attribute__((availability(watchos,introduced=11.0))) __attribute__((availability(tvos,introduced=18.0)));
inline __attribute__ ((__always_inline__)) void __sincospif(float __x, float *__sinp, float *__cosp);
inline __attribute__ ((__always_inline__)) void __sincospi(double __x, double *__sinp, double *__cosp);
struct __float2 { float __sinval; float __cosval; };
struct __double2 { double __sinval; double __cosval; };
extern struct __float2 __sincosf_stret(float);
extern struct __double2 __sincos_stret(double);
extern struct __float2 __sincospif_stret(float);
extern struct __double2 __sincospi_stret(double);
inline __attribute__ ((__always_inline__)) void __sincosf(float __x, float *__sinp, float *__cosp) {
    const struct __float2 __stret = __sincosf_stret(__x);
    *__sinp = __stret.__sinval; *__cosp = __stret.__cosval;
}
inline __attribute__ ((__always_inline__)) void __sincos(double __x, double *__sinp, double *__cosp) {
    const struct __double2 __stret = __sincos_stret(__x);
    *__sinp = __stret.__sinval; *__cosp = __stret.__cosval;
}
inline __attribute__ ((__always_inline__)) void __sincospif(float __x, float *__sinp, float *__cosp) {
    const struct __float2 __stret = __sincospif_stret(__x);
    *__sinp = __stret.__sinval; *__cosp = __stret.__cosval;
}
inline __attribute__ ((__always_inline__)) void __sincospi(double __x, double *__sinp, double *__cosp) {
    const struct __double2 __stret = __sincospi_stret(__x);
    *__sinp = __stret.__sinval; *__cosp = __stret.__cosval;
}
extern double j0(double) __attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,introduced=3.2)));
extern double j1(double) __attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,introduced=3.2)));
extern double jn(int, double) __attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,introduced=3.2)));
extern double y0(double) __attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,introduced=3.2)));
extern double y1(double) __attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,introduced=3.2)));
extern double yn(int, double) __attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,introduced=3.2)));
extern double scalb(double, double);
extern int signgam;
extern long int rinttol(double)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,replacement="lrint"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern long int roundtol(double)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,replacement="lround"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern double drem(double, double)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,replacement="remainder"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern int finite(double)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,message="Use `isfinite((double)x)` instead."))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern double gamma(double)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,replacement="tgamma"))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
extern double significand(double)
__attribute__((availability(macos,introduced=10.0,deprecated=10.9,message="Use `2*frexp( )` or `scalbn(x, -ilogb(x))` instead."))) __attribute__((availability(ios,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
struct exception {
    int type;
    char *name;
    double arg1;
    double arg2;
    double retval;
};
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
  fprintf (__stderrp, "Stack now");
  for (; yybottom <= yytop; yybottom++)
    {
      int yybot = *yybottom;
      fprintf (__stderrp, " %d", yybot);
    }
  fprintf (__stderrp, "\n");
}
static void
yy_reduce_print (yy_state_t *yyssp, Lexptr *yyvsp,
                 int yyrule)
{
  int yylno = yyrline[yyrule];
  int yynrhs = yyr2[yyrule];
  int yyi;
  fprintf (__stderrp, "Reducing stack by rule %d (line %d):\n",
             yyrule - 1, yylno);
  for (yyi = 0; yyi < yynrhs; yyi++)
    {
      fprintf (__stderrp, "   $%d = ", yyi + 1);
      yy_symbol_print (__stderrp,
                       ((yysymbol_kind_t) (yystos[+yyssp[yyi + 1 - yynrhs]])),
                       &yyvsp[(yyi + 1) - (yynrhs)]);
      fprintf (__stderrp, "\n");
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
  do { if (xxdebug) { fprintf (__stderrp, "%s ", yymsg); yy_symbol_print (__stderrp, yykind, yyvaluep); fprintf (__stderrp, "\n"); } } while (0);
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
    long int yystacksize = 200;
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
  do { if (xxdebug) fprintf (__stderrp, "Starting parse\n"); } while (0);
  xxchar = -2;
  __zibra_goto("yysetstate");
__zibra_label("yynewstate");
  yyssp++;
__zibra_label("yysetstate");
  do { if (xxdebug) fprintf (__stderrp, "Entering state %d\n", yystate); } while (0);
  ((void) (0 && (0 <= yystate && yystate < 465)));
  *yyssp = ((yy_state_t) (yystate));
  do { if (xxdebug) yy_stack_print ((yyss), (yyssp)); } while (0);
  if (yyss + yystacksize - 1 <= yyssp)
    {
      long int yysize = yyssp - yyss + 1;
      if (32000 <= yystacksize)
        __zibra_goto("yyexhaustedlab");
      yystacksize *= 2;
      if (32000 < yystacksize)
        yystacksize = 32000;
      {
        yy_state_t *yyss1 = yyss;
        union yyalloc *yyptr =
          ((union yyalloc *) (malloc (((long unsigned int) (((yystacksize) * (((long int) (sizeof (yy_state_t))) + ((long int) (sizeof (Lexptr)))) + (((long int) (sizeof (union yyalloc))) - 1)))))));
        if (! yyptr)
          __zibra_goto("yyexhaustedlab");
        do { long int yynewbytes; __builtin_memcpy (&yyptr->yyss_alloc, yyss, ((long unsigned int) ((yysize))) * sizeof (*(yyss))); yyss = &yyptr->yyss_alloc; yynewbytes = yystacksize * ((long int) (sizeof (*yyss))) + (((long int) (sizeof (union yyalloc))) - 1); yyptr += yynewbytes / ((long int) (sizeof (*yyptr))); } while (0);
        do { long int yynewbytes; __builtin_memcpy (&yyptr->yyvs_alloc, yyvs, ((long unsigned int) ((yysize))) * sizeof (*(yyvs))); yyvs = &yyptr->yyvs_alloc; yynewbytes = yystacksize * ((long int) (sizeof (*yyvs))) + (((long int) (sizeof (union yyalloc))) - 1); yyptr += yynewbytes / ((long int) (sizeof (*yyptr))); } while (0);
        if (yyss1 != yyssa)
          efree (yyss1);
      }
      yyssp = yyss + yysize - 1;
      yyvsp = yyvs + yysize - 1;
      do { if (xxdebug) fprintf (__stderrp, "Stack size increased to %ld\n", ((long) (yystacksize))); } while (0);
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
      do { if (xxdebug) fprintf (__stderrp, "Reading a token\n"); } while (0);
      xxchar = xxlex ();
    }
  if (xxchar <= 0)
    {
      xxchar = 0;
      yytoken = YYSYMBOL_YYEOF;
      do { if (xxdebug) fprintf (__stderrp, "Now at end of input.\n"); } while (0);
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
      do { if (xxdebug) { fprintf (__stderrp, "%s ", "Next token is"); yy_symbol_print (__stderrp, yytoken, &xxlval); fprintf (__stderrp, "\n"); } } while (0);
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
  do { if (xxdebug) { fprintf (__stderrp, "%s ", "Shifting"); yy_symbol_print (__stderrp, yytoken, &xxlval); fprintf (__stderrp, "\n"); } } while (0);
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
  do { if (xxdebug) { fprintf (__stderrp, "%s ", "-> $$ ="); yy_symbol_print (__stderrp, ((yysymbol_kind_t) (yyr1[yyn])), &yyval); fprintf (__stderrp, "\n"); } } while (0);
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
  do { if (xxdebug) { fprintf (__stderrp, "%s ", "Shifting"); yy_symbol_print (__stderrp, ((yysymbol_kind_t) (yystos[yyn])), yyvsp); fprintf (__stderrp, "\n"); } } while (0);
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
 __snprintf_chk (break_nm->s, 8, 0, __zibra_object_size (break_nm->s, 2 > 1 ? 1 : 0), "_L%d_", v_cnt);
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
 __snprintf_chk (loop->s, 8, 0, __zibra_object_size (loop->s, 2 > 1 ? 1 : 0), "_%d@_", ln++);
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
 { (__builtin_expect(!(opt_type->typ == 260), 0) ? __assert_rtn(__func__, "cobra_prog.y", 820, "opt_type->typ == NAME") : (void)0);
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
   { fprintf(__stderrp, "error: foreach %s (...) should be: for (...)\n",
     opt_type->s);
    return new_lex(275, 0, 0);
   }
  } else
  { fprintf(__stderrp, "error: usage: foreach [pattern token index] (...)\n");
   return new_lex(275, 0, 0);
 } }
 if (!p || !p->s)
 { fprintf(__stderrp, "foreach: bad format: missing name\n");
  return new_lex(275, 0, 0);
 }
 replace_break(body, out);
 is_set = is_pset(p->s);
 if (!is_set && !opt_type)
 { if (p->typ == 260)
  { return mk_foreach_token_in_pattern(nm, p, body, out);
  }
  fprintf(__stderrp, "error: unexpected type '%d' of '%s'\n", p->typ, p->s);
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
 __snprintf_chk (loop->s, 8, 0, __zibra_object_size (loop->s, 2 > 1 ? 1 : 0), "_@%d@_", ln++);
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
 __snprintf_chk (loop->s, 8, 0, __zibra_object_size (loop->s, 2 > 1 ? 1 : 0), "_@%d_", ln++);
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
 && in_fct_def != ((void *)0))
 { fprintf(__stderrp, "fct def %s is nested in fct def %s\n",
   nm->s, in_fct_def->s);
  xxerror("nested function definition");
 }
 in_fct_def = nm;
}
static void
mk_lab(Lextok *t, Lextok *p)
{ Var_nm *n;
 (__builtin_expect(!(p), 0) ? __assert_rtn(__func__, "cobra_prog.y", 991, "p") : (void)0);
 for (n = lab_lst; n; n = n->nxt)
 { if (strcmp(n->nm, t->s) == 0)
  { if (!no_match)
   { Lextok *op = (Lextok *) n->pm;
    if (p
    && op
    && op->lnr != p->lnr)
    { fprintf(__stderrp, "line %d: warning: label '%s' redefined\n",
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
   (__builtin_expect(!(n->s != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1025, "n->s != NULL") : (void)0);
   if (strcmp(n->s, scp) == 0)
   { return (Lextok *) n->pm;
   }
 } }
 fprintf(__stderrp, "error: label '%s' undefined in current scope (%s)\n", s, scp);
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
 __memset_chk (yytext, 0, 2048, __zibra_object_size (yytext, 0));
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
 __strcpy_chk (xxlval->s, yytext, __zibra_object_size (xxlval->s, 2 > 1 ? 1 : 0));
}
static void
fixstr(Lextok *t)
{ char *s;
 (__builtin_expect(!(t->typ == 259), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1074, "t->typ == STRING") : (void)0);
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
  __strcpy_chk (xxlval->s, "if", __zibra_object_size (xxlval->s, 2 > 1 ? 1 : 0));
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
   if (strchr(yytext, '.') != ((void *)0))
   { xxlval->s = emalloc(strlen(yytext)+1, 78);
    __strcpy_chk (xxlval->s, yytext, __zibra_object_size (xxlval->s, 2 > 1 ? 1 : 0));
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
   { __strcpy_chk (yytext, "else", __zibra_object_size (yytext, 2 > 1 ? 1 : 0));
    deferred_if++;
   }
   xxlval->s = emalloc(strlen(yytext)+1, 78);
   __strcpy_chk (xxlval->s, yytext, __zibra_object_size (xxlval->s, 2 > 1 ? 1 : 0));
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
 if (x != __stdoutp && x != __stderrp)
 { fprintf(x, "N%d:%d: ", t->tag, t->lnr);
 }
 for (i = 0; key[i].s; i++)
 { if (t->typ == key[i].t)
  { fprintf(x, "%s", key[i].s);
   break;
 } }
 if (!t->s) { t->s = "?"; }
 if (t->typ == 260 || t->typ == 259)
 { __strncpy_chk (buf, t->s, sizeof(buf)-1, __zibra_object_size (buf, 2 > 1 ? 1 : 0));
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
 if (x == __stdoutp || x == __stderrp)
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
 (__builtin_expect(!(t->lft && t->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1567, "t->lft && t->rgt") : (void)0);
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
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(name->typ == 260), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1584, "name->typ == NAME") : (void)0);
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1585, "ix >= 0 && ix < Ncore") : (void)0);
 Cdepth[ix]--;
 eval_prog(ref_p, expr, &tmp, ix);
 Cdepth[ix]++;
 if (expr->typ == 260 && is_aname(expr->s, ix))
 { fprintf(__stderrp, "error: the basename of an associative array (%s) cannot be passed as a parameter\n",
   expr->s);
  show_error(__stderrp, expr->lnr);
 }
 n = mk_var(name->s, tmp.rtyp, ix);
 if (n->cdepth == 0)
 { fprintf(__stderrp, "error: parameter name '%s' clashes with a global variable named '%s'\n",
   n->nm, n->nm);
 }
 if (sep[ix].Verbose>1)
 { (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1605, "ix >= 0 && ix < Ncore") : (void)0);
  printf("level %d, created parameter %s of type: ",
   Cdepth[ix], name->s);
  what_type(__stdoutp, tmp.rtyp);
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
  fprintf(__stderrp, "line %d: error: unknown type for %s\n",
   name->lnr, name->s);
  break;
 }
}
static void
set_actuals(Prim **ref_p, const char *fnm, Lextok *formal, Lextok *actual, const int ix)
{
 if (!formal || !actual)
 { if (formal)
  { fprintf(__stderrp, "error: %s(): missing parameter(s)\n", fnm);
  } else if (actual)
  { fprintf(__stderrp, "error: %s(): too many parameters\n", fnm);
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
  { fprintf(__stderrp, "error: actual parameter for %s() missing\n", fnm);
   show_error(__stderrp, formal->rgt->lnr);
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
 (__builtin_expect(!(t && t->lft && t->lft->s), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1701, "t && t->lft && t->lft->s") : (void)0);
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
 { fprintf(__stderrp, "line %d: error: no such function '%s'\n",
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1740, "ix >= 0 && ix < Ncore") : (void)0);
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
  { fprintf(__stderrp, "error:%d: continue outside while-loop\n", t->lnr);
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
  { fprintf(__stderrp, "error:%d: break outside while-loop\n", t->lnr);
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
   show_error(__stderrp, t->lnr);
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
  { tok2txt(xxlval, __stdoutp);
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
 { tok2txt(xxlval, __stdoutp);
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 1984, "ix >= 0 && ix < Ncore") : (void)0);
 if (!(q->typ == 260)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lnr, "set_var", "q->typ == NAME"); tok2txt(q, __stderrp); show_error(__stderrp, q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 n = mk_var(q->s, rv->rtyp, ix);
 if (!rv->rtyp)
 { rv->rtyp = n->rtyp;
 }
 if (n->rtyp != rv->rtyp)
 { if (sep[ix].Verbose>1)
  { fprintf(__stderrp, "\nline %d: warning: type coercion '%s'",
    q->lnr, q->s);
   fprintf(__stderrp, " from "); what_type(__stderrp, n->rtyp);
   fprintf(__stderrp, " to "); what_type(__stderrp, rv->rtyp);
   fprintf(__stderrp, "\n");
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
 fprintf(__stderrp, "line %d: error: variable '%s' has type '",
  q->lnr, q->s);
 what_type(__stderrp, n->rtyp);
 fprintf(__stderrp, "' not '");
 what_type(__stderrp, rv->rtyp);
 fprintf(__stderrp, "'\n");
 sep[ix].T_stop++;
 rv->rtyp = STP;
}
static Var_nm *
get_var(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Var_nm *n = 0;
 Rtype tmp;
 if (q)
 { (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2041, "ix >= 0 && ix < Ncore") : (void)0);
  if (q->typ == 260)
  { if (q->core)
   { eval_prog(ref_p, q->core, &tmp, ix);
    (__builtin_expect(!(tmp.rtyp == VAL), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2046, "tmp.rtyp == VAL") : (void)0);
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
     __memset_chk (&vtmp, 0, sizeof(Var_nm), __zibra_object_size (&vtmp, 0));
     vtmp.rtyp = PTR;
     vtmp.pm = rv->ptr;
     vtmp.nm = "noname";
     return &vtmp;
    } else
    { static Prim notoken;
     __memset_chk (&notoken, 0, sizeof(Prim), __zibra_object_size (&notoken, 0));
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
   if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix);
   fprintf(__stderrp, "line %d: unexpected variable type %d, in ", q->lnr, q->typ);
   tok2txt(q, __stderrp);
   show_error(__stderrp, q->lnr);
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
 { fprintf(__stderrp, "error: split argument '%s' is not a single character\n", q->s);
  rv->rtyp = STP;
  return;
 }
 (__builtin_expect(!(q->lft && q->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2124, "q->lft && q->rgt") : (void)0);
 eval_prog(ref_p, q->lft, &a, ix);
 eval_prog(ref_p, q->rgt, &b, ix);
 if (a.rtyp != STR)
 { fprintf(__stderrp, "error: 1st arg of split is not a string\n");
  rv->rtyp = STP;
  return;
 }
 if (q->rgt->typ != 260)
 { fprintf(__stderrp, "error: 2nd arg of split is not a name %d, but %d\n", 260, q->rgt->typ);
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
 (__builtin_expect(!(q->lft && q->lft->lft && q->lft->rgt && q->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2152, "q->lft && q->lft->lft && q->lft->rgt && q->rgt") : (void)0);
 eval_prog(ref_p, q->lft->lft, &a, ix);
 if (a.rtyp != STR || strlen(a.s) == 0)
 { fprintf(__stderrp, "error: 1st arg of gsub is not a string, or empty\n");
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->lft->rgt, &b, ix);
 if (b.rtyp != STR)
 { fprintf(__stderrp, "error: 2nd arg of gsub is not a string\n");
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->rgt, &c, ix);
 if (b.rtyp != STR || strlen(c.s) == 0)
 { fprintf(__stderrp, "error: 3rd arg of gsub is not a string\n");
  rv->rtyp = STP;
  return;
 }
 rv->rtyp = STR;
 p = c.s;
 while ((r = strstr(p, a.s)) != ((void *)0))
 { cnt++;
  p = r + strlen(a.s);
 }
 if (cnt == 0)
 { rv->s = c.s;
  return;
 }
 rv->s = (char *) hmalloc(strlen(c.s) + cnt * (strlen(b.s) - strlen(a.s)) + 1, ix, 140);
 p = c.s;
 while (strlen(p) > 0 && (r = strstr(p, a.s)) != ((void *)0))
 { int d = *r;
  *r = '\0';
  __strcat_chk (rv->s, p, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0));
  __strcat_chk (rv->s, b.s, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0));
  *r = d;
  p = r + strlen(a.s);
 }
 if (strlen(p) > 0)
 { __strcat_chk (rv->s, p, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0));
 }
}
static char *
strrstr(const char *haystack, const char *needle)
{ char *p = ((void *)0), *q;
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
 { fprintf(__stderrp, "error: %s bad argument '%s'\n",
   (which == 320)?"strstr":"strrstr", q->s);
  rv->rtyp = STP;
  return;
 }
 (__builtin_expect(!(q->lft && !q->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2222, "q->lft && !q->rgt") : (void)0);
 eval_prog(ref_p, q->lft, &a, ix);
 if (a.rtyp != STR)
 { fprintf(__stderrp, "error: 1st arg of str[r]chr is not a string\n");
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
 (__builtin_expect(!(q->lft && q->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2260, "q->lft && q->rgt") : (void)0);
 eval_prog(ref_p, q->lft, &a, ix);
 if (a.rtyp != STR)
 { fprintf(__stderrp, "error: 1st arg of strcmp is not a string\n");
  show_error(__stderrp, q->lnr);
  sep[ix].T_stop++;
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->rgt, &b, ix);
 if (b.rtyp != STR)
 { fprintf(__stderrp, "error: 2nd arg of strcmp is not a string\n");
  show_error(__stderrp, q->lnr);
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
 (__builtin_expect(!(q->lft && q->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2288, "q->lft && q->rgt") : (void)0);
 (__builtin_expect(!(q->rgt->lft && q->rgt->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2289, "q->rgt->lft && q->rgt->rgt") : (void)0);
 eval_prog(ref_p, q->lft, &a, ix);
 eval_prog(ref_p, q->rgt->lft, &b, ix);
 eval_prog(ref_p, q->rgt->rgt, &c, ix);
 rv->rtyp = STR;
 rv->s = "?";
 if (a.rtyp != STR)
 { fprintf(__stderrp, "error: 1st arg of substr is not a string\n");
  rv->rtyp = STP;
  return;
 }
 if (b.rtyp != VAL
 || c.rtyp != VAL)
 { fprintf(__stderrp, "error: 2nd or 3rd arg of substr is not a value\n");
  rv->rtyp = STP;
  return;
 }
 if (strlen(a.s) <= b.val)
 { rv->s = "";
  return;
 }
 rv->s = (char *) hmalloc((c.val+1) * sizeof(char), ix, 132);
 __strncpy_chk (rv->s, &a.s[(int) b.val], c.val, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0));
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
{ FILE *tfd = (track_fd) ? track_fd : __stdoutp;
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2384, "ix >= 0 && ix < Ncore") : (void)0);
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
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "marks", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = nr_marks_int((int) rv->val, ix);
  fprintf(tfd, "%d", (int) rv->val);
  return;
 case 311:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "toint", "rv->rtyp == STR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = (float) round(atof(rv->s));
  fprintf(tfd, "%d", (int) rv->val);
  return;
 case 312:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "tofloat", "rv->rtyp == STR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = (float) atof(rv->s);
  fprintf(tfd, "%f", rv->val);
  return;
 case 279:
  fprintf(tfd, "%d", q->rgt?array_sz(q->rgt->s, ix):0);
  return;
 case 355:
  { Var_nm *n = get_var(ref_p, q->rgt, rv, ix);
    if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "disambiguate", "rv->rtyp == STR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    fprintf(tfd, "%s", disambiguate((char *) n->s, ix));
  }
  return;
 case 280:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "retrieve", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "strlen", "rv->rtyp == STR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
{ FILE *tfd = (track_fd) ? track_fd : __stdoutp;
 ArgLst *w;
 char *s;
 int minwidth = 0;
 int precision = 0;
 char fms[64];
 arglast = argfrst = (ArgLst *) 0;
 argcnt = 0;
 addargs(q);
 (__builtin_expect(!(argcnt > 1 && argfrst->e && argfrst->e->typ == 259), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2596, "argcnt > 1 && argfrst->e && argfrst->e->typ == STRING") : (void)0);
 s = argfrst->e->s;
 w = argfrst->nxt;
 for ( ; *s != '\0'; s++)
 { if (*s == '%' && w != ((void *)0))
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
    { fprintf(__stderrp, "error: format, unexpected '.'\n");
     show_error(__stderrp, q->lnr);
     return;
    }
    precision = atoi(s+1);
    while (isdigit((int) *(s+1)))
    { s++;
   } }
   if (minwidth)
   { if (precision)
    { __sprintf_chk (fms, 0, __zibra_object_size (fms, 2 > 1 ? 1 : 0), "%%%d.%d", minwidth, precision);
    } else
    { __sprintf_chk (fms, 0, __zibra_object_size (fms, 2 > 1 ? 1 : 0), "%%%d", minwidth);
    }
   } else if (precision)
   { __sprintf_chk (fms, 0, __zibra_object_size (fms, 2 > 1 ? 1 : 0), "%%.%d", precision);
   } else
   { __strcpy_chk (fms, "%", __zibra_object_size (fms, 2 > 1 ? 1 : 0));
   }
   switch (*(s+1)) {
   case 'd':
    __strcat_chk (fms, "d", __zibra_object_size (fms, 2 > 1 ? 1 : 0));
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
    __strcat_chk (fms, "s", __zibra_object_size (fms, 2 > 1 ? 1 : 0));
    convert2string(ref_p, w->e, rv, ix);
    fprintf(tfd, fms, rv->s);
    s++;
    w = w->nxt;
    argcnt--;
    continue;
   case 'f':
    __strcat_chk (fms, "f", __zibra_object_size (fms, 2 > 1 ? 1 : 0));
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
 { fprintf(__stderrp, "error: %d too many arguments for format\n", argcnt-1);
  show_error(__stderrp, q->lnr);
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2697, "ix >= 0 && ix < Ncore") : (void)0);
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
 (__builtin_expect(!(b), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2723, "b") : (void)0);
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2724, "ix >= 0 && ix < Ncore") : (void)0);
 b->nxt = b_free[ix];
 b_free[ix] = b;
}
static Block *
pop_context(int ix, int n)
{ Block *b;
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2734, "ix >= 0 && ix < Ncore") : (void)0);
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
   __snprintf_chk (rv->s, aw, 0, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0), "%d", (int) rv->val);
  } else
  { aw += 8;
   rv->s = (char *) hmalloc(aw, ix, 135);
   __snprintf_chk (rv->s, aw, 0, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0), "%f", rv->val);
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
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2846, "ix >= 0 && ix < Ncore") : (void)0);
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
 if (!(tmp.rtyp == rv->rtyp)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "plus1", "tmp.rtyp == rv->rtyp"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (!(tmp.rtyp == VAL || tmp.rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "plus2", "tmp.rtyp == VAL || tmp.rtyp == STR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (tmp.rtyp == VAL)
 { rv->val = tmp.val + rv->val;
 } else if (tmp.rtyp == STR)
 { int n = strlen(tmp.s) + strlen(rv->s) + 1;
  char *s;
  if (n < 4096 && r_str[n] != ((void *)0))
  { R_S *r_p = r_str[n];
   s = r_str[n]->s;
   (__builtin_expect(!(strlen(s) == n-1), 0) ? __assert_rtn(__func__, "cobra_prog.y", 2884, "strlen(s) == n-1") : (void)0);
   r_str[n] = r_str[n]->nxt;
   r_p->nxt = r_free;
   r_free = r_p;
  } else
  { s = (char *) hmalloc(n, ix, 134);
  }
  __snprintf_chk (s, n, 0, __zibra_object_size (s, 2 > 1 ? 1 : 0), "%s%s", tmp.s, rv->s);
  rv->s = s;
 } else
 { fprintf(__stderrp, "line %d: error: invalid addition attempt\n", q->lnr);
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
  tok2txt(q->lft, __stdoutp);
  printf(" 	'**'	rgt: ");
  tok2txt(q->rgt, __stdoutp);
 }
 if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "Binexp", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 eval_prog(ref_p, q->rgt, rv, ix);
 if (rv->rtyp == STP) { return; }
 str2val(rv);
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "Binexp", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 rv->val = (float) pow( (double) tmp.val, (double) rv->val);
}
static void
match_anywhere(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{ char *y;
 if (q->rgt->typ == 260)
 { rv->val = 0;
  y = p?p->txt:"";
  while ((y = strstr(y, q->rgt->s)) != ((void *)0))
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
  while ((y = strstr(y, rv->s)) != ((void *)0))
  { rv->val++;
   y++;
  }
  break;
 case VAL:
  rv->val = ~((int)(rv->val));
  break;
 default:
  (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3022, "ix >= 0 && ix < Ncore") : (void)0);
    printf("bad arg to ~, saw: ");
  tok2txt(q->rgt, __stdoutp);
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
  tok2txt(q->rgt, __stdoutp);
  printf("\n");
  (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3054, "ix >= 0 && ix < Ncore") : (void)0);
  sep[ix].T_stop++;
 }
}
static void
do_and(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Rtype tmp;
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3064, "ix >= 0 && ix < Ncore") : (void)0);
 eval_prog(ref_p, q->lft, &tmp, ix);
 if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "lhs &&", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (!tmp.val)
 { rv->val = 0;
  return;
 }
 eval_prog(ref_p, q->rgt, rv, ix);
 if (rv->rtyp == PTR
 && rv->ptr != ((void *)0)
 && q->rgt->typ == '[')
 { rv->val = rv->ptr->mark;
  rv->rtyp = VAL;
 }
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs &&", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
}
static void
do_or(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{ Rtype tmp;
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3086, "ix >= 0 && ix < Ncore") : (void)0);
 eval_prog(ref_p, q->lft, &tmp, ix);
 if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "OR1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
 if (tmp.val)
 { rv->val = 1;
  return;
 }
 eval_prog(ref_p, q->rgt, rv, ix);
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "OR2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
}
static void
do_incr_decr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{ Rtype tmp;
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3104, "ix >= 0 && ix < Ncore") : (void)0);
 if (q->lft->typ == '[')
 { if (!(q->lft->lft && (q->lft->lft->typ == 260))) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lft->lnr, "++/--", "LHS->lft && (LHS->lft->typ == NAME)"); tok2txt(q->lft->lft, __stderrp); show_error(__stderrp, q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  tmp.s = derive_string(ref_p, q->lft->rgt, ix, 0);
  tmp.rtyp = STR;
  if (q->lft->core)
  { fprintf(__stderrp, "error: invalid incr/decr of %s[%s] ^ expr\n",
    q->lft->lft->s, tmp.s);
   rv->rtyp = STP;
   show_error(__stderrp, q->lnr);
   return;
  }
  if (!incr_aname_el(q->lft->lft, &tmp, q->typ, rv, ix))
  { fprintf(__stderrp, "error: unexpected array type: expected value\n");
   show_error(__stderrp, q->lnr);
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
   fprintf(__stderrp, "line %d: error: invalid use of ++ or --, with lhs: ",
    q->lft->lnr);
   tok2txt(q->lft, __stdoutp);
   fprintf(__stderrp, "	unexpected type: ");
   what_type(__stderrp, n->rtyp);
   fprintf(__stderrp, "\n");
  } else
  { fprintf(__stderrp, "line %d: error: invalid use of ++ or -- with lhs: ",
    q->lft->lnr);
   tok2txt(q->lft, __stderrp);
  }
  rv->rtyp = STP;
  return;
 }
 eval_prog(ref_p, q->lft, rv, ix);
 if (!rv->rtyp)
 { rv->rtyp = VAL;
  rv->val = 0;
 }
 if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "INCR/DECR", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
   fprintf(__stderrp, "line %d: error: incr/decr of invalid ref '%s.%s'\n",
    q->lft->lnr, q->lft->lft->s, q->lft->rgt->s);
  } else
  { fprintf(__stderrp, "line %d: error: unexpected type '", q->lft->lnr);
   what_type(__stderrp, rv->rtyp);
   fprintf(__stderrp, "' in incr/decr '%s.%s'\n",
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
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3237, "ix >= 0 && ix < Ncore") : (void)0);
 if (!q->rgt)
 { fprintf(__stderrp, "line %d: error: missing rhs in assignment\n", q->lnr);
  rv->rtyp = STP;
  return;
 }
 if (!q->lft)
 { fprintf(__stderrp, "line %d: error: missing lhs in assignment", q->lnr);
  rv->rtyp = STP;
  return;
 }
 if (q->lft->typ == '[')
 { if (!(q->lft->lft && (q->lft->lft->typ == 260))) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lft->lnr, "set", "LHS->lft && (LHS->lft->typ == NAME)"); tok2txt(q->lft->lft, __stderrp); show_error(__stderrp, q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  (__builtin_expect(!(q->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3252, "RHS") : (void)0);
  eval_prog(ref_p, q->rgt, rv, ix);
  tmp.s = derive_string(ref_p, q->lft->rgt, ix, 0);
  tmp.rtyp = STR;
  if (q->lft->core)
  { fprintf(__stderrp, "error: invalid assignment to %s[%s] ^ expr\n",
    q->lft->lft->s, tmp.s);
   rv->rtyp = STP;
   show_error(__stderrp, q->lnr);
   return;
  }
  if (sep[ix].Verbose>2)
  {
   fprintf(__stderrp, "type %d val %f %s[%s]\n",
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
  tok2txt(q->lft, __stdoutp);
  rv->rtyp = STP;
  return;
 }
 if (q->lft->rgt)
 { if (q->lft->rgt->typ == 306
  || q->lft->rgt->typ == 307
  || q->lft->rgt->typ == 291)
  { eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs = (a)", "rv->rtyp == STR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   if (q->lft->lft)
   { Var_nm *n;
    switch (q->lft->lft->typ) {
    case 278:
    case 277:
    case 304:
    case 305:
     eval_prog(ref_p, q->lft->lft, rv, ix);
     if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lft->lnr, "special", "rv->rtyp == PTR"); tok2txt(q->lft->lft, __stderrp); show_error(__stderrp, q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
    fprintf(__stderrp, "line %d: error: unexpected type '", q->lft->lnr);
    what_type(__stderrp, rv->rtyp);
    fprintf(__stderrp, "' (%d) in assignment to '%s.%s'\n",
     rv->rtyp, q->lft->lft->s, q->lft->rgt->s);
    show_error(__stderrp, q->lft->lnr);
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
   { fprintf(__stderrp, "line %d: bad rhs in asgn (type %d), saw ", q->rgt->lnr, rv->rtyp);
    tok2txt(q->rgt, __stderrp);
    rv->rtyp = STP;
    show_error(__stderrp, q->rgt->lnr);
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
    { fprintf(__stderrp, "line %d: error: type error in assignment to %s '",
      q->lft->lnr, n->nm);
     what_type(__stderrp, n->rtyp);
     fprintf(__stderrp, "' in '%s.%s'\n", q->lft->lft->s, q->lft->rgt->s);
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
   { fprintf(__stderrp, "error: no such variable\n");
    __zibra_goto("bad");
   }
   if (vn->rtyp != PTR)
   { fprintf(__stderrp, "error: wrong variable type of %s (saw %d, expecting token ref %d)\n",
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
__zibra_label("bad"); fprintf(__stderrp, "error: bad dot chain on lhs of asgn\n");
     show_error(__stderrp, qq->lnr);
     rv->rtyp = STP;
     return;
   } }
   if (!pp)
   { fprintf(__stderrp, "error: pp\n");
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
    { fprintf(__stderrp, "error: type of rhs should be string\n");
     __zibra_goto("bad");
    }
    break;
   case 289: case 288: case 287: case 286:
   case 285: case 283: case 284:
    if (rv->rtyp != VAL)
    { fprintf(__stderrp, "error: type of rhs should be integer\n");
     __zibra_goto("bad");
    }
    break;
   case 300: case 295: case 298: case 299:
    if (rv->rtyp != PTR)
    { fprintf(__stderrp, "error: type of rhs should be token ref\n");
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
   default: fprintf(__stderrp, "error: unexpected type %d\n", qq->rgt->typ);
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
  { fprintf(__stderrp, "line %d: error: bad lhs in asgn, saw: .",q->lft->lnr);
   tok2txt(q->lft->rgt, __stderrp);
   show_error(__stderrp, q->lft->lnr);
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
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs = (2)", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
   { fprintf(__stderrp, "line %d: error: type error in assignment to %s '",
     q->lft->lnr, n->nm);
    what_type(__stderrp, tmp.rtyp);
    fprintf(__stderrp, "' in '%s.%s'\n", q->lft->lft->s, q->lft->rgt->s);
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
    fprintf(__stderrp, "cannot happen, unknown type in assignment\n");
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
 if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "rhs = (3)", "rv->rtyp == PTR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
 (__builtin_expect(!(q != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3658, "q != NULL") : (void)0);
 if (q->typ == '.'
 && q->lft == ((void *)0)
 && q->rgt != ((void *)0))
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
       fprintf(__stderrp, "error: bad dot chain, saw type %d (%p)\n", q->typ, (void *) q->lft);
       show_error(__stderrp, q->lnr);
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
  (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3707, "ix >= 0 && ix < Ncore") : (void)0);
  if (q->rgt->typ == '.')
  { if (q->lft->typ != 260)
   { fprintf(__stderrp, "error: bad dot-chain, saw type %d\n", q->lft->typ);
    rv->rtyp = STP;
    return;
   }
   n = get_var(ref_p, q->lft, rv, ix);
   if (n->rtyp != PTR)
   { if (0)
    { fprintf(__stderrp, "%s returns non-ptr, type %d\n",
      q->lft->s, n->rtyp);
    }
__zibra_label("fallback"); rv->rtyp = VAL;
    rv->val = 0;
    return;
   }
   p = (Prim *) n->pm;
   q = q->rgt;
   if (!q->rgt)
   { fprintf(__stderrp, "error: cannot happen: no field spec\n");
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
     { fprintf(__stderrp, "%s returns non-ptr (typ %d)\n",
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
    if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "dodot", "rv->rtyp == PTR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
   (__builtin_expect(!(n != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3788, "n != NULL") : (void)0);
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
 (__builtin_expect(!(q->typ != ','), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3820, "q->typ != ','") : (void)0);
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
  fprintf(__stderrp, "line %d: error: unexpected type of index (%d)\n",
   q->lnr, rv->rtyp);
  (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3839, "ix >= 0 && ix < Ncore") : (void)0);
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
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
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
  __strcpy_chk (r, tmp.s, __zibra_object_size (r, 2 > 1 ? 1 : 0));
 } else
 { s = derive_string(ref_p, q->rgt, ix, 0);
  t = derive_string(ref_p, q->lft, ix, 0);
  if (strlen(t) == 0) { printf("%s:%d: OH NO!!, unexpected error\n", (*ref_p)->fnm, (*ref_p)->lnr); }
  n = strlen(t)+strlen(s)+2;
  r = (char *) hmalloc(n, ix, 138);
  __snprintf_chk (r, n, 0, __zibra_object_size (r, 2 > 1 ? 1 : 0), "%s,%s", t, s);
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
 { fprintf(__stderrp, "error: too %s parameters in fct call of %s()\n",
   (na>nf)?"many":"few", s);
  show_error(__stderrp, a->lnr);
 }
 return (na != nf);
}
static void
cpush(Prim **ref_p, const char *s, Lextok *formals, Lextok *actuals, Lextok *ra, const int ix)
{ Cstack *cframe;
 static int warned = 0;
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3925, "ix >= 0 && ix < Ncore") : (void)0);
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
 { fprintf(__stderrp, "error: max stackdepth of %d exceeded\n", 512);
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3967, "ix >= 0 && ix < Ncore") : (void)0);
 if (cstack[ix] && (!s || strcmp(cstack[ix]->nm, s) == 0))
 { c = cstack[ix];
  cstack[ix] = cstack[ix]->nxt;
  c->nxt = c_free[ix];
  c_free[ix] = c;
  Cdepth[ix]--;
  rm_aname("", 0, ix);
  return c->ra;
 }
 fprintf(__stderrp, "error(%d): cannot happen: POP %s fails\n", ix, s?s:"");
 return 0;
}
static void
unwind_stack(const int ix)
{
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 3984, "ix >= 0 && ix < Ncore") : (void)0);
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
 n = regcomp(r->rexpr, s, 0004|0001);
 if (n != 0)
 { char ebuf[64];
  regerror(n, r->rexpr, ebuf, sizeof(ebuf));
  printf("%s\n", ebuf);
  return 0;
 }
 r->s = (char *) emalloc(strlen(s)+1, 82);
 __strcpy_chk (r->s, s, __zibra_object_size (r->s, 2 > 1 ? 1 : 0));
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
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(t->rgt && t->rgt->typ == 259), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4083, "t->rgt && t->rgt->typ == STRING") : (void)0);
 if (!t->lft)
 { if (!w)
  { return "";
  }
  return txt?w->txt:w->typ;
 }
 eval_prog(ref_p, t->lft, &tmp, ix);
 (__builtin_expect(!(tmp.rtyp == STR), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4091, "tmp.rtyp == STR") : (void)0);
 s = (char *) hmalloc(strlen(tmp.s)+1, ix, 140);
 __strcpy_chk (s, tmp.s, __zibra_object_size (s, 2 > 1 ? 1 : 0));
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
  { fprintf(__stderrp, "match: 2nd arg must be a string\n");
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
 fprintf(__stderrp, "%d: bad arg for sum, saw: ", q->lnr);
 tok2txt(q, __stderrp);
 show_error(__stderrp, q->lnr);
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
 __sprintf_chk (as, 0, __zibra_object_size (as, 2 > 1 ? 1 : 0), "%d", a);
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
 { fprintf(__stderrp, "error: global decl of %s failed, cpu %d\n", s, ix);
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
 { fprintf(__stderrp, "error: '%s' not found\n", from->s);
 } else if (rv->rtyp != PTR)
 { fprintf(__stderrp, "error: '%s' bad token ref, type %d\n",
   from->s, rv->rtyp);
 }
}
static Prim *
handle_arg(Prim **ref_p, Lextok *from, Rtype *rv, const int ix)
{ Var_nm *n;
 if (!from)
 { fprintf(__stderrp, "error: add/del_pattern (internal error)\n");
  return ((void *)0);
 }
 if (from->typ != 260)
 { eval_prog(ref_p, from, rv, ix);
  if (rv->rtyp == PTR)
  { return rv->ptr;
  }
  fprintf(__stderrp, "error: bad add/del_pattern call\n");
  return ((void *)0);
 }
 if (from->typ != 260)
 { fprintf(__stderrp, "error: bad add/del_pattern command\n");
  return ((void *)0);
 }
 n = get_var(ref_p, from, rv, ix);
 if (!n || rv->rtyp != PTR || !n->pm)
 { bad_ref(n, rv, from);
  return ((void *)0);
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
  (__builtin_expect(!(nb >= 0 && nb < na), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4414, "nb >= 0 && nb < na") : (void)0);
 }
 eval_aname(ref_p, q, rv, ix);
 (__builtin_expect(!(rv->rtyp == STR), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4423, "rv->rtyp == STR") : (void)0);
 cumulative = hash2_cum(rv->s, 0);
 for (cntr = 1; cntr < na; cntr++)
 { nb = (nb == 0)? na-1 : nb-1;
  rv->s = array_ix(q->lft->s, nb, ix);
  rv->rtyp = STR;
  eval_aname(ref_p, q, rv, ix);
  (__builtin_expect(!(rv->rtyp == STR), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4431, "rv->rtyp == STR") : (void)0);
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
  if (rv->ptr == ((void *)0))
  { v = get_var(ref_p, n, rv, ix);
   if (rv->rtyp == STR)
   { rv->ptr = cp_pset(v->s, q->rgt, ix);
   }
   if (verbose && !rv->ptr)
   { fprintf(__stderrp, "warning: no such set '%s'\n", (v && v->s)?v->s:n->s);
  } }
  rv->rtyp = PTR;
  break;
 default:
  fprintf(__stderrp, "error: pset arg is not a name, variable, or string'\n");
  rv->ptr = ((void *)0);
  rv->rtyp = STP;
  show_error(__stderrp, q->lnr);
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
  { fprintf(__stderrp, "pset %s: bad constraint\n", x->nm);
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
 { fprintf(__stderrp, "error: usage list2set listname \"setname\"\n");
  __zibra_goto("out");
 }
 lst = get_var(ref_p, q->lft, rv, ix);
 if (!lst
 || !lst->pm
 || lst->rtyp != PTR)
 { fprintf(__stderrp, "error: no list '%s'\n", q->lft->s);
__zibra_label("out"); if (q)
  { show_error(__stderrp, q->lnr);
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
 (__builtin_expect(!(q->typ == '.' && q->rgt), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4633, "q->typ == '.' && q->rgt") : (void)0);
 if (q->lft)
 { switch (q->lft->typ) {
  case 300: pp = p?p->jmp:p; break;
  case 295: pp = p?p->bound:p; break;
  case 298: pp = p?p->nxt:p; break;
  case 299: pp = p?p->prv:p; break;
  default:
   fprintf(__stderrp, "error: bad dot chain\n");
   show_error(__stderrp, q->lnr);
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
 __memset_chk (&tmp, 0, sizeof(Rtype), __zibra_object_size (&tmp, 0));
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4665, "ix >= 0 && ix < Ncore") : (void)0);
 (__builtin_expect(!(sep != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_prog.y", 4666, "sep != NULL") : (void)0);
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
  fprintf(__stderrp, "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
   ix, p->seq, p->lnr, q->typ);
  tok2txt(q, __stdoutp);
  fflush(__stdoutp);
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
  tok2txt(q, __stdoutp);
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
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "marks", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = nr_marks_int((int) rv->val, ix);
  break;
 case 311:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "int", "rv->rtyp == STR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  __sprintf_chk (rv->s, 0, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0), "%d", (int) round(atof(rv->s)));
  break;
 case 312:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "tofloat", "rv->rtyp == STR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  __sprintf_chk (rv->s, 0, __zibra_object_size (rv->s, 2 > 1 ? 1 : 0), "%f", atof(rv->s));
  break;
 case 279:
  if (!(q->rgt && q->rgt->typ == 260)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "size", "q->rgt && q->rgt->typ == NAME"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->val = array_sz(q->rgt->s, ix);
  break;
 case 317:
  rv->val = do_sum(ref_p, q->rgt, rv, ix);
  break;
 case 280:
  if (!(q->rgt && q->rgt->typ == 260)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "retrieve", "q->rgt && q->rgt->typ == NAME"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "index2", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->rtyp = STR;
  rv->s = array_ix(q->rgt->s, (int) rv->val, ix);
  break;
 case 314:
  { Prim *a, *b;
   eval_prog(ref_p, q->lft, rv, ix);
   if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "set_range1", "rv->rtyp == PTR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   a = rv->ptr;
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == PTR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "set_range2", "rv->rtyp == PTR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
  if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "strlen", "rv->rtyp == STR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  rv->rtyp = VAL;
  rv->val = strlen(rv->s);
  break;
 case 357:
  { char *str;
    if (!q->lft || !q->rgt)
    { fprintf(__stderrp, "error: missing arg to open\n");
   __zibra_goto("error_case");
    }
    if (q->rgt->typ != 259)
    { eval_prog(ref_p, q->rgt, rv, ix);
   if (rv->rtyp != STR)
   { fprintf(__stderrp, "error: args to 'open' should be strings\n");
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
    { fprintf(__stderrp, "error: the second arg to 'open' should be r, w, or a\n");
   __zibra_goto("error_case");
    }
    rv->rtyp = PTR;
    rv->ptr = (Prim *) fopen((const char *) str, (const char *) q->lft->s);
    if (rv->ptr == ((void *)0))
    { fprintf(__stderrp, "error: 'open %s %s' failed\n", str, q->lft->s);
   __zibra_goto("error_case");
    }
  }
  break;
 case 358:
  if (!q->rgt
  || q->rgt->typ != 260)
  { fprintf(__stderrp, "error: arg to 'close' must be a varname\n");
   __zibra_goto("error_case");
  }
  { Var_nm *vn = get_var(ref_p, q->rgt, rv, ix);
    if (!(vn != ((void *)0))) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "close", "vn != NULL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    rv->rtyp = VAL;
    rv->val = fclose((FILE *) vn->pm);
    if (rv->val != 0)
    { fprintf(__stderrp, "error: close %s failed\n", q->rgt->s);
   __zibra_goto("error_case");
  }
  }
  break;
 case 361:
  if (!q->lft)
  { fprintf(__stderrp, "error: arg to 'unlink' missing\n");
   __zibra_goto("error_case");
  }
  eval_prog(ref_p, q->lft, rv, ix);
  if (rv->rtyp != STR)
  { fprintf(__stderrp, "error: arg to 'unlink' must be a string\n");
   __zibra_goto("error_case");
  }
  rv->rtyp = VAL;
  rv->val = unlink((const char *) rv->s);
  break;
 case 362:
  if (!q->lft)
  { fprintf(__stderrp, "error: arg to 'exec' missing\n");
   __zibra_goto("error_case");
  }
  eval_prog(ref_p, q->lft, rv, ix);
  if (rv->rtyp != STR)
  { fprintf(__stderrp, "error: arg to 'exec' must be a string\n");
   __zibra_goto("error_case");
  }
  rv->rtyp = VAL;
  rv->val = system((const char *) rv->s);
  if (rv->val < 0)
  { fprintf(__stderrp, "error: exec '%s' failed\n", rv->s);
   __zibra_goto("error_case");
  }
  break;
 case 360:
  if (!q->rgt
  || !q->lft
  || q->rgt->typ != 260)
  { fprintf(__stderrp, "error: bad syntax 'puts' command\n");
   __zibra_goto("error_case");
  }
  { Var_nm *vn = get_var(ref_p, q->rgt, rv, ix);
    if (vn == ((void *)0) || vn->rtyp != PTR)
    { fprintf(__stderrp, "error: puts bad file descriptor\n");
   __zibra_goto("error_case");
    }
    if (!(has_lock[ix] == 0)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lnr, "puts", "has_lock[ix] == 0"); tok2txt(q, __stderrp); show_error(__stderrp, q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
  { fprintf(__stderrp, "error: bad syntax 'gets' command\n");
   __zibra_goto("error_case");
  }
  { Var_nm *vn1 = get_var(ref_p, q->rgt, rv, ix);
    if (!(vn1 != ((void *)0))) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "gets", "vn1 != NULL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    Var_nm *vn2 = get_var(ref_p, q->lft, rv, ix);
    if (!(vn2 != ((void *)0))) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "gets", "vn2 != NULL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
    if (strlen(vn2->s) < 512)
    { vn2->s = (char *) hmalloc(512, ix, 144);
    }
    vn2->rtyp = STR;
    char *tptr = fgets(vn2->s, 512, (FILE *) vn1->pm);
    if (tptr == ((void *)0))
    { __strcpy_chk (vn2->s, "EOF", __zibra_object_size (vn2->s, 2 > 1 ? 1 : 0));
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
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "save", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   tv = rv->val;
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "save", "rv->rtyp == STR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   rv->rtyp = VAL;
   rv->val = save_int(tv, rv->s, rv, ix);
  }
  break;
 case 333:
  { int tv;
   eval_prog(ref_p, q->lft, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "restore", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   tv = rv->val;
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "restore", "rv->rtyp == STR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
  { if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "atoi", "rv->rtyp == STR"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   rv->rtyp = VAL;
   rv->val = atof(rv->s);
  }
  break;
 case '[':
  if (q->rgt && q->rgt->typ == ',')
  { rv->rtyp = STR;
   rv->s = derive_string(ref_p, q->rgt, ix, 0);
  } else
  { if (!(q->lft && (q->lft->typ == 260))) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, q->lft?q->lft->s:"?", "q->lft && (q->lft->typ == NAME)"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   if (!(q->rgt)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lnr, "[", "q->rgt"); tok2txt(q, __stderrp); show_error(__stderrp, q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   convert2string(ref_p, q->rgt, rv, ix);
  }
  eval_aname(ref_p, q, rv, ix);
  break;
 case 363: do_or( ref_p, q, rv, ix); break;
 case 364: do_and(ref_p, q, rv, ix); break;
 case 365: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "|"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) | ((int)rv->val); break;
 case 366: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "&"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) & ((int)rv->val); break;
 case 376: Binexp(ref_p, q, rv, ix); break;
 case 374: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "<<"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) << ((int)rv->val); break;
 case 375: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", ">>"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) >> ((int)rv->val); break;
 case 367: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "^"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) ^ ((int)rv->val); break;
 case 370: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", ">"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val > rv->val; break;
 case 371: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "<"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val < rv->val; break;
 case 372: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", ">="); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val >= rv->val; break;
 case 373: eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "<="); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val <= rv->val; break;
 case '+': plus(ref_p, q, rv, ix); break;
 case '-': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "-"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val - rv->val; break;
 case '*': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } str2val(&tmp); if (tmp.rtyp != VAL) { printf("%d binop='	lft: ", q->lnr); tok2txt(q->lft, __stdoutp); printf(" 	'%s'	rgt: ", "*"); tok2txt(q->rgt, __stdoutp); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "binop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "binop2", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val * rv->val; break;
 case '/': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } if (tmp.rtyp != VAL) { printf("rbinop='%s'\t", "/"); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "rbinop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } if (!(rv->rtyp == VAL && rv->val != 0)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "rbinop2", "rv->rtyp == VAL && rv->val != 0"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = tmp.val / rv->val; break;
 case '%': eval_prog(ref_p, q->lft, &tmp, ix); if (tmp.rtyp == STP) { break; } if (tmp.rtyp != VAL) { printf("rbinop='%s'\t", "%"); } if (!(tmp.rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "rbinop1", "tmp.rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; eval_prog(ref_p, q->rgt, rv, ix); if (rv->rtyp == STP) { break; } if (!(rv->rtyp == VAL && rv->val != 0)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "rbinop2", "rv->rtyp == VAL && rv->val != 0"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ((int)tmp.val) % ((int)rv->val); break;
 case 377: eval_prog(ref_p, q->rgt, rv, ix); str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "unop", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = - rv->val; break;
 case '!': eval_prog(ref_p, q->rgt, rv, ix); str2val(rv); if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "unop", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; }; rv->val = ! rv->val; break;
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
  if (!(has_lock[ix] != 269)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lnr, "puts", "has_lock[ix] != PRINT"); tok2txt(q, __stderrp); show_error(__stderrp, q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  if (has_lock[ix] != 360)
  { lock_print(ix);
   has_lock[ix] = 269;
  }
  if (format_string(q->lft))
  { print_format(ref_p, q->lft, rv, ix);
  } else
  { print_args(ref_p, q->lft, rv, ix);
  }
  fflush(__stdoutp);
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
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "if", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
  show_error(__stderrp, q->lnr);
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
  fprintf(__stderrp, "error: hash arg %s is not an array of strings\n", q->lft->s);
  show_error(__stderrp, q->lnr);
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
  fprintf(__stderrp, "error: hash arg %s does not evaluate to a string'\n", q->lft->s);
  show_error(__stderrp, q->lnr);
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
  { fprintf(__stderrp, "error: arg is not a var, name, or string'\n");
   show_error(__stderrp, q->lnr);
   unwind_stack(ix);
   sep[ix].T_stop++;
   rv->rtyp = STP;
  }
  break;
 case 325:
  eval_prog(ref_p, q->lft, rv, ix);
  if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "assert", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
  if (rv->val == 0)
  { fprintf(__stderrp, "%s:%d: assertion violated at: ",
    p->fnm, p->lnr);
   Prim *z = p;
   while (z->prv && z->lnr == z->prv->lnr) { z = z->prv; }
   while (z)
   { fprintf(__stderrp, "%s", z->txt);
    z = z->nxt;
    if (!z || z->lnr != p->lnr)
    { break;
   } }
   fprintf(__stderrp, "\n");
   if (0) fprintf(__stderrp, "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
    ix, p->seq, p->lnr, q->typ);
   show_error(__stderrp, q->lnr);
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
   if (!(q->lft && q->lft->lft && q->lft->rgt && q->rgt)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lnr, "src_ln0", "q->lft && q->lft->lft && q->lft->rgt && q->rgt"); tok2txt(q, __stderrp); show_error(__stderrp, q->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   eval_prog(ref_p, q->rgt, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "src_ln3", "rv->rtyp == VAL"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   upto_nr = rv->val;
   eval_prog(ref_p, q->lft->rgt, rv, ix);
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->rgt->lnr, "src_ln2", "rv->rtyp == VAL"); tok2txt(q->lft->rgt, __stderrp); show_error(__stderrp, q->lft->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   from_nr = rv->val;
   if (!(from_nr <= upto_nr)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->rgt->lnr, "src_ln2", "from_nr <= upto_nr"); tok2txt(q->lft->rgt, __stderrp); show_error(__stderrp, q->lft->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   eval_prog(ref_p, q->lft->lft, rv, ix);
   if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lft->lnr, "src_ln1", "rv->rtyp == STR"); tok2txt(q->lft->lft, __stderrp); show_error(__stderrp, q->lft->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
   from_fnm = rv->s;
   if (q->typ == 336)
   { show_line(__stdoutp, from_fnm, -1, from_nr, upto_nr, 0);
   } else
   { unnumbered++;
    show_line(__stdoutp, from_fnm, -1, from_nr, upto_nr, 0);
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
  (__builtin_expect(!(0), 0) ? __assert_rtn(__func__, "cobra_prog.y", 5388, "0") : (void)0);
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
   if (!(rv->rtyp == VAL)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->lft->lnr, "a_unify", "rv->rtyp == VAL"); tok2txt(q->lft, __stderrp); show_error(__stderrp, q->lft->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
    if (!(rv->rtyp == STR)) { if (Ncore > 1) fprintf(__stderrp, "(%d) ", ix); fprintf(__stderrp, "line %d: %s: expected %s, in ", q->rgt->lnr, "disambiguate", "rv->rtyp == STR"); tok2txt(q->rgt, __stderrp); show_error(__stderrp, q->rgt->lnr); rv->rtyp = STP; sep[ix].T_stop++; return; };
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
  tok2txt(q, __stdoutp);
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
  what_type(__stdoutp, rv->rtyp);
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 5623, "ix >= 0 && ix < Ncore") : (void)0);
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
 Var_nm *lastn = ((void *)0);
 ulong h2 = hash2(s);
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 5646, "ix >= 0 && ix < Ncore") : (void)0);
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 5704, "ix >= 0 && ix < Ncore") : (void)0);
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
  { while ((b = pop_context(i, 5)) != ((void *)0))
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
 { return ((void *)0);
 }
 if (p->visit & 32)
 { return p;
 }
 p->visit |= 32;
 n = (Lextok *) hmalloc(sizeof(Lextok), ix, 88);
 __memcpy_chk (n, p, sizeof(Lextok), __zibra_object_size (n, 0));
 if (p->s)
 { n->s = (char *) hmalloc(strlen(p->s)+1, ix, 89);
  __strcpy_chk (n->s, p->s, __zibra_object_size (n->s, 2 > 1 ? 1 : 0));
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_prog.y", 5889, "ix >= 0 && ix < Ncore") : (void)0);
 sep[ix].T_stop = 0;
 __memset_chk (&rv, 0, sizeof(Rtype), __zibra_object_size (&rv, 0));
 if (showprog == 1 && ix == 0)
 { FILE *fd = fopen(CobraDot, "a");
  if (!fd)
  { fprintf(__stderrp, "cannot create '%s'\n", CobraDot);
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
 (__builtin_expect(!(my_tree != ((void *)0) && my_tree[ix] != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_prog.y", 5925, "my_tree != NULL && my_tree[ix] != NULL") : (void)0);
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
   fprintf(__stderrp, "script contains .jmp or .prv and is therefore not streamable:\n");
   show_error(__stderrp, t->lnr);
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
 { fprintf(__stderrp, "[%d]\n", sep[0].T_stop);
  show_error(__stderrp, p_lnr);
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
