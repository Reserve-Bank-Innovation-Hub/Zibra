#include "../../../reference/upstream/src/cobra_pre.h"
#include <limits.h>
int Ncore=1;
static Pre storage;
Pre *pre=&storage;
size_t *hmalloc(size_t bytes, const int cid, const int tag) { (void)cid; (void)tag; return (size_t *)calloc(1,bytes); }
static inline int
s_hash(const char *p)
{	int h = 0;
	do {	h = (h<<1) ^ (*p++);
	} while (*p != '\0');
	return h;
}
static void
record_typename(Prim *c, int cid)	// single-core
{	// if we see p again, change its typ to "type"
	Typedef *t;
	Stack   *n;
	char	*p     = c->txt;
	char	 level = c->curly;
	int	 nah;

	n = (Stack *) hmalloc(sizeof(Stack), cid, 125);
	n->nm = p;
	n->na = s_hash(p);
	nah = n->na & (NAHASH-1);

	assert(cid >= 0 && cid < Ncore);
	if (Px.lex_tps[nah]
	&&  Px.lex_tps[nah]->level == level)
	{	n->nxt = Px.lex_tps[nah]->lst;
		Px.lex_tps[nah]->lst = n;
	} else
	{	t = (Typedef *) hmalloc(sizeof(Typedef), cid, 126);
		t->level = level;
		t->lst = n;
		t->up = Px.lex_tps[nah];
		Px.lex_tps[nah] = t;
	}
}
static void
scope_up(int level, int cid)	// single-core
{	int nah;

	assert(cid >= 0 && cid < Ncore);
	for (nah = 0; nah < NAHASH; nah++)
	{	while (Px.lex_tps[nah]
		&&     Px.lex_tps[nah]->level > level)
		{	// could recycle lex_tps and lex_tps->lst
			Px.lex_tps[nah] = Px.lex_tps[nah]->up;
	}	}
}
int main(void) {
 assert(CHAR_MIN == -128);
 for (int depth=-512; depth<=512; depth++) {
  memset(pre,0,sizeof(*pre)); Prim token={0}; token.txt="Name"; token.curly=depth;
  int slot=s_hash(token.txt)&(NAHASH-1);
  record_typename(&token,0); Typedef *first=pre->lex_tps[slot]; int level=first->level;
  record_typename(&token,0);
  assert(pre->lex_tps[slot]==first && first->lst->nxt && !first->up);
  scope_up(depth-1,0);
  printf("%d %d %d\n",depth,level,pre->lex_tps[slot]!=NULL);
 }
 return 0;
}
