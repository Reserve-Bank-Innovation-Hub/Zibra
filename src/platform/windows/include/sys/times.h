// SPDX-License-Identifier: Apache-2.0

/* Declaration contract for Cobra's elapsed-time measurement. */
#ifndef ZIBRA_TIMES_H
#define ZIBRA_TIMES_H
#include <time.h>
struct tms { clock_t tms_utime, tms_stime, tms_cutime, tms_cstime; };
#define _SC_CLK_TCK 2
clock_t times(struct tms *);
long sysconf(int);
#endif
