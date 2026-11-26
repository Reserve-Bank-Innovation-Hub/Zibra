// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
function fact(n: number): number {        // expect: assertions recursion
    return n === 0 ? 1 : n * fact(n - 1);
}
class Demo {
    spin(): void {                        // expect: assertions
        while (true) {}                   // expect: loop_bound
    }
}
