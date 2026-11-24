#include <stdio.h>
#include <stdint.h>
#include <string.h>
typedef unsigned int uint;
typedef unsigned long ulong;
#define get16bits(d) ((((uint32_t)(((const uint8_t *)(d))[1])) << 8) +(uint32_t)(((const uint8_t *)(d))[0]))
uint
hasher(const char *s)
{	int len = strlen(s);
	uint32_t h = len, tmp;
	int rem;

	rem = len & 3;
	len >>= 2;

	for ( ; len > 0; len--)
	{	h  += get16bits(s);
        	tmp = (get16bits(s+2) << 11) ^ h;
        	h   = (h << 16) ^ tmp;
        	s  += 2*sizeof(uint16_t);
		h  += h >> 11;
	}
	switch (rem) {
	case 3: h += get16bits(s);
		h ^= h << 16;
		h ^= s[sizeof(uint16_t)] << 18;
		h += h >> 11;
		break;
	case 2: h += get16bits(s);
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

	return h;	// caller adds &H_MASK
}
static int
fhash(const char *v)
{	unsigned long h = 0x88888EEFL;
 
	while (*v != '\0')
	{	h ^= ((h << 4) ^ (h >> 28))+ *v++;
	}
	return h ^ (h>>12);
}
static inline int
s_hash(const char *p)
{	int h = 0;
	do {	h = (h<<1) ^ (*p++);
	} while (*p != '\0');
	return h;
}
static ulong
hash2_cum(const char *s, const int seq)	// cumulative
{	static uint64_t h = 0;
	static char t = 0;

	if (seq == 0)
	{	t = *s++;
		h = 0x88888EEFL ^ (0x88888EEFL << 31);
	} else	// add a space as separator
	{	h ^= ((h << 7) ^ (h >> (57))) + ' ';
	}
	while (*s != '\0')
	{	h ^= ((h << 7) ^ (h >> (57))) + *s++;
	}
	return ((h << 7) ^ (h >> (57))) ^ t;
}
static ulong
hash2(const char *s)
{
	if (sizeof(ulong) == 8)
	{	uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
		const char t = *s++;

		while (*s != '\0')
		{	h ^= ((h << 7) ^ (h >> (57))) + *s++;
		}
		return ((h << 7) ^ (h >> (57))) ^ t;
	} else
	{	ulong h = 0x88888EEFL;
		const char t = *s++;

		while (*s != '\0')
		{	h ^= ((h << 8) ^ (h >> (24))) + *s++;
		}
		return ((h << 7) ^ (h >> (25))) ^ t;
	}
}
static ulong
hash3(const char *s)	// debugging version of hash2
{
	if (sizeof(ulong) == 8)
	{	uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
		const char t = *s++;
		while (*s != '\0')
		{
			h ^= ((h << 7) ^ (h >> (57))) + *s++;
		}
		return ((h << 7) ^ (h >> (57))) ^ t;
	} else
	{	ulong h = 0x88888EEFL;
		const char t = *s++;

		while (*s != '\0')
		{	h ^= ((h << 8) ^ (h >> (24))) + *s++;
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
