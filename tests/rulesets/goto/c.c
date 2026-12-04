/* Rule fixture: an unstructured jump. */
int cleanup(int value)
{
    if (value < 0) {
        goto out; /* ruleset:match */
    }
    value++;
out:
    return value;
}
