// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
fun fact(n: Long): Long {                 // expect: assertions recursion
    return if (n == 0L) 1 else n * fact(n - 1)
}
fun String.shout(): String {              // expect: assertions
    while (true) {}                       // expect: loop_bound
}
fun <T> checked(x: T): T {
    require(x != null)
    check(x != null)
    return x
}
fun short() = 1
