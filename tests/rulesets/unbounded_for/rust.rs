// Rule fixture: an unconditional loop.
fn spin(value: &mut i32) {
    loop { // ruleset:match
        *value += 1;
    }
}
