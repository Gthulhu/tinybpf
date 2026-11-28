#!/usr/bin/env bash
# Checks tc's trace pipe output for loopback pings, whose IPv4 total length
# and TTL are known, and that the qdisc it created is removed on exit.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXAMPLE_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${EXAMPLE_DIR}/build"
LOG_FILE="${BUILD_DIR}/tc.log"
TRACE_FILE="${BUILD_DIR}/trace_pipe.log"

if [[ "${EUID}" -ne 0 ]]; then
  echo "smoke test needs root privileges" >&2
  exit 1
fi

TRACE_PIPE=/sys/kernel/tracing/trace_pipe
[[ -r "${TRACE_PIPE}" ]] || TRACE_PIPE=/sys/kernel/debug/tracing/trace_pipe

"${SCRIPT_DIR}/build.sh"
(cd "${EXAMPLE_DIR}" && go build -o "${BUILD_DIR}/tc" ./cmd/tc)

# The C version leaves a qdisc it did not create, so start from none to check that its own is removed.
tc qdisc del dev lo clsact 2>/dev/null || true

cat "${TRACE_PIPE}" >"${TRACE_FILE}" &
CAT_PID=$!
"${BUILD_DIR}/tc" --object "${BUILD_DIR}/tc.bpf.o" >"${LOG_FILE}" 2>&1 &
TC_PID=$!
trap 'kill "${TC_PID}" "${CAT_PID}" >/dev/null 2>&1 || true' EXIT

fail() {
  echo "smoke failed: $1" >&2
  echo "--- tc output ---" >&2
  sed -n '1,20p' "${LOG_FILE}" >&2
  echo "--- trace pipe ---" >&2
  grep "Got IP packet" "${TRACE_FILE}" | tail -10 >&2
  exit 1
}

for _ in $(seq 1 100); do
  grep -q "Successfully started" "${LOG_FILE}" 2>/dev/null && break
  kill -0 "${TC_PID}" 2>/dev/null || fail "tc exited"
  sleep 0.1
done
tc filter show dev lo ingress | grep -q "tc_ingress" || fail "no tc_ingress filter on lo ingress"

# A default ping is 56 bytes of data in an 8-byte ICMP header in a 20-byte IPv4 header, with TTL 64.
ping -c 3 -i 0.2 -W 1 127.0.0.1 >/dev/null
sleep 1
kill "${TC_PID}"
wait "${TC_PID}" || fail "tc exited with status $?"
kill "${CAT_PID}" 2>/dev/null || true
wait "${CAT_PID}" 2>/dev/null || true

grep -q "Got IP packet: tot_len: 84, ttl: 64$" "${TRACE_FILE}" || fail "no line for a loopback ping"
if tc qdisc show dev lo | grep -q clsact; then
  fail "the clsact qdisc tc created is still on lo"
fi
echo "smoke passed:"
grep -m2 "Got IP packet" "${TRACE_FILE}" | sed 's/.*bpf_trace_printk: /  /'
