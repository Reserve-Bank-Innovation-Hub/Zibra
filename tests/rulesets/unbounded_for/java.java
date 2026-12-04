// Rule fixture: a for loop with an empty header.
class Spin {
    void run(int[] value) {
        for (;;) { // ruleset:match
            value[0]++;
        }
    }
}
