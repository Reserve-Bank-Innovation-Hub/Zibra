// Rule fixture: a function with exactly one assertion.
function halve(value: number): number { // ruleset:match
    console.assert(value % 2 === 0);
    return value / 2;
}
