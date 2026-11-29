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
FILE *track_fd;
static int N = 100;
static int GapLimit = 25;
static int Detail;
static int patches;
static int multiclones;
static int dup_cnt;
static int patch_cnt;
static int showonly;
static FILE *patch_a, *patch_b;
typedef struct CRef CRef;
struct CRef {
 Prim *from;
 Prim *upto;
 int cnt;
 char *fnm;
 CRef *nxt;
} *cref;
typedef struct RefList RefList;
struct RefList {
 Prim *r;
 RefList *nxt;
};
typedef struct Fragment Fragment;
static struct Fragment {
 int nr;
 unsigned long int remainder;
 RefList *reflist;
 Fragment *nxt;
} **frag;
static char **word;
static int maxnr;
static void
printseq(Prim *from, Prim *upto, char *tag)
{ int xn = -1;
 printf("%s%s:%d", tag, from->fnm, from->lnr);
 while (from->seq <= upto->seq)
 { if (from->lnr > xn && xn >= 0)
  { printf("\n%s%s:%d", tag, from->fnm, from->lnr);
  }
  xn = from->lnr;
  printf(" %s", from->txt);
  from = from->nxt;
 }
 printf("\n");
}
static void
extend_matches(void)
{ int cnt;
 Fragment *f;
 Prim *b, *g;
 uint64_t i;
 if (verbose)
 { fprintf((stderr), "Step 2\n");
 }
 for (i = 0; i < (1UL<<26); i++)
 { f = frag[i];
  if (f && f->nr > 0)
  {
   RefList *r;
   for (r = f->reflist->nxt; r; r = r->nxt)
   { b = f->reflist->r;
    g = r->r;
    cnt = N;
    while (strcmp(b->txt, g->txt) == 0)
    { g = g->nxt;
     b = b->nxt;
     cnt++;
    }
    g = g->prv;
    g->bound = b->prv;
    g->mark = cnt;
 } } }
}
static void
double_check(Prim *a, Prim *b, int cnt)
{ int n = 0;
 while (strcmp(a->txt, b->txt) == 0)
 { n++;
  a = a->nxt;
  b = b->nxt;
 }
 if (n < cnt)
 { printf("warning: %d <--> %d\n", n, cnt);
  exit(1);
 }
}
static void
show_gap(Prim *t, int n, const char *p1, const char *p2)
{ int m = 1;
 printf("%s %s:%d: ", p1, t->fnm, t->lnr);
 while (n > 1 && m++ < 6)
 { printf("%s ", t->txt);
  t = t->nxt;
  n--;
 }
 if (n > 1)
 { printf("...");
 }
 printf("%s", p2);
}
static void
count_ref(Prim *f, Prim *u)
{
 CRef *r, *r_prev = 0, *r_new;
 for (r = cref; r; r_prev = r, r = r->nxt)
 { if (r->from->seq == f->seq)
  { if (r->upto->seq == u->seq)
   { int cmp = strcmp(r->fnm, f->fnm);
    if (cmp == 0)
    { r->cnt++;
     return;
    } else if (cmp > 0)
    {
     break;
    }
   } else if (r->upto->seq > u->seq)
   {
    break;
   }
  } else if (r->from->seq > f->seq)
  {
   break;
  }
 }
 r_new = (CRef *) emalloc(sizeof(CRef), 8);
 r_new->from = f;
 r_new->upto = u;
 r_new->cnt = 1;
 r_new->fnm = f->fnm;
 if (r_prev == 0)
 { r_new->nxt = cref;
  cref = r_new;
 } else
 { r_new->nxt = r;
  r_prev->nxt = r_new;
 }
}
static void
report_multi(void)
{ CRef *r;
 int cnt = 0;
 for (r = cref; r; r = r->nxt)
 { if (r->cnt >= multiclones)
  { cnt++;
   if (showonly == 0 || showonly == cnt)
   { printf("%s:%d-%d (has %d duplicates)", r->fnm, r->from->lnr, r->upto->lnr, r->cnt);
    if (Detail)
    { Prim *t;
     int olnr = r->from->lnr;
     printf(":\n\t...");
     for (t = r->from; t->seq <= r->upto->seq; t = t->nxt)
     { while (olnr < t->lnr)
      { olnr++;
       printf("\n\t");
      }
      printf(" %s", t->txt);
    } }
    printf("\n");
 } } }
 printf("found %d multiclones\n", cnt);
}
static int
overlaps(int from1, int upto1, int from2, int upto2)
{
 return (from2 <= upto1 && upto2 >= from1);
}
static void
report_out(Prim *from1, Prim *upto1, Prim *from2, Prim *upto2)
{ static int cnt = 1;
 static Prim *last_from1, *last_upto1;
 static Prim *last_from2, *last_upto2;
 dup_cnt++;
 if (!patches)
 { if (multiclones)
  { count_ref(from1, upto1);
   count_ref(from2, upto2);
  } else
  { if (showonly == 0 || showonly == cnt)
   { printf("%d match of %d tokens %s:%d-%d <-> %s:%d-%d\n",
     cnt, upto2->mark,
     from1->fnm, from1->lnr, upto1->lnr,
     from2->fnm, from2->lnr, upto2->lnr);
    if (Detail)
    { printseq(from2, upto2, "<");
     printf("---\n");
     printseq(from1, upto1, ">");
     printf("\n");
   } }
   cnt++;
  }
 } else
 { if (last_from2
  && strcmp(from1->fnm, last_from1->fnm) == 0
  && strcmp(from2->fnm, last_from2->fnm) == 0
  && !overlaps(last_from1->seq, last_upto1->seq, from1->seq, upto1->seq)
  && !overlaps(last_from2->seq, last_upto2->seq, from2->seq, upto2->seq)
  && ((from2->seq > last_upto2->seq && from2->seq - last_upto2->seq < GapLimit)
   || (upto2->seq < last_from2->seq && last_from2->seq - upto2->seq < GapLimit))
  && ((from1->seq > last_upto1->seq && from1->seq - last_upto1->seq < GapLimit)
   || (upto1->seq < last_from1->seq && last_from1->seq - upto1->seq < GapLimit)))
  { patch_cnt++;
   if (showonly == 0 || showonly == patch_cnt)
   { printf("%d %s:%d-%d and %s:%d-%d differ in one location:\n",
     patch_cnt,
     from1->fnm, last_from1->lnr, upto1->lnr,
     from2->fnm, last_from2->lnr, upto2->lnr);
    show_gap(last_upto1->nxt, from1->seq - last_upto1->seq, " ", " <-> ");
    show_gap(last_upto2->nxt, from2->seq - last_upto2->seq, " ", "\n");
    if (Detail)
    { fprintf(patch_a, "echo \"\"; echo %d %s:%d...%d\n",
      patch_cnt, from1->fnm, last_from1->lnr, upto1->lnr);
     fprintf(patch_a, "lines %s %d %d | sed 's;^[><]* *[0-9]*;;' \n",
      from1->fnm, last_from1->lnr, upto1->lnr);
     fprintf(patch_b, "echo \"\"; echo %d %s:%d...%d\n",
      patch_cnt, from2->fnm, last_from2->lnr, upto2->lnr);
     fprintf(patch_b, "lines %s %d %d | sed 's;^[><]* *[0-9]*;;' \n",
      from2->fnm, last_from2->lnr, upto2->lnr);
  } } }
  last_from1 = from1; last_upto1 = upto1;
  last_from2 = from2; last_upto2 = upto2;
 }
 if (verbose)
 { double_check(from1, from2, upto2->mark);
 }
}
static void
report_matches(void)
{ int i;
 Prim *r, *p, *q;
 Prim *last_p = 0, *last_q = 0;
 if (verbose)
 { fprintf((stderr), "Step 3\n");
 }
 cur = prim;
 while (cobra_nxt())
 { if (cur->mark >= N)
  { r = cur->bound;
   i = cur->mark;
   p = cur;
   q = r;
   if (last_p)
   if (overlaps(q->seq, q->seq + i, p->seq, p->seq + i)
   || overlaps(last_p->seq, last_p->seq + N, p->seq, p->seq + N)
   || overlaps(last_q->seq, last_q->seq + N, q->seq, q->seq + N))
   { continue;
   }
   last_p = p;
   last_q = q;
   for ( ; i >= 0; i--)
   { p = p->prv;
    q = q->prv;
    if (strcmp(p->txt, q->txt) != 0)
    { p = p->nxt;
     q = q->nxt;
     cur->mark -= i;
     break;
   } }
   if (strcmp(p->fnm, cur->fnm) != 0
   || strcmp(q->fnm, r->fnm) != 0)
   { int nrt = 0;
    Prim *ptr = p;
    while (strcmp(ptr->fnm, cur->fnm) != 0 && ptr != cur)
    { ptr = ptr->nxt;
     nrt++;
    }
    ptr = cur->bound;
    if (nrt >= cur->mark / 2)
    { nrt = cur->mark;
     cur->mark = 0;
     while (strcmp(p->fnm, cur->fnm) != 0)
     { cur = cur->prv;
      r = r->prv;
      nrt--;
     }
    } else
    { nrt = cur->mark;
     cur->mark = 0;
     while (strcmp(p->fnm, cur->fnm) != 0)
     { p = p->nxt;
      q = q->nxt;
      nrt--;
    } }
    if (nrt < N)
    { continue;
    }
    cur->mark = nrt;
    cur->bound = ptr;
   }
   report_out(q, r, p, cur);
  }
 }
 if (multiclones)
 { report_multi();
 }
}
static void
setref(uint64_t val, Prim *r)
{ Fragment *f;
 uint64_t h, rem;
 h = val & (((1UL<<26))-1);
 rem = val >> 26;
 for (f = frag[h]; f; f = f->nxt)
 { if (f && f->remainder == rem)
  { RefList *z;
   z = (RefList *) emalloc(sizeof(RefList), 9);
   z->r = r;
   z->nxt = f->reflist;
   f->reflist = z;
   f->nr++;
   if (f->nr > maxnr)
   { maxnr = f->nr;
   }
   return;
 } }
 f = (Fragment *) emalloc(sizeof(Fragment), 10);
 f->reflist = (RefList *) emalloc(sizeof(RefList), 11);
 f->reflist->r = r;
 f->nr = 0;
 f->remainder = rem;
 f->nxt = frag[h];
 frag[h] = f;
}
static uint64_t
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
static uint64_t
hashword(int ix)
{ int j;
 uint64_t cumulative = 0;
    for (j = 0; j < N; j++)
 { cumulative = hash2_cum(word[ix], j);
  ix = (ix+N-1)%N;
 }
        return cumulative;
}
static void
handle_args(void)
{ char *s = backend;
 while (strlen(s) > 0)
 { if (strncmp(s, "Detail", 6) == 0)
  { Detail = 1;
   s += strlen("Detail");
  } else if (strncmp(s, "MinLength=", 10) == 0)
  { s += 10;
   N = atoi(s);
  } else if (strncmp(s, "GapLimit=", 9) == 0)
  { s += 9;
   GapLimit = atoi(s);
  } else if (strncmp(s, "verbose", 7) == 0)
  { s += 7;
   verbose++;
  } else if (strncmp(s, "Patches", 7) == 0)
  { s += 7;
   patches++;
  } else if (strncmp(s, "MultiClones=", 12) == 0)
  { s += 12;
   multiclones = atoi(s);
   if (multiclones <= 1)
   { fprintf((stderr), "usage: --MultiClones=n with n>=2\n");
    exit(1);
   }
  } else if (strncmp(s, "ShowOnly=", 9) == 0)
  { s += 9;
   showonly = atoi(s);
   Detail = 1;
  } else
  { if (strncmp(s, "help", strlen("help")) != 0)
   { fprintf((stderr), "duplicates: unrecognized argument '%s'\n", s);
   }
   fprintf((stderr), "usage: duplicates [--verbose] ");
   fprintf((stderr), "[--MinLength=%d] [--Detail] ", N);
   fprintf((stderr), "[--Patches] [--GapLimit=%d] ", GapLimit);
   fprintf((stderr), "[--ShowOnly=0] ");
   fprintf((stderr), "[--MultiClones=%d]\n", multiclones);
   exit(1);
  }
  while (*s != ' ' && *s != '\0')
  { s++;
  }
  while (*s == ' ')
  { s++;
  }
 }
 if (multiclones && patches)
 { patches = 0;
  fprintf((stderr), "error: cannot combine --MultiClones=%d and --Patches\n", multiclones);
  exit(1);
 }
}
static void
collect_matches(void)
{ int ix = 0;
 int startup = 0;
 uint64_t val;
 if (verbose)
 { fprintf((stderr), "Step 1\n");
 }
 cur = prim;
 while (cobra_nxt())
 { word[ix] = cur->txt;
  ix = (ix+1)%N;
  if (startup < N)
  { startup++;
   continue;
  }
  val = hashword(ix);
  setref(val, cur);
 }
}
static void
dup_init(void)
{
 ((void)((N > 0) || (__assert_fail("N > 0", "reference/upstream/src_app/duplicates.c", 510, __func__),0)));
 handle_args();
 word = (char **) emalloc(N * sizeof(char *), 12);
 frag = (Fragment **) emalloc(sizeof(Fragment *) * (1UL<<26), 13);
 if (patches && Detail)
 { patch_a = fopen("tmp_A", "w");
  patch_b = fopen("tmp_B", "w");
  if (!patch_a || !patch_b)
  { fprintf((stderr), "duplicates: cannot create tmp files for detailed output\n");
   exit(1);
 } }
}
static void
dup_close(void)
{
 if (!patches)
 { return;
 }
 fprintf((stderr), "%d duplicates found, %d are patches\n",
  dup_cnt, patch_cnt);
 if (Detail)
 { fclose(patch_a);
  fclose(patch_b);
  if (patch_cnt > 0)
  { if (system("sh ./tmp_A > patch_A") >= 0
   && system("sh ./tmp_B > patch_B") >= 0)
   { fprintf((stderr), "wrote files: patch_A and patch_B\n");
   } else
   { fprintf((stderr), "error writing patch_A and patch_B\n");
  } }
  if (system("rm -f tmp_A tmp_B") < 0)
  { fprintf((stderr), "error removing tmp files\n");
 } }
}
void
cobra_main(void)
{
 dup_init();
 collect_matches();
 extend_matches();
 report_matches();
 dup_close();
 if (verbose)
 { fprintf((stderr), "max nr of dups seen: %d (including overlapping with other fragments)\n", maxnr);
 }
}
