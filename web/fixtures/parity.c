/* SPDX-License-Identifier: Apache-2.0 */
/* Fixture for web/test.js: the line numbers below are part of the contract
 * between the test and the engine, exactly like the GUI's jump-to-line. */
#include <stdio.h>

#define PARITY_MAX 16

typedef unsigned int parity_word;

struct parity_point {
	int x;
	int y;
};

static int parity_add(int a, int b)
{
	int sum = a + b;
	return sum;
}

int parity_main(void)
{
	int value = parity_add(1, 2);
	printf("%d\n", value);
	return 0;
}
