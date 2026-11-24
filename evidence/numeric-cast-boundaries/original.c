#include <stdio.h>
#include <stdlib.h>
#include <stddef.h>
int print_args(float v) { return (int)v; }
short val2str(float v) { short result=v; return result; }
size_t eval_aname(float v) { return v; }
int get_var(double v) { return (int)v; }
unsigned int mk_var(float v) { return v; }
int main(void) {
 const char *values[]={"0","-0","0.25","-0.25","0.5","-0.5","1.5","-1.5","32767","32768","-32768","-32769","65535","65536","2147483520","2147483647","2147483648","2147483904","-2147483648","-2147483904","4294967040","4294967295","4294967296","9223372036854775807","18446744073709551615","3.402823466e38","-3.402823466e38","1e39","-1e39","1e-50","1.401298464e-45","inf","-inf","nan"};
 for (int i=0;i<(int)(sizeof(values)/sizeof(values[0]));i++) {
  volatile float f=atof(values[i]); volatile double d=atof(values[i]);
  printf("%s %d %d %zu %d %u\n",values[i],print_args(f),val2str(f),eval_aname(f),get_var(d),mk_var(f));
 }
 return 0;
}
