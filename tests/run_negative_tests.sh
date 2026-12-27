#!/usr/bin/env bash
set -euo pipefail

for test_file in \
  tests/negative/SorryAxiom.lean \
  tests/negative/TypeMismatch.lean \
  tests/negative/CustomAxiom.lean; do
  echo "--- Testing fail-closed rejection on: $test_file ---"
  if [ ! -f "$test_file" ]; then
    echo "MISSING: $test_file"
    exit 1
  fi
  if lake env lean "$test_file" > /tmp/neg_out.log 2>&1; then
    echo "FAIL: Negative test $test_file unexpectedly PASSED!"
    cat /tmp/neg_out.log
    exit 1
  else
    echo "PASS (properly rejected): $test_file"
  fi
done
