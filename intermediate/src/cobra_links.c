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
typedef struct TrackVar TrackVar;
typedef struct Lnrs Lnrs;
typedef struct ThreadLocal_links ThreadLocal_links;
struct Lnrs {
 Prim *nv;
 int fnr;
 Lnrs *nxt;
};
struct TrackVar {
 Lnrs *lst;
 Prim *t;
 int cnt;
 TrackVar *nxt;
};
struct ThreadLocal_links {
 int n;
 int bad_cnt, good_cnt;
 Prim *breakdest;
 Prim *remem[128];
};
static int seen_goto_links;
static int seen_else_links;
static int seen_switch_links;
static int seen_break_links;
static int seen_symbols;
static Lnrs *store_var(TrackVar **, Prim *, int, int);
static ThreadLocal_links *thr;
FILE *track_fd;
static Prim *
skip_cond(Prim *mycur)
{
 while (!(strcmp(mycur->txt, ("(")) == 0))
 { (mycur = mycur?mycur->nxt:((void*)0));
 }
 if (!mycur->jmp)
 { return ((void*)0);
 }
 mycur = mycur->jmp;
 (mycur = mycur?mycur->nxt:((void*)0));
 while ((strcmp(mycur->typ, ("cmnt")) == 0))
 { (mycur = mycur?mycur->nxt:((void*)0));
 }
 return mycur;
}
static Prim *
skip_stmnt(Prim *mycur)
{ Prim *t, *q;
 int lev;
__zibra_label("L1"); if ((strcmp(mycur->txt, ("{")) == 0))
 { if (!mycur->jmp)
  { return ((void*)0);
  }
  mycur = mycur->jmp;
  (mycur = mycur?mycur->nxt:((void*)0));
  if ((strcmp(mycur->txt, ("else")) == 0))
  { (mycur = mycur?mycur->nxt:((void*)0));
   __zibra_goto("L1");
  }
  return mycur;
 }
 if ((strcmp(mycur->txt, ("if")) == 0)
 || (strcmp(mycur->txt, ("for")) == 0)
 || (strcmp(mycur->txt, ("switch")) == 0)
 || (strcmp(mycur->txt, ("while")) == 0))
 { mycur = skip_cond(mycur);
  if (!mycur)
  { return ((void*)0);
  }
  __zibra_goto("L1");
 }
 if ((strcmp(mycur->txt, ("else")) == 0))
 { (mycur = mycur?mycur->nxt:((void*)0));
  __zibra_goto("L1");
 }
 if ((strcmp(mycur->txt, ("do")) == 0))
 { q = mycur;
  lev = 1;
  while (1)
  { t = mycur->nxt;
   if (!t
   || mycur->seq == t->seq)
   { return ((void*)0);
   }
   (mycur = mycur?mycur->nxt:((void*)0));
   if (mycur->curly == q->curly
   && mycur->round == q->round
   && mycur->bracket == q->bracket)
   { if ((strcmp(mycur->txt, ("do")) == 0))
    { lev++;
    }
    if ((strcmp(mycur->txt, ("while")) == 0))
    { lev--;
     if (lev == 0)
     { break;
  } } } }
  mycur = skip_cond(mycur);
  if (!mycur)
  { return ((void*)0);
 } }
 while (!(strcmp(mycur->txt, (";")) == 0))
 { (mycur = mycur?mycur->nxt:((void*)0));
 }
 (mycur = mycur?mycur->nxt:((void*)0));
 while ((strcmp(mycur->typ, ("cmnt")) == 0))
 { (mycur = mycur?mycur->nxt:((void*)0));
 }
 return mycur;
}
static int
empty_case_stmnt(Prim *f)
{
 f = f->nxt;
 while (strcmp(f->txt, ":") != 0)
 { f = f->nxt;
 }
 f = f->nxt;
 while (strcmp(f->typ, "cmnt") == 0)
 { f = f->nxt;
 }
 if (strcmp(f->txt, "case") == 0
 || strcmp(f->txt, "default") == 0
 || strcmp(f->txt, "}") == 0)
 { return 1;
 }
 return 0;
}
static void
connect_gotos(TrackVar *Gt, TrackVar *Lb)
{ TrackVar *p, *q;
 Lnrs *lnr, *gnr;
 Prim *s;
 int cmp;
 for (p = Gt; p; p = p->nxt)
 { for (q = Lb; q; q = q->nxt)
  { cmp = strcmp(p->t->txt, q->t->txt);
   if (cmp > 0)
   { continue;
   }
   if (cmp < 0)
   { break;
   }
   for (gnr = p->lst; gnr; gnr = gnr->nxt)
   for (lnr = q->lst; lnr; lnr = lnr->nxt)
   { if (lnr->fnr == gnr->fnr)
    { s = gnr->nv->prv;
     s->bound = lnr->nv;
     break;
 } } } }
}
static Lnrs *
store_var(TrackVar **lst, Prim *v, int tag, int cid)
{ TrackVar *p, *n, *prv = ((void*)0);
 Lnrs *q = ((void*)0);
 int c;
 ((void)((lst && v) || (__assert_fail("lst && v", "reference/upstream/src/cobra_links.c", 191, __func__),0)));
 do_lock(cid, 10);
 for (p = *lst; p; prv = p, p = p->nxt)
 { if (!p->t || !p->t->txt)
  { continue;
  }
  c = strcmp(v->txt, p->t->txt);
  if (c == 0
  && strcmp(p->t->fnm, v->fnm) == 0)
  { if (tag)
   { p->cnt |= tag;
   } else
   { p->cnt++;
   }
   if (v->lnr != p->t->lnr)
   { q = (Lnrs *) hmalloc(sizeof(Lnrs), cid, 119);
    q->nxt = p->lst;
    q->nv = v;
    p->lst = q;
   }
   do_unlock(cid, 10);
   return q;
  }
  if (c < 0)
  { break;
 } }
 n = (TrackVar *) hmalloc(sizeof(TrackVar), cid, 120);
 n->t = v;
 n->lst = (Lnrs *) hmalloc(sizeof(Lnrs), cid, 120);
 n->lst->nv = v;
 if (tag)
 { n->cnt = tag;
 } else
 { n->cnt = 1;
 }
 if (prv)
 { n->nxt = prv->nxt;
  prv->nxt = n;
 } else
 { n->nxt = *lst;
  *lst = n;
 }
 do_unlock(cid, 10);
 return n->lst;
}
static void
break_links_range(Prim *from, Prim *upto, int cid)
{ Prim *mycur, *b;
 ThreadLocal_links *ptr;
 ptr = &thr[cid];
 ptr->breakdest = from;
 ptr->remem[0] = from;
 ptr->bad_cnt = 0;
 ptr->good_cnt = 0;
 mycur = from;
 while ((mycur = mycur?mycur->nxt:((void*)0)) && mycur->seq <= upto->seq)
 { if ((strcmp(mycur->txt, ("}")) == 0))
  { if (mycur->nxt == ptr->breakdest)
   { if (ptr->n > 0)
    { ptr->n--;
     ptr->breakdest = ptr->remem[ptr->n];
    } else
    { ptr->breakdest = from;
   } }
   if (mycur->curly == 0)
   { ptr->n = 0;
    ptr->breakdest = from;
    ptr->remem[0] = ptr->breakdest;
   }
   continue;
  }
  if (!(strcmp(mycur->typ, ("key")) == 0))
  { continue;
  }
  if ((strcmp(mycur->txt, ("while")) == 0))
  { b = mycur->nxt;
   while (strcmp(b->txt, "(") != 0)
   { b = b->nxt;
   }
   b = b->jmp;
   b = b->nxt;
   if (strcmp(b->txt, ";") == 0)
   { continue;
  } }
  if ((strcmp(mycur->txt, ("for")) == 0)
  || (strcmp(mycur->txt, ("while")) == 0)
  || (strcmp(mycur->txt, ("switch")) == 0))
  {
__zibra_label("L"); mycur = mycur->nxt;
   while (!(strcmp(mycur->txt, ("(")) == 0))
   { mycur = mycur->nxt;
   }
   mycur = mycur->jmp;
   mycur = mycur->nxt;
   while ((strcmp(mycur->typ, ("cmnt")) == 0))
   { mycur = mycur->nxt;
   }
   if ((strcmp(mycur->txt, ("{")) == 0) && mycur->jmp)
   { ptr->remem[ptr->n] = ptr->breakdest;
    ptr->breakdest = mycur->jmp->nxt;
    ptr->n++;
   } else
   { if ((strcmp(mycur->txt, ("for")) == 0)
    || (strcmp(mycur->txt, ("while")) == 0)
    || (strcmp(mycur->txt, ("switch")) == 0)
    || (strcmp(mycur->txt, ("if")) == 0))
    { __zibra_goto("L");
    }
    if ((strcmp(mycur->txt, ("do")) == 0))
    { __zibra_goto("M");
    }
   }
   continue;
  }
  if ((strcmp(mycur->txt, ("do")) == 0))
  {
__zibra_label("M"); mycur = mycur->nxt;
   while ((strcmp(mycur->typ, ("cmnt")) == 0))
   { mycur = mycur->nxt;
   }
   if ((strcmp(mycur->txt, ("{")) == 0) && mycur->jmp)
   { ptr->remem[ptr->n] = ptr->breakdest;
    ptr->breakdest = mycur->jmp->nxt;
    ptr->n++;
   } else
   { if ((strcmp(mycur->txt, ("for")) == 0)
    || (strcmp(mycur->txt, ("while")) == 0)
    || (strcmp(mycur->txt, ("switch")) == 0)
    || (strcmp(mycur->txt, ("if")) == 0))
    { __zibra_goto("L");
    }
    if ((strcmp(mycur->txt, ("do")) == 0))
    { __zibra_goto("M");
    }
   }
   continue;
  }
  if ((strcmp(mycur->txt, ("break")) == 0))
  { if (ptr->breakdest->seq != from->seq)
   { if (mycur->bound != ((void*)0))
    { if (mycur->bound != ptr->breakdest)
     { ptr->bad_cnt++;
     } else
     { ptr->good_cnt++;
    } }
    mycur->bound = ptr->breakdest;
   } else if (verbose)
   { printf("%s:%d: invalid break statement?\n",
     mycur->fnm, mycur->lnr);;
   }
   continue;
 } }
 if (ptr->n != 0)
 { printf("cobra: internal error, nesting: n=%d\n", ptr->n);
 }
 if (verbose && ptr->bad_cnt)
 { printf("bad cnt: %d, good cnt %d\n", ptr->bad_cnt, ptr->good_cnt);
 }
}
static void
goto_links_range(Prim *from, Prim *upto, int cid)
{ TrackVar *Goto = 0;
 TrackVar *Label = 0;
 Lnrs *ln;
 char *ofnm;
 Prim *mycur, *q, *qq;
 int fnr = 0;
 mycur = from;
 ofnm = mycur->fnm;
 while ((mycur = mycur?mycur->nxt:((void*)0)) && mycur->seq <= upto->seq)
 {
  if (strcmp(mycur->fnm, ofnm) != 0)
  { connect_gotos(Goto, Label);
   Label = Goto = ((void*)0);
   ofnm = mycur->fnm;
   fnr = 0;
  }
  if (mycur->curly == 0
  && (strcmp(mycur->txt, ("{")) == 0))
  { fnr++;
  }
  if ((strcmp(mycur->txt, ("goto")) == 0))
  { (mycur = mycur?mycur->nxt:((void*)0));
   ln = store_var(&Goto, mycur, 0, cid);
   if (ln)
   { ln->fnr = fnr;
  } }
  if ((strcmp(mycur->txt, (":")) == 0))
  { q = mycur->prv;
   if (strcmp(q->typ, "ident") != 0)
   { continue;
   }
   qq = q;
   do { q = q->prv;
   } while (strcmp(q->typ, "cmnt") == 0);
   if (q->txt[1] == '\0')
   switch (q->txt[0]) {
   case ';':
   case ':':
   case '}':
   case '{':
   case ')':
    ln = store_var(&Label, qq, 0, cid);
    if (ln)
    { ln->fnr = fnr;
    }
    break;
   default:
    break;
   }
   continue;
 } }
 connect_gotos(Goto, Label);
}
static void
else_links_range(Prim *from, Prim *upto)
{ Prim *q, *mycur;
 mycur = from;
 while ((mycur = mycur?mycur->nxt:((void*)0)) && mycur->seq <= upto->seq)
 {
  if ((strcmp(mycur->txt, ("if")) == 0))
  { q = mycur;
   mycur = skip_cond(q);
   if (!mycur)
   { break;
   }
   while ((strcmp(mycur->typ, ("cmnt")) == 0))
   { (mycur = mycur?mycur->nxt:((void*)0));
   }
   if ((strcmp(mycur->txt, ("{")) == 0))
   { mycur = mycur->jmp;
    (mycur = mycur?mycur->nxt:((void*)0));
   } else
   {
    mycur = skip_stmnt(mycur);
   }
   if (!mycur)
   { break;
   }
   if ((strcmp(mycur->txt, ("else")) == 0))
   { q->bound = mycur->nxt;
   } else
   { q->bound = mycur;
   }
   mycur = q;
  } else if ((strcmp(mycur->txt, ("else")) == 0))
  { q = mycur;
   (mycur = mycur?mycur->nxt:((void*)0));
   mycur = skip_stmnt(mycur);
   if (!mycur)
   { break;
   }
   q->bound = mycur;
   mycur = q;
 } }
}
static void
switch_links_range(Prim *from, Prim *upto)
{ Prim *mycur, *q, *e, *lastcase = ((void*)0);
 int sawdefault;
 mycur = from;
 while ((mycur = mycur?mycur->nxt:((void*)0)) && mycur->seq <= upto->seq)
 {
  if (!(strcmp(mycur->txt, ("switch")) == 0))
  { continue;
  }
  q = mycur;
  mycur = skip_cond(q);
  if (!mycur
  || !(strcmp(mycur->txt, ("{")) == 0))
  { continue;
  }
  e = mycur->jmp;
  if (!e)
  { continue;
  }
  lastcase = ((void*)0);
  sawdefault = 0;
  while (mycur->seq < e->seq)
  { if (mycur->curly == e->curly + 1)
   { if ((strcmp(mycur->txt, ("case")) == 0)
    || (strcmp(mycur->txt, ("default")) == 0))
    { if ((strcmp(mycur->txt, ("default")) == 0))
     { sawdefault = 1;
     }
     if (empty_case_stmnt(mycur))
     { (mycur = mycur?mycur->nxt:((void*)0));
      continue;
     }
     if (lastcase)
     { lastcase->bound = mycur;
     }
     lastcase = mycur;
    }
    if ((strcmp(mycur->txt, ("break")) == 0))
    { mycur->bound = e->nxt;
   } }
   (mycur = mycur?mycur->nxt:((void*)0));
  }
  (mycur = mycur?mycur->nxt:((void*)0));
  while ((strcmp(mycur->typ, ("cmnt")) == 0))
  { (mycur = mycur?mycur->nxt:((void*)0));
  }
  if (lastcase)
  { lastcase->bound = mycur;
  }
  if (!sawdefault)
  { q->bound = mycur;
  }
  mycur = q;
 }
}
static void *
goto_links_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 goto_links_range(from, upto, *i);
 return ((void*)0);
}
static void *
else_links_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 else_links_range(from, upto);
 return ((void*)0);
}
static void *
break_links_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 break_links_range(from, upto, *i);
 return ((void*)0);
}
static void *
switch_links_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 switch_links_range(from, upto);
 return ((void*)0);
}
static void
goto_links(void)
{
 if (seen_goto_links)
 { return;
 }
 seen_goto_links = 1;
 run_threads(goto_links_run);
}
static void
else_links(void)
{
 if (seen_else_links > 0)
 { return;
 }
 seen_else_links = 1;
 run_threads(else_links_run);
}
static void
switch_links(void)
{
 if (seen_switch_links > 0)
 { return;
 }
 seen_switch_links = 1;
 run_threads(switch_links_run);
}
static void
break_links(void)
{ static int lastN = 0;
 if (seen_break_links)
 { return;
 }
 seen_break_links = 1;
 if (lastN < Ncore || !thr)
 { thr = (ThreadLocal_links *) emalloc(Ncore * sizeof(ThreadLocal_links), 68);
  lastN = Ncore;
 } else
 { memset(thr, 0, Ncore * sizeof(ThreadLocal_links));
 }
 run_threads(break_links_run);
}
typedef struct V_ref V_ref;
struct V_ref {
 Prim *nm;
 Prim *loc;
 V_ref *nxt;
};
static int counts[3 +1];
static V_ref *ref_free;
static V_ref ***scope;
static V_ref *params;
static int
likely_decl(Prim *x)
{
 if (x
 && (x->txt[0] == ','
 || x->txt[0] == '='))
 { return 0;
 }
 while (x && x->txt[0] != ';')
 { if (strcmp(x->typ, "type") == 0
  || x->txt[0] == '.'
  || x->txt[0] == '{')
  { return 0;
  }
  if (strcmp(x->txt, "=") == 0)
  { break;
  }
  x = x->nxt;
 }
 return 1;
}
static int
is_it_static(Prim *p)
{
 if (p->round == 0)
 { while (p && p->txt[0] != ';' && p->curly == 0)
  { if (strcmp(p->txt, "static") == 0)
   { return 1;
   }
   p = p->prv;
 } }
 return 0;
}
static int
find_in_list(Prim *v, V_ref *lst, char *s, int n)
{ V_ref *d;
 FILE *fd = (track_fd) ? track_fd : (stdout);
 for (d = lst; d; d = d->nxt)
 { if (strcmp(v->txt, d->nm->txt) == 0)
  { if (strcmp(v->fnm, d->loc->fnm) != 0
   && is_it_static(d->loc))
   { if (0)
    { fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level %d) as %s\n",
     v->fnm, v->lnr, v->txt, s,
     d->loc->fnm, d->loc->lnr, n, d->loc->txt);
    }
    continue;
   }
   if (v != d->nm)
   { if (verbose)
    { fprintf(fd, "%s:%d: '%s'\t%sdeclared at %s:%d (level %d) as %s",
     v->fnm, v->lnr, v->txt, s,
     d->loc->fnm, d->loc->lnr, n, d->loc->txt);
       if (strcmp(v->fnm, d->loc->fnm) != 0)
       { fprintf(fd, "  (extern)");
       }
       fprintf(fd, "\n");
   } }
   v->bound = d->loc;
   return 1;
 } }
 return 0;
}
static V_ref *
v_recycle(V_ref *p)
{ V_ref *q;
 if (!p)
 { return ((void*)0);
 }
 for (q = p; q; q = q->nxt)
 { q->nm = ((void*)0);
  q->loc = ((void*)0);
  if (!q->nxt)
  { q->nxt = ref_free;
   break;
 } }
 ref_free = p;
 return ((void*)0);
}
static V_ref *
v_new(Prim *v, Prim *n)
{ V_ref *p;
 if (ref_free)
 { p = ref_free;
  ref_free = p->nxt;
  p->nxt = 0;
 } else
 { p = (V_ref *) emalloc(sizeof(V_ref), 159);
 }
 p->nm = v;
 p->loc = n;
 return p;
}
static int
all_uppercase(Prim *p)
{ char *s = p->txt;
 int n;
 n = strlen(s);
 if (n > 2
 && s[n-1] == 'h'
 && s[n-2] == '.')
 { return 1;
 }
 while (*s != '\0')
 { if ((0 ? islower((int) *s++) : ((unsigned)((int) *s++)-'a') < 26))
  { return 0;
 } }
 return 1;
}
static void
add_scope(Prim *q, Prim *p, int level, int who)
{ V_ref *y;
 uint h;
 FILE *fd = (track_fd) ? track_fd : (stdout);
 if (all_uppercase(q))
 { return;
 }
 if (level == 0
 && p->round == 1)
 { y = v_new(q, p);
  y->nxt = params;
  params = y;
  if (verbose)
  { fprintf(fd, "+Param '%s' '%s' (%d)\n", q->txt, p->txt, who);
  }
 } else if (p->round == 0)
 { y = v_new(q, p);
  h = hasher(q->txt) & (512 - 1);
  y->nxt = scope[level][h];
  scope[level][h] = y;
  if (verbose)
  { fprintf(fd, "%s:%d: +Scope[%d] '%s' '%s' (%d::%d %d::%d::%d)\n",
    q->fnm, q->lnr, level,
    q->txt, p->txt,
    p->curly, q->curly,
    p->round, q->round,
    who);
 } }
 if (q->bound
 && strcmp(q->bound->txt, "unsigned") != 0
 && strcmp(q->bound->txt, "signed") != 0
 && strcmp(q->bound->txt, p->txt) != 0)
 { if (strcmp(p->typ, "type") != 0
  && strcmp(q->bound->typ, "void") != 0)
  { return;
  }
  if (verbose)
  { fprintf(fd, "%s:%d: bound on '%s' reassigned from '%s' (%s) to '%s' (%s)\n",
    q->fnm, q->lnr, q->txt, q->bound->txt,
    q->bound->typ, p->txt, p->typ);
 } }
 q->bound = p;
}
static void
possible_typedef(Prim *p, int level)
{ Prim *q = p;
 if (p->prv
 && (p->prv->txt[0] == '*'
 || p->prv->txt[0] == ','))
 { return;
 }
 if (p->nxt
 && (p->nxt->txt[0] == ','
 || p->nxt->txt[0] == '('
 || p->nxt->txt[0] == ')'
 || p->nxt->txt[1] == '='))
 { return;
 }
 for (q = q->nxt; q; q = q->nxt)
 {
  if (q->txt[0] == '*'
  || q->txt[0] == ',')
  { continue;
  }
  if (q->txt[0] == ';'
  || strcmp(q->typ, "ident") != 0)
  { break;
  }
  if (0)
  { printf("%s:%d: ident '%s' is likely of type '%s'\n",
    p->fnm, p->lnr, q->txt, p->txt);
  }
  add_scope(q, p, level, 1);
  break;
 }
}
static int
find_decl(Prim *p, int level)
{ Prim *x;
 uint h;
 int n;
 FILE *fd = (track_fd) ? track_fd : (stdout);
 if (0 && p->prv
 && strcmp(p->prv->typ, "type"))
 { p->bound = p->prv;
  return 1;
 }
 x = p->nxt;
 if (x->txt[0] == '('
 || x->txt[0] == ':')
 { return 1;
 }
 x = p->prv;
 if (x)
 if (x->txt[0] == '.'
 || strcmp(x->txt, "goto") == 0
 || strcmp(x->txt, "->") == 0)
 { return 1;
 }
 if (p->round > 0
 && p->prv
 && strcmp(p->prv->typ, "type") == 0)
 { return 1;
 }
 if (find_in_list(p, params, "param ", level))
 { counts[2]++;
  return 1;
 }
 for (n = level; n >= 0; n--)
 {
  h = hasher(p->txt) & (512 - 1);
  if (find_in_list(p, scope[n][h], "", level))
  { if (n > 0)
   { counts[0]++;
   } else
   { counts[1]++;
   }
   return 1;
 } }
 if (!p->bound
 && strcmp(p->txt, "stdin") != 0
 && strcmp(p->txt, "stdout") != 0
 && strcmp(p->txt, "stderr") != 0
 && strstr(p->txt, "_t") == 0
 && !all_uppercase(p))
 { n = strlen(p->txt);
  if (n > 2
  && strcmp(&(p->txt[n-2]), "_t") == 0)
  { return 0;
  }
  if (verbose)
  { fprintf(fd, "%s:%d: '%s'\t, declaration not found (level %d::%d)\n",
   p->fnm, p->lnr, p->txt, level, p->curly);
  }
  counts[3]++;
 }
 return 0;
}
static int
not_prototype(Prim *p)
{
 if (p->round == 0)
 { return 1;
 }
 while (p && p->round > 0)
 { p = p->nxt;
 }
 if (p && p->nxt && p->nxt->txt[0] == ';')
 { return 0;
 }
 return 1;
}
uint
hasher(const char *s)
{ int len = strlen(s);
 uint32_t h = len, tmp;
 int rem;
 rem = len & 3;
 len >>= 2;
 for ( ; len > 0; len--)
 { h += ((((uint32_t)(((const uint8_t *)(s))[1])) << 8) +(uint32_t)(((const uint8_t *)(s))[0]) );
         tmp = (((((uint32_t)(((const uint8_t *)(s+2))[1])) << 8) +(uint32_t)(((const uint8_t *)(s+2))[0]) ) << 11) ^ h;
         h = (h << 16) ^ tmp;
         s += 2*sizeof(uint16_t);
  h += h >> 11;
 }
 switch (rem) {
 case 3: h += ((((uint32_t)(((const uint8_t *)(s))[1])) << 8) +(uint32_t)(((const uint8_t *)(s))[0]) );
  h ^= h << 16;
  h ^= s[sizeof(uint16_t)] << 18;
  h += h >> 11;
  break;
 case 2: h += ((((uint32_t)(((const uint8_t *)(s))[1])) << 8) +(uint32_t)(((const uint8_t *)(s))[0]) );
  h ^= h << 11;
  h += h >> 17;
  break;
 case 1: h += *s;
  h ^= h << 10;
  h += h >> 1;
  break;
 }
 h ^= h << 3;
 h += h >> 5;
 h ^= h << 4;
 h += h >> 17;
 h ^= h << 25;
 h += h >> 6;
 return h;
}
void
var_links(char *unused1, char *unused2)
{ int h, level = 0;
 Prim *x;
 start_timer(0);
 if (seen_symbols)
 { __zibra_goto("done");
 }
 if (!scope)
 { scope = (V_ref ***) emalloc(sizeof(V_ref **) * 128, 115);
  for (h = 0; h < 128; h++)
  { scope[h] = (V_ref **) emalloc(sizeof(V_ref *) * 512, 116);
  }
 } else
 { for (h = 0; h < 128; h++)
  { memset(scope[h], 0, sizeof(V_ref *) * 512);
 } }
 memset(counts, 0, sizeof(counts));
 for (cur = prim; cur; cur = cur?cur->nxt:0)
 {
  switch (cur->txt[0]) {
  case '{':
   level = cur->curly + 1;
   if (level >= 128)
   { fprintf((stderr), "%s:%d: error: scope to deeply nested (max %d)\n",
     cur->fnm, cur->lnr, 128);
    stop_timer(0, 0, "V1");
    return;
   }
   for (h = 0; h < 512; h++)
   { scope[level][h] = v_recycle(scope[level][h]);
   }
   continue;
  case '}':
   level = cur->curly;
   if (level < 0)
   { fprintf((stdout), "%s:%d: error: bad nesting\n",
     cur->fnm, cur->lnr);
    level = 0;
   }
   if (level == 0)
   { params = v_recycle(params);
   }
   continue;
  }
  if ((strcmp(cur->typ, "type") == 0
  || strcmp(cur->typ, "modifier") == 0)
  && cur->bracket == 0)
  { if (strcmp(cur->typ, "modifier") == 0
   && strcmp(cur->nxt->typ, "type") == 0)
   { cur = cur->nxt;
   }
   if (cur->round == 1
   && cur->curly == 0)
   { if (cur->nxt
    && (cur->nxt->txt[0] == ','
    || cur->nxt->txt[0] == '='))
    { continue;
    }
    x = cur;
    while (x && x->round >= 1 && x->txt[0] != ',')
    { if (strcmp(x->typ, "ident") == 0)
     { add_scope(x, cur, level, 2);
     }
     x = x->nxt;
    }
    continue;
   }
   if (cur->round == 0
   && likely_decl(cur->nxt))
   {
__zibra_label("X"); x = cur;
    while (cur && cur->txt[0] != ';')
    { if (strcmp(cur->txt, "=") == 0)
     { cur = cur->nxt;
      while (cur
      && cur->txt[0] != ','
      && cur->txt[0] != ';')
      { if (strcmp(cur->typ, "ident") == 0)
       { (void) find_decl(cur, level);
       }
       switch (cur->txt[0]) {
       case '{':
        level = cur->curly + 1;
        break;
       case '}':
        level = cur->curly;
        break;
       }
       cur = cur->nxt;
      }
      if (cur->txt[0] == ';')
      { continue;
     } }
     if (strcmp(cur->typ, "type") == 0)
     { if (cur->seq != x->seq)
      {
       __zibra_goto("X");
     } }
     if (cur
     && strcmp(cur->typ, "ident") == 0
     && cur->nxt
     && cur->nxt->txt[0] != '('
     && not_prototype(cur))
     { add_scope(cur, x, level, 3);
     }
     cur = cur?cur->nxt:0;
    }
    continue;
  } }
  if (strcmp(cur->typ, "ident") == 0)
  {
   if (!find_decl(cur, level))
   {
    possible_typedef(cur, level);
   }
  }
 }
__zibra_label("done"); if (!no_match)
 { printf("symbols: linked %d params, %d locals, %d globals, %d unknown\n",
   counts[2], counts[0], counts[1], counts[3]);
 }
 seen_symbols = 1;
 stop_timer(0, 1, "V2");
}
void
clear_seen(void)
{
 seen_goto_links = 0;
 seen_else_links = 0;
 seen_switch_links = 0;
 seen_break_links = 0;
 seen_symbols = 0;
 counts[2] = 0;
 counts[0] = 0;
 counts[1] = 0;
 counts[3] = 0;
}
void
set_links(void)
{
 goto_links();
 else_links();
 switch_links();
 break_links();
}
