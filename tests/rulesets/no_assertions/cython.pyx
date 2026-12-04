# Rule fixture: a function with no assertion.
def double_value(value):  # ruleset:match
    result = value + value
    return result
