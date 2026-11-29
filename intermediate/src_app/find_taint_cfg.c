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

static ConfigMap configmap[] = {
 { "Taint Sources", TAINTSOURCES },
 { "Importers", IMPORTERS },
 { "Propagators", PROPAGATORS },
 { "Ignore", IGNORE },
 { "Targets", TARGETS },
 { 0, 0 }
};
ConfigDefs *configged[NONE];
static int
flag_problems(void)
{ int i;
 ConfigDefs *x, *y;
 for (i = 0; i < NONE; i++)
 for (x = configged[i]; x; x = x->nxt)
 for (y = x->nxt; y; y = y->nxt)
 { if (strcmp(x->nm, y->nm) == 0)
  { fprintf((stderr), "duplicate entry '%s' under %s\n",
    x->nm,
    configmap[i].heading);
   return 0;
 } }
 return 1;
}
static void
show_configs(FILE *fd)
{ ConfigDefs *x;
 int i;
 fprintf(fd, "taint_config: configuration data read:\n");
 fprintf(fd, "#  propagators format:\n");
 fprintf(fd, "#	fct_name\tsource\tdest\n");
 fprintf(fd, "#  importers format:\n");
 fprintf(fd, "#	fct_name\tsource of tainted data\n");
 fprintf(fd, "#  targets format:\n");
 fprintf(fd, "#	fct_name\tvulnerable arg\n");
 for (i = 0; i < NONE; i++)
 { fprintf(fd, "%s\n", configmap[i].heading);
  for (x = configged[i]; x; x = x->nxt)
  { fprintf(fd, "\t%s", x->nm);
   if (x->from)
   { fprintf(fd, "\t%d", x->from);
    if (x->into)
    { fprintf(fd, "\t%d", x->into);
   } }
   fprintf(fd, "\n");
 } }
}
static ConfigDefs *
new_config(const char *nm, int curtype, int from, int into)
{ ConfigDefs *x;
 x = (ConfigDefs *) emalloc(sizeof(ConfigDefs), 14);
 x->nm = (char *) emalloc(strlen(nm)+1, 15);
 strcpy(x->nm, nm);
 x->from = from;
 x->into = into;
 x->nxt = configged[curtype];
 configged[curtype] = x;
 if (verbose)
 { fprintf((stderr), "'%s' add '%s'\n", configmap[curtype].heading, nm);
 }
 return x;
}
static void
markit(Prim *q, int m)
{
 q->mark |= ExternalSource;
 if (verbose > 1)
 { fprintf((stderr), "%s:%d: marked gets arg '%s' (+%d)\n",
   q->fnm, q->lnr, q->txt, m);
 }
}
static int
mark_str_args(Prim *q, Prim *r, int m)
{ char *s = q->txt;
 int cnt = 0;
 do { q = q->nxt;
 } while (q && strcmp(q->typ, "ident") != 0 && q->seq < r->seq);
 while (q && q->seq < r->seq && (s = strchr(s, '%')) != 0)
 { s++;
  switch (*(++s)) {
  case '%':
   s++;
   break;
  case 's':
   q->mark |= m;
   cnt++;
   if (verbose > 1)
   { fprintf((stderr), "%s:%d: marked scanf arg '%s' (+%d)\n",
     q->fnm, q->lnr, q->txt, m);
   }
  default:
   q = next_arg(q, r);
   break;
 } }
 return cnt;
}
static int
in_context(Prim *p, const char *f)
{
 if (!f)
 { return 1;
 }
 if (p->curly > 0)
 { while (p && p->curly > 0)
  { p = p->prv;
  }
  while (p && p->txt[0] != ')')
  { p = p->prv;
  }
  if (p && p->jmp)
  { p = p->jmp;
   p = p->prv;
   if (strcmp(p->txt, f) == 0)
   { return 1;
 } } }
 return 0;
}
static char *
get_base(void)
{ char *p, *q;
 q = (char *) emalloc(
   strlen(C_BASE)
  -strlen("/rules")
  +strlen("/configs/taint_cfg.txt")+1, 16);
 strcpy(q, C_BASE);
 p = strstr(q, "/rules");
 if (!p)
 { fprintf((stderr), "could not locate rules directory\n");
  return ((void*)0);
 }
 *p = '\0';
 return q;
}
int
handle_taintsources(Prim *p)
{ ConfigDefs *x;
 int cnt = 0;
 if (!p)
 { return 0;
 }
 for (x = configged[TAINTSOURCES]; x; x = x->nxt)
 { if (strcmp(p->txt, x->nm) == 0
  && in_context(p, x->fct))
  { p->mark |= ExternalSource;
   cnt++;
   if (verbose > 1)
   { fprintf((stderr), "%s:%d: marked '%s' (+%d)\n",
     p->fnm, p->lnr, p->txt, ExternalSource);
   }
   continue;
 } }
 return cnt;
}
int
handle_importers(Prim *p)
{ ConfigDefs *x;
 Prim *q, *r;
 int cnt = 0;
 if (!p)
 { return 0;
 }
 for (x = configged[IMPORTERS]; x; x = x->nxt)
 {
  if (strcmp(p->txt, x->nm) == 0)
  { int n = x->from;
   q = p->nxt;
   if (q->txt[0] != '('
   || !q->jmp)
   { continue;
   }
   r = q->jmp;
   q = q->nxt;
   while (q && n > 1)
   { q = next_arg(q, r);
    n--;
   }
   if (!q
   || strcmp(q->typ, "ident") != 0)
   { continue;
   }
   if (strstr(p->txt, "scanf") != ((void*)0))
   {
    q = p->nxt;
    while (q
    && q->seq < r->seq
    && strcmp(q->typ, "str") != 0)
    { q = q->nxt;
    }
    if (!q
    || strcmp(q->typ, "str") != 0
    || strstr(q->txt, "%s") == ((void*)0))
    { continue;
    }
    cnt += mark_str_args(q, r, ExternalSource);
   } else
   { markit(q, ExternalSource);
    cnt++;
    if (strcmp(p->txt, "gets") == 0)
    { ngets++;
     if (verbose
     || !no_match
     || !no_display)
     { fprintf((stderr), " %3d: %s:%d: warning: unbounded call to gets()\n",
       ++warnings, p->fnm, p->lnr);
 } } } } }
 return cnt;
}
Prim *
start_args(Prim *p)
{
 if (!p)
 { return ((void*)0);
 }
 p = p->nxt;
 if (p->txt[0] != '('
 || !p->jmp)
 { return ((void*)0);
 }
 return p;
}
Prim *
pick_arg(Prim *p, Prim *r, int n)
{
 if (p)
 { p = p->nxt;
  while (p
  && p->seq < r->seq
  && strcmp(p->typ, "ident") != 0)
  { p = p->nxt;
  }
  while (p && n-- > 1)
  { p = next_arg(p, r);
 } }
 return p;
}
int
cfg_ignore(const char *s)
{ ConfigDefs *x;
 int h;
 for (h = 0; h < NONE; h++)
 for (x = configged[h]; x; x = x->nxt)
 { if (strcmp(x->nm, s) == 0)
  { return 1;
 } }
 return 0;
}
Prim *
next_arg(Prim *p, const Prim *upto)
{
 while (p
 && p->txt[0] != ','
 && p->seq < upto->seq)
 { p = p->nxt;
 }
 while (p
 && strcmp(p->typ, "ident") != 0
 && p->seq < upto->seq)
 { p = p->nxt;
 }
 if (!p
 || p->seq >= upto->seq)
 { return ((void*)0);
 }
 return p;
}
int
is_propagator(const char *s)
{ ConfigDefs *x;
 if (s)
 for (x = configged[PROPAGATORS]; x; x = x->nxt)
 { if (strcmp(s, x->nm) == 0)
  { return 1;
 } }
 return 0;
}
int
taint_configs(void)
{ FILE *fd;
 char buf[512];
 char nm[512];
 char opt_fct[512];
 int curtype = 0;
 int i, from, into;
 char *p, *q;
 ConfigDefs *x;
 if (!Cfg)
 { q = get_base();
  if (!q)
  { return 0;
  }
  strcat(q, "/configs/taint_cfg.txt");
 } else if (strchr(Cfg, '/'))
 { q = Cfg;
 } else
 { q = get_base();
  if (!q)
  { return 0;
  }
  strcat(q, "/");
  strcat(q, Cfg);
 }
 if ((fd = fopen(q, "r")) == ((void*)0))
 { fprintf((stderr), "taint_configs: no file '%s' found\n", q);
  return 0;
 }
 while (fgets(buf, sizeof(buf), fd))
 { if ((p = strchr(buf, '\n')) != ((void*)0))
  { *p = '\0';
  }
  for (i = 0; configmap[i].heading; i++)
  { if (strstr(buf, configmap[i].heading) != ((void*)0))
   { curtype = configmap[i].type;
    if (curtype < 0
    || curtype >= NONE)
    { fprintf((stderr), "config: bad header type %d\n",
      curtype);
     return 0;
    }
    break;
  } }
  if (buf[0] == '#')
  { continue;
  }
  if (curtype == TAINTSOURCES)
  { i = sscanf(buf, "%s %s", nm, opt_fct);
   from = into = 0;
   if (i < 1 || i > 2)
   { continue;
   }
   x = new_config(nm, curtype, from, into);
   if (i == 2)
   { x->fct = (char *) emalloc(strlen(opt_fct)+1, 17);
    strcpy(x->fct, opt_fct);
   }
  } else
  { i = sscanf(buf, "%s %d %d", nm, &from, &into);
   switch (i) {
   case 1:
    from = 0;
   case 2:
    into = 0;
   case 3:
    break;
   default:
    continue;
   }
   x = new_config(nm, curtype, from, into);
 } }
 fclose(fd);
 taint_init();
 if (verbose)
 { show_configs((stderr));
 }
 return flag_problems();
}
