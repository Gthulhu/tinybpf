#!/usr/bin/env bash
# Guest-side BPF program load test, executed inside a virtme-ng VM.
#
# Usage: inner-test.sh <bpf-object> [bpftool-path] [tracer-path]
#
# With a tracer, also checks that the CO-RE reads return real data: the event
# for a process that calls exec must carry that process's pid and tgid.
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
  grep -q "attached" "${LOG}" && break
  kill -0 "${TRACER_PID}" 2>/dev/null || break
  sleep 0.1
done

# exec keeps the shell's pid, so the exec event must report exactly this pid.
PID_FILE="$(mktemp)"
sh -c 'echo $$ > "$1"; exec sleep 0.5' sh "${PID_FILE}"
EXPECT="$(cat "${PID_FILE}")"
sleep 1
kill "${TRACER_PID}" 2>/dev/null || true
wait "${TRACER_PID}" 2>/dev/null || true

if grep -q "pid=${EXPECT} tgid=${EXPECT} " "${LOG}"; then
  echo "  guest: PASS — CO-RE reads match: event for exec'd pid ${EXPECT} has pid=${EXPECT} tgid=${EXPECT}"
else
  echo "  guest: FAIL — no event with pid=${EXPECT} tgid=${EXPECT}; tracer output:"
  sed 's/^/    guest-event: /' "${LOG}" | head -20
  exit 1
fi
