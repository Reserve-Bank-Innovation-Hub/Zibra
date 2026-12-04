// Rule fixture: a method with exactly one assertion.
class Halve {
    int halve(int value) { // ruleset:match
        assert value % 2 == 0;
        return value / 2;
    }
}
