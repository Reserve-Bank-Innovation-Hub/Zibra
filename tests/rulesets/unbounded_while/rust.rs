// Rule fixture: an unconditional while loop.
fn count_down(mut value: i32) -> i32 {
    while true { // ruleset:match
        value -= 1;
    }
    value
}
