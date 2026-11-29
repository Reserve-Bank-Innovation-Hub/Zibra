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
FHtab **flist;
static int path = 1;
static FList *find_match(FList *);
static FList *last_fct;
static void
add_def(const Prim *c, const Prim *r, const int ix)
{ FHtab *n;
 FList *q, *prev_n = 0;
 int m;
 const Prim *x;
 char *s = r->txt;
 char *y = (char *) 0;
 ((void)((ix >= 0 && ix < Ncore) || (__assert_fail("ix >= 0 && ix < Ncore", "reference/upstream/src/cobra_fcg.c", 26, __func__),0)));
 if (cplusplus)
 { x = r;
  if (x
  && x->prv
  && strcmp(x->prv->txt, "::") == 0)
  { x = x->prv->prv;
   if (x
   && strcmp(x->typ, "ident") == 0)
   { y = x->txt;
 } } }
 m = hasher(s) & (512 - 1);
 n = flist[ix];
 if (n)
 for (q = n->fht[m]; q; prev_n = q, q = q->nxt)
 { int cmp = strcmp(q->nm, s);
  if (cmp > 0)
  { break;
  }
  if (cmp == 0
  && strcmp(q->p->fnm, r->fnm) == 0
  && (!cplusplus
  || !y
  || !q->ns
  || strcmp(q->ns, y) == 0))
  { return;
 } }
 q = (FList *) hmalloc(sizeof(FList), ix, 115);
 q->nm = (char *) hmalloc(strlen(s)+1, ix, 115);
 strcpy(q->nm, s);
 q->p = (Prim *) r;
 q->q = c;
 if (cplusplus && y)
 { q->ns = (char *) hmalloc(strlen(y)+1, ix, 116);
  strcpy(q->ns, y);
 }
 if (!prev_n)
 { q->nxt = flist[ix]->fht[m];
  flist[ix]->fht[m] = q;
 } else
 { q->nxt = prev_n->nxt;
  prev_n->nxt = q;
 }
 last_fct = q;
}
static void
add_caller(Prim *r, Prim *x, const int ix)
{ FList *c = (FList *) 0;
 char *fct = x->txt;
 char *ns = (char *) 0;
 ((void)((ix >= 0 && ix < Ncore) || (__assert_fail("ix >= 0 && ix < Ncore", "reference/upstream/src/cobra_fcg.c", 86, __func__),0)));
 if (!last_fct)
 { return;
 }
 if (cplusplus
 && x->prv
 && x->prv->prv
 && strcmp(x->prv->txt, "::") == 0
 && strcmp(x->prv->prv->typ, "ident") == 0)
 { ns = x->prv->prv->txt;
 } else
 { ns = last_fct->nm;
 }
 for (c = last_fct->calls; c; c = c->nxt)
 { if (strcmp(c->nm, fct) == 0
  && (!cplusplus
   || !ns
   || !last_fct->ns
   || strcmp(ns, last_fct->ns) == 0))
  { return;
 } }
 c = (FList *) hmalloc(sizeof(FList), ix, 117);
 c->p = r;
 c->nm = fct;
 c->ns = ns;
 c->nxt = last_fct->calls;
 last_fct->calls = c;
}
void *
fct_defs_range(void *arg)
{ Prim *ptr, *q, *z, *t;
 Prim *r, *from, *upto;
 int *i = (int *) arg;
 int preansi = 0;
 int Cnt = 0;
 char *ofnm = "";
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 for (r = from; r && r->seq <= upto->seq; r = r->nxt)
 {
__zibra_label("More"); if (Ncore == 1
  && !no_match && !no_display
  && Nfiles > 10000
  && r->fnm
  && strcmp(r->fnm, ofnm) != 0)
  { ofnm = r->fnm;
   Cnt++;
   if ((Cnt%(Nfiles/10)) == 0)
   { printf("%d of %d files (%.2f%%)\n",
     Cnt, Nfiles, ((100.0*(float)Cnt)/(float)Nfiles));
  } }
  if (r->typ)
  { if (strcmp(r->typ, "cpp") == 0 && !parse_macros)
   { while (r && r->nxt && r != r->nxt
    && strcmp(r->txt, "EOL") != 0
    && strcmp(r->txt, "EOF") != 0)
    { r = r->nxt;
    }
    continue;
   }
   if (strcmp(r->typ, "ident") != 0)
   { continue;
  } }
  if (cplusplus)
  { if (r->round > 0)
   { continue;
   }
   if (r->prv)
   { t = r->prv;
    if (t->txt)
    { if (strcmp(t->txt, ",") == 0
     || strcmp(t->txt, ".") == 0)
     { continue;
     }
     while (t && t->seq > 0 && strcmp(t->txt, "*") == 0)
     { t = t->prv;
    } }
    if (t->typ
    && strcmp(t->typ, "type") != 0
    && t->prv
    && strcmp(t->prv->txt, ">") == 0)
    { continue;
    }
   }
   if (r->txt
   && strcmp(r->txt, "throw") == 0)
   { continue;
   }
  }
  ptr = r;
  r = r->nxt;
  if (!r
  || strcmp(r->txt, "(") != 0
  || !r->jmp)
  { r = ptr;
   continue;
  }
  q = r->jmp;
  preansi = 0;
  for (t = r->nxt; t != q; t = t->nxt)
  { if (t->typ)
   { if (strcmp(t->typ, "type") == 0)
    { preansi |= 1|2;
     break;
    }
    if (strcmp(t->typ, "ident") == 0)
    {
     preansi |= 1;
  } } }
  if (!(preansi & 2) && (preansi & 1))
  { preansi = 1;
  } else
  { preansi = 0;
  }
  if (cplusplus)
  { while (q && q->nxt && q->nxt->typ && strcmp(q->nxt->typ, "qualifier") == 0)
   { q = q->nxt;
   }
   if (q
   && q->nxt
   && strcmp(q->nxt->txt, "throw") == 0)
   { int mx_cnt = 50;
    q = q->nxt;
    if (q->jmp)
    { q = q->jmp;
    } else
    { while (q->nxt
     && q->curly == ptr->curly
     && strcmp(q->nxt->txt, "{") != 0
     && strcmp(q->nxt->txt, ";") != 0
     && mx_cnt-- > 0)
     { q = q->nxt;
  } } } }
  if (!q
  || !q->nxt
  || q->curly != ptr->curly)
  { continue;
  }
  z = q->nxt;
  if (cplusplus)
  { while (z && z != z->nxt && z->typ && strcmp(z->typ, "specifier") == 0)
   { z = z->nxt;
    if (strcmp(z->txt, "(") == 0
    && z->jmp != ((void*)0))
    { z = z->jmp->nxt;
   } }
  }
  if (preansi
  && z
  && z->typ
  && z->txt
  && (strcmp(z->typ, "type") == 0
  || strcmp(z->txt, "struct") == 0
  || strcmp(z->txt, "register") == 0))
  { while (z && z != z->nxt && strcmp(z->txt, "{") != 0)
   { if (z->txt[0] == '(')
    { r = r->nxt;
     if (r && r->seq <= upto->seq)
     { __zibra_goto("More");
     }
     return ((void*)0);
    }
    z = z->nxt;
  } }
  if (z && strcmp(z->txt, "{") == 0 && (cplusplus || z->curly == 0))
  { add_def(z, ptr, *i);
  } else if (r->curly > 0 && !no_caller_info)
  { add_caller(r, ptr, *i);
  } else
  {
 } }
 return ((void*)0);
}
static void
print_marked(const int val)
{ FILE *fd = (FILE *) 0;
 FList *f, *g, *h;
 int nodes = 0;
 int edges = 0;
 int n, ix;
 if (!cobra_target
 && (fd = fopen(CobraDot, "a")) == ((void*)0))
 { fprintf((stderr), "error: cannot create output file '%s'\n", CobraDot);
  return;
 }
 if (fd)
 { fprintf(fd, "digraph fcg {\n");
 }
 for (ix = 0; ix < Ncore; ix++)
 for (n = 0; n < 512; n++)
 for (f = flist[ix]->fht[n]; f; f = f->nxt)
 { if (f->marked == val && f->calls)
  { nodes++;
   f->p->mark = 1;
   for (g = f->calls; g; g = g->nxt)
   { if ((h = find_match(g)) == ((void*)0))
    { continue;
    }
    if (h->marked == val)
    { if (fd)
     { fprintf(fd, "  %s_ -> %s_;\t// :: %s\n",
       f->nm, h->nm, f->ns?f->ns:"");
      edges++;
 } } } } }
 if (fd)
 { fprintf(fd, "}\n");
  fclose(fd);
 }
 if (nodes > 0 && edges > 0)
 { if (nodes <= 32)
  { if (system(ShowDot) < 0)
   { perror(ShowDot);
   }
   sleep(1);
   unlink(CobraDot);
  } else
  { printf("wrote: %s (%d nodes, %d edges)\n",
    CobraDot, nodes, edges);
   printf("view with: !%s\n", ShowDot);
 } }
}
static void
call_graph(void)
{ FList *f, *g;
 int n, ix;
 for (ix = 0; ix < Ncore; ix++)
 for (n = 0; n < 512; n++)
 for (f = flist[ix]->fht[n]; f; f = f->nxt)
 { f->marked = 1;
  for (g = f->calls; g; g = g->nxt)
  { g->marked = 1;
 } }
 print_marked(1);
}
static void
from_src(FList *f)
{ FList *g, *h;
 if (f->visited)
 { return;
 }
 f->visited = 1;
 f->marked |= 1;
 for (g = f->calls; g; g = g->nxt)
 { if ((h = find_match(g)) != ((void*)0))
  { from_src(h);
 } }
}
static int
find_dest(FList *p, FList *to)
{ FList *f, *h;
 if (p->visited == 2)
 { return 0;
 }
 p->visited = 2;
 if (strcmp(p->nm, to->nm) == 0)
 { fprintf((stderr), " %s", to->nm);
  return 1;
 }
 for (f = p->calls; f; f = f->nxt)
 { if ((h = find_match(f)) != ((void*)0)
  && (h->marked & 1))
  { if (find_dest(h, to))
   { fprintf((stderr), " <- %s", p->nm);
    return 1;
 } } }
 return 0;
}
static void
find_path(FList *fr, FList *to)
{ FList *f, *h;
 fprintf((stderr), "Sample Path:\n");
 for (f = fr->calls; f; f = f->nxt)
 { if ((h = find_match(f)) == ((void*)0))
  { continue;
  }
  if (h->marked & 1)
  { if (find_dest(h, to))
   { fprintf((stderr), " <- %s\n", fr->nm);
    return;
 } } }
 fprintf((stderr), "not found\n");
}
static void
to_dest(FList *t)
{ FList *f, *g, *h;
 int n, ix;
 for (ix = 0; ix < Ncore; ix++)
 for (n = 0; n < 512; n++)
 for (f = flist[ix]->fht[n]; f; f = f->nxt)
 for (g = f->calls; g; g = g->nxt)
 { if ((h = find_match(g)) == ((void*)0))
  { continue;
  }
  if (strcmp(h->nm, t->nm) == 0
  && (!t->ns
  || !f->ns
  || strcmp(t->ns, f->ns) == 0)
  && (!(f->marked&2) || !(h->marked&2)))
  { f->marked |= 2;
   h->marked |= 2;
   to_dest(f);
   break;
 } }
}
static void
from_src_to_dest(FList *s, FList *t)
{
 from_src(s);
 to_dest(t);
 if (path)
 { path = 2;
  find_path(s, t);
  path = 1;
 }
}
static void
clear_flist(void)
{ FList *f, *g;
 int n, ix;
 for (ix = 0; ix < Ncore; ix++)
 for (n = 0; n < 512; n++)
 for (f = flist[ix]->fht[n]; f; f = f->nxt)
 { f->visited = f->marked = 0;
  for (g = f->calls; g; g = g->nxt)
  { g->visited = g->marked = 0;
 } }
}
static FList *
find_match(FList *z)
{
 if (!z->matched)
 { z->matched = find_match_str(z->nm);
 }
 return z->matched;
}
static void
merge_lists(void)
{ FList *f, *nf;
 int n, ix;
 if (!flist)
 { return;
 }
 for (ix = 1; ix < Ncore; ix++)
 for (n = 0; n < 512; n++)
 for (f = flist[ix]->fht[n]; f; f = nf)
 { nf = f->nxt;
  f->nxt = flist[0]->fht[n];
  flist[0]->fht[n] = f;
 }
}
void
fct_defs(void)
{ static int maxn = 0;
 Prim *o_cur = cur;
 int i;
 if (!flist || Ncore > maxn)
 { flist = (FHtab **) emalloc(Ncore * sizeof(FHtab *), 108);
  for (i = 0; i < Ncore; i++)
  { flist[i] = (FHtab *) emalloc(sizeof(FHtab), 108);
   flist[i]->fht = (FList **) emalloc(512 * sizeof(FList *), 108);
  }
  if (Ncore > maxn)
  { maxn = Ncore;
  }
  run_bup_threads(fct_defs_range);
  cur = o_cur;
  merge_lists();
 }
}
char *
fct_which(const Prim *p)
{ FList *f;
 int n, ix;
 if (!flist)
 { fct_defs();
 }
 for (ix = 0; ix < Ncore; ix++)
 for (n = 0; n < 512; n++)
 for (f = flist[ix]->fht[n]; f; f = f->nxt)
 { if (f->p && f->q && f->q->jmp
  && p->lnr >= f->p->lnr
  && p->lnr <= f->q->jmp->lnr
  && strcmp(f->p->fnm, p->fnm) == 0)
  { return f->nm;
 } }
 return "global";
}
FList *
find_match_str(char *s)
{ FList *f, *g = (FList *) 0;
 char *ns = (char *) 0;
 char *os = (char *) 0;
 int cnt = 0;
 int n, ix;
 if ((os = strstr(s, "::")) != ((void*)0))
 { *os = '\0';
   ns = s;
    s = os+strlen("::");
 }
 n = hasher(s) & (512 -1);
 for (ix = 0; ix < Ncore; ix++)
 for (f = flist[ix]->fht[n]; f; f = f->nxt)
 { if (strcmp(f->nm, s) == 0)
  { if (!cplusplus
   || !ns
   || !f->ns
   || strcmp(ns, f->ns) == 0)
   { g = f;
    cnt++;
 } } }
 if (cnt > 1)
 { if (path != 2)
  { fprintf((stderr), "there are %d matches for '%s%s%s':\n",
    cnt, ns?ns:"", ns?"::":"", s);
   cnt = 1;
   for (ix = 0; ix < Ncore; ix++)
   for (f = flist[ix]->fht[n]; f; f = f->nxt)
   { if (strcmp(f->nm, s) != 0)
    { continue;
    }
    if (!cplusplus
    || !ns
    || !f->ns
    || strcmp(ns, f->ns) == 0)
    { fprintf((stderr), "%d\t%s%s%s\n",
      cnt++,
      f->ns?f->ns:"",
      f->ns?"::":"",
      f->nm);
  } } }
  g = (FList *) 0;
 }
 if (os)
 { *os = ':';
 }
 return g;
}
void
fcg(char *from_f, char *to_f)
{ FList *src = (FList *) 0;
 FList *dst = (FList *) 0;
 if (ada)
 { fprintf((stderr), "builtin function fcg is not (yet) available for Ada\n");
  return;
 }
 if (cplusplus)
 { fprintf((stderr), "warning: fcg builtin support is still poor for C++\n");
 }
 if (!flist)
 { fct_defs();
 } else
 { clear_flist();
 }
 if (*from_f && *from_f != '*'
 && (src = find_match_str(from_f)) == ((void*)0))
 { return;
 }
 if (*to_f && *to_f != '*'
 && (dst = find_match_str(to_f)) == ((void*)0))
 { return;
 }
 if (src && !dst)
 { from_src(src);
  print_marked(1);
 } else if (dst && !src)
 { to_dest(dst);
  print_marked(2);
 } else if (src && dst)
 { from_src_to_dest(src, dst);
  path = (path==1)?2:0;
  print_marked(1|2);
  path = (path==2)?1:0;
 } else
 { call_graph();
 }
}
void
findfunction(char *s, char *unused)
{ FList *f;
 if (!flist)
 { fct_defs();
 }
 f = find_match_str(s);
 if (!f)
 { printf("function '%s' not found\n", s);
  return;
 }
 printf("%s:%d-%d:\n",
  f->p->fnm, f->p->lnr,
  f->q->jmp?f->q->jmp->lnr:f->p->lnr);
 if (f->q->jmp
 && f->q->jmp->lnr > f->p->lnr)
 { show_line((stdout), f->p->fnm, 0,
   f->p->lnr-1,
   f->q->jmp->lnr,
   f->p->lnr);
 }
}
void
context(char *s, char *unused)
{ FList *f, *g;
 FILE *fd;
 int n, ix;
 if (!flist)
 { fct_defs();
 }
 f = find_match_str(s);
 if (!f)
 { printf("function '%s' not found\n", s);
  return;
 }
 fd = fopen(CobraDot, "a");
 if (fd)
 { fprintf(fd, "digraph fcontext {\n");
 } else
 { printf("could not create digraph output in %s\n", CobraDot);
 }
 printf("%s:%d-%d\n",
  f->p->fnm, f->p->lnr,
  f->q->jmp?f->q->jmp->lnr:f->p->lnr);
 printf("calls:\n");
 for (g = f->calls; g; g = g->nxt)
 { printf("\t%s:%d: %s()",
   g->p?g->p->fnm:"?",
   g->p?g->p->lnr:0,
   g->nm);
  if (cplusplus
  && g->ns
  && f->ns
  && strcmp(f->ns, g->ns) != 0)
  { printf("	// %s::", g->ns);
  }
  printf("\n");
  if (fd)
  { fprintf(fd, "	%s -> %s;\n",
    f->nm, g->nm);
 } }
 printf("is called by:\n");
 n = hasher(s) & (512 -1);
 for (ix = 0; ix < Ncore; ix++)
 for (f = flist[ix]->fht[n]; f; f = f->nxt)
 { for (g = f->calls; g; g = g->nxt)
  { if (strcmp(g->nm, s) == 0)
   { printf("\t%s:%d: %s()",
     g->p?g->p->fnm:"?",
     g->p?g->p->lnr:0,
     f->nm);
    if (cplusplus
    && f->ns
    && g->ns
    && strcmp(f->ns, g->ns) != 0)
    { printf("	// %s::", g->ns);
    }
    printf("\n");
    if (fd)
    { fprintf(fd, "	%s -> %s;\n",
      f->nm, g->nm);
    }
    break;
 } } }
 if (fd)
 { fprintf(fd, "}\n");
  fclose(fd);
  if (system(ShowDot) < 0)
  { perror(ShowDot);
  }
  sleep(1);
  unlink(CobraDot);
 }
 if (0)
 { printf("Dump:\n");
  for (ix = 0; ix < Ncore; ix++)
  for (f = flist[ix]->fht[n]; f; f = f->nxt)
  for (g = f->calls; g; g = g->nxt)
  { if (strcmp(g->nm, "check_args") == 0
   || strcmp(f->nm, "check_args") == 0)
   { printf("ix %d, fct %s, calls %s\n", ix, f->nm, g->nm);
 } } }
}
