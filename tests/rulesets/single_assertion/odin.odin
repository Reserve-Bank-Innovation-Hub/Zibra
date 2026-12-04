// Rule fixture: a procedure with exactly one assertion.
halve :: proc(value: int) -> int { // ruleset:match
    assert(value % 2 == 0)
    return value / 2
}
