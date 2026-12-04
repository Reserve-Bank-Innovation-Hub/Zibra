package main

// Rule fixture: a function that calls itself.
func factorial(n int) int { // ruleset:match
	if n <= 1 {
		return 1
	}
	return n * factorial(n-1)
}
