// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
// Rust is exempt from the static-allocation rule.
fn fact(n: u64) -> u64 { // expect: assertions recursion
    if n == 0 {
        return 1;
    }
    n * fact(n - 1)
}
fn spin() { // expect: assertions
    loop {} // expect: loop_bound
    while true {} // expect: loop_bound
}
// The engine's C token map reads a lifetime tick as a character literal, so the next
// head is not seen; its intended findings are recorded as a known gap.
fn exempt<'a>(len: usize, name: &'a str) -> Vec<u8> { // known-gap: assertions explicit_integer
    let _b = Box::new(name);
    let p = unsafe { libc::malloc(len) };
    unsafe { libc::free(p) };
    Vec::with_capacity(len)
}
fn checked<T: Copy>(x: T) -> T
where
    T: Clone,
{
    assert!(true);
    debug_assert_eq!(1, 1);
    x
}
fn default() -> u8 { // expect: assertions
    0
}
