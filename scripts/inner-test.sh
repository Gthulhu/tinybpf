#!/usr/bin/env bash
# Guest-side BPF program load test, executed inside a virtme-ng VM.
#
# Usage: inner-test.sh <bpf-object> [bpftool-path] [tracer-path] [unlink-tracer:object ...]
#
# With a tracer (the bootstrap example's binary), also checks that the CO-RE
# reads return real data for processes whose pid, parent pid, filename, and
# exit code are known. Each unlink tracer (the kprobe and fentry examples'
# binaries, with their objects) must report the pid, filename, and result of a
# known unlink in the trace pipe.
set -euo pipefail

OBJ="${1:?Usage: $0 <bpf-object> [bpftool-path] [tracer-path] [unlink-tracer:object ...]}"
BPFTOOL="${2:-bpftool}"
TRACER="${3:-}"
UNLINK_TRACERS=("${@:4}")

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

# check_tracer checks the bootstrap tracer's events for processes with known pids, parent, filename, and exit code.
check_tracer() {
  local log
  log="$(mktemp)"
  "${TRACER}" --object "${OBJ}" > "${log}" 2>&1 &
  local tracer_pid=$!
  for _ in $(seq 1 100); do
    grep -q "EVENT" "${log}" && break
    kill -0 "${tracer_pid}" 2>/dev/null || break
    sleep 0.1
  done

  # exec keeps the shell's pid, so the events must report exactly these pids, with this script as parent.
  sh -c 'echo $$ > "$1"; exec /bin/sleep 0.5' sh "${PID_FILE}"
  local sleep_pid exit3_pid
  sleep_pid="$(cat "${PID_FILE}")"
  sh -c 'echo $$ > "$1"; exit 3' sh "${PID_FILE}" || true
  exit3_pid="$(cat "${PID_FILE}")"
  sleep 1
  kill "${tracer_pid}" 2>/dev/null || true
  wait "${tracer_pid}" 2>/dev/null || true

  check "${log}" "EXEC +sleep +${sleep_pid} +$$ +/bin/sleep$" "exec of pid ${sleep_pid}: parent $$, filename /bin/sleep"
  check "${log}" "EXIT +sleep +${sleep_pid} +$$ +\[0\]" "exit of pid ${sleep_pid} with code 0"
  check "${log}" "EXIT +sh +${exit3_pid} +$$ +\[3\]" "exit of pid ${exit3_pid} with code 3"
}

# check_unlink_tracer runs an unlink tracer (binary:object) and checks the trace pipe for a known unlink's entry and exit.
check_unlink_tracer() {
  local bin="${1%%:*}" obj="${1#*:}" log trace target unlink_pid
  log="$(mktemp)"
  trace="$(mktemp)"
  "${bin}" --object "${obj}" > "${log}" 2>&1 &
  local bin_pid=$!
  cat "${TRACE_PIPE}" > "${trace}" &
  local cat_pid=$!
  for _ in $(seq 1 100); do
    grep -q "Successfully started" "${log}" && break
    kill -0 "${bin_pid}" 2>/dev/null || break
    sleep 0.1
  done

  target="$(mktemp)"
  sh -c 'echo $$ > "$1"; exec unlink "$2"' sh "${PID_FILE}" "${target}"
  unlink_pid="$(cat "${PID_FILE}")"
  sleep 1
  kill "${bin_pid}" "${cat_pid}" 2>/dev/null || true
  wait "${bin_pid}" "${cat_pid}" 2>/dev/null || true
  cat "${log}" >> "${trace}"

  check "${trace}" "pid = ${unlink_pid}, filename = ${target}$" "$(basename "${bin}"): entry for the unlink of ${target} by pid ${unlink_pid}"
  check "${trace}" "pid = ${unlink_pid}, (.*, )?ret = 0$" "$(basename "${bin}"): exit with ret 0 for pid ${unlink_pid}"
}

# check fails the test unless the file matches the pattern.
check() {
  if grep -Eq "$2" "$1"; then
    echo "  guest: PASS — $3"
  else
    echo "  guest: FAIL — $3; output:"
    grep -v '^\s*$' "$1" | sed 's/^/    guest-event: /' | tail -20
    exit 1
  fi
}

PID_FILE="$(mktemp)"
if [[ -n "${TRACER}" ]]; then
  check_tracer
fi

TRACE_PIPE=/sys/kernel/tracing/trace_pipe
if (( ${#UNLINK_TRACERS[@]} )) && [[ ! -e "${TRACE_PIPE}" ]]; then
  mount -t tracefs nodev /sys/kernel/tracing
fi
for spec in "${UNLINK_TRACERS[@]}"; do
  check_unlink_tracer "${spec}"
done
