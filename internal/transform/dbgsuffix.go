package transform

import "regexp"

// reDbgSuffix matches an instruction's trailing debug location.
var reDbgSuffix = regexp.MustCompile(`, !dbg !\d+\s*$`)

// dbgSuffix returns an instruction's trailing ", !dbg !N", or "".
func dbgSuffix(raw string) string {
	return reDbgSuffix.FindString(raw)
}
