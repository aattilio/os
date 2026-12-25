#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command python3
require_command pacman-conf

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export OMARCHY_PATH="$ROOT"
source "$ROOT/install/helpers/pacman.sh"

platforms=(x86 aarch64 aarch64-apple)

# There is one repository template pair per platform, and every supported
# platform resolves to the same downstream local source.
for platform in x86 aarch64 aarch64-apple aarch64-qualcomm aarch64-n1x aarch64-gb10; do
  templates=$(omarchy_pacman_templates "$platform")
  [[ $(omarchy_pacman_default "$platform") == local ]] || fail "$platform does not use local"
  [[ -f $templates/pacman-local.conf && -f $templates/mirrorlist-local ]] ||
    fail "$platform has no local template pair"
  if find "$templates" -maxdepth 1 -type f \
    \( -name 'pacman-stable.conf' -o -name 'pacman-rc.conf' -o -name 'pacman-edge.conf' \
       -o -name 'mirrorlist-stable' -o -name 'mirrorlist-rc' -o -name 'mirrorlist-edge' \) | grep -q .; then
    fail "$platform still ships another release template"
  fi
done
! omarchy_pacman_templates riscv 2>/dev/null || fail "an unknown platform has templates"
! omarchy_pacman_default riscv 2>/dev/null || fail "an unknown platform has a default"
pass "every supported platform has exactly the local repository template pair"

# pacman must be able to read each template without a channel argument.
for platform in "${platforms[@]}"; do
  templates=$(omarchy_pacman_templates "$platform")
  sed "s|/etc/pacman.d/mirrorlist|$templates/mirrorlist-local|" \
    "$templates/pacman-local.conf" >"$work/pacman.conf"
  list=$(pacman-conf --config "$work/pacman.conf" --repo-list | tr '\n' ' ') ||
    fail "$platform local template is not readable by pacman"
  case $platform in
    x86) expected="omarchy core extra multilib " ;;
    *) expected="omarchy core extra alarm " ;;
  esac
  [[ $list == "$expected" ]] || fail "$platform repository order" "$list"
  server=$(sed -n '/^\[omarchy\]/,/^\[/s/^Server = //p' "$templates/pacman-local.conf")
  [[ $server == 'https://pkgs.omarchy.org/edge/$arch' ]] ||
    fail "$platform local Omarchy mirror" "$server"
  mirror=$(sed -n 's/^Server = //p' "$templates/mirrorlist-local")
  case $platform in
    x86) expected_mirror='https://mirror.omarchy.org/$repo/os/$arch' ;;
    *) expected_mirror='https://arm-mirror.omarchy.org/$arch/$repo' ;;
  esac
  [[ $mirror == "$expected_mirror" ]] || fail "$platform Arch mirror" "$mirror"
done
pass "pacman reads every local template and its repositories in order"

# Applying the hidden helper directly always selects local, regardless of any
# legacy mirror environment variable.
mkdir -p "$work/bin"
printf '#!/bin/bash\necho "${REGION_TEST_PLATFORM:-x86}"\n' >"$work/bin/omarchy-hw-platform"
chmod +x "$work/bin/omarchy-hw-platform"
for platform in "${platforms[@]}"; do
  target="$work/target-$platform"
  mkdir -p "$target/etc"
  templates=$(omarchy_pacman_templates "$platform")
  REGION_TEST_PLATFORM=$platform OMARCHY_MIRROR=stable \
    PATH="$work/bin:$PATH" "$ROOT/bin/omarchy-apply-pacman" "$target"
  cmp "$templates/pacman-local.conf" "$target/etc/pacman.conf" ||
    fail "$platform apply did not copy the local pacman.conf"
  cmp "$templates/mirrorlist-local" "$target/etc/pacman.d/mirrorlist" ||
    fail "$platform apply did not copy the local mirrorlist"
done
pass "install finalization always applies the local templates"

# Refresh is tested with every privileged operation redirected to the fixture.
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
copy_boundary_file bin/omarchy-refresh-pacman
copy_boundary_file bin/omarchy-apply-pacman
refresh() {
  "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" "$@" >"$boundary_tmp/output" 2>&1
}
for platform in "${platforms[@]}"; do
  case $platform in
    x86) templates=$SUDO_TEST_ROOT/default/pacman ;;
    aarch64) templates=$SUDO_TEST_ROOT/default/pacman/aarch64 ;;
    aarch64-apple) templates=$SUDO_TEST_ROOT/default/pacman/aarch64-apple ;;
  esac
  reset_boundary
  SUDO_TEST_PLATFORM=$platform refresh || fail "$platform refresh failed" "$(<"$boundary_tmp/output")"
  python3 - "$SUDO_TEST_LOG" "$templates" <<'PY'
import sys
<<<<<<< HEAD
events = open(sys.argv[1]).read().splitlines()
templates, channel = sys.argv[2:]
# The caller renders from the platform's templates; root backs up and copies
# the result.
copies = [e for e in events if e.startswith('step:cp ')]
assert len(copies) == 6, events
rendered = copies[0].split()[-1].rsplit('/', 1)[0]
expected = [
  f'step:cp {templates}/pacman-{channel}.conf {rendered}/pacman.conf',
  f'step:cp {templates}/mirrorlist-{channel} {rendered}/mirrorlist',
  'step:cp -f /etc/pacman.conf /etc/pacman.conf.bak',
  'step:cp -f /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak',
  f'step:cp -f {rendered}/pacman.conf /etc/pacman.conf',
  f'step:cp -f {rendered}/mirrorlist /etc/pacman.d/mirrorlist',
]
assert copies == expected, events
hook = events.index('step:omarchy-hook pre-refresh-pacman')
upgrade = 'step:pacman -Syyuu --noconfirm'
if channel in ('stable', 'rc'):
  # With no -dev packages installed, a refresh must not force a swap or accept conflicts.
  upgrade += ' --ignore omarchy-dev,omarchy-settings-dev'
transaction = events.index(upgrade)
assert events.index(expected[-1]) < hook < transaction, events
=======
log, templates = sys.argv[1:]
events = open(log).read().splitlines()
assert any(e.startswith(f"step:cp {templates}/pacman-local.conf ") for e in events), events
assert any(e.startswith(f"step:cp {templates}/mirrorlist-local ") for e in events), events
transaction = next(e for e in events if e.startswith("step:pacman -Syyuu"))
assert "--ignore omarchy-dev,omarchy-settings-dev" in transaction, events
hook = events.index("step:omarchy-hook pre-refresh-pacman")
assert max(i for i, e in enumerate(events) if e.startswith("sudo cp ")) < hook, events
assert hook < events.index(transaction), events
>>>>>>> b5f4d43aa9 (Consolidate to single local channel and add local update runner)
PY
done
pass "refresh renders and copies only local templates, then preserves the local runtime"

reset_boundary
status=0
"$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" local extra >"$boundary_tmp/stdout" 2>"$boundary_tmp/stderr" || status=$?
(( status == 2 )) || fail "refresh accepted a channel argument" "status $status"
grep -Fqx 'Usage: omarchy refresh pacman' "$boundary_tmp/stderr" ||
  fail "refresh usage names a channel" "$(<"$boundary_tmp/stderr")"
[[ ! -s $SUDO_TEST_LOG ]] || fail "invalid refresh changed the system" "$(<"$SUDO_TEST_LOG")"
pass "refresh rejects arguments without changing anything"

mv "$SUDO_TEST_ROOT/default/pacman/pacman-local.conf" "$boundary_tmp/saved-local"
reset_boundary
if refresh; then fail "refresh accepted a missing local template"; fi
[[ ! -s $SUDO_TEST_LOG ]] || fail "missing template reached privileged work" "$(<"$SUDO_TEST_LOG")"
mv "$boundary_tmp/saved-local" "$SUDO_TEST_ROOT/default/pacman/pacman-local.conf"
pass "a missing local template stops before privileged work"

cat >"$SUDO_TEST_ROOT/bin/omarchy-hw-platform" <<'STUB'
#!/bin/bash
exit 1
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-hw-platform"
reset_boundary
if refresh; then fail "refresh accepted an unknown platform"; fi
[[ ! -s $SUDO_TEST_LOG ]] || fail "unknown platform reached privileged work" "$(<"$SUDO_TEST_LOG")"
pass "an unknown platform stops before privileged work"
