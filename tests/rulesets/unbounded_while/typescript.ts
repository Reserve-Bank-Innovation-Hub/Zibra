// Rule fixture: an unconditional while loop.
function countDown(value: number): number {
    while (true) { // ruleset:match
        value -= 1;
    }
    return value;
}
