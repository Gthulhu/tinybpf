#!/usr/bin/env bash
# Attaches cgroup_skb to the cgroup v2 root, pings the loopback address, and
# checks that the packet count grows by at least the echo requests sent, and
# that the program is detached on exit.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/cgroup_skb.log"
PINGS=5

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/cgroup_skb" ./cmd/cgroup_skb)
CGROUP="$(awk '$3 == "cgroup2" { print $2; exit }' /proc/mounts)"

"${BUILD_DIR}/cgroup_skb" --object "${BUILD_DIR}/cgroup_skb.bpf.o" >"${LOG_FILE}" 2>&1 &
PROG_PID=$!
trap 'kill "${PROG_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- cgroup_skb output ---" >&2
  tail -20 "${LOG_FILE}" >&2
  exit 1
}

# count prints the last packet count the command reported.
count() { grep -oE 'number of packets: [0-9]+' "${LOG_FILE}" | tail -1 | awk '{print $4}'; }

for _ in $(seq 1 100); do
  [[ -n "$(count)" ]] && break
  kill -0 "${PROG_PID}" 2>/dev/null || fail "cgroup_skb exited"
  sleep 0.1
done
before="$(count)"
[[ -n "${before}" ]] || fail "no packet count reported"
bpftool cgroup show "${CGROUP}" | grep -q "count_egress_packets" || fail "no program on ${CGROUP}"

# Each echo request is an egress packet from ping's socket.
ping -c "${PINGS}" -i 0.2 -W 1 127.0.0.1 >/dev/null
sleep 1.5
after="$(count)"
kill "${PROG_PID}"
wait "${PROG_PID}" || fail "cgroup_skb exited with status $?"

(( after - before >= PINGS )) || fail "count grew from ${before} to ${after}, want at least ${PINGS} more"
if bpftool cgroup show "${CGROUP}" | grep -q "count_egress_packets"; then
  fail "the program is still attached to ${CGROUP}"
fi
echo "smoke passed: count grew from ${before} to ${after} across ${PINGS} pings"
