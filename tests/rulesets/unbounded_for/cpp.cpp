/* Rule fixture: a for loop with an empty header. */
void spin(int *value)
{
    for (;;) { /* ruleset:match */
        (*value)++;
    }
}
