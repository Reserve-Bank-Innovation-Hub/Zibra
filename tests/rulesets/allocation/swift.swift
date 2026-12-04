// Rule fixture: an allocation outside initialization.
func copyName(_ name: String) -> [Character] {
    let copy = Array(name) // ruleset:match
    return copy
}
