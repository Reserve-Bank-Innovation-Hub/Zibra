/* Rule fixture: an allocation outside initialization. */
char *copy_name(const char *name)
{
    char *copy = malloc(64); /* ruleset:match */
    return copy;
}
