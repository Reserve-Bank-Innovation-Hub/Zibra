#include <stdio.h>
#include <limits.h>
int eval_prog(int a,int b,int op) { if(op==0) return a<<b; if(op==1) return a>>b; return a%b; }
int main(void) {
 int values[]={0,1,-128,INT_MIN};
 for (int count=-128;count<128;count++) {
  for(int i=0;i<4;i++) {
   volatile int value=values[i], shift=count, positive=3, negative=-3;
   printf("%d %d %d %d %d %d\n",count,value,eval_prog(value,shift,0),eval_prog(value,shift,1),eval_prog(value,positive,2),eval_prog(value,negative,2));
  }
 }
 return 0;
}
