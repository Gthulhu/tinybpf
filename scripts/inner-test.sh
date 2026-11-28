#!/usr/bin/env bash
# Guest-side BPF program load test, executed inside a virtme-ng VM.
#
# Usage: inner-test.sh <bpf-object> [bpftool-path] [tracer-path]
#
# With a tracer (the bootstrap example's binary), also checks that the CO-RE
# reads return real data for processes whose pid, parent pid, filename, and
# exit code are known.
set -euo pipefail

OBJ="${1:?Usage: $0 <bpf-object> [bpftool-path] [tracer-path]}"
BPFTOOL="${2:-bpftool}"
TRACER="${3:-}"

cleanup() { rm -f "${PIN}" 2>/dev/null || true; }

PIN="/sys/fs/bpf/tinybpf_core_test"
trap cleanup EXIT

echo "  guest: kernel $(uname -r)"
echo "  guest: loading ${OBJ}..."

if [[ ! -x "${BPFTOOL}" ]] && ! command -v "${BPFTOOL}" >/dev/null 2>&1; then
  echo "  guest: FAIL — bpftool not available (tried: ${BPFTOOL})"
  exit 1
fi

if "${BPFTOOL}" prog load "${OBJ}" "${PIN}" 2>&1; then
  echo "  guest: PASS — CO-RE program loaded successfully"
  "${BPFTOOL}" prog show pinned "${PIN}" || true
else
  echo "  guest: FAIL — CO-RE program rejected by verifier"
  exit 1
fi

if [[ -z "${TRACER}" ]]; then
  exit 0
fi

LOG="$(mktemp)"
"${TRACER}" --object "${OBJ}" > "${LOG}" 2>&1 &
TRACER_PID=$!
for _ in $(seq 1 100); do
  grep -q "EVENT" "${LOG}" && break
  kill -0 "${TRACER_PID}" 2>/dev/null || break
  sleep 0.1
done

# exec keeps the shell's pid, so the events must report exactly these pids, with this script as parent.
PID_FILE="$(mktemp)"
sh -c 'echo $$ > "$1"; exec /bin/sleep 0.5' sh "${PID_FILE}"
SLEEP_PID="$(cat "${PID_FILE}")"
sh -c 'echo $$ > "$1"; exit 3' sh "${PID_FILE}" || true
EXIT3_PID="$(cat "${PID_FILE}")"
sleep 1
kill "${TRACER_PID}" 2>/dev/null || true
wait "${TRACER_PID}" 2>/dev/null || true

check() {
  if grep -Eq "$1" "${LOG}"; then
    echo "  guest: PASS — $2"
  else
    echo "  guest: FAIL — $2; tracer output:"
    sed 's/^/    guest-event: /' "${LOG}" | head -20
    exit 1
  fi
}
check "EXEC +sleep +${SLEEP_PID} +$$ +/bin/sleep$" "exec of pid ${SLEEP_PID}: parent $$, filename /bin/sleep"
check "EXIT +sleep +${SLEEP_PID} +$$ +\[0\]" "exit of pid ${SLEEP_PID} with code 0"
check "EXIT +sh +${EXIT3_PID} +$$ +\[3\]" "exit of pid ${EXIT3_PID} with code 3"
