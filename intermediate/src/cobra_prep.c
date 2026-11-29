extern void __zibra_goto(const char *);
extern void __zibra_label(const char *);
typedef unsigned long size_t;
typedef long ssize_t;
typedef long time_t;
typedef long suseconds_t;
typedef unsigned mode_t;
typedef unsigned long nlink_t;
typedef long off_t;
typedef unsigned long ino_t;
typedef unsigned long dev_t;
typedef long blksize_t;
typedef long blkcnt_t;
typedef unsigned long fsblkcnt_t;
typedef unsigned long fsfilcnt_t;
typedef void * timer_t;
typedef int clockid_t;
typedef long clock_t;
typedef int pid_t;
typedef unsigned id_t;
typedef unsigned uid_t;
typedef unsigned gid_t;
typedef int key_t;
typedef unsigned useconds_t;
typedef struct __pthread * pthread_t;
typedef int pthread_once_t;
typedef unsigned pthread_key_t;
typedef int pthread_spinlock_t;
typedef struct { unsigned __attr; } pthread_mutexattr_t;
typedef struct { unsigned __attr; } pthread_condattr_t;
typedef struct { unsigned __attr; } pthread_barrierattr_t;
typedef struct { unsigned __attr[2]; } pthread_rwlockattr_t;
typedef struct { union { int __i[sizeof(long)==8?14:9]; volatile int __vi[sizeof(long)==8?14:9]; unsigned long __s[sizeof(long)==8?7:9]; } __u; } pthread_attr_t;
typedef struct { union { int __i[sizeof(long)==8?10:6]; volatile int __vi[sizeof(long)==8?10:6]; volatile void *volatile __p[sizeof(long)==8?5:6]; } __u; } pthread_mutex_t;
typedef struct { union { int __i[12]; volatile int __vi[12]; void *__p[12*sizeof(int)/sizeof(void*)]; } __u; } pthread_cond_t;
typedef struct { union { int __i[sizeof(long)==8?14:8]; volatile int __vi[sizeof(long)==8?14:8]; void *__p[sizeof(long)==8?7:8]; } __u; } pthread_rwlock_t;
typedef struct { union { int __i[sizeof(long)==8?8:5]; volatile int __vi[sizeof(long)==8?8:5]; void *__p[sizeof(long)==8?4:5]; } __u; } pthread_barrier_t;
struct timespec { time_t tv_sec; int :8*(sizeof(time_t)-sizeof(long))*(1234==4321); long tv_nsec; int :8*(sizeof(time_t)-sizeof(long))*(1234!=4321); };

struct stat {
 dev_t st_dev;
 ino_t st_ino;
 nlink_t st_nlink;
 mode_t st_mode;
 uid_t st_uid;
 gid_t st_gid;
 unsigned int __pad0;
 dev_t st_rdev;
 off_t st_size;
 blksize_t st_blksize;
 blkcnt_t st_blocks;
 struct timespec st_atim;
 struct timespec st_mtim;
 struct timespec st_ctim;
 long __unused[3];
};
int stat(const char *restrict, struct stat *restrict);
int fstat(int, struct stat *);
int lstat(const char *restrict, struct stat *restrict);
int fstatat(int, const char *restrict, struct stat *restrict, int);
int chmod(const char *, mode_t);
int fchmod(int, mode_t);
int fchmodat(int, const char *, mode_t, int);
mode_t umask(mode_t);
int mkdir(const char *, mode_t);
int mkfifo(const char *, mode_t);
int mkdirat(int, const char *, mode_t);
int mkfifoat(int, const char *, mode_t);
int futimens(int, const struct timespec [2]);
int utimensat(int, const char *, const struct timespec [2], int);


struct flock {
 short l_type;
 short l_whence;
 off_t l_start;
 off_t l_len;
 pid_t l_pid;
};
int creat(const char *, mode_t);
int fcntl(int, int, ...);
int open(const char *, int, ...);
int openat(int, const char *, int, ...);
int posix_fadvise(int, off_t, off_t, int);
int posix_fallocate(int, off_t, off_t);

struct dirent {
 ino_t d_ino;
 off_t d_off;
 unsigned short d_reclen;
 unsigned char d_type;
 char d_name[256];
};

typedef struct __dirstream DIR;
int closedir(DIR *);
DIR *fdopendir(int);
DIR *opendir(const char *);
struct dirent *readdir(DIR *);
int readdir_r(DIR *restrict, struct dirent *restrict, struct dirent **restrict);
void rewinddir(DIR *);
int dirfd(DIR *);
int alphasort(const struct dirent **, const struct dirent **);
int scandir(const char *, struct dirent ***, int (*)(const struct dirent *), int (*)(const struct dirent **, const struct dirent **));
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
typedef struct __sigset_t { unsigned long __bits[128/sizeof(long)]; } sigset_t;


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
typedef struct __locale_struct * locale_t;
int strcasecmp (const char *, const char *);
int strncasecmp (const char *, const char *, size_t);
int strcasecmp_l (const char *, const char *, locale_t);
int strncasecmp_l (const char *, const char *, size_t, locale_t);

struct tms {
 clock_t tms_utime;
 clock_t tms_stime;
 clock_t tms_cutime;
 clock_t tms_cstime;
};
clock_t times (struct tms *);
int ada;
int across_file_match;
int all_headers;
int case_insensitive;
int cplusplus;
int Ctok;
int echo;
int eol;
int eof = 1;
int gui;
int has_suppress_tags;
int html;
int java;
int Ncore = 1;
int Nfiles;
int no_cpp = 1;
int no_cpp_sticks;
int no_echo;
int no_display;
int no_headers;
int no_match;
int parse_macros;
int p_debug;
int preserve;
int pruneifzero;
int python;
int read_stdin;
int solo;
int stream_lim = 100000;
int stream_margin = 100;
int stream_margin_set;
int stream_override;
int runtimes;
int scrub;
int showprog;
int lcount;
int tcount;
int tgrep;
int verbose;
int view;
unsigned long MaxMemory = 24000;
ArgList *cl_var;
pthread_t *t_id;
char *C_BASE = ".";
char *C_TMP = "";
char *cobra_target;
char *cobra_commands;
char *cwe_args;
char *progname = "";
char *backend = "";
TokRange **tokrange;
static Pass *pass_arg;
static char *CPP = "gcc";
static char *lang = "c";
static char *file_list;
static char **Preproc;
static int handle_typedefs = 1;
static char *recursive;
static char *seedfile;
static int textmode;
static char tmpf[32];
static int with_qual = 1;
static int with_type = 1;
static int N_max = 128;
static int
process(int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 101, __func__),0)));
 memset(pre[cid].lex_cpp, 0, sizeof(pre[cid].lex_cpp));
 line(cid);
 if (textmode)
 { t_lex(cid);
  if (eof != 0)
  { add_eof(cid);
  }
 } else
 { while (c_lex(cid) > 0)
  { ;
  }
  if (eof != 0)
  { add_eof(cid);
  }
  return sanitycheck(cid);
 }
 return 0;
}
static void
add_preproc(const char *s)
{
 if (strlen(Preproc[0]) == 0)
 { Preproc[0] = (char *) emalloc(strlen(s) + 1, 16);
  strcpy(Preproc[0], s);
  no_cpp = 0;
 } else
 { char *op = Preproc[0];
  int n = strlen(op) + strlen(s) + 2;
  Preproc[0] = emalloc(n*sizeof(char), 17);
  snprintf(Preproc[0], n, "%s %s", op, s);
 }
}
static Prim *cmnt_head;
static Prim *cmnt_tail;
static Prim *s_prim = 0;
static Prim *s_plst = 0;
static char *Tname[] = {
 "a", "abbr", "acronym",
 "address", "applet", "area",
 "article", "aside", "audio",
 "b", "base", "basefont",
 "bdi", "bdo", "big",
 "blockquote", "body", "br",
 "button", "canvas", "caption",
 "center", "cite", "code",
 "col", "colgroup", "data",
 "datalist", "dd", "del",
 "details", "dfn", "dialog",
 "dir", "div", "dl",
 "dt", "em", "embed",
 "fieldset", "figcaption", "figure",
 "font", "footer", "form",
 "frame", "frameset", "h1",
 "h2", "h3", "h4",
 "h5", "h6", "head",
 "header", "hgroup", "hr",
 "html", "i", "iframe",
 "img", "input", "ins",
 "kbd", "label", "legend",
 "li", "link", "main",
 "map", "mark", "menu",
 "meta", "meter", "nav",
 "noframes", "noscript", "object",
 "ol", "optgroup", "option",
 "output", "p", "param",
 "picture", "pre", "progress",
 "q", "rp", "rt",
 "ruby", "s", "samp",
 "script", "search", "section",
 "select", "small", "source",
 "span", "strike", "strong",
 "style", "sub", "summary",
 "sup", "svg", "table",
 "tbody", "td", "template",
 "textarea", "tfoot", "th",
 "thead", "time", "title",
 "tr", "track", "tt",
 "u", "ul", "var",
 "video", "wbr",
 0
};
static char *Selfclosing[] = {
 "area",
 "br",
 "col",
 "embed",
 "hr",
 "img",
 "input",
 "link",
 "meta",
 "source",
 "track",
 "wbr",
 0
};
static char *NestingTags[] = {
 "b",
 "cite",
 "dfn",
 "em",
 "font",
 "i",
 "mark",
 "ol",
 "small",
 "strong",
 "table",
 "tt",
 "ul",
 0
};
static int
istagname(const char *s)
{ int i;
 if (s)
 for (i = 0; Tname[i] != 0 && *Tname[i] <= *s; i++)
 { if (strcasecmp(Tname[i], s) == 0)
  { return i;
 } }
 return -1;
}
static int
is_nesting(const char *s)
{ int i;
 for (i = 0; NestingTags[i] != 0; i++)
 { if (strcasecmp(s, NestingTags[i]) == 0)
  { return 1;
 } }
 return 0;
}
static int
is_selfclosing(const char *s)
{ int i;
 for (i = 0; Selfclosing[i] != 0; i++)
 { if (strcasecmp(s, Selfclosing[i]) == 0)
  { return 1;
 } }
 return 0;
}
static Prim *
find_close_tag(Prim *q, int tn)
{ Prim *b, *f, *oq = q;
 int ntn, tag_closed = 0;
 if (tn < 0)
 { return (Prim *) 0;
 }
 q = q->nxt;
 if (oq->prv != ((void*)0))
 for ( ; q && strcmp(q->fnm, oq->fnm) == 0; q = q->nxt)
 {
  if (strcmp(q->typ, "cmnt") == 0)
  { continue;
  }
  if (!tag_closed
  && strcmp(q->txt, ">") == 0
  && oq->prv->jmp == ((void*)0))
  { tag_closed = 1;
   oq->prv->jmp = q;
   q->jmp = oq->prv;
   continue;
  }
  if (!q->txt
  || (ntn = istagname(q->txt)) < 0)
  { continue;
  }
  if (is_nesting(q->txt))
  { if (q->bound
   && q->bound->seq > q->seq)
   {
    q = q->bound;
   }
   continue;
  }
  if (!q->txt
  || tn != ntn)
  { continue;
  }
  b = q->prv;
  f = q->nxt;
  if (!b
  || !b->txt
  || !f
  || !f->txt
  || strcmp(f->txt, ">") != 0)
  { continue;
  }
  if (strcmp(b->txt, "<") == 0)
  {
   break;
  }
  if (strcmp(b->txt, "/") != 0
  || !b->prv
  || !b->prv->txt
  || strcmp(b->prv->txt, "<") != 0)
  { continue;
  }
  if (b->prv->jmp == ((void*)0))
  { b->prv->jmp = f;
   f->jmp = b->prv;
  }
  oq->typ = "tag";
  oq->bound = q;
  q->typ = "tag";
  q->bound = oq;
  return q;
 }
 oq->typ = "tag";
 return (Prim *) 0;
}
static Prim *
find_next(Prim *q, char *s)
{
 while (q)
 { if (q->txt && strcmp(q->txt, s) == 0)
  { return q;
  }
  q = q->nxt;
 }
 return (Prim *) 0;
}
static Prim *
find_end(Prim *q)
{ Prim *oq = q;
 Prim *r = (Prim *) 0;
 while (q)
 { if (q->txt && strcmp(q->txt, "--") == 0)
  { q = q->nxt;
   if (q->txt && strcmp(q->txt, ">") == 0)
   { r = q;
    break;
  } }
  q = q->nxt;
 }
 if (r)
 { for (q = oq; q->seq <= r->seq; q = q->nxt)
  { q->typ = "cmnt";
 } }
 return r;
}
static int
istag_field(Prim *p)
{
 if (strcmp(p->txt, "<") == 0
 && p->nxt != ((void*)0))
 { if ((0 ? isalpha((int) p->nxt->txt[0]) : (((unsigned)((int) p->nxt->txt[0])|32)-'a') < 26)
  && istagname(p->nxt->txt) >= 0)
  { return 1;
  }
  if (strcmp(p->nxt->txt, "/") == 0
  && p->nxt->nxt
  && (0 ? isalpha((int) p->nxt->nxt->txt[0]) : (((unsigned)((int) p->nxt->nxt->txt[0])|32)-'a') < 26)
  && istagname(p->nxt->nxt->txt) >= 0)
  { return 2;
 } }
 return 0;
}
typedef struct T_Stack T_Stack;
struct T_Stack {
 Prim *p;
 T_Stack *nxt;
};
T_Stack *tstack;
T_Stack *tstack_free;
static void
push_tstack(Prim *ptr)
{ T_Stack *t;
 if (tstack_free)
 { t = tstack_free;
  tstack_free = t->nxt;
 } else
 { t = emalloc(sizeof(T_Stack), 3);
 }
 t->p = ptr;
 t->nxt = tstack;
 tstack = t;
}
static Prim *
pop_tstack(Prim *ptr)
{ Prim *t = (Prim *) 0;
 T_Stack *q;
 if (!tstack)
 { fprintf((stderr), "%s:%d: tstack error (%s)\n",
   ptr->fnm, ptr->lnr, ptr->txt);
  return t;
 }
 if (strcmp(tstack->p->txt, ptr->txt) != 0)
 { if (tstack->nxt && strcmp(tstack->nxt->p->txt, ptr->txt) == 0)
  {
   fprintf((stderr), "%s:%d: tag </%s> is out of order, expected </%s>\n",
    ptr->fnm, ptr->lnr, ptr->txt, tstack->p->txt);
   q = tstack->nxt;
   t = q->p;
   tstack->nxt = tstack->nxt->nxt;
   q->nxt = tstack_free;
   tstack_free = q;
  } else
  { fprintf((stderr), "%s:%d: expected </%s> matching line %d saw </%s>\n",
    ptr->fnm, ptr->lnr, tstack->p->txt, tstack->p->lnr, ptr->txt);
  }
  return t;
 }
 t = tstack->p;
 q = tstack;
 tstack = tstack->nxt;
 q->nxt = tstack_free;
 tstack_free = q;
 return t;
}
static void
clear_stack(void)
{ T_Stack *t;
 while (tstack)
 { t = tstack;
  tstack = tstack->nxt;
  t->nxt = tstack_free;
  tstack_free = t;
 }
}
static void
warn_stack(const char *fnm)
{ T_Stack *t;
 if (tstack)
 { fprintf((stderr), "%s: error: unclosed tags at end of file:", fnm);
  for (t = tstack; t; t = t->nxt)
  { fprintf((stderr), " <%s> (ln %d)", t->p->txt, t->p->lnr);
  }
  fprintf((stderr), "\n");
 }
}
static void
set_jmp(Prim *p)
{ Prim *op = p;
 ((void)((p != ((void*)0) && p->txt[0] == '<') || (__assert_fail("p != NULL && p->txt[0] == '<'", "reference/upstream/src/cobra_prep.c", 491, __func__),0)));
 while (p && strcmp(p->txt, ">") != 0)
 { p = p->nxt;
 }
 if (p)
 { op->jmp = p;
  p->jmp = op;
 }
}
static int
spaces_only(const char *s)
{
 while (*s != '\0')
 { if (*s != ' ' && *s != '\"')
  { return 0;
  }
  s++;
 }
 return 1;
}
static void
end_of_block(Prim *ptr)
{ Prim *q;
 for (q = ptr->nxt; q; q = q->nxt)
 { if (q->mark == 0)
  { continue;
  }
  if (q->mark <= ptr->mark)
  { return;
  }
  break;
 }
 if (!q)
 { return;
 }
 for (q = ptr->nxt; q && strcmp(q->txt, "EOF") != 0; q = q->nxt)
 { if (q->mark <= ptr->mark
  && (q->mark > 0
   || strcmp(q->txt, "IND") == 0))
  { ptr->jmp = q;
   if (q->jmp == (Prim *) 0)
   { q->jmp = ptr;
   }
   break;
 } }
 if (q && strcmp(q->txt, "EOF") == 0)
 { ptr->jmp = q;
  if (q->jmp == (Prim *) 0)
  { q->jmp = ptr;
 } }
}
static void
handle_python(void)
{ Prim *ptr, *b;
 int tnr;
 for (ptr = prim; ptr; ptr = ptr->nxt)
 { if (strcmp(ptr->typ, "cpp") != 0
  || strcmp(ptr->txt, "EOL") != 0)
  { continue;
  }
  b = ptr->nxt;
  while (strcmp(b->typ, "cpp") == 0
        && spaces_only(b->txt)
        && b->nxt
        && strcmp(b->nxt->typ, "cpp") == 0
        && strcmp(b->nxt->txt, "EOL") == 0)
  { b = b->nxt->nxt;
  }
  if (b != ptr->nxt)
  { ptr->nxt = b;
   b->prv = ptr;
  }
  if (strcmp(b->typ, "cpp") != 0
  || spaces_only(b->txt) == 0
  || b->len < 2)
  { continue;
  }
  if (b->len == 2
  && b->nxt
  && strcmp(b->nxt->txt, "EOL") == 0)
  { b->txt = "IND";
   continue;
  }
  b->mark = b->len - 1;
 }
 for (ptr = prim; ptr; ptr = ptr->nxt)
 { if (ptr->mark > 0)
  { end_of_block(ptr);
 } }
 for (ptr = prim; ptr; ptr = ptr->nxt)
 { if (ptr->mark > 0)
  { ptr->len = ptr->mark;
   ptr->mark = 0;
   ptr->txt = "IND";
 } }
__zibra_label("A"); for (ptr = prim; ptr; ptr = ptr->nxt)
 { if (strcmp(ptr->txt, "IND") == 0
  && ptr->len >= 2
  && ptr->nxt
  && strcmp(ptr->nxt->txt, "EOL") == 0)
  { if (ptr == prim)
   { prim = ptr->nxt->nxt;
    prim->prv = (Prim *) 0;
    __zibra_goto("A");
   }
   ((void)((ptr->prv) || (__assert_fail("ptr->prv", "reference/upstream/src/cobra_prep.c", 652, __func__),0)));
   b = ptr->prv;
   b->nxt = ptr->nxt->nxt;
   if (b->nxt)
   { b->nxt->prv = b;
   }
   ptr = b;
  }
  if (eol != 0
  || strcmp(ptr->txt, "EOL") != 0)
  { continue;
  }
  if (ptr == prim)
  { prim = ptr->nxt;
   if (prim)
   { prim->prv = (Prim *) 0;
   }
   __zibra_goto("A");
  }
  ((void)((ptr->prv) || (__assert_fail("ptr->prv", "reference/upstream/src/cobra_prep.c", 671, __func__),0)));
  b = ptr->prv;
  b->nxt = ptr->nxt;
  if (b->nxt)
  { ptr->nxt->prv = b;
  }
  ptr = b;
 }
 for (ptr = prim; ptr; ptr = ptr->nxt)
 { if (strcmp(ptr->txt, "IND") == 0
  && strcmp(ptr->typ, "cpp") == 0
  && ptr->jmp != (Prim *) 0)
  { for (b = ptr; b ; b = b->nxt)
   { if (strcmp(b->txt, ":") == 0)
    { b->jmp = ptr->jmp;
     break;
   } }
   ptr->jmp = 0;
 } }
 count = 0;
 for (ptr = prim; ptr; ptr = ptr->nxt)
 { ptr->seq = ++count;
 }
 tnr = 0;
 for (ptr = cmnt_head; ptr; ptr = ptr->nxt)
 { ptr->seq = ++tnr;
 }
 if (!no_match)
 { printf("python: %5d src tokens\n", count);
  printf("python: %5d cmnt tokens\n", tnr);
 }
}
void
handle_html(void)
{ Prim *ptr, *ct, *prm;
 clear_stack();
 prm = prim;
 for (ptr = prim; ptr; ptr = ptr->nxt)
 { int tg = istag_field(ptr);
  if (strcmp(prm->fnm, ptr->fnm) != 0)
  { warn_stack(prm->fnm);
   clear_stack();
   prm = ptr;
  }
  switch (tg) {
  case 1:
   ct = ptr->nxt;
   break;
  case 2:
   ct = ptr->nxt->nxt;
   break;
  default:
   ct = ptr->nxt;
   if (ct
   && strcmp(ct->txt, "!") == 0
   && ct->nxt)
   { if (strcmp(ct->nxt->txt, "DOCTYPE") == 0)
    { ptr->typ = "tag";
     ptr->jmp = find_next(ct->nxt, ">");
    } else
    if (strcmp(ct->nxt->txt, "--") == 0)
    {
     ptr->typ = "cmnt";
     ptr->jmp = find_end(ct->nxt);
   } }
   if (ptr->jmp)
   { ptr->jmp->jmp = ptr;
   }
   continue;
  }
  if (is_nesting(ct->txt))
  { if (tg == 1)
   { push_tstack(ct);
    ct->typ = "tag";
    set_jmp(ptr);
   } else
   { Prim *t;
    t = pop_tstack(ct);
    if (t)
    { ct->typ = "tag";
     ct->bound = t;
     t->bound = ct;
 } } } }
 warn_stack(prm->fnm);
 int tn = 0;
 for (ptr = prim; ptr; ptr = ptr->nxt)
 { int tg = istag_field(ptr);
  switch (tg) {
  case 1:
   ct = ptr->nxt;
   break;
  case 2:
   ct = ptr->nxt->nxt;
   break;
  default:
   continue;
  }
  if (is_selfclosing(ct->txt))
  { continue;
  }
  if (tg == 1)
  { tn = istagname(ct->txt);
   find_close_tag(ct, tn);
 } }
}
void
strip_comments_and_renumber(int reset_ranges)
{ int scnt = 0, ccnt = 0;
 Prim *ptr, *ct, *lst = 0, *nxt;
 char *lfnm;
 for (ptr = prim; ptr; ptr = nxt)
 { nxt = ptr->nxt;
  if (strcmp(ptr->typ, "cmnt") != 0)
  { lst = ptr;
   continue;
  }
  if (strstr(ptr->txt, "@suppress ") != ((void*)0))
  { has_suppress_tags = 1;
  }
  scnt++;
  ct = ptr;
  if (!lst)
  { prim = ct->nxt;
   if (prim)
   { prim->prv = 0;
   }
  } else
  { lst->nxt = ct->nxt;
   if (ct->prv)
   { lst = ct->prv;
   }
   if (nxt)
   { nxt->prv = lst;
  } }
  if (ct == plst)
  { plst = ct->prv;
   plst->nxt = 0;
  }
  ct->bound = nxt;
  ct->nxt = 0;
  ct->prv = 0;
  if (!cmnt_tail)
  { cmnt_head = cmnt_tail = ct;
  } else
  { cmnt_tail->nxt = ct;
   ct->prv = cmnt_tail;
   cmnt_tail = ct;
 } }
 if (verbose>1)
 { printf("%d comments stripped\n", scnt);
 }
 scnt = 0;
 if (prim)
 { lfnm = prim->fnm;
  Files *g = findfile(lfnm);
  if (g)
  { g->first_token = prim;
  }
  for (ptr = prim; ptr; ptr = ptr->nxt)
  { ptr->seq = scnt++;
   if (strcmp(lfnm, ptr->fnm) != 0)
   { if (g && ptr->prv)
    { g->last_token = ptr->prv;
    }
    lfnm = ptr->fnm;
    g = findfile(lfnm);
    if (g)
    { g->first_token = ptr;
   } }
   if (ptr->nxt && ptr->nxt->prv != ptr)
   { ptr->nxt->prv = ptr;
 } } }
 ccnt = 0;
 for (ct = cmnt_head; ct; ct = ct->nxt)
 { ct->seq = ccnt++;
  if (ct->nxt && ct->nxt->prv != ct)
  { ct->nxt->prv = ct;
 } }
 if (reset_ranges)
 { set_ranges(prim, plst, 1);
 }
 if (verbose)
 { printf("%d source tokens and %d comments\n", scnt, ccnt);
 }
}
int
is_comments_or_source(void)
{
 return (int) ((s_prim)?CMNT:SRC);
}
void
comments_or_source(int to_comments)
{
 if (!s_prim && !cmnt_head)
 { if (prim && plst)
  { s_prim = prim;
   s_plst = plst;
  } else
  { fprintf((stderr), "error: no tokens defined\n");
   return;
 } }
 if (to_comments)
 { if (s_prim)
  { return;
  }
  s_prim = prim;
  s_plst = plst;
  prim = cmnt_head;
  plst = cmnt_tail;
 } else
 { if (!s_prim)
  { return;
  }
  prim = s_prim;
  plst = s_plst;
  s_prim = s_plst = 0;
 }
 set_ranges(prim, plst, 2);
}
int
matches_suppress(Prim *r, const char *s)
{ Prim *q;
 char *ptr;
 char *qtr;
 if (!s) { return 0; }
 for (q = cmnt_head; q; q = q->nxt)
 { if (q->lnr != r->lnr
  || strcmp(q->fnm, r->fnm) != 0)
  { continue;
  }
  ptr = strstr(q->txt, "@suppress ");
  if (!ptr)
  { continue;
  }
  ptr += strlen("@suppress ");
  while (*ptr == ' ')
  { ptr++;
  }
  while (strlen(ptr) > 0)
  { qtr = strchr(ptr, ' ');
   if (qtr)
   { *qtr = '\0';
   }
   if (strstr(s, ptr) != ((void*)0))
   { if (qtr)
    { *qtr = ' ';
    }
    return 1;
   }
   if (qtr)
   { ptr += strlen(ptr)+1;
    *qtr = ' ';
   } else
   { break;
 } } }
 return 0;
}
void
set_textmode(void)
{
 textmode = 1;
 printf("stream mode: text\n");
}
void
set_tmpname(char *s, const char *t, const int n)
{ int fd;
 snprintf(s, n, "/tmp/%s_XXXXXX", t);
 fd = mkstemp(s);
 if (fd < 0)
 { fprintf((stderr), "warning: cannot create tmpfile '%s'\n", t);
 } else
 { close(fd);
 }
}
void
ini_pre(int cid)
{
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1008, __func__),0)));
 pre[cid].lex_count = count;
 pre[cid].lex_plst = 0;
 pre[cid].lex_prim = 0;
 pre[cid].lex_last = 0;
}
int
add_file(char *f, int cid, int slno)
{ FILE *tfd = (FILE *) 0;
 char fnm[32];
 char tfn[32];
 int imbalance;
 int lncnt = 0;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1023, __func__),0)));
 pre[cid].lex_lineno = slno;
 pre[cid].lex_fname = f;
 *fnm = '\0';
 if (strlen(f) == 0)
 { char buff[1024];
  ((void)((read_stdin) || (__assert_fail("read_stdin", "reference/upstream/src/cobra_prep.c", 1031, __func__),0)));
  set_tmpname(tfn, "af1", sizeof(tfn));
  f = tfn;
  if ((tfd = fopen(f, "w")) == ((void*)0))
  { fprintf((stderr), "cannot open tmp file %s\n", f);
   return 0;
  }
  while (fgets(buff, sizeof(buff), (stdin)))
  { fprintf(tfd, "%s", buff);
   lncnt += strlen(buff);
   if (stream == 1
   && lncnt > stream_lim)
   { break;
   }
  }
  fclose(tfd);
  if (stream == 1)
  { static int warned = 0;
   if (verbose > 1)
   { static long total_read = 0;
    total_read += lncnt;
    printf("	Read %d bytes of %d max\tcumulative: %ld\n",
     lncnt, stream_lim, total_read);
   }
   if (stream_margin_set)
   { if (1000*stream_margin > stream_lim
    && !warned)
    { printf("cobra: reduce memory with -stream_margin %d",
      stream_lim/1000);
     printf(" (< 0.1%% of the window size of -stream %d)\n", stream_lim);
     warned = 1;
    }
   } else if (stream_lim >= 10000)
   { stream_margin = stream_lim/1000;
    if (!warned && verbose)
    { warned = 1;
     printf("cobra: adjusted stream_margin to %d\n", stream_margin);
  } } }
 }
 if (no_cpp)
 { if ((pre[cid].lex_yyin = open(f, 00)) < 0)
  { if (!view)
   { fprintf((stderr), "cannot open file '%s'\n", f);
   }
   return 0;
  }
 } else
 { char *buf;
  int n;
  set_tmpname(fnm, "af2", sizeof(fnm));
  ((void)((cid < N_max) || (__assert_fail("cid < N_max", "reference/upstream/src/cobra_prep.c", 1083, __func__),0)));
  n = strlen(CPP)
       + strlen(" ")
       + strlen(Preproc[cid])
       + strlen(" -w -E -x c ")
       + strlen(f)
       + strlen(" > ")
       + strlen(fnm)
       + 8;
  buf = (char *) hmalloc(n, cid, 124);
  snprintf(buf, n, "%s %s -w -E -x %s %s > %s",
       CPP, Preproc[cid], lang, f, fnm);
  if (verbose == 1)
  { printf("%s\n", buf);
  }
  if (system(buf) < 0)
  { perror("add_file");
   efree(buf);
   unlink(fnm);
   return 0;
  }
  efree(buf);
  if ((pre[cid].lex_yyin = open(fnm, 00)) < 0)
  { fprintf((stderr), "cannot open '%s'\n", fnm);
   unlink(fnm);
   return 0;
 } }
 imbalance = process(cid);
 ((void)((pre[cid].lex_pcnt == 0) || (__assert_fail("Px.lex_pcnt == 0", "reference/upstream/src/cobra_prep.c", 1116, __func__),0)));
 close(pre[cid].lex_yyin);
 if (strlen(fnm) > 0)
 { unlink(fnm);
 }
 if (tfd)
 { unlink(f);
  return lncnt;
 }
 remember(f, imbalance, cid);
 return 1;
}
void
set_ranges(Prim *a, Prim *b, int who)
{ static short tokmaxrange = 0;
 int i, j, span = count/Ncore;
 Prim *x;
 if (!a || !b)
 { if (verbose)
  { fprintf((stderr), "%d: set_ranges: %p -> %p\n",
    who, (void *) a, (void *) b);
  }
  return;
 }
 if (verbose)
 { printf("cobra: set_ranges %d -> %d count %d span %d\n",
   a->seq, b->seq, count, span);
  if (count == 0)
  { fprintf((stderr), "cobra: set_ranges, no input?\n");
  }
  if (!cobra_texpr)
  { printf("span %d mult %d < %d\n",
    span, span*Ncore, count);
 } }
 ini_par();
 if (!tokrange || Ncore > tokmaxrange)
 { tokrange = (TokRange **) emalloc(Ncore * sizeof(TokRange *), 18);
  if (Ncore > tokmaxrange)
  { tokmaxrange = Ncore;
 } }
 for (i = 0, x = a; i < Ncore; i++)
 { if (!tokrange[i])
  { tokrange[i] = (TokRange *) emalloc(sizeof(TokRange), 19);
  }
  tokrange[i]->seq = i;
  tokrange[i]->from = x;
  for (j = 0; x && j < span; j++)
  { x = x->nxt;
  }
  if (!x)
  { tokrange[i]->upto = b;
  } else
  { tokrange[i]->upto = x->prv;
  }
 }
 tokrange[Ncore-1]->upto = b;
 if (!a || !b || cobra_texpr)
 { return;
 }
 if (Ncore > 1)
 { for (i = 0; verbose == 1 && i < Ncore; i++)
  { if (tokrange[i]->from == 0
   || tokrange[i]->upto == 0)
   { printf("error: tokrange[%d] from (%p) or upto (%p) not set\n",
     i, (void *) tokrange[i]->from, (void *) tokrange[i]->upto);
   } else
   { printf("set %d: %d-%d <%d> (%s:%d - %s:%d) -- %p -> %p\n",
    i, tokrange[i]->from->seq, tokrange[i]->upto->seq,
    (int)(tokrange[i]->upto->seq - tokrange[i]->from->seq),
    tokrange[i]->from->fnm, tokrange[i]->from->lnr,
    tokrange[i]->upto->fnm, tokrange[i]->upto->lnr,
    (void *) tokrange[i]->from, (void *) tokrange[i]->upto);
 } } }
}
int
add_stream(Prim *pt)
{ static short l_bracket;
 static short l_curly;
 static short l_roundb;
 Prim *notnew = plst;
 int correct = textmode?0:1;
 if (verbose > 1)
 { if (plst)
  { printf("Add Stream %d -- %d :: %s\n", prim->lnr, plst->lnr, plst->txt);
   if (prim && pt)
   { printf("pre_: lnr: %d seq: %d -- lnr: %d seq: %d\n",
     pt->lnr - prim->lnr,
     pt->seq - prim->seq,
     plst->lnr - pt->lnr,
     plst->seq - pt->seq);
   }
  } else
  { printf("Add Stream\n");
 } }
 if (pt && plst && prim)
 { recycle_token(prim, pt);
  prim = pt;
 }
 ini_pre(0);
 pre[0].lex_bracket = l_bracket;
 pre[0].lex_curly = l_curly;
 pre[0].lex_roundb = l_roundb;
 if (!add_file("", 0, plst?(plst->lnr+correct):1))
 { if (0)
  { printf("	Nothing to add\n");
  }
  return 0;
 }
 l_bracket = pre[0].lex_bracket;
 l_curly = pre[0].lex_curly;
 l_roundb = pre[0].lex_roundb;
 if (pre[0].lex_plst)
 { post_process(notnew?0:1);
  set_ranges(prim, plst, 4);
 }
 if (verbose > 1)
 { if (plst)
  { printf("Done Add Stream %d -- %d :: %s\n", prim->lnr, plst->lnr, plst->txt);
   if (prim && pt)
   { printf("post: lnr: %d seq: %d -- lnr: %d seq: %d\n",
     pt->lnr - prim->lnr,
     pt->seq - prim->seq,
     plst->lnr - pt->lnr,
     plst->seq - pt->seq);
   }
  } else
  { printf("Done Add Stream\n");
 } }
 return 1;
}
void
Nthreads_set(int n)
{
 if (n < 1)
 { fprintf((stderr), "error: the number of cores must be positive\n");
  return;
 }
 Ncore = n;
 if (Ncore > N_max)
 { int i;
  char **Npre;
  Npre = (char **) emalloc(Ncore * sizeof(char *), 16);
  for (i = 0; i < Ncore; i++)
  { Npre[i] = (i < N_max) ? Preproc[i] : "";
  }
  N_max = Ncore;
  Preproc = Npre;
 }
}
static void
Nthreads(char *s)
{
 if (!(0 ? isdigit((uchar) *s) : ((unsigned)((uchar) *s)-'0') < 10))
 { fprintf((stderr), "error: usage -N[0-9]+\n");
  exit(1);
 }
 Nthreads_set(atoi(s));
}
static void
preproc_setdefault(void)
{ int i;
 for (i = 1; i < N_max; i++)
 { Preproc[i] = Preproc[0];
 }
}
static inline int
s_hash(const char *p)
{ int h = 0;
 do { h = (h<<1) ^ (*p++);
 } while (*p != '\0');
 return h;
}
static void
record_typename(Prim *c, int cid)
{
 Typedef *t;
 Stack *n;
 char *p = c->txt;
 char level = c->curly;
 int nah;
 n = (Stack *) hmalloc(sizeof(Stack), cid, 125);
 n->nm = p;
 n->na = s_hash(p);
 nah = n->na & (512 -1);
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1337, __func__),0)));
 if (pre[cid].lex_tps[nah]
 && pre[cid].lex_tps[nah]->level == level)
 { n->nxt = pre[cid].lex_tps[nah]->lst;
  pre[cid].lex_tps[nah]->lst = n;
 } else
 { t = (Typedef *) hmalloc(sizeof(Typedef), cid, 126);
  t->level = level;
  t->lst = n;
  t->up = pre[cid].lex_tps[nah];
  pre[cid].lex_tps[nah] = t;
 }
}
static int
is_typename(Prim *c, int cid)
{ Typedef *t;
 Stack *s;
 int h = s_hash(c->txt);
 int nah = h & (512 -1);
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1358, __func__),0)));
 for (t = pre[cid].lex_tps[nah]; t; t = t->up)
 { for (s = t->lst; s; s = s->nxt)
  { if (s->na == h
   && strcmp(s->nm, c->txt) == 0)
   { if (0)
    { printf("%s:%d: typedefname %s\n",
      c->fnm, c->lnr, c->txt);
    }
    return 1;
 } } }
 if (c->txt[0] == 'u')
 { if (strcmp(&(c->txt[1]), "8") == 0
  || strcmp(&(c->txt[1]), "16") == 0
  || strcmp(&(c->txt[1]), "32") == 0
  || strcmp(&(c->txt[1]), "64") == 0)
  { return 1;
 } }
 return 0;
}
static void
scope_up(int level, int cid)
{ int nah;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1387, __func__),0)));
 for (nah = 0; nah < 512; nah++)
 { while (pre[cid].lex_tps[nah]
  && pre[cid].lex_tps[nah]->level > level)
  {
   pre[cid].lex_tps[nah] = pre[cid].lex_tps[nah]->up;
 } }
}
static void
typedefs(int cid)
{ Prim *p;
 Prim *c;
 ((void)((cid >= 0 && cid < Ncore) || (__assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_prep.c", 1401, __func__),0)));
 for (c = pre[cid].lex_prim; c != pre[cid].lex_plst; c = c->nxt)
 { if (strcmp(c->txt, "}") == 0)
  { scope_up(c->curly, cid);
   continue;
  }
  if (strcmp(c->typ, "ident") == 0
  && is_typename(c, cid))
  { c->typ = "type";
  }
  if (strcmp(c->txt, "typedef") == 0)
  {
   c = c->nxt;
   for (p = c; p; p = p->nxt)
   { if (p->curly > c->curly)
    { continue;
    }
    if (strcmp(p->txt, ";") == 0
    || strcmp(p->txt, ",") == 0
    || strcmp(p->txt, "[") == 0)
    { break;
   } }
   if (!p || strcmp(p->txt, ";") != 0)
   { continue;
   }
   p = p->prv;
   if (strcmp(p->typ, "ident") != 0)
   { continue;
   }
   record_typename(p, cid);
   if (0)
   { printf("%s == ", p->txt);
    for (; c; c = c->nxt)
    { if (c == p)
     { break;
     }
     printf(" %s", c->txt);
    }
    printf("\n");
 } } }
}
static void
set_par(const char *varname, const char *value)
{ ArgList *a;
 for (a = cl_var; a; a = a->nxt)
 { if (strcmp(a->nm, varname) == 0)
  { a->s = (char *) emalloc (strlen(value)+1, 22);
   strcpy(a->s, value);
   return;
 } }
 a = (ArgList *) emalloc(sizeof(ArgList), 20);
 a->nm = (char *) emalloc(strlen(varname)+1, 21);
 strcpy(a->nm, varname);
 a->s = (char *) emalloc (strlen(value)+1, 22);
 strcpy(a->s, value);
 a->nxt = cl_var;
 cl_var = a;
}
static int
usage(char *s)
{
 fprintf((stderr), "%s %s\n", progname, "Version 5.4 - 13 April 2026");
 fprintf((stderr), "unrecognized option -'%s'\n", s);
 fprintf((stderr), "usage: %s [-option]* [file]*\n", progname);
 fprintf((stderr), "\t-Ada                -- recognize Ada keywords (implies -nocpp)\n");
 fprintf((stderr), "\t-allheaderfiles     -- process all header files (also system headers)\n");
 fprintf((stderr), "\t-C++                -- recognize C++ keywords\n");
 fprintf((stderr), "\t-c \"commands\"       -- execute commands and stop (cf -e, -f)\n");
 fprintf((stderr), "\t-c \"m /regex; p\"     -- find tokens matching a regular expr\n");
 fprintf((stderr), "\t-comments           -- deprecated (see Comment Handling in the command 'help' response)\n");
 fprintf((stderr), "\t-configure dir      -- set and remember the name for the Cobra installation directory\n");
 fprintf((stderr), "\t-cpp                -- enable C preprocessing%s\n", no_cpp?"":" (default)");
 fprintf((stderr), "\t-cpp=clang          -- enable C preprocessing and use clang instead of gcc\n");
 fprintf((stderr), "\t-d and -v -d        -- debug cobra inline program executions\n");
 fprintf((stderr), "\t-echo               -- echo script command names when called (eg from query libraries)\n");
 fprintf((stderr), "\t-eof                -- omit EOF tokens at the end of files\n");
 fprintf((stderr), "\t-eol                -- add EOL tokens at all newlines\n");
 fprintf((stderr), "\t-e name             -- print lines with tokens matching name\n");
 fprintf((stderr), "\t-e \"token_expr\"     -- print lines matching a token_expr (cf -view)\n");
 fprintf((stderr), "\t                       use meta-symbols: ( | ) . * + ?\n");
 fprintf((stderr), "\t                       use ^name for not-matching name\n");
 fprintf((stderr), "\t                       var-binding:   name:@ident\n");
 fprintf((stderr), "\t                       var-reference: :name\n");
 fprintf((stderr), "\t                       same as -re, -regex,-expr, see also -pe\n");
 fprintf((stderr), "\t-f file             -- execute commands from file and stop (cf -view)\n");
 fprintf((stderr), "\t-F file             -- read file names to process from file instead of command line (see also -recursive)\n");
 fprintf((stderr), "\t-global             -- allow pattern matches (pe) to cross file boundaries\n");
 fprintf((stderr), "\t-html               -- recognize html tags\n");
 fprintf((stderr), "\t-i                  -- reserved for tgrep\n");
 fprintf((stderr), "\t-Idir, -Dstr, -Ustr -- preprocessing directives\n");
 fprintf((stderr), "\t-Java               -- recognize Java keywords\n");
 fprintf((stderr), "\t-json               -- generate json output for -pattern/-pe matches (only)\n");
 fprintf((stderr), "\t-json+              -- generate more detailed json output for -pattern/-pe matches\n");
 fprintf((stderr), "\t-l or -lib          -- list available predefined cobra -f checks\n");
 fprintf((stderr), "\t-MaxMem N           -- set the maximum memory use to N MB (default: 24000)\n");
 fprintf((stderr), "\t-m or -macros       -- parse text of macros (requires no -cpp)\n");
 fprintf((stderr), "\t-n or -nocpp        -- disable all cpp preprocessing%s\n", !no_cpp?"":" (default)");
 fprintf((stderr), "\t-noecho             -- do not echo typed characters\n");
 fprintf((stderr), "\t-noqualifiers       -- do not tag qualifiers\n");
 fprintf((stderr), "\t-noheaderfiles      -- do not process header files\n");
 fprintf((stderr), "\t-nostream           -- do not enable default input streaming when reading from stdin\n");
 fprintf((stderr), "\t-notypedefs         -- do not process typedefs\n");
 fprintf((stderr), "\t-notypes            -- do not tag type names\n");
 fprintf((stderr), "\t-Nn                 -- use n threads\n");
 fprintf((stderr), "\t-pattern \"tokens\"   -- (or -pat) like -expr but simplified: (|)+? are regular symbols\n");
 fprintf((stderr), "\t-pe \"tokens\"        -- same as -pattern: pattern expression matching\n");
 fprintf((stderr), "\t                       (|)+? can be turned back into meta-symbols by preceding them with \\\n");
 fprintf((stderr), "\t                       * and ] are meta-symbols unless preceded by a space\n");
 fprintf((stderr), "\t                       [ is a meta-symbol unless followed by a space\n");
 fprintf((stderr), "\t                       a tokenpattern preceded by / is a regular expr, escape with \\\n");
 fprintf((stderr), "\t-preserve           -- preserve temporary files in /tmp\n");
 fprintf((stderr), "\t-prune              -- after reading in files, remove code between #if 0 and #endif\\\n");
 fprintf((stderr), "\t-Python             -- recognize Python keywords\n");
 fprintf((stderr), "\t-quiet              -- do not print script commands executed or nr of matches\n");
 fprintf((stderr), "\t-recursive \"pattern\" -- use find on pattern to populate a list of files to process (see also -F)\n");
 fprintf((stderr), "\t                        eg -recursive '*.[ch]' or -recursive '*.java'\n");
 fprintf((stderr), "\t-regex \"expr\"       -- see -e\n");
 fprintf((stderr), "\t-runtimes           -- report runtimes of commands executed, if >1s\n");
 fprintf((stderr), "\t-solo               -- run a cobra inline program without input files\n");
 fprintf((stderr), "\t-scrub              -- produce output in scrub-format\n");
 fprintf((stderr), "\t-seed file          -- read JSON formatted output from file to seed initial pattern sets\n");
 fprintf((stderr), "\t-showprog           -- show a dot graph of the code generated for the first inline program\n");
 fprintf((stderr), "\t-stream N           -- set stdin stream buffer-limit to N  (default %d)\n", stream_lim);
 fprintf((stderr), "\t-stream_margin N    -- set stdin window margin to N tokens (default %d)\n", stream_margin);
 fprintf((stderr), "\t-stream_override    -- override warning about a non-streamable script\n");
 fprintf((stderr), "\t-terse              -- disable output from d, l, and p commands, implies -quiet\n");
 fprintf((stderr), "\t-text               -- no token types, just text-strings and symbols\n");
 fprintf((stderr), "\t-tgrep              -- reserved for tgrep\n");
 fprintf((stderr), "\t-tok                -- only tokenize the input\n");
 fprintf((stderr), "\t-u                  -- reserved for tgrep\n");
 fprintf((stderr), "\t-version            -- print version number and exit\n");
 fprintf((stderr), "\t-v                  -- more verbose\n");
 fprintf((stderr), "\t-view -f file       -- show dot-graph of DFA(s) of inline program(s)\n");
 fprintf((stderr), "\t-view -e  \"token_expr\" -- show dot-graph of NDFA for expr\n");
 fprintf((stderr), "\t-view -pe \"token_expr\" -- show dot-graph of NDFA for pattern expr\n");
 fprintf((stderr), "\t-V                  -- print version number and exit\n");
 fprintf((stderr), "\t-var name=value     -- set name in def-script to value (cf. -f)\n");
 fprintf((stderr), "all arguments starting with -- are passed to standalone backends, e.g. --debug\n");
 return 1;
}
void
list_checkers(void)
{ char buf[1024];
 printf("predefined checks include:\n");
 memset(buf, 0, sizeof(buf));
 snprintf(buf, sizeof(buf), "ls %s/main > ._cobra_tmp_", C_BASE);
 if (system(buf) >= 0)
 { snprintf(buf, sizeof(buf), "sort ._cobra_tmp_ | grep -v -e .def$ | sed 's;^;  ;'");
  if (system(buf) < 0)
  { perror("lib");
 } }
 unlink("._cobra_tmp_");
}
static char *
get_work(int cid)
{ char *s;
 do_lock(cid, 5);
 s = get_file(cid);
 do_unlock(cid, 5);
 return s;
}
static void *
one_core(void *arg)
{ int *i, cid;
 char *s;
 char *op;
 i = (int *) arg;
 cid = *i;
 ((void)((cid < N_max) || (__assert_fail("cid < N_max", "reference/upstream/src/cobra_prep.c", 1587, __func__),0)));
 op = Preproc[cid];
 while ((s = get_work(cid)) != ((void*)0))
 { (void) add_file(s, cid, 1);
  Preproc[cid] = op;
 }
 if (handle_typedefs)
 {
  typedefs(cid);
 }
 return ((void*)0);
}
static void *
renumber(void *arg)
{ int *i, cid, start;
 Prim *c;
 i = (int *) arg;
 cid = *i;
 start = pass_arg[cid].start_nr;
 for (c = pre[cid].lex_prim; c; c = c->nxt)
 { c->seq = start++;
  if (c == pre[cid].lex_plst)
  { break;
 } }
 return ((void*)0);
}
static void
ini_files(int argc, char *argv[])
{ char *op = Preproc[0];
 if (verbose)
 { printf("%d files, using %d cores\n", argc, Ncore);
 }
 argv++;
 while (--argc > 0)
 { rem_file(*argv++, 0);
  Preproc[0] = op;
 }
}
char *
get_preproc(int cid)
{
 ((void)((cid >= 0 && cid < N_max) || (__assert_fail("cid >= 0 && cid < N_max", "reference/upstream/src/cobra_prep.c", 1638, __func__),0)));
 return Preproc[cid];
}
void
set_preproc(char *s, int cid)
{
 ((void)((cid >= 0 && cid < N_max) || (__assert_fail("cid >= 0 && cid < N_max", "reference/upstream/src/cobra_prep.c", 1645, __func__),0)));
 Preproc[cid] = s;
}
void
ini_par(void)
{ static short t_idmax = 0;
 static short passmax = 0;
 static short premax = 0;
 if (!t_id || Ncore > t_idmax)
 { t_id = (pthread_t *) emalloc(Ncore * sizeof(pthread_t), 23);
  if (Ncore > t_idmax)
  { t_idmax = Ncore;
 } }
 if (!pass_arg || Ncore > passmax)
 { pass_arg = (Pass *) emalloc(Ncore * sizeof(Pass), 24);
  if (Ncore > passmax)
  { passmax = Ncore;
 } }
 if (!pre || Ncore > premax)
 { pre = (Pre *) emalloc(Ncore * sizeof(Pre), 25);
  if (Ncore > premax)
  { premax = Ncore;
 } }
}
void
par_scan(void)
{ int i, cid, n_s;
 ini_par();
 if (verbose>1) { printf("parse\n"); }
 for (i = 0; i < Ncore; i++)
 { pass_arg[i].who = i;
  start_timer(i);
  (void) pthread_create(&t_id[i], 0, one_core,
   (void *) &(pass_arg[i].who));
 }
 for (i = 0; i < Ncore; i++)
 { (void) pthread_join(t_id[i], 0);
  stop_timer(i, 0, "E");
 }
 if (verbose>1) { printf("renumber\n"); }
 for (cid = n_s = 0; cid < Ncore; cid++)
 { if (verbose>1) { printf("%d	%d\n", cid, n_s); }
  pass_arg[cid].start_nr = n_s;
  n_s += (pre[cid].lex_plst)?pre[cid].lex_plst->seq + 1:0;
 }
 if (verbose>1) { printf("total:	%d\n", n_s); }
 for (i = 1; i < Ncore; i++)
 { pass_arg[i].who = i;
  (void) pthread_create(&t_id[i], 0, renumber,
   (void *) &(pass_arg[i].who));
 }
 for (i = 1; i < Ncore; i++)
 { (void) pthread_join(t_id[i], 0);
 }
}
char *
strip_directives(char *f, int cid)
{ char *ptr = f;
 int n = strlen(f);
 ((void)((cid >= 0 && cid < N_max) || (__assert_fail("cid >= 0 && cid < N_max", "reference/upstream/src/cobra_prep.c", 1716, __func__),0)));
 while (*ptr == ' ' || *ptr == '\t')
 { ptr++;
 }
 n--;
 while (n >= 0 && (f[n] == ' ' || f[n] == '\t'))
 { f[n--] = '\0';
 }
 do { ptr = strrchr(ptr, ' ');
  if (!ptr)
  { break;
  }
  if (*(ptr-1) == '\\')
  { ptr--;
  }
 } while (*ptr == '\\');
 if (ptr && *ptr == ' ')
 { *ptr = '\0';
  if (strchr(f, '-'))
  {
   if (strstr(f, "-D")
   || strstr(f, "-I")
   || strstr(f, "-U"))
   { Preproc[cid] = f;
   }
   f = ptr+1;
  } else
  { *ptr = ' ';
 } }
 if (verbose)
 { printf("prep: '%s' file: '%s'\n", Preproc[cid], f);
 }
 return f;
}
static void
seq_scan(int argc, char *argv[])
{ int i;
 char *fn, *op = Preproc[0];
 if (verbose>1)
 { printf("parse\n");
 }
 start_timer(0);
 for (i = 1; i < argc; i++)
 { fn = strip_directives(argv[i], 0);
  (void) add_file(fn, 0, 1);
  Preproc[0] = op;
 }
 stop_timer(0, 0, "G");
}
static char **
prep_args(const char *f, int *ac)
{ FILE *fd;
 char *q, **aa, buf[512];
 int n, cnt = 0;
 *ac = 0;
 if ((fd = fopen(f, "r")) == ((void*)0))
 { return ((void*)0);
 }
 while (fgets(buf, sizeof(buf), fd))
 { if (buf[0] != '#')
  { cnt++;
 } }
 fclose(fd);
 aa = (char **) emalloc((cnt+1) * sizeof(char *), 111);
 aa[0] = progname;
 if (cnt == 0)
 { *ac = 1;
  return aa;
 }
 if ((fd = fopen(f, "r")) == ((void*)0))
 { return ((void*)0);
 }
 for (n = 1; n <= cnt; n++)
 { if (!fgets(buf, sizeof(buf), fd))
  { fclose(fd);
   return ((void*)0);
  }
  if (buf[0] == '#')
  { n--;
   continue;
  }
  while ((q = strchr(buf, '\n')) || (q = strchr(buf, '\r')))
  { *q = '\0';
  }
  aa[n] = (char *) emalloc(strlen(buf)+1, 111);
  strcpy(aa[n], buf);
 }
 fclose(fd);
 *ac = cnt+1;
 return aa;
}
static char *
check_negations(char *p)
{ char *m, *n;
 if (strlen(p) == 0)
 { return p;
 }
 m = n = (char *) emalloc(2*strlen(p) + 1, 110);
 while (*p != '\0')
 { *n++ = *p;
  if (*p == '^')
  { p++;
   switch (*p) {
   case '(':
   case ')':
   case '|':
   case '.':
   case '*':
   case '+':
   case '?':
    *n++ = '\\';
    *n++ = *p;
    break;
   default:
    p--;
    break;
  } }
  p++;
 }
 *n = '\0';
 return m;
}
char *
unquoted(char *p)
{ int len = strlen(p);
 if ((*p == '\'' || *p == '\"')
 && p[len-1] == *p)
 { p[len-1] = '\0';
  p++;
 }
 return check_negations(p);
}
char *
pattern(char *p)
{ char *n = (char *) emalloc(2*strlen(p)+1, 26);
 char *m = n;
 char *q = p;
 int len;
 int inrange = 0;
 while (__isspace((uchar) *p))
 { p++;
 }
 len = strlen(p);
 if ((*p == '\'' || *p == '\"')
 && p[len-1] == *p)
 { p[len-1] = '\0';
  p++;
  len -= 2;
 }
 while (len > 0)
 { switch (*p) {
  case '\\':
   switch (*(p+1)) {
   case '(':
   case ')':
   case '|':
   case '+':
   case '?':
    p++;
    break;
   default:
    *n++ = *p++;
   }
   *n++ = *p++;
   len -= 2;
   break;
  case '{':
  case '}':
   if (*(p-1) != ' ')
   { *n++ = ' ';
   }
   *n++ = *p++;
   if (*p != ' ')
   { *n++ = ' ';
   }
   len--;
   break;
  case '(':
  case ')':
  case '|':
   if (*(p-1) != ' ')
   { *n++ = ' ';
   }
  case '+':
  case '?':
   if (!inrange)
   { *n++ = '\\';
   }
   *n++ = *p++;
   if (*p != ' ')
   { *n++ = ' ';
   }
   len--;
   break;
  case ']':
   if (p == q || *(p-1) == ' ')
   { *n++ = '\\';
   } else
   { inrange--;
   }
   *n++ = *p++;
   len--;
   break;
  case '*':
   if (p == q
   || (*(p-1) == ' ' && !inrange))
   { *n++ = '\\';
   }
   *n++ = *p++;
   len--;
   break;
  case '[':
   if (*(p+1) == ' ')
   { *n++ = '\\';
   } else
   { inrange++;
   }
  default:
   *n++ = *p++;
   len--;
   break;
  }
 }
 char *e = q;
 inrange = 0;
 q = m;
 int cnt1 = 0, cnt2 = 0;
 while (*q != '\0')
 { if (*q == '[' && *(q-1) != '\\')
  { inrange++;
  } else if (*q == ']' && *(q-1) != '\\')
  { inrange--;
  }
  if (!inrange)
  if ((*q == '(' || *q == ')')
  && (q == m || *(q-1) != '\\'))
  { if (*q == '(')
   { cnt1++;
   } else
   { cnt2++;
  } }
  q++;
 }
 if (cnt1 != cnt2)
 { fprintf((stderr), "error: the number of \\( (%d) and \\) (%d) meta-symbols don't match\n",
   cnt1, cnt2);
  fprintf((stderr), "input: %s\n", e);
  return ((void*)0);
 }
 return m;
}
static int
set_base(void)
{ FILE *fd;
 char *h;
 char *f;
 char buf[1024];
 int n;
 if ((h = getenv("C_TMP")) != ((void*)0))
 { C_TMP = (char *) emalloc(strlen(h)+1, 27);
  strcpy(C_TMP, h);
  if (verbose)
  { printf("cobra: using env variable $C_TMP=%s\n", C_TMP);
 } }
 if ((h = getenv("C_BASE")) != ((void*)0))
 { C_BASE = (char *) emalloc(strlen(h)+1, 28);
  strcpy(C_BASE, h);
  if (verbose)
  { printf("cobra: using env variable $C_BASE=%s\n", C_BASE);
  }
  return (strlen(C_BASE) > 1);
 }
 if ((h = getenv("HOME")) == ((void*)0))
 { return 0;
 }
 n = strlen(h) + strlen("/.cobra") + 1;
 f = (char *) emalloc(n*sizeof(char), 29);
 snprintf(f, n, "%s/.cobra", h);
 if ((fd = fopen(f, "r")) == ((void*)0))
 { return 0;
 }
 while (fgets(buf, sizeof(buf), fd) != ((void*)0))
 { if ((h = strrchr(buf, '\n')) != ((void*)0))
  { *h = '\0';
  }
  if ((h = strrchr(buf, '\r')) != ((void*)0))
  { *h = '\0';
  }
  if (strncmp(buf, "Rules:", 6) == 0)
  { h = &buf[6];
   while ((((uchar)*h) == ' ' || ((uchar)*h) == '\t'))
   { h++;
   }
   C_BASE = (char *) emalloc(strlen(h)+1, 30);
   strcpy(C_BASE, h);
  }
  if (strncmp(buf, "ncore:", 6) == 0)
  { h = &buf[6];
   while ((((uchar)*h) == ' ' || ((uchar)*h) == '\t'))
   { h++;
   }
   Ncore = atoi(h);
 } }
 fclose(fd);
 return (strlen(C_BASE) > 1);
}
static int
do_configure(const char *s)
{ FILE *fd;
 char *h;
 char *f;
 if (!s || strlen(s) == 0)
 { fprintf((stderr), "usage: cobra -configure dirname\n");
  return 1;
 }
 f = (char *) emalloc(strlen(s) + strlen("/basic.cobra") + 1, 31);
 sprintf(f, "%s/basic.cobra", s);
 if ((fd = fopen(s, "r")) == ((void*)0))
 { fprintf((stderr), "cobra: cannot find '%s/basic.cobra'\n", s);
__zibra_label("F"); fprintf((stderr), "cobra: configuration failed\n");
  return 1;
 }
 fclose(fd);
 if ((h = getenv("HOME")) == ((void*)0))
 { fprintf((stderr), "cobra: env variable $HOME not set\n");
  __zibra_goto("F");
 }
 f = (char *) emalloc(strlen(h) + strlen("/.cobra") + 1, 32);
 sprintf(f, "%s/.cobra", h);
 if ((fd = fopen(f, "w")) == ((void*)0))
 { perror("fopen");
  fprintf((stderr), "cobra: cannot create ~/.cobra\n");
  __zibra_goto("F");
 }
 fprintf(fd, "Rules: %s/rules\n", s);
 fprintf(fd, "# ncore: 1\n");
 fclose(fd);
 fprintf((stderr), "cobra: configuration completed\n");
 return 0;
}
int
main(int argc, char *argv[])
{ int i;
 progname = (char *) emalloc(strlen(argv[0]) + 1, 112);
 strcpy(progname, argv[0]);
 Preproc = (char **) emalloc(N_max * sizeof(char *), 112);
 for (i = 0; i < N_max; i++)
 { Preproc[i] = "";
 }
 while (argc > 1 && argv[1][0] == '-')
 { switch (argv[1][1]) {
  case 'A':
  case 'a':
     if (strcmp(argv[1], "-ada") == 0
     || strcmp(argv[1], "-Ada") == 0)
     { ada = no_cpp = 1;
    break;
     }
     if (strcmp(argv[1], "-allheaderfiles") == 0)
     { all_headers = 1;
      no_cpp = 0;
    break;
     }
     return usage(argv[1]);
  case 'C':
  case 'c': if (strcmp(argv[1], "-c++") == 0
     || strcmp(argv[1], "-C++") == 0)
     { cplusplus = 1;
    CPP = "g++";
    lang = "c++";
    break;
     }
     if (strncmp(argv[1], "-cpp", 4) == 0)
     { no_cpp = 0;
    if (argv[1][4] == '='
    && strlen(argv[1]) > 6)
    { fprintf((stderr), "setting preprocessor to '%s'\n", &argv[1][5]);
     CPP = &argv[1][5];
    }
    break;
     }
     if (strcmp(argv[1], "-comments") == 0)
     { if (verbose)
    { fprintf((stderr), "warning: -comments is decprecated (ignored)\n");
    }
    break;
     }
     if (strcmp(argv[1], "-configure") == 0)
     { if (argc <= 2) { fprintf((stderr), "error: missing argument for '%s'\n", "-configure"); return usage(argv[1]); };
    return do_configure(argv[2]);
     }
     if (strncmp(argv[1], "-cwe", 4) == 0
     && strstr(progname, "cwe") != ((void*)0))
     { argv[1]++;
    __zibra_goto("cwe_mode");
     }
     if (argc <= 2) { fprintf((stderr), "error: missing argument for '%s'\n", "-c"); return usage(argv[1]); };
     cobra_commands = argv[2];
     no_match = 1;
     argc--; argv++;
     break;
  case 'd': if (verbose)
     { p_debug = 2;
     } else
     { p_debug = 1;
     }
     break;
  case 'D': add_preproc(argv[1]);
     break;
  case 'e':
     if (strcmp(argv[1], "-eol") == 0)
     { eol = 1 - eol;
    break;
     }
     if (strcmp(argv[1], "-eof") == 0)
     { eof = 1 - eof;
    break;
     }
     if (strcmp(argv[1], "-echo") == 0)
     { echo = 1;
    break;
     }
__zibra_label("RegEx"); no_match = 1;
     if (argc <= 2) { fprintf((stderr), "error: missing argument for '%s'\n", "-e -re or -regex"); return usage(argv[1]); };
     cobra_texpr = check_negations(argv[2]);
     argc--; argv++;
     if (view)
     { p_debug = 5;
     }
     break;
  case 'f': if (argc <= 2) { fprintf((stderr), "error: missing argument for '%s'\n", "-f"); return usage(argv[1]); };
     cobra_target = argv[2];
     argc--; argv++;
     no_match = 1;
     if (view)
     { if (verbose)
    { p_debug = 3;
    } else
    { p_debug = 4;
     } }
     break;
  case 'F': if (argc <= 2) { fprintf((stderr), "error: missing argument for '%s'\n", "-F"); return usage(argv[1]); };
     file_list = argv[2];
     argc--; argv++;
     break;
  case 'g': if (strcmp(argv[1], "-global") == 0)
     { across_file_match = 1;
     } else
     { gui = 1;
     }
     break;
  case 'H':
  case 'h': if (strcmp(argv[1], "-html") == 0
     || strcmp(argv[1], "-HTML") == 0)
     { html = 1;
      handle_typedefs = 0;
      break;
     }
     return usage(argv[1]);
  case 'I': add_preproc(argv[1]);
     break;
  case 'i': case_insensitive = 1;
     break;
  case 'J':
  case 'j':
     if (strcmp(argv[1], "-java") == 0
     || strcmp(argv[1], "-Java") == 0)
     { java = 1;
    break;
     }
     if (strcmp(argv[1], "-json") == 0)
     { json_format = 1;
    break;
     }
     if (strcmp(argv[1], "-json+") == 0)
     { json_format = json_plus = 1;
    break;
     }
     return usage(argv[1]);
  case 'l':
     if (strcmp(argv[1], "-lcount") == 0)
     { lcount = 1;
    break;
     }
     if (set_base())
     { list_checkers();
     } else
     { fprintf((stderr), "error: check tool configuration\n");
     }
     return 0;
  case 'M':
     if (strcmp(argv[1], "-MaxMem") == 0)
     { argc--; argv++;
    MaxMemory = (unsigned long) atoi(argv[1]);
    break;
     }
     return usage(argv[1]);
  case 'm': parse_macros = no_cpp = 1;
     break;
  case 'n': if (strcmp(argv[1], "-notypes") == 0)
     { with_type = 0;
      break;
     }
     if (strcmp(argv[1], "-noqualifiers") == 0)
     { with_qual = 0;
      break;
     }
     if (strcmp(argv[1], "-noheaderfiles") == 0)
     { no_headers = 1;
      break;
     }
     if (strcmp(argv[1], "-nostream") == 0)
     { stream = -1;
      break;
     }
     if (strcmp(argv[1], "-notypedefs") == 0)
     { handle_typedefs = 0;
      break;
     }
     if (strcmp(argv[1], "-noecho") == 0)
     { no_echo = 1;
      break;
     }
     no_cpp = no_cpp_sticks = 1;
     break;
  case 'N': Nthreads(&argv[1][2]);
     break;
  case 'P':
  case 'p': if (strncmp(argv[1], "-pre", 4) == 0)
     { preserve = 1;
    break;
     }
     if (strncmp(argv[1], "-prune", 6) == 0)
     { pruneifzero = 1;
    break;
     }
     if (strncmp(argv[1], "-python", 7) == 0
     || strncmp(argv[1], "-Python", 7) == 0)
     { python = no_cpp = 1;
    break;
     }
     if (strncmp(argv[1], "-pat", 4) == 0
     || strncmp(argv[1], "-pe", 3) == 0)
     {
    if (argc <= 2) { fprintf((stderr), "error: missing argument for '%s'\n", "-p"); return usage(argv[1]); };
     cobra_texpr = pattern(argv[2]);
    if (!cobra_texpr)
    { return 1;
    }
    argc--; argv++;
    if (view)
    { p_debug = 5;
     (void) set_base();
    }
    break;
     }
     return usage(argv[1]);
  case 'q': if (strcmp(argv[1], "-quiet") == 0)
     { no_match = 1;
    break;
     }
     return usage(argv[1]);
  case 'r': if (strcmp(argv[1], "-runtimes") == 0)
     { runtimes++;
    break;
     }
     if (strcmp(argv[1], "-regex") == 0
     || strcmp(argv[1], "-re") == 0)
     { __zibra_goto("RegEx");
     }
     if (strcmp(argv[1], "-recursive") == 0)
     { if (argc <= 2) { fprintf((stderr), "error: missing argument for '%s'\n", "-recursive"); return usage(argv[1]); };
      if (argv[2][0] != '-')
      { if (strchr(argv[2], ';') != ((void*)0))
     { fprintf((stderr), "error: invalid argument to -recursive\n");
     } else
     { recursive = argv[2];
     }
     argc--; argv++;
     break;
     } }
     return usage(argv[1]);
  case 's': if (strcmp(argv[1], "-scrub") == 0)
     { scrub = 1;
    break;
     }
     if (strcmp(argv[1], "-seed") == 0)
     { argc--; argv++;
    seedfile = argv[1];
    break;
     }
     if (strcmp(argv[1], "-showprog") == 0)
     { showprog = 1;
    break;
     }
     if (strcmp(argv[1], "-stream") == 0)
     { argc--; argv++;
    if ((0 ? isdigit((uchar) argv[1][0]) : ((unsigned)((uchar) argv[1][0])-'0') < 10))
    { stream_lim = atoi(argv[1]);
     printf("cobra: stream limit: %d lines\n", stream_lim);
     break;
      }
     } else if (strcmp(argv[1], "-stream_margin") == 0)
     { argc--; argv++;
    if ((0 ? isdigit((uchar) argv[1][0]) : ((unsigned)((uchar) argv[1][0])-'0') < 10))
    { stream_margin = atoi(argv[1]);
     stream_margin_set = 1;
     printf("cobra: stream margin: %d lines\n", stream_margin);
     break;
      }
     } else if (strcmp(argv[1], "-stream_override") == 0)
     { stream_override++;
    break;
     } else if (strcmp(argv[1], "-solo") == 0)
     { solo = 1;
    break;
     }
     return usage(argv[1]);
  case 't': if (strcmp(argv[1], "-tok") == 0)
     { Ctok = 1;
    break;
     }
     if (strcmp(argv[1], "-terse") == 0)
     { no_display = 1;
    no_match = 1;
    break;
     }
     if (strcmp(argv[1], "-text") == 0)
     { textmode = 1;
    handle_typedefs = 0;
    break;
     }
     if (strcmp(argv[1], "-tgrep") == 0)
     { tgrep = 1;
    break;
     }
     if (strcmp(argv[1], "-tcount") == 0)
     { tcount = 1;
    break;
     }
     return usage(argv[1]);
  case 'U': add_preproc(argv[1]);
     break;
  case 'u':
     unnumbered = 1;
     break;
  case 'v': if (strcmp(argv[1], "-version") == 0)
     { fprintf((stderr), "%s\n", "Version 5.4 - 13 April 2026");
    return 0;
     }
     if (strcmp(argv[1], "-var") == 0)
     { char *p;
    argc--;
    argv++;
    p = strchr(argv[1], '=');
    if (!p)
    { return usage(argv[1]);
    }
    *p++ = '\0';
    set_par(argv[1], p);
     } else if (strcmp(argv[1], "-view") == 0)
     { view = 1;
    preserve = 1;
     } else
     { verbose++;
     }
     break;
  case 'V': printf("%s\n", "Version 5.4 - 13 April 2026");
     return 0;
  case 'z': no_headers = 1;
     break;
  case '-':
     if (strlen(argv[1]) > 2
     && strcmp(progname, "cobra") != 0)
     { int n = strlen(backend) + strlen(&argv[1][2]) + 2;
    char *z = (char *) emalloc(n*sizeof(char), 33);
    sprintf(z, "%s%s ", backend, &argv[1][2]);
    backend = z;
    break;
     }
  default:
   return usage(argv[1]);
  }
  argv++;
  argc--;
 }
 preproc_setdefault();
 if (strstr(backend, "help") != ((void*)0))
 {
  cobra_main();
  return 0;
 }
 if (!set_base())
 { fprintf((stderr), "error: cannot open ~/.cobra : check tool configuration\n");
 }
 if (strstr(progname, "taint") != ((void*)0))
 { handle_typedefs = 0;
 }
 if (strstr(progname, "cwe") != ((void*)0))
 {
__zibra_label("cwe_mode"); no_match = 1;
  if (cobra_target)
  { int n = strlen(cobra_target)+2;
   cwe_args = (char *) emalloc(n*sizeof(char), 34);
   snprintf(cwe_args, n, "%s ", cobra_target);
  }
  while (argc > 1
  && strchr(argv[1], '.') == ((void*)0))
  { int n = strlen(argv[1]) + 2;
   char *foo = cwe_args, *goo;
   if (!cwe_args)
   { cwe_args = (char *) emalloc(n*sizeof(char), 35);
    snprintf(cwe_args, n, "%s ", argv[1]);
   } else
   { n += strlen(cwe_args) + 1;
    goo = (char *) emalloc(n*sizeof(char), 36);
    snprintf(goo, n, "%s%s ", foo, argv[1]);
    cwe_args = goo;
   }
   argc--; argv++;
 } }
 if (cobra_target)
 { if ((strstr(cobra_target, ".c") != ((void*)0)
  && strstr(cobra_target, ".cobra") == ((void*)0))
  || strstr(cobra_target, ".h") != ((void*)0))
  { fprintf((stderr), "error: bad filename suffix for: -f %s\n",
    cobra_target);
   cobra_target = (char *) 0;
 } }
 if (strlen(Preproc[0]) > 0 && no_cpp)
 { fprintf((stderr), "warning: cpp is off, ignoring '%s'\n", Preproc[0]);
 }
 if (cobra_texpr)
 { if (strstr(cobra_texpr, "EOL") && !eol)
  { if (verbose)
   { fprintf((stderr), "%s: enabling -eol\n", progname);
   }
   eol = 1;
  }
  if (strstr(cobra_texpr, "EOF") && !eof)
  { if (verbose)
   { fprintf((stderr), "%s: enabling -eof\n", progname);
   }
   eof = 1;
 } }
 umask(022);
 prep_pre();
 ini_timers();
 ini_lock();
 if (solo)
 { int w = 1;
  cur = prim = plst = (Prim *) hmalloc(sizeof(Prim), 0, 0);
  cur->txt = cur->typ = cur->fnm = "";
  cur->seq = 0;
  while (w++ < Ncore)
  { cur->nxt = (Prim *) hmalloc(sizeof(Prim), 0, 0);
   cur->nxt->txt = cur->typ = cur->fnm = "";
   cur->nxt->seq = w-1;
   cur->nxt->prv = cur;
   cur = cur->nxt;
  }
  plst = cur;
  cur = prim;
  count = Ncore;
  __zibra_goto("skip_files");
 }
 if (recursive)
 { int dfd;
  char *buf;
  strcpy(tmpf, "/tmp/_f_XXXXXX");
  if ((dfd = mkstemp(tmpf)) < 0)
  { fprintf((stderr), "error: cannot create tmp file for -recursive option\n");
   return 1;
  }
  close(dfd);
  buf = (char *) emalloc(strlen(recursive) + strlen("find . -type f -name ''") + 1, 113);
  sprintf(buf, "find . -type f -name '%s' > %s 2>&1", recursive, tmpf);
  if (verbose)
  { printf("writing file_list to %s\n", tmpf);
  }
  if (system(buf))
  { fprintf((stderr), "error: find command (-recursive option) failed\n");
   return 1;
  }
  file_list = tmpf;
 }
 if (file_list)
 { if (argc > 1)
  { fprintf((stderr), "%s: error, %d redundant args, starting with '%s'\n",
    progname, argc - 1, argv[1]);
   return 1;
  }
  argv = prep_args(file_list, &argc);
  if (!argv || argc <= 1)
  { fprintf((stderr), "%s: error reading '%s'\n", progname, file_list);
   return 1;
 } }
 if (Ncore > 1 && argc > 2)
 { ini_files(argc, argv);
  par_scan();
  clr_files();
 } else
 { seq_scan(argc, argv);
  if (handle_typedefs)
  { if (verbose>1)
   { printf("typedefs\n");
   }
   start_timer(0);
   typedefs(0);
   stop_timer(0, 0, "H");
 } }
 if (argc == 1 && !gui)
 { read_stdin = 1;
  if (stream == 0)
  { stream = 1;
 } }
 if (stream == 1
 && (!(cobra_texpr || cobra_target || cobra_commands || Ctok)
 || Ncore != 1
 || !no_cpp))
 { if (strstr(progname, "cobra") != ((void*)0))
  { if (!no_cpp)
   { fprintf((stderr), "%s: error: cannot use -cpp with streaming input\n", progname);
   }
   if (Ncore != 1)
   { fprintf((stderr), "%s: error: cannot use Ncore>1 with streaming input\n", progname);
   }
   if (no_cpp && Ncore == 1)
   { fprintf((stderr), "%s: error: streaming input\n", progname);
    fprintf((stderr), "    requires -e, -pe or -f\n");
   }
   return 1;
 } }
 if (read_stdin && !view)
 { if (no_cpp)
  { if (!tgrep)
   { fprintf((stderr), "%s: reading stdin\n", progname);
   }
   (void) add_file("", 0, 1);
   if (stream == 1 && Ctok)
   { Prim *rp;
    do { rp = plst;
     if (!add_file("", 0, pre[0].lex_lineno))
     { break;
     }
    } while (!rp || plst->seq > rp->seq);
   }
  } else
  { fprintf((stderr), "%s: error: cannot use -cpp when reading stdin\n",
    progname);
   return 1;
 } }
 if (Ctok)
 { return 0;
 }
 post_process(1);
 strip_comments_and_renumber(1);
__zibra_label("skip_files");
 if (html)
 { handle_html();
 } else if (python)
 { handle_python();
 }
 if (pruneifzero)
 { prune_if_zero();
 }
 if (seedfile)
 { json_import(seedfile, 0);
 }
 cobra_main();
 if (tgrep && !p_matched)
 { return 1;
 }
 return 0;
}
void
clear_file_list(void)
{
 if (recursive
 && file_list)
 { unlink(file_list);
 }
}
void
do_typedefs(int cid)
{
 if (handle_typedefs)
 { typedefs(cid);
 }
}
void
prune_if_zero(void)
{ Prim *q, *r, *s;
 int cnt = 0, nr = 0, n;
 static int pruned = 0;
 if (pruned)
 { return;
 }
 if (verbose)
 { printf("Prune If Zero\n");
 }
 if (!stream)
 for (q = prim; q; q = q->nxt)
 { if (strcmp(q->txt, "#if") != 0
  || !q->nxt
  || strcmp(q->nxt->txt, "0") != 0)
  { continue;
  }
  s = r = q;
  n = 0;
  do {
   s = s->nxt;
   n++;
  } while (s && s->txt[0] != '#');
  if (!s
  || strcmp(s->txt, "#endif") != 0
  || strcmp(s->fnm, r->fnm) != 0)
  { continue;
  }
  s = s->nxt;
  if (!s
  || strcmp(s->txt, "EOL") != 0)
  { continue;
  }
  cnt += n;
  nr++;
  if (verbose)
  { printf("%s:%d: prune %d tokens\n", q->fnm, q->lnr, n);
  }
  if (r == prim)
  { prim = q = s->nxt;
  } else if (r->prv)
  { r = r->prv;
   r->nxt = s->nxt;
   if (s->nxt)
   { s->nxt->prv = r;
 } } }
 pruned++;
 if (verbose)
 { printf("prune: removed %d tokens in %d fragments between #if 0 and #endif\n",
   cnt, nr);
 }
}
