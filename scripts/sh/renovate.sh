#!/bin/sh

set -eu

dir="$(realpath "$(dirname "$0")")"

"$dir/updater.sh"

if ! command -v apm >/dev/null 2>&1; then
  curl -fSL https://aka.ms/apm-unix | sh
fi
"$dir/bump.sh"
