// SPDX-License-Identifier: Apache-2.0

//! A real second process for the native named-semaphore test.
const Sem = ?*?*anyopaque;
extern fn __zibra_sem_open([*:0]const u8, c_int, u16, c_uint) Sem;
extern fn __zibra_sem_wait(Sem) c_int;
extern fn __zibra_sem_post(Sem) c_int;
extern fn __zibra_sem_close(Sem) c_int;
pub export fn main(argc: c_int, argv: [*][*:0]u8) c_int {
    if (argc != 3) return 2;
    const start = __zibra_sem_open(argv[1], 0, 0o666, 0) orelse return 3;
    defer _ = __zibra_sem_close(start);
    const done = __zibra_sem_open(argv[2], 0, 0o666, 0) orelse return 4;
    defer _ = __zibra_sem_close(done);
    if (__zibra_sem_wait(start) != 0) return 5;
    if (__zibra_sem_post(done) != 0) return 6;
    return 0;
}
