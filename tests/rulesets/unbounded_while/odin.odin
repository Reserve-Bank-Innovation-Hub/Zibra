// Rule fixture: a constant loop condition.
count_down :: proc(value: int) -> int {
    current := value
    for true { // ruleset:match
        current -= 1
    }
    return current
}
