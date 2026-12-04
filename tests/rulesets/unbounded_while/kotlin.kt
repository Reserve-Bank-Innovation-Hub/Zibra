// Rule fixture: an unconditional while loop.
fun countDown(value: Int): Int {
    while (true) { // ruleset:match
        value -= 1
    }
    return value
}
