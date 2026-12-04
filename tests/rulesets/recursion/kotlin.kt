// Rule fixture: a function that calls itself.
fun factorial(n: Int): Int { // ruleset:match
    if (n <= 1) {
        return 1
    }
    return n * factorial(n - 1)
}
