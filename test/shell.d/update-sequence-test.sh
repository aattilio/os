#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
copy_boundary_file bin/omarchy-update
copy_boundary_file default/py/update-privilege.py
test_tmp="$boundary_tmp"
mkdir -p "$test_tmp/run/systemd/system"
sed -i \
  -e "s#/tmp/omarchy-update\.log#$test_tmp/update.log#" \
  "$SUDO_TEST_ROOT/bin/omarchy-update"
sed -i \
  -e "s#/run/systemd/system#$test_tmp/run/systemd/system#g" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-keyring-wkd-sync"
stub_bin="$SUDO_TEST_ROOT/bin"
sed -i "s#/usr/bin/omarchy-update-pkexec-sudo#$stub_bin/omarchy-update-pkexec-sudo#g" \
  "$SUDO_TEST_ROOT/bin/omarchy-update"
pkexec_shim="$test_tmp/pkexec-shim"
mkdir -p "$pkexec_shim"
ln -sfn "$stub_bin/omarchy-update-pkexec-sudo" "$pkexec_shim/sudo"
ln -sfn /usr/bin/pkexec "$pkexec_shim/pkexec"

# Every step omarchy-update runs, recorded in order with the unattended flag it
# was handed. One of them can be told to fail. omarchy-update-available is here
# so a recheck after the update would show up as an unexpected step.
steps=(
  omarchy-update-lock
  omarchy-local-update-verify
  omarchy-update-requires-free-space
  omarchy-update-confirm
  omarchy-update-pkg-prune
  omarchy-snapshot
  omarchy-update-stay-awake
  omarchy-update-keyring
  omarchy-update-system-pkgs
  omarchy-update-dev
  omarchy-update-legacy-mac-check
  omarchy-update-boot
  omarchy-update-apple-graphics
  omarchy-migrate
  omarchy-restart-shell
  omarchy-hook
  omarchy-update-aur-pkgs
  omarchy-restart-browser
  omarchy-update-mise
  omarchy-update-orphan-pkgs
  omarchy-update-analyze-logs
  omarchy-done
  omarchy-shell
  omarchy-update-available
  omarchy-update-restart
)

for step in "${steps[@]}"; do
  rm -f "$stub_bin/$step"
  cat >"$stub_bin/$step" <<'STUB'
#!/bin/bash
step=${0##*/}
# The pending check is a step of its own, so the order around the restart shows.
if [[ ( $step == "omarchy-migrate" || $step == "omarchy-update-aur-pkgs" ) && ${1:-} == "--pending" ]]; then
  step+=":--pending"
fi
if [[ $step == "omarchy-migrate" && ${1:-} == "--strict" ]]; then
  step+=" --strict"
fi
printf '%s unattended=%s\n' "$step" "${OMARCHY_UPDATE_UNATTENDED:-}" >>"$STEP_LOG"
[[ $step != "omarchy-migrate:--pending" || ${NO_PENDING:-} != 1 ]] || exit 1
if [[ $step == "omarchy-update-aur-pkgs:--pending" ]]; then
  exit "${AUR_PENDING_STATUS:-0}"
fi
if [[ $step == "omarchy-snapshot" && -n ${SNAPSHOT_STATUS:-} ]]; then
  exit "$SNAPSHOT_STATUS"
fi
if [[ ${0##*/} == "omarchy-update-orphan-pkgs" ]]; then
  printf '%s\n' "$@" >"$STEP_LOG.orphan-args"
fi
if [[ ${0##*/} == "omarchy-shell" ]]; then
  printf '%s\n' "$*" >"$STEP_LOG.shell-args"
fi
if [[ ${0##*/} == "omarchy-update-analyze-logs" ]]; then
  printf '%s\n' "$*" >"$STEP_LOG.analyze-args"
fi
[[ ${FAILING_STEP:-} != "$step" ]] || exit 1
STUB
  chmod +x "$stub_bin/$step"
done
ln -sfn /usr/bin/cp "$stub_bin/cp"

# OMARCHY_UPDATE_LOGGED stands in for the script(1) wrapper the update re-execs
# itself under; the stubbed lock reports itself already held.
run_update() {
  : >"$test_tmp/steps"
  update_path="$stub_bin:$PATH"
  if [[ ${OMARCHY_TEST_PKEXEC_SHIM:-0} == 1 ]]; then
    update_path="$pkexec_shim:$update_path"
  fi
  STEP_LOG="$test_tmp/steps" \
    FAILING_STEP="${FAILING_STEP:-}" \
    SNAPSHOT_STATUS="${SNAPSHOT_STATUS:-}" \
    XDG_STATE_HOME="$test_tmp/state" \
    OMARCHY_UPDATE_LOGGED=1 \
    OMARCHY_UPDATE_PKEXEC="${OMARCHY_UPDATE_PKEXEC:-0}" \
    OMARCHY_UPDATE_PKEXEC_SHIM="${OMARCHY_UPDATE_PKEXEC_SHIM:-0}" \
    OMARCHY_UPDATE_PKEXEC_SUDO="${OMARCHY_UPDATE_PKEXEC_SUDO:-}" \
    OMARCHY_UPDATE_STRICT="${OMARCHY_UPDATE_STRICT:-0}" \
    OMARCHY_SOURCE_PATH="${OMARCHY_TEST_SOURCE_PATH:-}" \
    PATH="$update_path" \
    "$SUDO_TEST_ROOT/bin/omarchy-update" "$@" >"$test_tmp/out" 2>"$test_tmp/err"
}

steps_run() {
  cut -d' ' -f1 "$test_tmp/steps"
}

# Every step of a whole update, in order. $1 asks for the one a person confirms;
# an empty $2 leaves out the shell restart, for an update with nothing to migrate.
# Stay Awake bookends the work, so it is here twice.
expected_steps() {
  printf '%s\n' \
    omarchy-update-lock \
    omarchy-update-requires-free-space \
    ${1:+omarchy-update-confirm} \
    omarchy-update-pkg-prune \
    omarchy-snapshot \
    omarchy-update-stay-awake \
    omarchy-update-keyring \
    omarchy-update-system-pkgs \
    omarchy-update-dev \
    ${3:+omarchy-update-dev-install} \
    omarchy-update-legacy-mac-check \
    omarchy-update-apple-graphics \
    omarchy-migrate:--pending \
    ${2-omarchy-restart-shell} \
    omarchy-migrate \
    omarchy-update-orphan-pkgs \
    omarchy-update-analyze-logs \
    omarchy-done \
    omarchy-shell \
    omarchy-update-restart \
    omarchy-hook \
    omarchy-update-mise \
    omarchy-update-aur-pkgs:--pending \
    omarchy-update-aur-pkgs \
    omarchy-restart-browser \
    omarchy-update-boot \
    omarchy-update-stay-awake \
    omarchy-update-restart
}

run_update -y || fail "an update where everything works reports a failure"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "an update where everything works does not run every step in order" "$(cat "$test_tmp/order")"
pass "an update where every step works runs all of them, in order"
[[ $(cat "$test_tmp/steps.orphan-args") == "-y" ]] || fail "an unattended update approves orphan removal"
pass "an unattended update approves orphan removal"

OMARCHY_UPDATE_PRESERVE_ORPHANS=1 run_update -y ||
  fail "an update preserving orphan packages reports a failure"
! grep -q '^omarchy-update-orphan-pkgs ' "$test_tmp/steps" ||
  fail "an update preserving orphan packages does not remove them"
grep -Fq -- "$(jq -r '."update.keepingOrphans"' "$ROOT/default/i18n/en/cli.json")" "$test_tmp/out" ||
  fail "an update explains that orphan packages were kept" "$(cat "$test_tmp/out")"
pass "an update can explicitly preserve orphaned packages"

if OMARCHY_UPDATE_EXPECTED_LOCAL_SHA=1111111111111111111111111111111111111111 \
  FAILING_STEP=omarchy-local-update-verify run_update -y; then
  fail "a rejected pinned revision must stop the update"
fi
diff <(printf '%s\n' omarchy-update-lock omarchy-local-update-verify) \
  <(steps_run) >"$test_tmp/order" ||
  fail "a rejected pinned revision must stop before package operations" "$(cat "$test_tmp/order")"
pass "a rejected pinned revision stops before package operations"

local_source="$test_tmp/local-source"
mkdir -p "$local_source/bin"
cat >"$local_source/bin/omarchy-update-dev-install" <<'INSTALLER'
#!/bin/bash
printf 'omarchy-update-dev-install unattended=%s\n' "${OMARCHY_UPDATE_UNATTENDED:-}" >>"$STEP_LOG"
INSTALLER
chmod +x "$local_source/bin/omarchy-update-dev-install"
git -C "$local_source" init -q
git -C "$local_source" add bin/omarchy-update-dev-install
git -C "$local_source" -c user.name="Update test" -c user.email="update-test@example.invalid" \
  commit -qm "local runtime installer"
if OMARCHY_TEST_SOURCE_PATH="$local_source" \
  OMARCHY_UPDATE_EXPECTED_LOCAL_SHA=1111111111111111111111111111111111111111 run_update -y; then
  fail "a source that did not reach the pinned revision cannot be installed"
fi
if grep -q '^omarchy-update-dev-install ' "$test_tmp/steps"; then
  fail "a mismatched source was handed to the runtime installer"
fi
grep -q 'source did not reach the pinned local revision' "$test_tmp/err" ||
  fail "a mismatched source is explained" "$(cat "$test_tmp/err")"
pass "the update checks the source again before handing it to the installer"

local_sha=$(git -C "$local_source" rev-parse HEAD)
OMARCHY_TEST_SOURCE_PATH="$local_source" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" run_update -y ||
  fail "a matching pinned revision completes the update" "$(cat "$test_tmp/err")"
diff <(printf '%s\n' omarchy-update-lock omarchy-local-update-verify; expected_steps "" omarchy-restart-shell local | sed '1d') \
  <(steps_run) >"$test_tmp/order" ||
  fail "a matching pinned revision runs the complete update" "$(cat "$test_tmp/order")"
pass "a matching pinned revision runs the complete update"

record="$test_tmp/state/omarchy/local-update-completed"
[[ $(cat "$record") == "$local_sha" ]] ||
  fail "a completed pinned update records its revision"
if OMARCHY_TEST_SOURCE_PATH="$local_source" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" \
  FAILING_STEP=omarchy-migrate run_update -y; then
  fail "a failed migration cannot complete a pinned update"
fi
[[ ! -e $record ]] || fail "a failed pinned update retained an earlier completion record"
OMARCHY_TEST_SOURCE_PATH="$local_source" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" \
  FAILING_STEP=omarchy-update-mise run_update -y ||
  fail "the optional mise failure should retain existing update behavior"
[[ ! -e $record ]] || fail "a pinned update with failed optional work recorded completion"
OMARCHY_TEST_SOURCE_PATH="$local_source" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" run_update -y ||
  fail "a completed pinned update restores its record"
if OMARCHY_TEST_SOURCE_PATH="$local_source" FAILING_STEP=omarchy-migrate run_update -y; then
  fail "a failed ordinary local update reports success"
fi
[[ ! -e $record ]] || fail "an ordinary local update retained a stale completion record"
pass "only a complete pinned update records its revision"

printf '%s\n' "$local_sha" >"$record"
if OMARCHY_TEST_SOURCE_PATH="$local_source" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" \
  OMARCHY_UPDATE_STRICT=1 FAILING_STEP=omarchy-snapshot run_update -y; then
  fail "a strict update accepted a missing or failed snapshot"
fi
[[ $(cat "$record") == "$local_sha" ]] ||
  fail "a pre-mutation snapshot failure destroyed the last-known-good record"
! grep -q '^omarchy-update-system-pkgs ' "$test_tmp/steps" ||
  fail "a strict snapshot failure reached package mutation"
grep -q 'system snapshot is required for a strict update' "$test_tmp/err" ||
  fail "a strict snapshot failure has no diagnostic" "$(cat "$test_tmp/err")"
pass "a strict snapshot failure preserves the record and stops before packages"

SNAPSHOT_STATUS=127 OMARCHY_TEST_SOURCE_PATH="$local_source" \
  OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" run_update -y ||
  fail "an ordinary update rejected the deliberate missing-Snapper status"
grep -q '^omarchy-update-system-pkgs ' "$test_tmp/steps" ||
  fail "an ordinary missing-Snapper update stopped before packages"
[[ $(cat "$record") == "$local_sha" ]] || fail "an ordinary missing-Snapper update did not record its successful revision"
pass "an ordinary update keeps the missing-Snapper 127 path"

cat >"$stub_bin/omarchy-update-pkexec-sudo" <<'STUB'
#!/bin/bash
printf 'pkexec-adapter %s\n' "$*" >>"$STEP_LOG"
[[ ${1:-} != "-n" ]] || exit 1
STUB
chmod +x "$stub_bin/omarchy-update-pkexec-sudo"
rm -f "$record"
if OMARCHY_UPDATE_PKEXEC=1 OMARCHY_UPDATE_PKEXEC_SHIM=1 \
  OMARCHY_UPDATE_PKEXEC_SUDO="$stub_bin/omarchy-update-pkexec-sudo" \
  OMARCHY_UPDATE_STRICT=1 OMARCHY_UPDATE_SKIP_COMPLETION_RECORD=1 \
  OMARCHY_TEST_SOURCE_PATH="$local_source" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" \
  run_update -y; then
  fail "strict pkexec completed while migrations and optional work were deferred"
fi
grep -q '^pkexec-adapter true$' "$test_tmp/steps" ||
  fail "pkexec update mode did not use its explicit authorization adapter" "$(cat "$test_tmp/steps")"
for operation in prune snapshot keyring system-upgrade local-runtime apple-graphics boot; do
  grep -q "^pkexec-adapter $operation" "$test_tmp/steps" ||
    fail "strict pkexec did not use the fixed $operation operation" "$(cat "$test_tmp/steps")"
done
grep -q 'pending migrations require interactive completion' "$test_tmp/err" ||
  fail "strict pkexec did not explain deferred migrations" "$(cat "$test_tmp/err")"
[[ ! -e $record ]] || fail "a deferred completion record was written by the update"
pass "strict pkexec uses fixed operations and defers unsafe work"

OMARCHY_TEST_SOURCE_PATH="$local_source" run_update -y || fail "an update reinstalls the package-backed local runtime"
diff <(expected_steps "" omarchy-restart-shell local) <(steps_run) >"$test_tmp/order" ||
  fail "an update reinstalls local after system packages and before migrations" "$(cat "$test_tmp/order")\n$(cat "$test_tmp/err")"
pass "an update reinstalls local after system package updates and before migrations"

OMARCHY_TEST_SOURCE_PATH="$local_source" run_update </dev/null ||
  fail "a local update starts without a confirmation"
diff <(expected_steps "" omarchy-restart-shell local) <(steps_run) >"$test_tmp/order" ||
  fail "a local update prompts or changes the update sequence" "$(cat "$test_tmp/order")"
grep -q '^omarchy-update-system-pkgs unattended=$' "$test_tmp/steps" ||
  fail "a local update without -y is treated as unattended"
pass "a local update skips only the initial confirmation"

# The order that un-sticks a machine whose checkout update kept failing on an
# older, recovery-less updater: the packages — which ship the recovering
# updater — land before the checkout merge, so one press of update heals the
# checkout instead of deadlocking on it. A checkout that still cannot merge
# stops the update after the packages, never before them.
FAILING_STEP=omarchy-update-dev run_update -y &&
  fail "a deferred checkout update reports a failure"
diff <(printf '%s\n' \
      omarchy-update-lock \
      omarchy-update-requires-free-space \
      omarchy-update-pkg-prune \
      omarchy-snapshot \
      omarchy-update-stay-awake \
      omarchy-update-keyring \
      omarchy-update-system-pkgs \
      omarchy-update-dev \
      omarchy-update-stay-awake) \
  <(steps_run) >"$test_tmp/order" ||
  fail "a deferred checkout update still upgrades the packages first" "$(cat "$test_tmp/order")"
pass "a failing checkout update defers after the packages, not before them"

[[ $(cat "$test_tmp/steps.shell-args") == "-q omarchy.system-update clear" ]] ||
  fail "a finished update clears the shell update indicator" "$(cat "$test_tmp/steps.shell-args")"
pass "a finished update clears the shell update indicator without rechecking"

# A channel switch logs its own package transactions first; the log check reads
# only what came after them.
printf 'channel switch output\n' >"$test_tmp/update.log"
run_update -y || fail "an update after a channel switch reports a failure"
[[ $(cat "$test_tmp/steps.analyze-args") == "$(stat -c %s "$test_tmp/update.log")" ]] ||
  fail "the log check starts where the update's own output does" "$(cat "$test_tmp/steps.analyze-args")"
rm "$test_tmp/update.log"
run_update -y || fail "an update without a log reports a failure"
[[ $(cat "$test_tmp/steps.analyze-args") == "0" ]] || fail "without a log the check reads from the start"
pass "the update hands the log check the offset its own output starts at"

analyzer_bin="$test_tmp/analyzer-bin"
mkdir -p "$analyzer_bin"
sed "s#/tmp/omarchy-update\.log#$test_tmp/analyze.log#" "$ROOT/bin/omarchy-update-analyze-logs" >"$analyzer_bin/omarchy-update-analyze-logs"
grep -qF "$test_tmp/analyze.log" "$analyzer_bin/omarchy-update-analyze-logs" && ! grep -qF /tmp/omarchy-update.log "$analyzer_bin/omarchy-update-analyze-logs" ||
  fail "the log check under test reads the test's log"
printf '#!/bin/bash\nexit 1\n' >"$analyzer_bin/omarchy-hw-aarch64-apple"
chmod +x "$analyzer_bin/"*
analyze() { PATH="$analyzer_bin:$PATH" omarchy-update-analyze-logs "$@"; }
build="(4/9) Updating linux initcpios..."
printf '%s\n' "$build" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
switch_end=$(stat -c %s "$test_tmp/analyze.log")
printf '%s\n' "$build" "==> ERROR: module not found" >>"$test_tmp/analyze.log"
[[ $(analyze "$switch_end") == *"may have failed"* ]] || fail "a channel switch's successful build hides the update's failed one"
printf '%s\n' "$build" "==> ERROR: module not found" >"$test_tmp/analyze.log"
for start in "" 999999 "a[0]"; do
  [[ $(analyze "$start") == *"may have failed"* ]] || fail "an unusable offset (${start:-none}) does not read the whole log"
done
pass "the log check reads only the update's own output, or all of it without a usable offset"

grep -q '^omarchy-update-system-pkgs unattended=1$' "$test_tmp/steps" ||
  fail "-y does not mark the update unattended"
run_update </dev/null || fail "a confirmed update reports a failure"
diff <(expected_steps confirmed) <(steps_run) >"$test_tmp/order" ||
  fail "a confirmed update runs a different set of steps" "$(cat "$test_tmp/order")"
grep -q '^omarchy-update-system-pkgs unattended=$' "$test_tmp/steps" ||
  fail "an update a person confirmed is treated as unattended"
pass "-y is what marks an update unattended, not the update itself"
[[ $(cat "$test_tmp/steps.orphan-args") == "-y" ]] || fail "a confirmed update approves orphan removal"
pass "a confirmed update approves orphan removal"

NO_PENDING=1 run_update -y || fail "an update with nothing to migrate reports a failure"
diff <(expected_steps "" "") <(steps_run) >"$test_tmp/order" ||
  fail "an update with nothing to migrate restarts the shell anyway" "$(cat "$test_tmp/order")"
pass "an update restarts the shell before migrating only when migrations are pending"

# Migrations ship with the packages the upgrade installs and are written against
# them. Running them against what is still on disk is the failure this ordering
# exists to prevent, so the update stops where the packages did.
if FAILING_STEP=omarchy-update-system-pkgs run_update -y; then
  fail "an update whose packages did not upgrade passes for a whole one"
fi
for step in omarchy-migrate omarchy-restart-shell omarchy-hook omarchy-update-aur-pkgs omarchy-update-restart; do
  if grep -q "^$step " "$test_tmp/steps"; then
    fail "a blocked package upgrade still runs $step"
  fi
done
pass "a blocked package upgrade stops the update before it migrates"

# Optional tools may fail after system packages have already changed. Finish
# AUR work, verify boot files and release Stay Awake before offering a reboot.
FAILING_STEP=omarchy-update-mise run_update -y || fail "a failed mise update prevents system update completion"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "a failed mise update skips later update steps" "$(cat "$test_tmp/order")"
grep -q "omarchy update mise" "$test_tmp/err" || fail "the tool update failure has no retry guidance"
pass "a mise failure still finishes the update, offers a reboot and explains how to retry"

if OMARCHY_UPDATE_STRICT=1 FAILING_STEP=omarchy-update-mise run_update -y; then
  fail "a strict update accepted a failed optional tool update"
fi
grep -q 'strict update has migration, optional-package, or keyring failures' "$test_tmp/err" ||
  fail "a strict optional-package failure has no completion diagnostic" "$(cat "$test_tmp/err")"
pass "strict update mode rejects optional-package failure before completion"

if OMARCHY_TEST_SOURCE_PATH="$local_source" OMARCHY_UPDATE_EXPECTED_LOCAL_SHA="$local_sha" \
  OMARCHY_UPDATE_STRICT=1 FAILING_STEP='omarchy-migrate --strict' run_update -y; then
  fail "a strict update accepted a failed migration"
fi
grep -q '^omarchy-update-boot ' "$test_tmp/steps" ||
  fail "a strict migration failure skipped boot verification" "$(cat "$test_tmp/steps")"
[[ ! -e $record ]] || fail "a strict migration failure published a completion record"
grep -q 'migrations failed; boot verification will still run' "$test_tmp/err" ||
  fail "a strict migration failure has no deferred-completion diagnostic" "$(cat "$test_tmp/err")"
pass "a strict migration failure still verifies boot but withholds completion"

if OMARCHY_UPDATE_STRICT=1 AUR_PENDING_STATUS=2 run_update -y; then
  fail "a strict update accepted an AUR discovery error"
fi
grep -q '^omarchy-update-boot ' "$test_tmp/steps" ||
  fail "a strict AUR discovery error skipped boot verification" "$(cat "$test_tmp/steps")"
grep -q 'could not determine whether AUR packages need updating' "$test_tmp/err" ||
  fail "a strict AUR discovery error has no diagnostic" "$(cat "$test_tmp/err")"
pass "a strict AUR discovery error still verifies boot but withholds completion"

FAILING_STEP=omarchy-update-aur-pkgs run_update -y || fail "a failed AUR update prevents system update completion"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "a failed AUR update skips later update steps" "$(cat "$test_tmp/order")"
grep -q "omarchy update aur pkgs" "$test_tmp/err" || fail "the AUR update failure has no retry guidance"
pass "an AUR failure still finishes the update, offers a reboot and explains how to retry"

# Multiple Hyprland PIDs must not break the deleted-executable reboot check.
restart_bin="$test_tmp/restart-bin"
restart_home="$test_tmp/restart-home"
mkdir -p "$restart_bin" "$restart_home" "$test_tmp/modules/6.14.0-test"
: >"$test_tmp/modules/6.14.0-test/modules.builtin"

cat >"$restart_bin/uname" <<'SH'
#!/bin/bash
printf '6.14.0-test\n'
SH
cat >"$restart_bin/pacman" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$restart_bin/pgrep" <<'SH'
#!/bin/bash
printf '101\n202\n'
SH
cat >"$restart_bin/readlink" <<'SH'
#!/bin/bash
case "$*" in
  /proc/101/exe) printf '/usr/bin/Hyprland\n' ;;
  /proc/202/exe) printf '/usr/bin/Hyprland (deleted)\n' ;;
  *) exit 1 ;;
esac
SH
cat >"$restart_bin/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s\n' "$1"
SH
cat >"$restart_bin/gum" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$RESTART_PROMPTS"
exit 1
SH
chmod +x "$restart_bin"/*

: >"$test_tmp/restart-prompts"
HOME="$restart_home" \
  OMARCHY_KERNEL_MODULES_PATH="$test_tmp/modules" \
  RESTART_PROMPTS="$test_tmp/restart-prompts" \
  PATH="$restart_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-restart" --reboot-only >/dev/null
grep -q "update.hyprlandReboot" "$test_tmp/restart-prompts" ||
  fail "omarchy-update-restart offers a reboot when a later Hyprland PID runs a deleted binary" "$(cat "$test_tmp/restart-prompts")"
pass "omarchy-update-restart checks every Hyprland PID for a deleted executable"

# Exercise the service phase an older updater executes after replacing its package.
restart_with_marker="$test_tmp/restart-with-marker"
sed "s#/var/lib/omarchy/first-update#$test_tmp/first-update#" "$ROOT/bin/omarchy-update-restart" >"$restart_with_marker"
sudo true
STEP_LOG="$test_tmp/steps" HOME="$restart_home" OMARCHY_UPDATE_LOGGED=0 bash "$restart_with_marker" --services-only >/dev/null
[[ ! -e $test_tmp/first-update ]] || fail "a standalone service restart marks the system updated"
STEP_LOG="$test_tmp/steps" HOME="$restart_home" OMARCHY_UPDATE_LOGGED=1 bash "$restart_with_marker" --services-only >/dev/null
[[ -f $test_tmp/first-update ]] || fail "the post-upgrade service phase leaves no shared completion marker"
pass "only the update's service restart phase records first-update completion"

# Pause archlinux-keyring-wkd-sync.timer around package operations, wait for an
# in-flight Type=oneshot run (ActiveState=activating SubState=start) or queued
# start Job, cancel a pending auto-restart, and restore the timer only when it
# was active before.
wkd_log="$test_tmp/wkd-systemctl.log"
wkd_state="$test_tmp/wkd-state"
cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$WKD_LOG"
case "${1:-}" in
  is-active)
    [[ ${WKD_TIMER_ACTIVE:-0} == 1 ]]
    ;;
  show)
    step=0
    [[ ! -f $WKD_STATE ]] || step=$(<"$WKD_STATE")
    echo $((step + 1)) >"$WKD_STATE"
    case "${WKD_SERVICE_MODE:-inactive}" in
      oneshot-then-done)
        if (( step == 0 )); then
          printf 'ActiveState=activating\nSubState=start\nJob=\n'
        elif (( step == 1 )); then
          printf 'ActiveState=inactive\nSubState=dead\nJob=42\n'
        else
          printf 'ActiveState=inactive\nSubState=dead\nJob=\n'
        fi
        ;;
      auto-restart)
        printf 'ActiveState=activating\nSubState=auto-restart\nJob=\n'
        ;;
      *)
        printf 'ActiveState=inactive\nSubState=dead\nJob=\n'
        ;;
    esac
    ;;
  stop|start)
    printf 'systemctl:%s %s\n' "$1" "$2" >>"$STEP_LOG"
    if [[ $1 == "start" && ${WKD_START_FAIL_FIRST:-0} == 1 && ! -f $WKD_STATE.started ]]; then
      touch "$WKD_STATE.started"
      exit 1
    fi
    exit 0
    ;;
esac
SH
cat >"$stub_bin/sleep" <<'SH'
#!/bin/bash
[[ ${1:-} == "1" ]] && exit 0
exec /usr/bin/sleep "$@"
SH
chmod +x "$stub_bin/systemctl" "$stub_bin/sleep"

: >"$wkd_log"
rm -f "$wkd_state"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=1 WKD_SERVICE_MODE=oneshot-then-done \
  run_update -y || fail "update succeeds after waiting for an active wkd-sync oneshot run"
stop_line=$(grep -n '^systemctl:stop archlinux-keyring-wkd-sync.timer$' "$test_tmp/steps" | cut -d: -f1 || true)
keyring_line=$(grep -n '^omarchy-update-keyring ' "$test_tmp/steps" | cut -d: -f1 || true)
aur_line=$(grep -n '^omarchy-update-aur-pkgs ' "$test_tmp/steps" | cut -d: -f1 || true)
start_line=$(grep -n '^systemctl:start archlinux-keyring-wkd-sync.timer$' "$test_tmp/steps" | cut -d: -f1 || true)
[[ -n $stop_line && -n $keyring_line && -n $aur_line && -n $start_line ]] &&
  (( stop_line < keyring_line && aur_line < start_line )) ||
  fail "update pauses wkd-sync timer before keyring/package steps and restarts it after AUR" "$(cat "$test_tmp/steps")"
! grep -qx 'systemctl stop archlinux-keyring-wkd-sync.service' "$wkd_log" ||
  fail "update waits for an in-flight wkd-sync oneshot run instead of killing it" "$(cat "$wkd_log")"
(( $(<"$wkd_state") >= 3 )) ||
  fail "update polled until activating oneshot and queued Job finished" "polls=$(<"$wkd_state")"
pass "update pauses active wkd-sync timer around package steps, waits for oneshot/job, and restarts timer"

: >"$wkd_log"
rm -f "$wkd_state"
nonstrict_pkexec_log="$test_tmp/nonstrict-pkexec"
: >"$nonstrict_pkexec_log"
rm -f "$pkexec_shim/pkexec"
cat >"$pkexec_shim/pkexec" <<'STUB'
#!/bin/bash
printf 'pkexec %s\n' "$*" >>"$NONSTRICT_PKEXEC_LOG"
exec "$@"
STUB
chmod +x "$pkexec_shim/pkexec"
nonstrict_runtime=$(mktemp -d)
if ! WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=1 WKD_SERVICE_MODE=inactive \
  NONSTRICT_PKEXEC_LOG="$nonstrict_pkexec_log" XDG_RUNTIME_DIR="$nonstrict_runtime" \
  OMARCHY_PKEXEC_SESSION_BROKER=1 \
  OMARCHY_TEST_PKEXEC_SHIM=1 OMARCHY_UPDATE_PKEXEC=1 OMARCHY_UPDATE_PKEXEC_SHIM=1 \
  OMARCHY_UPDATE_PKEXEC_SUDO="$stub_bin/omarchy-update-pkexec-sudo" OMARCHY_UPDATE_STRICT=0 \
  run_update -y; then
  fail "non-strict pkexec update failed" "$(cat "$test_tmp/err")"
fi
[[ $(wc -l <"$nonstrict_pkexec_log") == 1 ]] ||
  fail "non-strict pkexec started one privileged helper" "$(cat "$nonstrict_pkexec_log")"
grep -q '^pkexec /usr/bin/python3 .*update-privilege.py --serve ' "$nonstrict_pkexec_log" ||
  fail "non-strict pkexec did not authorize the shared helper" "$(cat "$nonstrict_pkexec_log")"
! grep -q '^pkexec-adapter ' "$test_tmp/steps" ||
  fail "non-strict pkexec used the fixed-operation adapter" "$(cat "$test_tmp/steps")"
python3 "$SUDO_TEST_ROOT/default/py/update-privilege.py" --client \
  --socket "$nonstrict_runtime/omarchy-pkexec-$(id -u)/broker.sock" -- __omarchy_update_privilege_shutdown__
rm -rf "$nonstrict_runtime"
rm -f "$pkexec_shim/pkexec"
ln -sfn /usr/bin/pkexec "$pkexec_shim/pkexec"
pass "non-strict pkexec authorizes once through the shared helper"

: >"$wkd_log"
rm -f "$wkd_state"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=0 WKD_SERVICE_MODE=auto-restart \
  run_update -y || fail "update cancels a pending wkd-sync auto-restart safely"
grep -qx 'systemctl stop archlinux-keyring-wkd-sync.service' "$wkd_log" ||
  fail "update stops wkd-sync service when queued in auto-restart" "$(cat "$wkd_log")"
! grep -qx 'systemctl start archlinux-keyring-wkd-sync.timer' "$wkd_log" ||
  fail "update never starts wkd-sync timer when it was inactive beforehand" "$(cat "$wkd_log")"
pass "update cancels pending wkd-sync auto-restart and leaves an inactive timer stopped"

: >"$wkd_log"
rm -f "$wkd_state" "$wkd_state.started"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=1 WKD_SERVICE_MODE=inactive \
  WKD_START_FAIL_FIRST=1 run_update -y || fail "update still finishes if first timer restart fails"
(( $(grep -cx 'systemctl start archlinux-keyring-wkd-sync.timer' "$wkd_log") == 2 )) ||
  fail "cleanup retries restarting wkd-sync timer when the first restart fails" "$(cat "$wkd_log")"
pass "update retries restarting wkd-sync timer in cleanup if the first restart fails"

: >"$wkd_log"
rm -f "$wkd_state"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=1 WKD_SERVICE_MODE=inactive \
  FAILING_STEP=omarchy-update-system-pkgs run_update -y && fail "failed system-pkgs should fail update"
grep -qx 'systemctl start archlinux-keyring-wkd-sync.timer' "$wkd_log" ||
  fail "update restores a paused wkd-sync timer even when the update fails" "$(cat "$wkd_log")"
pass "update restores a paused wkd-sync timer on failure"

# A release ISO still has the stable package names installed. Installing the
# freshly built local runtime must explicitly approve the stable-to-dev package
# conflicts; --noconfirm alone answers no and leaves the first update half done.
dev_install="$test_tmp/dev-install"
dev_home="$dev_install/home"
dev_bin="$dev_install/bin"
package_checkout="$dev_home/Projects/omarchy-pkgs"
source_checkout="$dev_install/source"
pkexec_log="$dev_install/pkexec.log"
mkdir -p "$package_checkout" "$dev_bin" "$source_checkout"
git -C "$source_checkout" init -q --initial-branch=local
printf 'fixture\n' >"$source_checkout/README"
printf 'ignored-local\n' >"$source_checkout/.gitignore"
git -C "$source_checkout" config user.name test
git -C "$source_checkout" config user.email test@example.invalid
git -C "$package_checkout" init -q --initial-branch=main
mkdir -p "$package_checkout/pkgbuilds/omarchy-settings-dev" "$package_checkout/pkgbuilds/omarchy-dev"
for pkg in omarchy-settings-dev omarchy-dev; do
  printf 'pkgname=%s\npkgver=1\n' "$pkg" >"$package_checkout/pkgbuilds/$pkg/PKGBUILD"
done
git -C "$package_checkout" config user.name test
git -C "$package_checkout" config user.email test@example.invalid
git -C "$package_checkout" add .
git -C "$package_checkout" commit -qm fixture
git -C "$package_checkout" switch -q -c feat/omarchy-cpp-replacements
package_ref=$(git -C "$package_checkout" rev-parse HEAD)
printf 'newer recipe without a version\n' >"$package_checkout/pkgbuilds/omarchy-dev/PKGBUILD"
git -C "$package_checkout" commit -qam newer
git clone -q --bare "$package_checkout" "$dev_install/pkg-published.git"
git config --file "$dev_install/gitconfig" \
  "url.file://$dev_install/pkg-published.git.insteadOf" "https://github.com/aattilio/omarchy-pkgs.git"
# The installer isolates global Git config; provide the fixture's URL rewrite
# through Git's explicit environment config instead.
export GIT_CONFIG_COUNT=1
export GIT_CONFIG_KEY_0="url.file://$dev_install/pkg-published.git.insteadOf"
export GIT_CONFIG_VALUE_0="https://github.com/aattilio/omarchy-pkgs.git"
printf 'unpublished recipe\n' >"$package_checkout/pkgbuilds/omarchy-dev/PKGBUILD"
mkdir -p "$source_checkout/bin" "$source_checkout/default/omarchy"
cp "$ROOT/bin/omarchy-local-source-remote" "$source_checkout/bin/"
printf '%s\n' "$package_ref" >"$source_checkout/default/omarchy/local-packaging.ref"
git -C "$source_checkout" add .
git -C "$source_checkout" commit -qm fixture
git init -q --bare -b local "$dev_install/published.git"
git -C "$source_checkout" remote add aattilio "$dev_install/published.git"
git -C "$source_checkout" push -q aattilio local
git -C "$source_checkout" remote set-url aattilio ssh://git@github.com/aattilio/os.git
git -C "$source_checkout" config core.sshCommand "$ROOT/test/shell.d/fixtures/git-canonical-ssh"
export GIT_SSH_VARIANT=simple GIT_FIXTURE_REMOTE="$dev_install/published.git"
printf 'not part of the published revision\n' >"$source_checkout/ignored-local"
printf 'README export-ignore\n' >"$source_checkout/.git/info/attributes"

cat >"$dev_bin/makepkg" <<'STUB'
#!/bin/bash
if [[ ! -f $OMARCHY_SRC/README || -e $OMARCHY_SRC/ignored-local ]]; then
  echo "The package source is not an isolated published snapshot." >&2
  exit 1
fi
if [[ -n ${MAKEPKG_MUTATE_SOURCE:-} ]]; then
  printf 'concurrent modification\n' >>"$MAKEPKG_MUTATE_SOURCE/README"
fi
if [[ -n ${MAKEPKG_PUBLISH_TIP:-} ]]; then
  git -C "$MAKEPKG_PUBLISH_TIP" push -q "$GIT_FIXTURE_REMOTE" HEAD:refs/heads/local
fi
grep '^pkgver=' "$PWD/PKGBUILD" >>"$MAKEPKG_LOG"
touch "${PWD##*/}-fixture.pkg.tar.zst"
STUB
cat >"$dev_bin/omarchy-shell" <<'STUB'
#!/bin/bash
if [[ -n ${POLKIT_LOG:-} ]]; then
  printf '%s\n' "$@" >"$POLKIT_LOG"
fi
exit 0
STUB
cat >"$dev_bin/pkexec" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$PKEXEC_LOG"
STUB
chmod +x "$dev_bin/"*
sed -e "s#/usr/bin/pkexec#$dev_bin/pkexec#g" \
  -e "s#/usr/bin/omarchy-update-pkexec-sudo#$dev_bin/omarchy-update-pkexec-sudo#g" \
  "$ROOT/bin/omarchy-update-dev-install" >"$dev_bin/omarchy-update-dev-install"
chmod +x "$dev_bin/omarchy-update-dev-install"
PKEXEC_LOG="$pkexec_log" \
  POLKIT_LOG="$dev_install/polkit.log" \
  MAKEPKG_LOG="$dev_install/makepkg.log" \
  GIT_CONFIG_GLOBAL="$dev_install/gitconfig" \
  HOME="$dev_home" \
  OMARCHY_SOURCE_PATH="$source_checkout" \
  PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/out" 2>&1 ||
  fail "the local runtime installer builds both dev packages" "$(cat "$dev_install/out")"
[[ $(wc -l <"$pkexec_log") == 1 ]] || fail "the local runtime installer uses one transaction for both dev packages"
IFS= read -r command <"$pkexec_log"
[[ $command == "/usr/bin/pacman -U --noconfirm --ask 4 "* ]] ||
  fail "the local runtime installer approves the stable-to-dev package replacements" "$command"
[[ $command == *"omarchy-settings-dev-fixture.pkg.tar.zst"* &&
  $command == *"omarchy-dev-fixture.pkg.tar.zst"* ]] ||
  fail "the local runtime installer replaces settings and runtime in the same transaction" "$command"
mapfile -t install_polkit_args <"$dev_install/polkit.log"
[[ ${#install_polkit_args[@]} == 5 &&
  ${install_polkit_args[0]} == "-q" &&
  ${install_polkit_args[1]} == "omarchy.polkit" &&
  ${install_polkit_args[2]} == "expect" &&
  ${install_polkit_args[3]} == "$command" &&
  ${install_polkit_args[4]} == "Omarchy needs to install the updated local runtime" ]] ||
  fail "the runtime installer supplies a matching authorization reason"
pass "first local runtime update atomically replaces both stable packages with dev packages"

# The numeric commit count, not the lexicographic SHA, orders dev packages.
# Both packages must carry the same source identity in their pkgver.
mapfile -t dev_versions < <(cut -d= -f2- "$dev_install/makepkg.log")
(( ${#dev_versions[@]} == 2 )) || fail "both dev package versions were recorded"
[[ ${dev_versions[0]} == "${dev_versions[1]}" ]] ||
  fail "settings and runtime use the same dev source version" "${dev_versions[*]}"
expected_count=$(git -C "$source_checkout" rev-list --count HEAD)
expected_sha=$(git -C "$source_checkout" rev-parse HEAD)
[[ ${dev_versions[0]} == "dev.local.$expected_count.$expected_sha" ]] ||
  fail "dev pkgver carries the numeric commit count and source SHA" "${dev_versions[0]}"
[[ $(vercmp dev.local.zzzz "${dev_versions[0]}") == "-1" ]] ||
  fail "a newer numeric dev version is not treated as a downgrade" "${dev_versions[0]}"
pass "dev package versions follow commit order instead of SHA lexical order"

if PKEXEC_LOG="$pkexec_log" MAKEPKG_LOG="$dev_install/makepkg.log" \
  MAKEPKG_MUTATE_SOURCE="$source_checkout" \
  GIT_CONFIG_GLOBAL="$dev_install/gitconfig" HOME="$dev_home" \
  OMARCHY_SOURCE_PATH="$source_checkout" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/concurrent-out" 2>&1; then
  fail "a source change during the build must stop installation"
fi
grep -q "local source changed during the runtime build" "$dev_install/concurrent-out" ||
  fail "the installer explains a concurrent source change" "$(cat "$dev_install/concurrent-out")"
[[ $(wc -l <"$pkexec_log") == 1 ]] || fail "a source change never reaches pkexec"
printf 'fixture\n' >"$source_checkout/README"
pass "a concurrent source change prevents installation"

tip_checkout="$dev_install/new-tip"
git clone -q "$dev_install/published.git" "$tip_checkout"
git -C "$tip_checkout" config user.name test
git -C "$tip_checkout" config user.email test@example.invalid
printf 'new tip\n' >"$tip_checkout/new-tip"
git -C "$tip_checkout" add new-tip
git -C "$tip_checkout" commit -qm "advance published tip"
if PKEXEC_LOG="$pkexec_log" MAKEPKG_LOG="$dev_install/makepkg.log" \
  MAKEPKG_PUBLISH_TIP="$tip_checkout" \
  GIT_CONFIG_GLOBAL="$dev_install/gitconfig" HOME="$dev_home" \
  OMARCHY_SOURCE_PATH="$source_checkout" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/new-tip-out" 2>&1; then
  fail "a published tip change during the build must stop installation"
fi
grep -q "published local advanced during the runtime build" "$dev_install/new-tip-out" ||
  fail "the installer explains a changed published tip" "$(cat "$dev_install/new-tip-out")"
[[ $(wc -l <"$pkexec_log") == 1 ]] || fail "a changed published tip never reaches pkexec"
git -C "$source_checkout" merge -q --ff-only aattilio/local
pass "a changed published tip prevents installation"

printf 'README export-ignore\n' >"$source_checkout/.gitattributes"
git -C "$source_checkout" add .gitattributes
git -C "$source_checkout" commit -qm "add export attributes"
git -C "$source_checkout" push -q aattilio local
if PKEXEC_LOG="$pkexec_log" MAKEPKG_LOG="$dev_install/makepkg.log" \
  GIT_CONFIG_GLOBAL="$dev_install/gitconfig" HOME="$dev_home" \
  OMARCHY_SOURCE_PATH="$source_checkout" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/attributes-out" 2>&1; then
  fail "a source with unsupported export attributes must not be built"
fi
grep -q "do not support submodules or .gitattributes" "$dev_install/attributes-out" ||
  fail "the installer explains unsupported source attributes" "$(cat "$dev_install/attributes-out")"
[[ $(wc -l <"$pkexec_log") == 1 ]] || fail "unsupported source attributes never reach pkexec"
git -C "$source_checkout" rm -q .gitattributes
git -C "$source_checkout" commit -qm "remove export attributes"
git -C "$source_checkout" push -q aattilio local
pass "tracked export attributes stop the runtime build"

submodule_commit=$(git -C "$source_checkout" rev-parse HEAD)
git -C "$source_checkout" update-index --add --cacheinfo "160000,$submodule_commit,submodule"
mkdir "$source_checkout/submodule"
git -C "$source_checkout" commit -qm "add submodule fixture"
git -C "$source_checkout" push -q aattilio local
if PKEXEC_LOG="$pkexec_log" MAKEPKG_LOG="$dev_install/makepkg.log" \
  GIT_CONFIG_GLOBAL="$dev_install/gitconfig" HOME="$dev_home" \
  OMARCHY_SOURCE_PATH="$source_checkout" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/submodule-out" 2>&1; then
  fail "a source with an unsupported submodule must not be built"
fi
grep -q "do not support submodules or .gitattributes" "$dev_install/submodule-out" ||
  fail "the installer explains unsupported submodules" "$(cat "$dev_install/submodule-out")"
[[ $(wc -l <"$pkexec_log") == 1 ]] || fail "unsupported submodules never reach pkexec"
git -C "$source_checkout" rm -q --cached submodule
rmdir "$source_checkout/submodule"
git -C "$source_checkout" commit -qm "remove submodule fixture"
git -C "$source_checkout" push -q aattilio local
pass "tracked submodules stop the runtime build"

for invalid_ref in "not-a-commit" "0000000000000000000000000000000000000000"; do
  printf '%s\n' "$invalid_ref" >"$source_checkout/default/omarchy/local-packaging.ref"
  git -C "$source_checkout" commit -qam "invalid recipe pin"
  git -C "$source_checkout" push -q aattilio local
  if PKEXEC_LOG="$pkexec_log" MAKEPKG_LOG="$dev_install/makepkg.log" \
    GIT_CONFIG_GLOBAL="$dev_install/gitconfig" HOME="$dev_home" \
    OMARCHY_SOURCE_PATH="$source_checkout" PATH="$dev_bin:$PATH" \
    "$dev_bin/omarchy-update-dev-install" >"$dev_install/pin-out" 2>&1; then
    fail "an invalid or unpublished packaging revision must stop the runtime build"
  fi
done
[[ $(wc -l <"$pkexec_log") == 1 ]] || fail "invalid packaging revisions never install packages"
pass "invalid and unpublished packaging revisions stop before installation"

# A downstream local build must come from the published ref, not from private
# or uncommitted state. These cases stop before makepkg or pkexec.
guard_remote="$dev_install/guard-remote.git"
guard_source="$dev_install/guard-source"
git init -q --bare -b local "$guard_remote"
git init -q -b local "$guard_source"
git -C "$guard_source" config user.name test
git -C "$guard_source" config user.email test@example.invalid
mkdir -p "$guard_source/bin"
cp "$ROOT/bin/omarchy-local-source-remote" "$guard_source/bin/"
printf 'fixture\n' >"$guard_source/README"
git -C "$guard_source" add README bin
git -C "$guard_source" commit -qm fixture
git -C "$guard_source" remote add aattilio "$guard_remote"
git -C "$guard_source" push -q aattilio local
git -C "$guard_source" remote set-url aattilio ssh://git@github.com/aattilio/os.git
git -C "$guard_source" config core.sshCommand "$ROOT/test/shell.d/fixtures/git-canonical-ssh"
export GIT_FIXTURE_REMOTE="$guard_remote"
git -C "$guard_source" fetch -q aattilio
git -C "$guard_source" switch -q -c private
if HOME="$dev_home" OMARCHY_SOURCE_PATH="$guard_source" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/guard-out" 2>&1; then
  fail "the local runtime installer accepts a different branch"
fi
git -C "$guard_source" switch -q local
git -C "$guard_source" remote remove aattilio
if HOME="$dev_home" OMARCHY_SOURCE_PATH="$guard_source" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/guard-out" 2>&1; then
  fail "the local runtime installer accepts a checkout without a downstream remote"
fi
git -C "$guard_source" remote add aattilio "$guard_remote"
if HOME="$dev_home" OMARCHY_SOURCE_PATH="$guard_source" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/guard-out" 2>&1; then
  fail "the local runtime installer accepts an unrelated remote named aattilio"
fi
grep -q "cannot find the downstream" "$dev_install/guard-out" ||
  fail "the local runtime installer explains the unrelated remote" "$(cat "$dev_install/guard-out")"
git -C "$guard_source" remote set-url aattilio ssh://git@github.com/aattilio/os.git
printf 'private\n' >>"$guard_source/README"
git -C "$guard_source" commit -qam private
if HOME="$dev_home" OMARCHY_SOURCE_PATH="$guard_source" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/guard-out" 2>&1; then
  fail "the local runtime installer accepts an ahead source checkout"
fi
grep -q "not at its published" "$dev_install/guard-out" ||
  fail "the local runtime installer explains the published-ref mismatch" "$(cat "$dev_install/guard-out")"
git -C "$guard_source" reset -q --hard aattilio/local
printf 'dirty\n' >>"$guard_source/README"
if HOME="$dev_home" OMARCHY_SOURCE_PATH="$guard_source" PATH="$dev_bin:$PATH" \
  "$dev_bin/omarchy-update-dev-install" >"$dev_install/guard-out" 2>&1; then
  fail "the local runtime installer accepts a dirty source checkout"
fi
grep -q "dirty checkout" "$dev_install/guard-out" ||
  fail "the local runtime installer explains the dirty checkout" "$(cat "$dev_install/guard-out")"
pass "the local runtime installer refuses wrong-branch, missing-remote, ahead and dirty checkouts"

