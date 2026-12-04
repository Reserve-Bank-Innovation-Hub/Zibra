// Rule fixture: a function with no assertion.
func doubleValue(_ value: Int) -> Int { // ruleset:match
    let result = value + value
    return result
}
