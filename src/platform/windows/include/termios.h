// SPDX-License-Identifier: Apache-2.0

/* Declaration contract for the Zig Windows console adapter. */
#ifndef ZIBRA_TERMIOS_H
#define ZIBRA_TERMIOS_H
struct termios { unsigned int c_iflag, c_lflag, __windows_mode; };
#define ISIG 1u
#define ICANON 2u
#define ECHO 8u
#define IGNCR 128u
#define TCSANOW 0
int tcgetattr(int, struct termios *);
int tcsetattr(int, int, const struct termios *);
#endif
