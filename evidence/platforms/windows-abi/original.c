extern long long consume_ints(int, __builtin_va_list);
extern double consume_doubles(int, __builtin_va_list);
static void debugbreak(void) { __asm__ __volatile__("int {$}3":); }
static void fastfail(unsigned int _Code) { __asm__ __volatile__("int {$}0x29"::"c"(_Code)); __builtin_unreachable(); }
static long long isum(int count, ...) {
  __builtin_va_list ap; __builtin_va_start(ap, count);
  long long total=consume_ints(count,ap);
  __builtin_va_end(ap); return total;
}
static long long fixed_many(int a, int b, int c, int d, int count, ...) {
  __builtin_va_list ap; __builtin_va_start(ap, count);
  long long total=a+b+c+d+consume_ints(count,ap);
  __builtin_va_end(ap); return total;
}
static double dsum(int count, ...) {
  __builtin_va_list ap; __builtin_va_start(ap, count);
  double total=consume_doubles(count,ap);
  __builtin_va_end(ap); return total;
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