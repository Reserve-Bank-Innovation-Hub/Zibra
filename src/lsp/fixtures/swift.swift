// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
func fact(_ n: Int) -> Int {              // expect: assertions explicit_integer recursion
    return n == 0 ? 1 : n * fact(n - 1)
}
func spin() {                             // expect: assertions
    while true {}                         // expect: loop_bound
}
func checked<T>(_ x: T) -> T {
    precondition(true)
    assert(true)
    return x
}
