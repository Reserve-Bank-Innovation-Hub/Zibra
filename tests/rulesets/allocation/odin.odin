// Rule fixture: an allocation outside initialization.
copy_name :: proc(name: string) -> []u8 {
    copy := make([]u8, 64) // ruleset:match
    return copy
}
