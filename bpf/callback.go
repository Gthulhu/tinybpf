//go:build tinygo

package bpf

import "unsafe"

// Callback returns the address of fn, a package-level function of the program, to pass as the callback of a helper
// or kfunc that calls back into the program, as C passes a static function's name:
//
//	func timerFired(m, key, timer unsafe.Pointer) int64 { return 0 }
//
//	bpf.TimerSetCallback(unsafe.Pointer(&v.Timer), bpf.Callback(timerFired))
//
// fn's parameters are the callback's, each pointer an unsafe.Pointer and each integer a 64-bit one: Loop calls
// func(index uint64, ctx unsafe.Pointer) int64, TimerSetCallback func(m, key, value unsafe.Pointer) int64,
// ForEachMapElem func(m, key, value, ctx unsafe.Pointer) int64, and UserRingbufDrain func(dynptr, ctx
// unsafe.Pointer) int64. tinybpf replaces the call with fn's address, which the loader turns into a reference to the
// function, a subprogram of each program that passes it.
func Callback[F any](fn F) unsafe.Pointer { return callback() }

// callback has no body: tinybpf replaces each Callback call, so a program that still calls it fails to build.
func callback() unsafe.Pointer
