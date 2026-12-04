package main

// Rule fixture: an unconditional loop.
func countDown(value int) int {
	for { // ruleset:match
		value--
	}
	return value
}
