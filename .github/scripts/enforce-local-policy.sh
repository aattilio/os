#!/bin/bash

set -euo pipefail

# Enforce local's pure-scrolling WM and debloat invariants after merging
# upstream changes or open PRs. The removal manifests are declarative: anything
# upstream reintroduces is removed again instead of relying on merge conflicts.

repo_root=${1:-.}
policy_dir="$repo_root/.github/local-policy"
extra_policy_dir=${2:-}

for manifest in removed-paths removed-packages; do
  if [[ ! -f $policy_dir/$manifest ]]; then
    echo "Missing local policy manifest: $policy_dir/$manifest" >&2
    exit 1
  fi
done
if [[ -n $extra_policy_dir && ! -d $extra_policy_dir ]]; then
  echo "Missing extra local policy directory: $extra_policy_dir" >&2
  exit 1
fi

policy_scripts_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
python3 "$policy_scripts_dir/py/local-policy-removals.py" "$repo_root" "$extra_policy_dir"

python3 "$policy_scripts_dir/py/local-policy-scrolling.py" "$repo_root"
