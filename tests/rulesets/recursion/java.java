// Rule fixture: a method that calls itself.
class Factorial {
    int factorial(int n) { // ruleset:match
        if (n <= 1) {
            return 1;
        }
        return n * factorial(n - 1);
    }
}
