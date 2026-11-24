// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
// D is exempt from the static-allocation rule.
size_t fact(size_t n) {                   // expect: assertions explicit_integer recursion
    return n == 0 ? 1 : n * fact(n - 1);
}
void spin() {                             // expect: assertions
    while (true) {}                       // expect: loop_bound
    scope (exit) {}
}
void exempt() {                           // expect: assertions
    auto p = new int[4];
    auto q = malloc(4);
}
