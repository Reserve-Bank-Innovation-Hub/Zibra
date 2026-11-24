extern int printf(const char *, ...);
extern void (*signal(int, void (*)(int)))(int);
extern int raise(int);
static int effects;
static char *effect(char *p) { effects++; return p; }
int main(int argc, char **argv) {
    char local[8];
    struct { char first[4]; char last[8]; } object;
    char *alias = object.first;
    int mode = argc > 1 ? argv[1][0] - '0' : 0;
    if (mode == 0) {
        printf("%lu %lu %lu %lu %lu %lu\n", __builtin_object_size(local,1), __builtin_object_size(object.first,1), __builtin_object_size(object.last,1), __builtin_object_size(alias,1), __builtin_object_size(object.first+1,1), __builtin_object_size(&object.first[1],1));
        __builtin___strcpy_chk(local, "abc", __builtin_object_size(local,1));
        printf("%s\n", local);
    } else if (mode == 1) {
        __builtin___strcpy_chk(object.first, "12345", __builtin_object_size(object.first,1));
        printf("%s\n", object.first);
    } else if (mode == 2) {
        __builtin___sprintf_chk(local, 0, __builtin_object_size(local,1), "%s", "0123456789");
        printf("%s\n", local);
    } else if (mode == 3) {
        __builtin___memset_chk(local, 'x', 20, __builtin_object_size(local,0));
        printf("%s\n", local);
    } else if (mode == 4) {
        alias = local;
        unsigned long post = __builtin_object_size(alias++,1);
        unsigned long called = __builtin_object_size(effect(local),1);
        printf("%lu %ld %lu %d\n",post,(long)(alias-local),called,effects);
    } else {
        unsigned long prior = (unsigned long)signal(12, (void (*)(int))1);
        int raised = raise(12);
        unsigned long ignored = (unsigned long)signal(12, (void (*)(int))0);
        printf("%lu %d %lu\n", prior, raised, ignored);
    }
    return 0;
}
