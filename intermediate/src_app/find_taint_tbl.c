extern void __zibra_goto(const char *);
extern void __zibra_label(const char *);
typedef unsigned long size_t;
struct _IO_FILE { char __x; };
typedef struct _IO_FILE FILE;
typedef __builtin_va_list __isoc_va_list;
typedef union _G_fpos64_t {
 char __opaque[16];
 long long __lldata;
 double __align;
} fpos_t;
extern FILE *const stdin;
extern FILE *const stdout;
extern FILE *const stderr;
FILE *fopen(const char *restrict, const char *restrict);
FILE *freopen(const char *restrict, const char *restrict, FILE *restrict);
int fclose(FILE *);
int remove(const char *);
int rename(const char *, const char *);
int feof(FILE *);
int ferror(FILE *);
int fflush(FILE *);
void clearerr(FILE *);
int fseek(FILE *, long, int);
long ftell(FILE *);
void rewind(FILE *);
int fgetpos(FILE *restrict, fpos_t *restrict);
int fsetpos(FILE *, const fpos_t *);
size_t fread(void *restrict, size_t, size_t, FILE *restrict);
size_t fwrite(const void *restrict, size_t, size_t, FILE *restrict);
int fgetc(FILE *);
int getc(FILE *);
int getchar(void);
int ungetc(int, FILE *);
int fputc(int, FILE *);
int putc(int, FILE *);
int putchar(int);
char *fgets(char *restrict, int, FILE *restrict);
char *gets(char *);
int fputs(const char *restrict, FILE *restrict);
int puts(const char *);
int printf(const char *restrict, ...);
int fprintf(FILE *restrict, const char *restrict, ...);
int sprintf(char *restrict, const char *restrict, ...);
int snprintf(char *restrict, size_t, const char *restrict, ...);
int vprintf(const char *restrict, __isoc_va_list);
int vfprintf(FILE *restrict, const char *restrict, __isoc_va_list);
int vsprintf(char *restrict, const char *restrict, __isoc_va_list);
int vsnprintf(char *restrict, size_t, const char *restrict, __isoc_va_list);
int scanf(const char *restrict, ...);
int fscanf(FILE *restrict, const char *restrict, ...);
int sscanf(const char *restrict, const char *restrict, ...);
int vscanf(const char *restrict, __isoc_va_list);
int vfscanf(FILE *restrict, const char *restrict, __isoc_va_list);
int vsscanf(const char *restrict, const char *restrict, __isoc_va_list);
void perror(const char *);
int setvbuf(FILE *restrict, char *restrict, int, size_t);
void setbuf(FILE *restrict, char *restrict);
char *tmpnam(char *);
FILE *tmpfile(void);
typedef int wchar_t;

int atoi (const char *);
long atol (const char *);
long long atoll (const char *);
double atof (const char *);
float strtof (const char *restrict, char **restrict);
double strtod (const char *restrict, char **restrict);
long double strtold (const char *restrict, char **restrict);
long strtol (const char *restrict, char **restrict, int);
unsigned long strtoul (const char *restrict, char **restrict, int);
long long strtoll (const char *restrict, char **restrict, int);
unsigned long long strtoull (const char *restrict, char **restrict, int);
int rand (void);
void srand (unsigned);
void *malloc (size_t);
void *calloc (size_t, size_t);
void *realloc (void *, size_t);
void free (void *);
void *aligned_alloc(size_t, size_t);
__attribute__((__noreturn__)) void abort (void);
int atexit (void (*) (void));
__attribute__((__noreturn__)) void exit (int);
__attribute__((__noreturn__)) void _Exit (int);
int at_quick_exit (void (*) (void));
__attribute__((__noreturn__)) void quick_exit (int);
char *getenv (const char *);
int system (const char *);
void *bsearch (const void *, const void *, size_t, size_t, int (*)(const void *, const void *));
void qsort (void *, size_t, size_t, int (*)(const void *, const void *));
int abs (int);
long labs (long);
long long llabs (long long);
typedef struct { int quot, rem; } div_t;
typedef struct { long quot, rem; } ldiv_t;
typedef struct { long long quot, rem; } lldiv_t;
div_t div (int, int);
ldiv_t ldiv (long, long);
lldiv_t lldiv (long long, long long);
int mblen (const char *, size_t);
int mbtowc (wchar_t *restrict, const char *restrict, size_t);
int wctomb (char *, wchar_t);
size_t mbstowcs (wchar_t *restrict, const char *restrict, size_t);
size_t wcstombs (char *restrict, const wchar_t *restrict, size_t);
size_t __ctype_get_mb_cur_max(void);
typedef unsigned long uintptr_t;
typedef long intptr_t;
typedef signed char int8_t;
typedef signed short int16_t;
typedef signed int int32_t;
typedef signed long int64_t;
typedef signed long intmax_t;
typedef unsigned char uint8_t;
typedef unsigned short uint16_t;
typedef unsigned int uint32_t;
typedef unsigned long uint64_t;
typedef unsigned long uintmax_t;

typedef int8_t int_fast8_t;
typedef int64_t int_fast64_t;
typedef int8_t int_least8_t;
typedef int16_t int_least16_t;
typedef int32_t int_least32_t;
typedef int64_t int_least64_t;
typedef uint8_t uint_fast8_t;
typedef uint64_t uint_fast64_t;
typedef uint8_t uint_least8_t;
typedef uint16_t uint_least16_t;
typedef uint32_t uint_least32_t;
typedef uint64_t uint_least64_t;
typedef int32_t int_fast16_t;
typedef int32_t int_fast32_t;
typedef uint32_t uint_fast16_t;
typedef uint32_t uint_fast32_t;
__attribute__((__noreturn__)) void __assert_fail (const char *, const char *, int, const char *);

void *memcpy (void *restrict, const void *restrict, size_t);
void *memmove (void *, const void *, size_t);
void *memset (void *, int, size_t);
int memcmp (const void *, const void *, size_t);
void *memchr (const void *, int, size_t);
char *strcpy (char *restrict, const char *restrict);
char *strncpy (char *restrict, const char *restrict, size_t);
char *strcat (char *restrict, const char *restrict);
char *strncat (char *restrict, const char *restrict, size_t);
int strcmp (const char *, const char *);
int strncmp (const char *, const char *, size_t);
int strcoll (const char *, const char *);
size_t strxfrm (char *restrict, const char *restrict, size_t);
char *strchr (const char *, int);
char *strrchr (const char *, int);
size_t strcspn (const char *, const char *);
size_t strspn (const char *, const char *);
char *strpbrk (const char *, const char *);
char *strstr (const char *, const char *);
char *strtok (char *restrict, const char *restrict);
size_t strlen (const char *);
char *strerror (int);
typedef int sig_atomic_t;
void (*signal(int, void (*)(int)))(int);
int raise(int);
int isalnum(int);
int isalpha(int);
int isblank(int);
int iscntrl(int);
int isdigit(int);
int isgraph(int);
int islower(int);
int isprint(int);
int ispunct(int);
int isspace(int);
int isupper(int);
int isxdigit(int);
int tolower(int);
int toupper(int);
static inline int __isspace(int _c)
{
 return _c == ' ' || (unsigned)_c-'\t' < 5;
}
typedef long time_t;
typedef long clock_t;
struct timespec { time_t tv_sec; int :8*(sizeof(time_t)-sizeof(long))*(1234==4321); long tv_nsec; int :8*(sizeof(time_t)-sizeof(long))*(1234!=4321); };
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
 long __tm_gmtoff;
 const char *__tm_zone;
};
clock_t clock (void);
time_t time (time_t *);
double difftime (time_t, time_t);
time_t mktime (struct tm *);
size_t strftime (char *restrict, size_t, const char *restrict, const struct tm *restrict);
struct tm *gmtime (const time_t *);
struct tm *localtime (const time_t *);
char *asctime (const struct tm *);
char *ctime (const time_t *);
int timespec_get(struct timespec *, int);
typedef long ssize_t;
typedef long off_t;
typedef int pid_t;
typedef unsigned uid_t;
typedef unsigned gid_t;
typedef unsigned useconds_t;

int pipe(int [2]);
int pipe2(int [2], int);
int close(int);
int posix_close(int, int);
int dup(int);
int dup2(int, int);
int dup3(int, int, int);
off_t lseek(int, off_t, int);
int fsync(int);
int fdatasync(int);
ssize_t read(int, void *, size_t);
ssize_t write(int, const void *, size_t);
ssize_t pread(int, void *, size_t, off_t);
ssize_t pwrite(int, const void *, size_t, off_t);
int chown(const char *, uid_t, gid_t);
int fchown(int, uid_t, gid_t);
int lchown(const char *, uid_t, gid_t);
int fchownat(int, const char *, uid_t, gid_t, int);
int link(const char *, const char *);
int linkat(int, const char *, int, const char *, int);
int symlink(const char *, const char *);
int symlinkat(const char *, int, const char *);
ssize_t readlink(const char *restrict, char *restrict, size_t);
ssize_t readlinkat(int, const char *restrict, char *restrict, size_t);
int unlink(const char *);
int unlinkat(int, const char *, int);
int rmdir(const char *);
int truncate(const char *, off_t);
int ftruncate(int, off_t);
int access(const char *, int);
int faccessat(int, const char *, int, int);
int chdir(const char *);
int fchdir(int);
char *getcwd(char *, size_t);
unsigned alarm(unsigned);
unsigned sleep(unsigned);
int pause(void);
pid_t fork(void);
pid_t _Fork(void);
int execve(const char *, char *const [], char *const []);
int execv(const char *, char *const []);
int execle(const char *, const char *, ...);
int execl(const char *, const char *, ...);
int execvp(const char *, char *const []);
int execlp(const char *, const char *, ...);
int fexecve(int, char *const [], char *const []);
__attribute__((__noreturn__)) void _exit(int);
pid_t getpid(void);
pid_t getppid(void);
pid_t getpgrp(void);
pid_t getpgid(pid_t);
int setpgid(pid_t, pid_t);
pid_t setsid(void);
pid_t getsid(pid_t);
char *ttyname(int);
int ttyname_r(int, char *, size_t);
int isatty(int);
pid_t tcgetpgrp(int);
int tcsetpgrp(int, pid_t);
uid_t getuid(void);
uid_t geteuid(void);
gid_t getgid(void);
gid_t getegid(void);
int getgroups(int, gid_t []);
int setuid(uid_t);
int seteuid(uid_t);
int setgid(gid_t);
int setegid(gid_t);
char *getlogin(void);
int getlogin_r(char *, size_t);
int gethostname(char *, size_t);
char *ctermid(char *);
int getopt(int, char * const [], const char *);
extern char *optarg;
extern int optind, opterr, optopt;
long pathconf(const char *, int);
long fpathconf(int, int);
long sysconf(int);
size_t confstr(int, char *, size_t);
typedef int clockid_t;
typedef struct __pthread * pthread_t;
typedef int pthread_once_t;
typedef unsigned pthread_key_t;
typedef int pthread_spinlock_t;
typedef struct { unsigned __attr; } pthread_mutexattr_t;
typedef struct { unsigned __attr; } pthread_condattr_t;
typedef struct { unsigned __attr; } pthread_barrierattr_t;
typedef struct { unsigned __attr[2]; } pthread_rwlockattr_t;
typedef struct __sigset_t { unsigned long __bits[128/sizeof(long)]; } sigset_t;
typedef struct { union { int __i[sizeof(long)==8?14:9]; volatile int __vi[sizeof(long)==8?14:9]; unsigned long __s[sizeof(long)==8?7:9]; } __u; } pthread_attr_t;
typedef struct { union { int __i[sizeof(long)==8?10:6]; volatile int __vi[sizeof(long)==8?10:6]; volatile void *volatile __p[sizeof(long)==8?5:6]; } __u; } pthread_mutex_t;
typedef struct { union { int __i[12]; volatile int __vi[12]; void *__p[12*sizeof(int)/sizeof(void*)]; } __u; } pthread_cond_t;
typedef struct { union { int __i[sizeof(long)==8?14:8]; volatile int __vi[sizeof(long)==8?14:8]; void *__p[sizeof(long)==8?7:8]; } __u; } pthread_rwlock_t;
typedef struct { union { int __i[sizeof(long)==8?8:5]; volatile int __vi[sizeof(long)==8?8:5]; void *__p[sizeof(long)==8?4:5]; } __u; } pthread_barrier_t;


struct sched_param {
 int sched_priority;
 int __reserved1;
 struct {
  time_t __reserved1;
  long __reserved2;
 } __reserved2[2];
 int __reserved3;
};
int sched_get_priority_max(int);
int sched_get_priority_min(int);
int sched_getparam(pid_t, struct sched_param *);
int sched_getscheduler(pid_t);
int sched_rr_get_interval(pid_t, struct timespec *);
int sched_setparam(pid_t, const struct sched_param *);
int sched_setscheduler(pid_t, int, const struct sched_param *);
int sched_yield(void);
int pthread_create(pthread_t *restrict, const pthread_attr_t *restrict, void *(*)(void *), void *restrict);
int pthread_detach(pthread_t);
__attribute__((__noreturn__)) void pthread_exit(void *);
int pthread_join(pthread_t, void **);
__attribute__((const))
pthread_t pthread_self(void);
int pthread_equal(pthread_t, pthread_t);
int pthread_setcancelstate(int, int *);
int pthread_setcanceltype(int, int *);
void pthread_testcancel(void);
int pthread_cancel(pthread_t);
int pthread_getschedparam(pthread_t, int *restrict, struct sched_param *restrict);
int pthread_setschedparam(pthread_t, int, const struct sched_param *);
int pthread_setschedprio(pthread_t, int);
int pthread_once(pthread_once_t *, void (*)(void));
int pthread_mutex_init(pthread_mutex_t *restrict, const pthread_mutexattr_t *restrict);
int pthread_mutex_lock(pthread_mutex_t *);
int pthread_mutex_unlock(pthread_mutex_t *);
int pthread_mutex_trylock(pthread_mutex_t *);
int pthread_mutex_timedlock(pthread_mutex_t *restrict, const struct timespec *restrict);
int pthread_mutex_destroy(pthread_mutex_t *);
int pthread_mutex_consistent(pthread_mutex_t *);
int pthread_mutex_getprioceiling(const pthread_mutex_t *restrict, int *restrict);
int pthread_mutex_setprioceiling(pthread_mutex_t *restrict, int, int *restrict);
int pthread_cond_init(pthread_cond_t *restrict, const pthread_condattr_t *restrict);
int pthread_cond_destroy(pthread_cond_t *);
int pthread_cond_wait(pthread_cond_t *restrict, pthread_mutex_t *restrict);
int pthread_cond_timedwait(pthread_cond_t *restrict, pthread_mutex_t *restrict, const struct timespec *restrict);
int pthread_cond_broadcast(pthread_cond_t *);
int pthread_cond_signal(pthread_cond_t *);
int pthread_rwlock_init(pthread_rwlock_t *restrict, const pthread_rwlockattr_t *restrict);
int pthread_rwlock_destroy(pthread_rwlock_t *);
int pthread_rwlock_rdlock(pthread_rwlock_t *);
int pthread_rwlock_tryrdlock(pthread_rwlock_t *);
int pthread_rwlock_timedrdlock(pthread_rwlock_t *restrict, const struct timespec *restrict);
int pthread_rwlock_wrlock(pthread_rwlock_t *);
int pthread_rwlock_trywrlock(pthread_rwlock_t *);
int pthread_rwlock_timedwrlock(pthread_rwlock_t *restrict, const struct timespec *restrict);
int pthread_rwlock_unlock(pthread_rwlock_t *);
int pthread_spin_init(pthread_spinlock_t *, int);
int pthread_spin_destroy(pthread_spinlock_t *);
int pthread_spin_lock(pthread_spinlock_t *);
int pthread_spin_trylock(pthread_spinlock_t *);
int pthread_spin_unlock(pthread_spinlock_t *);
int pthread_barrier_init(pthread_barrier_t *restrict, const pthread_barrierattr_t *restrict, unsigned);
int pthread_barrier_destroy(pthread_barrier_t *);
int pthread_barrier_wait(pthread_barrier_t *);
int pthread_key_create(pthread_key_t *, void (*)(void *));
int pthread_key_delete(pthread_key_t);
void *pthread_getspecific(pthread_key_t);
int pthread_setspecific(pthread_key_t, const void *);
int pthread_attr_init(pthread_attr_t *);
int pthread_attr_destroy(pthread_attr_t *);
int pthread_attr_getguardsize(const pthread_attr_t *restrict, size_t *restrict);
int pthread_attr_setguardsize(pthread_attr_t *, size_t);
int pthread_attr_getstacksize(const pthread_attr_t *restrict, size_t *restrict);
int pthread_attr_setstacksize(pthread_attr_t *, size_t);
int pthread_attr_getdetachstate(const pthread_attr_t *, int *);
int pthread_attr_setdetachstate(pthread_attr_t *, int);
int pthread_attr_getstack(const pthread_attr_t *restrict, void **restrict, size_t *restrict);
int pthread_attr_setstack(pthread_attr_t *, void *, size_t);
int pthread_attr_getscope(const pthread_attr_t *restrict, int *restrict);
int pthread_attr_setscope(pthread_attr_t *, int);
int pthread_attr_getschedpolicy(const pthread_attr_t *restrict, int *restrict);
int pthread_attr_setschedpolicy(pthread_attr_t *, int);
int pthread_attr_getschedparam(const pthread_attr_t *restrict, struct sched_param *restrict);
int pthread_attr_setschedparam(pthread_attr_t *restrict, const struct sched_param *restrict);
int pthread_attr_getinheritsched(const pthread_attr_t *restrict, int *restrict);
int pthread_attr_setinheritsched(pthread_attr_t *, int);
int pthread_mutexattr_destroy(pthread_mutexattr_t *);
int pthread_mutexattr_getprioceiling(const pthread_mutexattr_t *restrict, int *restrict);
int pthread_mutexattr_getprotocol(const pthread_mutexattr_t *restrict, int *restrict);
int pthread_mutexattr_getpshared(const pthread_mutexattr_t *restrict, int *restrict);
int pthread_mutexattr_getrobust(const pthread_mutexattr_t *restrict, int *restrict);
int pthread_mutexattr_gettype(const pthread_mutexattr_t *restrict, int *restrict);
int pthread_mutexattr_init(pthread_mutexattr_t *);
int pthread_mutexattr_setprioceiling(pthread_mutexattr_t *, int);
int pthread_mutexattr_setprotocol(pthread_mutexattr_t *, int);
int pthread_mutexattr_setpshared(pthread_mutexattr_t *, int);
int pthread_mutexattr_setrobust(pthread_mutexattr_t *, int);
int pthread_mutexattr_settype(pthread_mutexattr_t *, int);
int pthread_condattr_init(pthread_condattr_t *);
int pthread_condattr_destroy(pthread_condattr_t *);
int pthread_condattr_setclock(pthread_condattr_t *, clockid_t);
int pthread_condattr_setpshared(pthread_condattr_t *, int);
int pthread_condattr_getclock(const pthread_condattr_t *restrict, clockid_t *restrict);
int pthread_condattr_getpshared(const pthread_condattr_t *restrict, int *restrict);
int pthread_rwlockattr_init(pthread_rwlockattr_t *);
int pthread_rwlockattr_destroy(pthread_rwlockattr_t *);
int pthread_rwlockattr_setpshared(pthread_rwlockattr_t *, int);
int pthread_rwlockattr_getpshared(const pthread_rwlockattr_t *restrict, int *restrict);
int pthread_barrierattr_destroy(pthread_barrierattr_t *);
int pthread_barrierattr_getpshared(const pthread_barrierattr_t *restrict, int *restrict);
int pthread_barrierattr_init(pthread_barrierattr_t *);
int pthread_barrierattr_setpshared(pthread_barrierattr_t *, int);
int pthread_atfork(void (*)(void), void (*)(void), void (*)(void));
int pthread_getconcurrency(void);
int pthread_setconcurrency(int);
int pthread_getcpuclockid(pthread_t, clockid_t *);
struct __ptcb {
 void (*__f)(void *);
 void *__x;
 struct __ptcb *__next;
};
void _pthread_cleanup_push(struct __ptcb *, void (*)(void *), void *);
void _pthread_cleanup_pop(struct __ptcb *, int);

struct tms {
 clock_t tms_utime;
 clock_t tms_stime;
 clock_t tms_cutime;
 clock_t tms_cstime;
};
clock_t times (struct tms *);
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
enum Seen {
 SeenVar = 1,
 SeenParam = 2,
 SeenDecl = 4
};
enum Tags {
 None = 0,
 FctName = 1,
 Target = 2,
 Alloca = 4,
 UseOfTaint = 8,
 DerivedFromTaint = 16,
 PropViaFct = 32,
 VulnerableTarget = 64,
 CorruptableSource = 128,
 ExternalSource = 256,
 DerivedFromExternal = 512,
 Stop = 1024
};
enum ConfigTypes {
 TAINTSOURCES = 0,
 IMPORTERS,
 PROPAGATORS,
 IGNORE,
 TARGETS,
 NONE
};
typedef struct Tainted {
 char *fnm;
 Prim *src;
 Prim *param;
 int pos;
 int handled;
 struct Tainted *nxt;
} Tainted;
typedef struct ConfigDefs {
 char *nm;
 char *fct;
 int from;
 int into;
 struct ConfigDefs *nxt;
} ConfigDefs;
typedef struct ConfigMap {
 char *heading;
 int type;
} ConfigMap;
extern ConfigDefs *configged[NONE];
extern TokRange **tokrange;
extern char *C_BASE;
extern char *Cfg;
extern int ngets, warnings;
extern void mark_fcts(void);
extern void param_is_tainted(Prim *p, const int pos, Prim *nm, const int cid);
extern void reset_tables(void);
extern void search_returns(Prim *mycur, const int cid);
extern void set_multi(void);
extern void show_bindings(const char *s, const Prim *a, const Prim *b, int cid);
extern void taint_init(void);
extern int cfg_ignore(const char *);
extern int handle_importers(Prim *);
extern int handle_taintsources(Prim *);
extern int is_param_tainted(Prim *mycur, const int setlimit, const int cid);
extern int is_propagator(const char *);
extern int is_return_tainted(const char *s, int cid);
extern int run_threads(void *(*f)(void*));
extern int taint_configs(void);
extern Prim *next_arg(Prim *, const Prim *);
extern Prim *pick_arg(Prim *, Prim *, int);
extern Prim *start_args(Prim *);

typedef struct ThreadLocal_taint {
 Tainted *tainted_param[128];
 Tainted *tainted_return[128];
} ThreadLocal_taint;
static ThreadLocal_taint *thr;
static unsigned int
t_hash(const char *s)
{ unsigned int h = 0x88888EEFL;
 const char t = *s++;
 while (*s != '\0')
 { h ^= ((h << 8) ^ (h >> (24))) + *s++;
 }
 return ((h << 7) ^ (h >> (25))) ^ t;
}
static void
TaintedReturn(const char *s, const int cid)
{ Tainted *t, *prv = 0;
 int h, k;
 h = t_hash(s)&(128 -1);
 for (t = thr[cid].tainted_return[h]; t; prv = t, t = t->nxt)
 { k = strcmp(t->fnm, s);
  if (k > 0)
  { break;
  }
  if (k == 0)
  { return;
 } }
 t = (Tainted *) hmalloc(sizeof(Tainted), cid, 13);
 t->fnm = (char *) hmalloc(strlen(s)+1, cid, 14);
 strcpy(t->fnm, s);
 if (prv == ((void*)0))
 { t->nxt = thr[cid].tainted_return[h];
  thr[cid].tainted_return[h] = t;
 } else
 { t->nxt = prv->nxt;
  prv->nxt = t;
 }
 if (verbose)
 { do_lock(cid, 19);
  fprintf((stderr), "\tTaintedReturn %s\n", s);
  do_unlock(cid, 19);
 }
}
void
taint_init(void)
{ static int lastN = 0;
 if (lastN < Ncore)
 { thr = (ThreadLocal_taint *) emalloc(Ncore * sizeof(ThreadLocal_taint), 19);
  lastN = Ncore;
 } else
 { memset(thr, 0, Ncore * sizeof(ThreadLocal_taint));
 }
}
void
param_is_tainted(Prim *p, const int pos, Prim *nm, const int cid)
{ Tainted *t, *prv = 0;
 char *s;
 int h, k;
 if (!p)
 { return;
 }
 s = p->txt;
 p->bound = nm->bound?nm->bound:nm;
 h = t_hash(s)&(128 -1);
 for (t = thr[cid].tainted_param[h]; t; prv = t, t = t->nxt)
 { k = strcmp(t->fnm, s);
  if (k > 0)
  { break;
  }
  if (k == 0
  && t->src == p
  && t->pos == pos)
  { return;
 } }
 t = (Tainted *) hmalloc(sizeof(Tainted), cid, 15);
 t->fnm = (char *) hmalloc(strlen(s)+1, cid, 16);
 strcpy(t->fnm, s);
 t->src = p;
 t->param = nm;
 t->pos = pos;
 if (prv == ((void*)0))
 { t->nxt = thr[cid].tainted_param[h];
  thr[cid].tainted_param[h] = t;
 } else
 { t->nxt = prv->nxt;
  prv->nxt = t;
 }
 if (verbose)
 { do_lock(cid, 20);
  fprintf((stderr), "%s:%d:\tparam_is_tainted %s( param %d = %s )\n",
   p->fnm, p->lnr, s, pos, nm->txt);
  do_unlock(cid, 20);
 }
}
int
is_param_tainted(Prim *mycur, const int setlimit, const int cid)
{ Prim *r, *ocur = mycur;
 Tainted *t, *best_t=((void*)0);
 int pos, cnt = 0, level, k, h, i, n;
 int b, bestmatch = -1;
 if (strcmp(mycur->txt, "main") == 0)
 { return 0;
 }
 if (verbose > 1)
 { do_lock(cid, 21);
  fprintf((stderr), "%d: %s:%d: check fct body of %s() for possibly bad params\n",
   cid, mycur->fnm, mycur->lnr, mycur->txt);
  do_unlock(cid, 21);
 }
 h = t_hash(mycur->txt)&(128 -1);
 for (i = cid, n = 0; n < Ncore && !best_t; n++, i = (i+1)%Ncore)
 for (t = thr[i].tainted_param[h]; t; t = t->nxt)
 { k = strcmp(t->fnm, mycur->txt);
  if (k > 0)
  { break;
  }
  if (k != 0
  || t->handled)
  { continue;
  }
  if (strcmp(t->src->fnm, mycur->fnm) != 0)
  {
   Prim *z = mycur->prv;
   while (z
   && z->curly == 0
   && (strcmp(z->typ, "type") == 0
   || strcmp(z->txt, "*") == 0
   || strncmp(z->txt, "__", 2) == 0
   || strcmp(z->typ, "modifier") == 0))
   { z = z->prv;
   }
   if (z
   && strcmp(z->txt, "static") == 0)
   { continue;
  } }
  b = abs(t->src->seq - mycur->seq);
  if (bestmatch < 0
  || b < bestmatch)
  { bestmatch = b;
   best_t = t;
 } }
 if (0
 && bestmatch > 0)
 { do_lock(cid, 22);
  fprintf((stderr), "%d: %d	BM %s -> <%s> -> %s\n",
   cid, bestmatch, mycur->fnm, mycur->txt, best_t->src->fnm);
  do_unlock(cid, 22);
 }
 if (bestmatch > 0
 && (!setlimit || bestmatch <= setlimit))
 { t = best_t;
  t->handled = 1;
  if (verbose)
  { do_lock(cid, 23);
   fprintf((stderr), "%d: %s:%d:\tchecking fct %s()==%s() for use of tainted param nr %d -- %s\n",
    cid, mycur->fnm, mycur->lnr, mycur->txt, t->fnm, t->pos, ocur->txt);
   do_unlock(cid, 23);
  }
  pos = 1;
  level = 1 + mycur->round;
__zibra_label("more");
  while (mycur->round > level
  || (strcmp(mycur->txt, ")") != 0
  && strcmp(mycur->txt, ",") != 0))
  { mycur = mycur->nxt;
  }
  if (pos == t->pos)
  { mycur = mycur->prv;
   if (mycur
   && strcmp(mycur->typ, "ident") == 0)
   {
    if (verbose > 1)
    { do_lock(cid, 24);
     fprintf((stderr), "%d: cnt %d :: param check: %s (param pos %d = %s)\n",
      cid, pos, t->fnm, t->pos, mycur->txt);
     do_unlock(cid, 24);
    }
    r = mycur->nxt;
    while (strcmp(r->txt, "{") != 0)
    { r = r->nxt;
    }
    r = r->nxt;
    while (r->curly >= 1)
    { if (strcmp(r->txt, "sizeof") == 0)
     { r = r->nxt;
      if (r->jmp)
      { r = r->jmp;
     } }
     if (strcmp(r->txt, mycur->txt) == 0
     && r->mark == 0)
     { r->mark |= PropViaFct;
      if (verbose)
      { show_bindings("is_param_tainted", r, t->param, cid);
      }
      if (!r->bound)
      { r->bound = t->param;
      }
      cnt++;
      if (verbose > 1)
      { do_lock(cid, 25);
       fprintf((stderr), "%d: %s:%d: use of marked param %s -> +%d\n",
        cid, r->fnm, r->lnr, mycur->txt, PropViaFct);
       do_unlock(cid, 25);
     } }
     r = r->nxt;
   } }
   mycur = ocur;
  } else if (strcmp(mycur->txt, ")") != 0)
  { mycur = mycur->nxt;
   pos++;
   if (pos <= t->pos)
   { __zibra_goto("more");
 } } }
 if (verbose && cnt > 0)
 { do_lock(cid, 26);
  fprintf((stderr), "%d: found %d uses of marked params (adding mark %d)\n",
   cid, cnt, PropViaFct);
  do_unlock(cid, 26);
 }
 return cnt;
}
void
search_returns(Prim *mycur, const int cid)
{ Prim *r, *s;
 int cnt = 0;
 char *nm = mycur->txt;
 r = mycur->nxt;
 while (r && r->curly == 0)
 { r = r->nxt;
 }
 while (r && r->curly > 0)
 { if (strcmp(r->txt, "return") == 0)
  { s = r->nxt;
   while (s && strcmp(s->txt, ";") != 0)
   { if (s->mark != 0)
    { TaintedReturn(nm, cid);
     cnt++;
     break;
    }
    s = s->nxt;
  } }
  r = r->nxt;
 }
 if (verbose && cnt > 0)
 { do_lock(cid, 27);
  fprintf((stderr), "search returns of %s\n", nm);
  do_unlock(cid, 27);
 }
}
int
is_return_tainted(const char *s, int cid)
{ Tainted *t;
 int h, k, i, n;
 h = t_hash(s)&(128 -1);
 for (i = cid, n = 0; n < Ncore; n++, i = (i+1)%Ncore)
 for (t = thr[i].tainted_return[h]; t; t = t->nxt)
 { k = strcmp(t->fnm, s);
  if (k > 0)
  { break;
  }
  if (k == 0)
  { return 1;
 } }
 return 0;
}
void
reset_tables(void)
{
 memset(thr, 0, Ncore * sizeof(ThreadLocal_taint));
}
