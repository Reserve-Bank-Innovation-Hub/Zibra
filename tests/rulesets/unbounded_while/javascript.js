// Rule fixture: an unconditional while loop.
function countDown(value) {
    while (true) { // ruleset:match
        value -= 1;
    }
    return value;
}
