extern void __zibra_debugbreak(void);
extern void __zibra_fastfail(unsigned int);
extern long long consume_ints(int, __builtin_va_list);
extern double consume_doubles(int, __builtin_va_list);
static void debugbreak(void) { __zibra_debugbreak(); }
static void fastfail(unsigned int _Code) { __zibra_fastfail(_Code); __builtin_unreachable(); }
static long long isum(int count, ...) ;
static long long __zibra_va_isum(int count, __builtin_va_list __zibra_incoming_varargs) {
  __builtin_va_list ap; (ap = __zibra_incoming_varargs);
  long long total=consume_ints(count,ap);
  ((void)0); return total;
}

static long long fixed_many(int a, int b, int c, int d, int count, ...) ;
static long long __zibra_va_fixed_many(int a, int b, int c, int d, int count, __builtin_va_list __zibra_incoming_varargs) {
  __builtin_va_list ap; (ap = __zibra_incoming_varargs);
  long long total=a+b+c+d+consume_ints(count,ap);
  ((void)0); return total;
}

static double dsum(int count, ...) ;
static double __zibra_va_dsum(int count, __builtin_va_list __zibra_incoming_varargs) {
  __builtin_va_list ap; (ap = __zibra_incoming_varargs);
  double total=consume_doubles(count,ap);
  ((void)0); return total;
}

extern int actual_windows_symbol(int);
extern int renamed(int) __asm__("actual_windows_symbol");
long long probe(int mode) {
  switch(mode) {
    case 0: return isum(0);
    case 1: return isum(1,7LL);
    case 2: return isum(7,1LL,2LL,3LL,4LL,5LL,6LL,7LL);
    case 3: return (long long)(100*dsum(6,1.5,2.25,3.5,4.0,5.0,0.0));
    case 4: return fixed_many(10,20,30,40,2,7LL,8LL);
    case 6: debugbreak(); return 13;
    case 7: fastfail(19);
    default: return renamed(32);
  }
}