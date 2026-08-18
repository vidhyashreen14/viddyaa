#!/bin/bash
# test.sh - basic validation tests for the clock website
# Exits with code 0 if all checks pass, non-zero otherwise.

set -e

FILE="index.html"
FAIL=0

echo "Running tests on $FILE ..."

# Test 1: file exists
if [ ! -f "$FILE" ]; then
  echo "FAIL: $FILE not found"
  exit 1
else
  echo "PASS: $FILE exists"
fi

# Test 2: file is not empty
if [ ! -s "$FILE" ]; then
  echo "FAIL: $FILE is empty"
  FAIL=1
else
  echo "PASS: $FILE is not empty"
fi

# Test 3: contains a valid DOCTYPE
if grep -qi "<!DOCTYPE html>" "$FILE"; then
  echo "PASS: valid DOCTYPE found"
else
  echo "FAIL: missing DOCTYPE"
  FAIL=1
fi

# Test 4: contains the clock element
if grep -q 'id="time"' "$FILE"; then
  echo "PASS: clock element (#time) found"
else
  echo "FAIL: clock element (#time) missing"
  FAIL=1
fi

# Test 5: contains the JS update function
if grep -q "updateClock" "$FILE"; then
  echo "PASS: updateClock() function found"
else
  echo "FAIL: updateClock() function missing"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then
  echo "All tests passed."
  exit 0
else
  echo "Some tests failed."
  exit 1
fi
