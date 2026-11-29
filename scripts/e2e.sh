#!/usr/bin/env bash
# End-to-end Linux validation for tinybpf.
#
# Runs the full lifecycle on the minimal example: TinyGo compile -> tinybpf link
# -> ELF validate -> bpftool prog load (verifier) -> tracepoint attach -> trace
# pipe output.
#
# Usage: sudo ./scripts/e2e.sh [--skip-attach]
#
# --skip-attach  Stop after verifier load (skip tracepoint attach and output capture).
set -euo pipefail

SKIP_ATTACH=false
for arg in "$@"; do
  case "$arg" in
    --skip-attach) SKIP_ATTACH=true ;;
    *) echo "unknown flag: $arg" >&2; exit 2 ;;
  esac
done

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "error: this script requires Linux" >&2
  exit 1
fi

if [[ "${EUID}" -ne 0 ]]; then
  echo "error: run as root (sudo ./scripts/e2e.sh)" >&2
  exit 1
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${REPO_ROOT}/build/validate"

# Ensure Go and TinyGo build caches are writable when running as root.
export GOPATH="${GOPATH:-/tmp/go-validate}"
export GOCACHE="${GOCACHE:-/tmp/go-validate-cache}"
export HOME="${HOME:-/root}"
mkdir -p "${GOPATH}" "${GOCACHE}"
LOG_DIR="${BUILD_DIR}/logs"
PIN_PATH="/sys/fs/bpf/tinybpf_validate"
PASSED=0
FAILED=0
SKIPPED=0
LOAD_RC=0

mkdir -p "${BUILD_DIR}" "${LOG_DIR}"

pass() { echo "  PASS: $1"; PASSED=$((PASSED + 1)); }
fail() { echo "  FAIL: $1"; FAILED=$((FAILED + 1)); }
skip() { echo "  SKIP: $1"; SKIPPED=$((SKIPPED + 1)); }

cleanup() {
  rm -f "${PIN_PATH}" 2>/dev/null || true
}
trap cleanup EXIT

echo "============================================="
echo " tinybpf Linux validation"
echo " kernel: $(uname -r)"
echo " date:   $(date -Iseconds)"
echo "============================================="
echo ""

# --- Step 1: Build tinybpf ---
echo "[1/7] Building tinybpf..."
BIN="${BUILD_DIR}/tinybpf"
(cd "${REPO_ROOT}" && go build -o "${BIN}" ./cmd/tinybpf) 2>&1 | tee "${LOG_DIR}/build.log"
if [[ -x "${BIN}" ]]; then
  pass "tinybpf built"
else
  fail "tinybpf build failed"
  exit 1
fi

# --- Step 2: TinyGo compile ---
echo ""
echo "[2/7] Compiling minimal with TinyGo..."
IR_FILE="${BUILD_DIR}/minimal.ll"
(
  cd "${REPO_ROOT}/examples/minimal" && \
  tinygo build \
    -gc=none \
    -scheduler=none \
    -panic=trap \
    -opt=0 \
    -o "${IR_FILE}" \
    ./bpf
) 2>&1 | tee "${LOG_DIR}/tinygo.log"
if [[ -f "${IR_FILE}" ]]; then
  pass "TinyGo produced IR ($(wc -l < "${IR_FILE}") lines)"
else
  fail "TinyGo did not produce IR"
  exit 1
fi

# --- Step 3: tinybpf full pipeline ---
echo ""
echo "[3/7] Running tinybpf pipeline..."
OBJ="${BUILD_DIR}/minimal.bpf.o"
"${BIN}" link \
  --input "${IR_FILE}" \
  --output "${OBJ}" \
  --section handle_tp=tp/syscalls/sys_enter_write \
  --keep-temp \
  --tmpdir "${BUILD_DIR}/intermediates" \
  --verbose 2>&1 | tee "${LOG_DIR}/pipeline.log"
if [[ -f "${OBJ}" ]]; then
  pass "pipeline produced ${OBJ}"
else
  fail "pipeline did not produce output"
  exit 1
fi

# --- Step 4: ELF structure validation ---
echo ""
echo "[4/7] Validating ELF structure..."

FILE_OUT=$(file "${OBJ}")
echo "  file: ${FILE_OUT}"
if echo "${FILE_OUT}" | grep -q "ELF 64-bit LSB relocatable.*eBPF"; then
  pass "ELF type is eBPF relocatable"
else
  fail "unexpected ELF type"
fi

readelf -h "${OBJ}" > "${LOG_DIR}/readelf-header.log" 2>&1
MACHINE=$(grep "Machine:" "${LOG_DIR}/readelf-header.log" | head -1)
echo "  ${MACHINE}"
if echo "${MACHINE}" | grep -qi "bpf\|247"; then
  pass "ELF machine is EM_BPF"
else
  fail "wrong ELF machine type"
fi

readelf -SW "${OBJ}" > "${LOG_DIR}/readelf-sections.log" 2>&1
echo "  sections:"
grep -E 'tp/|\.bss|\.text' "${LOG_DIR}/readelf-sections.log" | while read -r line; do
  echo "    ${line}"
done

if grep -q "tp/syscalls/sys_enter_write" "${LOG_DIR}/readelf-sections.log"; then
  pass "tp/syscalls/sys_enter_write section present"
else
  fail "tp/syscalls/sys_enter_write section missing"
fi

# The loader-set variable myPid, which starts at zero.
if grep -q "\.bss" "${LOG_DIR}/readelf-sections.log"; then
  pass ".bss section present"
else
  fail ".bss section missing"
fi

# --- Step 5: bpftool prog load (verifier) ---
echo ""
echo "[5/7] Loading BPF program (verifier check)..."

if ! command -v bpftool >/dev/null 2>&1; then
  skip "bpftool not found"
else
  # Capture verifier log regardless of success/failure.
  VERIFIER_LOG="${LOG_DIR}/verifier.log"
  set +e
  bpftool prog load "${OBJ}" "${PIN_PATH}" 2>&1 | tee "${VERIFIER_LOG}"
  LOAD_RC=$?
  set -e

  if [[ $LOAD_RC -eq 0 ]]; then
    pass "bpftool prog load succeeded (verifier accepted)"
    bpftool prog show pinned "${PIN_PATH}" > "${LOG_DIR}/prog-show.log" 2>&1 || true
    echo "  $(head -1 "${LOG_DIR}/prog-show.log")"
  else
    fail "bpftool prog load failed (verifier rejected)"
    echo ""
    echo "--- verifier log ---"
    cat "${VERIFIER_LOG}"
    echo "--- end verifier log ---"
    echo ""
    echo "Try: bpftool prog load ${OBJ} ${PIN_PATH} 2>&1"
    echo "Intermediates preserved in: ${BUILD_DIR}/intermediates/"
  fi

  # Try verbose verifier log for diagnostics.
  VERIFIER_VERBOSE="${LOG_DIR}/verifier-verbose.log"
  bpftool -d prog load "${OBJ}" "${PIN_PATH}_verbose" > "${VERIFIER_VERBOSE}" 2>&1 || true
  rm -f "${PIN_PATH}_verbose" 2>/dev/null || true
fi

# --- Step 6: Attach tracepoint and capture trace pipe output ---
echo ""
if [[ "${SKIP_ATTACH}" == "true" ]]; then
  echo "[6/7] Skipping tracepoint attach (--skip-attach)"
  skip "tracepoint attach (--skip-attach)"
  skip "trace pipe output (--skip-attach)"
elif [[ $LOAD_RC -ne 0 ]] 2>/dev/null; then
  echo "[6/7] Skipping tracepoint attach (load failed)"
  skip "tracepoint attach (load failed)"
  skip "trace pipe output (load failed)"
else
  echo "[6/7] Running minimal with tracepoint attach..."
  MINIMAL_LOG="${LOG_DIR}/minimal.log"
  TRACE_LOG="${LOG_DIR}/trace_pipe.log"
  TRACE_PIPE=/sys/kernel/tracing/trace_pipe
  [[ -r "${TRACE_PIPE}" ]] || TRACE_PIPE=/sys/kernel/debug/tracing/trace_pipe

  MINIMAL_BIN="${BUILD_DIR}/minimal"
  (cd "${REPO_ROOT}/examples/minimal" && go build -o "${MINIMAL_BIN}" ./cmd/minimal)
  cat "${TRACE_PIPE}" > "${TRACE_LOG}" &
  CAT_PID=$!
  # Pinned to CPU 0: some stable 7.0 kernels only run syscall entry tracepoint
  # programs there (see docs/troubleshooting.md). minimal writes every second.
  taskset -c 0 "${MINIMAL_BIN}" --object "${OBJ}" > "${MINIMAL_LOG}" 2>&1 &
  MINIMAL_PID=$!

  for _ in $(seq 1 100); do
    grep -q "Successfully started" "${MINIMAL_LOG}" 2>/dev/null && break
    kill -0 "${MINIMAL_PID}" 2>/dev/null || break
    sleep 0.1
  done
  if grep -q "Successfully started" "${MINIMAL_LOG}"; then
    pass "tracepoint attached"
  else
    fail "minimal did not attach"
  fi

  sleep 3
  kill "${MINIMAL_PID}" "${CAT_PID}" 2>/dev/null || true
  wait "${MINIMAL_PID}" "${CAT_PID}" 2>/dev/null || true

  if grep -q "BPF triggered from PID ${MINIMAL_PID}\.$" "${TRACE_LOG}"; then
    pass "trace pipe output for minimal's pid"
    echo "  lines: $(grep -c "BPF triggered from PID ${MINIMAL_PID}\.$" "${TRACE_LOG}")"
  else
    fail "no trace pipe output for minimal's pid ${MINIMAL_PID}"
    echo "  minimal log:"
    while read -r line; do echo "    ${line}"; done < "${MINIMAL_LOG}"
  fi
fi

# --- Step 7: Summary ---
echo ""
echo "[7/7] Cleanup and summary..."
cleanup

echo ""
echo "============================================="
echo " Results: ${PASSED} passed, ${FAILED} failed, ${SKIPPED} skipped"
echo " Logs:    ${LOG_DIR}/"
echo " Kernel:  $(uname -r)"
echo "============================================="

if [[ ${FAILED} -gt 0 ]]; then
  echo ""
  echo "VALIDATION FAILED"
  exit 1
fi

echo ""
echo "VALIDATION PASSED"
