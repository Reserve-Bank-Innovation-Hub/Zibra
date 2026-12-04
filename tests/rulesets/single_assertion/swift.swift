// Rule fixture: a function with exactly one assertion.
func halve(_ value: Int) -> Int { // ruleset:match
    assert(value % 2 == 0)
    return value / 2
}
