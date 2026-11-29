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
typedef struct JumpTbl JumpTbl;
struct JumpTbl {
 Prim *b;
 JumpTbl *nxt;
};
Pre *pre;
Prim *plst;
Prim *cur;
Prim *prim;
int count;
int tfree, tnew;
static Prim *free_tokens[128];
static JumpTbl *jmptbl;
static Files *files[256];
static Files *frr = (Files *) 0;
static int nfh = -1;
int
cobra_nxt(void)
{
 cur = cur?cur->nxt:((void*)0); return (cur != ((void*)0));
}
int
cobra_prv(void)
{
 cur = cur?cur->prv:((void*)0); return (cur != ((void*)0));
}
char *
cobra_txt(void)
{
 return (cur && cur->txt)?cur->txt:"";
}
char *
cobra_bfnm(void)
{ char *z = "";
 if (read_stdin)
 { return "stdin";
 }
 if (cur && cur->fnm)
 { z = strrchr(cur->fnm, '/');
  if (z)
  { z++;
  } else
  { z = cur->fnm;
 } }
 return z;
}
char *
cobra_fnm(void)
{
 return (cur && cur->fnm)?cur->fnm:"";
}
int
cobra_lnr(void)
{
 return cur?cur->lnr:0;
}
char *
cobra_typ(void)
{
 return (cur && cur->typ)?cur->typ:"";
}
int
cobra_rewind(void)
{
 cur = prim; return (cur != ((void*)0));
}
void
cobra_range(Prim *a, Prim *b)
{ Prim *q;
 for (q = a; q->seq <= b->seq; q = q->nxt)
 { printf("%s ", q->txt);
 }
}
void
cobra_tag(Prim *q)
{ Prim *ocur = cur;
 cur = q;
 printf("%s:%d: ", cobra_bfnm(), cobra_lnr());
 cur = ocur;
}
static int
fhash(const char *v)
{ unsigned long h = 0x88888EEFL;
 while (*v != '\0')
 { h ^= ((h << 4) ^ (h >> 28))+ *v++;
 }
 return h ^ (h>>12);
}
void
dogrep(const char *s)
{ Files *f;
 int n, cmd_size;
 char cmd[2048];
 for (n = 0; n < 256; n++)
 for (f = files[n]; f; f = f->nxt)
 { cmd_size = snprintf(((void*)0), 0, "grep -q -n -e  \"%s\" %s",
   s, f->s) + 1;
  if (cmd_size < sizeof(cmd))
  { snprintf(cmd, sizeof(cmd), "grep -q -n -e  \"%s\" %s",
    s, f->s);
   if (system(cmd) == 0)
   { printf("%s:\n", f->s);
   }
   cmd[5] = cmd[6] = ' ';
   if (system(cmd) < 0)
   { printf("cmd '%s' failed\n", cmd);
   }
  } else
  { printf("cobra: error: search pattern too long for file '%s'\n",
    f->s);
   return;
  }
 }
}
char *
check_args(char *s, const char *c_base)
{ Files *f;
 char *c;
 int m, n = strlen(s);
 char *p = strstr(s, "$COBRA");
 char *a = strstr(s, "$ARGS");
 char *q = strstr(s, "$FLAGS");
 if (!a && !p && !q)
 { return s;
 }
 if (p)
 { n += strlen(c_base) + strlen("/../bin_cygwin") - strlen("$COBRA");
 }
 if (a)
 { n += listfiles(0, "") - strlen("$ARGS");
  ((void)((a > p) || (__assert_fail("a > p", "reference/upstream/src/cobra_prim.c", 182, __func__),0)));
 }
 if (q)
 { if (!no_cpp)
  { n += strlen(" -cpp ");
  }
  if (no_display)
  { n += strlen(" -terse ");
  }
  n += strlen(get_preproc(0));
 }
 c = (char *) emalloc((n+2)*sizeof(char), 69);
 if (p)
 { *p = '\0';
  strncpy(c, s, n);
  strcat(c, c_base);
  strcat(c, "/../bin");
  p += strlen("$COBRA");
 } else
 { p = s;
 }
 if (q)
 { *q = '\0';
 }
 if (a)
 { *a = '\0';
  ((void)((strlen(c)+strlen(p) < (ulong) n) || (__assert_fail("strlen(c)+strlen(p) < (ulong) n", "reference/upstream/src/cobra_prim.c", 213, __func__),0)));
  strcat(c, p);
  if (q)
  { if (!no_cpp)
   { char *x = get_preproc(0);
    strcat(c, " -cpp ");
    ((void)((strlen(c)+strlen(x) < (ulong) n) || (__assert_fail("strlen(c)+strlen(x) < (ulong) n", "reference/upstream/src/cobra_prim.c", 220, __func__),0)));
    strcat(c, x);
   }
   if (no_display)
   { strcat(c, " -terse ");
  } }
  if (Nfiles == 0)
  { fprintf((stderr), "error: no $ARGS for '%s'\n", s);
   return (char *) 0;
  }
  for (m = 0; m < 256; m++)
  for (f = files[m]; f; f = f->nxt)
  { ((void)((strlen(c)+strlen(f->s)+2 <= (ulong) n) || (__assert_fail("strlen(c)+strlen(f->s)+2 <= (ulong) n", "reference/upstream/src/cobra_prim.c", 234, __func__),0)));
   strcat(c, " \"");
   strcat(c, f->s);
   strcat(c, "\"");
  }
  p = a + strlen("$ARGS");
 }
 ((void)((strlen(c)+strlen(p) <= (ulong) n) || (__assert_fail("strlen(c)+strlen(p) <= (ulong) n", "reference/upstream/src/cobra_prim.c", 241, __func__),0)));
 strcat(c, p);
 if (!a && q)
 { if (!no_cpp)
  { strcat(c, " -cpp ");
  }
  if (no_display)
  { strcat(c, " -terse ");
 } }
 return c;
}
int
listfiles(int verb, const char *s)
{ Files *f;
 int n, len = 0;
 if (verb && s && strlen(s) > 1)
 { for (n = 0; n < 256; n++)
  for (f = files[n]; f; f = f->nxt)
  { if (strstr(f->s, s) != ((void*)0))
   { printf("  %s\n", f->s);
  } }
  return 0;
 }
 for (n = 0; n < 256; n++)
 for (f = files[n]; f; f = f->nxt)
 { if (verb)
  { printf("  %s\n", f->s);
  } else
  { len += strlen(f->s) +1 +2;
 } }
 return len;
}
Files *
findfile(const char *s)
{ Files *f;
 int n;
 n = fhash(s)&(256 -1);
 for (f = files[n]; f; f = f->nxt)
 { if (strcmp(f->s, s) == 0)
  { return f;
 } }
 return ((void*)0);
}
static void
rebind_curly(Prim *from, Prim *upto)
{ Prim *p;
 JumpTbl *j;
 int cl = 0;
 jmptbl = 0;
 for (p = from; p && p->seq <= upto->seq; p = p->nxt)
 { p->curly = cl;
  if (strcmp(p->txt, "{") == 0)
  { cl++;
   j = (JumpTbl *) emalloc(sizeof(JumpTbl), 70);
   j->b = p;
   j->nxt = jmptbl;
   jmptbl = j;
  }
  if (strcmp(p->txt, "}") == 0)
  { cl = (cl > 0)?cl-1:0;
   p->curly = cl;
   if (jmptbl)
   { jmptbl->b->jmp = p;
    p->jmp = jmptbl->b;
    jmptbl = jmptbl->nxt;
 } } }
}
static int
try_fix(Prim *from, Prim *upto)
{ Prim *p, *q;
 JumpTbl *j;
 int changes_made = 0;
 for (p = from; p && p->seq <= upto->seq; p = p->nxt)
 { if (strcmp(p->txt, "{") == 0)
  { j = (JumpTbl *) emalloc(sizeof(JumpTbl), 71);
   j->b = p;
   j->nxt = jmptbl;
   jmptbl = j;
  }
  if (strcmp(p->txt, "}") == 0)
  { jmptbl = jmptbl?jmptbl->nxt:0;
  }
  if (strcmp(p->typ, "type") != 0
  && strcmp(p->txt, "*") != 0)
  { continue;
  }
  q = p->nxt;
  while (strcmp(q->txt, "*") == 0)
  { q = q->nxt;
  }
  if (strcmp(q->typ, "ident") != 0)
  { continue;
  }
  q = q->nxt;
  if (strcmp(q->txt, "(") != 0
  || q->jmp == ((void*)0))
  { continue;
  }
  q = q->jmp->nxt;
  if (strcmp(q->txt, "{") != 0)
  { continue;
  }
  if (p->curly != 0)
  { if (0)
   { printf("%s:%d seems wrong: %d\n",
     p->fnm, p->lnr, p->curly);
   }
   while (jmptbl)
   { jmptbl->b->jmp = jmptbl->b;
    jmptbl = jmptbl->nxt;
   }
   rebind_curly(p, upto);
   changes_made = 1;
   break;
 } }
 return changes_made;
}
void
fix_imbalance(void)
{ Files *f;
 int n, r;
 int cnt = 10;
 do {
  r = 0;
  for (n = 0; n < 256; n++)
  for (f = files[n]; f; f = f->nxt)
  { if (f->imbalance)
   { if (verbose)
    { printf("%d\t%s\t%d\t%d\n",
      f->imbalance,
      f->s,
      f->first_token->seq,
      f->last_token->seq);
    }
    r += try_fix(f->first_token, f->last_token);
  } }
  if (r && verbose && !no_display)
  { printf("%d files fixed\n", r);
  }
 } while (r > 0 && cnt-- > 0);
 if (cnt <= 0 && r > 0 && !no_display)
 { fprintf((stderr), "warning: not all {} imbalances were patched\n");
  fprintf((stderr), "         run 'fix' for another pass\n");
 }
 if (verbose && !no_display)
 { printf("done\n");
 }
}
static Files *
seen_one(int n, const char *s, int partial)
{ Files *r;
 int i;
 ((void)((n >= 0 && n < 256) || (__assert_fail("n >= 0 && n < NHASH", "reference/upstream/src/cobra_prim.c", 422, __func__),0)));
 if (partial)
 { for (r = files[n]; r; r = r->nxt)
  { if (strstr(r->s, s) != ((void*)0))
   { return r;
  } }
 } else
 { for (i = 0; i < Ncore; i++)
  for (r = pre[i].lex_files[n]; r; r = r->nxt)
  { if (strcmp(r->s, s) == 0)
   { return r;
 } } }
 return (Files *) 0;
}
void
recycle_token(Prim *from, Prim *stopat)
{ Prim *w, *v;
 char *s;
 int ln;
 int cnt = 0;
 for (w = stopat; w && w != from; w = w->prv)
 { if (cnt++ >= stream_margin)
  { break;
 } }
 if (w && w->seq > from->seq)
 { stopat = w;
 }
 for (w = from; w && w != stopat; w = v)
 { v = w->nxt;
  ln = w->len;
  s = w->txt;
  memset(w, 0, sizeof(Prim));
  w->txt = s;
  w->len = ln;
  if (ln > 0 && ln < 128)
  { w->nxt = free_tokens[ln];
   free_tokens[ln] = w;
  } else
  { w->nxt = free_tokens[0];
   free_tokens[0] = w;
  }
 }
}
static int
new_prim(const char *s, const char *t, int cid)
{ Prim *p;
 int ln;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prim.c", 487, __func__),0)));
 if (!all_headers
 && strstr(pre[cid].lex_fname, "/usr/") != ((void*)0)
 && strncmp(pre[cid].lex_fname, "./", 2) != 0)
 { return 0;
 }
 ln = s?strlen(s):0;
 int bn = (ln > 0 && ln < 128) ? ln : 0;
 if (stream == 1
 && free_tokens[bn])
 { p = free_tokens[bn];
  free_tokens[bn] = p->nxt;
  tfree++;
  if (p->len > 0 && p->len >= ln)
  { ((void)((p->txt && strlen(p->txt) == (ulong) p->len) || (__assert_fail("p->txt && strlen(p->txt) == (ulong) p->len", "reference/upstream/src/cobra_prim.c", 508, __func__),0)));
   strcpy(p->txt, s);
  } else
  if (ln > 0)
  { p->txt = (char *) hmalloc(ln+1, cid, 127);
   strcpy(p->txt, s);
  } else
  { p->txt = "";
  }
  p->len = ln;
  p->nxt = (Prim *) 0;
 } else
 { p = (Prim *) hmalloc(sizeof(Prim), cid, 128);
  p->len = ln;
  tnew++;
  if (ln > 0)
  { p->txt = (char *) hmalloc(ln+1, cid, 144);
   strcpy(p->txt, s);
  } else
  { p->txt = "";
 } }
 p->seq = pre[cid].lex_count;
 p->lnr = pre[cid].lex_lineno;
 p->fnm = pre[cid].lex_fname;
 p->jmp = 0;
 p->bound = 0;
 p->curly = pre[cid].lex_curly;
 p->round = pre[cid].lex_roundb;
 p->bracket = pre[cid].lex_bracket;
 pre[cid].lex_count++;
 if (t)
 { p->typ = (char *) hmalloc(strlen(t)+1, cid, 129);
  strcpy(p->typ, t);
 } else
 { p->typ = "";
 }
 if (pre[cid].lex_plst)
 { pre[cid].lex_plst->nxt = p;
  p->prv = pre[cid].lex_plst;
 } else
 { pre[cid].lex_prim = p;
 }
 pre[cid].lex_plst = p;
 return 1;
}
void
basic_prim(const char *s, int cid)
{
 (void) new_prim(s, 0, cid);
}
static char *
nxt_field(char *s, int cid)
{ char *n;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prim.c", 570, __func__),0)));
 n = strchr(s, '\t');
 if (!n)
 { fprintf((stderr), "%s:%d: cnt %d: bad input '%s'\n",
   pre[cid].lex_fname,
   pre[cid].lex_lineno,
   pre[cid].lex_count, s);
  return (char *) 0;
 }
 *n = '\0';
 return ++n;
}
static void
single(const char *buf, int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prim.c", 587, __func__),0)));
 if (!new_prim(buf, 0, cid))
 { return;
 }
 switch (buf[0]) {
 case '{': { if ((pre[cid].lex_curly)>=0 && (pre[cid].lex_curly)<256) { pre[cid].lex_range[(0)][(pre[cid].lex_curly)] = pre[cid].lex_plst; } (pre[cid].lex_curly)++; };
    break;
 case '}': { if ((pre[cid].lex_curly) > 0) { (pre[cid].lex_curly)--; } if ((pre[cid].lex_curly)>=0 && (pre[cid].lex_curly)<256 && pre[cid].lex_range[(0)][(pre[cid].lex_curly)]) { pre[cid].lex_range[(0)][(pre[cid].lex_curly)]->jmp = pre[cid].lex_plst; pre[cid].lex_plst->jmp = pre[cid].lex_range[(0)][(pre[cid].lex_curly)]; } };
    if (pre[cid].lex_plst->curly > 0)
    { pre[cid].lex_plst->curly--;
    }
    break;
 case '(': { if ((pre[cid].lex_roundb)>=0 && (pre[cid].lex_roundb)<256) { pre[cid].lex_range[(1)][(pre[cid].lex_roundb)] = pre[cid].lex_plst; } (pre[cid].lex_roundb)++; };
    break;
 case ')': { if ((pre[cid].lex_roundb) > 0) { (pre[cid].lex_roundb)--; } if ((pre[cid].lex_roundb)>=0 && (pre[cid].lex_roundb)<256 && pre[cid].lex_range[(1)][(pre[cid].lex_roundb)]) { pre[cid].lex_range[(1)][(pre[cid].lex_roundb)]->jmp = pre[cid].lex_plst; pre[cid].lex_plst->jmp = pre[cid].lex_range[(1)][(pre[cid].lex_roundb)]; } };
    if (pre[cid].lex_plst->round > 0)
    { pre[cid].lex_plst->round--;
    }
    break;
 case '[': { if ((pre[cid].lex_bracket)>=0 && (pre[cid].lex_bracket)<256) { pre[cid].lex_range[(2)][(pre[cid].lex_bracket)] = pre[cid].lex_plst; } (pre[cid].lex_bracket)++; };
    break;
 case ']': { if ((pre[cid].lex_bracket) > 0) { (pre[cid].lex_bracket)--; } if ((pre[cid].lex_bracket)>=0 && (pre[cid].lex_bracket)<256 && pre[cid].lex_range[(2)][(pre[cid].lex_bracket)]) { pre[cid].lex_range[(2)][(pre[cid].lex_bracket)]->jmp = pre[cid].lex_plst; pre[cid].lex_plst->jmp = pre[cid].lex_range[(2)][(pre[cid].lex_bracket)]; } };
    if (pre[cid].lex_plst->bracket > 0)
    { pre[cid].lex_plst->bracket--;
    }
    break;
 default:
    break;
 }
}
static void
triple(char *buf, int cid)
{ char *n;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prim.c", 623, __func__),0)));
 n = nxt_field(buf, cid);
 if (n)
 { n = nxt_field(n, cid);
  if (n)
  { (void) new_prim(n, buf, cid);
  }
 } else
 { printf("cannot happen? %s:%d\n",
   pre[cid].lex_fname, pre[cid].lex_lineno);
 }
}
static void
reset_fp(void)
{
 frr = (Files *) 0;
 nfh = -1;
}
Files *
seenbefore(const char *s, int partial)
{ Files *r = (Files *) 0;
 int n;
 if (partial)
 { for (n = 0; n < 256; n++)
  { r = seen_one(n, s, 1);
   if (r)
   { break;
  } }
 } else
 { n = fhash(s)&(256 -1);
  r = seen_one(n, s, 0);
 }
 return r;
}
void
remember(const char *s, int imbalance, int cid)
{ Files *r;
 int n = fhash(s)&(256 -1);
 char *op;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prim.c", 671, __func__),0)));
 op = get_preproc(cid);
 for (r = pre[cid].lex_files[n]; r; r = r->nxt)
 { if (strcmp(r->s, s) == 0)
  { return;
 } }
 r = (Files *) hmalloc(sizeof(Files), cid, 130);
 r->s = (char *) hmalloc(strlen(s)+1, cid, 130);
 strcpy(r->s, s);
 r->pp = (char *) hmalloc(strlen(op)+1, cid, 130);
 strcpy(r->pp, op);
 r->last_token = pre[cid].lex_plst;
 r->imbalance = imbalance;
 if (pre[cid].lex_last)
 { r->first_token = pre[cid].lex_last->nxt;
 } else
 { r->first_token = pre[cid].lex_prim;
 }
 pre[cid].lex_last = pre[cid].lex_plst;
 r->nxt = pre[cid].lex_files[n];
 ((void)((n < 256) || (__assert_fail("n < NHASH", "reference/upstream/src/cobra_prim.c", 695, __func__),0)));
 pre[cid].lex_files[n] = r;
}
int
sanitycheck(int cid)
{ int imbalance = 0;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prim.c", 703, __func__),0)));
 if (pre[cid].lex_curly != 0)
 { imbalance |= (1<<0);
  pre[cid].lex_curly = 0;
 }
 if (pre[cid].lex_roundb != 0)
 { imbalance |= (1<<1);
  pre[cid].lex_roundb = 0;
 }
 if (pre[cid].lex_bracket != 0)
 { imbalance |= (1<<2);
  pre[cid].lex_bracket = 0;
 }
 int i,j;
 for (j = 0; j < 2 +1; j++)
 for (i = 0; i < 256; i++)
 { pre[cid].lex_range[j][i] = 0;
 }
 return imbalance;
}
void
process_line(char *buf, int cid)
{ int y;
 char z[3000], *n;
 if (Ctok)
 { printf("%s\n", buf);
  return;
 }
 if (!buf
 || *buf == '\n'
 || *buf == '\0'
 || strstr(buf, "<built-in>")
 || strstr(buf, "<command-line>")
 || strlen(buf) > sizeof(z))
 { return;
 }
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prim.c", 747, __func__),0)));
 if (strncmp(buf, "line", strlen("line")) == 0)
 { if (sscanf(buf, "line	%d	%s", &y, z) == 2)
  { ((void)((pre[cid].lex_lineno == y) || (__assert_fail("Px.lex_lineno == y", "reference/upstream/src/cobra_prim.c", 751, __func__),0)));
   n = strrchr((const char *) buf, (int) '\t');
   strncpy(z, n+1, sizeof(z)-1);
   ((void)((strcmp(pre[cid].lex_fname, z) == 0) || (__assert_fail("strcmp(Px.lex_fname, z) == 0", "reference/upstream/src/cobra_prim.c", 754, __func__),0)));
  }
  return;
 }
 if ((no_headers
 && strstr(pre[cid].lex_fname, ".h"))
 || (pre[cid].lex_dontcare
     && !verbose
     && !no_cpp))
 { return;
 }
 if ((n = strchr(buf, '\n')) != ((void*)0))
 { if (strncmp(buf, "cmnt", 4) != 0)
  { *n = '\0';
 } }
 if (strchr(buf, '\t') == ((void*)0))
 { single(buf, cid);
 } else
 { triple(buf, cid);
 }
}
void
rescan(void)
{ int n;
 char *op = get_preproc(0);
 for (n = 0; n < Ncore; n++)
 { ini_pre(n);
 }
 memset(pre, 0, Ncore * sizeof(Pre));
 reset_fp();
 par_scan();
 clr_files();
 set_preproc(op, 0);
 post_process(1);
}
void
prep_pre(void)
{ int cid;
 if (verbose>1) { printf("ini_heap()\n"); }
 ini_heap();
 ini_par();
 for (cid = 0; cid < Ncore; cid++)
 { pre[cid].lex_lineno = 1;
  pre[cid].lex_fname = "stdin";
 }
}
void
rem_file(char *s, int cid)
{ Files *r;
 char *fn;
 char *op = get_preproc(cid);
 fn = strip_directives(s, cid);
 r = (Files *) emalloc(sizeof(Files), 72);
 r->s = (char *) fn;
 r->pp = get_preproc(cid);
 r->nxt = files[0];
 files[0] = r;
 set_preproc(op, cid);
}
char *
get_file(int cid)
{
 if (!frr || !frr->nxt)
 { while (++nfh < 256)
  { frr = files[nfh];
   if (frr)
   { if (frr->pp && strlen(frr->pp) > 1)
    { set_preproc(frr->pp, cid);
    }
    return frr->s;
  } }
  return (char *) 0;
 }
 if (frr->nxt)
 { frr = frr->nxt;
  if (frr->pp && strlen(frr->pp) > 1)
  { set_preproc(frr->pp, cid);
  }
  return frr->s;
 }
 return (char *) 0;
}
void
clr_files(void)
{ int i;
 Nfiles = 0;
 for (i = 0; i < 256; i++)
 { files[i] = (Files *) 0;
 }
}
static int
already_there(int n, const char *s)
{ Files *r;
 ((void)((n >= 0 && n < 256) || (__assert_fail("n >= 0 && n < NHASH", "reference/upstream/src/cobra_prim.c", 882, __func__),0)));
 for (r = files[n]; r; r = r->nxt)
 { if (strcmp(r->s, s) == 0)
  { return 1;
 } }
 return 0;
}
void
post_process(int fromscratch)
{ Files *r, *rnxt;
 int j, cid, c_imbalance = 0;
 if (fromscratch)
 { Nfiles = 0;
 }
 for (cid = 0; cid < Ncore; cid++)
 for (j = 0; j < 256; j++)
 { for (r = pre[cid].lex_files[j]; r; r = rnxt)
  { rnxt = r->nxt;
   if (!r->first_token
   || !r->last_token
   || already_there(j, r->s))
   { if (verbose > 1)
    { printf("--%s (%p %p %d)\n", r->s,
      (void *) r->first_token,
      (void *) r->last_token,
      already_there(j, r->s));
    }
    if (fromscratch)
    { Nfiles++;
    }
    continue;
   }
   r->nxt = files[j];
   files[j] = r;
   Nfiles++;
   if (!no_match && r->imbalance)
   { if (r->imbalance & (1<<0))
    { if (verbose && !no_display)
     { if (Ncore > 1)
      { printf("%d: ", cid);
      }
      fprintf((stderr), "warning: %s unbalanced pairs: {}\n", r->s);
     }
     c_imbalance++;
    }
    if (r->imbalance & (1<<1))
    { if (Ncore > 1)
     { printf("%d: ", cid);
     }
     fprintf((stderr), "warning: %s unbalanced pairs: ()\n", r->s);
    }
    if (r->imbalance & (1<<2))
    { if (Ncore > 1)
     { printf("%d: ", cid);
     }
     fprintf((stderr), "warning: %s unbalanced pairs: []\n", r->s);
    }
  } }
  pre[cid].lex_files[j] = 0;
 }
 if (verbose>1)
 { printf("%d files\n", Nfiles);
 }
 if (c_imbalance)
 { fix_imbalance();
 }
 if (!fromscratch)
 { ((void)((prim != ((void*)0) && plst != ((void*)0)) || (__assert_fail("prim != NULL && plst != NULL", "reference/upstream/src/cobra_prim.c", 956, __func__),0)));
  ((void)((pre[0].lex_prim != ((void*)0)) || (__assert_fail("pre[0].lex_prim != NULL", "reference/upstream/src/cobra_prim.c", 957, __func__),0)));
  plst->nxt = pre[0].lex_prim;
  plst = pre[0].lex_plst;
  count = pre[0].lex_count;
 } else
 { cur = prim = pre[0].lex_prim;
  plst = pre[0].lex_plst;
  if (verbose>1) { printf("connect\n"); }
  for (cid = 1; plst && cid < Ncore; cid++)
  { if (!pre[cid].lex_prim)
   { ((void)((!pre[cid].lex_plst) || (__assert_fail("!Px.lex_plst", "reference/upstream/src/cobra_prim.c", 967, __func__),0)));
    continue;
   }
   if (verbose > 1)
   { printf("%d	%d --> %d\n",
     cid, plst->seq,
     pre[cid].lex_prim->seq);
   }
   plst->nxt = pre[cid].lex_prim;
   if (plst->nxt)
   { plst->nxt->prv = plst;
   }
   plst = pre[cid].lex_plst;
  }
  for (cid = count = 0; cid < Ncore; cid++)
  { count += pre[cid].lex_count;
   if (verbose > 1)
   { printf("%d	%d	%d\n",
     cid, pre[cid].lex_count, count);
  } }
  if (Ncore > 1 && verbose > 1)
  { int cnt = 0;
   printf("checking seq nrs and counts\n");
   start_timer(0);
   for (cur = prim; cur; cur = cur->nxt)
   { if (cur->seq != cnt)
    { printf("wrong count: %d != %d\n", cur->seq, cnt);
     break;
    }
    cnt++;
   }
   stop_timer(0, 0, "I");
   if (cnt != count)
   { printf("bad count %d != %d\n", cnt, count);
  } }
  cur = prim;
 }
 if (verbose>1)
 { printf("ready\n");
  memusage();
 }
}
