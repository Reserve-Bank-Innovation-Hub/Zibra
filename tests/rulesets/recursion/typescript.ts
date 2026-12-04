// Rule fixture: a function that calls itself.
function factorial(n: number): number { // ruleset:match
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}
