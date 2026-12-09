/* Rule fixture: a function with no assertion. */
int double_value(int value) /* ruleset:match */
{
    int result = value + value;
    return result;
}
