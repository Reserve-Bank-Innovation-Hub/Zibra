// Rule fixture: a procedure with no assertion.
double_value :: proc(value: int) -> int { // ruleset:match
    result := value + value
    return result
}
