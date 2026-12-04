/* Rule fixture: an unconditional while loop. */
int count_down(int value)
{
    while (1) { /* ruleset:match */
        value--;
    }
    return value;
}
