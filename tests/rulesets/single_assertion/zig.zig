// Rule fixture: a function with exactly one assertion.
fn halve(value: i32) i32 { // ruleset:match
    assert(value % 2 == 0);
    return @divTrunc(value, 2);
}
