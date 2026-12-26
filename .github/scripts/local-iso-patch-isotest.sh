#!/bin/bash

# Local acceptance-test compatibility for the ISO builder.
#
# The debloated default terminal is kitty (foot is not installed), while the
# upstream omarchy-iso smoke tests hard-code foot as the terminal class: they
# launch it, count its windows, and clean it up by class. A kitty window left
# behind by a failed foot expectation then poisons every later acceptance test
# ("terminal starts with no pre-existing window", the bar tuck, panel fade).
# Rewrite the foot expectations to kitty after the omarchy-iso checkout; foot
# stays correct upstream, where foot is the default terminal.

set -euo pipefail

iso_path=${1:?Usage: local-iso-patch-isotest.sh <omarchy-iso-checkout>}
test_bin="$iso_path/bin/omarchy-iso-test"
[[ -f $test_bin ]] || { echo "omarchy-iso-test not found under $iso_path" >&2; exit 1; }

python3 "$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/py/local-iso-patch-isotest.py" "$test_bin"
