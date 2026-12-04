class Factorial {
    int Fact(int n) { // ruleset:match
        if (n <= 1) {
            return 1;
        }
        return n * Fact(n - 1);
    }
}
