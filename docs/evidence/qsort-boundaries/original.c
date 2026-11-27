#define main upstream_example_main
#include "../../../reference/upstream/rules/version5/parallel_sort/qsort.c"
#undef main
#include <limits.h>
int main(void) {
 int arrays[6][8]={{0},{42},{1,2,3,4,5,6,7,8},{8,7,6,5,4,3,2,1},{2,2,1,1,2,0,0,2},{INT_MAX,INT_MIN,0,-1,1,INT_MIN,INT_MAX,0}};
 int counts[6]={0,1,8,8,8,8};
 for(int c=0;c<6;c++) { printf("case %d\n",c); quickSort(arrays[c],0,counts[c]-1); printArray(arrays[c],counts[c]); }
 return 0;
}
