#!/bin/bash

set -euo pipefail

remote_branch=local
upstream_remote=${OMARCHY_TEST_UPSTREAM_REMOTE:-https://github.com/omacom/omarchy.git}
sync_state=$(mktemp -d)
script_root=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
repo_root=$(git rev-parse --show-toplevel)

# The upstream default branch is read from the remote on every sync, never
# hardcoded: a rename upstream needs no change here.
source "$script_root/default/scripts/upstream.sh"
upstream_branch=$(omarchy_upstream_default_branch "$upstream_remote") || {
  echo "Error: cannot determine the default branch for $upstream_remote." >&2
  exit 1
}
upstream_ref="refs/remotes/upstream/$upstream_branch"
trap 'rm -rf "$sync_state"' EXIT

# Upstream owns package manifests, translation catalogs, and the menu source;
# the local policy pass reapplies removals and the local menu rows afterwards.
# A path declared in removed-paths stays deleted. Any other conflict is a
# normal conflict and stops the sync instead of silently dropping upstream work.
remove_removed_path_conflict() {
  local path=$1 entry
  while IFS= read -r entry; do
    entry=${entry%%#*}
    entry=${entry//[[:space:]]/}
    [[ -n $entry ]] || continue
    entry=${entry%/}
    if [[ $path == $entry || $path == "$entry"/* ]]; then
      return 0
    fi
  done <"${repo_root}/.github/local-policy/removed-paths"
  return 1
}

resolve_policy_conflicts() {
  local path failed=()
  git diff --name-only --diff-filter=U -z >"$sync_state/unmerged-paths"
  while IFS= read -r -d '' path; do
    case $path in
      install/*.packages|default/i18n/*|default/omarchy/omarchy-menu.jsonc)
        if git checkout --theirs -- "$path" 2>/dev/null || git checkout --ours -- "$path" 2>/dev/null; then
          git add -- "$path"
        else
          git rm -f -- "$path"
        fi
        ;;
      *)
        if remove_removed_path_conflict "$path"; then
          git rm -f -- "$path"
        else
          failed+=("$path")
        fi
        ;;
    esac
  done <"$sync_state/unmerged-paths"
  if (( ${#failed[@]} > 0 )); then
    printf 'Error: unresolved merge conflicts: %s\n' "${failed[*]}" >&2
    return 1
  fi
}

merge_ref() {
  local ref=$1 message=$2
  if git merge-base --is-ancestor "$ref" HEAD; then
    echo "Già aggiornato: $message"
    return
  fi
  if git merge-base --is-ancestor HEAD "$ref"; then
    echo "Error: $message would fast-forward local past its published state; refusing." >&2
    exit 1
  fi
  if git merge --no-edit --no-ff "$ref"; then
    return
  fi
  if ! git rev-parse --verify -q MERGE_HEAD >/dev/null; then
    echo "Error: merging $message failed before producing a merge." >&2
    exit 1
  fi
  if ! resolve_policy_conflicts; then
    echo "Error: merge conflict while merging $message; resolve it on local before syncing." >&2
    exit 1
  fi
  git commit --no-edit
}

if [[ -n $(git status --porcelain) ]]; then
  echo "Error: the sync checkout has uncommitted changes; refusing to sync." >&2
  exit 1
fi
if git show-ref --verify --quiet refs/heads/local; then
  git switch local
else
  git switch -c local
fi

git fetch --no-tags "$upstream_remote" "refs/heads/$upstream_branch:$upstream_ref"
git fetch origin "+refs/heads/$remote_branch:refs/remotes/origin/$remote_branch"

if [[ $(git rev-parse HEAD) != $(git rev-parse "refs/remotes/origin/$remote_branch") ]]; then
  if git merge-base --is-ancestor HEAD "refs/remotes/origin/$remote_branch"; then
    git merge --ff-only "refs/remotes/origin/$remote_branch"
  else
    echo "Error: local has unpublished commits; publish or reconcile them before syncing." >&2
    exit 1
  fi
fi

# Record every path and package line that local removed relative to the
# upstream merge-base. The policy pass reapplies these after upstream and PR
# merges, so a clean merge cannot silently restore deleted local content.
base=$(git merge-base HEAD "$upstream_ref")
git diff --name-only --diff-filter=D "$base"..HEAD >"$sync_state/removed-paths"
python3 "$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/py/sync-local-removed-packages.py" "$base" >"$sync_state/removed-packages"

merge_ref "$upstream_ref" "upstream/$upstream_branch"

page=1
while true; do
  pulls=$(curl --fail --silent --show-error \
    "https://api.github.com/repos/omacom/omarchy/pulls?state=open&per_page=100&page=$page" | \
    jq -r '.[] | select(.user.login == "aattilio") | "\(.number)\t\(.head.ref)"')
  [[ -n $pulls ]] || break

  while IFS=$'\t' read -r number head_ref; do
    [[ -n ${number:-} ]] || continue
    case $head_ref in
      *dock*|*floating*)
        echo "Salto PR #$number ($head_ref): esclusa dalla policy scrolling-only di local"
        continue
        ;;
    esac
    fetch_ref="refs/local-pr/$number"
    git fetch --no-tags "$upstream_remote" "refs/pull/$number/head:$fetch_ref"
    merge_ref "$fetch_ref" "omacom/omarchy PR #$number"
  done <<<"$pulls"

  ((page += 1))
done

bash .github/scripts/enforce-local-policy.sh . "$sync_state"
if ! git diff --quiet || [[ -n $(git ls-files --others --exclude-standard) ]]; then
  git add -A
  git commit -m "Enforce local pure-scrolling and debloat policy after sync"
fi

# The policy pass above verifies every removal invariant before this push.
git push origin \
  "$upstream_ref:refs/heads/$upstream_branch" \
  "$upstream_ref:refs/heads/main" \
  "HEAD:refs/heads/$remote_branch"
