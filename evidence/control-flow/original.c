#include <stdio.h>
int forward(int n) { int r=1; if(n<0) goto negative; if(n==0) goto done; r=n*3; goto done; negative: r=-n; done: return r; }
int backward(int n) { int i=0,r=0; again: if(i>=n) goto done; r+=i++; goto again; done: return r; }
int loops(int n) { int r=0; for(int i=0;i<n;i++) { if(i%2) continue; int j=0; while(j<4) { j++; if(j==2) continue; if(i+j>12) goto done; if(j==4) break; r+=i+j; } } done: return r; }
int fallthrough(int n) { int r=0; switch(n%5) { case 0: r+=1; case 1: r+=2; goto done; case 2: r+=4; case 3: r+=8; break; default: r=16; } r+=32; done: return r; }
int shadows(int n) { int x=n,r=0; { int x=100+n; if(n&1) goto inside; x+=7; inside: r+=x; } x++; return r+x; }
int statics(int n) { static int calls=0; calls++; if(n<0) goto finish; calls+=n; finish: return calls; }
int effect=0;
int initializer(int n) { if(n&1) goto after; int x=++effect; (void)x; after: return effect; }
int do_switch(int n) { int i=0,r=0; do { i++; switch(i%3) { case 0: continue; case 1: r+=1; break; default: r+=2; } if(i>n) goto done; } while(i<8); done: return r; }
int main(void) { for(int n=-3;n<=20;n++) printf("%d %d %d %d %d %d %d %d %d\n",n,forward(n),backward(n),loops(n),fallthrough(n),shadows(n),statics(n),initializer(n),do_switch(n)); return 0; }
