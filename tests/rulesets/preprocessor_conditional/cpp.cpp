/* Rule fixture: a conditional compilation block. */
#if LIMIT > 4 /* ruleset:match */
int large(void)
{
    return 1;
}
#endif
