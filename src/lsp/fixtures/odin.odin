// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
package demo

fact :: proc(n: int) -> int { // expect: assertions explicit_integer recursion
	if n == 0 { return 1 }
	return n * fact(n - 1)
}

spin :: proc() { // expect: assertions
	p := make([]u8, 16) // expect: allocation
	defer delete(p) // expect: allocation
	for { // expect: loop_bound
	}
}

checked :: proc(x: i32) {
	assert(x > 0)
	ensure(x < 9)
}
