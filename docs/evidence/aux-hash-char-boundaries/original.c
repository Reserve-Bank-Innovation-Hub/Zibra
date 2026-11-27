#include <stdio.h>
#include <stdint.h>
#include <string.h>
static uint64_t
hash2_cum(const char *s, const int seq) // cumulative
{	static uint64_t h = 0;
	static char t = 0;

	if (seq == 0)
	{	t = *s++;
		h = 0x88888EEFL ^ (0x88888EEFL << 31);
	} else  // add a space as separator
	{	h ^= ((h << 7) ^ (h >> (57))) + ' ';
	}
	while (*s != '\0')
	{	h ^= ((h << 7) ^ (h >> (57))) + *s++;
	}
	return ((h << 7) ^ (h >> (57))) ^ t;
}
int
hash_s(char *v)
{	unsigned int h = 0x88888EEFL;
 
	while (*v != '\0')
	{	h ^= ((h << 4) ^ (h >> 28))+ *v++;
	}
	return (int) (h ^ (h>>12));
}
static unsigned int
t_hash(const char *s)
{	unsigned int h = 0x88888EEFL;
	const char t = *s++;

	while (*s != '\0')
	{	h ^= ((h << 8) ^ (h >> (24))) + *s++;
	}
	return ((h << 7) ^ (h >> (25))) ^ t;
}
int main(void) {
 for (int byte=0; byte<256; byte++) {
  for (int count=1; count<=9; count++) {
   char bytes[12]={0}; memset(bytes,byte,count);
   uint64_t start=hash2_cum(bytes,0); uint64_t next=hash2_cum("suffix",1);
   printf("%d %d %d %u %lu %lu\n",byte,count,hash_s(bytes),t_hash(bytes),start,next);
  }
 }
 return 0;
}
