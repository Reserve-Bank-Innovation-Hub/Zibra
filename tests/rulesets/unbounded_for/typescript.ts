// Rule fixture: a for loop with an empty header.
function spin(value: number): void {
    for (;;) { // ruleset:match
        value += 1;
    }
}
