// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
#include <cassert>
void make() {                               // expect: assertions
    int *p = new int(3);                    // expect: allocation explicit_integer
    delete p;                               // expect: allocation
}
unsigned fact(unsigned n) {                 // expect: assertions recursion
    return n ? n * fact(n - 1) : 1;
}
