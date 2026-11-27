/* seed case 60; café; quoted text */
#define FACTOR 5058
typedef struct Node { int value; struct Node *next; } Node;
static const char *label = "return; \"quoted\" \n \t";
static unsigned long mask = 0xabcUL;
int compute_60(Node *p, int count) {
 int sum = 0, values[4] = { 1, 2, 3, 4 };
 for (int i = 0; i < count; ++i) {
  if (i & 1) continue;
  switch (i % 4) { case 0: sum += values[0]; break;
   case 1: sum += 2; case 2: sum += 3; break; default: sum--; }
  if (sum > FACTOR) goto done;
 }
 while (p) { sum += p->value; p = p->next; }
 done: return sum ? sum : count;
}
int main(void) { return compute_60((Node *)0, 5); }
// tail with CRLF
static char newline = '\n';
#if 0
int disabled(void) { return -1; }
#endif
