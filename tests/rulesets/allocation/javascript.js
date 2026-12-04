// Rule fixture: an allocation outside initialization.
function copyName(name) {
    const copy = new Array(64); // ruleset:match
    return copy;
}
