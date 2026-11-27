#include <limits.h>
#include "../../../reference/upstream/src/cobra.h"
#include "../../../reference/upstream/src/cobra_prog.h"
typedef struct Arr_var	Arr_var;
typedef struct Arr_el	Arr_el;
typedef struct Alist	Alist;

struct Arr_el {		// an array element
	uint	 h;	// the full hash of a_index
	char	*a_index; // the array index
	int	 len;	// maximum length if string
	int	 val;	// VAL -- integer value
	char	*s;	// STR -- string value
	Prim	*p;	// PTR -- token reference
	Arr_el	*forw;	// doubly-linked list of all elements in array
	Arr_el  *back;	// doubly-linked list
	Arr_el	*nxt;	// linked list, e.g. in free_els
};

struct Arr_var {	// Basename[A_Index] == A_Value
	char	*name;	// array basename
	int	len;	// max length of name
	uint	size;	// nr of current elements
 #ifdef STATS
	uint	maxsize; // when generating statistics
 #endif
	int 	cdepth;	// fct call depth where defined
	int	unified; // should a_unify only once
	Renum	typ;	// type of values stored, e.g. VAL, STR, PTR
	uint	h_mask;	// mask for indexing ht
	uint	h_limit; // when to resize ht
	Arr_el	*all;	// doubly-linked list of all elements in array
	Arr_el	**ht;	// linked list of H_SIZE elements, by hash
	Arr_var	*nxt;	// linked list of array variables (typically short)
};

struct Alist {	// list of all array names across cores
	const char *nm;	// just the names
	Alist	*nxt;
};

static const char *
looktyp(Renum x)
{	const char *s;

	switch (x) {
	case UNDEF: s = "undefined"; break;
	case VAL:   s = "value";     break;
	case STR:   s = "string";    break;
	case PTR:   s = "pointer";   break;
	default:    s = "?";         break;
	}
	return s;
}
static Arr_var storage;
static Arr_el element;
static Arr_var *find_array(const char *name,int ix,int create) { (void)name; (void)ix; (void)create; return &storage; }
static Arr_el *find_array_element(const char *name,const char *key,int ix) { (void)name; (void)key; (void)ix; return &element; }
int
incr_aname_el(Lextok *p, Rtype *ts, const int tp, Rtype *rv, const int ix)
{	Arr_var *a;
	Arr_el  *e;
	char *nm = p->s;	// p->s  = array name
	char *el = ts->s;	// ts->s = index type and value

	a = find_array(nm, ix, 1);	// create if it doesn't exist
	if (a->typ && a->typ != VAL)
	{	printf("array %s converted from type \"%s\" to \"value\"\n",
			a->name, looktyp(a->typ));
	}
	a->typ = VAL;

	e = find_array_element(nm, el, ix);
	if (!e)
	{	return 0;
	}

	rv->rtyp = VAL;
	if (tp == INCR)
	{	e->val++;
	} else if (tp == DECR)
	{	e->val--;
	} else
	{	// cannot happen
	}
	rv->val = e->val;

	return 1;
}
int main(void) {
 const char *values[]={"0","1","-1","2147483644","2147483645","2147483646","2147483647","-2147483648","-2147483647","-2147483646","-2147483645"};
 Lextok token={0}; Rtype key={0},result={0}; token.s="a"; key.s="k"; storage.typ=VAL;
 for(int i=0;i<11;i++) for(int direction=0;direction<2;direction++) {
  element.val=strtol(values[i],0,10);
  for(int step=0;step<4;step++) {
   int ok=incr_aname_el(&token,&key,direction?DECR:INCR,&result,0);
   printf("%d %d %d %d %d %.0f\n",i,direction,step,ok,element.val,(double)result.val);
  }
 }
 return 0;
}
