extern void __zibra_goto(const char *);
extern void __zibra_label(const char *);
extern char *__strcpy_chk(char *, const char *, unsigned long);
extern unsigned long __zibra_object_size(const void *, int);
extern void *__memcpy_chk(void *, const void *, unsigned long, unsigned long);
extern char *__strncpy_chk(char *, const char *, unsigned long, unsigned long);
extern char *__strncat_chk(char *, const char *, unsigned long, unsigned long);
extern int __sprintf_chk(char *, int, unsigned long, const char *, ...);
extern void *__memset_chk(void *, int, unsigned long, unsigned long);
extern int __snprintf_chk(char *, unsigned long, int, unsigned long, const char *, ...);
extern char *__strcat_chk(char *, const char *, unsigned long);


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
 fprintf(__stderrp, "error: %s...\n", s);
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
 __strcpy_chk (r->s, s, __zibra_object_size (r->s, 2 > 1 ? 1 : 0));
 n = regcomp(r->trex, s, 0004|0001);
 if (n != 0)
 { static char ebuf[128];
  regerror(n, r->trex, ebuf, sizeof(ebuf));
  fprintf(__stderrp, "error: regcomp on input '%s' returned: %d\n", s, n);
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
 { (__builtin_expect(!(now->n->tok), 0) ? __assert_rtn(__func__, "cobra_te.c", 282, "now->n->tok") : (void)0);
  fprintf(fd, "\tN%d [label=\"%s (%d)\" shape=box];\n",
   now->seq, now->n->tok, now->seq);
  show_transition(fd, now, now->n->succ);
 } else
 { (__builtin_expect(!(now->lft), 0) ? __assert_rtn(__func__, "cobra_te.c", 287, "now->lft") : (void)0);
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
     { fprintf(__stderrp, "error: cannot handle the <%d> that follows '%s'\n",
       from->cond, from->n?from->n->tok:"?");
     }
    } else
    { fprintf(__stderrp, "error: undefined constraint %d %s %s\n",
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
    { fprintf(__stderrp, "warning: state %d has no node associated with it\n",
      from->seq);
     fprintf(__stderrp, "lft: %d, rgt: %d -- to: %d\n",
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
 { fprintf(__stderrp, "cannot create '%s'\n", CobraDot);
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
 __strcpy_chk (n->tok, s, __zibra_object_size (n->tok, 2 > 1 ? 1 : 0));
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
  __strcpy_chk (t->tok, s, __zibra_object_size (t->tok, 2 > 1 ? 1 : 0));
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
 nnode(op, ((void *)0));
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
  { (__builtin_expect(!(op_stack->op == '('), 0) ? __assert_rtn(__func__, "cobra_te.c", 588, "op_stack->op == '('") : (void)0);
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
  if ((p = strstr(q, "\\+")) != ((void *)0)
  || (p = strstr(q, "\\*")) != ((void *)0))
  { __strcpy_chk (p, p+1, __zibra_object_size (p, 2 > 1 ? 1 : 0));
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
 t->nxt = ((void *)0);
 if (verbose>1 && t->n)
 { printf("\tpop (%s) <seq %d succ %d>\n",
   t->n->tok, t->seq, t->n->succ?t->n->succ->seq:0);
 }
 return t;
}
static void
push_or(Nd_Stack *a, Nd_Stack *b)
{ Nd_Stack *t;
 t = mk_el(((void *)0), "push_or");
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
 (__builtin_expect(!(a != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 803, "a != NULL") : (void)0);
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
    { fprintf(__stderrp, "error: loopback cycle on S%d\n", z);
     return;
   } }
                  ;
   if (!a || cntr >= 100)
   { fprintf(__stderrp, "error: cannot find end of chain, fsm incomplete (%d)\n", cntr);
    return;
  } }
 } else
 {
  (__builtin_expect(!(a->lft != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 861, "a->lft != NULL") : (void)0);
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
 t = mk_el(((void *)0), "push_star");
 loop_back(a, t, 4);
 t->lft = a;
 t->rgt = ((void *)0);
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
  { fprintf(__stderrp, "cobra: bad expression\n");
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
 (__builtin_expect(!(t), 0) ? __assert_rtn(__func__, "cobra_te.c", 994, "t") : (void)0);
 if (t->visited&4)
 { return;
 }
 t->visited |= 4;
 prep_transitions(t, t->seq, 0);
}
static void
prep_initial(Nd_Stack *t, int into, int ix)
{ int idone = 0;
 (__builtin_expect(!(!t->n), 0) ? __assert_rtn(__func__, "cobra_te.c", 1006, "!t->n") : (void)0);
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
  re->nxt = ((void *)0);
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
  (__builtin_expect(!(cnt < 10000), 0) ? __assert_rtn(__func__, "cobra_te.c", 1160, "cnt < 10000") : (void)0);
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
 (__builtin_expect(!(from >= 0 && from <= Seq+1), 0) ? __assert_rtn(__func__, "cobra_te.c", 1202, "from >= 0 && from <= Seq+1") : (void)0);
 (__builtin_expect(!(into >= 0 && into <= Seq+1), 0) ? __assert_rtn(__func__, "cobra_te.c", 1203, "into >= 0 && into <= Seq+1") : (void)0);
 __memcpy_chk (thrl[ix].snapshot[into], thrl[ix].snapshot[from], sizeof(Snapshot), __zibra_object_size (thrl[ix].snapshot[into], 0));
}
static Range *
new_range(char *s, Range *r)
{ Range *n;
 n = (Range *) emalloc(sizeof(Range), 99);
 n->pat = (char *) emalloc(strlen(s)+1, 99);
 __strcpy_chk (n->pat, s, __zibra_object_size (n->pat, 2 > 1 ? 1 : 0));
 n->or = r;
 { char *q = s;
  while (*q != '\0')
  { if (*q == ':'
   && isalpha((uchar) *(q-1))
   && (isalpha((uchar) *(q+1))
     || *(q+1) == '@'))
   { fprintf(__stderrp, "error: cannot use bound var defs inside a [ ... ] range\n");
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
 (__builtin_expect(!(*s == '['), 0) ? __assert_rtn(__func__, "cobra_te.c", 1242, "*s == '['") : (void)0);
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
 (__builtin_expect(!(src >= 0 && src < nr_states), 0) ? __assert_rtn(__func__, "cobra_te.c", 1272, "src >= 0 && src < nr_states") : (void)0);
 (__builtin_expect(!(states != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 1273, "states != NULL") : (void)0);
 t = (Trans *) emalloc(sizeof(Trans), 100);
 if (pat
 && *pat != '['
 && (b = strchr(pat, ':')) != ((void *)0))
 { if (b > pat && *(b-1) == '\\')
  { int n = strlen(pat)+1;
   g = emalloc(n*sizeof(char), 101);
   *(b-1) = '\0';
   __strncpy_chk (g, pat, n, __zibra_object_size (g, 2 > 1 ? 1 : 0));
   __strncat_chk (g, b, n, __zibra_object_size (g, 2 > 1 ? 1 : 0));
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
 { __strcpy_chk (pat, "||", __zibra_object_size (pat, 2 > 1 ? 1 : 0));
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
 (__builtin_expect(!(ix >= 0 && ix < Ncore), 0) ? __assert_rtn(__func__, "cobra_te.c", 1361, "ix >= 0 && ix < Ncore") : (void)0);
 if (thrl)
 for (b = thrl[ix].e_bindings; b; b = b->nxt)
 { if (strcmp(s, b->name) == 0)
  { return b->bdef;
 } }
 return (Prim *) ((void *)0);
}
char *
bound_text(const char *s, int ix)
{ Store *b;
 (__builtin_expect(!(thrl), 0) ? __assert_rtn(__func__, "cobra_te.c", 1374, "thrl") : (void)0);
 for (b = thrl[ix].e_bindings; b; b = b->nxt)
 { if (strcmp(s, b->name) == 0)
  { return b->text;
 } }
 return "";
}
static void
leave_state(int src, int into, int ix)
{ List *c, *lc = ((void *)0);
 Store *b, *nxt_b;
 (__builtin_expect(!(states != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 1387, "states != NULL") : (void)0);
 (__builtin_expect(!(into >= 0 && into < 3), 0) ? __assert_rtn(__func__, "cobra_te.c", 1388, "into >= 0 && into < 3") : (void)0);
 for (c = thrl[ix].curstates[into]; c; lc = c, c = c->nxt)
 { (__builtin_expect(!(c->s), 0) ? __assert_rtn(__func__, "cobra_te.c", 1391, "c->s") : (void)0);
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
 (__builtin_expect(!(orig >= 0 && orig <= nr_states), 0) ? __assert_rtn(__func__, "cobra_te.c", 1432, "orig >= 0 && orig <= nr_states") : (void)0);
 (__builtin_expect(!(src >= 0 && src <= nr_states), 0) ? __assert_rtn(__func__, "cobra_te.c", 1433, "src >= 0 && src <= nr_states") : (void)0);
 (__builtin_expect(!(states != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 1434, "states != NULL") : (void)0);
 (__builtin_expect(!(into >= 0 && into < 3), 0) ? __assert_rtn(__func__, "cobra_te.c", 1435, "into >= 0 && into < 3") : (void)0);
 copy_snapshot(orig, src, ix);
 for (c = thrl[ix].curstates[into]; c; c = c->nxt)
 { (__builtin_expect(!(c->s), 0) ? __assert_rtn(__func__, "cobra_te.c", 1440, "c->s") : (void)0);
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
 (__builtin_expect(!(src >= 0 && src < 3), 0) ? __assert_rtn(__func__, "cobra_te.c", 1528, "src >= 0 && src < 3") : (void)0);
 for (c = thrl[ix].curstates[src]; c; c = c->nxt)
 { mk_active(c->s->bindings[ix], 0, c->s->seq, c->s->seq, dst, ix);
 }
}
static void
free_list(int n, int ix)
{ List *c, *nxt_s;
 Store *b, *nxt_b;
 (__builtin_expect(!(n >= 0 && n < 3), 0) ? __assert_rtn(__func__, "cobra_te.c", 1539, "n >= 0 && n < 3") : (void)0);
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
  { c = ((void *)0);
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
  (__builtin_expect(!(d >= 0 && d <= Seq), 0) ? __assert_rtn(__func__, "cobra_te.c", 1689, "d >= 0 && d <= Seq") : (void)0);
  (__builtin_expect(!(thrl[ix].snapshot[d] != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 1690, "thrl[ix].snapshot[d] != NULL") : (void)0);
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
 (__builtin_expect(!(d >= 0 && d <= Seq), 0) ? __assert_rtn(__func__, "cobra_te.c", 1718, "d >= 0 && d <= Seq") : (void)0);
 (__builtin_expect(!(thrl[ix].snapshot[d]->p != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 1719, "thrl[ix].snapshot[d]->p != NULL") : (void)0);
 thrl[ix].snapshot[d]->p->type |= m;
}
static int
check_match(int d, int m, int old, int ix)
{
 (__builtin_expect(!(d >= 0 && d <= Seq), 0) ? __assert_rtn(__func__, "cobra_te.c", 1727, "d >= 0 && d <= Seq") : (void)0);
 if (thrl[ix].snap_pop[d]->p == ((void *)0))
 { if (verbose)
  { fprintf(__stderrp, "assert fails: snap_pop[d]->p == NULL\n");
  }
  return old;
 }
 (__builtin_expect(!(thrl[ix].snap_pop[d]->p != ((void *)0)), 0) ? __assert_rtn(__func__, "cobra_te.c", 1736, "thrl[ix].snap_pop[d]->p != NULL") : (void)0);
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
  { fprintf(__stderrp, "push_prim: error\n");
  } else
  { d = c->s->seq;
   (__builtin_expect(!(d >= 0 && d <= Seq), 0) ? __assert_rtn(__func__, "cobra_te.c", 1769, "d >= 0 && d <= Seq") : (void)0);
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
  { fprintf(__stderrp, "pop_prim:%d: error\n", ix);
  } else
  { d = c->s->seq;
   (__builtin_expect(!(d >= 0 && d <= Seq), 0) ? __assert_rtn(__func__, "cobra_te.c", 1799, "d >= 0 && d <= Seq") : (void)0);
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
{ FILE *fd = track_fd?track_fd:__stdoutp;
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
  { set_report(__stdoutp, p, SetName);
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
 FILE *fd = track_fd?track_fd:__stdoutp;
 char *t;
 int notsamefile = 0;
 int ttag = 0;
 if (verbose)
 { fprintf(__stderrp, "genmatch>%s\n", curset?curset->nm:"??");
 }
 for (m = matches; m; m = m->nxt)
 { if (!m->from
  || !m->upto)
  { continue;
  }
  if (pattern_filter != ((void *)0)
  && strcmp(pattern_filter, m->from->fnm) != 0)
  { continue;
  }
  if (has_suppress_tags
  && matches_suppress(m->from, m->msg))
  { if (verbose)
   { fprintf(__stderrp, "%s:%d: warning suppressed by tag match\n",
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
   { __strncpy_chk (json_msg, m->msg, sizeof(json_msg)-1, __zibra_object_size (json_msg, 2 > 1 ? 1 : 0));
   } else if (strcmp(m->from->fnm, m->upto->fnm) == 0)
   { __sprintf_chk (json_msg, 0, __zibra_object_size (json_msg, 2 > 1 ? 1 : 0), "lines %d..%d", m->from->lnr, m->upto->lnr);
   } else
   { __sprintf_chk (json_msg, 0, __zibra_object_size (json_msg, 2 > 1 ? 1 : 0), "%s:%d..%s:%d", m->from->fnm, m->from->lnr, m->upto->fnm, m->upto->lnr);
   }
   __memset_chk (bvars, 0, sizeof(bvars), __zibra_object_size (bvars, 0));
   if (m->bind)
   { Bound *u = m->bind;
    while (u)
    { char vb[512];
     __memset_chk (vb, 0, sizeof(vb), __zibra_object_size (vb, 0));
     if (u->bdef
     && u->ref
     && strcmp(u->bdef->txt, u->ref->txt) == 0)
     { __snprintf_chk (vb, sizeof(vb), 0, __zibra_object_size (vb, 2 > 1 ? 1 : 0), "%s (ln %d..%d)", u->bdef->txt, u->bdef->lnr, u->ref->lnr);
      if (strlen(bvars) + strlen(vb) + 3 < sizeof(bvars))
      { if (bvars[0] != '\0')
       { __strcat_chk (bvars, ", ", __zibra_object_size (bvars, 2 > 1 ? 1 : 0));
       }
       __strcat_chk (bvars, vb, __zibra_object_size (bvars, 2 > 1 ? 1 : 0));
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
      fprintf(__stderrp, "internal error: pattern_matched\n");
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
 FILE *fd = track_fd?track_fd:__stdoutp;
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
  if (pattern_filter != ((void *)0)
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
 Lextok *rv = ((void *)0);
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
 { fprintf(__stderrp, "error: constraint %d out of range (max %d)\n",
   n, 256);
  return;
 }
 if (constraints[n]
 && p != constraints[n]
 && verbose
 && !json_format
 && !no_match
 && !no_display)
 { fprintf(__stderrp, "warning: constraint %d redefined\n", n);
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
   { fprintf(__stderrp, "error: missing '(...)' after @%d, saw '%c'\n", nr, *s);
    r = ((void *)0);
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
   fflush(__stdoutp);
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
    { fprintf(__stderrp, "constraint %d (%s) fails to parse\n", nr, c+1);
    }
    r = ((void *)0);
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
 { set_report(__stdoutp, cnt, SetName);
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
 { set_report(__stderrp, cnt, SetName);
 }
}
static void
copy_set(const char *s)
{ Match *m, *p;
 Named *n, *x;
 Match *om = matches;
 int cnt = 0;
 x = findset(s, 0);
 (__builtin_expect(!(x), 0) ? __assert_rtn(__func__, "cobra_te.c", 2764, "x") : (void)0);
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
 { set_report(__stderrp, cnt, SetName);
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
 { set_report(__stderrp, cnt, SetName);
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
 { set_report(__stderrp, cnt, SetName);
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
 { set_report(__stderrp, cnt, SetName);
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
 { set_report(__stderrp, cnt, SetName);
 }
}
static void
strip_quotes(char *s)
{
 if (*s == '"' || *s == '\'')
 { __memcpy_chk (s, s+1, strlen(s), __zibra_object_size (s, 0));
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
{ Prim *q = ((void *)0);
 Match *y;
 Prim *r;
 Bound *b;
 int n;
 if (x->cloned
 && constraint == ((void *)0)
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
     fprintf(__stderrp, "internal error: clone_set\n");
  } } }
  r->nxt = q;
  if (q)
  { q->prv = r;
  }
  q = r;
 }
 x->cloned = q;
 x->constraint = (constraint != ((void *)0));
}
static Prim *
clone_all(Lextok *constraint, int ix)
{ Named *x;
 Prim *t, *h = ((void *)0);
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
   x->cloned = ((void *)0);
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
 return ((void *)0);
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
 __memset_chk (&dummy, 0, sizeof(Trans), __zibra_object_size (&dummy, 0));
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
       { fprintf(__stderrp, "%s:%d: re error for . (s%d->s%d) <%p>\n",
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
        (__builtin_expect(!(thrl[ix].prim_stack), 0) ? __assert_rtn(__func__, "cobra_te.c", 3317, "thrl[ix].prim_stack") : (void)0);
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
        (__builtin_expect(!(thrl[ix].prim_free), 0) ? __assert_rtn(__func__, "cobra_te.c", 3331, "thrl[ix].prim_free") : (void)0);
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
        (__builtin_expect(!(thrl[ix].prim_stack), 0) ? __assert_rtn(__func__, "cobra_te.c", 3385, "thrl[ix].prim_stack") : (void)0);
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
        (__builtin_expect(!(thrl[ix].prim_free), 0) ? __assert_rtn(__func__, "cobra_te.c", 3400, "thrl[ix].prim_free") : (void)0);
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
         (__builtin_expect(!(thrl[ix].prim_stack), 0) ? __assert_rtn(__func__, "cobra_te.c", 3608, "thrl[ix].prim_stack") : (void)0);
         mark_prim(c->s->seq, 2, ix);
        }
        if (rx)
        {
         if (verbose)
         { printf("\texplicit match of '%s' :: ", m);
         }
         (__builtin_expect(!(thrl[ix].prim_free), 0) ? __assert_rtn(__func__, "cobra_te.c", 3617, "thrl[ix].prim_free") : (void)0);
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
  { fprintf(__stderrp, "pattern set '%s' not found\n", s);
  }
  return;
 }
 for (m = q->m; m; m = m->nxt)
 { if (has_suppress_tags
  && matches_suppress(m->from, m->msg))
  { if (verbose)
   { fprintf(__stderrp, "%s:%d: warning suppressed by tag match\n",
     m->from->fnm, m->from->lnr);
   }
   continue;
  }
  if (m->msg)
  { __strncpy_chk (json_msg, m->msg, sizeof(json_msg)-1, __zibra_object_size (json_msg, 2 > 1 ? 1 : 0));
  } else if (strcmp(m->from->fnm, m->upto->fnm) == 0)
  { __sprintf_chk (json_msg, 0, __zibra_object_size (json_msg, 2 > 1 ? 1 : 0), "lines %d..%d", m->from->lnr, m->upto->lnr);
  } else
  { __sprintf_chk (json_msg, 0, __zibra_object_size (json_msg, 2 > 1 ? 1 : 0), "%s:%d..%s:%d", m->from->fnm, m->from->lnr, m->upto->fnm, m->upto->lnr);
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
 { fprintf(__stderrp, "usage: ps rename A B\n");
  return;
 }
 while (*p != ' ' && *p != '\0')
 { p++;
 }
 if (*p == ' ')
 { *p = '\0';
  p++;
 } else
 { fprintf(__stderrp, "usage: ps rename A B\n");
  return;
 }
 q = findset(s, 1);
 if (q)
 { if (strlen(p) > strlen(s))
  { q->nm = (char *) emalloc(strlen(p)+1, 145);
  }
  __strcpy_chk (q->nm, p, __zibra_object_size (q->nm, 2 > 1 ? 1 : 0));
 }
}
void
patterns_delete(void)
{ Named *q, *pq = ((void *)0);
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
   q->nxt = ((void *)0);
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
 { fprintf(__stderrp, "pattern set '%s' not found\n", SetName);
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
  { fprintf(__stderrp, "usage: dp filter filename.c\n");
   return;
  }
  if (strcmp(nm, "off") == 0)
  { pattern_filter = ((void *)0);
   return;
  }
  if ((tfd = fopen(nm, "r")) == ((void *)0))
  { fprintf(__stderrp, "error: no such file '%s'\n", nm);
   return;
  }
  fclose(tfd);
  pattern_filter = (char *) emalloc(strlen(nm)+1, 143);
  __strcpy_chk (pattern_filter, nm, __zibra_object_size (pattern_filter, 2 > 1 ? 1 : 0));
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
 __strncpy_chk (SetName, s, sizeof(SetName)-1, __zibra_object_size (SetName, 2 > 1 ? 1 : 0));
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
 if (x != ((void *)0))
 { __strcpy_chk (name2, x, __zibra_object_size (name2, 2 > 1 ? 1 : 0));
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
 if (strstr(s, " with ") != ((void *)0))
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
 return (x != ((void *)0));
}
Prim *
cp_pset(char *s, Lextok *constraint, int ix)
{ Named *x;
 if (!s)
 { if (verbose)
  { fprintf(__stderrp, "no set reference given\n");
  }
  return 0;
 }
 if (strcmp(s, "*") == 0)
 { return clone_all(constraint, ix);
 }
 x = findset(s, 0);
 if (!x || !x->m)
 { if (verbose)
  { fprintf(__stderrp, "warning: cp_pset: no such (or empty) set '%s'\n", s);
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
 { __memset_chk (thrl, 0, Ncore * sizeof(ThreadLocal_te), __zibra_object_size (thrl, 0));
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
   { fprintf(__stderrp, "error: cannot negate '.'\n");
    return;
   }
   if (*(p+1) == '(')
   { fprintf(__stderrp, "error: cannot negated a ( ... ) grouping\n");
    return;
   }
   q = p+1;
   while (isalpha((uchar) *q))
   { q++;
   }
   if (q != p+1 && *q == ':')
   { fprintf(__stderrp, "error: cannot negate a bound var definition\n");
    return;
  } }
  if (*p == ':'
  && isalpha((uchar) *(p-1)))
  { if (*(p+1) == '^')
   { fprintf(__stderrp, "error: cannot bind a negation\n");
    return;
   }
   if (*(p+1) == '[')
   { fprintf(__stderrp, "error: cannot bind to a [ ... ] range\n");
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
  { fprintf(__stderrp, "warning: is a space missing before : in '%c:%c'?\n",
    *(p-1), *(p+1));
  }
  if (*(p+2) == ','
  && *(p-1) == ' '
  && isalpha((int)*(p+1)))
  { fprintf(__stderrp, "warning: is a space missing before , in '%c:%c,'?\n",
    *(p-1), *(p+1));
 } }
 if (!eol && strstr(te, "EOL"))
 { char *q1 = strstr(te, "define");
  char *q2 = strstr(te, "EOL");
  if (!no_cpp)
  { fprintf(__stderrp, "error: -cpp removes preprocessing directives\n");
   fprintf(__stderrp, "       cannot check '%s'\n", te);
   return;
  }
  if (!q1)
  { fprintf(__stderrp, "error: expression requires -eol flag\n");
   return;
  }
  if (q1 > q2)
  { fprintf(__stderrp, "error: define should precede EOL marker\n");
   fprintf(__stderrp, "       cannot check '%s'\n", te);
   return;
 } }
 if (!eof && strstr(te, "EOF"))
 { fprintf(__stderrp, "error: use of EOF requires -eof cmdln arg\n");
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
   { fprintf(__stderrp, "\tseq %d\n", q->seq);
    fprintf(__stderrp, "\tvis %d\n", q->visited);
    fprintf(__stderrp, "\tn   %s\n", q->n?q->n->tok:"--");
    fprintf(__stderrp, "\tlft %p\n", (void *) q->lft);
    fprintf(__stderrp, "\trgt %p\n", (void *) q->rgt);
    fprintf(__stderrp, "\tpnd %p\n", (void *) q->pend);
    fprintf(__stderrp, "---\n");
    q = q->nxt;
  } }
  fprintf(__stderrp, "cobra: error in expression\n");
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
  { __memset_chk (Fcount, 0, Nfiles * sizeof(Fnm), __zibra_object_size (Fcount, 0));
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
