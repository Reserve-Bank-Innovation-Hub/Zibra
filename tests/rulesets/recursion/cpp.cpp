/* Rule fixture: a function that calls itself. */
int factorial(int n) /* ruleset:match */
{
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}
