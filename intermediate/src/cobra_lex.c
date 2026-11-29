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
__attribute__((__noreturn__)) void __assert_fail (const char *, const char *, int, const char *);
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

typedef int sig_atomic_t;
void (*signal(int, void (*)(int)))(int);
int raise(int);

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
__attribute__((__noreturn__)) void __assert_fail (const char *, const char *, int, const char *);
typedef long time_t;
typedef int clockid_t;
struct timespec { time_t tv_sec; int :8*(sizeof(time_t)-sizeof(long))*(1234==4321); long tv_nsec; int :8*(sizeof(time_t)-sizeof(long))*(1234!=4321); };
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

typedef long unsigned int ulong;
typedef struct Pre Pre;
typedef struct Pass Pass;
typedef struct Triple Triple;
struct Triple {
 short lex_bracket;
 short lex_curly;
 short lex_roundb;
 Triple *nxt;
};
struct Pre {
 char *lex_fname;
 char lex_yytext[2048];
 Prim *lex_range[2 +1][256];
 Prim *lex_last;
 Prim *lex_plst;
 Prim *lex_prim;
 Triple *triples;
 Files *lex_files[256];
 Typedef *lex_tps[512];
 int lex_yyin;
 int lex_put;
 int lex_got;
 int lex_count;
 int lex_lineno;
 char lex_in[8192];
 char lex_out[4096];
 char lex_cpp[8];
 char lex_pback[8];
 uchar lex_pcnt;
 uchar lex_dontcare;
 uchar lex_preprocessing;
 short lex_bracket;
 short lex_curly;
 short lex_roundb;
};
struct Pass {
 int who;
 int start_nr;
};
enum {
 c_t = 1,
 cpp_t = 2,
 ada_t = 4,
 java_t = 8,
 python_t = 16
};
extern Pre *pre;
extern int eol;
extern int html;
extern int read_stdin;
extern int stream;
extern Files *seenbefore(const char *, int);
extern void do_typedefs(int);
extern void line(int);
extern void par_scan(void);
extern void process_line(char *, int);
extern void rem_file(char *, int);
extern void clr_files(void);
extern char *get_file(int);
extern char *strip_directives(char *, int);
extern char *get_preproc(int);
extern void set_preproc(char *, int);

static const struct {
 char *str;
 char *typ;
 unsigned int lang;
} c_name[] = {
 { "auto", "storage", c_t },
 { "extern", "storage", c_t },
 { "register", "storage", c_t },
 { "static", "storage", c_t },
 { "signed", "modifier", c_t },
 { "unsigned", "modifier", c_t },
 { "long", "modifier", c_t },
 { "short", "modifier", c_t },
 { "const", "qualifier", c_t },
 { "volatile", "qualifier", c_t },
 { "FILE", "type", c_t },
 { "char", "type", c_t },
 { "double", "type", c_t },
 { "float", "type", c_t },
 { "int", "type", c_t },
 { "void", "type", c_t },
 { "enum", "key", c_t },
 { "struct", "key", c_t },
 { "union", "key", c_t },
 { "typedef", "key", c_t },
 { "break", "key", c_t },
 { "case", "key", c_t },
 { "continue", "key", c_t },
 { "default", "key", c_t },
 { "do", "key", c_t },
 { "else", "key", c_t },
 { "for", "key", c_t },
 { "goto", "key", c_t },
 { "if", "key", c_t },
 { "return", "key", c_t },
 { "sizeof", "key", c_t },
 { "switch", "key", c_t },
 { "uint", "type", c_t },
 { "while", "key", c_t },
 { "alignas", "key", cpp_t },
 { "alignof", "key", cpp_t },
 { "and_eq", "key", cpp_t },
 { "asm", "key", cpp_t },
 { "bitand", "key", cpp_t },
 { "bitor", "key", cpp_t },
 { "bool", "key", cpp_t },
 { "char8_t", "type", cpp_t },
 { "char16_t", "type", cpp_t },
 { "char32_t", "type", cpp_t },
 { "compl", "key", cpp_t },
 { "concept", "key", cpp_t },
 { "constexpr", "key", cpp_t },
 { "const_cast", "key", cpp_t },
 { "decltype", "key", cpp_t },
 { "delete", "key", cpp_t },
 { "dynamic_cast", "key", cpp_t },
 { "explicit", "key", cpp_t },
 { "export", "key", cpp_t },
 { "false", "key", cpp_t },
 { "friend", "key", cpp_t },
 { "inline", "key", cpp_t },
 { "int8_t", "type", cpp_t },
 { "int16_t", "type", cpp_t },
 { "int32_t", "type", cpp_t },
 { "int64_t", "type", cpp_t },
 { "mutable", "key", cpp_t },
 { "namespace", "key", cpp_t },
 { "noexcept", "specifier", cpp_t },
 { "not_eq", "key", cpp_t },
 { "nullptr", "key", cpp_t },
 { "operator", "key", cpp_t },
 { "or_eq", "key", cpp_t },
 { "reinterpret_cast", "key", cpp_t },
 { "requires", "key", cpp_t },
 { "static_assert", "key", cpp_t },
 { "static_cast", "key", cpp_t },
 { "template", "key", cpp_t },
 { "thread_local", "key", cpp_t },
 { "true", "key", cpp_t },
 { "typeid", "key", cpp_t },
 { "typename", "key", cpp_t },
 { "uchar_t", "type", cpp_t },
 { "uint8_t", "type", cpp_t },
 { "uint16_t", "type", cpp_t },
 { "uint32_t", "type", cpp_t },
 { "uint64_t", "type", cpp_t },
 { "using", "key", cpp_t },
 { "virtual", "key", cpp_t },
 { "wchar_t", "type", cpp_t },
 { "xor_eq", "key", cpp_t },
 { "abort", "key", ada_t },
 { "abs", "key", ada_t },
 { "accept", "key", ada_t },
 { "access", "key", ada_t },
 { "aliased", "key", ada_t },
 { "all", "key", ada_t },
 { "array", "key", ada_t },
 { "at", "key", ada_t },
 { "begin", "key", ada_t },
 { "body", "key", ada_t },
 { "constant", "key", ada_t },
 { "declare", "key", ada_t },
 { "def", "key", python_t },
 { "del", "key", python_t },
 { "except", "key", python_t },
 { "exec", "key", python_t },
 { "from", "key", python_t },
 { "global", "key", python_t },
 { "lambda", "key", python_t },
 { "pass", "key", python_t },
 { "print", "key", python_t },
 { "elif", "key", c_t | python_t },
 { "delay", "key", ada_t },
 { "delta", "key", ada_t },
 { "digits", "key", ada_t },
 { "elsif", "key", ada_t },
 { "end", "key", ada_t },
 { "entry", "key", ada_t },
 { "exception", "key", ada_t },
 { "exit", "key", ada_t },
 { "function", "key", ada_t },
 { "generic", "key", ada_t },
 { "is", "key", ada_t | python_t },
 { "in", "key", ada_t | python_t },
 { "limited", "key", ada_t },
 { "loop", "key", ada_t },
 { "mod", "key", ada_t },
 { "null", "key", ada_t },
 { "of", "key", ada_t },
 { "others", "key", ada_t },
 { "out", "key", ada_t },
 { "overriding", "key", ada_t },
 { "procedure", "key", ada_t },
 { "range", "key", ada_t },
 { "record", "key", ada_t },
 { "raise", "key", ada_t | python_t },
 { "rem" , "key", ada_t },
 { "renames", "key", ada_t },
 { "requeue", "key", ada_t },
 { "reverse", "key", ada_t },
 { "select", "key", ada_t },
 { "separate", "key", ada_t },
 { "some", "key", ada_t },
 { "subtype", "key", ada_t },
 { "tagged", "key", ada_t },
 { "task", "key", ada_t },
 { "terminate", "key", ada_t },
 { "then", "key", ada_t },
 { "type", "key", ada_t },
 { "until", "key", ada_t },
 { "use" , "key", ada_t },
 { "with", "key", ada_t },
 { "when", "key", ada_t },
 { "abstract", "key", ada_t | java_t },
 { "and", "key", cpp_t | ada_t | python_t },
 { "catch", "key", cpp_t | java_t },
 { "class", "key", cpp_t | java_t | python_t },
 { "interface", "key", ada_t | java_t },
 { "new", "key", cpp_t | ada_t | java_t },
 { "not", "key", cpp_t | ada_t | python_t },
 { "or", "key", cpp_t | ada_t | python_t },
 { "package", "key", ada_t | java_t },
 { "private", "specifier", cpp_t | ada_t | java_t },
 { "protected", "specifier", cpp_t | ada_t | java_t },
 { "public", "specifier", cpp_t | java_t },
 { "this", "key", cpp_t | java_t },
 { "throw", "key", cpp_t | java_t },
 { "try", "key", cpp_t | java_t | python_t },
 { "synchronized", "key", ada_t | java_t },
 { "xor", "key", cpp_t | ada_t | python_t },
 { "assert", "key", java_t | python_t },
 { "boolean", "key", java_t },
 { "byte", "key", java_t },
 { "extends", "key", java_t },
 { "finally", "key", java_t | python_t },
 { "final", "key", java_t },
 { "implements", "key", java_t },
 { "import", "key", java_t | python_t },
 { "instanceof", "key", java_t },
 { "native", "key", java_t },
 { "strictfp", "key", java_t },
 { "super", "key", java_t },
 { "throws", "key", java_t },
 { "transient", "key", java_t },
 { 0, 0, 0 }
};
static const struct {
 char *str;
} directive[] = {
 { "define" },
 { "elif" },
 { "else" },
 { "endif" },
 { "error" },
 { "ident" },
 { "if" },
 { "ifdef" },
 { "ifndef" },
 { "include" },
 { "pragma" },
 { "undef" },
 { 0 }
};
static Triple *free_triples;
static void
push_triple(int cid)
{ Triple *t;
 if (free_triples)
 { t = free_triples;
  free_triples = free_triples->nxt;
 } else
 { t = (Triple *) emalloc(sizeof(Triple), 44);
 }
 t->lex_bracket = pre[cid].lex_bracket;
 t->lex_curly = pre[cid].lex_curly;
 t->lex_roundb = pre[cid].lex_roundb;
 t->nxt = pre[cid].triples;
 pre[cid].triples = t;
}
static int
top_triple(int cid, int restore)
{
 if (!pre[cid].triples)
 { if (verbose)
  { fprintf((stderr), "warning: top_triple error\n");
  }
  return 0;
 } else if (restore)
 { pre[cid].lex_bracket = pre[cid].triples->lex_bracket;
  pre[cid].lex_curly = pre[cid].triples->lex_curly;
  pre[cid].lex_roundb = pre[cid].triples->lex_roundb;
 }
 return 1;
}
static void
pop_triple(int cid)
{
 if (top_triple(cid, 0))
 { Triple *t = pre[cid].triples;
  pre[cid].triples = pre[cid].triples->nxt;
  t->nxt = free_triples;
  free_triples = t;
 }
}
static int
isdirective(int cid)
{ int i;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 275, __func__),0)));
 for (i = 0; directive[i].str; i++)
 { if (strcmp(directive[i].str, pre[cid].lex_yytext) == 0)
  { return 1+i;
 } }
 return 0;
}
static int
append_char(int n, int m, int cid)
{
 if (n != (-1)
 && m < 2048 -2
 && m >= 0)
 { ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 289, __func__),0)));
  pre[cid].lex_yytext[m++] = n;
 }
 return m;
}
static int
nextchar(int cid)
{ int n, m;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 299, __func__),0)));
 if (pre[cid].lex_pcnt > 0)
 { n = pre[cid].lex_pback[ --(pre[cid].lex_pcnt) ];
 } else
 { if (pre[cid].lex_put >= pre[cid].lex_got)
  { pre[cid].lex_put = 0;
   pre[cid].lex_got = (int)
    read(pre[cid].lex_yyin,
         &pre[cid].lex_in,
         sizeof(pre[cid].lex_in));
   if (pre[cid].lex_got <= 0)
   { return (-1);
  } }
  m = pre[cid].lex_put++;
  ((void)((m < 8192) || (__assert_fail("m < NIN", "reference/upstream/src/cobra_lex.c", 314, __func__),0)));
  n = pre[cid].lex_in[m];
 }
 if (n == '\n')
 { pre[cid].lex_lineno++;
 }
 return n;
}
static void
pushback(int n, int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 328, __func__),0)));
 pre[cid].lex_pback[ pre[cid].lex_pcnt++ ] = n;
 ((void)((pre[cid].lex_pcnt < 8) || (__assert_fail("Px.lex_pcnt < 8", "reference/upstream/src/cobra_lex.c", 330, __func__),0)));
 if (n == '\n')
 { pre[cid].lex_lineno--;
 }
}
static void
show1(char *type, int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 340, __func__),0)));
 snprintf(pre[cid].lex_out, sizeof(pre[cid].lex_out), "%s", type);
 process_line(pre[cid].lex_out, cid);
}
static void
show2(const char *type, const char *raw, int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 348, __func__),0)));
 snprintf(pre[cid].lex_out, sizeof(pre[cid].lex_out), "%s\t%d\t%s",
  type, (int) strlen(raw), raw);
 process_line(pre[cid].lex_out, cid);
}
static void
check_recall(int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 357, __func__),0)));
 if (pre[cid].lex_cpp[2]
 && (all_headers
 || strncmp(pre[cid].lex_fname, "/usr/", strlen("/usr/")) != 0))
 {
  remember(pre[cid].lex_fname, sanitycheck(cid), cid);
 }
}
static void
setlineno(const char *s, int cid)
{ char b[1024];
 int n;
 if (no_cpp)
 { return;
 }
 if (!s
 || *s == '\n'
 || *s == '\0'
 || strstr(s, "<built-in>")
 || strstr(s, "<command-line>")
 || strlen(s) > sizeof(b))
 { return;
 }
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 396, __func__),0)));
 if (strlen(s) > sizeof(b)
 || sscanf(s, "# %d \"%s\"", &pre[cid].lex_lineno, b) != 2)
 { fprintf((stderr), "%s:%d: error: setlino '%s'\n",
   pre[cid].lex_fname, pre[cid].lex_lineno, s);
  return;
 }
 n = strlen(b);
 if (n > 0 && b[n-1] == '"')
 { b[n-1] = '\0';
  n--;
 }
 if (strcmp(pre[cid].lex_fname, b) != 0)
 { check_recall(cid);
  pre[cid].lex_fname = (char *) hmalloc(n+1, cid, 118);
  strcpy(pre[cid].lex_fname, b);
  if (seenbefore(b, 0))
  { pre[cid].lex_dontcare = 1;
  } else
  { pre[cid].lex_dontcare = 0;
 } }
}
static void
c_comment(int cid)
{ int n;
 int m = 2;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 426, __func__),0)));
 strcpy(pre[cid].lex_yytext, "/*");
 while ((n = nextchar(cid)) != (-1))
 { m = append_char(n, m, cid);
  if (n != '*')
  { continue;
  }
  while ((n = nextchar(cid)) == '*')
  { m = append_char(n, m, cid);
  }
  m = append_char(n, m, cid);
  if (n == '/')
  { ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 438, __func__),0)));
   pre[cid].lex_yytext[m] = '\0';
   show2("cmnt", pre[cid].lex_yytext, cid);
   break;
 } }
 ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 443, __func__),0)));
 pre[cid].lex_yytext[m] = '\0';
}
static void
triple_quoted(int cid)
{ int n;
 int m = 3;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 452, __func__),0)));
 strcpy(pre[cid].lex_yytext, "\"\"\"");
 while ((n = nextchar(cid)) != (-1))
 { m = append_char(n, m, cid);
  if (n != '\"')
  { continue;
  }
  m = append_char(n, m, cid);
  if (n != '\"')
  { continue;
  }
  m = append_char(n, m, cid);
  if (n != '\"')
  { continue;
  }
  ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 467, __func__),0)));
  pre[cid].lex_yytext[m] = '\0';
  show2("str", pre[cid].lex_yytext, cid);
  break;
 }
 ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 472, __func__),0)));
 pre[cid].lex_yytext[m] = '\0';
}
static void
p_comment(const char *s, int cid)
{ char buf[2048];
 char *p;
 int n, i;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 482, __func__),0)));
 strncpy(pre[cid].lex_yytext, s, 2048);
 pre[cid].lex_yytext[2048 -1] = '\0';
 i = 0;
 do { n = nextchar(cid);
  if (i < 2048 -8)
  { buf[i++] = n;
  } else
  { static int lwarned = 0;
   if (!lwarned)
   { lwarned = 1;
    fprintf((stderr), "warning: truncating comment longer than %d chars\n",
     2048);
  } }
 } while (n != '\n' && n != (-1));
 pre[cid].lex_lineno--;
 if (n == (-1))
 { pushback((-1), cid);
  return;
 }
 buf[i] = '\0';
 pushback('\n', cid);
 if ((p = strchr(buf, '\r')) != ((void*)0)
 || (p = strchr(buf, '\n')) != ((void*)0))
 { *p = '\0';
 }
 strncat(pre[cid].lex_yytext, buf, 2048 -1);
 pre[cid].lex_yytext[2048 -1] = '\0';
 if (no_cpp)
 { pre[cid].lex_lineno++;
 }
 show2("cmnt", pre[cid].lex_yytext, cid);
 line(cid);
}
static void
char_or_str(int which, int cid)
{ int n, m;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 530, __func__),0)));
 strcpy(pre[cid].lex_yytext, "");
 m = append_char(which, 0, cid);
 while ((n = nextchar(cid)) != (-1))
 { m = append_char(n, m, cid);
  if (n == '\\')
  { n = nextchar(cid);
   m = append_char(n, m, cid);
  } else if (n == which)
  { break;
  } else if (n == '\n')
  {
   if (verbose)
   { fprintf((stderr), "%s:%d: error: unterminated string or character constant\n",
     pre[cid].lex_fname, pre[cid].lex_lineno);
   }
   break;
 } }
 ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 549, __func__),0)));
 pre[cid].lex_yytext[m] = '\0';
}
static char *
number(int c, int cid)
{ int n, m = 0;
 char *s = (c == '.')?"const_flt":"const_int";
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 558, __func__),0)));
 strcpy(pre[cid].lex_yytext, "");
 if (c == '.')
 { n = c;
  __zibra_goto("F");
 }
 m = append_char(c, 0, cid);
 if (c == '0')
 { n = nextchar(cid);
  if (n == '.')
  { __zibra_goto("F");
  }
  if (cplusplus
  && (n == 'b' || n == 'B'))
  { m = append_char(n, m, cid);
   n = nextchar(cid);
   while (n == '0' || n == '1' || n == '\'')
   { m = append_char(n, m, cid);
    n = nextchar(cid);
   }
   s = "const_bin";
  } else if (n == 'x' || n == 'X')
  { m = append_char(n, m, cid);
   n = nextchar(cid);
   while ((n >= '0' && n <= '9')
      || (n >= 'a' && n <= 'f')
      || (n >= 'A' && n <= 'F')
      || (cplusplus && n == '\''))
   { m = append_char(n, m, cid);
    n = nextchar(cid);
   }
   s = "const_hex";
  } else
  { while ((n >= '0' && n <= '7')
      || (cplusplus && n == '\''))
   { m = append_char(n, m, cid);
    n = nextchar(cid);
   }
   s = (m == 1) ? "const_int" : "const_oct";
  }
  while (n == 'l' || n == 'L' || n == 'u' || n == 'U')
  { m = append_char(n, m, cid);
   n = nextchar(cid);
  }
  pushback(n, cid);
  pre[cid].lex_yytext[m] = '\0';
  return s;
 }
 while ((n = nextchar(cid)) != (-1))
 { if (!(0 ? isdigit((uchar) n) : ((unsigned)((uchar) n)-'0') < 10))
  {
   if (cplusplus
   && n == '\'')
   { m = append_char(n, m, cid);
    continue;
   }
   if (n == '.')
   {
__zibra_label("F"); m = append_char(n, m, cid);
    s = "const_flt";
    continue;
   }
   if (n == 'e' || n == 'E')
   { m = append_char(n, m, cid);
    s = "const_flt";
    n = nextchar(cid);
    if (n == '-' || n == '+')
    { m = append_char(n, m, cid);
    } else
    { pushback(n, cid);
    }
    continue;
   }
   while (n == 'l' || n == 'L'
      || n == 'u' || n == 'U'
      || ((n == 'f' || n == 'F')
         && strcmp(s, "const_flt") == 0))
   { m = append_char(n, m, cid);
    n = nextchar(cid);
   }
   pushback(n, cid);
   break;
  }
  m = append_char(n, m, cid);
 }
 ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 650, __func__),0)));
 pre[cid].lex_yytext[m] = '\0';
 return s;
}
static void
name(int c, int cid)
{ int n, m;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 661, __func__),0)));
 strcpy(pre[cid].lex_yytext, "");
 { m = append_char(c, 0, cid);
  while ((n = nextchar(cid)) != (-1))
  { if (!isalnum((uchar) n) && n != '_')
   { pushback(n, cid);
    break;
   }
   m = append_char(n, m, cid);
  }
  ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 678, __func__),0)));
  pre[cid].lex_yytext[m] = '\0';
 }
 if (pre[cid].lex_preprocessing == 1)
 { int a = isdirective(cid);
  if (a)
  { char buf[2048 +64];
   snprintf(buf, sizeof(buf), "#%s", pre[cid].lex_yytext);
   show2("cpp", buf, cid);
   pre[cid].lex_preprocessing = 2;
   switch (a) {
   case 4:
    pop_triple(cid);
    break;
   case 2:
   case 3:
    (void) top_triple(cid, 1);
    break;
   case 7:
   case 8:
   case 9:
    push_triple(cid);
    break;
   default:
    break;
   }
  } else
  { show2("ident", pre[cid].lex_yytext, cid);
  }
  return;
 }
 for (n = 0; c_name[n].str; n++)
 { if (strcmp(c_name[n].str, pre[cid].lex_yytext) == 0)
  { if (cplusplus + java + python + ada == 0
   && !(c_name[n].lang & c_t))
   { break;
   }
   if ((!(c_name[n].lang & (c_t | cpp_t)) && cplusplus)
   || (!(c_name[n].lang & java_t) && java)
   || (!(c_name[n].lang & python_t) && python)
   || (!(c_name[n].lang & ada_t) && ada))
   { break;
   }
   { show2(c_name[n].typ, pre[cid].lex_yytext, cid);
   }
   return;
 } }
 show2("ident", pre[cid].lex_yytext, cid);
}
static char *
ifnext(const int c, char *ifyes, char *ifno, int cid)
{ int n;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 741, __func__),0)));
 n = nextchar(cid);
 if (n == c)
 { return ifyes;
 }
 pushback(n, cid);
 return ifno;
}
static char *
ifeither(const int a, const int b, char *if_a, char *if_b, char *ifno, int cid)
{ int n;
 n = nextchar(cid);
 if (n == a)
 { return if_a;
 }
 if (n == b)
 { return if_b;
 }
 pushback(n, cid);
 return ifno;
}
static int
operator(int c, int cid)
{ int n;
 char *dst = "";
 switch (c) {
 case '^':
  dst = ifnext('=', "^=", "^", cid);
  break;
 case '~':
  dst = ifnext('=', "~=", "~", cid);
  break;
 case '=':
  dst = ifnext('=', "==", "=", cid);
  break;
 case '<':
  n = nextchar(cid);
  switch (n) {
  case '=':
   dst = "<=";
   break;
  case '<':
   dst = ifnext('=', "<<=", "<<", cid);
   break;
  default:
   pushback(n, cid);
   dst = "<";
   break;
  }
  break;
 case '>':
  n = nextchar(cid);
  switch (n) {
  case '=':
   dst = ">=";
   break;
  case '>':
   if (java)
   { n = nextchar(cid);
    switch (n) {
    case '=': dst = ">>="; break;
    case '>': dst = ">>>"; break;
    default : dst = ">>"; pushback(n, cid); break;
    }
   } else
   { dst = ifnext('=', ">>=", ">>", cid);
   }
   break;
  default:
   pushback(n, cid);
   dst = ">";
   break;
  }
  break;
 case '.':
  n = nextchar(cid);
  if (n != '.')
  { pushback(n, cid);
   dst = ".";
   break;
  }
  n = nextchar(cid);
  if (n != '.')
  { pushback(n, cid);
   pushback('.', cid);
   dst = ".";
   break;
  }
  dst = "...";
  break;
 case '|':
  dst = ifeither('=', '|', "|=", "||", "|", cid);
  break;
 case '&':
  dst = ifeither('=', '&', "&=", "&&", "&", cid);
  break;
 case '+':
  dst = ifeither('=', '+', "+=", "++", "+", cid);
  break;
 case '-':
  n = nextchar(cid);
  switch (n) {
  case '=':
   dst = "-=";
   break;
  case '-':
   dst = "--";
   break;
  case '>':
   dst = "->";
   break;
  default:
   pushback(n, cid);
   dst = "-";
   break;
  }
  break;
 case ':':
  dst = ifnext(':', "::", ":", cid);
  break;
 case '!':
  dst = ifnext('=', "!=", "!", cid);
  break;
 case '/':
  dst = ifnext('=', "/=", "/", cid);
  break;
 case '*':
  if (python)
  { n = nextchar(cid);
   if (n == '*')
   { dst = ifnext('=', "**=", "**", cid);
    break;
   }
   pushback(n, cid);
  }
  dst = ifnext('=', "*=", "*", cid);
  break;
 case '%':
  dst = ifnext('=', "%=", "%", cid);
  break;
 case '?':
  dst = "?";
  break;
 default:
  return 0;
 }
 show2("oper", dst, cid);
 return 1;
}
static int
skip_white(int cid)
{ int n;
 do {
  n = nextchar(cid);
 } while (n == ' ' || n == '\t');
 return n;
}
static void
dodirective(int cid)
{ int lastn, n, i, noname=0;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 922, __func__),0)));
 strcpy(pre[cid].lex_yytext, "# ");
 n = skip_white(cid);
 if (n == (-1))
 { return;
 }
 if ((0 ? isdigit((uchar) n) : ((unsigned)((uchar) n)-'0') < 10))
 { noname = 1;
 }
 for (i = 2; n != (-1) && n != '\n'; i++)
 { pre[cid].lex_yytext[i] = n;
  lastn = n;
  n = nextchar(cid);
  if (lastn == '\\'
  && n == '\n')
  { i--;
   n = nextchar(cid);
 } }
 pre[cid].lex_yytext[i] = '\0';
 if (noname)
 { setlineno(pre[cid].lex_yytext, cid);
 }
 show2("cpp", pre[cid].lex_yytext, cid);
 line(cid);
}
static void
token(int c, int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 955, __func__),0)));
 strcpy(pre[cid].lex_yytext, "");
 (void) append_char(c, 0, cid);
 pre[cid].lex_yytext[1] = '\0';
 show1(pre[cid].lex_yytext, cid);
}
void
line(int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 966, __func__),0)));
 snprintf(pre[cid].lex_out, sizeof(pre[cid].lex_out), "line\t%d\t%s",
  pre[cid].lex_lineno, pre[cid].lex_fname);
 process_line(pre[cid].lex_out, cid);
}
void
add_eof(int cid)
{
 show2("cpp", "EOF", cid);
}
void
t_lex(int cid)
{ int m, n = 0;
__zibra_label("A"); n = nextchar(cid);
 while (n != (-1))
 { if (__isspace(n))
  { n = nextchar(cid);
   continue;
  }
  strcpy(pre[cid].lex_yytext, "");
  if (isalnum((uchar) n) || n == '_')
  { m = append_char(n, 0, cid);
   while ((n = nextchar(cid)) != (-1))
   { if (!isalnum((uchar) n) && n != '_')
    { pushback(n, cid);
     break;
    }
    m = append_char(n, m, cid);
   }
  } else
  {
    if (n == '@')
    { n = nextchar(cid);
   if (n != '>')
   { pushback(n, cid);
     n = '@';
     m = append_char(n, 0, cid);
   } else
   { strcpy(pre[cid].lex_yytext, "");
     m = 0;
     n = nextchar(cid);
     while (n != '\n' && n != (-1))
     { m = append_char(n, m, cid);
    n = nextchar(cid);
     }
     pre[cid].lex_yytext[m] = '\0';
     if (m > 0)
     { pre[cid].lex_fname = (char *) hmalloc(m+1, cid, 118);
    strcpy(pre[cid].lex_fname, pre[cid].lex_yytext);
    pre[cid].lex_lineno = 1;
     }
     __zibra_goto("A");
   }
    } else
    {
   m = append_char(n, 0, cid);
    }
  }
  ((void)((m < 2048) || (__assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 1033, __func__),0)));
  pre[cid].lex_yytext[m] = '\0';
  if (Ctok)
  { printf("line\t%d\t%s\n", pre[cid].lex_lineno, pre[cid].lex_yytext);
  } else
  { basic_prim(pre[cid].lex_yytext, cid);
  }
  n = nextchar(cid);
 }
}
static void
whitespace(int cid)
{ int n;
 char ws[4096];
 strcpy(ws, "\"");
 for (;;)
 { n = nextchar(cid);
  switch (n) {
  case ' ':
   strcat(ws, " ");
   break;
  case '\t':
   strcat(ws, "    ");
   break;
  default:
   pushback(n, cid);
   strcat(ws, "\"");
   show2("cpp", ws, cid);
   return;
 } }
}
int
c_lex(int cid)
{ int n=0;
 char *t;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 1073, __func__),0)));
 if (python)
 {
  pushback('\n', cid);
 }
 while (n != (-1))
 { strcpy(pre[cid].lex_yytext, "");
  n = nextchar(cid);
  switch (n) {
  case '\n':
   line(cid);
   if (pre[cid].lex_preprocessing == 2
   || eol != 0
   || (python > 0 && pre[cid].lex_roundb == 0))
   { show2("cpp", "EOL", cid);
    if (python > 0)
    { whitespace(cid);
   } }
   pre[cid].lex_preprocessing = 0;
  case '\r':
   continue;
  case '\\':
   n = nextchar(cid);
   if (n == '\n')
   { continue;
   }
   pushback(n, cid);
   token('\\', cid);
   return '\\';
  case '/':
   n = nextchar(cid);
   if (html)
   { __zibra_goto("L");
   }
   switch (n) {
   case '*':
    c_comment(cid);
    break;
   case '/':
    p_comment("//", cid);
    break;
   default:
   __zibra_label("L"); pushback(n, cid);
    show2("oper", "/", cid);
    break;
   }
   continue;
  case '-':
   if (ada)
   { n = nextchar(cid);
    if (n == '-')
    { p_comment("--", cid);
     continue;
    }
    pushback(n, cid);
    n = '-';
   }
   break;
  case '#':
   if (python > 0)
   { p_comment("#", cid);
    continue;
   }
   if (parse_macros)
   { dodirective(cid);
    continue;
   }
   if (!pre[cid].lex_preprocessing)
   { pre[cid].lex_preprocessing = 1;
    continue;
   }
   break;
  case 'L':
   n = nextchar(cid);
   switch (n) {
   case '"':
    show2("ident", "L", cid);
   case '\'':
    char_or_str(n, cid);
    show2((n=='"')?"str":"chr", pre[cid].lex_yytext, cid);
    continue;
   default:
    pushback(n, cid);
    n = 'L';
    break;
   }
   break;
  case '"':
   if (pre[cid].lex_preprocessing == 1)
   { char buf[4096 +64];
    char_or_str(n, cid);
    snprintf(buf, sizeof(buf), "# %d %s", pre[cid].lex_lineno, pre[cid].lex_yytext);
    memset(pre[cid].lex_cpp, 0, sizeof(pre[cid].lex_cpp));
    if (no_cpp)
    { do {
      n = nextchar(cid);
     } while (n != (-1) && n != '\n');
    } else
    { do {
      n = nextchar(cid);
      if ((0 ? isdigit((uchar) n) : ((unsigned)((uchar) n)-'0') < 10))
      {
       ((void)((n > '0' && n < '5') || (__assert_fail("n > '0' && n < '5'", "reference/upstream/src/cobra_lex.c", 1188, __func__),0)));
       pre[cid].lex_cpp[n - '0'] = 1;
      } else if (!__isspace((uchar) n) && n != (-1) && n != '\n')
      { do {
         n = nextchar(cid);
       } while (n != (-1) && n != '\n');
      }
     } while (n != (-1) && n != '\n');
    }
    setlineno(buf, cid);
    line(cid);
    pre[cid].lex_preprocessing = 0;
    memset(pre[cid].lex_cpp, 0, sizeof(pre[cid].lex_cpp));
    continue;
   }
   if (python > 0)
   { n = nextchar(cid);
    if (n != '"')
    { pushback(n, cid);
     n = '"';
    } else
    { int m = nextchar(cid);
     if (m != '"')
     { pushback(n, cid);
      pushback(m, cid);
      n = '"';
     } else
     { triple_quoted(cid);
      continue;
   } } }
  case '\'':
   char_or_str(n, cid);
   show2((n=='"')?"str":"chr", pre[cid].lex_yytext, cid);
   continue;
  case ' ':
  case '\t':
   continue;
  default:
   break;
  }
  if (n == '.')
  { n = nextchar(cid);
   if (n == (-1))
   { break;
   }
   if ((0 ? isdigit((uchar) n) : ((unsigned)((uchar) n)-'0') < 10))
   { pushback(n, cid);
    n = '.';
    __zibra_goto("N");
   } else
   { pushback(n, cid);
    n = '.';
  } }
  if ((0 ? isdigit((uchar) n) : ((unsigned)((uchar) n)-'0') < 10))
  {
__zibra_label("N"); t = number(n, cid);
   if (strcmp(t, "const_int") == 0
   && pre[cid].lex_preprocessing == 1
   && !no_cpp)
   { pre[cid].lex_lineno = atoi(pre[cid].lex_yytext);
   } else
   { show2(t, pre[cid].lex_yytext, cid);
   }
   continue;
  }
  if (n == '@')
  { n = nextchar(cid);
   if (n != '>')
   { pushback(n, cid);
    n = '@';
    token(n, cid);
    continue;
   }
   strcpy(pre[cid].lex_yytext, "");
   int m = 0;
   n = nextchar(cid);
   while (n != '\n' && n != (-1))
   { m = append_char(n, m, cid);
    n = nextchar(cid);
   }
   pre[cid].lex_yytext[m] = '\0';
   if (m > 0)
   { pre[cid].lex_fname = (char *) hmalloc(m+1, cid, 118);
    strcpy(pre[cid].lex_fname, pre[cid].lex_yytext);
    pre[cid].lex_lineno = 1;
   }
   continue;
  }
  if ((0 ? isalpha((uchar) n) : (((unsigned)((uchar) n)|32)-'a') < 26) || n == '_')
  { name(n, cid);
   continue;
  }
  if (operator(n, cid))
  { continue;
  }
  if (n == (-1))
  { break;
  }
  token(n, cid);
 }
 return 0;
}
