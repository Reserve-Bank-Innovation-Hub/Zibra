# SPDX-License-Identifier: Apache-2.0
# Each `expect:` comment lists the rules reported for its line; other lines report none.
def fact(n):
    return 1 if n == 0 else n * fact(n - 1)


def spin():
    while True:                           # expect: loop_bound
        pass
    while 1:                              # expect: loop_bound
        pass
    # while True: in a comment
    s = "while True:"
    return s
