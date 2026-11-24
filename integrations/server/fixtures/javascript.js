// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
function fact(n) {                        // expect: assertions recursion
    return n === 0 ? 1 : n * fact(n - 1);
}
function spin() {                         // expect: assertions
    while (true) {}                       // expect: loop_bound
    for (;;) {}                           // expect: loop_bound
    try { } catch (e) { }
}
function checked(a) {
    console.assert(a);
    assert.ok(a);
}
