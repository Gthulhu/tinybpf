// Command sched_ext_counter makes a sched_ext scheduler that counts each time a task starts running the system's
// scheduler, and prints the count every second until interrupted.
package main

import (
	"context"
	"flag"
	"fmt"
	"log"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/kyleseneker/tinybpf/examples/sched_ext_counter/internal/loader"
)

func main() {
	var objectPath string
	flag.StringVar(&objectPath, "object", "build/sched_ext_counter.bpf.o", "Path to BPF object built by tinybpf.")
	flag.Parse()

	if err := run(objectPath); err != nil {
		log.Fatal(err)
	}
}

// run attaches the scheduler and prints its counts every second until interrupted.
func run(objectPath string) error {
	loaded, err := loader.LoadAndAttach(objectPath)
	if err != nil {
		return err
	}
	defer loaded.Close()
	log.Print("scheduler counting attached")

	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	ticker := time.NewTicker(time.Second)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			log.Print("quit sched_ext_counter")
			return nil
		case <-ticker.C:
		}
		running, lastPid, err := loaded.Counts()
		if err != nil {
			return err
		}
		fmt.Printf("tasks started running: %d (last pid %d)\n", running, lastPid)
	}
}
