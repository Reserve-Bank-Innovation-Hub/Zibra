// Rule fixture: an unconditional for loop.
spin :: proc(value: ^int) {
    for { // ruleset:match
        value^ += 1
    }
}
