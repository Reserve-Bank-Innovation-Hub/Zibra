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
typedef unsigned int uint;
typedef unsigned long ulong;
uint
hasher(const char *s)
{ int len = strlen(s);
 uint32_t h = len, tmp;
 int rem;
 rem = len & 3;
 len >>= 2;
 for ( ; len > 0; len--)
 { h += ((((uint32_t)(((const uint8_t *)(s))[1])) << 8) +(uint32_t)(((const uint8_t *)(s))[0]));
         tmp = (((((uint32_t)(((const uint8_t *)(s+2))[1])) << 8) +(uint32_t)(((const uint8_t *)(s+2))[0])) << 11) ^ h;
         h = (h << 16) ^ tmp;
         s += 2*sizeof(uint16_t);
  h += h >> 11;
 }
 switch (rem) {
 case 3: h += ((((uint32_t)(((const uint8_t *)(s))[1])) << 8) +(uint32_t)(((const uint8_t *)(s))[0]));
  h ^= h << 16;
  h ^= s[sizeof(uint16_t)] << 18;
  h += h >> 11;
  break;
 case 2: h += ((((uint32_t)(((const uint8_t *)(s))[1])) << 8) +(uint32_t)(((const uint8_t *)(s))[0]));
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
static int
fhash(const char *v)
{ unsigned long h = 0x88888EEFL;
 while (*v != '\0')
 { h ^= ((h << 4) ^ (h >> 28))+ *v++;
 }
 return h ^ (h>>12);
}
static inline int
s_hash(const char *p)
{ int h = 0;
 do { h = (h<<1) ^ (*p++);
 } while (*p != '\0');
 return h;
}
static ulong
hash2_cum(const char *s, const int seq)
{ static uint64_t h = 0;
 static char t = 0;
 if (seq == 0)
 { t = *s++;
  h = 0x88888EEFL ^ (0x88888EEFL << 31);
 } else
 { h ^= ((h << 7) ^ (h >> (57))) + ' ';
 }
 while (*s != '\0')
 { h ^= ((h << 7) ^ (h >> (57))) + *s++;
 }
 return ((h << 7) ^ (h >> (57))) ^ t;
}
static ulong
hash2(const char *s)
{
 if (sizeof(ulong) == 8)
 { uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
  const char t = *s++;
  while (*s != '\0')
  { h ^= ((h << 7) ^ (h >> (57))) + *s++;
  }
  return ((h << 7) ^ (h >> (57))) ^ t;
 } else
 { ulong h = 0x88888EEFL;
  const char t = *s++;
  while (*s != '\0')
  { h ^= ((h << 8) ^ (h >> (24))) + *s++;
  }
  return ((h << 7) ^ (h >> (25))) ^ t;
 }
}
static ulong
hash3(const char *s)
{
 if (sizeof(ulong) == 8)
 { uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
  const char t = *s++;
  while (*s != '\0')
  {
   h ^= ((h << 7) ^ (h >> (57))) + *s++;
  }
  return ((h << 7) ^ (h >> (57))) ^ t;
 } else
 { ulong h = 0x88888EEFL;
  const char t = *s++;
  while (*s != '\0')
  { h ^= ((h << 8) ^ (h >> (24))) + *s++;
  }
  return ((h << 7) ^ (h >> (25))) ^ t;
 }
}
int main(void) {
 for (int byte=0; byte<256; byte++) {
  for (int count=1; count<=9; count++) {
   char bytes[12]={0}; memset(bytes,byte,count);
   ulong start=hash2_cum(bytes,0); ulong next=hash2_cum("suffix",1);
   printf("%d %d %u %d %d %lu %lu %lu %lu\n",byte,count,hasher(bytes),fhash(bytes),s_hash(bytes),hash2(bytes),hash3(bytes),start,next);
  }
 }
 return 0;
}
