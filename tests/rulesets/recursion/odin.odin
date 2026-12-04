// Rule fixture: a procedure that calls itself.
factorial :: proc(n: int) -> int { // ruleset:match
    if n <= 1 {
        return 1
    }
    return n * factorial(n - 1)
}
