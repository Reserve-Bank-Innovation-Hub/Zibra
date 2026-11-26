// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
// Go is exempt from the static-allocation rule.
package demo

func fact(n int) int { // expect: assertions explicit_integer recursion
	if n == 0 {
		return 1
	}
	return n * fact(n-1)
}

func (s *Server) spin() { // expect: assertions
	for { // expect: loop_bound
	}
}

func exempt(n int64) []byte { // expect: assertions
	b := make([]byte, n)
	p := new(int64)
	_ = p
	return b
}
