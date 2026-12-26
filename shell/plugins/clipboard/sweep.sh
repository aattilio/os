#!/bin/bash

# Sweeps orphaned files in clipboard-images/ that are no longer referenced by
# clipboard-history.json (pre-existing leaks, legacy entries without inodes, or
# captures orphaned by a crash). Runs under the same .lock as capture.sh and
# fails safe on missing or malformed history.

set -o pipefail
umask 077

history_path=${1:-}
image_dir=${2:-}

[[ -f $history_path && ! -L $history_path && -d $image_dir ]] || exit 0

shopt -s nullglob
entries=("$image_dir"/*)
(( ${#entries[@]} > 0 )) || exit 0

python3 "$(dirname -- "$0")/sweep.py" "$history_path" "$image_dir"
