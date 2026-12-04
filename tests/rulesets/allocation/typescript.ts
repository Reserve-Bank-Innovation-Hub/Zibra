// Rule fixture: an allocation outside initialization.
function copyName(name: string): string[] {
    const copy: string[] = new Array(64); // ruleset:match
    return copy;
}
