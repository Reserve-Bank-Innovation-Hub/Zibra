// Rule fixture: a method with no assertion.
class DoubleValue {
    int doubleValue(int value) { // ruleset:match
        int result = value + value;
        return result;
    }
}
