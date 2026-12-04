# Rule fixture: a function with exactly one assertion.
def halve(value):  # ruleset:match
    assert value % 2 == 0
    return value // 2
