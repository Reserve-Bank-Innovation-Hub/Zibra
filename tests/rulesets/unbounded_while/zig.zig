// Rule fixture: an unconditional while loop.
pub fn countDown(start: i32) i32 {
    var value = start;
    while (true) { // ruleset:match
        value -= 1;
    }
    return value;
}
