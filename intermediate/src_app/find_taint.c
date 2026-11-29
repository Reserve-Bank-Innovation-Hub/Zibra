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
static const char *marks[] = {
 "None",
 "FctName",
 "Target",
 "Alloca",
 "Taintable",
 "DerivedFromTaint",
 "PropViaFct",
 "VulnerableTarget",
 "CorruptableSource",
 "ExternalSource",
 "DerivedFromExternal",
 "Stop"
};
static const char *t_links[] = {
  "[", "]", "(", ")", "{", "}"
};
static int setlimit;
static int Into;
static int banner;
static int ngets_bad;
static int nfopen;
static int first_e = 1;
FILE *track_fd;
int ngets;
int warnings;
char *Cfg;
static void
what_mark(FILE *fd, const char *prefix, enum Tags t)
{ int i, j;
 int cnt = 0;
 for (i = j = 1; j < Stop; i++, j *= 2)
 { if (t & j)
  { fprintf(fd, "%s%s", cnt ? ", " : prefix, marks[i]);
   cnt++;
 } }
}
static void
search_calls(Prim *inp, int cid)
{ Prim *r = inp;
 int cnt = 1;
 if (r->mset[0] & SeenParam)
 { return;
 }
 r->mset[0] |= SeenParam;
 while (r && r->round >= inp->round)
 { if (r->round == inp->round
  && strcmp(r->txt, ",") == 0)
  { cnt++;
  }
  r = r->prv;
 }
 r = r?r->prv:0;
 if (!r
 || strcmp(r->typ, "ident") != 0
 || strcmp(r->txt, "main") == 0)
 { return;
 }
 if (!cfg_ignore(r->txt))
 { param_is_tainted(r, cnt, inp, cid);
 }
}
static void
save_set_range(Prim *from, Prim *upto, int cid)
{ Prim *mycur = from;
 int into = Into;
 while (mycur && mycur->seq <= upto->seq)
 { mycur->mset[into] = mycur->mark;
  mycur->mbnd[into] = mycur->bound;
  mycur->mark = 0;
  mycur->bound = 0;
  mycur = mycur->nxt;
 }
}
static void *
save_set_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 save_set_range(from, upto, *i);
 return ((void*)0);
}
static void
save_set(const int into)
{
 Into = into;
 run_threads(save_set_run);
}
static Prim *
move_to(Prim *p, const char *s)
{
 while (p && strcmp(p->txt, s) != 0)
 { p = p->nxt;
 }
 return p;
}
static void
check_var(Prim *r, Prim *x, int cid)
{ Prim *w = r;
 int level = x?x->curly:0;
 if (0)
 { fprintf((stderr), "%d: check_var %s - forward scan <%d> ((%d::%s))\n",
   r->lnr, r->txt, r->mark, x->lnr, x->txt);
 }
 if (x
 && r->seq < x->seq)
 {
  r = x;
 } else
 { r = r->nxt;
 }
 while (r && r->curly >= level)
 { if (strcmp(r->txt, w->txt) == 0)
  { r->mark |= DerivedFromExternal;
   if (verbose)
   { show_bindings("check_var", r, w, cid);
   }
   r->bound = w;
   if (verbose > 1)
   { do_lock(cid, 13);
    fprintf((stderr), "%d: %s:%d: marked new occurrence of %s (+%d -> %d)\n",
     cid, r->fnm, r->lnr, r->txt, DerivedFromExternal, r->mark);
    do_unlock(cid, 13);
  } }
  r = r->nxt;
 }
}
static void
trace_back(FILE *fd, const char *prefix, const Prim *p, const int a)
{ Prim *e, *f = (Prim *) 0;
 int cnt=10, first=1;
 if (!p || json_format)
 { return;
 }
 for (e = p->mbnd[a]; cnt > 0 && e; cnt--, e = e->mbnd[a])
 { if (e != f
  && (e->mset[a] != Target || verbose))
  { if (first)
   { first = 0;
    fprintf(fd, "%s\n", prefix);
   }
   fprintf(fd, "\t\t>%s:%d: %s (", e->fnm, e->lnr, e->txt);
   what_mark(fd, "", e->mset[a]);
   what_mark(fd, "\t", e->mset[(a==3)?1:3]);
   fprintf(fd, ")\n");
   if (!f) { f = e; }
 } }
}
static void
add_details(FILE *fd, Prim *p, const int a, Prim *q, const int b)
{
 if (json_format)
 { return;
 }
 if (p->mset[a])
 { what_mark(fd, "\tT:", p->mset[a]);
 }
 if (q->mset[b])
 { what_mark(fd, "\tE:", q->mset[b]);
 }
 fprintf(fd, "\n");
 trace_back(fd, "\t  (taints)", p, a);
 trace_back(fd, "\t  (external)", q, b);
}
static int
find_sources(void)
{ int cnt = 0;
 for (cur = prim; cur; cur = cur->nxt)
 { cnt += handle_taintsources(cur);
  cnt += handle_importers(cur);
 }
 if (verbose && cnt > 0)
 { fprintf((stderr), "marked %d vars as potential external taint source%s (+%d)\n",
   cnt, cnt>1?"s":"", ExternalSource);
 }
 return cnt;
}
static void
pre_scope_range(Prim *from, Prim *upto, int cid)
{ Prim *mycur, *q;
 int cnt = 0;
 for (mycur = from; mycur && mycur->seq <= upto->seq; mycur = mycur->nxt)
 {
  if (mycur->mark == 0)
  { continue;
  }
  q = mycur->prv;
  if (q && strchr(q->txt, '=')
  && (q->txt[1] == '\0'
  || (q->txt[0] != '='
  && q->txt[0] != '>'
  && q->txt[0] != '<'
  && q->txt[0] != '!')))
  { q = q->prv;
   if (strcmp(q->txt, "]") == 0)
   { q = q->jmp;
    q = q?q->prv:q;
   }
   if (q
   && strcmp(q->typ, "ident") == 0
   && !(q->mark & DerivedFromExternal))
   { q->mark |= DerivedFromExternal;
    if (verbose > 1)
    { do_lock(cid, 14);
     fprintf((stderr), "\t%s:%d: prescope propagated %s (+%d)\n",
      q->fnm, q->lnr, q->txt, DerivedFromExternal);
     do_unlock(cid, 14);
    }
    cnt++;
  } }
 }
 tokrange[cid]->param = cnt;
 if (verbose > 1)
 { do_lock(cid, 15);
  fprintf((stderr), "%d: pre_scope returns %d\n", cid, cnt);
  do_unlock(cid, 15);
 }
}
static void *
pre_scope_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 pre_scope_range(from, upto, *i);
 return ((void*)0);
}
static int
pre_scope(void)
{ int cnt;
 cnt = run_threads(pre_scope_run);
 if (verbose > 1)
 { fprintf((stderr), "pre_scope returns %d\n", cnt);
 }
 return cnt;
}
static int
likely_decl(const Prim *p)
{ Prim *q;
 if (!p)
 { return 0;
 }
 q = p->prv;
 while (q && strcmp(q->txt, "*") == 0)
 { q = q->prv;
 }
 if (q
 && (strcmp(q->typ, "type") == 0
 || strcmp(q->txt, ",") == 0))
 { return 1;
 }
 return 0;
}
static void
check_scope_range(Prim *from, Prim *upto, int cid)
{ Prim *q, *mycur;
 mycur = from;
 while (mycur && mycur->seq <= upto->seq)
 { if (!(mycur->mark & (ExternalSource|DerivedFromExternal | DerivedFromExternal))
  || (mycur->mset[0] & SeenVar))
  { mycur = mycur->nxt;
   continue;
  }
  mycur->mset[0] |= SeenVar;
  for (q = mycur; q && !likely_decl(q); )
  { q = q->prv;
   while (q
   && (q->curly > 0 || q->round > 0)
   && strcmp(q->txt, mycur->txt) != 0)
   { q = q->prv;
   }
   if (!q
   || (q->curly <= 0 && q->round <= 0))
   { q = 0;
  } }
  if (!q)
  { mycur = mycur->nxt;
   continue;
  }
  if (verbose > 1)
  { do_lock(cid, 16);
   fprintf((stderr), "%d: %s:%d: %s likely declared here (level %d::%d)\n",
    cid, q->fnm, q->lnr, mycur->txt, q->curly, q->round);
   do_unlock(cid, 16);
  }
  if (q->mset[0] & SeenDecl)
  { mycur = mycur->nxt;
   continue;
  }
  q->mset[0] |= SeenDecl;
  if (q->curly == 0)
  { if (q->round != 1)
   { if (verbose>1)
    { do_lock(cid, 17);
     fprintf((stderr), "%d: %s:%d: '%s' untracked global (declared at %s:%d)\n",
      cid, mycur->fnm, mycur->lnr, mycur->txt, q->fnm, q->lnr);
     do_unlock(cid, 17);
    }
    mycur = mycur->nxt;
    continue;
   }
   q = move_to(q, "{");
  } else
  { Prim *r = q;
   while (q->curly == r->curly)
   { q = q->prv;
  } }
  if (!q)
  { mycur = mycur->nxt;
   continue;
  }
  if (0)
  { do_lock(cid, 18);
   fprintf((stderr), "%d: check_var %s:%d '%s' level %d <<%d %d>>\n",
    cid, mycur->fnm, mycur->lnr, mycur->txt, q->nxt->curly,
    mycur->seq, q->nxt->seq);
   do_unlock(cid, 18);
  }
  check_var(mycur, q->nxt, cid);
  mycur = mycur->nxt;
 }
}
static void *
check_scope_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 check_scope_range(from, upto, *i);
 return ((void*)0);
}
static void
check_scope(void)
{
 run_threads(check_scope_run);
}
static void
prop_calls_range(Prim *from, Prim *upto, int cid)
{ Prim *mycur;
 mycur = from;
 while (mycur && mycur->seq <= upto->seq)
 { if (mycur->mark != 0
  && mycur->round > 0
  && mycur->curly > 0)
  { search_calls(mycur, cid);
  }
  mycur = mycur->nxt;
 }
}
static void *
prop_calls_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 prop_calls_range(from, upto, *i);
 return ((void*)0);
}
static void
prop_calls(void)
{
 run_threads(prop_calls_run);
}
static void
prop_params_range(Prim *from, Prim *upto, int cid)
{ Prim *mycur = from;
 Prim *q;
 int cnt = 0;
 while (mycur && mycur->seq <= upto->seq)
 { if (mycur->mset[2])
  { q = mycur;
   cnt += is_param_tainted(mycur, setlimit, cid);
   mycur = q;
   search_returns(mycur, cid);
  }
  mycur = mycur->nxt;
 }
 tokrange[cid]->param = cnt;
}
static void *
prop_params_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 prop_params_range(from, upto, *i);
 return ((void*)0);
}
static int
prop_params(void)
{ int cnt;
 cnt = run_threads(prop_params_run);
 return cnt;
}
static void
prop_returns_range(Prim *from, Prim *upto, int cid)
{ Prim *mycur, *r;
 int cnt = 0;
 for (mycur = from; mycur && mycur->seq <= upto->seq; mycur = mycur->nxt)
 { if (strcmp(mycur->txt, "(") == 0
  && mycur->curly > 0
  && mycur->prv
  && strcmp(mycur->prv->typ, "ident") == 0
  && is_return_tainted(mycur->prv->txt, cid))
  {
   r = mycur->prv->prv;
   if (strchr(r->txt, '=') != ((void*)0))
   { r = r->prv;
    if (strcmp(r->txt, "]") == 0
    && r->jmp)
    { r = r->jmp->prv;
    }
    if (r
    && strcmp(r->typ, "ident") == 0
    && r->mark == 0)
    { r->mark |= PropViaFct;
     if (verbose)
     { show_bindings("iterate", r, mycur->prv, cid);
     }
     if (!r->bound)
     { r->bound = mycur->prv;
     }
     cnt++;
 } } } }
 tokrange[cid]->param = cnt;
}
static void *
prop_returns_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 prop_returns_range(from, upto, *i);
 return ((void*)0);
}
static int
prop_returns(void)
{ int cnt;
 cnt = run_threads(prop_returns_run);
 return cnt;
}
static int
prop_iterate(void)
{ int cnt;
        prop_calls();
 cnt = prop_params();
 cnt += prop_returns();
 if (verbose)
 { fprintf((stderr), "prop_iterate (%d) returns %d\n", PropViaFct, cnt);
 }
 return cnt;
}
static int
to_ignore(const char *s)
{ ConfigDefs *x;
 if (!s)
 { return 1;
 }
 for (x = configged[IGNORE]; x; x = x->nxt)
 { if (strcmp(x->nm, s) == 0)
  { return 1;
 } }
 return 0;
}
static int
handle_targets(Prim *q)
{ ConfigDefs *x;
 Prim *p, *r;
 int cnt = 0;
 if (q)
 for (x = configged[TARGETS]; x; x = x->nxt)
 { if (strcmp(x->nm, q->txt) != 0)
  { continue;
  }
  p = start_args(q);
  r = p->jmp;
  p = pick_arg(p, r, x->from);
  if (p->mark & (ExternalSource | DerivedFromExternal))
  { if (verbose
   || !no_display
   || !no_match)
   { cnt++;
    warnings++;
    if (json_format)
    { sprintf(json_msg, "contents of '%s' in fopen() possibly tainted",
      p->txt);
     json_match("", "find_taint", json_msg, p, 0, first_e);
     first_e = 0;
    } else
    { printf(" %3d: %s:%d: warning: ", warnings, p->fnm, p->lnr);
     printf("contents of '%s' in fopen() possibly tainted", p->txt);
     what_mark((stdout), ": ", p->mark);
     printf("\n");
   } }
   nfopen++;
 } }
 return cnt;
}
static void
percent_n_check(const char *a, Prim *q, int nr_commas)
{ Prim *w;
 char *qtr;
 int nr;
 int correction=0;
 w = q->nxt;
 w = w->nxt;
 if (strcmp(w->typ, "ident") == 0)
 { w = w->nxt;
  w = w->nxt;
  correction = 1;
 }
 if (strcmp(q->txt, "snprintf") == 0)
 { correction = 2;
  while (strcmp(w->txt, ",") != 0)
  { w = w->nxt;
  }
  w = w->nxt;
 }
 for (qtr = w->txt, nr = 1; ; qtr++, nr++)
 { while (*qtr != '\0' && *qtr != '%')
  { qtr++;
  }
  if (*qtr == '\0'
  || *(qtr+1) == '\0')
  { break;
  }
  qtr++;
  switch (*qtr) {
  case 'n':
   if (0)
   { fprintf((stderr), "%d\tsaw %%n, nr %d nr_commas %d correction %d (%s)\n",
     q->lnr, nr, nr_commas, correction, a);
   }
   if (nr == nr_commas - correction)
   { warnings++;
    if (json_format)
    { sprintf(json_msg, "%s() uses '%%n' with corruptable arg '%s'",
      q->txt, a);
     json_match("", "find_taint", json_msg, q, 0, first_e);
     first_e = 0;
    } else
    { printf(" %3d: %s:%d: warning: %s() ",
      warnings, q->fnm, q->lnr, q->txt);
     printf("uses '%%n' with corruptable arg '%s'\n",
      a);
   } }
   break;
  case '%':
   nr--;
   break;
  default:
   break;
 } }
}
static Prim *
find_format_str(Prim *q, Prim *r)
{
 while (q
 && q->seq < r->seq
 && strcmp(q->typ, "str") != 0)
 { q = q->nxt;
 }
 if (!q
 || strcmp(q->typ, "str") != 0
 || strstr(q->txt, "%s") == ((void*)0))
 { return ((void*)0);
 }
 return q;
}
static int
propagate_mark(Prim *into, Prim *from)
{ int cnt = 0;
 int delta = 0;
 int m = 0;
 if (!from || !into)
 { return 0;
 }
 if (from->mark & (ExternalSource | DerivedFromExternal))
 { m |= DerivedFromExternal;
  delta++;
 }
 if (from->mark & (UseOfTaint | DerivedFromTaint))
 { m |= DerivedFromTaint;
  delta++;
 }
 if (from->mark & PropViaFct)
 { m |= PropViaFct;
  delta++;
 }
 if (from->mark & CorruptableSource)
 { m |= CorruptableSource;
  delta++;
 }
 if (delta)
 { cnt++;
  into->mark |= m;
  if (verbose > 1)
  { fprintf((stderr), "%s:%d: marked propagator arg '%s' (+%d)\n",
    into->fnm, into->lnr, into->txt, m);
  }
 } else if (from->mark)
 { fprintf((stderr), "%s:%d: propagate: '%s' unhandled case (%d)\n",
   from->fnm, from->lnr, from->txt, from->mark);
 }
 return cnt;
}
static int
propagate_str_args(Prim *q, Prim *r, Prim *t, int rev)
{ char *s = q->txt;
 int cnt = 0;
 do { q = q->nxt;
 } while (q && strcmp(q->typ, "ident") != 0 && q->seq < r->seq);
 while (q && q->seq < r->seq && (s = strchr(s, '%')) != 0)
 { s++;
  switch (*s) {
  case '%':
   s++;
   break;
  case 's':
   if (rev)
   { cnt += propagate_mark(q, t);
   } else
   { cnt += propagate_mark(t, q);
   }
  default:
   q = next_arg(q, r);
   break;
 } }
 return cnt;
}
static int
handle_propagators(Prim *p)
{ ConfigDefs *x;
 Prim *q, *r, *from, *into;
 int cnt = 0;
 if (!p)
 { return 0;
 }
 for (x = configged[PROPAGATORS]; x; x = x->nxt)
 { if (strcmp(p->txt, x->nm) == 0)
  { q = start_args(p);
   r = q->jmp;
   if (strcmp(p->txt, "sscanf") == 0)
   { from = pick_arg(q, r, 1);
    q = find_format_str(q, r);
    if (q)
    { cnt += propagate_str_args(q, r, from, 1);
    }
   } else if (strcmp(p->txt, "sprintf") == 0
   || strcmp(p->txt, "snprintf") == 0)
   { into = pick_arg(q, r, 1);
    q = find_format_str(q, r);
    if (q)
    { cnt += propagate_str_args(q, r, into, 0);
    }
   } else
   { from = pick_arg(q, r, x->from);
    into = pick_arg(q, r, x->into);
    cnt += propagate_mark(into, from);
 } } }
 return cnt;
}
static void
check_uses(const int v)
{ Prim *q;
 int cnt = 0;
 int nr_commas;
 for (cur = prim; cur; cur = cur->nxt)
 {
  if (cur->round == 0
  || cur->mark == 0
  || (cur->mark & v))
  { continue;
  }
  if (verbose > 1)
  { fprintf((stderr), "%s:%d: Check Uses, mark %d, txt %s round: %d\n",
    cur->fnm, cur->lnr, v, cur->txt, cur->round);
  }
  q = cur;
  nr_commas = 0;
  while (q->round >= cur->round)
  { if (q->round == cur->round
   && strcmp(q->txt, ",") == 0)
   { nr_commas++;
   }
   q = q->prv;
  }
  q = q->prv;
  if (verbose > 1)
  { fprintf((stderr), "\t\tfctname? '%s' round %d nrcommas %d (v=%d cm %d)\n",
    q->txt, q->round, nr_commas, v, cur->mark);
  }
  if (to_ignore(q->txt))
  { continue;
  }
  cnt += handle_targets(q);
  cnt += handle_propagators(q);
  if (strstr(q->txt, "printf") != ((void*)0))
  {
   percent_n_check(cur->txt, q, nr_commas);
 } }
 if (verbose)
 { fprintf((stderr), "%d of the potential targets used in suspicious calls (+%d)\n",
   cnt, v);
 }
}
static int
find_taintable(void)
{ Prim *q, *r;
 int cnt = 0;
 for (cur = prim; cur; cur = cur?cur->nxt:0)
 {
  if (cur->curly > 0
  && ((strcmp(cobra_txt(), "struct") == 0)
  || (strcmp(cobra_txt(), "union") == 0)))
  {
   while (!(strcmp(cobra_txt(), "{") == 0) && cobra_nxt())
   { if ((strcmp(cobra_txt(), ";") == 0))
    { break;
   } }
   if (!cur)
   { break;
   }
   if (!(strcmp(cobra_txt(), ";") == 0) && cur->jmp)
   { cur = cur->jmp;
   }
   continue;
  }
  if ((strcmp(cobra_txt(), "static") == 0))
  { if (!cobra_nxt())
   { break;
   }
   continue;
  }
  if ((strcmp(cobra_txt(), "alloca") == 0))
  { q = cur;
   cur = cur->prv;
   while (!(strcmp(cobra_txt(), "=") == 0)
   && !(strcmp(cobra_txt(), ";") == 0)
   && !(strcmp(cobra_typ(), "ident") == 0)
   && cur->curly > 0)
   { cur = cur->prv;
   }
   if (!(strcmp(cobra_txt(), "=") == 0))
   { cur = q;
    continue;
   }
   cur = cur->prv;
   if (!(strcmp(cobra_typ(), "ident") == 0))
   { cur = q;
    continue;
   }
   cur->mark |= Alloca;
   cnt++;
   if (verbose > 1)
   { fprintf((stderr), "possibly taintable (alloca): %s:%d: %s\n",
     cur->fnm, cur->lnr, cur->txt);
   }
   cur = q;
   continue;
  }
  if ((strcmp(cobra_typ(), "type") == 0)
  && cur->curly > 0
  && cur->round == 0)
  { q = cur;
__zibra_label("findmore");
   while (!(strcmp(cobra_typ(), "ident") == 0)
   && !(strcmp(cobra_txt(), ";") == 0)
   && cur->curly == q->curly)
   { if ((strcmp(cobra_txt(), "=") == 0))
    { while (!(strcmp(cobra_txt(), ",") == 0) && !(strcmp(cobra_txt(), ";") == 0))
     { cur = cur->nxt;
     }
     if ((strcmp(cobra_txt(), ";") == 0))
     { break;
    } }
    cur = cur->nxt;
   }
   if ((strcmp(cobra_typ(), "ident") == 0)
   && cur->round == 0
   && cur->curly == q->curly)
   { r = cur;
    cur = cur->nxt;
    if ((strcmp(cobra_txt(), "[") == 0))
    { r->mark |= Target;
     if (verbose > 1)
     { fprintf((stderr), "possibly taintable: %s:%d: %s\n",
       r->fnm, r->lnr, r->txt);
     }
     cnt++;
    }
    __zibra_goto("findmore");
   }
   cur = q;
 } }
 if (verbose && cnt > 0)
 { fprintf((stderr), "found %d potentially taintable sources (marked with %d)\n",
   cnt, Target);
 }
 return cnt;
}
static char *
multi_line_from_file(FILE *fd, int cid)
{ char *buf;
 char f[2];
 int c, n = 0;
 fseek(fd, 0L, 0);
 while ((c = fgetc(fd)) != (-1))
 { n++;
  if (c == '\n' || c == '\r')
  { n += 3;
 } }
 if (!n)
 { return " ";
 }
 n += strlen(json_msg) + 5;
 buf = (char *) hmalloc(n * sizeof(char), cid, 12);
 if (!buf)
 { return " ";
 }
 f[1] = '\0';
 fseek(fd, 0L, 0);
 strcpy(buf, json_msg);
 strcat(buf, "<nl>");
 while ((c = fgetc(fd)) != (-1))
 { if (c == '\n' || c == '\r')
  { strcat(buf, "<nl>");
  } else
  { f[0] = c;
   strcat(buf, f);
 } }
 return buf;
}
static void
error_overflow(void)
{
 fprintf((stderr), "%s:%d: find_taint: internal error, nbuf too small\n",
  cur->fnm, cur->lnr);
}
static int
find_taints(void)
{ Prim *q, *r, *s;
 int cnt = 0;
 for (cur = prim; cur; cur = cur->nxt)
 { if (cur->mark)
  { q = cur;
   if (strcmp(q->prv->txt, ".") == 0
   || strcmp(q->prv->txt, "->") == 0)
   { continue;
   }
   cur = cur->nxt;
   while (cur->curly > 0)
   { if (!(strcmp(cobra_txt(), q->txt) == 0)
    || strcmp(cur->prv->txt, ".") == 0
    || strcmp(cur->prv->txt, "->") == 0)
    { cur = cur->nxt;
     continue;
    }
    if (!(cur->mark & UseOfTaint))
    { if (cur->mset[3])
     { char lbuf[2048];
      int len = 0, noprint = 1;
      sprintf(lbuf, " %3d: %s:%d: '%s' in ", ++warnings,
       cur->fnm, cur->lnr, cur->txt);
      r = cur;
      while (r->round > 0 && r->round == cur->round)
      { r = r->prv;
      }
      r = r->prv;
      r = r->prv;
      len = strlen(lbuf);
      do { r = r->nxt;
       if (len + strlen(r->txt) + 1 < sizeof(lbuf))
       { strcat(lbuf, r->txt);
       }
       if (strcmp(r->txt, "gets") == 0)
       { ngets_bad++;
        if (verbose || !no_display || !no_match)
        { noprint = 0;
       } }
      } while (r->seq != cur->nxt->seq);
      if (noprint == 0)
      { if (!banner && !json_format)
       { printf("=== Potentially dangerous assignments:\n");
        banner = 1;
       }
       if (json_format)
       { char nbuf[4096];
        sprintf(nbuf, "potentially dangerous: %s", lbuf);
        if (r->txt[0] == ','
        || r->txt[0] == '[')
        { strcat(nbuf, "... ");
        }
        if (json_plus)
        { FILE *fd;
         fd = tmpfile();
         if (fd)
         { char *str;
          add_details(fd, cur, 1, cur, 3);
          str = multi_line_from_file(fd, 0);
          fclose(fd);
          if (strlen(nbuf)+strlen(str)+1 < sizeof(nbuf))
          { strcat(nbuf, str);
          } else
          { error_overflow();
        } } }
        json_match("", "find_taint", nbuf, cur, 0, first_e);
        first_e = 0;
       } else
       { printf("%s", lbuf);
        if (r->txt[0] == ','
        || r->txt[0] == '[')
        { printf("...");
        }
        cur->mset[1] |= UseOfTaint;
        cur->mbnd[1] = cur->bound;
        add_details((stdout), cur, 1, cur, 3);
       }
      } else
      { warnings--;
      }
      cur->mark |= UseOfTaint;
      break;
     }
     cur->mark |= UseOfTaint;
     if (verbose)
     { show_bindings("find_taints1", cur, q, 0);
     }
     if (!cur->bound)
     { cur->bound = q;
     }
    } else
    { break;
    }
    if (verbose > 1)
    { fprintf((stderr), "%s:%d: marked place where %s is used (+%d -> %d [%d::%d])\n",
      cur->fnm, cur->lnr, q->txt, UseOfTaint,
      cur->mark, cur->mset[1], cur->mset[3]);
    }
    r = cur->prv;
    s = cur->nxt;
    if (strcmp(s->txt, "[") == 0
    || strchr(s->txt, (int) '=') != 0)
    { cur = cur->nxt;
     continue;
    }
    if (strcmp(r->txt, "&") == 0)
    { r = r->prv;
    }
    if (strcmp(r->txt, "=") == 0)
    { r = r->prv;
     if (strcmp(r->txt, "]") == 0)
     { r = r->jmp;
      r = r?r->prv:r;
     }
     if (strcmp(r->typ, "ident") == 0
     && !(r->mark & DerivedFromTaint))
     { r->mark |= DerivedFromTaint;
      if (verbose)
      { show_bindings("find_taints2", r, q, 0);
      }
      if (!r->bound)
      { r->bound = q;
      }
      cnt++;
      if (verbose > 1)
      { fprintf((stderr), "%s:%d '%s' tainted by asignment from taintable '%s'\n",
        r->fnm, r->lnr, r->txt, s->prv->txt);
    } } }
    cur = cur->nxt;
   }
   cur = q;
 } }
 if (verbose && cnt > 0)
 { fprintf((stderr), "found %d propagated marks (%d)\n", cnt, UseOfTaint);
 }
 return cnt;
}
static void
add_markings(FILE *fd, Prim *q, const int a, const int b)
{ int none = 1;
 Prim *p;
 fprintf(fd, " %3d: %s:%d: in call to '%s'",
  warnings, cur->fnm, cur->lnr, cur->txt);
 fprintf(fd, " marked arguments:");
 for (p = q->nxt; p && p->round > cur->round; p = p->nxt)
 { if (strcmp(p->txt, ",") == 0)
  { continue;
  }
  if (p->mset[a] + p->mset[b] == 0)
  { continue;
  }
  if (none)
  { fprintf(fd, "\n");
   none = 0;
  }
  fprintf(fd, "\t%s", p->txt);
  add_details(fd, p, a, p, b);
 }
 if (none)
 { fprintf(fd, "\n");
 }
}
static void
issue_warning(Prim *q, const int a, const int b, const int cid)
{ FILE *fd = ((void*)0);
 char *str = json_msg;
 warnings++;
 if (json_format)
 { sprintf(json_msg, "potentially dangerous asgn in call to '%s'", cur->txt);
  if (json_plus)
  {
   fd = tmpfile();
   if (fd)
   { add_markings(fd, q, a, b);
    str = multi_line_from_file(fd, cid);
    fclose(fd);
  } }
  json_match("", "find_taint", str, cur, 0, first_e);
  first_e = 0;
 } else
 { if (!banner)
  { printf("=== Potentially dangerous assignments:\n");
   banner = 1;
  }
  add_markings((stdout), q, a, b);
 }
}
static void
check_contamination(const int a, const int b, const int cid)
{ Prim *p, *q;
 int cnt, nrcommas, nrdots, level;
 for (cur = prim; cur; cur = cur->nxt)
 { if (strcmp(cur->typ, "ident") != 0)
  { continue;
  }
  if (!is_propagator(cur->txt)
  || strcmp(cur->txt, "sscanf") == 0)
  { continue;
  }
  p = q = move_to(cur, "(");
  cnt = nrcommas = nrdots = 0;
  level = (p && p->nxt)?p->nxt->round:0;
  if (!p)
  { continue;
  }
  do {
   p = p->nxt;
   if (strcmp(p->txt, ",") == 0)
   { nrdots = 0;
    nrcommas++;
   } else if (strcmp(p->txt, ".") == 0
          || strcmp(p->txt, "->") == 0)
   { nrdots++;
   } else if (nrdots == 0 && p->bracket == 0 && p->round == level)
   { if (p->mset[a] != 0 && nrcommas == 0)
    { cnt |= 1;
    }
    if (p->mset[b] != 0 && nrcommas != 0)
    {
     if (strstr(cur->txt, "printf") != ((void*)0)
     || nrcommas == 1)
     { cnt |= 2;
   } } }
  } while (cnt < 3 && p && p->nxt && p->round > cur->round);
  if (cnt == 3)
  { issue_warning(q, a, b, cid);
  }
 }
}
static void
usage(void)
{
 if (strncmp(backend, "help", strlen("help")) != 0)
 { fprintf((stderr), "find_taint: unrecognized argument '%s'\n", backend);
 }
 fprintf((stderr), "valid options are:\n");
 fprintf((stderr), "	--json          generate the basic results in json format (has less detail)\n");
 fprintf((stderr), "	--json+         like --json, but includes more detail\n");
 fprintf((stderr), "	--sanity        start with a check for missing links in the input token-stream\n");
 fprintf((stderr), "	--sequential    disable parallel processing in backend (overruling -N settings)\n");
 fprintf((stderr), "	--limitN        with N a number, limit distance from fct call to fct def to Nk tokens\n");
 fprintf((stderr), "	--cfg=file      with file the name of a new configs file (in configs dir, or full path)\n");
 fprintf((stderr), "	--help          print this message\n");
 fprintf((stderr), "	--exit          immediately exit after startup phase in front end is completed\n");
 fprintf((stderr), "all diagnostic and error output is written to stderr (also when json format is used)\n");
 exit(1);
}
static void
sanity_check(void)
{ int B[6] = { 0, 0, 0 };
 int L[6] = { 0, 0, 0 };
 int cnt = 0;
 int i;
 for (cur = prim; cur; cur = cur?cur->nxt:0)
 { cnt++;
  for (i = 0; i < 6; i++)
  { if (strcmp(cur->txt, t_links[i]) == 0)
   { if (cur->jmp == 0)
    { B[i]++;
     if (i==5)
     { fprintf((stderr), "missing link on '%s': %s:%d\n",
       t_links[i], cur->fnm, cur->lnr);
     }
    } else if (strcmp(cur->fnm, cur->jmp->fnm) != 0)
    { L[i]++;
     fprintf((stderr), "cross-file link on '%s': %s:%d -> %s:%d (seq: %d -> %d\n",
      t_links[i],
      cur->fnm, cur->lnr,
      cur->jmp->fnm, cur->jmp->lnr,
      cur->seq, cur->jmp->seq);
 } } } }
 fprintf((stderr), "%d tokens\n", cnt);
 fprintf((stderr), "tokens without link:\n");
 for (i = 0; i < 6; i++)
 { fprintf((stderr), "\t'%s'=%d", t_links[i], B[i]);
 }
 fprintf((stderr), "\ncross-file links:\n");
 for (i = 0; i < 6; i++)
 { fprintf((stderr), "\t'%s'=%d", t_links[i], L[i]);
 }
 fprintf((stderr), "\n");
}
static void
handle_args(void)
{ FILE *fd;
 char *arg;
 char *s = backend;
 track_fd = (stdout);
 while (strlen(s) > 0)
 { if (strncmp(s, "limit", 5) == 0)
  { arg = &s[5];
   if ((0 ? isdigit((int) *arg) : ((unsigned)((int) *arg)-'0') < 10))
   { setlimit = atoi(arg);
    fprintf((stderr), "limiting distance from fct call to fct def to %d,000 tokens\n",
     setlimit);
    while (*s != ' ' && *s != '\0')
    { s++;
    }
   } else
   { usage();
   }
  } else if (strncmp(s, "sequential ", strlen("sequential ")) == 0)
  { Ncore = 1;
   fprintf((stderr), "disabled parallel processing in backend\n");
   s += strlen("sequential ");
  } else if (strncmp(s, "sanity ", strlen("sanity ")) == 0)
  { sanity_check();
   s += strlen("sanity ");
  } else if (strncmp(s, "json", 4) == 0)
  { json_format = 1;
   if (s[4] == '+')
   { json_plus = 1;
    s++;
   }
   s += 5;
  } else if (strncmp(s, "cfg=", 4) == 0)
  { arg = strchr(s, ' ');
   if (!arg)
   { usage();
   }
   *arg = '\0';
   Cfg = &s[4];
   if ((fd = fopen(Cfg, "r")) == ((void*)0))
   { fprintf((stderr), "find_taint: no such file '%s'\n",
     Cfg);
    exit(1);
   }
   fclose(fd);
   s = arg;
   s++;
  } else if (strncmp(s, "exit ", 5) == 0)
  { exit(0);
  } else
  { usage();
 } }
}
static int
phase_zero(void)
{
 if (json_format)
 { printf("[\n");
 }
 set_multi();
 ini_timers();
 if (!taint_configs())
 { if (json_format)
  { printf("\n]\n");
  }
  return 0;
 }
 mark_fcts();
 save_set(2);
 return 1;
}
static int
phase_one(void)
{ int cnt = 0, any = 0;
 if (verbose > 1)
 { fprintf((stderr), "\n=====Phase1 -- mark external sources\n");
 }
 cnt = find_sources();
 if (!cnt)
 { fprintf((stderr), "find_taint: no sources of external input found\n");
  if (!p_debug)
  { return 0;
  } else
  { fprintf((stderr), "find_taint: debug mode, continuing scan anyway\n");
 } }
 while (cnt)
 { cnt = pre_scope();
  check_scope();
  cnt += prop_iterate();
  any += cnt;
 }
 check_uses(VulnerableTarget);
 return any;
}
static int
phase_two(void)
{ int cnt = 0;
 if (verbose > 1)
 { fprintf((stderr), "\n=====Phase2 -- mark taintable targets\n");
 }
 if (!find_taintable())
 { fprintf((stderr), "find_taint: no taintable targets found\n");
  return 0;
 }
 cnt = find_taints();
 reset_tables();
 while (prop_iterate() != 0)
 { cnt++;
 }
 check_uses(CorruptableSource);
 return cnt+1;
}
static void
phase_three(const int cid)
{
 if (verbose > 1)
 { fprintf((stderr), "\n=====Phase3 -- check overlap\n");
 }
 check_contamination(1, 3, cid);
 if (verbose || !no_display || !no_match)
 { warnings -= (ngets + nfopen + ngets_bad);
 }
 if (ngets)
 { fprintf((stderr), "%3d calls to gets() noted, %d writing to taintable objects\n", ngets, ngets_bad);
 }
 if (nfopen)
 { fprintf((stderr), "%3d uses of potentially tainted arguments in calls to fopen()\n", nfopen);
 }
 if (warnings)
 { fprintf((stderr), "%3d %staint warnings\n", warnings, (ngets+nfopen>0)?"other ":"");
  fprintf((stderr), "%3d total warnings\n", warnings+ngets+nfopen+ngets_bad);
 }
}
void
show_bindings(const char *s, const Prim *a, const Prim *b, int cid)
{
 do_lock(cid, 12);
 if (a)
 { fprintf((stderr), "Bind <%s>\t%s:%d: %s (%d)\tto ", s,
   a->fnm, a->lnr, a->txt, a->mark);
 }
 if (b)
 { fprintf((stderr), "%s:%d: %s ::",
   b->fnm, b->lnr, b->txt);
  what_mark((stderr), " ", b->mark);
  fprintf((stderr), "\n");
 } else
 { fprintf((stderr), "--\n");
 }
 if (a
 && a->bound
 && a->bound != b)
 { fprintf((stderr), "\t\t[already bound to %s:%d: %s]\n",
   a->bound->fnm, a->bound->lnr, a->bound->txt);
 }
 do_unlock(cid, 12);
}
void
cobra_main(void)
{
 handle_args();
 if (!phase_zero())
 { return;
 }
 if (!phase_one() && !ngets)
 { if (json_format)
  { printf("\n]\n");
  }
  return;
 }
 save_set(3);
 if (!phase_two())
 { fprintf((stderr), "find_taint: no vulnerable targets found\n");
  if (json_format)
  { printf("\n]\n");
  }
  return;
 }
 save_set(1);
 phase_three(0);
 if (json_format)
 { printf("\n]\n");
 }
}
