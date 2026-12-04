// Rule fixture: a function with no assertion.
fn double_value(value: i32) -> i32 { // ruleset:match
    let result = value + value;
    result
}
