#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export TARGET_ROOT="$scratch/target root"
mkdir -p "$TARGET_ROOT/etc/omarchy"

# The platform is pinned, so no test reads the host's hardware: x86 unless a
# test says otherwise.
mkdir -p "$scratch/bin"
printf '#!/bin/bash\necho "${REGION_TEST_PLATFORM:-x86}"\n' > "$scratch/bin/omarchy-hw-platform"
chmod +x "$scratch/bin/omarchy-hw-platform"
export PATH="$scratch/bin:$PATH"
fixture_root() {
  mkdir -p "$1/install/helpers"
  cp "$ROOT/install/helpers/pacman.sh" "$1/install/helpers/"
}
export OMARCHY_PATH="$scratch/root"
fixture_root "$OMARCHY_PATH"
cp -a "$ROOT/default" "$OMARCHY_PATH/"

apply() { "$ROOT/bin/omarchy-apply-pacman" "$TARGET_ROOT"; }

for platform in x86 aarch64 aarch64-apple; do
  dir=$platform
  [[ $platform == x86 ]] && dir=
  templates="$ROOT/default/pacman${dir:+/$dir}"
  REGION_TEST_PLATFORM=$platform apply
  cmp "$templates/pacman-local.conf" "$TARGET_ROOT/etc/pacman.conf"
  cmp "$templates/mirrorlist-local" "$TARGET_ROOT/etc/pacman.d/mirrorlist"
done
pass "missing region preserves every platform's local templates byte for byte"

chmod 600 "$TARGET_ROOT/etc/pacman.conf"
apply
[[ $(stat -c %a "$TARGET_ROOT/etc/pacman.conf") == 600 ]] || fail "refresh keeps a customized pacman.conf mode"
chmod 644 "$TARGET_ROOT/etc/pacman.conf"
pass "refresh keeps existing config file modes"

printf 'cn\n' > "$TARGET_ROOT/etc/omarchy/region"
apply
expected=$(printf 'Server = https://mirror.omarchy.cn/$repo/os/$arch\nServer = https://mirror.omarchy.org/$repo/os/$arch')
[[ $(<"$TARGET_ROOT/etc/pacman.d/mirrorlist") == "$expected" ]] || fail "China local mirror order and variables"
sed "/^\[omarchy\]\$/a Server = https://pkgs.omarchy.cn/edge/\$arch" \
  "$ROOT/default/pacman/pacman-local.conf" > "$scratch/expected.conf"
cmp "$scratch/expected.conf" "$TARGET_ROOT/etc/pacman.conf"
{ diff "$ROOT/default/pacman/pacman-local.conf" "$TARGET_ROOT/etc/pacman.conf" || true; } | grep -c '^>' | grep -qx 1 ||
  fail "China local pacman.conf adds exactly one line"
apply
cmp "$TARGET_ROOT/etc/pacman.conf.bak" "$TARGET_ROOT/etc/pacman.conf"
cmp "$TARGET_ROOT/etc/pacman.d/mirrorlist.bak" "$TARGET_ROOT/etc/pacman.d/mirrorlist"
pass "China puts its local mirrors first, keeps global fallbacks, and is idempotent"

cp "$TARGET_ROOT/etc/pacman.conf" "$scratch/before.conf"
cp "$TARGET_ROOT/etc/pacman.d/mirrorlist" "$scratch/before.mirrors"
for region in '' CN chn zz '../cn' '$(touch NEVER_EXECUTE)'; do
  printf '%s\n' "$region" > "$TARGET_ROOT/etc/omarchy/region"
  if apply > "$scratch/error" 2>&1; then
    fail "invalid region accepted: $region"
  fi
  cmp "$scratch/before.conf" "$TARGET_ROOT/etc/pacman.conf"
  cmp "$scratch/before.mirrors" "$TARGET_ROOT/etc/pacman.d/mirrorlist"
done
pass "unsupported and malformed regions fail before replacing either config"

printf 'cn\n' > "$TARGET_ROOT/etc/omarchy/region"
fixture_root "$scratch/incomplete"
mkdir -p "$scratch/incomplete/default/regions/cn/pacman"
cp -a "$ROOT/default/pacman" "$scratch/incomplete/default/"
cp "$ROOT/default/regions/cn/pacman/omarchy-local.prepend" "$scratch/incomplete/default/regions/cn/pacman/"
if OMARCHY_PATH="$scratch/incomplete" apply > "$scratch/error" 2>&1; then
  fail "incomplete region profile accepted"
fi
rg -q 'mirrorlist-local.prepend' "$scratch/error" || fail "incomplete profile fails on the missing fragment" "$(<"$scratch/error")"
cmp "$scratch/before.conf" "$TARGET_ROOT/etc/pacman.conf"
cmp "$scratch/before.mirrors" "$TARGET_ROOT/etc/pacman.d/mirrorlist"
pass "missing fragment cannot leave a half-generated config"

# Refresh renders these files unprivileged and hands root plain copies; its
# privileged path is covered in the sudo-boundary sandbox, never on the host.
cp "$TARGET_ROOT/etc/pacman.conf" "$scratch/before.conf"
mkdir -p "$scratch/rendered"
"$ROOT/bin/omarchy-apply-pacman" --render "$scratch/rendered" "$TARGET_ROOT"
rg -qxF 'Server = https://pkgs.omarchy.org/edge/$arch' "$scratch/rendered/pacman.conf"
[[ $(grep -A2 -xF '[omarchy]' "$scratch/rendered/pacman.conf") == $'[omarchy]\nServer = https://pkgs.omarchy.cn/edge/$arch\nServer = https://pkgs.omarchy.org/edge/$arch' ]] ||
  fail "render puts the China [omarchy] server first"
[[ $(<"$scratch/rendered/mirrorlist") == $'Server = https://mirror.omarchy.cn/$repo/os/$arch\nServer = https://mirror.omarchy.org/$repo/os/$arch' ]] ||
  fail "render puts the regional local mirror first"
cmp "$scratch/before.conf" "$TARGET_ROOT/etc/pacman.conf"
pass "render builds the regional local files without touching the target"

if "$ROOT/bin/omarchy-apply-pacman" local "$TARGET_ROOT" > "$scratch/error" 2>&1; then
  fail "apply accepts a channel argument"
fi
pass "apply rejects the retired channel argument"

# ARM platforms take China's ARM mirrors from the profile directory named like
# their template directory; Snapdragon shares plain aarch64's.
for platform in aarch64 aarch64-apple aarch64-qualcomm aarch64-n1x aarch64-gb10; do
  dir=aarch64
  [[ $platform == "aarch64-apple" ]] && dir=aarch64-apple
  templates="$ROOT/default/pacman/$dir"
  profile="$ROOT/default/regions/cn/pacman/$dir"
  REGION_TEST_PLATFORM=$platform apply
  cat "$profile/mirrorlist-local.prepend" "$templates/mirrorlist-local" | cmp - "$TARGET_ROOT/etc/pacman.d/mirrorlist"
  sed "/^\[omarchy\]\$/r $profile/omarchy-local.prepend" "$templates/pacman-local.conf" | cmp - "$TARGET_ROOT/etc/pacman.conf"
done
pass "ARM platforms put China's ARM mirrors ahead of their local templates' servers"

mv "$OMARCHY_PATH/default/regions/cn/pacman/aarch64" "$scratch/aarch64-profile"
REGION_TEST_PLATFORM=aarch64 apply
cmp "$ROOT/default/pacman/aarch64/pacman-local.conf" "$TARGET_ROOT/etc/pacman.conf"
cmp "$ROOT/default/pacman/aarch64/mirrorlist-local" "$TARGET_ROOT/etc/pacman.d/mirrorlist"
# Apple Silicon reads its own directory, not aarch64's.
REGION_TEST_PLATFORM=aarch64-apple apply
rg -qxF 'Server = https://pkgs.omarchy.cn/edge/$arch' "$TARGET_ROOT/etc/pacman.conf" ||
  fail "Apple Silicon takes China's mirrors from its own profile directory"
mv "$scratch/aarch64-profile" "$OMARCHY_PATH/default/regions/cn/pacman/aarch64"
pass "a platform the profile has no directory for keeps its templates, and Apple Silicon reads its own"

# An ARM directory missing a fragment fails before either file is replaced.
cp "$TARGET_ROOT/etc/pacman.conf" "$scratch/before.conf"
cp "$TARGET_ROOT/etc/pacman.d/mirrorlist" "$scratch/before.mirrors"
mv "$OMARCHY_PATH/default/regions/cn/pacman/aarch64/mirrorlist-local.prepend" "$scratch/arm-fragment"
if REGION_TEST_PLATFORM=aarch64 apply > "$scratch/error" 2>&1; then
  fail "an incomplete ARM profile directory accepted"
fi
mv "$scratch/arm-fragment" "$OMARCHY_PATH/default/regions/cn/pacman/aarch64/mirrorlist-local.prepend"
cmp "$scratch/before.conf" "$TARGET_ROOT/etc/pacman.conf"
cmp "$scratch/before.mirrors" "$TARGET_ROOT/etc/pacman.d/mirrorlist"
pass "an incomplete ARM profile directory fails before replacing either config"

printf 'global\n' > "$TARGET_ROOT/etc/omarchy/region"
apply
cmp "$ROOT/default/pacman/pacman-local.conf" "$TARGET_ROOT/etc/pacman.conf"
cmp "$ROOT/default/pacman/mirrorlist-local" "$TARGET_ROOT/etc/pacman.d/mirrorlist"
pass "users can opt out of regional repository defaults"

# The shipped China profile is repository defaults only. Language, locale, and
# input methods follow the installer's language choice, not the region.
python3 - <<'PY'
import os
from pathlib import Path

root = Path(os.environ["ROOT"])
region = root / "default/regions/cn/pacman"
# Mirrors of the same repositories only: each fragment is its template's own
# server on the China host, so no repository, channel or signing key is new.
fragments = sorted(region.glob("**/*.prepend"))
assert fragments
for fragment in fragments:
    kind, channel = fragment.stem.split("-")
    templates = root / "default/pacman" / fragment.parent.relative_to(region)
    if kind == "mirrorlist":
        servers = [l for l in (templates / f"mirrorlist-{channel}").read_text().splitlines() if l.startswith("Server = ")]
    else:
        lines = (templates / f"pacman-{channel}.conf").read_text().splitlines()
        servers = [lines[lines.index("[omarchy]") + 1]]
    expected = [server.replace(".omarchy.org/", ".omarchy.cn/", 1) for server in servers[:1]]
    assert expected and expected != servers[:1], (fragment, servers)
    # Exact bytes: a fragment without its newline would run into the template's next line.
    assert fragment.read_bytes() == f"{expected[0]}\n".encode(), (fragment, expected)
PY
pass "China profile only reorders mirrors of the repositories every install already trusts"

# The installer derives the region from the chosen timezone, so every profile
# needs a mapping, and no timezone may select two regions.
python3 - <<'PY'
import os
from pathlib import Path

zoneinfo = Path("/usr/share/zoneinfo")
owners = {}
for profile in sorted((Path(os.environ["ROOT"]) / "default/regions").iterdir()):
    lines = (profile / "timezones").read_text().splitlines()
    # First-boot setup matches whole lines, so a padded entry would never match.
    assert all(line == line.strip() for line in lines), f"{profile.name} pads a timezone"
    zones = [line.strip() for line in lines if line.strip() and not line.startswith("#")]
    assert zones, f"{profile.name} maps no timezones"
    for zone in zones:
        assert zone not in owners, f"{zone} maps to {owners[zone]} and {profile.name}"
        owners[zone] = profile.name
        if zoneinfo.is_dir():
            assert (zoneinfo / zone).is_file(), f"{profile.name} lists unknown timezone {zone}"

# The installer offers tzdata's backward-compatible names too, so China
# covers every name that links to its two zones and nothing else.
# Without tzdata.zi (minimal containers) only the canonical zones can be
# checked, so completeness is enforced where the host has the link table.
china = {zone for zone, region in owners.items() if region == "cn"}
expected = {"Asia/Shanghai", "Asia/Urumqi"}
tzdata = zoneinfo / "tzdata.zi"
if tzdata.is_file():
    for line in tzdata.read_text().splitlines():
        fields = line.split()
        if len(fields) == 3 and fields[0] == "L" and fields[1] in {"Asia/Shanghai", "Asia/Urumqi"}:
            expected.add(fields[2])
    assert china == expected, (china, expected)
else:
    assert expected <= china, (china, expected)
PY
pass "region profiles map each timezone to at most one region"

# Hong Kong, Macau and Taiwan are global under every one of tzdata's names, so
# no other profile can list them and even a market's media installs them global.
python3 - <<'PY'
import os
from pathlib import Path

lines = (Path(os.environ["ROOT"]) / "default/regions/global/timezones").read_text().splitlines()
listed = {line.strip() for line in lines if line.strip() and not line.startswith("#")}
zones = {"Asia/Hong_Kong", "Asia/Macau", "Asia/Taipei"}
expected = set(zones)
tzdata = Path("/usr/share/zoneinfo/tzdata.zi")
if tzdata.is_file():
    for line in tzdata.read_text().splitlines():
        fields = line.split()
        if len(fields) == 3 and fields[0] == "L" and fields[1] in zones:
            expected.add(fields[2])
assert expected <= listed, sorted(expected - listed)
PY
pass "Hong Kong, Macau and Taiwan are global under every timezone name"
