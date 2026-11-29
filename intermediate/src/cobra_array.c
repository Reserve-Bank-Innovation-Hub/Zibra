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
typedef int YYSTYPE;
extern YYSTYPE xxlval;
int xxparse (void);

typedef struct Arr_var Arr_var;
typedef struct Arr_el Arr_el;
typedef struct Alist Alist;
struct Arr_el {
 uint h;
 char *a_index;
 int len;
 int val;
 char *s;
 Prim *p;
 Arr_el *forw;
 Arr_el *back;
 Arr_el *nxt;
};
struct Arr_var {
 char *name;
 int len;
 uint size;
 int cdepth;
 int unified;
 Renum typ;
 uint h_mask;
 uint h_limit;
 Arr_el *all;
 Arr_el **ht;
 Arr_var *nxt;
};
struct Alist {
 const char *nm;
 Alist *nxt;
};
static Arr_var **arr_vars;
static Arr_var **free_arr;
static Arr_el **free_els;
static Alist *alist;
static char **statstring;
static const char *
looktyp(Renum x)
{ const char *s;
 switch (x) {
 case UNDEF: s = "undefined"; break;
 case VAL: s = "value"; break;
 case STR: s = "string"; break;
 case PTR: s = "pointer"; break;
 default: s = "?"; break;
 }
 return s;
}
static Arr_var *
find_array(const char *nm, const int ix, const int mk)
{ Arr_var *a, *bm = ((void*)0);
 int len;
 int slv = -1;
 for (a = arr_vars[ix]; a; a = a->nxt)
 { if (strcmp(a->name, nm) == 0
  && a->cdepth > slv
  && a->cdepth <= Cdepth[ix])
  { bm = a;
   slv = a->cdepth;
  }
 }
 a = bm;
 if (!a && mk)
 { len = strlen(nm);
  if (free_arr[ix])
  { a = free_arr[ix];
   free_arr[ix] = a->nxt;
   if (a->len < len)
   { a->name = (char *) hmalloc(len+1, ix, 110);
    a->len = len;
   }
   a->typ = 0;
   a->unified = 0;
  } else
  { a = (Arr_var *) hmalloc(sizeof(Arr_var), ix, 111);
   a->name = (char *) hmalloc(len+1, ix, 111);
   a->len = len;
   a->h_mask = (((1<<9))-1);
   a->h_limit = (1<<9)<<3;
   a->ht = (Arr_el **) emalloc((1<<9) * sizeof(Arr_el *), 1);
  }
  strcpy(a->name, nm);
  a->cdepth = Cdepth[ix];
  a->nxt = arr_vars[ix];
  a->size = 0;
  a->all = 0;
  arr_vars[ix] = a;
 }
 return a;
}
static void
resize_array(Arr_var *a, const int ix)
{ Arr_el **n_ht, *e, *f, *g, *lst;
 uint h1, h2;
 uint h_size, h_mask;
 h_size = 2*(a->h_mask + 1);
 h_mask = (h_size-1);
 n_ht = (Arr_el **) hmalloc(h_size * sizeof(Arr_el *), ix, 112);
 for (h2 = 0; h2 <= a->h_mask; h2++)
 { for (e = a->ht[h2]; e; e = f)
  { f = e->nxt;
   h1 = (e->h) & h_mask;
   lst = ((void*)0);
   for (g = n_ht[h1]; g; lst = g, g = g->nxt)
   { if (g->h > e->h)
    { break;
   } }
   if (lst)
   { e->nxt = lst->nxt;
    lst->nxt = e;
   } else
   { e->nxt = n_ht[h1];
    n_ht[h1] = e;
 } } }
 a->h_mask = h_mask;
 a->h_limit = (h_mask+1)<<3;
 a->ht = n_ht;
}
static Arr_el *
get_array_element(Arr_var *a, const char *el, const int mk, const int ix)
{ Arr_el *e, *prev = ((void*)0);
 uint h0 = hasher(el);
 uint h1 = h0&(a->h_mask);
 int len;
 for (e = a->ht[h1]; e; prev = e, e = e->nxt)
 { if (e->h > h0)
  { break;
  }
  if (e->h == h0
  && strcmp(e->a_index, el) == 0)
  { return e;
  }
 }
 if (!mk)
 { return ((void*)0);
 }
 len = strlen(el);
 if (free_els[ix])
 { e = free_els[ix];
  free_els[ix] = e->nxt;
  if (e->len < len)
  { e->a_index = (char *) hmalloc(len+1, ix, 113);
   e->len = len;
  }
  e->val = 0;
  e->p = ((void*)0);
 } else
 { e = (Arr_el *) hmalloc(sizeof(Arr_el), ix, 114);
  e->a_index = (char *) hmalloc(len+1, ix, 114);
  e->len = len;
 }
 e->h = h0;
 strcpy(e->a_index, el);
 e->s = "";
 a->size++;
 e->forw = a->all;
 e->back = 0;
 if (a->all)
 { a->all->back = e;
 }
 a->all = e;
 if (0)
 { printf("add element %s -> %s, size now %d\n",
   a->name, el, a->size);
 }
 if (prev)
 { e->nxt = prev->nxt;
  prev->nxt = e;
 } else
 { e->nxt = a->ht[h1];
  a->ht[h1] = e;
 }
 if (a->size > a->h_limit)
 { resize_array(a, ix);
 }
 return e;
}
static void
set_array_element(Arr_var *a, const char *el, Rtype *rv, const int ix)
{ Arr_el *e;
 e = get_array_element(a, el, 1, ix);
 if (rv->rtyp == UNDEF)
 { rv->rtyp = a->typ;
 }
 switch (rv->rtyp) {
 case UNDEF:
  rv->rtyp = VAL;
 case VAL:
  e->val = rv->val;
  break;
 case STR:
  e->s = rv->s;
  if ((0 ? isdigit((int) rv->s[0]) : ((unsigned)((int) rv->s[0])-'0') < 10))
  { e->val = atoi(e->s);
  } else
  { e->val = 1;
  }
  break;
 case PTR:
  e->p = rv->ptr;
  e->val = 1;
  break;
 case STP:
 case PRCD:
  break;
 default:
  break;
 }
 a->typ = rv->rtyp;
}
static Arr_el *
find_array_element(const char *nm, const char *el, const int ix)
{ Arr_var *a;
 a = find_array(nm, ix, 1);
 return get_array_element(a, el, 1, ix);
}
static void
rm_array_element(const char *nm, const char *el, const int ix)
{ Arr_var *a;
 Arr_el *e, *prv = ((void*)0);
 uint h0, h1;
 a = find_array(nm, ix, 0);
 if (!a)
 { return;
 }
 h0 = hasher(el);
 h1 = h0&(a->h_mask);
 for (e = a->ht[h1]; e; prv = e, e = e->nxt)
 { if (e->h > h0)
  { break;
  }
  if (e->h == h0
  && strcmp(e->a_index, el) == 0
  && a->cdepth == Cdepth[ix])
  {
   if (0)
   { int cnt = 1;
    Arr_el *x;
    printf("prep remove from %s e->back %p e->forw %p  a->all %p\n",
     nm, (void *) e->back, (void *) e->forw, (void *) a->all);
    for (x = a->all; x; x = x->forw)
    { printf("%d	%s	e: %p	f: %p	b: %p\n",
      cnt++, x->a_index, (void *) x,
      (void *) x->forw, (void *) x->back);
   } }
   if (e->back)
   { e->back->forw = e->forw;
   } else
   { a->all = e->forw;
   }
   if (e->forw)
   { e->forw->back = e->back;
    e->forw = 0;
   }
   e->back = 0;
   if (prv)
   { prv->nxt = e->nxt;
   } else
   { a->ht[h1] = e->nxt;
   }
   e->nxt = free_els[ix];
   free_els[ix] = e;
   a->size--;
   if (0)
   { int cnt = 1;
    Arr_el *x;
    printf("removed element %s %s, new size %d -- all %p\n", nm, el,
     a->size, (void *) a->all);
    for (x = a->all; x; x = x->forw)
    { printf("%d	%s	e: %p	f: %p	b: %p\n",
      cnt++, x->a_index, (void *) x,
      (void *) x->forw, (void *) x->back);
   } }
   break;
 } }
}
static void
recycle_els(Arr_var *a, const int ix)
{ Arr_el *e, *f;
 int h;
 for (e = a->all; e; e = f)
 { f = e->forw;
  e->forw = e->back = 0;
  e->nxt = free_els[ix];
  free_els[ix] = e;
 }
 for (h = 0; h <= a->h_mask; h++)
 { a->ht[h] = ((void*)0);
 }
 a->all = 0;
 a->size = 0;
 if (0)
 { printf("recycle elements %s\n", a->name);
 }
}
static Arr_el *
find_array_index(const char *nm, const int n, const int ix)
{ Arr_var *a;
 int cnt;
 static Arr_el *last_e = ((void*)0);
 static const char *last_nm = "";
 static int last_n = 1;
 if (n == last_n + 1
 && strcmp(nm, last_nm) == 0
 && last_e != ((void*)0))
 { last_n++;
  last_e = last_e->forw;
  return last_e;
 }
 a = find_array(nm, ix, 0);
 if (a && a->size >= n)
 { last_e = a->all;
  for (cnt = 0; cnt < n; cnt++)
  { if (!last_e)
   { printf("cobra: error, this cannot happen, find_array_index");
    printf(" %s cnt %d n %d size %d all %p\n",
     nm, cnt, n, a->size, (void *) a->all);
    last_n = 1;
    last_nm = "";
    return ((void*)0);
   }
   last_e = last_e->forw;
  }
  last_n = n;
  last_nm = nm;
  return last_e;
 }
 return ((void*)0);
}
static void
array_unify_name(const char *nm, const int cid)
{ Arr_var *a, *b;
 Arr_el *e, *f;
 Rtype rv;
 int n, j;
 if (Ncore == 1 || !nm)
 { return;
 }
 if (0)
 { fprintf((stderr), "Before:\n");
  for (n = 0; n < Ncore; n++)
  { a = find_array(nm, n, 1);
   fprintf((stderr), "core %d ", n);
   for (j = 0; a && j <= a->h_mask; j++)
   { for (e = a->ht[j]; e; e = e->nxt)
    { f = get_array_element(a, e->a_index, 1, n);
     fprintf((stderr), "[%s : %d : %s : %d] ", e->a_index, f->val, f->s?f->s:"", j);
    }
   }
   fprintf((stderr), "\n");
 } }
 a = find_array(nm, 0, 1);
 if (a)
 { do_lock(cid, 11);
  if (a->unified)
  { do_unlock(cid, 11);
   if (verbose)
   { fprintf((stderr), "error: duplicate call to a_unify for '%s'\n", nm);
   }
   return;
  }
  a->unified = 1;
  do_unlock(cid, 11);
 }
 for (n = 1; n < Ncore; n++)
 { b = find_array(nm, n, 0);
  if (b && a->typ != b->typ)
  { fprintf((stderr), "warning: a_unify, array %s has a different type on cpu %d and %d\n",
    nm, 0, n);
  }
  for (j = 0; b && j <= b->h_mask; j++)
  { for (e = b->ht[j]; e; e = e->nxt)
   { (void) get_array_element(a, e->a_index, 1, 0);
 } } }
 for (j = 0; a && j <= a->h_mask; j++)
 { for (e = a->ht[j]; e; e = e->nxt)
  { memset(&rv, 0, sizeof(Rtype));
   rv.rtyp = a->typ;
   for (n = 0; n < Ncore; n++)
   { b = find_array(nm, n, 1);
    f = get_array_element(b, e->a_index, 1, n);
    rv.val += f->val;
    if (f->s
    && strlen(f->s) > 0
    && !rv.s)
    { rv.s = f->s;
    }
    if (f->p && !rv.ptr)
    { rv.ptr = f->p;
    }
   }
   for (n = 0; n < Ncore; n++)
   { b = find_array(nm, n, 1);
    set_array_element(b, e->a_index, &rv, n);
   }
 } }
 if (0)
 { fprintf((stderr), "After:\n");
  for (n = 0; n < Ncore; n++)
  { a = find_array(nm, n, 1);
   fprintf((stderr), "core %d ", n);
   for (j = 0; a && j <= a->h_mask; j++)
   { for (e = a->ht[j]; e; e = e->nxt)
    { f = get_array_element(a, e->a_index, 1, n);
     fprintf((stderr), "[%s : %d : %s : %d] ", e->a_index, f->val, f->s?f->s:"", j);
    }
   }
   fprintf((stderr), "\n");
 } }
}
static void
add_alist(const char *nm)
{ Alist *v;
 for (v = alist; v; v = v->nxt)
 { if (strcmp(v->nm, nm) == 0)
  { return;
 } }
 v = (Alist *) emalloc(sizeof(Alist), 2);
 v->nm = nm;
 v->nxt = alist;
 alist = v;
}
static void
mk_alist(void)
{ Arr_var *a;
 int j;
 alist = ((void*)0);
 for (j = 0; j < Ncore; j++)
 { for (a = arr_vars[j]; a; a = a->nxt)
  { if (a->cdepth == Cdepth[j])
   { add_alist(a->name);
 } } }
}
int
array_sum_el(const char *nm, const char *el)
{ Arr_var *a;
 Arr_el *e;
 uint h0 = hasher(el);
 uint h1;
 int n, cnt = 0;
 for (n = 0; n < Ncore; n++)
 { a = find_array(nm, n, 0);
  if (!a)
  { continue;
  }
  h1 = h0&(a->h_mask);
  for (e = a->ht[h1]; e; e = e->nxt)
  { if (e->h > h0)
   { break;
   }
   if (e->h == h0
   && strcmp(e->a_index, el) == 0)
   { cnt += e->val;
 } } }
 return cnt;
}
char *
array_ix(const char *a, const int idx, const int ix)
{ Arr_el *e;
 e = find_array_index(a, idx, ix);
 return e?e->a_index:"";
}
int
array_sz(const char *nm, const int ix)
{ Arr_var *a;
 a = find_array(nm, ix, 0);
 if (!a)
 { return 0;
 }
 return (int) a->size;
}
int
is_aname(const char *a, const int ix)
{
 return find_array(a, ix, 0) ? 1 : 0;
}
int
incr_aname_el(Lextok *p, Rtype *ts, const int tp, Rtype *rv, const int ix)
{ Arr_var *a;
 Arr_el *e;
 char *nm = p->s;
 char *el = ts->s;
 a = find_array(nm, ix, 1);
 if (a->typ && a->typ != VAL)
 { printf("array %s converted from type \"%s\" to \"value\"\n",
   a->name, looktyp(a->typ));
 }
 a->typ = VAL;
 e = find_array_element(nm, el, ix);
 if (!e)
 { return 0;
 }
 rv->rtyp = VAL;
 if (tp == 378)
 { e->val++;
 } else if (tp == 379)
 { e->val--;
 } else
 {
 }
 rv->val = e->val;
 return 1;
}
void
array_unify(Lextok *qin, const int cid)
{ Lextok *b = qin->rgt;
 Alist *m;
 if (Ncore <= 1)
 { return;
 }
 if (b)
 { array_unify_name(b->s, cid);
 } else
 { mk_alist();
  for (m = alist; m; m = m->nxt)
  { array_unify_name(m->nm, cid);
 } }
}
void
rm_aname(const char *a, int one, const int ix)
{ Arr_var *b, *bm = ((void*)0), *nxt, *lst = ((void*)0);
 int found = 0;
 if (one)
 { bm = find_array(a, ix, 0);
 }
 for (b = arr_vars[ix]; b; b = nxt)
 { nxt = b->nxt;
  if ((one && b == bm)
  || (!one && b->cdepth > Cdepth[ix]))
  { found++;
   if (bm && bm->cdepth == 0)
   { recycle_els(b, ix);
   } else
   { if (lst)
    { lst->nxt = nxt;
    } else
    { arr_vars[ix] = nxt;
    }
    recycle_els(b, ix);
    b->nxt = free_arr[ix];
    free_arr[ix] = b;
   }
  } else
  { lst = b;
 } }
 if (!found)
 { rm_var(a, one, ix);
 }
}
void
rm_aname_el(Prim **ref_p, Lextok *t, const int ix)
{ char *s;
 ((void)((t->lft->typ == 260) || (__assert_fail("t->lft->typ == NAME", "reference/upstream/src/cobra_array.c", 690, __func__),0)));
 if (!t->rgt)
 { rm_aname(t->lft->s, 1, ix);
  return;
 }
 s = derive_string(ref_p, t->rgt, ix, statstring[ix]);
 rm_array_element(t->lft->s, s, ix);
}
void
set_aname(const Lextok *p, Rtype *ts, Rtype *rv, const int ix)
{ Arr_var *a;
 a = find_array(p->s, ix, 1);
 set_array_element(a, ts->s, rv, ix);
}
void
eval_aname(Prim **ref_p, Lextok *q, Rtype *ts, int ix)
{ Arr_var *a;
 Arr_el *e;
 Rtype tmp;
 if (q->core)
 { eval_prog(ref_p, q->core, &tmp, ix);
  ((void)((tmp.rtyp == VAL) || (__assert_fail("tmp.rtyp == VAL", "reference/upstream/src/cobra_array.c", 718, __func__),0)));
  ix = tmp.val;
 }
 a = find_array(q->lft->s, ix, 0);
 if (!a)
 { ts->rtyp = VAL;
  ts->val = 0;
  return;
 }
 e = get_array_element(a, ts->s, 0, ix);
 if (!e)
 { ts->rtyp = VAL;
  ts->val = 0;
  return;
 }
 ts->rtyp = a->typ;
 switch (a->typ) {
 case VAL:
  ts->val = e->val;
  break;
 case STR:
  ts->s = e->s;
  break;
 case PTR:
  ts->ptr = e->p;
  break;
 case STP:
 case PRCD:
  break;
 default:
  if (0)
  { fprintf((stderr), "line %d: warning: unexpected type for array %s: '",
    q->lnr, q->lft->s);
   what_type((stderr), a->typ);
   fprintf((stderr), "'\n");
  }
  ts->rtyp = VAL;
  ts->val = e->val;
  break;
 }
}
void
new_array(char *s, int ix)
{ Arr_var *a = find_array(s, ix, 1);
 if (a)
 { if (verbose)
  { printf("global array %s[]\n", s);
  }
  a->cdepth = 0;
 } else
 { fprintf((stderr), "error: global decl of %s[] failed\n", s);
 }
}
void
ini_arrays(void)
{ static int vmax;
 if (Ncore > vmax)
 { vmax = Ncore;
  arr_vars = ((void*)0);
 }
 if (!arr_vars)
 { arr_vars = (Arr_var **) emalloc((Ncore+1) * sizeof(Arr_var *), 3);
  free_arr = (Arr_var **) emalloc((Ncore+1) * sizeof(Arr_var *), 4);
  free_els = (Arr_el **) emalloc((Ncore+1) * sizeof(Arr_el *), 5);
  statstring = (char **) emalloc((Ncore+1) * sizeof(char *), 6);
  int i;
  for (i = 0; i < (Ncore+1); i++)
  { statstring[i] = (char *) emalloc(512 * sizeof(char), 7);
  }
 }
}
void
prepopulate(int k, const int ix)
{ Arr_var *a;
 for (a = free_arr[ix]; a; a = a->nxt)
 { k--;
 }
 while (k-- >= 0)
 { a = (Arr_var *) emalloc(sizeof(Arr_var), 8);
  a->h_mask = (((1<<9))-1);
  a->h_limit = (1<<9)<<3;
  a->ht = (Arr_el **) emalloc((1<<9) * sizeof(Arr_el *), 9);
  a->nxt = free_arr[ix];
  free_arr[ix] = a;
 }
}
int
do_split(char *str, const char *nm, const char *sep, Rtype *rv, const int ix)
{ Arr_var *v;
 int nflds = 0;
 char *to, *frm;
 char nr[32];
 rm_aname(nm, 1, ix);
 v = find_array(nm, ix, 1);
 if (strlen(str) == 0
 || strlen(sep) != 1)
 { return 0;
 }
 rv->rtyp = STR;
 frm = to = str;
 while (*to != '\0')
 { if (*to == *sep)
  { *to = '\0';
   sprintf(nr, "%d", nflds++);
   rv->s = (char *) hmalloc(strlen(frm)+1, ix, 111);
   strcpy(rv->s, frm);
   set_array_element(v, nr, rv, ix);
   *to = ',';
   frm = ++to;
  } else
  { to++;
 } }
 if (strlen(frm) > 0)
 { sprintf(nr, "%d", nflds++);
  rv->s = (char *) hmalloc(strlen(frm)+1, ix, 111);
  strcpy(rv->s, frm);
  set_array_element(v, nr, rv, ix);
 }
 v->typ = STR;
 return nflds;
}
void
wrap_stats(void)
{
}
