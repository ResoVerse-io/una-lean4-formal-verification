#!/usr/bin/env bash
set -euo pipefail

# Each test must fail for its own reason. A missing toolchain or a compile
# error also exits non-zero, so the exit code alone does not prove rejection.
if ! command -v lake > /dev/null 2>&1; then
  echo "FAIL: lake not found on PATH; negative tests cannot run."
  exit 1
fi

LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

check_rejected() {
  local test_file="$1" marker="$2"
  echo "--- Testing fail-closed rejection on: $test_file ---"
  if [ ! -f "$test_file" ]; then
    echo "MISSING: $test_file"
    exit 1
  fi
  if lake env lean "$test_file" > "$LOG" 2>&1; then
    echo "FAIL: Negative test $test_file unexpectedly PASSED!"
    cat "$LOG"
    exit 1
  fi
  if ! grep -qE "error[^:]*: ${marker}" "$LOG"; then
    echo "FAIL: $test_file failed for another reason (expected ${marker}):"
    cat "$LOG"
    exit 1
  fi
  echo "PASS (properly rejected): $test_file"
}

check_rejected tests/negative/SorryAxiom.lean   REJECTED_SORRY_AXIOM
check_rejected tests/negative/TypeMismatch.lean REJECTED_TYPE_MISMATCH
check_rejected tests/negative/CustomAxiom.lean  REJECTED_CUSTOM_AXIOM
