package main

import "testing"

func TestIncrement(t *testing.T) {
	if got := increment(41); got != 42 {
		t.Fatalf("increment(41) = %d, want 42", got)
	}
}
