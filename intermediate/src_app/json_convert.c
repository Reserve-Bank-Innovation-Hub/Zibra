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
typedef struct Report Report;
typedef struct Reports Reports;
struct Report {
 char *fnm;
 int lnr;
 char *msg;
 Report *nxt;
};
struct Reports {
 char *nm;
 Report *r;
 Reports *nxt;
};
static Reports *reports;
static unsigned long total_used;
static char *BaseId;
static int alternate;
static void
sarif_rules(void)
{ Reports *w;
 Report *m;
 int cnt = 0;
 char *lastnm = "";
 char *lastmsg = "";
 for (w = reports; w; w = w->nxt)
 for (m = w->r; m; m = m->nxt)
 {
  if (strcmp(w->nm, lastnm) == 0
  && strcmp(m->msg, lastmsg) == 0)
  { continue;
  }
  lastnm = w->nm;
  lastmsg = m->msg;
  printf("            {\n");
  if (alternate)
  { printf("              \"id\": \"%s\",\n", w->nm); cnt++;
  } else
  { printf("              \"id\": \"R%d\",\n", cnt++);
  }
  printf("              \"fullDescription\": {\n");
  if (alternate)
  { printf("                \"text\": \"%s\"\n", m->msg);
  } else
  { printf("                \"text\": \"%s\"\n", w->nm);
  }
  printf("              }\n");
  printf("            }%s\n", w->nxt || m->nxt?",":"");
 }
}
static void
sarif_results(void)
{ Reports *w;
 Report *m;
 int cnt = 0;
 char *lastnm = "";
 char *lastmsg = "";
 if (alternate)
 { cnt--;
 }
 for (w = reports; w; w = w->nxt)
 for (m = w->r; m; m = m->nxt )
 {
  if (alternate)
  { if (strcmp(w->nm, lastnm) != 0
   || strcmp(m->msg, lastmsg) != 0)
   { cnt++;
   }
   lastnm = w->nm;
   lastmsg = m->msg;
  }
  printf("        {\n");
  if (alternate)
  { printf("          \"ruleId\": \"%s\",\n", w->nm);
  } else
  { printf("          \"ruleId\": \"R%d\",\n", cnt);
  }
  printf("          \"ruleIndex\": %d,\n", cnt);
  printf("          \"level\": \"warning\",\n");
  printf("          \"message\": {\n");
  if (alternate)
  { printf("            \"text\": \"%s\"\n", m->msg);
  } else
  { printf("            \"text\": \"%s\"\n", w->nm);
  }
  printf("          },\n");
  printf("          \"locations\": [\n");
  printf("            {\n");
  printf("              \"physicalLocation\": {\n");
  printf("                \"artifactLocation\": {\n");
  printf("                  \"uri\": \"%s\"\n", m->fnm);
  if (BaseId)
  { printf("                  \"uriBaseId\": \"%s\",\n", BaseId);
  }
  printf("                },\n");
  printf("                \"region\": {\n");
  printf("                  \"startLine\": %d", m->lnr);
  if (strncmp(m->msg, "lines ", 6) == 0)
  { int n, x, y;
   n = sscanf(m->msg, "lines %d..%d", &x, &y);
   if (n == 2 && x == m->lnr && y > x)
   { printf(",\n                  \"endLine\": %d\n", y);
   } else
   { printf("\n");
   }
  } else
  { printf("\n");
  }
  printf("                }\n");
  printf("              }\n");
  printf("            }\n");
  printf("          ]\n");
  printf("        }%s\n", w->nxt || m->nxt?",":"");
  if (!alternate)
  { cnt++;
  }
 }
}
void
reformat(const int mode)
{ Reports *r;
 Report *t;
 if (mode == 0)
 {
  printf("<testsuites>\n");
  for (r = reports; r; r = r->nxt)
  { printf("<testsuite name=\"%s\">\n", r->nm);
   printf(" <properties>\n");
   printf("  <property name=\"cobra\" value=\"warning\">\n");
   printf(" </properties>\n");
   for (t = r->r; t; t = t->nxt)
   { printf(" <testcase name=\"match\">\n");
    printf(" <failure message=\"%s\">\n", t->msg);
    printf(" file=%s line=%d\n", t->fnm, t->lnr);
    printf(" </failure>\n");
    printf(" </testcase>\n");
   }
   printf("</testsuite>\n");
  }
  printf("<testsuites>\n");
 } else if (mode == 1)
 {
  printf("{\n");
  printf("  \"version\": \"2.1.0\",\n");
  printf("  \"$schema\": \"http://json.schemastore.org/sarif-2.1.0-rtm.5\",\n");
  printf("  \"runs\": [\n");
  printf("   {\n");
  printf("    \"tool\": {\n");
  printf("      \"driver\": {\n");
  printf("        \"name\": \"Cobra\",\n");
  printf("        \"version\": \"4.8\",\n");
  printf("        \"informationUri\": \"https://github.com/nimble-code/Cobra\",\n");
  printf("        \"rules\": [\n");
   sarif_rules();
  printf("        ]\n");
  printf("      }\n");
  printf("    },\n");
  printf("    \"results\": [\n");
   sarif_results();
  printf("    ]\n");
  printf("   }\n");
  printf("  ]\n");
  printf("}\n");
 } else
 { fprintf((stderr), "mode %d not recognized\n", mode);
 }
}
static void *
emalloc(size_t size, const int who)
{ void *n;
 int p;
 if ((p = size % sizeof(size_t)) > 0)
 { size += sizeof(size_t) - p;
 }
 n = malloc(size * sizeof(char));
 if (!n)
 { fprintf((stderr), "%d: out of memory (%lu bytes - wanted %lu more)\n",
   who, total_used, (unsigned long) size);
  exit(1);
 }
 memset(n, 0, size);
 total_used += (unsigned long) size;
 return n;
}
static Reports *
new_named_set(const char *s)
{ Reports *q;
 for (q = reports; q; q = q->nxt)
 { if (strcmp(q->nm, s) == 0)
  { fprintf((stderr), "warning: set name %s already exists\n", q->nm);
   fprintf((stderr), "         this new copy hides the earlier one\n");
   break;
 } }
 q = (Reports *) emalloc(sizeof(Reports), 1);
 q->nm = (char *) emalloc(strlen(s)+1, 2);
 strcpy(q->nm, s);
 q->nxt = reports;
 reports = q;
 return q;
}
static void
add_report(const char *Type, const char *msg, const char *fnm, const int lnr)
{ Reports *x;
 Report *r;
 for (x = reports; x; x = x->nxt)
 { if (strcmp(x->nm, Type) == 0)
  { break;
 } }
 if (!x)
 { x = new_named_set((const char *) Type);
 }
 r = (Report *) emalloc(sizeof(Report), 3);
 r->fnm = (char *) emalloc(strlen(fnm)+1, 4);
 strcpy(r->fnm, fnm);
 r->lnr = lnr;
 if (msg)
 { r->msg = (char *) emalloc(strlen(msg)+1, 5);
  strcpy(r->msg, msg);
 }
 r->nxt = x->r;
 x->r = r;
}
static int
json_import(const char *f)
{ FILE *fd;
 char *q, buf[1024];
 char fnm[512];
 char Type[512];
 char Msg[512];
 int a, b, c, lnr = -1;
 int ntp = 0;
 int nln = 0;
 int nfl = 0;
 int ncb = 0;
 int phase = 0;
 if ((fd = fopen(f, "r")) == ((void*)0))
 { fprintf((stderr), "cobra: cannot find file '%s'\n", f);
  return 0;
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
    while (*r != '\0' && *r != '"'
    )
    { r++;
    }
    *r = '\0';
    strncpy(Type, q+1, sizeof(Type)-1);
    ntp++;
    if (phase == 1
    && strlen(fnm) > 0 && lnr >= 0)
    { add_report(Type, Msg, fnm, lnr);
     strcpy(Type, "");
     lnr = -1;
   } }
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
    { add_report(Type, Msg, fnm, lnr);
     strcpy(fnm, "");
     lnr = -1;
   } }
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
    { add_report(Type, Msg, fnm, lnr);
     strcpy(fnm, "");
     lnr = -1;
   } }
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
  q = buf;
  if (phase == 0
  && (q = strstr(q, "\"cobra\"")) != ((void*)0))
  { q += strlen("\"cobra\"");
   q = strchr(q, '"');
   if (q
   && strlen(Type) > 0
   && strlen(fnm) > 0
   && lnr >= 0
   && sscanf(q, "\"%d %d %d\"", &a, &b, &c) == 3)
   { add_report(Type, Msg, fnm, lnr);
    ncb++;
    strcpy(fnm, "");
    lnr = -1;
 } } }
 if (phase == 1
 && strlen(Type) > 0
 && strlen(fnm) > 0
 && lnr >= 0)
 { add_report(Type, Msg, fnm, lnr);
 }
 fclose(fd);
 if (phase == 0 && ncb == 0)
 { phase = 1;
  if (ntp == 0 || nfl == 0 || nln == 0)
  { fprintf((stderr), "warning: no useable records found (file, line, or cobra fields missing)\n");
  } else
  { if (nfl != nln || ntp != nfl)
   { fprintf((stderr), "warning: not all records have type, file and line fields\n");
   }
   if ((fd = fopen(f, "r")) != ((void*)0))
   { __zibra_goto("again");
 } } }
 return ntp;
}
static void
usage(void)
{
 fprintf((stderr), "usage: json_convert [options] -f filename.json\n");
 fprintf((stderr), "  -V -- print version number and exit\n");
 fprintf((stderr), "  -v -- prints the nr of valid records read on standard output\n");
 fprintf((stderr), "  -a -- use an alternate output format for SARIF\n");
 fprintf((stderr), "  -junit -- produce output in JUNIT format (default)\n");
 fprintf((stderr), "  -sarif -- produce output in SARIF format\n");
 fprintf((stderr), "  -base=pathname -- add a uriBaseId field set to pathname (SARIF format)\n");
 fprintf((stderr), "   pathname must contain at least one / and no \" characters\n");
 fprintf((stderr), "  -f filename -- read JSON input from filename\n");
 exit(1);
}
int
main(int argc, char *argv[])
{ int ntp = 0;
 int mode = 0;
 int verbose = 0;
 while (argc > 1 && argv[1][0] == '-')
 { switch (argv[1][1]) {
  case 'a':
   alternate = 1 - alternate;
   break;
  case 's':
   if (strcmp(argv[1], "-sarif") == 0)
   { mode = 1;
   } else
   { usage();
   }
   break;
  case 'b':
   if (strncmp(argv[1], "-base=", 6) == 0
   && strlen(argv[1]) > 6
   && strchr(argv[1], '/') != ((void*)0)
   && strchr(argv[1], '\"') == ((void*)0))
   { BaseId = &argv[1][6];
   } else
   { usage();
   }
   break;
  case 'j':
   if (strcmp(argv[1], "-junit") == 0)
   { mode = 0;
   } else
   { usage();
   }
   break;
  case 'f':
   argc--; argv++;
   ntp = json_import(argv[1]);
   break;
  case 'v':
   verbose++;
   break;
  case 'V':
   printf("%s %s\n", argv[0], "Version 1.4 - 23 December 2022");
   exit(0);
  default:
   break;
  }
  argc--; argv++;
 }
 if (ntp > 0)
 { if (verbose)
  { fprintf((stderr), "%d records\n", ntp);
  }
  reformat(mode);
 } else
 { usage();
 }
 return 0;
}
