// Rule fixture: an unconditional while loop.
func countDown(value: Int) -> Int {
    var current = value
    while true { // ruleset:match
        current -= 1
    }
    return current
}
