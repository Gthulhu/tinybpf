// Command burn spins on the CPU in burnCPU, a function the profile smoke test looks for in sampled user stacks.
package main

import (
	"flag"
	"fmt"
	"time"
)

func main() {
	d := flag.Duration("for", 5*time.Second, "How long to spin.")
	flag.Parse()
	fmt.Println(burnCPU(time.Now().Add(*d)))
}

// burnCPU spins until the deadline; noinline keeps it a frame of its own in the stack.
//
//go:noinline
func burnCPU(until time.Time) uint64 {
	var x uint64
	for time.Now().Before(until) {
		for i := range uint64(1 << 20) {
			x = x*31 + i
		}
	}
	return x
}
