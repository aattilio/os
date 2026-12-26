#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# A checkout that is really a git repo, with an upstream remote a commit or
# two ahead — the shape omarchy-update-dev meets on a machine that only ever
# updates. Every case here is a state a killed update leaves behind.
upstream="$test_tmp/upstream.git"
checkout="$test_tmp/checkout"
git init -q --bare -b main "$upstream"
git init -q -b main "$checkout"
git -C "$checkout" config user.email "user@example.com"
git -C "$checkout" config user.name "User"
git -C "$checkout" remote add upstream "$upstream"

commit_file() {
  local repo=$1 file=$2 content=$3 message=$4
  mkdir -p "$(dirname "$repo/$file")"
  printf '%s\n' "$content" >"$repo/$file"
  git -C "$repo" add -A
  git -C "$repo" commit -qm "$message"
}

commit_file "$checkout" keep.txt "local" "local base"
commit_file "$checkout" widget.qml "local widget" "local widget"
git -C "$checkout" push -q "$upstream" main

commit_file "$upstream" "$test_tmp/upstream-work" "" "" 2>/dev/null || true
upstream_work="$test_tmp/upstream-work"
git clone -q "$upstream" "$upstream_work"
git -C "$upstream_work" config user.email "dev@example.com"
git -C "$upstream_work" config user.name "Dev"

# A one-file upstream change the checkout can merge cleanly.
printf 'upstream edit\n' >"$upstream_work/keep.txt"
git -C "$upstream_work" commit -qam "upstream edit"
git -C "$upstream_work" push -q origin main

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
printf '#!/bin/bash\necho "Update Omarchy dev checkout"\n' >"$stub_bin/omarchy-i18n"
# A quiet pgrep by default; the held-lock case swaps in one that reports a git
# process, without depending on what this test machine happens to run.
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/pgrep"
chmod +x "$stub_bin/"*

run_update_dev() {
  local target=${1:-$checkout}
  local source="$target"
  [[ $target != "$checkout" ]] || source=""
  OMARCHY_PATH="$target" OMARCHY_SOURCE_PATH="$source" PATH="$stub_bin:$ROOT/bin:$PATH" \
    GIT_CONFIG_GLOBAL="${GIT_CONFIG_GLOBAL_OVERRIDE:-$test_tmp/gitconfig}" \
    GIT_CONFIG_SYSTEM=/dev/null \
    bash "$ROOT/bin/omarchy-update-dev" >"$test_tmp/out" 2>"$test_tmp/err"
}

# A file remote with no promisor config takes the --filter fetch; both remotes
# resolve from the checkout.
git -C "$checkout" fetch -q upstream
git -C "$checkout" symbolic-ref -q refs/remotes/upstream/HEAD refs/remotes/upstream/main ||
  git -C "$checkout" symbolic-ref refs/remotes/upstream/HEAD refs/remotes/upstream/main

# A stale lock from a killed update, with no git process behind it, is removed
# and the update proceeds.
printf 'stale' >"$checkout/.git/index.lock"
run_update_dev || fail "a stale git lock defers the update" "$(cat "$test_tmp/err")"
grep -q "stale git lock" "$test_tmp/out" || fail "a stale git lock is reported when it is removed" "$(cat "$test_tmp/out")"
[[ ! -e $checkout/.git/index.lock ]] || fail "a stale git lock is not left behind"
git -C "$checkout" merge-base --is-ancestor upstream/main HEAD ||
  fail "an update past a stale lock does not merge upstream"
pass "a stale git lock left by a killed update is removed and the update proceeds"

# Diverge: a local-only edit of widget.qml that upstream never sees, so later
# upstream merges cannot fast-forward and can truly conflict.
printf 'locally edited widget\n' >"$checkout/widget.qml"
git -C "$checkout" commit -qam "local widget edit"

# A lock held by a live git process defers the update before any fetch or
# merge, and leaves the checkout alone.
printf 'stale' >"$checkout/.git/index.lock"
printf '#!/bin/bash\nprintf "12345 git merge\\n"\n' >"$stub_bin/pgrep"
head_before=$(git -C "$checkout" rev-parse HEAD)
if run_update_dev; then
  fail "a held git lock does not pass for a finished checkout update"
fi
grep -q "deferred" "$test_tmp/err" || fail "a held git lock says the update is deferred" "$(cat "$test_tmp/err")"
[[ -e $checkout/.git/index.lock ]] || fail "a held git lock is removed anyway"
[[ $(git -C "$checkout" rev-parse HEAD) == "$head_before" ]] ||
  fail "a deferred update still merges upstream"
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/pgrep"
# The other process finished without cleaning up; the next update's recovery
# gets to remove the lock.
rm "$checkout/.git/index.lock"
pass "a lock held by a live git process defers the update untouched"

# An update killed mid-merge with a delete/modify conflict concludes on its
# own, keeping the local side, and then merges the rest.
git -C "$upstream_work" rm -q widget.qml
git -C "$upstream_work" commit -qm "upstream removes the widget"
git -C "$upstream_work" push -q origin main
git -C "$checkout" fetch -q upstream
if git -C "$checkout" merge --no-edit -X ours upstream/main; then
  fail "the fabricated delete/modify conflict did not conflict"
fi
printf '%s\n%s\n' "$(git -C "$checkout" rev-parse HEAD)" "$(git -C "$checkout" rev-parse MERGE_HEAD)" >"$(git -C "$checkout" rev-parse --path-format=absolute --git-path omarchy-update-merge)"
[[ -e $checkout/.git/MERGE_HEAD && -n $(git -C "$checkout" ls-files -u) ]] ||
  fail "the fabricated merge state is not an unconcluded merge with conflicts"
run_update_dev || fail "an interrupted merge defers the update" "$(cat "$test_tmp/err")"
[[ ! -e $checkout/.git/MERGE_HEAD ]] || fail "an interrupted merge is not concluded"
[[ -f $checkout/widget.qml ]] || fail "concluding an interrupted merge keeps the local side of delete/modify"
git -C "$checkout" merge-base --is-ancestor upstream/main HEAD ||
  fail "concluding an interrupted merge misses the upstream tip"
pass "an interrupted merge with conflicts concludes itself, local side winning"

# An update killed after git staged an auto-mergeable merge but before the
# commit concludes without touching anything else.
commit_file "$upstream_work" another.txt "upstream" "upstream adds a file"
git -C "$upstream_work" push -q origin main
git -C "$checkout" fetch -q upstream
git -C "$checkout" merge --no-commit --no-ff upstream/main
printf '%s\n%s\n' "$(git -C "$checkout" rev-parse HEAD)" "$(git -C "$checkout" rev-parse MERGE_HEAD)" >"$(git -C "$checkout" rev-parse --path-format=absolute --git-path omarchy-update-merge)"
[[ -e $checkout/.git/MERGE_HEAD && -z $(git -C "$checkout" ls-files -u) ]] ||
  fail "the fabricated state is not an uncommitted clean merge"
run_update_dev || fail "an uncommitted clean merge defers the update" "$(cat "$test_tmp/err")"
[[ ! -e $checkout/.git/MERGE_HEAD ]] || fail "an uncommitted clean merge is not concluded"
pass "an interrupted clean merge concludes itself"

# Published downstream is canonical: the persistent checkout follows its
# configured remote ref and never creates a private upstream merge.
downstream="$test_tmp/downstream.git"
consumer="$test_tmp/consumer"
git init -q --bare -b local "$downstream"
git init -q -b local "$consumer"
git -C "$consumer" config user.email "consumer@example.com"
git -C "$consumer" config user.name "Consumer"
commit_file "$consumer" widget.qml "published widget" "published base"
git -C "$consumer" remote add aattilio "$downstream"
git -C "$consumer" push -q aattilio local
git -C "$consumer" remote set-url aattilio ssh://git@github.com/aattilio/os.git
git -C "$consumer" config core.sshCommand "$ROOT/test/shell.d/fixtures/git-canonical-ssh"
export GIT_SSH_VARIANT=simple GIT_FIXTURE_REMOTE="$downstream"
git -C "$consumer" fetch -q aattilio '+refs/heads/local:refs/remotes/aattilio/local'
git -C "$consumer" branch --set-upstream-to=aattilio/local local
git -C "$consumer" remote add upstream "$upstream"
git -C "$consumer" fetch -q upstream

completion_state="$test_tmp/completion-state"
mkdir -p "$completion_state/omarchy"
completion_sha=$(git -C "$consumer" rev-parse HEAD)
completion_count=$(git -C "$consumer" rev-list --count HEAD)
completion_version="dev.local.$completion_count.$completion_sha-2"
printf '%s\n' "$completion_sha" >"$completion_state/omarchy/local-update-completed"
cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
[[ ${PACMAN_FAIL:-} != 1 ]] || exit 1
printf 'omarchy-settings-dev %s\n' "$SETTINGS_VERSION"
[[ ${RUNTIME_VERSION:-} == "missing" ]] || printf 'omarchy-dev %s\n' "$RUNTIME_VERSION"
STUB
chmod +x "$stub_bin/pacman"
check_completion() {
  XDG_STATE_HOME="$completion_state" OMARCHY_SOURCE_PATH="$consumer" \
    SETTINGS_VERSION="${SETTINGS_VERSION:-$completion_version}" RUNTIME_VERSION="${RUNTIME_VERSION:-$completion_version}" \
    PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-local-update-complete" "$completion_sha"
}
check_completion || fail "matching completion record, source and packages are recognized"
printf 'stale\n' >"$completion_state/omarchy/local-update-completed"
if check_completion; then
  fail "a stale completion record must not count as a completed update"
fi
rm "$completion_state/omarchy/local-update-completed"
if check_completion; then
  fail "a missing completion record must not count as a completed update"
fi
printf '%s\n' "$completion_sha" >"$completion_state/omarchy/local-update-completed"
if RUNTIME_VERSION=missing check_completion; then
  fail "a missing runtime package must not count as a completed update"
fi
if RUNTIME_VERSION=dev.local.1.0000000000-2 check_completion; then
  fail "a different installed source revision must not count as a completed update"
fi
colliding_sha="${completion_sha:0:39}$( [[ ${completion_sha:39:1} == 0 ]] && printf 1 || printf 0 )"
colliding_version="dev.local.$completion_count.$colliding_sha-2"
if SETTINGS_VERSION="$colliding_version" check_completion; then
  fail "a package version with only a matching SHA prefix must not count as a completed update"
fi
printf 'untracked\n' >"$consumer/untracked"
if check_completion; then
  fail "a dirty source checkout must not count as a completed update"
fi
rm "$consumer/untracked"
if PACMAN_FAIL=1 check_completion 2>/dev/null; then
  fail "a package database failure must not count as a completed update"
else
  [[ $? == 2 ]] || fail "a package database failure is reported as indeterminate"
fi
rm "$stub_bin/pacman"
pass "completion requires the recorded source and both matching installed packages"

# A published fast-forward lands on aattilio/local and does not merge upstream.
git clone -q "$downstream" "$test_tmp/downstream-work"
downstream_work="$test_tmp/downstream-work"
git -C "$downstream_work" config user.email "dev@example.com"
git -C "$downstream_work" config user.name "Dev"
printf 'published update\n' >"$downstream_work/widget.qml"
git -C "$downstream_work" commit -qam "published update"
git -C "$downstream_work" push -q origin local

old_sha=$(git -C "$consumer" rev-parse HEAD)
published_sha=$(git -C "$downstream_work" rev-parse HEAD)
cat >"$stub_bin/curl" <<'STUB'
#!/bin/bash
printf '{"workflow_runs":[{"head_sha":"%s","head_branch":"local","head_repository":{"full_name":"aattilio/os","fork":true},"event":"push","status":"completed","conclusion":"success"}]}\n' "$TEST_CI_SHA"
STUB
chmod +x "$stub_bin/curl"
if OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$old_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-verify" "$old_sha" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a superseded revision cannot pass preflight"
fi
OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$published_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-verify" "$published_sha" >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a clean checkout behind the tested published revision passes preflight" "$(cat "$test_tmp/err")"
OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$published_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-candidate" >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a tested published tip is an update candidate" "$(cat "$test_tmp/err")"
[[ $(cat "$test_tmp/out") == "$published_sha" ]] ||
  fail "the update candidate is the published full SHA" "$(cat "$test_tmp/out")"
if OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$old_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-candidate" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "an untested published tip cannot be an update candidate"
fi
[[ ! -s $test_tmp/out ]] || fail "a rejected update candidate prints no SHA"
printf 'uncommitted edit\n' >"$consumer/widget.qml"
if OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$published_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-candidate" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a dirty checkout cannot produce an update candidate"
fi
[[ ! -s $test_tmp/out ]] || fail "a dirty checkout prints no candidate SHA"
printf 'published widget\n' >"$consumer/widget.qml"
if OMARCHY_SOURCE_PATH="$consumer" GIT_FIXTURE_REMOTE="$test_tmp/offline.git" \
  TEST_CI_SHA="$published_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-candidate" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "an offline remote cannot produce an update candidate"
fi
[[ ! -s $test_tmp/out ]] || fail "an offline update candidate prints no SHA"
pass "update candidates require an accessible published tip and its successful CI"
git -C "$consumer" config status.showUntrackedFiles no
printf 'untracked input\n' >"$consumer/untracked-input"
if OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$published_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-verify" "$published_sha" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a configured hidden untracked file cannot pass pinned preflight"
fi
grep -q 'uncommitted changes' "$test_tmp/err" ||
  fail "hidden untracked files are reported as uncommitted changes" "$(cat "$test_tmp/err")"
if run_update_dev "$consumer"; then
  fail "a configured hidden untracked file cannot pass the downstream sync"
fi
grep -q 'uncommitted changes' "$test_tmp/err" ||
  fail "the downstream sync reports hidden untracked files" "$(cat "$test_tmp/err")"
if OMARCHY_SOURCE_PATH="$consumer" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash -p "$ROOT/bin/omarchy-update-dev-install" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a configured hidden untracked file cannot pass the runtime installer"
fi
grep -q 'dirty checkout' "$test_tmp/err" ||
  fail "the runtime installer reports hidden untracked files" "$(cat "$test_tmp/err")"
rm "$consumer/untracked-input"
git -C "$consumer" config --unset status.showUntrackedFiles
pass "downstream update guards reject untracked files despite Git status configuration"
mkdir "$consumer/.git/rebase-merge"
if OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$published_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-verify" "$published_sha" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a source with an unfinished Git operation cannot pass preflight"
fi
grep -q 'unfinished Git operation' "$test_tmp/err" ||
  fail "the unfinished Git operation is explained" "$(cat "$test_tmp/err")"
rmdir "$consumer/.git/rebase-merge"
if OMARCHY_SOURCE_PATH="$consumer" TEST_CI_SHA="$old_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-local-update-verify" "$published_sha" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a published revision without matching CI cannot pass preflight"
fi
if OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$old_sha" run_update_dev "$consumer"; then
  fail "a changed published revision cannot be fast-forwarded by a pinned update"
fi
[[ $(git -C "$consumer" rev-parse HEAD) == "$old_sha" ]] ||
  fail "a rejected pinned update changed the source checkout"
pass "pinned updates reject a changed published revision"

run_update_dev "$consumer" || fail "the downstream fast-forward fails" "$(cat "$test_tmp/err")"
[[ $(git -C "$consumer" rev-parse HEAD) == $(git -C "$consumer" rev-parse refs/remotes/aattilio/local) ]] ||
  fail "the consumer does not land on aattilio/local"
[[ $(git -C "$consumer" show HEAD:widget.qml) == "published update" ]] ||
  fail "the consumer did not fast-forward the published file"
if git -C "$consumer" merge-base --is-ancestor upstream/main HEAD; then
  fail "the downstream consumer merged upstream instead of following published local"
fi
pass "the downstream consumer fast-forwards only the published local ref"

mkdir -p "$consumer/bin"
cp "$ROOT/bin/omarchy-local-source-remote" "$consumer/bin/"
cp "$ROOT/bin/omarchy-local-ci-passed" "$consumer/bin/"
printf '/bin/\n' >>"$consumer/.git/info/exclude"
if OMARCHY_SOURCE_PATH="$consumer" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$old_sha" \
  TEST_CI_SHA="$old_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash -p "$ROOT/bin/omarchy-update-dev-install" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "the runtime installer cannot build a revision other than the pinned revision"
fi
grep -q "does not match the pinned" "$test_tmp/err" ||
  fail "the runtime installer explains the pinned revision mismatch" "$(cat "$test_tmp/err")"
if OMARCHY_SOURCE_PATH="$consumer" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$published_sha" \
  TEST_CI_SHA="$old_sha" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash -p "$ROOT/bin/omarchy-update-dev-install" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "the runtime installer cannot build without a successful exact-revision CI run"
fi
pass "the runtime installer enforces the pinned revision and its CI result"

# Removing the downstream remote must not fall through to an upstream merge.
git -C "$consumer" remote remove aattilio
head_before=$(git -C "$consumer" rev-parse HEAD)
if run_update_dev "$consumer"; then
  fail "a configured source without its downstream remote reports success"
fi
[[ $(git -C "$consumer" rev-parse HEAD) == "$head_before" ]] ||
  fail "a configured source without its downstream remote was changed"
grep -q "cannot find the downstream" "$test_tmp/err" ||
  fail "a missing downstream remote is explained" "$(cat "$test_tmp/err")"
git -C "$consumer" remote add aattilio ssh://git@github.com/aattilio/os.git
git -C "$consumer" fetch -q aattilio '+refs/heads/local:refs/remotes/aattilio/local'
pass "a configured downstream source never falls back to upstream"

git -C "$consumer" remote set-url aattilio "$downstream"
if run_update_dev "$consumer"; then
  fail "a remote named aattilio must not stand in for the published repository"
fi
grep -q "cannot find the downstream" "$test_tmp/err" ||
  fail "an unrelated downstream remote is explained" "$(cat "$test_tmp/err")"
[[ $(git -C "$consumer" rev-parse HEAD) == "$head_before" ]] ||
  fail "an unrelated downstream remote changed the checkout"
git -C "$consumer" remote set-url aattilio ssh://git@github.com/aattilio/os.git
pass "a remote name alone does not establish the published downstream"

# Unpublished local work is preserved on a backup branch and the runtime
# checkout reconciles to the published downstream branch instead of blocking
# every future update.
printf 'private\n' >"$consumer/private.txt"
git -C "$consumer" add private.txt
git -C "$consumer" commit -qm "private local commit"
head_before=$(git -C "$consumer" rev-parse HEAD)
run_update_dev "$consumer" || fail "a diverged downstream checkout does not reconcile" "$(cat "$test_tmp/err")"
backup_branch=$(git -C "$consumer" for-each-ref --format='%(refname:short)' 'refs/heads/backup/local-unpublished-*' | head -n 1)
[[ -n $backup_branch ]] || fail "the unpublished upstream checkout commits were not backed up"
[[ $(git -C "$consumer" rev-parse "$backup_branch") == "$head_before" ]] ||
  fail "the backup branch does not point at the unpublished commit"
[[ $(git -C "$consumer" rev-parse HEAD) == $(git -C "$consumer" rev-parse refs/remotes/aattilio/local) ]] ||
  fail "the reconciled checkout does not point at the published downstream"
grep -q "Preserved unpublished commits" "$test_tmp/out" ||
  fail "the reconciliation does not report the backup branch" "$(cat "$test_tmp/out")"
pass "unpublished local commits are preserved on a backup branch and the checkout reconciles"

# Dirty source state is refused before a runtime build can consume it.
printf 'dirty\n' >>"$consumer/widget.qml"
if run_update_dev "$consumer"; then
  fail "a dirty downstream checkout reports success"
fi
grep -q "uncommitted changes" "$test_tmp/err" ||
  fail "a dirty downstream checkout explains the required cleanup" "$(cat "$test_tmp/err")"
git -C "$consumer" checkout -- widget.qml
pass "a dirty downstream checkout is rejected"

# A fresh install has no git identity; the update's own commits still land.
rm -rf "$test_tmp/gitconfig"
git -C "$checkout" config --unset user.email
git -C "$checkout" config --unset user.name
commit_file "$upstream_work" third.txt "upstream" "upstream adds another file"
git -C "$upstream_work" push -q origin main
run_update_dev || fail "an update without a git identity fails" "$(cat "$test_tmp/err")"
git -C "$checkout" merge-base --is-ancestor upstream/main HEAD ||
  fail "an update without a git identity does not merge upstream"
pass "an update commits its conflict resolutions without a git identity"
