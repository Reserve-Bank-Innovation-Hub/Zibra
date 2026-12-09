/* Rule fixture: a condition that tests two things at once. */
int both_positive(int left, int right)
{
    if (left > 0 && right > 0) { /* ruleset:match */
        return 1;
    }
    return 0;
}
