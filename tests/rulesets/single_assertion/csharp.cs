using System.Diagnostics;

class Halve {
    int HalveValue(int value) { // ruleset:match
        Debug.Assert(value % 2 == 0);
        return value / 2;
    }
}
