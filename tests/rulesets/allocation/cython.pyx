# Rule fixture: an allocation outside initialization.
from libc.stdlib cimport malloc, free
from cpython.mem cimport PyObject_Malloc, PyObject_Free
from cpython.object cimport PyObject_New

cdef extern from "Python.h":
    ctypedef struct PyTypeObject

def copy_name(size):
    cdef char *obj = <char *>PyObject_Malloc(size)
    cdef object item = PyObject_New(PyObject, <PyTypeObject*>0)  # ruleset:match
    free(<void *>0)
    PyObject_Free(obj)
    return item
