#!/bin/sh
set -eu
cd "$(dirname "$0")"
output="${1:-ASTRA-V9-API-Integrated-PRIVATE.zip}"
set -- release/ASTRA-V9-API-Integrated-PRIVATE.zip.part??
test "$#" -eq 12
cat "$@" > "$output"
printf '%s  %s\n' '5ca4fce2b20553c26714739a242e193bde97a9c30a8a674d8237bd1dc452748c' "$output" | sha256sum -c -
