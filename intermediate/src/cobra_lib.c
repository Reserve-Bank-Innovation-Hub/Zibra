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
 ((void)((no_cpp == 0 || no_cpp == 1) || (__assert_fail("no_cpp == 0 || no_cpp == 1", "reference/upstream/src/cobra_lib.c", 133, __func__),0)));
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
 ((void)((is && p >= 0 && p < 16) || (__assert_fail("is && p >= 0 && p < MAX_RE", "reference/upstream/src/cobra_lib.c", 182, __func__),0)));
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
 n = regcomp(&rex[p], s, 8|1);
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
 ((void)((p >= 0 && p < 16) || (__assert_fail("p >= 0 && p < MAX_RE", "reference/upstream/src/cobra_lib.c", 209, __func__),0)));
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
 ((void)((w >= 0 && w < 16) || (__assert_fail("w >= 0 && w < MAX_RE", "reference/upstream/src/cobra_lib.c", 271, __func__),0)));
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
 FILE *fd = track_fd ? track_fd : (stdout);
 static char totag[2];
 if (z == cur->bound)
 { strcpy(totag, "-");
 } else
 { strcpy(totag, "^");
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
   { snprintf(src, sizeof(src), "  %3d  ", cobra_lnr());
    snprintf(tag, sizeof(tag), " ");
   } else
   { if (scrub)
    { snprintf(src, sizeof(src), "%s:%d: %.2s  ",
       cobra_fnm(), cobra_lnr(),
       (q->lnr == cur->lnr && n > 1)?"> ":"  ");
     memset(tag, ' ', strlen(src));
     tag[strlen(src)] = '\0';
    } else if (unnumbered)
    { strcpy(src, "");
     strcpy(tag, "");
    } else
    { snprintf(src, sizeof(src), "%3d: %.2s%3d  ", seq,
       (q->lnr == cur->lnr && n > 1)?"> ":"  ",
       cobra_lnr());
     snprintf(tag, sizeof(tag), "%3d: ", seq);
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
  { strcat(src, cobra_txt());
   strcat(src, " ");
   for (i = 0; i < strlen(cobra_txt()); i++)
   { if (cur->mark)
    { strcat(tag, ".");
    } else if ((cur > q && cur <= z))
    { strcat(tag, totag);
    } else
    { strcat(tag, " ");
   } }
   strcat(tag, " ");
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
 strcpy(h->s, s);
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
 while (!__isspace((uchar) *in) && *in != '\0')
 { if (*in == '\\'
  && *(in+1) != '\0')
  { in++;
  }
  in++;
 }
 while (__isspace((uchar) *in))
 { *in++ = '\0';
 }
 for (i = 0; qual[i].s; i++)
 { n = strlen(qual[i].s);
  ((void)((n < 2048) || (__assert_fail("n < MAXYYTEXT", "reference/upstream/src/cobra_lib.c", 481, __func__),0)));
  if (strncmp(in, qual[i].s, n) == 0
  && (__isspace((uchar) in[n]) || in[n] == '\0'))
  { *qual[i].param = 1;
   return nextarg(in);
 } }
 return in;
}
static const char *
skipwhite(const char *c)
{
 while (__isspace((uchar) *c))
 { c++;
 }
 return c;
}
static char *
trimline(char *buf)
{ char *c;
 if (!prog_fd)
 { if (((c = strchr(buf, '#')) != ((void*)0)
  && c > buf && __isspace((uchar) *(c-1)))
  || ((c = strrchr(buf, '#')) != ((void*)0)
  && c > buf && __isspace((uchar) *(c-1)))
  || (c = strchr(buf, '\n')) != ((void*)0))
  { do {
    *c-- = '\0';
   } while (c >= buf && __isspace((uchar) *c));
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
  ((void)((*i >= 0 && *i < Ncore && tokrange[*i]) || (__assert_fail("*i >= 0 && *i < Ncore && tokrange[*i]", "reference/upstream/src/cobra_lib.c", 533, __func__),0)));
  ((void)((tokrange[*i]->from && tokrange[*i]->upto) || (__assert_fail("tokrange[*i]->from && tokrange[*i]->upto", "reference/upstream/src/cobra_lib.c", 534, __func__),0)));
 }
 n = global_n;
 r = tokrange[*i];
 if (r && r->from && r->upto)
 { e = r->upto?r->upto->seq:plst->seq;
  for (q = r->from; q && q->seq <= e; q = q->nxt)
  { q->mset[n] = (short) q->mark;
   q->mbnd[n] = q->bound;
 } }
 return ((void*)0);
}
static void
backup(int n)
{
 ((void)((n >= 0 && n < 4) || (__assert_fail("n >= 0 && n < 4", "reference/upstream/src/cobra_lib.c", 553, __func__),0)));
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
 return ((void*)0);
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
 if (!*s || !(0 ? isdigit((uchar) *s) : ((unsigned)((uchar) *s)-'0') < 10))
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
 { ((void)((*i >= 0 && *i < Ncore && z) || (__assert_fail("*i >= 0 && *i < Ncore && z", "reference/upstream/src/cobra_lib.c", 663, __func__),0)));
  ((void)((z->from && z->upto) || (__assert_fail("z->from && z->upto", "reference/upstream/src/cobra_lib.c", 664, __func__),0)));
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
 return ((void*)0);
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
 return ((void*)0);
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
 if (!*s || !(0 ? isdigit((uchar) *s) : ((unsigned)((uchar) *s)-'0') < 10))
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
  { fprintf((stderr), "error: script is recursive %s\n", s);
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
 { fprintf((stderr), "error: stack error %s - %s\n",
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
 return ((void*)0);
}
void
run_threads(void *(*f)(void*))
{ int i;
 if (tokrange == ((void*)0))
 { fprintf((stderr), "error: no tokens\n");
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
 if ((0 ? isdigit((uchar) *t) : ((unsigned)((uchar) *t)-'0') < 10))
 { n = atoi(t);
 } else if ((0 ? isdigit((uchar) *s) : ((unsigned)((uchar) *s)-'0') < 10))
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
  strcpy(lastcall, f->s);
  s = f->s;
 } else if (strlen(s) == 0 || strlen(f->s) == 0)
 { s = lastcall;
 }
 show_line((stdout), s, 0, floc, floc+20, 1);
}
static ArgList *
parse_args(const char *s)
{ ArgList *a = ((void*)0), *t, *last=0;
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
  strcpy(t->nm, b);
  if (!a)
  { a = t;
  } else
  { last->nxt = t;
  }
  last = t;
  s = skipwhite(s);
  if (*s != '\0')
  { if (*s != ',')
   { fprintf((stderr), "error: expecting ',' saw: '%c'\n", *s);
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
 if (c != ((void*)0))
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
 strcpy(s->nm, nm);
 if (c != ((void*)0))
 { *c = '(';
 }
 c = strchr(buf, '#');
 if (c != ((void*)0) && (c == buf || *(c-1) != '\\'))
 { *c = '\0';
 }
 c = strchr(buf, '(');
 if (c != ((void*)0))
 { char *d;
  d = strchr(c, ')');
  if (d == ((void*)0))
  { fprintf((stderr), "error: missing ')' in '%s'\n", buf);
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
  { strcpy(buf, "");
   return 1;
  }
  c = buf;
  x = (Cmd *) emalloc(sizeof(Cmd), 53);
  x->cmd = (char *) emalloc(strlen(c)+1, 54);
  strcpy(x->cmd, c);
  x->work = (char *) emalloc(strlen(c)+1, 55);
  strcpy(x->work, "");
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
    { snprintf(s, len, "%s", n->s);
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
     strcat(s, c);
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
  while ((t = strstr(s, n->nm)) != ((void*)0))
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
  strcpy(s, c);
  return s;
 }
 if (len2 > len)
 { len = len2;
 }
 ((void)((len > 0) || (__assert_fail("len > 0", "reference/upstream/src/cobra_lib.c", 1174, __func__),0)));
 s = t = (char *) emalloc(len * sizeof(char), 57);
 if (cl_var != ((void*)0))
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
 snprintf(z, i, "%s %s %s", f, a, b);
 if ((n = strchr(z, '(')) != ((void*)0))
 { *n++ = ' ';
  while ((f = strchr(n, ',')) != ((void*)0))
  { *f++ = ' ';
   n = f;
  }
  if ((n = strchr(n, ')')) != ((void*)0))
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
 { fprintf((stderr), "error: max nr of script args is %d (ignoring: '%s')\n",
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
   { fprintf((stderr), "error: '%s' takes %d arguments, saw %d\n",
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
 if ((fd = fopen(s, "r")) == ((void*)0))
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
   { fprintf((stderr), "error: bad format for 'def:' '%s'\n", buf);
    strcpy(a, "none");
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
   { fflush((stdout));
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
 snprintf(buf, n, "%s/%s", C_BASE, cobra_target);
 if (strstr(cobra_target, ".cobra") == ((void*)0)
 && strstr(cobra_target, ".def") == ((void*)0))
 { strcat(buf, ".cobra");
 }
 if (!try_read(buf))
 {
  snprintf(buf, n, "%s/%s/%s",
   C_BASE, C_MAIN, cobra_target);
  if (strstr(cobra_target, ".cobra") == ((void*)0)
  && strstr(cobra_target, ".def") == ((void*)0))
  { strcat(buf, ".cobra");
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
  strcpy(dflt, d);
 } else
 { printf("default command too long: %s\n", d);
 }
}
static int
prep_print(char *s)
{ char *t;
 while (*s && !__isspace((uchar) *s))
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
  { fprintf((stderr), "error: missing closing double-quote\n");
   return 0;
  }
  *(t-1) = '\0';
  prefix = s;
  suffix = t;
 } else
 { prefix = t = s;
  while (*t && !__isspace((uchar) *t))
  { t++;
  }
  if (__isspace((uchar) *t))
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
 return ((void*)0);
}
static void
load_map(char *s)
{ FILE *fd;
 char buf[1024];
 char a[1024], b[1024], *ptr;
 int h;
 if ((fd = fopen(s, "r")) == ((void*)0))
 { int formatted_file_name = strlen(s) + strlen(C_BASE) + 2;
  if (formatted_file_name < sizeof(a))
  { snprintf(a, sizeof(a), "%s/%s", C_BASE, s);
   fd = fopen(a, "r");
  } else
  { fprintf((stderr), "error: name too long '%s/%s'\n", C_BASE, s);
  }
  if (fd == ((void*)0))
  { fprintf((stderr), "error: no such file '%s'\n", s);
   return;
 } }
 while (fgets(buf, sizeof(buf), fd))
 { if (sscanf(buf, "%s %s", a, b) != 2)
  { fprintf((stderr), "error: bad map input '%s'\n", buf);
   break;
  }
  h = 0;
  ptr = a;
  while (*ptr != '\0')
  { h += (int) *ptr++;
  }
  Map *m = (Map *) emalloc(sizeof(Map), 62);
  m->txt = (char *) emalloc(strlen(a)+1, 63);
  strcpy(m->txt, a);
  m->typ = (char *) emalloc(strlen(b)+1, 64);
  strcpy(m->typ, b);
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
  && __isspace((uchar) s[n]))
  { return 1;
 } }
 return 0;
}
static char *
check_for_setname(char *s)
{ char *t = s;
 static int NN = 1;
 static char NM[16];
 if ((0 ? isalpha((uchar) *t) : (((unsigned)((uchar) *t)|32)-'a') < 26))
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
 { sprintf(NM, "SN%d", NN++);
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
  && __isspace((uchar) s[n]))
  { *qual[i].param = 1;
   s = check_qualifiers(s+n);
 } }
 if (s
 && (inside_range
 || top_up))
 { fprintf((stderr), "error: no support for ir or top in this context\n");
  return ((void*)0);
 }
 if (s && and_mode && inverse)
 { fprintf((stderr), "error: cannot combine & and no\n");
  return ((void*)0);
 }
 return s;
}
static void
popup_window(const char *fnm, const int lnr)
{ char buf[1024];
 static int warned = 0;
 if ((strlen("window.tcl")
    + strlen(fnm) + 8 + 6) < sizeof(buf))
 { snprintf(buf, sizeof(buf), "window.tcl %s %d &",
   fnm, lnr);
  if (system(buf) != 0 && !warned)
  { printf("command '%s' failed\n", buf);
   warned++;
  }
 } else
 { fprintf((stderr), "error: filename '%s' too long\n", fnm);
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
  { cur->nxt = ((void*)0);
  } else
  { while (cur != ((void*)0) && w < n)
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
 while (*t != '\0' && !__isspace((int) *t))
 { t++;
 }
 if (!__isspace((int) *t))
 { fprintf((stderr), "error: bad format\n");
  return;
 }
 *t = '\0';
 x = findset(s, 0);
 if (!x)
 { if ((!json_format && !no_display && !no_match) && verbose)
  { fprintf((stderr), "warning: no such set '%s'\n", s);
  }
  return;
 }
 t++;
 if (!x->msg
 || strlen(x->msg) < strlen(t))
 { x->msg = (char *) emalloc(strlen(t)+1, 100);
 }
 strcpy(x->msg, t);
}
static int
pre_scan(char *bc)
{ char *a, *b;
 if (prog_fd)
 { if ((a = strstr(bc, "%}")) != ((void*)0))
  { *a = ' ';
   fprintf(prog_fd, "%s\n", bc);
 __zibra_label("L"); fclose(prog_fd);
   if ((prog_fd = fopen(CobraProg, "r")) == ((void*)0))
   { printf("cannot open %s\n", CobraProg);
    return 1;
   }
   prog(prog_fd);
   fclose(prog_fd);
   prog_fd = ((void*)0);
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
  if ((prog_fd = fopen(CobraProg, "w")) == ((void*)0))
  { printf("cannot create %s\n", CobraProg);
   return 1;
  }
  a = strstr(bc+1, "%}");
  if (a != ((void*)0))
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
   while (__isspace((uchar) *bc))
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
   if ((qtr = strstr(bc, "mode=")) != ((void*)0))
   { qtr += 5;
    if (strncmp(qtr, "text", 4) != 0)
    { printf("mode: unrecognized setting\n");
    } else
    { set_textmode();
   } }
   if ((qtr = strstr(bc, "limit=")) != ((void*)0))
   { qtr += 6;
    stream_lim = atoi(qtr);
    printf("stream limit: %d lines\n", stream_lim);
   }
   if ((qtr = strstr(bc, "margin=")) != ((void*)0))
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
  if ((0 ? isdigit((uchar) *bc) : ((unsigned)((uchar) *bc)-'0') < 10))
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
  if (!__isspace((uchar) *(bc+1))
  && strncmp(bc, "track", strlen("track")) != 0)
  { break;
  }
  if (strstr(bc, "stop") != ((void*)0))
  { if (track_fd != ((void*)0))
   { fflush(track_fd);
    fclose(track_fd);
    track_fd = ((void*)0);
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
  if ((b = strchr(a, ' ')) != ((void*)0))
  { *b = '\0';
  }
  if ((b = strchr(a, '\t')) != ((void*)0))
  { *b = '\0';
  }
  if (track_fd != ((void*)0))
  { fclose(track_fd);
  }
  if ((track_fd = fopen(a, "r")) != ((void*)0))
  { fclose(track_fd);
   track_fd = ((void*)0);
   fprintf((stderr), "warning: '%s' exists\n", a);
   fprintf((stderr), "first do:  !rm %s\n", a);
   return 1;
  }
  if ((track_fd = fopen(a, "w")) == ((void*)0))
  { fprintf((stderr), "cannot create '%s'\n", a);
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
    { fprintf((stderr), "Stop: set '%s' does not exist or is empty\n", s);
     return 0;
    }
    return 1;
   } else if (*a != '\0')
   { b = a;
    while (!__isspace((uchar) *b))
    { b++;
    }
    *b++ = '\0';
    while (__isspace((uchar) *b))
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
   { fprintf((stderr), "error, usage, e.g.: 'requires 3.8'\n");
    return 1;
   }
   if (ma < ma2
   || (ma == ma2 && mi < mi2))
   { fprintf((stderr), "error: requires Cobra Version %d.%d -- have %d.%d\n",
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
   while (__isspace((uchar) *bc))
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
  if ((0 ? isdigit((uchar) *bc) : ((unsigned)((uchar) *bc)-'0') < 10))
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
  if (strlen(bc) > 1 && !__isspace((uchar) *(bc+1)))
  { break;
  }
  a = nextarg(bc);
  b = nextarg(a);
  browse(a, b);
  return 1;
 case 'V':
  if (!__isspace((uchar) *(bc+1)))
  { break;
  }
  a = nextarg(bc);
  b = nextarg(a);
  popup_window(a, atoi(b));
  return 1;
 case 'F':
  if (strlen(bc) > 1 && !__isspace((uchar) *(bc+1)))
  { break;
  }
  (void) listfiles(1, nextarg(bc));
  return 1;
 case 'G':
  if (!__isspace((uchar) *(bc+1)))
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
   { fprintf((stderr), "usage: mode tok|src|pre\n");
   }
   return 1;
  }
  break;
 case 'n':
  if (strncmp(bc, "ncore", strlen("ncore")) == 0)
  { char *s = nextarg(bc);
   if ((0 ? isdigit((uchar) *s) : ((unsigned)((uchar) *s)-'0') < 10))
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
      strcpy(scrub_caption, prefix);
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
   while (*bc && !__isspace((uchar) *bc))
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
 { strncpy(bc, dflt, 2048);
 }
 if (strcmp(bc, "%{") != 0 && !prog_fd)
 { inverse = inside_range = 0;
  and_mode = top_only = top_up = 0;
 }
 prefix = suffix = 0;
 did_prep = cnt = 0;
 if (dfd != 0)
 { strcat(bc, "\n");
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
 { strcpy(s, "/tmp/_c_XXXXXX");
  if ((dfd = mkstemp(s)) < 0)
  { fprintf((stderr), "error: cannot create tmp file for script definition\n");
   return 1;
  }
  strcat(bc, "\n");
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
   { fprintf((stderr), "error: ambiguous, need");
    fprintf((stderr), " at least %d chars\n",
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
   __zibra_label("X"); snprintf(specialcase, sizeof(specialcase), "%s %s)", a, b);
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
 if ((r = strchr(buf, '\n')) != ((void*)0))
 { *r = '\0';
 }
 b_cmd = (char *) skipwhite(buf);
 if (!prog_fd)
 { if (*b_cmd != '!'
  && (r = strchr(b_cmd, '#')) != ((void*)0)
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
  { r = ((void*)0);
  } else
  { char *ep = ((void*)0);
   char *sp = strstr(r, "%{");
   if (sp)
   { ep = strstr(sp, "%}");
   }
   while ((r = strchr(r, ';')) != ((void*)0))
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
  fflush((stdout));
  b_cmd = r;
 } while (r && strlen(r) > 0);
 return 1;
}
void
list(char *s, char *t)
{ char *lstfnm = ((void*)0);
 int lstlnr = 0;
 int hit = 0, n = 0, tlnr = 0;
 int lastn = -1, plus = 0, lcnt = 0;
 char *c, *lastfnm = "";
 FILE *fd = (track_fd) ? track_fd : (stdout);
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
  { fprintf((stderr), "error: usage list [n]\n");
   return;
 } }
 if (no_display)
 { return;
 }
 for (cur = prim; !p_stop && cur; cur = cur?cur->nxt:0)
 { if (!cur->mark)
  { lstfnm = ((void*)0);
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
 return ((void*)0);
}
static void
undo(char *s, char *t)
{
 if (*s || *t)
 { fprintf((stderr), "warning: undo takes no arguments\n");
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
    fprintf((stderr), "error: -cpp removed @cmnt tokens\n");
   }
  } else if (is_comments_or_source() == (int) SRC)
  { if (!(warned&2))
   { warned |= 2;
    fprintf((stderr), "error: to see @cmnt tokens, use the 'comments' command first\n");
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
 if (from == ((void*)0)
 || upto == ((void*)0))
 { return ((void*)0);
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
 return ((void*)0);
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
 return ((void*)0);
}
static void
contains(char *s, char *t)
{
 if (inside_range)
 { fprintf((stderr), "error: c[ontains]: unsupported qualifier\n");
  return;
 }
 if (python && top_only)
 { fprintf((stderr), "error: the qualifier 'top' is not supported in python mode\n");
 }
 if (!*s)
 { fprintf((stderr), "error: invalid query -- missing pattern\n");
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
 return ((void*)0);
}
static void
extend(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf((stderr), "error: e[xtend] does not support qualifiers\n");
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
 return ((void*)0);
}
static void
stretch(char *s, char *t)
{
 if (inverse || and_mode)
 { fprintf((stderr), "error: s[tretch]: unsupported qualifier\n");
  return;
 }
 if (!*s)
 { fprintf((stderr), "invalid query - s[tretch] (missing arg)\n");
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
 strcpy(mb, s);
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
 return ((void*)0);
}
static void
mark(char *s, char *t)
{
 if (top_only || top_up)
 { fprintf((stderr), "error: m[ark] does not support qualifiers top or up\n");
  return;
 }
 if (inverse)
 { if (inside_range)
  { fprintf((stderr), "error: m[ark]: cannot combine 'not' and 'ir'\n");
   return;
  }
  if (and_mode)
  { fprintf((stderr), "error: m[ark]: cannot combine 'not' and '&'\n");
   return;
 } }
 if (!*s)
 { fprintf((stderr), "invalid query - mark '%s' - '%s'\n", s, t);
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
 { return ((void*)0);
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
 return ((void*)0);
}
static void
inspect(char *fnm, char *lnr)
{
 if (inverse || inside_range || and_mode)
 { fprintf((stderr), "error: i[nspect] does not take qualifiers\n");
  return;
 }
 if (!*fnm || !*lnr)
 { fprintf((stderr), "invalid query -- i[nspect] fnm lnr\n");
  return;
 }
 global_s = preamble(fnm, 0);
 global_t = preamble(lnr, 1);
 run_bup_threads(inspect_range);
}
static void *
jump_range(void *arg)
{ int *i = (int *) arg;
 Prim *q = ((void*)0), *r, *dest, *from, *upto;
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
 return ((void*)0);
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
 return ((void*)0);
}
static void
next(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf((stderr), "error: n[ext] does not support qualifiers\n");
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
 return ((void*)0);
}
static void
back(char *s, char *t)
{
 if (inverse || top_only || top_up || inside_range || and_mode)
 { fprintf((stderr), "error: b[ack] does not support qualifiers\n");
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
 strcpy(as, s);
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
  fflush((stdout));
 }
 wrap_stats();
 list_stats();
 return ((void*)0);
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
   { fprintf((stderr), "error: saw multiple scripts (can only stream one)\n");
    fprintf((stderr), "error: and initial script does not end with STOP\n");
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
 return ((void*)0);
}
static void
eval(char *s, char *unused)
{ char *ob = b_cmd;
 char *oy = yytext;
 if (inverse || top_only || top_up || inside_range)
 { fprintf((stderr), "error: w[ith]/eval does not support qualifiers\n");
  return;
 }
 if (!*s)
 { fprintf((stderr), "error: w[ith]/eval missing argument\n");
  return;
 }
 b_cmd = yytext = s;
 if (prep_eval())
 { if (!strchr(s, '.'))
  { cnt = -(do_eval(0, 0) + 1);
  } else if (strstr(s, "size"))
  { fprintf((stderr), "error: dot equation contains size()\n");
  } else
  { run_bup_threads(eval_range);
 } }
 b_cmd = ob;
 yytext = oy;
}
static void
with_eval(char *s)
{
 while (__isspace((uchar) *s))
 { s++;
 }
 if (verbose == 1)
 { printf("eval: '%s'\n", s);
 }
 if (*s == '(')
 { int ln = strlen(s)-1;
  ((void)((ln < 2048 -2) || (__assert_fail("ln < MAXYYTEXT-2", "reference/upstream/src/cobra_lib.c", 3572, __func__),0)));
  if (s[ln] != ')')
  { fprintf((stderr), "error: missing ) at end of '%s'\n", s);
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
 fflush((stdout));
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
 if (track_fd != ((void*)0))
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
 ((void)((prog_fd) || (__assert_fail("prog_fd", "reference/upstream/src/cobra_lib.c", 3812, __func__),0)));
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
 { fprintf((stderr), "error: too many regular expressions in eval (%s)\n", s);
  return;
 }
 (void) regstart(0, s);
}
int
regex_match(const int n, const char *s)
{
 ((void)((n >= 0 && n < 16) || (__assert_fail("n >= 0 && n < MAX_RE", "reference/upstream/src/cobra_lib.c", 3836, __func__),0)));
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
struct winsize { unsigned short ws_row, ws_col, ws_xpixel, ws_ypixel; };

typedef unsigned char cc_t;
typedef unsigned int speed_t;
typedef unsigned int tcflag_t;
struct termios {
 tcflag_t c_iflag;
 tcflag_t c_oflag;
 tcflag_t c_cflag;
 tcflag_t c_lflag;
 cc_t c_line;
 cc_t c_cc[32];
 speed_t __c_ispeed;
 speed_t __c_ospeed;
};

speed_t cfgetospeed (const struct termios *);
speed_t cfgetispeed (const struct termios *);
int cfsetospeed (struct termios *, speed_t);
int cfsetispeed (struct termios *, speed_t);
int tcgetattr (int, struct termios *);
int tcsetattr (int, int, const struct termios *);
int tcgetwinsize (int, struct winsize *);
int tcsetwinsize (int, const struct winsize *);
int tcsendbreak (int, int);
int tcdrain (int);
int tcflush (int, int);
int tcflow (int, int);
pid_t tcgetsid (int);

static struct termios n_tio;
static void
re_enable(void)
{
 n_tio.c_lflag |= (0000002 | 0000010);
 n_tio.c_iflag &= ~0000200;
 tcsetattr(0, 0, &n_tio);
 if (system("stty sane") < 0)
 { fprintf((stderr), "cobra: could not reset stty\n");
 }
}
void
noreturn(void)
{
 fprintf((stderr), "cobra: fatal error\n");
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
 snprintf(ShowDot, sizeof(ShowDot), "%s %s%s &", "dot -Tx11", C_TMP, CobraDot);
 snprintf(ShowFsm, sizeof(ShowFsm), "%s %s%s &", "dot -Tx11", C_TMP, FsmDot);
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
  strcpy(buf, cobra_commands);
  (void) one_line(trimline(buf));
  done();
  return;
 }
 if (!gui)
 { tcgetattr(0, &n_tio);
  n_tio.c_lflag &= (~0000002 & ~0000010);
  n_tio.c_lflag |= (0000001);
  tcsetattr(0, 0, &n_tio);
  signal(2, ihandler);
  atexit(re_enable);
 }
 for (;;)
 {
  if (gui)
  { printf("Ready: \n");
     fflush((stdout));
     if (!fgets(buf, sizeof(buf), (stdin)))
     { break;
     }
  } else
  { if (!prog_fd && !no_echo)
     { printf("%c: ", 13);
     }
     n = 0;
     memset(buf, 0, sizeof(buf));
     do {
   m = 0;
   signal(2, ((void (*)(int)) 1));
   ch = fgetc((stdin));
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
    memset(buf, 0, sizeof(buf));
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
    if (fgetc((stdin)) != 91)
    { continue;
    }
    switch (fgetc((stdin))) {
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
       memset(buf, 0, sizeof(buf));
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
     memset(buf, 0, sizeof(buf));
     snprintf(buf, sizeof(buf), "%s", h_ptr->s);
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
  fprintf((stderr), "warning: switching back to source stream\n");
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
  { fprintf((stderr), "error: cpp was disabled on the command-line\n");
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
