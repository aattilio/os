#!/bin/bash

set -euo pipefail

remote_branch=local
upstream_remote=${OMARCHY_TEST_UPSTREAM_REMOTE:-https://github.com/omacom/omarchy.git}
sync_state=$(mktemp -d)
trap 'rm -rf "$sync_state"' EXIT

resolve_with_local_wins() {
  local path
  git diff --name-only --diff-filter=U -z >"$sync_state/unmerged-paths"
  while IFS= read -r -d '' path; do
    if ! git checkout --ours -- "$path" 2>/dev/null; then
      git rm -f -- "$path"
    else
      git add -- "$path"
    fi
  done <"$sync_state/unmerged-paths"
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
  if git merge --no-edit -X ours "$ref"; then
    return
  fi
  resolve_with_local_wins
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

git fetch --no-tags "$upstream_remote" refs/heads/quattro:refs/remotes/upstream/quattro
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
base=$(git merge-base HEAD refs/remotes/upstream/quattro)
git diff --name-only --diff-filter=D "$base"..HEAD >"$sync_state/removed-paths"
python3 - "$base" >"$sync_state/removed-packages" <<'PY'
import subprocess
import sys

base = sys.argv[1]


def show(revision, path):
    result = subprocess.run(
        ["git", "show", f"{revision}:{path}"],
        capture_output=True,
        text=True,
    )
    return result.stdout.splitlines() if result.returncode == 0 else []


files = subprocess.check_output(
    ["git", "diff", "--name-only", f"{base}..HEAD", "--", "install"],
    text=True,
).splitlines()
removed = set()
for path in files:
    if not path.endswith(".packages"):
        continue
    before = show(base, path)
    after = {line.strip() for line in show("HEAD", path)}
    for line in before:
        name = line.strip()
        if name and not name.startswith("#") and name not in after:
            removed.add(name)
for name in sorted(removed):
    print(name)
PY

merge_ref refs/remotes/upstream/quattro "upstream/quattro"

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
  refs/remotes/upstream/quattro:refs/heads/quattro \
  refs/remotes/upstream/quattro:refs/heads/main \
  "HEAD:refs/heads/$remote_branch"
