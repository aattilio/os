#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_platform_fixtures "platform package lists"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export OMARCHY_PATH="$ROOT"
export OMARCHY_SOURCE_PATH=
export PATH="$ROOT/bin:$PATH"

names() {
  sed -e 's/[[:space:]]*#.*$//' -e '/^[[:space:]]*$/d' "$@"
}

base=$(names "$ROOT/install/omarchy-base.packages")
aarch64=$(names "$ROOT/install/omarchy-aarch64.packages")

for platform in aarch64-apple aarch64 x86; do
  fake_platform "$work/$platform" "$platform"
  defaults=$(OMARCHY_PROC_ROOT="$work/$platform/proc" PATH="$work/$platform/bin:$ROOT/bin:$PATH" omarchy-pkg-defaults)
  [[ $defaults == "$(omarchy-pkg-defaults "$platform")" ]] ||
    fail "$platform: the detected platform selects its own list"
  printf '%s\n' "$defaults" >"$work/$platform.packages"

  # The local debloat keeps Superwhisper out of the defaults: it is opt-in
  # through omarchy-install-dictation-superwhisper.
  grep -Fxq superwhisper-bin "$work/$platform.packages" && fail "$platform: Superwhisper is not a default package"
  [[ -z $(sort "$work/$platform.packages" | uniq -d) ]] || fail "$platform: each package is listed once"
  # aarch64 platforms leave out the base packages only x86_64 builds, and
  # Apple Silicon also leaves out omarchy-boot-secure (Macs boot via m1n1).
  expected_base=$base
  if [[ $platform != "x86" ]]; then
    skips=$(names "$ROOT/install/omarchy-x86_64-only.packages")
    if [[ $platform == "aarch64-apple" ]]; then
      skips=$(printf '%s\nomarchy-boot-secure\n' "$skips" | sed '/^$/d')
    fi
    if [[ -n $skips ]]; then
      expected_base=$(grep -vxF -f <(printf '%s\n' "$skips") <<<"$base")
    fi
  fi
  [[ $(head -n "$(wc -l <<<"$expected_base")" "$work/$platform.packages") == "$expected_base" ]] ||
    fail "$platform: the base list comes first, unchanged"

  case $platform in
    x86)
      # The local debloat adds the x86_64-only list (no aarch64 build) on top
      # of the base list.
      [[ $defaults == "$base"$( [[ -s $ROOT/install/omarchy-x86_64-only.packages ]] && printf '\n%s' "$(names "$ROOT/install/omarchy-x86_64-only.packages")" ) ]] ||
        fail "x86_64 installs exactly the base list plus the x86_64-only list"
      ;;
    *)
      while IFS= read -r package; do
        grep -Fxq "$package" "$work/$platform.packages" || fail "$platform: aarch64 addition $package"
      done <<<"$aarch64"
      ;;
  esac

  # The Mac's packages, and wf-recorder, which records its screen: nothing else
  # captures on Apple Silicon.
  for package in omarchy-mac omarchy-mac-boot wf-recorder; do
    if [[ $platform == "aarch64-apple" ]]; then
      grep -Fxq "$package" "$work/$platform.packages" || fail "Apple Silicon adds $package"
    else
      ! grep -Fxq "$package" "$work/$platform.packages" || fail "$platform: no $package"
    fi
  done
done
pass "each platform composes the base, architecture and platform lists"

# A hardware family's own list joins only that family's set, after the base and
# architecture lists; plain aarch64 composes the others alone.
tree="$work/tree"
mkdir -p "$tree/install"
cp "$ROOT"/install/omarchy-*.packages "$tree/install/"
printf '# test addition\nexample-board-support\nzram-generator\n' >"$tree/install/omarchy-aarch64-apple.packages"
for platform in aarch64-apple aarch64 x86; do
  defaults=$(OMARCHY_PATH="$tree" omarchy-pkg-defaults "$platform")
  if [[ $platform == "aarch64-apple" ]]; then
    [[ $(tail -n 1 <<<"$defaults") == "example-board-support" ]] || fail "a platform list is added after the others" "$defaults"
    (( $(grep -cx zram-generator <<<"$defaults") == 1 )) || fail "a name in two lists is installed once" "$defaults"
  else
    ! grep -Fxq example-board-support <<<"$defaults" || fail "$platform: another platform's list stays out"
  fi
done
pass "a platform list joins only its own platform's set"

# Snapdragon, the N1x and the GB10 add their own lists after the aarch64
# additions; no other platform gets them.
names_of() { sed -e 's/[[:space:]]*#.*$//' -e '/^[[:space:]]*$/d' "$ROOT/install/omarchy-$1.packages"; }
for family in aarch64-qualcomm aarch64-n1x aarch64-gb10; do
  defaults=$(OMARCHY_PATH="$ROOT" omarchy-pkg-defaults "$family")
  [[ $(tail -n "$(names_of "$family" | wc -l)" <<<"$defaults") == "$(names_of "$family")" ]] ||
    fail "$family's own list comes last" "$defaults"
  while IFS= read -r package; do
    grep -Fxq "$package" <<<"$defaults" || fail "$family keeps the aarch64 addition $package"
  done < <(names_of aarch64)
  # Use the tree with a synthetic Apple list: two families can request the
  # same package independently, as Apple Silicon and Snapdragon do for wf-recorder.
  for other in aarch64 aarch64-apple x86; do
    while IFS= read -r package; do
      ! grep -Fxq "$package" <<<"$(OMARCHY_PATH="$tree" omarchy-pkg-defaults "$other")" ||
        fail "$other leaves out $family's $package"
    done < <(names_of "$family")
  done
done
grep -Fxq linux-omarchy <<<"$(names_of aarch64-n1x)" || fail "the N1x list names its kernel"
! grep -Eq 'proart|asus|xps' <<<"$(names_of aarch64-n1x)" || fail "a single N1x model's packages stay with its hardware setup"
pass "Snapdragon, the N1x and the GB10 add their own lists, and only they do"

# Image builders written before the platform names settled pass the old names.
for legacy in apple-silicon:aarch64-apple generic-aarch64:aarch64 generic:x86 qualcomm:aarch64-qualcomm; do
  [[ $(omarchy-pkg-defaults "${legacy%%:*}") == "$(omarchy-pkg-defaults "${legacy#*:}")" ]] ||
    fail "the old name ${legacy%%:*} composes the ${legacy#*:} set"
done
pass "the old platform names compose the same sets"

# Base packages that only x86_64 builds stay out of every aarch64 set;
# omarchy-boot-secure ships on x86 and non-Apple aarch64, never Apple Silicon.
for platform in x86 aarch64 aarch64-apple aarch64-qualcomm aarch64-n1x aarch64-gb10; do
  defaults=$(OMARCHY_PATH="$ROOT" omarchy-pkg-defaults "$platform")
  while read -r name; do
    [[ -n $name && $name != \#* ]] || continue
    if [[ $platform == "x86" ]]; then
      grep -Fxq "$name" <<<"$defaults" || fail "x86_64 keeps $name"
    else
      ! grep -Fxq "$name" <<<"$defaults" || fail "$platform leaves out the x86_64-only $name"
    fi
  done <"$ROOT/install/omarchy-x86_64-only.packages"
  if [[ $platform == "aarch64-apple" ]]; then
    ! grep -Fxq omarchy-boot-secure <<<"$defaults" || fail "Apple Silicon leaves out omarchy-boot-secure"
  else
    grep -Fxq omarchy-boot-secure <<<"$defaults" || fail "$platform includes omarchy-boot-secure"
  fi
done
# Exercise x86_64-only exclusion even when the real exclusion list is empty.
printf '# synthetic test\nzram-generator\nsuperwhisper-bin\n' >"$tree/install/omarchy-x86_64-only.packages"
for platform in x86 aarch64 aarch64-apple aarch64-qualcomm aarch64-n1x aarch64-gb10; do
  defaults=$(OMARCHY_PATH="$tree" omarchy-pkg-defaults "$platform")
  if [[ $platform == "x86" ]]; then
    grep -Fxq superwhisper-bin <<<"$defaults" || fail "x86 keeps synthetic x86_64-only package"
  else
    ! grep -Fxq superwhisper-bin <<<"$defaults" || fail "$platform leaves out synthetic x86_64-only package"
  fi
done
pass "base packages only x86_64 builds stay out of every aarch64 set, and omarchy-boot-secure stays off Apple Silicon"

! omarchy-pkg-defaults riscv 2>/dev/null || fail "an unknown platform is refused"
failing_bin="$work/failing-bin"
mkdir -p "$failing_bin"
printf '#!/bin/bash\nexit 1\n' >"$failing_bin/omarchy-hw-platform"
chmod +x "$failing_bin/omarchy-hw-platform"
! PATH="$failing_bin:$ROOT/bin:$PATH" omarchy-pkg-defaults >/dev/null 2>&1 || fail "a platform the detector cannot tell is refused"
pass "an unknown or undetectable platform is refused"

# omarchy-reinstall-pkgs installs the detected platform's set.
mkdir -p "$work/stubs"
cat >"$work/stubs/omarchy-update-pacman" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$STUB_LOG"
SH
cat >"$work/stubs/omarchy-refresh-pacman" <<'SH'
#!/bin/bash
printf 'refresh %s\n' "$*" >>"$STUB_LOG"
[[ -z ${REFRESH_FAILS:-} ]]
SH
# INSTALLED names the packages pacman reports as installed.
cat >"$work/stubs/pacman" <<'SH'
#!/bin/bash
[[ $1 == "-Q" && $2 == "--" ]] && grep -Fxq "$3" <<<"${INSTALLED:-}"
SH
chmod +x "$work/stubs/"*

for platform in aarch64 x86; do
  export STUB_LOG="$work/$platform.log"
  : >"$STUB_LOG"
  OMARCHY_PROC_ROOT="$work/$platform/proc" PATH="$work/stubs:$work/$platform/bin:$ROOT/bin:$PATH" \
    omarchy-reinstall-pkgs
  expected="-Syu --noconfirm --ask 4 --needed $(tr '\n' ' ' <"$work/$platform.packages")"
  [[ $(tail -n 1 "$STUB_LOG") == "${expected% }" ]] ||
    fail "$platform: reinstall installs the platform's default set" "$(tail -n 1 "$STUB_LOG")"
done
pass "omarchy-reinstall-pkgs installs the platform's default set"

# A JACK server the ARM migration kept would be removed for pipewire-jack, so
# it is left out there.
grep -Fxq pipewire-jack "$work/aarch64.packages" || fail "aarch64 defaults include pipewire-jack"
export STUB_LOG="$work/jack.log"
expected="-Syu --noconfirm --ask 4 --needed $(grep -vx pipewire-jack "$work/aarch64.packages" | tr '\n' ' ')"
for server in jack2 jack; do
  : >"$STUB_LOG"
  INSTALLED=$server OMARCHY_PROC_ROOT="$work/aarch64/proc" PATH="$work/stubs:$work/aarch64/bin:$ROOT/bin:$PATH" \
    omarchy-reinstall-pkgs
  [[ $(tail -n 1 "$STUB_LOG") == "${expected% }" ]] ||
    fail "aarch64: reinstall keeps an installed $server" "$(tail -n 1 "$STUB_LOG")"
done
pass "omarchy-reinstall-pkgs leaves pipewire-jack out where jack or jack2 is installed"

# The ISO package overlay removes GNOME Keyring from Omarchy's package recipes
# so the private omasecrets implementation can own the Secret Service file.
patch_packages="$work/patch-packages"
for package in omarchy omarchy-dev omarchy-settings omarchy-settings-dev; do
  mkdir -p "$patch_packages/pkgbuilds/$package"
done
for package in omarchy omarchy-dev; do
  cat >"$patch_packages/pkgbuilds/$package/PKGBUILD" <<'PKGBUILD'
depends=(
  'hyprland'
  'gnome-keyring'
)
package() {
  local base_packages="$pkgdir/usr/share/omarchy/install/omarchy-base.packages"
  if [[ -f $base_packages ]]; then
    grep -Fxq omasecrets "$base_packages" || printf '%s\n' omasecrets >>"$base_packages"
    grep -Fxq omarchy-ssh-askpass "$base_packages" || printf '%s\n' omarchy-ssh-askpass >>"$base_packages"
  fi
}
PKGBUILD
done
for package in omarchy-settings omarchy-settings-dev; do
  cat >"$patch_packages/pkgbuilds/$package/PKGBUILD" <<'PKGBUILD'
package() {
  if [[ -f default/systemd/system/plocate-updatedb.service.d/10-omarchy.conf ]]; then
    install -Dm644 default/systemd/system/plocate-updatedb.service.d/10-omarchy.conf "$pkgdir/usr/lib/systemd/system/plocate-updatedb.service.d/10-omarchy.conf"
  fi
  install -Dm644 default/nautilus-python/extensions/localsend.py \
    "$pkgdir/etc/skel/.local/share/nautilus-python/extensions/localsend.py"
  install -Dm644 default/nautilus-python/extensions/transcode.py \
    "$pkgdir/etc/skel/.local/share/nautilus-python/extensions/transcode.py"
}
PKGBUILD
done
bash "$ROOT/.github/scripts/local-iso-patch-pkgs.sh" "$patch_packages"
for package in omarchy omarchy-dev; do
  ! grep -Fxq "  'gnome-keyring'" "$patch_packages/pkgbuilds/$package/PKGBUILD" ||
    fail "$package replaces the conflicting GNOME Keyring dependency"
  grep -Fxq '  # local replaces GNOME Keyring with omasecrets' "$patch_packages/pkgbuilds/$package/PKGBUILD" ||
    fail "$package records why GNOME Keyring is removed"
  grep -Fxq '    # local keeps removed packages out of package-owned defaults' "$patch_packages/pkgbuilds/$package/PKGBUILD" ||
    fail "$package preserves the local package removal policy"
  ! grep -Fq "printf '%s\\n' omasecrets" "$patch_packages/pkgbuilds/$package/PKGBUILD" ||
    fail "$package does not re-add omasecrets to the default package set"
  ! grep -Fq "printf '%s\\n' omarchy-ssh-askpass" "$patch_packages/pkgbuilds/$package/PKGBUILD" ||
    fail "$package does not re-add omarchy-ssh-askpass to the default package set"
done
grep -q 'source_path="default/nautilus-python/extensions/\$integration"' "$patch_packages/pkgbuilds/omarchy-settings/PKGBUILD" ||
  fail "the ISO package overlay keeps optional Nautilus extensions conditional"
grep -Fxq '    install -Dm644 "default/systemd/system/linux-modules-cleanup.service.d/10-omarchy.conf" "$pkgdir/usr/lib/systemd/system/linux-modules-cleanup.service.d/10-omarchy.conf"' \
  "$patch_packages/pkgbuilds/omarchy-settings/PKGBUILD" ||
  fail "the ISO package overlay batches the kernel-modules cleanup behind the desktop"
pass "the local ISO package overlay replaces GNOME Keyring with omasecrets"

# Newer local runtime recipes have already moved the GNOME Keyring removal
# into package-list processing and omit the Nautilus extension installs.
local_patch_packages="$work/patch-packages-local"
for package in omarchy omarchy-dev omarchy-settings omarchy-settings-dev; do
  mkdir -p "$local_patch_packages/pkgbuilds/$package"
done
for package in omarchy omarchy-dev; do
  cat >"$local_patch_packages/pkgbuilds/$package/PKGBUILD" <<'PKGBUILD'
package() {
  local base_packages="$pkgdir/usr/share/omarchy/install/omarchy-base.packages"
  if [[ -f $base_packages ]]; then
    sed -i '/^gnome-keyring$/d' "$base_packages"
    grep -Fxq omasecrets "$base_packages" || printf '%s\n' omasecrets >>"$base_packages"
    grep -Fxq omarchy-ssh-askpass "$base_packages" || printf '%s\n' omarchy-ssh-askpass >>"$base_packages"
  fi
}
PKGBUILD
done
for package in omarchy-settings omarchy-settings-dev; do
  cat >"$local_patch_packages/pkgbuilds/$package/PKGBUILD" <<'PKGBUILD'
package() {
  install -Dm644 default/systemd/system/plocate-updatedb.service.d/10-omarchy.conf "$pkgdir/usr/lib/systemd/system/plocate-updatedb.service.d/10-omarchy.conf"
}
PKGBUILD
done
bash "$ROOT/.github/scripts/local-iso-patch-pkgs.sh" "$local_patch_packages"
for package in omarchy omarchy-dev; do
  grep -Fxq '    # local keeps removed packages out of package-owned defaults' "$local_patch_packages/pkgbuilds/$package/PKGBUILD" ||
    fail "$package preserves local package removals when keyring logic is already patched"
done
pass "the local ISO package overlay accepts already-adapted package recipes"

# The local ISO overlay must install the target architecture's versioned
# build dependencies from the same repository configuration as the ISO.
overlay="$work/iso-overlay"
mkdir -p "$overlay/builder"
cat >"$overlay/builder/build-iso.sh" <<'ISO'
offline_mirror_dir=/offline
online_pacman_conf=/channel.conf
local_package_name=omarchy
case "$local_package_name" in
    omarchy) : ;;
    *) echo "ERROR: OMARCHY_LOCAL_PACKAGES names $local_package_name, which this build does not install" >&2; exit 1 ;;
esac
bash /builder/build-omarchy-packages.sh "$offline_mirror_dir"
ISO
cat >"$overlay/builder/build-omarchy-packages.sh" <<'ISO'
offline_mirror_dir="$1"
if [[ -z $offline_mirror_dir ]]; then
  echo "Usage: build-omarchy-packages.sh <offline-mirror-dir>" >&2
  exit 1
fi

if [[ ! -d /omarchy-source ]]; then
  exit 1
fi
pacman -Sy --noconfirm
for pkg in example; do
  cp -a "/omarchy-pkgs/pkgbuilds/$pkg" "$pkg_work"
  chown -R builder:builder "$pkg_work"
  su builder -c "
    makepkg --noconfirm --skippgpcheck --skipchecksums --nodeps -f
  "
done
ISO
python3 "$ROOT/.github/scripts/py/local-iso-patch-overlays.py" "$overlay"
python3 "$ROOT/.github/scripts/py/local-iso-patch-overlays.py" "$overlay"
bash -n "$overlay/builder/build-iso.sh"
bash -n "$overlay/builder/build-omarchy-packages.sh"
(
  bash() { printf '%s\n' "$@" >"$work/iso-builder-args"; }
  source "$overlay/builder/build-iso.sh"
)
[[ $(cat "$work/iso-builder-args") == $'/builder/build-omarchy-packages.sh\n/offline\n/channel.conf' ]] ||
  fail "the ISO forwards its selected repository configuration"
eval "$(sed -n '/^install_build_dependencies() {$/,/^}$/p' "$overlay/builder/build-omarchy-packages.sh")"
su() {
  if [[ ${SRCINFO_FAIL:-0} == 1 ]]; then return 1; fi
  printf '%s\n' 'depends = common>=2' 'makedepends_x86_64 = native<5' \
    'depends_aarch64 = arm>=3' 'checkdepends = check'
}
pacman() { printf '%s\n' "$@" >"$work/pacman-args"; }
online_pacman_conf=/channel.conf
OMARCHY_ARCH=aarch64 install_build_dependencies /pkg
[[ $(cat "$work/pacman-args") == $'--config\n/channel.conf\n-S\n--needed\n--noconfirm\narm>=3\ncheck\ncommon>=2' ]] ||
  fail "ISO dependencies preserve version constraints and target architecture"
OMARCHY_ARCH=x86_64 install_build_dependencies /pkg
[[ $(cat "$work/pacman-args") == $'--config\n/channel.conf\n-S\n--needed\n--noconfirm\ncheck\ncommon>=2\nnative<5' ]] ||
  fail "ISO dependencies select x86_64 rather than aarch64"
rm "$work/pacman-args"
if SRCINFO_FAIL=1 install_build_dependencies /pkg 2>"$work/srcinfo-error"; then
  fail "the ISO rejects unreadable package metadata"
fi
[[ ! -e $work/pacman-args ]] || fail "the ISO does not install dependencies after metadata failure"
unset -f su pacman
eval "$(sed -n '/^register_local_builds() {$/,/^}$/p' "$overlay/builder/build-omarchy-packages.sh")"
work_dir="$overlay/repository"
mkdir -p "$work_dir" "$overlay/pkg" "$overlay/db/sync" "$overlay/root"
cat >"$overlay/pkg/.PKGINFO" <<'PKGINFO'
pkgname = omarchy-settings
pkgbase = omarchy-settings
pkgver = 9999.1-1
pkgdesc = rehearsal fixture
url = https://example.invalid
builddate = 1
packager = test
size = 0
arch = any
PKGINFO
bsdtar -czf "$work_dir/omarchy-settings-9999.1-1-any.pkg.tar.gz" -C "$overlay/pkg" .PKGINFO
online_pacman_conf="$overlay/channel.conf"
local_pacman_conf="$work_dir/local-pacman.conf"
printf '[options]\nArchitecture = auto\nSigLevel = Never\n' >"$online_pacman_conf"
eval "$(sed -n '/^local_pacman_conf="\$work_dir\/local-pacman.conf"$/,/^} >"\$local_pacman_conf"$/p' "$overlay/builder/build-omarchy-packages.sh")"
pacman() { [[ $* == "--config $local_pacman_conf -Sy --noconfirm" ]]; }
register_local_builds >/dev/null
unset -f pacman
cp -L "$work_dir/omarchy-local-build.db" "$overlay/db/sync/omarchy-local-build.db"
resolved=$(pacman --config "$online_pacman_conf" --dbpath "$overlay/db" --root "$overlay/root" -Sp 'omarchy-settings=9999.1') ||
  fail "a locally built unpublished package satisfies its versioned dependency"
[[ $resolved == *"/omarchy-settings-9999.1-1-any.pkg.tar.gz" ]] ||
  fail "the ISO selects the matching locally built package" "$resolved"
if pacman --config "$online_pacman_conf" --dbpath "$overlay/db" --root "$overlay/root" -Sp 'omarchy-settings=9999.2' >/dev/null 2>&1; then
  fail "a different local version does not satisfy the dependency"
fi
pass "the ISO overlay resolves versioned dependencies from selected and locally built repositories"

# A release denied after workflows change must queue a fresh build of local,
# never publish the tested ISO under a different source revision.
release_test="$work/release"
mkdir -p "$release_test/origin" "$release_test/source/.github/workflows" "$release_test/assets" "$release_test/bin"
git init -q --bare -b local "$release_test/origin"
git init -q -b local "$release_test/source"
git -C "$release_test/source" config user.name "ISO test"
git -C "$release_test/source" config user.email "iso-test@example.invalid"
printf 'original\n' >"$release_test/source/.github/workflows/example.yml"
git -C "$release_test/source" add .
git -C "$release_test/source" commit -qm initial
git -C "$release_test/source" remote add origin "$release_test/origin"
git -C "$release_test/source" push -q origin local
tested_sha=$(git -C "$release_test/source" rev-parse HEAD)
touch "$release_test/assets/iso.part"
cat >"$release_test/bin/gh" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$RELEASE_TEST_LOG"
if [[ $1 == "run" && $2 == "list" ]]; then
  printf '%s\n' "${RELEASE_TEST_RUNS:-[]}"
  exit
fi
[[ $1 != "release" || ${RELEASE_TEST_FAIL:-0} == "0" ]]
SH
chmod +x "$release_test/bin/gh"
export RELEASE_TEST_LOG="$release_test/log"
release_publish() {
  GITHUB_REPOSITORY=aattilio/os GITHUB_RUN_NUMBER=123 GITHUB_RUN_ID=456 PATH="$release_test/bin:$PATH" \
    bash "$ROOT/.github/scripts/local-iso-publish-release.sh" "$release_test/source" "$release_test/assets" \
    >"$release_test/out" 2>"$release_test/err"
}
: >"$RELEASE_TEST_LOG"
release_publish || fail "a successful ISO release is accepted" "$(cat "$release_test/err")"
grep -Fq -- "--target $tested_sha" "$RELEASE_TEST_LOG" ||
  fail "the ISO release targets the tested commit" "$(cat "$RELEASE_TEST_LOG")"
[[ $(wc -l <"$RELEASE_TEST_LOG") == "1" ]] || fail "a successful release does not request another build"
: >"$RELEASE_TEST_LOG"
if RELEASE_TEST_FAIL=1 release_publish; then
  fail "a failed ISO release cannot report success"
fi
[[ $(wc -l <"$RELEASE_TEST_LOG") == "1" ]] || fail "an unrelated release failure does not trigger a retry"
git clone -q "$release_test/origin" "$release_test/advanced"
git -C "$release_test/advanced" config user.name "ISO test"
git -C "$release_test/advanced" config user.email "iso-test@example.invalid"
printf 'changed\n' >"$release_test/advanced/.github/workflows/example.yml"
git -C "$release_test/advanced" commit -qam "change workflow"
git -C "$release_test/advanced" push -q origin local
: >"$RELEASE_TEST_LOG"
if RELEASE_TEST_FAIL=1 release_publish; then
  fail "a superseded tested release cannot report success"
fi
grep -Fxq 'workflow run local-release-iso.yml --repo aattilio/os --ref local' "$RELEASE_TEST_LOG" ||
  fail "a workflow change queues a fresh ISO build" "$(cat "$RELEASE_TEST_LOG")"
: >"$RELEASE_TEST_LOG"
if RELEASE_TEST_FAIL=1 RELEASE_TEST_RUNS='[{"databaseId":789,"status":"pending"}]' release_publish; then
  fail "a superseded release cannot pass when a replacement is already queued"
fi
! grep -q '^workflow run ' "$RELEASE_TEST_LOG" || fail "an existing queued ISO build is not duplicated"
: >"$RELEASE_TEST_LOG"
if RELEASE_TEST_FAIL=1 RELEASE_TEST_RUNS='{}' release_publish; then
  fail "a failed release cannot pass with an invalid workflow run response"
fi
! grep -q '^workflow run ' "$RELEASE_TEST_LOG" || fail "an invalid workflow response cannot queue a retry"
git -C "$release_test/source" remote set-url origin "$release_test/missing"
: >"$RELEASE_TEST_LOG"
if RELEASE_TEST_FAIL=1 release_publish; then
  fail "a failed release cannot pass when its source remote is unavailable"
fi
[[ $(wc -l <"$RELEASE_TEST_LOG") == "1" ]] || fail "an unavailable source cannot queue an unverified retry"
pass "failed ISO publication retries only when the local workflows changed"

# Reinstall uses the single local repository; a failed refresh stops the reinstall.
reinstall_on() {
  local platform=$1
  export STUB_LOG="$work/channel.log"
  : >"$STUB_LOG"
  OMARCHY_PROC_ROOT="$work/$platform/proc" PATH="$work/stubs:$work/$platform/bin:$ROOT/bin:$PATH" \
    omarchy-reinstall-pkgs >"$work/channel.out" 2>&1
}
for platform in x86 aarch64 aarch64-apple; do
  reinstall_on "$platform" || fail "$platform: reinstall completes" "$(cat "$work/channel.out")"
  [[ $(head -n 1 "$STUB_LOG") == "refresh " ]] || fail "$platform: reinstall refreshes the local repository" "$(cat "$STUB_LOG")"
  expected="-Syu --noconfirm --ask 4 --needed $(tr '\n' ' ' <"$work/$platform.packages")"
  [[ $(tail -n 1 "$STUB_LOG") == "${expected% }" ]] || fail "$platform: reinstall installs the platform's set"
done
pass "omarchy-reinstall-pkgs refreshes the single local repository"

if REFRESH_FAILS=1 reinstall_on aarch64; then
  fail "reinstall stops when the refresh fails"
fi
[[ $(cat "$STUB_LOG") == "refresh " ]] || fail "reinstall runs nothing after a failed refresh" "$(cat "$STUB_LOG")"
pass "omarchy-reinstall-pkgs stops when the refresh fails"

mkdir -p "$work/local-source/bin"
cat >"$work/stubs/omarchy-update-dev" <<'SH'
#!/bin/bash
printf 'sync local\n' >>"$STUB_LOG"
[[ -z ${SYNC_FAILS:-} ]]
SH
cat >"$work/local-source/bin/omarchy-update-dev-install" <<'SH'
#!/bin/bash
printf 'install local runtime\n' >>"$STUB_LOG"
SH
chmod +x "$work/stubs/omarchy-update-dev" "$work/local-source/bin/omarchy-update-dev-install"
export STUB_LOG="$work/local-reinstall.log"
: >"$STUB_LOG"
OMARCHY_SOURCE_PATH="$work/local-source" OMARCHY_PROC_ROOT="$work/x86/proc" \
  PATH="$work/stubs:$work/x86/bin:$ROOT/bin:$PATH" omarchy-reinstall-pkgs ||
  fail "downstream reinstall fails" "$(cat "$STUB_LOG")"
[[ $(head -n 2 "$STUB_LOG") == $'sync local\nrefresh ' && $(tail -n 1 "$STUB_LOG") == "install local runtime" ]] ||
  fail "downstream reinstall syncs before packages and restores the local runtime last" "$(cat "$STUB_LOG")"
[[ $(grep -c -- '--ignore omarchy-dev,omarchy-settings-dev' "$STUB_LOG") == "2" ]] ||
  fail "downstream reinstall does not preserve the runtime during package transactions" "$(cat "$STUB_LOG")"
: >"$STUB_LOG"
if SYNC_FAILS=1 OMARCHY_SOURCE_PATH="$work/local-source" OMARCHY_PROC_ROOT="$work/x86/proc" \
  PATH="$work/stubs:$work/x86/bin:$ROOT/bin:$PATH" omarchy-reinstall-pkgs; then
  fail "downstream reinstall proceeds after a failed source sync"
fi
[[ $(cat "$STUB_LOG") == "sync local" ]] || fail "failed sync reaches package work" "$(cat "$STUB_LOG")"
pass "downstream reinstall preserves the published local runtime"

export STUB_LOG="$work/undetected.log"
: >"$STUB_LOG"
if PATH="$failing_bin:$work/stubs:$ROOT/bin:$PATH" omarchy-reinstall-pkgs >/dev/null 2>&1; then
  fail "reinstall stops when the platform cannot be told"
fi
! grep -q -- '--needed' "$STUB_LOG" || fail "reinstall installs nothing when the platform cannot be told" "$(cat "$STUB_LOG")"
pass "omarchy-reinstall-pkgs stops when the platform cannot be told"

# Optional mirror lists stay free of duplicates and do not overlap base or each other.
other=$(names "$ROOT/install/omarchy-other.packages")
other_aarch64=$(names "$ROOT/install/omarchy-other-aarch64.packages")
[[ -z $(sort <<<"$other" | uniq -d) ]] || fail "omarchy-other.packages has no duplicate entries" "$(sort <<<"$other" | uniq -d)"
[[ -z $(sort <<<"$other_aarch64" | uniq -d) ]] || fail "omarchy-other-aarch64.packages has no duplicate entries" "$(sort <<<"$other_aarch64" | uniq -d)"
overlap_base=$(comm -12 <(sort <<<"$base") <(sort <<<"$other"))
[[ -z $overlap_base ]] || fail "omarchy-other.packages does not duplicate omarchy-base.packages" "$overlap_base"
overlap_other=$(comm -12 <(sort <<<"$other") <(sort <<<"$other_aarch64"))
[[ -z $overlap_other ]] || fail "omarchy-other.packages and omarchy-other-aarch64.packages do not overlap" "$overlap_other"
pass "optional mirror lists have no duplicates or overlap with base or each other"
