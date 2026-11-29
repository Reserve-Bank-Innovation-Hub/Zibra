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
typedef unsigned int uint;
typedef long regoff_t;

typedef struct re_pattern_buffer {
 size_t re_nsub;
 void *__opaque, *__padding[4];
 size_t __nsub2;
 char __padding2;
} regex_t;
typedef struct {
 regoff_t rm_so;
 regoff_t rm_eo;
} regmatch_t;
int regcomp(regex_t *restrict, const char *restrict, int);
int regexec(const regex_t *restrict, const char *restrict, size_t, regmatch_t *restrict, int);
void regfree(regex_t *);
size_t regerror(int, const regex_t *restrict, char *restrict, size_t);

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
int json_format;
int json_plus;
int nr_json;
int p_matched;
int stream;
char bvars[1024];
char json_msg[1024];
char *glob_te = "";
char *scrub_caption = "";
char *cobra_texpr;
Match *matches;
Match *old_matches;
Named *namedset;
static Bound *free_bound;
static void
cleaned_up(FILE *fd, const char *tp)
{ const char *p = tp;
 while (p && *p != '\0')
 { switch (*p) {
  case '\\':
   fprintf(fd, " ");
   break;
  case '\"':
  case '\'':
   fprintf(fd, "\\");
  default:
   fprintf(fd, "%c", *p);
   break;
  }
  p++;
 }
}
static void
check_bvar(Prim *c)
{ char buf[512];
 if ((c->mark & (4|16)) == 0
 || strlen(c->txt) + 16 >= sizeof(buf)-1)
 { return;
 }
 if (c->mark & 4)
 { sprintf(buf, "->%d", c->lnr);
 } else
 { snprintf(buf, sizeof(buf), "%s %d", c->txt, c->lnr);
 }
 if (strstr(bvars, buf))
 { return;
 }
 if (strlen(c->txt) + strlen(bvars) + 3 < sizeof(bvars))
 { if (bvars[0] != '\0'
  && (c->mark&16))
  { strcat(bvars, ", ");
  }
  strcat(bvars, buf);
 }
}
void
put_bound(Bound *n)
{
 n->bdef = (Prim *) 0;
 n->ref = (Prim *) 0;
 n->aref = (Prim *) 0;
 n->nxt = free_bound;
 free_bound = n;
}
void
clear_bounds(Prim *b)
{
 if (b)
 { clear_bounds(b->bound);
  b->bound = (Prim *) 0;
 }
}
Named *
findset(const char *s, int complain)
{ Named *x;
 char *p;
 int n = 0;
 if ((p = strchr(s, ':')) != ((void*)0))
 { *p = '\0';
 }
 for (x = namedset; x; x = x->nxt)
 { n++;
  if (strcmp(x->nm, s) == 0
  && strlen(x->nm) == strlen(s))
  { return x;
 } }
 if (complain && !json_format && !no_display && !no_match)
 { fprintf((stderr), "named set '%s' not found\n", s);
  fprintf((stderr), "there are %d stored sets: ", n);
  for (x = namedset; x; x = x->nxt)
  { fprintf((stderr), "'%s', ", x->nm);
  }
  fprintf((stderr), "\n");
 }
 return (Named *) 0;
}
int
setexists(const char *s)
{ Named *x;
 for (x = namedset; x; x = x->nxt)
 { if (strcmp(x->nm , s) == 0)
  { return (x->m != ((void*)0))?1:0;
   break;
 } }
 return 0;
}
Bound *
get_bound(void)
{ Bound *n;
 if (free_bound)
 { n = free_bound;
  free_bound = n->nxt;
 } else
 { n = (Bound *) emalloc(sizeof(Bound), 106);
 }
 return n;
}
void
new_named_set(const char *setname)
{ Named *q;
 q = findset(setname, 0);
 if (q)
 { if (verbose)
  { fprintf((stderr), "warning: set name %s already exists\n", q->nm);
    fprintf((stderr), "         the earlier set is now renamed _%s\n", q->nm);
  }
  q->nm = (char *) emalloc(strlen(setname)+2, 100);
  sprintf(q->nm, "_%s", setname);
 }
 q = (Named *) emalloc(sizeof(Named), 100);
 q->nm = (char *) emalloc(strlen(setname)+1, 100);
 strcpy(q->nm, setname);
 q->m = matches;
 q->nxt = namedset;
 namedset = q;
}
void
del_pattern(const char *s, Prim *from, Prim *upto, int cid)
{ Named *x;
 Match *m, *om;
 do_lock(cid, 4);
 x = findset(s, 0);
 if (!x)
 { if (verbose)
  { fprintf((stderr), "warning: del_pattern: no such set '%s'\n", s);
  }
  do_unlock(cid, 4);
  return;
 }
 om = ((void*)0);
 for (m = x->m; m; om = m, m = m->nxt)
 { if (m->from == from
  && m->upto == upto)
  { if (om)
   { om->nxt = m->nxt;
   } else
   { x->m = m->nxt;
   }
   x->cloned = ((void*)0);
   break;
 } }
 if (!m && verbose)
 { fprintf((stderr), "warning: del_pattern: pattern not found in set %s\n", s);
 }
 do_unlock(cid, 4);
}
static void
cobra_export(const Prim *from, const Prim *upto)
{ int n = 0, m = 0;
 Prim *q = (Prim *) from;
 FILE *fd = (track_fd) ? track_fd : (stdout);
 if (!q)
 { return;
 }
 while (q && q->lnr == from->lnr)
 { n++;
  q = q->prv;
 }
 if (upto && upto->seq > from->seq)
 { q = (Prim *) from;
  while (q && q->seq < upto->seq)
  { m++;
   q = q->nxt;
 } }
 fprintf(fd, "    \"cobra\"\t:\t\"%d %d %d\"\n", no_cpp, n, m);
}
static int
json_add(const char *tp, const char *msg, const char *fnm, const int lnr, int pos, int len, int ix)
{ Files *f;
 Prim *p, *q;
 int cnt = 0;
 static char lastname[516];
 f = findfile(fnm);
 if (!f)
 { if (strcmp(lastname, fnm) != 0)
  { fprintf((stderr), "warning: cannot find '%s'\n", fnm);
  }
  strncpy(lastname, fnm, sizeof(lastname)-1);
  return 0;
 }
 p = f->first_token;
 while (p && p != f->last_token)
 { if (p->lnr == lnr)
  { while (p && pos > 1)
   { p = p->nxt;
    pos--;
   }
   if (!p)
   { break;
   }
   p->mark++;
   cnt++;
   q = p;
   while (q && len > 0)
   { q = q->nxt;
    q->mark++;
    cnt++;
    len--;
   }
   if (tp && strlen(tp) > 0)
   { add_pattern(tp, msg, p, q, ix);
   }
   break;
  }
  p = p->nxt;
 }
 return cnt;
}
static int
json_add2(const char *tp, const char *msg, const char *fnm, const int lnr, int ix)
{ Files *f;
 Prim *p;
 int cnt = 0;
 static char lastname[516];
 f = findfile(fnm);
 if (!f)
 { if (strcmp(lastname, fnm) != 0)
  { fprintf((stderr), "warning: cannot find '%s'\n", fnm);
  }
  strncpy(lastname, fnm, sizeof(lastname)-1);
  return 0;
 }
 p = f->first_token;
 while (p && p != f->last_token)
 { if (p->lnr == lnr)
  { while (p && p->lnr == lnr)
   { if (tp && strlen(tp) > 0)
    { add_pattern(tp, msg, p, p, ix);
    }
    p->mark++;
    p = p->nxt;
    cnt++;
   }
   break;
  }
  p = p->nxt;
 }
 return cnt;
}
void
json_import(const char *f, int ix)
{ FILE *fd;
 char *q, buf[1024];
 char fnm[512];
 char Type[512];
 char Msg[512];
 char Src[512];
 int a, b, c, lnr = -1;
 int once = 0;
 int cnt = 0;
 int ntp = 0;
 int nln = 0;
 int nfl = 0;
 int ncb = 0;
 int phase = 0;
 ((void)((ix == 0) || (__assert_fail("ix == 0", "reference/upstream/src/cobra_json.c", 336, __func__),0)));
 if ((fd = fopen(f, "r")) == ((void*)0))
 { fprintf((stderr), "cobra: cannot find file '%s'\n", f);
  return;
 }
__zibra_label("again");
 strcpy(fnm, "");
 strcpy(Type, "");
 strcpy(Msg, "");
 while (fgets(buf, sizeof(buf), fd) != ((void*)0))
 { if ((q = strstr(buf, "\"type\"")) != ((void*)0))
  { q += strlen("\"type\"");
   while (*q != '\0' && *q != '"')
   { q++;
   }
   if (*q == '"')
   { char *r = q+1;
    while (*r != '\0'
    && *r != '"'
    && *r != '\n'
    && !__isspace((int) *r))
    { r++;
    }
    *r = '\0';
    strncpy(Type, q+1, sizeof(Type)-1);
    ntp++;
    if (phase == 1
    && strlen(fnm) > 0 && lnr >= 0)
    { cnt += json_add2(Type, Msg, fnm, lnr, ix);
     strcpy(Type, "");
     lnr = -1;
    }
   }
   continue;
  }
  if ((q = strstr(buf, "\"message\"")) != ((void*)0))
  { q += strlen("\"message\"");
   while (*q != '\0' && *q != '"')
   { q++;
   }
   if (*q == '"')
   { char *r = q+1;
    while (*r != '\0' && *r != '"')
    { r++;
    }
    *r = '\0';
    strncpy(Msg, q+1, sizeof(Msg)-1);
   }
   continue;
  }
  if ((q = strstr(buf, "\"source\"")) != ((void*)0))
  { q += strlen("\"source\"");
   while (*q != '\0' && *q != '"')
   { q++;
   }
   if (*q == '"')
   { char *r = q+1;
    while (*r != '\0' && *r != '"')
    { r++;
    }
    *r = '\0';
    strncpy(Src, q+1, sizeof(Src)-1);
   }
   continue;
  }
  if ((q = strstr(buf, "\"file\"")) != ((void*)0))
  { q += strlen("\"file\"");
   while (*q != '\0' && *q != '"')
   { q++;
   }
   if (*q == '"')
   { char *r = q+1;
    while (*r != '\0' && *r != '"')
    { r++;
    }
    *r = '\0';
    strncpy(fnm, q+1, sizeof(fnm)-1);
    nfl++;
    if (phase == 1
    && strlen(Type) > 0 && lnr >= 0)
    { cnt += json_add2(Type, Msg, fnm, lnr, ix);
     strcpy(fnm, "");
     lnr = -1;
    }
   }
   continue;
  }
  if ((q = strstr(buf, "\"line\"")) != ((void*)0))
  { q += strlen("\"line\"");
   while (*q != '\0' && !(0 ? isdigit((int) *q) : ((unsigned)((int) *q)-'0') < 10))
   { q++;
   }
   if ((0 ? isdigit((int) *q) : ((unsigned)((int) *q)-'0') < 10))
   { lnr = atoi(q);
    nln++;
    if (phase == 1
    && strlen(Type) > 0 && strlen(fnm) > 0)
    { cnt += json_add2(Type, Msg, fnm, lnr, ix);
     strcpy(fnm, "");
     lnr = -1;
    }
   }
   continue;
  }
  if (phase == 0
  && (q = strstr(buf, "\"cobra\"")) != ((void*)0))
  { q += strlen("\"cobra\"");
   q = strchr(q, '"');
   if (q
   && strlen(Type) > 0
   && strlen(fnm) > 0
   && lnr >= 0
   && sscanf(q, "\"%d %d %d\"", &a, &b, &c) == 3)
   { cnt += json_add(Type, Msg, fnm, lnr, b, c, ix);
    ncb++;
    if (no_cpp != a && !once++)
    { fprintf((stderr), "warning: preprocessing is %sabled\n", no_cpp?"dis":"en");
     fprintf((stderr), "warning: but '%s' was written with%s preprocessing\n",
      f, a?"out":"");
     fprintf((stderr), "warning: which can affect location accuray\n");
    }
    strcpy(fnm, "");
    lnr = -1;
   }
 } }
 if (phase == 1
 && strlen(Type) > 0
 && strlen(fnm) > 0
 && lnr >= 0)
 { json_add2(Type, Msg, fnm, lnr, ix);
 }
 fclose(fd);
 if (phase == 0 && ncb == 0)
 { phase = 1;
  if (ntp == 0 || nfl == 0 || nln == 0)
  { if (verbose)
   { fprintf((stderr), "warning: no usable records found (file, line, or cobra fields missing)\n");
   }
  } else
  { if (nfl != nln || ntp != nfl)
   { fprintf((stderr), "warning: not all records have type, file and line fields\n");
   }
   if ((fd = fopen(f, "r")) != ((void*)0))
   { __zibra_goto("again");
 } } }
 if (!no_display && !no_match)
 { printf("imported %d records, marked %d tokens\n", ntp, cnt);
 }
}
void
json_match(const char *setname, const char *te, const char *msg, const Prim *from, const Prim *upto, int first)
{ const char *f = from?from->fnm:"";
 const int ln = from?from->lnr:0;
 FILE *fd = (track_fd) ? track_fd : (stdout);
 if (!te
 || !msg)
 { return;
 }
 if (!first)
 { fprintf(fd, ",\n");
 }
 fprintf(fd, "  { \"type\"\t:\t\"");
  if (setname
  && strlen(setname) > 0)
  { cleaned_up(fd, setname);
  fprintf(fd, "\",\n");
  fprintf(fd, "    \"message\"\t:\t\"");
   cleaned_up(fd, te);
  } else
  { cleaned_up(fd, te);
  fprintf(fd, "\",\n");
  fprintf(fd, "    \"message\"\t:\t\"");
   cleaned_up(fd, msg);
 }
 fprintf(fd, "\",\n");
 if (json_plus)
 { if (strlen(bvars) > 0)
  { fprintf(fd, "    \"bindings\"\t:\t\"");
   cleaned_up(fd, bvars);
   fprintf(fd, "\",\n");
   strcpy(bvars, "");
  }
  fprintf(fd, "    \"source\"\t:\t\"");
  show_line(fd, f, 0, ln, ln, -1);
  fprintf(fd, "\",\n");
 }
 fprintf(fd, "    \"file\"\t:\t\"%s\",\n", f);
 fprintf(fd, "    \"line\"\t:\t%d,\n", ln);
 cobra_export(from, upto);
 fprintf(fd, "  }\n");
}
int
do_markups(const char *setname)
{ Match *m;
 Bound *b;
 int seq = 1;
 int w = 0;
 int p = 0;
 for (m = matches; m; seq++, m = m->nxt)
 { p++;
  if (m->bind)
  { if (verbose && w++ == 0)
   { printf("bound variables matched:\n");
   }
   for (b = m->bind; b; b = b->nxt)
   { w++;
    { if (b->ref)
     { b->ref->mark |= 4;
     } else
     {
    } }
    if (b->bdef)
    { b->bdef->mark |= 16;
    }
    if (verbose)
    { printf("\t%d:%d %s:%d: %s (line %d)\n", seq, w,
      b->ref?b->ref->fnm:"",
      b->ref?b->ref->lnr:0,
      b->ref?b->ref->txt:"",
      b->bdef?b->bdef->lnr:0);
    }
    if (b->nxt == b)
    { b->nxt = 0;
     fprintf((stderr), "internal error: bound variables (%s)\n", setname);
     break;
    }
 } } }
 if (gui)
 { if (strlen(setname) == 0)
  { printf("%d matches\n", p);
  } else
  { printf("%d matches stored in %s (json)\n", p, setname);
  }
 } else if (!json_format && !no_match && !no_display)
 { if (strlen(setname) == 0)
  { printf("%d pattern%s matched\n", p, p!=1?"s":"");
  }
  if (w > 0)
  { printf("%d bound variable%s\n",
    w, (w==1)?"":"s");
 } }
 return p;
}
void
json(const char *te)
{ Prim *sop = (Prim *) 0;
 Prim *q, *mycur;
 int seen = 0;
 FILE *fd = (track_fd) ? track_fd : (stdout);
 memset(bvars, 0, sizeof(bvars));
 fprintf(fd, "[\n");
 for (mycur = prim; mycur; mycur = mycur?mycur->nxt:0)
 { if (mycur->mark)
  { seen |= 2;
  }
  if (!(mycur->mark & 2))
  { continue;
  }
  if (sop)
  { fprintf(fd, ",\n");
  }
  sop = mycur;
  q = mycur;
  if (q->bound)
  { if (strcmp(q->fnm, q->bound->fnm) == 0)
   { sprintf(json_msg, "lines %d..%d", q->lnr, q->bound->lnr);
   } else
   { sprintf(json_msg, "lines %s:%d..%s:%d",
     q->fnm, q->lnr, q->bound->fnm, q->bound->lnr);
   }
   while (q && q->mark > 0)
   { check_bvar(q);
    q = q->nxt;
   }
  } else
  { while (q && q->mark > 0)
   { check_bvar(q);
    if (q->nxt)
    { q = q->nxt;
    } else
    { break;
   } }
   if (strcmp(sop->fnm, q?q->fnm:"") == 0)
   { sprintf(json_msg, "lines %d..%d", sop->lnr, q?q->lnr:0);
   } else
   { sprintf(json_msg, "lines %s:%d..%s:%d",
     sop->fnm, sop->lnr, q?q->fnm:"", q?q->lnr:0);
  } }
  json_match("Patterns", te, json_msg, sop, q, 1);
  seen |= 4;
 }
 if (seen == 2)
 { for (mycur = prim; mycur; mycur = mycur?mycur->nxt:0)
  { if (!mycur->mark)
   { continue;
   }
   sop = mycur;
   while (mycur && mycur->mark)
   { if (mycur->nxt)
    { mycur = mycur->nxt;
    } else
    { break;
   } }
   sprintf(json_msg, "lines %d..%d", sop->lnr, mycur?mycur->lnr:0);
   json_match("Marked", te, json_msg, sop, mycur, 1);
  }
 }
 fprintf(fd, "\n]\n");
}
int unnumbered;
void
show_line(FILE *fdo, const char *fnm, int n, int from, int upto, int tag)
{ FILE *fdi;
 char buf[2048];
 int ln = 0;
 static int wcnt = 1;
 if (tgrep && (tcount || lcount))
 { return;
 }
 if (scrub && strlen(scrub_caption) > 0)
 { fprintf(fdo, "cobra%05d <Med> :%s:%d: %s\n",
   wcnt++, fnm, tag, scrub_caption);
  if (upto == from)
  { return;
 } }
 if ((fdi = fopen(fnm, "r")) == ((void*)0))
 { if (verbose || n < 0)
  { fprintf((stderr), "show_line, cannot open '%s'\n", fnm);
  }
  return;
 }
 while (fgets(buf, sizeof(buf), fdi) && ++ln <= upto)
 { if (ln >= from)
  { if (scrub)
   { if (buf[0] == '\n' || buf[0] == '\r')
    { continue;
    }
    if (strlen(scrub_caption) > 0)
    { fprintf(fdo, "\t");
    } else
    { fprintf(fdo, "cobra%05d <Med> :%s:%d: ",
      wcnt++, fnm, ln);
    }
    fprintf(fdo, "%c", (ln == tag && upto > from)?'>':' ');
    __zibra_goto("L");
   }
   if (n > 0 && !cobra_texpr && !unnumbered)
   { fprintf(fdo, "%3d: ", n);
   }
   if (gui)
   { fprintf(fdo, "%c%s:%05d:  ",
     (ln == tag && upto > from)?'>':' ', fnm, ln);
   } else if (tag >= 0)
   { if (!unnumbered)
    { fprintf(fdo, "%c%5d  ",
      (ln == tag && upto > from)?'>':' ', ln);
    }
   } else
   { char *q, *p = buf;
    while (*p == ' ' || *p == '\t')
    { p++;
    }
    while ((q = strchr(p, '\n'))
    || (q = strchr(p, '\r')))
    { *q = '\0';
    }
    if ((q = strstr(p, "//")) != ((void*)0))
    { *q = '\0';
    }
    cleaned_up(fdo, p);
    continue;
   }
__zibra_label("L"); fprintf(fdo, "%s", buf);
 } }
 fclose(fdi);
}
