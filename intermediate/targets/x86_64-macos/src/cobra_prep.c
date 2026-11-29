extern void __zibra_goto(const char *);
extern void __zibra_label(const char *);
extern void *__memset_chk(void *, int, unsigned long, unsigned long);
extern unsigned long __zibra_object_size(const void *, int);
extern char *__strcpy_chk(char *, const char *, unsigned long);
extern int __snprintf_chk(char *, unsigned long, int, unsigned long, const char *, ...);
extern int __sprintf_chk(char *, int, unsigned long, const char *, ...);
typedef signed char __int8_t;
typedef unsigned char __uint8_t;
typedef short __int16_t;
typedef unsigned short __uint16_t;
typedef int __int32_t;
typedef unsigned int __uint32_t;
typedef long long __int64_t;
typedef unsigned long long __uint64_t;
typedef long __darwin_intptr_t;
typedef unsigned int __darwin_natural_t;
typedef int __darwin_ct_rune_t;
typedef union {
 char __mbstate8[128];
 long long _mbstateL;
} __mbstate_t;
typedef __mbstate_t __darwin_mbstate_t;
typedef long int __darwin_ptrdiff_t;
typedef long unsigned int __darwin_size_t;
typedef __builtin_va_list __darwin_va_list;
typedef int __darwin_wchar_t;
typedef __darwin_wchar_t __darwin_rune_t;
typedef int __darwin_wint_t;
typedef unsigned long __darwin_clock_t;
typedef __uint32_t __darwin_socklen_t;
typedef long __darwin_ssize_t;
typedef long __darwin_time_t;
typedef signed char int8_t;
typedef short int16_t;
typedef int int32_t;
typedef long long int64_t;

typedef unsigned char u_int8_t;
typedef unsigned short u_int16_t;
typedef unsigned int u_int32_t;
typedef unsigned long long u_int64_t;
typedef int64_t register_t;

typedef __darwin_intptr_t intptr_t;
typedef unsigned long uintptr_t;
typedef u_int64_t user_addr_t;
typedef u_int64_t user_size_t;
typedef int64_t user_ssize_t;
typedef int64_t user_long_t;
typedef u_int64_t user_ulong_t;
typedef int64_t user_time_t;
typedef int64_t user_off_t;
typedef u_int64_t syscall_arg_t;
typedef __int64_t __darwin_blkcnt_t;
typedef __int32_t __darwin_blksize_t;
typedef __int32_t __darwin_dev_t;
typedef unsigned int __darwin_fsblkcnt_t;
typedef unsigned int __darwin_fsfilcnt_t;
typedef __uint32_t __darwin_gid_t;
typedef __uint32_t __darwin_id_t;
typedef __uint64_t __darwin_ino64_t;
typedef __darwin_ino64_t __darwin_ino_t;
typedef __darwin_natural_t __darwin_mach_port_name_t;
typedef __darwin_mach_port_name_t __darwin_mach_port_t;
typedef __uint16_t __darwin_mode_t;
typedef __int64_t __darwin_off_t;
typedef __int32_t __darwin_pid_t;
typedef __uint32_t __darwin_sigset_t;
typedef __int32_t __darwin_suseconds_t;
typedef __uint32_t __darwin_uid_t;
typedef __uint32_t __darwin_useconds_t;
typedef unsigned char __darwin_uuid_t[16];
typedef char __darwin_uuid_string_t[37];
struct __darwin_pthread_handler_rec {
 void (*__routine)(void *);
 void *__arg;
 struct __darwin_pthread_handler_rec *__next;
};
struct _opaque_pthread_attr_t {
 long __sig;
 char __opaque[56];
};
struct _opaque_pthread_cond_t {
 long __sig;
 char __opaque[40];
};
struct _opaque_pthread_condattr_t {
 long __sig;
 char __opaque[8];
};
struct _opaque_pthread_mutex_t {
 long __sig;
 char __opaque[56];
};
struct _opaque_pthread_mutexattr_t {
 long __sig;
 char __opaque[8];
};
struct _opaque_pthread_once_t {
 long __sig;
 char __opaque[8];
};
struct _opaque_pthread_rwlock_t {
 long __sig;
 char __opaque[192];
};
struct _opaque_pthread_rwlockattr_t {
 long __sig;
 char __opaque[16];
};
struct _opaque_pthread_t {
 long __sig;
 struct __darwin_pthread_handler_rec *__cleanup_stack;
 char __opaque[8176];
};
typedef struct _opaque_pthread_attr_t __darwin_pthread_attr_t;
typedef struct _opaque_pthread_cond_t __darwin_pthread_cond_t;
typedef struct _opaque_pthread_condattr_t __darwin_pthread_condattr_t;
typedef unsigned long __darwin_pthread_key_t;
typedef struct _opaque_pthread_mutex_t __darwin_pthread_mutex_t;
typedef struct _opaque_pthread_mutexattr_t __darwin_pthread_mutexattr_t;
typedef struct _opaque_pthread_once_t __darwin_pthread_once_t;
typedef struct _opaque_pthread_rwlock_t __darwin_pthread_rwlock_t;
typedef struct _opaque_pthread_rwlockattr_t __darwin_pthread_rwlockattr_t;
typedef struct _opaque_pthread_t *__darwin_pthread_t;

static inline
__uint16_t
_OSSwapInt16(
 __uint16_t _data
 )
{
 return (__uint16_t)((_data << 8) | (_data >> 8));
}
static inline
__uint32_t
_OSSwapInt32(
 __uint32_t _data
 )
{
 return __builtin_bswap32(_data);
}
static inline
__uint64_t
_OSSwapInt64(
 __uint64_t _data
 )
{
 return __builtin_bswap64(_data);
}
typedef unsigned char u_char;
typedef unsigned short u_short;
typedef unsigned int u_int;

typedef unsigned long u_long;
typedef unsigned short ushort;
typedef unsigned int uint;
typedef u_int64_t u_quad_t;
typedef int64_t quad_t;
typedef quad_t * qaddr_t;
typedef char * caddr_t;

typedef int32_t daddr_t;
typedef __darwin_dev_t dev_t;

typedef u_int32_t fixpt_t;
typedef __darwin_blkcnt_t blkcnt_t;
typedef __darwin_blksize_t blksize_t;
typedef __darwin_gid_t gid_t;
typedef __uint32_t in_addr_t;
typedef __uint16_t in_port_t;
typedef __darwin_ino_t ino_t;
typedef __darwin_ino64_t ino64_t;
typedef __int32_t key_t;
typedef __darwin_mode_t mode_t;
typedef __uint16_t nlink_t;
typedef __darwin_id_t id_t;
typedef __darwin_pid_t pid_t;
typedef __darwin_off_t off_t;

typedef int32_t segsz_t;
typedef int32_t swblk_t;
typedef __darwin_uid_t uid_t;
typedef __darwin_clock_t clock_t;
typedef __darwin_size_t size_t;
typedef __darwin_ssize_t ssize_t;
typedef __darwin_time_t time_t;

typedef __darwin_useconds_t useconds_t;
typedef __darwin_suseconds_t suseconds_t;
typedef __darwin_size_t rsize_t;
typedef int errno_t;
typedef struct fd_set {
 __int32_t fds_bits[((((1024) % ((sizeof(__int32_t) * 8))) == 0) ? ((1024) / ((sizeof(__int32_t) * 8))) : (((1024) / ((sizeof(__int32_t) * 8))) + 1))];
} fd_set;
int __darwin_check_fd_set_overflow(int, const void *, int) __attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=14.0))) __attribute__((availability(tvos,introduced=14.0))) __attribute__((availability(watchos,introduced=7.0)));
inline __attribute__ ((__always_inline__)) int
__darwin_check_fd_set(int _a, const void *_b)
{
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunguarded-availability-new"
 if ((uintptr_t)&__darwin_check_fd_set_overflow != (uintptr_t) 0) {
  return __darwin_check_fd_set_overflow(_a, _b, 0);
 } else {
  return 1;
 }
#pragma clang diagnostic pop
}
inline __attribute__ ((__always_inline__)) int
__darwin_fd_isset(int _fd, const struct fd_set *_p)
{
 if (__darwin_check_fd_set(_fd, (const void *) _p)) {
  return _p->fds_bits[(unsigned long)_fd / (sizeof(__int32_t) * 8)] & ((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % (sizeof(__int32_t) * 8))));
 }
 return 0;
}
inline __attribute__ ((__always_inline__)) void
__darwin_fd_set(int _fd, struct fd_set *const _p)
{
 if (__darwin_check_fd_set(_fd, (const void *) _p)) {
  (_p->fds_bits[(unsigned long)_fd / (sizeof(__int32_t) * 8)] |= ((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % (sizeof(__int32_t) * 8)))));
 }
}
inline __attribute__ ((__always_inline__)) void
__darwin_fd_clr(int _fd, struct fd_set *const _p)
{
 if (__darwin_check_fd_set(_fd, (const void *) _p)) {
  (_p->fds_bits[(unsigned long)_fd / (sizeof(__int32_t) * 8)] &= ~((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % (sizeof(__int32_t) * 8)))));
 }
}
typedef __int32_t fd_mask;
typedef __darwin_pthread_attr_t pthread_attr_t;
typedef __darwin_pthread_cond_t pthread_cond_t;
typedef __darwin_pthread_condattr_t pthread_condattr_t;
typedef __darwin_pthread_mutex_t pthread_mutex_t;
typedef __darwin_pthread_mutexattr_t pthread_mutexattr_t;
typedef __darwin_pthread_once_t pthread_once_t;
typedef __darwin_pthread_rwlock_t pthread_rwlock_t;
typedef __darwin_pthread_rwlockattr_t pthread_rwlockattr_t;
typedef __darwin_pthread_t pthread_t;
typedef __darwin_pthread_key_t pthread_key_t;
typedef __darwin_fsblkcnt_t fsblkcnt_t;
typedef __darwin_fsfilcnt_t fsfilcnt_t;
struct timespec
{
 __darwin_time_t tv_sec;
 long tv_nsec;
};
struct ostat {
 __uint16_t st_dev;
 ino_t st_ino;
 mode_t st_mode;
 nlink_t st_nlink;
 __uint16_t st_uid;
 __uint16_t st_gid;
 __uint16_t st_rdev;
 __int32_t st_size;
 struct timespec st_atimespec;
 struct timespec st_mtimespec;
 struct timespec st_ctimespec;
 __int32_t st_blksize;
 __int32_t st_blocks;
 __uint32_t st_flags;
 __uint32_t st_gen;
};
struct stat { dev_t st_dev; mode_t st_mode; nlink_t st_nlink; __darwin_ino64_t st_ino; uid_t st_uid; gid_t st_gid; dev_t st_rdev; struct timespec st_atimespec; struct timespec st_mtimespec; struct timespec st_ctimespec; struct timespec st_birthtimespec; off_t st_size; blkcnt_t st_blocks; blksize_t st_blksize; __uint32_t st_flags; __uint32_t st_gen; __int32_t st_lspare; __int64_t st_qspare[2]; };
struct stat64 { dev_t st_dev; mode_t st_mode; nlink_t st_nlink; __darwin_ino64_t st_ino; uid_t st_uid; gid_t st_gid; dev_t st_rdev; struct timespec st_atimespec; struct timespec st_mtimespec; struct timespec st_ctimespec; struct timespec st_birthtimespec; off_t st_size; blkcnt_t st_blocks; blksize_t st_blksize; __uint32_t st_flags; __uint32_t st_gen; __int32_t st_lspare; __int64_t st_qspare[2]; };
int chmod(const char *, mode_t) __asm("_" "chmod" );
int fchmod(int, mode_t) __asm("_" "fchmod" );
int fstat(int, struct stat *) __asm("_" "fstat" "$INODE64");
int lstat(const char *, struct stat *) __asm("_" "lstat" "$INODE64");
int mkdir(const char *, mode_t);
int mkfifo(const char *, mode_t);
int stat(const char *, struct stat *) __asm("_" "stat" "$INODE64");
int mknod(const char *, mode_t, dev_t);
mode_t umask(mode_t);
int fchmodat(int, const char *, mode_t, int) __attribute__((availability(macosx,introduced=10.10)));
int fstatat(int, const char *, struct stat *, int) __asm("_" "fstatat" "$INODE64") __attribute__((availability(macosx,introduced=10.10)));
int mkdirat(int, const char *, mode_t) __attribute__((availability(macosx,introduced=10.10)));
int mkfifoat(int, const char *, mode_t) __attribute__((availability(macos,introduced=13.0))) __attribute__((availability(ios,introduced=16.0))) __attribute__((availability(tvos,introduced=16.0))) __attribute__((availability(watchos,introduced=9.0)));
int mknodat(int, const char *, mode_t, dev_t) __attribute__((availability(macos,introduced=13.0))) __attribute__((availability(ios,introduced=16.0))) __attribute__((availability(tvos,introduced=16.0))) __attribute__((availability(watchos,introduced=9.0)));
int futimens(int __fd, const struct timespec __times[2]) __attribute__((availability(macos,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int utimensat(int __fd, const char *__path, const struct timespec __times[2],
    int __flag) __attribute__((availability(macos,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int fchflagsat(int, const char *, __uint32_t, int) __attribute__((availability(macos,introduced=27.0))) __attribute__((availability(ios,introduced=27.0))) __attribute__((availability(tvos,introduced=27.0))) __attribute__((availability(watchos,introduced=27.0)));
mode_t getumask(void) __attribute__((availability(macos,introduced=27.0))) __attribute__((availability(ios,introduced=27.0))) __attribute__((availability(tvos,introduced=27.0))) __attribute__((availability(watchos,introduced=27.0)));
struct _filesec;
typedef struct _filesec *filesec_t;
int chflags(const char *, __uint32_t);
int chmodx_np(const char *, filesec_t);
int fchflags(int, __uint32_t);
int fchmodx_np(int, filesec_t);
int fstatx_np(int, struct stat *, filesec_t) __asm("_" "fstatx_np" "$INODE64");
int lchflags(const char *, __uint32_t) __attribute__((availability(macosx,introduced=10.5)));
int lchmod(const char *, mode_t) __attribute__((availability(macosx,introduced=10.5)));
int lstatx_np(const char *, struct stat *, filesec_t) __asm("_" "lstatx_np" "$INODE64");
int mkdirx_np(const char *, filesec_t);
int mkfifox_np(const char *, filesec_t);
int statx_np(const char *, struct stat *, filesec_t) __asm("_" "statx_np" "$INODE64");
int umaskx_np(filesec_t) __attribute__((availability(macosx,introduced=10.4,deprecated=10.6)));
int fstatx64_np(int, struct stat64 *, filesec_t) __attribute__((availability(macosx,introduced=10.5,deprecated=10.6)));
int lstatx64_np(const char *, struct stat64 *, filesec_t) __attribute__((availability(macosx,introduced=10.5,deprecated=10.6)));
int statx64_np(const char *, struct stat64 *, filesec_t) __attribute__((availability(macosx,introduced=10.5,deprecated=10.6)));
int fstat64(int, struct stat64 *) __attribute__((availability(macosx,introduced=10.5,deprecated=10.6)));
int lstat64(const char *, struct stat64 *) __attribute__((availability(macosx,introduced=10.5,deprecated=10.6)));
int stat64(const char *, struct stat64 *) __attribute__((availability(macosx,introduced=10.5,deprecated=10.6)));
struct flock {
 off_t l_start;
 off_t l_len;
 pid_t l_pid;
 short l_type;
 short l_whence;
};
struct flocktimeout {
 struct flock fl;
 struct timespec timeout;
};
struct radvisory {
 off_t ra_offset;
 int ra_count;
};
struct radvisoryv {
 unsigned int rav_flags;
 unsigned int rav_count;
 struct radvisory *rav_ranges;
};
typedef struct fsignatures {
 off_t fs_file_start;
 void *fs_blob_start;
 size_t fs_blob_size;
 size_t fs_fsignatures_size;
 char fs_cdhash[20];
 int fs_hash_type;
} fsignatures_t;
typedef struct fsupplement {
 off_t fs_file_start;
 off_t fs_blob_start;
 size_t fs_blob_size;
 int fs_orig_fd;
} fsupplement_t;
typedef struct fchecklv {
 off_t lv_file_start;
 size_t lv_error_message_size;
 void *lv_error_message;
} fchecklv_t;
typedef struct fgetsigsinfo {
 off_t fg_file_start;
 int fg_info_request;
 int fg_sig_is_platform;
} fgetsigsinfo_t;
typedef struct fstore {
 unsigned int fst_flags;
 int fst_posmode;
 off_t fst_offset;
 off_t fst_length;
 off_t fst_bytesalloc;
} fstore_t;
typedef struct fpunchhole {
 unsigned int fp_flags;
 unsigned int reserved;
 off_t fp_offset;
 off_t fp_length;
} fpunchhole_t;
typedef struct ftrimactivefile {
 off_t fta_offset;
 off_t fta_length;
} ftrimactivefile_t;
typedef struct fspecread {
 unsigned int fsr_flags;
 unsigned int reserved;
 off_t fsr_offset;
 off_t fsr_length;
} fspecread_t;
typedef struct fattributiontag {
 unsigned int ft_flags;
 unsigned long long ft_hash;
 char ft_attribution_name[255];
} fattributiontag_t;
#pragma pack(4)
struct log2phys {
 unsigned int l2p_flags;
 off_t l2p_contigbytes;
 off_t l2p_devoffset;
};
#pragma pack()
typedef enum {
 FILESEC_OWNER = 1,
 FILESEC_GROUP = 2,
 FILESEC_UUID = 3,
 FILESEC_MODE = 4,
 FILESEC_ACL = 5,
 FILESEC_GRPUUID = 6,
 FILESEC_ACL_RAW = 100,
 FILESEC_ACL_ALLOCSIZE = 101
} filesec_property_t;
int open(const char *, int, ...) __asm("_" "open" );
int openat(int, const char *, int, ...) __asm("_" "openat" ) __attribute__((availability(macosx,introduced=10.10)));
int creat(const char *, mode_t) __asm("_" "creat" );
int fcntl(int, int, ...) __asm("_" "fcntl" );
int openx_np(const char *, int, filesec_t);
int open_dprotected_np( const char *, int, int, int, ...);
int openat_dprotected_np( int, const char *, int, int, int, ...);
int openat_authenticated_np(int, const char *, int, int);
int flock(int, int);
filesec_t filesec_init(void);
filesec_t filesec_dup(filesec_t);
void filesec_free(filesec_t);
int filesec_get_property(filesec_t, filesec_property_t, void *);
int filesec_query_property(filesec_t, filesec_property_t, int *);
int filesec_set_property(filesec_t, filesec_property_t, const void *);
int filesec_unset_property(filesec_t, filesec_property_t) __attribute__((availability(macosx,introduced=10.6)));
typedef int __darwin_nl_item;
typedef int __darwin_wctrans_t;
typedef __uint32_t __darwin_wctype_t;
#pragma pack(4)
#pragma pack()
struct dirent { __uint64_t d_ino; __uint64_t d_seekoff; __uint16_t d_reclen; __uint16_t d_namlen; __uint8_t d_type; char d_name[1024]; };


struct _telldir;
typedef struct {
 int __dd_fd;
 size_t __dd_loc;
 size_t __dd_size;
 char * __dd_buf;
 int __dd_len;
 long __dd_seek;
 __attribute__((__unused__)) long __padding;
 int __dd_flags;
 __darwin_pthread_mutex_t __dd_lock;
 struct _telldir *__dd_td;
} DIR;
int closedir(DIR *) __asm("_" "closedir" );
DIR *opendir(const char *) __asm("_" "opendir" "$INODE64" );
struct dirent *readdir(DIR *) __asm("_" "readdir" "$INODE64");
__attribute__((__deprecated__("This function cannot be used safely as it does not take into account the variability of {NAME_MAX}.  It is highly recommended that you use readdir(3) instead.")))
int readdir_r(DIR *, struct dirent *, struct dirent **) __asm("_" "readdir_r" "$INODE64");
void rewinddir(DIR *) __asm("_" "rewinddir" "$INODE64" );
void seekdir(DIR *, long) __asm("_" "seekdir" "$INODE64" );
long telldir(DIR *) __asm("_" "telldir" "$INODE64" );
__attribute__((availability(macosx,introduced=10.10)))
DIR *fdopendir(int) __asm("_" "fdopendir" "$INODE64" );
int alphasort(const struct dirent **, const struct dirent **) __asm("_" "alphasort" "$INODE64");
int dirfd(DIR *dirp) __attribute__((availability(macosx,introduced=10.8)));
int scandir(const char *, struct dirent ***,
    int (*)(const struct dirent *), int (*)(const struct dirent **, const struct dirent **)) __asm("_" "scandir" "$INODE64");
int scandir_b(const char *, struct dirent ***,
    int (^)(const struct dirent *) __attribute__((__noescape__)),
    int (^)(const struct dirent **, const struct dirent **) __attribute__((__noescape__)))
    __asm("_" "scandir_b" "$INODE64") __attribute__((availability(macosx,introduced=10.6)));
int fdclosedir(DIR *)
 __attribute__((availability(macos,introduced=26.4))) __attribute__((availability(ios,introduced=26.4))) __attribute__((availability(watchos,introduced=26.4))) __attribute__((availability(tvos,introduced=26.4))) __attribute__((availability(visionos,introduced=26.4)));
int fdscandir(int, struct dirent ***,
     int (*)(const struct dirent *), int (*)(const struct dirent **,
     const struct dirent **))
 __asm("_" "fdscandir" "$INODE64")
 __attribute__((availability(macos,introduced=26.4))) __attribute__((availability(ios,introduced=26.4))) __attribute__((availability(watchos,introduced=26.4))) __attribute__((availability(tvos,introduced=26.4))) __attribute__((availability(visionos,introduced=26.4)));
int fdscandir_b(int, struct dirent ***,
     int (^)(const struct dirent *) __attribute__((__noescape__)),
     int (^)(const struct dirent **, const struct dirent **) __attribute__((__noescape__)))
 __asm("_" "fdscandir_b" "$INODE64")
 __attribute__((availability(macos,introduced=26.4))) __attribute__((availability(ios,introduced=26.4))) __attribute__((availability(watchos,introduced=26.4))) __attribute__((availability(tvos,introduced=26.4))) __attribute__((availability(visionos,introduced=26.4)));
int scandirat(int, const char *, struct dirent ***,
     int (*)(const struct dirent *), int (*)(const struct dirent **,
     const struct dirent **))
 __asm("_" "scandirat" "$INODE64")
 __attribute__((availability(macos,introduced=26.4))) __attribute__((availability(ios,introduced=26.4))) __attribute__((availability(watchos,introduced=26.4))) __attribute__((availability(tvos,introduced=26.4))) __attribute__((availability(visionos,introduced=26.4)));
int scandirat_b(int, const char *, struct dirent ***,
     int (^)(const struct dirent *) __attribute__((__noescape__)),
     int (^)(const struct dirent **, const struct dirent **) __attribute__((__noescape__)))
 __asm("_" "scandirat_b" "$INODE64")
 __attribute__((availability(macos,introduced=26.4))) __attribute__((availability(ios,introduced=26.4))) __attribute__((availability(watchos,introduced=26.4))) __attribute__((availability(tvos,introduced=26.4))) __attribute__((availability(visionos,introduced=26.4)));
int getdirentries(int, char *, int __nbytes, long *)
      __asm("_getdirentries_is_not_available_when_64_bit_inodes_are_in_effect")
;
DIR *__opendir2(const char *, int) __asm("_" "__opendir2" "$INODE64" );
typedef __darwin_va_list va_list;

int renameat(int, const char *, int, const char *) __attribute__((availability(macosx,introduced=10.10)));
int renamex_np(const char *, const char *, unsigned int) __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int renameatx_np(int, const char *, int, const char *, unsigned int) __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int printf(const char * restrict, ...) __attribute__((__format__ (__printf__, 1, 2)));
typedef __darwin_off_t fpos_t;
struct __sbuf {
 unsigned char * _base;
 int _size;
};
struct __sFILEX;
typedef struct __sFILE {
 unsigned char * _p;
 int _r;
 int _w;
 short _flags;
 short _file;
 struct __sbuf _bf;
 int _lbfsize;
 void *_cookie;
 int (* _Nullable _close)(void *);
 int (* _Nullable _read) (void *, char *, int __n);
 fpos_t (* _Nullable _seek) (void *, fpos_t, int);
 int (* _Nullable _write)(void *, const char *, int __n);
 struct __sbuf _ub;
 struct __sFILEX *_extra;
 int _ur;
 unsigned char _ubuf[3];
 unsigned char _nbuf[1];
 struct __sbuf _lb;
 int _blksize;
 fpos_t _offset;
} FILE;
extern FILE *__stdinp __attribute__((__swift_attr__("nonisolated(unsafe)")));
extern FILE *__stdoutp __attribute__((__swift_attr__("nonisolated(unsafe)")));
extern FILE *__stderrp __attribute__((__swift_attr__("nonisolated(unsafe)")));
void clearerr(FILE *);
int fclose(FILE *);
int feof(FILE *);
int ferror(FILE *);
int fflush(FILE *);
int fgetc(FILE *);
int fgetpos(FILE * restrict, fpos_t *);
char * fgets(char * restrict , int __size, FILE *);
FILE *fopen(const char * restrict __filename, const char * restrict __mode) __asm("_" "fopen" );
int fprintf(FILE * restrict, const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3)));
int fputc(int, FILE *);
int fputs(const char * restrict, FILE * restrict) __asm("_" "fputs" );
size_t fread(void * restrict __ptr, size_t __size, size_t __nitems, FILE * restrict __stream);
FILE *freopen(const char * restrict, const char * restrict,
     FILE * restrict) __asm("_" "freopen" );
int fscanf(FILE * restrict, const char * restrict, ...) __attribute__((__format__ (__scanf__, 2, 3)));
int fseek(FILE *, long, int);
int fsetpos(FILE *, const fpos_t *);
long ftell(FILE *);
size_t fwrite(const void * restrict __ptr, size_t __size, size_t __nitems, FILE * restrict __stream) __asm("_" "fwrite" );
int getc(FILE *);
int getchar(void);
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of gets(3), it is highly recommended that you use fgets(3) instead.")))
char * gets(char *) ;
void perror(const char *) __attribute__((__cold__));
int putc(int, FILE *);
int putchar(int);
int puts(const char *);
int remove(const char *);
int rename (const char *__old, const char *__new);
void rewind(FILE *);
int scanf(const char * restrict, ...) __attribute__((__format__ (__scanf__, 1, 2)));
void setbuf(FILE * restrict, char * restrict );
int setvbuf(FILE * restrict, char * restrict , int, size_t __size);
__attribute__((__availability__(swift, unavailable, message="Use snprintf instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.")))
int sprintf(char * restrict , const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3))) ;
int sscanf(const char * restrict, const char * restrict, ...) __attribute__((__format__ (__scanf__, 2, 3)));
FILE *tmpfile(void);
__attribute__((__availability__(swift, unavailable, message="Use mkstemp(3) instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tmpnam(3), it is highly recommended that you use mkstemp(3) instead.")))
char * tmpnam(char *);
int ungetc(int, FILE *);
int vfprintf(FILE * restrict, const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0)));
int vprintf(const char * restrict, va_list) __attribute__((__format__ (__printf__, 1, 0)));
__attribute__((__availability__(swift, unavailable, message="Use vsnprintf instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use vsnprintf(3) instead.")))
int vsprintf(char * restrict , const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0))) ;
char * ctermid(char *);
FILE *fdopen(int, const char *) __asm("_" "fdopen" );
int fileno(FILE *);
int pclose(FILE *) __attribute__((__availability__(swift, unavailable, message="Use posix_spawn APIs or NSTask instead. (On iOS, process spawning is unavailable.)")));
FILE *popen(const char *, const char *) __asm("_" "popen" ) __attribute__((__availability__(swift, unavailable, message="Use posix_spawn APIs or NSTask instead. (On iOS, process spawning is unavailable.)")));
int __srget(FILE *);
int __svfscanf(FILE *, const char *, va_list) __attribute__((__format__ (__scanf__, 2, 0)));
int __swbuf(int, FILE *);
inline __attribute__ ((__always_inline__)) int __sputc(int _c, FILE *_p) {
 if (--_p->_w >= 0 || (_p->_w >= _p->_lbfsize && (char)_c != '\n'))
  return (*_p->_p++ = _c);
 else
  return (__swbuf(_c, _p));
}
void flockfile(FILE *);
int ftrylockfile(FILE *);
void funlockfile(FILE *);
int getc_unlocked(FILE *);
int getchar_unlocked(void);
int putc_unlocked(int, FILE *);
int putchar_unlocked(int);
int getw(FILE *);
int putw(int, FILE *);
__attribute__((__availability__(swift, unavailable, message="Use mkstemp(3) instead.")))
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead.")))
char * tempnam(const char *__dir, const char *__prefix) __asm("_" "tempnam" );
int fseeko(FILE * __stream, off_t __offset, int __whence);
off_t ftello(FILE * __stream);
int snprintf(char * restrict __str, size_t __size, const char * restrict __format, ...) __attribute__((__format__ (__printf__, 3, 4)));
int vfscanf(FILE * restrict __stream, const char * restrict __format, va_list) __attribute__((__format__ (__scanf__, 2, 0)));
int vscanf(const char * restrict __format, va_list) __attribute__((__format__ (__scanf__, 1, 0)));
int vsnprintf(char * restrict __str, size_t __size, const char * restrict __format, va_list) __attribute__((__format__ (__printf__, 3, 0)));
int vsscanf(const char * restrict __str, const char * restrict __format, va_list) __attribute__((__format__ (__scanf__, 2, 0)));
int dprintf(int, const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3))) __attribute__((availability(macosx,introduced=10.7)));
int vdprintf(int, const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0))) __attribute__((availability(macosx,introduced=10.7)));
ssize_t getdelim(char * *restrict __linep, size_t * restrict __linecapp, int __delimiter, FILE * restrict __stream) __attribute__((availability(macosx,introduced=10.7)));
ssize_t getline(char * *restrict __linep, size_t * restrict __linecapp, FILE * restrict __stream) __attribute__((availability(macosx,introduced=10.7)));
FILE *fmemopen(void * restrict __buf , size_t __size, const char * restrict __mode) __attribute__((availability(macos,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
FILE *open_memstream(char * *__bufp, size_t *__sizep) __attribute__((availability(macos,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
extern const int sys_nerr;
extern const char *const sys_errlist[];
int asprintf(char * *restrict, const char * restrict, ...) __attribute__((__format__ (__printf__, 2, 3)));
char * ctermid_r(char *);
char * fgetln(FILE *, size_t *__len);
const char *fmtcheck(const char *, const char *) __attribute__((format_arg(2)));
int fpurge(FILE *);
void setbuffer(FILE *, char *, int __size);
int setlinebuf(FILE *);
int vasprintf(char * *restrict, const char * restrict, va_list) __attribute__((__format__ (__printf__, 2, 0)));
FILE *funopen(const void *,
     int (* _Nullable)(void *, char *, int __n),
     int (* _Nullable)(void *, const char *, int __n),
     fpos_t (* _Nullable)(void *, fpos_t, int),
     int (* _Nullable)(void *));
extern int __snprintf_chk (char * restrict , size_t __maxlen, int, size_t,
     const char * restrict, ...);
extern int __vsnprintf_chk (char * restrict , size_t __maxlen, int, size_t,
     const char * restrict, va_list);
extern int __sprintf_chk (char * restrict , int, size_t,
     const char * restrict, ...);
extern int __vsprintf_chk (char * restrict , int, size_t,
     const char * restrict, va_list);
typedef enum {
 P_ALL,
 P_PID,
 P_PGID
} idtype_t;
typedef int sig_atomic_t;
struct __darwin_i386_thread_state
{
    unsigned int __eax;
    unsigned int __ebx;
    unsigned int __ecx;
    unsigned int __edx;
    unsigned int __edi;
    unsigned int __esi;
    unsigned int __ebp;
    unsigned int __esp;
    unsigned int __ss;
    unsigned int __eflags;
    unsigned int __eip;
    unsigned int __cs;
    unsigned int __ds;
    unsigned int __es;
    unsigned int __fs;
    unsigned int __gs;
};
struct __darwin_fp_control
{
    unsigned short __invalid :1,
        __denorm :1,
    __zdiv :1,
    __ovrfl :1,
    __undfl :1,
    __precis :1,
      :2,
    __pc :2,
    __rc :2,
             :1,
      :3;
};
typedef struct __darwin_fp_control __darwin_fp_control_t;
struct __darwin_fp_status
{
    unsigned short __invalid :1,
        __denorm :1,
    __zdiv :1,
    __ovrfl :1,
    __undfl :1,
    __precis :1,
    __stkflt :1,
    __errsumm :1,
    __c0 :1,
    __c1 :1,
    __c2 :1,
    __tos :3,
    __c3 :1,
    __busy :1;
};
typedef struct __darwin_fp_status __darwin_fp_status_t;
struct __darwin_mmst_reg
{
 char __mmst_reg[10];
 char __mmst_rsrv[6];
};
struct __darwin_xmm_reg
{
 char __xmm_reg[16];
};
struct __darwin_ymm_reg
{
 char __ymm_reg[32];
};
struct __darwin_zmm_reg
{
 char __zmm_reg[64];
};
struct __darwin_opmask_reg
{
 char __opmask_reg[8];
};
struct __darwin_i386_float_state
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 char __fpu_rsrv4[14*16];
 int __fpu_reserved1;
};
struct __darwin_i386_avx_state
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 char __fpu_rsrv4[14*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
};
struct __darwin_i386_avx512_state
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 char __fpu_rsrv4[14*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
 struct __darwin_opmask_reg __fpu_k0;
 struct __darwin_opmask_reg __fpu_k1;
 struct __darwin_opmask_reg __fpu_k2;
 struct __darwin_opmask_reg __fpu_k3;
 struct __darwin_opmask_reg __fpu_k4;
 struct __darwin_opmask_reg __fpu_k5;
 struct __darwin_opmask_reg __fpu_k6;
 struct __darwin_opmask_reg __fpu_k7;
 struct __darwin_ymm_reg __fpu_zmmh0;
 struct __darwin_ymm_reg __fpu_zmmh1;
 struct __darwin_ymm_reg __fpu_zmmh2;
 struct __darwin_ymm_reg __fpu_zmmh3;
 struct __darwin_ymm_reg __fpu_zmmh4;
 struct __darwin_ymm_reg __fpu_zmmh5;
 struct __darwin_ymm_reg __fpu_zmmh6;
 struct __darwin_ymm_reg __fpu_zmmh7;
};
struct __darwin_i386_exception_state
{
 __uint16_t __trapno;
 __uint16_t __cpu;
 __uint32_t __err;
 __uint32_t __faultvaddr;
};
struct __darwin_x86_debug_state32
{
 unsigned int __dr0;
 unsigned int __dr1;
 unsigned int __dr2;
 unsigned int __dr3;
 unsigned int __dr4;
 unsigned int __dr5;
 unsigned int __dr6;
 unsigned int __dr7;
};
struct __x86_instruction_state
{
        int __insn_stream_valid_bytes;
        int __insn_offset;
 int __out_of_synch;
        __uint8_t __insn_bytes[(2448 - 64 - 4)];
 __uint8_t __insn_cacheline[64];
};
struct __last_branch_record
{
 __uint64_t __from_ip;
 __uint64_t __to_ip;
 __uint32_t __mispredict : 1,
   __tsx_abort : 1,
   __in_tsx : 1,
   __cycle_count: 16,
   __reserved : 13;
};
struct __last_branch_state
{
        int __lbr_count;
 __uint32_t __lbr_supported_tsx : 1,
     __lbr_supported_cycle_count : 1,
     __reserved : 30;
 struct __last_branch_record __lbrs[32];
};
struct __x86_pagein_state
{
 int __pagein_error;
};
struct __darwin_x86_thread_state64
{
 __uint64_t __rax;
 __uint64_t __rbx;
 __uint64_t __rcx;
 __uint64_t __rdx;
 __uint64_t __rdi;
 __uint64_t __rsi;
 __uint64_t __rbp;
 __uint64_t __rsp;
 __uint64_t __r8;
 __uint64_t __r9;
 __uint64_t __r10;
 __uint64_t __r11;
 __uint64_t __r12;
 __uint64_t __r13;
 __uint64_t __r14;
 __uint64_t __r15;
 __uint64_t __rip;
 __uint64_t __rflags;
 __uint64_t __cs;
 __uint64_t __fs;
 __uint64_t __gs;
};
struct __darwin_x86_thread_full_state64
{
 struct __darwin_x86_thread_state64 __ss64;
 __uint64_t __ds;
 __uint64_t __es;
 __uint64_t __ss;
 __uint64_t __gsbase;
};
struct __darwin_x86_float_state64
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 struct __darwin_xmm_reg __fpu_xmm8;
 struct __darwin_xmm_reg __fpu_xmm9;
 struct __darwin_xmm_reg __fpu_xmm10;
 struct __darwin_xmm_reg __fpu_xmm11;
 struct __darwin_xmm_reg __fpu_xmm12;
 struct __darwin_xmm_reg __fpu_xmm13;
 struct __darwin_xmm_reg __fpu_xmm14;
 struct __darwin_xmm_reg __fpu_xmm15;
 char __fpu_rsrv4[6*16];
 int __fpu_reserved1;
};
struct __darwin_x86_avx_state64
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 struct __darwin_xmm_reg __fpu_xmm8;
 struct __darwin_xmm_reg __fpu_xmm9;
 struct __darwin_xmm_reg __fpu_xmm10;
 struct __darwin_xmm_reg __fpu_xmm11;
 struct __darwin_xmm_reg __fpu_xmm12;
 struct __darwin_xmm_reg __fpu_xmm13;
 struct __darwin_xmm_reg __fpu_xmm14;
 struct __darwin_xmm_reg __fpu_xmm15;
 char __fpu_rsrv4[6*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
 struct __darwin_xmm_reg __fpu_ymmh8;
 struct __darwin_xmm_reg __fpu_ymmh9;
 struct __darwin_xmm_reg __fpu_ymmh10;
 struct __darwin_xmm_reg __fpu_ymmh11;
 struct __darwin_xmm_reg __fpu_ymmh12;
 struct __darwin_xmm_reg __fpu_ymmh13;
 struct __darwin_xmm_reg __fpu_ymmh14;
 struct __darwin_xmm_reg __fpu_ymmh15;
};
struct __darwin_x86_avx512_state64
{
 int __fpu_reserved[2];
 struct __darwin_fp_control __fpu_fcw;
 struct __darwin_fp_status __fpu_fsw;
 __uint8_t __fpu_ftw;
 __uint8_t __fpu_rsrv1;
 __uint16_t __fpu_fop;
 __uint32_t __fpu_ip;
 __uint16_t __fpu_cs;
 __uint16_t __fpu_rsrv2;
 __uint32_t __fpu_dp;
 __uint16_t __fpu_ds;
 __uint16_t __fpu_rsrv3;
 __uint32_t __fpu_mxcsr;
 __uint32_t __fpu_mxcsrmask;
 struct __darwin_mmst_reg __fpu_stmm0;
 struct __darwin_mmst_reg __fpu_stmm1;
 struct __darwin_mmst_reg __fpu_stmm2;
 struct __darwin_mmst_reg __fpu_stmm3;
 struct __darwin_mmst_reg __fpu_stmm4;
 struct __darwin_mmst_reg __fpu_stmm5;
 struct __darwin_mmst_reg __fpu_stmm6;
 struct __darwin_mmst_reg __fpu_stmm7;
 struct __darwin_xmm_reg __fpu_xmm0;
 struct __darwin_xmm_reg __fpu_xmm1;
 struct __darwin_xmm_reg __fpu_xmm2;
 struct __darwin_xmm_reg __fpu_xmm3;
 struct __darwin_xmm_reg __fpu_xmm4;
 struct __darwin_xmm_reg __fpu_xmm5;
 struct __darwin_xmm_reg __fpu_xmm6;
 struct __darwin_xmm_reg __fpu_xmm7;
 struct __darwin_xmm_reg __fpu_xmm8;
 struct __darwin_xmm_reg __fpu_xmm9;
 struct __darwin_xmm_reg __fpu_xmm10;
 struct __darwin_xmm_reg __fpu_xmm11;
 struct __darwin_xmm_reg __fpu_xmm12;
 struct __darwin_xmm_reg __fpu_xmm13;
 struct __darwin_xmm_reg __fpu_xmm14;
 struct __darwin_xmm_reg __fpu_xmm15;
 char __fpu_rsrv4[6*16];
 int __fpu_reserved1;
 char __avx_reserved1[64];
 struct __darwin_xmm_reg __fpu_ymmh0;
 struct __darwin_xmm_reg __fpu_ymmh1;
 struct __darwin_xmm_reg __fpu_ymmh2;
 struct __darwin_xmm_reg __fpu_ymmh3;
 struct __darwin_xmm_reg __fpu_ymmh4;
 struct __darwin_xmm_reg __fpu_ymmh5;
 struct __darwin_xmm_reg __fpu_ymmh6;
 struct __darwin_xmm_reg __fpu_ymmh7;
 struct __darwin_xmm_reg __fpu_ymmh8;
 struct __darwin_xmm_reg __fpu_ymmh9;
 struct __darwin_xmm_reg __fpu_ymmh10;
 struct __darwin_xmm_reg __fpu_ymmh11;
 struct __darwin_xmm_reg __fpu_ymmh12;
 struct __darwin_xmm_reg __fpu_ymmh13;
 struct __darwin_xmm_reg __fpu_ymmh14;
 struct __darwin_xmm_reg __fpu_ymmh15;
 struct __darwin_opmask_reg __fpu_k0;
 struct __darwin_opmask_reg __fpu_k1;
 struct __darwin_opmask_reg __fpu_k2;
 struct __darwin_opmask_reg __fpu_k3;
 struct __darwin_opmask_reg __fpu_k4;
 struct __darwin_opmask_reg __fpu_k5;
 struct __darwin_opmask_reg __fpu_k6;
 struct __darwin_opmask_reg __fpu_k7;
 struct __darwin_ymm_reg __fpu_zmmh0;
 struct __darwin_ymm_reg __fpu_zmmh1;
 struct __darwin_ymm_reg __fpu_zmmh2;
 struct __darwin_ymm_reg __fpu_zmmh3;
 struct __darwin_ymm_reg __fpu_zmmh4;
 struct __darwin_ymm_reg __fpu_zmmh5;
 struct __darwin_ymm_reg __fpu_zmmh6;
 struct __darwin_ymm_reg __fpu_zmmh7;
 struct __darwin_ymm_reg __fpu_zmmh8;
 struct __darwin_ymm_reg __fpu_zmmh9;
 struct __darwin_ymm_reg __fpu_zmmh10;
 struct __darwin_ymm_reg __fpu_zmmh11;
 struct __darwin_ymm_reg __fpu_zmmh12;
 struct __darwin_ymm_reg __fpu_zmmh13;
 struct __darwin_ymm_reg __fpu_zmmh14;
 struct __darwin_ymm_reg __fpu_zmmh15;
 struct __darwin_zmm_reg __fpu_zmm16;
 struct __darwin_zmm_reg __fpu_zmm17;
 struct __darwin_zmm_reg __fpu_zmm18;
 struct __darwin_zmm_reg __fpu_zmm19;
 struct __darwin_zmm_reg __fpu_zmm20;
 struct __darwin_zmm_reg __fpu_zmm21;
 struct __darwin_zmm_reg __fpu_zmm22;
 struct __darwin_zmm_reg __fpu_zmm23;
 struct __darwin_zmm_reg __fpu_zmm24;
 struct __darwin_zmm_reg __fpu_zmm25;
 struct __darwin_zmm_reg __fpu_zmm26;
 struct __darwin_zmm_reg __fpu_zmm27;
 struct __darwin_zmm_reg __fpu_zmm28;
 struct __darwin_zmm_reg __fpu_zmm29;
 struct __darwin_zmm_reg __fpu_zmm30;
 struct __darwin_zmm_reg __fpu_zmm31;
};
struct __darwin_x86_exception_state64
{
    __uint16_t __trapno;
    __uint16_t __cpu;
    __uint32_t __err;
    __uint64_t __faultvaddr;
};
struct __darwin_x86_debug_state64
{
 __uint64_t __dr0;
 __uint64_t __dr1;
 __uint64_t __dr2;
 __uint64_t __dr3;
 __uint64_t __dr4;
 __uint64_t __dr5;
 __uint64_t __dr6;
 __uint64_t __dr7;
};
struct __darwin_x86_cpmu_state64
{
 __uint64_t __ctrs[16];
};
struct __darwin_mcontext32
{
 struct __darwin_i386_exception_state __es;
 struct __darwin_i386_thread_state __ss;
 struct __darwin_i386_float_state __fs;
};
struct __darwin_mcontext_avx32
{
 struct __darwin_i386_exception_state __es;
 struct __darwin_i386_thread_state __ss;
 struct __darwin_i386_avx_state __fs;
};
struct __darwin_mcontext_avx512_32
{
 struct __darwin_i386_exception_state __es;
 struct __darwin_i386_thread_state __ss;
 struct __darwin_i386_avx512_state __fs;
};
struct __darwin_mcontext64
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_state64 __ss;
 struct __darwin_x86_float_state64 __fs;
};
struct __darwin_mcontext64_full
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_full_state64 __ss;
 struct __darwin_x86_float_state64 __fs;
};
struct __darwin_mcontext_avx64
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_state64 __ss;
 struct __darwin_x86_avx_state64 __fs;
};
struct __darwin_mcontext_avx64_full
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_full_state64 __ss;
 struct __darwin_x86_avx_state64 __fs;
};
struct __darwin_mcontext_avx512_64
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_state64 __ss;
 struct __darwin_x86_avx512_state64 __fs;
};
struct __darwin_mcontext_avx512_64_full
{
 struct __darwin_x86_exception_state64 __es;
 struct __darwin_x86_thread_full_state64 __ss;
 struct __darwin_x86_avx512_state64 __fs;
};
typedef struct __darwin_mcontext64 *mcontext_t;
struct __darwin_sigaltstack
{
 void *ss_sp;
 __darwin_size_t ss_size;
 int ss_flags;
};
typedef struct __darwin_sigaltstack stack_t;
struct __darwin_ucontext
{
 int uc_onstack;
 __darwin_sigset_t uc_sigmask;
 struct __darwin_sigaltstack uc_stack;
 struct __darwin_ucontext *uc_link;
 __darwin_size_t uc_mcsize;
 struct __darwin_mcontext64 *uc_mcontext;
};
typedef struct __darwin_ucontext ucontext_t;
typedef __darwin_sigset_t sigset_t;
union sigval {
 int sival_int;
 void *sival_ptr;
};
struct sigevent {
 int sigev_notify;
 int sigev_signo;
 union sigval sigev_value;
 void (*sigev_notify_function)(union sigval);
 pthread_attr_t *sigev_notify_attributes;
};
typedef struct __siginfo {
 int si_signo;
 int si_errno;
 int si_code;
 pid_t si_pid;
 uid_t si_uid;
 int si_status;
 void *si_addr;
 union sigval si_value;
 long si_band;
 unsigned long __pad[7];
} siginfo_t;
union __sigaction_u {
 void (*__sa_handler)(int);
 void (*__sa_sigaction)(int, struct __siginfo *,
     void *);
};
struct __sigaction {
 union __sigaction_u __sigaction_u;
 void (*sa_tramp)(void *, int, int, siginfo_t *, void *);
 sigset_t sa_mask;
 int sa_flags;
};
struct sigaction {
 union __sigaction_u __sigaction_u;
 sigset_t sa_mask;
 int sa_flags;
};
typedef void (*sig_t)(int);
struct sigvec {
 void (*sv_handler)(int);
 int sv_mask;
 int sv_flags;
};
struct sigstack {
 char *ss_sp;
 int ss_onstack;
};
void(*signal(int, void (*)(int)))(int);
typedef unsigned char uint8_t;
typedef unsigned short uint16_t;
typedef unsigned int uint32_t;
typedef unsigned long long uint64_t;
typedef int8_t int_least8_t;
typedef int16_t int_least16_t;
typedef int32_t int_least32_t;
typedef int64_t int_least64_t;
typedef uint8_t uint_least8_t;
typedef uint16_t uint_least16_t;
typedef uint32_t uint_least32_t;
typedef uint64_t uint_least64_t;
typedef int8_t int_fast8_t;
typedef int16_t int_fast16_t;
typedef int32_t int_fast32_t;
typedef int64_t int_fast64_t;
typedef uint8_t uint_fast8_t;
typedef uint16_t uint_fast16_t;
typedef uint32_t uint_fast32_t;
typedef uint64_t uint_fast64_t;
typedef long int intmax_t;
typedef long unsigned int uintmax_t;
struct timeval
{
 __darwin_time_t tv_sec;
 __darwin_suseconds_t tv_usec;
};
typedef __uint64_t rlim_t;
struct rusage {
 struct timeval ru_utime;
 struct timeval ru_stime;
 long ru_maxrss;
 long ru_ixrss;
 long ru_idrss;
 long ru_isrss;
 long ru_minflt;
 long ru_majflt;
 long ru_nswap;
 long ru_inblock;
 long ru_oublock;
 long ru_msgsnd;
 long ru_msgrcv;
 long ru_nsignals;
 long ru_nvcsw;
 long ru_nivcsw;
};
typedef void *rusage_info_t;
struct rusage_info_v0 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
};
struct rusage_info_v1 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
};
struct rusage_info_v2 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
};
struct rusage_info_v3 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
};
struct rusage_info_v4 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
 uint64_t ri_logical_writes;
 uint64_t ri_lifetime_max_phys_footprint;
 uint64_t ri_instructions;
 uint64_t ri_cycles;
 uint64_t ri_billed_energy;
 uint64_t ri_serviced_energy;
 uint64_t ri_interval_max_phys_footprint;
 uint64_t ri_runnable_time;
};
struct rusage_info_v5 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
 uint64_t ri_logical_writes;
 uint64_t ri_lifetime_max_phys_footprint;
 uint64_t ri_instructions;
 uint64_t ri_cycles;
 uint64_t ri_billed_energy;
 uint64_t ri_serviced_energy;
 uint64_t ri_interval_max_phys_footprint;
 uint64_t ri_runnable_time;
 uint64_t ri_flags;
};
struct rusage_info_v6 {
 uint8_t ri_uuid[16];
 uint64_t ri_user_time;
 uint64_t ri_system_time;
 uint64_t ri_pkg_idle_wkups;
 uint64_t ri_interrupt_wkups;
 uint64_t ri_pageins;
 uint64_t ri_wired_size;
 uint64_t ri_resident_size;
 uint64_t ri_phys_footprint;
 uint64_t ri_proc_start_abstime;
 uint64_t ri_proc_exit_abstime;
 uint64_t ri_child_user_time;
 uint64_t ri_child_system_time;
 uint64_t ri_child_pkg_idle_wkups;
 uint64_t ri_child_interrupt_wkups;
 uint64_t ri_child_pageins;
 uint64_t ri_child_elapsed_abstime;
 uint64_t ri_diskio_bytesread;
 uint64_t ri_diskio_byteswritten;
 uint64_t ri_cpu_time_qos_default;
 uint64_t ri_cpu_time_qos_maintenance;
 uint64_t ri_cpu_time_qos_background;
 uint64_t ri_cpu_time_qos_utility;
 uint64_t ri_cpu_time_qos_legacy;
 uint64_t ri_cpu_time_qos_user_initiated;
 uint64_t ri_cpu_time_qos_user_interactive;
 uint64_t ri_billed_system_time;
 uint64_t ri_serviced_system_time;
 uint64_t ri_logical_writes;
 uint64_t ri_lifetime_max_phys_footprint;
 uint64_t ri_instructions;
 uint64_t ri_cycles;
 uint64_t ri_billed_energy;
 uint64_t ri_serviced_energy;
 uint64_t ri_interval_max_phys_footprint;
 uint64_t ri_runnable_time;
 uint64_t ri_flags;
 uint64_t ri_user_ptime;
 uint64_t ri_system_ptime;
 uint64_t ri_pinstructions;
 uint64_t ri_pcycles;
 uint64_t ri_energy_nj;
 uint64_t ri_penergy_nj;
 uint64_t ri_secure_time_in_system;
 uint64_t ri_secure_ptime_in_system;
 uint64_t ri_neural_footprint;
 uint64_t ri_lifetime_max_neural_footprint;
 uint64_t ri_interval_max_neural_footprint;
 uint64_t ri_conclave_footprint;
 uint64_t ri_page_wait_time_mach;
 uint64_t ri_page_cache_hits;
 uint64_t ri_reserved[6];
};
typedef struct rusage_info_v6 rusage_info_current;
struct rlimit {
 rlim_t rlim_cur;
 rlim_t rlim_max;
};
struct proc_rlimit_control_wakeupmon {
 uint32_t wm_flags;
 int32_t wm_rate;
};
int getpriority(int, id_t);
int getiopolicy_np(int, int) __attribute__((availability(macosx,introduced=10.5)));
int getrlimit(int, struct rlimit *) __asm("_" "getrlimit" );
int getrusage(int, struct rusage *);
int setpriority(int, id_t, int);
int setiopolicy_np(int, int, int) __attribute__((availability(macosx,introduced=10.5)));
int setrlimit(int, const struct rlimit *) __asm("_" "setrlimit" );
union wait {
 int w_status;
 struct {
  unsigned int w_Termsig:7,
      w_Coredump:1,
      w_Retcode:8,
      w_Filler:16;
 } w_T;
 struct {
  unsigned int w_Stopval:8,
      w_Stopsig:8,
      w_Filler:16;
 } w_S;
};
pid_t wait(int *) __asm("_" "wait" );
pid_t waitpid(pid_t, int *, int) __asm("_" "waitpid" );
int waitid(idtype_t, id_t, siginfo_t *, int) __asm("_" "waitid" );
pid_t wait3(int *, int, struct rusage *);
pid_t wait4(pid_t, int *, int, struct rusage *);

void * alloca(size_t __size);
typedef __darwin_ct_rune_t ct_rune_t;
typedef __darwin_rune_t rune_t;
typedef __darwin_wchar_t wchar_t;
typedef struct {
 int quot;
 int rem;
} div_t;
typedef struct {
 long quot;
 long rem;
} ldiv_t;
typedef struct {
 long long quot;
 long long rem;
} lldiv_t;
extern int __mb_cur_max;
typedef unsigned long long malloc_type_id_t;
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_malloc(size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_calloc(size_t count, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1,2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void malloc_type_free(void * ptr, malloc_type_id_t type_id);
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_realloc(void * ptr, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_valloc(size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_aligned_alloc(size_t alignment, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_align(1))) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
int malloc_type_posix_memalign(void * *memptr, size_t alignment, size_t size, malloc_type_id_t type_id) ;
typedef struct _malloc_zone_t malloc_zone_t;
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_malloc(malloc_zone_t *zone, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_calloc(malloc_zone_t *zone, size_t count, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2,3)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void malloc_type_zone_free(malloc_zone_t *zone, void * ptr, malloc_type_id_t type_id);
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_realloc(malloc_zone_t *zone, void * ptr, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(3)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_valloc(malloc_zone_t *zone, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
__attribute__((availability(macos,introduced=14.0))) __attribute__((availability(ios,introduced=17.0))) __attribute__((availability(tvos,introduced=17.0))) __attribute__((availability(watchos,introduced=10.0))) __attribute__((availability(visionos,introduced=1.0))) __attribute__((availability(driverkit,introduced=23.0)))
void * malloc_type_zone_memalign(malloc_zone_t *zone, size_t alignment, size_t size, malloc_type_id_t type_id) __attribute__((__warn_unused_result__)) __attribute__((alloc_align(2))) __attribute__((alloc_size(3)));
void * malloc(size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1))) ;
void * calloc(size_t __count, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1,2))) ;
void free(void * );
void * realloc(void * __ptr, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2))) ;
void * reallocf(void * __ptr, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(2)));
void * valloc(size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_size(1))) ;
void * aligned_alloc(size_t __alignment, size_t __size) __attribute__((__warn_unused_result__)) __attribute__((alloc_align(1))) __attribute__((alloc_size(2))) __attribute__((availability(macosx,introduced=10.15))) __attribute__((availability(ios,introduced=13.0))) __attribute__((availability(tvos,introduced=13.0))) __attribute__((availability(watchos,introduced=6.0)));
int posix_memalign(void * *__memptr, size_t __alignment, size_t __size) __attribute__((availability(macosx,introduced=10.6)));
void abort(void) __attribute__((__cold__)) __attribute__((__noreturn__));
int abs(int) __attribute__((__const__));
int atexit(void (* _Nonnull)(void));
int at_quick_exit(void (*)(void));
double atof(const char *);
int atoi(const char *);
long atol(const char *);
long long
  atoll(const char *);
void *bsearch(const void *__key, const void * __base, size_t __nel,
     size_t __width, int (* _Nonnull __compar)(const void *, const void *));
div_t div(int, int) __attribute__((__const__));
void exit(int) __attribute__((__noreturn__));
char * getenv(const char *);
long labs(long) __attribute__((__const__));
ldiv_t ldiv(long, long) __attribute__((__const__));
long long
  llabs(long long);
lldiv_t lldiv(long long, long long);
int mblen(const char * __s, size_t __n);
size_t mbstowcs(wchar_t * restrict , const char * restrict, size_t __n);
int mbtowc(wchar_t * restrict, const char * restrict , size_t __n);
void qsort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *));
void quick_exit(int) __attribute__((__noreturn__));
int rand(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
void srand(unsigned) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
double strtod(const char *, char * *) __asm("_" "strtod" );
float strtof(const char *, char * *) __asm("_" "strtof" );
long strtol(const char *__str, char * *__endptr, int __base);
long double
  strtold(const char *, char * *);
long long
  strtoll(const char *__str, char * *__endptr, int __base);
unsigned long
  strtoul(const char *__str, char * *__endptr, int __base);
unsigned long long
  strtoull(const char *__str, char * *__endptr, int __base);
__attribute__((__availability__(swift, unavailable, message="Use posix_spawn APIs or NSTask instead. (On iOS, process spawning is unavailable.)")))
__attribute__((availability(macos,introduced=10.0))) __attribute__((availability(ios,unavailable)))
__attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
int system(const char *) __asm("_" "system" );
size_t wcstombs(char * restrict , const wchar_t * restrict, size_t __n);
int wctomb(char *, wchar_t);
void _Exit(int) __attribute__((__noreturn__));
long a64l(const char *);
double drand48(void);
char * ecvt(double, int, int *restrict, int *restrict);
double erand48(unsigned short[3]);
char * fcvt(double, int, int *restrict, int *restrict);
char * gcvt(double, int, char *) ;
int getsubopt(char * *, char * const *, char * *);
int grantpt(int);
char *
  initstate(unsigned, char *, size_t __size);
long jrand48(unsigned short[3]) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
char *l64a(long);
void lcong48(unsigned short[7]);
long lrand48(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
__attribute__((__deprecated__("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of mktemp(3), it is highly recommended that you use mkstemp(3) instead.")))
char * mktemp(char *);
int mkstemp(char *);
long mrand48(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
long nrand48(unsigned short[3]) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
int posix_openpt(int);
char * ptsname(int);
int ptsname_r(int fildes, char * buffer, size_t buflen) __attribute__((availability(macos,introduced=10.13.4))) __attribute__((availability(ios,introduced=11.3))) __attribute__((availability(tvos,introduced=11.3))) __attribute__((availability(watchos,introduced=4.3)));
int putenv(char *) __asm("_" "putenv" );
long random(void) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
int rand_r(unsigned *) __attribute__((__availability__(swift, unavailable, message="Use arc4random instead.")));
char * realpath(const char * restrict, char * restrict ) __asm("_" "realpath" "$DARWIN_EXTSN");
unsigned short * seed48(unsigned short[3]);
int setenv(const char * __name, const char * __value, int __overwrite) __asm("_" "setenv" );
void setkey(const char *) __asm("_" "setkey" );
char * setstate(const char *);
void srand48(long);
void srandom(unsigned);
int unlockpt(int);
int unsetenv(const char *) __asm("_" "unsetenv" );
uint32_t arc4random(void);
void arc4random_addrandom(unsigned char * , int __datlen)
    __attribute__((availability(macosx,introduced=10.0))) __attribute__((availability(macosx,deprecated=10.12,message="use arc4random_stir")))
    __attribute__((availability(ios,introduced=2.0))) __attribute__((availability(ios,deprecated=10.0,message="use arc4random_stir")))
    __attribute__((availability(tvos,introduced=2.0))) __attribute__((availability(tvos,deprecated=10.0,message="use arc4random_stir")))
    __attribute__((availability(watchos,introduced=1.0))) __attribute__((availability(watchos,deprecated=3.0,message="use arc4random_stir")));
void arc4random_buf(void * __buf, size_t __nbytes) __attribute__((availability(macosx,introduced=10.7)));
void arc4random_stir(void);
uint32_t
  arc4random_uniform(uint32_t __upper_bound) __attribute__((availability(macosx,introduced=10.7)));
int atexit_b(void (^ _Nonnull)(void)) __attribute__((availability(macosx,introduced=10.6)));
void *bsearch_b(const void *__key, const void * __base, size_t __nel,
     size_t __width, int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
char * cgetcap(char *, const char *, int);
int cgetclose(void);
int cgetent(char * *, char * *, const char *);
int cgetfirst(char * *, char * *);
int cgetmatch(const char *, const char *);
int cgetnext(char * *, char * *);
int cgetnum(char *, const char *, long *);
int cgetset(const char *);
int cgetstr(char *, const char *, char * *);
int cgetustr(char *, const char *, char * *);
int daemon(int, int) __asm("_" "daemon" "$1050") __attribute__((availability(macosx,introduced=10.0,deprecated=10.5,message="Use posix_spawn APIs instead."))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
char * devname(dev_t, mode_t);
char * devname_r(dev_t, mode_t, char * buf, int len);
char * getbsize(int *, long *);
int getloadavg(double [], int __nelem);
const char
 *getprogname(void);
void setprogname(const char *);
int heapsort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *));
int heapsort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
int mergesort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *));
int mergesort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
void psort(void * __base, size_t __nel, size_t __width,
     int (* _Nonnull __compar)(const void *, const void *))
     __attribute__((availability(macosx,introduced=10.6)));
void psort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
void psort_r(void * __base, size_t __nel, size_t __width, void *,
     int (* _Nonnull __compar)(void *, const void *, const void *))
     __attribute__((availability(macosx,introduced=10.6)));
void qsort_b(void * __base, size_t __nel, size_t __width,
     int (^ _Nonnull __compar)(const void *, const void *) __attribute__((__noescape__)))
     __attribute__((availability(macosx,introduced=10.6)));
void qsort_r(void * __base, size_t __nel, size_t __width, void *,
     int (* _Nonnull __compar)(void *, const void *, const void *));
int radixsort(const unsigned char * * __base, int __nel, const unsigned char * __table,
     unsigned __endbyte);
int rpmatch(const char *)
 __attribute__((availability(macos,introduced=10.15))) __attribute__((availability(ios,introduced=13.0))) __attribute__((availability(tvos,introduced=13.0))) __attribute__((availability(watchos,introduced=6.0)));
int sradixsort(const unsigned char * * __base, int __nel, const unsigned char * __table,
     unsigned __endbyte);
void sranddev(void);
void srandomdev(void);
long long
 strtonum(const char *__numstr, long long __minval, long long __maxval, const char * *__errstrp)
 __attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=14.0))) __attribute__((availability(tvos,introduced=14.0))) __attribute__((availability(watchos,introduced=7.0)));
long long
  strtoq(const char *__str, char * *__endptr, int __base);
unsigned long long
  strtouq(const char *__str, char * *__endptr, int __base);
extern char * suboptarg;

void *
  memchr(const void * __s, int __c, size_t __n);
int memcmp(const void * __s1, const void * __s2,
  size_t __n);
void *
  memcpy(void * __dst, const void * __src,
  size_t __n);
void *
  memmove(void * __dst,
  const void * __src, size_t __len);
void *
  memset(void * __b, int __c, size_t __len);
char *
  strcat(char * __s1, const char *__s2)
                                  ;
char * strchr(const char *__s, int __c);
int strcmp(const char *__s1, const char *__s2);
int strcoll(const char *__s1, const char *__s2);
char *
  strcpy(char * __dst, const char *__src)
                                  ;
size_t strcspn(const char *__s, const char *__charset);
char * strerror(int __errnum) __asm("_" "strerror" );
size_t strlen(const char *__s);
char *
  strncat(char * __s1,
  const char * __s2, size_t __n)
                                  ;
int strncmp(const char * __s1,
  const char * __s2, size_t __n);
char *
  strncpy(char * __dst,
        const char * __src, size_t __n)
                                        ;
char * strpbrk(const char *__s, const char *__charset);
char * strrchr(const char *__s, int __c);
size_t strspn(const char *__s, const char *__charset);
char * strstr(const char *__big, const char *__little);
char * strtok(char * __str, const char *__sep);
size_t strxfrm(char * __s1, const char *__s2, size_t __n);
char *
        strtok_r(char * __str, const char *__sep,
        char * *__lasts);
int strerror_r(int __errnum, char * __strerrbuf,
        size_t __buflen);
char * strdup(const char *__s1);
void *
        memccpy(void * __dst, const void * __src,
        int __c, size_t __n);
char *
        stpcpy(char * __dst, const char *__src) ;
char *
        stpncpy(char * __dst,
        const char * __src, size_t __n)
        __attribute__((availability(macosx,introduced=10.7)))
                                        ;
char * strndup(const char * __s1, size_t __n) __attribute__((availability(macosx,introduced=10.7)));
size_t strnlen(const char * __s1, size_t __n) __attribute__((availability(macosx,introduced=10.7)));
char * strsignal(int __sig);
void *
        memmem(const void * __big, size_t __big_len,
        const void * __little, size_t __little_len) __attribute__((availability(macosx,introduced=10.7)));
void memset_pattern4(void * __b, const void * __pattern4, size_t __len) __attribute__((availability(macosx,introduced=10.5)));
void memset_pattern8(void * __b, const void * __pattern8, size_t __len) __attribute__((availability(macosx,introduced=10.5)));
void memset_pattern16(void * __b, const void * __pattern16, size_t __len) __attribute__((availability(macosx,introduced=10.5)));
char *
        strcasestr(const char *__big, const char *__little);
__attribute__((availability(macosx,introduced=15.4))) __attribute__((availability(ios,introduced=18.4)))
__attribute__((availability(tvos,introduced=18.4))) __attribute__((availability(watchos,introduced=11.4)))
char *
        strchrnul(const char *__s, int __c);
char *
        strnstr(const char * __big, const char *__little, size_t __len);
size_t strlcat(char * __dst, const char *__source, size_t __size);
size_t strlcpy(char * __dst, const char *__source, size_t __size);
void strmode(int __mode, char * __bp);
char *
        strsep(char * *__stringp, const char *__delim);
void swab(const void * restrict, void * restrict, ssize_t __len);
__attribute__((availability(macosx,introduced=10.12.1))) __attribute__((availability(ios,introduced=10.1)))
__attribute__((availability(tvos,introduced=10.0.1))) __attribute__((availability(watchos,introduced=3.1)))
int timingsafe_bcmp(const void * __b1, const void * __b2, size_t __len);
__attribute__((availability(macosx,introduced=11.0))) __attribute__((availability(ios,introduced=14.0)))
__attribute__((availability(tvos,introduced=14.0))) __attribute__((availability(watchos,introduced=7.0)))
int strsignal_r(int __sig, char * __strsignalbuf, size_t __buflen);
int bcmp(const void *, const void *, size_t __n) ;
void bcopy(const void *, void *, size_t __n) ;
void bzero(void *, size_t __n) ;
char * index(const char *, int) ;
char * rindex(const char *, int) ;
int ffs(int);
int strcasecmp(const char *, const char *);
int strncasecmp(const char *, const char *, size_t);
int ffsl(long) __attribute__((availability(macosx,introduced=10.5)));
int ffsll(long long) __attribute__((availability(macosx,introduced=10.9)));
int fls(int) __attribute__((availability(macosx,introduced=10.5)));
int flsl(long) __attribute__((availability(macosx,introduced=10.5)));
int flsll(long long) __attribute__((availability(macosx,introduced=10.9)));
extern const char *const sys_signame[32];
extern const char *const sys_siglist[32];
int raise(int);
void (* _Nullable bsd_signal(int, void (* _Nullable)(int)))(int);
int kill(pid_t, int) __asm("_" "kill" );
int killpg(pid_t, int) __asm("_" "killpg" );
int pthread_kill(pthread_t, int);
int pthread_sigmask(int, const sigset_t *, sigset_t *) __asm("_" "pthread_sigmask" );
int sigaction(int, const struct sigaction * restrict,
     struct sigaction * restrict);
int sigaddset(sigset_t *, int);
int sigaltstack(const stack_t * restrict, stack_t * restrict) __asm("_" "sigaltstack" ) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int sigdelset(sigset_t *, int);
int sigemptyset(sigset_t *);
int sigfillset(sigset_t *);
int sighold(int);
int sigignore(int);
int siginterrupt(int, int);
int sigismember(const sigset_t *, int);
int sigpause(int) __asm("_" "sigpause" );
int sigpending(sigset_t *);
int sigprocmask(int, const sigset_t * restrict, sigset_t * restrict);
int sigrelse(int);
void (* _Nullable sigset(int, void (* _Nullable)(int)))(int);
int sigsuspend(const sigset_t *) __asm("_" "sigsuspend" );
int sigwait(const sigset_t * restrict, int * restrict) __asm("_" "sigwait" );
void psignal(int, const char *);
int sigblock(int);
int sigsetmask(int);
int sigvec(int, struct sigvec *, struct sigvec *);
inline __attribute__ ((__always_inline__)) unsigned int
__sigbits(int __signo)
{
 if (__signo == 0 || __signo > 32)
  return (0);
 return (1U << (__signo - 1));
}
typedef __darwin_wint_t wint_t;
typedef struct {
 __darwin_rune_t __min;
 __darwin_rune_t __max;
 __darwin_rune_t __map;
 __uint32_t * __types;
} _RuneEntry;
typedef struct {
 int __nranges;
 _RuneEntry * __ranges;
} _RuneRange;
typedef struct {
 char __name[14];
 __uint32_t __mask;
} _RuneCharClass;
typedef struct {
 char __magic[8];
 char __encoding[32];
 __darwin_rune_t (*__sgetrune)(const char * __string, __darwin_size_t __n, char const * *);
 int (*__sputrune)(__darwin_rune_t, char * __string, __darwin_size_t __n, char * *);
 __darwin_rune_t __invalid_rune;
 __uint32_t __runetype[(1 <<8 )];
 __darwin_rune_t __maplower[(1 <<8 )];
 __darwin_rune_t __mapupper[(1 <<8 )];
 _RuneRange __runetype_ext;
 _RuneRange __maplower_ext;
 _RuneRange __mapupper_ext;
 void * __variable;
 int __variable_len;
 int __ncharclasses;
 _RuneCharClass * __charclasses;
} _RuneLocale;
extern _RuneLocale _DefaultRuneLocale;
extern _RuneLocale *_CurrentRuneLocale;
unsigned long ___runetype(__darwin_ct_rune_t);
__darwin_ct_rune_t ___tolower(__darwin_ct_rune_t);
__darwin_ct_rune_t ___toupper(__darwin_ct_rune_t);
inline int
isascii(int _c)
{
 return ((_c & ~0x7F) == 0);
}
int __maskrune(__darwin_ct_rune_t, unsigned long);
inline int
__istype(__darwin_ct_rune_t _c, unsigned long _f)
{
 return (isascii(_c) ? !!(_DefaultRuneLocale.__runetype[_c] & _f)
  : !!__maskrune(_c, _f));
}
inline __darwin_ct_rune_t
__isctype(__darwin_ct_rune_t _c, unsigned long _f)
{
 return (_c < 0 || _c >= (1 <<8 )) ? 0 :
  !!(_DefaultRuneLocale.__runetype[_c] & _f);
}
__darwin_ct_rune_t __toupper(__darwin_ct_rune_t);
__darwin_ct_rune_t __tolower(__darwin_ct_rune_t);
inline int
__wcwidth(__darwin_ct_rune_t _c)
{
 unsigned int _x;
 if (_c == 0)
  return (0);
 _x = (unsigned int)__maskrune(_c, 0xe0000000L|0x00040000L);
 if ((_x & 0xe0000000L) != 0)
  return ((_x & 0xe0000000L) >> 30);
 return ((_x & 0x00040000L) != 0 ? 1 : -1);
}
inline int
isalnum(int _c)
{
 return (__istype(_c, 0x00000100L|0x00000400L));
}
inline int
isalpha(int _c)
{
 return (__istype(_c, 0x00000100L));
}
inline int
isblank(int _c)
{
 return (__istype(_c, 0x00020000L));
}
inline int
iscntrl(int _c)
{
 return (__istype(_c, 0x00000200L));
}
inline int
isdigit(int _c)
{
 return (__isctype(_c, 0x00000400L));
}
inline int
isgraph(int _c)
{
 return (__istype(_c, 0x00000800L));
}
inline int
islower(int _c)
{
 return (__istype(_c, 0x00001000L));
}
inline int
isprint(int _c)
{
 return (__istype(_c, 0x00040000L));
}
inline int
ispunct(int _c)
{
 return (__istype(_c, 0x00002000L));
}
inline int
isspace(int _c)
{
 return (__istype(_c, 0x00004000L));
}
inline int
isupper(int _c)
{
 return (__istype(_c, 0x00008000L));
}
inline int
isxdigit(int _c)
{
 return (__isctype(_c, 0x00010000L));
}
inline int
toascii(int _c)
{
 return (_c & 0x7F);
}
inline int
tolower(int _c)
{
        return (__tolower(_c));
}
inline int
toupper(int _c)
{
        return (__toupper(_c));
}
inline int
digittoint(int _c)
{
 return (__maskrune(_c, 0x0F));
}
inline int
ishexnumber(int _c)
{
 return (__istype(_c, 0x00010000L));
}
inline int
isideogram(int _c)
{
 return (__istype(_c, 0x00080000L));
}
inline int
isnumber(int _c)
{
 return (__istype(_c, 0x00000400L));
}
inline int
isphonogram(int _c)
{
 return (__istype(_c, 0x00200000L));
}
inline int
isrune(int _c)
{
 return (__istype(_c, 0xFFFFFFF0L));
}
inline int
isspecial(int _c)
{
 return (__istype(_c, 0x00100000L));
}
struct accessx_descriptor {
 unsigned int ad_name_offset;
 int ad_flags;
 int ad_pad[2];
};
int getattrlistbulk(int, void *, void *, size_t, uint64_t) __attribute__((availability(macosx,introduced=10.10)));
int getattrlistat(int, const char *, void *, void *, size_t, unsigned long) __attribute__((availability(macosx,introduced=10.10)));
int setattrlistat(int, const char *, void *, void *, size_t, uint32_t) __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0))) __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
ssize_t freadlink(int, char * restrict, size_t) __attribute__((availability(macos,introduced=13.0))) __attribute__((availability(ios,introduced=16.0))) __attribute__((availability(tvos,introduced=16.0))) __attribute__((availability(watchos,introduced=9.0)));
int faccessat(int, const char *, int, int) __attribute__((availability(macosx,introduced=10.10)));
int fchownat(int, const char *, uid_t, gid_t, int) __attribute__((availability(macosx,introduced=10.10)));
int linkat(int, const char *, int, const char *, int) __attribute__((availability(macosx,introduced=10.10)));
ssize_t readlinkat(int, const char *, char *, size_t) __attribute__((availability(macosx,introduced=10.10)));
int symlinkat(const char *, int, const char *) __attribute__((availability(macosx,introduced=10.10)));
int unlinkat(int, const char *, int) __attribute__((availability(macosx,introduced=10.10)));
__attribute__((availability(macos,introduced=27.0))) __attribute__((availability(ios,introduced=27.0))) __attribute__((availability(tvos,introduced=27.0))) __attribute__((availability(watchos,introduced=27.0))) __attribute__((availability(visionos,introduced=27.0)))
int dup3(int, int, int);
__attribute__((availability(macos,introduced=27.0))) __attribute__((availability(ios,introduced=27.0))) __attribute__((availability(tvos,introduced=27.0))) __attribute__((availability(watchos,introduced=27.0))) __attribute__((availability(visionos,introduced=27.0)))
int pipe2(int [2], int);
void _exit(int) __attribute__((__noreturn__));
int access(const char *, int);
unsigned int
  alarm(unsigned int);
int chdir(const char *);
int chown(const char *, uid_t, gid_t);
int close(int) __asm("_" "close" );
int dup(int);
int dup2(int, int);
int execl(const char * __path, const char * __arg0, ...) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execle(const char * __path, const char * __arg0, ...) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execlp(const char * __file, const char * __arg0, ...) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execv(const char * __path, char * const * __argv) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execve(const char * __file, char * const * __argv, char * const * __envp) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int execvp(const char * __file, char * const * __argv) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
pid_t fork(void) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
long fpathconf(int, int);
char * getcwd(char *, size_t __size);
gid_t getegid(void);
uid_t geteuid(void);
gid_t getgid(void);
int getgroups(int __gidsetsize, gid_t []);
char * getlogin(void);
pid_t getpgrp(void);
pid_t getpid(void);
pid_t getppid(void);
uid_t getuid(void);
int isatty(int);
int link(const char *, const char *);
off_t lseek(int, off_t, int);
long pathconf(const char *, int);
int pause(void) __asm("_" "pause" );
int pipe(int [2]);
ssize_t read(int, void *, size_t __nbyte) __asm("_" "read" );
int rmdir(const char *);
int setgid(gid_t);
int setpgid(pid_t, pid_t);
pid_t setsid(void);
int setuid(uid_t);
unsigned int
  sleep(unsigned int) __asm("_" "sleep" );
long sysconf(int);
pid_t tcgetpgrp(int);
int tcsetpgrp(int, pid_t);
char * ttyname(int);
int ttyname_r(int, char *, size_t __len) __asm("_" "ttyname_r" );
int unlink(const char *);
ssize_t write(int __fd, const void * __buf, size_t __nbyte) __asm("_" "write" );
size_t confstr(int, char *, size_t __len) __asm("_" "confstr" );
int getopt(int __argc, char * const [], const char *) __asm("_" "getopt" );
extern char *optarg;
extern int optind, opterr, optopt;
__attribute__((__deprecated__)) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
void * brk(const void *);
int chroot(const char *) ;
char * crypt(const char *, const char *);
void encrypt(char *, int) __asm("_" "encrypt" );
int fchdir(int);
long gethostid(void);
pid_t getpgid(pid_t);
pid_t getsid(pid_t);
int getdtablesize(void) ;
int getpagesize(void) __attribute__((__const__)) ;
char * getpass(const char *) ;
char * getwd(char *) ;
int lchown(const char *, uid_t, gid_t) __asm("_" "lchown" );
int lockf(int, int, off_t) __asm("_" "lockf" );
int nice(int) __asm("_" "nice" );
ssize_t pread(int __fd, void * __buf, size_t __nbyte, off_t __offset) __asm("_" "pread" );
ssize_t pwrite(int __fd, const void * __buf, size_t __nbyte, off_t __offset) __asm("_" "pwrite" );
__attribute__((__deprecated__)) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
void * sbrk(int);
pid_t setpgrp(void) __asm("_" "setpgrp" );
int setregid(gid_t, gid_t) __asm("_" "setregid" );
int setreuid(uid_t, uid_t) __asm("_" "setreuid" );
void swab(const void * restrict , void * restrict , ssize_t __nbytes);
void sync(void);
int truncate(const char *, off_t);
useconds_t ualarm(useconds_t, useconds_t);
int usleep(useconds_t) __asm("_" "usleep" );
__attribute__((__deprecated__("Use posix_spawn or fork")))
pid_t vfork(void) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int fsync(int) __asm("_" "fsync" );
int ftruncate(int, off_t);
int getlogin_r(char *, size_t __namelen);
int fchown(int, uid_t, gid_t);
int gethostname(char *, size_t __namelen);
ssize_t readlink(const char * restrict, char * restrict, size_t __bufsize);
int setegid(gid_t);
int seteuid(uid_t);
int symlink(const char *, const char *);
int pselect(int, fd_set * restrict, fd_set * restrict,
    fd_set * restrict, const struct timespec * restrict,
    const sigset_t * restrict)
__asm("_" "pselect" "$1050")
;
int select(int, fd_set * restrict, fd_set * restrict,
    fd_set * restrict, struct timeval * restrict)
__asm("_" "select" "$1050")
;
typedef __darwin_uuid_t uuid_t;
void _Exit(int) __attribute__((__noreturn__));
int accessx_np(const struct accessx_descriptor *, size_t __sz, int *, uid_t);
int acct(const char *);
int add_profil(char *, size_t __bufsiz, unsigned long, unsigned int) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
void endusershell(void);
int execvP(const char * __file, const char * __searchpath, char * const * __argv) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
char * fflagstostr(unsigned long);
int getdomainname(char *, int __namelen);
int getgrouplist(const char *, int, int *, int *__ngroups);
int gethostuuid(uuid_t, const struct timespec *) __attribute__((availability(macos,introduced=10.5))) __attribute__((availability(ios,unavailable))) __attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable)));

mode_t getmode(const void *, mode_t);
int getpeereid(int, uid_t *, gid_t *);
int getsgroups_np(int *, uuid_t);
char * getusershell(void);
int getwgroups_np(int *, uuid_t);
int initgroups(const char *, int);
int issetugid(void);
char * mkdtemp(char *);
int mknod(const char *, mode_t, dev_t);
int mkpath_np(const char *path, mode_t omode) __attribute__((availability(macosx,introduced=10.8)));
int mkpathat_np(int dfd, const char *path, mode_t omode)
  __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int mkstemp(char *);
int mkstemps(char *, int);
char * mktemp(char *);
int mkostemp(char * path, int oflags)
  __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int mkostemps(char * path, int slen, int oflags)
  __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
int mkstemp_dprotected_np(char * path, int dpclass, int dpflags)
  __attribute__((availability(macosx,unavailable))) __attribute__((availability(ios,introduced=10.0)))
  __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)));
char * mkdtempat_np(int dfd, char * path)
  __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0)))
  __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int mkstempsat_np(int dfd, char * path, int slen)
  __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0)))
  __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int mkostempsat_np(int dfd, char * path, int slen, int oflags)
  __attribute__((availability(macosx,introduced=10.13))) __attribute__((availability(ios,introduced=11.0)))
  __attribute__((availability(tvos,introduced=11.0))) __attribute__((availability(watchos,introduced=4.0)));
int nfssvc(int, void *);
int profil(char *, size_t __bufsiz, unsigned long, unsigned int);
__attribute__((__deprecated__("Use of per-thread security contexts is error-prone and discouraged.")))
int pthread_setugid_np(uid_t, gid_t);
int pthread_getugid_np(uid_t *, gid_t *);
int reboot(int);
int revoke(const char *);
__attribute__((__deprecated__)) int rcmd(char * *, int, const char *, const char *, const char *, int *);
__attribute__((__deprecated__)) int rcmd_af(char * *, int, const char *, const char *, const char *, int *,
  int);
__attribute__((__deprecated__)) int rresvport(int *);
__attribute__((__deprecated__)) int rresvport_af(int *, int);
__attribute__((__deprecated__)) int iruserok(unsigned long, int, const char *, const char *);
__attribute__((__deprecated__)) int iruserok_sa(const void *, int, int, const char *, const char *);
__attribute__((__deprecated__)) int ruserok(const char *, int, const char *, const char *);
int setdomainname(const char *, int __namelen);
int setgroups(int, const gid_t *);
void sethostid(long);
int sethostname(const char *, int __namelen);
void setkey(const char *) __asm("_" "setkey" );
int setlogin(const char *);
void *setmode(const char *) __asm("_" "setmode" );
int setrgid(gid_t);
int setruid(uid_t);
int setsgroups_np(int, const uuid_t);
void setusershell(void);
int setwgroups_np(int, const uuid_t);
int strtofflags(char * *, unsigned long *, unsigned long *);
int swapon(const char *);
int ttyslot(void);
int undelete(const char *);
int unwhiteout(const char *);
void * valloc(size_t __size);
__attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)))
__attribute__((availability(ios,deprecated=10.0,message="syscall(2) is unsupported; " "please switch to a supported interface. For SYS_kdebug_trace use kdebug_signpost().")))
__attribute__((availability(macosx,deprecated=10.12,message="syscall(2) is unsupported; " "please switch to a supported interface. For SYS_kdebug_trace use kdebug_signpost().")))
int syscall(int, ...);
extern char *suboptarg;
int getsubopt(char * *, char * const *, char * *);
int fgetattrlist(int,void*,void *,size_t __attrBufSize,unsigned int) __attribute__((availability(macosx,introduced=10.6)));
int fsetattrlist(int,void*,void *,size_t __attrBufSize,unsigned int) __attribute__((availability(macosx,introduced=10.6)));
int getattrlist(const char*,void*,void *,size_t __attrBufSize,unsigned int) __asm("_" "getattrlist" );
int setattrlist(const char*,void*,void *,size_t __attrBufSize,unsigned int) __asm("_" "setattrlist" );
int exchangedata(const char*,const char*,unsigned int) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int getdirentriesattr(int,void*,void *,size_t __attrBufSize,unsigned int*,unsigned int*,unsigned int*,unsigned int) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
struct fssearchblock;
struct searchstate;
int searchfs(const char *, struct fssearchblock *, unsigned long *, unsigned int, unsigned int, struct searchstate *) __attribute__((availability(watchos,unavailable))) __attribute__((availability(tvos,unavailable)));
int fsctl(const char *,unsigned long,void *,unsigned int);
int ffsctl(int,unsigned long,void *,unsigned int) __attribute__((availability(macosx,introduced=10.6)));
int fsync_volume_np(int, int) __attribute__((availability(macosx,introduced=10.8)));
int sync_volume_np(const char *, int) __attribute__((availability(macosx,introduced=10.8)));
extern int optreset;
void __assert_rtn(const char *, const char *, int, const char *) __attribute__((__noreturn__)) __attribute__((__cold__)) __attribute__((__disable_tail_calls__));
#pragma clang assume_nonnull begin
#pragma clang assume_nonnull end
struct sched_param { int sched_priority; char __opaque[4]; };
extern int sched_yield(void);
extern int sched_get_priority_min(int);
extern int sched_get_priority_max(int);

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
 long tm_gmtoff;
 char * tm_zone;
};
extern char * tzname[];
extern int getdate_err;
extern long timezone __asm("_" "timezone" );
extern int daylight;
char * asctime(const struct tm *);
clock_t clock(void) __asm("_" "clock" );
char * ctime(const time_t *);
double difftime(time_t, time_t);
struct tm *getdate(const char *);
struct tm *gmtime(const time_t *);
struct tm *localtime(const time_t *);
time_t mktime(struct tm *) __asm("_" "mktime" );
size_t strftime(char * restrict, size_t __maxsize, const char * restrict, const struct tm * restrict) __asm("_" "strftime" );
char * strptime(const char * restrict, const char * restrict, struct tm * restrict) __asm("_" "strptime" );
time_t time(time_t *);
void tzset(void);
char * asctime_r(const struct tm * restrict, char * restrict );
char * ctime_r(const time_t *, char *);
struct tm *gmtime_r(const time_t * restrict, struct tm * restrict);
struct tm *localtime_r(const time_t * restrict, struct tm * restrict);
time_t posix2time(time_t);
void tzsetwall(void);
time_t time2posix(time_t);
time_t timelocal(struct tm * const);
time_t timegm(struct tm * const);
int nanosleep(const struct timespec *__rqtp, struct timespec *__rmtp) __asm("_" "nanosleep" );
typedef enum {
_CLOCK_REALTIME __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 0,
_CLOCK_MONOTONIC __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 6,
_CLOCK_MONOTONIC_RAW __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 4,
_CLOCK_MONOTONIC_RAW_APPROX __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 5,
_CLOCK_UPTIME_RAW __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 8,
_CLOCK_UPTIME_RAW_APPROX __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 9,
_CLOCK_PROCESS_CPUTIME_ID __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 12,
_CLOCK_THREAD_CPUTIME_ID __attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0))) = 16
} clockid_t;
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)))
int clock_getres(clockid_t __clock_id, struct timespec *__res);
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)))
int clock_gettime(clockid_t __clock_id, struct timespec *__tp);
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,introduced=10.0))) __attribute__((availability(tvos,introduced=10.0))) __attribute__((availability(watchos,introduced=3.0)))
__uint64_t clock_gettime_nsec_np(clockid_t __clock_id);
__attribute__((availability(macosx,introduced=10.12))) __attribute__((availability(ios,unavailable)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable)))
int clock_settime(clockid_t __clock_id, const struct timespec *__tp);
__attribute__((availability(macos,introduced=10.15))) __attribute__((availability(ios,introduced=13.0))) __attribute__((availability(tvos,introduced=13.0))) __attribute__((availability(watchos,introduced=6.0)))
int timespec_get(struct timespec *ts, int base);
enum { QOS_CLASS_USER_INTERACTIVE __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x21, QOS_CLASS_USER_INITIATED __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x19, QOS_CLASS_DEFAULT __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x15, QOS_CLASS_UTILITY __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x11, QOS_CLASS_BACKGROUND __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x09, QOS_CLASS_UNSPECIFIED __attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0))) = 0x00, }; typedef unsigned int qos_class_t;
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
qos_class_t
qos_class_self(void);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
qos_class_t
qos_class_main(void);
#pragma clang assume_nonnull begin
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_attr_set_qos_class_np(pthread_attr_t *__attr,
  qos_class_t __qos_class, int __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_attr_get_qos_class_np(pthread_attr_t * restrict __attr,
  qos_class_t * _Nullable restrict __qos_class,
  int * _Nullable restrict __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_set_qos_class_self_np(qos_class_t __qos_class,
  int __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_get_qos_class_np(pthread_t __pthread,
  qos_class_t * _Nullable restrict __qos_class,
  int * _Nullable restrict __relative_priority);
typedef struct pthread_override_s* pthread_override_t;
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
pthread_override_t
pthread_override_qos_class_start_np(pthread_t __pthread,
  qos_class_t __qos_class, int __relative_priority);
__attribute__((availability(macos,introduced=10.10))) __attribute__((availability(ios,introduced=8.0)))
int
pthread_override_qos_class_end_np(pthread_override_t __override);
#pragma clang assume_nonnull end
typedef __darwin_mach_port_t mach_port_t;
#pragma clang assume_nonnull begin
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_atfork(void (* _Nullable)(void), void (* _Nullable)(void),
  void (* _Nullable)(void));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_destroy(pthread_attr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getdetachstate(const pthread_attr_t *, int *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getguardsize(const pthread_attr_t * restrict, size_t * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getinheritsched(const pthread_attr_t * restrict, int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getschedparam(const pthread_attr_t * restrict,
  struct sched_param * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getschedpolicy(const pthread_attr_t * restrict, int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getscope(const pthread_attr_t * restrict, int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getstack(const pthread_attr_t * restrict,
  void * _Nullable * _Nonnull restrict, size_t * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getstackaddr(const pthread_attr_t * restrict,
  void * _Nullable * _Nonnull restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_getstacksize(const pthread_attr_t * restrict, size_t * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_init(pthread_attr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setdetachstate(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setguardsize(pthread_attr_t *, size_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setinheritsched(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setschedparam(pthread_attr_t * restrict,
  const struct sched_param * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setschedpolicy(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setscope(pthread_attr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setstack(pthread_attr_t *, void *, size_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setstackaddr(pthread_attr_t *, void *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_attr_setstacksize(pthread_attr_t *, size_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cancel(pthread_t) __asm("_" "pthread_cancel" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_broadcast(pthread_cond_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_destroy(pthread_cond_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_init(
  pthread_cond_t * restrict,
  const pthread_condattr_t * _Nullable restrict)
  __asm("_" "pthread_cond_init" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_signal(pthread_cond_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_cond_timedwait(
  pthread_cond_t * restrict, pthread_mutex_t * restrict,
  const struct timespec * _Nullable restrict)
  __asm("_" "pthread_cond_timedwait" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_cond_wait(pthread_cond_t * restrict,
  pthread_mutex_t * restrict) __asm("_" "pthread_cond_wait" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_destroy(pthread_condattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_init(pthread_condattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_getpshared(const pthread_condattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_condattr_setpshared(pthread_condattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_create(pthread_t _Nullable * _Nonnull restrict,
  const pthread_attr_t * _Nullable restrict,
  void * _Nullable (* _Nonnull)(void * _Nullable),
  void * _Nullable restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_detach(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_equal(pthread_t _Nullable, pthread_t _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Thread lifecycle is owned by Swift Concurrency runtime" "\")")))
void pthread_exit(void * _Nullable) __attribute__((__noreturn__));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_getconcurrency(void);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_getschedparam(pthread_t , int * _Nullable restrict,
  struct sched_param * _Nullable restrict);
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task Local Values instead" "\")")))
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
void* _Nullable pthread_getspecific(pthread_key_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_join(pthread_t , void * _Nullable * _Nullable)
  __asm("_" "pthread_join" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_key_create(pthread_key_t *, void (* _Nullable)(void *));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_key_delete(pthread_key_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_destroy(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_getprioceiling(const pthread_mutex_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_init(pthread_mutex_t * restrict,
  const pthread_mutexattr_t * _Nullable restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use OSAllocatedUnfairLock's withLock or NSLock for async-safe scoped locking" "\")")))
int pthread_mutex_lock(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutex_setprioceiling(pthread_mutex_t * restrict, int,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use OSAllocatedUnfairLock's withLockIfAvailable or NSLock for async-safe scoped locking" "\")")))
int pthread_mutex_trylock(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use OSAllocatedUnfairLock's withLock or NSLock for async-safe scoped locking" "\")")))
int pthread_mutex_unlock(pthread_mutex_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_destroy(pthread_mutexattr_t *) __asm("_" "pthread_mutexattr_destroy" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_getprioceiling(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_getprotocol(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_getpshared(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_gettype(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.13.4))) __attribute__((availability(ios,introduced=11.3))) __attribute__((availability(watchos,introduced=4.3))) __attribute__((availability(tvos,introduced=11.3)))
int pthread_mutexattr_getpolicy_np(const pthread_mutexattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_init(pthread_mutexattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_setprioceiling(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_setprotocol(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_setpshared(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_mutexattr_settype(pthread_mutexattr_t *, int);
__attribute__((availability(macos,introduced=10.7))) __attribute__((availability(ios,introduced=5.0)))
int pthread_mutexattr_setpolicy_np(pthread_mutexattr_t *, int);
__attribute__((availability(swift,unavailable,message="Use lazily initialized globals instead")))
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_once(pthread_once_t *, void (* _Nonnull)(void));
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlock_destroy(pthread_rwlock_t * ) __asm("_" "pthread_rwlock_destroy" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlock_init(pthread_rwlock_t * restrict,
  const pthread_rwlockattr_t * _Nullable restrict)
  __asm("_" "pthread_rwlock_init" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_rdlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_rdlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_tryrdlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_tryrdlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_trywrlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_trywrlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_wrlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_wrlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use async-safe scoped locking instead" "\")")))
int pthread_rwlock_unlock(pthread_rwlock_t *) __asm("_" "pthread_rwlock_unlock" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_destroy(pthread_rwlockattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_getpshared(const pthread_rwlockattr_t * restrict,
  int * restrict);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_init(pthread_rwlockattr_t *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_rwlockattr_setpshared(pthread_rwlockattr_t *, int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
pthread_t pthread_self(void);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task cancellation instead" "\")")))
int pthread_setcancelstate(int , int * _Nullable)
  __asm("_" "pthread_setcancelstate" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task cancellation instead" "\")")))
int pthread_setcanceltype(int , int * _Nullable)
  __asm("_" "pthread_setcanceltype" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_setconcurrency(int);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_setschedparam(pthread_t, int, const struct sched_param *);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task Local Values instead" "\")")))
int pthread_setspecific(pthread_key_t , const void * _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task cancellation instead" "\")")))
void pthread_testcancel(void) __asm("_" "pthread_testcancel" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_is_threaded_np(void);
__attribute__((availability(macos,introduced=10.6))) __attribute__((availability(ios,introduced=3.2)))
int pthread_threadid_np(pthread_t _Nullable,__uint64_t* _Nullable);
__attribute__((availability(macos,introduced=10.6))) __attribute__((availability(ios,introduced=3.2)))
int pthread_getname_np(pthread_t,char*,size_t);
__attribute__((availability(macos,introduced=10.6))) __attribute__((availability(ios,introduced=3.2)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Thread lifecycle is owned by Swift Concurrency runtime" "\")")))
int pthread_setname_np(const char*);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_main_np(void);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
mach_port_t pthread_mach_thread_np(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
size_t pthread_get_stacksize_np(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
void* pthread_get_stackaddr_np(pthread_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_cond_signal_thread_np(pthread_cond_t *, pthread_t _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use an asynchronous wait instead of a synchronous wait" "\")")))
int pthread_cond_timedwait_relative_np(pthread_cond_t *, pthread_mutex_t *,
  const struct timespec * _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_create_suspended_np(
  pthread_t _Nullable * _Nonnull, const pthread_attr_t * _Nullable,
  void * _Nullable (* _Nonnull)(void * _Nullable), void * _Nullable);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_kill(pthread_t, int);
__attribute__((availability(macos,introduced=10.5))) __attribute__((availability(ios,introduced=2.0)))
_Nullable pthread_t pthread_from_mach_thread_np(mach_port_t);
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
int pthread_sigmask(int, const sigset_t * _Nullable, sigset_t * _Nullable)
  __asm("_" "pthread_sigmask" );
__attribute__((availability(macos,introduced=10.4))) __attribute__((availability(ios,introduced=2.0)))
__attribute__((__swift_attr__("@_unavailableFromAsync(message: \"" "Use Task.yield(), or await a condition instead of spinning" "\")")))
void pthread_yield_np(void);
__attribute__((availability(macos,introduced=11.0)))
__attribute__((availability(ios,unavailable))) __attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable)))
void pthread_jit_write_protect_np(int enabled);
__attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=17.4)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable))) __attribute__((availability(visionos,unavailable)))
int pthread_jit_write_protect_supported_np(void);
typedef int (*pthread_jit_write_callback_t)(void * _Nullable ctx);
__attribute__((availability(macos,introduced=11.4))) __attribute__((availability(ios,introduced=17.4)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable))) __attribute__((availability(visionos,unavailable)))
__attribute__((availability(swift,unavailable,message="This interface cannot be safely used from Swift")))
int pthread_jit_write_with_callback_np(
  pthread_jit_write_callback_t _Nonnull callback, void * _Nullable ctx);
__attribute__((availability(macos,introduced=12.1))) __attribute__((availability(ios,introduced=17.4)))
__attribute__((availability(tvos,unavailable))) __attribute__((availability(watchos,unavailable))) __attribute__((availability(driverkit,unavailable))) __attribute__((availability(visionos,unavailable)))
void pthread_jit_write_freeze_callbacks_np(void);
__attribute__((availability(macos,introduced=11.0))) __attribute__((availability(ios,introduced=14.2))) __attribute__((availability(tvos,introduced=14.2))) __attribute__((availability(watchos,introduced=7.1)))
int
pthread_cpu_number_np(size_t *cpu_number_out);
#pragma clang assume_nonnull end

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
struct tms {
 clock_t tms_utime;
 clock_t tms_stime;
 clock_t tms_cutime;
 clock_t tms_cstime;
};
clock_t times(struct tms *);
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
 (__builtin_expect(!(cid >= 0 && cid < Ncore), 0) ? __assert_rtn(__func__, "cobra_prep.c", 101, "cid >= 0 && cid < Ncore") : (void)0);
 __memset_chk (pre[cid].lex_cpp, 0, sizeof(pre[cid].lex_cpp), __zibra_object_size (pre[cid].lex_cpp, 0));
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
  __strcpy_chk (Preproc[0], s, __zibra_object_size (Preproc[0], 2 > 1 ? 1 : 0));
  no_cpp = 0;
 } else
 { char *op = Preproc[0];
  int n = strlen(op) + strlen(s) + 2;
  Preproc[0] = emalloc(n*sizeof(char), 17);
  __snprintf_chk (Preproc[0], n, 0, __zibra_object_size (Preproc[0], 2 > 1 ? 1 : 0), "%s %s", op, s);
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
 if (oq->prv != ((void *)0))
 for ( ; q && strcmp(q->fnm, oq->fnm) == 0; q = q->nxt)
 {
  if (strcmp(q->typ, "cmnt") == 0)
  { continue;
  }
  if (!tag_closed
  && strcmp(q->txt, ">") == 0
  && oq->prv->jmp == ((void *)0))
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
  if (b->prv->jmp == ((void *)0))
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
 && p->nxt != ((void *)0))
 { if (isalpha((int) p->nxt->txt[0])
  && istagname(p->nxt->txt) >= 0)
  { return 1;
  }
  if (strcmp(p->nxt->txt, "/") == 0
  && p->nxt->nxt
  && isalpha((int) p->nxt->nxt->txt[0])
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
 { fprintf(__stderrp, "%s:%d: tstack error (%s)\n",
   ptr->fnm, ptr->lnr, ptr->txt);
  return t;
 }
 if (strcmp(tstack->p->txt, ptr->txt) != 0)
 { if (tstack->nxt && strcmp(tstack->nxt->p->txt, ptr->txt) == 0)
  {
   fprintf(__stderrp, "%s:%d: tag </%s> is out of order, expected </%s>\n",
    ptr->fnm, ptr->lnr, ptr->txt, tstack->p->txt);
   q = tstack->nxt;
   t = q->p;
   tstack->nxt = tstack->nxt->nxt;
   q->nxt = tstack_free;
   tstack_free = q;
  } else
  { fprintf(__stderrp, "%s:%d: expected </%s> matching line %d saw </%s>\n",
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
 { fprintf(__stderrp, "%s: error: unclosed tags at end of file:", fnm);
  for (t = tstack; t; t = t->nxt)
  { fprintf(__stderrp, " <%s> (ln %d)", t->p->txt, t->p->lnr);
  }
  fprintf(__stderrp, "\n");
 }
}
static void
set_jmp(Prim *p)
{ Prim *op = p;
 (__builtin_expect(!(p != ((void *)0) && p->txt[0] == '<'), 0) ? __assert_rtn(__func__, "cobra_prep.c", 491, "p != NULL && p->txt[0] == '<'") : (void)0);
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
   (__builtin_expect(!(ptr->prv), 0) ? __assert_rtn(__func__, "cobra_prep.c", 652, "ptr->prv") : (void)0);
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
  (__builtin_expect(!(ptr->prv), 0) ? __assert_rtn(__func__, "cobra_prep.c", 671, "ptr->prv") : (void)0);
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
  if (strstr(ptr->txt, "@suppress ") != ((void *)0))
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
  { fprintf(__stderrp, "error: no tokens defined\n");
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
   if (strstr(s, ptr) != ((void *)0))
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
 __snprintf_chk (s, n, 0, __zibra_object_size (s, 2 > 1 ? 1 : 0), "/tmp/%s_XXXXXX", t);
 fd = mkstemp(s);
 if (fd < 0)
 { fprintf(__stderrp, "warning: cannot create tmpfile '%s'\n", t);
 } else
 { close(fd);
 }
}
void
ini_pre(int cid)
{
 (__builtin_expect(!(cid >= 0 && cid < Ncore), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1008, "cid >= 0 && cid < Ncore") : (void)0);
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
 (__builtin_expect(!(cid >= 0 && cid < Ncore), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1023, "cid >= 0 && cid < Ncore") : (void)0);
 pre[cid].lex_lineno = slno;
 pre[cid].lex_fname = f;
 *fnm = '\0';
 if (strlen(f) == 0)
 { char buff[1024];
  (__builtin_expect(!(read_stdin), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1031, "read_stdin") : (void)0);
  set_tmpname(tfn, "af1", sizeof(tfn));
  f = tfn;
  if ((tfd = fopen(f, "w")) == ((void *)0))
  { fprintf(__stderrp, "cannot open tmp file %s\n", f);
   return 0;
  }
  while (fgets(buff, sizeof(buff), __stdinp))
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
 { if ((pre[cid].lex_yyin = open(f, 0x0000)) < 0)
  { if (!view)
   { fprintf(__stderrp, "cannot open file '%s'\n", f);
   }
   return 0;
  }
 } else
 { char *buf;
  int n;
  set_tmpname(fnm, "af2", sizeof(fnm));
  (__builtin_expect(!(cid < N_max), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1083, "cid < N_max") : (void)0);
  n = strlen(CPP)
       + strlen(" ")
       + strlen(Preproc[cid])
       + strlen(" -w -E -x c ")
       + strlen(f)
       + strlen(" > ")
       + strlen(fnm)
       + 8;
  buf = (char *) hmalloc(n, cid, 124);
  __snprintf_chk (buf, n, 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "%s %s -w -E -x %s %s > %s", CPP, Preproc[cid], lang, f, fnm);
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
  if ((pre[cid].lex_yyin = open(fnm, 0x0000)) < 0)
  { fprintf(__stderrp, "cannot open '%s'\n", fnm);
   unlink(fnm);
   return 0;
 } }
 imbalance = process(cid);
 (__builtin_expect(!(pre[cid].lex_pcnt == 0), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1116, "Px.lex_pcnt == 0") : (void)0);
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
  { fprintf(__stderrp, "%d: set_ranges: %p -> %p\n",
    who, (void *) a, (void *) b);
  }
  return;
 }
 if (verbose)
 { printf("cobra: set_ranges %d -> %d count %d span %d\n",
   a->seq, b->seq, count, span);
  if (count == 0)
  { fprintf(__stderrp, "cobra: set_ranges, no input?\n");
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
 { fprintf(__stderrp, "error: the number of cores must be positive\n");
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
 if (!isdigit((uchar) *s))
 { fprintf(__stderrp, "error: usage -N[0-9]+\n");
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
 (__builtin_expect(!(cid >= 0 && cid < Ncore), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1337, "cid >= 0 && cid < Ncore") : (void)0);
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
 (__builtin_expect(!(cid >= 0 && cid < Ncore), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1358, "cid >= 0 && cid < Ncore") : (void)0);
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
 (__builtin_expect(!(cid >= 0 && cid < Ncore), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1387, "cid >= 0 && cid < Ncore") : (void)0);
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
 (__builtin_expect(!(cid >= 0 && cid < Ncore), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1401, "cid >= 0 && cid < Ncore") : (void)0);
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
   __strcpy_chk (a->s, value, __zibra_object_size (a->s, 2 > 1 ? 1 : 0));
   return;
 } }
 a = (ArgList *) emalloc(sizeof(ArgList), 20);
 a->nm = (char *) emalloc(strlen(varname)+1, 21);
 __strcpy_chk (a->nm, varname, __zibra_object_size (a->nm, 2 > 1 ? 1 : 0));
 a->s = (char *) emalloc (strlen(value)+1, 22);
 __strcpy_chk (a->s, value, __zibra_object_size (a->s, 2 > 1 ? 1 : 0));
 a->nxt = cl_var;
 cl_var = a;
}
static int
usage(char *s)
{
 fprintf(__stderrp, "%s %s\n", progname, "Version 5.4 - 13 April 2026");
 fprintf(__stderrp, "unrecognized option -'%s'\n", s);
 fprintf(__stderrp, "usage: %s [-option]* [file]*\n", progname);
 fprintf(__stderrp, "\t-Ada                -- recognize Ada keywords (implies -nocpp)\n");
 fprintf(__stderrp, "\t-allheaderfiles     -- process all header files (also system headers)\n");
 fprintf(__stderrp, "\t-C++                -- recognize C++ keywords\n");
 fprintf(__stderrp, "\t-c \"commands\"       -- execute commands and stop (cf -e, -f)\n");
 fprintf(__stderrp, "\t-c \"m /regex; p\"     -- find tokens matching a regular expr\n");
 fprintf(__stderrp, "\t-comments           -- deprecated (see Comment Handling in the command 'help' response)\n");
 fprintf(__stderrp, "\t-configure dir      -- set and remember the name for the Cobra installation directory\n");
 fprintf(__stderrp, "\t-cpp                -- enable C preprocessing%s\n", no_cpp?"":" (default)");
 fprintf(__stderrp, "\t-cpp=clang          -- enable C preprocessing and use clang instead of gcc\n");
 fprintf(__stderrp, "\t-d and -v -d        -- debug cobra inline program executions\n");
 fprintf(__stderrp, "\t-echo               -- echo script command names when called (eg from query libraries)\n");
 fprintf(__stderrp, "\t-eof                -- omit EOF tokens at the end of files\n");
 fprintf(__stderrp, "\t-eol                -- add EOL tokens at all newlines\n");
 fprintf(__stderrp, "\t-e name             -- print lines with tokens matching name\n");
 fprintf(__stderrp, "\t-e \"token_expr\"     -- print lines matching a token_expr (cf -view)\n");
 fprintf(__stderrp, "\t                       use meta-symbols: ( | ) . * + ?\n");
 fprintf(__stderrp, "\t                       use ^name for not-matching name\n");
 fprintf(__stderrp, "\t                       var-binding:   name:@ident\n");
 fprintf(__stderrp, "\t                       var-reference: :name\n");
 fprintf(__stderrp, "\t                       same as -re, -regex,-expr, see also -pe\n");
 fprintf(__stderrp, "\t-f file             -- execute commands from file and stop (cf -view)\n");
 fprintf(__stderrp, "\t-F file             -- read file names to process from file instead of command line (see also -recursive)\n");
 fprintf(__stderrp, "\t-global             -- allow pattern matches (pe) to cross file boundaries\n");
 fprintf(__stderrp, "\t-html               -- recognize html tags\n");
 fprintf(__stderrp, "\t-i                  -- reserved for tgrep\n");
 fprintf(__stderrp, "\t-Idir, -Dstr, -Ustr -- preprocessing directives\n");
 fprintf(__stderrp, "\t-Java               -- recognize Java keywords\n");
 fprintf(__stderrp, "\t-json               -- generate json output for -pattern/-pe matches (only)\n");
 fprintf(__stderrp, "\t-json+              -- generate more detailed json output for -pattern/-pe matches\n");
 fprintf(__stderrp, "\t-l or -lib          -- list available predefined cobra -f checks\n");
 fprintf(__stderrp, "\t-MaxMem N           -- set the maximum memory use to N MB (default: 24000)\n");
 fprintf(__stderrp, "\t-m or -macros       -- parse text of macros (requires no -cpp)\n");
 fprintf(__stderrp, "\t-n or -nocpp        -- disable all cpp preprocessing%s\n", !no_cpp?"":" (default)");
 fprintf(__stderrp, "\t-noecho             -- do not echo typed characters\n");
 fprintf(__stderrp, "\t-noqualifiers       -- do not tag qualifiers\n");
 fprintf(__stderrp, "\t-noheaderfiles      -- do not process header files\n");
 fprintf(__stderrp, "\t-nostream           -- do not enable default input streaming when reading from stdin\n");
 fprintf(__stderrp, "\t-notypedefs         -- do not process typedefs\n");
 fprintf(__stderrp, "\t-notypes            -- do not tag type names\n");
 fprintf(__stderrp, "\t-Nn                 -- use n threads\n");
 fprintf(__stderrp, "\t-pattern \"tokens\"   -- (or -pat) like -expr but simplified: (|)+? are regular symbols\n");
 fprintf(__stderrp, "\t-pe \"tokens\"        -- same as -pattern: pattern expression matching\n");
 fprintf(__stderrp, "\t                       (|)+? can be turned back into meta-symbols by preceding them with \\\n");
 fprintf(__stderrp, "\t                       * and ] are meta-symbols unless preceded by a space\n");
 fprintf(__stderrp, "\t                       [ is a meta-symbol unless followed by a space\n");
 fprintf(__stderrp, "\t                       a tokenpattern preceded by / is a regular expr, escape with \\\n");
 fprintf(__stderrp, "\t-preserve           -- preserve temporary files in /tmp\n");
 fprintf(__stderrp, "\t-prune              -- after reading in files, remove code between #if 0 and #endif\\\n");
 fprintf(__stderrp, "\t-Python             -- recognize Python keywords\n");
 fprintf(__stderrp, "\t-quiet              -- do not print script commands executed or nr of matches\n");
 fprintf(__stderrp, "\t-recursive \"pattern\" -- use find on pattern to populate a list of files to process (see also -F)\n");
 fprintf(__stderrp, "\t                        eg -recursive '*.[ch]' or -recursive '*.java'\n");
 fprintf(__stderrp, "\t-regex \"expr\"       -- see -e\n");
 fprintf(__stderrp, "\t-runtimes           -- report runtimes of commands executed, if >1s\n");
 fprintf(__stderrp, "\t-solo               -- run a cobra inline program without input files\n");
 fprintf(__stderrp, "\t-scrub              -- produce output in scrub-format\n");
 fprintf(__stderrp, "\t-seed file          -- read JSON formatted output from file to seed initial pattern sets\n");
 fprintf(__stderrp, "\t-showprog           -- show a dot graph of the code generated for the first inline program\n");
 fprintf(__stderrp, "\t-stream N           -- set stdin stream buffer-limit to N  (default %d)\n", stream_lim);
 fprintf(__stderrp, "\t-stream_margin N    -- set stdin window margin to N tokens (default %d)\n", stream_margin);
 fprintf(__stderrp, "\t-stream_override    -- override warning about a non-streamable script\n");
 fprintf(__stderrp, "\t-terse              -- disable output from d, l, and p commands, implies -quiet\n");
 fprintf(__stderrp, "\t-text               -- no token types, just text-strings and symbols\n");
 fprintf(__stderrp, "\t-tgrep              -- reserved for tgrep\n");
 fprintf(__stderrp, "\t-tok                -- only tokenize the input\n");
 fprintf(__stderrp, "\t-u                  -- reserved for tgrep\n");
 fprintf(__stderrp, "\t-version            -- print version number and exit\n");
 fprintf(__stderrp, "\t-v                  -- more verbose\n");
 fprintf(__stderrp, "\t-view -f file       -- show dot-graph of DFA(s) of inline program(s)\n");
 fprintf(__stderrp, "\t-view -e  \"token_expr\" -- show dot-graph of NDFA for expr\n");
 fprintf(__stderrp, "\t-view -pe \"token_expr\" -- show dot-graph of NDFA for pattern expr\n");
 fprintf(__stderrp, "\t-V                  -- print version number and exit\n");
 fprintf(__stderrp, "\t-var name=value     -- set name in def-script to value (cf. -f)\n");
 fprintf(__stderrp, "all arguments starting with -- are passed to standalone backends, e.g. --debug\n");
 return 1;
}
void
list_checkers(void)
{ char buf[1024];
 printf("predefined checks include:\n");
 __memset_chk (buf, 0, sizeof(buf), __zibra_object_size (buf, 0));
 __snprintf_chk (buf, sizeof(buf), 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "ls %s/main > ._cobra_tmp_", C_BASE);
 if (system(buf) >= 0)
 { __snprintf_chk (buf, sizeof(buf), 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "sort ._cobra_tmp_ | grep -v -e .def$ | sed 's;^;  ;'");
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
 (__builtin_expect(!(cid < N_max), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1587, "cid < N_max") : (void)0);
 op = Preproc[cid];
 while ((s = get_work(cid)) != ((void *)0))
 { (void) add_file(s, cid, 1);
  Preproc[cid] = op;
 }
 if (handle_typedefs)
 {
  typedefs(cid);
 }
 return ((void *)0);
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
 return ((void *)0);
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
 (__builtin_expect(!(cid >= 0 && cid < N_max), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1638, "cid >= 0 && cid < N_max") : (void)0);
 return Preproc[cid];
}
void
set_preproc(char *s, int cid)
{
 (__builtin_expect(!(cid >= 0 && cid < N_max), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1645, "cid >= 0 && cid < N_max") : (void)0);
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
 (__builtin_expect(!(cid >= 0 && cid < N_max), 0) ? __assert_rtn(__func__, "cobra_prep.c", 1716, "cid >= 0 && cid < N_max") : (void)0);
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
 if ((fd = fopen(f, "r")) == ((void *)0))
 { return ((void *)0);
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
 if ((fd = fopen(f, "r")) == ((void *)0))
 { return ((void *)0);
 }
 for (n = 1; n <= cnt; n++)
 { if (!fgets(buf, sizeof(buf), fd))
  { fclose(fd);
   return ((void *)0);
  }
  if (buf[0] == '#')
  { n--;
   continue;
  }
  while ((q = strchr(buf, '\n')) || (q = strchr(buf, '\r')))
  { *q = '\0';
  }
  aa[n] = (char *) emalloc(strlen(buf)+1, 111);
  __strcpy_chk (aa[n], buf, __zibra_object_size (aa[n], 2 > 1 ? 1 : 0));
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
 while (isspace((uchar) *p))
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
 { fprintf(__stderrp, "error: the number of \\( (%d) and \\) (%d) meta-symbols don't match\n",
   cnt1, cnt2);
  fprintf(__stderrp, "input: %s\n", e);
  return ((void *)0);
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
 if ((h = getenv("C_TMP")) != ((void *)0))
 { C_TMP = (char *) emalloc(strlen(h)+1, 27);
  __strcpy_chk (C_TMP, h, __zibra_object_size (C_TMP, 2 > 1 ? 1 : 0));
  if (verbose)
  { printf("cobra: using env variable $C_TMP=%s\n", C_TMP);
 } }
 if ((h = getenv("C_BASE")) != ((void *)0))
 { C_BASE = (char *) emalloc(strlen(h)+1, 28);
  __strcpy_chk (C_BASE, h, __zibra_object_size (C_BASE, 2 > 1 ? 1 : 0));
  if (verbose)
  { printf("cobra: using env variable $C_BASE=%s\n", C_BASE);
  }
  return (strlen(C_BASE) > 1);
 }
 if ((h = getenv("HOME")) == ((void *)0))
 { return 0;
 }
 n = strlen(h) + strlen("/.cobra") + 1;
 f = (char *) emalloc(n*sizeof(char), 29);
 __snprintf_chk (f, n, 0, __zibra_object_size (f, 2 > 1 ? 1 : 0), "%s/.cobra", h);
 if ((fd = fopen(f, "r")) == ((void *)0))
 { return 0;
 }
 while (fgets(buf, sizeof(buf), fd) != ((void *)0))
 { if ((h = strrchr(buf, '\n')) != ((void *)0))
  { *h = '\0';
  }
  if ((h = strrchr(buf, '\r')) != ((void *)0))
  { *h = '\0';
  }
  if (strncmp(buf, "Rules:", 6) == 0)
  { h = &buf[6];
   while ((((uchar)*h) == ' ' || ((uchar)*h) == '\t'))
   { h++;
   }
   C_BASE = (char *) emalloc(strlen(h)+1, 30);
   __strcpy_chk (C_BASE, h, __zibra_object_size (C_BASE, 2 > 1 ? 1 : 0));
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
 { fprintf(__stderrp, "usage: cobra -configure dirname\n");
  return 1;
 }
 f = (char *) emalloc(strlen(s) + strlen("/basic.cobra") + 1, 31);
 __sprintf_chk (f, 0, __zibra_object_size (f, 2 > 1 ? 1 : 0), "%s/basic.cobra", s);
 if ((fd = fopen(s, "r")) == ((void *)0))
 { fprintf(__stderrp, "cobra: cannot find '%s/basic.cobra'\n", s);
__zibra_label("F"); fprintf(__stderrp, "cobra: configuration failed\n");
  return 1;
 }
 fclose(fd);
 if ((h = getenv("HOME")) == ((void *)0))
 { fprintf(__stderrp, "cobra: env variable $HOME not set\n");
  __zibra_goto("F");
 }
 f = (char *) emalloc(strlen(h) + strlen("/.cobra") + 1, 32);
 __sprintf_chk (f, 0, __zibra_object_size (f, 2 > 1 ? 1 : 0), "%s/.cobra", h);
 if ((fd = fopen(f, "w")) == ((void *)0))
 { perror("fopen");
  fprintf(__stderrp, "cobra: cannot create ~/.cobra\n");
  __zibra_goto("F");
 }
 fprintf(fd, "Rules: %s/rules\n", s);
 fprintf(fd, "# ncore: 1\n");
 fclose(fd);
 fprintf(__stderrp, "cobra: configuration completed\n");
 return 0;
}
int
main(int argc, char *argv[])
{ int i;
 progname = (char *) emalloc(strlen(argv[0]) + 1, 112);
 __strcpy_chk (progname, argv[0], __zibra_object_size (progname, 2 > 1 ? 1 : 0));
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
    { fprintf(__stderrp, "setting preprocessor to '%s'\n", &argv[1][5]);
     CPP = &argv[1][5];
    }
    break;
     }
     if (strcmp(argv[1], "-comments") == 0)
     { if (verbose)
    { fprintf(__stderrp, "warning: -comments is decprecated (ignored)\n");
    }
    break;
     }
     if (strcmp(argv[1], "-configure") == 0)
     { if (argc <= 2) { fprintf(__stderrp, "error: missing argument for '%s'\n", "-configure"); return usage(argv[1]); };
    return do_configure(argv[2]);
     }
     if (strncmp(argv[1], "-cwe", 4) == 0
     && strstr(progname, "cwe") != ((void *)0))
     { argv[1]++;
    __zibra_goto("cwe_mode");
     }
     if (argc <= 2) { fprintf(__stderrp, "error: missing argument for '%s'\n", "-c"); return usage(argv[1]); };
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
     if (argc <= 2) { fprintf(__stderrp, "error: missing argument for '%s'\n", "-e -re or -regex"); return usage(argv[1]); };
     cobra_texpr = check_negations(argv[2]);
     argc--; argv++;
     if (view)
     { p_debug = 5;
     }
     break;
  case 'f': if (argc <= 2) { fprintf(__stderrp, "error: missing argument for '%s'\n", "-f"); return usage(argv[1]); };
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
  case 'F': if (argc <= 2) { fprintf(__stderrp, "error: missing argument for '%s'\n", "-F"); return usage(argv[1]); };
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
     { fprintf(__stderrp, "error: check tool configuration\n");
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
    if (argc <= 2) { fprintf(__stderrp, "error: missing argument for '%s'\n", "-p"); return usage(argv[1]); };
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
     { if (argc <= 2) { fprintf(__stderrp, "error: missing argument for '%s'\n", "-recursive"); return usage(argv[1]); };
      if (argv[2][0] != '-')
      { if (strchr(argv[2], ';') != ((void *)0))
     { fprintf(__stderrp, "error: invalid argument to -recursive\n");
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
    if (isdigit((uchar) argv[1][0]))
    { stream_lim = atoi(argv[1]);
     printf("cobra: stream limit: %d lines\n", stream_lim);
     break;
      }
     } else if (strcmp(argv[1], "-stream_margin") == 0)
     { argc--; argv++;
    if (isdigit((uchar) argv[1][0]))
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
     { fprintf(__stderrp, "%s\n", "Version 5.4 - 13 April 2026");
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
    __sprintf_chk (z, 0, __zibra_object_size (z, 2 > 1 ? 1 : 0), "%s%s ", backend, &argv[1][2]);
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
 if (strstr(backend, "help") != ((void *)0))
 {
  cobra_main();
  return 0;
 }
 if (!set_base())
 { fprintf(__stderrp, "error: cannot open ~/.cobra : check tool configuration\n");
 }
 if (strstr(progname, "taint") != ((void *)0))
 { handle_typedefs = 0;
 }
 if (strstr(progname, "cwe") != ((void *)0))
 {
__zibra_label("cwe_mode"); no_match = 1;
  if (cobra_target)
  { int n = strlen(cobra_target)+2;
   cwe_args = (char *) emalloc(n*sizeof(char), 34);
   __snprintf_chk (cwe_args, n, 0, __zibra_object_size (cwe_args, 2 > 1 ? 1 : 0), "%s ", cobra_target);
  }
  while (argc > 1
  && strchr(argv[1], '.') == ((void *)0))
  { int n = strlen(argv[1]) + 2;
   char *foo = cwe_args, *goo;
   if (!cwe_args)
   { cwe_args = (char *) emalloc(n*sizeof(char), 35);
    __snprintf_chk (cwe_args, n, 0, __zibra_object_size (cwe_args, 2 > 1 ? 1 : 0), "%s ", argv[1]);
   } else
   { n += strlen(cwe_args) + 1;
    goo = (char *) emalloc(n*sizeof(char), 36);
    __snprintf_chk (goo, n, 0, __zibra_object_size (goo, 2 > 1 ? 1 : 0), "%s%s ", foo, argv[1]);
    cwe_args = goo;
   }
   argc--; argv++;
 } }
 if (cobra_target)
 { if ((strstr(cobra_target, ".c") != ((void *)0)
  && strstr(cobra_target, ".cobra") == ((void *)0))
  || strstr(cobra_target, ".h") != ((void *)0))
  { fprintf(__stderrp, "error: bad filename suffix for: -f %s\n",
    cobra_target);
   cobra_target = (char *) 0;
 } }
 if (strlen(Preproc[0]) > 0 && no_cpp)
 { fprintf(__stderrp, "warning: cpp is off, ignoring '%s'\n", Preproc[0]);
 }
 if (cobra_texpr)
 { if (strstr(cobra_texpr, "EOL") && !eol)
  { if (verbose)
   { fprintf(__stderrp, "%s: enabling -eol\n", progname);
   }
   eol = 1;
  }
  if (strstr(cobra_texpr, "EOF") && !eof)
  { if (verbose)
   { fprintf(__stderrp, "%s: enabling -eof\n", progname);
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
  __strcpy_chk (tmpf, "/tmp/_f_XXXXXX", __zibra_object_size (tmpf, 2 > 1 ? 1 : 0));
  if ((dfd = mkstemp(tmpf)) < 0)
  { fprintf(__stderrp, "error: cannot create tmp file for -recursive option\n");
   return 1;
  }
  close(dfd);
  buf = (char *) emalloc(strlen(recursive) + strlen("find . -type f -name ''") + 1, 113);
  __sprintf_chk (buf, 0, __zibra_object_size (buf, 2 > 1 ? 1 : 0), "find . -type f -name '%s' > %s 2>&1", recursive, tmpf);
  if (verbose)
  { printf("writing file_list to %s\n", tmpf);
  }
  if (system(buf))
  { fprintf(__stderrp, "error: find command (-recursive option) failed\n");
   return 1;
  }
  file_list = tmpf;
 }
 if (file_list)
 { if (argc > 1)
  { fprintf(__stderrp, "%s: error, %d redundant args, starting with '%s'\n",
    progname, argc - 1, argv[1]);
   return 1;
  }
  argv = prep_args(file_list, &argc);
  if (!argv || argc <= 1)
  { fprintf(__stderrp, "%s: error reading '%s'\n", progname, file_list);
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
 { if (strstr(progname, "cobra") != ((void *)0))
  { if (!no_cpp)
   { fprintf(__stderrp, "%s: error: cannot use -cpp with streaming input\n", progname);
   }
   if (Ncore != 1)
   { fprintf(__stderrp, "%s: error: cannot use Ncore>1 with streaming input\n", progname);
   }
   if (no_cpp && Ncore == 1)
   { fprintf(__stderrp, "%s: error: streaming input\n", progname);
    fprintf(__stderrp, "    requires -e, -pe or -f\n");
   }
   return 1;
 } }
 if (read_stdin && !view)
 { if (no_cpp)
  { if (!tgrep)
   { fprintf(__stderrp, "%s: reading stdin\n", progname);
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
  { fprintf(__stderrp, "%s: error: cannot use -cpp when reading stdin\n",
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
