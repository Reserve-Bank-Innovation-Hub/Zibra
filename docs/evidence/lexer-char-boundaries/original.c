#include <stdio.h>
#include <string.h>
#include <assert.h>
#include <limits.h>
#include "../../../reference/upstream/src/cobra_pre.h"
int Ncore=1;
static Pre storage;
Pre *pre=&storage;
static int
nextchar(int cid)
{	int n, m;

	assert(cid >= 0 && cid < Ncore);
	if (Px.lex_pcnt > 0)
	{	n = Px.lex_pback[ --(Px.lex_pcnt) ];
	} else
	{	if (Px.lex_put >= Px.lex_got)
		{	Px.lex_put = 0;
			Px.lex_got = (int)
				read(Px.lex_yyin,
				     &Px.lex_in,
				     sizeof(Px.lex_in));

			if (Px.lex_got <= 0)
			{	return EOF;
		}	}
		m = Px.lex_put++;
		assert(m < NIN);
		n = Px.lex_in[m];
	}

	if (n == '\n')
	{	Px.lex_lineno++;
	}

	return n;
}

static void
pushback(int n, int cid)
{
	assert(cid >= 0 && cid < Ncore);
	Px.lex_pback[ Px.lex_pcnt++ ] = n;
	assert(Px.lex_pcnt < 8);

	if (n == '\n')
	{	Px.lex_lineno--;
	}
}


int main(void) {
 assert(CHAR_MIN == -128 && CHAR_MAX == 127);
 for (int byte=0; byte<256; byte++) {
  memset(pre,0,sizeof(*pre)); pre->lex_got=1; pre->lex_in[0]=(char)byte;
  int direct=nextchar(0); int line=pre->lex_lineno;
  pushback(byte,0); int pending=pre->lex_pcnt; int after_push=pre->lex_lineno;
  int pushed=nextchar(0);
  printf("%d %d %d %d %d %d %d\n",byte,direct,pushed,pending,pre->lex_pcnt,line,after_push);
 }
 memset(pre,0,sizeof(*pre)); pushback(EOF,0); printf("eof %d\n",nextchar(0));
 pre->lex_yyin=-1; printf("read-error %d\n",nextchar(0));
 return 0;
}
