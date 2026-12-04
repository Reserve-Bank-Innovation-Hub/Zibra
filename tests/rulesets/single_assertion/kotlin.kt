// Rule fixture: a function with exactly one assertion.
fun halve(value: Int): Int { // ruleset:match
    require(value % 2 == 0)
    return value / 2
}
