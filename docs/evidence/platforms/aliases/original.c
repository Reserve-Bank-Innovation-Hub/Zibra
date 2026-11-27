extern int abi(int) __asm("_actual$ABI");
extern void (*signal(int, void (*)(int)))(int);
int probe(void) { signal(2, (void (*)(int))1); return abi(1); }
