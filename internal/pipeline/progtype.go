package pipeline

import (
	"fmt"
	"slices"
	"strings"
)

// knownProgramTypes maps BPF program type names to their descriptions. The names are libbpf's section names, without
// what follows a "/" (a section "kprobe/do_unlinkat" has type "kprobe"), except where libbpf's name includes it.
var knownProgramTypes = map[string]string{
	"socket":                  "Socket filter",
	"sk_reuseport":            "SK reuseport",
	"kprobe":                  "Kprobe",
	"kretprobe":               "Kretprobe",
	"kprobe.multi":            "Kprobe multi",
	"kretprobe.multi":         "Kretprobe multi",
	"kprobe.session":          "Kprobe session",
	"ksyscall":                "Syscall kprobe",
	"kretsyscall":             "Syscall kretprobe",
	"uprobe":                  "Uprobe",
	"uretprobe":               "Uretprobe",
	"uprobe.s":                "Uprobe sleepable",
	"uretprobe.s":             "Uretprobe sleepable",
	"uprobe.multi":            "Uprobe multi",
	"uretprobe.multi":         "Uretprobe multi",
	"uprobe.multi.s":          "Uprobe multi sleepable",
	"uretprobe.multi.s":       "Uretprobe multi sleepable",
	"uprobe.session":          "Uprobe session",
	"uprobe.session.s":        "Uprobe session sleepable",
	"usdt":                    "USDT",
	"usdt.s":                  "USDT sleepable",
	"tracepoint":              "Tracepoint",
	"tp":                      "Tracepoint",
	"tracepoint.s":            "Tracepoint sleepable",
	"tp.s":                    "Tracepoint sleepable",
	"raw_tracepoint":          "Raw tracepoint",
	"raw_tp":                  "Raw tracepoint",
	"raw_tracepoint.s":        "Raw tracepoint sleepable",
	"raw_tp.s":                "Raw tracepoint sleepable",
	"raw_tracepoint.w":        "Writable raw tracepoint",
	"raw_tp.w":                "Writable raw tracepoint",
	"tp_btf":                  "BTF-enabled tracepoint",
	"tp_btf.s":                "BTF-enabled tracepoint sleepable",
	"fentry":                  "Fentry",
	"fexit":                   "Fexit",
	"fmod_ret":                "Fmod ret",
	"fentry.s":                "Fentry sleepable",
	"fexit.s":                 "Fexit sleepable",
	"fmod_ret.s":              "Fmod ret sleepable",
	"fentry.multi":            "Fentry multi",
	"fexit.multi":             "Fexit multi",
	"fentry.multi.s":          "Fentry multi sleepable",
	"fexit.multi.s":           "Fexit multi sleepable",
	"fsession":                "Fsession",
	"fsession.s":              "Fsession sleepable",
	"fsession.multi":          "Fsession multi",
	"fsession.multi.s":        "Fsession multi sleepable",
	"freplace":                "Freplace",
	"lsm":                     "LSM",
	"lsm.s":                   "LSM sleepable",
	"lsm_cgroup":              "LSM cgroup",
	"syscall":                 "Syscall",
	"xdp":                     "XDP",
	"xdp.frags":               "XDP with fragments",
	"perf_event":              "Perf event",
	"tc":                      "TC",
	"classifier":              "TC classifier",
	"action":                  "TC action",
	"tcx":                     "TCX",
	"netkit":                  "Netkit",
	"lwt_in":                  "LWT in",
	"lwt_out":                 "LWT out",
	"lwt_xmit":                "LWT xmit",
	"lwt_seg6local":           "LWT seg6local",
	"sockops":                 "Sock ops",
	"sk_skb":                  "SK SKB",
	"sk_skb/stream_parser":    "SK SKB stream parser",
	"sk_skb/stream_verdict":   "SK SKB stream verdict",
	"sk_skb/verdict":          "SK SKB verdict",
	"sk_msg":                  "SK msg",
	"sk_lookup":               "SK lookup",
	"lirc_mode2":              "LIRC mode2",
	"flow_dissector":          "Flow dissector",
	"netfilter":               "Netfilter",
	"cgroup_skb":              "Cgroup SKB",
	"cgroup/skb":              "Cgroup SKB",
	"cgroup/sock":             "Cgroup sock",
	"cgroup/sock_create":      "Cgroup sock create",
	"cgroup/sock_release":     "Cgroup sock release",
	"cgroup/post_bind4":       "Cgroup post-bind4",
	"cgroup/post_bind6":       "Cgroup post-bind6",
	"cgroup/bind4":            "Cgroup bind4",
	"cgroup/bind6":            "Cgroup bind6",
	"cgroup/connect4":         "Cgroup connect4",
	"cgroup/connect6":         "Cgroup connect6",
	"cgroup/connect_unix":     "Cgroup connect unix",
	"cgroup/sendmsg4":         "Cgroup sendmsg4",
	"cgroup/sendmsg6":         "Cgroup sendmsg6",
	"cgroup/sendmsg_unix":     "Cgroup sendmsg unix",
	"cgroup/recvmsg4":         "Cgroup recvmsg4",
	"cgroup/recvmsg6":         "Cgroup recvmsg6",
	"cgroup/recvmsg_unix":     "Cgroup recvmsg unix",
	"cgroup/getpeername4":     "Cgroup getpeername4",
	"cgroup/getpeername6":     "Cgroup getpeername6",
	"cgroup/getpeername_unix": "Cgroup getpeername unix",
	"cgroup/getsockname4":     "Cgroup getsockname4",
	"cgroup/getsockname6":     "Cgroup getsockname6",
	"cgroup/getsockname_unix": "Cgroup getsockname unix",
	"cgroup/sysctl":           "Cgroup sysctl",
	"cgroup/getsockopt":       "Cgroup getsockopt",
	"cgroup/setsockopt":       "Cgroup setsockopt",
	"cgroup/dev":              "Cgroup device",
}

// InferProgramType returns the BPF program type shared by all section names,
// or "" if there are none or they span more than one type, as in a probe pair.
func InferProgramType(sections map[string]string) string {
	inferred := ""
	for _, section := range sections {
		pt := programTypeFromSection(section)
		if pt == "" {
			continue
		}
		if inferred != "" && inferred != pt {
			return ""
		}
		inferred = pt
	}
	return inferred
}

// programTypeFromSection extracts the BPF program type from a section name
// by matching against known type prefixes (e.g. "kprobe/sys_open" -> "kprobe"),
// preferring the longest ("sk_skb/stream_parser" over "sk_skb").
func programTypeFromSection(section string) string {
	best := ""
	for name := range knownProgramTypes {
		if matchesProgramType(section, name) && len(name) > len(best) {
			best = name
		}
	}
	return best
}

// unsupportedProgramTypes maps prefixes of BPF program types that tinybpf
// intentionally does not support to a short reason. They are rejected with an
// explicit error so users know the boundary rather than hitting an obscure
// failure later. Iterator programs depend on iterator-specific context struct
// handling and kfunc sequencing that tinybpf does not implement.
var unsupportedProgramTypes = map[string]string{
	"iter/": "iterator programs are not supported by tinybpf (require iterator-specific context handling and bpf_iter_* kfunc sequencing)",
}

// ValidateProgramType checks that all section names match the given BPF program type prefix.
func ValidateProgramType(programType string, sections map[string]string) error {
	if reason, ok := unsupportedProgramTypeReason(programType); ok {
		return fmt.Errorf("--program-type %q: %s", programType, reason)
	}
	for fn, section := range sections {
		if reason, ok := unsupportedProgramTypeReason(section); ok {
			return fmt.Errorf("section %q for program %q: %s", section, fn, reason)
		}
	}

	if programType == "" {
		return nil
	}

	if !isKnownType(programType) {
		return fmt.Errorf("unknown --program-type %q; known types: %s",
			programType, knownTypeList())
	}

	for fn, section := range sections {
		if !matchesProgramType(section, programType) {
			return fmt.Errorf("section %q for program %q does not match --program-type %q",
				section, fn, programType)
		}
	}
	return nil
}

// unsupportedProgramTypeReason reports whether s is an intentionally
// unsupported BPF program type (or a section for one), returning a
// user-facing reason.
func unsupportedProgramTypeReason(s string) (string, bool) {
	for prefix, reason := range unsupportedProgramTypes {
		bare := strings.TrimSuffix(prefix, "/")
		if s == bare || strings.HasPrefix(s, prefix) {
			return reason, true
		}
	}
	return "", false
}

// isKnownType reports whether pt matches a recognized BPF program type.
func isKnownType(pt string) bool {
	_, ok := knownProgramTypes[pt]
	return ok
}

// matchesProgramType reports whether section matches or is a child of programType.
func matchesProgramType(section, programType string) bool {
	return section == programType || strings.HasPrefix(section, programType+"/")
}

// knownTypeList returns a comma-separated list of all recognized program types.
func knownTypeList() string {
	types := make([]string, 0, len(knownProgramTypes))
	for name := range knownProgramTypes {
		types = append(types, name)
	}
	slices.Sort(types)
	return strings.Join(types, ", ")
}
