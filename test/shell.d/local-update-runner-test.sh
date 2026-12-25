#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

# The user-space adapter is tested with an instrumented copy. No privileged
# command is run; the log shows the root helper and arguments requested from
# pkexec, without forwarding the caller's PATH or injection variables.
pkexec_log="$test_tmp/pkexec-args"
cat >"$stub_bin/pkexec" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$PKEXEC_LOG"
SH
cat >"$test_tmp/root-helper" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$stub_bin/pkexec" "$test_tmp/root-helper"
sed -e "s#/usr/bin/pkexec#$stub_bin/pkexec#g" \
  -e "s#/usr/bin/omarchy-update-pkexec-root#$test_tmp/root-helper#g" \
  "$ROOT/bin/omarchy-update-pkexec-sudo" >"$test_tmp/adapter"
chmod +x "$test_tmp/adapter"
run_adapter() {
  PKEXEC_LOG="$pkexec_log" PATH="$stub_bin:$PATH" "$test_tmp/adapter" "$@"
}
: >"$pkexec_log"
run_adapter system-upgrade
mapfile -t adapter_args <"$pkexec_log"
[[ ${adapter_args[0]} == "$test_tmp/root-helper" && ${adapter_args[1]} == run &&
  ${adapter_args[2]} == system-upgrade && ${#adapter_args[@]} == 3 ]] ||
  fail "the adapter did not request the fixed root operation" "${adapter_args[*]}"
if grep -q 'PATH=\|LD_PRELOAD\|LD_LIBRARY_PATH\|BASH_ENV' "$pkexec_log"; then
  fail "the adapter forwarded caller environment or PATH" "$(cat "$pkexec_log")"
fi
pass "the pkexec adapter delegates fixed operations without forwarding caller PATH"

: >"$pkexec_log"
if run_adapter systemctl restart omarchy-test >/dev/null 2>&1; then
  fail "the adapter accepted a raw privileged command"
fi
[[ ! -s $pkexec_log ]] || fail "a raw command reached pkexec"
if run_adapter pacman -U --noconfirm /tmp/evil.pkg.tar.zst >/dev/null 2>&1; then
  fail "the adapter accepted a caller-selected package archive"
fi
[[ ! -s $pkexec_log ]] || fail "a package archive reached pkexec"
run_adapter local-runtime 1111111111111111111111111111111111111111
grep -Fxq 'local-runtime' "$pkexec_log" &&
  grep -Fxq '1111111111111111111111111111111111111111' "$pkexec_log" ||
  fail "the adapter did not forward the fixed local-runtime operation"
pass "raw commands and caller-selected packages fail closed"

: >"$pkexec_log"
if run_adapter -n true >/dev/null 2>&1; then
  fail "a noninteractive sudo probe returned synthetic success"
fi
[[ ! -s $pkexec_log ]] || fail "a noninteractive probe reached pkexec instead of failing closed"
run_adapter true
[[ -s $pkexec_log ]] || fail "a real privileged command bypassed pkexec"
pass "noninteractive probes fail closed while real commands use pkexec"

if run_adapter -E true >/dev/null 2>&1; then
  fail "the adapter accepted an unsupported sudo option"
fi
if (( EUID != 0 )) && "$ROOT/bin/omarchy-update-pkexec-root" run /usr/bin/true >/dev/null 2>&1; then
  fail "the privileged helper ran without root"
fi
pass "the adapter and privileged helper fail closed for invalid invocation"

if bash "$ROOT/bin/omarchy-update-pkexec-root" -p run /usr/bin/true >/dev/null 2>&1; then
  fail "an ordinary Bash launch accepted a decoy -p argument"
fi
pass "an ordinary Bash launch with a decoy -p argument is rejected"

# Exercise the fixed dispatcher in an isolated user namespace. The worker is
# a logging fixture; no raw command is executed as root.
if (( EUID == 0 )) || ! unshare --user --map-root-user --mount true 2>/dev/null; then
  skip "no unprivileged user/mount namespace; skipping the root helper dispatcher probe"
else
  root_probe="$test_tmp/root-probe"
  mkdir -p "$root_probe"
  root_log="$root_probe/log"
  cat >"$root_probe/worker" <<SH
#!/bin/bash
printf 'args=%s\\npath=%s\\nhome=%s\\n' "\$*" "\$PATH" "\$HOME" >>'$root_log'
SH
  sed "s#worker=/usr/bin/omarchy-update-root-worker#worker=$root_probe/worker#"     "$ROOT/bin/omarchy-update-pkexec-root" >"$root_probe/helper"
  chmod +x "$root_probe/worker" "$root_probe/helper"
  if ! unshare --user --map-root-user --mount bash -c '
    "$1" run system-upgrade
    "$1" run local-runtime 1111111111111111111111111111111111111111
    if "$1" run /usr/bin/true >/dev/null 2>&1; then exit 10; fi
    if "$1" run tee -a /etc/sudoers >/dev/null 2>&1; then exit 11; fi
    if "$1" run cp --target-directory=/etc/sudoers.d /etc/../tmp/payload >/dev/null 2>&1; then exit 12; fi
    if "$1" run chmod 4755 /usr/bin/bash >/dev/null 2>&1; then exit 13; fi
    if "$1" run pacman -U /tmp/evil.pkg.tar.zst >/dev/null 2>&1; then exit 14; fi
    if "$1" run local-runtime /tmp/evil.pkg.tar.zst >/dev/null 2>&1; then exit 15; fi
  ' _ "$root_probe/helper" >"$root_probe/out" 2>"$root_probe/err"; then
    fail "the fixed dispatcher rejected a valid operation or accepted a raw command" "$(cat "$root_probe/err")"
  fi
  grep -Fxq 'args=system-upgrade' "$root_log" || fail "the fixed system operation did not reach the worker"
  grep -Fxq 'args=local-runtime 1111111111111111111111111111111111111111' "$root_log" ||
    fail "the fixed local-runtime operation did not reach the worker"
  grep -Fxq 'path=/usr/bin:/bin:/usr/sbin:/sbin:/usr/share/omarchy/bin' "$root_log" ||
    fail "the root dispatcher did not install its fixed PATH"
  grep -Fxq 'home=/root' "$root_log" || fail "the root dispatcher retained the caller HOME"
  pass "the root dispatcher accepts only fixed operations and a clean environment"
fi

# Exercise the fixed worker operations with local stubs. The worker copy only
# redirects external command paths; its operation grammar is unchanged.
if (( EUID == 0 )) || ! unshare --user --map-root-user true 2>/dev/null; then
  skip "no unprivileged user namespace; skipping the fixed worker probe"
else
  worker_probe="$test_tmp/worker-probe"
  mkdir -p "$worker_probe"
  worker_log="$worker_probe/log"
  cat >"$worker_probe/pacman" <<'SH'
#!/bin/bash
printf 'pacman %s\n' "$*" >>"$WORKER_LOG"
if [[ $1 == -Qtdq ]]; then
  printf 'orphan-one\n'
  exit 0
fi
[[ $1 != -Q || ${2:-} != pinta ]]
SH
  cat >"$worker_probe/paccache" <<'SH'
#!/bin/bash
printf 'paccache %s\n' "$*" >>"$WORKER_LOG"
SH
  cat >"$worker_probe/install" <<'SH'
#!/bin/bash
printf 'install %s\n' "$*" >>"$WORKER_LOG"
SH
  cat >"$worker_probe/lifecycle" <<'SH'
#!/bin/bash
printf 'lifecycle %s\n' "$*" >>"$WORKER_LOG"
SH
  cat >"$worker_probe/ci-passed" <<'SH'
#!/bin/bash
printf 'ci %s\n' "$*" >>"$WORKER_LOG"
exit 1
SH
  cat >"$worker_probe/keyring" <<'SH'
#!/bin/bash
printf 'keyring argc=%s arg=%s sudo=%s\n' "$#" "${1:-}" "$(type -t sudo)" >>"$WORKER_LOG"
sudo true
SH
  cat >"$worker_probe/snapshot" <<'SH'
#!/bin/bash
printf 'snapshot argc=%s arg=%s sudo=%s\n' "$#" "${1:-}" "$(type -t sudo)" >>"$WORKER_LOG"
sudo true
SH
  chmod +x "$worker_probe/"*
  sed -e "s#/usr/bin/pacman#$worker_probe/pacman#g"     -e "s#/usr/bin/paccache#$worker_probe/paccache#g"     -e "s#/usr/bin/install#$worker_probe/install#g"     -e "s#/usr/bin/omarchy-lifecycle-dispatch#$worker_probe/lifecycle#g"     -e "s#/usr/bin/omarchy-local-ci-passed#$worker_probe/ci-passed#g"     "$ROOT/bin/omarchy-update-root-worker" >"$worker_probe/worker"
  chmod +x "$worker_probe/worker"
  if ! unshare --user --map-root-user bash -c '
    export WORKER_LOG="$1/log"
    "$2" authorize
    "$2" prune
    "$2" system-upgrade
    "$2" first-update
    "$2" orphans
    "$2" boot
    if "$2" local-runtime 1111111111111111111111111111111111111111 >/dev/null 2>&1; then exit 20; fi
    if "$2" unknown-operation >/dev/null 2>&1; then exit 21; fi
  ' _ "$worker_probe" "$worker_probe/worker" >"$worker_probe/out" 2>"$worker_probe/err"; then
    fail "the fixed worker rejected a valid operation or accepted an unsafe one" "$(cat "$worker_probe/err")"
  fi
  grep -Fxq 'paccache -rk2' "$worker_log" || fail "prune did not use fixed paccache arguments"
  grep -Fxq "pacman -Syu --noconfirm --overwrite /usr/share/omarchy/*" "$worker_log" ||
    fail "system-upgrade did not use the fixed transaction"
  grep -Fxq 'install -D -m 0644 /dev/null /var/lib/omarchy/first-update' "$worker_log" ||
    fail "first-update did not use its fixed path"
  grep -Fxq 'pacman -Rns --noconfirm -- orphan-one' "$worker_log" ||
    fail "orphans did not use validated package names"
  grep -Fxq 'lifecycle update-verify' "$worker_log" || fail "boot did not use lifecycle verification"
  grep -Fxq 'ci 1111111111111111111111111111111111111111' "$worker_log" ||
    fail "local-runtime did not check CI before building"
  ! grep -q '^pacman -U' "$worker_log" || fail "a failed CI check reached package installation"
  pass "the fixed worker constrains operations and stops local runtime on CI failure"
fi

# Build a real Git workspace at the requested SHA. The runner and completion
# helper are real; only network, package installation, migrations, and the full
# update's external side effects are stubbed.
workspace="$test_tmp/workspace"
mkdir -p "$workspace/bin" "$test_tmp/home" "$test_tmp/runtime" "$test_tmp/xdg_runtime"
chmod 0700 "$test_tmp/xdg_runtime"
git -C "$workspace" init -q -b local
git -C "$workspace" config user.name "Runner test"
git -C "$workspace" config user.email "runner-test@example.invalid"
cp "$ROOT/bin/omarchy-local-update-complete" "$workspace/bin/"
cp "$ROOT/bin/omarchy-update-lock" "$workspace/bin/"
cat >"$workspace/bin/omarchy-local-update-verify" <<'SH'
#!/bin/bash
printf 'verify %s\n' "$1" >>"$TEST_CALLS"
[[ ${FAIL_VERIFY:-0} != 1 ]]
SH
cat >"$workspace/bin/omarchy-update" <<'SH'
#!/bin/bash
printf 'update %s pkexec=%s strict=%s skip-record=%s\n' \
  "$*" "${OMARCHY_UPDATE_PKEXEC:-}" "${OMARCHY_UPDATE_STRICT:-}" \
  "${OMARCHY_UPDATE_SKIP_COMPLETION_RECORD:-}" >>"$TEST_CALLS"
if [[ ${FAIL_UPDATE_EARLY:-0} == 1 ]]; then
  exit 1
fi
if [[ ${FAIL_UPDATE:-0} == 1 ]]; then
  [[ -z ${OMARCHY_UPDATE_RUNNER_RECORD:-} ]] || rm -f -- "$OMARCHY_UPDATE_RUNNER_RECORD"
  exit 1
fi
SH
cat >"$workspace/bin/omarchy-migrate" <<'SH'
#!/bin/bash
if [[ ${1:-} == "--pending" ]]; then
  exit "${PENDING_STATUS:-1}"
fi
printf 'migrate %s\n' "$*" >>"$TEST_CALLS"
SH
cat >"$workspace/bin/omarchy-update-pkexec-sudo" <<'SH'
#!/bin/bash
[[ ${FAIL_AUTH:-0} != 1 ]]
SH
cat >"$workspace/bin/pacman" <<'SH'
#!/bin/bash
if [[ ${TEST_CHECK_LOCK:-0} == 1 ]]; then
  if omarchy-update-lock held; then
    printf 'package-lock-held\n' >>"$TEST_CALLS"
  else
    printf 'package-lock-not-held\n' >>"$TEST_CALLS"
  fi
fi
printf 'omarchy-settings-dev dev.local.%s.%s-2\n' "$TEST_COUNT" "$TEST_PACKAGE_SHA"
printf 'omarchy-dev dev.local.%s.%s-2\n' "$TEST_COUNT" "$TEST_PACKAGE_SHA"
SH
chmod +x "$workspace/bin/"*
git -C "$workspace" add bin
git -C "$workspace" commit -qm "runner fixture"
sha=$(git -C "$workspace" rev-parse HEAD)
count=$(git -C "$workspace" rev-list --count HEAD)
record="$test_tmp/state/omarchy/local-update-completed"
calls="$test_tmp/calls"

run_runner() {
  : >"$calls"
  HOME="$test_tmp/home" XDG_STATE_HOME="$test_tmp/state" \
    XDG_RUNTIME_DIR="$test_tmp/xdg_runtime" GITHUB_ACTIONS=false OMARCHY_LOCAL_UPDATE_RUNNER_TEST=1 \
    OMARCHY_SOURCE_PATH="${OMARCHY_TEST_SOURCE_PATH:-$workspace}" OMARCHY_PATH="$test_tmp/runtime" \
    OMARCHY_UPDATE_PKEXEC_SUDO="$workspace/bin/omarchy-update-pkexec-sudo" \
    TEST_CALLS="$calls" TEST_COUNT="$count" TEST_PACKAGE_SHA="${TEST_PACKAGE_SHA:-$sha}" TEST_CHECK_LOCK=1 \
    FAIL_AUTH="${FAIL_AUTH:-0}" FAIL_UPDATE_EARLY="${FAIL_UPDATE_EARLY:-0}" PATH="$stub_bin:$PATH" \
    bash -p "$ROOT/bin/omarchy-local-update-runner" "$sha" "$workspace"
}

run_runner >"$test_tmp/runner.out" 2>"$test_tmp/runner.err" ||
  fail "the full-system runner did not complete" "$(cat "$test_tmp/runner.err")"
grep -q "^update -y pkexec=0 strict=1 skip-record=1$" "$calls" ||
  fail "the unprivileged fixture did not invoke the strict update without elevation" "$(cat "$calls")"
[[ $(cat "$record") == "$sha" ]] || fail "the runner did not publish the verified completion record"
grep -q '^package-lock-held$' "$calls" || fail "the update lock was not held during package verification"
! grep -q '^package-lock-not-held$' "$calls" || fail "package verification ran after releasing the update lock"
grep -q "Updated and verified the full local system $sha" "$test_tmp/runner.out" ||
  fail "the runner did not report full-system completion"
pass "the runner performs the full update and publishes only a verified record"

mkdir -p "${record%/*}"
printf 'old-good\n' >"$record"
if FAIL_VERIFY=1 run_runner >"$test_tmp/verify-fail.out" 2>&1; then
  fail "a failed preflight completed an update"
fi
[[ $(cat "$record") == "old-good" ]] || fail "a read-only preflight failure destroyed the last-known-good record"
! grep -q '^update ' "$calls" || fail "a failed preflight started the update"
pass "preflight failure preserves the last-known-good record"

exclude="$workspace/.git/info/exclude"
cp "$exclude" "$test_tmp/exclude.saved"
printf '\nbin/spoofed-git\n' >>"$exclude"
cat >"$workspace/bin/spoofed-git" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$workspace/bin/spoofed-git"
if run_runner >"$test_tmp/ignored-spoof.out" 2>&1; then
  fail "the runner accepted an ignored executable in the Actions workspace"
fi
grep -q 'not clean, including ignored files' "$test_tmp/ignored-spoof.out" ||
  fail "an ignored workspace file has no provenance diagnostic" "$(cat "$test_tmp/ignored-spoof.out")"
[[ $(cat "$record") == "old-good" ]] || fail "an ignored workspace file changed the completion record"
rm -f "$workspace/bin/spoofed-git"
mv "$test_tmp/exclude.saved" "$exclude"
pass "the runner rejects ignored workspace executables"

printf 'old-good\n' >"$record"
if FAIL_AUTH=1 run_runner >"$test_tmp/auth-fail.out" 2>&1; then
  fail "an unauthorized runner started the update"
fi
[[ $(cat "$record") == "old-good" ]] || fail "an authorization failure destroyed the last-known-good record"
! grep -q '^update ' "$calls" || fail "an authorization failure invoked the updater"
pass "authorization failure preserves the last-known-good record"

printf 'old-good\n' >"$record"
if FAIL_UPDATE_EARLY=1 run_runner >"$test_tmp/early-update-fail.out" 2>&1; then
  fail "an early updater failure reported completion"
fi
[[ $(cat "$record") == "old-good" ]] || fail "an early updater failure destroyed the last-known-good record"
pass "an early updater failure preserves the last-known-good record"

git clone -q "$workspace" "$test_tmp/persistent-target"
OMARCHY_TEST_SOURCE_PATH="$test_tmp/persistent-target" run_runner >"$test_tmp/separate-target.out" 2>"$test_tmp/separate-target.err" ||
  fail "the runner did not verify separate Actions and persistent checkouts" "$(cat "$test_tmp/separate-target.err")"
[[ $(cat "$record") == "$sha" ]] || fail "a separate persistent target did not publish its verified record"
pass "the runner verifies separate Actions and persistent checkouts"

if FAIL_UPDATE=1 run_runner >"$test_tmp/update-fail.out" 2>&1; then
  fail "a failed full update completed"
fi
[[ ! -e $record ]] || fail "a failed full update retained a completion record"
pass "a failed full update removes the completion record"

if PENDING_STATUS=0 run_runner >"$test_tmp/pending-fail.out" 2>&1; then
  fail "pending migrations completed an update"
fi
[[ ! -e $record ]] || fail "pending migrations retained a completion record"
pass "pending migrations prevent completion"

if TEST_PACKAGE_SHA=2222222222222222222222222222222222222222 run_runner >"$test_tmp/package-fail.out" 2>&1; then
  fail "mismatched installed packages completed an update"
fi
[[ ! -e $record ]] || fail "mismatched packages retained a completion record"
pass "package verification failure prevents completion"


# End-to-end local-runtime fixture. Git and archive handling are real; only
# the unprivileged build and final package transaction are local stubs.
rw="$test_tmp/root-runtime"
mkdir -p "$rw/recipe/pkgbuilds/omarchy-settings-dev" "$rw/recipe/pkgbuilds/omarchy-dev" \
  "$rw/source/default/omarchy" "$rw/runtime"
git init -q -b feat/omarchy-cpp-replacements "$rw/recipe"
git -C "$rw/recipe" config user.name "Root worker test"
git -C "$rw/recipe" config user.email "root-worker@example.invalid"
for pkg in omarchy-settings-dev omarchy-dev; do
  printf 'pkgname=%s\npkgver=1\n' "$pkg" >"$rw/recipe/pkgbuilds/$pkg/PKGBUILD"
done
git -C "$rw/recipe" add .
git -C "$rw/recipe" commit -qm "recipe fixture"
rw_recipe_sha=$(git -C "$rw/recipe" rev-parse HEAD)
git init -q --bare -b feat/omarchy-cpp-replacements "$rw/recipe-remote.git"
git -C "$rw/recipe" remote add downstream "$rw/recipe-remote.git"
git -C "$rw/recipe" push -q downstream feat/omarchy-cpp-replacements

git init -q -b local "$rw/source"
git -C "$rw/source" config user.name "Root worker test"
git -C "$rw/source" config user.email "root-worker@example.invalid"
printf 'source fixture\n' >"$rw/source/README"
printf '%s\n' "$rw_recipe_sha" >"$rw/source/default/omarchy/local-packaging.ref"
git -C "$rw/source" add .
git -C "$rw/source" commit -qm "source fixture"
rw_source_sha=$(git -C "$rw/source" rev-parse HEAD)
rw_count=$(git -C "$rw/source" rev-list --count HEAD)
git init -q --bare -b local "$rw/source-remote.git"
git -C "$rw/source" remote add downstream "$rw/source-remote.git"
git -C "$rw/source" push -q downstream local

cat >"$rw/ci-ok" <<SH
#!/bin/bash
printf 'ci %s\\n' "\$*" >>'$rw/log'
SH
cat >"$rw/setpriv" <<'SH'
#!/bin/bash
while (( $# )); do
  case $1 in
    --reuid|--regid) shift 2 ;;
    --clear-groups) shift ;;
    *) break ;;
  esac
done
exec "$@"
SH
cat >"$rw/id" <<'SH'
#!/bin/bash
case "$*" in
  '-u nobody'|'-g nobody') printf '0\n' ;;
  *) exec /usr/bin/id "$@" ;;
esac
SH
cat >"$rw/makepkg" <<SH
#!/bin/bash
pkg=\$(awk -F= '\$1 == "pkgname" { print \$2 }' PKGBUILD)
ver=\$(awk -F= '\$1 == "pkgver" { print \$2 }' PKGBUILD)
printf 'build %s %s pkexec=%s adapter=%s\\n' "\$pkg" "\$ver" \\
  "\${OMARCHY_UPDATE_PKEXEC:-}" "\${OMARCHY_UPDATE_PKEXEC_SUDO:-}" >>'$rw/makepkg-log'
name=\$pkg
if [[ -e '$rw/bad' && \$pkg == omarchy-dev ]]; then name=wrong-package; fi
printf 'Name : %s\\nVersion : %s\\n' "\$name" "\$ver" >"\$pkg-\$ver-2-fixture.pkg.tar.zst"
SH
cat >"$rw/pacman" <<SH
#!/bin/bash
printf 'pacman %s\\n' "\$*" >>'$rw/log'
if [[ \$1 == -Qip ]]; then
  cat "\$2"
fi
SH
chmod +x "$rw/ci-ok" "$rw/setpriv" "$rw/id" "$rw/makepkg" "$rw/pacman"
sed -e "s#https://github.com/aattilio/os.git#$rw/source-remote.git#g" \
  -e "s#https://github.com/aattilio/omarchy-pkgs.git#$rw/recipe-remote.git#g" \
  -e "s#/usr/bin/omarchy-local-ci-passed#$rw/ci-ok#g" \
  -e "s#/var/lib/omarchy/local-runtime#$rw/runtime#g" \
  -e "s#/usr/bin/setpriv#$rw/setpriv#g" \
  -e "s#/usr/bin/id #$rw/id #g" \
  -e "s#/usr/bin/makepkg#$rw/makepkg#g" \
  -e "s#/usr/bin/pacman#$rw/pacman#g" \
  "$ROOT/bin/omarchy-update-root-worker" >"$rw/worker"
chmod +x "$rw/worker"

run_root_runtime() {
  unshare --user --map-root-user bash -c '
    export OMARCHY_SOURCE_PATH=/does/not/exist
    "$1" local-runtime "$2"
  ' _ "$rw/worker" "$rw_source_sha"
}
if ! run_root_runtime >"$rw/out" 2>"$rw/err"; then
  fail "the fixed root worker could not build from canonical snapshots" "$(cat "$rw/err")"
fi
rw_pkgver="dev.local.$rw_count.$rw_source_sha"
grep -q "^build omarchy-settings-dev $rw_pkgver pkexec= adapter=$" "$rw/makepkg-log" ||
  fail "the settings build did not use the exact source version without elevation" "$(cat "$rw/makepkg-log")"
grep -q "^build omarchy-dev $rw_pkgver pkexec= adapter=$" "$rw/makepkg-log" ||
  fail "the runtime build did not use the exact source version without elevation" "$(cat "$rw/makepkg-log")"
grep -q '^pacman -U ' "$rw/log" || fail "the verified packages never reached the fixed transaction"
grep -q 'omarchy-settings-dev' "$rw/log" && grep -q 'omarchy-dev' "$rw/log" ||
  fail "the fixed transaction did not contain both runtime packages"
pass "local runtime builds from canonical objects without reading the user checkout"

: >"$rw/log"
: >"$rw/makepkg-log"
: >"$rw/bad"
if run_root_runtime >"$rw/bad-out" 2>"$rw/bad-err"; then
  fail "a package with the wrong identity was installed"
fi
! grep -q '^pacman -U' "$rw/log" || fail "a wrong package identity reached pacman"
grep -q 'built package identity does not match' "$rw/bad-err" ||
  fail "the package identity mismatch was not explained" "$(cat "$rw/bad-err")"
rm -f "$rw/bad"
pass "local runtime rejects a package identity mismatch before installation"

# The privilege boundary rechecks the Actions workflow_run contract itself.
if GITHUB_ACTIONS=true GITHUB_EVENT_NAME=push GITHUB_REPOSITORY=aattilio/os \
  GITHUB_REF=refs/heads/local \
  GITHUB_WORKFLOW_REF='aattilio/os/.github/workflows/local-update.yml@refs/heads/local' \
  HOME="$test_tmp/home" XDG_STATE_HOME="$test_tmp/state" PATH="$stub_bin:$PATH" \
  bash -p "$ROOT/bin/omarchy-local-update-runner" "$sha" "$workspace" \
  >"$test_tmp/actions.out" 2>&1; then
  fail "the runner accepted a non-workflow_run Actions event"
fi
grep -q "only accepts the local-update workflow_run" "$test_tmp/actions.out" ||
  fail "the runner did not explain the rejected Actions event" "$(cat "$test_tmp/actions.out")"
if GITHUB_ACTIONS=true GITHUB_EVENT_NAME=workflow_run GITHUB_REPOSITORY=aattilio/os \
  GITHUB_REF=refs/heads/local \
  GITHUB_WORKFLOW_REF='aattilio/os/.github/workflows/local-update.yml@refs/heads/local' \
  HOME="$test_tmp/home" XDG_STATE_HOME="$test_tmp/state" PATH="$stub_bin:$PATH" \
  bash -p "$ROOT/bin/omarchy-local-update-runner" "$sha" "$workspace" \
  >"$test_tmp/actions.out" 2>&1; then
  fail "the runner accepted a workflow_run without its event payload"
fi
grep -q "event payload is missing" "$test_tmp/actions.out" ||
  fail "the runner did not explain the missing event payload" "$(cat "$test_tmp/actions.out")"
pass "the runner rechecks the workflow_run contract at the privilege boundary"

# The background watcher defers while a graphical session is active.
watch_bin="$test_tmp/watch-bin"
mkdir -p "$watch_bin"
cat >"$watch_bin/git" <<'SH'
#!/bin/bash
case "$*" in
  *"rev-parse --is-inside-work-tree"*) echo true ;;
  *"rev-parse aattilio/local"*) echo bbb ;;
  *"rev-parse local"*) echo aaa ;;
  *" fetch "*) exit 0 ;;
esac
SH
cat >"$watch_bin/omarchy-update-dev" <<SH
#!/bin/bash
printf 'updated\\n' >>'$test_tmp/watch-log'
SH
cat >"$watch_bin/pgrep" <<'SH'
#!/bin/bash
exit "${WATCH_SESSION_ACTIVE:-0}"
SH
cat >"$watch_bin/systemctl" <<'SH'
#!/bin/bash
exit "${WATCH_SESSION_ACTIVE:-0}"
SH
chmod +x "$watch_bin/"*
: >"$test_tmp/watch-log"
WATCH_SESSION_ACTIVE=0 OMARCHY_LOCAL_WATCH_ONCE=1 OMARCHY_SOURCE_PATH="$workspace" \
  env -u HYPRLAND_INSTANCE_SIGNATURE PATH="$watch_bin:$PATH" \
  bash "$ROOT/bin/omarchy-update-local-watch"
[[ ! -s $test_tmp/watch-log ]] || fail "the watcher updates during a graphical session"
WATCH_SESSION_ACTIVE=1 OMARCHY_LOCAL_WATCH_ONCE=1 OMARCHY_SOURCE_PATH="$workspace" \
  env -u HYPRLAND_INSTANCE_SIGNATURE PATH="$watch_bin:$PATH" \
  bash "$ROOT/bin/omarchy-update-local-watch"
grep -qx updated "$test_tmp/watch-log" || fail "the watcher does not update outside a graphical session"
pass "the background watcher defers while a graphical session is active"
