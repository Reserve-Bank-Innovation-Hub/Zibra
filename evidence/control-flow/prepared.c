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
int forward(int n) { int r=1; if(n<0) __zibra_goto("negative"); if(n==0) __zibra_goto("done"); r=n*3; __zibra_goto("done"); __zibra_label("negative"); r=-n; __zibra_label("done"); return r; }
int backward(int n) { int i=0,r=0; __zibra_label("again"); if(i>=n) __zibra_goto("done"); r+=i++; __zibra_goto("again"); __zibra_label("done"); return r; }
int loops(int n) { int r=0; for(int i=0;i<n;i++) { if(i%2) continue; int j=0; while(j<4) { j++; if(j==2) continue; if(i+j>12) __zibra_goto("done"); if(j==4) break; r+=i+j; } } __zibra_label("done"); return r; }
int fallthrough(int n) { int r=0; switch(n%5) { case 0: r+=1; case 1: r+=2; __zibra_goto("done"); case 2: r+=4; case 3: r+=8; break; default: r=16; } r+=32; __zibra_label("done"); return r; }
int shadows(int n) { int x=n,r=0; { int x=100+n; if(n&1) __zibra_goto("inside"); x+=7; __zibra_label("inside"); r+=x; } x++; return r+x; }
int statics(int n) { static int calls=0; calls++; if(n<0) __zibra_goto("finish"); calls+=n; __zibra_label("finish"); return calls; }
int effect=0;
int initializer(int n) { if(n&1) __zibra_goto("after"); int x=++effect; (void)x; __zibra_label("after"); return effect; }
int do_switch(int n) { int i=0,r=0; do { i++; switch(i%3) { case 0: continue; case 1: r+=1; break; default: r+=2; } if(i>n) __zibra_goto("done"); } while(i<8); __zibra_label("done"); return r; }
int main(void) { for(int n=-3;n<=20;n++) printf("%d %d %d %d %d %d %d %d %d\n",n,forward(n),backward(n),loops(n),fallthrough(n),shadows(n),statics(n),initializer(n),do_switch(n)); return 0; }
