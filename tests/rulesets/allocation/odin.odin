// Rule fixture: an allocation outside initialization.
copy_name :: proc(name: string) -> ^string {
    copy := new_clone(name) // ruleset:match
    items := make_slice([]u8, 64)
    table := make_map(map[string]int, 8)
    delete(items)
    delete(table)
    return copy
}
