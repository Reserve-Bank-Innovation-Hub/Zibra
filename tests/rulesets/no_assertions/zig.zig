// Rule fixture: a function with no assertion.
fn double_value(value: i32) i32 { // ruleset:match
    const result = value + value;
    return result;
}
