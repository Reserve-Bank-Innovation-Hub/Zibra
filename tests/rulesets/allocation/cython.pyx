# Rule fixture: an allocation outside initialization.
from libc.stdlib cimport malloc

def copy_name(size):
    cdef char *copy = <char *>malloc(size)  # ruleset:match
    return copy
