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
typedef long ssize_t;
typedef long intptr_t;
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
typedef long time_t;
typedef long clock_t;
struct timespec { time_t tv_sec; int :8*(sizeof(time_t)-sizeof(long))*(1234==4321); long tv_nsec; int :8*(sizeof(time_t)-sizeof(long))*(1234!=4321); };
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
typedef long suseconds_t;
struct timeval { time_t tv_sec; suseconds_t tv_usec; };
typedef struct __sigset_t { unsigned long __bits[128/sizeof(long)]; } sigset_t;
typedef unsigned long fd_mask;
typedef struct {
 unsigned long fds_bits[1024 / 8 / sizeof(long)];
} fd_set;
int select (int, fd_set *restrict, fd_set *restrict, fd_set *restrict, struct timeval *restrict);
int pselect (int, fd_set *restrict, fd_set *restrict, fd_set *restrict, const struct timespec *restrict, const sigset_t *restrict);

int gettimeofday (struct timeval *restrict, void *restrict);
struct itimerval {
 struct timeval it_interval;
 struct timeval it_value;
};
int getitimer (int, struct itimerval *);
int setitimer (int, const struct itimerval *restrict, struct itimerval *restrict);
int utimes (const char *, const struct timeval [2]);
typedef unsigned long uintptr_t;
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
__attribute__((__noreturn__)) void __assert_fail (const char *, const char *, int, const char *);
typedef unsigned mode_t;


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
typedef unsigned long nlink_t;
typedef unsigned long ino_t;
typedef unsigned long dev_t;
typedef long blksize_t;
typedef long blkcnt_t;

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
typedef struct {
 volatile int __val[4*sizeof(long)/sizeof(int)];
} sem_t;
int sem_close(sem_t *);
int sem_destroy(sem_t *);
int sem_getvalue(sem_t *restrict, int *restrict);
int sem_init(sem_t *, int, unsigned);
sem_t *sem_open(const char *, int, ...);
int sem_post(sem_t *);
int sem_timedwait(sem_t *restrict, const struct timespec *restrict);
int sem_trywait(sem_t *);
int sem_unlink(const char *);
int sem_wait(sem_t *);
typedef long unsigned int ulong;
static sem_t *sem;
static sem_t *psem;
static sem_t *qsem;
static char sem_name1[16];
static char sem_name2[16];
static char sem_name3[16];
static int sem_created;
static int lock_held = -1;
static size_t **heap;
static int *heapsz;
static ulong total_used;
static ulong total_allocated;
static ulong Chunk = 32*1024*1024;
 static ulong HeapSz = 32*1024*1024;
static struct timeval *start_time;
static struct timeval *stop_time;
static double *delta_time;
static void zap_sem(void);
extern ulong MaxMemory;
extern int Ncore;
extern int runtimes;
extern int verbose;
extern int tfree;
extern int tnew;
extern void lock_print(int);
extern void unlock_print(int);
extern void lock_other(int);
extern void unlock_other(int);
void
memusage(void)
{
 zap_sem();
 if (verbose == 1 || MaxMemory != 24000)
 { printf("Memory used     : %4lu MB\n", total_used/(1024*1024));
  printf("Memory allocated: %4lu MB\n", total_allocated/(1024*1024));
 }
}
void
efree(void *unused_ptr)
{
}
static void *
e_malloc(size_t size)
{ static size_t *have_mem = (void *) 0;
 static size_t have_cnt = 0;
 void *n;
 if (size <= 0)
 { fprintf((stderr), "emalloc: zero size requested\n");
  return 0;
 }
 if (have_cnt < size)
 { if (Chunk < size)
  { Chunk = size;
  }
  if (MaxMemory != 0
  && (total_allocated + Chunk)/(1024*1024) > MaxMemory)
  { fprintf((stderr), "cobra: exceeding max memory of %4lu MB (change limit with -MaxMem N)\n", MaxMemory);
   return 0;
  }
  do {
   have_mem = (size_t *) malloc(Chunk);
   Chunk /= 2;
  } while (have_mem == (size_t *) -1 && Chunk > 0);
  Chunk *= 2;
  total_allocated += Chunk;
  have_cnt = Chunk;
 }
 if (have_cnt >= size)
 { n = (void *) have_mem;
  have_cnt -= size;
  size /= sizeof(void *);
  have_mem += size;
  return n;
 }
 return 0;
}
void *
emalloc(size_t size, const int caller)
{ void *n;
 int p;
 if ((p = size % sizeof(size_t)) > 0)
 { size += sizeof(size_t) - p;
 }
 n = e_malloc(size * sizeof(char));
 if (!n)
 { fprintf((stderr), "%d: out of memory (%lu bytes - wanted %lu more)\n",
   caller, total_used, (ulong) size);
  verbose++;
  memusage();
  exit(1);
 }
 memset(n, 0, size);
 total_used += (unsigned long) size;
 return n;
}
void
ini_heap(void)
{ static int maxn = 0;
 int i;
 if (!heap || Ncore > maxn)
 { heap = (size_t **) emalloc(Ncore * sizeof(size_t *), 37);
  heapsz = (int *) emalloc(Ncore * sizeof(int), 38);
  for (i = 0; i < Ncore; i++)
  { heap[i] = (size_t *) emalloc(HeapSz * sizeof(char), 39);
   heapsz[i] = HeapSz / sizeof(size_t);
  }
  if (Ncore > maxn)
  { maxn = Ncore;
 } }
}
size_t *
hmalloc(size_t size, const int ix, const int caller)
{ size_t *m;
 size += sizeof(size_t) - 1;
 size /= sizeof(size_t);
 ((void)((heap != ((void*)0)) || (__assert_fail("heap != NULL", "reference/upstream/src/cobra_heap.c", 209, __func__),0)));
 ((void)((ix >= 0 && ix < Ncore) || (__assert_fail("ix >= 0 && ix < Ncore", "reference/upstream/src/cobra_heap.c", 210, __func__),0)));
 if (!heap[ix] || (ulong) heapsz[ix] <= size)
 {
  lock_other(ix);
  if (HeapSz < size * sizeof(size_t))
  {
   HeapSz = (int) size * sizeof(size_t);
  }
  heap[ix] = (size_t *) emalloc(HeapSz * sizeof(char), caller);
  heapsz[ix] = HeapSz / sizeof(size_t);
  unlock_other(ix);
 }
 m = heap[ix];
 heap[ix] += size;
 heapsz[ix] -= size;
 return m;
}
static void
zap_sem(void)
{
 if (sem_created)
 { sem_unlink(sem_name1);
  sem_unlink(sem_name2);
  sem_unlink(sem_name3);
 }
}
void
ini_lock(void)
{
 if (Ncore > 1 && !sem_created)
 { srand((unsigned int) time(0));
  sprintf(sem_name1, "/C1_%d", (unsigned char) rand());
  sem_unlink(sem_name1);
  sprintf(sem_name2, "/C2_%d", (unsigned char) rand());
  sem_unlink(sem_name2);
  sprintf(sem_name3, "/C3_%d", (unsigned char) rand());
  sem_unlink(sem_name3);
  sem = sem_open(sem_name1, 0100, 0666, 1);
  psem = sem_open(sem_name2, 0100, 0666, 1);
  qsem = sem_open(sem_name3, 0100, 0666, 1);
  if (sem == ((sem_t *)0)
  || psem == ((sem_t *)0))
  { perror("sem_open");
  }
  sem_created = 1;
 }
}
int
have_lock(const int ix)
{
 return (lock_held == ix);
}
void
do_lock(const int ix, const int caller)
{
 if (lock_held == ix)
 { fprintf((stderr), "error: double lock by %d, caller %d\n", ix, caller);
 }
 ((void)((lock_held != ix) || (__assert_fail("lock_held != ix", "reference/upstream/src/cobra_heap.c", 285, __func__),0)));
 if (Ncore <= 1)
 { return;
 }
 if (sem_wait(psem) != 0)
 { perror("psem_wait");
 }
 lock_held = ix;
}
void
do_unlock(const int ix, const int caller)
{
 if (Ncore <= 1)
 { return;
 }
 if (lock_held != ix)
 { fprintf((stderr), "error: lock violation: held by %d, unlock by %d, caller %d\n",
   lock_held, ix, caller);
 }
 lock_held = -1;
 if (sem_post(psem) != 0)
 { perror("psem_post");
 }
}
void
lock_print(int unused_who)
{
 if (Ncore <= 1)
 { return;
 }
 if (sem_wait(sem) != 0)
 { perror("sem_wait");
 }
}
void
unlock_print(int unused_who)
{
 if (Ncore <= 1)
 { return;
 }
 if (sem_post(sem) != 0)
 { perror("sem_post");
 }
}
void
lock_other(int unused_who)
{
 if (Ncore <= 1)
 { return;
 }
 if (sem_wait(qsem) != 0)
 { perror("sem_wait");
 }
}
void
unlock_other(int unused_who)
{
 if (Ncore <= 1)
 { return;
 }
 if (sem_post(qsem) != 0)
 { perror("sem_post");
 }
}
void
ini_timers(void)
{ static int maxn = 0;
 if (!start_time || Ncore > maxn)
 { start_time = (struct timeval *) emalloc(2 * (Ncore+1) * sizeof(struct timeval), 41);
  stop_time = (struct timeval *) emalloc(2 * (Ncore+1) * sizeof(struct timeval), 42);
  delta_time = (double *) emalloc(2 * (Ncore+1) * sizeof(double), 43);
  if (Ncore > maxn)
  { maxn = Ncore;
 } }
}
void
start_timer(int ix)
{
 ((void)((ix >= 0 && ix < 2*(Ncore+1)) || (__assert_fail("ix >= 0 && ix < 2*(Ncore+1)", "reference/upstream/src/cobra_heap.c", 382, __func__),0)));
 gettimeofday(&(start_time[ix]), ((void*)0));
}
void
stop_timer(int cid, int unused_always, const char *unused_s)
{
 if (runtimes)
 { ((void)((cid >= 0 && cid < 2*(Ncore+1)) || (__assert_fail("cid >= 0 && cid < 2*(Ncore+1)", "reference/upstream/src/cobra_heap.c", 394, __func__),0)));
  do_lock(cid, 1);
  gettimeofday(&(stop_time[cid]), ((void*)0));
  delta_time[cid] = (double) (stop_time[cid].tv_sec - start_time[cid].tv_sec);
  delta_time[cid] += ((double) (stop_time[cid].tv_usec - start_time[cid].tv_usec))/1000000.0;
  { if (Ncore > 1)
   { printf("%d: ", cid);
   }
   printf("(%.3g sec)\n", delta_time[cid]);
  }
  do_unlock(cid, 1);
 }
}
