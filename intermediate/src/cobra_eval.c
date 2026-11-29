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
static Lextok *e_tree;
static int last_tok;
static void yyerror(const char *);
static int yylex(void);
static int parse_error;
extern Lexptr yylval;
extern int yyparse(void);
 enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,
    YYerror = 256,
    YYUNDEF = 257,
    SIZE = 258,
    NR = 259,
    NAME = 260,
    EOE = 261,
    REGEX = 262,
    OR = 263,
    AND = 264,
    EQ = 265,
    NE = 266,
    GT = 267,
    LT = 268,
    GE = 269,
    LE = 270,
    UMIN = 271
  };
  typedef enum yytokentype yytoken_kind_t;
extern Lexptr yylval;
int yyparse (void);
enum yysymbol_kind_t
{
  YYSYMBOL_YYEMPTY = -2,
  YYSYMBOL_YYEOF = 0,
  YYSYMBOL_YYerror = 1,
  YYSYMBOL_YYUNDEF = 2,
  YYSYMBOL_SIZE = 3,
  YYSYMBOL_NR = 4,
  YYSYMBOL_NAME = 5,
  YYSYMBOL_EOE = 6,
  YYSYMBOL_REGEX = 7,
  YYSYMBOL_OR = 8,
  YYSYMBOL_AND = 9,
  YYSYMBOL_EQ = 10,
  YYSYMBOL_NE = 11,
  YYSYMBOL_GT = 12,
  YYSYMBOL_LT = 13,
  YYSYMBOL_GE = 14,
  YYSYMBOL_LE = 15,
  YYSYMBOL_16_ = 16,
  YYSYMBOL_17_ = 17,
  YYSYMBOL_18_ = 18,
  YYSYMBOL_19_ = 19,
  YYSYMBOL_20_ = 20,
  YYSYMBOL_21_ = 21,
  YYSYMBOL_22_ = 22,
  YYSYMBOL_23_ = 23,
  YYSYMBOL_UMIN = 24,
  YYSYMBOL_25_ = 25,
  YYSYMBOL_26_ = 26,
  YYSYMBOL_27_ = 27,
  YYSYMBOL_YYACCEPT = 28,
  YYSYMBOL_form = 29,
  YYSYMBOL_expr = 30
};
typedef enum yysymbol_kind_t yysymbol_kind_t;
typedef signed char yytype_int8;
typedef short yytype_int16;
typedef unsigned char yytype_uint8;
typedef unsigned short yytype_uint16;
typedef yytype_int8 yy_state_t;
typedef int yy_state_fast_t;
union yyalloc
{
  yy_state_t yyss_alloc;
  Lexptr yyvs_alloc;
};
static const yytype_int8 yytranslate[] =
{
       0, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 23, 2, 2, 2, 20, 2, 2,
      26, 27, 18, 16, 2, 17, 21, 19, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 25, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
       2, 2, 2, 2, 2, 2, 22, 2, 2, 2,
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
      15, 24
};
static const yytype_int8 yypact[] =
{
      28, 8, -11, -11, -11, 28, -1, 28, 28, 6,
      28, 1, 67, -11, 9, -11, -11, -11, -11, -11,
      47, -11, -11, 28, 28, 28, 28, 28, 28, 28,
      28, 28, 28, 28, 28, 28, 19, -11, 79, 90,
      24, 24, -10, -10, -10, -10, -4, -4, -11, -11,
     -11, -11
};
static const yytype_int8 yydefact[] =
{
       0, 0, 19, 17, 18, 0, 0, 0, 0, 0,
       0, 0, 0, 20, 0, 23, 25, 24, 22, 26,
       0, 1, 2, 0, 0, 0, 0, 0, 0, 0,
       0, 0, 0, 0, 0, 0, 0, 3, 15, 16,
      13, 14, 9, 11, 10, 12, 4, 5, 6, 7,
       8, 21
};
static const yytype_int8 yypgoto[] =
{
     -11, -11, -5
};
static const yytype_int8 yydefgoto[] =
{
       0, 11, 12
};
static const yytype_int8 yytable[] =
{
      15, 21, 17, 18, 16, 20, 31, 32, 33, 34,
      35, 19, 13, 36, 33, 34, 35, 0, 38, 39,
      40, 41, 42, 43, 44, 45, 46, 47, 48, 49,
      50, 1, 2, 3, 14, 4, 27, 28, 29, 30,
      31, 32, 33, 34, 35, 5, 51, 0, 0, 6,
       7, 8, 0, 9, 10, 23, 24, 25, 26, 27,
      28, 29, 30, 31, 32, 33, 34, 35, 0, 0,
       0, 0, 0, 22, 37, 23, 24, 25, 26, 27,
      28, 29, 30, 31, 32, 33, 34, 35, 24, 25,
      26, 27, 28, 29, 30, 31, 32, 33, 34, 35,
      25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
      35
};
static const yytype_int8 yycheck[] =
{
       5, 0, 7, 8, 5, 10, 16, 17, 18, 19,
      20, 5, 4, 4, 18, 19, 20, -1, 23, 24,
      25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
      35, 3, 4, 5, 26, 7, 12, 13, 14, 15,
      16, 17, 18, 19, 20, 17, 27, -1, -1, 21,
      22, 23, -1, 25, 26, 8, 9, 10, 11, 12,
      13, 14, 15, 16, 17, 18, 19, 20, -1, -1,
      -1, -1, -1, 6, 27, 8, 9, 10, 11, 12,
      13, 14, 15, 16, 17, 18, 19, 20, 9, 10,
      11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
      10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
      20
};
static const yytype_int8 yystos[] =
{
       0, 3, 4, 5, 7, 17, 21, 22, 23, 25,
      26, 29, 30, 4, 26, 30, 5, 30, 30, 5,
      30, 0, 6, 8, 9, 10, 11, 12, 13, 14,
      15, 16, 17, 18, 19, 20, 4, 27, 30, 30,
      30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
      30, 27
};
static const yytype_int8 yyr1[] =
{
       0, 28, 29, 30, 30, 30, 30, 30, 30, 30,
      30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
      30, 30, 30, 30, 30, 30, 30
};
static const yytype_int8 yyr2[] =
{
       0, 2, 2, 3, 3, 3, 3, 3, 3, 3,
       3, 3, 3, 3, 3, 3, 3, 1, 1, 1,
       2, 4, 2, 2, 2, 2, 2
};
enum { YYENOMEM = -2 };
static void
yydestruct (const char *yymsg,
            yysymbol_kind_t yykind, Lexptr *yyvaluep)
{
  ((void) (yyvaluep));
  if (!yymsg)
    yymsg = "Deleting";
                                                        ;
  ((void) (yykind));
}
int yychar;
Lexptr yylval;
int yynerrs;
int
yyparse (void)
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
  ((void) 0);
  yychar = -2;
  __zibra_goto("yysetstate");
__zibra_label("yynewstate");
  yyssp++;
__zibra_label("yysetstate");
  ((void) 0);
  ((void) (0 && (0 <= yystate && yystate < 52)));
  *yyssp = ((yy_state_t) (yystate));
                              ;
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
      ((void) 0);
      if (yyss + yystacksize - 1 <= yyssp)
        __zibra_goto("yyabortlab");
    }
  if (yystate == 21)
    __zibra_goto("yyacceptlab");
  __zibra_goto("yybackup");
__zibra_label("yybackup");
  yyn = yypact[yystate];
  if (((yyn) == (-11)))
    __zibra_goto("yydefault");
  if (yychar == -2)
    {
      ((void) 0);
      yychar = yylex ();
    }
  if (yychar <= 0)
    {
      yychar = 0;
      yytoken = YYSYMBOL_YYEOF;
      ((void) 0);
    }
  else if (yychar == 256)
    {
      yychar = 257;
      yytoken = YYSYMBOL_YYerror;
      __zibra_goto("yyerrlab1");
    }
  else
    {
      yytoken = (0 <= (yychar) && (yychar) <= 271 ? ((yysymbol_kind_t) (yytranslate[yychar])) : YYSYMBOL_YYUNDEF);
                                                                  ;
    }
  yyn += yytoken;
  if (yyn < 0 || 110 < yyn || yycheck[yyn] != yytoken)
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
                                                         ;
  yystate = yyn;
  *++yyvsp = yylval;
  yychar = -2;
  __zibra_goto("yynewstate");
__zibra_label("yydefault");
  yyn = yydefact[yystate];
  if (yyn == 0)
    __zibra_goto("yyerrlab");
  __zibra_goto("yyreduce");
__zibra_label("yyreduce");
  yylen = yyr2[yyn];
  yyval = yyvsp[1-yylen];
                       ;
  switch (yyn)
    {
  case 2:
 { e_tree = yyvsp[-1]; return 1; }
 break;
  case 3:
 { yyval = yyvsp[-1]; }
 break;
  case 4:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 5:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 6:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 7:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 8:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 9:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 10:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 11:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 12:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 13:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 14:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 15:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 16:
 { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 17:
 { yyval = yyvsp[0]; }
 break;
  case 18:
 { yyval = yyvsp[0]; set_regex(yyvsp[0]->s+1); }
 break;
  case 19:
 { yyval = yyvsp[0]; }
 break;
  case 20:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 21:
 { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
 break;
  case 22:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 23:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 24:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;
  case 25:
 { yyvsp[-1]->s = yyvsp[0]->s; yyval = yyvsp[-1]; }
 break;
  case 26:
 { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
 break;

      default: break;
    }
                                                                                   ;
  (yyvsp -= (yylen), yyssp -= (yylen));
  yylen = 0;
  *++yyvsp = yyval;
  {
    const int yylhs = yyr1[yyn] - 28;
    const int yyi = yypgoto[yylhs] + *yyssp;
    yystate = (0 <= yyi && yyi <= 110 && yycheck[yyi] == *yyssp
               ? yytable[yyi]
               : yydefgoto[yylhs]);
  }
  __zibra_goto("yynewstate");
__zibra_label("yyerrlab");
  yytoken = yychar == -2 ? YYSYMBOL_YYEMPTY : (0 <= (yychar) && (yychar) <= 271 ? ((yysymbol_kind_t) (yytranslate[yychar])) : YYSYMBOL_YYUNDEF);
  if (!yyerrstatus)
    {
      ++yynerrs;
      yyerror ("syntax error");
    }
  if (yyerrstatus == 3)
    {
      if (yychar <= 0)
        {
          if (yychar == 0)
            __zibra_goto("yyabortlab");
        }
      else
        {
          yydestruct ("Error: discarding",
                      yytoken, &yylval);
          yychar = -2;
        }
    }
  __zibra_goto("yyerrlab1");
__zibra_label("yyerrorlab");
  if (0)
    __zibra_goto("yyerrorlab");
  ++yynerrs;
  (yyvsp -= (yylen), yyssp -= (yylen));
  yylen = 0;
                              ;
  yystate = *yyssp;
  __zibra_goto("yyerrlab1");
__zibra_label("yyerrlab1");
  yyerrstatus = 3;
  for (;;)
    {
      yyn = yypact[yystate];
      if (!((yyn) == (-11)))
        {
          yyn += YYSYMBOL_YYerror;
          if (0 <= yyn && yyn <= 110 && yycheck[yyn] == YYSYMBOL_YYerror)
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
                                  ;
    }
  *++yyvsp = yylval;
                                                                       ;
  yystate = yyn;
  __zibra_goto("yynewstate");
__zibra_label("yyacceptlab");
  yyresult = 0;
  __zibra_goto("yyreturnlab");
__zibra_label("yyabortlab");
  yyresult = 1;
  __zibra_goto("yyreturnlab");
__zibra_label("yyexhaustedlab");
  yyerror ("memory exhausted");
  yyresult = 2;
  __zibra_goto("yyreturnlab");
__zibra_label("yyreturnlab");
  if (yychar != -2)
    {
      yytoken = (0 <= (yychar) && (yychar) <= 271 ? ((yysymbol_kind_t) (yytranslate[yychar])) : YYSYMBOL_YYUNDEF);
      yydestruct ("Cleanup: discarding lookahead",
                  yytoken, &yylval);
    }
  (yyvsp -= (yylen), yyssp -= (yylen));
                              ;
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

static int iscan;
static int
isregexp(const char *s)
{ const char *t = s;
 while (*s != '\0'
 && !__isspace((uchar) *s))
 { s++;
 }
 return (int) (s-t);
}
static int
eval_lex(void)
{ int p;
 yylval = (Lextok *) emalloc(sizeof(Lextok), 10);
 while (__isspace((uchar) b_cmd[iscan]))
 { iscan++;
 }
 yylval->s = "";
 yylval->typ = b_cmd[iscan];
 switch (b_cmd[iscan]) {
 case '/':
  if ((last_tok == 265 || last_tok == 266)
  && (p = isregexp(&b_cmd[iscan])) > 0)
  { yylval->s = emalloc((p+1)*sizeof(char), 11);
   strncpy(yylval->s, &b_cmd[iscan], p+1);
   yylval->typ = 262;
   iscan += p;
   return 262;
  }
 case '*':
 case '+': case '-':
 case '%': case '.':
 case '(': case ')':
 case ':':
  return b_cmd[iscan++];
 case '\\':
  iscan++;
  if (b_cmd[iscan] == '|')
  { if (b_cmd[iscan+1] == '\\'
   && b_cmd[iscan+2] == '|')
   { iscan += 3;
    yylval->typ = 263;
    return 263;
  } }
 case '{': case '}':
 case '[': case ']':
  yylval->s = emalloc(2*sizeof(char), 12);
  yylval->s[0] = b_cmd[iscan++];
  yylval->typ = 260;
  return 260;
 case '"':
  p = ++iscan;
  while (b_cmd[iscan] != '"'
    && b_cmd[iscan] != '\0'
    && b_cmd[iscan] != '\n')
  { if (b_cmd[iscan] == '\\')
   { iscan++;
   }
   iscan++;
  }
  if (b_cmd[iscan] == '\0'
  || b_cmd[iscan] == '\n')
  { yylval->typ = 261;
   return 261;
  }
  b_cmd[iscan] = '\0';
  yylval->s = emalloc(strlen(&b_cmd[p])+1, 13);
  strcpy(yylval->s, &b_cmd[p]);
  b_cmd[iscan++] = '"';
  yylval->typ = 260;
  return 260;
 case '\n':
 case '\0':
  yylval->typ = 261;
  return 261;
 case '|':
  if (b_cmd[iscan+1] == '|') { iscan += 2; yylval->typ = 263; return 263; } else { iscan++; yylval->typ = '|'; return '|'; };
  break;
 case '&':
  if (b_cmd[iscan+1] == '&') { iscan += 2; yylval->typ = 264; return 264; } else { iscan++; yylval->typ = '&'; return '&'; };
  break;
 case '=':
  if (b_cmd[iscan+1] == '=') { iscan += 2; yylval->typ = 265; return 265; } else { iscan++; yylval->typ = '='; return '='; };
  break;
 case '!':
  if (b_cmd[iscan+1] == '=') { iscan += 2; yylval->typ = 266; return 266; } else { iscan++; yylval->typ = '!'; return '!'; };
  break;
 case '>':
  if (b_cmd[iscan+1] == '=') { iscan += 2; yylval->typ = 269; return 269; } else { iscan++; yylval->typ = 267; return 267; };
  break;
 case '<':
  if (b_cmd[iscan+1] == '=') { iscan += 2; yylval->typ = 270; return 270; } else { iscan++; yylval->typ = 268; return 268; };
  break;
 default:
  break;
 }
 if ((0 ? isdigit((uchar) b_cmd[iscan]) : ((unsigned)((uchar) b_cmd[iscan])-'0') < 10))
 { while ((0 ? isdigit((uchar) b_cmd[iscan]) : ((unsigned)((uchar) b_cmd[iscan])-'0') < 10))
  { yylval->val *= 10;
   yylval->val += b_cmd[iscan++] - '0';
  }
  yylval->typ = 259;
  return 259;
 }
 if (strncmp(&b_cmd[iscan], "size", strlen("size")) == 0)
 { iscan += (int) strlen("size");
  yylval->typ = 258;
  return 258;
 }
 if ((0 ? isalpha((uchar) b_cmd[iscan]) : (((unsigned)((uchar) b_cmd[iscan])|32)-'a') < 26)
 || b_cmd[iscan] == '_')
 { p = iscan;
  while (((0 ? isalpha((uchar) b_cmd[iscan]) : (((unsigned)((uchar) b_cmd[iscan])|32)-'a') < 26)
  && !__isspace((uchar) b_cmd[iscan]))
  || (0 ? isdigit((uchar) b_cmd[iscan]) : ((unsigned)((uchar) b_cmd[iscan])-'0') < 10)
  || b_cmd[iscan] == '_'
  || b_cmd[iscan] == '.')
  { iscan++;
  }
  yylval->s = emalloc((iscan-p+1)*sizeof(char), 14);
  strncpy(yylval->s, &b_cmd[p], iscan-p);
  yylval->typ = 260;
  return 260;
 }
 printf("expr: cannot parse: '%s'\n", &b_cmd[iscan]);
 return '?';
}
static void
yyerror(const char *s)
{ int i;
 printf("expr: %s\n%s\n", s, yytext);
 for (i = 0; i < iscan; i++)
 { printf(" ");
 }
 printf("^\n<%d>", yytext[iscan]);
 iscan = 0;
 parse_error++;
}
static int
lookup(const Prim *q, const char *s)
{
 ((void)((q && s) || (__assert_fail("q && s", "cobra_eval.y", 238, __func__),0)));
 if (strcmp(s, "lnr") == 0)
 { return q->lnr;
 }
 if (strcmp(s, "curly") == 0)
 { return q->curly;
 }
 if (strcmp(s, "round") == 0)
 { return q->round;
 }
 if (strcmp(s, "bracket") == 0)
 { return q->bracket;
 }
 if (strcmp(s, "len") == 0)
 { return q->len;
 }
 if (strcmp(s, "seq") == 0)
 { return q->seq;
 }
 if (strcmp(s, "mark") == 0)
 { return q->mark;
 }
 if (strcmp(s, "range") == 0)
 { if (q->bound || q->jmp)
  { Prim *dest = q->bound?q->bound:q->jmp;
   if (strcmp(dest->fnm, q->fnm) == 0)
   { return dest->lnr - q->lnr;
  } }
  return 0;
 }
 printf("expr: unknown symbol .%s\n", s);
 return 0;
}
static const char *
tokenname(int n)
{ static char c_tmp[8];
 switch (n) {
 case 258: return "SIZE";
 case 259: return "NR";
 case 260: return "NAME";
 case 261: return "EOE";
 case 263: return "||";
 case 264: return "&&";
 case 266: return "!=";
 case 265: return "==";
 case 270: return "<=";
 case 269: return ">=";
 case 268: return "<";
 case 267: return ">";
 case 271: return "-";
 case 262: return "RE";
 }
 snprintf(c_tmp, sizeof(c_tmp), "%c", n);
 return c_tmp;
}
enum {
 fnm_t = 1,
 typ_t = 2,
 txt_t = 3,
 fct_t = 4,
 lnr_t = 10,
 seq_t = 11,
 mark_t = 12,
 curly_t = 13,
 round_t = 14,
 bracket_t = 15,
 len_t = 16,
 nxt_t = 20,
 prv_t = 21,
 bound_t = 22,
 jmp_t = 23
};
static char *
dot_derive(const Prim *q, int e)
{
 switch (e) {
 case fnm_t: return q->fnm;
 case txt_t: return q->txt;
 case typ_t: return q->typ;
 case fct_t: return fct_which(q);
 default: break;
 }
 return q->txt;
}
static int
field_cmp(const int op, const Prim *q, const Prim *r, int e)
{
 if (!q || !r)
 { return 1;
 }
 switch (op) {
 case 265:
 case 266:
  switch (e) {
  case fnm_t: return strcmp(q->fnm, r->fnm);
  case typ_t: return strcmp(q->typ, r->typ);
  case txt_t: return strcmp(q->txt, r->txt);
  case fct_t: return strcmp(fct_which(q), fct_which(r));
  case nxt_t: return (q->nxt == r)?0:1;
  case prv_t: return (q->prv == r)?0:1;
  case bound_t: return (q->bound == r)?0:1;
  case jmp_t: return (q->jmp == r)?0:1;
  case lnr_t:
  case seq_t:
  case mark_t:
  case curly_t:
  case round_t:
  case bracket_t:
  case len_t:
   if (op == 265)
   { switch (e) { case lnr_t: return (q->lnr == r->lnr)?0:1; case seq_t: return (q->seq == r->seq)?0:1; case mark_t: return (q->mark == r->mark)?0:1; case curly_t: return (q->curly == r->curly)?0:1; case round_t: return (q->round == r->round)?0:1; case bracket_t: return (q->bracket == r->bracket)?0:1; case len_t: return (q->len == r->len)?0:1; case txt_t: return (atoi(q->txt) == atoi(r->txt))?0:1; default: fprintf((stderr), "error: invalid use of %s in constraint\n", "=="); break; };
   } else
   { switch (e) { case lnr_t: return (q->lnr != r->lnr)?0:1; case seq_t: return (q->seq != r->seq)?0:1; case mark_t: return (q->mark != r->mark)?0:1; case curly_t: return (q->curly != r->curly)?0:1; case round_t: return (q->round != r->round)?0:1; case bracket_t: return (q->bracket != r->bracket)?0:1; case len_t: return (q->len != r->len)?0:1; case txt_t: return (atoi(q->txt) != atoi(r->txt))?0:1; default: fprintf((stderr), "error: invalid use of %s in constraint\n", "!="); break; };
   }
   break;
  default:
   break;
  }
  break;
 case 267: switch (e) { case lnr_t: return (q->lnr > r->lnr)?0:1; case seq_t: return (q->seq > r->seq)?0:1; case mark_t: return (q->mark > r->mark)?0:1; case curly_t: return (q->curly > r->curly)?0:1; case round_t: return (q->round > r->round)?0:1; case bracket_t: return (q->bracket > r->bracket)?0:1; case len_t: return (q->len > r->len)?0:1; case txt_t: return (atoi(q->txt) > atoi(r->txt))?0:1; default: fprintf((stderr), "error: invalid use of %s in constraint\n", ">"); break; }; break;
 case 268: switch (e) { case lnr_t: return (q->lnr < r->lnr)?0:1; case seq_t: return (q->seq < r->seq)?0:1; case mark_t: return (q->mark < r->mark)?0:1; case curly_t: return (q->curly < r->curly)?0:1; case round_t: return (q->round < r->round)?0:1; case bracket_t: return (q->bracket < r->bracket)?0:1; case len_t: return (q->len < r->len)?0:1; case txt_t: return (atoi(q->txt) < atoi(r->txt))?0:1; default: fprintf((stderr), "error: invalid use of %s in constraint\n", "<"); break; }; break;
 case 269: switch (e) { case lnr_t: return (q->lnr >= r->lnr)?0:1; case seq_t: return (q->seq >= r->seq)?0:1; case mark_t: return (q->mark >= r->mark)?0:1; case curly_t: return (q->curly >= r->curly)?0:1; case round_t: return (q->round >= r->round)?0:1; case bracket_t: return (q->bracket >= r->bracket)?0:1; case len_t: return (q->len >= r->len)?0:1; case txt_t: return (atoi(q->txt) >= atoi(r->txt))?0:1; default: fprintf((stderr), "error: invalid use of %s in constraint\n", ">="); break; }; break;
 case 270: switch (e) { case lnr_t: return (q->lnr <= r->lnr)?0:1; case seq_t: return (q->seq <= r->seq)?0:1; case mark_t: return (q->mark <= r->mark)?0:1; case curly_t: return (q->curly <= r->curly)?0:1; case round_t: return (q->round <= r->round)?0:1; case bracket_t: return (q->bracket <= r->bracket)?0:1; case len_t: return (q->len <= r->len)?0:1; case txt_t: return (atoi(q->txt) <= atoi(r->txt))?0:1; default: fprintf((stderr), "error: invalid use of %s in constraint\n", "<="); break; }; break;
 default:
  break;
 }
 fprintf((stderr), "error: invalid operator (%d) in constraint\n", op);
 return 1;
}
static int
field_type(const char *s)
{
 switch (s[0]) {
 case 'b':
  if (strcmp(s, "bound") == 0)
  { return bound_t;
  }
  return (strcmp(s, "bracket") == 0)?bracket_t:0;
 case 'c':
  return (strcmp(s, "curly") == 0)?curly_t:0;
 case 'f':
  if (strcmp(s, "fct") == 0)
  { return fct_t;
  }
  return (strcmp(s, "fnm") == 0)?fnm_t:0;
 case 'j':
  return (strcmp(s, "jmp") == 0)?jmp_t:0;
 case 'l':
  if (strcmp(s, "len") == 0)
  { return len_t;
  }
  return (strcmp(s, "lnr") == 0)?lnr_t:0;
 case 'm':
  return (strcmp(s, "mark") == 0)?mark_t:0;
 case 'n':
  return (strcmp(s, "nxt") == 0)?nxt_t:0;
 case 'p':
  return (strcmp(s, "prv") == 0)?prv_t:0;
 case 'r':
  return (strcmp(s, "round") == 0)?round_t:0;
 case 's':
  return (strcmp(s, "seq") == 0)?seq_t:0;
 case 't':
  if (strcmp(s, "txt") == 0)
  { return txt_t;
  }
  return (strncmp(s, "typ", 3) == 0)?typ_t:0;
 default:
  break;
 }
 return 0;
}
static int
dot_match(const Prim *q, const int op, Lextok *lft, Lextok *rgt, int ix)
{ char *a = (char *) 0;
 char *b = (char *) 0;
 Prim *r = (Prim *) 0;
 int e = 0, le = 0, re = 0;
 if (lft->typ == '.')
 { le = field_type(lft->s);
  if (!le)
  { fprintf((stderr), "bad field type '%s'\n", lft->s);
   return -1;
 } }
 if (rgt->typ == '.')
 { re = field_type(rgt->s);
  if (!re)
  { fprintf((stderr), "bad field type '%s'\n", rgt->s);
   return -1;
 } }
 if (lft->typ == ':')
 { if (rgt->typ == ':')
  { e = 0;
  } else if (rgt->typ == '.')
  { r = bound_prim(lft->rgt->s, ix);
   e = re;
  }
  if (lft->rgt && (a = strchr(lft->rgt->s, '.')))
  {
   *a = '\0';
   r = bound_prim(lft->rgt->s, ix);
   if (r) { e = field_type(a+1); }
  }
  else if (lft->rgt && lft->rgt->typ == 260)
  { r = bound_prim(lft->rgt->s, ix);
  }
 } else if (rgt->typ == ':')
 { if (lft->typ == '.')
  { r = bound_prim(rgt->rgt->s, ix);
   e = le;
  }
  else if (rgt->rgt && rgt->rgt->typ == 260)
  { r = bound_prim(rgt->rgt->s, ix);
 } }
 if (rgt->typ == ':'
 && rgt->rgt
 && (a = strchr(rgt->rgt->s, '.')))
 {
  *a = '\0';
  r = bound_prim(rgt->rgt->s, ix);
  if (r) { e = field_type(a+1); }
 }
 if (e)
 { return field_cmp(op, q, r, e);
 }
 switch (lft->typ) {
 case '.': a = dot_derive(q, le); break;
 case ':': a = bound_text(lft->rgt->s, ix); break;
 case 262: a = rgt->s;
 default: a = lft->s; break;
 }
 switch (rgt->typ) {
 case '.': b = dot_derive(q, re); break;
 case ':': b = bound_text(rgt->rgt->s, ix); break;
 case 262: return regex_match(0, a);
 default: b = rgt->s; break;
 }
 if (lft->typ == 262)
 { return regex_match(0, b);
 }
 if (!a || !b)
 { return -1;
 }
 return strcmp(a, b);
}
static int
yylex(void)
{ int n = eval_lex();
 if (0)
 { printf("yylex: %s <%d>", tokenname(n), n);
  if (n == 260
  || n == 262)
  { printf(" = '%s'", yylval->s);
  }
  printf("\n");
 }
 last_tok = n;
 return n;
}
static int
do_bound(const Prim *q, const Lextok *n, const int op, const int te_call, int ix)
{
 if (te_call)
 { switch (op) {
  case 268:
  case 270:
  case 267:
  case 269: return dot_match(q, op, n->lft, n->rgt, ix);
  case 265: return (dot_match(q, 265, n->lft, n->rgt, ix) == 0);
  case 266: return (dot_match(q, 266, n->lft, n->rgt, ix) != 0);
  default: break;
 } }
 return 0;
}
static int
bound_reference(char *s, int ix)
{ Prim *r;
 char *p;
 int e = -1;
 p = strchr(s, '.');
 if (p)
 { *p = '\0';
  r = bound_prim(s, ix);
  p++;
  if (r)
  { e = field_type(p);
   if (0)
   printf("%s:%d: '%s' Bound variable reference :%s . %s -- type %d --> %d\n",
    r->fnm, r->lnr, r->txt, s, p, e, r->curly);
   p--;
   *p = '.';
   switch (e) {
   case lnr_t: return r->lnr;
   case seq_t: return r->seq;
   case mark_t: return r->mark;
   case round_t: return r->round;
   case bracket_t: return r->bracket;
   case len_t: return r->len;
   case curly_t: return r->curly;
   default: fprintf((stderr),
      "error: bad field (non-int) of bound var in constraint (%s)\n",
      s);
     return -1;
  } }
  p--;
  *p = '.';
 }
 return 0;
}
int
evaluate(const Prim *q, const Lextok *n, int te_call, int ix)
{ int rval = 0;
 if (n)
 { switch (n->typ) {
  case '+': rval = (evaluate(q, n->lft, te_call, ix) + evaluate(q, n->rgt, te_call, ix)); break;
  case '!': rval = !evaluate(q, n->rgt, te_call, ix); break;
  case '-': if (n->lft)
      { rval = (evaluate(q, n->lft, te_call, ix) - evaluate(q, n->rgt, te_call, ix));
      } else
      { rval = -evaluate(q, n->rgt, te_call, ix);
      }
      break;
  case '*': rval = (evaluate(q, n->lft, te_call, ix) * evaluate(q, n->rgt, te_call, ix)); break;
  case '/':
      rval = evaluate(q, n->rgt, te_call, ix);
      if (rval == 0)
      {
    fprintf((stderr), "error: divsion by zero\n");
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) / rval);
      }
      break;
  case '%':
      rval = evaluate(q, n->rgt, te_call, ix);
      if (rval == 0)
      {
    fprintf((stderr), "error: modulo of zero\n");
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) % rval);
      }
      break;
  case 263: rval = (evaluate(q, n->lft, te_call, ix) || evaluate(q, n->rgt, te_call, ix)); break;
  case 264: rval = (evaluate(q, n->lft, te_call, ix) && evaluate(q, n->rgt, te_call, ix)); break;
  case 265:
      if ((n->rgt->typ == ':' || n->lft->typ == ':'))
      { rval = do_bound(q, n, 265, te_call, ix);
    break;
      }
      if (n->rgt->typ == 260
      || n->rgt->typ == 262
      || n->lft->typ == 260
      || n->lft->typ == 262)
      { rval = (dot_match(q, 265, n->lft, n->rgt, ix) == 0);
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) == evaluate(q, n->rgt, te_call, ix));
      }
      break;
  case 266:
      if ((n->rgt->typ == ':' || n->lft->typ == ':'))
      { rval = do_bound(q, n, 266, te_call, ix);
    break;
      }
      if (n->rgt->typ == 260
      || n->rgt->typ == 262
      || n->lft->typ == 260
      || n->lft->typ == 262)
      { rval = (dot_match(q, 266, n->lft, n->rgt, ix) != 0);
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) != evaluate(q, n->rgt, te_call, ix));
      }
      break;
  case 267:
      if ((n->rgt->typ == ':' || n->lft->typ == ':'))
      { rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) > evaluate(q, n->rgt, te_call, ix));
      }
      break;
  case 268:
      if ((n->rgt->typ == ':' || n->lft->typ == ':'))
      { rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) < evaluate(q, n->rgt, te_call, ix));
      }
      break;
  case 269:
      if ((n->rgt->typ == ':' || n->lft->typ == ':'))
      { rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) >= evaluate(q, n->rgt, te_call, ix));
      }
      break;
  case 270:
      if ((n->rgt->typ == ':' || n->lft->typ == ':'))
      { rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
      } else
      { rval = (evaluate(q, n->lft, te_call, ix) <= evaluate(q, n->rgt, te_call, ix));
      }
      break;
  case '.': if (!n->s && n->rgt && n->rgt->s)
      { rval = lookup(q, n->rgt->s);
      } else
      { rval = lookup(q, n->s);
      }
      break;
  case 259: rval = n->val; break;
  case 258: rval = nr_marks(n->rgt->val); break;
  case ':':
      if (n->rgt
      && n->rgt->s
      && strchr(n->rgt->s, '.') != ((void*)0))
      { rval = bound_reference(n->rgt->s, ix);
      } else
      { fprintf((stderr), "%s:%d (%s) invalid use of ':', expect int, saw string (%s %s)\n",
     q->fnm, q->lnr, q->txt, n->lft?n->lft->s:"", n->rgt?n->rgt->s:"");
      }
      break;
  default: fprintf((stderr), "expr: unknown type %d\n", n->typ);
      break;
 } }
 return rval;
}
Lextok *
prep_eval(void)
{ Lextok *rval = ((void*)0);
 parse_error = 0;
 iscan = 0;
 if (yyparse())
 { rval = e_tree;
 }
 iscan = 0;
 return rval;
}
int
do_eval(const Prim *q, const int ix)
{
 if (parse_error)
 { return 0;
 }
 return evaluate(q, e_tree, 0, ix);
}
