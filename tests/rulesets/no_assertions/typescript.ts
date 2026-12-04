// Rule fixture: a function with no assertion.
function doubleValue(value: number): number { // ruleset:match
    const result = value + value;
    return result;
}
