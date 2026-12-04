# Rule fixture: an unconditional while loop.
def count_down(value):
    while True:  # ruleset:match
        value -= 1
    return value
