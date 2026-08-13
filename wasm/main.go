package main

func main() {}

//go:wasmexport increment
func increment(value int32) int32 {
	return value + 1
}
