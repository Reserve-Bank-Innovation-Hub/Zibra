// Rule fixture: a function that calls itself.
fn factorial(n: u32) u32 { // ruleset:match
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}
