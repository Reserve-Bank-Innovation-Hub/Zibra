// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
#include <stdlib.h>
#include <string.h>
#include <assert.h>
void forever(void) {                        // expect: assertions
    while (1) {}                            // expect: loop_bound
    for (;;) {}                             // expect: loop_bound
}
void copy(char *d, const char *s) {         // expect: assertions
    strcpy(d, s);                           // expect: unsafe_call
    char *p = malloc(8);                    // expect: allocation
    free(p);                                // expect: allocation
    /* malloc(1) in a comment */
    const char *t = "malloc(1) in a string";
    (void) t;
}
unsigned fact(unsigned n) {                 // expect: assertions recursion
    return n ? n * fact(n - 1) : 1;
}
void checked(int a) {                       // expect: explicit_integer
    assert(a > 0);
    assert(a < 9);
}
