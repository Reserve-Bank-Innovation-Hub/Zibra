extern void __zibra_goto(const char *);
extern void __zibra_label(const char *);
extern char *__strcpy_chk(char *, const char *, unsigned long);
extern unsigned long __zibra_object_size(const void *, int);
extern int __snprintf_chk(char *, unsigned long, int, unsigned long, const char *, ...);
extern void *__memset_chk(void *, int, unsigned long, unsigned long);
extern char *__strcat_chk(char *, const char *, unsigned long);
extern int __sprintf_chk(char *, int, unsigned long, const char *, ...);
extern char *__strncpy_chk(char *, const char *, unsigned long, unsigned long);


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
 (__builtin_expect(!(no_cpp == 0 || no_cpp == 1), 0) ? __assert_rtn(__func__, "cobra_lib.c", 133, "no_cpp == 0 || no_cpp == 1") : (void)0);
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
 (__builtin_expect(!(is && p >= 0 && p < 16), 0) ? __assert_rtn(__func__, "cobra_lib.c", 182, "is && p >= 0 && p < MAX_RE") : (void)0);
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
 n = regcomp(&rex[p], s, 0004|0001);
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
 (__builtin_expect(!(p >= 0 && p < 16), 0) ? __assert_rtn(__func__, "cobra_lib.c", 209, "p >= 0 && p < MAX_RE") : (void)0);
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
 (__builtin_expect(!(w >= 0 && w < 16), 0) ? __assert_rtn(__func__, "cobra_lib.c", 271, "w >= 0 && w < MAX_RE") : (void)0);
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
 FILE *fd = track_fd ? track_fd : __stdoutp;
 static char totag[2];
 if (z == cur->bound)
 { __strcpy_chk (totag, "-", __zibra_object_size (totag, 2 > 1 ? 1 : 0));
 } else
 { __strcpy_chk (totag, "^", __zibra_object_size (totag, 2 > 1 ? 1 : 0));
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
   { __snprintf_chk (src, sizeof(src), 0, __zibra_object_size (src, 2 > 1 ? 1 : 0), "  %3d  ", cobra_lnr());
    __snprintf_chk (tag, sizeof(tag), 0, __zibra_object_size (tag, 2 > 1 ? 1 : 0), " ");
   } else
   { if (scrub)
    { __snprintf_chk (src, sizeof(src), 0, __zibra_object_size (src, 2 > 1 ? 1 : 0), "%s:%d: %.2s  ", cobra_fnm(), cobra_lnr(), (q->lnr == cur->lnr && n > 1)?"> ":"  ");
     __memset_chk (tag, ' ', strlen(src), __zibra_object_size (tag, 0));
     tag[strlen(src)] = '\0';
    } else if (unnumbered)
    { __strcpy_chk (src, "", __zibra_object_size (src, 2 > 1 ? 1 : 0));
     __strcpy_chk (tag, "", __zibra_object_size (tag, 2 > 1 ? 1 : 0));
    } else
    { __snprintf_chk (src, sizeof(src), 0, __zibra_object_size (src, 2 > 1 ? 1 : 0), "%3d: %.2s%3d  ", seq, (q->lnr == cur->lnr && n > 1)?"> ":"  ", cobra_lnr());
     __snprintf_chk (tag, sizeof(tag), 0, __zibra_object_size (tag, 2 > 1 ? 1 : 0), "%3d: ", seq);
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
  { __strcat_chk (src, cobra_txt(), __zibra_object_size (src, 2 > 1 ? 1 : 0));
   __strcat_chk (src, " ", __zibra_object_size (src, 2 > 1 ? 1 : 0));
   for (i = 0; i < strlen(cobra_txt()); i++)
   { if (cur->mark)
    { __strcat_chk (tag, ".", __zibra_object_size (tag, 2 > 1 ? 1 : 0));
    } else if ((cur > q && cur <= z))
    { __strcat_chk (tag, totag, __zibra_object_size (tag, 2 > 1 ? 1 : 0));
    } else
    { __strcat_chk (tag, " ", __zibra_object_size (tag, 2 > 1 ? 1 : 0));
   } }
   __strcat_chk (tag, " ", __zibra_object_size (tag, 2 > 1 ? 1 : 0));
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
 __strcpy_chk (h->s, s, __zibra_object_size (h->s, 2 > 1 ? 1 : 0));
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
  (__builtin_expect(!(n < 2048), 0) ? __assert_rtn(__func__, "cobra_lib.c", 481, "n < MAXYYTEXT") : (void)0);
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
 { if (((c = strchr(buf, '#')) != ((void *)0)
  && c > buf && isspace((uchar) *(c-1)))
  || ((c = strrchr(buf, '#')) != ((void *)0)
  && c > buf && isspace((uchar) *(c-1)))
  || (c = strchr(buf, '\n')) != ((void *)0))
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
  (__builtin_expect(!(*i >= 0 && *i < Ncore && tokrange[*i]), 0) ? __assert_rtn(__func__, "cobra_lib.c", 533, "*i >= 0 && *i < Ncore && tokrange[*i]") : (void)0);
  (__builtin_expect(!(tokrange[*i]->from && tokrange[*i]->upto), 0) ? __assert_rtn(__func__, "cobra_lib.c", 534, "tokrange[*i]->from && tokrange[*i]->upto") : (void)0);
 }
 n = global_n;
 r = tokrange[*i];
 if (r && r->from && r->upto)
 { e = r->upto?r->upto->seq:plst->seq;
  for (q = r->from; q && q->seq <= e; q = q->nxt)
  { q->mset[n] = (short) q->mark;
   q->mbnd[n] = q->bound;
 } }
 return ((void *)0);
}
static void
backup(int n)
{
 (__builtin_expect(!(n >= 0 && n < 4), 0) ? __assert_rtn(__func__, "cobra_lib.c", 553, "n >= 0 && n < 4") : (void)0);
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
 return ((void *)0);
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
 { (__builtin_expect(!(*i >= 0 && *i < Ncore && z), 0) ? __assert_rtn(__func__, "cobra_lib.c", 663, "*i >= 0 && *i < Ncore && z") : (void)0);
  (__builtin_expect(!(z->from && z->upto), 0) ? __assert_rtn(__func__, "cobra_lib.c", 664, "z->from && z->upto") : (void)0);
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
 return ((void *)0);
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
 return ((void *)0);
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
  { fprintf(__stderrp, "error: script is recursive %s\n", s);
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
 { fprintf(__stderrp, "error: stack error %s - %s\n",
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
 return ((void *)0);
}
void
run_threads(void *(*f)(void*))
{ int i;
 if (tokrange == ((void *)0))
 { fprintf(__stderrp, "error: no tokens\n");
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
  __strcpy_chk (lastcall, f->s, __zibra_object_size (lastcall, 2 > 1 ? 1 : 0));
  s = f->s;
 } else if (strlen(s) == 0 || strlen(f->s) == 0)
 { s = lastcall;
 }
 show_line(__stdoutp, s, 0, floc, floc+20, 1);
}
static ArgList *
parse_args(const char *s)
{ ArgList *a = ((void *)0), *t, *last=0;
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
  __strcpy_chk (t->nm, b, __zibra_object_size (t->nm, 2 > 1 ? 1 : 0));
  if (!a)
  { a = t;
  } else
  { last->nxt = t;
  }
  last = t;
  s = skipwhite(s);
  if (*s != '\0')
  { if (*s != ',')
   { fprintf(__stderrp, "error: expecting ',' saw: '%c'\n", *s);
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
 if (c != ((void *)0))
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
 __strcpy_chk (s->nm, nm, __zibra_object_size (s->nm, 2 > 1 ? 1 : 0));
 if (c != ((void *)0))
 { *c = '(';
 }
 c = strchr(buf, '#');
 if (c != ((void *)0) && (c == buf || *(c-1) != '\\'))
 { *c = '\0';
 }
 c = strchr(buf, '(');
 if (c != ((void *)0))
 { char *d;
  d = strchr(c, ')');
  if (d == ((void *)0))
  { fprintf(__stderrp, "error: missing ')' in '%s'\n", buf);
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
  { __strcpy_chk (buf, "", __zibra_object_size (buf, 2 > 1 ? 1 : 0));
   return 1;
  }
  c = buf;
  x = (Cmd *) emalloc(sizeof(Cmd), 53);
  x->cmd = (char *) emalloc(strlen(c)+1, 54);
  __strcpy_chk (x->cmd, c, __zibra_object_size (x->cmd, 2 > 1 ? 1 : 0));
  x->work = (char *) emalloc(strlen(c)+1, 55);
  __strcpy_chk (x->work, "", __zibra_object_size (x->work, 2 > 1 ? 1 : 0));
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
    { __snprintf_chk (s, len, 0, __zibra_object_size (s, 2 > 1 ? 1 : 0), "%s", n->s);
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
     __strcat_chk (s, c, __zibra_object_size (s, 2 > 1 ? 1 : 0));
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
  while ((t = strstr(s, n->nm)) != ((void *)0))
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
  __strcpy_chk (s, c, __zibra_object_size (s, 2 > 1 ? 1 : 0));
  return s;
 }
 if (len2 > len)
 { len = len2;
 }
 (__builtin_expect(!(len > 0), 0) ? __assert_rtn(__func__, "cobra_lib.c", 1174, "len > 0") : (void)0);
 s = t = (char *) emalloc(len * sizeof(char), 57);
 if (cl_var != ((void *)0))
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
 __snprintf_chk (z, i, 0, __zibra_object_size (z, 2 > 1 ? 1 : 0), "%s %s %s", f, a, b);
 if ((n = strchr(z, '(')) != ((void *)0))
 { *n++ = ' ';
  while ((f = strchr(n, ',')) != ((void *)0))
  { *f++ = ' ';
   n = f;
  }
  if ((n = strchr(n, ')')) != ((void *)0))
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
 { fprintf(__stderrp, "error: max nr of script args is %d (ignoring: '%s')\n",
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
   { fprintf(__stderrp, "error: '%s' takes %d arguments, saw %d\n",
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
 if ((fd = fopen(s, "r")) == ((void *)0))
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
   { fprintf(__stderrp, "error: bad format for 'def:' '%s'\n", buf);
    __strcpy_chk (a, "none", __zibra_object_size (a, 2 > 1 ? 1 : 0));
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
   { fflush(__stdoutp);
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
 __snprintf_chk (buf, n, 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "%s/%s", C_BASE, cobra_target);
 if (strstr(cobra_target, ".cobra") == ((void *)0)
 && strstr(cobra_target, ".def") == ((void *)0))
 { __strcat_chk (buf, ".cobra", __zibra_object_size (buf, 2 > 1 ? 1 : 0));
 }
 if (!try_read(buf))
 {
  __snprintf_chk (buf, n, 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "%s/%s/%s", C_BASE, C_MAIN, cobra_target);
  if (strstr(cobra_target, ".cobra") == ((void *)0)
  && strstr(cobra_target, ".def") == ((void *)0))
  { __strcat_chk (buf, ".cobra", __zibra_object_size (buf, 2 > 1 ? 1 : 0));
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
  __strcpy_chk (dflt, d, __zibra_object_size (dflt, 2 > 1 ? 1 : 0));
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
  { fprintf(__stderrp, "error: missing closing double-quote\n");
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
 return ((void *)0);
}
static void
load_map(char *s)
{ FILE *fd;
 char buf[1024];
 char a[1024], b[1024], *ptr;
 int h;
 if ((fd = fopen(s, "r")) == ((void *)0))
 { int formatted_file_name = strlen(s) + strlen(C_BASE) + 2;
  if (formatted_file_name < sizeof(a))
  { __snprintf_chk (a, sizeof(a), 0, __zibra_object_size (a, 2 > 1 ? 1 : 0), "%s/%s", C_BASE, s);
   fd = fopen(a, "r");
  } else
  { fprintf(__stderrp, "error: name too long '%s/%s'\n", C_BASE, s);
  }
  if (fd == ((void *)0))
  { fprintf(__stderrp, "error: no such file '%s'\n", s);
   return;
 } }
 while (fgets(buf, sizeof(buf), fd))
 { if (sscanf(buf, "%s %s", a, b) != 2)
  { fprintf(__stderrp, "error: bad map input '%s'\n", buf);
   break;
  }
  h = 0;
  ptr = a;
  while (*ptr != '\0')
  { h += (int) *ptr++;
  }
  Map *m = (Map *) emalloc(sizeof(Map), 62);
  m->txt = (char *) emalloc(strlen(a)+1, 63);
  __strcpy_chk (m->txt, a, __zibra_object_size (m->txt, 2 > 1 ? 1 : 0));
  m->typ = (char *) emalloc(strlen(b)+1, 64);
  __strcpy_chk (m->typ, b, __zibra_object_size (m->typ, 2 > 1 ? 1 : 0));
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
 { __sprintf_chk (NM, 0, __zibra_object_size (NM, 2 > 1 ? 1 : 0), "SN%d", NN++);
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
 { fprintf(__stderrp, "error: no support for ir or top in this context\n");
  return ((void *)0);
 }
 if (s && and_mode && inverse)
 { fprintf(__stderrp, "error: cannot combine & and no\n");
  return ((void *)0);
 }
 return s;
}
static void
popup_window(const char *fnm, const int lnr)
{ char buf[1024];
 static int warned = 0;
 if ((strlen("window.tcl")
    + strlen(fnm) + 8 + 6) < sizeof(buf))
 { __snprintf_chk (buf, sizeof(buf), 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "window.tcl %s %d &", fnm, lnr);
  if (system(buf) != 0 && !warned)
  { printf("command '%s' failed\n", buf);
   warned++;
  }
 } else
 { fprintf(__stderrp, "error: filename '%s' too long\n", fnm);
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
  { cur->nxt = ((void *)0);
  } else
  { while (cur != ((void *)0) && w < n)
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
 { fprintf(__stderrp, "error: bad format\n");
  return;
 }
 *t = '\0';
 x = findset(s, 0);
 if (!x)
 { if ((!json_format && !no_display && !no_match) && verbose)
  { fprintf(__stderrp, "warning: no such set '%s'\n", s);
  }
  return;
 }
 t++;
 if (!x->msg
 || strlen(x->msg) < strlen(t))
 { x->msg = (char *) emalloc(strlen(t)+1, 100);
 }
 __strcpy_chk (x->msg, t, __zibra_object_size (x->msg, 2 > 1 ? 1 : 0));
}
static int
pre_scan(char *bc)
{ char *a, *b;
 if (prog_fd)
 { if ((a = strstr(bc, "%}")) != ((void *)0))
  { *a = ' ';
   fprintf(prog_fd, "%s\n", bc);
 __zibra_label("L"); fclose(prog_fd);
   if ((prog_fd = fopen(CobraProg, "r")) == ((void *)0))
   { printf("cannot open %s\n", CobraProg);
    return 1;
   }
   prog(prog_fd);
   fclose(prog_fd);
   prog_fd = ((void *)0);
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
  if ((prog_fd = fopen(CobraProg, "w")) == ((void *)0))
  { printf("cannot create %s\n", CobraProg);
   return 1;
  }
  a = strstr(bc+1, "%}");
  if (a != ((void *)0))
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
   if ((qtr = strstr(bc, "mode=")) != ((void *)0))
   { qtr += 5;
    if (strncmp(qtr, "text", 4) != 0)
    { printf("mode: unrecognized setting\n");
    } else
    { set_textmode();
   } }
   if ((qtr = strstr(bc, "limit=")) != ((void *)0))
   { qtr += 6;
    stream_lim = atoi(qtr);
    printf("stream limit: %d lines\n", stream_lim);
   }
   if ((qtr = strstr(bc, "margin=")) != ((void *)0))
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
  if (strstr(bc, "stop") != ((void *)0))
  { if (track_fd != ((void *)0))
   { fflush(track_fd);
    fclose(track_fd);
    track_fd = ((void *)0);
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
  if ((b = strchr(a, ' ')) != ((void *)0))
  { *b = '\0';
  }
  if ((b = strchr(a, '\t')) != ((void *)0))
  { *b = '\0';
  }
  if (track_fd != ((void *)0))
  { fclose(track_fd);
  }
  if ((track_fd = fopen(a, "r")) != ((void *)0))
  { fclose(track_fd);
   track_fd = ((void *)0);
   fprintf(__stderrp, "warning: '%s' exists\n", a);
   fprintf(__stderrp, "first do:  !rm %s\n", a);
   return 1;
  }
  if ((track_fd = fopen(a, "w")) == ((void *)0))
  { fprintf(__stderrp, "cannot create '%s'\n", a);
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
    { fprintf(__stderrp, "Stop: set '%s' does not exist or is empty\n", s);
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
   { fprintf(__stderrp, "error, usage, e.g.: 'requires 3.8'\n");
    return 1;
   }
   if (ma < ma2
   || (ma == ma2 && mi < mi2))
   { fprintf(__stderrp, "error: requires Cobra Version %d.%d -- have %d.%d\n",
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
   { fprintf(__stderrp, "usage: mode tok|src|pre\n");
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
      __strcpy_chk (scrub_caption, prefix, __zibra_object_size (scrub_caption, 2 > 1 ? 1 : 0));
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
 { __strncpy_chk (bc, dflt, 2048, __zibra_object_size (bc, 2 > 1 ? 1 : 0));
 }
 if (strcmp(bc, "%{") != 0 && !prog_fd)
 { inverse = inside_range = 0;
  and_mode = top_only = top_up = 0;
 }
 prefix = suffix = 0;
 did_prep = cnt = 0;
 if (dfd != 0)
 { __strcat_chk (bc, "\n", __zibra_object_size (bc, 2 > 1 ? 1 : 0));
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
 { __strcpy_chk (s, "/tmp/_c_XXXXXX", __zibra_object_size (s, 2 > 1 ? 1 : 0));
  if ((dfd = mkstemp(s)) < 0)
  { fprintf(__stderrp, "error: cannot create tmp file for script definition\n");
   return 1;
  }
  __strcat_chk (bc, "\n", __zibra_object_size (bc, 2 > 1 ? 1 : 0));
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
   { fprintf(__stderrp, "error: ambiguous, need");
    fprintf(__stderrp, " at least %d chars\n",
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
   __zibra_label("X"); __snprintf_chk (specialcase, sizeof(specialcase), 0, __zibra_object_size (specialcase, 2 > 1 ? 1 : 0), "%s %s)", a, b);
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
 if ((r = strchr(buf, '\n')) != ((void *)0))
 { *r = '\0';
 }
 b_cmd = (char *) skipwhite(buf);
 if (!prog_fd)
 { if (*b_cmd != '!'
  && (r = strchr(b_cmd, '#')) != ((void *)0)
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
  { r = ((void *)0);
  } else
  { char *ep = ((void *)0);
   char *sp = strstr(r, "%{");
   if (sp)
   { ep = strstr(sp, "%}");
   }
   while ((r = strchr(r, ';')) != ((void *)0))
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
  fflush(__stdoutp);
  b_cmd = r;
 } while (r && strlen(r) > 0);
 return 1;
}
void
list(char *s, char *t)
{ char *lstfnm = ((void *)0);
 int lstlnr = 0;
 int hit = 0, n = 0, tlnr = 0;
 int lastn = -1, plus = 0, lcnt = 0;
 char *c, *lastfnm = "";
 FILE *fd = (track_fd) ? track_fd : __stdoutp;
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
  { fprintf(__stderrp, "error: usage list [n]\n");
   return;
 } }
 if (no_display)
 { return;
 }
 for (cur = prim; !p_stop && cur; cur = cur?cur->nxt:0)
 { if (!cur->mark)
  { lstfnm = ((void *)0);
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
 return ((void *)0);
}
static void
undo(char *s, char *t)
{
 if (*s || *t)
 { fprintf(__stderrp, "warning: undo takes no arguments\n");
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
    fprintf(__stderrp, "error: -cpp removed @cmnt tokens\n");
   }
  } else if (is_comments_or_source() == (int) SRC)
  { if (!(warned&2))
   { warned |= 2;
    fprintf(__stderrp, "error: to see @cmnt tokens, use the 'comments' command first\n");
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
 if (from == ((void *)0)
 || upto == ((void *)0))
 { return ((void *)0);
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
 return ((void *)0);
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
 return ((void *)0);
}
static void
contains(char *s, char *t)
{
 if (inside_range)
 { fprintf(__stderrp, "error: c[ontains]: unsupported qualifier\n");
  return;
 }
 if (python && top_only)
 { fprintf(__stderrp, "error: the qualifier 'top' is not supported in python mode\n");
 }
 if (!*s)
 { fprintf(__stderrp, "error: invalid query -- missing pattern\n");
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
 return ((void *)0);
}
static void
extend(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf(__stderrp, "error: e[xtend] does not support qualifiers\n");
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
 return ((void *)0);
}
static void
stretch(char *s, char *t)
{
 if (inverse || and_mode)
 { fprintf(__stderrp, "error: s[tretch]: unsupported qualifier\n");
  return;
 }
 if (!*s)
 { fprintf(__stderrp, "invalid query - s[tretch] (missing arg)\n");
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
 __strcpy_chk (mb, s, __zibra_object_size (mb, 2 > 1 ? 1 : 0));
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
 return ((void *)0);
}
static void
mark(char *s, char *t)
{
 if (top_only || top_up)
 { fprintf(__stderrp, "error: m[ark] does not support qualifiers top or up\n");
  return;
 }
 if (inverse)
 { if (inside_range)
  { fprintf(__stderrp, "error: m[ark]: cannot combine 'not' and 'ir'\n");
   return;
  }
  if (and_mode)
  { fprintf(__stderrp, "error: m[ark]: cannot combine 'not' and '&'\n");
   return;
 } }
 if (!*s)
 { fprintf(__stderrp, "invalid query - mark '%s' - '%s'\n", s, t);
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
 { return ((void *)0);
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
 return ((void *)0);
}
static void
inspect(char *fnm, char *lnr)
{
 if (inverse || inside_range || and_mode)
 { fprintf(__stderrp, "error: i[nspect] does not take qualifiers\n");
  return;
 }
 if (!*fnm || !*lnr)
 { fprintf(__stderrp, "invalid query -- i[nspect] fnm lnr\n");
  return;
 }
 global_s = preamble(fnm, 0);
 global_t = preamble(lnr, 1);
 run_bup_threads(inspect_range);
}
static void *
jump_range(void *arg)
{ int *i = (int *) arg;
 Prim *q = ((void *)0), *r, *dest, *from, *upto;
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
 return ((void *)0);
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
 return ((void *)0);
}
static void
next(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf(__stderrp, "error: n[ext] does not support qualifiers\n");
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
 return ((void *)0);
}
static void
back(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf(__stderrp, "error: b[ack] does not support qualifiers\n");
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
 __strcpy_chk (as, s, __zibra_object_size (as, 2 > 1 ? 1 : 0));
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
  fflush(__stdoutp);
 }
 wrap_stats();
 list_stats();
 return ((void *)0);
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
   { fprintf(__stderrp, "error: saw multiple scripts (can only stream one)\n");
    fprintf(__stderrp, "error: and initial script does not end with STOP\n");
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
 return ((void *)0);
}
static void
eval(char *s, char *unused)
{ char *ob = b_cmd;
 char *oy = yytext;
 if (inverse || top_only || top_up || inside_range)
 { fprintf(__stderrp, "error: w[ith]/eval does not support qualifiers\n");
  return;
 }
 if (!*s)
 { fprintf(__stderrp, "error: w[ith]/eval missing argument\n");
  return;
 }
 b_cmd = yytext = s;
 if (prep_eval())
 { if (!strchr(s, '.'))
  { cnt = -(do_eval(0, 0) + 1);
  } else if (strstr(s, "size"))
  { fprintf(__stderrp, "error: dot equation contains size()\n");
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
  (__builtin_expect(!(ln < 2048 -2), 0) ? __assert_rtn(__func__, "cobra_lib.c", 3572, "ln < MAXYYTEXT-2") : (void)0);
  if (s[ln] != ')')
  { fprintf(__stderrp, "error: missing ) at end of '%s'\n", s);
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
 fflush(__stdoutp);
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
 if (track_fd != ((void *)0))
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
 (__builtin_expect(!(prog_fd), 0) ? __assert_rtn(__func__, "cobra_lib.c", 3812, "prog_fd") : (void)0);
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
 { fprintf(__stderrp, "error: too many regular expressions in eval (%s)\n", s);
  return;
 }
 (void) regstart(0, s);
}
int
regex_match(const int n, const char *s)
{
 (__builtin_expect(!(n >= 0 && n < 16), 0) ? __assert_rtn(__func__, "cobra_lib.c", 3836, "n >= 0 && n < MAX_RE") : (void)0);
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
typedef unsigned long tcflag_t;
typedef unsigned char cc_t;
typedef unsigned long speed_t;
struct termios {
 tcflag_t c_iflag;
 tcflag_t c_oflag;
 tcflag_t c_cflag;
 tcflag_t c_lflag;
 cc_t c_cc[20];
 speed_t c_ispeed;
 speed_t c_ospeed;
};
speed_t cfgetispeed(const struct termios *);
speed_t cfgetospeed(const struct termios *);
int cfsetispeed(struct termios *, speed_t);
int cfsetospeed(struct termios *, speed_t);
int tcgetattr(int, struct termios *);
int tcsetattr(int, int, const struct termios *);
int tcdrain(int) __asm("_" "tcdrain" );
int tcflow(int, int);
int tcflush(int, int);
int tcsendbreak(int, int);
void cfmakeraw(struct termios *);
int cfsetspeed(struct termios *, speed_t);
struct winsize {
 unsigned short ws_row;
 unsigned short ws_col;
 unsigned short ws_xpixel;
 unsigned short ws_ypixel;
};
pid_t tcgetsid(int);

static struct termios n_tio;
static void
re_enable(void)
{
 n_tio.c_lflag |= (0x00000100 | 0x00000008);
 n_tio.c_iflag &= ~0x00000080;
 tcsetattr(0, 0, &n_tio);
 if (system("stty sane") < 0)
 { fprintf(__stderrp, "cobra: could not reset stty\n");
 }
}
void
noreturn(void)
{
 fprintf(__stderrp, "cobra: fatal error\n");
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
 __snprintf_chk (ShowDot, sizeof(ShowDot), 0, __zibra_object_size (ShowDot, 2 > 1 ? 1 : 0), "%s %s%s &", "dot -Tx11", C_TMP, CobraDot);
 __snprintf_chk (ShowFsm, sizeof(ShowFsm), 0, __zibra_object_size (ShowFsm, 2 > 1 ? 1 : 0), "%s %s%s &", "dot -Tx11", C_TMP, FsmDot);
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
  __strcpy_chk (buf, cobra_commands, __zibra_object_size (buf, 2 > 1 ? 1 : 0));
  (void) one_line(trimline(buf));
  done();
  return;
 }
 if (!gui)
 { tcgetattr(0, &n_tio);
  n_tio.c_lflag &= (~0x00000100 & ~0x00000008);
  n_tio.c_lflag |= (0x00000080);
  tcsetattr(0, 0, &n_tio);
  signal(2, ihandler);
  atexit(re_enable);
 }
 for (;;)
 {
  if (gui)
  { printf("Ready: \n");
     fflush(__stdoutp);
     if (!fgets(buf, sizeof(buf), __stdinp))
     { break;
     }
  } else
  { if (!prog_fd && !no_echo)
     { printf("%c: ", 13);
     }
     n = 0;
     __memset_chk (buf, 0, sizeof(buf), __zibra_object_size (buf, 0));
     do {
   m = 0;
   signal(2, (void (*)(int))1);
   ch = fgetc(__stdinp);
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
    __memset_chk (buf, 0, sizeof(buf), __zibra_object_size (buf, 0));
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
    if (fgetc(__stdinp) != 91)
    { continue;
    }
    switch (fgetc(__stdinp)) {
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
       __memset_chk (buf, 0, sizeof(buf), __zibra_object_size (buf, 0));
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
     __memset_chk (buf, 0, sizeof(buf), __zibra_object_size (buf, 0));
     __snprintf_chk (buf, sizeof(buf), 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "%s", h_ptr->s);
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
  fprintf(__stderrp, "warning: switching back to source stream\n");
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
  { fprintf(__stderrp, "error: cpp was disabled on the command-line\n");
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
