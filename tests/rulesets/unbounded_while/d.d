// Rule fixture: an unconditional while loop.
int countDown(int value)
{
    while (true) { // ruleset:match
        value--;
    }
    return value;
}
