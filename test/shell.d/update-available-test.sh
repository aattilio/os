#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
git_log="$test_tmp/git.log"
mkdir -p "$stub_bin"

cat >"$stub_bin/checkupdates" <<'SH'
#!/bin/bash
case "${TEST_CHECKUPDATES:-updates}" in
  updates)
    printf 'linux 6.1-1 -> 6.1-2\nomarchy 4.0.0-1 -> 4.0.1-1\nomarchy-settings 4.0.0-1 -> 4.0.1-1\nomarchy-dev 4.1.0-1 -> 4.1.1-1\nomarchy-settings-dev 4.1.0-1 -> 4.1.1-1\n'
    exit 0
    ;;
  unrelated)
    printf 'linux 6.1-1 -> 6.1-2\n'
    ;;
  none)
    exit 2
    ;;
  fail)
    echo "check failed" >&2
    exit 1
    ;;
esac
SH
chmod +x "$stub_bin/checkupdates"

cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
case "$1" in
  -Q)
    if [[ -n ${TEST_RUNTIME_VERSION:-} && ( $2 == "omarchy-dev" || $2 == "omarchy-settings-dev" ) ]]; then
      printf '%s %s\n' "$2" "$TEST_RUNTIME_VERSION"
    else
      exit 1
    fi
    ;;
  -Qq)
    case "${TEST_INSTALLED_PACKAGE:-omarchy}" in
      omarchy)
        [[ $2 == "omarchy" ]]; exit $?
        ;;
      omarchy-dev)
        [[ $2 == "omarchy-dev" ]]; exit $?
        ;;
      both)
        [[ $2 == "omarchy" || $2 == "omarchy-dev" ]]; exit $?
        ;;
      none)
        exit 1
        ;;
    esac
    ;;
esac
exit 0
SH
chmod +x "$stub_bin/pacman"

cat >"$stub_bin/git" <<'SH'
#!/bin/bash

printf '%s\n' "$*" >>"$TEST_GIT_LOG"

[[ $1 == "-C" ]] || exit 1
shift 2

case "$1" in
  fetch)
    [[ ${TEST_GIT_FETCH:-ok} == "ok" ]]
    ;;
  rev-parse)
    case "$2" in
      --is-inside-work-tree)
        [[ ${TEST_GIT_CHECKOUT:-yes} == "yes" ]] || exit 1
        echo true
        ;;
      --abbrev-ref)
        [[ ${TEST_GIT_UPSTREAM:-origin/quattro} != "none" ]] || exit 1
        echo "${TEST_GIT_UPSTREAM:-origin/quattro}"
        ;;
      *)
        exit 1
        ;;
    esac
    ;;
  rev-list)
    echo "${TEST_GIT_BEHIND:-0}"
    ;;
  remote)
    case "$2" in
      get-url)
        [[ ${TEST_GIT_FORK_REMOTE:-no} == "yes" ]] || exit 1
        echo https://example.com/omarchy.git
        ;;
      set-head)
        [[ -n ${TEST_GIT_UPSTREAM_HEAD_STATE:-} ]] || exit 1
        : >"${TEST_GIT_UPSTREAM_HEAD_STATE}"
        ;;
      *)
        exit 1
        ;;
    esac
    ;;
  symbolic-ref)
    if [[ $1 == "-q" ]]; then
      # The dev checkout's own HEAD, for the fetch remote discovery.
      echo refs/heads/local
      exit 0
    fi
    [[ ${TEST_GIT_FORK_REMOTE:-no} == "yes" ]] || exit 1
    # Without TEST_GIT_UPSTREAM_HEAD_STATE the cached upstream HEAD always
    # resolves; with it, the ref only exists once set-head --auto has run.
    if [[ -n ${TEST_GIT_UPSTREAM_HEAD_STATE:-} && ! -f ${TEST_GIT_UPSTREAM_HEAD_STATE} ]]; then
      exit 1
    fi
    echo "${TEST_GIT_UPSTREAM_REF:-upstream/quattro}"
    ;;
  for-each-ref)
    echo "${TEST_GIT_FETCH_REMOTE:-origin}"
    ;;
  *)
    exit 1
    ;;
esac
SH
chmod +x "$stub_bin/git"

# Test the real checker against isolated machine state and account homes.
checker="$test_tmp/omarchy-update-available"
sed "s#/var/lib/omarchy/first-update#$test_tmp/first-update#" "$ROOT/bin/omarchy-update-available" >"$checker"

# Most cases describe an account with the old per-user marker.
mkdir -p "$test_tmp/home/.local/state/omarchy/done"
touch "$test_tmp/home/.local/state/omarchy/done/first-update"

run_checker() {
  OMARCHY_PATH="${TEST_OMARCHY_PATH:-/usr/share/omarchy}" \
    OMARCHY_SOURCE_PATH= \
    HOME="${TEST_HOME:-$test_tmp/home}" \
    TEST_GIT_LOG="$git_log" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    /bin/bash "$checker"
}

capture_checker() {
  local stdout_file="$1"
  local stderr_file="$2"
  shift 2

  set +e
  (
    export "$@"
    run_checker
  ) >"$stdout_file" 2>"$stderr_file"
  local status=$?
  set -e
  return "$status"
}

stdout="$test_tmp/stdout"
stderr="$test_tmp/stderr"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=omarchy; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker exits successfully when omarchy update is available"
grep -q '^omarchy ' "$stdout" || fail "update checker prints omarchy updates"
! grep -q '^omarchy-settings ' "$stdout" || fail "update checker ignores omarchy-settings updates"
! grep -q '^linux ' "$stdout" || fail "update checker ignores non-Omarchy package updates"
! grep -q '^omarchy-dev ' "$stdout" || fail "update checker ignores omarchy-dev when omarchy is installed"
pass "update checker detects installed omarchy package updates"

# A future automatic update must only accept the newest CI run for its exact
# published revision; a successful run on another commit is not sufficient.
ci_sha=1111111111111111111111111111111111111111
cat >"$stub_bin/curl" <<'SH'
#!/bin/bash
[[ ${CI_FETCH_FAIL:-0} == 0 ]] || exit 1
cat "$CI_RESPONSE"
SH
chmod +x "$stub_bin/curl"
ci_check() {
  CI_RESPONSE="$test_tmp/ci-response" PATH="$stub_bin:$PATH" \
    bash "$ROOT/bin/omarchy-local-ci-passed" "$ci_sha" >/dev/null 2>&1
}
printf '{"workflow_runs":[{"head_sha":"%s","head_branch":"local","head_repository":{"full_name":"aattilio/os","fork":true},"event":"push","status":"completed","conclusion":"success"}]}\n' "$ci_sha" >"$test_tmp/ci-response"
ci_check || fail "a successful run for the exact published commit passes"
printf '{"workflow_runs":[{"head_sha":"%s","head_branch":"local","head_repository":{"full_name":"aattilio/os","fork":true},"event":"push","status":"in_progress","conclusion":null},{"head_sha":"%s","head_branch":"local","head_repository":{"full_name":"aattilio/os","fork":true},"event":"push","status":"completed","conclusion":"success"}]}\n' "$ci_sha" "$ci_sha" >"$test_tmp/ci-response"
if ci_check; then
  fail "a newer unfinished CI run cannot be masked by an older success"
fi
printf '{"workflow_runs":[{"head_sha":"2222222222222222222222222222222222222222","head_branch":"local","head_repository":{"full_name":"aattilio/os","fork":true},"event":"push","status":"completed","conclusion":"success"}]}\n' >"$test_tmp/ci-response"
if ci_check; then
  fail "a successful CI run for another commit cannot approve this commit"
fi
printf '{"workflow_runs":[{"head_sha":"%s","head_branch":"other","event":"push","status":"completed","conclusion":"success"}]}\n' "$ci_sha" >"$test_tmp/ci-response"
if ci_check; then
  fail "a successful CI run on another branch cannot approve local"
fi
printf '{"workflow_runs":[{"head_sha":"%s","head_branch":"local","head_repository":{"full_name":"other/os","fork":false},"event":"push","status":"completed","conclusion":"success"}]}\n' "$ci_sha" >"$test_tmp/ci-response"
if ci_check; then
  fail "a run from another repository cannot approve the canonical local revision"
fi
printf '{"workflow_runs":[{"head_sha":"%s","head_branch":"local","head_repository":{"full_name":"aattilio/os","fork":true},"event":"push","status":"completed","conclusion":"success"}]}\n' "$ci_sha" >"$test_tmp/ci-response"
if CI_FETCH_FAIL=1 ci_check; then
  fail "a failed CI fetch cannot approve an update"
fi
printf 'not json\n' >"$test_tmp/ci-response"
if ci_check; then
  fail "an invalid CI response cannot approve an update"
fi
pass "local CI approval requires the latest run for the exact commit"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=omarchy-dev; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker exits successfully when omarchy-dev update is available"
grep -q '^omarchy-dev ' "$stdout" || fail "update checker prints omarchy-dev updates"
! grep -q '^omarchy-settings-dev ' "$stdout" || fail "update checker ignores omarchy-settings-dev updates"
! grep -q '^omarchy ' "$stdout" || fail "update checker ignores omarchy when omarchy-dev is installed"
pass "update checker detects installed omarchy-dev package updates"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=both; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker prefers omarchy-dev when both packages are installed"
grep -q '^omarchy-dev ' "$stdout" || fail "update checker prints omarchy-dev when both packages are installed"
! grep -q '^omarchy ' "$stdout" || fail "update checker ignores omarchy when omarchy-dev is installed"
pass "update checker prefers omarchy-dev over omarchy"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=none; then
  status=0
else
  status=$?
fi
[[ $status -eq 1 ]] || fail "update checker exits non-zero when no Omarchy package is installed"
[[ ! -s $stderr ]] || fail "update checker is quiet when no Omarchy package is installed"
pass "update checker ignores systems without omarchy or omarchy-dev installed"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=omarchy; then
  status=0
else
  status=$?
fi
[[ $status -eq 1 ]] || fail "update checker exits non-zero when no updates are available"
grep -q '^Omarchy is up to date$' "$stdout" || fail "update checker prints up-to-date message"
pass "update checker reports up-to-date Omarchy packages"

: >"$git_log"
if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=none \
  TEST_OMARCHY_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=2; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker exits successfully when dev commits are available"
grep -Fx 'omarchy-dev-checkout 2 new commits on origin/quattro' "$stdout" >/dev/null ||
  fail "update checker reports available dev commits" "$(cat "$stdout")"
grep -Fx -- "-C $test_tmp/checkout fetch --quiet origin" "$git_log" >/dev/null ||
  fail "update checker fetches the dev checkout upstream" "$(cat "$git_log")"
pass "update checker detects new commits in the dev checkout"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=none \
  TEST_OMARCHY_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=0; then
  status=0
else
  status=$?
fi
[[ $status -eq 1 ]] || fail "update checker exits non-zero when the dev checkout is current"
grep -q '^Omarchy is up to date$' "$stdout" || fail "update checker reports a current dev checkout"
pass "update checker ignores a current dev checkout"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=none \
  TEST_OMARCHY_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=1 \
  TEST_GIT_FETCH=fail; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker uses cached upstream state when fetch fails"
grep -Fx 'omarchy-dev-checkout 1 new commit on origin/quattro' "$stdout" >/dev/null ||
  fail "update checker reports cached dev commits after a fetch failure" "$(cat "$stdout")"
[[ ! -s $stderr ]] || fail "update checker keeps dev fetch failures quiet" "$(cat "$stderr")"
pass "update checker uses cached dev state when fetching is unavailable"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=omarchy-dev \
  TEST_OMARCHY_PATH="$test_tmp/checkout" \
  TEST_GIT_FETCH=fail \
  TEST_GIT_BEHIND=0; then
  status=0
else
  status=$?
fi
[[ $status -eq 2 ]] || fail "a failed fetch with no known updates needs a retry"
[[ ! -s $stdout ]] || fail "a cached ref alone cannot establish that a dev checkout is up to date" "$(cat "$stdout")"
pass "update checker distinguishes a failed dev fetch from a current checkout"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=updates \
  TEST_INSTALLED_PACKAGE=omarchy \
  TEST_HOME="$test_tmp/fresh-home"; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker reports package updates before the first omarchy update"
grep -q '^linux ' "$stdout" || fail "update checker counts any package before the first omarchy update" "$(cat "$stdout")"
pass "update checker counts any package update before the first omarchy update"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=fail TEST_INSTALLED_PACKAGE=omarchy; then
  status=0
else
  status=$?
fi
(( status == 2 )) || fail "update checker exits 2 when checkupdates fails" "got exit $status"
[[ ! -s $stdout ]] || fail "update checker does not report up-to-date when checkupdates fails" "$(cat "$stdout")"
[[ -s $stderr ]] || fail "update checker prints an error to stderr when checkupdates fails"
pass "update checker distinguishes checkupdates failure from up-to-date"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=fail \
  TEST_INSTALLED_PACKAGE=omarchy \
  TEST_HOME="$test_tmp/fresh-home"; then
  status=0
else
  status=$?
fi
(( status == 2 )) || fail "update checker exits 2 when checkupdates fails before the first update" "got exit $status"
[[ ! -s $stdout ]] || fail "update checker does not report up-to-date on failure before the first update" "$(cat "$stdout")"
[[ -s $stderr ]] || fail "update checker prints an error to stderr on failure before the first update"
pass "update checker reports checkupdates failure before the first omarchy update"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=fail \
  TEST_INSTALLED_PACKAGE=omarchy \
  TEST_OMARCHY_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=1; then
  status=0
else
  status=$?
fi
(( status == 0 )) || fail "update checker still reports known dev commits when checkupdates fails" "got exit $status"
grep -Fx 'omarchy-dev-checkout 1 new commit on origin/quattro' "$stdout" >/dev/null ||
  fail "update checker prints dev commits even when checkupdates fails" "$(cat "$stdout")"
pass "update checker preserves dev checkout updates when checkupdates fails"

# Exercise real Git refs: upstream changes alone cannot be installed by the
# downstream updater, while a new published local commit can.
real_bin="$test_tmp/real-bin"
mkdir -p "$real_bin"
ln -s "$stub_bin/pacman" "$real_bin/pacman"
ln -s "$stub_bin/checkupdates" "$real_bin/checkupdates"
git init --quiet --bare "$test_tmp/published.git"
git init --quiet -b local "$test_tmp/source"
git -C "$test_tmp/source" config user.name "Update test"
git -C "$test_tmp/source" config user.email "update-test@example.invalid"
git -C "$test_tmp/source" commit --quiet --allow-empty -m initial
git -C "$test_tmp/source" remote add downstream "$test_tmp/published.git"
git -C "$test_tmp/source" push --quiet downstream local
git clone --quiet -b local "$test_tmp/published.git" "$test_tmp/consumer"
git -C "$test_tmp/consumer" remote rename origin downstream
git -C "$test_tmp/consumer" config core.sshCommand "$ROOT/test/shell.d/fixtures/git-canonical-ssh"
git -C "$test_tmp/consumer" remote set-url downstream ssh://git@github.com/aattilio/os.git
export GIT_SSH_VARIANT=simple GIT_FIXTURE_REMOTE="$test_tmp/published.git"
git -C "$test_tmp/source" checkout --quiet -b upstream
git -C "$test_tmp/source" commit --quiet --allow-empty -m upstream-only
git -C "$test_tmp/source" push --quiet downstream upstream
git -C "$test_tmp/consumer" remote add upstream "$test_tmp/published.git"
git -C "$test_tmp/consumer" fetch --quiet upstream upstream
git -C "$test_tmp/consumer" symbolic-ref refs/remotes/upstream/HEAD refs/remotes/upstream/upstream
count=$(git -C "$test_tmp/consumer" rev-list --count HEAD)
sha=$(git -C "$test_tmp/consumer" rev-parse HEAD)
installed_version="dev.local.$count.$sha-1"

set +e
HOME="$test_tmp/home" OMARCHY_PATH=/usr/share/omarchy OMARCHY_SOURCE_PATH="$test_tmp/consumer" \
  TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=omarchy-dev TEST_RUNTIME_VERSION="$installed_version" PATH="$real_bin:$ROOT/bin:$PATH" \
  /bin/bash "$checker" >"$stdout" 2>"$stderr"
status=$?
set -e
(( status == 1 )) || fail "upstream-only changes do not advertise a downstream update" "$(cat "$stdout" "$stderr")"

git -C "$test_tmp/source" checkout --quiet local
git -C "$test_tmp/source" commit --quiet --allow-empty -m published-local
git -C "$test_tmp/source" push --quiet downstream local
set +e
HOME="$test_tmp/home" OMARCHY_PATH=/usr/share/omarchy OMARCHY_SOURCE_PATH="$test_tmp/consumer" \
  TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=omarchy-dev TEST_RUNTIME_VERSION="$installed_version" PATH="$real_bin:$ROOT/bin:$PATH" \
  /bin/bash "$checker" >"$stdout" 2>"$stderr"
status=$?
set -e
(( status == 0 )) || fail "published local changes advertise an update" "$(cat "$stdout" "$stderr")"
grep -Fx 'omarchy-dev-checkout 1 new commit on downstream/local' "$stdout" >/dev/null ||
  fail "update checker reports the published local ref" "$(cat "$stdout")"
pass "downstream update availability follows published local, not upstream"

git -C "$test_tmp/consumer" merge --quiet --ff-only downstream/local
set +e
HOME="$test_tmp/home" OMARCHY_PATH=/usr/share/omarchy OMARCHY_SOURCE_PATH="$test_tmp/consumer" \
  TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=omarchy-dev TEST_RUNTIME_VERSION="$installed_version" PATH="$real_bin:$ROOT/bin:$PATH" \
  /bin/bash "$checker" >"$stdout" 2>"$stderr"
status=$?
set -e
(( status == 0 )) || fail "a failed runtime installation remains available for retry" "$(cat "$stdout" "$stderr")"
grep -q '^omarchy-dev does not match local checkout ' "$stdout" ||
  fail "a stale installed runtime is reported after checkout fast-forward" "$(cat "$stdout")"
pass "downstream update remains available until the runtime is installed"

git -C "$test_tmp/consumer" remote set-url downstream https://github.com/aattilio/os.git
git -C "$test_tmp/consumer" config "url.file://$test_tmp/published.git.insteadOf" https://github.com/aattilio/os.git
set +e
HOME="$test_tmp/home" OMARCHY_PATH=/usr/share/omarchy OMARCHY_SOURCE_PATH="$test_tmp/consumer" \
  TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=none PATH="$real_bin:$ROOT/bin:$PATH" \
  /bin/bash "$checker" >"$stdout" 2>"$stderr"
status=$?
set -e
(( status == 2 )) || fail "a rewritten downstream URL cannot establish published update state" "$(cat "$stdout" "$stderr")"
git -C "$test_tmp/consumer" config --unset-all "url.file://$test_tmp/published.git.insteadOf"
pass "downstream update checks reject rewritten repository URLs"

git -C "$test_tmp/consumer" remote set-url downstream "$test_tmp/published.git"
set +e
HOME="$test_tmp/home" OMARCHY_PATH=/usr/share/omarchy OMARCHY_SOURCE_PATH="$test_tmp/consumer" \
  TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=none PATH="$real_bin:$ROOT/bin:$PATH" \
  /bin/bash "$checker" >"$stdout" 2>"$stderr"
status=$?
set -e
(( status == 2 )) || fail "an unrelated aattilio remote cannot establish published update state" "$(cat "$stdout" "$stderr")"
pass "downstream update checks reject an unrelated remote"

git -C "$test_tmp/consumer" remote remove downstream
set +e
HOME="$test_tmp/home" OMARCHY_PATH=/usr/share/omarchy OMARCHY_SOURCE_PATH="$test_tmp/consumer" \
  TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=none PATH="$real_bin:$ROOT/bin:$PATH" \
  /bin/bash "$checker" >"$stdout" 2>"$stderr"
status=$?
set -e
(( status == 2 )) || fail "a missing downstream remote is a failed check, not an upstream update" "$(cat "$stdout" "$stderr")"
pass "configured downstream update checks do not fall back to upstream"
