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
typedef struct Nd_Stack Nd_Stack;
typedef struct Node Node;
typedef struct Op_Stack Op_Stack;
typedef struct Rlst Rlst;
typedef struct Fnm Fnm;
ThreadLocal_te *thrl;
struct Node {
 int type;
 char *tok;
 Node *nxt;
 Nd_Stack *succ;
};
struct Fnm {
 char *s;
 int n;
};
struct Op_Stack {
 int op;
 Op_Stack *lst;
};
struct Nd_Stack {
 int seq;
 int cloned;
 int visited;
 Node *n;
 int cond;
 Nd_Stack *lft;
 Nd_Stack *rgt;
 Nd_Stack *nxt;
 Nd_Stack *pend;
};
struct Rlst {
 char *s;
 regex_t *trex;
 Rlst *nxt;
};
Lextok *constraints[256];
static Fnm *Fcount;
static Nd_Stack *nd_stack;
static Nd_Stack *expand_q;
static Node *tokens;
static Node *rev_pol;
static Node *rev_end;
static Op_Stack *op_stack;
static State *states;
static Rlst *re_list;
static char SetName[256];
static char *pattern_filter;
static int nr_states;
static int nrtok = 1;
static int opened;
static int closed;
static int Seq = 1;
static int ncalls;
static int nerrors;
static int has_positions;
static int Topmode;
static int fi;
static Nd_Stack *clone_nd_stack(Nd_Stack *);
static int check_constraints(Nd_Stack *);
static void free_list(int, const int ix);
static void mk_active(Store *, Store *, int, int, int, int);
static void mk_states(int);
static void mk_trans(int n, int match, char *pat, int dest, int cond);
static void show_state(FILE *, Nd_Stack *);
static void clone_set(Named *, Lextok *);
static void pe_search(Prim *, Prim *, int);
static void
reinit_te(void)
{ int i;
 int ix;
 for (ix = 0; ix < Ncore; ix++)
 { for (i = 0; i < 3; i++)
  { free_list(i, ix);
  }
  thrl[ix].current = 0;
 }
 nd_stack = (Nd_Stack *) 0;
 expand_q = (Nd_Stack *) 0;
 tokens = (Node *) 0;
 rev_pol = (Node *) 0;
 rev_end = (Node *) 0;
 op_stack = (Op_Stack *) 0;
 for (i = 0; i < Ncore; i++)
 { thrl[i].q_now = (Prim *) 0;
 }
 states = (State *) 0;
 nr_states = 0;
 nrtok = 1;
 Seq = 1;
 clr_matches(1);
 old_matches = matches;
 matches = (Match *) 0;
 for (i = 0; i < Ncore; i++)
 { thrl[i].tcur = prim;
 }
}
static void
list_states(char *tag, int n, int ix)
{ List *c;
 Trans *t;
 printf("%s", tag);
 for (c = thrl[ix].curstates[n]; c; c = c->nxt)
 { if (c->s)
  { for (t = c->s->trans; t; t = t->nxt)
   { printf("%d->%d%s%s ", c->s->seq, t->dest, c->s->bindings[ix]?"*":" ",
     c->s->accept?"+":" ");
    printf("[m=%d, p=%s] ", t->match, t->pat);
    if (t->nxt)
    { printf("\n%s", tag);
   } }
   if (c->s->bindings[ix])
   { Store *bnd = c->s->bindings[ix];
    while (bnd)
    { printf("<%s::%s> ", bnd->name, bnd->text);
     bnd = bnd->nxt;
   } }
   if (c->nxt)
   { printf("\n%s", tag);
  } }
 }
 printf("\n");
}
static void
te_error(const char *s)
{
 fprintf((stderr), "error: %s...\n", s);
 if (cobra_texpr)
 { stop_timer(0, 0, "te");
  noreturn();
 }
 nerrors++;
}
static regex_t *
te_regstart(const char *s, const int unusedcaller, const int ix)
{ static Rlst *r;
 int n;
 int mylock = 0;
 if (!have_lock(ix))
 { do_lock(ix, 8);
  mylock = 1;
 }
 for (r = re_list; r; r = r->nxt)
 { if (strcmp(r->s, s) == 0)
  { if (mylock)
   { do_unlock(ix, 8);
   }
   return r->trex;
 } }
 r = (Rlst *) emalloc(sizeof(Rlst), 90);
 r->trex = (regex_t *) emalloc(sizeof(regex_t), 90);
 r->s = (char *) emalloc(strlen(s)+1, 110);
 strcpy(r->s, s);
 n = regcomp(r->trex, s, 8|1);
 if (n != 0)
 { static char ebuf[128];
  regerror(n, r->trex, ebuf, sizeof(ebuf));
  fprintf((stderr), "error: regcomp on input '%s' returned: %d\n", s, n);
  if (mylock)
  { do_unlock(ix, 8);
  }
  te_error(ebuf);
  return 0;
 }
 r->nxt = re_list;
 re_list = r;
 if (mylock)
 { do_unlock(ix, 8);
 }
 return r->trex;
}
static void
te_regstop(void)
{
 do_lock(0, 9);
 while (re_list)
 { regfree(re_list->trex);
  re_list = re_list->nxt;
 }
 do_unlock(0, 9);
}
static void
show_transition(FILE *fd, Nd_Stack *from, Nd_Stack *to)
{
 if (to)
 { if (to->n
  && to->n->tok
  && strlen(to->n->tok) == 0)
  { show_transition(fd, from, to->n->succ);
  } else
  { fprintf(fd, "\tN%d -> N%d;\n", from->seq, to->seq);
   show_state(fd, to);
  }
 } else
 { fprintf(fd, "\tN%d -> accept;\n", from->seq);
 }
}
static void
show_state(FILE *fd, Nd_Stack *now)
{
 if (!now || (now->visited&1))
 { return;
 }
 now->visited |= 1;
 if (now->n)
 { ((void)((now->n->tok) || (__assert_fail("now->n->tok", "reference/upstream/src/cobra_te.c", 282, __func__),0)));
  fprintf(fd, "\tN%d [label=\"%s (%d)\" shape=box];\n",
   now->seq, now->n->tok, now->seq);
  show_transition(fd, now, now->n->succ);
 } else
 { ((void)((now->lft) || (__assert_fail("now->lft", "reference/upstream/src/cobra_te.c", 287, __func__),0)));
  fprintf(fd, "\tN%d [label=\"choice (%d)\" shape=circle];\n",
   now->seq, now->seq);
  show_transition(fd, now, now->lft);
  show_transition(fd, now, now->rgt);
 }
}
static int
merge_constraint(Nd_Stack *from, Nd_Stack *to)
{ int rv = 1;
 if (!to)
 { return rv;
 }
 if (to->n
 && to->n->tok)
 { if (strlen(to->n->tok) == 0)
  { return merge_constraint(from, to->n->succ);
  }
  if (*(to->n->tok) == '<'
  && (0 ? isdigit((int) *(to->n->tok + 1)) : ((unsigned)((int) *(to->n->tok + 1))-'0') < 10))
  { from->cond = atoi(to->n->tok + 1);
   if (verbose)
   { printf("S%d -> S%d (-> S%d) :: %s -- attach constraint <%d>\n",
     from->seq, to->seq,
     to->n->succ?to->n->succ->seq:-1,
     to->n->tok, from->cond);
   }
   if (from->cond < 0
   || from->cond > 256
   || !constraints[from->cond]
   || !to->n->succ)
   { if (!to->n->succ)
    { if (0)
     { fprintf((stderr), "error: cannot handle the <%d> that follows '%s'\n",
       from->cond, from->n?from->n->tok:"?");
     }
    } else
    { fprintf((stderr), "error: undefined constraint %d %s %s\n",
      from->cond,
      (to->n->succ)?"":"(bad position for <n>)",
      (from->n)?"":"(.*)");
     from->cond = 0;
     return 0;
   } }
   if (verbose == 2)
   { __zibra_goto("db");
   }
   if (from->n)
   { from->n->succ = to->n->succ;
   } else
   { if (from->rgt && from->rgt->seq == to->seq)
    { from->rgt = to->n->succ;
     if (from->lft)
     { from->lft->cond = from->cond;
     }
    } else
    { fprintf((stderr), "warning: state %d has no node associated with it\n",
      from->seq);
     fprintf((stderr), "lft: %d, rgt: %d -- to: %d\n",
      from->lft?from->lft->seq:-1,
      from->rgt?from->rgt->seq:-1,
      to->seq);
   } }
__zibra_label("db"); to = to->n->succ;
 } }
 return check_constraints(to);
}
static int
check_constraints(Nd_Stack *now)
{
 int rv = 1;
 if (!now || (now->visited&8))
 { return rv;
 }
 now->visited |= 8;
 if (now->n)
 { rv = merge_constraint(now, now->n->succ);
 } else
 { rv = merge_constraint(now, now->lft)
  && merge_constraint(now, now->rgt);
 }
 return rv;
}
static void
show_fsm(void)
{ FILE *fd = fopen(CobraDot, "a");
 if (!fd)
 { fprintf((stderr), "cannot create '%s'\n", CobraDot);
  return;
 }
 fprintf(fd, "digraph re {\n");
 fprintf(fd, "\tnode [margin=0 fontsize=8];\n");
 fprintf(fd, "\tstart [shape=plaintext];\n");
 fprintf(fd, "\taccept [shape=doublecircle label=\"accept (%d)\"];\n", Seq+1);
 fprintf(fd, "\tstart -> N%d;\n", nd_stack->seq);
 show_state(fd, nd_stack);
 fprintf(fd, "}\n");
 fclose(fd);
 if (preserve
 && !json_format)
 { printf("wrote '%s'\n", CobraDot);
 }
 if (system(ShowDot) < 0)
 { perror(ShowDot);
 }
}
static void
to_expand(Nd_Stack *t)
{
 if (t && !(t->visited&4))
 { t->pend = expand_q;
  expand_q = t;
 }
}
static int
add_token(char *s)
{ Node *n;
 if (0 && strcmp(s, "^") == 0)
 { te_error("invalid use of ^");
 }
 for (n = tokens; n; n = n->nxt)
 { if (n->type > 513
  && strcmp(n->tok, s) == 0)
  { return n->type;
 } }
 n = (Node *) emalloc(sizeof(Node), 91);
 n->type = 513 + nrtok++;
 n->tok = (char *) emalloc(strlen(s)+1, 91);
 strcpy(n->tok, s);
 n->nxt = tokens;
 tokens = n;
 return n->type;
}
static void
nnode(int op, char *s)
{ Node *t;
 t = (Node *) emalloc(sizeof(Node), 92);
 t->type = op;
 if (s)
 { t->tok = (char *) emalloc(strlen(s)+1, 92);
  strcpy(t->tok, s);
 }
 if (!rev_end)
 { rev_pol = rev_end = t;
 } else
 { rev_end->nxt = t;
  rev_end = t;
 }
}
static void
emit_operator(int op)
{
 nnode(op, ((void*)0));
}
static void
emit_operand(int n, char *s)
{
 nnode(n, s);
}
static void
show_re(void)
{ Node *t;
 for (t = rev_pol; t; t = t->nxt)
 { if (t->tok)
  { printf("%s ", t->tok);
  } else if (t->type != 512)
  { printf("%c ", t->type);
  } else
  { printf(". ");
 } }
 printf("\n");
}
static int
higher_precedence(int a, int b)
{
 switch (a) {
 case '(':
  break;
 case ')':
  return 1;
 case '*':
 case '+':
 case '?':
  return (b == 512 || b == '|');
 case 512:
  return (b == '|');
 case '|':
  break;
 default:
  te_error("cannot happen, precedence");
  break;
 }
 return 0;
}
static int
is_metasymbol(char b)
{
 switch (b) {
 case '(':
 case ')':
 case '*':
 case '+':
 case '?':
 case '|':
 case '.':
  return 1;
 case '\\':
 default:
  break;
 }
 return 0;
}
static char *
new_operand(char *s)
{ char tmp, *b = s;
 if (*s == '.')
 { b++;
 } else
 { if (*b == '['
  || (*b == '^' && *(b+1)=='['))
  { while (*b != ']' && *b != '\0')
   { if (*b == '\\')
    { b++;
    }
    b++;
   }
   if (*b == '\0')
   { te_error("missing ]");
   }
   b++;
  } else
  while (*b != '\0'
  && *b != ' '
  && *b != '\t')
  { if (!is_metasymbol(*b))
   { if (*b == '\\')
    { b++;
    }
    b++;
   } else
   { break;
   }
 } }
 tmp = *b;
 *b = '\0';
 emit_operand(add_token(s), s);
 *b = tmp;
 return --b;
}
static void
new_operator(int s)
{ Op_Stack *e;
 if (s == ')')
 { while (op_stack && op_stack->op != '(')
  { emit_operator(op_stack->op);
   op_stack = op_stack->lst;
  }
  if (op_stack)
  { ((void)((op_stack->op == '(') || (__assert_fail("op_stack->op == '('", "reference/upstream/src/cobra_te.c", 588, __func__),0)));
   op_stack = op_stack->lst;
  }
 } else
 { e = (Op_Stack *) emalloc(sizeof(Op_Stack), 93);
  e->op = s;
  while (op_stack && higher_precedence(op_stack->op, s))
  { emit_operator(op_stack->op);
   op_stack = op_stack->lst;
  }
  if (!op_stack)
  { op_stack = e;
  } else
  { e->lst = op_stack;
   op_stack = e;
 } }
}
static int
soe(char *s)
{
 s++;
 while (*s == ' ' || *s == '\t')
 { s++;
 }
 return !(*s == '\0' ||
   *s == '*' ||
   *s == '+' ||
   *s == '?' ||
   *s == '|' ||
   *s == ')');
}
static void
reverse_polish(char *s)
{
 for ( ; *s != '\0'; s++)
 {
  switch (*s) {
  case '(':
  case '|':
   new_operator(*s);
   break;
  case '*':
   while (*(s+1) == '*')
   { s++;
   }
  case '+':
  case '?':
  case ')':
   new_operator(*s);
   if (soe(s))
   { new_operator(512);
   }
   break;
  case ' ':
  case '\t':
   break;
  case '.':
  default:
   s = new_operand(s);
   if (soe(s))
   { new_operator(512);
   }
   break;
 } }
 while (op_stack)
 { emit_operator(op_stack->op);
  op_stack = op_stack->lst;
 }
}
static Nd_Stack *
mk_el(Node *n, char *caller)
{ Nd_Stack *t;
 t = (Nd_Stack *) emalloc(sizeof(Nd_Stack), 94);
 t->seq = Seq++;
 t->n = n;
 if (verbose>1)
 { printf("---mk_el %d -- tok '%s' typ %d (%s)\n",
   t->seq,
   t->n?t->n->tok:"---",
   t->n?t->n->type:0,
   caller);
 }
 return t;
}
static void
push(Nd_Stack *t)
{
 t->nxt = nd_stack;
 nd_stack = t;
 if (verbose>1)
 { printf("\tpush (%s)	<seq %d succ %d, r %d, l %d>\n",
   t->n?t->n->tok:"---",
   t->seq,
   t->n && t->n->succ ? t->n->succ->seq : 0,
   t->rgt?t->rgt->seq:0,
   t->lft?t->lft->seq:0);
 }
}
static void
strip_backslash(Node *n)
{ char *q, *p = n->tok;
 if (*p != '/')
 while (p)
 { q = ++p;
  if ((p = strstr(q, "\\+")) != ((void*)0)
  || (p = strstr(q, "\\*")) != ((void*)0))
  { strcpy(p, p+1);
 } }
}
static void
push_node(Node *n)
{ Nd_Stack *t;
 strip_backslash(n);
 t = mk_el(n, "push_node");
 push(t);
}
static Nd_Stack *
pop(void)
{ Nd_Stack *t;
 if (!nd_stack)
 { te_error("cannot happen, nd_stack (did you forget to escape meta-symbols?)");
 }
 t = nd_stack;
 nd_stack = nd_stack->nxt;
 t->nxt = ((void*)0);
 if (verbose>1 && t->n)
 { printf("\tpop (%s) <seq %d succ %d>\n",
   t->n->tok, t->seq, t->n->succ?t->n->succ->seq:0);
 }
 return t;
}
static void
push_or(Nd_Stack *a, Nd_Stack *b)
{ Nd_Stack *t;
 t = mk_el(((void*)0), "push_or");
 t->lft = a;
 t->rgt = b;
 push(t);
}
static void
clear_visit(Nd_Stack *t)
{
 if (t)
 { if (verbose>1)
  { printf("---clear-visit %d\n", t->seq);
  }
  t->visited = 0;
  clear_visit(t->lft);
  clear_visit(t->rgt);
 }
}
static void
loop_back(Nd_Stack *a, Nd_Stack *t, int caller)
{
 ((void)((a != ((void*)0)) || (__assert_fail("a != NULL", "reference/upstream/src/cobra_te.c", 803, __func__),0)));
 if (verbose>1)
 { printf("---connect %d '%s' (succ %d) -> %d (succ %d) <caller %d>\n",
   a->seq, a->n?a->n->tok:"",
   a->n && a->n->succ?a->n->succ->seq:0,
   t?t->seq:0,
   t->n && t->n->succ?t->n->succ->seq:0,
   caller);
 }
 if (a->visited&2)
 { if (verbose>1)
  { printf("!	%d previously visited!\n", a->seq);
  }
  return;
 }
 a->visited |= 2;
 if (a->n)
 { if (!a->n->succ)
  { a->n->succ = t;
   if (verbose>1)
   { printf("=\t%d successor is now %d\n",
     a->seq, t->seq);
   }
  } else
  { int z = a->seq;
   if (verbose>1)
   { printf(">\t%d has successor %d, find tail\n",
     z, a->n->succ->seq);
   }
   int cntr = 0;
   while (a && (a->rgt || a->n) && cntr++ < 100)
   { if (a->rgt)
    {
     a = a->rgt;
    } else if (a->n && a->n->succ)
    {
     a = a->n->succ;
    } else if (a->n)
    {
     if (a->seq != t->seq)
     { a->n->succ = t;
                     ;
     }
     return;
    } else if (a->seq == z)
    { fprintf((stderr), "error: loopback cycle on S%d\n", z);
     return;
   } }
                  ;
   if (!a || cntr >= 100)
   { fprintf((stderr), "error: cannot find end of chain, fsm incomplete (%d)\n", cntr);
    return;
  } }
 } else
 {
  ((void)((a->lft != ((void*)0)) || (__assert_fail("a->lft != NULL", "reference/upstream/src/cobra_te.c", 861, __func__),0)));
  if (verbose>1)
  { printf("Cnode -- loopback lft\n");
  }
  loop_back(a->lft, t, 2);
  if (verbose>1)
  { printf("Cnode -- return from loopback lft\n");
  }
  if (!a->rgt)
  { a->rgt = t;
   if (verbose>1)
   { printf("Cnode	-- %d attached to rgt of %d\n",
     t?t->seq:-1, a->seq);
   }
  } else
  { if (a->rgt->seq == t->seq)
   { if (verbose>1)
    { printf("Cnode -- %d rgt already set correctly to %d\n",
      a->seq, t->seq);
    }
    return;
   }
   if (verbose>1)
   { printf("Cnode -- loopback rgt\n");
   }
   if (verbose>1)
   { printf("Cnode	-- %d rgt already set to %d, loopback rgt (wanted %d %p)\n",
     a->seq, a->rgt->seq, t->seq, (void *) a->rgt->pend);
   }
   loop_back(a->rgt, t, 3);
   if (verbose>1)
   { printf("Cnode -- return from loopback rgt\n");
   }
   if (verbose>1)
   { printf("\tCnode -- return from loopback rgt\n");
 } } }
}
static void
push_star(Nd_Stack *a)
{ Nd_Stack *t;
 clear_visit(a);
 t = mk_el(((void*)0), "push_star");
 loop_back(a, t, 4);
 t->lft = a;
 t->rgt = ((void*)0);
 push(t);
}
static Nd_Stack *
epsilon(void)
{ Nd_Stack *t;
 t = mk_el((Node *) emalloc(sizeof(Node), 95), "epsilon");
 t->n->type = add_token("epsilon");
 t->n->tok = "";
 return t;
}
static void
prep_transitions(Nd_Stack *t, int src, int special)
{ char *s;
 int dst, match = 1;
__zibra_label("again"); if (t->n)
 { s = t->n->tok;
  if (!s)
  { fprintf((stderr), "cobra: bad expression\n");
   memusage();
   noreturn();
  }
  if (*s == '^')
  { s++;
   if (*s == '.')
   { te_error("cannot negate '.'");
   } else
   { match = 0;
  } }
  if (*s == '\\'
  && *(s+1) != '"')
  { s++;
  }
  dst = t->n->succ?t->n->succ->seq:Seq+1;
  if (special)
  {
   dst = special;
  }
  if (strcmp(s, ".") == 0)
  { mk_trans(src, 1, 0, dst, t->cond);
  } else
  { mk_trans(src, match, s, dst, t->cond);
  }
  to_expand(t->n->succ);
 } else
 { if (t->lft && t->lft->lft)
  { if (verbose>1)
   { printf("Cnode Pair S%d S%d\n",
     t->seq, t->lft->seq);
   }
   special = src;
  }
  prep_transitions(t->lft, src, special);
  special = 0;
  if (t->rgt)
  { t = t->rgt;
   __zibra_goto("again");
  } else
  { mk_trans(src, 0, 0, Seq+1, t->cond);
 } }
}
static void
prep_state(Nd_Stack *t)
{
 ((void)((t) || (__assert_fail("t", "reference/upstream/src/cobra_te.c", 994, __func__),0)));
 if (t->visited&4)
 { return;
 }
 t->visited |= 4;
 prep_transitions(t, t->seq, 0);
}
static void
prep_initial(Nd_Stack *t, int into, int ix)
{ int idone = 0;
 ((void)((!t->n) || (__assert_fail("!t->n", "reference/upstream/src/cobra_te.c", 1006, __func__),0)));
 if (t->lft->n)
 { mk_active(0, 0, t->seq, t->seq, into, ix);
  idone++;
 } else
 { prep_initial(t->lft, into, ix);
 }
 if (t->rgt)
 { if (t->rgt->n)
  { if (!idone)
   { mk_active(0, 0, t->seq, t->seq, into, ix);
   }
  } else
  { prep_initial(t->rgt, into, ix);
  }
 } else
 { mk_active(0, 0, Seq+1, Seq+1, into, ix);
 }
}
static Node *
clone_node(Node *t)
{ Node *e;
 if (!t)
 { return (Node *) 0;
 }
 e = (Node *) emalloc(sizeof(Node), 96);
 e->type = t->type;
 e->tok = t->tok;
 e->succ = clone_nd_stack(t->succ);
 return e;
}
static Nd_Stack *
clone_nd_stack(Nd_Stack *t)
{ Nd_Stack *n;
 if (!t)
 { return (Nd_Stack *) 0;
 }
 if (verbose)
 { printf("---clone stack (creating seq %d)\n", Seq);
 }
 if (t->cloned)
 { return t;
 }
 t->cloned++;
 n = (Nd_Stack *) emalloc(sizeof(Nd_Stack), 97);
 n->seq = Seq++;
 n->n = clone_node(t->n);
 n->lft = clone_nd_stack(t->lft);
 n->rgt = clone_nd_stack(t->rgt);
 return n;
}
static void
thompson(char *s)
{ Node *re, *re_nxt;
 Nd_Stack *a, *b;
 reverse_polish(s);
 if (verbose > 2)
 { show_re();
  return;
 }
 for (re = rev_pol; re; re = re_nxt)
 { re_nxt = re->nxt;
  re->nxt = ((void*)0);
  if (verbose>1)
  { switch (re->type) {
   case '*':
   case '+':
   case '?':
   case '|':
    printf("<'%c'>\n", re->type);
    break;
   case 512:
    printf("<'CONCAT'>\n");
    break;
   default:
    break;
  } }
  switch (re->type) {
  case '|':
   a = pop();
   b = pop();
   push_or(a, b);
   break;
  case '*':
   a = pop();
   push_star(a);
   break;
  case '+':
   a = pop();
   b = clone_nd_stack(a);
   push_star(b);
   b = pop();
   clear_visit(a);
   loop_back(a, b, 5);
   push(a);
   break;
  case '?':
   a = pop();
   push_or(a, epsilon());
   break;
  case 512:
   a = pop();
   b = pop();
   clear_visit(b);
   loop_back(b, a, 6);
   push(b);
   break;
  default:
   push_node(re);
   break;
 } }
}
static void
mk_fsa(void)
{ Nd_Stack *p;
 int cnt = 0;
 int ix;
 mk_states(Seq+1);
                  ;
 to_expand(nd_stack);
 while (expand_q)
 { p = expand_q;
  if (p->pend
  && p->seq == p->pend->seq
  && p->pend->visited == 4)
  { expand_q = (Nd_Stack *) 0;
   if (verbose)
   { printf("===>glitch in the matrix S%d\n", p->seq);
   }
   p->pend->visited &= ~4;
   prep_state(p->pend);
   break;
  }
  expand_q = p->pend;
  prep_state(p);
  cnt++;
  ((void)((cnt < 10000) || (__assert_fail("cnt < 10000", "reference/upstream/src/cobra_te.c", 1160, __func__),0)));
 }
 if (nd_stack->n)
 { for (ix = 0; ix < Ncore; ix++)
  { mk_active(0, 0, 1, 1, 0, ix);
  }
 } else
 { for (ix = 0; ix < Ncore; ix++)
  { prep_initial(nd_stack, 0, ix);
 } }
}
static void
mk_states(int nr)
{ int i, ix;
 nr_states = nr;
 states = (State *) emalloc(sizeof(State)*(nr+1), 98);
 states[nr].accept = 1;
 for (i = 0; i <= nr; i++)
 { states[i].seq = i;
  states[i].bindings = (Store **) emalloc(Ncore * sizeof(Store *), 98);
 }
 for (ix = 0; ix < Ncore; ix++)
 { thrl[ix].snapshot = (Snapshot **) emalloc(sizeof(Snapshot *)*(nr+1), 98);
  thrl[ix].snap_pop = (Snapshot **) emalloc(sizeof(Snapshot *)*(nr+1), 98);
  for (i = 0; i < nr+1; i++)
  { thrl[ix].snapshot[i] = (Snapshot *) emalloc(sizeof(Snapshot), 98);
   thrl[ix].snap_pop[i] = (Snapshot *) emalloc(sizeof(Snapshot), 98);
  }
 }
}
static void
copy_snapshot(int from, int into, int ix)
{
 if (from == into)
 { return;
 }
 ((void)((from >= 0 && from <= Seq+1) || (__assert_fail("from >= 0 && from <= Seq+1", "reference/upstream/src/cobra_te.c", 1202, __func__),0)));
 ((void)((into >= 0 && into <= Seq+1) || (__assert_fail("into >= 0 && into <= Seq+1", "reference/upstream/src/cobra_te.c", 1203, __func__),0)));
 memcpy(thrl[ix].snapshot[into], thrl[ix].snapshot[from], sizeof(Snapshot));
}
static Range *
new_range(char *s, Range *r)
{ Range *n;
 n = (Range *) emalloc(sizeof(Range), 99);
 n->pat = (char *) emalloc(strlen(s)+1, 99);
 strcpy(n->pat, s);
 n->or = r;
 { char *q = s;
  while (*q != '\0')
  { if (*q == ':'
   && (0 ? isalpha((uchar) *(q-1)) : (((unsigned)((uchar) *(q-1))|32)-'a') < 26)
   && ((0 ? isalpha((uchar) *(q+1)) : (((unsigned)((uchar) *(q+1))|32)-'a') < 26)
     || *(q+1) == '@'))
   { fprintf((stderr), "error: cannot use bound var defs inside a [ ... ] range\n");
    nerrors++;
   }
   q++;
  }
 }
 return n;
}
static Range *
range(char *s)
{ Range *r = (Range *) 0;
 char *a, *b, c;
 ((void)((*s == '[') || (__assert_fail("*s == '['", "reference/upstream/src/cobra_te.c", 1242, __func__),0)));
 for (b = s+1; ; b++)
 { while (*b == ' ' || *b == '\t')
  { b++;
  }
  a = b;
  while (*b != ' '
         && *b != '\t'
         && *b != ']'
         && *b != '\0')
  { b++;
  }
  if (b > a)
  { c = *b;
   *b = '\0';
   r = new_range(a, r);
   *b-- = c;
  } else
  { break;
 } }
 return r;
}
static void
mk_trans(int src, int match, char *pat, int dest, int cond)
{ Trans *t;
 char *b, *g;
 ((void)((src >= 0 && src < nr_states) || (__assert_fail("src >= 0 && src < nr_states", "reference/upstream/src/cobra_te.c", 1272, __func__),0)));
 ((void)((states != ((void*)0)) || (__assert_fail("states != NULL", "reference/upstream/src/cobra_te.c", 1273, __func__),0)));
 t = (Trans *) emalloc(sizeof(Trans), 100);
 if (pat
 && *pat != '['
 && (b = strchr(pat, ':')) != ((void*)0))
 { if (b > pat && *(b-1) == '\\')
  { int n = strlen(pat)+1;
   g = emalloc(n*sizeof(char), 101);
   *(b-1) = '\0';
   strncpy(g, pat, n);
   strncat(g, b, n);
   pat = g;
  } else if (*(b+1) != '\0')
  { if (b == pat)
   { pat = b+1;
    t->recall = pat;
   } else
   { *b++ = '\0';
    t->saveas = pat;
    pat = b;
 } } }
 if (pat
 && *pat == '/'
 && strlen(pat) > 1)
 {
  t->t = te_regstart(pat+1, 1, 0);
  if (!t->t)
  { return;
  }
 }
 if (pat != 0 && strcmp(pat, "|\\|") == 0)
 { strcpy(pat, "||");
 }
 t->cond = cond;
 t->match = match;
 t->pat = pat;
 t->dest = dest;
 t->nxt = states[src].trans;
 states[src].trans = t;
 if (pat
 && *pat == '[')
 { t->or = range(pat);
 }
 if (verbose > 1)
 { printf("N%d - %s%s -> N%d;\n",
   src,
   match?"":"!",
   pat?pat:"-nil-",
   dest);
 }
}
static Store *
get_store(Store *n, int ix)
{ Store *b;
 if (thrl[ix].free_stored)
 { b = thrl[ix].free_stored;
  thrl[ix].free_stored = thrl[ix].free_stored->nxt;
  b->bdef = (Prim *) 0;
  b->ref = (Prim *) 0;
  b->aref = (Prim *) 0;
 } else
 { b = (Store *) (void *) ((Ncore==1)?emalloc(sizeof(Store),102):hmalloc(sizeof(Store),ix,102));
 }
 if (n)
 { b->name = n->name;
  b->text = n->text;
  b->bdef = n->bdef;
  b->ref = n->ref;
  b->aref = n->aref;
 }
 return b;
}
Prim *
bound_prim(const char *s, int ix)
{ Store *b;
 ((void)((ix >= 0 && ix < Ncore) || (__assert_fail("ix >= 0 && ix < Ncore", "reference/upstream/src/cobra_te.c", 1361, __func__),0)));
 if (thrl)
 for (b = thrl[ix].e_bindings; b; b = b->nxt)
 { if (strcmp(s, b->name) == 0)
  { return b->bdef;
 } }
 return (Prim *) ((void*)0);
}
char *
bound_text(const char *s, int ix)
{ Store *b;
 ((void)((thrl) || (__assert_fail("thrl", "reference/upstream/src/cobra_te.c", 1374, __func__),0)));
 for (b = thrl[ix].e_bindings; b; b = b->nxt)
 { if (strcmp(s, b->name) == 0)
  { return b->text;
 } }
 return "";
}
static void
leave_state(int src, int into, int ix)
{ List *c, *lc = ((void*)0);
 Store *b, *nxt_b;
 ((void)((states != ((void*)0)) || (__assert_fail("states != NULL", "reference/upstream/src/cobra_te.c", 1387, __func__),0)));
 ((void)((into >= 0 && into < 3) || (__assert_fail("into >= 0 && into < 3", "reference/upstream/src/cobra_te.c", 1388, __func__),0)));
 for (c = thrl[ix].curstates[into]; c; lc = c, c = c->nxt)
 { ((void)((c->s) || (__assert_fail("c->s", "reference/upstream/src/cobra_te.c", 1391, __func__),0)));
  if (c->s->seq != src)
  { continue;
  }
  for (b = c->s->bindings[ix]; b; b = nxt_b)
  { nxt_b = b->nxt;
   b->nxt = thrl[ix].free_stored;
   thrl[ix].free_stored = b;
  }
  c->s->bindings[ix] = 0;
  if (c->s != &states[c->s->seq])
  { c->s->nxt = thrl[ix].free_state;
   thrl[ix].free_state = c->s;
  }
  c->s = 0;
  if (lc)
  { lc->nxt = c->nxt;
  } else
  { thrl[ix].curstates[into] = c->nxt;
  }
  c->nxt = thrl[ix].freelist;
  thrl[ix].freelist = c;
  break;
 }
}
static void
mk_active(Store *bnd, Store *new, int orig, int src, int into, int ix)
{ List *c;
 Store *b, *n;
 ((void)((orig >= 0 && orig <= nr_states) || (__assert_fail("orig >= 0 && orig <= nr_states", "reference/upstream/src/cobra_te.c", 1432, __func__),0)));
 ((void)((src >= 0 && src <= nr_states) || (__assert_fail("src >= 0 && src <= nr_states", "reference/upstream/src/cobra_te.c", 1433, __func__),0)));
 ((void)((states != ((void*)0)) || (__assert_fail("states != NULL", "reference/upstream/src/cobra_te.c", 1434, __func__),0)));
 ((void)((into >= 0 && into < 3) || (__assert_fail("into >= 0 && into < 3", "reference/upstream/src/cobra_te.c", 1435, __func__),0)));
 copy_snapshot(orig, src, ix);
 for (c = thrl[ix].curstates[into]; c; c = c->nxt)
 { ((void)((c->s) || (__assert_fail("c->s", "reference/upstream/src/cobra_te.c", 1440, __func__),0)));
  if (c->s->seq == src)
  { if (!bnd && !new)
   { return;
   }
   if (new)
   { for (n = c->s->bindings[ix]; n; n = n->nxt)
    { if (strcmp(new->name, n->name) == 0
     && strcmp(new->text, n->text) == 0)
     { break;
    } }
    if (!n)
    { Store *x = get_store(new, ix);
     x->nxt = c->s->bindings[ix];
     c->s->bindings[ix] = x;
   } }
   for (b = bnd; b; b = b->nxt)
   { for (n = c->s->bindings[ix]; n; n = n->nxt)
    { if (strcmp(b->name, n->name) == 0
     && strcmp(b->text, n->text) == 0)
     { break;
    } }
    if (!n)
    { Store *x = get_store(b, ix);
     x->nxt = c->s->bindings[ix];
     c->s->bindings[ix] = x;
   } }
   return;
 } }
 if (thrl[ix].freelist)
 { c = thrl[ix].freelist;
  thrl[ix].freelist = thrl[ix].freelist->nxt;
  c->nxt = (List *) 0;
 } else
 { c = (List *) (void *) ((Ncore==1)?emalloc(sizeof(List),103):hmalloc(sizeof(List),ix,103));
 }
 if (!bnd && !new)
 { c->s = &states[src];
 } else
 { State *ns;
  if (thrl[ix].free_state)
  { c->s = thrl[ix].free_state;
   thrl[ix].free_state = thrl[ix].free_state->nxt;
   c->s->nxt = 0;
  } else
  { c->s = (State *) (void *) ((Ncore==1)?emalloc(sizeof(State),104):hmalloc(sizeof(State),ix,104));
   c->s->bindings = (Store **) (void *) ((Ncore==1)?emalloc(Ncore * sizeof(Store *),104):hmalloc(Ncore * sizeof(Store *),ix,104));
  }
  ns = &states[src];
  c->s->seq = ns->seq;
  c->s->accept = ns->accept;
  c->s->trans = ns->trans;
  c->s->nxt = ns->nxt;
  c->s->bindings[ix] = ns->bindings[ix];
  if (new)
  { n = get_store(new, ix);
   n->nxt = c->s->bindings[ix];
   c->s->bindings[ix] = n;
  }
  for (b = bnd; b; b = b->nxt)
  { n = get_store(b, ix);
   n->nxt = c->s->bindings[ix];
   c->s->bindings[ix] = n;
 } }
 c->nxt = thrl[ix].curstates[into];
 thrl[ix].curstates[into] = c;
 if (verbose)
 { list_states("			", into, ix);
 }
}
static void
copy_list(int src, int ix, int dst)
{ List *c;
 ((void)((src >= 0 && src < 3) || (__assert_fail("src >= 0 && src < 3", "reference/upstream/src/cobra_te.c", 1528, __func__),0)));
 for (c = thrl[ix].curstates[src]; c; c = c->nxt)
 { mk_active(c->s->bindings[ix], 0, c->s->seq, c->s->seq, dst, ix);
 }
}
static void
free_list(int n, int ix)
{ List *c, *nxt_s;
 Store *b, *nxt_b;
 ((void)((n >= 0 && n < 3) || (__assert_fail("n >= 0 && n < 3", "reference/upstream/src/cobra_te.c", 1539, __func__),0)));
 for (c = thrl[ix].curstates[n]; c; c = nxt_s)
 { nxt_s = c->nxt;
  c->nxt = thrl[ix].freelist;
  thrl[ix].freelist = c;
  for (b = c->s->bindings[ix]; b; b = nxt_b)
  { nxt_b = b->nxt;
   b->nxt = thrl[ix].free_stored;
   thrl[ix].free_stored = b;
  }
  c->s->bindings[ix] = 0;
  if (states && c->s != &states[c->s->seq])
  { c->s->nxt = thrl[ix].free_state;
   thrl[ix].free_state = c->s;
  }
  c->s = 0;
 }
 thrl[ix].curstates[n] = 0;
}
static int
is_accepting(Store *b, int s, int ix)
{
 if (states[s].accept)
 { add_match(thrl[ix].tcur, thrl[ix].q_now, b, 1, ix);
  if (verbose)
  { printf("%s:%d..", thrl[ix].tcur->fnm, thrl[ix].tcur->lnr);
   if (strcmp(thrl[ix].tcur->fnm, thrl[ix].q_now->fnm) != 0)
   { printf("%s:", thrl[ix].q_now->fnm);
   }
   printf("%d: matches (state %d) bindings: %p\n",
    thrl[ix].q_now->lnr, s, (void *) b);
  }
  free_list(1 - thrl[ix].current, ix);
  copy_list(2, ix, 1 - thrl[ix].current);
  thrl[ix].fullmatch = 1;
  return 1;
 }
 return 0;
}
static Store *
saveas(State *s, char *name, char *text, int ix)
{ Store *b;
 for (b = s->bindings[ix]; b; b = b->nxt)
 { if (strcmp(b->name, name) == 0
  && strcmp(b->text, text) == 0)
  { return (Store *) 0;
 } }
 b = get_store(0, ix);
 b->name = name;
 b->text = text;
 b->bdef = thrl[ix].q_now;
 b->nxt = (Store *) 0;
 return b;
}
static int
recall(State *s, Trans *t, char *text, int ix)
{ Store *b, *c;
 char *name = t->recall;
 if (t->match)
 { for (b = s->bindings[ix]; b; b = b->nxt)
  { if (strcmp(b->name, name) == 0
   && strcmp(b->text, text) == 0)
   { b->ref = thrl[ix].q_now;
    thrl[ix].q_now->bound = b->aref;
    b->aref = thrl[ix].q_now;
    if (verbose)
    { printf(">> matching var %s : %s\n", name, text);
     printf(">> other bindings:\t");
     for (c = s->bindings[ix]; c; c = c->nxt)
     { if (c != b)
      { printf("%s :: %s ", c->name, c->text);
     } }
     printf("<<\n");
    }
    return 1;
  } }
  return 0;
 } else
 { int matched = 0;
  int not_matched = 0;
  for (b = s->bindings[ix]; b; b = b->nxt)
  { if (strcmp(b->name, name) == 0
   && strcmp(b->text, text) == 0)
   { matched++;
   } else
   { not_matched++;
  } }
  if (matched > 0
  && not_matched > 0)
  { c = ((void*)0);
   for (b = s->bindings[ix]; b; b = b->nxt)
   { if (strcmp(b->name, name) == 0
    && strcmp(b->text, text) == 0)
    { if (c)
     { c->nxt = b->nxt;
     } else
     { s->bindings[ix] = b->nxt;
     }
     if (--matched <= 0)
     { break;
     }
    } else
    { c = b;
  } } }
  return (not_matched > 0);
 }
}
static void
move2free(PrimStack *n, int ix)
{
 if (n)
 { PrimStack *m = n;
  while (m->nxt)
  { m = m->nxt;
  }
  m->nxt = thrl[ix].prim_free;
  thrl[ix].prim_free = n;
 }
}
static void
clr_stacks(int ix)
{
 move2free(thrl[ix].prim_stack, ix);
 thrl[ix].prim_stack = (PrimStack *) 0;
 List *c;
 int d;
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { d = c->s->seq;
  ((void)((d >= 0 && d <= Seq) || (__assert_fail("d >= 0 && d <= Seq", "reference/upstream/src/cobra_te.c", 1689, __func__),0)));
  ((void)((thrl[ix].snapshot[d] != ((void*)0)) || (__assert_fail("thrl[ix].snapshot[d] != NULL", "reference/upstream/src/cobra_te.c", 1690, __func__),0)));
  thrl[ix].snapshot[d]->p = (PrimStack *) 0;
  thrl[ix].snapshot[d]->n = 0;
 }
}
static PrimStack *
get_prim(int ix)
{ PrimStack *n;
 if (thrl[ix].prim_free)
 { n = thrl[ix].prim_free;
  n->type = n->i_state = 0;
  thrl[ix].prim_free = thrl[ix].prim_free->nxt;
 } else
 { n = (PrimStack *) (void *) ((Ncore==1)?emalloc(sizeof(PrimStack),109):hmalloc(sizeof(PrimStack),ix,109));
 }
 n->t = thrl[ix].q_now;
 return n;
}
static void
mark_prim(int d, int m, int ix)
{
 thrl[ix].prim_stack->type |= m;
 ((void)((d >= 0 && d <= Seq) || (__assert_fail("d >= 0 && d <= Seq", "reference/upstream/src/cobra_te.c", 1718, __func__),0)));
 ((void)((thrl[ix].snapshot[d]->p != ((void*)0)) || (__assert_fail("thrl[ix].snapshot[d]->p != NULL", "reference/upstream/src/cobra_te.c", 1719, __func__),0)));
 thrl[ix].snapshot[d]->p->type |= m;
}
static int
check_match(int d, int m, int old, int ix)
{
 ((void)((d >= 0 && d <= Seq) || (__assert_fail("d >= 0 && d <= Seq", "reference/upstream/src/cobra_te.c", 1727, __func__),0)));
 if (thrl[ix].snap_pop[d]->p == ((void*)0))
 { if (verbose)
  { fprintf((stderr), "assert fails: snap_pop[d]->p == NULL\n");
  }
  return old;
 }
 ((void)((thrl[ix].snap_pop[d]->p != ((void*)0)) || (__assert_fail("thrl[ix].snap_pop[d]->p != NULL", "reference/upstream/src/cobra_te.c", 1736, __func__),0)));
 if (((thrl[ix].snap_pop[d]->p->type & m) == (uint) m) != (old == 0))
 { if (verbose)
  { printf("\n%s:%d: MATCH  new: %s <%d>  old: %s <%d>  -- %d %d --)\n",
    thrl[ix].q_now->fnm, thrl[ix].q_now->lnr,
    (thrl[ix].snap_pop[d]->p->type & m)?"match ":"mismatch",
    thrl[ix].snap_pop[d]->p->type,
    old?"mismatch":"match",
    thrl[ix].prim_free->i_state,
    d, (1<<d));
  }
  return !(thrl[ix].snap_pop[d]->p->type & m);
 }
 return old;
}
static void
push_prim(int ix)
{ PrimStack *n;
 List *c;
 int d;
 n = get_prim(ix);
 n->nxt = thrl[ix].prim_stack;
 thrl[ix].prim_stack = n;
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { if (!c->s)
  { fprintf((stderr), "push_prim: error\n");
  } else
  { d = c->s->seq;
   ((void)((d >= 0 && d <= Seq) || (__assert_fail("d >= 0 && d <= Seq", "reference/upstream/src/cobra_te.c", 1769, __func__),0)));
   n = get_prim(ix);
   n->nxt = thrl[ix].snapshot[d]->p;
   thrl[ix].snapshot[d]->p = n;
   thrl[ix].snapshot[d]->n += 1;
   if (verbose)
   { printf("Push_prim %s >>> %d\n", n->t->txt, d);
 } } }
}
static void
pop_prim(int ix)
{ PrimStack *n = thrl[ix].prim_stack;
 List *c;
 if (!n)
 { return;
 }
 thrl[ix].prim_stack = n->nxt;
 n->nxt = thrl[ix].prim_free;
 thrl[ix].prim_free = n;
 int d;
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { if (!c->s)
  { fprintf((stderr), "pop_prim:%d: error\n", ix);
  } else
  { d = c->s->seq;
   ((void)((d >= 0 && d <= Seq) || (__assert_fail("d >= 0 && d <= Seq", "reference/upstream/src/cobra_te.c", 1799, __func__),0)));
   n = thrl[ix].snapshot[d]->p;
   if (n)
   { thrl[ix].snapshot[d]->p = n->nxt;
    thrl[ix].snap_pop[d]->p = n;
    thrl[ix].snapshot[d]->n -= 1;
    if (verbose)
    { printf("Pop_prim %s <<< %d\n", n->t->txt, d);
    }
   } else if (0)
   { printf("bad Pop:%d: state %d\n", ix, d);
 } } }
}
static int
check_level(int ix)
{ int rv = 0;
 switch (thrl[ix].q_now->txt[0]) {
 case '}':
 case ')':
 case ']':
  if (!thrl[ix].prim_stack
  || !thrl[ix].prim_stack->t)
  { break;
  }
  if (thrl[ix].prim_stack->t->jmp == thrl[ix].q_now)
  { rv = 2;
  } else
  { rv = 1;
  }
  pop_prim(ix);
  break;
 case '{':
 case '(':
 case '[':
  push_prim(ix);
  break;
 default:
  break;
 }
 return rv;
}
void
clr_matches(int which)
{ Match *m, *nm;
 m = (which == 0) ? matches : old_matches;
 for (; m; m = nm)
 { nm = m->nxt;
  put_match(m);
 }
 if (which == 0)
 { matches = (Match *) 0;
 } else
 { old_matches = (Match *) 0;
 }
}
static Match *
free_m(Match *m)
{ Match *nm;
 nm = m->nxt;
 put_match(m);
 return nm;
}
static void
modify_match(void)
{ Match *m, *prv;
 Prim *q;
__zibra_label("again");
 prv = (Match *) 0;
 for (m = matches; m; prv = m, m = m->nxt)
 { if (!m->from
  || !m->upto)
  { continue;
  }
  for (q = m->from; q && q->seq <= m->upto->seq; q = q->nxt)
  { if (q->mark)
   { continue;
   }
   if (!prv)
   { matches = free_m(m);
   } else
   { prv->nxt = free_m(m);
   }
   __zibra_goto("again");
 } }
}
static void
patterns_show(Named *q, int cnt)
{ FILE *fd = track_fd?track_fd:(stdout);
 Match *r;
 int sz = 0;
 if (!q)
 { return;
 }
 for (r = q->m; r; r = r->nxt)
 { sz++;
 }
 if (!gui)
 { if (cnt >= 0)
  { fprintf(fd, "%3d: ", cnt);
  }
  fprintf(fd, "%s, %d patterns", q->nm, sz);
 }
 if (q->msg && strlen(q->msg) > 0)
 { if (gui)
  { fprintf(fd, "%d title %s = %s",
    cnt, q->nm, q->msg);
  } else
  { fprintf(fd, " :: %s", q->msg);
 } }
 fprintf(fd, "\n");
}
static int
patterns_reversed(Named *q, int cnt)
{
 if (!q)
 { return cnt;
 }
 cnt = patterns_reversed(q->nxt, cnt);
 patterns_show(q, cnt);
 return cnt+1;
}
static void
reverse_delete(Named *q)
{ Match *r;
 if (q)
 { reverse_delete(q->nxt);
  r = q->m;
  while (r)
  { r = free_m(r);
 } }
}
static void
set_report(FILE *fd, int n, const char *s)
{
 fprintf(fd, "%d pattern%s stored in set %s\n", n, n==1?"":"s", s);
}
static int
matches2marks(int doclear)
{ Match *m;
 Prim *p;
 int loc_cnt;
 loc_cnt = 0;
 for (m = matches; m; m = m->nxt)
 { p = m->from;
  if (p)
  { p->bound = m->upto;
   if (!p->mark)
   { loc_cnt++;
   }
   p->mark |= 2;
   for (; p; p = p->nxt)
   { if (!p->mark)
    { loc_cnt++;
    }
    p->mark |= 1;
    if (p == m->upto)
    { p->mark |= 8;
     break;
 } } } }
 if (doclear)
 { clr_matches(0);
 }
 return loc_cnt;
}
static int
preserve_matches(void)
{ int p;
 if (!matches)
 { return 0;
 }
 p = do_markups((const char *) SetName);
 if (strlen(SetName) > 0 && p > 0)
 { new_named_set(SetName);
  matches = (Match *) 0;
  if (gui)
  {
  } else if (!json_format && !no_match && !no_display)
  { set_report((stdout), p, SetName);
  }
  return p;
 }
 return matches2marks(1);
}
static
char *
tp_desc(char *t)
{
 if (t && *t != '\0')
 { return t;
 }
 return " ";
}
static void
show_curstate(int rx, int ix)
{ List *c;
 PrimStack *p;
 Store *b;
 printf("%d/%d %d :: %s :: %s :: ", thrl[ix].tcur->lnr,
  thrl[ix].q_now->lnr, rx, thrl[ix].tcur->txt, thrl[ix].q_now->txt);
 for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
 { State *s = c->s;
  printf("S%d%s | ", s->seq, s->accept?"*":"");
  for (b = s->bindings[ix]; b; b = b->nxt)
  { printf("<%s::%s> ", b->name, b->text);
  }
 }
 for (p = thrl[ix].prim_stack; p; p = p->nxt)
 { printf("%s... ", p->t?p->t->txt:"?...");
 }
 printf("\n");
}
static void
pattern_matched(Named *curset, int which, int N, int M)
{ Match *m;
 int r, n = 0, p = 0, a, b;
 int first_entry = 1;
 FILE *fd = track_fd?track_fd:(stdout);
 char *t;
 int notsamefile = 0;
 int ttag = 0;
 if (verbose)
 { fprintf((stderr), "genmatch>%s\n", curset?curset->nm:"??");
 }
 for (m = matches; m; m = m->nxt)
 { if (!m->from
  || !m->upto)
  { continue;
  }
  if (pattern_filter != ((void*)0)
  && strcmp(pattern_filter, m->from->fnm) != 0)
  { continue;
  }
  if (has_suppress_tags
  && matches_suppress(m->from, m->msg))
  { if (verbose)
   { fprintf((stderr), "%s:%d: warning suppressed by tag match\n",
     m->from->fnm, m->from->lnr);
   }
   continue;
  }
  if (m->from->seq > m->upto->seq)
  { Prim *tmp = m->from;
   m->from = m->upto;
   m->upto = tmp;
  }
  if (strcmp(m->from->fnm, m->upto->fnm) == 0)
  { r = m->upto->lnr - m->from->lnr;
  } else
  { Prim *tmp;
   notsamefile = 1;
   int ln = m->from->lnr;
   r = 1;
   for (tmp = m->from; tmp && tmp->seq <= m->upto->seq; tmp = tmp->nxt)
   { if (tmp->lnr != ln)
    { ln = tmp->lnr;
     r++;
   } }
  }
  if (N >= 0)
  { if (M < 0)
   { if (r < which || r > N)
    { continue;
    }
   } else
   { if (r < N || r > M)
    { continue;
  } } }
  n++;
  if ((N < 0 || M > 0)
  && which != 0
  && n != which)
  { continue;
  }
  if (gui && pattern_filter)
  { fprintf(fd, "tagged %d %d %d %s\n",
    m->from->lnr, m->upto->lnr,
    r, curset->nm);
   continue;
  }
  p++;
  if (json_format)
  { if (m->msg)
   { strncpy(json_msg, m->msg, sizeof(json_msg)-1);
   } else if (strcmp(m->from->fnm, m->upto->fnm) == 0)
   { sprintf(json_msg, "lines %d..%d",
     m->from->lnr, m->upto->lnr);
   } else
   { sprintf(json_msg, "%s:%d..%s:%d",
     m->from->fnm, m->from->lnr,
     m->upto->fnm, m->upto->lnr);
   }
   memset(bvars, 0, sizeof(bvars));
   if (m->bind)
   { Bound *u = m->bind;
    while (u)
    { char vb[512];
     memset(vb, 0, sizeof(vb));
     if (u->bdef
     && u->ref
     && strcmp(u->bdef->txt, u->ref->txt) == 0)
     { snprintf(vb, sizeof(vb), "%s (ln %d..%d)",
       u->bdef->txt, u->bdef->lnr, u->ref->lnr);
      if (strlen(bvars) + strlen(vb) + 3 < sizeof(bvars))
      { if (bvars[0] != '\0')
       { strcat(bvars, ", ");
       }
       strcat(bvars, vb);
     } }
     u = u->nxt;
   } }
   t = curset->msg?curset->msg:curset->nm;
   if (!opened)
   { fprintf(fd, "[\n");
    opened = 1;
    first_entry = 1;
    closed = 0;
   } else if (closed)
   { fprintf(fd, ",[\n");
    opened = 1;
    first_entry = 1;
    closed = 0;
   }
   json_match(curset->nm, t, json_msg, m->from, m->upto, first_entry);
   first_entry = 0;
  } else
  {
   if (p == 1 && curset->msg)
   { fprintf(fd, "%s=== %s ===\n",
     gui?"\n":"",
     curset->msg);
   }
   if (p > 1 && !unnumbered && !tgrep)
   { fprintf(fd, "\n");
   }
   if (!unnumbered)
   { fprintf(fd, "%d: ", n);
    if (Nfiles > 1)
    { fprintf(fd, "%s:", m->from?m->from->fnm : "?");
    }
    fprintf(fd, "%d", m->from?m->from->lnr:0);
    if ((m->from
    && m->upto
    && m->from->lnr != m->upto->lnr)
    || notsamefile)
    { fprintf(fd, "..%s%d",
      notsamefile?"*":"",
      m->upto?m->upto->lnr:0);
    }
    if (r > 0)
    { fprintf(fd, " (%d lines)\n", r);
    }
   } else
   {
   }
   if (m->bind)
   { Bound *q;
    int heading = 0;
    ttag = 0;
    if (m->bind->bdef
                          )
    { heading++;
     fprintf(fd, "\tbound variable matches:");
     fprintf(fd, " %s: (ln %d)",
      m->bind->bdef->txt, m->bind->bdef->lnr);
     if (m->bind->ref)
     {
       fprintf(fd, " :%s (ln %d)",
      m->bind->ref->txt, m->bind->ref->lnr);
       ttag = m->bind->ref->lnr;
       if (m->bind->aref->bound)
       { Prim *g;
      fprintf(fd, " [also: ");
      for (g = m->bind->aref->bound; g; g = g->bound)
      { fprintf(fd, "ln %d%s", g->lnr, g->bound?", ":"");
      }
      fprintf(fd, "]");
     } }
     fprintf(fd, "\n");
    }
    for (q = m->bind->nxt; q; q = q->nxt)
    { if (q->nxt == q)
     { q->nxt = 0;
      fprintf((stderr), "internal error: pattern_matched\n");
     }
     if (!q->bdef
     || !q->ref)
     { continue;
     }
     if (!heading)
     { heading++;
      fprintf(fd, "\tbound variable matches:");
     }
     fprintf(fd, ", %s: (ln %d)",
      q->bdef->txt, q->bdef->lnr);
     fprintf(fd, ", :%s (ln %d)",
      q->ref->txt, q->ref->lnr);
     fprintf(fd, "\n");
    }
   }
   if (!tgrep && (unnumbered || r == 0))
   { fprintf(fd, "\n");
   }
   a = m->from->lnr;
   b = m->upto->lnr;
   if (no_display && r > 5)
   { if (gui)
    { show_line(fd, m->from->fnm, 0, a, a+2, 0);
     fprintf(fd, "...\n");
     show_line(fd, m->upto->fnm, 0, b-2, b, 0);
    } else
    { show_line(fd, m->from->fnm, 0, a, a+1, 0);
     fprintf(fd, "...\n");
     if (notsamefile)
     { char *bnm = strrchr(m->upto->fnm, '/');
      fprintf(fd, "%s", bnm?bnm:m->upto->fnm);
     }
     show_line(fd, m->upto->fnm, 0, b-1, b, 0);
    }
   } else
   {
    if (r == 0 && gui)
    { int omark = m->from->mark;
     m->from->mark = 1;
     switch (display_mode) {
     case 1:
      list("0", "");
      break;
     case 3:
      reproduce(n, "0");
      break;
     case 2:
     default:
      show_line(fd, m->from->fnm, 0, a-5, a+5, a);
      break;
     }
     m->from->mark = omark;
    } else
    { if (strcmp(m->from->fnm, m->upto->fnm) == 0)
     { int req = 0;
      if (tgrep && !unnumbered && a == b)
      { unnumbered = req = 1;
      }
      show_line(fd, m->from->fnm, 0, a, b, ttag);
      if (req)
      { unnumbered = req = 0;
      }
     } else
     { show_line(fd, m->from->fnm, 0, a-1, a+5, a);
      fprintf(fd, " ...");
      if (notsamefile)
      { char *bnm = strrchr(m->upto->fnm, '/');
       fprintf(fd, "%s", bnm?bnm:m->upto->fnm);
      }
      fprintf(fd, "\n");
      show_line(fd, m->upto->fnm, 0, b-5, b+1, a);
    } }
  } }
  if (which != 0
  && n == which)
  { break;
  }
 }
 if (opened && p > 0)
 { fprintf(fd, "]\n");
  closed = 1;
 }
 if (!gui && !no_display && !tgrep)
 { fprintf(fd, "\n%d pattern%s\n", p, p!=1?"s":"");
 }
 fflush(fd);
}
static void
pattern_full(int which, int N, int M)
{ Prim *p;
 int r = 0, n = 0, k;
 int lst, bv = 0;
 int hits = 0;
 int total = 0;
 FILE *fd = track_fd?track_fd:(stdout);
 Prim *ttcur;
 for (ttcur = prim; ttcur; ttcur = ttcur?ttcur->nxt:0)
 { if (!(ttcur->mark & 2))
  { continue;
  }
  if (!ttcur->bound)
  { fprintf(fd, "%s:%d: bound not set, skipping\n",
    ttcur->fnm, ttcur->lnr);
   continue;
  }
  if (pattern_filter != ((void*)0)
  && strcmp(pattern_filter, ttcur->fnm) != 0)
  { continue;
  }
  total++;
  if (N >= 0)
  { k = ttcur->lnr;
   for (p = ttcur, r = 1; p; p = p->nxt)
   { if (p->lnr != k)
    { k = p->lnr;
     r++;
    }
    if (p == ttcur->bound)
    { break;
   } }
   if (M < 0)
   { if (r < which || r > N)
    { continue;
    }
   } else
   { if (r < N || r > M)
    { continue;
  } } }
  n++;
  if ((N < 0 || M > 0)
  && which != 0
  && n != which)
  { continue;
  }
  hits++;
  lst = ttcur->lnr;
  fprintf(fd, "%s:%d..", ttcur->fnm, lst);
  if (strcmp(ttcur->fnm, ttcur->bound->fnm) != 0)
  { fprintf(fd, "%s:", ttcur->bound->fnm);
  }
  fprintf(fd, "%d", ttcur->bound->lnr);
  if (r > 0)
  { fprintf(fd, " (%d lines)\n", r);
  } else
  { fprintf(fd, "\n");
  }
  for (p = ttcur; p; p = p->nxt)
  { if (p->mark & 4)
   { fprintf(fd, "bound var '%s', line %d\n", p->txt, p->lnr);
    bv = p->lnr;
   }
   if (p == ttcur->bound)
   { break;
  } }
  if (no_display && ttcur->bound->lnr+4 > lst)
  { show_line(fd, ttcur->fnm, 0, lst, lst+1, bv);
   fprintf(fd, "...\n");
   show_line(fd, ttcur->fnm, 0, ttcur->bound->lnr-1, ttcur->bound->lnr, bv);
  } else
  { show_line(fd, ttcur->fnm, 0, lst, ttcur->bound->lnr, bv);
  }
  if (which != 0
  && N < 0
  && M < 0)
  { break;
 } }
 if (which == 0
 || M < 0)
 { fprintf(fd, "%d of %d patterns printed\n", hits, total);
 }
}
static void
dp_usage(const char *s, int nr)
{
 printf("dp: unrecognized option '%s'", s);
 if (nr)
 { printf(" (nr=%d)", nr);
 }
 printf("\n");
 dp_help();
}
static void
dp_all(int a, int b, int c)
{ Match *pm = matches;
 Named *x;
 for (x = namedset; x; x = x->nxt)
 { matches = x->m;
  if (matches)
  { pattern_matched(x, a, b, c);
 } }
 matches = pm;
}
static void
strip_escapes(char *c)
{
 while (*c != '\0')
 { if (*c == '\\')
  { *c = ' ';
   if (*(c+1) == '|'
   && *(c+2) == '\\'
   && *(c+3) == '|')
   { *(c+1) = '|';
    *(c+2) = '|';
    *(c+3) = ' ';
  } }
  c++;
 }
}
static Lextok *
parse_constraint(char *c)
{ char *ob = b_cmd;
 char *oy = yytext;
 Lextok *rv = ((void*)0);
 strip_escapes(c);
 b_cmd = yytext = c;
 rv = prep_eval();
 b_cmd = ob;
 yytext = oy;
 return rv;
}
static void
store_constraint(int n, Lextok *p)
{
 if (n < 0 || n >= 256)
 { fprintf((stderr), "error: constraint %d out of range (max %d)\n",
   n, 256);
  return;
 }
 if (constraints[n]
 && p != constraints[n]
 && verbose
 && !json_format
 && !no_match
 && !no_display)
 { fprintf((stderr), "warning: constraint %d redefined\n", n);
 }
 constraints[n] = p;
}
static int
is_brace(const char t)
{
 switch (t) {
 case '{':
 case '}':
 case '(':
 case ')':
 case '[':
 case ']':
  return 1;
 default:
  break;
 }
 return 0;
}
static int
get_positions(char *t)
{ int n;
 while (*t != '\0')
 { if ((*t == '<' || *t == '@')
  && (0 ? isdigit((int) *(t+1)) : ((unsigned)((int) *(t+1))-'0') < 10))
  { if (*t == '@'
   && is_brace(*(t-1)))
   { t++;
    continue;
   }
   n = atoi(t+1);
   if (n >= 256
   || n < 0)
   { printf("error: bad position or constraint nr %d\n", n);
    return -1;
   }
   break;
  }
  t++;
 }
 return (*t == '<');
}
static char *
get_constraints(char *t)
{ char *s, *r, *v, *c, *d;
 int nr, nest;
 Lextok *p;
 for (s = t; *s != '\0'; s++)
 { if (*s == '@'
  && (0 ? isdigit((int) *(s+1)) : ((unsigned)((int) *(s+1))-'0') < 10)
  && !is_brace(*(s-1)))
  { break;
 } }
 if (*s == '\0')
 { for (nr = 0; nr < 256; nr++)
  { constraints[nr] = 0;
  }
  return t;
 }
 v = r = (char *) emalloc(strlen(t)+1, 110);
 for (s = t; *s != '\0'; s++)
 { if (*s != '@'
  || is_brace(*(s-1))
  || !(0 ? isdigit((int) *(s+1)) : ((unsigned)((int) *(s+1))-'0') < 10))
  { *v++ = *s;
  } else
  { s++;
   nr = atoi(s);
   while ((0 ? isdigit((int) *s) : ((unsigned)((int) *s)-'0') < 10)
   || (((int) *s) == ' ' || ((int) *s) == '\t'))
   { s++;
   }
   if (*s == '\\')
   { s++;
   }
   if (*s != '(' || !strchr(s, ')'))
   { fprintf((stderr), "error: missing '(...)' after @%d, saw '%c'\n", nr, *s);
    r = ((void*)0);
    break;
   }
   c = d = (char *) emalloc(strlen(s)+1, 110);
   nest = 0;
   while (*s != '\0' && (*s != ')' || nest > 1))
   { if (*s == '(')
    { nest++;
    } else if (*s == ')')
    { nest--;
    }
    *d++ = *s++;
   }
   if (*(d-1) == '\\')
   { *(d-1) = ')';
   } else
   { *d++ = ')';
   }
   *d = '\0';
   fflush((stdout));
   *(d-1) = '\0';
   p = parse_constraint(c+1);
   if (p)
   { store_constraint(nr, p);
    if (verbose>1)
    { printf("constraint %d = '%s' -- parses: %p\n",
      nr, c+1, (void *) p);
    }
   } else
   { if (verbose)
    { fprintf((stderr), "constraint %d (%s) fails to parse\n", nr, c+1);
    }
    r = ((void*)0);
    break;
 } } }
 return r;
}
static Bound *
clone_bound(Bound *b)
{ Bound *r, *n;
 Bound *cloned = (Bound *) 0;
 for (r = b; r; r = r->nxt)
 { n = get_bound();
  n->bdef = r->bdef;
  n->ref = r->ref;
  n->aref = r->aref;
  n->nxt = cloned;
  cloned = n;
 }
 return cloned;
}
static void
set_union(Match *a, Match *b)
{ Match *m, *p, *q = a;
 Named *n;
 Match *om = matches;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
__zibra_label("L"); for (m = q; m; m = m->nxt)
 { p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 if (q == a)
 { q = b;
  __zibra_goto("L");
 }
 matches = om;
 if (gui)
 { printf("%d matches stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((stdout), cnt, SetName);
 }
}
static int
has_element(Match *b, Match *m)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (n->from == m->from
  && n->upto == m->upto)
  { return 1;
 } }
 return 0;
}
static void
set_difference(Match *a, Match *b, int how)
{ Match *m, *p;
 Named *n;
 Match *om = matches;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (has_element(b, m) == how)
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d matches stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((stderr), cnt, SetName);
 }
}
static void
copy_set(const char *s)
{ Match *m, *p;
 Named *n, *x;
 Match *om = matches;
 int cnt = 0;
 x = findset(s, 0);
 ((void)((x) || (__assert_fail("x", "reference/upstream/src/cobra_te.c", 2764, __func__),0)));
 matches = (Match *) 0;
 new_named_set(SetName);
 matches = om;
 n = namedset;
 n->msg = x->msg;
 for (m = x->m; m; m = m->nxt)
 { p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((stderr), cnt, SetName);
 }
}
static int
a_contains_b(Match *a, Match *b)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (n->from >= a->from
  && n->upto <= a->upto)
  { return 1;
 } }
 return 0;
}
static int
a_meets_b(Match *a, Match *b)
{ Match *n;
 Prim *p;
 if (!a->upto)
 { return 0;
 }
 p = a->upto->nxt;
 for (n = b; n; n = n->nxt)
 { if (n->from == p)
  { return 1;
 } }
 return 0;
}
static int
a_precedes_b(Match *a, Match *b)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (n->upto
  && n->upto < a->from)
  { return 1;
 } }
 return 0;
}
static int
a_overlaps_b(Match *a, Match *b)
{ Match *n;
 for (n = b; n; n = n->nxt)
 { if (a->from < n->from
  && a->upto >= n->from
  && a->upto <= n->upto)
  { return 1;
 } }
 return 0;
}
static void
set_during(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_contains_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((stderr), cnt, SetName);
 }
}
static void
set_meets(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_meets_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((stderr), cnt, SetName);
 }
}
static void
set_precedes(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_precedes_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((stderr), cnt, SetName);
 }
}
static void
set_overlaps(Match *a, Match *b)
{ Match *m, *p, *om = matches;
 Named *n;
 int cnt = 0;
 matches = (Match *) 0;
 new_named_set(SetName);
 n = namedset;
 for (m = a; m; m = m->nxt)
 { if (!a_overlaps_b(m, b))
  { continue;
  }
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = m->from;
  p->upto = m->upto;
  p->bind = clone_bound(m->bind);
  p->nxt = n->m;
  n->m = p;
  cnt++;
 }
 matches = om;
 if (gui)
 { printf("%d patterns stored in %s\n", cnt, SetName);
 } else if (!json_format && !no_match && !no_display)
 { set_report((stderr), cnt, SetName);
 }
}
static void
strip_quotes(char *s)
{
 if (*s == '"' || *s == '\'')
 { memcpy(s, s+1, strlen(s));
 }
 while (*s != '\0')
 { if (*s == '"' || *s == '\'')
  { if (*(s+1) == '\0')
   { *s = '\0';
    break;
   } else
   { *s = ' ';
  } }
  s++;
 }
}
static void
new_subset(const char *s, Prim *lst)
{ Prim *nm;
 for (nm = lst; nm; nm = nm->nxt)
 { add_pattern(s, "subset", nm->jmp, nm->bound, 0);
 }
}
static void
set_slice(const char *Target, const char *Source, char *Constraint)
{ Lextok c, *d;
 Named *x;
 x = findset(Source, 1);
 if (!x)
 { return;
 }
 while (*Constraint == ' ' || *Constraint == '\t')
 { Constraint++;
 }
 if (*Constraint == '(')
 { d = parse_constraint(Constraint);
 } else
 { set_string_type(&c, Constraint);
  d = &c;
 }
 clone_set(x, d);
 slice_set(x, d, 1);
 new_subset(Target, x->cloned);
}
static void
clone_set(Named *x, Lextok *constraint)
{ Prim *q = ((void*)0);
 Match *y;
 Prim *r;
 Bound *b;
 int n;
 if (x->cloned
 && constraint == ((void*)0)
 && x->constraint == 0)
 { return;
 }
 for (y = x->m; y; y = y->nxt)
 { r = (Prim *) emalloc(sizeof(Prim), 144);
  r->txt = "Pattern";
  r->typ = x->nm;
  r->fnm = y->from?y->from->fnm:"fnm";
  r->lnr = y->from?y->from->lnr:0;
  r->seq = Seq++;
  r->jmp = y->from;
  r->bound = y->upto;
  if (y->bind)
  { n = 0;
   for (b = y->bind; b && n < 4; b = b->nxt)
   { if (b->bdef && b->ref)
    { r->mbnd[n++] = b->bdef;
     r->mbnd[n++] = b->ref;
    }
    if (b == b->nxt)
    { b->nxt = 0;
     fprintf((stderr), "internal error: clone_set\n");
  } } }
  r->nxt = q;
  if (q)
  { q->prv = r;
  }
  q = r;
 }
 x->cloned = q;
 x->constraint = (constraint != ((void*)0));
}
static Prim *
clone_all(Lextok *constraint, int ix)
{ Named *x;
 Prim *t, *h = ((void*)0);
 for (x = namedset; x; x = x->nxt)
 { clone_set(x, constraint);
  if (x->cloned)
  { if (h)
   { t = x->cloned;
    while (t->nxt)
    { t = t->nxt;
    }
    t->nxt = h;
   }
   h = x->cloned;
   x->cloned = ((void*)0);
 } }
 if (!h)
 { h = (Prim *) hmalloc(sizeof(Prim), ix, 143);
  h->seq = 0;
 }
 return h;
}
static void
pe_search_range(Prim *from, Prim *upto, int ix)
{
 pe_search(from, upto, ix);
}
static void *
pe_search_run(void *arg)
{ int *i = (int *) arg;
 Prim *from, *upto;
 from = tokrange[*i]->from;
 upto = tokrange[*i]->upto;
 pe_search_range(from, upto, *i);
 return ((void*)0);
}
static void
pe_search(Prim *from, Prim *upto, int ix)
{ List *c;
 Trans *t;
 State *s;
 Trans dummy;
 char *m;
 char *p;
 int anychange = 0;
 int mustbreak = 0;
 int rx;
 int tmx;
 memset(&dummy, 0, sizeof(Trans));
 for (thrl[ix].tcur = from;
  thrl[ix].tcur && thrl[ix].tcur->seq <= upto->seq;
  thrl[ix].tcur = thrl[ix].tcur->nxt)
 {
  if (Topmode && thrl[ix].tcur->mark == 0)
  { continue;
  }
  free_list(thrl[ix].current, ix);
  free_list(1 - thrl[ix].current, ix);
  copy_list(2, ix, thrl[ix].current);
  clr_stacks(ix);
  if (stream == 1
  && thrl[ix].tcur->seq + 100 > plst->seq)
  { Prim *place = thrl[ix].tcur;
   if (add_stream(thrl[ix].tcur))
   { thrl[ix].tcur = place;
   } else
   { stream = 2;
  } }
  for (thrl[ix].q_now = thrl[ix].tcur; thrl[ix].q_now; thrl[ix].q_now = thrl[ix].q_now->nxt)
  {
   if (!across_file_match
   && thrl[ix].q_now->fnm != thrl[ix].tcur->fnm)
   { if (verbose)
    { printf("stop match attempt at file boundary\n");
    }
    break;
   }
   anychange = 0;
   if (*(thrl[ix].q_now->txt+1) == '\0')
   { rx = check_level(ix);
   } else
   { rx = 0;
   }
   if (verbose)
   { show_curstate(rx, ix);
   }
   for (c = thrl[ix].curstates[thrl[ix].current]; c; c = c->nxt)
   { s = c->s;
    if (!has_positions
    && s->seq < 256
    && constraints[s->seq])
    {
     thrl[ix].e_bindings = s->bindings[ix];
     if (!evaluate(thrl[ix].q_now, constraints[s->seq], 1, ix))
     { if (verbose)
      { printf("S%d: constraint does not hold\n", s->seq);
      }
      continue;
    } }
    for (t = s->trans; t; t = t->nxt)
    { if (verbose)
     { printf("\tcheck %d->%d	%s, pat: '%s',  %s,  %s\t:: nxt S%d",
       s->seq, t->dest,
       t->match?"match":"-nomatch-",
       t->pat?t->pat:" -nopat- ",
       t->recall?"recall":"-norecall-",
       t->or?"or":"no_or",
       (c->nxt && c->nxt->s)?c->nxt->s->seq:-1);
      if (t->cond)
      { printf(" <constraint %d>\n", t->cond);
      } else
      { printf("\n");
     } }
     if (has_positions
     && t->cond)
     { thrl[ix].e_bindings = s->bindings[ix];
      if (!evaluate(thrl[ix].q_now, constraints[t->cond], 1, ix))
      { if (verbose)
       { printf("\tconstraint %d fails (S%d -> S%d) <%s>\n",
         t->cond, s->seq, t->dest, thrl[ix].q_now->txt);
       }
       continue;
      } else if (verbose)
      { printf("\t%s:%d: '%s' constraint %d holds (%d) (S%d -> S%d)\n",
        thrl[ix].q_now->fnm, thrl[ix].q_now->lnr, thrl[ix].q_now->txt,
        t->cond,
        (thrl[ix].q_now->jmp?thrl[ix].q_now->jmp->lnr:0) - thrl[ix].q_now->lnr,
        s->seq, t->dest);
     } }
     if (!t->pat)
     { if (!t->match)
      { if (thrl[ix].q_now->prv)
       { thrl[ix].q_now = thrl[ix].q_now->prv;
       } else
       { fprintf((stderr), "%s:%d: re error for . (s%d->s%d) <%p>\n",
        thrl[ix].tcur->fnm, thrl[ix].tcur->lnr,
        s->seq, t->dest,
        (void *) t->nxt);
         break;
       }
      } else
      {
       if (thrl[ix].q_now->txt[0] == '{'
       || thrl[ix].q_now->txt[0] == '('
       || thrl[ix].q_now->txt[0] == '[')
       { if (verbose)
        { printf("\timplicit . match of %s\n",
          thrl[ix].q_now->txt);
        }
        ((void)((thrl[ix].prim_stack) || (__assert_fail("thrl[ix].prim_stack", "reference/upstream/src/cobra_te.c", 3317, __func__),0)));
        mark_prim(c->s->seq, 1, ix);
        if ((ulong) Seq < 8*sizeof(uint))
        { thrl[ix].prim_stack->i_state |= (1 << s->seq);
        } else
        { thrl[ix].prim_stack->i_state = s->seq;
        }
       } else if (rx)
       { int mismatch;
        if (verbose)
        { printf("\timplicit . match of '%s' :: ",
          thrl[ix].q_now->txt);
        }
        ((void)((thrl[ix].prim_free) || (__assert_fail("thrl[ix].prim_free", "reference/upstream/src/cobra_te.c", 3331, __func__),0)));
        if ((ulong) Seq < 8*sizeof(uint))
        { mismatch = !(thrl[ix].prim_free->i_state & (1 << s->seq));
        } else
        { mismatch = (thrl[ix].prim_free->i_state != (uint) s->seq);
        }
        mismatch = check_match(s->seq, 1, mismatch, ix);
        if (!(thrl[ix].prim_free->type & 1)
        || mismatch)
        {
         if (verbose)
         { printf("rejected [%d %d %d]\n",
           thrl[ix].prim_free->type,
           thrl[ix].prim_free->i_state,
           s->seq);
         }
         continue;
        } else
        { if (verbose)
         { printf("accepted (%d)\n",
           thrl[ix].prim_free->type);
      } } } }
      mk_active(s->bindings[ix], 0, s->seq, t->dest, 1-thrl[ix].current, ix);
      anychange = 1;
      if (is_accepting(s->bindings[ix], t->dest, ix))
      {
       __zibra_goto("L");
      }
      continue;
     }
     if (t->recall)
     {
      if (recall(c->s, t, thrl[ix].q_now->txt, ix))
      { if (!t->match
       && (thrl[ix].q_now->txt[0] == '{'
         || thrl[ix].q_now->txt[0] == '('
         || thrl[ix].q_now->txt[0] == '['))
       { if (verbose)
        { printf("\timplicit ^ match of %s\n",
          thrl[ix].q_now->txt);
        }
        ((void)((thrl[ix].prim_stack) || (__assert_fail("thrl[ix].prim_stack", "reference/upstream/src/cobra_te.c", 3385, __func__),0)));
        mark_prim(c->s->seq, 1, ix);
        if ((ulong) Seq < 8*sizeof(uint))
        { thrl[ix].prim_stack->i_state |= (1 << s->seq);
        } else
        { thrl[ix].prim_stack->i_state = s->seq;
        }
       }
       if (!t->match && rx)
       { int mismatch;
        if (verbose)
        { printf("\timplicit ^ MATCH of '%s' :: ",
          thrl[ix].q_now->txt);
        }
        ((void)((thrl[ix].prim_free) || (__assert_fail("thrl[ix].prim_free", "reference/upstream/src/cobra_te.c", 3400, __func__),0)));
        if ((ulong) Seq < 8*sizeof(uint))
        { mismatch = !(thrl[ix].prim_free->i_state & (1 << s->seq));
        } else
        { mismatch = (thrl[ix].prim_free->i_state != (ulong) s->seq);
        }
        mismatch = check_match(s->seq, 1, mismatch, ix);
        if (!(thrl[ix].prim_free->type & 1)
        || mismatch)
        {
         if (verbose)
         { printf("rejected.\n");
         }
         continue;
        }
        if (verbose)
        { printf("accepted (%d)\n",
          thrl[ix].prim_free->type);
        }
       }
       mk_active(s->bindings[ix], 0, s->seq, t->dest, 1-thrl[ix].current, ix);
       anychange = 1;
       if (is_accepting(s->bindings[ix], t->dest, ix))
       {
        __zibra_goto("L");
      } }
      continue;
     }
     if (t->or)
     { Range *r;
      if (t->match)
      { for (r = t->or; r; r = r->or)
       { if (*(r->pat) == '@')
        { m = tp_desc(thrl[ix].q_now->typ);
         p = r->pat+1;
        } else
        { m = thrl[ix].q_now->txt;
         p = r->pat;
         if (strcmp(p, ".") == 0)
         { __zibra_goto("is_match");
         }
        }
        if (*p == '/'
        && strlen(p) > 1)
        { regex_t *z = te_regstart(p+1, 2, ix);
         tmx = z?regexec((z), (m), 0,0,0):0;
        } else if (*p == '\\')
        { tmx = strcmp(m, p+1);
        } else
        { if (*(r->pat) == '@'
         && strcmp(p, "const") == 0)
         { tmx = strncmp(m, "const", 5);
         } else
         { tmx = strcmp(m, p);
        } }
        if (tmx == 0)
        { if (verbose)
         { printf("regex matches -> accept\n");
         }
         __zibra_goto("is_match");
        }
        if (*p == ':' && *(p+1) != '\0')
        { dummy.recall = (p+1);
         if (verbose)
         { printf("\tbound var ref '%s' vs '%s'\n",
           p, m);
         }
         if (recall(c->s, &dummy, m, ix))
         { if (verbose)
          { printf(" matched\n");
          }
          __zibra_goto("is_match");
         } else if (verbose)
         { printf(" not matched\n");
         }
        } else if (strcmp(m, p) == 0)
        { __zibra_goto("is_match");
       } }
       continue;
      } else
      { for (r = t->or; r; r = r->or)
       { if (*(r->pat) == '@')
        { m = tp_desc(thrl[ix].q_now->typ);
         p = r->pat+1;
         if (strcmp(m, p) == 0
         || (strcmp(p, "const") == 0
         && strncmp(m, "const", 5) == 0))
         { break;
         }
        } else
        { m = thrl[ix].q_now->txt;
         p = r->pat;
         if (*p == '/'
         && strlen(p) > 1)
         { regex_t *z = te_regstart(p+1, 3, ix);
          tmx = z?regexec((z), (m), 0,0,0):0;
         } else if (*p == '\\')
         { tmx = strcmp(m, p+1);
         } else
         { tmx = strcmp(m, p);
         }
         if (tmx == 0)
         { if (verbose)
          { printf("regex matches -> reject\n");
          }
          break;
         }
         if (*p == ':' && *(p+1) != '\0')
         { dummy.recall = (p+1);
          if (verbose)
          { printf("\tbound var ^'%s' vs '%s'\t",
            p, m);
          }
          if (recall(c->s, &dummy, m, ix))
          { if (verbose)
           { printf(" matching\n");
           }
           continue;
          } else if (verbose)
          { printf(" not matching\n");
          }
          break;
         } else if (strcmp(m, p) == 0)
         { break;
       } } }
       if (r)
       { continue;
       }
       __zibra_goto("is_match");
     } }
     if (*(t->pat) == '@')
     { m = tp_desc(thrl[ix].q_now->typ);
      p = t->pat+1;
     } else
     { m = thrl[ix].q_now->txt;
      p = t->pat;
      if (p[1] == '@' && (0 ? isdigit((int) p[2]) : ((unsigned)((int) p[2])-'0') < 10))
      { int nr = atoi(&p[2]);
       switch (p[0]) {
       case '{':
        if (thrl[ix].q_now->curly == nr)
        { p = "{";
        }
        break;
       case '(':
        if (thrl[ix].q_now->round == nr)
        { p = "(";
        }
        break;
       case '[':
        if (thrl[ix].q_now->bracket == nr)
        { p = "[";
        }
        break;
       default:
        break;
       }
      }
     }
     if (*p == '/'
     && strlen(p) > 1)
     {
      tmx = regexec((t->t), (m), 0,0,0);
     } else if (*p == '\\')
     { tmx = strcmp(m, p+1);
     } else
     { if (*(t->pat) == '@'
      && strcmp(p, "const") == 0)
      { tmx = strncmp(m, "const", 5);
      } else
      { tmx = strcmp(m, p);
     } }
     if (t->match != (tmx != 0))
     { if (*(m+1) == '\0')
      {
       if (t->match)
       { if (*m == '{' || *m == '(' || *m == '[')
        {
         if (verbose)
         { printf("\texplicit match of %s\n", m);
         }
         ((void)((thrl[ix].prim_stack) || (__assert_fail("thrl[ix].prim_stack", "reference/upstream/src/cobra_te.c", 3608, __func__),0)));
         mark_prim(c->s->seq, 2, ix);
        }
        if (rx)
        {
         if (verbose)
         { printf("\texplicit match of '%s' :: ", m);
         }
         ((void)((thrl[ix].prim_free) || (__assert_fail("thrl[ix].prim_free", "reference/upstream/src/cobra_te.c", 3617, __func__),0)));
         if (!(thrl[ix].prim_free->type & 2))
         {
          if (verbose)
          { printf("rejected..\n");
          }
          continue;
         }
         if (verbose)
         { printf("accepted\n");
         }
         if (rx == 2)
         { mustbreak = 1;
          leave_state(c->s->seq, 1-thrl[ix].current, ix);
      } } } }
  __zibra_label("is_match");
      if (t->saveas)
      { Store *b;
       b = saveas(s, t->saveas, thrl[ix].q_now->txt, ix);
       if (verbose)
       { printf("==%s:%d: New Binding: %s -> %s (%p)\n",
         thrl[ix].q_now->fnm, thrl[ix].q_now->lnr,
         t->saveas, thrl[ix].q_now->txt, (void *) b);
       }
       mk_active(s->bindings[ix], b, s->seq, t->dest, 1-thrl[ix].current, ix);
      } else
      { mk_active(s->bindings[ix], 0, s->seq, t->dest, 1-thrl[ix].current, ix);
      }
      anychange = 1;
      if (is_accepting(s->bindings[ix], t->dest, ix))
      { if (verbose)
       { printf("\t\tgoto L (%d -> %d) anychange: %d\n",
         s->seq, t->dest, anychange);
       }
       __zibra_goto("L");
      }
     }
     if (mustbreak)
     { mustbreak = 0;
      break;
     }
    }
   }
  __zibra_label("L"); mustbreak = 0;
   free_list(thrl[ix].current, ix);
   if (anychange)
   { thrl[ix].current = 1 - thrl[ix].current;
    if (thrl[ix].fullmatch)
    { thrl[ix].fullmatch = 0;
     break;
    }
   } else
   { break;
   }
  }
 }
}
int
json_convert(const char *s)
{ Named *ns;
 Match *m;
 int n = 0;
 ns = findset(s, 1);
 if (ns && ns->m)
 { m = matches;
  matches = ns->m;
  (void) do_markups(s);
  n = matches2marks(0);
  matches = m;
 }
 return n;
}
void
undo_matches(void)
{ Match *tmp;
 tmp = matches;
 matches = old_matches;
 old_matches = tmp;
}
void
patterns_create(void)
{ Match *om = matches;
 Match *p;
 Prim *w;
 int p_cnt = 0;
 int m_cnt = 0;
 matches = (Match *) 0;
 for (w = prim; w; w = w?w->nxt:w)
 { if (w->mark == 0)
  { continue;
  }
  m_cnt++;
  p = (Match *) emalloc(sizeof(Match), 100);
  p->from = w;
  while (w && w->mark)
  { w = w->nxt;
   m_cnt++;
  }
  p->upto = (w && w->prv)?w->prv:plst;
  p->nxt = matches;
  matches = p;
  p_cnt++;
 }
 if (p_cnt > 0)
 { new_named_set(SetName);
 }
 matches = om;
 if (gui)
 { printf("%d matches stored in %s (patterns_create)\n", p_cnt, SetName);
 } else
 { if (verbose
  || (!json_format
   && !no_match
   && !no_display))
  { printf("%d marks -> %d patterns stored in %s\n", m_cnt, p_cnt, SetName);
 } }
}
void
patterns_json(char *s)
{ Named *q;
 Match *m;
 char *t;
 int first_entry = 1;
 q = findset(s, 0);
 if (!q)
 { if (!json_format && !no_display && !no_match)
  { fprintf((stderr), "pattern set '%s' not found\n", s);
  }
  return;
 }
 for (m = q->m; m; m = m->nxt)
 { if (has_suppress_tags
  && matches_suppress(m->from, m->msg))
  { if (verbose)
   { fprintf((stderr), "%s:%d: warning suppressed by tag match\n",
     m->from->fnm, m->from->lnr);
   }
   continue;
  }
  if (m->msg)
  { strncpy(json_msg, m->msg, sizeof(json_msg)-1);
  } else if (strcmp(m->from->fnm, m->upto->fnm) == 0)
  { sprintf(json_msg, "lines %d..%d",
    m->from->lnr, m->upto->lnr);
  } else
  { sprintf(json_msg, "%s:%d..%s:%d",
    m->from->fnm, m->from->lnr,
    m->upto->fnm, m->upto->lnr);
  }
  t = q->msg?q->msg:q->nm;
  json_match(s, t, json_msg, m->from, m->upto, first_entry);
  first_entry = 0;
 }
}
void
patterns_list(char *s)
{
 if (strlen(s) > 0)
 { patterns_show(findset(s, 1), -1);
 } else
 { (void) patterns_reversed(namedset, 1);
 }
}
void
patterns_rename(char *s)
{ Named *q;
 char *p = s;
 if (!s)
 { fprintf((stderr), "usage: ps rename A B\n");
  return;
 }
 while (*p != ' ' && *p != '\0')
 { p++;
 }
 if (*p == ' ')
 { *p = '\0';
  p++;
 } else
 { fprintf((stderr), "usage: ps rename A B\n");
  return;
 }
 q = findset(s, 1);
 if (q)
 { if (strlen(p) > strlen(s))
  { q->nm = (char *) emalloc(strlen(p)+1, 145);
  }
  strcpy(q->nm, p);
 }
}
void
patterns_delete(void)
{ Named *q, *pq = ((void*)0);
 Match *r;
 if (strcmp(SetName, "*") == 0
 || strcmp(SetName, "all") == 0)
 { reverse_delete(namedset);
  namedset = 0;
  return;
 }
 for (q = namedset; q; pq = q, q = q->nxt)
 { if (strcmp(q->nm, SetName) == 0
  && strlen(SetName) == strlen(q->nm))
  { if (pq)
   { pq->nxt = q->nxt;
   } else
   { namedset = q->nxt;
   }
   q->nxt = ((void*)0);
   r = q->m;
   while (r)
   { r = free_m(r);
   }
   if (!json_format && !no_match && !no_display)
   { printf("pattern set '%s' deleted\n", SetName);
   }
   return;
 } }
 if (!json_format && !no_match && !no_display)
 { fprintf((stderr), "pattern set '%s' not found\n", SetName);
 }
}
void
dp_help(void)
{
 printf("dp *			# display all results from all current pattern sets\n");
 printf("dp setname		# display all results of one specific pattern set\n");
 printf("dp [setname *] n		# display only the n-th match\n");
 printf("dp [setname *] N M	# display only matches from N to M lines long\n");
 printf("dp [setname *] n N M	# display only the n-th match within the given length range\n");
 printf("dp filter file.c	# restrict output of dp commands to matches in file.c\n");
 printf("dp filter off		# remove filter from dp output\n");
 printf("dp help			# print this message\n");
 printf("when used in 'terse' mode dp prints only the first and last 2 lines of each multi-line match\n");
}
void
patterns_display(const char *te)
{ int j = 0;
 int nr, a, b, c;
 Named *ns;
 Match *pm = matches;
 char nm[512];
 while (te[j] == ' ' || te[j] == '\t')
 { j++;
 }
 if (strncmp(te, "help", strlen("help")) == 0
 || strcmp(te, "?") == 0)
 { dp_help();
  return;
 }
 if (strncmp(te, "filter", strlen("filter")) == 0)
 { FILE *tfd;
  int k = j + strlen("filter");
  nr = sscanf(&te[k], "%s", nm);
  if (nr != 1)
  { fprintf((stderr), "usage: dp filter filename.c\n");
   return;
  }
  if (strcmp(nm, "off") == 0)
  { pattern_filter = ((void*)0);
   return;
  }
  if ((tfd = fopen(nm, "r")) == ((void*)0))
  { fprintf((stderr), "error: no such file '%s'\n", nm);
   return;
  }
  fclose(tfd);
  pattern_filter = (char *) emalloc(strlen(nm)+1, 143);
  strcpy(pattern_filter, nm);
  return;
 }
 if ((0 ? isalpha((uchar) te[j]) : (((unsigned)((uchar) te[j])|32)-'a') < 26) || te[j] == '*' || te[j] == '_')
 { a = b = c = 0;
  nr = sscanf(&te[j], "%s %d %d %d", nm, &a, &b, &c);
  switch (nr) {
  case 1: a = 0;
  case 2: b = -1;
  case 3: c = -1;
  case 4:
   if (te[j] == '*')
   { dp_all(a, b, c);
    break;
   }
   ns = findset(nm, 1);
   if (ns && ns->m)
   { matches = ns->m;
    pattern_matched(ns, a, b, c);
    matches = pm;
   }
   break;
  default:
   dp_usage(&te[j], nr);
   break;
  }
 } else if ((0 ? isdigit((int) te[j]) : ((unsigned)((int) te[j])-'0') < 10))
 { nr = sscanf(&te[j], "%d %d %d", &a, &b, &c);
  switch (nr) {
  case 1: b = -1;
  case 2: c = -1;
  case 3: pattern_full(a, b, c);
    break;
  default: dp_usage(&te[j], nr);
    break;
  }
 } else if (te[j] == '\0')
 { pattern_full(0, -1, -1);
 } else
 { dp_usage(&te[j], 0);
 }
}
void
setname(char *s)
{
 strncpy(SetName, s, sizeof(SetName)-1);
}
void
set_operation(char *s)
{ int nr;
 char name1[512];
 char name2[512];
 char op, *x;
 Named *ns1, *ns2;
 Match *m1, *m2;
 if (strlen(SetName) == 0)
 { printf("no target set name define\n");
  return;
 }
 x = strchr(s, '(');
 if (x != ((void*)0))
 { strcpy(name2, x);
 }
 strip_quotes(SetName);
 strip_quotes(s);
 while (__isspace((uchar) *s))
 { s++;
 }
 if (!(0 ? isalpha((uchar) *s) : (((unsigned)((uchar) *s)|32)-'a') < 26))
 { printf("bad setname '%s'\n", s);
  return;
 }
 if (strstr(s, " with ") != ((void*)0))
 { if (x)
  { nr = sscanf(s, "%s with", name1);
   nr++;
  } else
  { nr = sscanf(s, "%s with %s", name1, name2);
  }
  if (nr != 2)
  { printf("error: usage: ps A = B with [\"string\" or (expr)]\n");
   return;
  }
  set_slice(SetName, name1, name2);
  return;
 }
 nr = sscanf(s, "%s %c %s", name1, &op, name2);
 if (nr != 3
 || !(0 ? isalpha((uchar) name1[0]) : (((unsigned)((uchar) name1[0])|32)-'a') < 26)
 || !(0 ? isalpha((uchar) name2[0]) : (((unsigned)((uchar) name2[0])|32)-'a') < 26))
 { printf("error: undefined set operation '%s'\n", s);
  return;
 }
 ns1 = findset(name1, 0);
 ns2 = findset(name2, 0);
 m1 = ns1?ns1->m:0;
 m2 = ns2?ns2->m:0;
 switch (op) {
 case '+':
 case '|':
  if (!m1 || !m2)
  { if (m1)
   { copy_set(name1);
   } else if (m2)
   { copy_set(name2);
   }
   break;
  }
  set_union(m1, m2);
  break;
 case '\\':
 case '-':
 case '^':
  if (!m1)
  { break;
  }
  if (!m2)
  { copy_set(name1);
   break;
  }
  set_difference(m1, m2, 1);
  break;
 case '&':
  if (!m1 || !m2)
  { break;
  }
  set_difference(m1, m2, 0);
  break;
 case 'd':
 case '*':
  if (!m1 || !m2)
  { break;
  }
  set_during(m1, m2);
  break;
 case 'm':
  if (!m1 || !m2)
  { break;
  }
  set_meets(m1, m2);
  break;
 case '<':
  if (!m1 || !m2)
  { break;
  }
  set_precedes(m1, m2);
  break;
 case '>':
  if (!m1 || !m2)
  { break;
  }
  set_precedes(m2, m1);
  break;
 case '(':
  if (!m1 || !m2)
  { break;
  }
  set_overlaps(m1, m2);
  break;
 case ')':
  if (!m1 || !m2)
  { break;
  }
  set_overlaps(m2, m1);
  break;
 default:
  printf("unrecognized set operation '%c'\n", op);
  break;
 }
 return;
}
int
is_pset(const char *s)
{ Named *x;
 x = findset(s, 0);
 return (x != ((void*)0));
}
Prim *
cp_pset(char *s, Lextok *constraint, int ix)
{ Named *x;
 if (!s)
 { if (verbose)
  { fprintf((stderr), "no set reference given\n");
  }
  return 0;
 }
 if (strcmp(s, "*") == 0)
 { return clone_all(constraint, ix);
 }
 x = findset(s, 0);
 if (!x || !x->m)
 { if (verbose)
  { fprintf((stderr), "warning: cp_pset: no such (or empty) set '%s'\n", s);
  }
  return 0;
 }
 clone_set(x, constraint);
 slice_set(x, constraint, 0);
 return x->cloned;
}
void
pe_help(void)
{
 printf("pe [&] [setname:] pattern_expr [constraint]*\n");
 printf(" where pattern_expr is a regex on token names, optionally\n");
 printf(" containing name bindings and/or position references\n");
 printf(" position_reference: < [0-9]+ >\n");
 printf(" constraint        : @ [0-9]+ ( token_expr )\n");
 printf(" the token_expr in a constraint is as defined in the query language\n");
 printf(" but it can also contain bound variable references\n");
}
static void
map_to_lowercase(void)
{ Prim *r;
 char *s;
 for (r = prim; r && r != plst; r = r->nxt)
 { for (s = r->txt; *s != '\0'; s++)
  { *s = tolower((int) *s);
 } }
}
void
cobra_te(char *te, int and, int inv, int topmode)
{ char *p;
 int ix;
 int n_cnt;
 static int lastN;
 if (inv)
 { printf("the qualifier 'no' is not supported for pattern searches\n");
  return;
 }
 if (!te)
 { return;
 }
 if (strcmp(te, "help") == 0
 || strcmp(te, "?") == 0
 || strcmp(te, "\\?") == 0)
 { pe_help();
  return;
 }
 has_positions = get_positions(te);
 if (has_positions < 0)
 { return;
 }
 if (lastN < Ncore || !thrl)
 { thrl = (ThreadLocal_te *) emalloc(Ncore * sizeof(ThreadLocal_te), 69);
  lastN = Ncore;
 } else
 { memset(thrl, 0, Ncore * sizeof(ThreadLocal_te));
 }
 te = get_constraints(te);
 if (!te)
 { return;
 }
 start_timer(0);
 glob_te = te;
 for (p = te; *p != '\0'; p++)
 { if (*p == '^')
  { char *q;
   if (*(p+1) == '.')
   { fprintf((stderr), "error: cannot negate '.'\n");
    return;
   }
   if (*(p+1) == '(')
   { fprintf((stderr), "error: cannot negated a ( ... ) grouping\n");
    return;
   }
   q = p+1;
   while ((0 ? isalpha((uchar) *q) : (((unsigned)((uchar) *q)|32)-'a') < 26))
   { q++;
   }
   if (q != p+1 && *q == ':')
   { fprintf((stderr), "error: cannot negate a bound var definition\n");
    return;
  } }
  if (*p == ':'
  && (0 ? isalpha((uchar) *(p-1)) : (((unsigned)((uchar) *(p-1))|32)-'a') < 26))
  { if (*(p+1) == '^')
   { fprintf((stderr), "error: cannot bind a negation\n");
    return;
   }
   if (*(p+1) == '[')
   { fprintf((stderr), "error: cannot bind to a [ ... ] range\n");
    return;
  } }
  if (*p != ':'
  || p <= te+1)
  { continue;
  }
  if (*(p+1) != '@'
  && *(p+1) != ' '
  && *(p-1) != ' '
  && *(p-1) != '^'
  && *(p-1) != '[')
  { fprintf((stderr), "warning: is a space missing before : in '%c:%c'?\n",
    *(p-1), *(p+1));
  }
  if (*(p+2) == ','
  && *(p-1) == ' '
  && (0 ? isalpha((int)*(p+1)) : (((unsigned)((int)*(p+1))|32)-'a') < 26))
  { fprintf((stderr), "warning: is a space missing before , in '%c:%c,'?\n",
    *(p-1), *(p+1));
 } }
 if (!eol && strstr(te, "EOL"))
 { char *q1 = strstr(te, "define");
  char *q2 = strstr(te, "EOL");
  if (!no_cpp)
  { fprintf((stderr), "error: -cpp removes preprocessing directives\n");
   fprintf((stderr), "       cannot check '%s'\n", te);
   return;
  }
  if (!q1)
  { fprintf((stderr), "error: expression requires -eol flag\n");
   return;
  }
  if (q1 > q2)
  { fprintf((stderr), "error: define should precede EOL marker\n");
   fprintf((stderr), "       cannot check '%s'\n", te);
   return;
 } }
 if (!eof && strstr(te, "EOF"))
 { fprintf((stderr), "error: use of EOF requires -eof cmdln arg\n");
  return;
 }
 if (ncalls++ > 0)
 { reinit_te();
  nerrors = 0;
 }
 if (verbose)
 { printf("IN: '%s'\n", te);
 }
 thompson(te);
 if (!nd_stack || nerrors > 0)
 { te_regstop();
  stop_timer(0, 0, "te");
  return;
 }
 if (nd_stack->nxt)
 { Nd_Stack *q = nd_stack;
  if (verbose)
  { while (q)
   { fprintf((stderr), "\tseq %d\n", q->seq);
    fprintf((stderr), "\tvis %d\n", q->visited);
    fprintf((stderr), "\tn   %s\n", q->n?q->n->tok:"--");
    fprintf((stderr), "\tlft %p\n", (void *) q->lft);
    fprintf((stderr), "\trgt %p\n", (void *) q->rgt);
    fprintf((stderr), "\tpnd %p\n", (void *) q->pend);
    fprintf((stderr), "---\n");
    q = q->nxt;
  } }
  fprintf((stderr), "cobra: error in expression\n");
  noreturn();
 }
 if (has_positions)
 {
  if (!check_constraints(nd_stack))
  { return;
 } }
 if (p_debug)
 {
  show_fsm();
  stop_timer(0, 0, "te");
  return;
 }
 mk_fsa();
 if (nerrors > 0)
 { return;
 }
 for (ix = 0; ix < Ncore; ix++)
 { copy_list(thrl[ix].current, ix, 2);
 }
 if (stream == 1)
 { while (add_stream(0))
  { if (plst && plst->seq > stream_lim)
   { break;
 } } }
 prune_if_zero();
 Topmode = topmode;
 if (case_insensitive == 1)
 { case_insensitive++;
  map_to_lowercase();
 }
 p_matched = 0;
 if (Ncore > 1)
 { run_threads(pe_search_run);
 } else
 { pe_search(prim, plst, 0);
 }
 te_regstop();
 if (tgrep && (tcount || lcount) && !Fcount)
 { if (!Fcount)
  { Fcount = (Fnm *) emalloc(Nfiles * sizeof(Fnm), 100);
  } else
  { memset(Fcount, 0, Nfiles * sizeof(Fnm));
  }
 }
 for (ix = 0; ix < Ncore; ix++)
 { Match *m, *om;
  for (m = thrl[ix].t_matches; m; m = om)
  { om = m->nxt;
   m->nxt = matches;
   matches = m;
   if (tgrep && (tcount || lcount))
   { for (fi = 0; fi < Nfiles; fi++)
      { if (Fcount[fi].s)
    { if (strcmp(Fcount[fi].s, m->from->fnm) == 0)
     { Fcount[fi].n++;
      break;
     }
     continue;
    }
    Fcount[fi].s = m->from->fnm;
    Fcount[fi].n = 1;
    break;
 } } } }
 if (!cobra_texpr)
 { if (and)
  { modify_match();
  }
  n_cnt = preserve_matches();
  set_cnt(n_cnt);
  if (n_cnt)
  { if (json_format)
   { if (!no_display && !no_match)
    { json(te);
    }
    clr_matches(0);
   }
   else if (!no_display && no_match && !tgrep)
   { printf("%d token%s marked (%d pattern%s)\n",
     n_cnt, n_cnt==1?"":"s",
     p_matched, p_matched==1?"":"s");
   }
   if (tgrep && tcount)
   { for (fi = 0; fi < Nfiles; fi++)
    { if (Fcount[fi].s)
     { printf("%s:%d\n",
       Fcount[fi].s, Fcount[fi].n);
    } }
   } else if (tgrep && lcount)
   { for (fi = 0; fi < Nfiles; fi++)
    { if (Fcount[fi].s)
     { printf("%s\n", Fcount[fi].s);
  } } } }
 } else if (stream <= 0)
 { if (preserve_matches() > 0)
  { if (json_format)
   { json(te);
   } else
   { pattern_full(0, -1, -1);
   }
  } else
  { if (json_format)
   { if (nr_json > 0)
    { printf("]\n");
     closed = 1;
    }
   } else if (!no_display && !no_match)
   { printf("0 patterns matched\n");
  } }
 } else
 { if (json_format)
  { if (nr_json > 0)
   { printf("]\n");
    closed = 1;
   }
  } else if (!no_display && !no_match)
  { printf("%d pattern%s matched\n",
    p_matched, p_matched==1?"":"s");
 } }
 stop_timer(0, 0, "te");
}
