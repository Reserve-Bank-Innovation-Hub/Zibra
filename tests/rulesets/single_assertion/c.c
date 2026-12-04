#include <assert.h>
/* Rule fixture: a function with exactly one assertion. */
int halve(int value) /* ruleset:match */
{
    assert(value % 2 == 0);
    return value / 2;
}
