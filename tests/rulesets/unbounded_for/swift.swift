// Rule fixture: an unconditional repeat loop.
func spin(_ value: inout Int) {
    repeat { // ruleset:match
        value += 1
    } while true
}
