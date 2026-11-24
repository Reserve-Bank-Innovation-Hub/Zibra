// SPDX-License-Identifier: Apache-2.0

/* Preserve CRT declarations before naming Cobra's global eof flag. */
#include <io.h>
#define eof __zibra_eof
/* Private implemented named-semaphore ABI; do not use MinGW ENOSYS stubs. */
#define sem_open __zibra_sem_open
#define sem_close __zibra_sem_close
#define sem_unlink __zibra_sem_unlink
#define sem_wait __zibra_sem_wait
#define sem_trywait __zibra_sem_trywait
#define sem_post __zibra_sem_post
#define sem_getvalue __zibra_sem_getvalue
