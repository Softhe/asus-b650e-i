#!/usr/bin/env sh
set -eu

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <firmware-file> <SHA256SUMS>" >&2
  exit 2
fi

file=$1
sums=$2
name=$(basename "$file")
expected=$(awk -v name="$name" '$2 == name || $2 == "*" name { print toupper($1); exit }' "$sums")

if [ -z "$expected" ]; then
  echo "No checksum entry found for $name" >&2
  exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
  actual=$(sha256sum "$file" | awk '{ print toupper($1) }')
elif command -v shasum >/dev/null 2>&1; then
  actual=$(shasum -a 256 "$file" | awk '{ print toupper($1) }')
else
  echo "Neither sha256sum nor shasum is available" >&2
  exit 1
fi

if [ "$actual" != "$expected" ]; then
  echo "Checksum mismatch for $name" >&2
  echo "Expected: $expected" >&2
  echo "Actual:   $actual" >&2
  exit 1
fi

echo "OK: $name"
echo "SHA-256: $actual"

